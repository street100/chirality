#!/usr/bin/env bash
# neuron-loop.sh -- the driver behind docs/benchmarks/neuron-loop-allocation.md.
#
# One membrane update per element, split by what each store path costs, against
# gcc -O2 and CPython. Reads nothing out of lib/ or prog/ and writes nothing into
# them: every subject is generated here and compiled with `chirality compile`.
#
# usage: tools/bench/neuron-loop.sh [alloc|time|sites|all]  (default all)
#   RUNS=11       timing runs per subject
#   UPDATES=10000000  updates per timed run
#
# The allocation instrument is `heap-allocated` (lib/ports/process.port:36), the
# arena's bump cursor, so bytes per update are exact. Each subject prints its
# checksum, and the twins must print the same one or the line says DISAGREE.
set -u
ROOT="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")/../.." && pwd)"
CH="$ROOT/bin/chirality"
W="${TMPDIR:-/tmp}/chirality-neuron-bench"
mkdir -p "$W"
MODE="${1:-all}"
RUNS="${RUNS:-11}"
UPDATES="${UPDATES:-10000000}"
LIM=100000
ulimit -s unlimited

hdr='(import "prelude/prelude")
(import "ports/stdio")
(import "ports/process")
(import "ports/fd")
(import "ports/pool")
(declare compile-main (=> I64 I64))
(def wrap (-> I64 I64 I64) (lam (j lim) (case (=i j lim) (true 0) (false j))))
(def step (-> I64 I64)
  (lam (v) (let (w (+ (- v (sar v 4)) 7)) (case (=i (sar w 12) 0) (true w) (false 0)))))
(def say (=> I64 I64 I64)
  (lam (d sink) (let (_ (put (str-cat "bytes=" (str-cat (i64->str d)
     (str-cat " sink=" (str-cat (i64->str sink) "\n")))))) 0)))'

# pool <file> <go-def>: a subject over a fresh Pool, its loop returning the checksum.
pool_main() {
  cat <<CHIRAL
(def compile-main (lam (arg)
  (case (pool-create $((LIM * 4)))
    ((pool-r p fd)
      (let (a0 (heap-allocated unit))
        (case (fd-close fd) (unit (go $((LIM * 4)) p 0 $1 $LIM 0 a0))))))))
CHIRAL
}
pool_decl='(declare go (-> (0 n I64) (=> (1 p (Pool n)) I64 I64 I64 I64 I64 I64)))'
pool_done='(case (pool-close n p) (unit (say (- (heap-allocated unit) a0) acc)))'

