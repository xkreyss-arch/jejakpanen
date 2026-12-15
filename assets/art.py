"""Shared drawing helpers for JejakPanen visual assets + demo video frames."""
import math
from PIL import Image, ImageDraw, ImageFont

W, H = 1280, 720
BG_TOP = (43, 26, 18)       # deep coffee
BG_BOT = (24, 14, 10)
CREAM = (245, 234, 217)
CREAM_DIM = (214, 196, 172)
GOLD = (217, 154, 78)
GOLD_LIGHT = (240, 190, 120)
LEAF = (127, 176, 105)
LEAF_DARK = (78, 122, 58)
TERRA = (196, 96, 60)
CARD = (58, 38, 26)
CARD_LINE = (110, 78, 52)
RED = (208, 74, 60)

SERIF_B = "/usr/share/fonts/truetype/noto/NotoSerif-Bold.ttf"
SANS_B = "/usr/share/fonts/truetype/noto/NotoSans-Bold.ttf"
SANS = "/usr/share/fonts/truetype/noto/NotoSans-Regular.ttf"
MONO = "/usr/share/fonts/truetype/dejavu/DejaVuSansMono.ttf"
MONO_B = "/usr/share/fonts/truetype/dejavu/DejaVuSansMono-Bold.ttf"


def font(path, size):
    return ImageFont.truetype(path, size)


def bg():
    img = Image.new("RGB", (W, H), BG_TOP)
    px = img.load()
    for y in range(H):
        t = y / H
        c = tuple(int(BG_TOP[i] + (BG_BOT[i] - BG_TOP[i]) * t) for i in range(3))
        for x in range(0, W, 4):
            for dx in range(4):
                px[x + dx, y] = c
    d = ImageDraw.Draw(img, "RGBA")
    # warm glow top-right
    for r in range(520, 0, -8):
        a = int(26 * (1 - r / 520))
        d.ellipse([W - 260 - r, -300 - r, W - 260 + r, -300 + r], fill=(217, 154, 78, a))
    # volcano + terrace silhouettes along the bottom
    d.polygon([(0, 720), (0, 640), (180, 560), (330, 505), (430, 560), (620, 640),
               (900, 600), (1100, 545), (1280, 610), (1280, 720)], fill=(32, 20, 13, 255))
    d.polygon([(0, 720), (0, 680), (260, 625), (520, 665), (820, 635), (1080, 600),
               (1280, 655), (1280, 720)], fill=(22, 13, 9, 255))
    # terrace contour lines
    for i, yy in enumerate(range(648, 716, 14)):
        pts = [(x, yy + 10 * math.sin(x / 190 + i)) for x in range(0, W + 40, 40)]
        d.line(pts, fill=(127, 176, 105, 46), width=2)
    return img


def bean(img, cx, cy, rx, ry, angle_deg=-18, fill=(146, 92, 52), edge=GOLD):
    """Draw a coffee bean (rotated ellipse + S-curve crease) centered at cx,cy."""
    pad = 6
    layer = Image.new("RGBA", (rx * 2 + pad * 2, ry * 2 + pad * 2), (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    d.ellipse([pad, pad, rx * 2 + pad, ry * 2 + pad], fill=fill + (255,),
              outline=edge + (255,), width=max(3, rx // 22))
    # inner shading
    d.ellipse([pad + rx * 0.22, pad + ry * 0.14, rx * 1.66 + pad, ry * 1.74 + pad],
              fill=(176, 118, 70, 80))
    # crease: sine curve down the middle
    pts = []
    for i in range(41):
        t = i / 40
        y = pad + ry * 0.16 + t * ry * 1.68
        x = pad + rx + math.sin(t * math.pi * 1.15) * rx * 0.34
        pts.append((x, y))
    d.line(pts, fill=(46, 26, 14, 255), width=max(6, rx // 10), joint="curve")
    d.line([(x + rx * 0.09, y) for x, y in pts], fill=(240, 190, 120, 150),
           width=max(3, rx // 24), joint="curve")
    layer = layer.rotate(angle_deg, expand=True, resample=Image.BICUBIC)
    img.alpha_composite(layer, (int(cx - layer.width / 2), int(cy - layer.height / 2)))


def leaf(img, cx, cy, length, angle_deg, color=LEAF):
    layer = Image.new("RGBA", (length * 2, length), (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    d.polygon([(0, length // 2), (length // 2, 0), (length * 2 - 4, length // 2),
               (length // 2, length - 4)], fill=color + (235,))
    d.line([(6, length // 2), (length * 2 - 10, length // 2)], fill=(40, 70, 30, 200), width=3)
    layer = layer.rotate(angle_deg, expand=True, resample=Image.BICUBIC)
    img.alpha_composite(layer, (int(cx - layer.width / 2), int(cy - layer.height / 2)))


def wrap(draw, text, fnt, max_w):
    words, lines, cur = text.split(), [], ""
    for w in words:
        trial = (cur + " " + w).strip()
        if draw.textlength(trial, font=fnt) <= max_w or not cur:
            cur = trial
        else:
            lines.append(cur)
            cur = w
    if cur:
        lines.append(cur)
    return lines


def text_block(draw, xy, text, fnt, fill, max_w, leading=1.22, anchor_x="l"):
    x, y = xy
    for line in wrap(draw, text, fnt, max_w):
        lx = x if anchor_x == "l" else x - draw.textlength(line, font=fnt) / 2
        draw.text((lx, y), line, font=fnt, fill=fill)
        y += fnt.size * leading
    return y


def chip(draw, x, y, label, fnt, fg=CREAM, border=CARD_LINE, fill=(58, 38, 26, 235)):
    tw = draw.textlength(label, font=fnt)
    draw.rounded_rectangle([x, y, x + tw + 34, y + fnt.size + 22], radius=18,
                           fill=fill, outline=border, width=2)
    draw.text((x + 17, y + 9), label, font=fnt, fill=fg)
    return x + tw + 34


def node(draw, cx, cy, r, label, sub, done=True, label_size=25):
    ring = LEAF if done else CARD_LINE
    draw.ellipse([cx - r, cy - r, cx + r, cy + r], fill=(43, 26, 18, 255),
                 outline=ring, width=5)
    if done:
        draw.line([(cx - r * 0.42, cy + 2), (cx - r * 0.1, cy + r * 0.38),
                   (cx + r * 0.48, cy - r * 0.36)], fill=LEAF, width=7, joint="curve")
    f1, f2 = font(SANS_B, label_size), font(SANS, 19)
    draw.text((cx - draw.textlength(label, font=f1) / 2, cy + r + 14), label, font=f1, fill=CREAM)
    draw.text((cx - draw.textlength(sub, font=f2) / 2, cy + r + 14 + label_size + 6),
              sub, font=f2, fill=CREAM_DIM)


def chain_link(draw, x1, y, x2, color=GOLD):
    draw.line([(x1, y), (x2, y)], fill=color, width=5)
    mx = (x1 + x2) / 2
    draw.rounded_rectangle([mx - 17, y - 11, mx + 17, y + 11], radius=11,
                           outline=color, width=4)
