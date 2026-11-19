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
  3. no order the hash induces can reach output.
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
- **Attack position:** [[banks/attack-position]] has no shard for a lookup
  keyed by input nobody trusted. Shard 6 is a numeric index into a table and
  its bounds (`docs/banks/attack-position.md:131-134`); Shard 8 carries *"cost
  that grows faster than its input"* as a gate over a whole program
  (`:149`). §5a carries the classes from the research the tree already pins
  (FD-57 §5, `records/findings.md:1609-1611`); the shard itself is owed (§5
  row 10).

### The self-compile today

`bin/chirality-bin` (2,118,008 B) on a regenerated blob of 1,109,105 B, three
runs: 4.308 / 3.971 / 4.021 s wall, 656 to 657 MB peak, output `cmp` equal to
`bin/chirality-bin`. `LE25`'s design read 0.70 s and 330 MiB on an 851,880 B
blob at `97f1683` (`docs/arcs/parts/lowering-and-emit-LE25.md:42-44`).

### Where the time goes: every linear lookup on the hot path

Method. A ptrace sampler written for this run (stop the child every 500 us,
read `rip`, walk the `rbp` chain 64 frames; the emitted prologue is
`push rbp; mov rbp, rsp`), the method of `.planning/LANGUAGE-PROFILE-2026-09.md:14`.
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
| name | `names-mem` (dup check), `kmap-get`, `callee-doms`, `str-index`, `name-in`, `def-ctx`, `cw-lookup`, `offs-lookup`, `sv-type` | `lib/lowering/compile-emit.chiral:177`, `compile-front.chiral:85`, `closconv.chiral:512`, `:537`, `lower.chiral:149`, `lib/surface/data.chiral:64` | 1.48% |
| data declaration, `Str` key | `dctor-index`, `class-or`, `ctor-in`, `ctor-tag`, `ctor-class`, `find-ddata` | `lib/lowering/tal/erase.chiral:51-113` | 8.18% |
| data declaration | `find-decl` (kernel), `find-data`, `l-find-ctor`, `ctor-field-types`, `find-ctor`, `sv-ctor-fields` | `lib/typing/kernel.chiral:425`, `:1376`, `lower.chiral:168`, `:170`, `closconv.chiral:873` | 2.25% |
| register, `I64` key | `cenv-pop`, `cenv-del`, `cenv-set` | `lib/lowering/upper/optimize.chiral:51`, `lib/lowering/mach/emit-core.chiral:24` | 3.00% |
| a whole-term scan per name | `term-refs`, `-l`, `-a` | `lib/lowering/upper/specialize-singleton.chiral:211-224` | 1.72% |
| the E27 map already in use | `m-lookup`, `m-insert-new`, `su-cmp-bytes`, `m-height` | `lib/prelude/map.chiral:86`, `:113`; `lib/prelude/string.chiral:77` | 1.02% |

Totals: name scans 57.19%, data-declaration walks 10.43%, both keyed by a
`Str` compared with `str-eq`: **67.6% of a self-compile's samples, about 2.7 s
of 4.0 s**. Register maps 3.00%. The shapes table is the largest single cost in
the compiler and appears in no row: `SEnv`'s `shapes` field arrived with E39
(`lib/surface/surface.chiral:81-84`) after `LE25`'s census, whose table lists
the other four `SEnv` fields (`docs/arcs/parts/lowering-and-emit-LE25.md:58-59`).
`ctx-find` and `ctx-shape` are de Bruijn contexts whose position is the index
(`surface.chiral:195-205`); they stay lists by their meaning and are counted
here only for completeness.

Two facts about the environments decide which structure fits them:

- **Most are built incrementally and read between inserts.** `SEnv` grows by
  one persistent cons per form (`lib/surface/parse.chiral:507-528`), and each
  form elaborates against the environment of the forms before it. The kernel's
  signature grows the same way. `CK54`'s memo inserts during the walk it
  memoizes (`docs/arcs/parts/checker-core-CK54.md:230-238`).