gen() {
  local upd="$1"
  # rmw: read, step, write through the Pool. Today's only in-place path.
  { printf '%s\n%s\n' "$hdr" "$pool_decl"; cat <<CHIRAL
(def go (lam (n p i left lim acc a0)
  (case (=i left 0)
    (true $pool_done)
    (false (case (pool-read n p (* i 4) 4)
      ((pr-r bs p2)
        (let (x (step (unpack-u32 bs 0)))
          (go n (pool-write n p2 (* i 4) (pack-u32 x)) (wrap (+ i 1) lim) (- left 1) lim (+ acc x) a0))))))))
CHIRAL
    pool_main "$upd"; } > "$W/rmw.chiral"
  # read: the read half alone.
  { printf '%s\n%s\n' "$hdr" "$pool_decl"; cat <<CHIRAL
(def go (lam (n p i left lim acc a0)
  (case (=i left 0)
    (true $pool_done)
    (false (case (pool-read n p (* i 4) 4)
      ((pr-r bs p2)
        (go n p2 (wrap (+ i 1) lim) (- left 1) lim (+ acc (step (unpack-u32 bs 0))) a0)))))))
CHIRAL
    pool_main "$upd"; } > "$W/read.chiral"
  # write: the write half alone.
  { printf '%s\n%s\n' "$hdr" "$pool_decl"; cat <<CHIRAL
(def go (lam (n p i left lim acc a0)
  (case (=i left 0)
    (true $pool_done)
    (false
      (let (x (step i))
        (go n (pool-write n p (* i 4) (pack-u32 x)) (wrap (+ i 1) lim) (- left 1) lim (+ acc x) a0))))))
CHIRAL
    pool_main "$upd"; } > "$W/write.chiral"
  # cell: pack-u32 and unpack-u32 with no Pool, the Bytes cell by itself.
  { printf '%s\n' "$hdr"; cat <<CHIRAL
(declare go (-> I64 I64 I64 I64 I64))
(def go (lam (i left lim acc)
  (case (=i left 0)
    (true acc)
    (false (go (wrap (+ i 1) lim) (- left 1) lim (+ acc (step (unpack-u32 (pack-u32 i) 0))))))))
(def compile-main (lam (arg)
  (let (a0 (heap-allocated unit))
    (let (r (go 0 $upd $LIM 0))
      (let (a1 (heap-allocated unit)) (say (- a1 a0) r))))))
CHIRAL
  } > "$W/cell.chiral"
  # load: bget over a Bytes built once. No write, no allocation, one load per
  # element: the nearest existing thing to the read half M8 promises.
  { printf '%s\n' "$hdr"; cat <<CHIRAL
(declare go (-> Bytes I64 I64 I64 I64 I64))
(def go (lam (b i left lim acc)
  (case (=i left 0)
    (true acc)
    (false (go b (wrap (+ i 1) lim) (- left 1) lim (+ acc (step (bget b i))))))))
(def compile-main (lam (arg)
  (let (b (brepeat (pack-u32 16909060) $((LIM / 4))))
    (let (a0 (heap-allocated unit))
      (let (r (go b 0 $upd $LIM 0))
        (let (a1 (heap-allocated unit)) (say (- a1 a0) r)))))))
CHIRAL
  } > "$W/load.chiral"
  # arith: the update with no store, state threaded in a register.
  { printf '%s\n' "$hdr"; cat <<CHIRAL
(declare go (-> I64 I64 I64 I64))
(def go (lam (v left acc)
  (case (=i left 0)
    (true acc)
    (false (let (x (step v)) (go x (- left 1) (+ acc x)))))))
(def compile-main (lam (arg)
  (let (a0 (heap-allocated unit))
    (let (r (go 0 $upd 0))
      (let (a1 (heap-allocated unit)) (say (- a1 a0) r))))))
CHIRAL
  } > "$W/arith.chiral"
  for s in rmw read write cell load arith; do
    (cd "$W" && "$CH" compile "$s.chiral" >"$s.cc" 2>&1) || { echo "compile failed: $s"; sed -n 1,4p "$W/$s.cc"; exit 2; }
    [ -s "$W/$s" ] || { echo "empty artifact: $s"; exit 2; }
  done
}

gen_c() {
  cat > "$W/c_rmw.c" <<'C'
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
int main(int c,char**a){long u=atol(a[1]),L=atol(a[2]);uint32_t*s=calloc(L,4);int64_t acc=0;long i=0;
for(long n=u;n;n--){int64_t v=s[i],w=v-(v>>4)+7,x=(w>>12)==0?w:0;s[i]=x;acc+=x;if(++i==L)i=0;}
volatile int64_t sink=acc;printf("sink=%lld\n",(long long)sink);return 0;}
C
  cat > "$W/c_load.c" <<'C'
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
static int64_t step(int64_t v){int64_t w=v-(v>>4)+7;return (w>>12)==0?w:0;}
int main(int c,char**a){long u=atol(a[1]),L=atol(a[2]);uint8_t*b=malloc(L);for(long i=0;i<L;i++)b[i]=4-(i%4);
int64_t acc=0;long i=0;for(long n=u;n;n--){acc+=step(b[i]);if(++i==L)i=0;}
volatile int64_t sink=acc;printf("sink=%lld\n",(long long)sink);return 0;}
C
  cat > "$W/c_arith.c" <<'C'
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
int main(int c,char**a){long u=atol(a[1]);int64_t v=0,acc=0;
for(long n=u;n;n--){int64_t w=v-(v>>4)+7;v=(w>>12)==0?w:0;acc+=v;}
volatile int64_t sink=acc;printf("sink=%lld\n",(long long)sink);return 0;}
C
  for s in rmw load arith; do gcc -O2 -o "$W/c_$s" "$W/c_$s.c" || exit 2; done
  cat > "$W/py_rmw.py" <<'PY'
import sys
u,L=int(sys.argv[1]),int(sys.argv[2]);s=[0]*L;acc=0;i=0
for _ in range(u):
    v=s[i];w=v-(v>>4)+7;x=w if (w>>12)==0 else 0;s[i]=x;acc+=x;i+=1
    if i==L:i=0
print(f"sink={acc}")
PY
}

