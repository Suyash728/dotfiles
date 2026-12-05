#!/usr/bin/env python3
"""Render ~/Desktop/Hyprland-Keybinds.md as side-by-side columns (Super+F1).
The .md stays the source: every '## Section' + its '| key | action |' table becomes one box."""
import os, re, shutil, sys, textwrap

SRC = os.path.expanduser("~/Desktop/Hyprland-Keybinds.md")
def rgb(h): return "\x1b[38;2;%d;%d;%dm" % tuple(int(h[i:i+2], 16) for i in (1, 3, 5))
PINK, PURPLE, FG, DIM, BOLD, RST = rgb("#eeb8cb"), rgb("#cbbeff"), rgb("#e6e1e6"), rgb("#8a838c"), "\x1b[1m", "\x1b[0m"
MIN_COL, GAP = 42, 4

def parse(text):
    title, intro, secs = "", "", []
    for line in text.splitlines():
        if line.startswith("# "): title = line[2:]
        elif line.startswith("## "): secs.append((line[3:], []))
        elif line.startswith("|") and secs:
            cells = [c.strip() for c in line.strip("|").split("|")]
            if len(cells) < 2 or set(cells[0]) <= set("-: ") or cells[0] in ("Keys", "Type", "Where"):
                continue
            secs[-1][1].append((cells[0], " | ".join(cells[1:])))
        elif line.strip() and not secs: intro = line
    return title, intro, secs

clean = lambda s: re.sub(r"(?<!\w)\*([^*]+)\*(?!\w)", r"\1", s.replace("`", ""))

def box(name, rows, w):
    kw = min(max(len(clean(k)) for k, _ in rows), w // 2)
    out = [f"{PINK}{BOLD}▍ {name}{RST}", ""]
    for k, a in rows:
        keys = textwrap.wrap(clean(k), kw) or [""]
        acts = textwrap.wrap(clean(a), max(10, w - kw - 2)) or [""]
        for i in range(max(len(keys), len(acts))):
            kk = keys[i] if i < len(keys) else ""
            aa = acts[i] if i < len(acts) else ""
            out.append(f"{PURPLE}{kk:<{kw}}{RST}  {FG}{aa}{RST}")
    out.append("")
    return out

def vis(s): return len(re.sub(r"\x1b\[[0-9;]*m", "", s))

def layout(secs, cols, n):
    w = (cols - GAP * (n - 1)) // n
    boxes = [box(name, rows, w) for name, rows in secs if rows]
    # Keep the file's order: fill column 1 top-down, then 2, ... aiming for equal heights
    target = sum(len(b) for b in boxes) / n
    columns, cur = [[]], 0
    for b in boxes:
        if cur and cur + len(b) / 2 > target and len(columns) < n:
            columns.append([]); cur = 0
        columns[-1].extend(b); cur += len(b)
    return w, columns


def main():
    size = shutil.get_terminal_size((200, 50))
    cols, rows = size.columns - 2, size.lines - 3   # title line, blank, less prompt
    title, intro, secs = parse(open(SRC).read())
    nmax = max(1, (cols + GAP) // (MIN_COL + GAP))
    # fewest columns that fit without scrolling (wider = less wrapping); else as many as fit
    for n in range(1, nmax + 1):
        w, columns = layout(secs, cols, n)
        if max(len(c) for c in columns) <= rows:
            break
    height = max(len(c) for c in columns)
    print(f" {PINK}{BOLD}{title}{RST}   {DIM}{clean(intro)}{RST}\n")
    for i in range(height):
        parts = []
        for c in columns:
            s = c[i] if i < len(c) else ""
            parts.append(s + " " * (w - vis(s)))
        print(" " + (" " * GAP).join(parts).rstrip())


if __name__ == "__main__":
    sys.exit(main())
