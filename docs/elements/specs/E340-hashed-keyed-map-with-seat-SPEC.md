---
element: E340
slug: hashed-keyed-map-with-seat
title: **A hashed keyed map with a seat for its hash**
design: arcs/parts/lowering-and-emit-LE53.md
status: audited
updated: 2026-11-18
---

# E340 SPEC: **A hashed keyed map with a seat for its hash**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE53.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written against HEAD `5ef2a4c5`. Every `lib/lowering/tal/X.chiral:N` below reads
`lib/lowering/lower/X.chiral:N` once `E330` §3 step 3 lands
(`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:321-322`); module keys
`lowering/tal/*` read `lowering/lower/*` the same way, and `lib/lowering/upper/lower.chiral`
keeps its path.

## 1. Deliverable

- **After this runs:** `lib/prelude/hash-seat.chiral` holds the `KeyHash K` seat with
  two plain instances, `key-hash-str` (FNV-1a with `str-cmp`) and `key-hash-i64` (a
  golden-ratio multiply with `i64-cmp`); `lib/prelude/hmap.chiral` holds a persistent
  32-way hashed trie over `E259` frozen arrays whose leaves are `E27` maps under the
  seat's order, with the faces `hm-empty`, `hm-lookup`, `hm-insert`, `hm-insert-new`,
  `hm-depth`, `hm-bucket-height` and one list builder; Phase 137 gates it with rows H1
  to H7 and six run mutants; and every name environment and data-declaration index the
  census in §2 keeps finds a name through the trie, the compiler's emitted bytes
  unchanged for every input.
- **Chosen shape:** Shape B (design §5, `lowering-and-emit-LE53.md:329-338`), the seat
  of §5 row 2 stored once at `hm-empty`, the instances of row 3, flooding held by the
  bucket (row 4), no iteration face and gate row H7 until `enforcement/N54` (row 7), the
  faces of row 8, adoption by census in step 3 (row 9).
- **Non-goals:**
  - the keyed instance. `records/author-calls.md:791` is open (design §7 NEEDS-AUTHOR,
    non-blocking): which keyed function fills the seat, the duplex `E244` once per map
    or a second keyed construction. This element ships the two plain instances and
    leaves the seat ready: a keyed instance is one more `KeyHash` value, and no type,
    face or call site here changes when it lands;
  - the kernel's signature and declaration lookups, `checker-core/CK65`
    (`docs/arcs/checker-core-arc.md:683`);
  - `CK54`'s memo while `E317` is unbuilt (step 0's order-conditional line);
  - a native word-wide hash (design §5 row 6), a refusal of a secret-typed key (row
    11), the bank for maps and hashing (row 12);
  - a delete face, a fold, a key list or a size.

## 2. What the code forces

Measured at `5ef2a4c5`, `bin/chirality-bin` sha256 `e6a7a6cb…`, 2,118,008 B. Every run
is this run's, one at a time, under `tools/contain/contain.sh -m 3072 -t 1800 --` (the
self-compile) or `-t 600` (the probe), with `ulimit -s unlimited`.

- **Q1, the self-compile before.** `chirality_blob_file "lib:prog" prog/compiler.prog`
  gives a 1,109,105 B blob, the size the design read. Three compiles by
  `bin/chirality-bin`: 4.197 / 3.222 / 3.419 s wall, peaks 657 / 659 / 656 MB, each
  output non-empty and `cmp` equal to `bin/chirality-bin`. The design read 4.308 /
  3.971 / 4.021 s and 656 to 657 MB at `4abb998f` (design §2).
- **Q2, the prototype.** A scratch `lib/prelude/hash-seat.chiral` (21 lines) and
  `lib/prelude/hmap.chiral` (88 lines) in the shapes of §3 step 1, resolved as
  `"$P/lib:lib:prog"` over a scratch driver, compiled by `bin/chirality-bin` (peak 28
  MB). Over the 2,088 names of the archived bench (`records/probes/session-5ac3cc62-le53.tar.xz`,
  `bench/in0.txt`): every name and every name with `#` appended answers alike in the
  trie and in an `E27` map, `hm-insert-new` answers `none` on all 2,088 present keys, a
  key inserted into a newer map is absent from the older one; `hm-depth` 4. A constant
  hasher: answers alike, depth 0, bucket height 12. A hasher fixing the low 60 bits
  (`(bor (band (fnv1a-str s) -1152921504606846976) 12345)`): answers alike, depth 13,
  bucket height 8. `key-hash-i64` over 0 to 4,999: every value read back, depth 3.
  These are the readings step 2's rows pin.
- **Q3, the refinement.** `hm-slot` typed `(-> I64 I64 (refine I64 (>= 0) (< 32)))`
  with body `(band (shr h (* 5 d)) 31)` loads with no guard; the same body over `63`
  is refused at load, `load: cannot prove refinement`. `E275`'s transfer function for
  `band` discharges design §5a row 7, and the two comparisons the design's probe wrote
  are unneeded.
