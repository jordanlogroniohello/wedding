---
name: Sprite animation workflow
description: How to create sprite animations - use Ludo AI grid, convert to horizontal strip, animate with CSS steps()
type: feedback
originSessionId: 1e48194d-0dec-4d49-a994-16830b4eb208
---
Sprite sheet animation workflow that works:

1. Generate sprite grid from **Ludo AI** (ludo.ai) — exports as grid (e.g., 6x6) with exact frame size noted
2. Convert grid to **horizontal strip** using ImageMagick: extract each frame, resize to uniform size, `+append`
3. Animate with pure **CSS `steps(N)`** on a horizontal strip — this is bulletproof
4. Frame size from Ludo's "Export Frame Size" is the actual per-frame dimensions

**Why:** Grid-based CSS sprite animation is unreliable (math issues with non-integer frame sizes, background-position drift). Horizontal strip + `steps()` always works.

**How to apply:** Always convert sprite grids to horizontal strips before using. Never try to animate directly from a grid with CSS or JS background-position grid math.
