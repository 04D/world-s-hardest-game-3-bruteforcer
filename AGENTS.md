# WHG3 bruteforcer — working notes

## Build and run

```sh
cd src && sh build3.sh          # -> src/whg3bf
./src/whg3bf plan whg3_data.dat <level>
./src/whg3bf bf whg3_data.dat <level> 900x600 --plan 0 --max 15000 --beam 4096
```

`bf` runs the two-stage planner. Stage 1 enumerates room/key/coin macro plans;
Stage 2 searches each room-to-room job frame-exactly with a beam. `--plan N`
restricts Stage 2 to one Stage-1 plan. `--state-out FILE` saves the exact
`State3` after every solved job; `--state-in FILE --start-job N --max-jobs K`
resumes a long plan from that state. Partial runs skip end-to-end replay
verification.

Useful debug env vars:

* `WHG3_TRACE=1` — Stage-1 `exploreRoom` traces (very verbose; avoid with `bf`).
* `WHG3_BEAM_TRACE=1` — per-50-frame Stage-2 beam trace (best score/position).
* `WHG3_FIELD_TRACE=1` — wall-distance field sanity values for each job.
* `WHG3_OBJ_TRACE=1` — room object names while parsing.

Pipe through `stdbuf -oL` when redirecting to a file; otherwise `printf`
output is block-buffered and looks stalled.

## Stage-2 invariants (learned the hard way)

* The beam heuristic must make one uncollected objective worth more than any
  exit distance. Current weights: `remCoins*1000`, `remKeys*2000`. With
  `remCoins*200` the beam parked an 8/9-coin state next to the last coin and
  never left the pocket (Level 2 A1).
* The `sseen` dedup set must be cleared every frame. The state hash includes
  `enemyFrame`, so keeping it across frames accumulates millions of dead keys
  and exhausts memory.
* The trace only stores `{parent, move}`; compact it to the ancestor paths of
  the surviving beam after every frame. Otherwise it grows with every expanded
  node for the whole segment.
* Keep several enemy phases per spatial cell (`enemyFrame & 63`). One state per
  cell discards the "wait for the patrol" lines and the beam walks into the
  same enemy forever.
* Key targets are collected before coins: the heuristic follows a reachable key
  field first and only falls back to coins when every key field is blocked.
* Coin fields use the keys held at *job end* (`finalKeys`). Coins behind a door
  opened by a key in the same job are otherwise invisible; the beam picks keys
  first, so the final-key field is the right gradient.
* Wall-field targets often land inside a wall tile (key alcoves, room-edge
  exits). Expand each target to nearby open tiles before the BFS.
* A field is only usable if it reaches the player's current position. A field
  can reach its own target but be disconnected from the player; retry without
  the permanent-enemy mask in that case.
* The exit field is walls-only. A permanent-enemy mask can split a room and
  make the exit unreachable even though the start and target are both open.
* Key fields may only assume segment keys the plan collects *before* that key
  (`plan.keyOrder`), and the heuristic follows the earliest uncollected key in
  that order. Assuming a later key opens its door early and leaves the gradient
  stalled at a closed door.
* When a job starts in a room reached through a plain edge, the respawn
  checkpoint is still in the previous room. The job first touches this room's
  checkpoint; otherwise the room-change prune discards every death respawn.
* Room transitions put the player on the opposite border, which is a wall
  tile. `nudgeArrival` walks toward the room centre until a move is possible;
  it runs on transitions, respawns, initial state, and loaded state files.
* A multi-source wall-distance field is used for rooms with >128 coins instead
  of one field per coin (Level 5's 388-coin room).

## Stage-1 invariants

* Keys are auto-collected: the macro BFS has one transition that picks up all
  currently reachable keys in a room. Branching per key exploded the state
  space on Levels 3/5 (24–26 keys) and produced zero plans.
* The macro priority queue uses a greedy heuristic: `1000` per uncollected coin
  room plus `50` per grid step to the finish. Plain Dijkstra never reached the
  finish on Level 5 (16 rooms, 795 coins, 24 keys).
* `exploreRoom` caches by `(room, keyMask, allCoins)` and builds wall-aware
  paths to keys/coins. It guards finish-check indices: Level 5's first finish
  is `A2 c0`, but A2 has no `c0` object; the effective finish is the second
  condition `A1 c0`.

## Level status

* Level 1: solved end-to-end, 2963 frames, verified replay, 9 jobs.
* Level 2: solved end-to-end, 6170 frames, verified replay, 13 jobs (plan 0).
* Level 3: solved end-to-end, 9149 frames, verified replay, 21 jobs (plan 0).
* Level 5: plan 0 solved jobs 0-7 (A4->B4 1322f, B4->C4 830f, C4->C3 1237f,
  C3->C4 559f, C4->D4 137f, D4->C4 531f, C4->B4 306f, B4->B3 321f,
  total 5243f); job 8 B3->C3 (8 coins, keys 8/9) is the long pole.
* Level 4: regression at job 1 (B2 coins). The B1->B2 edge arrives at B2's
  top corridor, which is also the B2->B1 exit target, and the corridor enemy
  kills the beam before it reaches the room. The room-change prune then
  discards the death respawn in B1, so the frontier empties. The original
  L4 route needs a death/re-entry path from B1 back into B2.

## Gotchas

* The room tile grid is 36x24 at 25 screen px per tile. Object raw boxes are
  20x the screen coordinates; `playerBox3` uses `px*20`.
* `wmap` prints walls; `info --room` prints keys/coins/checks/doors. Check
  boxes are often much larger than one tile.
* The level-2 A1 exit to A2 is a generic bottom-edge transition, not the
  checkpoint; the checkpoint c0 is in the middle of the room.
