#!/usr/bin/env python3
"""Render JejakPanen demo frames + assemble jejakpanen-demo.mp4 (<=2:00).

Local tooling only: PIL for frames, ffmpeg xfade for assembly, synthesized
pad audio (no TTS available locally; narration is burned in as captions,
see SCRIPT.md). Honest label throughout: demo data / Onyx testnet.
"""
import math
import os
import struct
import subprocess
import sys
import wave

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "assets"))
from PIL import Image, ImageDraw  # noqa: E402
import art  # noqa: E402
from art import *  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
FRAMES = os.path.join(HERE, "frames")
os.makedirs(FRAMES, exist_ok=True)

CAPTIONS = [
    "This is JejakPanen — 'trace the harvest'. Indonesian coffee, with a memory that cannot be quietly rewritten.",
    "A bag says 'single origin Gayo'. But who picked it, who moved it, who roasted it? Today you just trust the label — and labels are easy to fake.",
    "So we register a batch on Gno.land: origin, variety, harvest date, weight, and the hash of its documents. Four actors are named up front.",
    "Each handover is attested by exactly the actor whose turn it is — no skipping, no repeats. Farmer, cooperative, processor, roaster.",
    "Every attestation is hash-chained to the one before it. Change a single note afterwards, and the recomputed hash no longer matches.",
    "Anyone can check. Scan the QR on the bag — no account, no app install, just a public link.",
    "This is the real product, live: the hosted frontend. No mockup — recorded from xkreyss-arch.github.io/jejakpanen.",
    "It auto-verifies GAYO-2026-01 against the Onyx testnet: MATCH, head hash d0ff81cc…163315, 4 of 4 stages attested.",
    "And the same verdict on gnoweb, rendered by the realm itself: chain verdict MATCH, every step recomputed.",
    "If something goes wrong, the organizer can recall a batch — permanently, publicly, with a reason. History is never deleted.",
    "Next: QR cards in every cooperative, photo hashes from the field, and mainnet when the community is ready. JejakPanen — trace the harvest.",
]
# 121s before xfades (10 x 0.6s) = 115.0s final. Live segment = 7+8+11 = 26s.
DURATIONS = [10, 12, 14, 14, 12, 9, 7, 8, 11, 12, 12]


def caption(img, text):
    d = ImageDraw.Draw(img, "RGBA")
    d.rectangle([0, H - 118, W, H], fill=(10, 6, 4, 232))
    d.rectangle([0, H - 118, W, H - 114], fill=GOLD)
    text_block(d, (56, H - 98), text, font(SANS, 27), CREAM, W - 112, leading=1.25)


def title(d, big, small=None, y=64):
    d.text((72, y), big, font=font(SERIF_B, 58), fill=CREAM)
    if small:
        d.text((74, y + 78), small, font=font(SANS, 27), fill=CREAM_DIM)
    d.rectangle([74, y + (128 if small else 82), 210, y + (136 if small else 90)], fill=GOLD)


def card(d, box, fill=(58, 38, 26, 245), outline=CARD_LINE, radius=22, width=2):
    d.rounded_rectangle(box, radius=radius, fill=fill, outline=outline, width=width)


def scene1():
    img = bg().convert("RGBA"); d = ImageDraw.Draw(img, "RGBA")
    leaf(img, 1052, 150, 54, 30)
    bean(img, 950, 300, 128, 170, angle_deg=-16)
    for label, x, y in [("19b3…8b8a", 730, 130), ("551b…6605", 1140, 280), ("715d…6476", 790, 500)]:
        f = font(MONO_B, 23); tw = d.textlength(label, font=f)
        d.rounded_rectangle([x - tw/2 - 14, y - 20, x + tw/2 + 14, y + 20], radius=12,
                            fill=(24, 14, 10, 235), outline=GOLD, width=2)
        d.text((x - tw/2, y - 14), label, font=f, fill=GOLD_LIGHT)
    d.text((72, 120), "INDONESIAN COFFEE PROVENANCE", font=font(SANS_B, 25), fill=LEAF)
    d.text((68, 156), "JejakPanen", font=font(SERIF_B, 96), fill=CREAM)
    d.rectangle([148, 282, 318, 290], fill=GOLD)
    text_block(d, (72, 318), "Trace the harvest — every handover attested, "
               "hash-chained, publicly verifiable.", font(SANS, 32), CREAM, 600, leading=1.3)
    chip(d, 72, 470, "Onyx testnet · demo data", font(SANS_B, 24), fg=GOLD_LIGHT, border=GOLD)
    return img


