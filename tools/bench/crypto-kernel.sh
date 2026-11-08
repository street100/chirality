#!/usr/bin/env bash
# crypto-kernel.sh -- the driver behind docs/benchmarks/crypto-kernel-allocation.md.
#
# Measures what lib/crypto/chacha.chiral costs per byte and whether its Q4 and
# St products survive to runtime as arena cells. Reads nothing out of lib/ or
# prog/ and writes nothing into them: every subject is generated here and run
# with `chirality run` / `chirality compile`, which carry no build ceremony.
#
# usage: tools/bench/crypto-kernel.sh [alloc|time|xor|sites|all|gcc|trace]  (default all)
# `all` is crypto-kernel-allocation.md's re-run and does not run `gcc` or `trace`.
#
# The instrument is `heap-allocated` (lib/ports/process.port:36), the arena's
# own bump cursor: heapptr - heapbase is total bytes ever allocated exactly,
# not an inference from residency.
set -u
ROOT="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")/../.." && pwd)"
CH="$ROOT/bin/chirality"
W="${TMPDIR:-/tmp}/chirality-crypto-bench"
mkdir -p "$W"
MODE="${1:-all}"

# The RFC 8439 §2.3.2 key and nonce. Held in one place because every subject
# below needs them and a top-level (def _ Bytes ...) is re-evaluated at every
# reference -- measured at 336 B for the key, 88 B for the nonce -- so every
# subject binds them ONCE and threads them as parameters.
cat > "$W/common.inc" <<'CHIRAL'
(def bk-key Bytes
  (bcat (pack-u32 50462976)  (bcat (pack-u32 117835012)
  (bcat (pack-u32 185207048) (bcat (pack-u32 252579084)
  (bcat (pack-u32 319951120) (bcat (pack-u32 387323156)
  (bcat (pack-u32 454695192) (pack-u32 522067228)))))))))
(def bk-nonce Bytes
  (bcat (pack-u32 150994944) (bcat (pack-u32 1241513984) (pack-u32 0))))
(def bk-say (=> Str I64 I64 Unit)
  (lam (lbl v sink)
    (put (str-cat lbl (str-cat " " (str-cat (i64->str v)
         (str-cat " sink=" (str-cat (i64->str sink) "\n")))))))) 
CHIRAL
hdr() { printf '(import "prelude/prelude")\n(import "crypto/chacha")\n(import "ports/stdio")\n(import "ports/process")\n'; cat "$W/common.inc"; }

# ── the ARX baseline ─────────────────────────────────────────────────────────
# qround's body verbatim (lib/crypto/chacha.chiral:50-56) with the SAME add32
# and rotl32, four lanes carried as PARAMETERS instead of returned in a Q4.
# Identical arithmetic, no product constructed. Its measured allocation is 0.
ARX='(def arx (-> I64 I64 I64 I64 I64 I64)
  (lam (a b c d n)
    (case (<i 0 n)
      (true (let ((a1 (add32 a b)) (d1 (rotl32 (bxor d a1) 16))
                  (c1 (add32 c d1)) (b1 (rotl32 (bxor b c1) 12))
                  (a2 (add32 a1 b1)) (d2 (rotl32 (bxor d1 a2) 8))
                  (c2 (add32 c1 d2)) (b2 (rotl32 (bxor b1 c2) 7)))
              (arx a2 b2 c2 d2 (- n 1))))
      (false (bxor a (bxor b (bxor c d)))))))'
STDES='((st a b c d e f g h j l m o p q r t)'

# ── subjects ─────────────────────────────────────────────────────────────────
# gen <file> <N> <body-def> <call>   -- N iterations, allocation delta printed.
gen() {
  { hdr; printf '%s\n\n' "$3"
    cat <<CHIRAL
(def compile-main (=> I64 I64)
  (lam (n)
    (let ((k bk-key))
      (let ((v bk-nonce))
        (let ((w (bget k 1)))
          (let ((a0 (heap-allocated unit)))
            (let ((r $4))
              (let ((a1 (heap-allocated unit)))
                (let ((_ (bk-say "$2" (- a1 a0) r)))
                  0)))))))))
CHIRAL
  } > "$1"
}

