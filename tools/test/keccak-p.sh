#!/usr/bin/env bash
# keccak-p.sh -- the Keccak-p[1600, nr] permutation (E205), suite phase 38.
#
# Step 1 of docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md: the two
# constant generators in lib/crypto/keccak-p.chiral, rho-off and rc-bit. Steps
# 2 to 5 wait on the Bits n family and add their rows here.
#
# The fixture prints what the module computes and asserts nothing. Every
# published value is read from the tracked pin .planning/sources/KECCAKIV1600.txt
# after its sha256 is checked against the pin's .meta, so the gate transcribes
# no table either.
#
#   P1  the pin's sha256 equals its .meta, and it holds 24 RC lines and 25
#       RhoOffset lines
#   C1  no module in the compiler's closure is under crypto/, so a change to
#       this module owes no compiler generations (the SPEC's section 2)
#   G1  check 4: rho-off at each of the 25 lanes equals RhoOffset[x][y],
#       KECCAKIV1600:30-54                                          [M1,M2]
#   G2  check 4: the 25 offsets are pairwise distinct (KECCAKREF:680)  [M2]
#   G3  check 5: for each of the 24 rounds, rc-bit's seven bits placed at
#       2^j - 1 (KECCAKREF:205) and every other bit 0 equal RC[ir][0][0],
#       KECCAKIV1600:3-26                                              [M3]
#
#   M1  the origin's offset 0 made 32, a value no lane holds: one offset
#       changed, G1 alone red
#   M2  the origin's offset 0 made 1, lane (1, 0)'s: two offsets equal, G1 and
#       G2 red
#   M3  the LFSR read at t + 1: G3 alone red
#
# Each mutant is a sed over a scratch lib/ copy (crypto.sh's harness, since
# the module is outside the compiler's closure and tools/test/mutant.sh would
# score it inert), refused when the needle does not match once or the sed
# changed nothing, and it pins its whole red set. Zero Python.
set -uo pipefail
T0=$SECONDS

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"

CC="${CHIRALITY_COMPILE:-}"
[ -n "$CC" ] || CC="$REPO/bin/chirality-bin"
[ -x "$CC" ] || { echo "no compiler found (bin/chirality-bin)"; exit 2; }
# shellcheck disable=SC1091
. "$REPO/bin/chirality-resolve.sh"

MOD="$REPO/lib/crypto/keccak-p.chiral"
[ -f "$MOD" ] || { echo "  FAIL  $MOD missing: a gate without its module cannot fail"; exit 2; }
PIN="$REPO/.planning/sources/KECCAKIV1600.txt"
PINMETA="$REPO/.planning/sources/KECCAKIV1600.meta"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
pass=0; fail=0
ok()  { echo "  ok    $1"; pass=$((pass+1)); }
bad() { echo "  FAIL  $1"; fail=$((fail+1)); }

# ─── the fixture ────────────────────────────────────────────────────────────
# One line per value: "rho X Y OFF" for the 25 lanes, "rc IR J BIT" for the
# 168 LFSR reads. Every guard is a nested case, since the refinement prover
# reads a guard joined by `and` as no guard.
FIXTURE="$TMP/kp_consts.prog"
cat >"$FIXTURE" <<'CHIRAL'
; kp_consts.prog -- E205 step 1 fixture. It prints values and asserts nothing.
(import "prelude/prelude")
(import "crypto/keccak-p")
(import "ports/stdio")

(def kp-line (=> Str I64 I64 I64 Unit)
  (lam (tag a b v)
    (let ((_ (put (str-cat tag " "))))
      (let ((_ (put (str-cat (i64->str a) " "))))
        (let ((_ (put (str-cat (i64->str b) " "))))
          (put (str-cat (i64->str v) "\n")))))))

; lanes in the pin's order: x fastest, then y
(def kp-rho (=> I64 I64 Unit)
  (lam (x y)
    (case (<=i 0 y)
      (true (case (<i y 5)
        (true (case (<=i 0 x)
          (true (case (<i x 5)
            (true (let ((_ (kp-line "rho" x y (rho-off x y))))
                    (kp-rho (+ x 1) y)))
            (false (kp-rho 0 (+ y 1)))))
          (false (unit))))
        (false (unit))))
      (false (unit)))))

(def kp-rc (=> I64 I64 Unit)
  (lam (ir j)
    (case (<=i 0 ir)
      (true (case (<i ir 24)
        (true (case (<=i 0 j)
          (true (case (<i j 7)
            (true (let ((_ (kp-line "rc" ir j (rc-bit ir j))))
                    (kp-rc ir (+ j 1))))
            (false (kp-rc (+ ir 1) 0))))
          (false (unit))))
        (false (unit))))
      (false (unit)))))