- **Q4, the generic trie's price.** The design's mode 7 was monomorphic: `fnv` called
  directly, a list bucket read by `str-eq` (the extern over `nb-beq`), a `Bool` answer.
  The prototype reaches `h` and `cmp` through the stored seat, an unknown call each
  (FD-201 §3, `records/findings.md:5942`), reads each leaf's `E27` bucket by `m-lookup`
  under `str-cmp`, a byte loop in chirality (`lib/prelude/string.chiral:77-92`), and
  answers a `Maybe`. The run does not part these three costs. Five interleaved passes at
  ten times the design's lookups (5,000 passes over 2,088 keys), the archived `hbench`
  beside the prototype, per lookup after each binary's own baseline, median and range:
  `E27` map (mode 2) 451 ns (319 to 583), open addressing (mode 4) 129 ns (105 to 290),
  FNV-1a alone 66 ns (48 to 175), the monomorphic trie (mode 7) 173 ns (159 to 360),
  **the generic trie under `key-hash-str` 229 ns (197 to 407)**. Per pass: the generic
  trie over mode 7 **1.31x** (1.13 to 1.44), `E27` over the generic trie **1.76x** (1.39
  to 2.39), the generic trie over open addressing 1.53x (1.40 to 2.17). Every answer
  count matched (10,440,000). The first pass ran slow in every mode (mode 4 290 ns,
  mode 7 360 ns), and the medians and per-pass ratios stand with it; `E27` trailed the
  generic trie in all five passes. The design read `E27` over the trie at 2.1x (`:205`); the seat keeps
  Shape B ahead of the ordered map by less, and the call stands: A still fails the
  incremental consumers (design §4), and B still leads C, whose 2.08x of mode 4 also
  carries no seat. Design §5 row 6's faster function enters the seat with no change to
  the map; the two unknown calls are `emitted-speed/X23`'s (FD-201 §3); the bucket's
  `str-cmp` is the price of the total order the flooding bound rests on (design §5 row
  4), so no row owes its removal.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/memory/buf.chiral:37`, `:41-47`, `:67` | `Arr (HT K V) 32` nodes, `buf-from-arr`, `buf-put`, `seal-arr` inside a pure `->` def | as cited; Q2 builds the generic node type, a seal per node and `arr-get` reads under `(module prelude/hmap (cat A) (alt upper))` | agrees |
| the seat's accessors | the map "calls nothing else for hashing or ordering" (design §5 row 2) | a def returning the comparator, `(def kh-cmp (-> (0 K (type 0)) (KeyHash K) (-> K K Ord)) (lam (K kh) …))`, is refused by the peel: `defunctionalization refused: kh-cmp: lambda chain shorter than its type` (Q2's first build) | constrains: no accessor returns a field. Each face takes the `KeyHash` apart by `case` at its own head and passes `h`'s word and the `cmp` field down |
| the instances' fields | a `KeyHash` value per instance | a field written as an inline lambda, `(key-hash (lam (s) 7) str-cmp)`, leaves its def upper: `const-kh: extern does not lower: lambda stays upper` (Q2's second build) | constrains: every instance names top-level defs for both fields. The judge's degenerate hashers follow the same rule |
| `lib/protocol/apc.chiral:44`, `:126` | the seat's own FNV-1a copy | `fnv1a-go` is declared there; two co-blobbed modules cannot define one emitted label (`lib/lowering/tal/check.chiral:20-29`, E154) | constrains: the seat's internals take a `kh-` stem, `kh-fnv-go`, `kh-fnv-str`, `kh-golden`. Every other new name is free at HEAD (grep of `def`, `declare`, `data`, `extern` over `lib`, `prog`, `tools`) |
| the depth bound (design §5a row 8) | 13 levels by the 64-bit word | true for any two distinct hashes; a defective slot (M2) makes the split recurse with no end and the arena never frees | constrains: the leaf split carries a guard, `(<i d 13)` false answering the trie unchanged, dead for distinct 64-bit hashes; M2 then terminates and drops keys, which H1 reads |
| `lib/surface/surface.chiral:92-99`, `:100-119`; `lib/surface/parse.chiral:507-528` | `SEnv`'s tables become maps | `SEnv`'s seven fields are built only in `parse.chiral:507-528` and read only through `se-*` (`surface.chiral:190`, `:211-219`, `:252-258`, `:340`, `:392`; `parse.chiral:559`, `:698`); `load-batch.chiral:122` calls `senv-set-lin` alone | agrees for `atoms`, `ctors`, `datas`, `globals`, `prims`, `shapes`. `lin` stays a list: `build-pis` walks it (`:340`) and §2's table does not name it |
| `lib/lowering/upper/closconv.chiral:418`, `:433-438`, `:905`; `closconv-driver.chiral:83-94` | `SigV`'s tys and defs become maps | `collect` walks `defs` in order (`:905`), and its order reaches the emitted clo sums. The ctors map's type is spelled in eight signatures, `closconv.chiral:437`, `:742` (`sv-arm-fields`), `:743` (`arm-ctx`), `:1493`, `:1505`, `:1510` (`arm-keep`, `arm-keep-all`, `arm-survivors`) and `closconv-driver.chiral:83`, `:90`, and read by `m-lookup` at `closconv.chiral:1484` and `:1517`; four patterns open `(sigv tys defs ctors)` (`:434`, `:436`, `:438`, `:905`) | constrains: `tys` becomes a map; `defs` keeps its list for `collect` and gains a map beside it for `sv-def`, so the four patterns take a fourth field; `ctors` moves from `E27` to the trie at all eight signatures and both lookups |
| `lib/lowering/compile-front.chiral:81-86`, `:132-133`, `:211-224`, `:487` | the peel's `kmap` and `emap` become maps | built once at `:487`; `emap` is `emap-app (build-emap globals) (build-pmap prims)`, so a global shadows a prim of the same name under first match; 16 signatures carry the emap type (a 17th line spelling it is the comment at `:129`) and 18 the kmap type; three of the 16, `build-emap`, `build-pmap` and `emap-app` (`:211-224`), build the list | constrains: the builder keeps the first key the list holds (globals over prims); the helpers `kmap-get`, `emap-get` keep their names and call text with a map parameter; 31 signatures change type, the three list builders keep theirs |
| `lib/lowering/tal/ssa.chiral:54` | `CEnv`'s prims and fns become maps, as `LE25` §5 row 3 builds them | `CEnv` is shared with the lower level's checker (`check.chiral:51-53`, `:200`, `:217`, `:253`, `:257`, `:317-319`, `:369-370`) and built at seven sites: `compile-back.chiral:266`, `:448`, `check.chiral:370`, `prog/optimizer-census.prog:211`, `prog/e263-n-ary-return.prog:85`, `prog/e259-region-buffer.prog:149-150`, `tools/test/tal-check.sh:187`. Its `datas` is walked by `case-sty` and `ctor-data` (`lower.chiral:182-189`, `:363`) and by `ck-scrut-dn`; its `lits` order is the literal table's | constrains: one builder `cenv-of` in `ssa.chiral` from today's four lists, so each of the seven sites stays a one-line edit; `datas` becomes a `DIx` that carries its list for the walkers; `lits` keeps its list and gains its index map for `str-index`. `check.chiral:369-370` cases `cenv0` open and rebuilds it with the program's own fns; its fields are maps once this lands, so it rebuilds `fns` by `hm-of-pairs` over `(prog-fns fns)` and passes the other four fields through, and `cenv-of` cannot serve it. `check.chiral` is outside the compiler's closure (`tools/test/tal-check.sh` G18) and off the compile path (`docs/definitions/status-ledger.md:247`). Its closure today is `prelude/prelude`, `lowering/tal/ssa` and `lowering/mach/slot-width` beside its own 370 lines, 614 lines in all; through `ssa.chiral` it gains `prelude/ord`, `prelude/maybe`, `prelude/map`, `prelude/string` and `memory/buf` (536 lines at HEAD) and the two new modules (about 190): about 1,340 lines, more than double. `LE25` §5 row 3 settled that `CEnv` carries maps and the checker's readers follow (`docs/arcs/parts/lowering-and-emit-LE25.md:103-115`, `:219`), and design §5 row 9 adopts at `CEnv` as `LE25` builds it; no document bounds the checker's size. The lowering and the checker then find a signature through the same trie, a shared path that H1's agreement with a list scan holds |
| `lib/lowering/tal/erase.chiral:49-113` | the data-declaration walks become lookups | `(List DData)` is threaded through 26 signatures there, and through five in `compile-back.chiral` (`:188`, `:259`, `:277`, `:392`, `:405`); erase's functions are called from outside it at `compile-back.chiral:191`, `:346`, `:439`, `prog/e265-transparent.prog:74`, `:112` (over `g-env`, a `(List DData)` at `:28`) and `prog/e263-n-ary-return.prog:134`, `:136`; `check.chiral`'s `ctor-dn` (`:130`) is a constructor walk of the same kind; `ctor-tag`, `ctor-class` and `dname-of` walk every type for a constructor name and answer the FIRST type holding it, so a name two types share answers the earlier | constrains: `DIx` holds `by-dn` (type name to constructor list) and `by-cn` (constructor name to its first owning type); a constructor's tag stays `dctor-index` over its owner's own list, the tag being the index in its own type's order (`:60-61`) |
| `lib/lowering/upper/lower.chiral:124`, `:160`, `:163-164`, `:376` | `St`'s fns become a map | seeded from `ce-fns` (`:469`), extended by `outline` (`:373-376`), read only by `sig-assoc` | agrees |
| `lib/lowering/compile-back.chiral:98`, `:176`, `:201-218`, `:426` | prune's `avail` becomes a set | `avail` is rebuilt per round (`:219`) and read by `cb-all-in` and `first-missing`; `lits-mem` also reads `probe-pruned`'s `kept` once per probe pass (`:426`) | constrains: `avail` becomes a map read by a new `avail-mem`; `lits-mem` keeps the list for `kept` |
| `lib/lowering/compile-emit.chiral:176-185`, `:451` | `names-mem`, the duplicate check | `first-dup-go` walks the image in order and conses `seen`; the first duplicate in image order is the answer | agrees: `seen` becomes a map; the walk's order is untouched |
| `lib/lowering/mach/asm-reloc.chiral:72-88`, `:126`, `:163`, `:173` | the label table moves from `E27` | `offs->tree` with `m-insert-new` (a collision is `tbl-dup`, `:79`) and `resolve-label` with `m-lookup` (`:86`); no `m-fold`; the table's type is spelled at `TblR` (`:72`), `offs->tree` (`:73`), `resolve-label` (`:84`), `mat-chunks` (`:126`) and `materialize` (`:163`), and seeded by `(m-empty Str I64)` in `assemble` (`:173`) | agrees: the six sites change together |
| `lib/lowering/compile-emit.chiral:155-158`, `:460-472` | `offs-lookup` adopted | five lookups per compile over emit's offset list. The label table already exists inside `assemble` (`asm-reloc.chiral:173`), but `asm-ok` hands out the list (`:167`, `:175`), read at `compile-emit.chiral:459`, `prog/e273-i64str-subject.chiral:54` and `prog/zero-subject.chiral:101` | constrains: excluded. Reading the table would change `AsmR` and its three readers for five lookups; a fresh map built for them costs more than the five scans. No row is owed: the scan is the right structure at this site |
| `lib/lowering/tal/crossing-wraps.chiral:22`, `:69-74` | `cw-lookup` adopted | `crossing-wraps` is a closed top-level constant of 44 pairs, rebuilt per reference until `lowering-and-emit/LE29` builds a closed constant once (`docs/arcs/lowering-and-emit-arc.md:237`, `:306`); a map rebuilt per lookup costs more than the scan. `LE29`'s row builds the constant once and adopts no map | constrains: excluded now; whether the table becomes one map built once after `LE29` is owed and unrostered (§5) |
| `lib/surface/data.chiral:63-68` | `name-in` adopted | its callers pass one type's constructor list (`:81`), a strongly connected component (`:437`, `:472`, `:513`) or a declared-type list (`:200`), each local and short | constrains: excluded; no name environment reaches it |
| `sv-ctor-fields` (`closconv.chiral:873`), `l-find-ctor` (`lower.chiral:170`), `dctor-index`, `ctor-in` (`erase.chiral:56`, `:107`) | adopted | each scans one type's own constructor list after a map found the type | constrains: kept as scans; their cost was the outer walk the maps remove |
| gate scripts spelling an adopted operation | not named | `tools/test/arm-own-type.sh:106` (MN's text calls `m-lookup` over the ctor map), `tools/test/duplicate-label.sh:102` (M1's needle `(case (m-insert-new Str I64 str-cmp l o acc)`), and `prog/gate-duplicate-label.chiral:220` with its front end's M2 (`(first-dup-go image nil)`); needles that are call text survive with the helper names kept: `capture-fields.sh:241` and `peel-index.sh:110` (`kmap-get km dn`), `opt-census.sh:283` (`tck-sig-assoc (tck-ce-fns ce) f`) | constrains: the three follow in the pass that changes their text; the others are re-read in step 0 |
| `prog/gate-registration.chiral:39-42` | not named | C2 bounds the judge closure's meeting with the compiler's to `prelude/*` and `ports/*`; the registration judge's closure holds no `memory/buf` (resolved at `5ef2a4c5`) | agrees. The compiler's closure gains `prelude/hash-seat`, `prelude/hmap` and `memory/buf`, and E259's `buf-lib` links into the compiler's image (`compile-emit.chiral:431`) |
| the phase number | "a new phase" (design §6) | `run_phase` lines reach 122 at HEAD (the working tree adds 46 for `E243`); SPECs claim 123 to 136, several more than once, and `E339` claims 136 (`docs/elements/specs/E339-sock-recv-fd-lowers-one-SPEC.md:533`, `ee3188b8`). A grep of `docs/`, `records/`, `tools/`, `prog/`, `lib/` and `.planning/` for `Phase 13[7-9]`, `Phase 14[0-9]` and `run_phase 1[34][0-9]`, working tree included, finds none past 136 (re-run by the SPEC audit) | constrains: **Phase 137**, re-grepped in step 0 |
| the order (`docs/arcs/lowering-and-emit-arc.md:694`) | design §5 row 10 keeps the author's order and re-runs the probe after the call roots land | `X19` (`E301`), `LE52` (`E319`), `X22` (`E321`) read `specced`; `X23` reads `unminted`, `open` | constrains: step 0 stops until the four have built, unless the author releases the order |
| `LE25`, `LE26`, `E317` | where built, the swap changes only a key's map type (design §5 row 9) | `LE25` `designed`, `LE26` `open`, `E317` `minted`: none built | constrains: step 3 adopts at today's lists; `CK54`'s memo waits for `E317` (§5) |

- **Constraints carried into §3:** faces take the seat apart by `case`; instances name
  top-level defs; `kh-` internals; a depth guard on the split; one list builder
  `hm-of-pairs` keeping the first key, since seven builders need it and one emitted label
  may be defined once (it consumes a list and exports no order, so it adds no
  iteration face); helper names and call text kept, parameter types changed; `SigV`'s
  `defs`, `SEnv`'s `lin`, `CEnv`'s `lits` and the `DData` list stay lists beside
  their maps; `cenv-of` and `DIx` in `ssa.chiral`; four exclusions found by the code
  (`offs-lookup`, `cw-lookup`, `name-in`, the per-type scans) beside the design's four;
  three gate scripts follow; the checker's closure grows as the `CEnv` row states;
  Phase 137; the build waits on the author's order.
- **Refusals:** none. Q4 lowers the margin over the ordered map from the design's
  2.1x to 1.76x and leaves every comparison the call rests on standing.

### Prior art

FD-57 §5 (`records/findings.md:1609-1611`) carries the design's precedent: SipHash's
authors on bounded structures (`SIPHASH:568-570`), JEP 180's tree per bucket
(`JEP180:35-37`), Bagwell's trie (`BAGWELL01:84`), the reproducible-builds sort
(`REPROSTABLE:198`). FD-201 §3 prices the unknown call Q4 measures. The fork this SPEC
meets beyond the design is the seat's form: a hash function carried as a stored value
costs an unknown call per lookup, where a hasher fixed by a type parameter is
specialized at compile time. Rust's `HashMap<K, V, S>` takes the second form. Queries
over `records/findings.md` for `BuildHasher`, `Hasher`, `HAMT` and `hash array mapped`
match nothing beyond FD-201. Owed research: Rust's `BuildHasher` parameter, unpinned. No
step relies on it: the design fixed the seat as a value (§5 row 2) and `X23` owns the
call's price.

## 3. Change plan (ordered, commit-sized)

Five steps, 0 to 4. Step 1 adds modules no compiler module imports, so the blob does
not move. Step 3's passes change the compiler's closure and each promotes. One writer
per file, every commit pathspecced, the build in a worktree of HEAD outside the shared
tree, one lib-touching build in flight at a time, everything under `(ulimit -s
unlimited; …)` and `tools/contain/contain.sh -m 3072`.

### Step 0: preconditions and re-readings, no commit

- **Stop lines.** Stop unless:
  - `X19`, `LE52`, `X22` and `X23` read `built` in their arcs, or the author has released
    `docs/arcs/lowering-and-emit-arc.md:694`'s order in a quoted ruling;
  - Phase 137 is still unclaimed (§2's grep re-run, working tree included; a claim
    found moves the gate to the next free number);
  - the base is its own fixpoint: the compiler blob resolved, non-empty, compiled by
    `bin/chirality-bin` to a non-empty `C1` `cmp` equal to `bin/chirality-bin`.
- **The probe re-run** (design §5 row 10, gating nothing). The archived `bench/hbench`
  modes 0, 2, 4, 5 and 7 and §2 Q2's prototype rebuilt on the base, five interleaved
  passes at 5,000 passes per key; per-lookup figures and the four ratios of Q4 recorded
  in step 4's records row.
- **The before reading.** Q1's three self-compiles re-taken on the base, contained,
  each output `cmp`ed.
- **Order-conditional lines:**
  - **`E330` built:** every `lib/lowering/tal/` path in this SPEC reads
    `lib/lowering/lower/`, the keys follow, and step 3's diffs are taken on the moved
    files.
  - **`LE25` built:** its sites hold `E27` maps; step 3 changes the key's map type and
    constructor at each and keeps `LE25`'s conversion, threading and first-match rule
    (design §5 row 9).
  - **`LE26` built:** its constructor index replaces `DIx.by-cn` and step 3d's erase
    edit reads that index on the trie.
  - **`E317` built:** step 3f adopts `CK54`'s memo, a `Map` keyed by stamps becoming
    an `HMap I64 …` under `key-hash-i64`; unbuilt, step 3f is empty and `E317`'s SPEC
    builds on this map.
  - **`E243` built** (Phase 46, `tools/test/peel-index.sh`): MA's needle
    `(kmap-get km dn)` re-read on the base; it survives step 3c as call text.
  - every §2 line re-read on the base; a moved line re-cited in the step that edits it.
- **Size:** 0 lines.

### Step 1: the seat and the trie, one commit

- **Target:** `lib/prelude/hash-seat.chiral`, new.
  - Header: E340, the one contract (`h` the same word for the same key for the life of
    one map; `cmp` a total order whose `eq` is key equality), no claim on distribution,
    the bound resting on the bucket, the keyed instance open at
    `records/author-calls.md:791`, every field a named top-level def (§2).
  - Imports `prelude/prelude`, `prelude/ord`, `prelude/string`;
    `(module prelude/hash-seat (cat A) (alt upper))`.
  - `(data KeyHash ((K (type 0))) (key-hash (h (-> K I64)) (cmp (-> K K Ord))))`.
  - `kh-fnv-go`, `kh-fnv-str`: FNV-1a 64 over `str->bytes`, offset basis
    `-3750763034362895579`, prime `1099511628211`, `*` wrapping.
  - `kh-golden`: `(* k -7046029254386353131)`, the 64-bit golden-ratio constant.
  - `key-hash-str` = `(key-hash kh-fnv-str str-cmp)`; `key-hash-i64` =
    `(key-hash kh-golden i64-cmp)`.
- **Target:** `lib/prelude/hmap.chiral`, new.
  - Header: E340, the faces, no fold and why (FD-57's determinism paragraph,
    `records/findings.md:1611`), H7 holding the constructors until `enforcement/N54`,
    the depth guard and why it is dead for distinct hashes.
  - Imports `prelude/prelude`, `prelude/ord`, `prelude/maybe`, `prelude/map`,
    `prelude/hash-seat`, `memory/buf`; `(module prelude/hmap (cat A) (alt upper))`.
  - `(data HT ((K (type 0)) (V (type 0))) (ht-empty) (ht-leaf (h I64) (b (Map K V))) (ht-node (kids (Arr (HT K V) 32))))`
    and `(data HMap ((K (type 0)) (V (type 0))) (hmap (kh (KeyHash K)) (t (HT K V))))`.
  - `hm-slot` as Q3 states it; `ht-set` (one `buf-from-arr`, one `buf-put`, one
    `seal-arr`); `ht-blank` (one `buf-new` of `ht-empty`, sealed).
  - `ht-ins`, `ht-ins-new`, `ht-get` over `(cmp, h, k, d, t)`: an empty slot becomes a
    leaf holding a one-entry bucket; an equal hash enters the bucket by `m-insert` or
    `m-insert-new`; an unequal hash splits under the guard, the old leaf placed at its
    slot in a blank node and the insert repeated at the same depth; a node recurses at
    `d + 1` and path-copies by `ht-set`; `ht-ins-new` threads `Maybe` by `maybe-map`.
  - Faces: `hm-empty` stores the `KeyHash`; `hm-lookup`, `hm-insert`, `hm-insert-new`
    each `case` the map and its `KeyHash` and call the inner function with `(h k)` and
    `cmp`; `hm-depth` (nodes on the longest path, a lone leaf 0) and
    `hm-bucket-height` (the tallest bucket's `m-height`) walk the 32 kids by index
    with the two guards Q2 used, and answer one `I64` each.
  - `hm-of-pairs`: `(-> (0 K (type 0)) (0 V (type 0)) (KeyHash K) (List (Pair K V)) (HMap K V))`,
    the first pair for a key winning, by inserting the list's tail first.
- **Build rule:** no compiler module imports either file, so the compiler's blob is
  unchanged: resolved, non-empty, its sha256 equal to step 0's, and `C1` from it `cmp`
  equal to `bin/chirality-bin`. Nothing promoted.
- **Check:** a scratch root importing both modules builds and answers Q2's readings.
- **Size:** S to M. About 150 lines (prototype 109 lines without comments).

### Step 2: the gate, Phase 137, one commit

- **Target:** `prog/gate-hmap.chiral`, new, a judge on `evidence/gate-judge` with entry
  `gate-hmap-main`, built by `judge_build`. It reads the names on stdin and holds the
  degenerate hashers as named defs (`gh-const-h`, `gh-low60-h` as Q2 wrote them) with
  their `KeyHash` values. Rows, each over `hm-*` faces alone:
  - **H1** agreement: under `key-hash-str`, every name and every name with `#` appended
    answers alike in the trie, an `E27` map under `str-cmp` and a list under
    `str-eq`, values the insertion index; a name count under 2,000 fails the row.
  - **H2** the insert rules: a key re-inserted by `hm-insert` reads the later value;
    `hm-insert-new` answers `none` on every present key and `some` on an absent one,
    whose result answers it.
  - **H3** persistence: a map read before and after inserts into its successor answers
    alike, and misses the successor's new keys.
  - **H4** a constant hasher: H1's answers, depth 0, bucket height at most
    `floor(1.4405 log2(n + 2) - 0.3277)`, 15 at 2,088 (Q2 reads 12).
  - **H5** depth: under the low-60 hasher, H1's answers and depth at most 13 (Q2: 13);
    under `key-hash-str` over the names, depth at most 6 (Q2: 4).
  - **H6** two instances answer alike: the same insert sequence under `key-hash-str`
    and under the low-60 hasher gives equal answers for every name and every absent
    name; `key-hash-i64` over 0 to 4,999 reads back `3k` at each `k` (Q2: depth 3).
  - **H7** constructors held (the front end's census, handed in as one line): no
    tracked `.chiral`, `.prog`, `.port` or `.manifest` under `lib/`, `prog/` or
    `tools/test/` other than `lib/prelude/hmap.chiral` names `ht-empty`, `ht-leaf` or
    `ht-node` as a token once `;` comments are stripped.
- **Target:** `tools/test/hmap.sh`, new, the front end on the `arm-own-type.sh`
  pattern: the names from the resolved compiler blob (`def`, `declare`, `extern`,
  `data` heads, sorted unique), the H7 census, the base judge, then each mutant judge
  over a scratch `lib/` copy through `JB_LIB`, M5 over a scratch file list.
- **Target:** `tools/test/run-tests.sh`, one line:
  `run_phase 137 "the hashed map and its seat (E340)" hmap.sh`.
- **Build rule:** the judge is outside the compiler's closure; the blob `cmp` as step 1;
  nothing promoted.
- **Check:** Phase 137 green, each mutant red on its rows (§4).
- **Size:** M. Judge about 220 lines, front end about 110, one dispatch line.

### Step 3: adoption, one commit per pass, each promoted

Each pass keeps a helper's name and call text where the helper survives, changes its
parameter type and body, and changes the builders. Every builder from a list uses
`hm-of-pairs`, so the first key the list holds wins as under the scan; a builder that
conses per item (`SEnv`, `St`, `seen`) inserts per item, the latest winning as under
the scan. **Build rule, every pass:** the compiler blob resolved, non-empty; `C1` by
`bin/chirality-bin`, non-empty, then `C2` by `C1`, non-empty, `cmp C1 C2`: **agreement
expected at `C1 == C2`**, since no pass changes what any lookup answers and so emission
is unchanged; if they differ, `C3` and `C4` each non-empty before its `cmp`, a stop at
`C4`, the first differing char reported. The suite on the agreeing generation, then
that generation promoted. **Check, every pass:** the suite green against step 0's
baseline row for row, Phase 58's `elf-sha256` pins unchanged for all 38 roots (an
emitted byte moved by a lookup would show there), Phase 137 green.

- **3a, the elaborator.** `lib/surface/surface.chiral:92-99`: `atoms`, `datas`,
  `globals`, `prims` as `HMap Str Unit`; `ctors` as `HMap Str Str`; `shapes` as
  `HMap Str KShape`; `lin` unchanged. `:100-105` accessor types; `in?`, `assoc`,
  `shape-find` (`:109-119`) over the maps. `lib/surface/parse.chiral:507-528`:
  `base-senv` from the five atoms by `hm-insert`, each `senv-add-*` and
  `senv-set-shape` by `hm-insert`. `parse.chiral:1538-1542`, `:1575` keep reading the
  older `envd`, which the persistent trie answers unchanged (design §2). About 30 lines
  over two files.
- **3b, closure conversion.** `closconv.chiral:418`: `SigV` gains `defm`, `tys` becomes
  `HMap Str Core`, `ctors` `HMap Str (List (Pair Str (List Core)))`; `assoc-core`'s two
  readers `sv-type`, `sv-def` over the maps (`:433-436`); the four `(sigv …)` patterns
  (`:434`, `:436`, `:438`, `:905`) take the fourth field; the ctors type at `sv-ctors`
  (`:437`), `sv-arm-fields` and `arm-ctx` (`:742-743`), `arm-keep`, `arm-keep-all`,
  `arm-survivors` (`:1493`, `:1505`, `:1510`); the two `m-lookup`s (`:1484`, `:1517`) on
  `hm-lookup`; `collect` (`:905`) keeps walking `defs`.
  `closconv-driver.chiral:83-92`: `d-cmap-add`, `d-datas->cmap` on `hm-lookup`,
  `hm-insert`, the seed `hm-empty`; `:94`: `build-sigv` builds `tys` and `defm` by `hm-of-pairs`. `tools/test/arm-own-type.sh:106`: MN's text
  on `hm-lookup`. About 30 lines over three files.
- **3c, the peel.** `compile-front.chiral`: `kmap-of` and the emap builders produce
  maps, `emap` one `hm-of-pairs` over `(emap-app (build-emap globals) (build-pmap prims))`
  so globals shadow prims as today; `kmap-get`, `emap-get` over the maps; the 31
  signatures that carry a map re-typed (13 emap, 18 kmap, `kmap-of` among them),
  `build-emap`, `build-pmap` and `emap-app` keeping their lists. About 40 lines, one
  file.
- **3d, the lower level.** `lib/lowering/tal/ssa.chiral`: imports `prelude/hmap` and
  `prelude/hash-seat`; `(data DIx () (dix (ds (List DData)) (by-dn (HMap Str (List DCtor))) (by-cn (HMap Str Str))))`
  and `dix-of`; `CEnv` as `(cenv (prims (HMap Str TalSig)) (fns (HMap Str TalSig)) (datas DIx) (lits (List Str)) (litix (HMap Str I64)))`;
  `cenv-of` from the four lists of today. `lower.chiral`: `ce-*` accessors (`:192-195`)
  and a `ce-litix`; `sig-assoc`, `find-data`, `ctor-data` and `str-index` over the
  maps; `case-sty` on the `ds` list; `St`'s fns (`:124`, `:160`) and `BO`'s (`:130`) an
  `HMap Str TalSig`, `outline` inserting where it conses today (`:370-376`).
  `erase.chiral`: the 26 `(List DData)` signatures to `DIx`;
  `find-ddata`, `class-or`, `class-of` on `by-dn`; `ctor-tag`, `ctor-class`, `dname-of`
  on `by-cn` then `dctor-index` or `data-class` over the owner's list. `check.chiral`:
  `tck-ce-*` (`:51-53`), `tck-sig-assoc`, `tck-find-data` over the maps, `ctor-dn`
  (`:130`) on `by-cn`, `ck-scrut-dn` on `ds`; at `:369-370` the five fields cased open
  and `fns` rebuilt by `hm-of-pairs` over `(prog-fns fns)`. Builders through `cenv-of`:
  `compile-back.chiral:266`, `:448`, `prog/optimizer-census.prog:211`,
  `prog/e263-n-ary-return.prog:85`, `prog/e259-region-buffer.prog:149-150`,
  `tools/test/tal-check.sh:187`. `compile-back.chiral` builds one `dix-of` per
  `back-program` and threads it through its five `(List DData)` signatures (`:188`,
  `:259`, `:277`, `:392`, `:405`) to erase's calls (`:191`, `:346`, `:439`);
  `ndatas->ddatas` (`:78`) keeps its list. Erase's other callers:
  `prog/e265-transparent.prog` (`g-env` at `:28` wrapped by `dix-of`, read at `:74`,
  `:112`) and `prog/e263-n-ary-return.prog:134`, `:136` (`(dix-of nil)` for `nil`). One
  commit, since `CEnv` and `DData`'s index cross all of these. About 125 lines over ten
  files.
- **3e, emission and prune.** `compile-back.chiral`: `avail` built per round as
  `HMap Str Unit` in `prune-fix` (`:219`), read by a new `avail-mem` in `cb-all-in` and
  `first-missing`; `lits-mem` stays for `kept`. `compile-emit.chiral:176-185`: `seen` an
  `HMap Str Unit`, `names-mem` over it, `:451` seeding `(hm-empty Str Unit key-hash-str)`.
  `asm-reloc.chiral`: imports `prelude/hmap` and `prelude/hash-seat`; `offs->tree` on
  `hm-insert-new` (`:79`), `resolve-label` on `hm-lookup` (`:86`), the label table's
  type at `:72`, `:73`, `:84`, `:126`, `:163`, and `assemble`'s seed (`:173`) as
  `(hm-empty Str I64 key-hash-str)`. `tools/test/duplicate-label.sh:102` (M1) on
  `hm-insert-new` and `hm-insert`, and its M2 text with `prog/gate-duplicate-label.chiral:220`
  on the new seed. About 30 lines over five files.
- **3f, `CK54`'s memo.** Empty unless `E317` has built (step 0).
- **The after reading,** on the last pass's promoted binary: three self-compiles of the
  same blob, contained as Q1, each `cmp`ed to the promoted binary. No bar is set
  (requirement 7, `docs/arcs/lowering-and-emit-arc.md:240-243`). Expected, an estimate:
  the design's 67.6% of samples in `Str`-keyed scans, less the kernel's rows and the
  excluded sites, leaves about 64% to the trie; at Q4's ratios that is about 1.3 to
  1.6 s at Q1's speed, the peak within a few MB of Q1's.
- **Size:** M to L. About 255 lines over 20 files (12 under `lib/`, 5 under `prog/`, 3
  gate scripts), against the design's 60. The design counted lookup and builder sites,
  one or two lines each (design §6); the difference is types threaded through
  signatures, each a one-line re-type the checker forces once a field's type changes:
  `DIx` through erase's 26 and compile-back's 5, the peel's 31, the ctors map's 8,
  `CEnv`'s seven builders and erase's four calls from `prog/`. No signature in the
  count is optional: an untouched one is a load error.

### Step 4: records

- **Target:** `docs/elements/ledger.md` E340 to `built`, its check naming Phase 137;
  `docs/definitions/status-ledger.md` the rung, H7 standing until `N54`; the roster row
  `lowering-and-emit/LE53` (`docs/arcs/lowering-and-emit-arc.md:694`) to `built` with
  the date, the before and after readings and the probe re-run; one row appended at the
  end of `records/lowering-and-emit.md` carrying Q1 to Q4, step 0's re-run and the
  after reading.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

## 4. Conformance gate

- **Baseline:** no hashed structure exists; Phase 137 is undispatched; every scan in
  §2's census walks a list or an `E27` map; the self-compile reads Q1.
- **Expected:** Phase 137 green on rows H1 to H7 with every mutant red on its rows; the
  suite green after each pass of step 3 with Phase 58's ELF pins unchanged; each pass
  promoted at `C1 == C2`; the after reading recorded beside Q1.
- **Named phase:** Phase 137, `tools/test/hmap.sh`, judge `prog/gate-hmap.chiral`.
- **Mutants**, each run by the front end:

| mutant | change, in a scratch `lib/prelude/hmap.chiral` unless named | reddens |
|---|---|---|
| M1 | the leaf's bucket insert calls a spliced `mnode` insert with no `rebalance`, a list under the sorted names | H4 (bucket height 2,088) |
| M2 | `hm-slot`'s body `(band h 31)`, depth ignored | H1 (keys dropped at the guard), H5 (depth 13 under `key-hash-str`) |
| M3 | the split's node `(ht-blank K V unit)` with the old leaf left out | H1 |
| M4 | `ht-get`'s equal-hash arm answers the bucket root's value without `cmp` | H4, H6 |
| M5 | a scratch `hm-walk.chiral` that cases `ht-node` and reads `kids` by `arr-get`, added to the census's file list | H7 |
| M6 | the bucket's `m-insert-new` replaced by `(some (m-insert …))` | H2 |

  H3 has no mutant that can be written: an older map changes only through an in-place
  write on an `Arr`, and no face offers one (`lib/memory/buf.chiral:37`, `:45-47`). It
  stays as a regression row.
- **Done when:** `tools/test/run-tests.sh` prints Phase 137 green with M1 to M6 red on
  the rows above, every pass of step 3 is promoted at an agreeing generation with the
  suite green and Phase 58's ELF pins unchanged, and the after reading stands beside Q1
  in `records/lowering-and-emit.md`.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the keyed instance: `records/author-calls.md:791`, then the instance's own design
    on `crypto-primitives/K19` (`E244`) or the second construction the call admits;
  - the kernel's lookups: `checker-core/CK65`;
  - `CK54`'s memo while `E317` is unbuilt: `E317`'s SPEC builds on this map with
    `key-hash-i64`;
  - `crossing-wraps`: `lowering-and-emit/LE29` (`open`) owns building the 44-pair
    constant once. Whether it then becomes one map built once is owed and unrostered:
    `LE29`'s row adopts no map, and this element's census excludes the site while the
    table is rebuilt per reference;
  - the register constant maps, `cenv-pop`, `cenv-del`, `cenv-set`
    (`lib/lowering/upper/optimize.chiral:49-53`, `lib/lowering/mach/emit-core.chiral:24`,
    3.00%): owed and unrostered, a dense `I64`-keyed structure over `E259` (design §6
    residue names [[arcs/emitted-speed-arc]] or this arc's G7); no arc row names
    them at this audit;
  - `term-refs`, a whole-term scan per name (since `E362` built, one walk, `sp-refd`)
    (`lib/lowering/upper/specialize-singleton.chiral:211-226`, 1.72%): owed and
    unrostered, a reverse reference set (design §6 residue names this arc's G7); no
    arc row names it at this audit;
  - `ctx-find` and `ctx-shape`: none owed, a de Bruijn context's position is its index
    (design §5 row 9);
  - `offs-lookup`, `name-in` and the per-type constructor scans: none owed, each
    reason in §2;
  - the generic trie's price over the monomorphic one (Q4, 1.31x, the seat's two
    unknown calls and the bucket's `str-cmp` together): the unknown calls
    `emitted-speed/X23`'s, design §5 row 6's word-wide instance on the memopts line;
  - Rust's `BuildHasher` parameter: owed research (§2 *Prior art*);
  - the lower level's checker reaching about 1,340 lines of closure from 614 through
    `ssa.chiral` (§2, the `CEnv` row): a reading for `docs/definitions/lower.md`'s
    trusted-base statement when `E330` writes it.
- **Stated to other rows**, none edited here:
  - `lowering-and-emit/LE25`: step 3 takes every site its design names
    (`docs/arcs/parts/lowering-and-emit-LE25.md:63`, `:219`, `:232`), so its delta is
    empty once this builds; the `revisit` of `LE25` the design's residue already owes
    takes this as a second trigger;
  - `lowering-and-emit/LE26`: its constructor index builds on the trie and replaces
    `DIx.by-cn`;
  - `enforcement/N54`: `HT`'s constructors join its consumers; H7 retires when it
    refuses a case on them at load;
  - `E330`: its rename sweep meets `ssa.chiral`'s new import and the paths of step 3d.
- **Follow-on:** `checker-core/CK65`; `E317`; `enforcement/N54`; the keyed instance
  after `:791`.
- **Related:** [[arcs/parts/lowering-and-emit-LE53]], [[arcs/parts/lowering-and-emit-LE25]],
  [[arcs/parts/checker-core-CK54]], [[arcs/lowering-and-emit-arc]],
  [[working-discipline]], `E27`, `E259`, `E275`, `E317`, `E330`, `E244`,
  `records/author-calls.md:773`, `:791`, [[records/findings]] FD-57, FD-201.

## 6. SPEC audit, 2026-11-18

Run by `pipeline-audit` at SPEC level against the bundle of
`tools/pack/pack.py E340 --audit spec`, at HEAD `6f398a40`. Verdict: **PASS**, no
blocking FLAG; 14 FIXes made in place. Q4's raw walls were re-read and every figure
recomputed; no compile was run.

**What held.**

- **Step 3's growth is forced.** The design's 60 lines counted lookup and builder
  sites (design §6). The SPEC's count is mostly signatures: erase's 26 `(List DData)`
  (counted, `erase.chiral`), the peel's emap and kmap types (16 and 18 signature lines,
  31 of which change), `CEnv`'s seven builders (each opened). A field whose type
  changes forces every signature that spells it, so none is optional. The census
  undercounted (FIXes 6 to 9); the corrected figure is about 255 lines over 20 files.
- **The checker's closure.** `CEnv` crosses into `check.chiral`, so the checker
  takes the trie. `LE25` §5 row 3 settled that `CEnv` carries maps and its checker
  readers follow (`docs/arcs/parts/lowering-and-emit-LE25.md:103-115`, `:219`), and
  design §5 row 9 adopts at `CEnv` as `LE25` builds it. No document bounds the
  checker's size, and the checker is off the compile path
  (`docs/definitions/status-ledger.md:247`). Measured: 614 lines of closure today,
  about 1,340 after. The SPEC named two of the seven modules it gains and no size
  (FIX 5); it now states both, and the shared lookup path that H1 holds.
- **Exclusions under `records/author-calls.md:776`'s scope.** That ruling is
  `rd-packed`'s; this audit applies its standard (every site covered, or its refusal
  named) as the dispatching session's test. Of the eight: the kernel's lookups are
  `checker-core/CK65` (`docs/arcs/checker-core-arc.md:683`, `open`); `ctx-find` and
  `ctx-shape`, `offs-lookup`, `name-in` and the per-type scans are sites where the
  scan is the right structure, each reason named, and need no row. Three were
  unowned: the register maps and `term-refs` (no arc names either, grep of
  `docs/arcs/`) and `cw-lookup` after `LE29`, whose row builds the constant once
  and adopts no map. §5 now names all three as owed and unrostered (FIX 4).
  `offs-lookup`'s reason was wrong: the label table exists at
  `asm-reloc.chiral:173`, so no map would need building (FIX 3).
- **The 1.31x.** Recomputed from the run's walls: every median, range and per-pass
  ratio matches save one range end (197, FIX 2). The method holds: five
  interleaved passes, each binary less its own baseline, answer counts equal. The
  label does not: mode 7 differs from the prototype in three ways, the seat's two
  unknown calls, a list bucket under `str-eq` against an `E27` bucket under
  `str-cmp`, and a `Bool` answer against a `Maybe`. The run does not part them, so
  1.31x is the generic trie's price, and §5 had charged all of it to `X23` (FIX 2).
  The SPEC's claim stands on it: `E27` trailed the generic trie in all five passes
  (1.39x to 2.39x), and Shape B's call survives.
- **Phase.** `E339` claimed 136 at `ee3188b8`, after this SPEC's base `5ef2a4c5`.
  A grep of `docs/`, `records/`, `tools/`, `prog/`, `lib/` and `.planning/`, working
  tree included, finds nothing past 136: the gate moves to 137 (FIX 1).
- **Build order.** The arc row orders the build after `X19`, `LE52`, `X22` and `X23`
  (`docs/arcs/lowering-and-emit-arc.md:694`); they read `specced`, `specced`,
  `specced` and `open`/`unminted` at this audit. Step 0 stops until all four have
  built or the author releases the order in a quoted ruling. Honest.
- **The keyed instance.** `records/author-calls.md:791` reads `unreviewed`; §1's
  non-goals and §5 state it open and non-blocking, with the seat's type standing
  under both options.
- **Gate.** Every mutant reddens a row a run reads: M2 drops keys at the guard and
  deepens to 13, M4 answers a shared bucket wrongly under the constant and low-60
  hashers, M6 answers `some` on a present key. H3's lack of a writable mutant is
  argued from `lib/memory/buf.chiral:37`, `:45-47`. H4's bound is 15 at 2,088.
- **Citations.** The §2 table's lines were opened; the defects are FIXes 3, 6, 8, 9,
  10. `:776`, `:791`, FD-57 (`records/findings.md:1609-1611`), FD-201 (`:5942`) and
  `E330`'s line-preserving rule (`E330` SPEC `:319-323`) say what the SPEC says.

**FIXes made in place.**

1. Phase 136 to 137 throughout (§1, §2's phase row, constraints, steps 0, 2 and 4,
   §4); the phase row's claim count corrected.
2. Q4 relabelled the generic trie's price, its three differences named, the range
   end 197, the slow first pass noted; §5's residue line charges `X23` the unknown
   calls only.
3. `offs-lookup`'s reason: the table exists at `asm-reloc.chiral:173`; reading it
   changes `AsmR` and three readers.
4. §5: the register maps, `term-refs` and the post-`LE29` map owed and unrostered;
   `ctx-find` and `ctx-shape` stated.
5. The `CEnv` row and §5: the checker's closure, seven modules, 614 to about 1,340
   lines, the settled ground, the shared path.
6. `check.chiral:369-370` cannot rebuild through `cenv-of`; it rebuilds `fns` by
   `hm-of-pairs`.
7. Step 3d: compile-back's five `(List DData)` signatures and three erase calls,
   `ctor-dn`, `prog/e265-transparent.prog`, `prog/e263-n-ary-return.prog`'s erase
   calls, `BO`'s field; ten files.
8. Step 3b: the ctors map's eight signatures, two lookups, four `sigv` patterns.
9. Step 3e and its §2 row: `asm-reloc.chiral`'s six type sites, the seed at `:173`,
   the import.
10. The peel: 16 emap signatures (the 17th line a comment), 31 re-typed, three list
    builders kept.
11. `crossing-wraps` is 44 pairs; `LE29` adopts no map.
12. Step 3's size: about 255 lines over 20 files, the forcing stated.
13. Constraints line: the checker's growth and Phase 137.
14. Step 0's phase stop line moves the gate on a claim found.

**FLAGs.** None blocking. Two rows are owed for the register maps and `term-refs`,
and a third decision for the `crossing-wraps` map after `LE29`; homing them is the
orchestrating session's clerical work.

**Prior art.** FD-57 §5 and FD-201 §3 carry it; a query of `records/findings.md`
for `BuildHasher`, `HAMT` and `hash array mapped` matches nothing, and Rust's
`BuildHasher` stays owed research that no step relies on.

**Next step.** The build waits on step 0's order; then step 0 runs on its base.
