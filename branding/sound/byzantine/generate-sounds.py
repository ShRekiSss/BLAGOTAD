#!/usr/bin/env python3
"""Рождает звуки СвятOS: кампан, било, задуваемую свечу, знаменное пение."""
import math
import os
import random
import struct
import wave

RATE = 22050

TONE = {
    "login-chant.wav": (2.2, [(220, 0.5), (277, 0.35), (330, 0.3)], "chant"),
    "campan-notification.wav": (1.4, [(880, 0.6), (1320, 0.35), (1760, 0.2)], "bell"),
    "bilo-error.wav": (1.0, [(140, 0.9), (93, 0.5)], "bilо".replace("о", "o")),
    "candle-trash.wav": (0.8, [], "breath"),
}


def render(seconds, partials, kind):
    count = int(RATE * seconds)
    frames = bytearray()
    for i in range(count):
        t = i / RATE
        if kind == "chant":
            v = sum(a * math.sin(2 * math.pi * f * t) for f, a in partials)
            v *= 0.5 + 0.5 * math.sin(math.pi * t / seconds) ** 2
        elif kind == "bell":
            v = sum(a * math.sin(2 * math.pi * f * t) * math.exp(-2.2 * t) for f, a in partials)
        elif kind == "bilo":
            v = sum(a * math.sin(2 * math.pi * f * t) for f, a in partials)
            v *= math.exp(-6 * t) * (1 if (i // 300) % 2 == 0 else 0.25)
        else:
            v = random.uniform(-1, 1) * math.exp(-4 * t) * 0.35
        v = max(-1.0, min(1.0, v * 0.28))
        frames += struct.pack("<h", int(v * 32767))
    return bytes(frames)


def main():
    out = os.path.dirname(os.path.abspath(__file__))
    for name, (seconds, partials, kind) in TONE.items():
        path = os.path.join(out, name)
        with wave.open(path, "wb") as w:
            w.setnchannels(1)
            w.setsampwidth(2)
            w.setframerate(RATE)
            w.writeframes(render(seconds, partials, kind))
        print(path)


if __name__ == "__main__":
    main()
