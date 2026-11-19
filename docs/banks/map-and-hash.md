---
node: banks/map-and-hash
layer: bank
tier: depth
related: [banks/INDEX, banks/attack-position, banks/memory, banks/custody, bug-classes, status-ledger, records/findings, arcs/lowering-and-emit-arc, arcs/checker-core-arc]
status: draft
updated: 2026-11-18
---

# Bank: map-and-hash

> **What a bank is.** The depth tier under the thin relational notes in
> `docs/`. A bank holds the full *refraction* of ONE concept: what it is, the
> shards it decomposes into with their principled homes and honest build-state,
> the cross-cuts where one shard *is* a shard of another concept, and the
> native monoliths it gets mistaken for.
>
> **Why this bank exists.** The monolith is **the hash map**: one `dict` or
> `HashMap` that every lookup reaches for, its hash a library default, its
> iteration order whatever the table holds. Here a keyed lookup is three choices
> made per site: the structure its access pattern needs, a total order on the
> key, and, for a hashed structure only, one hash drawn from a seat whose
> instance can change. `lowering-and-emit/LE53` owed this bank
> (`docs/arcs/parts/lowering-and-emit-LE53.md` §5 row 12, §6 residue). Built
> today: association lists and the ordered map `E27`. No structure in the tree
> hashes; `E340` is specced and unbuilt (`docs/elements/ledger.md:593`).

---

## 1. The concept in chirality

**The one-sentence truth.** A keyed lookup is a structure chosen for its
site's access pattern, a total order on its key, and, where the structure
hashes, one hash value held by the map from its creation; no order a hash
induces reaches output.

