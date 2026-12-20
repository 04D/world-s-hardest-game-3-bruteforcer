# World's Hardest Game 2.1

`whg21_data.dat` holds all 60 levels of WHG 2.1 (`twhg2.1speedrun_v10_release_3.swf`) plus the four tutorial
parts. The same `whgbf` / `whgbf_gui.exe` run it; in the app pick **Game → World's Hardest Game 2.1** (the file
must sit next to the exe). Everything in README_WHG2.md (resolutions, LOW/HIGH, deathend, doors, the model)
applies unchanged.

    whgbf bf whg21_data.dat 25 700x500 --path
    whgbf bf whg21_data.dat t3 749hdl            # tutorial part 3 (t1..t4, or tutorial1..4; levels 101..104)

## What 2.1 changes

- **Level order.** 2.1 is not 2.0 plus ten levels at the end: the ten new levels are inserted, and the 2.0
  levels move up. New: **10, 18, 20, 21, 22, 25, 29, 32, 39, 46**. The rest are the 2.0 levels renumbered
  (2.0 L10 is 2.1 L11, ... 2.0 L50 is 2.1 L60); their geometry is the same, only re-saved (edge order).
- **Tutorial.** Four short levels (no level number in the game; `tutorial-1..4` on the timeline). Part 1 has
  no enemies, part 2 finishes on check1, part 3 has a key and door. In the app they are at the bottom of the
  level list as *Tutorial 1–4*.
- **Nested animation.** L21 has tweens inside tweens (enemies → tween → tween → dot). The sim now steps
  every nested timeline: each clip below the enemy layer advances one frame per frame and loops. Before this,
  only the layer and its direct children moved, and L21's routes were wrong (302 instead of 272 at 700×500).
- **Rotated strokes (affects every game).** Flash scales a line's width with the same vector-length routine
  as the hitTest gate (fp.exe 0x004c35f0, called from the shape renderer at 0x45a9a3 / 0x45b530), not with
  √|det|. The two agree for unrotated uniform scales, but near 7° of rotation the enemy outline is 11
  subpixels wide instead of 12 at 700×500 (2.1 L18, L20, L39). The sim now uses Flash's routine.
  Re-checked: all 50 WHG2 levels against the old 1052×749 captures (0 mismatches), and for unrotated
  objects the width only changes at a few odd window sizes.
- **Speedrun-build quirk (not modelled):** in 2.1 L1 (and 2.0's speedrun build) the death code resets
  `_root.noCheat_noCheat_walls.door1`, a typo. Only L1 has it and L1 has no door, so it changes nothing.

## Search speed on 2.1

bf17 adds an **enemy-aware lower bound**. The walking bound ignores moving enemies; on L25 the enemies make the way
from the start to the finish 150 frames instead of 105, so the search explored far too much. For each target (the
finish, every tracked coin) the sim now computes, backwards over the enemies' cycle, the fewest frames from every
(cell, enemy phase) to it without touching an enemy, with any quality, any door state, and deaths allowed
(respawn at a checkpoint the state can still reach, at the exact frame). The search uses the larger of the two
bounds, so results are unchanged: checked on all 64 levels at 700x500, 1052x749 and 811x580 (identical frames
with the new bound on and off) and on WHG2 L45 at 580hdl.

It switches itself on only where it pays: the time-expanded grid must be small enough (cells x phases, at most
4,000,000; `WHG_DYNMAX`), and the enemies must make the start-to-finish way at least 15% longer than walking
(`WHG_DYNGAIN`). `WHG_DYN=0` turns it off.

| Level, 700x500, 2 threads | bf16 | bf17 |
| --- | --- | --- |
| L25 | 76 s | 46 s (40 s with `WHG_ADDN=12`) |
| L55, L24, L41, L50 | 37 / 21 / 9 / 5 s | same (bound stays off) |

Tried and not kept: enemy-aware first legs in the coin tour (fewer states, slower per state), and choosing each
search's target from the states it had to cut (`WHG_GROW`, `WHG_LADDER` remain for experiments).

## Validation against the real 2.1 game (Flash 11.4 projector)

New harnesses, all in `tools/`:
- `cap21.py` with `CAP_KIND=walls`: `walls.hitTest(x, y, true)` on **every window pixel**, LOW and HIGH.
- `cap21.py` with `CAP_KIND=nat`: let the level run *k* frames by itself, stop every clip, hit-test every pixel
  against the enemies (natural playback, nested timelines included).
- `cap21.py` (default): the TA enemy plan of `cap.py`, with the TAS mod's enemy stepping recreated.
- `play21.py`: plays a route in the real speedrun build: the player's `Key` is replaced by an object that
  returns the recorded keys, and `_quality` is set between frames as a q press would.

Results (0 = every pixel / every frame identical):

| Check | Levels | Result |
| --- | --- | --- |
| Walls, LOW + HIGH, 700×500, 1052×749, 640×480 | 10 new + 4 tutorial | 0 mismatches (42 maps × 2 qualities) |
| Enemies, TA plan, steps 2–7, LOW + HIGH, 700×500 | new levels except L21, tutorials 2–4 | 0 mismatches |
| Enemies, natural playback, frames 1–4 (L21 also 230–236 and 251–256 across both loops) | L10, L17, L18, L20, L21, L39 | 0 mismatches |
| Routes replayed in the real game (`play21.py`) | all 60 levels + 4 tutorial parts at 700×500 | 64 / 64: same position every frame, 0 deaths, level left on the model's frame (`w21_play_700.txt`) |
