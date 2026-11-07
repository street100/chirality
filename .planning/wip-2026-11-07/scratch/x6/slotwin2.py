# probe: single-step an ELF under ptrace; count retired instructions, rbp-slot loads/stores,
# and arena bytes committed by cell vs byte sites (heapptr store sites found by scan).
import ctypes, os, sys, re, struct, time
libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.restype = ctypes.c_long
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]
TRACEME, PEEKTEXT, PEEKDATA, GETREGS, SINGLESTEP = 0, 1, 2, 12, 9
class Regs(ctypes.Structure):
    _fields_ = [(n, ctypes.c_ulonglong) for n in
      "r15 r14 r13 r12 rbp rbx r11 r10 r9 r8 rax rcx rdx rsi rdi orig_rax rip cs eflags rsp ss fs_base gs_base ds es fs gs".split()]
elf = sys.argv[1]
d = open(elf, 'rb').read()
# load mapping: first PT_LOAD
phoff = struct.unpack_from('<Q', d, 32)[0]; phnum = struct.unpack_from('<H', d, 56)[0]
for i in range(phnum):
    p = phoff + 56*i
    ptype, flags, off, vaddr = struct.unpack_from('<IIQQ', d, p)
    if ptype == 1: break
def va(fo): return vaddr + (fo - off)
# commit sites: 'mov [rip+d], rcx' (48 89 0d) closing a growing or trapping site
kind = {}
for m in re.finditer(rb'\x48\x3b\x0d....(\x76\x07\xe8|\x76\x02\x0f\x0b)', d, re.S):
    s = m.start(); cell = d[s-7:s-4] == b'\x48\x8d\x88'; trap = m.group(1) == b'\x76\x02\x0f\x0b'
    k = ('alo' if cell else 'bnw') if trap else ('galo' if cell else 'gbnw')
    j = d.find(b'\x48\x89\x0d', s + 8)
    kind[va(j)] = k
m = re.search(rb'\x48\x8b\x35....\x48\x8b\x05....\x48\x29\xf0\xc3', d, re.S)
hal = va(m.start()); win = 0
pid = os.fork()
if pid == 0:
    libc.ptrace(TRACEME, 0, None, None)
    fd = os.open(os.devnull, os.O_WRONLY); os.dup2(fd, 1)
    os.execv(elf, [elf])
os.waitpid(pid, 0)
regs = Regs(); fr = fw = 0; n = ld = st = lea = 0; byk = {'alo':0,'galo':0,'bnw':0,'gbnw':0}
t0 = time.time()
while True:
    libc.ptrace(GETREGS, pid, None, ctypes.byref(regs))
    rip = regs.rip
    if rip == hal: win += 1
    if win != 1:
        libc.ptrace(SINGLESTEP, pid, None, None); _, status = os.waitpid(pid, 0)
        if os.WIFEXITED(status) or os.WIFSIGNALED(status): break
        continue
    w = libc.ptrace(PEEKTEXT, pid, ctypes.c_void_p(rip), None) & 0xffffffffffffffff
    b = w.to_bytes(8, 'little')
    if b[0] in (0x48, 0x4c) and b[1] in (0x8b, 0x89, 0x8d) and (b[2] & 0xC7) == 0x85:
        if b[1] == 0x8b: ld += 1
        elif b[1] == 0x89: st += 1
        else: lea += 1
    if b[:3] == b'\x48\x8b\x80': fr += 1
    if b[:3] == b'\x48\x89\x88': fw += 1
    k = kind.get(rip)
    if k:
        disp = struct.unpack('<i', b[3:7])[0]
        hp = libc.ptrace(PEEKDATA, pid, ctypes.c_void_p(rip + 7 + disp), None) & 0xffffffffffffffff
        byk[k] += regs.rcx - hp
    n += 1
    libc.ptrace(SINGLESTEP, pid, None, None)
    _, status = os.waitpid(pid, 0)
    if os.WIFEXITED(status) or os.WIFSIGNALED(status): break
print(f"{os.path.basename(elf)} windows={win} steps={n} slot_load={ld} slot_store={st} slot_lea={lea} "
      f"bytes alo={byk['alo']} galo={byk['galo']} bnw={byk['bnw']} gbnw={byk['gbnw']} "
      f"field_rd={fr} field_wr={fw} commit_sites={len(kind)} secs={time.time()-t0:.1f}")