| facet | in chirality | the misfire it replaces |
|---|---|---|
| structure | chosen per site: persistent for an environment built incrementally and read between inserts, frozen for a table built once, dense for small integer keys, positional for a de Bruijn context (`LE53` §2, the two facts) | one table type at every site |
| order | every key type supplies a total comparator; `E27` walks it ascending, and `E340`'s buckets use it to bound a flood | the hash order, read back by a fold or a key list |
| hash | a `KeyHash K` value stored once at `hm-empty`; plain instances first, a keyed instance later as one more value (`records/author-calls.md:773`) | a seeded global default, or one algorithm the map's code names |
| flooding | bounded by construction with the hash public: a colliding key set costs a logarithm (`LE53` §5 row 4) | a secret key required for the worst case |
| output | lookup only; every emitted order comes from a comparator (FD-57's determinism paragraph, `records/findings.md:1611`) | a build that differs per seed |

---

## 2. The refraction: the shards, their homes, their build-state

States in every table: **built**, **specced** (a SPEC audited), **designed**
(a design, no SPEC), **open** (a roster row or call with no design), **ruled**
or **unreviewed** for an author call, **none owed** where the site's present
structure is the right one.

### Shard 1: the association list · **BUILT (no element)**

- **Home.** Private scans in each module; the generic seed is
  `lib/prelude/alist.chiral` (`alist-get`, marked superseded by `E27` at
  `:4-6`).
- **Build-state.** Every name environment on the compiler's hot path is a list
  compared by `str-eq` (`lib/prelude/prelude.chiral:79`, an extern over
  `nb-beq`). Sampled share of a self-compile from `LE53` §2 (16,805 samples,
  three runs at `4abb998f`).

| lookup | key | where | share | owner | state |
|---|---|---|---|---|---|
| `shape-find`, the E39 shapes table | `Str` | `lib/surface/surface.chiral:116` | 27.76% | `E340` step 3a | specced |
| `assoc-core`, `SigV`'s tys and defs (read by `sv-type`, `sv-def`) | `Str` | `lib/lowering/upper/closconv.chiral:425` | 9.67% | `E340` step 3b; `defs` keeps its list for `collect` and gains `defm` | specced |
| data-declaration walks: `dctor-index`, `class-or`, `ctor-in`, `ctor-tag`, `ctor-class`, `find-ddata` | `Str` | `lib/lowering/tal/erase.chiral:51-113` | 8.18% | `E340` step 3d, `DIx` (`by-dn`, `by-cn`); `LE26`'s index later replaces `by-cn` | specced |
| `assoc`, `SEnv`'s ctors | `Str` | `lib/surface/surface.chiral:112` | 7.23% | `E340` step 3a | specced |
| `in?`, `SEnv`'s atoms, datas, globals, prims | `Str` | `lib/surface/surface.chiral:110` | 3.74% | `E340` step 3a | specced |
| `emap-get`, `kmap-get`, the peel | `Str` | `lib/lowering/compile-front.chiral:133`, `:85` | 2.30% and part of 1.48% | `E340` step 3c; a global shadows a prim as today | specced |
| `sig-assoc`, `CEnv` and `St` fns | `Str` | `lib/lowering/upper/lower.chiral:164` | 2.21% | `E340` step 3d | specced |
| `find-data` (lowering) | `Str` | `lib/lowering/upper/lower.chiral:168` | part of 2.25% | `E340` step 3d | specced |
| `lits-mem`, prune's `avail` | `Str` | `lib/lowering/compile-back.chiral:98` | 1.19% | `E340` step 3e, `avail-mem`; `lits-mem` stays for `kept` | specced |
| `names-mem`, the duplicate-label check | `Str` | `lib/lowering/compile-emit.chiral:177` | part of 1.48% | `E340` step 3e; the walk's image order untouched | specced |
| `str-index`, the literal index | `Str` | `lib/lowering/upper/lower.chiral:149` | part of 1.48% | `E340` step 3d, `CEnv`'s `litix` beside the ordered `lits` | specced |
| `assoc-tt`, `assoc-t`, the kernel's signature | `Str` | `lib/typing/kernel.chiral:401`, `:404` | 0.76% | `checker-core/CK65`, blocked on `E340` built | open |
| `find-decl`, `find-ctor`, `ctor-field-types` (kernel) | `Str` | `lib/typing/kernel.chiral:425`, `:1376`, `:1386` | part of 2.25%; the kernel's rows about 1.9% | `checker-core/CK65` | open |
| `cenv-pop`, `cenv-del`, `cenv-set`, register constant maps | `I64` | `lib/lowering/upper/optimize.chiral:51`, `lib/lowering/mach/emit-core.chiral:25-43` | 3.00% | `lowering-and-emit/LE67`, built 2026-11-19 as `E362` without `E340` (R1, T1) | built |
| `term-refs`, `-l`, `-a`, a whole-term scan per name, now `sp-refd`'s one walk | name | `lib/lowering/upper/specialize-singleton.chiral:211-226` | 1.72% | `lowering-and-emit/LE67` (`E362`, T1) | built |
| `cw-lookup` over `crossing-wraps`, 44 pairs rebuilt per reference | `Str` | `lib/lowering/tal/crossing-wraps.chiral:22`, `:69-74` | part of 1.48% | `lowering-and-emit/LE29` builds the constant once and adopts `E340`'s map (`docs/arcs/lowering-and-emit-arc.md:306`); blocked on `enforcement/N23` | open |
| `offs-lookup`, five lookups per compile | `Str` | `lib/lowering/compile-emit.chiral:155-158` | part of 1.48% | none owed: reading `assemble`'s label table would change `AsmR` and three readers (`E340` SPEC §2) | none owed |
| `name-in`, one type's constructors or one component | `Str` | `lib/surface/data.chiral:63-68` | part of 1.48% | none owed: each list is local and short | none owed |
| `l-find-ctor`, `sv-ctor-fields`, `ctor-in` after the type is found | `Str` | `lower.chiral:170`, `closconv.chiral:873`, `erase.chiral:107` | part of 2.25% and 8.18% | none owed: a scan of one type's own list, its cost the outer walk the maps remove | none owed |
| `ctx-find`, `ctx-shape`, de Bruijn contexts | index | `lib/surface/surface.chiral:195-205` | 0.85% with `resolve`, `head-shape` | none owed: the position is the index | none owed |
| `lookup-mod`, the module table | `Str` | `lib/module/resolve.chiral:156` | below the sampler's rows | no row names it | built, unmeasured |
| `label-find`, the effect labels | `Str` | `lib/typing/effect-row.chiral:33` | below the sampler's rows | no row names it | built, unmeasured |
| `find-target`, `find-profile`, `find-sheet`, `find-arm` (kernel) | `Str` | `lib/typing/kernel.chiral:269`, `:272`, `:286`, `:759` | below the sampler's rows | no row names them | built, unmeasured |
| `alist-get` keymaps, scriba | `KeySeq` | `prog/scriba/keymap.chiral:91` | a program outside the compiler | no row names it | built |

### Shard 2: the ordered map · **BUILT (`E27`)**

- **Home.** `lib/prelude/map.chiral`: AVL `Map K V` under a supplied total
  comparator (`:19-21`); `m-lookup` (`:86`), `m-insert` last write wins
  (`:99`), `m-insert-new` a collision answering `none` (`:113`), `m-fold`
  ascending (`:163`). `lib/prelude/set.chiral` spells `Set K` as `Map K Unit`.
- **Build-state.** Built (`docs/elements/ledger.md:170`); its ascending fold is
  the canonical registry order D-2 pins (`map.chiral:1-6`).

| consumer | key | where | owner after `E340` | state |
|---|---|---|---|---|
| `SigV`'s ctors | `Str` | `closconv.chiral:418`, eight signatures, read at `:1484`, `:1517` | `E340` step 3b moves it to the trie | built on `E27`; move specced |
| the label table, `offs->tree` and `resolve-label` | `Str` | `lib/lowering/mach/asm-reloc.chiral:72-88`, seeded at `:173` | `E340` step 3e | built on `E27`; move specced |
| `image-arities`, return arity per function | `Str` | `lib/lowering/tal/ret-arity.chiral:43-48` | `E340`'s census names none | built |
| `dedup-str`, the program's literals | `Str` | `lib/lowering/compile-back.chiral:124-131` | `E340`'s census names none | built |
| `CK54`'s comparison memo, keyed by relation and two stamps under `stamp-cmp` | stamps | `docs/arcs/parts/checker-core-CK54.md:459` (question 5) | `E340` step 3f once `E317` builds, as `HMap I64` under `key-hash-i64` | designed (`E317`, waits on `enforcement/N54`) |
| `LE25`'s ordered maps at every scan in Shard 1 | `Str` | `docs/arcs/lowering-and-emit-arc.md:302` | `E340` step 3 takes every `LE25` site, leaving its delta empty; a `revisit` of `LE25` is owed against the shapes table (27.76%) and `E259` | designed |
| `LE26`'s constructor index by `dn` | `Str` | `docs/arcs/lowering-and-emit-arc.md:303` | builds on the trie and replaces `DIx.by-cn` (`E340` SPEC §5); blocked on `E294` | open |

### Shard 3: the hash seat · **SPECCED (`E340` step 1)**

- **Home.** `lib/prelude/hash-seat.chiral`, new:
  `(data KeyHash ((K (type 0))) (key-hash (h (-> K I64)) (cmp (-> K K Ord))))`.
  One contract: `h` gives the same word for the same key for the life of one
  map, and `cmp` is a total order whose `eq` is key equality; no claim on
  distribution (`LE53` §5 row 2). Each face takes the seat apart by `case`, and
  every instance names top-level defs for both fields (`E340` SPEC §2, two
  refusals found by the prototype).

| instance or source | form | state | owner | ground |
|---|---|---|---|---|
| `key-hash-str` | FNV-1a 64 over the key's bytes (`kh-fnv-str`) with `str-cmp` | specced | `E340` step 1 | `LE53` §5 row 3 |
| `key-hash-i64` | the key times the 64-bit golden-ratio constant (`kh-golden`) with `i64-cmp`, so sequential stamps spread over the low bits | specced | `E340` step 1 | `LE53` §5 row 3 |
| the gate's degenerate hashers, `gh-const-h` and `gh-low60-h` | a constant; a hash fixing the low 60 bits | specced | `E340` step 2 | the falsifiers for rows H4, H5 |
| the keyed instance | which keyed function fills the seat: (a) a per-map key derived once from `E244`'s duplex, a reusable keyed hash under it; (b) a second short-key keyed hash of SipHash's kind | unreviewed | `records/author-calls.md:791`; then the instance's own design | `:773` (ruled 2026-11-18) directs the upgrade; `:639` (ruled 2026-10-03) gives the stack one keyed mode, the 12-round duplex `E244` (audited SPEC, ledger `design`) |
| a native word-wide instance | a hash reading a word per step | open, unrostered | the memopts line, beside the word load (FD-56 item (j)) | `LE53` §5 row 6; the probe's 26 ns is a byte loop of unknown calls |
| `fnv1a`, the insecure mark's digest | FNV-1a 64 over `Bytes` | built | `shrednet/SN16` | `lib/protocol/apc.chiral:126-130`; fixed by a wire form, so the seat keeps its own copy under the `kh-` stem (`E340` SPEC §2) |

### Shard 4: the hashed trie · **SPECCED (`E340` steps 1 and 2)**

- **Home.** `lib/prelude/hmap.chiral`, new: `HT K V` with arms `ht-empty`,
  `ht-leaf (h, bucket)`, `ht-node (Arr (HT K V) 32)`, inside
  `HMap K V = hmap (KeyHash K) (HT K V)`. Level `d` reads bits `5d` to `5d+4`;
  depth at most 13; each leaf's bucket an `E27` map under the seat's `cmp`; an
  insert path-copies by one `seal-arr` per node over `E259`
  (`lib/memory/buf.chiral:37`, `:41-47`, `:67`, built,
  `docs/elements/ledger.md:512`). The compiler becomes `E259`'s first consumer.
- **Faces.** `hm-empty`, `hm-lookup`, `hm-insert` (`m-insert`'s rule),
  `hm-insert-new` (`m-insert-new`'s rule), `hm-of-pairs` (the first pair for a
  key wins), and the structural readers `hm-depth`, `hm-bucket-height`. No
  fold, no key list, no size, no delete.

| property | how held | gate row | mutant | state |
|---|---|---|---|---|
| agrees with `E27` and a list on the compiler's names | construction | H1 | M2, M3 | specced |
| the two insert rules | construction | H2 | M6 | specced |
| an older map answers unchanged after inserts into its successor | construction: `Arr` has no in-place write | H3 | none writable | specced |
| a colliding key set costs a logarithm | construction: the bucket is an `E27` map | H4 (constant hasher, bucket height within the AVL bound, 15 at 2,088) | M1, M4 | specced |
| depth bounded whatever bits keys share | construction: 64 bits spent by level 13; a guard on the split, dead for distinct hashes | H5 (low-60 hasher, depth at most 13) | M2 | specced |
| two instances answer alike | construction: the map calls only the seat | H6 | M4 | specced |
| the slot read stays inside the node | type: `hm-slot` returns `(refine I64 (>= 0) (< 32))`, discharged by `E275`'s rule for `band` (`E340` SPEC §2 Q3) | load | none | specced |
| no hash order reaches output | export surface, and no case on `HT` outside its module | H7 (a census over `lib/`, `prog/`, `tools/test/`) until `enforcement/N54` refuses it at load | M5 | specced; `N54` open, unminted |

The gate is Phase 137, `prog/gate-hmap.chiral` with front end
`tools/test/hmap.sh` (`E340` SPEC §3 step 2, §4). The build waits on the
author's order: `X19`, `LE52`, `X22` and `X23` built first
(`docs/arcs/lowering-and-emit-arc.md:694`; `E340` SPEC step 0).

### Shard 5: keyed lookups under a secret · **OPEN**

| lookup | what is keyed | state | owner | ground |
|---|---|---|---|---|
| the hash seat's keyed instance | the hash of each key, so a key's slot is unreadable without the key | unreviewed | `records/author-calls.md:791` | Shard 3 |
| the stamp under a key | the checker's stamp counter replaced by a keyed permutation, distinctness its one contract | ruled direction; no row | `records/author-calls.md:773`; `E317`'s seat (`docs/arcs/parts/checker-core-CK54.md:215-228`) | `:773`, *"hash tables and encryption based identities"* |
| the navigation under a key | where each sealed compartment sits, derived by a keyed permutation so a dump shows no structure | open, unminted | `key-custody/KC81` (`docs/arcs/key-custody-arc.md:528`) | `LE53` §5 row 5 names the keyed hash as this navigation's kind |
| the big key | a large secret storage region read at positions a seed's selector routes, the reads and the seed hashed together into the next seed: an indexed read whose index is the secret | open, unminted | `key-custody/KC96` (`docs/arcs/key-custody-arc.md:693`); the randomness primitive is `crypto-primitives/K18` | the author's directions of 2026-11-18 in the row; its cost, probe count times random-read latency plus the hash, is unmeasured |
| a secret value as a map key | refusal of a secret-typed key at the map | open, unrostered | `LE55`'s secret label (`E336`) or `key-custody` | `LE53` §5 row 11, §5a row 5 |

### Shard 6: the measured costs · **MEASURED (no element)**

Per lookup over the 2,088 names the compiler blob defines (mean 9.7 bytes).

| structure | design, quiet VM (`LE53` §2) | audit re-run, ten times the lookups (`LE53` §2, §7) | SPEC prototype, five passes (`E340` SPEC §2 Q4, recomputed in §6) |
|---|---|---|---|
| list scan under `str-eq` (today) | 3.98 us | 6.06 us | |
| `E27` under `str-cmp` | 197 ns | 299 ns | 451 ns |
| `E27` keyed by hash first, refused | 195 ns | 344 ns | |
| open addressing over `E259`, frozen | 54 ns | 109 ns | 129 ns |
| FNV-1a alone | 26 ns | 48 ns | 66 ns |
| Patricia trie on the hash word | 140 ns | 250 ns | |
| 32-way trie, monomorphic, list bucket | 1.56x open addressing | 169 ns, 1.61x open addressing | 173 ns |
| 32-way trie, generic, seat and `E27` bucket (`E340`) | | | 229 ns; 1.31x the monomorphic trie; `E27` over it 1.76x |

| reading | figure | source |
|---|---|---|
| a self-compile today | 4.0 s wall, 656 MB peak, at `4abb998f` | `LE53` §2 |
| share of it in `Str`-keyed scans | 67.6% (names 57.19%, data declarations 10.43%), about 2.7 s | `LE53` §2 |
| projected under `LE25`'s ordered maps | about 0.14 s | `LE53` §2, an estimate |
| projected under the hashed trie | about 0.06 s at the design's ratios | `LE53` §2, an estimate |
| projected after `E340`'s adoption | about 64% of samples reach the trie; about 1.3 to 1.6 s at Q1's speed | `E340` SPEC step 3, an estimate |
| list over `E27`, `E27` over open addressing | 19.7x, 3.2x | `LE53` §2 audit re-run |
| memory per insert | at most 13 x 33 words, linear in inserts; the arena never frees (`records/author-calls.md:749`) | `LE53` §5a row 3 |
| a keyed instance per lookup | one Keccak-p[1600, 12] call against a 26 ns plain hash | unmeasured; the keyed instance's to measure (`LE53` §5 row 5) |

### The attack-position sweep

[[banks/attack-position]] Shard 11 carries the position, a lookup keyed by
input nobody trusted (`docs/banks/attack-position.md:306-319`); Shard 6
carries the node read. Summary, one cell per class:

| class | CWE | held by | where |
|---|---|---|---|
| a key set chosen to collide (hash flooding) | 407 | construction, the `E27` bucket | H4; `docs/definitions/bug-classes.md:634` |
| keys sharing long hash prefixes | 407 | construction, depth at most 13 | H5 |
| memory consumed by inserts | 400 | limit, linear in inserts | fuel and peak gates, attack-position Shard 8 |
| output order from hash order | determinism D-2 | no iteration face, H7 until `enforcement/N54` | H7, M5 |
| lookup time revealing a key | 208 | limit: keys are public names | Shard 5, the secret-key row |
| recovering the hash to aim a flood | 407 | construction: the bound holds with the hash public | the keyed instance restores the expected case, `:791` |
| a node read outside the node | 129, 839 | type, `hm-slot`'s refinement | load |
| the slot's shift wrapping | 190, 680 | construction, the shift count at most 60 | H5 |
| the slot sequence as an address | 208, 1342 | limit, priced by the hash-public row | Shard 5 |
| a flood as a rate from outside | 799, 410 | open: a budget per peer in the session's type | `docs/definitions/bug-classes.md:508`, unrostered |

---

## 3. Cross-cuts: where a shard of "map-and-hash" IS a shard of another concept

| cross-cut | this bank | the other home |
|---|---|---|
| C1 · the seat pattern | Shard 3, `KeyHash` | `E317`'s stamp seat: one contract, a replaceable instance, constructors kept by `enforcement/N54` (`docs/arcs/parts/checker-core-CK54.md:215-228`) |
| C2 · persistence | Shard 4 path-copies frozen arrays | [[banks/memory]]: `E259`'s region buffer and its free seal; the never-freeing arena (`records/author-calls.md:749`) |
| C3 · the keyed instance | Shard 3, Shard 5 | [[banks/custody]]: the key from `key-custody`, the navigation of `KC81`, the big key of `KC96`; the one keyed mode `E244` |
| C4 · determinism | no fold, H7 | the fixpoint's canonical order, `E27`'s ascending fold (`lib/prelude/map.chiral:1-6`), FD-57 (`records/findings.md:1611`) |
| C5 · constructor privacy | H7 holds `HT`'s arms | `enforcement/N54`, GAP-28 (`docs/arcs/enforcement-arc.md:608`), shared with `E317` |
| C6 · the attack position | §2 sweep | [[banks/attack-position]] Shards 6 and 11; [[bug-classes]] `:508`, `:634` |
| C7 · the price of an unknown call | the seat's two calls per lookup, Q4's 1.31x | `emitted-speed/X23` (FD-201 §3, `records/findings.md:5942`) |

---

## 4. Native → chirality translation (the misfire → the correction)

| the misfire | the correction |
|---|---|
| "Use a hash map." | Pick the structure from the site's access pattern: incremental environments need persistence (`LE53` §2), dense `I64` keys may want an array (`LE67`), a de Bruijn context is positional. |
| "Seed the hash randomly against HashDoS." | The bucket bounds the flood with the hash public (`SIPHASH:568-570`, `JEP180:35-37`); a keyed instance is one more seat value, `:791`. |
| "Iterate the map to emit." | `E340` exports no walk, so no hash order reaches output; a consumer needing order keeps its list or an `E27` map (`LE53` §5 row 7). |
| "Hash first, then compare strings, to speed up the ordered map." | Refused by measurement: 195 against 197 ns (`LE53` §4). |
| "Share the existing FNV-1a." | The insecure mark's digest is fixed by a wire form; the seat's copy is replaceable (`LE53` §5 row 3). |

---

## 5. What's genuinely new / unbuilt: the honest residue

| gap | owner | state |
|---|---|---|
| the seat, the trie, the gate, the adoption | `E340` (`lowering-and-emit/LE53`) | specced; build waits on `X19`, `LE52`, `X22`, `X23` |
| the keyed instance | `records/author-calls.md:791`, then its design on `crypto-primitives/K19` (`E244`) or a second construction | unreviewed |
| the kernel's lookups | `checker-core/CK65` | open, blocked on `E340` |
| register maps, `term-refs` | `lowering-and-emit/LE67` | built 2026-11-19 as `E362`, R1 and T1, no `E340` |
| `crossing-wraps` built once and keyed | `lowering-and-emit/LE29` | open, blocked on `enforcement/N23` |
| constructor index by `dn` | `lowering-and-emit/LE26` | open, blocked on `E294` |
| the comparison memo on the trie | `E317` (`checker-core/CK54`), `E340` step 3f | designed, waits on `enforcement/N54` |
| constructors kept to `hmap.chiral` | `enforcement/N54` | open, unminted |
| `LE25`'s census re-read against the shapes table and `E259` | a `revisit` of `LE25` | owed |
| a native word-wide hash | the memopts line | open, unrostered |
| refusal of a secret-typed key | `LE55` (`E336`) or `key-custody` | open, unrostered |
| a flood as a rate from outside | `docs/definitions/bug-classes.md:508`, suggested `native-protocol` | unrostered |
| Rust's `BuildHasher` parameter | owed research (`E340` SPEC §2 *Prior art*) | owed, relied on by no step |
| list lookups off the hot path (`lookup-mod`, `label-find`, the kernel's `find-*`) | no row | unmeasured |

---

## 6. Relational anchors: thin notes that should link INTO this bank

- [[arcs/lowering-and-emit-arc]]: `LE25`, `LE26`, `LE29`, `LE53`, `LE67`.
- [[arcs/checker-core-arc]]: `CK54`, `CK65`.
- [[banks/attack-position]]: Shard 11, for the map's build-state and owners.
- [[bug-classes]]: the hash-flooding row (`:634`).
- [[status-ledger]]: `E27`, `E259`, `E340`.
