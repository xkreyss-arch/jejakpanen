#!/usr/bin/env python3
"""Tiny self-contained QR encoder (byte mode, EC level M, versions 1-10).

Written for JejakPanen: no CDN, no third-party code, stdlib only.
Usage:
  python3 qrgen.py "https://..." qr-verify.svg qr-verify.png
Outputs SVG (vector, scalable for print) and PNG (via PIL if available,
else pure-stdlib PNG writer).
"""
import sys

# EC level M block table: version -> (ec_codewords_per_block, [(num_blocks, data_cw_per_block), ...])
EC_TABLE_M = {
    1: (10, [(1, 16)]),
    2: (16, [(1, 28)]),
    3: (26, [(1, 44)]),
    4: (18, [(2, 32)]),
    5: (24, [(2, 43)]),
    6: (16, [(4, 27)]),
    7: (18, [(4, 31)]),
    8: (22, [(2, 38), (2, 39)]),
    9: (22, [(3, 36), (2, 37)]),
    10: (26, [(4, 43), (1, 44)]),
}
ALIGN = {
    1: [], 2: [6, 18], 3: [6, 22], 4: [6, 26], 5: [6, 30], 6: [6, 34],
    7: [6, 22, 38], 8: [6, 24, 42], 9: [6, 26, 46], 10: [6, 28, 50],
}
REMAINDER_BITS = {1: 0, 2: 7, 3: 7, 4: 7, 5: 7, 6: 7, 7: 0, 8: 0, 9: 0, 10: 0}

# --- GF(256) with primitive polynomial x^8+x^4+x^3+x^2+1 (0x11D) ---
EXP = [0] * 512
LOG = [0] * 256
_x = 1
for _i in range(255):
    EXP[_i] = _x
    LOG[_x] = _i
    _x <<= 1
    if _x & 0x100:
        _x ^= 0x11D
for _i in range(255, 512):
    EXP[_i] = EXP[_i - 255]


def gf_mul(a, b):
    return 0 if a == 0 or b == 0 else EXP[LOG[a] + LOG[b]]


def rs_generator(deg):
    poly = [1]
    for i in range(deg):
        nxt = [0] * (len(poly) + 1)
        for j, c in enumerate(poly):
            nxt[j] ^= c                      # * x
            nxt[j + 1] ^= gf_mul(c, EXP[i])  # * alpha^i
        poly = nxt
    return poly  # leading coeff 1, length deg+1


def rs_encode(data, deg):
    gen = rs_generator(deg)
    rem = [0] * deg
    for b in data:
        factor = b ^ rem[0]
        rem = rem[1:] + [0]
        if factor:
            for i in range(deg):
                rem[i] ^= gf_mul(gen[i + 1], factor)
    return rem


def data_capacity_cw(version):
    _, groups = EC_TABLE_M[version]
    return sum(n * d for n, d in groups)


def encode_payload(payload: bytes):
    """Return (version, interleaved_codewords list)."""
    for version in range(1, 11):
        cap_bits = data_capacity_cw(version) * 8
        len_bits = 8 if version <= 9 else 16
        if 4 + len_bits + len(payload) * 8 <= cap_bits:
            break
    else:
        raise ValueError("payload too long for version 10-M byte mode (max 213 bytes)")
    bits = []

    def put(val, n):
        for i in range(n - 1, -1, -1):
            bits.append((val >> i) & 1)

    put(0b0100, 4)                       # byte mode
    put(len(payload), 8 if version <= 9 else 16)
    for b in payload:
        put(b, 8)
    cap_bits = data_capacity_cw(version) * 8
    put(0, min(4, cap_bits - len(bits)))  # terminator
    while len(bits) % 8:
        bits.append(0)
    pad = [0xEC, 0x11]
    i = 0
    while len(bits) < cap_bits:
        put(pad[i % 2], 8)
        i += 1
    data_cw = []
    for j in range(0, len(bits), 8):
        v = 0
        for bit in bits[j:j + 8]:
            v = (v << 1) | bit
        data_cw.append(v)
    # split into blocks, compute EC, interleave
    ec_len, groups = EC_TABLE_M[version]
    blocks, pos = [], 0
    for n, d in groups:
        for _ in range(n):
            blocks.append(data_cw[pos:pos + d])
            pos += d
    ec_blocks = [rs_encode(b, ec_len) for b in blocks]
    out = []
    for j in range(max(len(b) for b in blocks)):
        for b in blocks:
            if j < len(b):
                out.append(b[j])
    for j in range(ec_len):
        for eb in ec_blocks:
            out.append(eb[j])
    return version, out