def scene2():
    img = bg().convert("RGBA"); d = ImageDraw.Draw(img, "RGBA")
    title(d, "Trust the label?", "That is all a buyer has today.")
    # coffee bag
    card(d, [150, 250, 470, 560], fill=(96, 64, 38, 255), outline=GOLD, width=3)
    d.rectangle([150, 250, 470, 300], fill=(74, 48, 28, 255))
    d.text((310 - d.textlength("SINGLE ORIGIN", font=font(SANS_B, 24))/2, 262),
           "SINGLE ORIGIN", font=font(SANS_B, 24), fill=GOLD_LIGHT)
    d.text((310 - d.textlength("GAYO", font=font(SERIF_B, 72))/2, 330), "GAYO",
           font=font(SERIF_B, 72), fill=CREAM)
    d.text((310 - d.textlength("???", font=font(SANS_B, 44))/2, 440), "???",
           font=font(SANS_B, 44), fill=TERRA)
    qs = ["Who picked it?", "Who moved it?", "Who processed it?", "Who roasted it?"]
    for i, q in enumerate(qs):
        y = 258 + i * 80
        d.text((580, y), "?", font=font(SERIF_B, 52), fill=TERRA)
        d.text((640, y + 12), q, font=font(SANS_B, 36), fill=CREAM)
    # broken chain
    d.line([(580, 565), (752, 565)], fill=CARD_LINE, width=6)
    d.line([(806, 578), (980, 550)], fill=CARD_LINE, width=6)
    d.line([(764, 548), (792, 576)], fill=RED, width=7)
    d.line([(792, 548), (764, 576)], fill=RED, width=7)
    return img


def scene3():
    img = bg().convert("RGBA"); d = ImageDraw.Draw(img, "RGBA")
    title(d, "Register the batch", "One CreateBatch call names everyone up front.")
    card(d, [150, 240, 800, 565])
    rows = [("Code", "DEMO-GAYO-01"), ("Name", "Gayo Highlands Wet-Hulled Lot"),
            ("Region", "Takengon, Central Aceh"), ("Variety", "Arabica Gayo 1 · wet-hulled"),
            ("Harvest", "2026-10-18 · 420 kg"), ("Doc hash", "6fe0ae13…e0385  (sha256)")]
    y = 268
    for k, v in rows:
        d.text((195, y), k.upper(), font=font(SANS_B, 21), fill=LEAF)
        d.text((400, y - 4), v, font=font(SANS_B if k == "Code" else SANS, 29), fill=CREAM)
        y += 50
    chip(d, 880, 262, "DEMO DATA", font(SANS_B, 26), fg=(24, 14, 10), border=GOLD,
         fill=GOLD + (255,))
    actors = ["Farmer", "Cooperative", "Processor", "Roaster"]
    for i, a in enumerate(actors):
        yy = 340 + i * 58
        d.ellipse([892, yy, 924, yy + 32], outline=LEAF, width=3)
        d.text((892 + 8, yy + 2), str(i + 1), font=font(SANS_B, 21), fill=LEAF)
        d.text((942, yy + 1), a, font=font(SANS_B, 27), fill=CREAM)
    return img


def scene4():
    img = bg().convert("RGBA"); d = ImageDraw.Draw(img, "RGBA")
    title(d, "Four attestations, in order", "Only the actor whose turn it is can sign. No skipping, no repeats.")
    stages = [("Farmer", "Takengon"), ("Cooperative", "Takengon"),
              ("Processor", "Wet-hulled · ~12%"), ("Roaster", "Jakarta")]
    xs = [210, 470, 730, 990]
    for i in range(3):
        chain_link(d, xs[i] + 52, 330, xs[i + 1] - 52)
    for x, (label, sub) in zip(xs, stages):
        node(d, x, 330, 50, label, sub)
    notes = ["“Picked ripe, ~1,450 m”", "“Received 420 kg”", "“Giling basah, ~12%”", "“First roast logged”"]
    for x, n in zip(xs, notes):
        f = font(SANS, 22)
        d.text((x - d.textlength(n, font=f)/2, 500), n, font=f, fill=GOLD_LIGHT)
    return img


