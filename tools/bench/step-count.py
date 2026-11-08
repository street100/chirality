#!/usr/bin/env python3
# step-count.py -- what a cell and a slot cost, read off the shipped bytes (E282).
#
#   step-count.py ELF [--rips FILE]    trace one run, print one key=value line
#   step-count.py ELF --faults K       run untraced K times, print the minor faults
#
# Single-steps a static ELF this tree's compiler emitted, under ptrace, from the
# first entry to nb-heap-allocated to the second: the window a subject brackets
# with its two heap-allocated reads. Every pattern is an encoding of the x64
# conformer, lib/lowering/x64/mach.chiral:
#   window   nb-heap-allocated :573-581, 48 8b 35 d32 48 8b 05 d32 48 29 f0 c3;
#            its second load (enc-ldheap :423) names &heapptr
#   sites    enc-cmpheap :431 cmp rcx,[rip+d] then x-trap :461 76 02 0f 0b
#            (x-alo :483, x-bnw :657) or 76 07 e8 (x-galo :515, x-gbnw :691);
#            a cell when x-lea-bump 48 8d 88 imm32 stands before the compare,
#            imm = 8*(1+fields) (:517); a site opens at its enc-ldheap
#            (:487, :518, :661, :693) and closes at its enc-stheap :427
#            48 89 0d d32 to &heapptr, the commit
#   slots    REX.W (48) or REX.WR (4c) 8b / 89 / 8d with ModRM [rbp+disp32],
#            x-store-rax :103-105, x-load-rcx :107-109, slotd :45, the arg
#            moves :135, :139; the only slot form this conformer emits today. A
#            B3 location vocabulary (docs/benchmarks/OPT-CANDIDATES-2026-09.md:272)
#            changes what a slot move is, and so what this counts
#   fields   x-load-field :445 48 8b 80, x-store-field :441 48 89 88,
#            x-store-tag :437 48 c7 00
#   grows    arena-grow's push sequence :545-547, 51 56 57 52 41 50..41 53
# Code is read-execute once loaded, so each rip's bytes are read once and cached.
# Refusals are the instrument's preconditions: exit 2 image, 3 label, 4 window
# count, 5 site table, 6 arm sum, 7 cell identity (a cell written with no bump
# commit, as a free-listed one would be), 8 the subject failed.
import ctypes, fcntl, os, re, signal, struct, sys

def refuse(msg, code):
    print(f"REFUSE {msg}"); sys.exit(code)

args = sys.argv[1:]
if not args or args[0].startswith('-'):
    print("usage: step-count.py ELF [--rips FILE | --faults K]"); sys.exit(2)
elf = args[0]; opt = dict(zip(args[1::2], args[2::2]))
d = open(elf, 'rb').read()

# 1. image: ELF64 x86-64, exactly one PT_LOAD
if d[:4] != b'\x7fELF' or d[4] != 2 or struct.unpack_from('<H', d, 18)[0] != 62:
    refuse("elf", 2)
phoff = struct.unpack_from('<Q', d, 32)[0]; phnum = struct.unpack_from('<H', d, 56)[0]
loads = [struct.unpack_from('<IIQQ', d, phoff + 56 * i) for i in range(phnum)]
loads = [p for p in loads if p[0] == 1]
if len(loads) != 1: refuse("elf", 2)
_, _, off, vaddr = loads[0]
def va(fo): return vaddr + fo - off
def rel(fo, ln): return va(fo) + ln + struct.unpack_from('<i', d, fo + ln - 4)[0]

def printed_of(out):
    m = re.findall(rb'(-?\d+) sink=', out)
    return int(m[0]) if len(m) == 1 else None

def spawn(traced):
    rfd, wfd = os.pipe()
    pid = os.fork()
    if pid == 0:
        os.dup2(wfd, 1); os.close(rfd); os.close(wfd)
        if traced: libc.ptrace(0, 0, None, None)               # PTRACE_TRACEME
        os.execv(elf, [elf])
    os.close(wfd); return pid, rfd

libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.restype = ctypes.c_long
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]

