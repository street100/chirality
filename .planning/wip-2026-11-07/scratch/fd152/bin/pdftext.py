# Minimal PDF text transcriber: inflates Flate (and LZW) content streams, reads
# Tj/TJ/'/" strings, breaks lines on Td/TD/T*/Tm. Bytes mapped Latin-1 with TeX
# ligature codes expanded. Output is a transcription and is pinned as such.
import sys, re, zlib

def lzw(data):
    out = bytearray(); table = [bytes([i]) for i in range(256)] + [b'', b'']
    bits = 9; buf = 0; nb = 0; prev = None
    for byte in data:
        buf = (buf << 8) | byte; nb += 8
        while nb >= bits:
            nb -= bits; code = (buf >> nb) & ((1 << bits) - 1)
            if code == 256:
                table = table[:258]; bits = 9; prev = None; continue
            if code == 257: return bytes(out)
            if prev is None:
                entry = table[code]
            elif code < len(table):
                entry = table[code]; table.append(prev + entry[:1])
            else:
                entry = prev + prev[:1]; table.append(entry)
            out += entry; prev = entry
            if len(table) + 1 >= (1 << bits) and bits < 12: bits += 1
    return bytes(out)

LIG = {0x0b: 'ff', 0x0c: 'fi', 0x0d: 'fl', 0x0e: 'ffi', 0x0f: 'ffl', 0x1b: 'ff', 0x1c: 'fi', 0x1d: 'fl', 0x1e: 'ffi', 0x1f: 'ffl', 0x7b: '{', 0x7c: '|', 0x7d: '}', 0x92: "'", 0x93: '"', 0x94: '"', 0x96: '-', 0x97: '-', 0xad: '-'}
def dec(bs):
    out = []
    for b in bs:
        if b in LIG and (b < 32 or b >= 0x80): out.append(LIG[b])
        elif b < 32 or 0x7f <= b < 0xa0: continue
        else: out.append(chr(b))
    return ''.join(out)

def pstring(s, i):
    depth = 1; out = bytearray(); i += 1
    while i < len(s) and depth:
        c = s[i]
        if c == 0x5c:
            i += 1; c = s[i]
            m = {0x6e: 10, 0x72: 13, 0x74: 9, 0x62: 8, 0x66: 12}
            if c in m: out.append(m[c])
            elif 0x30 <= c <= 0x37:
                j = i; v = 0
                while j < len(s) and j < i + 3 and 0x30 <= s[j] <= 0x37: v = v * 8 + s[j] - 0x30; j += 1
                out.append(v & 255); i = j - 1
            elif c in (10, 13): pass
            else: out.append(c)
        elif c == 0x28: depth += 1; out.append(c)
        elif c == 0x29:
            depth -= 1
            if depth: out.append(c)
        else: out.append(c)
        i += 1
    return bytes(out), i

TOK = re.compile(rb'\(|<[0-9A-Fa-f\s]*>|\[|\]|/[^\s/\[\]()<>]+|[-+]?[0-9]*\.?[0-9]+|[A-Za-z\'"*]+')
def content(s, lines):
    i = 0; cur = []; stack = []; arr = None
    def flush():
        t = ''.join(cur).strip()
        if t: lines.append(re.sub(r'[ \t]+', ' ', t))
        cur.clear()
    while i < len(s):
        m = TOK.match(s, i)
        if not m: i += 1; continue
        t = m.group(0)
        if t == b'(':
            b, i = pstring(s, i)
            (arr if arr is not None else stack).append(('s', b)); continue
        i = m.end()
        if t.startswith(b'<'):
            h = re.sub(rb'\s', b'', t[1:-1]); 
            try: b = bytes.fromhex(h.decode())
            except ValueError: b = b''
            (arr if arr is not None else stack).append(('s', b))
        elif t == b'[': arr = []
        elif t == b']': stack.append(('a', arr)); arr = None
        elif re.match(rb'[-+]?[0-9.]', t):
            v = float(t) if t not in (b'.', b'-', b'+') else 0.0
            (arr if arr is not None else stack).append(('n', v))
        elif t.startswith(b'/'): stack.append(('k', t))
        else:
            op = t
            if op in (b'Tj', b"'", b'"'):
                if op != b'Tj': flush()
                for k, v in stack[-1:]:
                    if k == 's': cur.append(dec(v))
            elif op == b'TJ':
                for k, v in stack[-1:]:
                    if k == 'a':
                        for kk, vv in v:
                            if kk == 's': cur.append(dec(vv))
                            elif kk == 'n' and vv < -180: cur.append(' ')
            elif op in (b'Td', b'TD'):
                nums = [v for k, v in stack[-2:] if k == 'n']
                if len(nums) == 2 and abs(nums[1]) > 0.5: flush()
                elif nums and nums[0] > 1: cur.append(' ')
            elif op in (b'T*', b'ET'): flush()
            elif op == b'Tm': flush()
            stack = []
    flush()

data = open(sys.argv[1], 'rb').read()
lines = []
for m in re.finditer(rb'<<(.*?)>>\s*stream\r?\n', data, re.S):
    d = m.group(1); start = m.end()
    end = data.find(b'endstream', start)
    raw = data[start:end]
    try:
        if b'FlateDecode' in d: raw = zlib.decompressobj().decompress(raw)
        elif b'LZWDecode' in d: raw = lzw(raw)
        elif b'Filter' in d: continue
    except Exception: continue
    if b'BT' not in raw or (b'Tj' not in raw and b'TJ' not in raw): continue
    content(raw, lines)
sys.stdout.write('\n'.join(lines) + '\n')