def scene5():
    img = bg().convert("RGBA"); d = ImageDraw.Draw(img, "RGBA")
    title(d, "Hash-chained, tamper-evident", "Each attestation seals the one before it.")
    boxes = [("GENESIS", "19b3…8b8a", LEAF), ("FARMER", "551b…6605", LEAF),
             ("CO-OP", "4e2c…c7db", LEAF), ("PROCESSOR", "e681…66fe", LEAF),
             ("ROASTER", "715d…6476", GOLD)]
    x = 56
    for i, (label, h, col) in enumerate(boxes):
        card(d, [x, 280, x + 208, 430], outline=col, width=3)
        d.text((x + 24, 304), label, font=font(SANS_B, 24), fill=col)
        d.text((x + 24, 348), "hash", font=font(SANS, 20), fill=CREAM_DIM)
        d.text((x + 20, 376), h, font=font(MONO_B, 24), fill=CREAM)
        if i < 4:
            d.text((x + 212, 338), "›", font=font(SANS_B, 40), fill=GOLD)
        x += 238
    d.text((56, 478), "Edit one note later →", font=font(SANS_B, 30), fill=CREAM)
    d.text((418, 478), "recomputed hash ≠ stored hash", font=font(MONO_B, 30), fill=RED)
    d.text((56, 528), "The break is visible to anyone. History is append-only — there is no edit, no delete.",
           font=font(SANS, 26), fill=CREAM_DIM)
    return img


def scene6():
    img = bg().convert("RGBA"); d = ImageDraw.Draw(img, "RGBA")
    title(d, "Scan the bag", "No account. No app. A public link.")
    # bag with QR
    card(d, [170, 245, 520, 575], fill=(96, 64, 38, 255), outline=GOLD, width=3)
    d.text((345 - d.textlength("GAYO", font=font(SERIF_B, 46))/2, 268), "GAYO",
           font=font(SERIF_B, 46), fill=CREAM)
    qr = Image.open(os.path.join(HERE, "..", "assets", "qr-verify.png")).convert("RGB")
    qr = qr.resize((210, 210), Image.NEAREST)
    img.paste(qr, (240, 340))
    d.text((345 - d.textlength("DEMO-GAYO-01", font=font(MONO_B, 22))/2, 558 - 26),
           "", font=font(MONO_B, 22), fill=CREAM)
    # phone
    card(d, [700, 215, 1010, 580], fill=(18, 12, 9, 255), outline=CREAM_DIM, radius=34, width=3)
    d.rounded_rectangle([820, 232, 890, 246], radius=7, fill=CARD_LINE)
    # scan corners + line
    for cx, cy, sx, sy in [(745, 300, 1, 1), (965, 300, -1, 1), (745, 480, 1, -1), (965, 480, -1, -1)]:
        d.line([(cx, cy), (cx + 44 * sx, cy)], fill=LEAF, width=7)
        d.line([(cx, cy), (cx, cy + 44 * sy)], fill=LEAF, width=7)
    d.line([(745, 390), (965, 390)], fill=(127, 176, 105, 200), width=4)
    bean(img, 855, 390, 44, 58, angle_deg=-16)
    d.text((855 - d.textlength("Verifying…", font=font(SANS_B, 27))/2, 512), "Verifying…",
           font=font(SANS_B, 27), fill=CREAM)
    d.text((560, 385), "›", font=font(SANS_B, 64), fill=GOLD)
    return img