# 7. --faults K: untraced runs, ru_minflt from wait4
if '--faults' in opt:
    fl = []; pr = None
    for _ in range(int(opt['--faults'])):
        pid, rfd = spawn(False); out = b''
        while (c := os.read(rfd, 65536)): out += c
        os.close(rfd); _, st, ru = os.wait4(pid, 0)
        if not os.WIFEXITED(st) or os.WEXITSTATUS(st): refuse("exit", 8)
        fl.append(ru.ru_minflt); pr = printed_of(out)
    print(f"minflt min={min(fl)} max={max(fl)} printed={pr}"); sys.exit(0)

# 2. window: the nb-heap-allocated leaf, once; its second load names &heapptr
lab = [m.start() for m in re.finditer(rb'\x48\x8b\x35....\x48\x8b\x05....\x48\x29\xf0\xc3', d, re.S)]
if len(lab) != 1: refuse(f"label matches={len(lab)}", 3)
heapptr = rel(lab[0] + 7, 7)
gro = [m.start() for m in re.finditer(rb'\x51\x56\x57\x52\x41\x50\x41\x51\x41\x52\x41\x53', d)]
if len(gro) != 1: refuse(f"grow matches={len(gro)}", 3)
grow = va(gro[0])
hal = va(lab[0])

# 3. sites: each bound check, its arm, its field count, its byte range
def is_commit(j): return d[j:j + 3] == b'\x48\x89\x0d' and rel(j, 7) == heapptr
cmps = [(m.start(), m.group(1)) for m in re.finditer(rb'\x48\x3b\x0d....(\x76\x02\x0f\x0b|\x76\x07\xe8)', d, re.S)]
sites = []                                   # (commit fo, arm, fields, start fo, end fo)
for n, (s, tail) in enumerate(cmps):
    cell = d[s - 7:s - 4] == b'\x48\x8d\x88'
    arm = ('alo' if cell else 'bnw') if tail == b'\x76\x02\x0f\x0b' else ('galo' if cell else 'gbnw')
    start = s - 14 if cell else s - 25
    if d[start:start + 3] != b'\x48\x8b\x05' or rel(start, 7) != heapptr:
        refuse(f"site 0x{s:x} no ldheap", 5)
    lim = cmps[n + 1][0] if n + 1 < len(cmps) else len(d)
    j = d.find(b'\x48\x89\x0d', s + 8)
    while 0 <= j < lim and not is_commit(j): j = d.find(b'\x48\x89\x0d', j + 1)
    if not 0 <= j < lim: refuse(f"site 0x{s:x} no commit", 5)
    sites.append((j, arm, struct.unpack_from('<i', d, s - 4)[0] // 8 - 1 if cell else 0, start, j + 7))
table = {c[0]: c for c in sites}
j = d.find(b'\x48\x89\x0d')
while j >= 0:
    if is_commit(j) and j not in table: refuse(f"unclassed commit 0x{j:x}", 5)
    j = d.find(b'\x48\x89\x0d', j + 1)
commit_at = {va(c[0]): c for c in table.values()}
site_of = {}
for c in table.values():
    for fo in range(c[3], c[4]): site_of[va(fo)] = c
ARMS = ('alo', 'galo', 'bnw', 'gbnw')

# 4. trace
def classify(b, rip):
    k = []
    if b[0] in (0x48, 0x4c) and b[1] in (0x8b, 0x89, 0x8d) and (b[2] & 0xc7) == 0x85:
        k.append({0x8b: 'slot_load', 0x89: 'slot_store', 0x8d: 'slot_lea'}[b[1]])
        if rip in site_of and b[1] != 0x8d:
            k.append('site_slot_load' if b[1] == 0x8b else 'site_slot_store')
    if b[:3] == b'\x48\x8b\x80': k.append('field_rd')
    if b[0] == 0x48 and b[1] == 0x89 and b[2] == 0x88: k.append('field_wr')
    if b[:3] == b'\x48\xc7\x00': k.append('tag_wr')
    return tuple(k)

class Regs(ctypes.Structure):
    _fields_ = [(n, ctypes.c_ulonglong) for n in
      "r15 r14 r13 r12 rbp rbx r11 r10 r9 r8 rax rcx rdx rsi rdi orig_rax rip cs eflags rsp ss fs_base gs_base ds es fs gs".split()]
def peek(pid, a): return libc.ptrace(2, pid, ctypes.c_void_p(a), None) & 0xffffffffffffffff

pid, rfd = spawn(True)
fcntl.fcntl(rfd, fcntl.F_SETFL, os.O_NONBLOCK)
out = bytearray(); _, st = os.waitpid(pid, 0)
regs = Regs(); cnt = dict.fromkeys(('instr', 'slot_load', 'slot_store', 'slot_lea', 'field_rd', 'field_wr',
    'tag_wr', 'site_slot_load', 'site_slot_store', 'grows'), 0)
arms = dict.fromkeys(ARMS, 0); commits = dict.fromkeys(ARMS, 0); fields_committed = 0
cls = {}; hits = {}; win = 0; cur = []; sig = 0; steps = 0
while True:
    libc.ptrace(12, pid, None, ctypes.byref(regs))           # PTRACE_GETREGS
    rip = regs.rip
    if rip == hal:
        win += 1; cur.append(peek(pid, heapptr))
    if win == 1:
        k = cls.get(rip)
        if k is None:
            k = cls[rip] = classify(peek(pid, rip).to_bytes(8, 'little'), rip)
        hits[rip] = hits.get(rip, 0) + 1
        cnt['instr'] += 1
        for x in k: cnt[x] += 1
        if rip in commit_at:
            c = commit_at[rip]
            arms[c[1]] += regs.rcx - peek(pid, heapptr)
            commits[c[1]] += 1; fields_committed += c[2]
        if rip == grow: cnt['grows'] += 1
    libc.ptrace(9, pid, None, ctypes.c_void_p(sig)); sig = 0  # PTRACE_SINGLESTEP
    _, st = os.waitpid(pid, 0)
    steps += 1
    if steps & 0xffff == 0:
        try: out += os.read(rfd, 1 << 16)
        except BlockingIOError: pass
    if os.WIFEXITED(st) or os.WIFSIGNALED(st): break
    if os.WIFSTOPPED(st) and os.WSTOPSIG(st) != signal.SIGTRAP: sig = os.WSTOPSIG(st)
while True:
    try: c = os.read(rfd, 1 << 16)
    except BlockingIOError: break
    if not c: break
    out += c
if not os.WIFEXITED(st) or os.WEXITSTATUS(st): refuse("exit", 8)

# 6. output, then 5. the refusals in order
cursor = cur[1] - cur[0] if len(cur) >= 2 else None
printed = printed_of(bytes(out))
cells = commits['alo'] + commits['galo']
nsite = {a: sum(1 for c in table.values() if c[1] == a) for a in ARMS}
line = [f"windows={win}"] + [f"{k}={cnt[k]}" for k in ('instr', 'slot_load', 'slot_store', 'slot_lea',
    'field_rd', 'field_wr', 'tag_wr')] + [f"{a}={arms[a]}" for a in ARMS] + \
    [f"commits_{a}={commits[a]}" for a in ARMS] + [f"sites_{a}={nsite[a]}" for a in ARMS] + \
    [f"cursor={cursor}", f"printed={printed}"] + [f"{k}={cnt[k]}" for k in ('site_slot_load', 'site_slot_store', 'grows')]
print(' '.join(line))
if '--rips' in opt:
    with open(opt['--rips'], 'w') as f:
        for r in sorted(hits): f.write(f"0x{r:x} {hits[r]} {','.join(cls[r]) or '-'}\n")
if win != 2: refuse(f"windows={win}", 4)
tot = sum(arms.values())
if not (tot == cursor == printed): refuse(f"sum arms={tot} cursor={cursor} printed={printed}", 6)
if cnt['field_wr'] != fields_committed or cnt['tag_wr'] != cells:
    refuse(f"cell field_wr={cnt['field_wr']} fields={fields_committed} tag_wr={cnt['tag_wr']} cells={cells}", 7)
