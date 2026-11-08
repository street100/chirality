---
node: banks/attack-position
layer: bank
tier: depth
related: [banks/INDEX, banks/text, banks/memory, banks/port, bug-classes, records/findings]
status: draft
updated: 2026-11-07
---

# Bank: attack-position

> The monolith this refracts: **the threat model / the secure-coding checklist /
> the CWE list read top to bottom**. Elsewhere one document per project names
> what can go wrong. Here the attacks are read off the *position* a primitive
> takes, before the primitive is designed.

The author, 2026-11-07, on the sized byte builder (`E84`): *"we need to research
classess like this inline. this is a great start for this though we just need to
make a pattern out of pre-pre-research for attack classess when we're working
with primitives in positions similar to printf or being a string or etc"*, and
*"And also expand coverage to the other few important classess"*.

## 1. The concept in chirality

**The one-sentence truth.** A primitive's position, what it builds, formats,
parses, frees, indexes or crosses, decides which attack classes reach it, and
those classes are known before the design starts.

**What attack-position IS.** A list per position of the weakness classes that
have reached primitives in that position, each class cited into the pinned CWE
research view (`CVCWECSV`) and, where one exists, an incident; beside each
class, how this tree holds it and which row owns it. An `element-design` run on
a primitive in a listed position copies the position's list into its design and
answers every class (`.claude/skills/element-design/SKILL.md`, the position
sweep). A position with no list is researched inline, in session, before the
design is dispatched, and its list is added here.

**What it IS NOT.** [[bug-classes]], which is the tree-wide register of classes
and their enforcement state, one row per class. This bank is indexed the other
way, by position, so a design reads the classes that reach its primitive. A
class found here that the register lacks goes to the register. Neither is a
crypto plan: the keyed half of each class is `RE1`'s (`.planning/DISPATCH-QUEUE.md:269`),
and a column here names it.

**How a class is held**, in the order this tree prefers (PRINCIPLES §5, push
invariants into the substrate):

| held by | means |
|---|---|
| construction | no form in the language can express the attack |
| type | the checker refuses the program, a refinement or quantity or region proof |
| gate | a native judge row and a mutant that removes the guard and must redden |
| `RE1` | a keyed check beside the type rule, after crypto |
| limit | named, below the language, with its reason |

---

## 2. The refraction: one shard per position

### Shard 1: the byte builder · **BUILD (`E84`)**

The position `E84` takes (`records/author-calls.md:751`, ruled 2026-11-07):
bytes written into a buffer and sealed into a `Bytes`. Researched inline,
`records/findings.md` FD-159. State at `HEAD` `48001166`, on `E259`'s `Bbuf`
(`lib/memory/buf.chiral`).

