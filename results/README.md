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
* `level1_plan1_3214.txt` - plan 1, which also collects B3's key; 3214 frames.

The world-record Level 1 time is 2730 frames. The gap is in cutscene movement:
the record uses B1's key pickup animation to clip through enemies to a checkpoint,
and arranges the last coin in B1 so the gold-door animation clips enemies too.
The Stage-1 planner normally skips those optional keys, so the Stage-2 search
never sees the invincibility window. `--anim-keys` collects every room key;
`--swap-rooms A B` swaps two room visits (for Level 1, `--swap-rooms 3 4` puts
B3 before B1 so B1 holds the last coin).

## Logs

The long-running experiment logs are written under `/tmp` while a run is active
and are not persistent. Copy the output here when a run matters.
