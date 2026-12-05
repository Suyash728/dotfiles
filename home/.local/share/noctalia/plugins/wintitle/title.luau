--!nonstrict
-- Animated active-window title. Listens to Hyprland's event socket (no polling) and,
-- when the title or window changes, fades/slides the old title out and the new one in.
-- Ticks at 60 fps only while a transition runs; idle otherwise.

local maxW  = noctalia.getConfig("max_width") or 420
local total = noctalia.getConfig("duration_ms") or 220
local OUT   = total * 0.4       -- old title leaves
local IN    = total * 0.6       -- new title arrives
local SHIFT = 6                 -- px of vertical slide

local shown   = { cls = "", title = "" }  -- what is on screen
local pending = nil                       -- next { cls, title } waiting to be shown
local activeAddr = ""
local phase, t0 = "idle", 0               -- idle | out | in

local function easeOut(x) return 1 - (1 - x) ^ 3 end
local function easeIn(x)  return x ^ 3 end

local function render(opacity, dy)
  local kids = {}
  if shown.cls ~= "" then
    local icon = noctalia.appIconPath(shown.cls, 16)
    if icon then
      table.insert(kids, ui.image({ path = icon, width = 16, height = 16 }))
    end
  end
  table.insert(kids, ui.label({ text = shown.title, maxWidth = maxW, maxLines = 1, baseline = "inkCentered",
                                opacity = opacity, translateY = dy }))
  -- Home button (opens the control centre) lives in the same row as the title, so the bar
  -- centres them together and they stay on one line.
  local home = ui.row({ align = "center", onClick = "onHome", tooltip = "Home" }, {
    ui.glyph({ name = "home", size = 16, color = "secondary", translateY = -1 }),  -- glyph ink sits 1px low
  })
  barWidget.render(ui.row({ gap = 10, align = "center" }, {
    home,
    ui.row({ gap = 6, align = "center", minWidth = 40 }, kids),
  }))
end

function onHome()
  noctalia.runAsync("noctalia msg panel-toggle control-center", function() end)
end

local function setIdle()
  phase = "idle"
  noctalia.setUpdateInterval(1000)
  render(1, 0)
end

local function want(cls, title)
  if cls == shown.cls and title == shown.title and phase == "idle" then return end
  pending = { cls = cls, title = title }
  if phase == "idle" then
    if shown.title == "" then          -- nothing on screen: just fade the new one in
      shown, pending = pending, nil
      phase, t0 = "in", noctalia.nowMs()
    else
      phase, t0 = "out", noctalia.nowMs()
    end
    noctalia.setUpdateInterval(16)
  elseif phase == "in" then             -- changed again mid-arrival: leave from here
    phase, t0 = "out", noctalia.nowMs()
  end
end

function update()
  if phase == "idle" then render(1, 0); return end
  local now = noctalia.nowMs()
  if phase == "out" then
    local x = math.min(1, (now - t0) / OUT)
    render(1 - easeIn(x), -SHIFT * easeIn(x))
    if x >= 1 then
      if pending then shown, pending = pending, nil end
      phase, t0 = "in", now
    end
  else
    local x = math.min(1, (now - t0) / IN)
    render(easeOut(x), SHIFT * (1 - easeOut(x)))
    if x >= 1 then setIdle() end
  end
end

-- Same window, new title (terminal tasks, browser tabs...): swap the text, no animation.
local function setInstant(cls, title)
  if phase == "idle" then
    if cls == shown.cls and title == shown.title then return end
    shown = { cls = cls, title = title }
    render(1, 0)
  elseif phase == "out" and pending then
    pending = { cls = cls, title = title }
  else                                   -- "in": update what is arriving
    shown = { cls = cls, title = title }
  end
end

local function splitFirst(s)
  local a, b = s:match("^([^,]*),(.*)$")
  return a or s, b or ""
end

local function refresh()
  noctalia.runAsync("hyprctl activewindow -j", function(r)
    if r.exitCode ~= 0 then return end
    local ok, w = pcall(noctalia.json.decode, r.stdout)
    if ok and type(w) == "table" and w.address then
      if w.address == activeAddr then setInstant(w.class or "", w.title or "")
      else activeAddr = w.address; want(w.class or "", w.title or "") end
    else
      activeAddr = ""
      want("", "")
    end
  end)
end

-- Hyprland sends "activewindow" (class,title) BEFORE "activewindowv2" (address), and also re-sends
-- "activewindow" when the focused window only renames itself. So remember the text, and decide on
-- the address: new address = focus moved = animate; same address = title change = instant.
local candidate = nil
local function norm(a) return (a ~= "" and ("0x" .. a:gsub("^0x", ""))) or "" end

noctalia.compositor.subscribe(nil, function(event, data)
  if event == "reset" then refresh(); return end
  data = data or ""
  if event == "activewindow" then
    local cls, title = splitFirst(data)
    candidate = { cls = cls, title = title }
    if cls == "" and title == "" then     -- nothing focused (empty workspace)
      candidate = nil; activeAddr = ""; want("", "")
    end
  elseif event == "activewindowv2" then
    local addr = norm(data)
    local c = candidate or { cls = shown.cls, title = shown.title }
    candidate = nil
    if addr == "" then
      activeAddr = ""; want("", "")
    elseif addr ~= activeAddr then
      activeAddr = addr; want(c.cls, c.title)
    else
      setInstant(c.cls, c.title)
    end
  elseif event == "windowtitlev2" then
    local addr, title = splitFirst(data)
    if norm(addr) == activeAddr then
      setInstant((pending and pending.cls) or shown.cls, title)
    end
  end
end)

refresh()
setIdle()
