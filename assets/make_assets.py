#!/usr/bin/env python3
"""Generate assets/thumbnail.png (1280x720) and assets/logo.svg."""
import os
from PIL import Image, ImageDraw
import art
from art import *

HERE = os.path.dirname(os.path.abspath(__file__))


def thumbnail():
    img = bg().convert("RGBA")
    d = ImageDraw.Draw(img, "RGBA")

    # right: big bean + orbiting hash-chain nodes
    leaf(img, 1128, 150, 56, 30)
    bean(img, 1012, 292, 118, 156, angle_deg=-16)
    leaf(img, 902, 452, 44, -140, color=LEAF_DARK)
    # hash labels orbiting the bean, linked by chain lines
    hashes = [("a3f9…c21e", 812, 118), ("7b04…9d55", 1160, 262),
              ("e812…04aa", 1146, 462), ("51cc…f907", 856, 512)]
    for (x1, y1), (x2, y2) in [((866, 132), (948, 190)), ((1110, 272), (1108, 438)),
                               ((1092, 470), (912, 506)), ((848, 488), (838, 145))]:
        d.line([(x1, y1), (x2, y2)], fill=(217, 154, 78, 130), width=3)
    for label, x, y in hashes:
        f = font(MONO_B, 23)
        tw = d.textlength(label, font=f)
        d.rounded_rectangle([x - tw / 2 - 14, y - 20, x + tw / 2 + 14, y + 20],
                            radius=12, fill=(24, 14, 10, 235), outline=GOLD, width=2)
        d.text((x - tw / 2, y - 14), label, font=f, fill=GOLD_LIGHT)

    # left: title block
    d.text((72, 84), "INDONESIAN COFFEE PROVENANCE", font=font(SANS_B, 25), fill=LEAF)
    d.text((68, 118), "JejakPanen", font=font(SERIF_B, 104), fill=CREAM)
    d.rectangle([148, 250, 318, 258], fill=GOLD)
    y = text_block(d, (72, 278),
                   "From the farm to your cup — every handover attested, "
                   "hash-chained, and publicly verifiable.",
                   font(SANS, 33), CREAM, 620, leading=1.28)

    # stage chips with arrows
    stages = ["Farmer", "Cooperative", "Processor", "Roaster"]
    x, cy = 72, int(y) + 34
    f = font(SANS_B, 24)
    for i, s in enumerate(stages):
        x = chip(d, x, cy, s, f, fg=CREAM if i < 3 else GOLD_LIGHT,
                 border=LEAF_DARK if i < 3 else GOLD)
        if i < 3:
            d.text((x + 7, cy + 8), "›", font=font(SANS_B, 30), fill=GOLD)
            x += 34
    d.text((72, cy + 78), "Built on Gno.land  ·  Onyx testnet demo",
           font=font(SANS, 24), fill=CREAM_DIM)
    img.convert("RGB").save(os.path.join(HERE, "thumbnail.png"))
    print("wrote thumbnail.png 1280x720")


LOGO_SVG = """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 200" role="img" aria-label="JejakPanen logo">
  <rect width="640" height="200" rx="28" fill="#2B1A12"/>
  <!-- coffee bean -->
  <g transform="translate(102 100) rotate(-16)">
    <ellipse rx="56" ry="74" fill="#7A4A2A" stroke="#D99A4E" stroke-width="5"/>
    <ellipse cx="-8" cy="-8" rx="38" ry="56" fill="#965E36" opacity="0.55"/>
    <path d="M0 -58 C 20 -28, -20 6, 0 58" fill="none" stroke="#341E11" stroke-width="9" stroke-linecap="round"/>
    <path d="M7 -56 C 26 -27, -13 7, 7 56" fill="none" stroke="#D99A4E" stroke-width="3" opacity="0.6" stroke-linecap="round"/>
  </g>
  <!-- leaf -->
  <g transform="translate(152 34) rotate(28)">
    <path d="M0 0 Q 30 -22 62 0 Q 30 22 0 0 Z" fill="#7FB069"/>
    <path d="M4 0 L 56 0" stroke="#28461E" stroke-width="3"/>
  </g>
  <!-- chain links -->
  <g fill="none" stroke="#D99A4E" stroke-width="6">
    <rect x="178" y="82" width="44" height="26" rx="13" transform="rotate(-24 200 95)"/>
    <rect x="206" y="104" width="44" height="26" rx="13" transform="rotate(-24 228 117)"/>
  </g>
  <text x="272" y="104" font-family="Georgia, 'Noto Serif', serif" font-size="56" font-weight="700" fill="#F5EAD9">JejakPanen</text>
  <text x="275" y="142" font-family="Helvetica, Arial, sans-serif" font-size="19" letter-spacing="3" fill="#7FB069">TRACE THE HARVEST</text>
</svg>
"""


def logo():
    with open(os.path.join(HERE, "logo.svg"), "w") as f:
        f.write(LOGO_SVG)
    print("wrote logo.svg")


if __name__ == "__main__":
    thumbnail()
    logo()
