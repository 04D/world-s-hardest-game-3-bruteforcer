#!/usr/bin/env python3
"""Send the Level 1 TAS inputs to the original TAS mod externally.

Run the unmodified SWF, get to Level 1 A2, focus the game window, then run
this script. It holds A (the TAS mod's frame-advance key) and presses the
arrow keys for each frame at 30 Hz. No con_7.as changes are needed.

Requires: pip install pynput
"""
import time
from pynput.keyboard import Controller, Key

FRAME_SECONDS = 1.0 / 30.0
TOKENS_FILE = "results/level1_2617_tas_space.txt"

KEYMAP = {"U": Key.up, "D": Key.down, "L": Key.left, "R": Key.right}


def main():
    with open(TOKENS_FILE) as fh:
        tokens = fh.read().split()
    kb = Controller()
    print("Focus the SWF. Starting in 2 seconds...")
    time.sleep(2)
    kb.press("a")
    try:
        for i, token in enumerate(tokens):
            keys = [KEYMAP[ch] for ch in token if ch in KEYMAP] if token != "-" else []
            for k in keys:
                kb.press(k)
            time.sleep(FRAME_SECONDS)
            for k in keys:
                kb.release(k)
            if i % 300 == 0:
                print("%d / %d" % (i, len(tokens)))
    finally:
        kb.release("a")
        print("done")


if __name__ == "__main__":
    main()
