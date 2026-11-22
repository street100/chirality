---
element: E385
slug: insecure-mark-values-address-typed
title: "**The insecure mark: a value's address is a typed record of alg, digest, size and chunk, checked against the bytes it names, and a party …"
design: arcs/parts/shrednet-SN16.md
status: audited
updated: 2026-11-22
---

# E385 SPEC: **The insecure mark: a value's address is a typed record of alg, digest, size and chunk, checked against the bytes it names, and a party …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN16.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `lib/prelude/fnv1a.chiral` (`prelude/fnv1a`) holds the
  tree's one FNV-1a-64, lifted unchanged from `lib/protocol/apc.chiral`, which
  imports it, with `block-id`'s output unchanged.
  `lib/protocol/shrednet/mark.chiral` holds `(Mark l)` over `(MarkAlg l)`
  (`fnv1a-64`), a 24 B `(MarkDigest l)`, a size refined `(>= 0)` and
  `(Chunking l)` (`ch-whole`); `mark-of`, `party-of`, the readers, the parse
  `mark-digest-of`, the order `mark-digest-cmp` (§7), the check `mark-check`
  answering `mc-held`, `mc-short`, `mc-over` or `mc-mismatch`; `(Party l)` and
  `(Socket l)` over `(Mark l)`; the constants `mark-crypto-form`,
  `party-crypto-form`, `socket-crypto-form`. Phase 174 (`tools/test/mark.sh`,
  judged by `prog/gate-mark.chiral`) holds the digest to RFC 9923's vectors
  little-endian (FD-238), the check's four arms, the parse's one accepted
  length, the order, the three kind refusals, a mark composite under an empty
  port set, `block-id` through the repoint, and the census that no module
  under `lib/` or `prog/` but this one names `fnv1a-64` or `ch-whole`. Nine
  module mutants are run on pinned red sets and one census mutant on its own.
- **Chosen shape:** Shape A (the digest a one-field data over 24 B), Shape F2
  (`fnv1a` lifted into `prelude/fnv1a`) and Shape S1 (the socket's type, constant
  and reader here, `socket-of` with `SN40`), `docs/arcs/parts/shrednet-SN16.md`
  §5 (`:308-335`), the face at `:337-375`, questions 1 to 18 at `:379-396`.
- **Non-goals:** `socket-of`, the service's type and the arm spellings, which
  `E394` (`SN40`) appends after this lands (§7); `enc-mark`, `dec-mark` and
  `party-digest-of`, which `E391` (`SN17`) appends after `E394` (§8). The write
  bound across parcels and what of a mark crosses the wire (`shrednet/SN17`,
  questions 12, 13). The secure arm, `chunked n` and the call into `E217`'s check
  (`shrednet/SN32`). The typed key and its binding (`shrednet/SN33`). A printed form (`SN40`, question 17). `E340`'s switch to the import (§5). No compiler change.

## 2. What the code forces

