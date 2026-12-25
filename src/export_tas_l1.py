#!/usr/bin/env python3
"""Export the Level 1 input/pose sequence from TWHG3TAS.json.

Writes one line per frame: `input playerX playerY room`, where `input` is
one of - U D L R UR UL DR DL and `room` is the simulator's room index.
Feed the result to `whg3bf replay <data> 1 <WxH> <file>`.
"""
import json
import sys

ROOMS = {(2, "A"): 0, (2, "B"): 1, (2, "C"): 2, (1, "B"): 3, (3, "B"): 4}
LEVEL1_SCENES = range(3, 12)  # A2 B2 C2 B2 B3 B2 B1 B2 C2


def input_token(keys):
    s = set(keys)
    for pair, tok in (
        (("U", "L"), "UL"), (("U", "R"), "UR"),
        (("D", "L"), "DL"), (("D", "R"), "DR"),
    ):
        if pair[0] in s and pair[1] in s:
            return tok
    for key in ("U", "D", "L", "R"):
        if key in s:
            return key
    return "-"


def main():
    src = sys.argv[1] if len(sys.argv) > 1 else "TWHG3TAS.json"
    dst = sys.argv[2] if len(sys.argv) > 2 else "tas_l1.txt"
    scenes = json.load(open(src))["scenes"]["denseValues"]
    frames = 0
    with open(dst, "w") as out:
        for si in LEVEL1_SCENES:
            dm = scenes[si]["dynamicMembers"]
            room = ROOMS.get((dm.get("mapRow"), dm.get("mapCol")), -1)
            for frame in dm["frames"]["denseValues"]:
                m = frame["dynamicMembers"]
                keys = m.get("inputTexts", {}).get("denseValues", [])
                out.write("%s %d %d %d\n" % (
                    input_token(keys), m.get("playerX"), m.get("playerY"), room))
                frames += 1
    print("wrote %s (%d frames)" % (dst, frames))


if __name__ == "__main__":
    main()
