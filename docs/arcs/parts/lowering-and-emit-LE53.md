---
row: lowering-and-emit/LE53
arc: lowering-and-emit
title: a hashed keyed map, its hash a seat with a keyed instance later
kind: primitive
origin: new
req: 7
status: draft
updated: 2026-11-18
---

# lowering-and-emit/LE53: a hashed keyed map, its hash a seat with a keyed instance later

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a keyed map whose lookup costs a bounded number of word steps
  and one key comparison, independent of how many keys it holds, with three
  properties carried by its construction:
  1. a key set chosen to collide (the flooding class) costs each lookup at
     most the logarithm of the colliding keys, with no secret involved;
  2. the hash is a seat with one contract, so a keyed instance from the crypto
     line replaces the plain one later and the map's type and code stay as
     they are (`records/author-calls.md:773`);
  3. no order the hash induces can reach output: the module exports no walk,
     and no other module cases the trie open, held by a gate until
     `enforcement/N54` keeps the trie's constructors to its module (§5 row 7).
- **Serves:** requirement 7 of [[arcs/lowering-and-emit-arc]], *"A compile does
  each piece of its work once, finds a name without scanning a list"*
  (`docs/arcs/lowering-and-emit-arc.md:228`), the limb `LE25` discharges with
  an ordered map at a logarithm and this row brings to a bounded depth.
- **Goal:** [[goals/self-hosting]], condition 5 (`docs/goals/self-hosting.md:71`),
  through this arc; the figure reads toward [[goals/emitted-speed]] condition 4
  and sets no bar (`docs/arcs/lowering-and-emit-arc.md:228-243`).
- **The second consumer:** `checker-core/CK54` (`E317`) keys its comparison memo
  on stamps through `lib/prelude/map.chiral` and names this row as the seat that
  replaces the logarithm, *"a change to the map alone"*
  (`docs/arcs/parts/checker-core-CK54.md:459`).

## 2. What the tree holds

Measured 2026-11-18 at HEAD `4abb998f`, every compile under
`tools/contain/contain.sh -m 1024 -t 900`, one run at a time.

- **Bank:** none. A grep of `docs/banks/*.md` for `hash map`, `hash table`,
  `hashed map` and `E27` returns no file, and `docs/banks/INDEX.md` names no
  hashing concept. `LE25`'s design found the same for the ordered map
  (`docs/arcs/parts/lowering-and-emit-LE25.md:37-41`). The concept is a sum of
  built shards, censused in the second table below; the bank that would hold
  them is owed (§5 row 9), and this design does not write it.
- **Attack position:** [[banks/attack-position]] had no shard for a lookup
  keyed by input nobody trusted when this ran; Shard 11 now carries §5a
  rows 1 to 6 (`docs/banks/attack-position.md:306-317`, added after this
  design). Shard 6, the index into a table
  (`docs/banks/attack-position.md:131-134`), applies to Shape B's node read,
  an `arr-get` at a slot drawn from the hash, and its classes are answered in
  §5a rows 7 to 9; Shard 8 carries *"cost that grows faster than its input"*
  as a gate over a whole program (`:149`). §5a carries the keyed-lookup
  classes from the research the tree already pins (FD-57 §5,
  `records/findings.md:1609-1611`).

### The self-compile today

`bin/chirality-bin` (2,118,008 B) on a regenerated blob of 1,109,105 B, three
runs: 4.308 / 3.971 / 4.021 s wall, 656 to 657 MB peak, output `cmp` equal to
`bin/chirality-bin`. `LE25`'s design read 0.70 s and 330 MiB on an 851,880 B
blob at `97f1683` (`docs/arcs/parts/lowering-and-emit-LE25.md:42-44`).

### Where the time goes: every linear lookup on the hot path

Method. A ptrace sampler written for this run (stop the child every 500 us,
read `rip`, walk the `rbp` chain 64 frames; the emitted prologue is
`push rbp; mov rbp, rsp`), the sampled self-compile requirement 7 names as its
observation (`docs/arcs/lowering-and-emit-arc.md:229-231`).
Symbols from a label dump: a scratch copy of the blob whose `emit-elf-m` traces
each `(label offset)` pair on the `asm-ok` arm, built by `bin/chirality-bin`;
that probe compiler run on the unmodified blob emits a file `cmp` equal to
`bin/chirality-bin`, so its 10,342 labels place the shipped binary's code
(`vaddr = 0x400000 + 120 + 224 + offset`, from `lib/lowering/x64/elf.chiral:27-28`
and `lib/lowering/compile-emit.chiral:139`). `$bN` block labels fold into the
function above them. Three sampled self-compiles, 16,805 samples, each output
`cmp` equal to `bin/chirality-bin`. A runtime routine's sample (`nb-beq`,
`nb-copy`, every `nb-*`) is charged to its first caller outside the runtime, so
each row below is the scan plus the byte compares it called.