def scene7():
    img = bg().convert("RGBA"); d = ImageDraw.Draw(img, "RGBA")
    title(d, "The full timeline, recomputed", "verify/DEMO-GAYO-01 — public, on-chain.")
    rows = [("Farmer", "Takengon · demo timeline 2026-10-18", "551b…6605"),
            ("Cooperative", "Takengon · received 420 kg", "4e2c…c7db"),
            ("Processor", "Wet-hulled (giling basah), ~12%", "e681…66fe"),
            ("Roaster", "Jakarta · demo timeline 2026-11-12", "715d…6476")]
    y = 248
    for label, sub, h in rows:
        d.ellipse([150, y + 6, 182, y + 38], outline=LEAF, width=4)
        d.line([(158, y + 22), (164, y + 29), (176, y + 14)], fill=LEAF, width=4, joint="curve")
        if y < 248 + 3 * 74:
            d.line([(166, y + 42), (166, y + 76)], fill=CARD_LINE, width=4)
        d.text((210, y), label, font=font(SANS_B, 30), fill=CREAM)
        d.text((210, y + 38), sub, font=font(SANS, 23), fill=CREAM_DIM)
        d.text((640, y + 12), h, font=font(MONO, 24), fill=GOLD_LIGHT)
        y += 74
    # MATCH stamp
    stamp = Image.new("RGBA", (430, 150), (0, 0, 0, 0))
    sd = ImageDraw.Draw(stamp)
    sd.rounded_rectangle([6, 6, 424, 144], radius=18, outline=LEAF, width=7)
    sd.text((200 - sd.textlength("HASH MATCH", font=font(SANS_B, 52))/2, 28),
            "HASH MATCH", font=font(SANS_B, 52), fill=LEAF)
    sd.line([(372, 58), (384, 72), (406, 40)], fill=LEAF, width=9, joint="curve")
    sd.text((215 - sd.textlength("VerifyChain = true", font=font(MONO, 24))/2, 96),
            "VerifyChain = true", font=font(MONO, 24), fill=LEAF)
    stamp = stamp.rotate(7, expand=True, resample=Image.BICUBIC)
    img.alpha_composite(stamp, (800, 330))
    return img


def scene8():
    img = bg().convert("RGBA"); d = ImageDraw.Draw(img, "RGBA")
    title(d, "Recall — public and permanent", "Safety without erasing history.")
    card(d, [170, 250, 820, 540])
    d.text((220, 285), "EXAMPLE BATCH (illustration)", font=font(MONO_B, 30), fill=CREAM)
    d.text((220, 340), "No live batch is recalled.", font=font(SANS, 25), fill=CREAM_DIM)
    d.text((220, 400), "Example reason: moisture failure at QC.",
           font=font(SANS, 27), fill=CREAM)
    d.text((220, 462), "Timeline stays readable. Attestations are blocked.",
           font=font(SANS, 25), fill=CREAM_DIM)
    stamp = Image.new("RGBA", (400, 130), (0, 0, 0, 0))
    sd = ImageDraw.Draw(stamp)
    sd.rounded_rectangle([6, 6, 394, 124], radius=16, outline=RED, width=7)
    sd.text((200 - sd.textlength("RECALLED", font=font(SANS_B, 58))/2, 30),
            "RECALLED", font=font(SANS_B, 58), fill=RED)
    stamp = stamp.rotate(-9, expand=True, resample=Image.BICUBIC)
    img.alpha_composite(stamp, (760, 300))
    return img


def scene9():
    img = bg().convert("RGBA"); d = ImageDraw.Draw(img, "RGBA")
    bean(img, 640, 235, 84, 112, angle_deg=-16)
    leaf(img, 730, 140, 44, 30)
    t = "JejakPanen"
    d.text((640 - d.textlength(t, font=font(SERIF_B, 84))/2, 372), t,
           font=font(SERIF_B, 84), fill=CREAM)
    items = ["QR cards at scale", "Field photo hashes", "Mainnet, with the community"]
    widths = [d.textlength(i, font=font(SANS_B, 24)) + 34 for i in items]
    x = 640 - (sum(widths) + 36) / 2
    for i, w in zip(items, widths):
        x = chip(d, x, 492, i, font(SANS_B, 24)) + 18
    return img