- **A few are built once and only read.** `SigV`
  (`lib/lowering/upper/closconv-driver.chiral:86-92`), `CEnv`'s prims and fns
  as `LE25` §5 row 3 builds them, the peel's `emap` and `kmap`
  (`lib/lowering/compile-front.chiral:85`, `:133`), prune's `avail` per round,
  and `LE26`'s constructor index.

### What the tree already holds for a hashed map

| what exists | where | rung | reached by |
|---|---|---|---|
| AVL `Map K V` under a supplied total comparator, `m-lookup`, `m-insert` (last write wins), `m-insert-new` (a collision is `none`), `m-fold` ascending | `lib/prelude/map.chiral:19-21`, `:86`, `:99`, `:113`, `:163` | built, `E27` (`docs/elements/ledger.md:170`) | the compiler's blob; `SigV`'s ctors (`closconv.chiral:418`), the label table (`lib/lowering/mach/asm-reloc.chiral:68`) |
| the region-indexed buffer: `Buf s A n` written in place, `Arr A n` frozen, `buf-new`, `buf-from-arr`, `arr-get` one load, `seal-arr` retyping the block's result with no copy | `lib/memory/buf.chiral:34-47`, `:67` | built, `E259` (`docs/elements/ledger.md:512`) | no module of the compiler: the regenerated blob carries no `(end-module "memory/buf")` |
| a pure `->` def may call `seal-arr` | probe 2026-11-18: `(def mk1 (-> I64 (Arr I64 4)) ...)` sealing one `buf-put`, read by `arr-get`, exits 7 | built | this probe |
| FNV-1a, 64-bit, over `Bytes`, `*` wrapping mod 2^64 | `lib/protocol/apc.chiral:126-130` | built | `shrednet/SN16`'s insecure mark (`docs/arcs/shrednet-arc.md:184`), a digest whose algorithm is fixed by the wire form |
| `str-eq` an extern over `nb-beq`; `str-cmp` a byte loop in chirality | `lib/prelude/prelude.chiral:79`, `lib/prelude/string.chiral:77-92` | built | every scan above |
| `mulhu`, `shr`, `band`, `bxor`; no population count | `lib/prelude/prelude.chiral:61`, `:67-74` | built | the probe below |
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
| 7 | persistent 32-way hashed trie: nodes `Arr HT 32`, path-copied by one `seal-arr` per node, a bucket per leaf | **1.56x mode 4**, median of five runs taken under a sibling agent's load (0.64x to 4.40x); mode 6 in the same runs 2.35x (2.05x to 2.76x) | 1,044,000 |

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