| class | scan | where | share of samples |
|---|---|---|---|
| name, `Str` key | `shape-find`, the E39 shapes table | `lib/surface/surface.chiral:116` over `SEnv`'s `shapes` (`:92-99`) | **27.76%** |
| name | `assoc-core`, `SigV`'s tys and defs | `lib/lowering/upper/closconv.chiral:425`, record at `:418` | 9.67% |
| name | `assoc`, `SEnv`'s ctors | `lib/surface/surface.chiral:112` | 7.23% |
| name | `in?`, `SEnv`'s atoms, datas, globals, prims | `lib/surface/surface.chiral:110` | 3.74% |
| name | `emap-get`, the peel's erased positions | `lib/lowering/compile-front.chiral:133` | 2.30% |
| name | `sig-assoc`, `CEnv` and `St` fns | `lib/lowering/upper/lower.chiral:164` | 2.21% |
| name | `lits-mem`, prune's `avail` | `lib/lowering/compile-back.chiral:98` | 1.19% |
| name | `assoc-tt`, `assoc-t`, the kernel's signature | `lib/typing/kernel.chiral:401`, `:404` | 0.76% |
| name | `resolve`, `head-shape`, `ctx-find`, `ctx-shape` own time | `lib/surface/surface.chiral:195-260` | 0.85% |
| name | `names-mem` (dup check), `kmap-get`, `callee-doms`, `str-index`, `name-in`, `def-ctx`, `cw-lookup`, `offs-lookup`, `sv-type` | `lib/lowering/compile-emit.chiral:177`, `compile-front.chiral:85`, `closconv.chiral:512`, `lower.chiral:149`, `lib/surface/data.chiral:64`, `closconv.chiral:537`, `lib/lowering/tal/crossing-wraps.chiral:70`, `compile-emit.chiral:156`, `closconv.chiral:433`, in the names' order | 1.48% |
| data declaration, `Str` key | `dctor-index`, `class-or`, `ctor-in`, `ctor-tag`, `ctor-class`, `find-ddata` | `lib/lowering/tal/erase.chiral:51-113` | 8.18% |
| data declaration | `find-decl` (kernel), `find-data`, `l-find-ctor`, `ctor-field-types`, `find-ctor`, `sv-ctor-fields` | `lib/typing/kernel.chiral:425`, `lower.chiral:168`, `:170`, `kernel.chiral:1386`, `:1376`, `closconv.chiral:873` | 2.25% |
| register, `I64` key | `cenv-pop`, `cenv-del`, `cenv-set` | `lib/lowering/upper/optimize.chiral:51`, `lib/lowering/mach/emit-core.chiral:24` | 3.00% |
| a whole-term scan per name | `term-refs`, `-l`, `-a` (since `E362` built, `sp-refd`, `-l`, `-a`, `-gs`) | `lib/lowering/upper/specialize-singleton.chiral:211-226` | 1.72% |
| the E27 map already in use | `m-lookup`, `m-insert-new`, `su-cmp-bytes`, `m-height` | `lib/prelude/map.chiral:86`, `:113`; `lib/prelude/string.chiral:77` | 1.02% |

Totals: name scans 57.19%, data-declaration walks 10.43%, both keyed by a
`Str` compared with `str-eq`: **67.6% of a self-compile's samples, about 2.7 s
of 4.0 s**. Register maps 3.00%. The shapes table is the largest single cost in
the compiler and appears in no row: `SEnv`'s `shapes` field arrived with E39
(`lib/surface/surface.chiral:81-84`) after `LE25`'s census, whose table lists
the five fields `SEnv` held then, atoms, datas, globals and prims under `in?`
and ctors under `assoc` (`docs/arcs/parts/lowering-and-emit-LE25.md:58-59`).
`ctx-find` and `ctx-shape` are de Bruijn contexts whose position is the index
(`surface.chiral:195-205`); they stay lists by their meaning and are counted
here only for completeness.

Two facts about the environments decide which structure fits them:

- **Most are built incrementally and read between inserts.** `SEnv` grows by
  one persistent cons per form (`lib/surface/parse.chiral:507-528`), and each
  form elaborates against the environment of the forms before it. The kernel's
  signature grows the same way. `CK54`'s memo inserts during the walk it
  memoizes (`docs/arcs/parts/checker-core-CK54.md:230-238`).
  These callers need a persistent structure, for two reasons the code shows.
  Elaboration is pure (`elab` is a `->`, `lib/surface/surface.chiral:227`),
  and a writable `Buf` exists only inside a region block under `(row (st s))`
  until a seal freezes it (`lib/memory/buf.chiral:41-47`, `:67`), so a table
  written in place across elaboration would put that row on every elaborating
  function. And an older environment is read after a newer one exists:
  `elab-data-lin` elaborates the data group under `envd` and again under
  `(senv-set-lin envd ...)`, and `load-source` then extends the same `envd`
  (`lib/surface/parse.chiral:1538-1542`, `:1575`).
  *(Added by the 2026-11-18 audit.)*
- **A few are built once and only read.** `SigV`
  (`lib/lowering/upper/closconv-driver.chiral:86-92`), `CEnv`'s prims and fns
  as `LE25` §5 row 3 builds them, the peel's `emap` and `kmap`
  (`lib/lowering/compile-front.chiral:85`, `:133`), prune's `avail` per round,
  and `LE26`'s constructor index.

### What the tree already holds for a hashed map

| what exists | where | rung | reached by |
|---|---|---|---|
| AVL `Map K V` under a supplied total comparator, `m-lookup`, `m-insert` (last write wins), `m-insert-new` (a collision is `none`), `m-fold` ascending | `lib/prelude/map.chiral:19-21`, `:86`, `:99`, `:113`, `:163` | built, `E27` (`docs/elements/ledger.md:170`) | the compiler's blob; `SigV`'s ctors (`closconv.chiral:418`), the label table (`lib/lowering/mach/asm-reloc.chiral:79`, `:86`) |
| the region-indexed buffer: `Buf s A n` written in place, `Arr A n` frozen, `buf-new`, `buf-from-arr`, `arr-get` one load, `seal-arr` retyping the block's result with no copy | `lib/memory/buf.chiral:34-47`, `:67` | built, `E259` (`docs/elements/ledger.md:512`) | no module of the compiler: the regenerated blob carries no `(end-module "memory/buf")` |
| a pure `->` def may call `seal-arr` | probe 2026-11-18: `(def mk1 (-> I64 (Arr I64 4)) ...)` sealing one `buf-put`, read by `arr-get`, exits 7 | built | this probe |
| FNV-1a, 64-bit, over `Bytes`, `*` wrapping mod 2^64 | `lib/protocol/apc.chiral:126-130` | built | `shrednet/SN16`'s insecure mark (`docs/arcs/shrednet-arc.md:184`), a digest whose algorithm is fixed by the wire form |
| `str-eq` an extern over `nb-beq`; `str-cmp` a byte loop in chirality | `lib/prelude/prelude.chiral:79`, `lib/prelude/string.chiral:77-92` | built | every scan above |
| `*` wrapping, `mulhu`, `shr`, `band`, `bxor`; no population count | `lib/prelude/prelude.chiral:61`, `:67-74` | built | the probe below |
| the stamp seat: one contract (distinctness), its constructors kept to the seat by `enforcement/N54`, a keyed permutation to replace the counter later | `docs/arcs/parts/checker-core-CK54.md:215-228`, `:466`, `:472` | designed, `E317` (`docs/elements/ledger.md:570`) | nothing yet |

### The probe: five structures over the compiler's own names