def live_scene(png, banner, crop_top):
    """Real screen capture frame: screenshot from live/ (headless Chromium,
    1280x720) cropped native-resolution under an honest LIVE banner.
    scene7 (illustrated MATCH stamp) is retired in favour of these."""
    img = bg().convert("RGBA")
    shot = Image.open(os.path.join(HERE, "live", png)).convert("RGB")
    area_h = (H - 118) - 54  # between banner and caption bar
    img.paste(shot.crop((0, crop_top, W, crop_top + area_h)), (0, 54))
    d = ImageDraw.Draw(img, "RGBA")
    d.rectangle([0, 0, W, 54], fill=(10, 6, 4, 255))
    d.ellipse([28, 17, 48, 37], fill=RED)
    d.text((62, 13), banner, font=font(SANS_B, 25), fill=CREAM)
    return img


def scene_live_hero():
    return live_scene("frontend-top.png",
                      "LIVE PRODUCT — recorded from the hosted frontend · xkreyss-arch.github.io/jejakpanen", 0)


def scene_live_verify():
    return live_scene("frontend-verify.png",
                      "LIVE PRODUCT — recorded from the hosted frontend · auto-verify GAYO-2026-01", 60)


def scene_live_gnoweb():
    return live_scene("gnoweb-verify.png",
                      "LIVE PRODUCT — recorded from gnoweb · onyx.testnets.gno.land :verify/GAYO-2026-01", 20)


SCENES = [scene1, scene2, scene3, scene4, scene5, scene6,
          scene_live_hero, scene_live_verify, scene_live_gnoweb, scene8, scene9]


def make_pad(path, seconds):
    """Warm synthesized pad (A major add9), very low volume. No samples."""
    sr = 44100
    chords = [[110.0, 164.81, 220.0, 246.94], [98.0, 146.83, 196.0, 220.0],
              [87.31, 130.81, 174.61, 196.0], [110.0, 164.81, 220.0, 277.18]]
    frames = bytearray()
    for n in range(int(sr * seconds)):
        t = n / sr
        chord = chords[int(t // 5.5) % len(chords)]
        fade = min(1.0, t / 2, (seconds - t) / 2)
        v = sum(math.sin(2 * math.pi * f * t) for f in chord) / len(chord)
        v += 0.35 * math.sin(2 * math.pi * chord[0] * 2 * t)
        s = int(max(-1, min(1, v * 0.16 * fade)) * 32767)
        frames += struct.pack("<h", s)
    with wave.open(path, "wb") as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(sr)
        w.writeframes(bytes(frames))


def main():
    paths = []
    for i, (fn, cap) in enumerate(zip(SCENES, CAPTIONS), 1):
        img = fn()
        caption(img, cap)
        p = os.path.join(FRAMES, f"frame-{i:02d}.png")
        img.convert("RGB").save(p)
        paths.append(p)
        print("frame", p)
    total = sum(DURATIONS)
    pad = os.path.join(FRAMES, "pad.wav")
    make_pad(pad, total)
    # ffmpeg: loop each still, xfade chain (0.6s), pad audio
    inputs, filters = [], []
    for p, dur in zip(paths, DURATIONS):
        inputs += ["-loop", "1", "-t", str(dur), "-i", p]
    inputs += ["-i", pad]
    for i in range(len(paths)):
        filters.append(f"[{i}:v]fps=30,format=yuv420p[v{i}]")
    cur, offset = "v0", 0.0
    for i in range(1, len(paths)):
        offset += DURATIONS[i - 1] - 0.6
        filters.append(f"[{cur}][v{i}]xfade=transition=fade:duration=0.6:offset={offset:.2f}[x{i}]")
        cur = f"x{i}"
    out = os.path.join(HERE, "jejakpanen-demo.mp4")
    cmd = (["ffmpeg", "-y", "-v", "error"] + inputs +
           ["-filter_complex", ";".join(filters),
            "-map", f"[{cur}]", "-map", f"{len(paths)}:a",
            "-c:v", "libx264", "-preset", "veryfast", "-crf", "20",
            "-c:a", "aac", "-b:a", "96k", "-shortest", out])
    subprocess.run(cmd, check=True)
    probe = subprocess.run(
        ["ffprobe", "-v", "error", "-show_entries", "format=duration",
         "-show_entries", "stream=width,height,codec_name", "-of", "default=nw=1", out],
        capture_output=True, text=True)
    print(probe.stdout)
    print("wrote", out)


if __name__ == "__main__":
    main()