gen "$W/sA.prog" "sA-block-alloc" \
"(def lp (-> Bytes Bytes I64 I64 I64)
  (lam (k v i acc)
    (case (<i 0 i)
      (true (lp k v (- i 1) (bxor acc (bget (chacha-block k v i) 0))))
      (false acc))))" "(lp k v (* w \$N) w)"

gen "$W/sD.prog" "sD-rounds-alloc" \
"(def lp (-> Bytes Bytes I64 I64 I64)
  (lam (k v i acc)
    (case (<i 0 i)
      (true (case (rounds (block-init k v i) 10) $STDES (lp k v (- i 1) (bxor acc a)))))
      (false acc))))" "(lp k v (* w \$N) w)"

gen "$W/sI.prog" "sI-init-alloc" \
"(def lp (-> Bytes Bytes I64 I64 I64)
  (lam (k v i acc)
    (case (<i 0 i)
      (true (case (block-init k v i) $STDES (lp k v (- i 1) (bxor acc a)))))
      (false acc))))" "(lp k v (* w \$N) w)"

gen "$W/sR1.prog" "sR1-one-dround-alloc" \
"(def lp (-> Bytes Bytes I64 I64 I64)
  (lam (k v i acc)
    (case (<i 0 i)
      (true (case (rounds (block-init k v i) 1) $STDES (lp k v (- i 1) (bxor acc a)))))
      (false acc))))" "(lp k v (* w \$N) w)"

gen "$W/sF.prog" "sF-add-alloc" \
"(def lp (-> Bytes Bytes I64 I64 I64)
  (lam (k v i acc)
    (case (<i 0 i)
      (true (let ((s (block-init k v i)))
              (case (st-add s (rounds s 10)) $STDES (lp k v (- i 1) (bxor acc a))))))
      (false acc))))" "(lp k v (* w \$N) w)"

gen "$W/sB.prog" "sB-arx-alloc" "$ARX" "(arx w 7 11 13 (* w \$A))"

# ── run-10 / honest-spread timing ────────────────────────────────────────────
bench() { # bench <elf> <label>
  local t; TIMEFORMAT='%R %U %S'; local R=() U=() S=()
  for _ in 1 2; do (ulimit -s unlimited; "$1") >/dev/null 2>&1; done
  for _ in $(seq 1 10); do
    t=$( { time (ulimit -s unlimited; "$1" >/dev/null 2>&1); } 2>&1 )
    R+=("${t%% *}"); U+=("$(echo "$t"|awk '{print $2}')"); S+=("$(echo "$t"|awk '{print $3}')")
  done
  st() { printf '%s\n' "$@" | sort -g | awk '{a[NR]=$1} END{printf "%.3f/%.3f/%.3f", a[1], a[int((NR+1)/2)], a[NR]}'; }
  printf '%-22s real %s  user %s  sys %s\n' "$2" "$(st "${R[@]}")" "$(st "${U[@]}")" "$(st "${S[@]}")"
}

build() { N="$2" A=$((${2}*80)) envsubst '$N $A' < "$1" > "$W/x.prog" 2>/dev/null \
  || sed -e "s/\$N/$2/g" -e "s/\$A/$((${2}*80))/g" "$1" > "$W/x.prog"
  "$CH" compile "$W/x.prog" -o "$3" >/dev/null; }

echo "== host =="
printf 'date %s  head %s  vcpu %s  loadavg %s\n' "$(date -Iseconds)" "$(git -C "$ROOT" rev-parse --short HEAD)" "$(nproc)" "$(cut -d' ' -f1-3 /proc/loadavg)"
printf 'cpu %s  MHz %s  MemTotal %s\n' "$(grep -m1 'model name' /proc/cpuinfo|cut -d: -f2-)" "$(grep -m1 'cpu MHz' /proc/cpuinfo|cut -d: -f2-)" "$(grep -m1 MemTotal /proc/meminfo|awk '{print $2}')"
printf 'compiler sha256 %s\n' "$(sha256sum "$ROOT/bin/chirality-bin"|cut -c1-24)"