A scratch program (not in the tree) reads the 2,088 distinct names the blob
defines or declares as `extern` (mean length 9.7 bytes), builds each structure
once, and looks every name up 500 times (the list 20 times), counting hits;
mode 0 parses alone and is the baseline. Seven runs taken while the VM was quiet
(baseline under 0.09 s), per lookup, median and range of `(wall - that run's baseline) / lookups`:

| mode | structure | per lookup | answers |
|---|---|---|---|
| 1 | list scan with `str-eq`, today's form | **3.98 us** (3.51 to 4.76) | 41,760 of 41,760 |
| 2 | `E27` `Map Str` under `str-cmp`, `LE25`'s form | **197 ns** (181 to 213) | 1,044,000 |
| 3 | `E27` keyed by `(hash, Str)`, hash compared first, `str-eq` on a tie | **195 ns** (170 to 208) | 1,044,000 |
| 4 | open addressing over `E259`: built in one `seal-arr`, read frozen by `arr-get`, linear probe | **54 ns** (34 to 96) | 1,044,000 |
| 5 | FNV-1a alone, the hash every hashed mode pays | 26 ns (14 to 33) | |
| 6 | little-endian Patricia trie on the hash word, a bucket per leaf, pure data | 140 ns (113 to 156, three runs) | 1,044,000 |
| 7 | persistent 32-way hashed trie: nodes `Arr HT 32`, path-copied by one `seal-arr` per node, a bucket per leaf | **1.56x mode 4**, median of five runs taken under a sibling agent's load (0.64x to 4.40x); mode 6 in the same runs 2.35x (2.05x to 2.76x). Audit re-run: **1.61x mode 4** (1.16x to 1.71x), mode 6 2.08x | 1,044,000 |

Readings. The list costs 20x the ordered map at 2,088 keys. Mode 3 equals
mode 2: in the language today, hashing a 9.7-byte name costs about what the
string compares it saves, and the AVL's step cost is its comparator, an
unknown call through the `(-> K K Ord)` argument (FD-201 §3,
`records/findings.md:5950`, for the price of an unknown call). The hashed modes
that leave the comparator out of the walk win: open addressing at 3.6x the
ordered map, the 32-way trie at about 2.3x (54 ns x 1.56, estimated from the
ratio), Patricia at 1.4x. A run under load at the end (five runs, every mode)
kept the order of modes 1 to 4 and put modes 6 and 7 together at 283 and 309 ns
against mode 4's 169 ns, so the trie's margin over Patricia is measured only
in the quiet runs and is noisy.

**The audit's re-run, 2026-11-18 at `e93fc3fc`.** The archived binary
(`records/probes/session-5ac3cc62-le53.tar.xz`, `bench/`), under
`tools/contain/contain.sh -m 1024 -t 900` with no other contained job live:
nine passes at the design's counts, then five at ten times the lookups (5,000
passes, the list 100), so the baseline's spread of 0.08 to 0.13 s moves each
figure by under 5 ns. Every answer count matched. Per lookup at ten times,
median and range: list 6.06 us, mode 2 299 ns, mode 3 344 ns, mode 4 109 ns
(83 to 130), mode 5 48 ns, mode 6 250 ns, mode 7 169 ns (128 to 219). Every
mode, FNV-1a alone included, read 1.5 to 2.0 times the design's quiet figure,
so the VM ran slower and the absolute figures above do not reproduce today.
The ratios do: list over mode 2 19.7x, mode 2 over mode 4 3.2x, mode 2 over
mode 7 2.1x, mode 3 over mode 2 0.93x. **Mode 7 over mode 4 is 1.61x
(1.16x to 1.71x) and never reached 1**: the trie is slower than open
addressing in every run, and reads within noise of it in none. Mode 7 led
mode 6 in all five long runs.

**Projection, an estimate.** Scaling the 67.6% by the probe's ratios at 2,088
keys: today about 2.7 s; under `LE25`'s ordered map about 0.14 s; under a
hashed trie about 0.06 s (0.14 s over 2.1 to 2.3). The hashed map's margin
over `LE25` on the self-compile is about 0.08 s, near 5% of a compile whose
scans are already maps. Each environment's own size moves its ratio, and this is not measured.

### Prior art

Pinned in FD-57 §5 (`records/findings.md:1609-1611`): rustc's hash takes no
flooding adversary (`RUSTCHASH:8`); Rust's standard map seeds SipHash against
HashDoS; SipHash's authors require a PRF under a secret key
(`SIPHASH:641`) and state that bounded structures need none
(`SIPHASH:568-570`); Java's map keeps the hash and moves a bucket past a
threshold to a balanced tree (`JEP180:35-37`), for comparable keys
(`JEP180:30`); SwissTable's control bytes; Bagwell's hash array mapped trie
indexed by population count (`BAGWELL01:84`); reproducible builds sort a seeded
table's keys before output (`REPROSTABLE:198`). FD-57 §8 records that no
source measures a hash table against a balanced tree on a compiler's
name-lookup workload (`records/findings.md:1621`); the probe above is that
measurement for this tree. FD-184 pins hash-consing (`HASHCONS06`) and Rocq's
hash-consed terms; FD-201 pins the price of an unknown call. Queries run over
`records/findings.md` for `Patricia`, `Okasaki` and `CHAMP` match nothing:
Okasaki and Gill's integer maps (Shape C's source) and Steindorfer and Vinju's
compressed trie are unpinned, and since neither is relied on by the call,
neither is owed.

## 3. The delta

Subtracting §2: the tree holds an ordered map, an in-place buffer with a free
seal, a plain hash, and a seat pattern, and no structure that hashes. Missing:

1. **The seat.** A key contract carrying a hash and a total order, with a plain
   instance for `Str` and one for `I64`, written so a keyed instance is a new
   value of the same type.
2. **The structure.** A persistent hashed map whose lookup is bounded in word
   steps and makes one comparator call at its leaf, with insert and insert-new
   matching `E27`'s winner rules, since every consumer inherits `LE25` §5 row
   4's first-match rule.