(def compile-main (=> I64 I64)
  (lam (_argc)
    (let ((_ (kp-rho 0 0)))
      (let ((_ (kp-rc 0 0)))
        0))))
CHIRAL

# build_raw LIBDIR OUT -> 0 and OUT holds the fixture's stdout (crypto.sh:226-234)
build_raw() {
  local lib="$1" out="$2" blob="$TMP/o.blob" elf="$TMP/o.elf"
  rm -f "$blob" "$elf"
  ( cd "$REPO" && chirality_blob_file "$lib:$REPO/prog" "$FIXTURE" ) >"$blob" 2>/dev/null || return 1
  ( ulimit -s unlimited; "$CC" <"$blob" >"$elf" 2>/dev/null ) || return 1
  [ -s "$elf" ] || return 1
  chmod +x "$elf"
  ( ulimit -s unlimited; "$elf" >"$out" 2>/dev/null ) || return 1
  [ -s "$out" ]
}

# ─── the published values ───────────────────────────────────────────────────
echo "=== E205 step 1: rho's offsets and iota's LFSR vs KECCAKIV1600 ==="
want_sha="$(sed -n 's/^sha256: //p' "$PINMETA" 2>/dev/null)"
got_sha="$(sha256sum "$PIN" 2>/dev/null | cut -d' ' -f1)"
nrc="$(grep -c '^RC\[' "$PIN" 2>/dev/null)"
nrho="$(grep -c '^RhoOffset\[' "$PIN" 2>/dev/null)"
if [ -n "$want_sha" ] && [ "$got_sha" = "$want_sha" ] && [ "$nrc" = 24 ] && [ "$nrho" = 25 ]; then
  ok "P1 KECCAKIV1600 matches its pinned sha256, 24 RC lines, 25 RhoOffset lines"
else
  bad "P1 KECCAKIV1600 moved or is short: sha $got_sha against '$want_sha', $nrc RC, $nrho RhoOffset"
  echo "  keccak-p: $pass passed, $fail failed"; exit 1
fi

# "x y off" per lane, from "RhoOffset[x][y] = off"
WANT_RHO="$(sed -nE 's/^RhoOffset\[([0-4])\]\[([0-4])\] = *([0-9]+)$/\1 \2 \3/p' "$PIN" | sort)"
# "ir HEX" per round, from "RC[ir][0][0] = HEX"
WANT_RC="$(sed -nE 's/^RC\[([0-9]+)\]\[0\]\[0\] = ([0-9A-F]{16})$/\1 \2/p' "$PIN" | awk '{printf "%d %s\n", $1, $2}')"

# ─── C1: the module is outside the compiler's closure ───────────────────────
ncl="$( cd "$REPO" && chirality_blob_file "lib:prog" prog/compiler.prog 2>/dev/null | grep -c '(module crypto/' )"
if [ "$ncl" = 0 ]; then ok "C1 the compiler's closure holds no crypto/ module, so no generations are owed"
else bad "C1 the compiler's closure holds $ncl crypto/ module(s): the build rule's generations are owed"; fi

# verdicts OUT -> "G1:ok G2:ok G3:ok" with FAIL in place of ok per red row,
# and the detail of each red row in $TMP/why. Mutants read their pins off this.
verdicts() {
  local out="$1" g1 g2 g3 got_rho offs ndist got_rc ir j bit c hex
  : >"$TMP/why"
  got_rho="$(awk '$1=="rho"{print $2, $3, $4}' "$out" | sort)"
  if [ "$(printf '%s\n' "$got_rho" | grep -c .)" = 25 ] && [ "$got_rho" = "$WANT_RHO" ]; then g1=ok
  else g1=FAIL; { echo "        G1 diff, want < > got:"; diff <(printf '%s\n' "$WANT_RHO") <(printf '%s\n' "$got_rho") | grep '^[<>]' | sed 's/^/          /'; } >>"$TMP/why"; fi

  offs="$(awk '$1=="rho"{print $4}' "$out")"
  ndist="$(printf '%s\n' "$offs" | grep . | sort -n | uniq | wc -l)"
  if [ "$(printf '%s\n' "$offs" | grep -c .)" = 25 ] && [ "$ndist" = 25 ]; then g2=ok
  else g2=FAIL; echo "        G2 $ndist distinct among: $(echo $offs)" >>"$TMP/why"; fi

  got_rc=""
  for ir in $(seq 0 23); do
    c=0
    for j in 0 1 2 3 4 5 6; do
      bit="$(awk -v i="$ir" -v k="$j" '$1=="rc" && $2==i && $3==k {print $4}' "$out")"
      case "$bit" in 0|1) ;; *) bit=x ;; esac
      [ "$bit" = x ] && { c=x; break; }
      c=$(( c | (bit << ((1 << j) - 1)) ))
    done
    if [ "$c" = x ]; then hex="(bit missing or not 0/1)"; else hex="$(printf '%016X' "$c")"; fi
    got_rc="$got_rc$ir $hex"$'\n'
  done
  got_rc="${got_rc%$'\n'}"
  if [ "$got_rc" = "$WANT_RC" ]; then g3=ok
  else g3=FAIL; { echo "        G3 diff, want < > got:"; diff <(printf '%s\n' "$WANT_RC") <(printf '%s\n' "$got_rc") | grep '^[<>]' | sed 's/^/          /'; } >>"$TMP/why"; fi

  echo "G1:$g1 G2:$g2 G3:$g3"
}

