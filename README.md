# whgbf — World's Hardest Game 1 and 2 bruteforcer with exact Flash resolution simulation

**World's Hardest Game 2** (the TAS mod, with LOW/HIGH quality switching) is covered in
[README_WHG2.md](README_WHG2.md), **World's Hardest Game 2.1** (60 levels and the tutorial) in
[README_WHG21.md](README_WHG21.md), and **World's Hardest Game 3** (the multi-room game) in
[README_WHG3.md](README_WHG3.md). Everything below is about World's Hardest Game 1.

This is a C++ rewrite of `whg1_level_bruteforce_v4.2`. Wall and enemy collisions are computed the way
Flash Player 11.4 (WIN 11,4,402,287 projector, quality HIGH) computes them at any window size. That
includes sizes larger than any monitor you have.

## Windows app (`whgbf_gui.exe`)

Keep `whgbf_gui.exe`, `whg_data.dat`, `whg2_data.dat` and `whg21_data.dat` in the same folder, then double-click the exe. **Game** switches between the three data files (WHG, WHG2, WHG2.1).

1. **Pick the level, mode and resolutions.** Mode is Normal or Backwards (WHG2: Simple doors or Exact doors,
   see README_WHG2), plus the No coins and Allow deaths checkboxes. Resolutions use the same forms as the command line, for example
   `484hd 444h 700x498 400-1061h`. Leave **Target** blank; the result is still the optimum. Then press **Run**.
2. **Read the results.** Each resolution fills in its row as it finishes. Click a column header to sort,
   for example by Frame. The list refreshes 5 times a second, and the searches run at below-normal priority,
   so the window stays responsive even with every core busy. **Stop** cancels the run. Columns size themselves to their longest text (the list
   scrolls sideways); drag the gap between the left panel and the view to widen the list, double-click it to
   go back to the automatic width.
3. **Watch a route.** Click a row to replay its route over the level at that window size:
   - **Hitboxes:** grey is walls, dark blue is the enemy hitbox as tested on that frame, and light blue
     is the enemy as drawn. Yellow is coins, green is checkpoints and the finish, and red is the player.
   - **Trail:** the route already travelled is a bright red line with a dot per frame when zoomed in; the rest of the route is a faint line.
   - **Probe dots:** these show the 4 wall probes and 5 enemy probes; magenta means a hit.
   - **Pixels:** every pixel is what Flash's `hitTest` returns at that window pixel.
4. **Navigate.** Use Play, the step buttons or the slider, or the ←/→/Space keys. The mouse wheel zooms,
   dragging pans, and **Fit** resets the view. The line under the view shows the window pixel under the
   mouse, its stage coordinate, and whether it hits a wall or an enemy.
5. **Other buttons:**
   - **Preview** shows the first resolution in the list without running a search.
   - **Copy route inputs** copies the selected route's inputs (`RD R - LU ...`, one per frame).
   - **Export CSV** saves all rows.

## Build

    ./build.sh          # g++ -O2 -ffp-contract=off -std=c++17 flash.cpp level.cpp bf.cpp whg2.cpp bf2.cpp main.cpp -o whgbf -pthread
    ./build3.sh         # the WHG3 tool: flash.cpp level.cpp whg2.cpp whg3.cpp bf3.cpp main3.cpp -o whg3bf -pthread

`whgbf.exe` is the command-line Windows build and `whgbf_gui.exe` is the app (MinGW, static, no install). It gives identical output to the Linux
build. To build it yourself:
`x86_64-w64-mingw32-g++ -O2 -ffp-contract=off -msse2 -mfpmath=sse -std=c++17 flash.cpp level.cpp bf.cpp whg2.cpp bf2.cpp main.cpp -o whgbf.exe -static -pthread`.
With MSVC, use x64 and `/fp:strict`. The app is built from `gui.cpp` in place of
`main.cpp`, plus `gui.rc` (`windres gui.rc -O coff -o gui_res.o`), with `-mwindows -lcomctl32 -lcomdlg32 -lgdi32`.

The build needs x86-64. `-ffp-contract=off` is required: Flash uses plain single-precision float
math, and fused multiply-add changes the rounding.

## Data

`export_swf.py <swf.xml> <frame1 DoAction.as> <out.dat>` turns an FFDec 18 `swf2xml` export into the
data file. `whg_data.dat` was made from the bruteforcer SWF. It contains the shapes, sprite
timelines, all 30 levels, and the tables `coins`, `bruteforceTimes`, `targetTimes` and `coinOrders`.