3. **The flooding bound by construction**, holding under the plain instance.
4. **No iteration face**, and no case on the trie outside its module, so
   determinism needs no argument (D-2 as FD-57 §5 records it,
   `records/findings.md:1609`, and FD-57's determinism paragraph, `:1611`).
5. **The gate**, including a hasher forced degenerate, which is the falsifier
   the bound needs.
6. **Adoption** at the hot sites §2 names, which today are lists and after
   `LE25` are `E27` maps, and at `CK54`'s memo.

Two facts the row does not carry: the shapes table is 27.8% of the compile and
no row lists it, and the compile is 4.0 s and 656 MB where requirement 7 and
`LE25` read 0.81 s and 0.70 s. Both go to §6's residue.

**Verdict:** a real delta: one seat module, one map module, one gate, and the
swap at the consumers.

## 4. The shapes

The tree does not settle the structure: `E259` makes an array-backed table
buildable, `E27` and plain data make a pure one buildable, and the consumers
split between incremental and build-once (§2). Four shapes, the fourth refused
by measurement.

Common to every shape: the seat (§5 row 2), the leaf bucket an `E27` map under
the seat's comparator, and no fold.

### Shape A: a frozen hashed table over `E259`

- **Form:** a capacity a power of two at least twice the key count; each slot
  a bucket (`E27` map of the keys whose hash lands there), built in one
  `seal-arr` block and read by `arr-get` after it freezes.
- **Costs:** the fastest lookup measured, 54 ns, 1.61x ahead of Shape B in
  the audit's re-run (§2). A build is the whole table;
  one insert after the freeze is a rebuild, so it serves only build-once
  environments, about a fifth of the scan samples (closure conversion, peel,
  prune, lowering) plus `LE26`'s index. `SEnv`, the kernel's signature and
  `CK54`'s memo are incremental, so they keep the ordered map and the
  logarithm stays a named limit at the largest consumer.
- **Forbids:** persistent insert. A second structure would be owed for the
  incremental consumers. The same table kept writable across elaboration,
  grown by `buf-grow`, is no way out: it puts `(row (st s))` on every
  elaborating function and cannot answer the older `envd` that `parse.chiral`
  reads after extending it (§2, the first fact).

### Shape B: a persistent 32-way hashed trie over `E259` frozen arrays

- **Form:** `(data HT (K V) (ht-empty) (ht-leaf (h I64) (b (Map K V))) (ht-node (kids (Arr (HT K V) 32))))`.
  Level `d` reads hash bits `5d` to `5d + 4` (`(band (shr h (* 5 d)) 31)`);
  depth is at most 13, since 64 bits are spent by then, and keys whose whole
  hash agrees share one leaf's bucket. An insert copies the path: one
  `buf-from-arr`, one `buf-put` and one `seal-arr` per node on it. A lookup is
  one hash, at most 13 one-load reads, and one bucket lookup. Bagwell's trie
  (`BAGWELL01:84`) without its population-count compression, which the tree has
  no instruction for (§2).
- **Costs:** about 2.1x to 2.3x faster than the ordered map, and 1.61x slower
  than open addressing (1.16x to 1.71x, the audit's five long runs, §2),
  ahead of Patricia in each of them. Each insert
  allocates up to 33 words per level on its path, about three levels at 2,000
  keys; the arena never frees (`records/author-calls.md:749`). The compiler
  becomes `E259`'s first consumer: `memory/buf` and `buf-lib` enter its closure.
- **Forbids:** nothing a consumer needs. It serves the incremental and the
  build-once environments with one structure.

### Shape C: a Patricia trie on the hash word, pure data

- **Form:** little-endian Patricia (Okasaki and Gill, unpinned): branch on the
  lowest differing bit, `(band x (- 0 x))`; a bucket per leaf.
- **Costs:** 140 ns, 1.4x the ordered map; depth bounded by 64 under keys whose
  hashes share low bits, a chain a public hash lets an adversary build. No
  `E259` in the closure; about five words per node on an insert's path.
- **Forbids:** nothing; slower than B (2.08x mode 4 against 1.61x in the
  audit's re-run, B ahead in every run).

### Refused by measurement: the ordered map keyed by the hash first

Mode 3 runs at mode 2's cost (195 against 197 ns), since the AVL's comparator
call is its step cost and hashing replaces the string compares it skips. It
buys nothing measurable and does not enter the list.

## 5. The call

- **Chosen:** Shape B, the persistent 32-way hashed trie, with the seat below.
  It is the one shape that serves every consumer §2 names with one structure:
  the largest consumer, `SEnv`'s tables at about 40% of the compile, is
  incremental and persistent (§2), which rules out A as the whole answer; and
  a second structure kept at the build-once sites, about a fifth of the scan
  samples and a third with `LE26`'s constructor index, would hold about a
  third of the projected 0.06 s, and A's 1.61x over B (about 33 ns per lookup
  at the design's speed) saves under 10 ms of it per compile. It would add a second
  builder rule and a second gate for that (`LE25` §5 row 2 reasons the same
  way about one builder rule and one check). B leads C in every run.
- **`direct`:** no. A SPEC is owed: the trie's generic node type over `Arr`,
  the gate's rows and mutants, and the adoption census are a SPEC's work.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | which structure | RESOLVED: Shape B | §2's probe and consumer census; A fails the incremental consumers, C is slower, the hash-first AVL buys nothing |
| 2 | what the seat is | RESOLVED: `(data KeyHash ((K (type 0))) (key-hash (h (-> K I64)) (cmp (-> K K Ord))))` in a seat module `lib/prelude/hash-seat.chiral`; the map stores its `KeyHash` at `hm-empty` and calls nothing else for hashing or ordering. Its one contract: `h` gives the same word for the same key for the life of one map, and `cmp` is a total order whose `eq` is key equality. No claim on distribution: the bound rests on the bucket (row 4) | the stamp seat's pattern, one contract and a replaceable instance (`docs/arcs/parts/checker-core-CK54.md:215-228`), and the author's direction at `records/author-calls.md:773` (hash tables and encryption-based identities upgraded with crypto later) |
| 3 | the plain instances | RESOLVED: `key-hash-str` = FNV-1a over the key's bytes with `str-cmp`; `key-hash-i64` = the key times the 64-bit golden-ratio constant with `i64-cmp`, so sequential stamps spread over the low bits each level reads | FNV-1a is built and measured at 26 ns (§2). The seat's copy is its own and `lib/protocol/apc.chiral:126-130` stays where it is: the insecure mark's digest is fixed by a wire form (`docs/arcs/shrednet-arc.md:184`), and the seat's instance is replaceable by design, so sharing one def would tie a replaceable hash to a fixed one |
| 4 | how flooding is held | RESOLVED: by construction. A leaf's bucket is an `E27` map under the seat's `cmp`, so keys sharing a whole 64-bit hash cost `O(log k)` compares, and the trie's depth is at most 13 whatever bits they share. No secret is needed for the bound | `SIPHASH:568-570`, `JEP180:35-37`; §5a's table |
| 5 | the keyed instance | DEFERRED to the stack's one keyed mode, the 12-round keyed duplex of `crypto-primitives/K19`, `E244` (`docs/elements/ledger.md:497`), with its key from `key-custody`. The row's text names "a keyed configuration of `crypto-primitives/K4`" (`docs/arcs/lowering-and-emit-arc.md:694`), which the tree no longer offers: `K4` was rescoped so the MAC left it for `K19`'s duplex (`docs/arcs/crypto-primitives-arc.md:205`), `E206` is "the one unkeyed instance" (`docs/elements/ledger.md:477`), and `records/author-calls.md:639` rules one permutation and one keyed mode, the 12-round duplex carrying tags. It enters as one new `KeyHash` value only as a pure function callable any number of times; `E244`'s session is linear and starts from a key and a token (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:32-33`, `:67`), so the instance's form is open and is §7's NEEDS-AUTHOR, which leaves the seat's type standing under every option `:773` admits. Its cost per lookup, one Keccak-p[1600, 12] call against a 26 ns plain hash, is unmeasured and is the keyed instance's to measure | `records/author-calls.md:773`; restores the expected bound against an adversary who reads the plain instance, and makes where a key sits unreadable without the key, the navigation `key-custody/KC81` asks for (`docs/arcs/key-custody-arc.md:528`) |
| 6 | a native word-wide instance | DEFERRED: unrostered, §6 residue. It waits on a word load (`FD-56` item (j), `docs/arcs/text-tools-arc.md:587`) and the memopts line, and drops into the seat as one more value | the probe's 26 ns per hash is a byte loop of unknown calls; the seat takes a faster function with no change to the map |
| 7 | iteration | RESOLVED: the module exports no fold, no key list and no size-ordered walk. A consumer needing order keeps its list or an `E27` map. An export surface alone does not hold this: every constructor leaves its module today, so any importer can case `ht-node` open and walk `kids` by `arr-get` in slot order, which is hash order (`docs/arcs/enforcement-arc.md:608`, GAP-28). The structural hold is `enforcement/N54` (open, `unminted`), which keeps `HT`'s constructors to `hmap.chiral` as it keeps `E317`'s; this row joins its consumers. Until it lands, gate row H7 refuses any extent outside `hmap.chiral` that names `ht-empty`, `ht-leaf` or `ht-node`, with mutant M5 | D-2 as FD-57 §5 records it (`records/findings.md:1609`); FD-57's determinism paragraph: any hash in this compiler serves lookup only (`:1611`); `REPROSTABLE:198`, `SIPHASH:617`. A keyed instance drawn per run then moves no emitted byte |
| 8 | the faces | RESOLVED: `hm-empty`, `hm-lookup`, `hm-insert` (last write wins, `m-insert`'s rule), `hm-insert-new` (a collision answers `none`, `m-insert-new`'s rule), and two structural readers for the gate, `hm-depth` and `hm-bucket-height`. No delete: no consumer §2 names deletes | `LE25` §5 row 4's first-match rule maps onto the two inserts; no consumer §2 names needs a face beyond these |
| 9 | adoption | RESOLVED: in this element, step 3, at every name environment and data-declaration index on the compiler's hot path that holds an `E27` map or a list at the SPEC's census, and at `CK54`'s memo if `E317` has built. The census covers every row of §2's first table by name, the label table and `SigV`'s ctors included, save four exclusions each with its reason: `ctx-find` and `ctx-shape` (a de Bruijn index is the position), the register maps and `term-refs` (each a different structure, residue), and the kernel's signature and declaration lookups (`assoc-tt`, `assoc-t`, `find-decl`, `find-ctor`, `ctor-field-types`), which are checker-core's code and no row there names this map, so a checker-core row adopting it there is owed outright (residue). `CK54`'s memo is adopted here because `CK54` names this row as its seat. Where `LE25`, `LE26` or `E317` has built, the swap changes the key's map type and its constructor and leaves their conversion, threading and winner rules standing. Where one has not built, it builds against this map | the row's own text puts the ordered maps first and this map after them (`docs/arcs/lowering-and-emit-arc.md:694`); `LE25` §5 reason 2 states that a key-type swap leaves its conversion, threading and first-match rule standing (`docs/arcs/parts/lowering-and-emit-LE25.md:197-205`); `CK54` question 5 names this row the seat (`docs/arcs/parts/checker-core-CK54.md:459`) |
| 10 | the order after the call roots | RESOLVED: kept, and the SPEC re-runs the probe after `X19`, `LE52`, `X22` and `X23` land, as a measurement that gates nothing | the author's order (`docs/arcs/lowering-and-emit-arc.md:694`). The ordered map's measured step cost is an unknown comparator call, which `X23`'s known-callee convention and the inliner act on (FD-201 §3), so the margin is expected to move |
| 11 | a secret value as a key | DEFERRED: a named limit, §5a row 5; unrostered, §6 residue | lookup time varies with the key; the compiler's keys are names. A refusal of a secret-typed key would sit with `LE55`'s secret type (`E336`) |
| 12 | the bank for maps and hashing, and the attack-position shard for a keyed lookup | DEFERRED to the orchestrating session: the skill places both outside a design run, and this run writes one file. The shard has since landed as Shard 11 (`docs/banks/attack-position.md:306-317`); the bank stays owed | §2's two bullets |

### 5a. The position sweep: a lookup keyed by input nobody trusted

Classes 1 to 6 come from research the tree pins (FD-57 §5) and the pinned
CWE view, and are now [[banks/attack-position]]'s Shard 11
(`docs/banks/attack-position.md:306-317`). Classes 7 to 9 are Shard 6's, the
index into a table, which Shape B's node read is.

| class | CWE | today | how Shape B holds it |
|---|---|---|---|
| 1. a key set chosen to collide, the bucket degenerating to a list (`CROSBY03:24`, `SIPHASH:574`) | 407 (`CVCWECSV:352`) | every environment is a list, so every key set costs `O(n)` per lookup already (§2) | construction: a bucket is an `E27` map, `O(log k)` (`JEP180:37`); gate row H4 under a constant hasher |
| 2. keys sharing long hash prefixes, deepening the trie (`BAGWELL01:655` for the unhashed form) | 407 | absent | construction: depth at most 13 by the 64-bit word; gate row H5 |
| 3. memory consumed by inserts | 400 (`CVCWECSV:345`) | the arena never frees (`records/author-calls.md:749`) | a named limit: at most 13 x 33 words per insert, linear in inserts; the program's fuel and peak gates own the rest (`docs/banks/attack-position.md:148-149`) |
| 4. output order drawn from hash order, a build differing per seed | (determinism, D-2) | the ordered map's order is the comparator's | no iteration face (§5 row 7); a case on the trie from another module refused by gate row H7 until `enforcement/N54` makes it construction |
| 5. lookup time revealing a key or its presence | 208 (`CVCWECSV:182`) | the list scan's time varies with position | a named limit: the map is not constant time; keys here are public names (row 11) |
| 6. recovering the hash or its key to aim class 1 | 407 | no hash exists | the bound in row 1 holds with the hash public; the keyed instance (row 5) restores the expected case |
| 7. a node read at a slot outside the node, Shard 6 (`docs/banks/attack-position.md:133-134`) | 129 (`CVCWECSV:112`), 839 (`:675`) | no indexed read | type: `arr-get` takes `(refine I64 (>= 0) (< n))` (`lib/memory/buf.chiral:47`), and the slot `(band (shr h (* 5 d)) 31)` lies in `[0, 32)`; the SPEC discharges the refinement, by the two comparisons the probe wrote or by `band`'s range |
| 8. the slot's shift wrapping, Shard 6 | 190 (`:165`), 680 (`:578`) | no indexed read | construction: two distinct hashes differ within bits 0 to 63, so they part by level 12, and equal hashes share a leaf that reads no slot; `(* 5 d)` stays at or under 60 and the shift count below the word |
| 9. the slot sequence as an address, timing a key's hash, Shard 6 | 208 (`:182`), 1342 (`:922`) | the list scan's time varies with position | a named limit: under the plain instance the hash is public; under a keyed one the read addresses reveal hash bits, which class 6 already prices (the bound holds with the hash public); a secret-valued key is row 5's limit |

[[bug-classes]] carries *"a flood: a rate or a pool exhausted from outside"*
(`docs/definitions/bug-classes.md:508`), a rate class. Class 1 above, cost
inflated by a chosen input to one structure, had no row there; the register
has since added it as hash flooding (`:634`).

## 6. The mint packet

- **Elements:** one. The seat, the trie and the adoption constrain each other:
  the trie calls only the seat, the gate's degenerate-hasher rows exist only
  through the seat, and the adoption's winner rules are the inserts' rules.
  Steps: (1) `lib/prelude/hash-seat.chiral` and `lib/prelude/hmap.chiral`;
  (2) the gate; (3) adoption, one commit per pass, each under the BUILD RULE.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md` header, "reserved element block:
  **none**").
- **Catalog row:**
  ```
  | E<NN> | **A hashed keyed map with a seat for its hash**: `lib/prelude/hash-seat.chiral` (KeyHash K: a hash and a total order, one contract, the same word for the same key for the life of one map; key-hash-str FNV-1a with str-cmp, key-hash-i64 a golden-ratio multiply with i64-cmp) and `lib/prelude/hmap.chiral` (a persistent 32-way hashed trie over E259 frozen arrays, path-copied by a seal per node, depth at most 13, each leaf an E27 map under the seat's order so a colliding key set costs a logarithm with no secret; hm-empty, hm-lookup, hm-insert, hm-insert-new, hm-depth, hm-bucket-height; no fold, and no case on the trie outside its module, held by a gate until enforcement/N54 keeps its constructors, so no hash order reaches output); adopted at the compiler's name environments and data-declaration indexes and CK54's memo | Not built. `lib/prelude/{hash-seat,hmap}.chiral`, the adopting modules of `lib/surface/`, `lib/lowering/`, `lib/typing/` | FD-57 §5 (SipHash, JEP 180, Bagwell's trie, Crosby and Wallach) | `lowering-and-emit/LE53`, the arc's G7 row, `docs/arcs/lowering-and-emit-arc.md:694` | SH |
  ```
- **Ledger row:**
  ```
  | E<NN> | collections | design | A hashed keyed map with a seat for its hash: KeyHash seat, persistent 32-way trie over E259, E27 bucket per leaf, no fold; adopted at the hot name environments and CK54's memo. Check: a native judge `prog/gate-hmap.chiral` built by `judge_build`, front end `tools/test/hmap.sh`, a new phase: H1 agreement with E27 and a list on the compiler's names, H2 the two insert rules, H3 persistence, H4 a constant hasher answers correctly with depth 0 and bucket height within the AVL bound, H5 a hasher sharing the low 60 bits keeps depth at most 13, H6 two instances answer alike, H7 no extent outside hmap.chiral names ht-empty, ht-leaf or ht-node (until enforcement/N54 refuses it at load); mutants M1 a list bucket (H4), M2 a slot that ignores depth (H1, H5), M3 a split that drops the old leaf (H1), M4 a leaf answering by hash alone (H4), M5 a scratch module walking ht-node's kids (H7); then the adoption under the BUILD RULE, `C1 == C2`, and the suite | `lowering-and-emit/LE53` | SH |
  ```
- **Size:** steps 1 and 2 about 520 lines in four new files:
  `hash-seat.chiral` about 40, `hmap.chiral` about 140 (the probe's monomorphic
  trie was 30 lines; generic types, insert-new, the readers and comments about
  four times that), the judge about 260, the front end about 80 and H7's
census about 20 more; one line in
  `tools/test/run-tests.sh`. Step 3 about 60 lines over the adopting modules:
  record field types (`SEnv`, `SigV`, `CEnv`) and about 30 lookup and builder
  sites, one or two lines each, `LE25` §6's site list plus the shapes table and
  `E317`'s memo. Basis: the probe and `LE25` §6's count.
- **Related:** [[arcs/lowering-and-emit-arc]], `lowering-and-emit/LE25`,
  `lowering-and-emit/LE26`, `checker-core/CK54`, `crypto-primitives/K19`
  (`E244`), `crypto-primitives/K4` (`E206`, the row's stale target),
  `enforcement/N54`, `key-custody/KC81`, [[records/findings]] FD-57, FD-184,
  FD-201.

### Residue

**Needed and unrostered.**

| need | why | where it would go |
|---|---|---|
| `LE25` takes the shapes table: `shape-find` is 27.76% of the compile, the largest scan, and `LE25`'s census predates E39's `shapes` field | §2 | a `revisit` of `LE25` against this measurement |
| requirement 7's and `LE25`'s figures re-read: 4.0 s and 656 MB at `4abb998f` against 0.81 s and 0.70 s, and 67.6% in `Str`-keyed scans | §2 | the same revisit, and requirement 7's observation at `docs/arcs/lowering-and-emit-arc.md:228-243` |
| `LE25` §4 and §5 reason 2 rest on "no in-place indexed write" (`docs/arcs/parts/lowering-and-emit-LE25.md:197-205`); `E259` has since built one | §2's table | the same revisit |
| the row's citation `docs/arcs/parts/checker-core-CK54.md:222` now lands elsewhere; the sentence is at `:459` | read 2026-11-18 | clerical, at this row's mint update |
| register constant maps as an array indexed by register: `cenv-pop`, `cenv-del`, 3.00% | dense `I64` keys want an `E259` buffer, a different structure from this map | a row in [[arcs/emitted-speed-arc]] or this arc's G7 |
| `term-refs` scans a whole term per name, 1.72% | a reverse reference set, a different structure | this arc's G7 |
| the kernel's signature and declaration lookups, `assoc-tt`, `assoc-t`, `find-decl`, `find-ctor`, `ctor-field-types`, about 1.9% | checker-core's code, measured on the hot path; §5 row 9 leaves it out of step 3 only because it is another arc's, so the row is owed outright | a row in [[arcs/checker-core-arc]] adopting this map there, which `LE25`'s residue asked for "if the kernel's scan is material" (`docs/arcs/parts/lowering-and-emit-LE25.md:262`); at about 1.9% it is |
| the row's text names "a keyed configuration of `crypto-primitives/K4`" (`docs/arcs/lowering-and-emit-arc.md:694`); `K4`'s rescope, `E206`'s row and `records/author-calls.md:639` put every keyed mode on `K19`'s duplex, `E244` | §5 row 5 | clerical, at this row's mint update |
| `enforcement/N54`'s consumers gain this row: `HT`'s constructors kept to `hmap.chiral` | §5 row 7 | `docs/arcs/enforcement-arc.md:608`, at this row's mint update |
| a native word-wide hash instance | §5 row 6 | the memopts line, beside the word load |
| refusing a secret-typed key | §5 row 11, §5a row 5 | `LE55` (`E336`) or `key-custody` |
| a bank for maps and hashing (the attack-position shard and the bug-classes row have landed, Shard 11 and `docs/definitions/bug-classes.md:634`) | §2, §5a | the orchestrating session |
| Shard 11 copies two answers this audit corrected: its last row names the keyed instance as "a keyed configuration of `crypto-primitives/K4` (`E206`)", and its fourth reads the order class as held by the export surface alone (`docs/banks/attack-position.md:317`, `:308`); its Shard 6 neighbour now answers §5a rows 7 to 9 | the audit, §7 | a re-sync of Shard 11 against §5 rows 5 and 7 |
| ~~the probe kept~~ done: the sampler with its symbol and grouping scripts, and the five-structure program with its binary, inputs and loaded runs, are archived at `records/probes/session-5ac3cc62-le53.tar.xz`; the label-dump compiler is not in it | §2's figures rest on them | the audit re-ran `bench/` from the archive (§2) |

## 7. DESIGN audit, 2026-11-18

Run by `pipeline-audit` against the bundle of
`tools/pack/pack.py lowering-and-emit/LE53 --audit design`, opened at
`e93fc3fc` and re-read at `a8446bc0`, where Shard 11 and the bug-classes row
had landed. Verdict: **PASS**, with one NEEDS-AUTHOR that does not block,
because every option it leaves keeps the seat's type. The mint flip
(`pack.py lowering-and-emit/LE53 --mint`) was not run: this audit's brief
limited its writes to this file, so the flip is the orchestrating session's.

**What held.**

- **The measurements.** The 67.6% is 57.19% plus 10.43%, each the sum of its
  rows; 27.76% for `shape-find` stands as the largest single scan. The
  audit re-ran the archived benchmark (§2): every answer count matched and
  every ratio the call rests on reproduced, mode 2 over mode 4 3.2x, mode 3
  equal to mode 2, mode 7 ahead of mode 6 in every run. Absolute figures ran
  1.5 to 2.0 times the design's on a slower VM. One claim failed: Shape B
  read "within noise of open addressing in quiet runs", and at ten times the
  lookups it is 1.61x slower in every run (FIX 13).
- **Shape B over open addressing.** Justified. Open addressing is 1.61x
  faster, and it cannot serve the incremental consumers, which need a
  persistent structure for two reasons the code shows (FIX 6): elaboration
  is pure and a writable `Buf` lives only inside a region block, and
  `parse.chiral` reads `envd` after extending it. A second, frozen structure
  at the build-once sites saves under 10 ms per compile at the cost of a
  second builder rule and gate (FIX 15). Persistence is required by the
  callers as written.
- **The seat, `records/author-calls.md:773`.** `KeyHash` is a seat in the
  stamp seat's sense for any instance that is a pure function from key to
  word: the map holds one `KeyHash` from `hm-empty`, so one map has one hash
  by construction, and purity makes the same key give the same word. The
  deferral was not honest as written: it named `K4` (`E206`), which by its
  own rows is the one unkeyed instance, against `:639`'s one keyed mode, the
  12-round duplex `E244` (FIX 16). Whether `E244` yields such a function is
  the NEEDS-AUTHOR below.
- **Coverage.** Every `Str`-keyed row of §2's first table is adopted in step
  3 or excluded with a reason, save one exclusion whose only ground was
  ownership: the kernel's signature and declaration lookups, about 1.9%,
  were left on a condition while `CK54`'s memo, also checker-core's, was
  adopted. The row is now owed outright (FIX 18, FIX 21). `:776` was ruled
  over `rd-packed`; this audit applies its standard here only as the
  dispatching session's test, and the design does not claim its reach.
- **Hash order and output.** Claimed and unenforced. Every constructor leaves
  its module today (GAP-28), so any importer could case `ht-node` open and
  walk its kids in hash order. The hold is now gate row H7 with mutant M5
  until `enforcement/N54` (open, `unminted`) makes it construction, the
  same dependency `E317` declares (FIX 1, 17, 19, 20).
- **Phantom feature.** None. The tree holds `E27`, `E259`, FNV-1a in
  `apc.chiral` and the stamp seat, each named out of the delta; no element
  hashes.
- **Shapes.** A, B and C are distinct; the hash-first AVL is refused by
  measurement, which the re-run confirms (0.93x).
- **Citations.** Every `file:line` was opened. Defects are FIXes 3 to 5, 7,
  8 and 11; the pins (`CVCWECSV`, `BAGWELL01`, `SIPHASH`, `JEP180`,
  `REPROSTABLE`, `CROSBY03`, `RUSTCHASH`) resolve to the quoted text.
- **Mint packet.** One element, band `UNASSIGNED` as the arc holds none, no
  unminted `E#` named; the split reason holds.

**FIXes made in place.**

1. §1 property 3: states the hold as no walk exported plus H7 until `N54`.
2. §2 attack position: Shard 6 applies to B's node read; the shard's owed
   row was cited as §5 row 10 (the order row); Shard 11 now exists.
3. §2 method: cited `.planning/LANGUAGE-PROFILE-2026-09.md:14`, an agent-tier
   file; now requirement 7's observation.
4. §2 table: the misc row cited six places for nine names; `cw-lookup`,
   `offs-lookup` and `sv-type` added; `ctor-field-types` at `kernel.chiral:1386`.
5. §2: `LE25`'s table lists five `SEnv` fields; the design read four.
6. §2: the persistence evidence, `surface.chiral:227`, `buf.chiral:41-47`,
   `:67`, `parse.chiral:1538-1542`, `:1575`.
7. §2: `asm-reloc.chiral:68` is blank; the label table's map is at `:79`, `:86`.
8. §2: `prelude.chiral:61` is `*`, now named in the row.
9. §2: the audit's re-run, the mode 7 row and its paragraph.
10. §2 projection: 0.06 s, a margin of 0.08 s, near 5%.
11. §3 item 4: cited `.planning/DETERMINISM-DEBTS.md:34`; now FD-57 §5.
12. Shape A: its margin over B, and a writable table refused.
13. Shape B: "within noise of open addressing" replaced by 1.61x.
14. Shape C: ratios from the re-run.
15. §5 call: the build-once sites are a third with `LE26`'s index; the saving
    re-derived, under 10 ms.
16. §5 row 5: re-pointed to `E244` per `:639`; the instance's form open; its
    cost named and owed.
17. §5 row 7: the export surface alone does not hold it; `N54`, H7, M5; the
    `.planning` citation replaced.
18. §5 row 9: adoption is step 3, where the row read step 2; the census by exclusion; the
    kernel's row owed outright.
19. §5a: row 4 held by H7; rows 7 to 9 answer Shard 6; intro and the
    bug-classes paragraph brought current.
20. §6: catalog and ledger rows carry H7, M5 and `N54`; size and related.
21. Residue: the kernel row, the row text's stale `K4`, `N54`'s consumer,
    Shard 11's re-sync, the probe archived.

**FLAG, NEEDS-AUTHOR (does not block): which keyed function fills the hash
seat.**

*In plain words.* The hashed map takes its hash function as a plug-in value,
so a secret-keyed hash can replace today's plain one later without changing
the map. The plug-in must be an ordinary function from a key to a 64-bit
word that the map can call as often as it likes. Your ruling of 2026-10-03
(`records/author-calls.md:639`, "One permutation and one keyed mode") gives
the stack one keyed construction, the 12-round keyed duplex `E244`. As
designed, a duplex session is used once, starts from a raw key and a
single-use token, and costs a full permutation per call, many times the
lookup it would key. So the duplex does not give such a function by itself,
and the map cannot take a keyed hash until this is settled.

*The question.* When the keyed instance is built, which of these fills the
seat? (a) The keyed duplex, used once per map to derive a hash key from
custody, that key then held in an ordinary reusable function beside the map
(its exposure reopens only the average case, since the bucket bound holds
with the hash public). (b) A second keyed construction sized for short keys,
SipHash's kind (pinned in FD-57), which widens `:639`'s one keyed mode to
two.

*Considered and set aside by the audit.* Putting the key's brand in the
seat's type now would change every compiler environment's type before any
keyed instance exists, against `:773`'s direction to build the seat so the
upgrade drops in.

*What waits on it.* The keyed instance's own design, and which profile
selects it. The map, the seat's type, the plain instances and every step of
this element are independent of the answer.

**Prior art.** FD-57 §5 pins the hash-table precedent (rustc, Rust's
SipHash default, SipHash's authors, JEP 180, SwissTable, Bagwell, the
reproducible-builds sort); `:639` with FD-54 and FD-75 pins the one keyed
mode. Okasaki and Gill's integer maps and the CHAMP trie stay unpinned, as
§2 states, and no shape relies on them. No new query was run.

**Next step.** The orchestrating session runs the mint flip; the
NEEDS-AUTHOR goes to the author with the next batch, and its answer feeds
the keyed instance's design; this file needs no re-audit.

⚑ *2026-11-22: §7 ruled by the author, (a) (`records/author-calls.md:791`): a per-map key derived once from `E244`'s duplex, a reusable keyed hash under it per lookup.*