if [ "$MODE" = alloc ] || [ "$MODE" = all ]; then
  echo; echo "== allocation, bytes per iteration over 1000 iterations =="
  for s in sI sR1 sD sF sA sB; do
    build "$W/$s.prog" 1000 "$W/e-$s"
    out=$( (ulimit -s unlimited; "$W/e-$s") )
    lbl=$(echo "$out"|awk '{print $1}'); tot=$(echo "$out"|awk '{print $2}')
    printf '  %-22s %10d total  %8d per iteration\n' "$lbl" "$tot" $((tot/1000))
  done
fi

if [ "$MODE" = sites ] || [ "$MODE" = all ]; then
  echo; echo "== inline bump-allocation sites in the emitted ELF =="
  echo "   x-galo emits 'lea rcx,[rax+sz]' twice per site (mach.chiral:513,519);"
  echo "   sz = 8*(1+fields), so Q4 -> 40 and St -> 136."
  build "$W/sA.prog" 1000 "$W/e-sA"
  python3 - "$W/e-sA" <<'PY'
import sys
d=open(sys.argv[1],'rb').read()
for sz,n in ((40,'Q4  4 fields'),(136,'St 16 fields')):
    p=bytes([0x48,0x8d,0x88])+sz.to_bytes(4,'little')
    c=d.count(p)
    print(f'   lea rcx,[rax+{sz:>3}]  x{c}  = {c//2} allocation site(s)   {n}')
PY
fi

if [ "$MODE" = time ] || [ "$MODE" = all ]; then
  N=100000
  echo; echo "== timing, N=$N blocks (6,400,000 B of keystream) vs 80N ARX quarter-rounds =="
  for s in sB sD sA; do build "$W/$s.prog" "$N" "$W/e-$s"; done
  for pass in 1 2 3; do
    echo "  pass $pass"
    bench "$W/e-sB" "    sB ARX 8,000,000qr"
    bench "$W/e-sD" "    sD init+10dr x$N"
    bench "$W/e-sA" "    sA block     x$N"
  done
fi

if [ "$MODE" = xor ] || [ "$MODE" = all ]; then
  echo; echo "== chacha-xor, the stream path, one call per run =="
  for K in 14 15 16 17; do
    { hdr; cat <<CHIRAL
(def x-dbl (-> Bytes I64 Bytes)
  (lam (m k) (case (<i 0 k) (true (x-dbl (bcat m m) (- k 1))) (false m))))
(def compile-main (=> I64 I64)
  (lam (n)
    (let ((msg (x-dbl bk-key $((K-5)))))
      (let ((a0 (heap-allocated unit)))
        (let ((ct (chacha-xor bk-key bk-nonce 1 msg)))
          (let ((a1 (heap-allocated unit)))
            (let ((_ (bk-say (str-cat "msglen=" (i64->str (blen msg))) (- a1 a0) (bget ct 0))))
              0)))))))
CHIRAL
    } > "$W/sX.prog"
    "$CH" compile "$W/sX.prog" -o "$W/e-sX" >/dev/null
    printf '  %s\n' "$( (ulimit -s unlimited; "$W/e-sX") )"
    bench "$W/e-sX" "    xor 2^$K B"
  done
fi

# ── gcc: the outside control, docs/benchmarks/chacha20-gcc-control.md ────────
# ChaCha20's block (lib/crypto/chacha.chiral) on bin/chirality-bin against a C
# block from RFC 8439 §2.3 under gcc -O2. Each side reads its block count at
# run time (C from argv, chirality from stdin), folds the first output word by
# xor and prints it. Each side is timed at two lengths of its own and the
# figure is the per-block slope: below about a million blocks the C figure is
# process start, and the arena keeps every chirality block's 5,776 B.
if [ "$MODE" = gcc ]; then
  command -v gcc >/dev/null || { echo "gcc not found"; exit 2; }
  VEC=3840405776                       # 0xe4e7f110, RFC8439:577 read little-endian
  cat > "$W/cg.c" <<'C'
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#define ROTL(v, n) (((v) << (n)) | ((v) >> (32 - (n))))
#define QR(a, b, c, d) \
  a += b; d ^= a; d = ROTL(d, 16); c += d; b ^= c; b = ROTL(b, 12); \
  a += b; d ^= a; d = ROTL(d, 8);  c += d; b ^= c; b = ROTL(b, 7);