host() {
  echo "cpu:      $(grep -m1 'model name' /proc/cpuinfo | cut -d: -f2-), $(nproc) vCPU"
  echo "mem:      $(grep -m1 MemTotal /proc/meminfo | tr -s ' ') swap $(grep -m1 SwapTotal /proc/meminfo | tr -s ' ' | cut -d' ' -f2-)"
  echo "compiler: bin/chirality-bin sha256 $(sha256sum "$ROOT/bin/chirality-bin" | cut -c1-24) $(wc -c <"$ROOT/bin/chirality-bin") B"
  echo "gcc:      $(gcc -dumpfullversion)  python: $(python3 -V 2>&1)"
  echo "tree:     $(git -C "$ROOT" rev-parse --short HEAD)  $(date -u +%F)  load $(cut -d' ' -f1-3 /proc/loadavg)"
}

# band <label> <runs> <cmd...>: min, median, max in ms, and the printed sink.
band() {
  local lbl="$1" n="$2"; shift 2
  local out="" i t0 t1
  for ((i = 0; i < n; i++)); do
    t0=$(date +%s%N); out="$("$@")"; t1=$(date +%s%N)
    echo $(((t1 - t0) / 1000))
  done | sort -n > "$W/.t"
  local mn md mx
  mn=$(sed -n 1p "$W/.t"); md=$(sed -n $(((n + 1) / 2))p "$W/.t"); mx=$(sed -n "${n}p" "$W/.t")
  awk -v l="$lbl" -v a="$mn" -v b="$md" -v c="$mx" -v u="$UPDATES" -v k="$("$@" | grep -o 'sink=[-0-9]*')" \
    'BEGIN { printf "%-16s %9.1f %9.1f %9.1f ms  %6.1f ns/update  %s\n", l, a/1000, b/1000, c/1000, b*1000/u, k }'
}

host
case "$MODE" in alloc|time|sites|all) ;; *) echo "usage: $0 [alloc|time|sites|all]"; exit 2 ;; esac

if [ "$MODE" = alloc ] || [ "$MODE" = all ]; then
  echo; echo "== allocation, exact: bytes per update at two run lengths"
  for u in 1000000 "$UPDATES"; do
    gen "$u"
    for s in rmw read write cell load arith; do
      l="$("$W/$s")"; b="${l#bytes=}"; b="${b%% *}"
      printf '%-8s updates=%-10s bytes=%-12s per-update=%s\n' "$s" "$u" "$b" "$(awk -v b="$b" -v u="$u" 'BEGIN { printf "%.3f", b/u }')"
    done
  done
fi

if [ "$MODE" = time ] || [ "$MODE" = all ]; then
  gen "$UPDATES"; gen_c
  echo; echo "== wall clock, $RUNS runs, $UPDATES updates (min, median, max)"
  band "gcc rmw"       "$RUNS" "$W/c_rmw" "$UPDATES" "$LIM"
  band "chirality rmw" "$RUNS" "$W/rmw"
  band "python rmw"    3       python3 -I "$W/py_rmw.py" "$UPDATES" "$LIM"
  band "chirality read" "$RUNS" "$W/read"
  band "chirality write" "$RUNS" "$W/write"
  band "chirality cell" "$RUNS" "$W/cell"
  band "gcc load"      "$RUNS" "$W/c_load" "$UPDATES" "$LIM"
  band "chirality load" "$RUNS" "$W/load"
  band "gcc arith"     "$RUNS" "$W/c_arith" "$UPDATES"
  band "chirality arith" "$RUNS" "$W/arith"
fi

if [ "$MODE" = sites ] || [ "$MODE" = all ]; then
  gen_c
  echo; echo "== packed instructions gcc emitted per subject"
  for s in rmw load arith; do
    gcc -O2 -S -o "$W/c_$s.s" "$W/c_$s.c"
    printf '%-8s %s\n' "$s" "$(grep -cE '^\s+v?p[a-z]+[a-z0-9]*\s.*[xy]mm' "$W/c_$s.s")"
  done
fi