## Usage

    whgbf bf    whg_data.dat 26 700x498 618h 618hd 1400w 400-1061h --path
    whgbf swf   whg_data.dat 26 554x402            # replica of the SWF's algorithm, for comparison
    whgbf wmap  whg_data.dat 1 1000x600            # wall map in the capture-mod format
    whgbf info  whg_data.dat 26 618hd

Resolutions can be given in these forms:

| Form | Meaning | Window used |
| --- | --- | --- |
| `WxH` | exact window client size | W×H |
| `<H>h` | height-limited | W = hd(H) + 1; the width does not affect results |
| `<H>hd` | hidden | W = floor(1.375·H + 0.625) |
| `<W>w` | width-limited | a tall window; the height does not affect results |
| `a-b` and `a-b/step` | a range of any of the above | — |

Options:
- `--backwards`, `--nocoins`, `--no-deaths`: see Modes below.
- `--target N`: drop states that cannot finish by frame N. This only saves memory; the result is still optimal if one exists.
- `--max N`: stop after N frames. The default is 3000.
- `--threads N`: threads to use (default: all). Resolutions run in parallel; in WHG2 the threads left over
  (for example all of them for a single resolution) speed up each search.
- `--path`: print the inputs of one optimal route.
- `--quiet`: one line per resolution.

## What `bf` computes

The search runs one game frame at a time, from check1, in the same order as the TAS tool
(`gotoNextFrame`):

1. Move by 3 px on each axis (9 choices, including standing still).
2. `wallCheck`: four `walls.hitTest(.., true)` probes at ±6 px. The x pushes happen first; the y
   probes then use the updated x.
3. Step the enemies (container, then every child; wrap with `gotoAndStop(1)`).
4. `enemyCheck`: five probes, the centre and ±9 px. Enemies are tested with the edges of the frame
   that was last drawn and the bounding boxes of the new frame. This is how Flash caches them.
5. Coins: the player's bounding box overlaps the coin's (`coin.hitTest(player)`).
6. Finish: the bounding box overlaps the last checkpoint and `currentCoins == coins[level]`.

A state is (position, set of coins collected) at a frame. The game is deterministic given the frame,
so two states with the same position and the same coins can be merged. A state with a superset of
another's coins at the same position replaces it. When a level needs fewer coins than it has (L9),
masks are kept exactly. The first frame at which a state finishes without touching an enemy is the
optimum.

Pruning only removes states that provably cannot finish: either the finish is unreachable, or a
`--target` is given and a lower bound exceeds it. The lower bound is a reverse breadth-first distance
with no enemies, plus an exact shortest tour over the remaining coins.

## Modes: backwards, no coins, deaths

**Backwards** (`--backwards`, or Mode → Backwards in the app) follows `whg1_level_bruteforce_backwards`:
- **Start and finish:** start on the last checkpoint and finish on check1 with all coins.
- **Respawn:** a death respawns on the last checkpoint.
- **Walls:** the player may not step further into a wall than where it started (depth must never
  increase). The L23 start is inside the wall, so you may walk out of it but not along it.

**No coins** (`--nocoins`) finishes as soon as the goal is touched and ignores coins. It can be combined
with backwards.

**Deaths** are on by default; `--no-deaths` or the app checkbox turns them off. They are modelled as the
speedrun version plays them:
1. On the death frame the player is hit by an enemy.
2. Checkpoints are registered first: `doCheckpoints` runs at the start of the next frame, so dying while
   touching a checkpoint counts.
3. The fade then lasts 24 frames (alpha 100 → 0 in steps of 4; Flash stores alpha in 1/256 steps, so it is ≤ 0 after 24, measured). All coins are lost.
4. On the next frame the player is placed on the current checkpoint and moves in that same frame.

The respawn point can be on a different 3 px alignment from the start, so the search keeps one lattice
per checkpoint alignment. Routes show dead frames as `*` in the inputs, and the app draws the player
faded.

Results at a sample of sizes:
- **L12 forwards:** deaths save frames at 560w and 630w (465 instead of 466) and at 760w (464 instead
  of 466). The route dies on check2 to change alignment.
- **L17 backwards:** the start is trapped between two enemies, so every route dies once. At 550×400 it
  is 570 frames with 1 death.

