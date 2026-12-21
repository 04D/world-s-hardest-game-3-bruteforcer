# World's Hardest Game 3 bruteforcer (`whg3bf`)

`whg3_data.dat` holds the five World's Hardest Game 3 levels. Unlike WHG1/WHG2, a WHG3 level is a
grid of rooms joined at their edges; keys open doors in other rooms, coins are spread over the
rooms, and the finish is a checkpoint in one room. The tool plans a room/key/coin order and then
searches each room-to-room leg frame by frame with the same Flash 11.4 hit tests as `whgbf`.

## Build

    ./build3.sh

This produces `src/whg3bf`. The build needs x86-64 and `-ffp-contract=off`, for the same
single-precision reasons as `whgbf`.

## Usage

    ./src/whg3bf info whg3_data.dat 1 900x600
    ./src/whg3bf plan whg3_data.dat 1
    ./src/whg3bf bf   whg3_data.dat 1 900x600 --max 6000 --path

Levels are `1`..`5`. `info` prints the room/key/coin/finish layout; `--room N` also lists that
room's coins and keys, and `wmap` prints its 24×36 wall tiles:

    ./src/whg3bf wmap whg3_data.dat 1 900x600 --room 3

### `bf` options

| Option | Meaning |
| --- | --- |
| `WxH` | window client size (default 900x600) |
| `--max N` | total frame budget (default 10000) |
| `--beam N` | beam width per frame (default 4096; `0` = no truncation) |
| `--plan N` | run only Stage-1 plan N |
| `--candidates N` | auto mode: try the best N plans (default 3) |
| `--exhaustive` | try every Stage-1 plan |
| `--no-deaths` | reject routes that touch an enemy |
| `--nocoins` | finish as soon as the goal is touched |
| `--path` | print the inputs and the solved jobs |
| `--quiet` | one line of output |

`--max` is the frame budget for the whole route. Each room-to-room job may use whatever is left
of it.

## How the search works

1. **Stage 1 (macro plan).** A breadth-first search over (room, position, key mask, coin-room mask)
   explores rooms with all enemies removed. It records where keys, coins, exits and the finish are
   reachable, and emits plans of the form
   `B2(coins) -> C2 -> C3 -> C2(coins) -> ... -> A3(coins)`. Plans are ranked by a wall-distance
   lower bound plus a penalty per room transition and per revisit, so the search tries the short,
   few-backtrack plans first. This stage deliberately ignores enemies, so its lower bound is
   admissible but not a promise that the plan is playable.
2. **Stage 2 (frame-exact jobs).** Each plan is expanded into explicit jobs
   (`L1:A2:B2:1`, `L1:C2:FINISH:1`, ...). A job starts from the exact state the previous job ended
   in and searches one game frame at a time with the 9 movement inputs. A state is (room, position,
   wall-jump flags, checkpoint, keys, coins, death fade, door cutscene, enemy frame). Identical
   states are merged.
3. **Guidance.** Each job builds a wall-distance field to its exit (and one per coin), so the beam
   ranks detours around walls correctly. A cell an enemy covers on every sampled frame (24 phases)
   is treated as a wall for the guidance field only; the exact step still decides whether the
   current frame is safe. This keeps a stationary enemy from blocking the straight line to a coin
   forever.
4. **Beam diversity.** When the next frame has more than `--beam` states, the search keeps the best
   state per coin mask, the best state per 25-pixel cell, and then fills the rest by score with a
   per-cell cap. Without the spatial slots the beam collapses onto one spot in front of an enemy
   and never finds the way around it. Dying or cutscene-frozen states pay a time penalty so they
   cannot crowd out live states.
5. **Verification.** Every route that is found is replayed from the level start. The result line
   prints `verified=1` only when that replay wins; `deaths=` is the replay's death count.

## Results

At 900×600, with deaths allowed, on the current data file:

| Level | Frame | Deaths | Verified | Stage-1 lower bound |
| --- | --- | --- | --- | --- |
| 1 | 3065 | 1 | yes | 1439 |

Level 1 uses the plan `A2 -> B2 -> C2 -> B2 -> B3 -> B2 -> B1 -> B2 -> C2`. The first version of
this search could not solve level 1 at all: the enemy-blind heuristic sent every beam state at the
B1 checkpoint straight into a stationary enemy, and all detours were pruned. The enemy-aware
guidance field and the spatial beam slots fix that. The `--beam` width and the Stage-1 plan ranking
still trade speed for quality; a wider beam or `--exhaustive` can find shorter routes but takes
longer.

Levels 3–5 have 198, 253 and 795 coins, so they need a much larger `--max` and are correspondingly
slower. The planner's coin-room mask is a `uint32_t`, which limits it to the first 32 rooms; all
five levels fit.

## Caveats

- The search is a beam search, not an exhaustive BFS. It is exact only with `--beam 0`, which is
  usually far too large for a whole level.
- Stage 1 ignores enemies, so it can produce a plan whose rooms are unreachable in practice. Use
  `--exhaustive` or `--plan N` to try other plans.
- The `--max` budget is a total frame count, not a per-room limit. A route that needs more frames
  than the budget reports no route, even if every room was solved.