# ─── the real build: G1 to G3 ───────────────────────────────────────────────
OUT="$TMP/real.out"
if ! build_raw "$REPO/lib" "$OUT"; then
  bad "the fixture did not build or run against the real lib/"
  echo "  keccak-p: $pass passed, $fail failed"; exit 1
fi
V="$(verdicts "$OUT")"
row() { case " $V " in *" $1:ok "*) ok "$1 $2" ;; *) bad "$1 $2" ;; esac; }
row G1 "check 4: the 25 offsets equal RhoOffset[x][y] at every lane"
row G2 "check 4: the 25 offsets are pairwise distinct"
row G3 "check 5: the 24 constants assembled from rc-bit equal RC[ir][0][0] whole"
[ -s "$TMP/why" ] && cat "$TMP/why"

# ─── the mutants ────────────────────────────────────────────────────────────
# mutant NAME NEEDLE REPLACEMENT WANT-VERDICTS LABEL
# The scratch lib/ must be a real directory. cp -a copies a symlink as a
# symlink, and the edit would then write through it into the tree under test
# (crypto.sh:285-287).
mutant() {
  local name="$1" needle="$2" repl="$3" want="$4" label="$5" ml tgt nh mv
  ml="$TMP/mut-$name"; rm -rf "$ml"; cp -a "$REPO/lib" "$ml"
  if [ -L "$ml" ]; then bad "$name the scratch lib/ is a symlink; sed would write into the tree under test"; return; fi
  tgt="$ml/crypto/keccak-p.chiral"
  nh="$(grep -cF -- "$needle" "$tgt")"
  if [ "$nh" -ne 1 ]; then bad "$name needle matched $nh time(s), so the mutation would be a lie"; return; fi
  NEEDLE="$needle" REPL="$repl" awk '{ i = index($0, ENVIRON["NEEDLE"]); if (i) $0 = substr($0, 1, i-1) ENVIRON["REPL"] substr($0, i + length(ENVIRON["NEEDLE"])); print }' "$tgt" >"$tgt.new" && mv "$tgt.new" "$tgt"
  if cmp -s "$tgt" "$MOD"; then bad "$name the mutation did not change keccak-p.chiral"; return; fi
  if ! build_raw "$ml" "$TMP/$name.out"; then bad "$name did not build or run; an unbuilt mutant measures nothing"; return; fi
  mv="$(verdicts "$TMP/$name.out")"
  if [ "$mv" = "$want" ]; then ok "$name $label: RUN, verdicts $mv"; head -4 "$TMP/why"
  else bad "$name $label: verdicts $mv, pinned $want"; cat "$TMP/why"; fi
  rm -rf "$ml"
}

mutant M1 "(true 0)" "(true 32)" "G1:FAIL G2:ok G3:ok" \
  "the origin's offset made 32, one offset changed"
mutant M2 "(true 0)" "(true 1)" "G1:FAIL G2:FAIL G3:ok" \
  "the origin's offset made 1, equal to lane (1, 0)'s"
mutant M3 "(rc-walk 1 (+ j (* 7 ir)))" "(rc-walk 1 (+ (+ j (* 7 ir)) 1))" "G1:ok G2:ok G3:FAIL" \
  "the LFSR read at t + 1"

echo
echo "  keccak-p: $pass passed, $fail failed, $((SECONDS - T0))s wall (records, sets no bar)"
[ "$fail" -eq 0 ] || exit 1
exit 0