## Coins in L18 and L23

The bruteforcer SWF removed coins: L18 had 20 of its 67 and L23 had 4 of its 36. `whg_data.dat`
puts all of them back from the speedrun version (`whg1speedrun_v10_beta.swf`). Its walls, enemies,
checkpoints and player are identical to the bruteforcer's on every level. `COINS` holds the
speedrun's required counts; the SWF's own counts are kept as `SWFCOINS` for `swf` mode.

To avoid branching on coins that every good route collects anyway, the search tracks only a starting
set of coins (`COINSET` in the data file):
- L18: 25 coins — the SWF's 20, plus 20, 24, 27, 58 and 59.
- L23: 29 coins.

A route found this way is then checked against all coins. If it misses any, they are added and the
search runs again. The final route therefore collects every coin and is optimal for the full game.
The results list shows how many coins were searched, for example "searched 25/67 coins".

How this compares, at three sizes:
- **Timing:** about 1 s per size for L18, against 15 s with all 67 coins tracked.
- **Results:** identical to the all-coin search, on 7 L18 sizes and 7 L23 sizes.

With all coins, L23 is 212 (the `bruteforceTimes` value) instead of 183, and L18 goes from 166 to 167
at most sizes.

The data file is rebuilt with
`export_swf.py sr.xml DoAction.as sr.dat 115` and then
`merge_coins.py whg_bf_v42_l26.dat sr.dat whg_data.dat coinsets.txt`.

## Differences from the SWF

| SWF behaviour | Effect | whgbf |
| --- | --- | --- |
| Coin touch is detected by testing the player's 4 corner points against the coin's box. | Touches where the boxes overlap but no corner is inside are missed. These are positions within 2.5 px of the coin's centre lines. | Exact box overlap, as in the game. |
| Distances skip `validPositions` cells (cells with walls on 2 or more of the 4 sides at 6 px). | The estimate can be too high, so the culling `ttf + t <= target` can remove valid routes. | Distances over every cell; the estimate never exceeds the true distance. |
| Only the coin orders listed in `coinOrders` are searched, and only the next coin in the order can be collected. | Routes using other orders, or picking up coins early, are never found. | All orders; coins are collected whenever they are touched. |
| L2 order is `[[0.1]]`. | Nothing is ever found on L2. | Not used. |
| L9: there are 2 coins and one is needed; the SWF uses orders `[0,2]` and `[1,2]`. | A route that touches both coins (count 2 ≠ 1, so it cannot finish) can be reported as valid. | Coin count is tracked exactly. |
| Lattice is 184×134 from x = 0. | None in practice. | Same lattice, with margins. |

The `swf` mode reproduces all of the SWF's behaviour, including its `targetTimes[resIndex]` target.

## Validation against the real projector

- **Wall maps:** 52 window sizes (24 hidden) × 30 levels, every window pixel. 0 mismatches.
- **Enemy matrices:** L1 at 40 sizes, 73 frames each. 0 mismatches.
- **Enemy hit tests:** 368,640 rays measured in the TAS order. 0 mismatches.
- **Real bruteforcer SWF in the projector (L26):**
  - 554×402: 471, orders 0 and 2.
  - 553×401: 472, order 4.
  - 551×400: 473.
  - 700×498: 474.
  - 569×413 and 564×413: no route at or under the table target of 472.

  The `swf` mode matches all six exactly.
- **`swf` vs `bf`:** on 115 sampled L26 sizes, and on every level at 550×400, `bf` is never worse.

## L26 sweep

`l26_sweep.csv` has every height size 400–1061h, width size 550–1459w and hidden size
400–1061hd (2,234 sizes). For each it gives the optimum, the coin orders that reach it, and the SWF's
table value.

- Best is **464 at 484hd (666×484)**, the only size that reaches the `bruteforceTimes` value.
- Next is 469 at 444h and 444hd.
- Compared with the table entry each size maps to, 1,926 sizes match it, 247 beat it and 61 fall
  short of it.
- Of the 61 that fall short, 49 share their table slot with a neighbouring size that reaches the
  value. The resIndex formula maps several sizes to one slot.
- The other 12 are values even the SWF cannot reach. This was checked in the real projector at
  569×413 and 564×413.
- Of the 247 that beat the table, every one checked with `swf` mode was also found by the SWF
  itself. So the table is simply out of date (for example, the 486 and 487 entries).
