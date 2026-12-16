#!/usr/bin/env python3
"""Render JejakPanen mainnet demo video (<=2:00, target ~112s).

Storyboard: docs/video-mainnet-plan.md. Majority of runtime is real
captures of the live mainnet product (video/live-mainnet/, headless
Chromium, clean profile): hosted frontend verdict/timeline/demo and
gnoweb mainnet :batch/:verify for GAYO-2026-01 (team exercise, all
four actor keys held by the team — no independent-actor claim).
The rejection shot is a terminal frame rendered from the verbatim
output of a real mainnet simulation (gnokey maketx call Attest
GAYO-2026-01 -simulate only -chainid gnoland-1, roaster key repeating
after the chain completed): the live mainnet realm rejected it.
Labelled "SIMULATED AGAINST MAINNET — rejected, not broadcast";
nothing was broadcast and no password is shown.
Illustrations: opening, hash diagram, recall, closing.
Captions burned in (accessibility-wcag: captions, contrast, meaning
not by colour alone); hero-first, plain language (frontend-design).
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
FRAMES = os.path.join(HERE, "frames-mainnet")
os.makedirs(FRAMES, exist_ok=True)

CAPTIONS = [
    "This coffee bag can prove where it came from.",
    "No wallet. No account. This check is running live on Gno.land mainnet.",
    "Four people handled this coffee. Each one signed their step, in order.",
    "The same record, on the public chain explorer. Nobody can quietly edit it later.",
    "Every step is sealed to the one before it. Change one word, and the seal breaks.",
    "That seal is a hash. It proves the record was not changed — not that the first claim was true.",
    "Try to sign twice? The realm says no — this chain is already complete.",
    "Demo batches are labelled DEMO, in public. Real batches never wear that label.",
    "If something goes wrong, a batch can be recalled in public — history is never deleted.",
    "Check any bag yourself: xkreyss-arch.github.io/jejakpanen — JejakPanen, trace the harvest.",
]
# 112s before xfades (9 x 0.5s) = 107.5s final.
# Real mainnet captures: shots 2,3,4,5,8 = 10+10+17+17+13 = 67s (62% of final).
# Plus mainnet-simulation rejection terminal 10s = 77s mainnet evidence (72%).
# Illustrations: 3+10+10+12 = 35s.
DURATIONS = [3, 10, 10, 17, 17, 10, 10, 13, 10, 12]


def caption(img, text):
    d = ImageDraw.Draw(img, "RGBA")
    d.rectangle([0, H - 118, W, H], fill=(10, 6, 4, 238))
    d.rectangle([0, H - 118, W, H - 114], fill=GOLD)
    text_block(d, (56, H - 98), text, font(SANS, 27), CREAM, W - 112, leading=1.25)


def title(d, big, small=None, y=64):
    d.text((72, y), big, font=font(SERIF_B, 58), fill=CREAM)
    if small:
        d.text((74, y + 78), small, font=font(SANS, 27), fill=CREAM_DIM)
    d.rectangle([74, y + (128 if small else 82), 210, y + (136 if small else 90)], fill=GOLD)


def card(d, box, fill=(58, 38, 26, 245), outline=CARD_LINE, radius=22, width=2):
    d.rounded_rectangle(box, radius=radius, fill=fill, outline=outline, width=width)


def scene_open():
    img = bg().convert("RGBA"); d = ImageDraw.Draw(img, "RGBA")
    leaf(img, 1052, 150, 54, 30)
    bean(img, 950, 300, 128, 170, angle_deg=-16)
    d.text((72, 120), "INDONESIAN COFFEE PROVENANCE", font=font(SANS_B, 25), fill=LEAF)
    d.text((68, 156), "JejakPanen", font=font(SERIF_B, 96), fill=CREAM)
    d.rectangle([148, 282, 318, 290], fill=GOLD)
    text_block(d, (72, 318), "Trace the harvest — every handover attested, "
               "hash-chained, publicly verifiable.", font(SANS, 32), CREAM, 600, leading=1.3)
    chip(d, 72, 470, "Live on Gno.land mainnet", font(SANS_B, 24), fg=GOLD_LIGHT, border=GOLD)
    return img


def scene_hash():
    img = bg().convert("RGBA"); d = ImageDraw.Draw(img, "RGBA")
    title(d, "Hash-chained, tamper-evident", "Each attestation seals the one before it.")
    boxes = [("GENESIS", "714b…f41ce", LEAF), ("FARMER", "1e01…c9444", LEAF),
             ("CO-OP", "1635…62db", LEAF), ("PROCESSOR", "sealed", LEAF),
             ("ROASTER", "d954…8186a", GOLD)]
    x = 56
    for i, (label, h, col) in enumerate(boxes):
        card(d, [x, 280, x + 208, 430], outline=col, width=3)
        d.text((x + 24, 304), label, font=font(SANS_B, 24), fill=col)
        d.text((x + 24, 348), "hash", font=font(SANS, 20), fill=CREAM_DIM)
        d.text((x + 20, 376), h, font=font(MONO_B, 24), fill=CREAM)
        if i < 4:
            d.text((x + 212, 338), "›", font=font(SANS_B, 40), fill=GOLD)
        x += 238
    d.text((56, 478), "Tamper one word →", font=font(SANS_B, 30), fill=CREAM)
    d.text((400, 478), "the seal breaks", font=font(SANS_B, 30), fill=RED)
    d.text((56, 528), "History is append-only — there is no edit, no delete.",
           font=font(SANS, 26), fill=CREAM_DIM)
    return img


def scene_rejection():
    """Terminal frame rendered from the verbatim output of a real
    mainnet simulation run by the PM (no broadcast, no password):
    gnokey maketx call Attest GAYO-2026-01 -simulate only
    -chainid gnoland-1 from the roaster key, repeating the attestation
    after the chain was already complete. The live mainnet realm
    rejected it; TX HASH stayed empty. Banner says so, big."""
    img = Image.new("RGBA", (W, H), (16, 12, 10, 255))
    d = ImageDraw.Draw(img, "RGBA")
    # Honest banner, large; kept inside the zoompan safe area.
    d.rectangle([0, 0, W, 88], fill=(10, 6, 4, 255))
    d.rectangle([0, 88, W, 92], fill=RED)
    d.ellipse([44, 34, 68, 58], fill=RED)
    d.text((84, 26), "SIMULATED AGAINST MAINNET — rejected, not broadcast",
           font=font(SANS_B, 34), fill=CREAM)
    # (text, colour, bold) — rejection lines verbatim from the run.
    lines = [
        ("$ gnokey maketx call Attest GAYO-2026-01", CREAM, False),
        ("    -simulate only -chainid gnoland-1", CREAM, False),
        ("Roaster tries to sign again, after the chain completed:", GOLD_LIGHT, False),
        ("Data: jejakpanen: batch GAYO-2026-01 chain is already complete", GOLD_LIGHT, False),
        ("panic: jejakpanen: batch GAYO-2026-01 chain is already complete", RED, True),
        ("Attest at gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen/", CREAM_DIM, False),
        ("          jejakpanen.gno:163", CREAM_DIM, False),
        ("", CREAM, False),
        ("suggested gas-wanted: 2241780", CREAM_DIM, False),
        ("TX HASH: — (empty: simulated only, nothing was broadcast)", LEAF, False),
        ("Rejected by the live mainnet realm itself.", CREAM, True),
    ]
    y = 122
    for text, col, bold in lines:
        if text:
            d.text((80, y), text, font=font(MONO_B if bold else MONO, 25), fill=col)
        y += 39
    return img


def scene_recall():
    img = bg().convert("RGBA"); d = ImageDraw.Draw(img, "RGBA")
    title(d, "Recall — public and permanent", "Safety without erasing history. (Illustration)")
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


def scene_close():
    img = bg().convert("RGBA"); d = ImageDraw.Draw(img, "RGBA")
    bean(img, 210, 210, 84, 112, angle_deg=-16)
    leaf(img, 300, 110, 44, 30)
    d.text((72, 360), "JejakPanen", font=font(SERIF_B, 84), fill=CREAM)
    d.text((74, 462), "Trace the harvest.", font=font(SANS, 30), fill=CREAM_DIM)
    d.text((72, 522), "xkreyss-arch.github.io/jejakpanen", font=font(SANS_B, 34), fill=GOLD_LIGHT)
    d.text((72, 566), "gno.land/r/g1guny…/jejakpanen · Gno.land mainnet",
           font=font(MONO, 24), fill=CREAM)
    qr = Image.open(os.path.join(HERE, "live-mainnet", "qr-mainnet.png")).convert("RGB")
    qr = qr.resize((300, 300), Image.NEAREST)
    d.rounded_rectangle([880, 130, 1212, 462], radius=18, fill=(255, 255, 255, 255))
    img.paste(qr, (896, 146))
    t = "Scan: check GAYO-2026-01"
    d.text((1046 - d.textlength(t, font=font(SANS_B, 24))/2, 478), t,
           font=font(SANS_B, 24), fill=CREAM)
    return img


def live_scene(png, banner, crop_top):
    """Real mainnet capture (live-mainnet/, 1280 wide) cropped at native
    resolution between the LIVE banner and the caption bar."""
    img = bg().convert("RGBA")
    shot = Image.open(os.path.join(HERE, "live-mainnet", png)).convert("RGB")
    area_h = (H - 118) - 54
    img.paste(shot.crop((0, crop_top, W, crop_top + area_h)), (0, 54))
    d = ImageDraw.Draw(img, "RGBA")
    d.rectangle([0, 0, W, 54], fill=(10, 6, 4, 255))
    d.ellipse([28, 17, 48, 37], fill=RED)
    d.text((62, 13), banner, font=font(SANS_B, 25), fill=CREAM)
    return img


SCENES = [
    scene_open,
    lambda: live_scene("frontend-verdict.png",
                       "LIVE — recorded from xkreyss-arch.github.io/jejakpanen · mainnet", 60),
    lambda: live_scene("frontend-timeline.png",
                       "LIVE — recorded from xkreyss-arch.github.io/jejakpanen · mainnet", 90),
    lambda: live_scene("gnoweb-batch-tall.png",
                       "LIVE — gnoweb mainnet :batch/GAYO-2026-01", 620),
    lambda: live_scene("gnoweb-verify.png",
                       "LIVE — gnoweb mainnet :verify/GAYO-2026-01", 0),
    scene_hash,
    scene_rejection,
    lambda: live_scene("frontend-demo.png",
                       "LIVE — demo batch, labelled · mainnet", 60),
    scene_recall,
    scene_close,
]


def make_pad(path, seconds):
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
    inputs, filters = [], []
    for p in paths:
        inputs += ["-i", p]
    inputs += ["-i", pad]
    for i, dur in enumerate(DURATIONS):
        frames_n = dur * 30
        filters.append(
            f"[{i}:v]scale=2560:1440,zoompan=z='min(1+0.00035*on,1.07)':"
            f"x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d={frames_n}:s=1280x720:fps=30,"
            f"format=yuv420p[v{i}]")
    cur, offset = "v0", 0.0
    for i in range(1, len(paths)):
        offset += DURATIONS[i - 1] - 0.5
        filters.append(f"[{cur}][v{i}]xfade=transition=fade:duration=0.5:offset={offset:.2f}[x{i}]")
        cur = f"x{i}"
    out = os.path.join(HERE, "jejakpanen-demo-mainnet.mp4")
    cmd = (["ffmpeg", "-y", "-v", "error"] + inputs +
           ["-filter_complex", ";".join(filters),
            "-map", f"[{cur}]", "-map", f"{len(paths)}:a",
            "-c:v", "libx264", "-preset", "veryfast", "-crf", "20",
            "-c:a", "aac", "-b:a", "96k", "-shortest", out])
    subprocess.run(cmd, check=True)
    probe = subprocess.run(
        ["ffprobe", "-v", "error", "-show_entries", "format=duration,size",
         "-show_entries", "stream=width,height,codec_name", "-of", "default=nw=1", out],
        capture_output=True, text=True)
    print(probe.stdout)
    print("wrote", out)


if __name__ == "__main__":
    main()