def build_matrix(version, codewords):
    size = version * 4 + 17
    m = [[None] * size for _ in range(size)]  # m[y][x], True=dark

    def setf(x, y, v):
        if 0 <= x < size and 0 <= y < size:
            m[y][x] = v

    # finder patterns + separators
    for cx, cy in [(3, 3), (size - 4, 3), (3, size - 4)]:
        for dy in range(-4, 5):
            for dx in range(-4, 5):
                x, y = cx + dx, cy + dy
                dist = max(abs(dx), abs(dy))
                setf(x, y, dist != 2 and dist != 4)
    # timing
    for i in range(size):
        if m[6][i] is None:
            m[6][i] = (i % 2 == 0)
        if m[i][6] is None:
            m[i][6] = (i % 2 == 0)
    # alignment patterns
    centers = ALIGN[version]
    for cy in centers:
        for cx in centers:
            if not _alignment_drawn(version, cx, cy):
                continue  # overlaps finder (patterns on timing lines ARE drawn)
            for dy in range(-2, 3):
                for dx in range(-2, 3):
                    m[cy + dy][cx + dx] = max(abs(dx), abs(dy)) != 1
    # reserve format info areas (fill later) + dark module
    for i in range(9):
        if m[8][i] is None:
            m[8][i] = False
        if m[i][8] is None:
            m[i][8] = False
    for i in range(8):
        if m[8][size - 1 - i] is None:
            m[8][size - 1 - i] = False
        if m[size - 1 - i][8] is None:
            m[size - 1 - i][8] = False
    m[size - 8][8] = True  # dark module
    # version info areas
    if version >= 7:
        for i in range(6):
            for j in range(3):
                m[i][size - 11 + j] = False
                m[size - 11 + j][i] = False
    # data placement (zigzag, upward first, right-to-left column pairs)
    bits = []
    for cw in codewords:
        for i in range(7, -1, -1):
            bits.append((cw >> i) & 1)
    bits += [0] * REMAINDER_BITS[version]
    idx = 0
    upward = True
    x = size - 1
    while x > 0:
        if x == 6:
            x -= 1
        ys = range(size - 1, -1, -1) if upward else range(size)
        for y in ys:
            for dx in (0, -1):
                xx = x + dx
                if m[y][xx] is None:
                    m[y][xx] = bool(bits[idx]) if idx < len(bits) else False
                    idx += 1
        upward = not upward
        x -= 2
    assert idx == len(bits), f"placed {idx} of {len(bits)} bits"
    return m