| class | CWE (`CVCWECSV`) | incident | today on `Bbuf` | held by, in `E84` |
|---|---|---|---|---|
| size computed by wrapping arithmetic, then allocated | 680 (`:578`), 190 (`:165`), 131 (`:114`) | Rust `str::repeat`, FD-159 §1 | lengths are refinements under 2^59 at the call, and a sum computed before it is unchecked | type: every length is a refinement whose sum is proven under the ceiling; overflow refused (`docs/definitions/bug-classes.md:86`) |
| write or read past either end, off by one | 787 (`:639`), 125 (`:108`), 786 (`:638`), 193 (`:168`) | | held per access by `(refine I64 (>= 0) (< n))` (`buf.chiral:17-18`) | type, kept; the cursor write the kernel fails to prove today (`docs/arcs/parts/memory-discipline-M4.md` §8, G6) is fixed first |
| a length taken from input and trusted | 130 (`:113`), 126 (`:109`) | Heartbleed, FD-159 §2 | `bbuf-used` sets the length at the cursor, so nothing past the writes is sealed | type: the sealed length is the cursor, never a supplied number |
| a byte nobody wrote | 908 (`:681`) | | the fill byte, so a forgotten byte reads as the fill | type: append only, the cursor in the type, sealing only at the declared length, so each byte is written once |
| a value truncated or sign-extended into a byte | 197 (`:172`), 194 (`:169`), 195 (`:170`), 191 (`:166`) | | `bbuf-put` takes an `I64` and masks it to the slot (`buf.chiral:7`), silently | type: the value proven in 0 to 255, then a `Bits 8` width once one is admitted: `crypto-primitives/K66` (`E245`) admits 64 and builds widths so one is added without a restructure, and no element admits 8 or 16 today |
| the handle used after the seal, or sealed twice | 416 (`:360`), 415 (`:359`) | | held: every operation names `(st s)` and the seal consumes the region (`buf.chiral:11-14`) | type, kept |
| the sealed bytes read at another type | 843 (`:678`) | | the seal retypes with no copy (`lib/lowering/upper/seal-erase.chiral`) | type for the retype's one route; `RE1` for a mark of the type a value was made at |
| unbounded growth, quadratic building | 407 (`:352`), 789 (`:641`), 1325 (`:907`) | | the five `bcat` sites are quadratic (`M4` §9.2) | type: one sized fill; the stream form's running sum under a declared ceiling, as `MAX-BODY` reads it |
| a failed allocation | 789 (`:641`) | | the fixed arena traps | type: an error value, no crash ([[arcs/errors-as-values-arc]]) |
| secret bytes left in released memory, or the clear deleted | 226 (`:196`), 244 (`:213`), 14 (`:10`) | Heartbleed read reused heap | the zero contract holds fresh cells (`E255`); a released buffer is not cleared | a limit until `E82` builds, then type: `E82`'s reset clears every byte it frees with no label needed (`rep stosq`, mutant MF0); an eager wipe in a live scope is `crypto-primitives/K68` and `CU4`'s. Corrected by `memory-discipline/M4` §10: `M10` is the fresh-cell zero contract, not the release clear |
| the output's length or a write's timing reveals a secret | 203 (`:177`), 208 (`:182`) | BREACH, FD-159 §3 | no write branches on its value | construction: a write never branches on the byte; the length channel is the caller's, named a limit for the builder and owed to compression's own row |
| a speculated write or read past the check | 1342 (`:922`) | | no barrier under `lib/lowering` | limit until `records/author-calls.md:656` is ruled, then the emit rule it picks |
| a stream's length read twice | 367 (`:322`) | | the stream form reads each chunk once | construction: the total is the sum of chunks held, never re-read |
| a NUL or a multi-byte unit split at a crossing | 170 (`:147`), 158 (`:136`), 135 (`:116`), 176 (`:152`) | | `Bytes` is length-prefixed; no C string crosses | construction inside the tree; the crossing's row where bytes leave as a C string |
| a builder appended into itself while it grows | none pinned (FD-159, not settled) | | no bulk append exists | construction, and it holds with a bulk append too (`memory-discipline/M4` §10) |
| a size pass and a fill that disagree, as emit's `place` and its second walk could | none pinned | | two walks, no check between them | type: the allocation and every write read one `n` (`memory-discipline/M4` §10) |
| a linear handle dropped through a `(_ …)` case arm | 404 (`:349`) | | loads, probe P3k on a stand-in porttype | type, owned by `checker-core/CK32` (the wildcard-arm drop) |
| a failed allocation anywhere else ends the process | 789 (`:641`) | | every allocation past the reserve traps | construction at `seal-bld`; elsewhere `errors-as-values/EV19`; the kernel's out-of-memory killer a limit |
| a site that owes an exact length sealed short at a cursor | none pinned | | no builder exists | gate: a row per exact-length site (`memory-discipline/M4` §10.4 row 19) |
| a length read twice through an effectful term that the types treat as one value | 367 (`:322`), 787 (`:639`) | | live on `E259`'s `bbuf-new`: 4,000 bytes into a 16 B cell (PRB-147) | type: the block binds its own length (`M4` §11); the kernel rule is `checker-core/CK41` |

### Shard 2: the formatter · **CONFORMS (construction)**

The position of `printf`: directives read from a string. CWE 134 (`CVCWECSV:115`).
Held by construction: rendering is the pure `Doc` algebra and no routine reads a
run-time string as directives (`docs/definitions/bug-classes.md`, the format-string
row). The classes a formatter's *output* draws are the next shard's.

### Shard 3: output read by an interpreter downstream · **unswept**

JSON, HTTP headers, shell arguments, logs, paths. CWE 74 (`CVCWECSV:60`),
116 (`:99`), 838 (`:674`), 93 (`:78`), 113 (`:96`), 117 (`:100`), 88 (`:74`),
22 (`:13`). Unswept: the first design that writes bytes for an interpreter
sweeps it, `lib/protocol/json.chiral` and `lib/protocol/http.chiral` being the
present writers.

### Shard 4: the parser and decoder · **unswept**

CWE 20 (`CVCWECSV:12`), 1286 (`:874`), 1288 (`:876`), 180 (`:156`), 502 (`:432`),
674 (`:575`), 409 (`:354`), 776 (`:628`). Unswept.

### Shard 5: the allocator and the free · **swept (`E83`)**

The position `memory-discipline/M3` (`E83`) takes under CI21 (`.planning/DISPATCH-QUEUE.md:629`): a static free and in-place reuse for values of a linear type over the bump arena, a free list per region, no collector and no counts. Researched inline, `records/findings.md` FD-167. Nothing is freed on any compiled path at `HEAD`; the cells below say what the design owes.

