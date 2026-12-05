--!nonstrict
-- Stat bars: one pill of thin horizontal bars.
--   mode = "sys" -> CPU / RAM / swap      mode = "gpu" -> GPU / VRAM
-- Data comes from Noctalia's own system monitor (NVML for the GPU), no extra processes.
-- Hover: exact numbers. Click: btop.

local mode = noctalia.getConfig("mode") or "sys"
local barW = noctalia.getConfig("bar_width") or 28
if mode == "gpu" then noctalia.setGpuMonitoring(true) end
noctalia.setUpdateInterval(1000)

local GLYPH = { cpu = "cpu", ram = "device-sd-card", swap = "arrows-exchange", gpu = "device-desktop", vram = "stack-2" }

local function pct(used, total)
  if used == nil or total == nil or total <= 0 then return nil end
  return 100 * used / total
end

local function read()
  local s = noctalia.systemStats()
  if s == nil then return {} end
  if mode == "gpu" then
    local g = s.gpu or {}
    return {
      { "gpu",  "GPU",  g.usagePercent },
      { "vram", "VRAM", pct(g.vramUsedBytes, g.vramTotalBytes) },
    }
  end
  local sw = s.swap or {}
  return {
    { "cpu",  "CPU",  s.cpu and s.cpu.usagePercent },
    { "ram",  "RAM",  s.ram and s.ram.usagePercent },
    { "swap", "Swap", pct(sw.usedMb, sw.totalMb) or 0 },
  }
end

function update()
  local items, tip, vertical = {}, {}, barWidget.isVertical()
  for _, it in ipairs(read()) do
    local key, name, v = it[1], it[2], it[3]
    local p = math.max(0, math.min(1, (v or 0) / 100))
    local hot = (v or 0) >= 90
    table.insert(items, ui.row({ gap = 4, align = "center" }, {
      ui.glyph({ name = GLYPH[key], size = 14, color = hot and "error" or "on_surface_variant" }),
      ui.progress({ progress = p, width = barW, height = 6, radius = 3,
                    fill = hot and "error" or (key == "swap" and "tertiary" or "primary"),
                    track = "outline_variant" }),
    }))
    table.insert(tip, string.format("%s %s", name, v and string.format("%.0f%%", v) or "--"))
  end
  local container = vertical and ui.column or ui.row
  barWidget.render(container({ gap = 10, align = "center", tooltip = table.concat(tip, "   ") }, items))
end

function onClick()
  noctalia.runAsync("uwsm app -- ghostty --class=dev.btop --title=btop -e btop --force-utf")
end
