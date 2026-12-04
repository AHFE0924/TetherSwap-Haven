import math
from PIL import Image, ImageDraw

SOURCES = {"fire": "fire-removebg-preview.png", "ice": "cold-removebg-preview.png"}
BOX = (37, 40, 103, 106)
PAD_X, PAD_T, PAD_B = 28, 30, 2
HIP, SPLIT, CAPE_X = 48, 39, 54
SWORD_X, SWORD_Y = 22, 32
PIVOT = (22, 37)
SWORD_ANGLE = math.degrees(math.atan2(-27, -22))

WALK = [
    (1, (1, 0), (-1, 0), 0),
    (0, (-2, -3), (2, 0), 1),
    (1, (-1, 0), (1, 0), 0),
    (0, (2, 0), (-2, -3), -1),
]
SWING = [
    (2, 0, 78, False),
    (-2, 0, 174, True),
    (-3, 1, 243, False),
    (-1, 0, SWORD_ANGLE % 360, False),
]
TIP = (1, 63)


def on_blade(x, y):
    dx, dy = TIP[0] - PIVOT[0], TIP[1] - PIVOT[1]
    t = ((x - PIVOT[0]) * dx + (y - PIVOT[1]) * dy) / (dx * dx + dy * dy)
    px, py = PIVOT[0] + t * dx, PIVOT[1] + t * dy
    return -0.15 <= t <= 1.05 and math.hypot(x - px, y - py) <= 4.5


def split(im):
    w, h = im.size
    layers = {k: Image.new("RGBA", (w, h)) for k in ("body", "sword", "leg_l", "leg_r")}
    for y in range(h):
        for x in range(w):
            p = im.getpixel((x, y))
            if p[3] == 0:
                continue
            if x < SWORD_X + 2 and y >= SWORD_Y and on_blade(x, y):
                k = "sword"
            elif y >= HIP and x < SPLIT:
                k = "leg_l"
            elif y >= HIP and x < CAPE_X:
                k = "leg_r"
            else:
                k = "body"
            layers[k].putpixel((x, y), p)
    return layers


def frame(parts, size, body=(0, 0), leg_l=(0, 0), leg_r=(0, 0), sword_dx=0, angle=None, smear=False):
    c = Image.new("RGBA", size)
    def put(img, off):
        c.alpha_composite(img, (PAD_X + off[0], PAD_T + off[1]))
    put(parts["leg_l"], leg_l)
    put(parts["leg_r"], leg_r)
    put(parts["body"], body)
    layer = Image.new("RGBA", size)
    layer.alpha_composite(parts["sword"], (PAD_X + body[0] + sword_dx, PAD_T + body[1]))
    pivot = (PAD_X + PIVOT[0] + body[0] + sword_dx, PAD_T + PIVOT[1] + body[1])
    if angle is not None:
        if smear:
            fx = Image.new("RGBA", size)
            d = ImageDraw.Draw(fx)
            for a in range(78, 175):
                k = (a - 78) / 96
                ca, sa = math.cos(math.radians(a)), -math.sin(math.radians(a))
                d.line([(pivot[0] + ca * 16, pivot[1] + sa * 16), (pivot[0] + ca * 35, pivot[1] + sa * 35)], fill=(255, 236, 190, int(30 + 190 * k)), width=2)
                d.line([(pivot[0] + ca * 30, pivot[1] + sa * 30), (pivot[0] + ca * 35, pivot[1] + sa * 35)], fill=(255, 255, 255, int(60 + 195 * k)), width=2)
            c.alpha_composite(fx)
        layer = layer.rotate(angle - SWORD_ANGLE, resample=Image.NEAREST, center=pivot)
    c.alpha_composite(layer)
    return c


for name, path in SOURCES.items():
    im = Image.open(path).convert("RGBA").crop(BOX)
    parts = split(im)
    size = (im.width + PAD_X * 2, im.height + PAD_T + PAD_B)
    frames = [frame(parts, size)]
    for bdy, l, r, sdx in WALK:
        frames.append(frame(parts, size, (0, bdy), l, r, sdx))
    for bx, by, a, smear in SWING:
        frames.append(frame(parts, size, (bx, by), (bx, 0), (bx, 0), angle=a, smear=smear))
    sheet = Image.new("RGBA", (size[0] * len(frames), size[1]))
    for i, f in enumerate(frames):
        sheet.alpha_composite(f, (i * size[0], 0))
    sheet.save(f"anim/knight_{name}.png")
    print(name, "frame", size, "frames", len(frames), "offset_y", -(PAD_T + im.height // 2 - size[1] // 2))
