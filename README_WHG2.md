# World's Hardest Game 2 (TAS mod v1.5)

`whg2_data.dat` holds all 50 levels of `whg2TASv1.5.swf`. The same `whgbf` / `whgbf_gui.exe` handle it;
the game is read from the data file (in the app, pick **Game → World's Hardest Game 2**).

    whgbf bf whg2_data.dat 19 700x500 500h 501hd 1000w --path
    whgbf bf whg2_data.dat 33 640x480 --quality high      # HIGH only (no q presses)
    whgbf bf whg2_data.dat 24 700x500 --respawn-check1    # respawn like the TAS mod does
    whgbf bf whg2_data.dat 44 749hdl                      # every hidden width for height 749 (LOW and HIGH)
    whgbf bf whg2_data.dat 44 700-760hdl/2                # the same for every 2nd height from 700 to 760
    whgbf bf whg2_data.dat 19 700x500 --doors exact       # full door animation instead of the simplified doors

Resolutions: `WxH`; `<H>h` (bars left/right); `<H>hd` (the width hidden at HIGH, which is hidden at LOW too);
`<H>hdl` (every hidden width: the LOW stretch range is 4× wider, so 3–5 widths per height; the HIGH one is
labelled `hd`, the LOW-only ones `hdl`); `<W>w` (bars top/bottom). Ranges `A-B` with any suffix; `/N` takes every
Nth value (`480-520hd/2` = heights 480, 482, …).

`--path` prints the inputs (`RD` = HIGH, `rd` = LOW, `*` = dead) and a **recording** line in the TAS
mod's own format (`up,down,left,right,x,y,quality` per frame). Paste it into the mod's recording box,
click outside the box, press **N** to load it into the current level, then **Z** for playback.
In the app, **Copy route inputs** copies both.

## The game model

One frame, as the mod plays a recording back (`onPlayerEnterFrame` and the clip scripts):

1. Start of frame: the player's checkpoint chain (`if / else if`, one step per frame) and the finish test
   (`hitTest(checkN) && currentCoins == coins[level]`) on the position after the previous frame.
2. Dead: `_alpha -= 4` for 24 frames, then respawn: keys back, doors to frame 1, R coins (and S coins unless
   the player's checkpoint is check2) put back. The respawn frame also moves.
3. Alive: quality ← the frame's recorded quality, move 3 px, **8 sequential wall pushes**
   (±(w/2 − 3) on x, then y, then ±(w/2 − 4.5) on x, then y), enemies step, **9-point enemy test**
   (centre, sides, corners; w = `_width` = 18.5 px).
4. Coin scripts (need `moveReady`, so nothing is collected on a death frame) and key scripts (start the door).
   A door plays frames 2..26 on the following frames; frame 26 is empty.

The search state is (lattice cell, checkpoint, door frames, coins held) per frame; each frame offers the
9 moves × 2 qualities. The first frame a state finishes is the optimum (same bounds and pruning as WHG1).

## Deathend (its own result)

The finish test at the start of a frame does not check whether the player is alive, so a frame that reaches the
finish with every coin while an enemy hits still completes the level (the death is never counted). When that is
faster than the clean route, the result has a second line / row: `deathend frame N` on the command line (with
its own inputs and recording under `--path`), and a row "`<resolution> deathend`" under its resolution in the
app, which you can select, watch and copy like any other. `w2sim` counts such a finish too. The coins must be
held before that frame (the death frame collects nothing). With more than 16 coins the deathend search only
compares the tracked coins, so a deathend there may not be the fastest one.

## Search speed

The search is exact (the first frame found is the optimum) except for the simplified doors, which are checked.

- **Stationary enemies** (same shape and matrix on every frame, e.g. 165 of L36's 177) are hit-tested once per
  cell for the whole search, and the lower bound treats the cells they cover as walls (landing there is a death
  on every frame).
- **Moving enemies** are grouped by the cycle of their timeline slot (container frame, child frame). Those
  cycles are short (19–288 frames) even when the whole layer's cycle is thousands of frames, so each group's
  hits are cached per (cycle phase, cell) and reused every lap. The frame's hit is the OR over groups, so this
  is exact.
- **Doors (simplified, every level with keys except L32):** a door is a wall until its key is taken, then it is
  gone; coins only count once every key is taken, and the lower bound runs through the missing keys first. This
  drops the 26-frame door animation from the search state. Every route found this way is replayed with the real
  animation; if a position or a death differs, the level is searched again with exact doors and the result
  says so. L32 always uses exact doors; `--doors exact` (app: **Mode → Exact doors**) forces them anywhere.
- **Many coins:**
  - Coins that are always collected together with another coin (every cell touching one also touches the other)
    need no state of their own.
  - Lower bounds: an exact tour over the coins up to 18 tracked coins, a tour over 16 coin groups beyond that,
    and a tour over a well-spread sample of the coins (better when coins sit close together).
  - Levels with more than 16 coins track only the coins a route misses, in rounds. Of two otherwise equal states
    the one holding more coins (tracked or not) is kept, and of the routes finishing on the optimal frame the one
    taking the most coins is used, so a round often already takes every coin.
  - A search with a frame target that finds nothing raises the lower bound to the smallest frame count it had
    to cut, so the next target is just above it.
- **Deaths:** the respawn bound counts the frames to reach a checkpoint before respawning there.
- **Threads:** one search uses the threads left over after one per resolution (`--threads N` on the command
  line, the **Threads** box in the app). A single resolution runs on all of them; the result is the same for
  any thread count.

## Flash at LOW quality (measured, fitted, and decompiled)

| | HIGH | LOW |
| --- | --- | --- |
| Device grid | ¼ px (aa = 4) | whole pixels (aa = 1) |
| Strokes ≤ 3 units | — | one-sided integer offsets, straight joins (FUN_0060540f / FUN_006055db) |
| Stroke hinting | W = 4/12 centres, W = 8 edges | none |
| Stretch ("hidden") rule | d = f32(W/SW)·SH − H; stretched when −1/aa < d < 2/aa | same formula, aa = 1, so ~4× wider |
| Letterbox offset | ⌊(W − ⌊SW·k + ½⌋)/2⌋, 0 when stretched | ⌊W/2⌋ − ⌊k·SW/2⌋ (double), also when stretched |

The stretch rule is one formula for both qualities and both games: it reproduces the WHG1 rule
(W = ⌊1.375H + 0.625⌋) on 9,625 sizes and all 360 WHG2 sweep captures (180 sizes × 2 qualities).

Other WHG2-specific findings:
- **Edge cache (TA), as in WHG1:** an enemy's `hitTest` uses the edges built when it was last drawn (state t−1),
  gated by its shape device bounds from the current matrix (state t), decompiled from fp.exe 0x004b4bd0:
  the edge bounds (path box) through the matrix (exact box of the 4 corners), padded on every side by
  (len(2m) + 1) / 2 where m is the stroke margin (shape bounds − edge bounds, 30 twips for the enemies) and
  len(n) = |M·(n, n)| / √2; then xmax and ymax + (aa + 1) / 2. **If the matrix is rotated or skewed, Flash first
  multiplies the margin by 142/100 (≈ √2)** to leave room for a rotated stroke box, which is why rotating
  enemies reach further than their rotated outline.
- **Quality switch:** the real game (speedrun mod) changes `_quality` only from key/mouse events, i.e. between
  frames; the TAS mod sets the next frame's quality at the end of each frame-advance step (and on `q`). Either way
  the change lands before the render, so a switch frame is **also TA**: last frame's shapes, rebuilt at the new
  quality, gated by the current box. Measured with real key presses: 87 of 87 switch frames exact.
  (Session 2's "fresh on a switch frame" rule was wrong; it came from a harness that set the quality inside the
  frame script, which neither game does, and it let routes escape a HIGH death by switching to LOW.)
- **Miter joins:** WHG2 shapes are DefineShape4 with LINESTYLE2 miter joins (limit 3). Implemented from
  FUN_00604bc0 (x87 float code); round joins remain where hinting breaks a corner, as Flash does.
- **Masks:** door slots in L19 use `clipDepth` masks; a masked shape only hits inside its mask, a mask never hits.
- **Bounding-box gate (fresh edges):** the gate covers the edges as built (hinted strokes can pass `shapeBounds`).

Validation (every window pixel against the projector, 0 mismatches):
- **Walls, HIGH and LOW:** levels 1–10 at 700×501; levels 4, 15, 19, 33, 45 and 49 at 700×500, 1000×714,
  640×480, 1280×720 and 525×376; L1 at 6 more sizes picked for unusual LOW offsets.
- **Enemies, HIGH and LOW** (enemy steps 0 and 7, and across a quality switch): L1 at 700×501; L19 and L33
  at 640×480 and 525×376; L45 at 640×480; L49 at 640×480, 1000×714 and 525×376.
- **Enemy edge cache (TA):** every pixel around every enemy, captured with the enemies stepped by script as in
  the mod's frame advance: L1 at 700×500, 1052×749, 640×480 and 525×376 and L44 at 700×500, HIGH and LOW,
  steps 2–16, and **all 50 levels at 1052×749**, steps 2–7: 0 mismatches (including the rotating enemies of
  L14, L24, L32, L36, L42, L43, L45 and L50).
- **Quality switch from a key event:** L1 (300 frames, 46 switches) and L44 (80 frames, 41 switches) at 700×500,
  enemies stepped every frame and `_quality` toggled by real key presses: every switch frame matches TA at the new
  quality, 0 mismatches.
- **End to end** (mod frame advance as the mod does it: recording loaded into the level, `gotoNextFrame` per frame,
  the mod's own end-of-frame key/quality update; 0 deaths, level finished): your L44 route at 1052×749 LOW (548);
  bruteforced L44 at 749h 548 (99 LOW frames; LOW only also 548); L1 93, L3 333, L4 286, L7 41 and L19 771 (277 LOW frames; doors, masks, checkpoints) at 700×500.
  Session 2's mixed routes (L44 520, L1 91, L3 322) die on a HIGH frame (58, 58, 48) as the fixed model predicts.
  The finish is detected on the frame after the last move, so a recording needs one more frame after the route's
  last input.

## Results at 700×500 (all coins, deaths allowed)

Frame = the bruteforcer's frame (the game shows one more); LOW = frames on LOW quality; s = seconds for the search
on one thread of a 2.8 GHz Xeon (two levels at a time); before = the same search before the speed-ups (stopped at
300 s). Every route was replayed with `w2sim` (TA enemies, exact doors, all coins) and finishes on its frame; the
frames equal the earlier exact searches wherever those finished. No route needs a death.

| L | frame | LOW | s | before | L | frame | LOW | s | before |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 93 | 1 | 0.5 | 1.1 | 26 | 548 | 20 | 1.8 | 16.5 |
| 2 | 79 | 0 | 0.5 | 1.1 | 27 | 523 | 11 | 8.5 | 9.2 |
| 3 | 333 | 40 | 0.8 | 1.6 | 28 | 89 | 0 | 0.4 | 0.6 |
| 4 | 286 | 4 | 1.9 | 9.0 | 29 | 225 | 6 | 1.4 | 4.7 |
| 5 | 343 | 8 | 5.8 | 8.5 | 30 | 207 | 2 | 1.2 | 2.5 |
| 6 | 312 | 5 | 0.7 | 1.6 | 31 | 411 | 11 | 2.6 | 10.5 |
| 7 | 41 | 1 | 0.3 | 0.4 | 32 | 287 | 3 | 22.8 | 82.9 |
| 8 | 127 | 9 | 1.1 | 2.3 | 33 | 262 | 11 | 1.0 | 4.4 |
| 9 | 161 | 10 | 0.6 | 1.4 | 34 | 177 | 1 | 0.5 | 6.9 |
| 10 | 299 | 5 | 3.0 | 8.4 | 35 | 160 | 2 | 0.7 | 0.8 |
| 11 | 121 | 2 | 1.4 | 1.2 | 36 | 515 | 12 | 1.1 | 28.8 |
| 12 | 235 | 2 | 1.2 | 2.0 | 37 | 502 | 115 | 3.1 | 29.0 |
| 13 | 133 | 1 | 0.7 | 0.9 | 38 | 220 | 1 | 0.9 | 1.4 |
| 14 | 205 | 2 | 2.3 | 3.7 | 39 | 158 | 8 | 0.7 | 1.4 |
| 15 | 353 | 6 | 1.8 | 8.1 | 40 | 321 | 0 | 13.5 | >300 |
| 16 | 139 | 61 | 1.0 | 1.4 | 41 | 288 | 1 | 2.0 | 3.1 |
| 17 | 218 | 6 | 2.7 | 2.0 | 42 | 325 | 2 | 1.0 | 4.3 |
| 18 | 428 | 15 | 4.6 | 9.3 | 43 | 220 | 4 | 3.7 | 6.5 |
| 19 | 771 | 123 | 72.5 | >300 | 44 | 558 | 27 | 1.6 | 18.2 |
| 20 | 160 | 9 | 1.8 | 1.8 | 45 | 663 | 28 | 112.6 | >300 |
| 21 | 367 | 22 | 5.5 | 16.4 | 46 | 221 | 4 | 5.9 | 81.6 |
| 22 | 388 | 83 | 4.8 | 10.5 | 47 | 240 | 6 | 1.2 | 10.9 |
| 23 | 139 | 1 | 0.3 | 0.6 | 48 | 192 | 12 | 3.7 | 12.0 |
| 24 | 449 | 69 | 9.3 | 48.4 | 49 | 300 | 4 | 1.2 | 2.3 |
| 25 | 248 | 12 | 1.0 | 3.4 | 50 | 162 | 5 | 2.4 | 8.8 |

With more threads one search gets faster: on two threads L46 takes about half the time.

## Assumptions (please correct)

1. **Respawn point.** The mod's `onPlayerEnterFrame` reads an unqualified `currentCheck`, which resolves to
   `_root.currentCheck` = check1, so in the mod a death always respawns at check1. The bruteforcer assumes the
   real game (the player's checkpoint); `--respawn-check1` / the app checkbox models the mod instead.
   Only L19, L24, L26 and L29 have more than one checkpoint state.
2. **Clip event order.** The player's script runs before the coin and key scripts (newest-first order), so
   coins and keys see the position after this frame's move, and a coin touched on a death frame is lost.
3. **Pausing** is not modelled. Quality comes only from the recording.
4. **Player size** 18.5 × 18.5 px from the player sprite bounds (−180..190 twips).
5. Levels with many coins track only the coins a route misses (added back until the route takes all), as in WHG1.
6. **Simplified doors** (all key levels except L32): every route is checked against the real doors, so it is
   always valid, but the search does not look at routes that take a coin before every key is taken. At 700×500
   this costs nothing: L4, 15, 18, 21, 22, 24, 34 and 37 give the same frame as the exact-door search, and L19
   the same 771 as before. Use `--doors exact` / **Exact doors** to be sure on another resolution.