**Projection, an estimate.** Scaling the 67.6% by the probe's ratios at 2,088
keys: today about 2.7 s; under `LE25`'s ordered map about 0.14 s; under a
hashed trie about 0.05 s. The hashed map's margin over `LE25` on the
self-compile is about 0.09 s, near 6% of a compile whose scans are already
maps. Each environment's own size moves its ratio, and this is not measured.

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
4. **No iteration face**, so determinism needs no argument (D-2,
   `.planning/DETERMINISM-DEBTS.md:34`; FD-57's determinism paragraph).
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
- **Costs:** the fastest lookup measured, 54 ns. A build is the whole table;
  one insert after the freeze is a rebuild, so it serves only build-once
  environments, about a fifth of the scan samples (closure conversion, peel,
  prune, lowering) plus `LE26`'s index. `SEnv`, the kernel's signature and
  `CK54`'s memo are incremental, so they keep the ordered map and the
  logarithm stays a named limit at the largest consumer.
- **Forbids:** persistent insert. A second structure would be owed for the
  incremental consumers.

### Shape B: a persistent 32-way hashed trie over `E259` frozen arrays

- **Form:** `(data HT (K V) (ht-empty) (ht-leaf (h I64) (b (Map K V))) (ht-node (kids (Arr (HT K V) 32))))`.
  Level `d` reads hash bits `5d` to `5d + 4` (`(band (shr h (* 5 d)) 31)`);
  depth is at most 13, since 64 bits are spent by then, and keys whose whole
  hash agrees share one leaf's bucket. An insert copies the path: one
  `buf-from-arr`, one `buf-put` and one `seal-arr` per node on it. A lookup is
  one hash, at most 13 one-load reads, and one bucket lookup. Bagwell's trie
  (`BAGWELL01:84`) without its population-count compression, which the tree has
  no instruction for (§2).
- **Costs:** about 2.3x faster than the ordered map, measured within noise of
  open addressing in quiet runs and near Patricia under load. Each insert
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
- **Forbids:** nothing; slower than B in the quiet runs (2.35x mode 4 against
  1.56x).

### Refused by measurement: the ordered map keyed by the hash first

Mode 3 runs at mode 2's cost (195 against 197 ns), since the AVL's comparator
call is its step cost and hashing replaces the string compares it skips. It
buys nothing measurable and does not enter the list.

## 5. The call

- **Chosen:** Shape B, the persistent 32-way hashed trie, with the seat below.
  It is the one shape that serves every consumer §2 names with one structure:
  the largest consumer, `SEnv`'s tables at about 40% of the compile, is
  incremental, which rules out A as the whole answer; and a second structure
  kept for a measured 30 ns at the build-once sites, about a fifth of the scan
  samples, would add a second builder rule and a second gate for an estimated
  few milliseconds (`LE25` §5 row 2 reasons the same way about one builder rule
  and one check). B leads C in the quiet runs.
- **`direct`:** no. A SPEC is owed: the trie's generic node type over `Arr`,
  the gate's rows and mutants, and the adoption census are a SPEC's work.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | which structure | RESOLVED: Shape B | §2's probe and consumer census; A fails the incremental consumers, C is slower, the hash-first AVL buys nothing |
| 2 | what the seat is | RESOLVED: `(data KeyHash ((K (type 0))) (key-hash (h (-> K I64)) (cmp (-> K K Ord))))` in a seat module `lib/prelude/hash-seat.chiral`; the map stores its `KeyHash` at `hm-empty` and calls nothing else for hashing or ordering. Its one contract: `h` gives the same word for the same key for the life of one map, and `cmp` is a total order whose `eq` is key equality. No claim on distribution: the bound rests on the bucket (row 4) | the stamp seat's pattern, one contract and a replaceable instance (`docs/arcs/parts/checker-core-CK54.md:215-228`), and the author's direction at `records/author-calls.md:773` (hash tables and encryption-based identities upgraded with crypto later) |
| 3 | the plain instances | RESOLVED: `key-hash-str` = FNV-1a over the key's bytes with `str-cmp`; `key-hash-i64` = the key times the 64-bit golden-ratio constant with `i64-cmp`, so sequential stamps spread over the low bits each level reads | FNV-1a is built and measured at 26 ns (§2). The seat's copy is its own and `lib/protocol/apc.chiral:126-130` stays where it is: the insecure mark's digest is fixed by a wire form (`docs/arcs/shrednet-arc.md:184`), and the seat's instance is replaceable by design, so sharing one def would tie a replaceable hash to a fixed one |
| 4 | how flooding is held | RESOLVED: by construction. A leaf's bucket is an `E27` map under the seat's `cmp`, so keys sharing a whole 64-bit hash cost `O(log k)` compares, and the trie's depth is at most 13 whatever bits they share. No secret is needed for the bound | `SIPHASH:568-570`, `JEP180:35-37`; §5a's table |
| 5 | the keyed instance | DEFERRED to the crypto line the row names: a keyed configuration of `crypto-primitives/K4` (`E206`), which no element holds yet (`docs/arcs/lowering-and-emit-arc.md:694`), with its key from `key-custody`. It is one new `KeyHash` value; the map's type and code stay | `records/author-calls.md:773`; restores the expected bound against an adversary who reads the plain instance, and makes where a key sits unreadable without the key, the navigation `key-custody/KC81` asks for (`docs/arcs/key-custody-arc.md:528`) |
| 6 | a native word-wide instance | DEFERRED: unrostered, §6 residue. It waits on a word load (`FD-56` item (j), `docs/arcs/text-tools-arc.md:587`) and the memopts line, and drops into the seat as one more value | the probe's 26 ns per hash is a byte loop of unknown calls; the seat takes a faster function with no change to the map |
| 7 | iteration | RESOLVED: the module exports no fold, no key list and no size-ordered walk. A consumer needing order keeps its list or an `E27` map | D-2 (`.planning/DETERMINISM-DEBTS.md:34`); FD-57's determinism paragraph: any hash in this compiler serves lookup only (`records/findings.md:1611`); `REPROSTABLE:198`, `SIPHASH:617`. A keyed instance drawn per run then moves no emitted byte |
| 8 | the faces | RESOLVED: `hm-empty`, `hm-lookup`, `hm-insert` (last write wins, `m-insert`'s rule), `hm-insert-new` (a collision answers `none`, `m-insert-new`'s rule), and two structural readers for the gate, `hm-depth` and `hm-bucket-height`. No delete: no consumer §2 names deletes | `LE25` §5 row 4's first-match rule maps onto the two inserts; no consumer §2 names needs a face beyond these |
| 9 | adoption | RESOLVED: in this element, step 2, at every name environment and data-declaration index on the compiler's hot path that holds an `E27` map or a list at the SPEC's census, and at `CK54`'s memo if `E317` has built. Where `LE25`, `LE26` or `E317` has built, the swap changes the key's map type and its constructor and leaves their conversion, threading and winner rules standing. Where one has not built, it builds against this map | the row's own text puts the ordered maps first and this map after them (`docs/arcs/lowering-and-emit-arc.md:694`); `LE25` §5 reason 2 states that a key-type swap leaves its conversion, threading and first-match rule standing (`docs/arcs/parts/lowering-and-emit-LE25.md:197-205`); `CK54` question 5 names this row the seat (`docs/arcs/parts/checker-core-CK54.md:459`) |
| 10 | the order after the call roots | RESOLVED: kept, and the SPEC re-runs the probe after `X19`, `LE52`, `X22` and `X23` land, as a measurement that gates nothing | the author's order (`docs/arcs/lowering-and-emit-arc.md:694`). The ordered map's measured step cost is an unknown comparator call, which `X23`'s known-callee convention and the inliner act on (FD-201 §3), so the margin is expected to move |
| 11 | a secret value as a key | DEFERRED: a named limit, §5a row 5; unrostered, §6 residue | lookup time varies with the key; the compiler's keys are names. A refusal of a secret-typed key would sit with `LE55`'s secret type (`E336`) |
| 12 | the bank for maps and hashing, and the attack-position shard for a keyed lookup | DEFERRED to the orchestrating session: the skill places both outside a design run, and this run writes one file | §2's two bullets |

### 5a. The position sweep: a lookup keyed by input nobody trusted

[[banks/attack-position]] holds no shard for this position (§2). The classes
below come from research the tree pins (FD-57 §5) and the pinned CWE view;
the shard that would list them is owed (row 12).

| class | CWE | today | how Shape B holds it |
|---|---|---|---|
| 1. a key set chosen to collide, the bucket degenerating to a list (`CROSBY03:24`, `SIPHASH:574`) | 407 (`CVCWECSV:352`) | every environment is a list, so every key set costs `O(n)` per lookup already (§2) | construction: a bucket is an `E27` map, `O(log k)` (`JEP180:37`); gate row H4 under a constant hasher |
| 2. keys sharing long hash prefixes, deepening the trie (`BAGWELL01:655` for the unhashed form) | 407 | absent | construction: depth at most 13 by the 64-bit word; gate row H5 |
| 3. memory consumed by inserts | 400 (`CVCWECSV:345`) | the arena never frees (`records/author-calls.md:749`) | a named limit: at most 13 x 33 words per insert, linear in inserts; the program's fuel and peak gates own the rest (`docs/banks/attack-position.md:148-149`) |
| 4. output order drawn from hash order, a build differing per seed | (determinism, D-2) | the ordered map's order is the comparator's | construction: no iteration face (row 7) |
| 5. lookup time revealing a key or its presence | 208 (`CVCWECSV:182`) | the list scan's time varies with position | a named limit: the map is not constant time; keys here are public names (row 11) |
| 6. recovering the hash or its key to aim class 1 | 407 | no hash exists | the bound in row 1 holds with the hash public; the keyed instance (row 5) restores the expected case |

[[bug-classes]] carries *"a flood: a rate or a pool exhausted from outside"*
(`docs/definitions/bug-classes.md:508`), a rate class. Class 1 above, cost
inflated by a chosen input to one structure, has no row there; it is named for
the register.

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
  | E<NN> | **A hashed keyed map with a seat for its hash**: `lib/prelude/hash-seat.chiral` (KeyHash K: a hash and a total order, one contract, the same word for the same key for the life of one map; key-hash-str FNV-1a with str-cmp, key-hash-i64 a golden-ratio multiply with i64-cmp) and `lib/prelude/hmap.chiral` (a persistent 32-way hashed trie over E259 frozen arrays, path-copied by a seal per node, depth at most 13, each leaf an E27 map under the seat's order so a colliding key set costs a logarithm with no secret; hm-empty, hm-lookup, hm-insert, hm-insert-new, hm-depth, hm-bucket-height; no fold, so no hash order reaches output); adopted at the compiler's name environments and data-declaration indexes and CK54's memo | Not built. `lib/prelude/{hash-seat,hmap}.chiral`, the adopting modules of `lib/surface/`, `lib/lowering/`, `lib/typing/` | FD-57 §5 (SipHash, JEP 180, Bagwell's trie, Crosby and Wallach) | `lowering-and-emit/LE53`, the arc's G7 row, `docs/arcs/lowering-and-emit-arc.md:694` | SH |
  ```
- **Ledger row:**
  ```
  | E<NN> | collections | design | A hashed keyed map with a seat for its hash: KeyHash seat, persistent 32-way trie over E259, E27 bucket per leaf, no fold; adopted at the hot name environments and CK54's memo. Check: a native judge `prog/gate-hmap.chiral` built by `judge_build`, front end `tools/test/hmap.sh`, a new phase: H1 agreement with E27 and a list on the compiler's names, H2 the two insert rules, H3 persistence, H4 a constant hasher answers correctly with depth 0 and bucket height within the AVL bound, H5 a hasher sharing the low 60 bits keeps depth at most 13, H6 two instances answer alike; mutants M1 a list bucket (H4), M2 a slot that ignores depth (H1, H5), M3 a split that drops the old leaf (H1), M4 a leaf answering by hash alone (H4); then the adoption under the BUILD RULE, `C1 == C2`, and the suite | `lowering-and-emit/LE53` | SH |
  ```
- **Size:** steps 1 and 2 about 520 lines in four new files:
  `hash-seat.chiral` about 40, `hmap.chiral` about 140 (the probe's monomorphic
  trie was 30 lines; generic types, insert-new, the readers and comments about
  four times that), the judge about 260, the front end about 80; one line in
  `tools/test/run-tests.sh`. Step 3 about 60 lines over the adopting modules:
  record field types (`SEnv`, `SigV`, `CEnv`) and about 30 lookup and builder
  sites, one or two lines each, `LE25` §6's site list plus the shapes table and
  `E317`'s memo. Basis: the probe and `LE25` §6's count.
- **Related:** [[arcs/lowering-and-emit-arc]], `lowering-and-emit/LE25`,
  `lowering-and-emit/LE26`, `checker-core/CK54`, `crypto-primitives/K4`,
  `key-custody/KC81`, [[records/findings]] FD-57, FD-184, FD-201.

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
| the kernel's signature lookups, `assoc-tt` and `find-decl`, 1.9% together | checker-core's code; step 3 adopts there only if checker-core rosters it | a row in [[arcs/checker-core-arc]], which `LE25`'s residue already asked for if material |
| a native word-wide hash instance | §5 row 6 | the memopts line, beside the word load |
| refusing a secret-typed key | §5 row 11, §5a row 5 | `LE55` (`E336`) or `key-custody` |
| a bank for maps and hashing; the attack-position shard for a keyed lookup; the bug-classes register row for class 1 | §2, §5a | the orchestrating session |
| the probe kept: the sampler, the label-dump probe and the five-structure program, now in a session scratch directory | §2's figures rest on them | `records/probes/` if the audit wants them reproducible |
