# Bruteforcer results

All runs use `./src/whg3bf` and the exact Flash 11.4 collision model. A `bf` run
prints:

    Level 1 900x600: frame 2962  (lb=1371, states=11532871, deaths=0, verified=1, path=...)
      inputs: R R R ... U UR ...

`inputs` is the exact per-frame input sequence: `-` waits, `U/D/L/R` move, and
`UL/UR/DL/DR` move diagonally. `verified=1` means the moves were replayed from
the start and reproduced the same final state.

Reproduce the Level 1 route:

    ./src/whg3bf bf whg3_data.dat 1 900x600 --plan 0 --max 12000 --beam 4096 --path

## Files

* `level1_base_2962.txt` - verified 2962-frame Level 1 route and its inputs.
* `level1_base_nefields_2962.txt` - same route with enemy-free fields during
  invincibility; identical result.
* `level1_plan1_3214.txt` - plan 1, which also collects B3's key; 3214 frames.
* `level1_swap_allkeys_no_route.txt` - B3 before B1 with every optional key;
  no route within 12000 frames.
* `level1_b1key_lastcoin_no_route.txt` - B3 before B1, B1 key + last coin;
  no route within 12000 frames (48.7M states).
* `level1_b1key_lastcoin_keyfirst_no_route.txt` - same, with the key collected
  before the checkpoint; still no route.
* `level1_b1key_base_keyfirst_partial.txt` - base room order with B1's optional
  key; the B1 leg did not finish in the tested time.

## Level 1 current best

World record: 2730 frames. Best verified route here: **2617 frames, 0 deaths**,
path `A2 -> B2 -> C2 -> B2 -> B3 -> B2 -> B1 -> B2 -> C2`
(`level1_swap_free_2617.txt`, exact inputs included).

The route uses `--swap-rooms 3 4 --anim-room 3` with `WHG3_ITEMCUT_FREE=1`
and `--beam 8192`:

    WHG3_ITEMCUT_FREE=1 ./src/whg3bf bf whg3_data.dat 1 900x600 \
        --plan 0 --max 12000 --beam 8192 --swap-rooms 3 4 --anim-room 3 --path

Segment times: A2 370, B2->C2 278, C2->B2 262, B2->B3 122, B3->B2 551,
B2->B1 151, B1->B2 594, B2->C2 129, C2 finish 160.

The earlier 2756-frame route with `--beam 4096` is kept as
`level1_swap_free_2756.txt`.

The important model correction: key and gold-door pickup animations do **not**
freeze the player. The player can move during the whole 70-frame invincible
window. The old model froze movement after 10 frames, which is only 40 px at
speed 4 and cannot reach B1's nearest checkpoint (about 75 px from the key).
With the corrected window the C2 key clip, B1 key clip, and B1 last-coin gold
clip all appear, saving 206 frames over the 2962 baseline.

The record uses cutscene movement:

* B1's key pickup starts the 70-frame invincibility window (10 movable frames).
  The record clips through enemies to a checkpoint.
* The record makes B1 hold the last coin. Collecting it starts the gold-door
  animation, which clips enemies again.

The Stage-1 planner normally skips those optional keys, so Stage 2 never sees
the window. New experiment options:

* `--anim-keys` collects every room key; `--anim-room N` collects only room N's
  optional keys.
* `--swap-rooms A B` swaps the first A and B visits in each plan. For Level 1,
  `--swap-rooms 3 4` puts B3 before B1 so B1 has the last coin.

The B3-first swap already saves 60 frames on the B3 coin leg (640 vs 700). The
B1 last-coin/key leg is the blocker: the beam does not find the clip and exit
within 12000 frames. Next work is the B1 checkpoint choice (the key animation
reaches the checkpoint nearest the key, not the room-entry checkpoint) and
leaving the exit-side coin last.
