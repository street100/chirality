#!/usr/bin/env bash
# region-buffer.sh -- the region-indexed buffer (E259), suite phase 61.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-region-buffer.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header and in
# docs/elements/specs/E259-region-indexed-buffer-SPEC.md §4. What is here:
#
#   - the roots tools/test/samples/e259/*.prog, each resolved once under
#     lib:prog; the judge compiles each with the compiler under test, the
#     candidate when CHIRALITY_COMPILE names one, else the promoted binary.
#     Every root imports only prelude/, ports/, memory/buf and memory/seal,
#     which no mutant edits, so one blob serves every compiler;
#   - prog/e259-region-buffer.prog, the listing and checker probe, and
#     prog/e259-clobbers.prog, the clobber probe, each resolved over lib/ and
#     again over each mutant's scratch lib/, since each imports what a mutant
#     edits;
#   - the fourteen mutants MB1 to MB14 of SPEC §4, each a compiler built from
#     prog/compiler.prog over a scratch lib/ with its edit.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/seal.sh's `edit`). A refused edit hands in the base
# source as the mutant's own, which the judge reads red. No `timeout` and no
# stderr file: every deadline is the judge's, through gj-run
# (records/author-calls.md:546, :547).
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"

CC="${CHIRALITY_COMPILE:-}"
[ -n "$CC" ] || CC="$REPO/bin/chirality-bin"
[ -x "$CC" ] || { echo "no compiler found (bin/chirality-bin)"; exit 2; }
JB_REPO="$REPO"
# shellcheck disable=SC1091
. "$HERE/judge.sh"
# each mutant's lib/ is a scratch tree (bin/chirality-resolve.sh:80-82)
export CHIRALITY_NO_CACHE=1

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT
FX="$HERE/samples/e259"
PROBE="$REPO/prog/e259-region-buffer.prog"
CLB="$REPO/prog/e259-clobbers.prog"
LDR=module/loader.chiral
X64=lowering/x64/mach.chiral
BYT=lowering/tal/bytes.chiral
LOW=lowering/upper/lower.chiral
SLE=lowering/upper/seal-erase.chiral
OPT=lowering/upper/optimize.chiral
EMT=lowering/compile-emit.chiral
CHK=lowering/tal/check.chiral

say() { echo "  build $1"; }

# edit FILE NEEDLE REPLACEMENT -> 0 when the needle matched once and FILE changed
edit() {
  local f="$1" n="$2" r="$3" k
  k="$(grep -cF -- "$n" "$f")"
  [ "$k" = 1 ] || { say "refused: needle matched $k time(s) in $f: $n"; return 1; }
  cp "$f" "$f.orig"
  NEEDLE="$n" REPL="$r" awk '{ i = index($0, ENVIRON["NEEDLE"]); if (i) $0 = substr($0, 1, i-1) ENVIRON["REPL"] substr($0, i + length(ENVIRON["NEEDLE"])); print }' "$f.orig" >"$f"
  if cmp -s "$f" "$f.orig"; then say "refused: the edit changed nothing in $f"; return 1; fi
  rm -f "$f.orig"
}

# blob LIB SRC OUT -> SRC resolved over LIB
blob() { ( cd "$REPO" && chirality_blob_file "$1:$REPO/prog" "$2" ) >"$3"; }

LINES="$S/lines"
mkdir -p "$S/elf"
echo "cc $CC" >"$LINES"
echo "tmp $S/elf" >>"$LINES"