static uint32_t le32(const uint8_t *p) {
  return (uint32_t)p[0] | (uint32_t)p[1] << 8 | (uint32_t)p[2] << 16 | (uint32_t)p[3] << 24;
}
/* RFC 8439 §2.3.1: state = constants | key | counter | nonce, ten inner
   blocks, state += initial_state; the serialized block's word 0. */
static uint32_t block0(const uint32_t *key, uint32_t ctr, const uint32_t *nonce) {
  uint32_t s[16], x[16];
  s[0] = 0x61707865; s[1] = 0x3320646e; s[2] = 0x79622d32; s[3] = 0x6b206574;
  for (int i = 0; i < 8; i++) s[4 + i] = key[i];
  s[12] = ctr; s[13] = nonce[0]; s[14] = nonce[1]; s[15] = nonce[2];
  for (int i = 0; i < 16; i++) x[i] = s[i];
  for (int r = 0; r < 10; r++) {
    QR(x[0], x[4], x[8],  x[12]) QR(x[1], x[5], x[9],  x[13])
    QR(x[2], x[6], x[10], x[14]) QR(x[3], x[7], x[11], x[15])
    QR(x[0], x[5], x[10], x[15]) QR(x[1], x[6], x[11], x[12])
    QR(x[2], x[7], x[8],  x[13]) QR(x[3], x[4], x[9],  x[14])
  }
  for (int i = 0; i < 16; i++) x[i] += s[i];
  return x[0];
}
int main(int argc, char **argv) {
  if (argc < 3) return 2;
  long n = atol(argv[1]); int off = atoi(argv[2]);
  uint8_t kb[32]; uint32_t key[8], nonce[3];
  const uint8_t nb[12] = {0, 0, 0, 9, 0, 0, 0, 0x4a, 0, 0, 0, 0};
  for (int j = 0; j < 32; j++) kb[j] = (uint8_t)((j + off) & 0xff);
  for (int i = 0; i < 8; i++) key[i] = le32(kb + 4 * i);
  for (int i = 0; i < 3; i++) nonce[i] = le32(nb + 4 * i);
  uint32_t acc = 0;
  for (long c = 1; c <= n; c++) acc ^= block0(key, (uint32_t)c, nonce);
  volatile uint32_t sink = acc;
  printf("%u\n", sink);
  return 0;
}
C
  { hdr; cat <<'CHIRAL'
(import "ports/fd")
(def lp (-> Bytes Bytes I64 I64 I64)
  (lam (k v i acc)
    (case (<i 0 i)
      (true (lp k v (- i 1) (bxor acc (unpack-u32 (chacha-block k v i) 0))))
      (false acc))))
(def compile-main (=> I64 I64)
  (lam (n)
    (let ((k bk-key))
      (let ((v bk-nonce))
        (let ((m (str->i64 (bytes->str (read 0 20)))))
          (let ((_ (put (str-cat (i64->str (lp k v m 0)) "\n"))))
            0))))))
CHIRAL
  } > "$W/sG.prog"
  for n in 1 5000 25000 200000; do printf '%s' "$n" > "$W/n-$n"; done

  # host lines: the tree and the backend behind the figure
  printf 'binary %s  %s B\n' "$(sha256sum "$ROOT/bin/chirality-bin"|cut -d' ' -f1)" "$(stat -c %s "$ROOT/bin/chirality-bin")"
  printf 'gcc %s\n' "$(gcc --version|head -1)"
  printf 'head %s\n' "$(git -C "$ROOT" rev-parse HEAD)"
  dp=$(git -C "$ROOT" status --porcelain -- lib prog)
  printf 'dirty %s\n' "$(printf '%s' "$dp" | grep -c .)"
  [ -n "$dp" ] && printf '%s\n' "$dp" | sed 's/^/  /'
  # The pass set, read from HEAD's source: the shipping binary is promoted
  # from committed source. Each needle must match exactly once.
  FOLDN='(cons (fold t) (opt-tfns r))'
  PEEPN='(emit-with-peep x64 alloc-growing x64-peep fns lits)'
  cb=$(git -C "$ROOT" show HEAD:lib/lowering/compile-back.chiral 2>/dev/null)
  xe=$(git -C "$ROOT" show HEAD:lib/lowering/x64/emit.chiral 2>/dev/null)
  nf=$(printf '%s\n' "$cb" | grep -cF -- "$FOLDN")
  np=$(printf '%s\n' "$xe" | grep -cF -- "$PEEPN")
  ne=$(printf '%s\n' "$xe" | awk -v n="$PEEPN" '/^\(def /{in_e=(index($0,"(def emit ")==1)} in_e && index($0,n){c++} END{print c+0}')
  if [ "$nf" = 1 ] && [ "$np" = 1 ] && [ "$ne" = 1 ]; then
    echo "pass-set fold x64-peep (read at HEAD)"
  else
    echo "pass-set UNKNOWN"; exit 3
  fi

  gcc -O2 -o "$W/e-cg" "$W/cg.c" && gcc -O2 -fno-tree-vectorize -o "$W/e-cg-nv" "$W/cg.c" \
    && gcc -O2 -S -o "$W/cg.s" "$W/cg.c" && gcc -O2 -fno-tree-vectorize -S -o "$W/cg-nv.s" "$W/cg.c" \
    || { echo "gcc build failed"; exit 2; }
  "$CH" compile "$W/sG.prog" -o "$W/e-sG" >/dev/null || { echo "chirality compile failed"; exit 2; }

  # one run: grun <elf> <c|ch> <N>; the sink lands in $W/o, the real time in $W/t
  TIMEFORMAT=%3R
  grun() {
    if [ "$2" = c ]; then { time ( ulimit -s unlimited; "$1" "$3" 0 > "$W/o" ); } 2> "$W/t"
    else { time ( ulimit -s unlimited; "$1" < "$W/n-$3" > "$W/o" ); } 2> "$W/t"; fi
  }

  echo; echo "== check: both sides' folded first word, and the RFC 8439 §2.3.2 vector at N=1 =="
  bad=0; declare -A SINK
  for n in 1 5000 25000 200000; do
    grun "$W/e-cg" c "$n"; sc=$(cat "$W/o")
    grun "$W/e-sG" ch "$n"; sh=$(cat "$W/o")
    v=agree; [ "$sc" = "$sh" ] || { v=DISAGREE; bad=1; }
    [ "$n" = 1 ] && { [ "$sc" = "$VEC" ] && [ "$sh" = "$VEC" ] || { v="$v VECTOR"; bad=1; }; }
    printf 'check N=%s c=%s chirality=%s %s\n' "$n" "$sc" "$sh" "$v"
    SINK[$n]="$sc"
  done
  [ "$bad" = 0 ] || exit 1
  grun "$W/e-cg" c 1000000; SINK[1000000]=$(cat "$W/o")
  printf 'check N=1000000 c=%s (C only; every timed run must equal it)\n' "${SINK[1000000]}"

  # timing: three passes; a round is one run each of C 200,000, C 1,000,000,
  # chirality 5,000, chirality 25,000; one warm-up round, then eleven
  echo; echo "== timing, real seconds, interleaved run by run =="
  : > "$W/g-times"
  RUNS="c:200000 c:1000000 ch:5000 ch:25000"
  for p in 1 2 3; do
    printf 'pass %s loadavg %s start\n' "$p" "$(cut -d' ' -f1-3 /proc/loadavg)"
    for r in $(seq 0 11); do
      for x in $RUNS; do
        s=${x%%:*}; n=${x##*:}; e="$W/e-cg"; [ "$s" = ch ] && e="$W/e-sG"
        grun "$e" "$s" "$n"
        [ "$(cat "$W/o")" = "${SINK[$n]}" ] || { echo "UNSTABLE pass $p round $r $s N=$n sink=$(cat "$W/o")"; exit 1; }
        [ "$r" = 0 ] || echo "$p $s $n $(cat "$W/t")" >> "$W/g-times"
      done
    done
    printf 'pass %s loadavg %s end\n' "$p" "$(cut -d' ' -f1-3 /proc/loadavg)"
  done

  echo; echo "== figure, ns per block: slope (t(L2) - t(L1)) / (L2 - L1) =="
  sort -k1,1n -k2,2 -k3,3n -k4,4g "$W/g-times" | awk '
    { k=$1" "$2" "$3; v[k,++c[k]]=$4
      if (!(($2,$3) in pm) || $4 < pm[$2,$3]) pm[$2,$3]=$4 }
    function lo(s) { return s=="c" ? 200000 : 5000 }
    function hi(s) { return s=="c" ? 1000000 : 25000 }
    function med(k) { return v[k,int((c[k]+1)/2)] }
    function bad(x) { if (x <= 0) { print "SLOPE<=0"; err=1 } }
    END {
      for (p=1; p<=3; p++) for (si=1; si<=2; si++) {
        s = si==1 ? "c" : "ch"; a=p" "s" "lo(s); b=p" "s" "hi(s)
        sm[p,s] = (v[b,1]-v[a,1])*1e9/(hi(s)-lo(s)); sd[p,s] = (med(b)-med(a))*1e9/(hi(s)-lo(s))
        bad(sm[p,s]); bad(sd[p,s])
        printf "pass %d %-9s min %s/%s s  median %s/%s s  at %d/%d  slope min %.1f median %.1f\n", \
          p, s=="c" ? "gcc" : "chirality", v[a,1], v[b,1], med(a), med(b), lo(s), hi(s), sm[p,s], sd[p,s]
      }
      if (err) exit 4
      for (si=1; si<=2; si++) {
        s = si==1 ? "c" : "ch"; pt[s] = (pm[s,hi(s)]-pm[s,lo(s)])*1e9/(hi(s)-lo(s)); bad(pt[s])
        mn=1e18; mx=-1e18
        for (p=1; p<=3; p++) { if (sm[p,s]<mn) mn=sm[p,s]; if (sm[p,s]>mx) mx=sm[p,s]
                               if (sd[p,s]<mn) mn=sd[p,s]; if (sd[p,s]>mx) mx=sd[p,s] }
        printf "slope %-9s point %.1f (pooled minima, 33 runs per length)  band %.1f to %.1f (six per-pass slopes)\n", \
          s=="c" ? "gcc" : "chirality", pt[s], mn, mx
      }
      if (err) exit 4
      mn=1e18; mx=-1e18
      for (p=1; p<=3; p++) { rm=sm[p,"ch"]/sm[p,"c"]; rd=sd[p,"ch"]/sd[p,"c"]
        printf "ratio pass %d  by minima %.1fx  by medians %.1fx\n", p, rm, rd
        if (rm<mn) mn=rm; if (rm>mx) mx=rm; if (rd<mn) mn=rd; if (rd>mx) mx=rd }
      printf "ratio chirality/gcc point %.1fx (pooled minima)  band %.1fx to %.1fx (six per-pass ratios)\n", pt["ch"]/pt["c"], mn, mx
    }' || exit $?

  echo; echo "== context, entering no ratio =="
  pk() { grep -cE '^[[:space:]]+p[a-z0-9]+[[:space:]].*%xmm' "$1"; }
  printf 'packed xmm lines in the listing: -O2 %s  -O2 -fno-tree-vectorize %s\n' "$(pk "$W/cg.s")" "$(pk "$W/cg-nv.s")"
  NV=()
  for _ in $(seq 1 11); do
    grun "$W/e-cg-nv" c 1000000
    [ "$(cat "$W/o")" = "${SINK[1000000]}" ] || { echo "UNSTABLE e-cg-nv N=1000000 sink=$(cat "$W/o")"; exit 1; }
    NV+=("$(cat "$W/t")")
  done
  printf 'gcc -O2 -fno-tree-vectorize at N=1000000, 11 runs: %s\n' "$(printf '%s\n' "${NV[@]}" | sort -g | awk '{a[NR]=$1} END{printf "min %s s  median %s s  max %s s", a[1], a[int((NR+1)/2)], a[NR]}')"
fi

# ── trace: what a cell and a slot cost per block, tools/bench/step-count.py ──
# Each subject at N = 1 and N = 3 single-stepped between its two heap-allocated
# reads; per block is (N3 - N1) / 2, exact because the kernel is deterministic,
# so an odd difference stops the mode (exit 9) and a refusal from the tool stops
# it with the tool's own exit code. Then the minor faults of an untraced
# N = 100,000 run beside the arena pages the two growing arms predict.
if [ "$MODE" = trace ]; then
  SC="$ROOT/tools/bench/step-count.py"
  COLS="instr slot_load slot_store slot_lea field_rd field_wr alo galo bnw gbnw"
  kv() { printf '%s\n' "$1" | head -1 | tr ' ' '\n' | sed -n "s/^$2=//p"; }
  printf 'binary %s  %s B\n' "$(sha256sum "$ROOT/bin/chirality-bin"|cut -d' ' -f1)" "$(stat -c %s "$ROOT/bin/chirality-bin")"
  printf 'head %s\n' "$(git -C "$ROOT" rev-parse HEAD)"
  echo; echo "== trace, per 64-byte block, (N3-N1)/2 =="
  declare -A PB FA
  for s in sI sR1 sD sF sA sB; do
    for n in 1 3; do
      build "$W/$s.prog" "$n" "$W/e-$s-$n" || { echo "compile failed $s N=$n"; exit 2; }
      out=$( (ulimit -s unlimited; python3 -I "$SC" "$W/e-$s-$n") ); rc=$?
      printf '  %-3s N=%s %s\n' "$s" "$n" "$out"
      [ "$rc" = 0 ] || exit "$rc"
      [ "$n" = 1 ] && R1="$out" || R3="$out"
    done
    for c in $COLS; do
      v1=$(kv "$R1" "$c"); v3=$(kv "$R3" "$c")
      d=$((v3 - v1))
      [ $((d % 2)) = 0 ] || { echo "ODD $s $c"; exit 9; }
      PB[$s,$c]=$((d / 2))
    done
  done
  echo; echo "== faults, untraced N=100000, five runs =="
  for s in sI sR1 sD sF sA sB; do
    build "$W/$s.prog" 100000 "$W/e-$s-big" || { echo "compile failed $s N=100000"; exit 2; }
    f=$( (ulimit -s unlimited; python3 -I "$SC" "$W/e-$s-big" --faults 5) ); rc=$?
    printf '  %-3s %s\n' "$s" "$f"
    [ "$rc" = 0 ] || exit "$rc"
    FA[$s]="$(kv "$f" min) to $(kv "$f" max)"
  done
  echo; echo "== per block: instructions, slot moves, field moves, bytes per arm; faults at N=100000 =="
  printf '%-4s %7s %7s %7s %4s %6s %6s %4s %6s %4s %5s  %-17s %s\n' subj instr sl_ld sl_st lea fld_rd fld_wr alo galo bnw gbnw "faults min to max" "pages"
  for s in sI sR1 sD sF sA sB; do
    pg=$(( (100000 * (PB[$s,galo] + PB[$s,gbnw]) + 2048) / 4096 ))
    printf '%-4s %7d %7d %7d %4d %6d %6d %4d %6d %4d %5d  %-17s %d\n' "$s" \
      "${PB[$s,instr]}" "${PB[$s,slot_load]}" "${PB[$s,slot_store]}" "${PB[$s,slot_lea]}" \
      "${PB[$s,field_rd]}" "${PB[$s,field_wr]}" "${PB[$s,alo]}" "${PB[$s,galo]}" \
      "${PB[$s,bnw]}" "${PB[$s,gbnw]}" "${FA[$s]}" "$pg"
  done
fi