| class | CWE (`CVCWECSV`) | incident | held by, in `E83` |
|---|---|---|---|
| a reference used after its release | 416 (`:360`), 825 (`:661`), 672 (`:573`) | | type, once the linear holes close: three probes reuse one linear cell today (`memory-discipline/M3` §9, q1 `CK35`, q2e and q2f `E260`), each a double free under any free, so the build waits on them; a region's value cells are reset by `E82`'s scope, with a mark compare deciding which list a freed cell joins |
| a second release, including one interrupted partway | 415 (`:359`), 1341 (`:921`) | Rust `Vec::from_iter`, FD-167 §1 | type for the second release; construction for the interrupted one: the free is total, never traps or unwinds mid-release |
| a release of what the allocator did not hand out, not at a cell's start, or by the wrong routine | 763 (`:616`), 761 (`:614`), 590 (`:505`), 762 (`:615`) | | construction: the free runs only at a boxed case over a linear type, never on a nullary arm's cell, which is never reused either, a default arm over mixed field counts freeing nothing, and each carrier has one release routine (`M3` §9, §10) |
| allocator metadata overwritten through a write past a cell | 122 (`:105`) | glibc safe-linking and PartitionAlloc's shadow check an in-cell link on pop; jemalloc and musl mallocng keep no link in any cell (FD-172) | **open, design question 6 re-runs** (`M3` §9.5, MD-17). Shape A's intrusive link, unchecked, makes one overrun a write at any address through the next pop, the RWX image's code included; bounds alone rest on the kernel (PRB-147, PRB-148, PRB-149, closed by `E277` to `E279`) and on externs it does not check (PRB-177). The stronger holder is a link kept out of every cell, so an overrun keeps only its own reach; a link checked on pop against the region's bounds and a shadow leaves a forged link to a live cell, and the re-run weighs the two |
| bytes left in a reused cell, or the clear removed | 226 (`:196`), 244 (`:213`), 14 (`:10`) | Heartbleed read reused heap (FD-159) | type and gate: every freed word but the link is zeroed at its free, since the lowering has no secrecy label to read (`M3` §9), the clear a store the optimizer may not drop, with a mutant |
| a reused cell read before it is written | 908 (`:681`) | | as the row above: the zero contract (`E255`) extended to reuse |
| a reused cell read at another type | 843 (`:678`) | | type: held by the licence, a linear type, and reuse only within a field-count class (`M3` §9); `RE1` adds a keyed mark later |
| memory held past its last use | 401 (`:346`) | | type: a linear value must be consumed; everything else by its region's reset (`M2`) |
| growth without a bound, fragmentation | 1325 (`:907`), 770 (`:622`) | | type: size classes bounded; the peak by `enforcement/N30`'s heap grade, `memory-discipline/M13` for a region |
| a size that wraps before the allocation | 680 (`:578`), 190 (`:165`) | Rust `str::repeat` (FD-159) | type: sizes refined under the ceiling |
| the allocator re-entered from inside itself | 1265 (`:853`) | | construction: no callback runs inside an allocation or a free |
| a free list shared between threads | 366 (`:321`) | | limit: one free list per region, a region owned by one thread; sharing is the concurrency arc's |
| a count kept wrong | 911 (`:684`) | | construction: no reference counts (CI21) |
| a freed cell crossing a region mark | none pinned | | construction: a cell below the current mark is left to its region, `E82`'s enter and exit save and restore the list heads, `E82`'s enter empties the heads it saves, and `E82`'s copy neither frees nor pops (`M3` §9, §10) |

### Shard 6: the index into a table · **unswept**

CWE 129 (`CVCWECSV:112`), 839 (`:675`), 1342 (`:922`), and a secret index as an
address, 208 (`:182`).

### Shard 7: the crossing · **unswept**

An extern, a syscall, a port. CWE 843 (`CVCWECSV:678`), 822 (`:658`),
686 (`:584`), 170 (`:147`). Owners named in [[bug-classes]]: `enforcement/N70`
for the extern table.

---

## 3. Cross-cuts

**C1 · the byte builder is text's write half (Shard 1 ↔ [[banks/text]]).** Text
names parts of a payload with total functions; the builder makes the payload.

**C2 · the free is memory's (Shard 5 ↔ [[banks/memory]]).** Disciplines are
profile choices there; the classes a free draws are listed here.

---

## 4. Native → chirality translation

- **"Write a threat model for the project."** → Correction: the classes are
  read per position before a primitive is designed, and each lands in the
  design's own table with its owner.

---

## 5. The honest residue

1. Shards 3 to 7 list classes and sweep none. Each is swept at the first design
   in its position.
2. Shard 1's incidents are existence proofs; how often each class reaches a
   byte builder in practice was not measured (FD-159, not settled).

---

## 6. Relational anchors

- [[bug-classes]]: the register a class found here joins.
- `.claude/skills/element-design/SKILL.md`: the position sweep that reads this bank.