MASKS = [
    lambda x, y: (x + y) % 2 == 0,
    lambda x, y: y % 2 == 0,
    lambda x, y: x % 3 == 0,
    lambda x, y: (x + y) % 3 == 0,
    lambda x, y: (x // 3 + y // 2) % 2 == 0,
    lambda x, y: (x * y) % 2 + (x * y) % 3 == 0,
    lambda x, y: ((x * y) % 2 + (x * y) % 3) % 2 == 0,
    lambda x, y: ((x + y) % 2 + (x * y) % 3) % 2 == 0,
]


def format_bits(mask):
    data = (0b00 << 3) | mask  # EC level M indicator = 00
    rem = data
    for _ in range(10):
        rem = (rem << 1) ^ ((rem >> 9) * 0x537)
    return ((data << 10) | rem) ^ 0x5412


def version_bits(version):
    rem = version
    for _ in range(12):
        rem = (rem << 1) ^ ((rem >> 11) * 0x1F25)
    return (version << 12) | rem


def apply_mask_and_format(base, version, mask):
    size = len(base)
    m = [row[:] for row in base]
    # function modules were marked before data placement; recompute function map:
    func = function_map(version)
    for y in range(size):
        for x in range(size):
            if not func[y][x] and MASKS[mask](x, y):
                m[y][x] = not m[y][x]
    fb = format_bits(mask)
    # first copy: around top-left finder
    coords1 = [(8, 0), (8, 1), (8, 2), (8, 3), (8, 4), (8, 5), (8, 7), (8, 8),
               (7, 8), (5, 8), (4, 8), (3, 8), (2, 8), (1, 8), (0, 8)]
    for i, (x, y) in enumerate(coords1):
        m[y][x] = bool((fb >> (14 - i)) & 1)
    # second copy: split along top-right / bottom-left
    for i in range(8):
        m[8][size - 1 - i] = bool((fb >> (14 - i)) & 1)
    for i in range(7):
        m[size - 7 + i][8] = bool((fb >> (6 - i)) & 1)
    m[size - 8][8] = True
    if version >= 7:
        vb = version_bits(version)
        for i in range(18):
            bit = bool((vb >> i) & 1)
            m[i // 3][size - 11 + i % 3] = bit
            m[size - 11 + i % 3][i // 3] = bit
    return m


def function_map(version):
    size = version * 4 + 17
    f = [[False] * size for _ in range(size)]
    for cx, cy in [(3, 3), (size - 4, 3), (3, size - 4)]:
        for dy in range(-4, 5):
            for dx in range(-4, 5):
                x, y = cx + dx, cy + dy
                if 0 <= x < size and 0 <= y < size:
                    f[y][x] = True
    for i in range(size):
        f[6][i] = True
        f[i][6] = True
    for cy in ALIGN[version]:
        for cx in ALIGN[version]:
            if not _alignment_drawn(version, cx, cy):
                continue
            for dy in range(-2, 3):
                for dx in range(-2, 3):
                    x, y = cx + dx, cy + dy
                    if 0 <= x < size and 0 <= y < size:
                        f[y][x] = True
    for i in range(9):
        f[8][i] = True
        f[i][8] = True
    for i in range(8):
        f[8][size - 1 - i] = True
        f[size - 1 - i][8] = True
    if version >= 7:
        for i in range(6):
            for j in range(3):
                f[i][size - 11 + j] = True
                f[size - 11 + j][i] = True
    return f


def _alignment_drawn(version, cx, cy):
    # In build_matrix, a pattern is skipped if its center cell was already set
    # (finder/timing). Centers on row/col 6 near finders: e.g. (6,6),(6,size-7)
    # style combos only occur for versions with 3+ centers.
    size = version * 4 + 17
    # finder zones occupy centers where the 5x5 would overlap finder+separator
    in_finder = (cx <= 8 and cy <= 8) or (cx >= size - 9 and cy <= 8) or (cx <= 8 and cy >= size - 9)
    return not in_finder


def penalty(m):
    size = len(m)
    score = 0
    lines = [row[:] for row in m] + [[m[y][x] for y in range(size)] for x in range(size)]
    # Rule 1: runs >= 5
    for line in lines:
        run, prev = 1, line[0]
        for v in line[1:]:
            if v == prev:
                run += 1
            else:
                if run >= 5:
                    score += 3 + (run - 5)
                run, prev = 1, v
        if run >= 5:
            score += 3 + (run - 5)
    # Rule 2: 2x2 blocks
    for y in range(size - 1):
        for x in range(size - 1):
            if m[y][x] == m[y][x + 1] == m[y + 1][x] == m[y + 1][x + 1]:
                score += 3
    # Rule 3: finder-like pattern with 4-module light zone
    pat1 = [True, False, True, True, True, False, True, False, False, False, False]
    pat2 = pat1[::-1]
    for line in lines:
        for i in range(size - 10):
            seg = line[i:i + 11]
            if seg == pat1 or seg == pat2:
                score += 40
    # Rule 4: dark ratio deviation
    dark = sum(sum(1 for v in row if v) for row in m)
    percent = dark * 100 / (size * size)
    score += int(abs(percent - 50) / 5) * 10
    return score


def make_qr(text: str):
    payload = text.encode("utf-8")
    version, codewords = encode_payload(payload)
    base = build_matrix(version, codewords)
    best, best_score = None, None
    for mask in range(8):
        cand = apply_mask_and_format(base, version, mask)
        s = penalty(cand)
        if best_score is None or s < best_score:
            best, best_score = cand, s
    return version, best


def to_svg(matrix, path, dark="#2B1A12", light="#FFFFFF", border=4):
    size = len(matrix)
    total = size + border * 2
    rects = []
    for y, row in enumerate(matrix):
        x = 0
        while x < size:
            if row[x]:
                x0 = x
                while x < size and row[x]:
                    x += 1
                rects.append(f'<rect x="{x0 + border}" y="{y + border}" width="{x - x0}" height="1"/>')
            else:
                x += 1
    svg = (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {total} {total}" '
           f'shape-rendering="crispEdges" role="img" aria-label="QR code">'
           f'<rect width="{total}" height="{total}" fill="{light}"/>'
           f'<g fill="{dark}">' + "".join(rects) + "</g></svg>\n")
    with open(path, "w") as f:
        f.write(svg)


def to_png(matrix, path, scale=16, border=4, dark=(43, 26, 18), light=(255, 255, 255)):
    size = len(matrix)
    total = (size + border * 2) * scale
    try:
        from PIL import Image
        img = Image.new("RGB", (total, total), light)
        px = img.load()
        for y, row in enumerate(matrix):
            for x, v in enumerate(row):
                if v:
                    for dy in range(scale):
                        for dx in range(scale):
                            px[(x + border) * scale + dx, (y + border) * scale + dy] = dark
        img.save(path)
    except ImportError:
        import struct, zlib
        raw = b""
        for y in range(total):
            raw += b"\x00"
            my = y // scale - border
            for x in range(total):
                mx = x // scale - border
                v = 0 <= mx < size and 0 <= my < size and matrix[my][mx]
                raw += bytes(dark if v else light)

        def chunk(tag, data):
            c = struct.pack(">I", len(data)) + tag + data
            return c + struct.pack(">I", zlib.crc32(tag + data) & 0xFFFFFFFF)

        png = (b"\x89PNG\r\n\x1a\n"
               + chunk(b"IHDR", struct.pack(">IIBBBBB", total, total, 8, 2, 0, 0, 0))
               + chunk(b"IDAT", zlib.compress(raw))
               + chunk(b"IEND", b""))
        with open(path, "wb") as f:
            f.write(png)


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)
    text = sys.argv[1]
    version, matrix = make_qr(text)
    print(f"QR version {version}-M, {len(matrix)}x{len(matrix)} modules, payload {len(text.encode())} bytes")
    for out in sys.argv[2:]:
        if out.endswith(".svg"):
            to_svg(matrix, out)
        elif out.endswith(".png"):
            to_png(matrix, out)
        else:
            raise SystemExit(f"unknown output type: {out}")
        print("wrote", out)
