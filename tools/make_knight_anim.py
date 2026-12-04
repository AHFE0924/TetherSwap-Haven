import math
import os
from PIL import Image

SOURCES = {"fire": "fire-removebg-preview.png", "ice": "cold-removebg-preview.png"}
BOX = (37, 40, 103, 106)
HIP, OVERLAP, SPLIT, CAPE_X = 48, 5, 39, 54
PIVOT, TIP = (22, 37), (1, 63)


def on_blade(x, y):
    dx, dy = TIP[0] - PIVOT[0], TIP[1] - PIVOT[1]
    t = ((x - PIVOT[0]) * dx + (y - PIVOT[1]) * dy) / (dx * dx + dy * dy)
    px, py = PIVOT[0] + t * dx, PIVOT[1] + t * dy
    return -0.15 <= t <= 1.05 and math.hypot(x - px, y - py) <= 4.5


def split(im):
    w, h = im.size
    parts = {k: Image.new("RGBA", (w, h)) for k in ("body", "sword", "leg_l", "leg_r")}
    for y in range(h):
        for x in range(w):
            p = im.getpixel((x, y))
            if p[3] == 0:
                continue
            if x < 24 and y >= 32 and on_blade(x, y):
                parts["sword"].putpixel((x, y), p)
                continue
            if y >= HIP - OVERLAP and x < CAPE_X:
                parts["leg_l" if x < SPLIT else "leg_r"].putpixel((x, y), p)
            if y < HIP or x >= CAPE_X:
                parts["body"].putpixel((x, y), p)
    return parts


os.makedirs("anim", exist_ok=True)
for name, path in SOURCES.items():
    for part, img in split(Image.open(path).convert("RGBA").crop(BOX)).items():
        img.save(f"anim/knight_{name}_{part}.png")
    print(name, "parts saved")
