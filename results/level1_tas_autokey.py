#!/usr/bin/env python3
"""Send the Level 1 TAS inputs to the original TAS mod externally.

Uses only the Python standard library (ctypes), so no pip install is needed.
Run the unmodified SWF, get to Level 1 A2, focus the game window, then run:

    python level1_tas_autokey.py

It holds A (the TAS mod's frame-advance key) and presses the arrow keys for
each frame at 30 Hz.
"""
import ctypes
import os
import time

VK = {"U": 0x26, "D": 0x28, "L": 0x25, "R": 0x27}
VK_A = 0x41
KEYUP = 0x2
FRAME_SECONDS = 1.0 / 30.0
TOKENS_FILE = os.path.join(os.path.dirname(os.path.abspath(__file__)), "level1_2855_tas_space.txt")

user32 = ctypes.windll.user32


def key_down(vk):
    user32.keybd_event(vk, 0, 0, 0)


def key_up(vk):
    user32.keybd_event(vk, 0, KEYUP, 0)


def main():
    with open(TOKENS_FILE) as fh:
        tokens = fh.read().split()
    print("Focus the SWF. Starting in 2 seconds...")
    time.sleep(2)
    key_down(VK_A)
    try:
        for i, token in enumerate(tokens):
            keys = [VK[ch] for ch in token if ch in VK] if token != "-" else []
            for vk in keys:
                key_down(vk)
            time.sleep(FRAME_SECONDS)
            for vk in keys:
                key_up(vk)
            if i % 300 == 0:
                print("%d / %d" % (i, len(tokens)))
    finally:
        key_up(VK_A)
        print("done")


if __name__ == "__main__":
    main()