# every root, by name; a root that does not resolve hands in an empty blob,
# which the judge reads red
for f in "$FX"/*.prog; do
  n="$(basename "$f" .prog)"
  blob "$REPO/lib" "$f" "$S/$n.blob" 2>/dev/null || { : >"$S/$n.blob"; say "$n did not resolve"; }
  echo "fx $n $S/$n.blob" >>"$LINES"
done
blob "$REPO/lib" "$PROBE" "$S/base.probe" 2>/dev/null || { : >"$S/base.probe"; say "the probe did not resolve"; }
blob "$REPO/lib" "$CLB" "$S/base.clb" 2>/dev/null || { : >"$S/base.clb"; say "the clobber probe did not resolve"; }
echo "probe base $S/base.probe" >>"$LINES"
echo "clb base $S/base.clb" >>"$LINES"

# mutant LABEL MOD STATUS -> `mut`, `probe` and `clb` lines; the caller has
# edited $S/lib-LABEL/MOD, STATUS 0, or had the edit refused
mutant() {
  local name="$1" mod="$2" ok="$3" L="$S/lib-$1"
  rm -f "$S/$name"
  if [ "$ok" = 0 ]; then
    cp "$L/$mod" "$S/$name.src"
    ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/$name.cblob" \
      && ( ulimit -s unlimited; "$CC" <"$S/$name.cblob" >"$S/$name" ) && [ -s "$S/$name" ] && chmod +x "$S/$name" \
      || { rm -f "$S/$name"; say "$name did not build"; }
  else
    cp "$REPO/lib/$mod" "$S/$name.src"
  fi
  blob "$L" "$PROBE" "$S/$name.probe" 2>/dev/null || { : >"$S/$name.probe"; say "the probe did not resolve over $name's lib/"; }
  blob "$L" "$CLB" "$S/$name.clb" 2>/dev/null || { : >"$S/$name.clb"; say "the clobber probe did not resolve over $name's lib/"; }
  echo "probe $name $S/$name.probe" >>"$LINES"
  echo "clb $name $S/$name.clb" >>"$LINES"
  echo "mut $name $S/$name $REPO/lib/$mod $S/$name.src" >>"$MUTS"
  rm -rf "$L" "$S/$name.cblob"
}
# scratch LABEL -> a fresh copy of lib/ at $S/lib-LABEL, never a symlink
scratch() {
  rm -rf "$S/lib-$1"; cp -a "$REPO/lib" "$S/lib-$1"
  [ ! -L "$S/lib-$1" ] || { say "$1: the scratch lib/ is a symlink"; exit 2; }
}
MUTS="$S/muts"; : >"$MUTS"
# m LABEL MOD NEEDLE REPLACEMENT
m() { scratch "$1"; edit "$S/lib-$1/$2" "$3" "$4"; mutant "$1" "$2" "$?"; }

m MB1 "$LDR" '(case (conv 0 (eval-term nil tyt) (eval-term nil fty))' '(case true'
m MB2 "$LDR" '(true (case (buf-carriers-empty? s)' '(true (case true'
m MB3 "$LDR" '(true (case (or (not (buf-unit-name? name)) (seal-unit-ok? s))' '(true (case true'
m MB4 "$X64" '(case w ((sw64) x-sstore-word) ((sw16) x-sstore-half) ((sw8) x-sstore-byte))' '(case w ((sw64) x-sstore-word) ((sw16) x-store-byte) ((sw8) x-sstore-byte))'
m MB5 "$X64" '(b1 139) (b1 68)) (bcat (b1 200)' '(b1 139) (b1 68)) (bcat (b1 136)'
m MB6 "$BYT" '(t-seq (ti-call 6 "nb-wcopy" (cons 2 (cons 0 (cons 5 (cons 4 nil)))))' '(t-seq (ti-call 6 "nb-id" (cons 0 nil))'
m MB7 "$BYT" '(t-seq (ti-call 9 "nb-wcopy" (cons 5 (cons 1 (cons 8 (cons 7 nil)))))' \
             '(t-seq (ti-call 9 "nb-wcopy" (cons 5 (cons 1 (cons 8 (cons 8 nil)))))'
m MB8 "$LOW" '((str-eq n "bbuf-used") (some (cons (i-const t (tt-i64) -1) (mk-unit-after (i-sput (sw64) p t i) d))))' \
             '((str-eq n "bbuf-used") (some (cons (i-con d "Unit" "unit" nil (tt-data "Unit" nil)) nil)))'
m MB9 "$SLE" '(str-eq n "seal-arr")' 'false'

# MB10, float-out: fold's definition runs a pass over each block that drops a
# second i-prim buf-new whose two sources are i-const registers equal to an
# earlier one's, and maps its dst onto the earlier register (rmap-block). The
# pass is declared at fold and defined after rmap-block, two edits to one file.
FOLD='(def fold (-> TFn TFn) (lam (fn) (case fn ((tfn name params ret body nregs) (tfn name params ret (fold-block body nil) nregs)))))'
FOLD_MB10='(declare fo-block (-> Block Block)) (def fold (-> TFn TFn) (lam (fn) (case fn ((tfn name params ret body nregs) (tfn name params ret (fo-block (fold-block body nil)) nregs)))))'
SPEC_LINE='(def specialize (lam (fn bindings) (specialize-raw fn bindings)))'
FO_DEFS='(declare fo-walk (-> (List Instr) (List (Pair I64 I64)) (List (Pair (Pair I64 I64) I64)) (List (Pair I64 I64)) (Pair (List Instr) (List (Pair I64 I64))))) (declare fo-find (-> (List (Pair (Pair I64 I64) I64)) I64 I64 (Maybe I64))) (def fo-find (lam (seen a b) (case seen (nil (none)) ((cons p r) (case p ((pair k d) (case k ((pair x y) (case (and (=i x a) (=i y b)) (true (some d)) (false (fo-find r a b))))))))))) (def fo-keep (-> Instr (List Instr) (List (Pair I64 I64)) (List (Pair (Pair I64 I64) I64)) (List (Pair I64 I64)) (Pair (List Instr) (List (Pair I64 I64)))) (lam (i r cs seen remap) (case (fo-walk r cs seen remap) ((pair o m) (pair (cons i o) m))))) (def fo-walk (lam (is cs seen remap) (case is (nil (pair nil remap)) ((cons i r) (case i ((i-const d ty v) (fo-keep i r (cons (pair d v) cs) seen remap)) ((i-prim d op srcs ty) (case (str-eq op "buf-new") (false (fo-keep i r cs seen remap)) (true (case srcs ((cons a r2) (case r2 ((cons b r3) (case (iassoc cs a) ((some va) (case (iassoc cs b) ((some vb) (case (fo-find seen va vb) ((some e) (fo-walk r cs seen (cons (pair d e) remap))) (none (fo-keep i r cs (cons (pair (pair va vb) d) seen) remap)))) (none (fo-keep i r cs seen remap)))) (none (fo-keep i r cs seen remap)))) (_ (fo-keep i r cs seen remap)))) (_ (fo-keep i r cs seen remap)))))) (_ (fo-keep i r cs seen remap))))))) (def fo-block (lam (blk) (case blk ((block is term) (case (fo-walk is nil nil nil) ((pair o m) (rmap-block m (block o term))))))))'
scratch MB10
edit "$S/lib-MB10/$OPT" "$FOLD" "$FOLD_MB10" && edit "$S/lib-MB10/$OPT" "$SPEC_LINE" "$SPEC_LINE $FO_DEFS"
mutant MB10 "$OPT" "$?"

m MB11 "$X64" '(or (str-eq k "bpt") (str-eq k "spt"))' '(str-eq k "bpt")'
m MB12 "$EMT" '(lam (obj) (case (blib-fns (plib-names buf-lib) obj)' '(lam (obj) (case true'
m MB13 "$SLE" '(true (sle-exit t "seal-arr exit" a))' '(true (sle-block t a))'
m MB14 "$CHK" '(ck-carrier-in? ce got (cons "Bbuf" nil))' 'false'

# the judge, last
judge_build "$REPO/prog/gate-region-buffer.chiral" gate-region-buffer-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  region-buffer: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES" "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