Read 2026-11-22 at `e7d1d20f`. Every probe below was compiled by the promoted
`bin/chirality-bin` (2,183,551 B, sha256 `7aa1941e…`) over a scratch overlay
root placed before `lib` and `prog` (`chirality_blob_file "<overlay>:lib:prog"`,
`bin/chirality-resolve.sh:269`), holding Step 1's two files, Step 2's module
and a copy of `E341`'s kind, `(data CryptoForm () (insecure))`. Each ran
through `tools/contain/contain.sh` at a 1536 MB cap: the VM measured 3,936 MB
total and 2,587 MB available, so the 3072 MB cap plus the script's reserve was
not admitted, as the design found (`:87-89`). Peak 44 MB over every probe
and mutant, 99 MB for the census walk. Sources sit in this run's scratchpad,
outside the tree. **Measured, unpinned.**

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/protocol/apc.chiral:15`, `:43-44`, `:122-130` | add `(import "prelude/fnv1a")` after `:15`; delete the two `declare` lines and `:123-130`, the comment moving to the new module; `:122`'s heading stays (design §6, `:451-458`) | the lines hold as cited: `:15` the prelude import, `:16` the render import, `:43-44` the two `declare` lines, `:122` the heading, `:123-125` the constants comment, `:126-130` the two defs. Applied to a copy (`diff`: one line added, ten deleted, 300 lines left), probe B1 compiles 139,647 B and exits 1: `block-id (r-hole "x")` equals `4553fb18180aaafe`, FNV-1a-64 of `1:x` | agrees |
| `lib/prelude/fnv1a.chiral`, new; `lib/prelude/ord.chiral:7-12` | sixteen lines, crossing-free by derivation (`:238-261`) | the module of Step 1 compiles with probe A2a under `(profile mkf-p (ports) (target mkf-svc))`, 74,111 B, exit 140, the low byte of `0xaf63dc4c8601ec8c` | agrees |
| the five importers of `protocol/apc` (design §2, `:66`) | none names `fnv1a` | re-grepped at `e7d1d20f`: `lib/protocol/vt-parser.chiral:4`, `prog/scriba/samples/t6_apc_roundtrip.prog:10`, `tools/test/samples/e174_row.prog:29`, `tools/test/samples/e314/e314_apc.prog:7`, the bare root `tools/test/row.sh:331-334`. A grep of `fnv` over `lib`, `prog` and `tools` source matches `apc.chiral` alone | agrees |
| `tools/test/row.sh:346-351`, M6 `:366`, M7 `:390`; `tools/test/guard-audit.sh:134-140` and its needles `tools/test/samples/e314/mut/M11.old` to `M18.old` | the step breaks no row and no mutant (`:529-536`) | M6 and M7 edit enc and dec lines by `sed` pattern, not by line number; the guard-audit needles are the defs `dec-str`, `dec-strs`, `dec-rends`, `dec-rows`, `dec-bool`, `dec`, none in the moved lines | agrees |
| `records/bounds-census.md:93-97`; `tools/bounds-census/verdicts.tsv:16`, `:100-102` | none named | the census rows print `apc.chiral` lines (`:153`, `:162`, …), as does `tools/bounds-census/census.tsv:66-71`'s line column, and the delete shifts them down by nine. The verdicts are keyed by file, def and ordinal, and the line is a display column (`tools/bounds-census/census.py:742`); Phase 116's RC3 asks only that the named trees exist (`tools/test/guard-audit.sh:158`) | agrees: no verdict and no count moves. The two new modules add no `str-sub` or `bslice` |
| the compiler closure | no generation (design §6, `:450`) | `prog/compiler.prog:13` imports `lowering/compile-all`; no module under `lib/lowering/`, `lib/typing/`, `lib/surface/`, `lib/module/`, `lib/prelude/` or `lib/evidence/` imports a `protocol/` module (grep, `e7d1d20f`) | agrees: `apc.chiral`, `prelude/fnv1a` and the mark module are leaves |
| `lib/protocol/shrednet/crypto-form.chiral` (`E341` Step 2, `docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:138-154`) | built before this element (question 14, `:392`) | absent at `e7d1d20f`; `E341` and `E342` are SPEC audited and unbuilt; `scriba/S16` is `open`, `unminted` (`docs/arcs/scriba-arc.md:124`), and `(data Mark ()` stands at `prog/scriba/mark-region.chiral:20`. `S16` is a real prerequisite, not a stray: `E342`'s Phase 139 fails when a name defined under `lib/protocol/shrednet/` has a second top-level site anywhere in `lib/` or `prog/` (`docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:18-26`), and scriba's `Mark` is that second site for this module's `Mark` (`docs/arcs/parts/shrednet-SN41.md:236`). Re-grepped by the SPEC audit at `7a6cb519` over every `def`, `declare`, `data`, `extern`, `porttype`, `profile` and `target` head and every arm head in `lib/` and `prog/`: `Mark` is the module's only colliding name, and no name carries a reserved component or bare word (`docs/arcs/parts/shrednet-SN41.md:270`) | **constrains:** Step 0 refuses to start until `E342`, `E341` and `S16` have landed |
| the face, design `:340-370`: `mark-make`'s digest bound by `let` | the face as written | `(let (d (mark-digest …)) …)` failed every compile, `load: cannot infer type parameters of mark-digest`: a constructor bound by `let` has no expected type to take its index from. With `(the (MarkDigest l) (mark-digest …))` every row below runs. `(some (mark-digest b))` at `mark-digest-of`'s result type and the record built at `mark-make`'s result type need no annotation | **constrains:** the `let`-bound digest is written under `the` |
| the face's sizes, design `:372-375` | `mark-make` the one introduction; no hash in the module | Step 2 adds four internal helpers beside `mark-make`: `mark-digest-word` (the 8 bytes, low `pack-u32` word first), `mark-zero-tail` (16 zero bytes, `brepeat (pack-u32 0) 4`), `mark-bytes-same-from` and `mark-tail-zero-from` (two `bget` loops), and two width constants `mark-digest-width` 24 and `mark-word-width` 8. No other module defines any of these names, or `mark-make`, re-grepped over `lib`, `prog` and `tools` | **constrains:** the helpers are module-internal; `E342`'s name check (Phase 139) runs over them with the face |
| `bget` past its buffer (`docs/definitions/bug-classes.md:54`, design position row `:418`) | the length test precedes every `bget` | `mark-tail-zero-from` and `mark-bytes-same-from` read `bget` only while `i < blen`, from `i` 0 or 8 upward; `mark-digest-same` calls the second only after `blen a = blen b`. Rows P2 and P3 run every length from 0 to 25 and every tail byte through the parse, and the rows child exits 0 | agrees |
| the byte order, design question 3 (`:381`); FD-238 (`records/findings.md:6762`) | little-endian, the low word first | RFC 9923 fixes it: a hash exchanged between platforms is little-endian, hash[0] the low byte (`RFC9923:365-373`, quoted in FD-238). V1's four inputs are FD-238's: `""`, `"a"`, `"foobar"`, and `"Hello!\x01\xFF\xED"` (`RFC9923:4714-4719`), whose high bytes exercise `bget`'s zero extension; all four digests read RFC 9923's values little-endian, then 16 zeros | agrees. The fourth vector joins the design's three (`:443`) |
| the kind refusals, design R1 to R3 (`:443`); `SN39`'s Q2 to Q4 | refused at load | measured: a value's mark at a `(Party party-crypto-form)` seat, a party at a `(Socket socket-crypto-form)` seat, and `(party (mark-of …))` at `(Party party-crypto-form)` each `load: type mismatch`; each accept twin (`party-of`; `socket` over `mark-make` at `socket-crypto-form`; `party` over `mark-make` at `party-crypto-form`) compiles and runs to 42 | **constrains:** every R row carries an accept twin, `E354`'s pattern. The socket fixtures build a socket by the open constructor over `mark-make`, as `SN39`'s Q3 did, until `SN40` |
| the port gate, `lib/typing/port-gate.chiral:17-20`; design A2a, A2b, K6, K7 (`:443`) | the module compiles under an empty port set; importing `protocol/render` or `protocol/apc` charges `put` | A2b (the mark module alone, `mark-check` and `mark-of` in `run`) compiles under `(ports)`, 78,207 B. K6 refuses A2a and A2b, K7 refuses A2b, each `profile (ports): def render-to-ansi-full-faces names crossing put outside the port set of profile mkf-p` | agrees. A2a and A2b judge the compile alone, so a value mutant leaves them green |
| `E341`'s census (Phase 138, `docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:27-36`, `:61`) | every data takes `CryptoForm` first; three four-item constants | the seven data take `(l CryptoForm)` first; the module's three `insecure` atoms are the bodies of `(def <part>-crypto-form CryptoForm insecure)`; the header spells no `insecure` | agrees. Fixtures and judge spell no `insecure` |
| the census N1, design question 8 (`:386`); [[decisions/decision-census-gates]] `:30-50` | a count, zero | a census gate accounts for every site: unlisted, stale and unowned entries block, and the view prints a tree with the change since the last reading. `E341`'s audited SPEC, unbuilt, fixes that form for its own census (`docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:64-65`): `GjEntry` and `gj-residue` (`lib/evidence/gate-judge.chiral:296-349`), a residue module under `tools/test/census/`, site keys `<path>:<head>:<name>:<i>`, a `CR-<name>-<n>` row written only under `--record`. A judge reading forms imports `surface/sexp` (`prog/gate-dep-seat.chiral:82`, `:117`), and registration's C2 is bounded to its own closure (`prog/gate-registration.chiral:40-42`). Measured: a walk of every tracked `.chiral`, `.prog` and `.port` under `lib/` and `prog/` (397 files) plus Step 2's module, by `read-all-forms` over `gj-read-path`, parses every file, finds zero sites in the tree and six in the module (the two data and `mark-make`'s four), peak 99 MB. The reader returns a string literal as `s-str` and an atom as `s-sym` (`lib/surface/sexp.chiral:12-16`), so the judge's needles, held as `Str` literals, are no site. `git ls-files` omits the module until Step 2's commit, so a walk list built from it alone never reaches the exemption on the pre-commit run | **constrains:** N1 is a census on `E341`'s form: residue `tools/test/census/mark-arm.chiral`, list `mark-arm-entries`, empty; keys repo-relative, as `E341`'s are; the walk exempts exactly `lib/protocol/shrednet/mark.chiral`, which the front end adds to the list when `git ls-files` lacks it, and N1 reads the exempt file's six sites; `mark.sh --record` appends `CR-mark-arm-1` on the first green run |
| the design's mutants K1 to K7 (`:443`) | each reds its rows | measured over the rows child, A2a, A2b and B1: K1 `V1`; K2 `P3`; K3 `C2`, `C3` (both read `mismatch`); K4 `C4` (reads `held`); K6 `A2a`, `A2b`; K7 `A2b`. K5 is a census mutant: the SPEC audit ran the walk probe over the same 398 paths with K5's file added, through `tools/contain/contain.sh` (peak 87 MB), and it read `hits 7`, one site in that file beside the module's six, against `hits 6` without it. The residue verdict over that site is `gj-residue`'s, first run by the phase | agrees |
| B1 and `F1`, design `:443` | B1 holds through the repoint | no mutant reaches B1 or the shared function: K1 to K4 edit the mark module, K6 and K7 the imports | **constrains:** K8 joins, the prime in `prelude/fnv1a` edited by 2: V1's `a`, `foobar` and `hello` lines, their F1 lines and B1 read red (B1 exits 0); `""` is unchanged, since no byte multiplies |
| fixture names, `tools/test/arity.sh:39-44` | none | three censuses grep `lib prog tools` for `^\((def\|data\|declare) <name>` | **constrains:** fixtures take `mkf-`, the judge `gmk-`; neither has a site at `e7d1d20f` |
| the fixture directory, `tools/test/user-refusal.sh:62` | `tools/test/samples/e385/` | Phase 44 compiles `tools/test/samples/*.chiral` at the top level alone | agrees |
| `bslice` in a fixture; `records/bounds-census.md:4-5` | none | the census covers `lib/` and `prog/`; fixtures under `tools/test/samples/` already call it (`e151_string_stdlib.prog`, `e173_matcher.prog`) | agrees: fixtures may slice; the module and the judge do not |
| `tools/test/run-tests.sh`, the phase | one phase line (design §6, `:449`) | `run_phase` lines reach 165 at `e7d1d20f`; SPECs claim up to 173 (`E379`). `Phase 174` and `run_phase 174` occur nowhere under `docs/`, `records/`, `tools/` or `.planning/DISPATCH-QUEUE.md`, working tree included | **constrains:** Phase 174, re-grepped at Step 0; the line cut against the index's copy |
| the registration witness, `prog/gate-registration.chiral:31-38` | none | every judge is named by a `judge_build` call or the one assignment it reads | **constrains:** one `JUDGE=` line (precedent `tools/test/route.sh:39`) |

- **Constraints carried into §3:** the order `E342`, `E341`, `S16`, then this
  element; the `let`-bound digest under `the`; the four helpers and two width
  constants; accept twins on R1 to R3; A2 rows judging the compile only; N1 on
  `E341`'s census form with its residue module and `CR-mark-arm` reading; K8;
  `mkf-` and `gmk-`; fixtures under `tools/test/samples/e385/`; the `JUDGE=`
  line; Phase 174 cut against the index; N1's keys repo-relative, its needles
  `Str` literals, the module always in its walk list.
- **Refusals:** none. Every target admits Shapes A, F2 and S1.

**Prior art.** The design's rows stand: OCI's content descriptor carries `size`
beside the digest, never negative, verified before the digest
(`OCIDESC:34-35`, `:37`, `:110`, FD-52, `records/findings.md:1277-1287`);
multihash names its algorithm in the name and warns that non-cryptographic
hashes do not suit content addressing (`MULTIHASH:154`); FD-118 pins the
self-certifying name the party's mark is (`records/findings.md:4091`). The
research the design owed before this SPEC fixed golden values is FD-238
(`records/findings.md:6762`): RFC 9923 publishes FNV-1a-64, its vectors and
its little-endian exchange order; a Python mirror of `apc.chiral`'s loop
matched the authors' 203 reference inputs, and a compiled probe of `fnv1a`
held all eight of its checks. Go's `hash/fnv` as the function's home precedent stays
unpinned (queries over `records/findings.md` this stage: `hash/fnv`, `golang`,
nothing on point); the home rests on `MAP.md:113` and `lib/prelude/ord.chiral`.
The gate's form is known-answer vectors from the published standard, FD-238's,
with a run mutant on every row, as the author ruled for every gate row
(`records/author-calls.md:549`).

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check

- **Target:** none written.
- **Change:** at the build's HEAD confirm `E342`, `E341` and `scriba/S16` have
  landed: `run_phase 139` and `run_phase 138` in `tools/test/run-tests.sh`,
  `lib/protocol/shrednet/crypto-form.chiral` tracked and holding
  `(data CryptoForm () (insecure))`, and no top-level site or arm head
  spelled `Mark` anywhere in `lib/` or `prog/` (Phase 139's second site, §2).
  Re-run §2's name grep (the face, the helpers, `mkf-`, `gmk-`); confirm
  `lib/prelude/fnv1a.chiral`, `lib/protocol/shrednet/mark.chiral`,
  `tools/test/samples/e385/`, `tools/test/census/mark-arm.chiral`,
  `prog/gate-mark.chiral` and `tools/test/mark.sh` absent; re-grep `Phase 174`
  and `run_phase 174`; re-read `apc.chiral:15`, `:43-44`, `:122-130` as §2
  cites them. Any miss stops the run and returns to the session.
- **Size:** none.

### Step 1: lift `fnv1a` into `prelude/fnv1a`

- **Target:** `lib/prelude/fnv1a.chiral`, new; `lib/protocol/apc.chiral`.
- **Change:** the new module is this text, measured in §2:

  ```
  ; fnv1a.chiral -- FNV-1a-64 over Bytes to an I64, as RFC 9923 defines it
  ; (records/findings.md FD-238). Lifted unchanged from lib/protocol/apc.chiral
  ; by E385 (docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md),
  ; so block-id and the shrednet mark share one definition.
  ;   Constants are DECIMAL literals (the sexp reader is decimal-only): offset
  ;   basis -3750763034362895579 (the i64 whose bit pattern is 0xcbf29ce484222325),
  ;   prime 1099511628211 (0x100000001b3). `*` wraps two's-complement I64 = mod 2^64.

  (import "prelude/prelude")

  ; Binds no extern and imports nothing that does: its crossings are empty by
  ; derivation, as prelude/ord's are.
  (module prelude/fnv1a (cat A) (alt upper))

  (declare fnv1a          (-> Bytes I64))
  (declare fnv1a-go       (-> Bytes I64 I64 I64))

  (def fnv1a-go (lam (bs i acc)
    (case (=i i (blen bs))
      (true acc)
      (false (fnv1a-go bs (+ i 1) (* (bxor acc (bget bs i)) 1099511628211))))))
  (def fnv1a (lam (bs) (fnv1a-go bs 0 -3750763034362895579)))
  ```

  In `apc.chiral`: after `:15` add
  `(import "prelude/fnv1a")    ; fnv1a, block-id's hash (E385)`; delete
  `:43-44` and `:123-130`; `:122`'s heading, `hex16` and `block-id` are
  untouched. One commit, both files. Before it: Phases 15, 44 and 116 green
  on the edited tree, and probe B1's root (`block-id (r-hole "x")` equals
  `4553fb18180aaafe`) exits 1.
- **Size:** S, 22 lines new, 1 added and 10 deleted.

### Step 2: the mark module

- **Target:** `lib/protocol/shrednet/mark.chiral`, new.
- **Change:** this text, measured in §2, and §7's after `mark-check`. No
  `module` coordinate, as `E341`'s and `E354`'s modules carry none. The
  header spells no `insecure` and no needle of §4 or §7. A leaf, as §2 finds.

  ```
  ; mark.chiral -- the mark (E385, docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md;
  ; design docs/arcs/parts/shrednet-SN16.md). A mark names a value by its bytes:
  ; the digest's algorithm, a 24 B digest, the value's byte count and its
  ; chunking. This form's one algorithm is FNV-1a-64 (prelude/fnv1a), written as
  ; its 8 bytes little-endian, the low 32-bit word first, then 16 zero bytes; its
  ; one chunking is the whole value. A received digest is read only through
  ; mark-digest-of, exactly 24 B with a zero tail. mark-check compares the byte
  ; count with size before it recomputes the digest. A party is the mark of its
  ; key's bytes; a socket is the mark of (party, service), built by shrednet/SN40.
  ; Only this module cases over an algorithm or a chunking arm: shrednet/SN32
  ; replaces both here, and no caller sees the change.

  (import "prelude/prelude")
  (import "prelude/fnv1a")
  (import "protocol/shrednet/crypto-form")
  (import "prelude/ord")
  (def mark-crypto-form   CryptoForm insecure)
  (def party-crypto-form  CryptoForm insecure)
  (def socket-crypto-form CryptoForm insecure)

  (data MarkAlg     ((l CryptoForm)) (fnv1a-64))
  (data Chunking    ((l CryptoForm)) (ch-whole))
  (data MarkDigest  ((l CryptoForm)) (mark-digest (bytes Bytes)))
  (data Mark        ((l CryptoForm))
    (mark (alg (MarkAlg l)) (digest (MarkDigest l))
          (size (refine I64 (>= 0))) (chunk (Chunking l))))
  (data MarkChecked ((l CryptoForm))
    (mc-held (bytes Bytes)) (mc-short) (mc-over) (mc-mismatch))
  (data Party       ((l CryptoForm)) (party (pm (Mark l))))
  (data Socket      ((l CryptoForm)) (socket (sm (Mark l))))

  (def mark-digest-width I64 24)
  (def mark-word-width   I64 8)
  (def mark-zero-tail Bytes (brepeat (pack-u32 0) 4))

  ; FNV-1a-64's 8 bytes, little-endian: the low pack-u32 word, then the high one
  (def mark-digest-word (-> I64 Bytes)
    (lam (h) (bcat (pack-u32 (band h 4294967295)) (pack-u32 (shr h 32)))))

  ; the one introduction the three producers share; not called from outside
  (def mark-make (-> (0 l CryptoForm) Bytes (Mark l))
    (lam (l b)
      (let (d (the (MarkDigest l) (mark-digest (bcat (mark-digest-word (fnv1a b)) mark-zero-tail))))
        (let (n (blen b))
          (case (<i n 0)
            (true  (mark fnv1a-64 d 0 ch-whole))
            (false (mark fnv1a-64 d n ch-whole)))))))

  (def mark-of (-> Bytes (Mark mark-crypto-form))
    (lam (b) (mark-make mark-crypto-form b)))
  (def party-of (-> Bytes (Party party-crypto-form))
    (lam (k) (party (mark-make party-crypto-form k))))

  (def mark-size (-> (0 l CryptoForm) (Mark l) (refine I64 (>= 0)))
    (lam (l m) (case m ((mark a d n c) n))))
  (def mark-digest-get (-> (0 l CryptoForm) (Mark l) (MarkDigest l))
    (lam (l m) (case m ((mark a d n c) d))))
  (def mark-digest-bytes (-> (0 l CryptoForm) (MarkDigest l) Bytes)
    (lam (l d) (case d ((mark-digest b) b))))
  (def party-mark (-> (0 l CryptoForm) (Party l) (Mark l))
    (lam (l p) (case p ((party m) m))))
  (def socket-mark (-> (0 l CryptoForm) (Socket l) (Mark l))
    (lam (l s) (case s ((socket m) m))))

  ; byte i on, while i < blen a; the caller has shown blen a = blen b
  (declare mark-bytes-same-from (-> Bytes Bytes I64 Bool))
  (def mark-bytes-same-from
    (lam (a b i)
      (case (<i i (blen a))
        (false true)
        (true (case (=i (bget a i) (bget b i))
          (false false)
          (true (mark-bytes-same-from a b (+ i 1))))))))

  (def mark-digest-same (-> (0 l CryptoForm) (MarkDigest l) (MarkDigest l) Bool)
    (lam (l x y)
      (case x ((mark-digest a)
        (case y ((mark-digest b)
          (case (=i (blen a) (blen b))
            (false false)
            (true (mark-bytes-same-from a b 0)))))))))

  ; every byte from i to the end is zero
  (declare mark-tail-zero-from (-> Bytes I64 Bool))
  (def mark-tail-zero-from
    (lam (b i)
      (case (<i i (blen b))
        (false true)
        (true (case (=i (bget b i) 0)
          (false false)
          (true (mark-tail-zero-from b (+ i 1))))))))

  (def mark-digest-of (-> Bytes (Maybe (MarkDigest mark-crypto-form)))
    (lam (b)
      (case (=i (blen b) mark-digest-width)
        (false none)
        (true (case (mark-tail-zero-from b mark-word-width)
          (false none)
          (true (some (mark-digest b))))))))

  (def mark-check (-> (0 l CryptoForm) (Mark l) Bytes (MarkChecked l))
    (lam (l m b)
      (case m
        ((mark a d n c)
          (case (=i (blen b) n)
            (true (case (mark-digest-same l d (mark-digest-get l (mark-make l b)))
              (true (mc-held b))
              (false mc-mismatch)))
            (false (case (<i (blen b) n)
              (true mc-short)
              (false mc-over))))))))
  ```
- **Size:** M, 111 lines with `prelude/ord`'s import; §7 appends 24.

### Step 3: the fixtures

- **Target:** `tools/test/samples/e385/`, new. Each file opens with a one-line
  header naming its rows; none spells `insecure`; names take `mkf-`.
  - `rows.chiral`, no `compile-main`; imports `prelude/prelude`, `prelude/ord`,
    `ports/stdio`, `prelude/fnv1a`, `protocol/shrednet/crypto-form`,
    `protocol/shrednet/mark`. Entry `mkf-rows` at `(=> I64 I64)` prints, in
    order, then `end`, and answers 0, asserting nothing. Bytes print as
    space-separated decimals.
    - for each label and input `empty` `""`, `a` `"a"`, `foobar` `"foobar"`,
      `hello` `"Hello!"` followed by bytes 1, 255, 237: `v1 <label> <24 bytes>`
      of `mark-of`'s digest, `f1 <label> <fnv1a as I64>`, `v2 <label> <mark-size>`;
    - `v3 same|differs`: `party-of "key"`'s digest bytes against `mark-of "key"`'s;
    - `c c1` to `c c4`: `mark-check` of `mark-of "foobar"` against `foobar`,
      `fooba`, `foobarx`, `foobaz`, rendered `held` (and the carried bytes equal
      the input, else `held-other`), `short`, `over`, `mismatch`; `c c5`: the
      party of `key` checked at `party-crypto-form` against `key`;
    - `p1 same|differs|none`: `mark-digest-of` over the `foobar` mark's own 24 B,
      compared by `mark-digest-same` with that mark's digest;
    - `p2 <k>`: the count of `none` over the first `k` bytes of the digest
      followed by 8 zero bytes, for every `k` from 0 to 25 but 24;
    - `p3 <k>`: the count of `none` over the digest with byte `j` set to 1, for
      `j` from 8 to 23;
    - `a1 <a> <b> <c>`: one def generic in the index, `(-> (0 l CryptoForm) (Mark l) I64)`
      reading `mark-size`, applied to the `foobar` mark, the party of `key`'s
      mark and the mark of a socket built over `mark-make` at
      `socket-crypto-form` from `sock`; then §7's `o1` to `o3`, before `end`.
  - `r1r`, `r1a`, `r2r`, `r2a`, `r3r`, `r3a`: one top-level def each, as §2's
    kind row measured. The front end appends
    `(def compile-main (-> I64 I64) (lam (n) 42))`.
  - `a2a.chiral`: `prelude/prelude` and `prelude/fnv1a` alone,
    `(target mkf-svc (require mkf-run (-> I64 I64)))`, `mkf-run` answering
    byte 0 of `pack-u32` of `fnv1a "a"`, `(profile mkf-p (ports) (target mkf-svc))`,
    no `(total)`. `a2b.chiral`: the same over the mark module and its kind,
    `mkf-run` casing `mark-check` of `mark-of "a"` against `a`. The front end
    appends a `compile-main` calling `mkf-run`. (§2's probes named it `run`;
    the prefix keeps the fixtures under `mkf-`.)
  - `b1.chiral`: `protocol/render` and `protocol/apc`; `mkf-b1` answers 1 iff
    `block-id (r-hole "x")` is `4553fb18180aaafe`.
  - `n1-arm.chiral`: one def casing `fnv1a-64`, read only by the census walk
    under K5, never compiled.
- **Size:** M, about 140 lines over eleven files.

### Step 4: the residue module

- **Target:** `tools/test/census/mark-arm.chiral`, new.
- **Change:** a header naming N1 and its owner (`shrednet/SN32`, which moves
  the arms), and `(def mark-arm-entries (List GjEntry) nil)`, on
  `tools/test/census/gate-reach.chiral:1-30`'s form and `E341` Step 4's.
- **Size:** S, about 12 lines.

### Step 5: the judge

- **Target:** `prog/gate-mark.chiral`, new.
- **Change:** a raw entry module, entry `gate-mark-main`, importing
  `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/ports`,
  `runtime/proc`, `evidence/expect`, `evidence/gate-judge`, `surface/sexp`; no
  `protocol/` or `typing/` module, no `extern`, `porttype`, `str-sub` or
  `bslice`, and no atom `insecure`, `fnv1a-64` or `ch-whole`: N1's two
  needles are `Str` literals, which the reader returns as `s-str`, never a
  site (§2). Names prefixed `gmk-`. Its
  header lists inputs, rows and mutants, as `prog/gate-refine-empty.chiral:1-35`
  does. Inputs on stdin: `cc <path>`; `scratch <dir>`; `set base <dir>` and
  `mut <K> <dir>` for K1 to K4 and K6 to K10 (a set holds `rows.blob`, the six
  R blobs, `a2a.blob`, `a2b.blob`, `b1.blob` and the two module sources it was
  resolved over); `walk base <path>` per tracked file and `walk K5 <path>` per
  file of the K5 list; `readings <path>`; `mode full`.

  Each blob compiles as a child,
  `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"' <cc> <blob> <elf>`, through
  `gj-run-argv`, then runs as a child. Rows over one set, goldens held as
  literals from FD-238 and never computed by the judge:
  - **V1** four lines: `v1 empty 37 35 34 132 228 156 242 203`, `v1 a 140 236 1 134 76 220 99 175`,
    `v1 foobar 232 103 57 247 113 65 148 133`, `v1 hello 161 111 238 148 112 234 81 189`,
    each followed by sixteen ` 0`.
  - **F1** `f1 empty -3750763034362895579`, `f1 a -5808556873153909620`,
    `f1 foobar -8821353812377114648`, `f1 hello -4804801558171717727`.
  - **V2** `v2 empty 0`, `v2 a 1`, `v2 foobar 6`, `v2 hello 9`. **V3** `v3 same`.
  - **C1** `c c1 held`, **C2** `c c2 short`, **C3** `c c3 over`, **C4** `c c4 mismatch`, **C5** `c c5 held`.
  - **P1** `p1 same`, **P2** `p2 25`, **P3** `p3 16`, **P4** the rows child
    exits 0 with stderr empty and its last line `end`, after P2 and P3 have
    run every length from 0 to 25. A rows child failing P4 reds every rows line.
  - **R1 to R3**: each refused file exits non-zero with no non-empty ELF and its
    last non-empty stderr line exactly `load: type mismatch`; each twin
    compiles and runs to 42.
  - **A1** `a1 6 3 4`. **O1** to **O3**, the order: §7.
  - **A2a, A2b**: each compiles, exit 0 and a non-empty ELF. The ELF is not run.
  - **B1**: compiles and runs to exit 1.
  - **N1**, over the `walk base` list alone: `read-all-forms` over each file
    read by `gj-read-path`; every `fnv1a-64` or `ch-whole` atom in a file other
    than exactly `<repo>/lib/protocol/shrednet/mark.chiral` is a site, keyed
    `<path>:<head>:<name>:<i>` as `E341` keys its sites, `<path>` relative to
    the repo (the `<repo>/` prefix stripped), so an entry holds in any
    checkout; a file that fails to read or parse is a finding. N1 also
    requires the exempt file in the list with six atoms, printed
    `exempt lib/protocol/shrednet/mark.chiral 6`, so the exemption is read on
    every run. Sites and `mark-arm-entries` go to `gj-residue`; any unlisted,
    stale or unowned finding reds N1. The view is `E341`'s: the blocking tree
    on failure, the full tree with the change since the last
    `CR-mark-arm-<n>` row of `records/census-readings.md` on a pass. Under
    `--record`, after a green tally, the judge appends `CR-mark-arm-<n+1>` and
    retires the previous row, as `prog/gate-registration.chiral:1191` does;
    `measured:` reads `files=<n> sites=<n> listed=<n> exempt=6` and then every
    file holding a site as `<path>=<n>s` (none at the first reading).
  The base set must read every row ok. Under `mode full`, each `mut` set is
  first checked to hold a module source different from the base set's (equal
  reads that mutant red as unapplied), then judged by the same row functions,
  its whole red set compared with §4's table. K5 runs N1 over the `walk K5`
  list and must read N1 red, naming the one unlisted site. The judge prints
  one line per row and per mutant and exits 0 only when every row is ok and
  every red set matches.
- **Size:** L, about 300 lines.

### Step 6: the front end

- **Target:** `tools/test/mark.sh`, new.
- **Change:** the header and body of `tools/test/route.sh`: it judges nothing.
  `CC` from `CHIRALITY_COMPILE`, else `bin/chirality-bin`; `judge.sh` sourced;
  `JUDGE="$REPO/prog/gate-mark.chiral"` on one line. A `set_of LIB DIR` helper
  resolves each fixture with `chirality_blob_file "<lib>:$REPO/prog"`,
  appends its `compile-main` (`(mkf-rows x)` at `(=> I64 I64)`; `42` for the R
  files; `(mkf-run n)` for A2a and A2b; `(mkf-b1 n)` for B1), and copies
  `prelude/fnv1a.chiral` and `protocol/shrednet/mark.chiral` from that lib.
  The base set resolves over `$REPO/lib`. A `mutant LABEL FILE NEEDLE REPL`
  helper copies `lib/` to a scratch directory (refusing a symlink), applies
  the edit with `route.sh`'s `edit` (`tools/test/route.sh:46-54`; refused
  unless the needle matches once and the file changed; a refused edit hands in
  the base sources, which the judge reads red), and resolves its set; §4's
  seven module mutants and §7's two are its calls. The walk lists are
  `git ls-files lib prog` filtered to `.chiral`, `.prog` and `.port`, plus
  `lib/protocol/shrednet/mark.chiral` when that list lacks it (before Step 2's
  commit), made absolute; K5's is that list plus
  `tools/test/samples/e385/n1-arm.chiral`.
  The judge is built with `judge_build "$JUDGE" gate-mark-main`
  (`tools/test/judge.sh:51`) and run last, its lines on stdin. `--record` is
  passed through to the judge, which alone appends the reading. No `timeout`
  and no stderr file: every deadline is the judge's
  (`records/author-calls.md:546`, `:547`).
- **Size:** M, about 110 lines.

### Step 7: the phase line and the first reading

- **Target:** `tools/test/run-tests.sh`; `records/census-readings.md`.
- **Change:** `run_phase 174 "the insecure mark: RFC 9923 digest, size before digest, one parse length, arms in one module (E385)" mark.sh`
  after the last `run_phase` line, found by name. The patch is cut against the
  index's copy (`git show :tools/test/run-tests.sh`) and staged by
  `git apply --cached`, the line also added to the working copy, so no other
  lane's hunk enters it; the commit takes the whole index only when
  `git diff --cached --name-only` lists this step's paths alone, otherwise
  through a scratch index, `E342`'s procedure. Then `tools/test/mark.sh --record`
  once on the green tree appends `CR-mark-arm-1` at the end of
  `records/census-readings.md` (append only: rows there are cited by line).
- **Size:** S, one line and one row.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 1, 2 and 5 touch leaves outside
> the compiler closure (§2's closure row), so the promoted binary compiles
> them and nothing is promoted (`docs/definitions/working-discipline.md:23`,
> `:72`); the build confirms it by finding no `fnv1a-go` label in the
> resolved `prog/compiler.prog` blob. With no promotion the build takes no
> promotion lock, and Phase 174 runs on the binary HEAD carries before the
> commit. The stage changes `lib/`, `prog/` and `tools/` and runs the suite, so
> it runs as the one gate stage live
> (`docs/decisions/decision-dispatch-cadence.md:56-60`).

## 4. Conformance gate

- **Baseline:** no mark type exists and no phase reads one; `fnv1a` lives in
  `lib/protocol/apc.chiral:126-130`; Phase 174 is absent.
- **Expected:** Phase 174 prints every row ok on the base set, each module
  mutant's red set as pinned below, and K5 red on N1. Every needle occurs once
  in its file's text in §3 (checked by this run's mutant script, which refuses
  a count other than one). The measured column is what this run's probe
  printed over the rows child, A2a, A2b and B1 under each edit.

  | mutant | edit (needle → replacement) | breaks | measured | red set |
  |---|---|---|---|---|
  | K1 | `mark.chiral`: `(lam (h) (bcat (pack-u32 (band h 4294967295)) (pack-u32 (shr h 32)))))` → the same with each word byte-swapped and the high word first (`(bcat (pack-u32 <bswap32 (shr h 32)>) (pack-u32 <bswap32 (band h 4294967295)>))`, `bswap32 x` written as `(bor (shl (band x 255) 24) (bor (shl (band (shr x 8) 255) 16) (bor (shl (band (shr x 16) 255) 8) (band (shr x 24) 255))))`) | the byte order: big-endian | the four `v1` lines read each 8-byte prefix reversed (`203 242 156 228 132 34 35 37` for `""`) | V1 |
  | K2 | `mark.chiral`: `(case (mark-tail-zero-from b mark-word-width)` → `(case true` | the zero-tail test | `p3 0` | P3 |
  | K3 | `mark.chiral`: `(case (=i (blen b) n)` → `(case true` | the size test | `c c2 mismatch`, `c c3 mismatch` | C2, C3 |
  | K4 | `mark.chiral`: `(case (mark-digest-same l d (mark-digest-get l (mark-make l b)))` → `(case true` | the digest test | `c c4 held` | C4 |
  | K5 | the walk list gains `tools/test/samples/e385/n1-arm.chiral` | an arm cased outside the module | the walk probe, run by the SPEC audit: one site in that file beside the module's six (`hits 7` against `hits 6`); unlisted, since the list is empty. The `gj-residue` verdict is first run by the phase | N1 |
  | K6 | `fnv1a.chiral`: `(import "prelude/prelude")` → that line, then `(import "protocol/render")` | the lifted module's empty crossings | A2a and A2b refused, `profile (ports): def render-to-ansi-full-faces names crossing put outside the port set of profile mkf-p` | A2a, A2b |
  | K7 | `mark.chiral`: `(import "prelude/fnv1a")` → `(import "protocol/apc")` | the mark composite's empty crossings | A2b refused with the same line; A2a compiles | A2b |
  | K8 | `fnv1a.chiral`: `1099511628211))))))` → `1099511628213))))))` | the shared function, hence `block-id` | `v1` and `f1` for `a`, `foobar`, `hello` differ; B1 exits 0; `""` unchanged | V1, F1, B1 |

- **Named phase:** Phase 174, `tools/test/mark.sh`, judged by
  `prog/gate-mark.chiral`. The existing `protocol/apc` rows run as before in
  Phases 15 (`tools/test/row.sh`), 44 and 116.
- **Mutant:** K1 to K8 above, K9 and K10 in §7, each run by the phase; K5 over the walk, the
  rest over a scratch `lib/`.
- **Done when:** the suite is green with Phase 174 reading every row ok,
  every red set matching §4's table and §7's, `CR-mark-arm-1` recorded, Phases 15, 44
  and 116 unchanged from the baseline, and Phases 138 and 139 green with this
  module under their subject root (their printed counts move; no row's
  verdict does).

## 5. Residue and links

- **Deliberately unbuilt:**
  - `socket-of`, `mark-alg-word`, `mark-chunk-word`: `E394` (`SN40`, question
    11) appends them after this element lands and moves N1's exempt count to
    8 in that commit (§7); `enc-mark`, `dec-mark`, `party-digest-of`: `E391` (`SN17`, its Step 2a) appends them after `E394` and moves the count to 12 in that commit (§8); each part's printed form, `SN40` (question 17).
  - The write bound across parcels and the ask's grammar: `shrednet/SN17`
    (questions 12, 13).
  - The secure arm, `chunked n` and `mark-check`'s body calling `E217`'s check:
    `shrednet/SN32`. `E217` stays minted without a SPEC.
  - The typed key and its binding to the party mark: `shrednet/SN33`.
  - Kept constructors, so a `MarkDigest` cannot be built outside the module:
    `enforcement/N54`; until then the open constructor is `SN1`'s standing
    limit and the socket fixtures use it.
  - The seat fixture refusing an insecure mark where `secure` is named:
    `shrednet/SN44`.
  - The mark bank (design question 18): the orchestrating session, through
    `doc.py new-bank`.
  - CWE 328, a weak digest accepted as integrity, for
    [[bug-classes]] (design `:428-429`).
  - A `(total)` profile over any `fnv1a` importer is refused, since the
    checker reads `fnv1a-go`'s count up to `blen` as no measure (design probe
    F1t, `:134`): the totality line's.
  - Go's `hash/fnv` as the home's precedent, unpinned: a `research` run if a
    later stage leans on it.
- **Follow-on:** `E340`'s lane (`lowering-and-emit/LE53`), homed by the design
  (`:460-469`) and not edited here: its seat imports `prelude/fnv1a`,
  `kh-fnv-str` becomes `fnv1a` over `str->bytes`, `kh-fnv-go` is dropped, with
  `docs/elements/specs/E340-hashed-keyed-map-with-seat-SPEC.md:105`, `:203-204`,
  `docs/arcs/parts/lowering-and-emit-LE53.md:334` and
  `docs/banks/map-and-hash.md:127`, `:238`. If `E340` builds first it keeps
  its copy until Step 1 lands. `shrednet/SN17`, `SN20`, `SN21` read marks
  through this face; `E391` and `E381` key maps by `mark-digest-cmp` (§7).
- **Related:** [[arcs/shrednet-arc]] `SN1` (`E341`), `SN10` (`E354`), `SN16`,
  `SN17`, `SN32`, `SN33`, `SN39`, `SN40`, `SN41` (`E342`), `SN44`;
  [[arcs/crypto-primitives-arc]] `K5` (`E217`); `scriba/S16`; `E112`;
  [[decisions/decision-census-gates]]; FD-238, FD-52, FD-118.

## 6. SPEC audit, 2026-11-22

Run by `pipeline-audit` at SPEC level against the bundle of
`tools/pack/pack.py E385 --audit spec`, at HEAD `7a6cb519`. Verdict: **PASS**,
no blocking FLAG; the twelve FIXes below made in place. One probe ran, the
walk under K5, through `tools/contain/contain.sh` (cap 1024 MB, peak 87 MB).

**What held.**

- **The build order.** `E342` and `E341` are real: the module's directory and
  kind are `E341`'s, its names go under `E342`'s check. `scriba/S16` is real
  too, not a stray: Phase 139 fails on a second top-level site of any name
  under `lib/protocol/shrednet/`, and scriba's `(data Mark ()` at
  `prog/scriba/mark-region.chiral:20` is that site. `Mark` is the module's
  only collision; no other name, constructor included, has a site in `lib/`
  or `prog/`, and none meets a reserved word.
- **The lift.** `apc.chiral:15`, `:43-44`, `:122-130` read as cited; one line
  added and ten deleted. The five importers of `protocol/apc`
  (`vt-parser.chiral:4`, `t6_apc_roundtrip.prog:10`, `e174_row.prog:29`,
  `e314_apc.prog:7`, `row.sh`'s bare root) name no `fnv1a`, so none is edited:
  they reach `fnv1a` only through `block-id`, which B1 and the existing
  `protocol/apc` rows hold. No source under `lib`, `prog` or `tools` but
  `apc.chiral` spells `fnv`. The bounds-census lines are display columns
  (`tools/bounds-census/census.py:742`).
- **The goldens.** V1 and F1 recomputed from RFC 9923's definition: the four
  digests, their little-endian bytes and their signed values match FD-238's
  vectors and §3's literals; `1:x` gives `4553fb18180aaafe`. K8's prime + 2
  leaves `""` unchanged and moves `a`.
- **The mutant needles.** Each of K1 to K4 and K6 to K8 occurs on one line of
  §3's text, which `route.sh`'s `edit` needs (`tools/test/route.sh:46-54`,
  a line count); the red sets follow from the row arithmetic.
- **The phase.** `run_phase` reaches 165 in the working copy and the index;
  SPECs claim 166 to 173 (`E366` to `E379`); `Phase 174` occurs in this SPEC
  alone across `docs/`, `records/`, `tools/` and `.planning/`.

**FIXes.**

1. §2's build-order row named no reason `S16` gates the build; it now names
   Phase 139's second-site refusal and the collision grep. Step 0 checks for
   no `Mark` site anywhere in `lib/` or `prog/`, not only under
   `prog/scriba/`.
2. §2's N1 row said `E341` built its census form; `E341` is unbuilt, its
   audited SPEC fixes the form.
3. Step 5 forbade the judge to spell `fnv1a-64` or `ch-whole`, which leaves
   N1 no needle. It now forbids the atom: the needles are `Str` literals, read
   as `s-str`, never a site (`lib/surface/sexp.chiral:12-16`).
4. N1's keys carried absolute paths, so a future residue entry would hold in
   one checkout only. Keys are repo-relative, as `E341`'s are.
5. The walk list came from `git ls-files` alone, which lacks the module until
   Step 2's commit, so the exemption went unread on the pre-commit run. The
   front end adds the module when the list lacks it, and N1 requires
   `exempt lib/protocol/shrednet/mark.chiral 6`.
6. K5 was derived, not run. This audit ran the walk with K5's file added:
   `hits 7` against `hits 6`, one site in that file. §2 and §4 carry it; the
   `gj-residue` verdict over it is the phase's.
7. The `CR-mark-arm` reading had no `measured:` form and no retirement; both
   now follow `E341`'s and `prog/gate-registration.chiral:1191`.
8. Prior art cited FD-54 (`records/findings.md:1409`, the Keccak margin) for
   the gate's form; it now cites FD-238's vectors and
   `records/author-calls.md:549`. The FD-238 sentence said `apc`'s `fnv1a`
   matched 203 inputs; a Python mirror of its loop did, and a compiled probe
   held eight checks.
9. Step 1's module is 22 lines, not 23; Step 3 writes eleven files, not
   twelve.
10. A2a and A2b named their required def `run` against the `mkf-` rule; it is
    `mkf-run`, in the fixtures and the front end.
11. §2's bounds-census row adds `tools/bounds-census/census.tsv:66-71`, whose
    line column also shifts.
12. Done-when read Phases 138 and 139 "unchanged"; both now run over this
    module, so their counts move. They must stay green.

**For the session.** The ledger row reads mutants K1 to K7 and V1 over three
inputs; this SPEC runs K8 and a fourth vector. `scriba/S16` is `open` and
unminted in another lane, and this build waits on it.

## 7. ⚑ Revisit SN-25, 2026-11-22: the digest order, and what `E394` appends

⚑ The face had equality alone, `mark-digest-same` (Step 2, `:247-253`).
`shrednet/SN17` (`E391`) decision 9 asks this module, which alone knows the
layout, for a total order over `MarkDigest` (`docs/arcs/parts/shrednet-SN17.md:241`,
residue 2 at `:431-434`), and keys its asker's `Asked` by it (`:272`).
`shrednet/SN18` (`E381`) keys its four maps by a digest under it, the hold
`held` among them, and asks for no comparator over `Mark`
(`docs/arcs/parts/shrednet-SN18.md:308-312`, §8 at `:623-634`; records SN-21,
SN-24). One order serves both.

**The order.** `mark-digest-cmp : (0 l) (MarkDigest l) (MarkDigest l) -> Ord`,
the comparator `E27`'s maps take (`lib/prelude/map.chiral:1-3`), over `Ord` and
`i64-cmp` from `lib/prelude/ord.chiral:14-20`; Step 2 imports `prelude/ord` at
`:188`. Two digests compare by byte count first, the shorter before; at equal
counts byte by byte from byte 0, the first differing byte deciding, each byte
unsigned as `bget` reads it (§2, `:70`). Every digest the module makes or
parses is 24 B, so over those the order is bytewise over the 24 B as stored.
Byte 0 is the FNV word's low byte (question 3, little-endian), so the order is
not the word's numeric order, signed or unsigned. No consumer reads a numeric
order: `E27` asks a total comparator, and `SN20`'s salt hashes the hold in the
order its map iterates, whatever that order is
(`docs/arcs/parts/shrednet-SN20.md:309`). The count decides only between
digests of different widths, which the open constructor builds until
`enforcement/N54` (§5); with it the order is total over every `MarkDigest` and
answers `eq` exactly where `mark-digest-same` answers true. Every byte is read,
so `SN32`'s secure arm, whose tail bytes carry digest, keeps the order as it is.

**Prior art.** NDN's canonical order of a name component, the implicit SHA-256
digest component among them (NDNNAME:133): NDNNAME:137 "If *a* is shorter than
*b* (i.e., has fewer bytes), then *a* comes before *b*." and NDNNAME:138 "If *a*
and *b* have the same length, then they are compared in lexicographic order
based on absolute value of octet values (e.g., ordering based on memcmp()
operation.)", pinned as NDNNAME with FD-241's set (FD-241 at
`records/findings.md:6827`). The tree's `str-cmp` sets a prefix before its
extension instead (`lib/prelude/string.chiral:72-75`); at equal counts the two
agree. Its loop `su-cmp-bytes` is the string module's private helper, so the
mark module carries its own. Queries of `records/findings.md` this stage for
`canonical order`, `memcmp` and `lexicograph` found no row on a digest order.

**The text**, appended to Step 2's module after `mark-check`, 24 lines:

```

  ; the one total order over digests, which every E27 map keyed by a digest
  ; takes (E381, E391): the shorter first, then byte by byte from byte 0 as
  ; stored, each unsigned. Every digest made or parsed here is 24 B, so on
  ; those it is bytewise. The loop reads while i < blen a = blen b.
  (declare mark-bytes-cmp-from (-> Bytes Bytes I64 Ord))
  (def mark-bytes-cmp-from
    (lam (a b i)
      (case (<i i (blen a))
        (false (eq))
        (true (case (<i (bget a i) (bget b i))
          (true (lt))
          (false (case (<i (bget b i) (bget a i))
            (true (gt))
            (false (mark-bytes-cmp-from a b (+ i 1))))))))))

  (def mark-digest-cmp (-> (0 l CryptoForm) (MarkDigest l) (MarkDigest l) Ord)
    (lam (l x y)
      (case x ((mark-digest a)
        (case y ((mark-digest b)
          (case (i64-cmp (blen a) (blen b))
            ((lt) (lt))
            ((gt) (gt))
            ((eq) (mark-bytes-cmp-from a b 0)))))))))
```

`Ord`'s arms are cased as `lib/typing/ty-cmp.chiral:27-31` cases them.
`mark-bytes-cmp-from` reads `bget` only while `i < blen a`, and
`mark-digest-cmp` calls it only once `blen a = blen b`: §2's `bget` row
(`:69`) holds for this loop as for `mark-bytes-same-from`. It is a fifth
module-internal helper beside §2's four (`:68`), and its count up to `blen` is
the measure the checker does not read, as `fnv1a-go`'s is (§5). Neither name
has a site under `lib`, `prog` or `tools` (`git grep -w`, `ae9c3229`);
`E342`'s check runs over both with the face. No data is added, so `E341`'s
census reads as before; no arm atom is added, so N1's exempt count stays 6.

**The rows.** `rows.chiral` builds five digests at `mark-crypto-form` by the
open constructor under `the` (§2, `:67`), their bytes sliced as the `hello`
input's are (§2, `:79`): `dX` byte 1, six zero bytes, byte 127 and sixteen zero
bytes; `dY` byte 2 and 23 zero bytes; `dZ1` 24 zero bytes; `dZ2` 23 zero bytes
and byte 1; `dS` byte 255 and 22 zero bytes, 23 B. After `a1` it prints, each
verdict `lt`, `eq` or `gt`: `o1` `mark-digest-cmp` of (`dX`, `dX`), (`dX`,
`dY`), (`dY`, `dX`); `o2` of (`dZ1`, `dZ2`), (`dZ2`, `dZ1`); `o3` of (`dS`,
`dY`), (`dY`, `dS`). The judge's rows, goldens held as literals:

- **O1** `o1 eq lt gt`: the three verdicts, byte 0 deciding where byte 7, the
  word's high byte, decides the other way.
- **O2** `o2 lt gt`: the 24th byte read.
- **O3** `o3 lt gt`: the shorter first, though its byte 0 is the larger.

P4 covers them: the rows child exits 0 with its last line `end`. The goldens
and the red sets below come from a Python mirror of the text above, not from a
compile.

| mutant | edit (needle → replacement) | breaks | derived | red set |
|---|---|---|---|---|
| K9 | `mark.chiral`: `((eq) (mark-bytes-cmp-from a b 0))` → `((eq) (i64-cmp (bget a 7) (bget b 7)))` | byte 0 first: the order read from the word's high byte | `o1 eq gt lt`, `o2 eq eq` | O1, O2 |
| K10 | `mark.chiral`: `(case (i64-cmp (blen a) (blen b))` → `(case (i64-cmp 0 0)` | the count first | `o3 gt lt`; the loop stops at byte 0, so no `bget` reads past `dS` | O3 |

Each needle occurs once in Step 2's module with this text, and nowhere in
`E394`'s appended text
(`docs/elements/specs/E394-connection-skeleton-one-unrestricted-record-SPEC.md:171-192`).
No mutant of §4 reaches O1 to O3: the five digests are built from bytes, not by
`mark-make`, so K1 and K8 keep their red sets; K2 to K4 edit lines the order
never calls; K7 replaces `(import "prelude/fnv1a")` and leaves `prelude/ord`'s.

**What `E394` appends.** `shrednet/SN40`'s element `E394`, SPEC audited at
`cbb9cdb1`, appends `socket-of` (the party's 24 B name, the service's byte
count as 8 B little-endian by `mark-digest-word`, then the service's bytes) and
the two arm spellings `mark-alg-word` and `mark-chunk-word` to this module, and
in the same commit moves the judge's exempt literal from 6 to 8, one arm atom
in each spelling's pattern (its Step 2, `:167-200`; its §2, `:67`). It builds
after this element (its Step 0, `:124-130`). This SPEC builds none of the
three: N1 reads `exempt lib/protocol/shrednet/mark.chiral 6`, and Step 5 holds
the 6 as one literal, the one `E394`'s Step 0 reads. `E394`'s text lands at
the module's end, after this section's, and none of its readings moves: its
count is of arm atoms, of which this text has none, and its needles occur
nowhere above.

**Size.** Step 2's module 111 lines and this text 24, 135 in all; the fixture
about 15 lines more and the judge about 10.

**Not measured.** The compiler is on hold on this VM, so nothing here was
compiled. Owed before the build lands, through `tools/contain/contain.sh`:
the module with this text compiles, O1 to O3 read as derived, K9 and K10 red
on their sets and no other mutant's set moves, and A2b still compiles under
`(ports)` with `prelude/ord` imported, which binds no extern
(`lib/prelude/ord.chiral:9-12`). Status `draft`, for a SPEC re-audit.

## 8. ⚑ Revisit SN-38, 2026-11-22: what `E391` appends

⚑ §5 named `E394` as the one later writer of this module, and `SN21`
residue 6 (`docs/arcs/parts/shrednet-SN21.md:475-484`) left its three mark
defs to `E402`'s build or `E391`'s. Revisit SN-34 (`records/shrednet.md`;
`docs/arcs/parts/shrednet-SN17.md` §14 at `:1101-1207`) settled it on
`E391`, whose SPEC §9 carries the text
(`docs/elements/specs/E391-verbs-destinations-payload-reads-ask-SPEC.md:726-908`).
`E402` appends nothing to this module.

**The appenders, in build order.** This element writes the module and holds
N1's exempt literal at 6: the two data and `mark-make`'s four (Step 5,
`:381-382`). `E394` (`SN40`) appends `socket-of`, `mark-alg-word` and
`mark-chunk-word` and moves the literal from 6 to 8 in its own commit, one arm
atom in each spelling's pattern (§7; its Step 2,
`docs/elements/specs/E394-connection-skeleton-one-unrestricted-record-SPEC.md:167-200`).
`E391` (`SN17`) appends `SN21`'s `enc-mark`, `dec-mark` and `party-digest-of`
(`docs/arcs/parts/shrednet-SN21.md:273-274`) after `E394`'s text and moves the
literal from 8 to 12 in its own commit, its Step 2a: one pattern atom in each
of `enc-mark`'s two cases and the two atoms of `dec-mark`'s one construction
(`E391` SPEC `:769-805`). Its Step 0 reads the literal at 8 (`:133`). This
SPEC builds none of the six defs, and its Step 5 holds the 6 as one literal.

**What holds.** The appended text, as `E391` describes it, repeats no needle
of §4 or §7: its length test spells 34 and not K3's `(case (=i (blen b) n)`;
`dec-mark` and `party-digest-of` call `mark-digest-of` and never spell K2's
`(case (mark-tail-zero-from b mark-word-width)`; `enc-mark` calls
`mark-digest-word` for the size, so K1's body stays the one copy; nothing
recomputes a digest (K4) or orders digests (K9, K10); its one import line, `(import "memory/buf")` beside Step 2's four (`:185-188`) for the two byte loops, is not K7's needle `(import "prelude/fnv1a")`, which still matches once, and K7's red set holds; A2a and A2b compiling the module under `(ports)` with that import is `E391`'s P9 to read.
N1's census outside this module is unmoved: the only arm atoms `E391` writes
are the four above, inside this module (`E391` SPEC `:788` and the two cases),
and its fixtures, the 23 B open-built marks of E3 and M1 among them, sit under
`tools/test/samples/e391/`, outside the `lib/` and `prog/` walk. No data is
added, so `E341`'s census reads as before. No row or mutant of this SPEC moves.

**Prior art.** The tree's own: `E394`'s append and literal move in one commit,
named here by SN-25. Published practice for one decoder taking new kinds,
Bitswap 1.2.0 (FD-241 at `records/findings.md:6827`), is SN-34's and bears on
`E391`'s codec, not on this module.

Lines 1 to 729 still number 729, each edit in place: §1's non-goals
(`:38-43`) and §5's first unbuilt item (`:489-491`). Status stays `draft`, the
SPEC re-audit SN-25 owes reading this section with §7. Not measured: the
compiler is on hold; `E391`'s P9 owes Phase 174 over the appended text with
the literal at 12 and at 8.

## 9. SPEC re-audit of §7 and §8, 2026-11-22

**PASS, text-level, after two FIXes**, each an in-line edit, so lines 1 to
775 still number 775 and every citation into them holds. Read at `ef1e8ffb`
against the pack bundle for `E385 --audit spec`, beside `E391`'s SPEC §9,
`E394`'s Step 2 and `SN17` §14, re-audited in the same pass. The compiler is
on hold, so §7's derived readings stay owed through `contain.sh` as §7 says.

- **The order (§7).** `Ord` and `i64-cmp` at `lib/prelude/ord.chiral:14-20`,
  `E27`'s comparator at `lib/prelude/map.chiral:1-3`, `prelude/ord`'s import
  at `:188`, the arms cased as `lib/typing/ty-cmp.chiral:27-31` cases them,
  `str-cmp`'s prefix rule at `lib/prelude/string.chiral:72-75`. The text is
  24 lines and Step 2 plus it 135. Neither name has a site under `lib`,
  `prog` or `tools` (`git grep -w`, `ef1e8ffb`). O1 to O3 recomputed by hand
  from the five digests: `o1 eq lt gt`, `o2 lt gt`, `o3 lt gt`; under K9
  `o1 eq gt lt`, `o2 eq eq`, O3 unmoved; under K10 `o3 gt lt`, the loop
  stopping at byte 0 of the 23 B `dS`, O1 and O2 unmoved. Each needle occurs
  once in Step 2 with §7's text and in neither appender's text.
- **Prior art (§7).** NDNNAME:133, :137 and :138 read as quoted. FIX: the pin
  was cited by its `.planning/sources/` path, the agent tier; it is now cited
  as NDNNAME inside FD-241 (`records/findings.md:6827`), whose evidence
  registers it.
- **The appenders (§8).** In build order: this element 6 (Step 5,
  `:381-382`, the two data and `mark-make`'s four); `E394` 6 to 8, one
  pattern atom in each of `mark-alg-word` and `mark-chunk-word` (its SPEC
  `:188-191`, `:195`); `E391` 8 to 12, one in each of `enc-mark`'s two cases
  and two in `dec-mark`'s construction (its SPEC `:769-805`, `:788`), its
  Step 0 reading 8 (`:133`). `E402` appends nothing here. §1's non-goals and
  §5's first unbuilt item say the same; the catalog row
  (`docs/elements/catalog.md:816`) gives the count 6, then 8, then 12.
- **What holds (§8).** FIX: §8 said the appended text imports no module.
  `E391`'s `enc-mark` and `dec-mark` are byte loops over a `Bbuf`, and this
  module's four imports reach no `memory/buf`, so `E391`'s Step 2a now adds
  `(import "memory/buf")` beside them; §8 now says so, that the line is not
  K7's needle, and that A2a and A2b with it under `(ports)` are `E391`'s P9
  to read. The other needle claims hold: 34 spelled where K3 spells `n`,
  `mark-digest-of` called where K2's loop would be copied, `mark-digest-word`
  called for the size so K1's body is one copy, and no recompute (K4) or
  order (K9, K10). The census outside the module is unmoved: `E391`'s arm
  atoms sit in this module and its fixtures under `tools/test/samples/e391/`,
  outside the walk.
- **Earlier fixes.** §6's twelve re-read and held where §7 and §8 touch them:
  N1's repo-relative keys, the exempt file read on every run, the `Str`
  needles, K5's measured `hits 7`.

Status `audited`. Nothing under `lib/` or `prog/` changed. Next: implement,
after `E341`, `E342` and `scriba/S16` land.
