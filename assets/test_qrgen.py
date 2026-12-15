#!/usr/bin/env python3
"""Round-trip self-check for qrgen.py: re-extract payload + RS from matrix."""
import qrgen as q


def check(text):
    version, m = q.make_qr(text)
    size = len(m)
    func = q.function_map(version)
    coords1 = [(8, 0), (8, 1), (8, 2), (8, 3), (8, 4), (8, 5), (8, 7), (8, 8),
               (7, 8), (5, 8), (4, 8), (3, 8), (2, 8), (1, 8), (0, 8)]
    fb = 0
    for x, y in coords1:
        fb = (fb << 1) | (1 if m[y][x] else 0)
    masks = [k for k in range(8) if q.format_bits(k) == fb]
    assert len(masks) == 1, masks
    mask = masks[0]
    bits, upward, x = [], True, size - 1
    while x > 0:
        if x == 6:
            x -= 1
        ys = range(size - 1, -1, -1) if upward else range(size)
        for y in ys:
            for dx in (0, -1):
                xx = x + dx
                if not func[y][xx]:
                    v = m[y][xx]
                    if q.MASKS[mask](xx, y):
                        v = not v
                    bits.append(1 if v else 0)
        upward, x = not upward, x - 2
    cw = []
    for j in range(0, len(bits) - q.REMAINDER_BITS[version], 8):
        v = 0
        for b in bits[j:j + 8]:
            v = (v << 1) | b
        cw.append(v)
    ec_len, groups = q.EC_TABLE_M[version]
    blocks = [[0] * d for n, d in groups for _ in range(n)]
    pos = 0
    for j in range(max(len(b) for b in blocks)):
        for b in blocks:
            if j < len(b):
                b[j] = cw[pos]
                pos += 1
    ecblocks = [[0] * ec_len for _ in blocks]
    for j in range(ec_len):
        for eb in ecblocks:
            eb[j] = cw[pos]
            pos += 1
    assert pos == len(cw)
    for b, eb in zip(blocks, ecblocks):
        assert q.rs_encode(b, ec_len) == eb, "RS mismatch"
    dbits = [bit for b in blocks for c in b for bit in
             [(c >> i) & 1 for i in range(7, -1, -1)]]
    assert dbits[:4] == [0, 1, 0, 0]
    off = 12 if version <= 9 else 20
    ln = int("".join(map(str, dbits[4:off])), 2)
    payload = bytes(int("".join(map(str, dbits[off + i * 8:off + i * 8 + 8])), 2)
                    for i in range(ln))
    assert payload.decode() == text, payload
    print(f"OK version {version}-M mask {mask} payload {len(text)} chars")


if __name__ == "__main__":
    # known-answer checks for format/version BCH
    assert format(q.format_bits(0), "015b") == "101010000010010"
    assert q.version_bits(7) == 0x07C94 and q.version_bits(10) == 0x0A4D3
    for n in (5, 14, 26, 42, 62, 84, 106, 122, 152, 180, 213):
        check("A" * n)
    check("https://onyx.testnets.gno.land/r/REPLACE_WITH_REALM_ADDR/jejakpanen:verify/DEMO-GAYO-01")
    print("ALL ROUND-TRIP PASS")
