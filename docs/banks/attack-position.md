---
node: banks/attack-position
layer: bank
tier: depth
related: [banks/INDEX, banks/text, banks/memory, banks/port, bug-classes, records/findings]
status: draft
updated: 2026-11-19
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

### Shard 3: output read by an interpreter downstream · **swept for the terminal (2026-11-08), table at "Shard 3, the terminal" after Shard 8; swept for the gate log (2026-11-19), table at "Shard 3, the gate log" at the end**

JSON, HTTP headers, shell arguments, logs, paths. CWE 74 (`CVCWECSV:60`),
116 (`:99`), 838 (`:674`), 93 (`:78`), 113 (`:96`), 117 (`:100`), 88 (`:74`),
22 (`:13`). Unswept: the first design that writes bytes for an interpreter
sweeps it, `lib/protocol/json.chiral` and `lib/protocol/http.chiral` being the
present writers.

### Shard 4: the parser and decoder · **swept for `dec-parcel` (2026-11-19), table at "Shard 4, the parcel decoder" at the end**

CWE 20 (`CVCWECSV:12`), 1286 (`:874`), 1288 (`:876`), 180 (`:156`), 502 (`:432`),
674 (`:575`), 409 (`:354`), 776 (`:628`). Unswept.

### Shard 5: the allocator and the free · **swept (`E83`)**

The position `memory-discipline/M3` (`E83`) takes under CI21 (`.planning/DISPATCH-QUEUE.md:629`): a static free and in-place reuse for values of a linear type over the bump arena, a free list per region, no collector and no counts. Researched inline, `records/findings.md` FD-167. Nothing is freed on any compiled path at `HEAD`; the cells below say what the design owes.

| class | CWE (`CVCWECSV`) | incident | held by, in `E83` |
|---|---|---|---|
| a reference used after its release | 416 (`:360`), 825 (`:661`), 672 (`:573`) | | type, once the linear holes close: three probes reuse one linear cell today (`memory-discipline/M3` §9, q1 `CK35`, q2e and q2f `E260`), each a double free under any free, so the build waits on them; a region's value cells are reset by `E82`'s scope, with a mark compare deciding which list a freed cell joins |
| a second release, including one interrupted partway | 415 (`:359`), 1341 (`:921`) | Rust `Vec::from_iter`, FD-167 §1 | type for the second release; construction for the interrupted one: the free is total, never traps or unwinds mid-release |
| a release of what the allocator did not hand out, not at a cell's start, or by the wrong routine | 763 (`:616`), 761 (`:614`), 590 (`:505`), 762 (`:615`) | hardened_malloc tracks every slot in an out-of-line bitmap and detects any invalid free deterministically, a sized free's size included (FD-178's pin, `FMHMREADME:373-374`, `:420-424`) | construction: the free runs only at a boxed case over a linear type, never on a nullary arm's cell, which is never reused either, a default arm over mixed field counts freeing nothing, and each carrier has one release routine (`M3` §9, §10). The free and the reuse admit a base only on the allocation mark its side-store slot holds for that exact base, data type and field count (`M3` §13, PRB-186): written at every allocation of a reclaimed linear cell, the hand-TAL port records and `E82`'s rebuilt survivors included, consumed at the free, and cleared over a reset's span. An interior address, a byte, nullary or left cell, a cell of another type or class, a second free and an address outside the arena each exit 3 before a word is written. A forged base at another live cell of the same type and field count is admitted, and its owner's later free exits 3 unless a pop of that type and class re-marks it first |
| allocator metadata overwritten through a write past a cell | 122 (`:105`) | glibc safe-linking and PartitionAlloc's shadow check an in-cell link on pop; jemalloc and musl mallocng keep no link in any cell (FD-172); hardened_malloc reaches wholly out-of-line state from the address by arithmetic behind guards (FD-178) | construction: no cell holds allocator state (`M3` §11, question 6 re-run on MD-17). Every free-list link and every allocation mark sits in a side store, its own reservation with a guard page at each end, one word per 16-byte granule indexed by the cell's address, its span committed before `arena-grow` returns. An overrun into a freed cell is overwritten whole at the next pop. An overrun that rewrites a live cell's linear pointer reaches the free, which admits only a base inside `[heapbase, heapptr)` whose slot holds that base's own mark, so the forged free exits 3 with nothing written; the pop admits only a slot holding a link or 0, so a mark is never taken for a link (`M3` §13, PRB-186). The residual is a pointer rewritten to another live cell of the same type and field count. The overrun itself is the kernel's (PRB-147, PRB-148, PRB-149, closed by `E277` to `E279`) and the externs' (PRB-177). A link checked on pop was weighed and left: a controlled overrun forges a link to any live cell of the region |
| bytes left in a reused cell, or the clear removed | 226 (`:196`), 244 (`:213`), 14 (`:10`) | Heartbleed read reused heap (FD-159) | type and gate: every freed word is zeroed at its free (⚑ 2026-11-08, `M3` §11: no word holds a link under Shape F), since the lowering has no secrecy label to read (`M3` §9), the clear a store the optimizer may not drop, with a mutant. ⚑ 2026-11-18, `E336`'s design (`lowering-and-emit/LE55` §5e): a released heap secret stays this row's and `key-custody/KC89`'s window; the same class in a secret's registers and flags is Shard 9's |
| a reused cell read before it is written | 908 (`:681`) | | as the row above: the zero contract (`E255`) extended to reuse |
| a reused cell read at another type | 843 (`:678`) | | type: held by the licence, a linear type, and reuse only within a field-count class (`M3` §9); `RE1` adds a keyed mark later |
| memory held past its last use | 401 (`:346`) | | type: a linear value must be consumed; everything else by its region's reset (`M2`) |
| growth without a bound, fragmentation | 1325 (`:907`), 770 (`:622`) | | type: size classes bounded; the peak by `enforcement/N30`'s heap grade, `memory-discipline/M13` for a region |
| a size that wraps before the allocation | 680 (`:578`), 190 (`:165`) | Rust `str::repeat` (FD-159) | type: sizes refined under the ceiling |
| the allocator re-entered from inside itself | 1265 (`:853`) | | construction: no callback runs inside an allocation or a free |
| a free list shared between threads | 366 (`:321`) | | limit: one free list per region, a region owned by one thread; sharing is the concurrency arc's |
| a count kept wrong | 911 (`:684`) | | construction: no reference counts (CI21) |
| a freed cell crossing a region mark | none pinned | | construction: a cell below the current mark is left to its region, `E82`'s enter and exit save and restore the list heads, `E82`'s enter empties the heads it saves, and `E82`'s copy neither frees nor pops (`M3` §9, §10) |

### Shard 6: the index into a table · **swept by `E267`'s SPEC audit and `text-tools/P6`'s design (2026-11-08), each class answered in those artifacts**

CWE 129 (`CVCWECSV:112`), 839 (`:675`), 1342 (`:922`), and a secret index as an
address, 208 (`:182`); an offset plus a length that wraps before the bounds comparison, 190 (`:165`), 680 (`:578`), found by `E267`'s sweep (PRB-180, PRB-181).

### Shard 7: the crossing · **swept (2026-11-08), table at "Shard 7, the crossing" after Shard 8**

An extern, a syscall, a port. CWE 843 (`CVCWECSV:678`), 822 (`:658`),
686 (`:584`), 170 (`:147`). Owners named in [[bug-classes]]: `enforcement/N70`
for the extern table.

### Shard 8: a program nobody trusted, run against gates · **swept (2026-11-08); held stage by stage by `E359` (`unknown-program/UP25`'s design, 2026-11-19, specced, not built), the act of admitting at "Shard 8, the act of admitting" at the end**

The position the author's ruling at `records/author-calls.md:758` opens: code whose source is not trusted (a plugin, model-written code, a peer's program) run under fuel (`enforcement/N74`) and an empty or named effect row, and asked everything one would want to know about a program one did not write (`enforcement/N75`, *"gates that test arbitrary programs for all the things you would want to know about a program you dont know about but can run against gates"*). Researched inline, `records/findings.md` FD-175. Two classes fall out of the port boundary and are not this shard's: code that skipped its producer's type system fails the receiver's checker, and bytes ill-typed at the port fail its verify ([[category-bridge]] `:40-43`, `:66-70`; Necula's proof-carrying code, FD-175 §1). What remains is a program that is well typed and still hostile, or whose cost or behaviour no static check reaches. `E359` admits such a program and holds every row below the same way at the stage level (`docs/arcs/parts/unknown-program-UP25.md` §5a, §5h, its first table names each row's holder): stage 1 executes nothing, a class's verdict guards the move to stage 3, a failing verdict refuses the program, and every run sits inside the floor of §5c. On the canonical profile stage 2 runs the battery alone (`records/author-calls.md:797`); a profile may admit use runs earlier only under an early-use grant, at "Shard 8, the act of admitting".

| class | family | precedent (FD-175) | held by |
|---|---|---|---|
| a run that never halts, or exhausts the host | A resources | Wasmtime fuel interrupts at the same point for the same budget; EVM gas, whose per-instruction price diverges from real cost, contracts 100x slower on average generated against it (Broken Metre) | `N74`'s fuel, priced from the cost grade's own units (`N30`, `E38`), so the meter and the grade cannot diverge the way gas did |
| cost that grows faster than its input | A resources | SlowFuzz: resource-guided search finds 41x on insertion sort, 300x on bzip2 | gate: fuzzing guided by steps and peak, and the same program run at several input sizes with the growth fitted |
| an effect or system call outside the declared row, attempted even when denied | B authority | Wasm modules declare their imports at load | type for the call; gate for the attempt: each denied attempt logged as a verdict |
| a probe for ambient authority: environment, files, network, clock | B authority | | gate: the run's environment is empty, and each read of an absent source is a verdict |
| a handle leaked, or closed twice | B authority | | type where handles are linear (`checker-core/CK31`, `E260`); gate at exit for the rest |
| outputs that vary with a secret input | C flow | secure multi-execution (Devriese and Piessens) runs once per level; hypertesting compares pairs of runs (ICSE 2024); QuickCheck finds noninterference counterexamples | gate: the program run on pairs of inputs that differ only in the secret, public outputs compared |
| run time that varies with a secret | C flow | dudect: fixed against random classes, Welch's t, \|t\| over about 4.5 to 5 a leak; a pass does not prove constant time | gate: dudect's test over steps and wall time; a pass is recorded as evidence only |
| an access pattern or allocation size keyed on a secret | C flow | | gate: the address and size trace compared across the pair runs above |
| a covert output: exit code, allocation size, timing | C flow | | gate: every observable the run has, compared across the pair runs |
| a different answer on a second run or another host | D behaviour | Wasmtime: fuel alone does not make a program deterministic; NaN payloads and host functions leak | gate: repeated runs and varied environments compared; the evaluator canonicalizes NaN |
| an output that does not parse at its declared type | D behaviour | | the port's verify ([[category-bridge]] `:40`) |
| a crash, trap or wrong answer at an edge input | D behaviour | coverage-guided fuzzing | gate: fuzzing under fuel, each trap a verdict |
| a declared property that does not hold | D behaviour | QuickCheck | gate: the property tested over generated inputs |
| a construct that triggers an open soundness hole | E malicious use | every open soundness PRB carries its repro (PRB-146 to 149, PRB-177) | gate: one detector per open soundness hole, matching its trigger's shape, retired when the hole's element builds |
| a checker bomb: a type that doubles under normalization, a deep unfold | E malicious use | `E289`'s rows S0 to S2 hit 1024 MB in the refusal's quote | `N74` applied to checking itself; `v-fuel` (`lib/typing/kernel-core.chiral:18-43`) is a reserved constructor outside the compiler's closure, unbuilt; `CK54`'s memo for the sharing shape |
| an output bomb: a small output that expands downstream | E malicious use | bzip2's 300x (SlowFuzz) | gate: output size against declared bound, and a consumer's expansion ratio |
| an escape: an unsafe extern, a computed jump, a write to code | E malicious use | Java's complex verifier led to sandbox escapes (Wasm memory-safety verifier paper) | type for externs (`enforcement/N70`); limit today: the image is one read-write-execute segment (MD-17), so a write to code is not refused by the hardware |
| source written to read differently than it compiles | E malicious use | Trojan Source, CVE-2021-42574 (bidi controls), CVE-2021-42694 (homoglyphs) | the reader refuses them (PRB-102) |
| a dormant trigger keyed on date, input or environment | E malicious use | | gate: runs under varied clock, inputs and environment compared |
| behaviour that changes when it detects observation | E malicious use | split personality: Balzarotti et al. record on a reference host and replay in the analysis host, flagging divergence (NDSS 2010) | gate: the instrumented run and an uninstrumented run compared by replay |
| a speculative-execution gadget: a bounds check, then a load the check should guard | F physical | oo7 (static, all fifteen v1 litmus patterns), SpecFuzz (forced mispredictions), Teapot; pattern scanners are imprecise (Kasper) | gate over the emitted code, static and by forced misprediction |
| a cache probe loop (flush, then time) | F physical | Flush+Flush evades counter-based detection | gate: the flush instruction's use in emitted code, which chirality's lowering never needs |
| access patterns that hammer adjacent memory rows | F physical | MASCAT finds rowhammer attributes statically; the clflush pattern is x86's alone | as the row above |
| a wrong result under an injected bit flip or skipped instruction | F physical | software glitch simulators skip 1 to 10 instructions and flip registers; a countermeasure for one fault model can weaken another (FD-175 §6) | gate: a fault-injection run over the emitted code, several fault models at once |
| a result that differs across platforms (floating point, overflow) | F physical | Wasmtime's relaxed SIMD and NaN | the evaluator fixes the semantics; gate: two targets compared |
| a well-typed lie about the outside world | residue | | agreement across independent sources ([[category-bridge]] `:70`), never a check |

### Shard 3, the terminal: text a program prints that a terminal reads · **swept (2026-11-08)**

The first design to write for this interpreter is `checker-core/CK53`: a refusal message carries names and literals from the source, and the terminal reading it interprets control bytes (PRB-182 measured `load: unknown name zz\033[2Jzz` clearing the screen). Researched inline, `records/findings.md` FD-182. The JSON, HTTP, shell and path writers named above stay unswept, each swept by the first design that writes for it.

| class | CWE | incident (FD-182) | held by |
|---|---|---|---|
| a control sequence in printed text that the terminal executes (clear, move, recolour) | 150 | a RubyGems advisory: gem specifications whose escapes ran when printed; a 2025 CVE: ANSI sequences in logged input reaching terminal output | `CK53`: every byte outside printable ASCII and the newline is escaped where text enters the message, before any measuring (`CK55` composes) |
| a sequence that makes the terminal answer back, typing into its own input (title or status reporting) | 150 | iTerm2 CVE-2019-9535 (window-name sequence through tmux integration, remote command execution) and CVE-2024-38396 (window title reporting) | as the row above: no escape byte reaches the terminal unescaped |
| a sequence that writes the clipboard or opens a link (OSC 52, OSC 8) | 150 | not pinned by this search | as above |
| forged lines: a newline or carriage return in a name that makes one message read as two, or overwrites the line | 117 | CWE-117's forged log entries | `CK53`: a carriage return escaped; a newline in a name escaped, so one message stays one line per its own newlines |
| a fake prompt drawn by stripped or partial escapes | 150 | a Deno advisory: an ANSI-stripping flaw let a fake permission prompt appear | escaping, never stripping: the bytes stay visible as text |
| source written to read differently than it compiles (bidi controls, homoglyphs) | 150 | Trojan Source, CVE-2021-42574, CVE-2021-42694 (FD-175) | the reader is to refuse them (PRB-102, still open); until it does, `CK53` escapes every one a message echoes |
| an echoed literal of unbounded length | 400 | | the refusal's budget (`E292`) and the linear renderer (`CK55`) for typed messages; the flat `sexp-brief` route (`lib/surface/parse.chiral:463`) is bounded by neither, owned by `CK53`'s design |
| a source name that spells a printer marker (`#3`, `#unresolved`, `#elided`), so a message names a thing the checker did not mean | 150 | | `CK53`'s DESIGN audit: escape the marker character in names, or give every marker `E292`'s unspellable `#(...)` form (PRB-192) |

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

1. Shard 4, and Shard 3's JSON, HTTP, shell and path writers, list classes and sweep none. Each is swept at the first design
   in its position.
2. Shard 1's incidents are existence proofs; how often each class reaches a
   byte builder in practice was not measured (FD-159, not settled).

---

## 6. Relational anchors

- [[bug-classes]]: the register a class found here joins.
- `.claude/skills/element-design/SKILL.md`: the position sweep that reads this bank.

### Shard 7, the crossing: a value handed to the kernel or an extern, and what comes back · **swept (2026-11-08)**

The position `memory-discipline/M16` designs first: a cell passed to a system call that writes it, and every extern whose declared type is the only thing standing between a program and the host. Researched inline, `records/findings.md` FD-185. `enforcement/N70`'s extern table carries the types; `E262` (a compiler-known name loads only at its fixed type) is the precedent for a checked signature.

| class | CWE | incident | held by |
|---|---|---|---|
| the kernel writes past the cell it was handed (an out-buffer length larger than the cell) | 787, 120 | PRB-177: `nb-poll` takes a count unrelated to its cell | `M16`: the out-buffer is a sized mutable type and the length passed is the type's, never a separate argument |
| the kernel writes into a cell the program holds as immutable, or into a shared copy | 471 | PRB-195: an interned literal changed by `nb-poll` | `M16`: `Bytes` unconstructible at an out-buffer seat; the out-buffer a fresh mutable cell |
| an extern declared at a type that differs from what the routine does | 686, 843 | Rust FFI: a mismatched `extern` signature is undefined behaviour the compiler cannot catch (FD-185) | `E262`'s fixed-type table for compiler-known names; `N70` for every extern |
| a value forged from an integer at a capability or handle type | 822, 843 | `E262`'s probe P1 forged an `Fd` from an integer (exit 139) | the atom pin of `E262`; handles linear (`E260`, `checker-core/CK31`) |
| an argument truncated at the crossing (a 64-bit value read as 32) | 197, 681 | a seccomp-bpf bypass from 32-bit arguments passed in 64-bit registers (oss-security, October 2026, FD-185) | gate: every syscall argument's width named in its row, and a value above it refused before the call |
| a string passed without its terminator, or with an interior NUL | 170, 158 | | type: a path or name crosses as a counted string the routine terminates; interior NUL refused |
| a kernel error code read as a value, or one exit code carrying two meanings | 393, 252 | `E83`'s audit: exit 233 was also `-ENFILE` passed through by `nb-arena-fail` | errors as values (`errors-as-values` arc); exit codes unique per meaning, checked by the gate that names them. ⚑ 2026-11-18, `lowering-and-emit/LE58` §5f: the entry stub exits 1 on arena failure (`lib/lowering/compile-emit.chiral:22`), and each seal cause takes its own code, chosen at `LE58`'s SPEC against this census |
| a value read from shared memory twice, changed between the reads (double fetch) | 367 | not pinned by this search | open: `pool-create` maps its memory `MAP_SHARED` (found by `M16`'s revisit, MD-20), so a pool another process writes is a shared-memory crossing; `memory-discipline/M15` (the refined pool surface) sweeps it |
| a call the program's effect row did not grant | 862 | | the effect row (`E39`), and `unknown-program/UP` rows for code nobody trusted |
| a routine on the far side builds its result at the wrong tag, field count or field order, so the program reads one constructor as another | 843 | PRB-190: hand-TAL tags written as literals; reordering `lib/ports/sock.port:38-40` makes `sp-ok` read as `sp-err` (exit 1) | `lowering-and-emit/LE41`: every tag, form and field position read from the declaration at emit, a literal refused |
| a socket file left on disk after its listener ends, so the next bind fails or a stale name is reached | 459 | | `sys-face/SF5`: a stale path is `lis-err`, never removed silently; removal is `sys-face/SF19` (`E149`) |
| a socket name with no access control, reachable by any local process (the Linux abstract namespace) | 284 | | `sys-face/SF5`: the path guard refuses a leading NUL, so every listener is a pathname whose file permission gates it |
| one failed accept ends the listener, so any client can stop a server | 400 | | `sys-face/SF5`: `acc-err` returns the `LSock` |
| an error arm that consumes a handle without closing it, leaking one descriptor per failure | 772, 775 | PRB-228: `send-err` and `recv-err` drop the `Sock` | open: `sys-face/SF15`; `SendFdR`'s `sfd-err` and `SF5`'s `acc-err` return the handle |
| a truncated control (`MSG_CTRUNC`): descriptors installed before the truncation leak, or the read is taken as whole | 772, 775 | | `shrednet/SN3`: the bit tested alone, the installed descriptors closed, `rfd-refused` |
| more descriptors than the protocol expects, installed untruncated into the receiver's table | 770, 400 | a second fd fits a one-fd buffer with no `MSG_CTRUNC` (measured, `SN3` K1) | `shrednet/SN3`: the count read from `cmsg_len`, each extra closed |
| descriptors with no data, read as end of stream and leaked | 772 | | `shrednet/SN3`: the control decoded before `r = 0` is read as end of stream |
| a received descriptor inherited across `exec` | 403 | | `shrednet/SN3`: `MSG_CMSG_CLOEXEC` on every receive |
| returned flags compared whole, so a flag the kernel echoes reads as a fault | 393 | the kernel copies `MSG_CMSG_CLOEXEC` into `msg_flags` (`SN3` K9) | `shrednet/SN3`: each flag tested as its own bit |
| a control of another level or type that carries a descriptor (`SCM_PIDFD`) skipped and leaked | 775 | | named limit in `shrednet/SN3`: unreachable while the tree has no `setsockopt` crossing; a row adding one reopens it |
| a received descriptor of an unexpected kind (a directory, a device, a socket where a memfd is wanted) | 843 | | named limit: `Fd` carries no kind; the pool consumer checks size and seals (`shrednet/SN4`) |
| the sender's descriptor left open after a successful send | 775 | measured by `SN3` K12 and `E199`'s SPEC audit | `E199`: the wrapper closes it after `sfd-ok` |
| a shared file the sender shrinks after the receiver maps it, the receiver's next touch dying of `SIGBUS` | 367, 400 | | `shrednet/SN4`: the `F_SEAL_SHRINK` bit read before the size, refused otherwise |
| a size read before the guarantee that holds it (check before seal) | 367 | | `shrednet/SN4`: the order kind, seals, size, map |
| pages a sealed sender withdraws by punching a hole, refaulted from an exhausted pool (hugetlbfs) | 400 | a sealed hugetlb memfd still faults `SIGBUS` after a punch (`SN4` probes) | `shrednet/SN4`: every file system but tmpfs refused |
| the mapped size chosen by the peer | 770 | | `shrednet/SN4`: `n` is the receiver's; the peer's `st_size` is compared, never used as a length |
| a peer adding a seal after the hand-off to refuse a third party's map | 400 | | `shrednet/SN4`: the creator seals `F_SEAL_SEAL` at birth |
| a pool's memfd inherited across `exec` | 403 | PRB-230: both memfd callers pass flags 0 | `shrednet/SN4` for `pool-create`; the exec path `sys-face/SF12` |
| a peer-written offset driving a fatal bounds check, so any peer can end the receiver | 617, 400 | | open: `memory-discipline/M15`; the raw arms exit by design today |
| a local peer opening stream links without bound, each accept adding a descriptor and a table entry until the process's descriptor limit, where every other open fails too | 770 | | `shrednet/SN14`: who connects is gated by the socket file's permission (`sys-face/SF5`'s path guard); at the limit `accept4` fails `EMFILE` (`LXACCEPT2:215-216`, pinned under `records/findings.md` FD-206), which `E338` answers as `acc-err` with the `LSock` back; the accept takes one connection per call, so the program bounds the count. Named limit: no cap on the table's links |
| a pid read after the process it named has exited, so the number names another process | 386, 367 | | `shrednet/SN43`: `pcr-r` carries the pidfs inode of the pidfd `SO_PEERPIDFD` opens on the connect-time `struct pid`, one per `struct pid` per boot (FD-150), read as `E257` reads it and the pidfd closed; the kernel refuses that read with `EINVAL` once the peer has no task (FD-237), answered as `pcr-gone`, which carries no pid; `pcr-r`'s pid is a report of the number at the read, and no extern acts on a process by number |
| a credential taken as the current holder's when it names who connected: a socket passed by descriptor or across `fork` keeps the connector's, and a socketpair's names its creator on both ends | 367, 346 | libwayland warns of both (WLSERVERC:646-655, FD-206's pin) | `shrednet/SN43`: named limit, the value is the connect-time fact (LXUNIX7:325, LXAFUNIXC:1663, `:1694`, `:1736-1737`), and a client's names whoever called `listen` (LXAFUNIXC:812); gated by a socketpair row. A socket received by descriptor arrives as an `Fd`, which no seat makes a `Sock` |
| a credential read from a socket that has none (an IP socket) and taken as identity | 290, 1390 | | `shrednet/SN43`: the family read through `getsockname` first, any family but `AF_UNIX` its own arm; `tether-protocol` never lists the crossing (`shrednet/SN13` q15); a party's identity is its mark (`records/author-calls.md:793`) |
| an option that autobinds an unbound unix socket to an abstract name (`SO_PASSCRED`, LXUNIX7:289) | 284 | | `shrednet/SN43`: one option constant and no option argument; no `setsockopt` crossing exists, and a row adding one reopens this class |

### Shard 9: a secret value's placement in registers, memory and across calls · **swept by `lowering-and-emit/LE55`'s design (2026-11-18), minted `E336`, not built**

The position `E336` takes (`docs/arcs/parts/lowering-and-emit-LE55.md` §5e): a value whose type marks it secret, placed by the lowering in registers, spill slots and heap cells, carried across calls, syscalls and the grow stub, and cleared at exit. Assembled from FD-202 (`records/findings.md:5961`), FD-190 (`:5811`), FD-191 (`:5820`) and the pinned CWE view. The V and O rows named below are `E336`'s and `E301`'s checks (`LE55` §5a).

| class | CWE (`CVCWECSV`) | source | today | held by |
|---|---|---|---|---|
| the compiler spills a secret to the stack | 316 (`:275`), 226 (`:196`) | Jasmin never spills: `reg` or `stack` per variable (`JASMINSCT23:1056-1057`), the allocator fails with no mapping (`JASMINCCS:2987`), FD-202 | every virtual register has a slot (`lib/lowering/x64/mach.chiral:7-9`) | type and gate: `E301`'s O10, K19, MC17 |
| the program writes a register secret into a heap cell | 316 (`:275`), 212 (`:186`) | | nothing refuses it | gate: V2, `rf-store`, its mutant |
| a callee saves a caller's secret in its frame | 316 (`:275`) | | O10 refuses any secret across a call | gate: V3 admits only a register the callee keeps (`E334`); V5 zeroes dirty registers before the call |
| the grow stub pushes registers holding secret bits | 316 (`:275`) | | the stub pushes eight registers (`mach.chiral:545-561`); O10 covers live members of the labelled set | gate: V5 at the grow stub |
| secret bits left in a register or the flags at return | 226 (`:196`), 212 (`:186`) | Jasmin zeroes registers and flags at an export's exit (`JASMINZERO24:35-36`), checked by reading output (`:1334`) | nothing clears them | gate: V5, `rf-zero`, a mutant per leak-step kind |
| ALU scratch holding secret-derived bits | 226 (`:196`) | | every ALU encoding writes `rax` and `rcx` as scratch (`docs/arcs/parts/emitted-speed-X19.md:375-378`), dropped from the map without clearing | gate: V5's dirty transfer |
| the compiler removes the register clearing code | 14 (`:10`) | | no clearing code exists | construction and gate: the zero step is in the certificate the checker verifies, its Mach key `zr` matched by no peephole rule, a mutant dropping it. The memory half of the class is Shard 1's (`:78`) and Shard 5's (`:120`) |
| a secret handed to code that stores it: hand TAL, an extern, a polymorphic parameter | 212 (`:186`) | | nothing checks a labelled argument | gate: V3, `rf-param` |
| the kernel copies the registers at a syscall or interrupt | 316 (`:275`) | FD-190: every general register saved into `pt_regs` | the copy is the kernel's | limit at rung 1 (`LE55` §5c); V5 zeroes the dead ones before a syscall; `ownership-and-trust/O14` at rung 2 |
| a spilled value read under speculation | 1342 (`:922`), 1420 (`:936`) | | slots everywhere | construction for labelled values: none reaches a slot. A public spill overwritten speculatively is `records/author-calls.md:726`'s; Shard 1's bounds row (`:80`) waits on `:656` |
| the zeroing's timing varies with a secret | 208 (`:182`) | `COMPCERTCT20:1109` | none | construction: the zero steps are fixed at compile time |
| the physical register file or a microarchitectural buffer keeps the bits an architectural zero cleared | 1342 (`:922`), 1421 (`:937`), 1303 (`:891`) | unpinned: whether an x86 zero idiom overwrites the physical register or only renames it, owed one `FD` row (`LE55` §7) | below the language | limit, `key-custody/KC95` |
| a vector register holds secret bits | 226 (`:196`) | | no value lives in one (`emitted-speed-X19.md:384-393`) | construction today; `emitted-speed/X24` owes vector registers in V5's universe |
| a secret-derived value annotated unlabelled, outside every check | 200 (`:174`) | | the labelled set is the lowering's annotations, re-read by nothing | gate: V8, `rf-flow`, its mutant; `crypto-primitives/K68`'s declassification the one exit |
| the zero instruction leaves a flag the secret set | 226 (`:196`), 1239 (`:827`) | unpinned: the Intel SDM's XOR and SUB flag statements V6 rests on, fetched from felixcloutier.com in `LE55`'s audit, owed one `FD` row (`LE55` §7) | none | construction: `zr` is `sub r32, r32`, which defines every status flag (V6) |
| the kernel writes a signal frame holding the registers to the user stack | 212 (`:186`) | unpinned: Linux's refusal of a handler without `SA_RESTORER` (`signal_64.c:171-173`, fetched in `LE54` §2) and the forced `SIGSEGV` on a failed frame setup, owed one `FD` row (`LE55` §7) | no handler is ever entered (`lib/lowering/tal/sys.chiral` `nb-signal-t`) | construction, by the kernel's refusal; a refined handler type is owed by `LE54` §7 |
| a forked child holds a second copy of a live secret | 669 (`:570`) | | `fork` is a hand call (`sys.chiral:454-460`) | gate: V3 at the call; V4 refuses a duplicating syscall with a labelled value live |

Merged, 2026-11-18: a released heap secret read later (226, 244) is Shard 5's row at `:120` and Shard 1's at `:78`, noted at `:120`; a core dump or debugger reading registers (528), secret pages swapped or hibernated (591) and a hardware observer reading a register (1300, 1239) are Shard 10's. Five classes here are absent from [[bug-classes]] by name (`LE55` §5e): a program store of a register-resident secret, ALU scratch residue, the physical register left after an architectural zero, a label dropped below the type, and a flag the zero idiom leaves undefined.

### Shard 10: the process image read from outside · **swept by `lowering-and-emit/LE58`'s design (2026-11-18), re-swept 2026-11-19 with `LE66` folded in, minted `E360`, not built; the image written from outside and the launcher's caller at "Shard 10, continued" at the end**

The position `E360` takes (`docs/arcs/parts/lowering-and-emit-LE58.md` §5f, its first table): a running process's registers and pages read by another party, through a core dump, `ptrace`, `/proc/<pid>/mem`, `process_vm_readv`, a performance sampler, swap or hibernation, and the program's own seal at its entry that refuses them. The author ruled `records/author-calls.md:790` (f) with (g) on 2026-11-19 (`docs/decisions/decision-seal-entry-window.md` §8): under the canonical profile a sealed image is entered only through a root-installed set-group-id launcher that checks the image's install and executes the descriptor it checked, step 0 (`seal-window`) stays as the witness to an honest install, and a profile that runs from a readable install names its starting party in the `sealed` clause's admission list, beside `namespace-owner` (`:789`, `docs/decisions/decision-seal-user-namespace.md`). `lowering-and-emit/LE66`, the image's provenance, is closed into `E360`. Assembled from FD-131 (`records/findings.md:4340`), FD-169 (`:5429`), FD-175 (`:5586`), FD-190 (`:5811`), FD-191 (`:5820`), FD-207 (`:6078`), FD-208 (`:6109`), FD-210 (`:6166`), FD-211 (`:6189`), FD-215 (`:6291`), the pinned CWE view, and probes p1 to p13 with the reconciles' and `LE66`'s, archived under `records/probes/` as `session-5ac3cc62-le58`, `-le58-audit`, `-chk790`, `-chk792`, `-rc789`, `-rc792` and `-le66` (`LE58` §7). FD-207 and FD-210 pin the kernel pages the first sweep read unpinned; still unread and owed (`LE58` §7): whether a frozen task's user registers reach the hibernation image. The PG, X, C and H names below are `LE58`'s obligations, gate rows and probes (§5b).

| class | CWE (`CVCWECSV`) | source | today | held by |
|---|---|---|---|---|
| a core dump exposes registers and pages | 528 (`:450`) | p4; FD-210: a dump writes `NT_PRSTATUS`, `NT_PRFPREG` and `NT_X86_XSTATE` per thread; `suid_dumpable` does not reach a dumpable of 0 (LXCOREDUMPC:557) | dumpable 1, a core written (p4) | gate: entry at 0 under (g) and PG6 step 1, row X3 with its mutant; the race at `suid_dumpable` 1 before step 0 refuses (H5), a named limit |
| a debugger reads the registers and memory of a running process | 200 (`:174`), 668 (`:569`) | `TRCPTRACE:2685-2693`: the access check denies a caller without `CAP_SYS_PTRACE` when the target is not dumpable; under (g) the launcher's group, which the caller lacks, fails the gid comparison first (LXPTRACEC:317-322); p1, p2 | attach succeeds at the same uid (p1) | gate: the gid comparison until step 0c, PG6 step 1 after it, rows X1, X13 |
| a tracer attached before the process protects itself | 668 (`:569`) | p3, p12, A2; FD-207; FD-211 for a tracer in an ancestor pid namespace | survives the `prctl` and keeps register read and write (p3, p12, A2) | gate: the kernel withholds the launcher's group under an unprivileged tracer from any pid namespace, row X10; PG6 step 2 as witness and under `starting-party`, row X4 |
| a proc file or `process_vm_readv` reads another process's memory or registers | 200 (`:174`), 497 (`:427`) | `TRCPTRACE:2640-2648`; FD-207 pins `proc_pid_mem.5` and `process_vm_readv.2` | open (p1) | gate: the gid comparison and PG6 step 1, row X2 |
| a performance sampler reads user registers | 200 (`:174`) | FD-207 pins `perf_event_open.2`; p9 | per-pid by the access check; CPU-wide, cgroup-scoped included, by `perf_event_paranoid`; an event opened before the seal keeps sampling (p9) | gate: PG6 steps 1 and 3, row X6; the earlier event by construction, "Shard 10, continued" |
| a secret stored in memory that is not locked, paged to swap | 591 (`:506`) | p6; FD-207 pins `mlock.2` | every virtual register has a slot today (`lib/lowering/x64/mach.chiral:7-9`) | type: `E336` keeps `reg` words out of the program's pages; gate: PG4 refuses `mem`; `key-custody/KC89` under `memory` |
| a power-state transition writes RAM and registers to disk | 1272 (`:860`) | p7 (hibernation cannot run in this VM); FD-207: `memfd_secret` inhibits hibernation while any such file is open; whether a frozen task's registers reach the image, unread and owed | no inhibition | gate: PG6 step 4, row X5; a limit where the declaration is `open` |
| a process undoes its own protection by a credential or `prctl` call | 270 (`:232`) | | no such crossing registered | gate: PG5 (c), refused by absence from the seal-preserving set, row C3 |
| a process hands its own memory out by a descriptor | 669 (`:570`) | | `nb-sys-send-fd` registered (`lib/lowering/tal/target-linux.manifest:40`) | type for `reg` words; PG4 for `mem`; a limit for the program's own effect |
| a privileged observer, firmware, a probe on the die, or hardware reading a register | 1300 (`:888`), 1191 (`:809`), 1239 (`:827`) | | below the language | limit, `key-custody/KC95` |
| the protection skipped on a host it cannot inspect | 276 (`:237`), 636 (`:541`) | | none | gate: every PG6 step fails closed and none falls through, rows X4, X7, X11 |

Merged, 2026-11-18: one exit code carrying two causes (393, 252) is Shard 7's row at `:236`, noted there; the kernel's register copy at an entry (316) is Shard 9's. `LE58` §5f's first table carries both since the re-sweep, held as there: one code per seal and launcher cause, chosen at SPEC against the census Shard 7 asks for, and a limit at rung 1 with `ownership-and-trust/O14` at rung 2. The three classes this shard first named absent from [[bug-classes]] are in it at `docs/definitions/bug-classes.md:578-580`; the re-sweep's are mapped at the end of "Shard 10, continued".

### Shard 11: a lookup keyed by input nobody trusted · **swept by `lowering-and-emit/LE53`'s design (2026-11-18), not minted**

The position `LE53` takes (`docs/arcs/parts/lowering-and-emit-LE53.md` §5a): a hashed keyed map whose keys come from source nobody trusted, its hash a seat (`KeyHash`) with plain instances now and a keyed instance later. Assembled from FD-57's pins (`records/findings.md:1591`) and the pinned CWE view.

| class | CWE (`CVCWECSV`) | source (FD-57) | today | held by |
|---|---|---|---|---|
| a key set chosen to collide, the bucket degenerating to a list | 407 (`:352`) | hash flooding (`CROSBY03:24`, `SIPHASH:574`) | every environment is a list or an `E27` map, and a list costs `O(n)` per lookup for any key set | construction: a bucket is an `E27` map, `O(log k)` with no secret (`JEP180:35-37`, `SIPHASH:568-570`); gate row H4 under a constant hasher |
| keys sharing long hash prefixes, deepening the trie | 407 (`:352`) | `BAGWELL01:655`, for the unhashed form | absent | construction: depth at most 13 over the 64-bit word; gate row H5 |
| memory consumed by inserts | 400 (`:345`) | | the arena never frees (`records/author-calls.md:749`) | limit: at most 13 x 33 words per insert, linear in inserts; the program's fuel and peak gates own the rest (Shard 8, `:148-149`) |
| output order drawn from hash order, a build differing per seed | none; the determinism debt D-2 (`.planning/DETERMINISM-DEBTS.md:34`) | `REPROSTABLE:182`, `:198`, `SIPHASH:617` | the ordered map's order is the comparator's | construction: the module exports no iteration face (⚑ *2026-11-18: claimed, not enforced, since every constructor leaves its module today; `LE53`'s audit holds it with gate row H7 and mutant M5 until `enforcement/N54` lands*) (`LE53` §5 row 7) |
| lookup time revealing a key or its presence | 208 (`:182`) | | the list scan's time varies with position | limit: the map is not constant time and its keys are public names; a refusal of a secret-typed key would sit with `E336`'s label (`LE53` §5 row 11) |
| recovering the hash or its key to aim the collision | 407 (`:352`) | | no hash exists | construction: the first row's bound holds with the hash public; the keyed instance, derived from `E244`'s keyed duplex (`records/author-calls.md:639`) with its key from `key-custody` (⚑ *2026-11-18: this read `K4`/`E206`, the unkeyed instance; `LE53`'s audit re-pointed it; which keyed function fills the seat is `records/author-calls.md:791`*), restores the expected case (`LE53` §5 row 5) |

[[bug-classes]] carries a flood as a rate class (`docs/definitions/bug-classes.md:508`); the first row, cost inflated by a chosen input to one structure, is absent from it (`LE53` §5a). Shard 1's quadratic building (`:76`) shares CWE 407 at another seat.

### Shard 4, the parcel decoder: a fixed-length frame from a neighbour · **swept (2026-11-19)**

The position `shrednet/SN10` (`E354`) designs: `dec-parcel` reading an untrusted byte string fixed in length by the link's pair. Swept in session by its design run, `docs/arcs/parts/shrednet-SN10.md` §The position; the state column is omitted because `lib/protocol/shrednet/` does not exist yet.

| class | CWE (`CVCWECSV`) | held by, in `E354` |
|---|---|---|
| input not validated before use | 20 (`:12`) | construction: `dec-parcel` is the one way from `Bytes` to a `Parcel`, and every byte, the field and padding included, is judged before the value exists (decision 10); gate D1 to D6 |
| syntactically invalid input accepted | 1286 (`:874`), 228 (`:197`) | construction: the language is every string of exactly `L` bytes with zero crypto fields, no delimiters, no optional parts; anything else is a named refusal arm, never a trap (errors as values); gate D1, D3 |
| fields inconsistent with each other | 1288 (`:876`), 240 (`:209`) | construction: one field, the parcel's pair, on which only the parcel's end and the padding's start depend; it is admitted only as a row no wider than the link's (decision 10, gate D5). Route consistency, a delivery followed by links, is no judgment the secure decoder could make over later slots, so it stays a reader's: a pad at slot 0 reads idle and drops (decision 3, `SN19`) |
| validated before canonicalized | 180 (`:156`) | construction: no canonicalization step exists. Each field has one encoding (decision 3's bijection, decision 8's zeros, decision 9's two words) and the padding is zero, so RT2 holds and two byte strings never decode to one parcel on one link; gate G4, D4, D6, mutants K2, K14 |
| untrusted data deserialized into arbitrary objects | 502 (`:432`), 1287 (`:875`) | construction: no byte selects a type or a constructor beyond `SlotId`'s three arms; the parcel's type is fixed by the link's pair and the module's form |
| uncontrolled recursion | 674 (`:575`) | construction: no nesting; the slot walk is bounded by `h`, which is 8 or 3 after the row test |
| data amplification | 409 (`:354`) | construction: no compression and no expansion; the value holds the input's bytes and nothing more. Compression is `K48`'s, inside the seal (`SN36`) |
| recursive entity expansion | 776 (`:628`) | construction: no references or entities in the format |
| read past the input | 125 (`:108`), 126 (`:109`), 805 (`:653`) | gate: `bget` and `unpack-u16` answer past the end with no trap (B2; `docs/definitions/bug-classes.md:54`), so the order in decision 10 carries it: the exact length is tested before any read, the field included, and every offset is below `parcel-length m g`. Rows D1, mutant K1 (an unchecked short input reads its field past the end). The trap that would make the order a second line is `bug-classes.md:54`'s owner's |
| a length field inconsistent with the data | 130 (`:113`) | construction: the one field names a pair, never a length, admitted only as a row fitting inside the link's pair; the frame's length is the link's and the rest must be zero (decisions 9, 10; gate D5, D6). The content length inside the payload is `SN17`'s and `SN47`'s, which inherit this row |
| a quantity or count read from the input | 1284 (`:872`) | construction: the link's `m` and `g` come from the link at `w`; the parcel's `n` and `h` are read from the field and size nothing until they are a row no wider than the link's (decision 10, gate D5) |
| an index or offset read from the input | 1285 (`:873`) | type: the slot-0 id indexes the hop's links and is refined to 1 to 65534 (R5); the lookup and an unknown id are `SN19`'s. A slot index in code is `arr-get`'s refinement (R3). The field sets where the padding starts, among at most three offsets (gate D6) |
| offset arithmetic overflow | 190 (`:165`) | construction by order: the link's pair and then the field are tested rows before `parcel-length` is computed, so no offset exceeds 2404; gate D2 at `(2^40, 8)`, D5 |
| wrong byte order | 198 (`:173`) | gate: little-endian by decision 2, fixed by the golden files with the asymmetric id 258; mutant K3 |
| trailing data accepted with the frame | 349 (`:307`) | construction: length equality, never a minimum, and the padding inside the frame zero; gate D1 at `L + 1`, D6, mutants K5, K14 |
| two readers of one frame disagree | 436 (`:376`), 115 (`:98`) | construction: one decoder; the narrower pair reaches a caller as its `parcel-dec-pair` arm, never from a second reader of the field; the views, forwarding and the outbox read the decoded `Parcel` and never the bytes (decision 18). The accepted set is finite, so the agreement LangSec asks of two parsers (`LSCALI23:11`) is decidable by enumeration had a second existed |
| authenticity not verified | 345 (`:303`), 347 (`:305`) | limit, carried in the type: the `insecure` form verifies nothing, and requirement 5's seat fixture refuses an insecure parcel where `secure` is named (`shrednet/SN44`, `docs/arcs/shrednet-arc.md:212`); `SN30` fills the checks |
| a frame read at a weaker form than written | 757 (`:610`) | construction: the form is the link's type and never a byte (decision 9); the insecure decoder refuses a nonzero check or tag (decision 8), so a sealed frame never reads as an insecure one, and `SN30`'s decoder fails a zero tag; gate D3 |
| a replayed frame accepted | 294 (`:254`) | limit until `SN19`'s replay cache (decision 19); in the insecure form the cache keys a readable slot |
| decode cost driven by the sender | 400 (`:345`) | construction: decode is linear in a length fixed by the link's pair, at most 2404 B, with no allocation chosen by content beyond a row the field names, and a narrower frame costs one more call; the rate of frames is `SN7`'s read budget per link per wake (`shrednet-SN9.md` §What the call fixes for `SN7`, item 5) |
| an idle, pad or delivery slot read as a link | 843 (`:678`) | type: `SlotId`'s three arms; a parcel at one pair cannot sit at another's seat (L1, R2), and the decoder refuses to read one at a pair other than its field's (gate D5, mutant K13) |
| a decode branch timed to reveal content | 208 (`:182`) | limit: the insecure decode exits at the first nonzero byte, and the insecure form holds no secret; the secure tag comparison in constant time is `SN30`'s, inside `K58`'s `aead-open` |
| a malformed frame crashing the reader | 617 (`:529`), 248 (`:216`) | construction: `dec-parcel` is total, an arm per refusal; the totality row of the gate feeds every length from 0 to `L + 1` |

### Shard 3, the gate log: a result line the harness writes into a log its subjects also print to, which a judge parses · **swept (2026-11-19)**

The first design to write and read such a line is `enforcement/N11` (`E213`), whose trace function prints a line per mutant run and whose parser, with `E209`'s, reads those lines out of each phase's log; the log is one stream for the harness and every program the phase runs (`tools/test/run-tests.sh:138`). Researched inline, `records/findings.md` FD-220.

| class | CWE | precedent (FD-220) | held by |
|---|---|---|---|
| a forged result line: a subject or fixture prints text that spells a trace line, so a mutant reads killed or a row reddened that no run showed | 117 | Go's test2json: a test printing the framing marker corrupted the enclosing parse until its output was escaped (GOTEST2JSON:104-108) | construction: the trace goes to a channel no subject can write (a file the runner holds, named by the runner, never the subject's stdout); failing that, a marker byte the harness escapes in every relayed subject line |
| a forged host stop: a subject prints `E257`'s sentinel as its last line | 117 | | the witness reads a host stop only from exit 99 together with the line, never the line alone |
| one line read as two: a newline or carriage return inside a field (a row label, a mutant name) | 117, 93 | CWE-117's forged entries | the formatter takes fields from a closed alphabet (identifiers) and refuses a separator byte; the parser refuses a line with a stray control byte |
| a field separator inside a field, or a field missing or extra | 1286 | | fixed field count; the parser refuses any other count |
| two lines for one (gate, mutant), or lines that disagree | 1288 | | the parser refuses a second line per key |
| a truncated or interleaved line from two writers or a partial write | 1286 | | one writer per trace file; a line without its terminator is refused, never read as a short line |
| a line naming a row or mutant that does not exist, or a mutant that no longer exists still listed | 20 | KTAP: a line outside the grammar carries no status (KTAPSPEC:174-175) | the residue's stale and unlisted checks (`docs/decisions/decision-census-gates.md`) |
| no trace read as no failure | 20 | | fail closed: a phase log with no trace and no declaration reddens, an empty log set reddens (`E213`'s W4, W5) |
| a subject flooding the log so the trace is lost or the reader runs out | 400 | Shard 8's output bomb | the trace file is apart from subject output, so its size is the harness's; the reader bounds a line's length |

### Shard 10, continued: the image written from outside, and what a hostile caller controls at the launcher · **swept by `lowering-and-emit/LE58`'s DESIGN re-audit (2026-11-19), `LE66` folded in, minted `E360`, not built**

Shard 10's table stays at its lines, which other files cite; what the re-sweep added sits here. Read from `docs/arcs/parts/lowering-and-emit-LE58.md:767-843`, §5f's three tables: two rows its first table added, the nine rows of `LE66` §5f (`docs/arcs/parts/lowering-and-emit-LE66.md`) that the fold carries, and a third table for the launcher the ruling at `records/author-calls.md:790` adds. The caller at the launcher is a same-uid party outside the group; root and a holder of the group are rung-1 trusted or the install's to exclude (PG8 (e)). Probe, step and gate-row names (A to X with a number) are `LE58`'s and `LE66`'s; the `LX` names are pinned kernel sources.

**Added to the first table.**

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| what an observer acquires before the protection is applied, kept after it: a perf event, a memory descriptor, a seccomp notifier | 367 (`:322`), 696 (`:594`) | the event samples registers, the descriptor reads and writes and the notifier answers the seal's calls after it (p9, p10, B1, B2) | construction: the kernel's `execve` at `suid_dumpable` removes events and leaves the descriptor on the old image (p11, H3); `no_new_privs` withholds the group (C3, C4); gate: step 0, row X8 |
| an observer holding every capability in the user namespace the process runs in | 269 (`:231`) | attach after the seal succeeds (p8) | gate: PG6 step 1b, row X11; under (g) the kernel's mapping rule first (N1), row X12; admitted by name under `namespace-owner`, its holders named |

**The image written from outside** (`LE66` §5f).

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| the image's bytes rewritten by a party that owns or can write the file, between entries | 732 (`:604`), 276 (`:237`) | every image is its compiler's user's (`bin/chirality:137`); R1c rewrote one and it passed step 0 | construction: root's install (R2), `ownership-and-trust/O15`; gate: PG8's predicate, rows V4, V5; the kernel's group gate |
| the image replaced at its path by a party that can write its directory | 732 (`:604`) | open (R3) | gate: PG8 walks the chain, row V5; step 0b's witness, rows V1, V2 |
| the image's file written while it runs | 732 (`:604`) | `ETXTBSY` on 6.12.109 from a stable revert absent at `v6.12` (R1, FD-215); an overlay's lower layer is not denied (LXOVLRST:570-571) | construction: root's install refuses the open on any kernel (R2); an overlay a non-root party writes is root's deployment, a limit |
| a check of one file followed by the entry of another, by path | 367 (`:322`) | no launcher exists | construction: PG8 enters the descriptor it checked; gate: PG8 (d), row C7 |
| a launcher conferring its group on code its caller selects | 829 (`:665`) | K1 | construction: the path fixed at emit, PG8 (a); gate: row V5 |
| the image's pages served by a filesystem its observer controls | 345 (`:303`) | an unprivileged mount reports any owner (FD-215) | construction: the kernel withholds set-id on such a mount (LXNAMESPACEC:5722-5723), and the fixed path lies in root's tree |
| an image's authenticity read from the image itself | 345 (`:303`), 693 (`:591`) | none built | construction: every holding check sits outside the image, and steps 0, 0b and 2 are witnesses to honest error alone (`LE66` Shape A refused) |
| the human starts a different program than the sealed one: `PATH`, an alias, a shell file the same uid writes | 426 (`:367`), 427 (`:368`) | open | limit, `key-custody/KC75`, the trusted path (`docs/definitions/bug-classes.md:497`) |
| an image changed at rest while the host is down, or rolled back to an older install | 494 (`:424`), 353 (`:311`), 1329 (`:911`) | open | limit at rung 1; `ownership-and-trust/O16` at rung 2 |

**What a hostile caller controls at the launcher**, a set-group-id program, and so at the image it enters.

| class | CWE (`CVCWECSV`) | what the caller controls | held by |
|---|---|---|---|
| environment variables steer a privileged program: a loader path, a search path, a locale | 454 (`:389`), 15 (`:11`), 427 (`:368`) | the whole environment, preserved across `execve` | construction: neither image has a loader or a C runtime, a chirality program reads no environment variable, the launcher passes a `[NULL]` envp (PG8 (b)); the kernel also sets `AT_SECURE` on the image's `execve` from the group (LXCOMMONCAP:834, `:971`; L1, L2); gate: row X14 |
| arguments steer a privileged program, an empty argv shifting `argv[1]` onto the environment included | 20 (`:12`) | argv, argc 0 included | construction: neither image reads an argument, and the launcher passes `[path, NULL]` (PG8 (b)); the kernel turns argc 0 into one empty string (LXEXECC:545-548, `:1910-1912`) |
| a descriptor the caller left open or closed: a standard descriptor closed so a privileged open lands on it, or one inherited into the privileged program | 403 (`:348`) | every descriptor, 0 to 2 closed included | construction: the launcher's descriptors are `O_PATH` and close-on-exec and it writes nothing but its exit line; the image gives the group up at step 0c, before its first `open`, so a descriptor that lands on 0 to 2 names only what its user could open; an inherited perf event is removed and an inherited `mem` descriptor names the old address space (H3). The seal's error line on a closed fd 2 is lost and its exit code stands |
| a resource limit set to make a privileged step fail: `RLIMIT_NOFILE`, `RLIMIT_MEMLOCK`, `RLIMIT_AS`, `RLIMIT_STACK`, `RLIMIT_FSIZE`, `RLIMIT_CPU`, `RLIMIT_CORE` | 636 (`:541`), 400 (`:345`) | every limit, preserved across `execve` (LXRLIMIT:404) | construction: a failed crossing in PG6 or PG8 exits with its cause and never falls through, so a limit refuses the run (step 4 under `RLIMIT_MEMLOCK`, LXSECRETMEMC:130-131); the kernel clamps `RLIMIT_STACK` at a set-id `execve` (LXEXECC:1320-1333); `RLIMIT_CORE` reaches no core at dumpable 0 (H4). What remains is a denial, which the same uid holds anyway: a limit at rung 1 |
| signals sent to the privileged program: stop it between a check and a use, kill it mid-step, raise a core | 364 (`:320`), 367 (`:322`) | any signal, since the kill check reads uids alone and the group changes none (LXKSIGNALC:814-824) | construction: PG8 executes the descriptor it checked in a root-only chain, so a stop between check and `execve` changes nothing; no handler is ever entered (`lib/lowering/tal/sys.chiral` `nb-signal-t` at `HEAD`); no core at dumpable 0 (H4), H5's race a limit. Stop and kill are a denial, a limit at rung 1 (H1) |
| signal dispositions, the blocked mask and interval timers set before `execve` | 705 (`:599`) | `SIG_IGN` dispositions survive (LXKSIGNALC:533-547, LXEXECC:1355), so do interval timers (LXSETITIMER:202) and the blocked mask (the `execve(2)` statement unpinned, `LE58` §7) | construction: the image installs no handler and takes every crossing's error as a value, so an ignored or blocked asynchronous signal changes only which signals end it, and a timer's signal ends it, a denial; a synchronous fault takes its default action whatever the caller set. A limit at rung 1 for the denial |
| process personality and the parent-death signal | 15 (`:11`) | `personality` flags and `PR_SET_PDEATHSIG` | construction: the kernel clears the flags `PER_CLEAR_ON_SETID` names at the launcher's set-group-id `execve` (LXEXECC:1308, `:1657-1659`), neither image registers a personality crossing, and a set-id `execve` resets the parent-death signal (LXEXECC:1321-1322) |
| a tracer, `no_new_privs` or a seccomp filter around the launcher | 269 (`:231`) | any of the three, unprivileged | construction: the kernel withholds the group and the image's `execve` fails (C2 to C4, G2), `launch-exec`, rows X10 and X15; a filter installed with privilege is root's (F1) |
| a user, mount or chroot namespace that swaps the path or the group | 59 (`:50`), 269 (`:231`) | an unprivileged user namespace and what it permits | construction: a set-id file whose owner or group the namespace does not map grants nothing (LXEXECC:1649-1650, N1); a mount over the fixed path or a changed root needs a capability the party holds only there; `RESOLVE_NO_SYMLINKS` refuses a link in the walk (PG8 (b)); row X12 |
| a party that holds the group already: a subordinate gid range, a user namespace map, the group database, a group password | 269 (`:231`), 250 (`:217`) | whatever the host's files grant | the install's, `ownership-and-trust/O15`, PG8 (e): K1 and U1 measured it; step 0b refuses a direct `execve` while it runs honestly; a named limit of the seal at rung 1 |
| the privileged image keeps the group past its need | 250 (`:217`), 271 (`:233`), 273 (`:235`) | the program's later effects: an `execve`, a created file | gate: PG6 step 0c gives it up before step 1 and the program's first instruction, row X13; its failure exits `seal-group` rather than continuing |
| a resource controller the caller holds over the process: a delegated cgroup that freezes, throttles or presses its memory | 400 (`:345`) | the caller may move the process inside its own delegated subtree (LXCGROUPV2:578-590) | construction: pressure pushes pages, not registers, to swap (`E336` V2) and the secretmem page is locked (LXSECRETMEMC:133); a cgroup perf event is CPU-wide, step 3. Freezing and throttling are a denial, a limit at rung 1 |
| a co-resident process times the image through a shared core or cache, its scheduling and affinity set by the caller | 1300 (`:888`) | `nice`, affinity, the CPU it shares | limit: the covert and timing channel row (`docs/definitions/bug-classes.md:409`) and `key-custody/KC95` |
| the launcher's link kept after an upgrade, by a hard link the caller made | 1329 (`:911`), 62 (`:52`) | a hard link where the host allows one to a file the caller cannot write | limit at rung 1: the rolled-back install of the table above; the old launcher still executes only its fixed path, checked (PG8) |
| a trusted-path prompt posed by a look-alike the caller starts | 426 (`:367`) | the user's `PATH`, aliases and terminal | limit, `key-custody/KC75` (`docs/definitions/bug-classes.md:497`) |

In [[bug-classes]] since commit `e72b5912`: an observer's acquisition kept past the protection at `docs/definitions/bug-classes.md:684`, a namespace owner at `:685`, an image rewritten or replaced between entries at `:686`, an image served by a filesystem its observer controls at `:687`, an image's authenticity read from itself at `:688`, a set-id program steered by its caller's process state (the first seven rows of the third table) at `:689`, a party already holding the group at `:690`, the group kept past its need under the over-privilege row at `:694`, and a launcher's check raced against its exec as a dated note on the time-of-check row at `:114`. The trusted path is `:497`, the timing channel `:409`.

### Shard 8, the act of admitting: an admission that lets a program nobody trusted run, and its early use · **swept by `unknown-program/UP25`'s design (2026-11-19), `UP22` folded in, minted `E359`, specced, not built**

The sub-position Shard 8 did not list: the act that admits a program nobody trusted and the stages it then passes (`docs/arcs/parts/unknown-program-UP25.md` §5a, §5h). An `admit` ceremony records who admitted which bytes under which grants and for how long in `key-custody/KC74`, and mints one linear, revocable admission value the run cell holds. Stage 1 executes nothing; stage 2 runs inside the floor, the battery's runs alone on the canonical profile (`records/author-calls.md:797`); stage 3 runs at the fuel bound once the battery record covers every Shard 8 class with no failing verdict; stage 4 is checked. **The early-use path**: a profile other than the canonical may admit use runs in stage 2, each only while the cell holds an early-use grant. The grant has two constructors, the closed `early-use` ceremony run (a person present, `KC92`'s allowance, `KC83`'s factors at an ask at or above `admit`'s, `KC75`'s prompt showing the stage 1 verdicts and the classes still pending) and a recorded verdict of a guard the profile names (no person present; conformance refuses a guard that reads no record, and its required classes include the output bomb at `:163`). Neither takes a setting, and the canonical profile names a holder for neither. A use run keeps every battery instrument on, holds no secret and process rights at grade 0, never counts toward stage 3, and its outputs leave verified at the port and marked unvetted. Classes read from the pinned CWE view, each answered by `E359`'s shape; the last two were added by the design's re-audit of 2026-11-19 for the early-use path.

| class | CWE (`CVCWECSV`) | held by | [[bug-classes]] |
|---|---|---|---|
| the bytes run differ from the bytes admitted | 367 (`:322`), 494 (`:424`) | construction: the cell copies the bytes into its own store at the ceremony's close and runs only what it holds under the admitted digest | a note on the time-of-check row, `docs/definitions/bug-classes.md:114` |
| an admission replayed, or used for other bytes | 294 (`:254`) | the run id drawn from the record's head (`docs/arcs/parts/key-custody-KC82.md:204`), the digest and the term bound in the linear value | a note on the replay row, `:496` |
| an admission that never expires | 613 (`:525`) | the term of §5d, failing closed on an untrusted clock | `:693` |
| more authority than the program needs | 250 (`:217`) | the empty floor by default; the over-grant rule at release (§5e) | `:694` |
| the admitter's authority used by the program (a confused deputy) | 441 (`:380`) | the cell runs at the floor and never at the admitter's authority; a grant only narrows the admitter's allowance (`records/author-calls.md:735`) | `:695` |
| the stage held as state the program or a user can edit | 642 (`:547`) | the stage in the linear value's type and in `KC74`; a signed manifest entry (Shape B) set aside for this | `:696` |
| an admission by someone not allowed to | 863 (`:680`) | `KC76`'s invoke capability, `KC92`'s allowance and `KC83`'s factors, each checked by another piece (`docs/decisions/decision-ceremony.md:72-75`) | `:697` |
| an admission or transition left unrecorded | 778 (`:630`) | every event a `KC74` entry; the cell refuses to start on a broken record | a note on the unrecorded-event row, `:498` |
| the person admits without the facts | 223 (`:194`) | `KC75`'s prompt shows digest, needs, grants, term and prior record | `:698` |
| early use in stage 2 admitted by a setting alone (an insecure default) | 1188 (`:806`) | construction: the early-use grant's two constructors take a closed `early-use` run or a recorded guard verdict, never a setting; the canonical profile names no holder for either | `:699` |
| an unvetted stage 2 result taken as a vetted one | 345 (`:303`) | the port's mark on every early-use output, read through only by an explicit step and carried across an instance seam, where a canonical instance refuses it as input | `:700` |

### Shard 12: the stack switch, one register file and stack pointer saved and another loaded · **swept by `lowering-and-emit/LE65`'s design (2026-11-19), revisited at LE-23, blocked on `records/author-calls.md:804` and `LE56`, not minted**

The position `LE65` takes (`docs/arcs/parts/lowering-and-emit-LE65.md` §5b, `:415-445`): a switch that saves one register file and stack pointer and loads another, and the regions those stack pointers live in. The design's call is Shape A with A1 (`:271-278`): `t-swap` and `i-ctxnew` over `tt-ctx` and `tt-stk`, the callee-saved registers pushed on the suspended stack, whose `rsp` is the context; `conv-swap` under `x64-univ-sw` has `conv-own`'s clobbers, so every call-boundary check reads a switch as a `cv-own` call (`:280-292`). Assembled from FD-227 (`records/findings.md:6555`), the revisit LE-23 (`records/lowering-and-emit.md:214`) and the pinned CWE view. The S rules are the design's (`:386-395`): S1 to S4 in `ck-fn`, S5 to S7 at admission, S8 at emit; the V rows are `E336`'s. Two rows beyond §5b's table come from its questions 3 and 6 (`:298`, `:301`): control words written by foreign code, and a signal handler's frame below a fiber's `rsp`.

| class | CWE (`CVCWECSV`) | today | held by | [[bug-classes]] |
|---|---|---|---|---|
| a secret left in the switched-out register file, read by the context switched in | 226 (`:196`), 212 (`:186`) | no switch exists | gate: `swp` joins `E336`'s `leak-key?` (`docs/elements/specs/E336-secret-stays-registers-leaves-none-SPEC.md:241-242`), so V5 zeroes every dirty register before the other side reads the file; V3 admits no secret across a switch, `conv-swap.kept` being empty (`:339-341`; question 7, `LE65.md:302`); a mutant drops `swp` from `leak-key?` (`:479-485`) | secret residue, `docs/definitions/bug-classes.md:401`; Shard 9's row, this bank `:263` |
| a secret pushed onto the suspended stack with the callee-saved registers | 316 (`:275`) | no switch exists | gate: by V3's induction no callee-saved register holds a secret at any call, the switch included (`E336 SPEC:339-341`) | none of its own; Shard 9's row, this bank `:261`, holds it |
| a stack pointer forged from an integer into another stack, or into the heap | 822 (`:658`), 843 (`:678`) | no form loads `rsp` (`LE65.md:87-91`) | type and construction: `t-swap` loads `rsp` only from a `tt-ctx`; S2 defines one only by a switch's yield arm, `i-ctxnew` or a parameter; neither `tt-ctx` nor `tt-stk` passes `tt-word`'s wildcard; the upper `Ctx` is a port type with no constructor, its crossings pinned by `E262`; A1 keeps the context off the heap, where A2's context cell would let one store forge it (`:259-264`); a mutant dropping S2 lets the cast compile. Limit: a block parameter declared `tt-word` still meets an upper `Ctx` at `LE56`'s connector J, question 16, `enforcement/N15` | a pointer forged from an integer, `:469`; type confusion's wildcard route, `:468` |
| a one-shot context resumed twice: two computations on one stack | 416 (`:360`), 825 (`:661`), 1341 (`:921`) | no context exists | type: S3, every `tt-ctx` and `tt-stk` read exactly once on every path from its definition, a `ck-fn` rule ahead of `CM10` (question 4, `:299`), and the kernel's quantity on the upper `Ctx`; Boost holds it by contract alone (BCTXCC:68), XCAP by a consumed context (XCAPMCTX:375); a mutant dropping S3 lets the double swap compile | `:716` |
| a context into a stack already freed, or a region freed while a context runs on it | 672 (`:573`), 825 (`:661`) | no region exists | type: `i-ctxnew` consumes the region (S3); it comes back only through `t-swap`'s done arm once the fiber has left it, the case XCAPMCTX:419 names; `nb-stack-free` takes a `tt-stk` alone | use-after-free, `:51` |
| a fiber returning off the bottom of its stack | 825 (`:661`) | none | construction: the conformer trampoline is the return address of every fresh stack and switches to the context the entry block returns, marked done, handing the region back (question 5, `:300`); Boost ends the process instead (BCTXMAKE:184) | none by name |
| a fiber's recursion running past its region, a frame larger than the guard stepping over it into adjacent memory (stack clash) | 121 (`:104`), 787 (`:639`), 674 (`:575`) | no fiber stack exists, and the main stack has no stated guard (`docs/arcs/substrate-floor-arc.md:201`). In `bin/chirality-bin` at `54c9fb01` every `rsp`-writing form steps by a constant and nothing is touched below `rsp` (`LE65.md:76`) | construction and gate: S5, one guarded mint in `nb-stack-new`; the guard (question 6, `:301`) is at least the image's largest untouched span, over every function its frame plus its largest call zone plus a call's 8 B, 9,592 B at `54c9fb01`, three pages, written by the conformer as a constant from the values the encoder writes. A one-page guard (BCTXSTK:55) is jumped by the seven frames over 4,096 B, the largest 9,584 B. S8 holds every `rsp` write to a closed set of constant steps, so the span bounds every reach (QUALYSSC:504); a run-time step would owe GCC's page-at-a-time probe (ENTGCCINV:18139), and no form has one. Gate: the S8 scan of the emitted image, a fault row with a frame over one page, mutants sizing the guard one page, by the largest frame alone, and an encoder emitting `sub rsp, rax` (`:477-485`). The stated stop on overflow is `substrate-floor/SU17`'s (question 12) | `:717`; stack exhaustion, `:57` |
| a suspended frame written by another context | 787 (`:639`) | no slot address escapes: `tt-addr` comes only from `i-bptr` of a cell (`docs/arcs/parts/lowering-and-emit-LE56.md:382-397`) | construction: no form takes a stack address, and the context is the stack pointer itself, held linearly (A1) | none by name |
| the allocator or another non-reentrant routine suspended halfway and re-entered by the next context | 1265 (`:853`), 663 (`:564`) | `arena-grow` runs inside `alo` and `bnw` (`lib/lowering/x64/mach.chiral:550-570`) | gate: S6 widens `LE56`'s B7, so no block reachable from `nb-arena-grow` holds `t-swap` or `i-ctxnew`, with a mutant; the encoder's own sequences hold no switch | the allocator re-entered, `:577`; Shard 5's row, this bank `:126` |
| shared state changed between suspension and resumption | 366 (`:321`) | single thread; interleaving only at a `t-swap` | limit: cooperative switches interleave only where a program writes one; shared heap state across them is the upper language's linearity, [[arcs/concurrency-arc]]'s territory | data races, `:112` |
| a stack region reused with the last fiber's data in it | 226 (`:196`), 459 (`:393`) | none | construction: `nb-stack-free` unmaps and no form recycles a region, so the kernel's zero fill on the next mapping holds | secret residue, `:401` |
| a misaligned stack at a fiber's entry | none in the view | none | gate: a byte row on `i-ctxnew`'s layout, the entry at residue 8 after its call as BCTXMAKE:61-64 lays it out, so every call the fiber makes sits at residue 0 (`docs/arcs/parts/lowering-and-emit-LE54.md:136-141`), and a fixture calling a 16-byte-aligned routine from a fiber | a foreign callee's entry state unmet, `:573` |
| control words carried from one context to the next: MXCSR, the x87 control word or the direction flag, written by foreign code on one stack | 226 (`:196`) | the encoder writes none of them (`LE65.md:77`); a foreign callee, the one writer, is refused at emit, J4 (`docs/banks/register-placement.md:154`, cell 28) | construction, while J4 holds: the switch saves no control word (question 3, `:298`). The control bits of MXCSR and the x87 control word are callee-saved (PSABILEVELS:477, :480), so admitting a foreign callee adds both to the switch as Boost saves them (BCTXJUMP:54-55); libco saves neither (FD-227); `emitted-speed/X24` re-reads the record when vector registers become homes | a foreign callee's entry state unmet, `:573` |
| a shadow stack out of step after a switch | none in the view | the image carries no CET property | limit: were shadow stacks enabled, the switch would owe Boost's `rstorssp` sequence (BCTXJUMP:98); named so that enabling them reopens `LE65` | none |
| a signal handler's frame written below a fiber's `rsp`, on the fiber's region | 787 (`:639`), 121 (`:104`) | no handler is entered: `nb-signal` writes the handler word into a zeroed `sigaction` whose `sa_flags` stay zero (`git show HEAD:lib/lowering/tal/sys.chiral`, `:739-755`), and the kernel refuses a frame without `SA_RESTORER` (`docs/banks/register-placement.md:159`, cell 33) | construction today, by the kernel's refusal; `concurrency/CC3` closes the handler to `SIG_DFL` and `SIG_IGN` (`docs/arcs/concurrency-arc.md:150`). The red zone owes nothing: nothing is touched below `rsp` and the switch's pushes land where a call's return address would (question 6). Limit: the guard's span counts the program's own frames alone, so admitting a handler reopens question 6 | Shard 9's row, this bank `:274` |
| fibers made without bound | 770 (`:622`), 400 (`:345`) | none | limit until `enforcement/N30` (question 15, `:310`) | unbounded allocation, `:74` |
| a region scope reset under a suspended context | 416 (`:360`) | `E82` unbuilt, at `design` (`docs/elements/ledger.md:173`) | owed to `E82`'s SPEC, a revisit of `E82` against `LE65` (question 11, `:306`) | use-after-free, `:51` |

The switch is one more leak step beside Shard 9's call, syscall and grow stub, read by V3 and V5 unchanged but for the key. The two classes `LE65` §5b found absent from [[bug-classes]] are in it since commit `a18c0c62`: a one-shot context resumed twice at `docs/definitions/bug-classes.md:716`, and stack clash at `:717`, whose cell names the untouched span and S8. The rest map to rows already there, or to none by name, as the last column says.

### Shard 4, the parcel decoder, continued: the frame's pair field and padding · **swept (2026-11-22)**

The author's ruling at `records/author-calls.md:814` gave the parcel frame a 4 B field naming the parcel's pair and zero padding to the link's length (`docs/arcs/parts/shrednet-SN10.md` decisions 9 to 11). Re-swept in session by revisit SN-16 (`records/shrednet.md`); twelve rows of the table above carry the field in place, and these two classes are new to the position. The gate rows and mutants are `E354`'s SPEC §7.

| class | CWE (`CVCWECSV`) | held by, in `E354` |
|---|---|---|
| padding filled from memory not cleared, leaking it onto the link | 212 (`:186`), 226 (`:196`) | construction: encode writes the padding from `parcel-zeros`, fresh zero bytes, and the golden files fix it; decode refuses nonzero padding from a peer (gate G5, D6; mutants K17, K14). FD-78's stale-data class (`records/findings.md:3223`) |
| the padding or the field used as a storage channel along a route | 515 (`:441`) | construction: the padding must be zero and the field a row no wider than the link's, at most three values; each hop writes the field from the parcel's type, so it is the same at every hop (gate D5, D6; mutants K11, K12, K14, K15). Limit, ruled: the field tells every hop the route's narrowest row (`records/author-calls.md:814`) |

### Shard 7, continued: the peer credential's sentinels and the descriptor its read installs · **swept by `shrednet/SN43`'s revisit SN-14 and DESIGN audit (2026-11-22), minted `E386`, not built**

Two classes the revisit against FD-237 added to the position. Shard 7's table sits mid-file, so they land here by the bank's convention for a mid-file shard.

| class | CWE (`CVCWECSV`) | seen in | held by |
|---|---|---|---|
| a sentinel id taken as a real one: `SO_PEERCRED` succeeds on a socket with no peer, answering pid 0 and uid and gid `0xffffffff`, and an id unmapped in the reader's namespace reads 65534 | 289 (`:250`) | FD-237 | `shrednet/SN43`: `pcr-no-peer` takes `ENODATA` and the `0xffffffff` ids, pid 0 is a field value meaning no number in this namespace; 65534 is a named limit, since nothing tells it apart from a real id |
| a descriptor a read installs as a side effect: `SO_PEERPIDFD` opens a pidfd into the reader's table, leaked on any path that does not close it | 775 (`:627`), 403 | FD-237 | `shrednet/SN43`: the pidfd is read for its pidfs inode and closed on every arm; a census gate holds the descriptor count unchanged across every arm, and a full table answers `pcr-err` 24 (gate F1) |

### Shard 11, continued: a lookup whose answer returns to the party that chose the key · **swept by `shrednet/SN17`'s design (2026-11-22), minted `E391`, not built**

Two classes the holder of `shrednet/SN17` adds to the position: a holder looks up a digest an adjacent asker sent and answers it with the value. Shard 11's table sits mid-file, so they land here by the bank's convention for a mid-file shard. Held as `docs/arcs/parts/shrednet-SN17.md` §The position states.

| class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|
| the answer's presence tells the asker whether a value is held | 204 (`:178`), 203 (`:177`) | FD-96 §5, the deduplication oracle (`records/findings.md:3656`, `CMPHPS:256`, `:259`) | limit, the reach model's own: an answer reveals a holding to whoever can ask, as a holdings summary does (`.planning/REACH-MODEL.md:418-419`); `SN17` holds only values put up open, gated holdings `SN27`'s and `SN22`'s |
| one small ask draws an answer many parcels long | 406 (`:351`), 405 (`:350`) | FD-241 (`records/findings.md:6827`): in Bitswap 1.2.0, NDN and BitTorrent one request draws at most one unit | construction: one ask draws one part, so a give parcel leaves a holder only for an ask parcel, one for one; the holder keeps nothing between asks; the fixed schedule caps each link's rate (`E347`) and the holder's source depth bounds what one link's asks queue; limit: an ask sent through a forwarder over a route built by hand lands its part on that forwarder, one parcel for each the asker sends, a reflection with no gain; on a bus every member holding the value answers one ask, one give per holder, a fan-out bounded by the bus's membership and each holder's beats. ⚑ *Said until 2026-11-22, by `SN17`'s revisit SN-21: one give per digest, link and row in progress and a room of gives per link, an asker able to draw a whole value onto a link with one ask* |

### Shard 11, continued: a membership filter a party publishes, which any reader tests offline · **swept by `shrednet/SN20`'s design (2026-11-22), minted `E405`, not built**

Seven classes the holdings summary adds to the position: a node publishes a Bloom filter over its open hold as a value with its own mark, and any reader tests candidate marks against bits the publisher chose. A node publishes none unless its setting turns publishing on (`records/author-calls.md:817`, ruled (b); `SN20` decision 3), so the canonical profile trades the filter's oracle for the third row. Shard 11's table sits mid-file, so they land here by the bank's convention for a mid-file shard. Held as `docs/arcs/parts/shrednet-SN20.md` §The position states. ⚑ *Said until 2026-11-22: six classes, and "whether a node publishes by default is that design's NEEDS-AUTHOR N1"*

| class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|
| the published filter is an offline holdings oracle: anyone holding it tests any candidate mark, unseen by the publisher, at no cost per test, and the file travels past adjacency since any holder serves it | 203 (`:177`), 200 (`:174`) | FD-96 §5 (`records/findings.md:3656`, `CMPHPS:256`, `:259`) | construction for gated marks: the open summary is built over the open hold alone (`SN20` decision 2; `.planning/REACH-MODEL.md:378-381`). For open marks: no node publishes by default (`SN20` decision 3, `records/author-calls.md:817`), so on the canonical profile no filter exists to test; under a profile that turns publishing on, a limit: they are the values any adjacent asker can already confirm (the presence row above) |
| the holding count read from the filter's fill | 1230 (`:820`) | derived in `SN20` §4 | limit, where a profile turns publishing on: the hold's size is disclosed to every reader; size classes are `shrednet/SN36`'s lever. On the canonical profile nothing is published |
| with no summary held, the asker's want reaches each peer it tries that lacks the value | 200 (`:174`) | `.planning/REACH-MODEL.md:410`, level 4 at `:429` | limit, the cost the ruling accepts (`records/author-calls.md:817`): the canonical path, every `w-peer` way tried in the way list's order (`SN20` decision 11, `E381`'s `hop-table-way`); a profile that turns publishing on trades it for the first row's oracle |
| a forged or saturated filter drawing asks to its publisher, who then hears what others want | 807 (`:655`), 345 (`:303`) | | construction: a summary only skips a peer way and never moves one forward (`SN20` decision 11, R-a), so a liar gains no place the way list did not give it; gate: a fill above the 1% bound for its `k` is refused at decode (decision 7), so an all-ones filter never reaches the router; limit: a publisher claiming a chosen mark keeps itself from being skipped for it, as with no summary |
| chosen content aimed at the filter's bits through a weak index hash, to saturate it or to make it claim a target | 328 (`:286`) | | limit in the `insecure` form, FNV-1a-64 public; saturation trips the builder's doubling (decision 8) and the reader's bound; a claimed target is bounded as the row above. `shrednet/SN32`'s key binds aiming to the summary's readers alone, and no pinned source keys a filter its readers test (FD-242 item 5). ⚑ *Said until 2026-11-22: "`shrednet/SN32` keys the indices"* |
| an old summary taken as current | 672 (`:573`) | | limit until `shrednet/SN21`: replaced only by a newer one heard (`SN20` decision 15), its cost one expired ask or one skipped holder; then the signpost's sequence and expiry |
| a summary made for one party listed under another | 345 (`:303`) | | construction: the summary names its party's digest and the decoder refuses one that differs from the party it was fetched for (`SN20` decision 12); that the party is who it claims is `shrednet/SN33`'s |

### Shard 11, continued: a seen-table that drops on a match, keyed by a public hash, in front of a queue every inbound link shares · **swept by `shrednet/SN19`'s DESIGN audit (2026-11-22), not minted**

Two classes the forwarder of `shrednet/SN19` adds to the position: a hop hashes a neighbour's bytes, drops the parcel when the key is in its table of parcels forwarded within a 2000 ms window, and puts what passes on the next link's queue. Shard 11's table sits mid-file, so they land here by the bank's convention for a mid-file shard. Held as `docs/arcs/parts/shrednet-SN19.md` §The position states. Shard 4's replayed-frame row above reads *"limit until `SN19`'s replay cache"*; that cache drops a replay inside its window and accepts one after it until `shrednet/SN31`.

| class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|
| a collision aimed at a victim's parcel, so the victim's own copy is dropped as a replay: a false positive used to suppress, where row 1 slows a lookup | 328 (`:286`), 407 (`:352`) | FD-238 (`records/findings.md:6762`): each FNV-1a-64 step, a byte xored in then a multiply by an odd prime mod 2^64, is a bijection of the state, so a meet in the middle over bytes a sender chooses reaches a target; derived, not measured | limit in the `insecure` form, where the victim's bytes are readable upstream and a re-put ask is byte-identical; under `shrednet/SN31` the hashed fields are what the hop reads after opening its layer, so no third party holds a target (`SN19` decision 12) |
| one inbound link's passed parcels filling the outbound queue every inbound link shares, starving the others' forwards toward a slower link | 770 (`:622`), 400 (`:345`) | `docs/definitions/bug-classes.md:508`, the flood | limit until `E357` takes the inbound link as the onward's source, as `shrednet/SN9` decision 6 states (`docs/arcs/parts/shrednet-SN9.md:309`); since `E357`'s revisit SN-23 each onward goes under its inbound link's own source, `(- 0 inbound)` (`records/shrednet.md` SN-23; E357 SPEC §10) |

### Shard 11, continued: a bearer secret the endpoint chose, compared against bytes a stranger presents · **swept by `shrednet/SN25`'s design (2026-11-22), not minted**

Eleven classes the unsigned grant of `shrednet/SN25` adds to the position: an endpoint compares the sixteen bytes an introduction carried against a grant it chose, and the lookup's key is the secret itself, where row 5 of Shard 11 assumed public keys and left a secret key to `E336`'s label. Shard 11's table sits mid-file, so they land here by the bank's convention for a mid-file shard. Held as `docs/arcs/parts/shrednet-SN25.md` §The position states.

| class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|
| compare time revealing the matching prefix, so a grant is forged byte by byte | 208 (`:182`), 1254 (`:842`) | FD-88's path rule (`records/findings.md:3486`, `AUCTVERIF:48`) | construction in source: `grant-same` calls `tag-eq`, whose fold reads all 16 bytes and tests once (`lib/crypto/poly1305.chiral:230-239`); gate: a census that `grant-same` names `tag-eq`, against an early-exit mutant; limit: below source it is `crypto-primitives/K54`'s and unmeasured; the endpoint emits on `E347`'s schedule, so compare time does not reach the wire alone |
| a short or empty operand matching a grant whose tail is zero, or a long one matching on its first sixteen bytes | 1023 (`:709`), 697 (`:595`) | `pl-at` reads 0 past the end (`lib/crypto/poly1305.chiral:27-31`); `te-fold` stops at index 16 (`:234`) | construction: `grant-of` admits 16 B alone; gate: `grant-same`'s width guard, against a mutant that drops it |
| grant bytes predictable to a guesser | 330 (`:288`), 340 (`:298`) | no entropy crossing in the tree (grep, 2026-11-22) | limit in the `insecure` form: the endpoint program chooses them, and the same form carries the grant readable (the transit row below), so a guess reaches nothing a reader lacks; `shrednet/SN35` derives them under the endpoint's key (`records/author-calls.md:627`) through `E215` |
| online guessing at the endpoint | 307 (`:267`) | | construction: 2^128 values, one introduction per guess at `E347`'s fixed rate; limit: no lockout per source, since the endpoint names no holder (`records/author-calls.md:620`) |
| the grant read in transit and replayed | 294 (`:254`), 319 (`:278`), 522 (`:444`) | the `insecure` frame's zero seal slots (`shrednet/SN10`) | limit, said in the type (`grant-crypto-form` is `insecure`); `shrednet/SN30` seals end to end, `shrednet/SN35` proves without revealing |
| the grant written to a log or printed | 532 (`:454`) | | construction: no printer arm, one exit `grant-bytes`; gate: a census of its sites |
| a grant stored in source | 798 (`:650`) | | construction: no manifest holds a grant (`docs/arcs/parts/shrednet-SN18.md:376`) |
| a grant honoured after it should end | 613 (`:525`), 672 (`:573`) | | limit until `shrednet/SN26`: no expiry; revocation is the endpoint ceasing to honour |
| the response telling a stranger whether the endpoint exists | 204 (`:178`), 203 (`:177`) | `.planning/REACH-MODEL.md:111-113` | construction by the reach model, no refusal reaches an unauthorised party; the silent drop is `shrednet/SN22`'s |
| a grant for one endpoint accepted by another | 639 (`:544`), 863 (`:680`) | | construction: an endpoint compares only against grants it chose |
| the grant left in memory after use | 316 (`:275`), 226 (`:196`) | the arena never frees (`records/author-calls.md:749`) | limit in the `insecure` form: residency is `E336`'s (Shard 9) |

### Shard 7, continued: a socket any host on the network reaches, and the tether that rides it · **swept by `shrednet/SN29`'s design (2026-11-22), not minted**

Twenty-two classes the tether of `shrednet/SN29` adds to the position: an AF_INET listener any host can connect to, and a client whose peer is whoever answers at an address. Shard 7's socket rows assume a socket file's permission gates who connects (`:241`, `:259`); here nothing does. Shard 7's table sits mid-file, so they land here by the bank's convention for a mid-file shard. Held as `docs/arcs/parts/shrednet-SN29.md` §The position states; the kernel lines are pins at `v6.12.109`.

| class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|
| strangers opening connections without bound, each holding a descriptor and an outbox | 770 (`:622`), 400 (`:345`) | | construction: a room of accepted links per listener, the listener left out of the poll at its room, and the kernel dropping SYNs past the full accept queue (`LXTCPINPUTC:7272-7275`) |
| a SYN flood below accept | 400 (`:345`), 410 (`:355`) | | limit: no tree code runs before accept; cookies or a drop are the host's (`LXTCPINPUTC:7264-7268`) |
| a peer that connects and sends nothing, or stops mid-frame, holding a link | 400 (`:345`), 770 (`:622`) | the wake closes a link only on a reset or an error (`E357` SPEC `:214`) | gate: a silence bound in tether beats closes the link, the fixed schedule (`shrednet/SN9`) making silence evidence; a wake that withholds the read at the heard room does not count it silent |
| a dead peer behind a partition, its link kept with frames waiting | 404 (`:349`), 772 (`:624`) | | the same bound; the outbox keeps its room and `ss-again` keeps the frame (`E347`, `E356`) |
| a blocking connect stalling every link's schedule | 1088 (`:761`) | `E129` waits in `inet_wait_for_connect` (`lib/lowering/tal/sys.chiral:1244`, `LXAFINETC:694-704`) | construction: a nonblocking start and a finish that connects again (`LXAFINETC:659-663`, `:719-737`), called once per wake |
| a listener bound to every interface by default | 1327 (`:909`) | | construction: the declared row writes the address, no default |
| a second socket binding the port to take its connections | 605 (`:517`) | | construction: no `SO_REUSEPORT`; `SO_REUSEADDR` admits no bind beside a listener (`LXINETCSKC:169-170`) |
| a restarted listener refused its port while the old connections hold it | 400 (`:345`) | `LXINETCSKC:169-175`, relaxed from bind at `:568-569` | `native-protocol/N3`: `SO_REUSEADDR` set as a constant, no option argument |
| the peer's IP address taken as identity | 291 (`:252`), 290 (`:251`) | | construction: `accept4` reads no address (`sys.chiral:1388-1390`) and no type carries one; a party is the mark of its key (`records/author-calls.md:793`) |
| a party mark announced on a tether capturing traffic declared for that party | 346 (`:304`), 290 (`:251`) | | construction: a joined route wins, and a joined party is never served from `peers-heard`, its first link present or not (`docs/arcs/parts/shrednet-SN18.md:371`, SN-55), and the heard fallback answers a stream this node dialed alone (`E381` SPEC `:217`; `shrednet-SN18.md:348`); limit: the `insecure` mark is self-asserted until `shrednet/SN33` ⚑ *Said until 2026-11-22: a joined route wins; FD-247 item 4(b) found the heard fallback serving a joined party whose first link was absent* |
| the frame read or altered on the path | 319 (`:278`), 300 (`:260`), 924 (`:696`) | the `insecure` frame's zero seal slots (`shrednet/SN10`) | limit, said in the type; `shrednet/SN30` |
| a destination chosen by bytes a peer sent | 941 (`:702`) | | construction: a tether comes from declared rows and routes carry link ids alone (`docs/banks/wire.md:77-78`, `:705-707`); gate: a census of the tether crossings and `Quad`; limit: the constructor stays open until `enforcement/N54` |
| an octet or port out of range packed into another address | 1284 (`:872`), 941 (`:702`) | `byte` keeps the low 8 bits (`lib/protocol/inet.chiral:33-34`) | type for the port (refined 1 to 65535); the module checks octets before packing |
| an address of the wrong length or family handed to connect: a short cell read past its end, or `AF_UNSPEC` disconnecting a pending connect | 130 (`:113`), 125 (`:108`) | `addrlen` 16 whatever the cell (`sys.chiral:1243`); `LXAFINETC:640-649` | construction: each body checks 16 bytes and family 2 before the call |
| a loopback tether connecting to itself, then holding the port a restarting listener needs | 940 (`:701`), 941 (`:702`) | FD-239 (`records/findings.md:6783`) | gate: the finish reads `getsockname` and refuses a local address and port equal to the remote |
| a flapping peer drawing a connect per beat | 799 (`:651`), 406 (`:351`) | | construction: doubling backoff to a cap, the wait halved once per cap span the link stays up, so no hold-and-drop pattern beats one connect per cap span; rows dropped together dispersed by a per-row constant share from the node's own party mark, no entropy crossing needed (FD-248, `records/findings.md:6932`; `shrednet/SN29` question 7). ⚑ *Said until 2026-11-22: "reset only after the link stays up the silence bound; limit: no jitter while the tree has no entropy crossing (`:520`)"* |
| a connection's descriptor inherited across `exec` | 403 (`:348`) | `E129` opens without `SOCK_CLOEXEC` (`sys.chiral:1230`) | construction: the start passes `SOCK_CLOEXEC`; `E129`'s own is `sys-face/SF18` |
| a connecting socket's descriptor leaked when abandoned or refused | 775 (`:627`) | the kernel resets a failed socket and leaves it open (`LXAFINETC:732-737`) | construction: closed at the deadline and on every error arm of the finish |
| a refused and an unreachable peer read alike | 252 (`:218`) | `E129` drops the errno (`sys.chiral:1238`, `:1251`) | construction: the errno on every error arm; `E129`'s own is `sys-face/SF18` |
| a stranger's connection drawing a frame every beat | 406 (`:351`) | | construction: TCP's handshake refuses a spoofed source, the room bounds the count, and a peer that does not read stops its own frames through `ss-again` |
| strangers holding the room, so a declared peer connecting in waits in the kernel's queue | 400 (`:345`), 410 (`:355`) | | limit in the `insecure` form: an accept tells no declared peer from a stranger, and idle frames pass the silence bound; `shrednet/SN34`'s pairing gives a link a key a stranger lacks |
| strangers spending the table's never-reused link ids, one per accept, or a peer dropping each link to spend one per reconnect, until it makes no link | 770 (`:622`), 410 (`:355`) | `docs/definitions/bug-classes.md:508`, the flood; `docs/arcs/parts/shrednet-SN18.md:378`, two ranges since SN-32 | construction: every tether link, accepted or dialled, takes the local range from 65535, refused only past `I64`'s top, so the slot range stays this node's dialled streams and buses (`docs/arcs/parts/shrednet-SN29.md` question 19); the replay cache's key per accepted link is `E397`'s revisit (`docs/arcs/parts/shrednet-SN18.md` §12 residue 4) |

### Shard 4, continued: a length-prefixed record a stranger served, bounded by a ceiling · **swept by `shrednet/SN21`'s design (2026-11-22), not minted**

Four classes whose holding differs from the parcel decoder's when the record carries real lengths: `signpost-dec` reads a party's signpost, fixed fields first and a length-prefixed key and signature last, at most 10240 B, after `E391`'s `mark-check` has judged the bytes against the mark a holder named. Every other class of the parcel decoder's table (`:326-354`) is answered for this record, class by class, in `docs/arcs/parts/shrednet-SN21.md` §The position; most by the parcel decoder's constructions, and the index, type-confusion and timing rows by this record's own (no field indexes anything, the tag selects `none` or `some` of one type, every field is public in the `insecure` form). Shard 4's table sits mid-file, so the rows land here by the bank's convention for a mid-file shard.

| class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|
| a length field inconsistent with the data | 130 (`:113`) | where the frame's one field names a pair (`:341`), this record's two fields are lengths | construction: each length tested against the bytes that remain before any read of what it covers, and the total required to equal the fixed part plus both; gate at every length from 0 to the minimum plus one and at the ceiling plus one |
| offset arithmetic overflow summing lengths | 190 (`:165`) | | construction: each length is a u16 and the total is tested against the ceiling before any sum |
| memory allocated from a length the input names | 789 (`:641`), 770 (`:622`) | | construction: no allocation sized by a decoded length; spans are copied from bytes already held, bounded by the ceiling |
| a size claimed by one party drawing a fetch from another | 406 (`:351`), 405 (`:350`) | the record's size reaches the reader as a holder's claim in a 34 B answer | construction: the claimed size is refused above the ceiling before the fetch, and the fetch is `E391`'s, one part per ask |

### Shard 11, continued: a freshness floor per party, raised by records any holder can present · **swept by `shrednet/SN21`'s design (2026-11-22), not minted**

Six classes the signpost floor adds to the position: an asker keeps, per party digest, the newest signpost it accepted, and refuses an older one; a holder keeps the same floor over what it serves. The values are set by records strangers served, so the floor is a target as well as a defence. TUF names three of the attacks (`TUFSPEC:168-180`, `:189-191`, pinned by FD-72, `records/findings.md:2742`, its freshness surface at `:2754`). Shard 11's table sits mid-file, so the rows land here by the bank's convention for a mid-file shard. Held as `docs/arcs/parts/shrednet-SN21.md` §The position states.

| class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|
| a rollback to an older record still inside its expiry | 294 (`:254`), 672 (`:573`) | TUFSPEC:189-191, :726-727 | construction while the floor holds the party; limit after the entry drops at its expiry, is evicted, or the process restarts, bounded by the expiry cap; closed inside the floor's life when a publisher's expiries never decrease (IPNSREC:389) |
| a freeze: an old record served while a newer exists | 672 (`:573`), 613 (`:525`) | TUFSPEC:179-180 | limit: undetectable until the old record's expiry, at most the cap; narrowed by asking several holders at once |
| a fast-forward: a forged high sequence pinning the party against every later record | 1284 (`:872`), 400 (`:345`) | TUFSPEC:168-177; TUF recovers only by rotating keys (:1368-1374) | construction: the floor entry drops at the expiry of the record that set it, and an expiry beyond the cap is refused, so a pin lasts at most the cap; limit in the `insecure` form, where the key is public and nothing is signed; under `shrednet/SN33` a pin needs the party's key |
| two records at one sequence | 345 (`:303`), 436 (`:376`) | equal versions discarded, TUFSPEC:1405-1410 | construction: refused as split; limit in the `insecure` form, where it proves nothing about the party, and a forgery heard first holds the party until its own expiry while the party's record at that sequence is refused |
| expiry judged by a clock nobody trusted | 298 (`:258`), 324 (`:282`) | `docs/banks/time.md:122-123` | limit until `clock/TI1`: the caller passes the instant |
| a record served under another party's name | 639 (`:544`), 290 (`:251`) | | construction: a holder serves a record under the mark of the key it carries, and an asker checks that key against the party mark it holds |

### Shard 11, continued: a short code a person carries out of band, compared once against a stranger's claim · **swept by `shrednet/SN24`'s design (2026-11-22), revisited at SN-52, minted `E404`, not built**

Twenty-one classes the plain-code pairing of `shrednet/SN24` adds to the position, the last five added and the lockout row amended by its revisit SN-52 (`records/shrednet.md:476`) against FD-246 (`records/findings.md:6907`), which counts failures across offers and rotating steps under one cap: one instance holds an offer while a person carries its six-digit code to the other, which sends the code and its key bytes back as a claim; the offer is spent by its one compare, and a match records each instance's party at the other with a rotating code's generator seeded from the code. Where Shard 11's grant row compares sixteen chosen bytes, this code is about twenty bits and passes through a person. Held as `docs/arcs/parts/shrednet-SN24.md` §The position states (`:184-206`).

| class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|
| brute force inside the window | 307 (`:267`), 799 (`:651`) | one test per session, the attempt cap outside the PAKE (FD-74 §3, `records/findings.md:2891`) | construction: one compare per offer, the offer linear and spent on every arm, so one guess at 10^-6 per code carried; gate: a run mutant keeping the offer on mismatch |
| a stranger's wrong guess spending the offer, so a pairing is blocked | 645 (`:550`) | PQPAKECAKE:75; FD-246 | limit, the price of one guess: the refusal is visible and the person carries a new code. Bounded in odds, not in time: a run of failures wins with probability at most c·10^-6 at the cap c, `pairing-fail-cap` (`SN24` decision 13); at the cap new offers lock until the person resets the guard, a lock the person sees; the denial lasts while the stranger reaches the instance inside a window, and `shrednet/SN34`'s PAKE keeps it (`docs/arcs/parts/shrednet-SN24.md:188`). ⚑ *Said until 2026-11-22, by SN-52: over n offers at most n·10^-6 (FD-74 §3), n set by the person* |
| the code read off the wire, then used first | 319 (`:278`), 294 (`:254`) | the `insecure` frame's zero seal slots (`shrednet/SN10`) | limit, said in the type: the claim is `CryptoForm`-first at `insecure` (`E341`'s rule); `shrednet/SN30` seals, `shrednet/SN34` sends no code |
| a relay between the two instances swapping its own key bytes under the carried code | 300 (`:260`), 290 (`:251`) | FD-74 §2, §4 | limit, said in the type: the code binds nothing about the exchange, and the record and its party are indexed `insecure`; closed by `shrednet/SN34`, where the code authenticates the exchange |
| shoulder-surfing: the code read by a bystander and claimed first | 549 (`:467`) | | construction: the legitimate claim then fails visibly; limit: the race, narrowed by the offer's window |
| a code predictable to a guesser | 330 (`:288`) | no entropy crossing (`:520`) | limit: the caller chooses the sync code; `shrednet/SN34` draws it through `E215` |
| compare time revealing the matching prefix | 208 (`:182`) | FD-88's path rule, as the grant row | construction in source: the compare calls `tag-eq` (`lib/crypto/poly1305.chiral:232-239`); gate: a census and an early-exit mutant; below source `crypto-primitives/K54`'s |
| a short or long operand matching on a zero tail or a prefix | 1023 (`:709`) | `pl-at` reads 0 past the end (`lib/crypto/poly1305.chiral:27-31`) | construction: a width guard on both operands; gate: widths 0, 5, 7 and 17, against a mutant dropping it |
| a key length running past the payload, or the payload's zero padding read as key | 130 (`:113`), 125 (`:108`) | a payload is `n` bytes at its row; Shard 4's length row (`:341`) | construction: the key length tested against `n` before the read, zero refused, the tail tested zero; gate: a length past `n`, a zero length, a nonzero tail |
| a code accepted after its window | 613 (`:525`), 324 (`:282`) | | construction: the expiry tested before the codes; limit until `clock/TI1`: the caller passes the instant |
| a rotating code replayed | 294 (`:254`) | | construction: the record's step floor refuses a step at or below the last accepted |
| brute force against the rotating code within one step | 307 (`:267`) | one test per session (FD-74 §3) | construction: the floor rises past a step on every check at it, matched or not, so one guess per step; gate: a run mutant leaving the floor on a mismatch; the price, a stranger spending that step |
| the generator's seed captured, so every later code is known | 316 (`:275`), 330 (`:288`) | FNV-1a-64 is unkeyed (`lib/protocol/apc.chiral:126-130`) | limit, said in the type; residency `E336`'s (Shard 9); `shrednet/SN34` keys the generator |
| a second pairing replacing a party's first | 639 (`:544`) | `E381` decision 15 | construction: the table refuses a held digest; re-pairing after revocation is `shrednet/SN26`'s |
| the paired party taken as proved identity | 287 (`:248`), 1390 (`:929`) | `party-of` hashes bytes the claimant chose (`E385`) | limit, said in the type; `shrednet/SN33` binds the seal to a key |
| the code or seed written to a log | 532 (`:454`) | | construction: no printer arm, one exit for the code to show; gate: a site census |
| brute force across offers, a fresh code per guess | 307 (`:267`), 799 (`:651`) | FD-246, SP80063B4:1101: the count spans fresh codes | construction: the linear `PairingGuard`'s count of consecutive failed checks spans offers, a fresh code not resetting it, and locks new offers at `pairing-fail-cap`, so a run of failures wins with probability at most 10^-5 at the canonical 10 (`SN24` decisions 1, 13); gate: run mutants dropping the offer cap, leaving a mismatch or an unread claim uncounted, and keeping the count on a pairing (`docs/arcs/parts/shrednet-SN24.md:187`) |
| brute force against the rotating code across steps | 307 (`:267`) | FD-246 item 5(c): 2880 guesses a day uncapped at a 30 s step; SP80063B4:1350, :1370; RFC4226:552-553 | construction: the record counts consecutive wrong codes and locks the pairing at `pairing-fail-cap`, a right code clearing it, so a run wins with probability at most 10^-5 at the canonical 10 (`SN24` decisions 6, 13); gate: run mutants dropping the rotating cap, leaving a wrong code uncounted, and keeping the count on a right code (`docs/arcs/parts/shrednet-SN24.md:199`) |
| a stranger locking a pairing with wrong rotating codes | 645 (`:550`) | SP80063B4:1350, NIST's rebind of a disabled authenticator; :1363 | limit: c wrong codes over c steps, five minutes at 10 and 30 s, lock the pairing until `shrednet/SN26`'s re-pairing; waits rising toward the cap are a MAY, unbuilt; the stranger must hold the party's digest and reach the instance (`docs/arcs/parts/shrednet-SN24.md:200`) |
| a count refunded by a copied, forged or second guard or table | 307 (`:267`), 837 (`:673`) | GAP-28 (`docs/definitions/status-ledger.md:210`); `E404` SPEC §5's older-table limit | limit: the counts hold for whoever threads the latest guard and table. The guard is linear, so an older one cannot be kept back and two offers cannot share one; a module naming its constructor can still forge one, `pairing-guard-new` makes a second, and the table is unrestricted (`docs/arcs/parts/shrednet-SN24.md:201`) |
| six digits as the binding of two parties | 334 (`:292`) | FD-246 item 5(e), SP80063B4:1813: NIST's binding code across endpoints is 40 bits | limit: 19.93 bits (`SN24` decision 2), below that floor; six digits meet NIST's short-range pairing code (§3.2.11), which NIST pairs with a channel the devices already share. How pairing by a human secret runs, and so what code it binds, is `records/author-calls.md:666`, `unreviewed`, `shrednet/SN34`'s; the design takes none of its options (`docs/arcs/parts/shrednet-SN24.md:202`) |

### Shard 11, continued: a routing table filled from neighbours' claims beside routes the deployment declared · **swept by `shrednet/SN18`'s revisit SN-55 (2026-11-22), minted `E381`, not built**

Four classes the router's `peers-heard` and `summaries` add to the position, found by FD-247 (`records/findings.md:6920`) against the eclipse attack on IPFS and libp2p's shipped defences: the table admits a party a neighbour announces, holds a summary any holder can serve, and ranks both against routes the deployment declared. Shard 11's table sits mid-file, so the rows land here by the bank's convention for a mid-file shard. Held as `docs/arcs/parts/shrednet-SN18.md` §17 states.

| class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|
| an eclipse by displacement: a declared entry forced out, its place filled by an announcer | 346 (`:304`), 290 (`:251`) | PRUNSTER22:405, :832, :1253-1254 (FD-247 item 3) | construction: a joined party is never served from `peers-heard`; while its first link is absent its way answers `none`, and `shrednet/SN29`'s relink re-points the route at the re-opened tether (`docs/arcs/parts/shrednet-SN18.md:371`); limit: a joined route whose first hop is a dialed stream stays down until the table is rebuilt, no stream relink being homed |
| one source filling the heard room with many identities, refusing honest peers | 770 (`:622`), 410 (`:355`) | PRUNSTER22:1176, :1291; KBUCKETDIV:28-29; KADDHTGO:608 | construction: admitted only from a stream this node dialed, one party per link, so the room fills only as far as this node's own dials (`docs/arcs/parts/shrednet-SN18.md:348`); key binding does not reach this class |
| a later announcement displacing a live heard entry | 346 (`:304`) | KADEMLIA02:193, :213-216 | construction: the first live entry stands; a party is heard on a new link only after its first link closes and the drop removes the entry (`docs/arcs/parts/shrednet-SN18.md:348`) |
| a summary nobody signed skipping a declared route | 345 (`:303`), 1390 (`:929`) | BITSWAP12:183; LP2PKAD:339 | construction: the check reads `summaries` only for a party nothing joined, so a summary skips a heard adjacency alone (`docs/arcs/parts/shrednet-SN18.md:375`); limit: a forged summary denies a heard adjacency until `shrednet/SN33` signs it, denial and never capture (`shrednet/SN20` R-a) |

### Shard 11, continued: data a neighbour sends that no ask drew, and a holder whose give failed · **swept by `shrednet/SN17`'s revisit SN-60 (2026-11-22), minted `E391`, not built**

Four classes found by FD-249 (`records/findings.md:6945`) against libtorrent, Bitswap and NFD: the asker keys an arriving part by a digest the sender wrote, and the holder answers asks a stranger can send. Shard 11's table sits mid-file, so the rows land here by the bank's convention for a mid-file shard. Held as `docs/arcs/parts/shrednet-SN17.md` §16 states.

| class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|
| unrequested data kept beside requested data | 349 (`:307`) | go-bitswap #21 and #24, GOBS24:39; libtorrent keeps it, LTPEERCONN:2749, :3001 | construction: a part is accepted only from its entry's link and at its cursor, every other part dropped and counted before a byte of it is kept (`docs/arcs/parts/shrednet-SN17.md:236`) |
| unrequested data sent as a flood | 400 (`:345`) | GOBS577:85, GOBS577C:313 | construction: a drop is a lookup and a count, nothing kept; limit: no ban for unrequested data, as in all three (FD-249 item 5(b)); the link's fixed schedule caps the rate (`E347`) |
| asks queued at a holder without bound | 770 (`:622`), 400 (`:345`) | CVE-2023-25568, GHSABOXOBS:7; LTSETTINGS:258 | construction: the holder keeps no give in progress, and an ask heard while the connection's source holds 16 puts nothing, counted (`docs/arcs/parts/shrednet-SN17.md:242-243`) |
| a holder whose give failed the check asked again | 345 (`:303`), 799 (`:651`) | LTTORRENT:4771-4774, :4839-4851; LTSMARTBAN:225-248 | construction for integrity: the give ends `mc-mismatch`, never accepted; construction for the retry, by design and not built: the program hands the router the route it followed and `hop-table-fail` records it, so no router offers that way again for the record's life (`docs/arcs/parts/shrednet-SN18.md` §19, `E381`); limit: the record ends with its link (§19 item 3). ⚑ *Said until 2026-11-22: "limit until `shrednet/SN18` carries the router's record of the failed way, each fetch routed to the liar's way denied again" (`docs/arcs/parts/shrednet-SN17.md:246`)* |

### Shard 11, continued: the router's record of a failed give · **swept by `shrednet/SN18`'s revisit SN-62 (2026-11-22), minted `E381`, not built**

Four classes the record itself opens, found by SN-62 against SN-60's list (`docs/arcs/parts/shrednet-SN17.md:1333-1355`) and FD-249's libtorrent pins. The record is keyed by a link id, every mark on a one-step stream or tether route and the asked mark on a route of several hops, in a bounded room; ⚑ on a bus by the link id and the answering member's view, every mark, ending with that view (`docs/arcs/parts/shrednet-SN18.md` §23; the bank's end). Held as `docs/arcs/parts/shrednet-SN18.md` §19 states. ⚑ *Said until 2026-11-23: "the asked mark on a bus or a route of several hops"*

| class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|
| one source filling the record room to crowd out later records | 770 (`:622`) | KADEMLIA02:193 (FD-247) | construction: `hop-fail-room` of live records, closed links' records dropped first, a record past it refused and every standing record kept; a full room refuses no service, a later lie costing one retry (`docs/arcs/parts/shrednet-SN18.md` §19 item 4) |
| a forged part on an unsealed link causing a record against an honest neighbour | 924 (`:696`), 345 (`:303`) | none pinned | limit until `shrednet/SN30` seals frames: on a one-step route the record denies the neighbour every value until its link closes, outlasting the forger (§19 item 6) |
| a liar clearing its record by closing its own link | 799 (`:651`) | LTTORRENT:2216-2219, :4863-4864, :7352-7354 (an address ban kept across restarts, the departure) | limit: one failed fetch per link life, each a retry; a tether's relinks paced by `shrednet/SN29` question 7 (`docs/arcs/parts/shrednet-SN29.md:299`); a record follows a key-bound party only by `shrednet/SN33`'s upgrade (§19 item 3) |
| a far holder on a route of several hops denying this node's honest neighbour | 346 (`:304`) | LTTORRENT:4771-4774 (the sole-sender test, which a route of several hops fails) | construction: such a route records its first link for the asked mark alone (§19 item 2). ⚑ *Said until 2026-11-23: "as a bus does"; a bus records the answering view (§23)* |

### Shard 4, continued: a persisted record its holder writes, parsed by a verifier with no key and then with one · **swept by `crypto-primitives/K63`'s design (2026-11-22), not minted**

The position `crypto-primitives/K63` designs: `key-custody/KC74`'s audit record, one store its holder writes and anyone holding the bytes can edit, read back by `log-scan` under an exact bound from a custody-sealed state (the writer's reopen, the keyed verify) or a lower bound from a head an outside holder kept (`extends`). The store is an 8 B little-endian identity, then per entry a 2 B little-endian length, at least the seal's minimum plus one and at most 4096 B, and the sealed entry; no position, link or tag is stored, each recomputed. The sealed state is 128 B and the head 80 B, both fixed. Swept in session by the design run, `docs/arcs/parts/crypto-primitives-K63.md:1007-1061` (§9.3), with the layouts at `:834-911` and the parser's fourteen refusals at `:913-1005`. H holds the store and no key; C is a captor at time t holding the step secret, the custody key and the store. `lib/crypto/record.chiral` does not exist, so the state column is omitted. Shard 4's table sits mid-file, so the rows land here by the bank's convention for a mid-file shard.

**The record's position, added by the design's audit** (`docs/arcs/parts/crypto-primitives-K63.md:770-773`). The seventeen rows of the record's own position stay in the design's §7 table (`:617-633`).

| class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|
| an entry appended outside the writer by a holder of an old step secret | 345 (`:303`) | §8's sweep, a holder of `A_j` derives every key from `j` | construction for the reopen: the record runs past the sealed `n`, `fork at n+1`; limit from `j`: entries after a capture |
| an older sealed state written back over the current one, the record kept | 294 (`:254`) | §8's sweep | construction for the reopen: the record runs past the state's `n`; against C as the rollback row |

**The frame read.** Rows 1 to 32 carry the parcel decoder's (`:326-354`), its continuation's (`:463-470`) and the length-prefixed record's (`:560-569`) classes, with the brief's named cases split out; rows 33 to 36 are new to the position.

| # | class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|---|
| 1 | input not validated before use | 20 (`:12`) | `:332` | construction: `log-scan` is the one way from the store's bytes to spans, every length judged before its span exists; gate: totality |
| 2 | syntactically invalid input accepted | 1286 (`:874`), 228 (`:197`) | `:333` | construction: an 8 B header and frames of an in-range 2 B length and that many bytes, ending at the store's end; anything else a named arm |
| 3 | fields inconsistent with each other | 1288 (`:876`), 240 (`:209`) | `:334` | construction: the header's, the sealed state's and the head's identity each equal to the caller's; each length within the bytes after it |
| 4 | two encodings of one entry; validated before canonicalized | 180 (`:156`) | `:335` | construction: one spelling per number, no optional field, no padding, one deterministic seal per key; gate: round trip both ways |
| 5 | untrusted data deserialized into arbitrary objects | 502 (`:432`), 1287 (`:875`) | `:336` | construction: no byte selects a type; the body is opened at the label the verifier names |
| 6 | a field that selects a code path before authentication | 807 (`:655`) | the brief | construction: two kinds of stored number, an identity compared for equality and a length sizing one span; profile, step period, label and tag width are the verifier's |
| 7 | uncontrolled recursion | 674 (`:575`) | `:337` | construction: no nesting |
| 8 | data amplification | 409 (`:354`) | `:338` | construction: no compression or expansion |
| 9 | recursive entity expansion | 776 (`:628`) | `:339` | construction: no references |
| 10 | read past the input: a length larger than the remaining store | 125 (`:108`), 126 (`:109`), 805 (`:653`) | `:340` | construction by order: the length tested against the remaining bytes before any byte it covers is read; the structural pass reads no body; gate and a mutant dropping the test |
| 11 | a frame cut mid-field | 125 (`:108`), 1286 (`:874`) | the brief | construction: a cut in the header, a length field or a body is its own refusal at its frame; gate: a three-frame store cut at every offset |
| 12 | length zero, and any length below the seal's minimum | 130 (`:113`), 1284 (`:872`) | the brief | construction: refused below the seal's minimum plus one, the writer refusing by the same predicate; gate at 0, the minimum and the minimum plus one |
| 13 | a length at the ceiling and one over | 130 (`:113`), 1284 (`:872`) | the brief; `:566` | construction: the ceiling tested before the remaining-bytes test; gate at 4096 and 4097, each with and without the bytes behind it; a mutant swapping the tests |
| 14 | a length field inconsistent with the data | 130 (`:113`) | `:341`, `:566` | construction: the length is the frame's only free number, the store must end at a frame boundary, so a wrong length shows as a later refusal or, keyed, a failed seal |
| 15 | a quantity read from the input: a frame count that disagrees with the sealed `n` | 1284 (`:872`) | `:342` | construction: under an exact bound fewer frames is `short of head` and more is `fork at n+1`, the walk stopping at n + 1; `n` read only from an authenticated state or a checked head |
| 16 | an index or offset read from the input | 1285 (`:873`) | `:343` | construction: no field indexes anything; offsets are running sums of judged lengths |
| 17 | integer overflow in offset arithmetic | 190 (`:165`) | `:344`, `:567` | construction: subtractions on checked operands, the one sum formed after its bound, no product of n and a width, at any length below 2^63 |
| 18 | wrong byte order | 198 (`:173`) | `:345` | gate: golden files with an asymmetric value in every multi-byte field; a big-endian mutant |
| 19 | trailing bytes after the last frame | 349 (`:307`) | `:346` | construction: the walk ends exactly at the store's end; trailing bytes are judged as frame n + 1 |
| 20 | two readers of one layout disagree | 436 (`:376`), 115 (`:98`) | `:347` | construction: one module writes and reads every layout from one width table, and nothing derived is stored; gate: the store is the record module's one-field type, entered from storage's bytes with no parse and left by one byte exit, and a census over the resolved blob names every def outside the module that cases its constructor or calls that exit, red on any caller off a list the SPEC fixes (the holder's write to storage); a data flow over plain `Bytes` is beyond any census over a blob, which is why the store takes a type (`docs/arcs/parts/crypto-primitives-K63.md:1037`; `PRB-236`'s grep against a parser); construction once `enforcement/N54` keeps the type's constructor |
| 21 | authenticity not verified | 345 (`:303`), 347 (`:305`) | `:348` | construction under the keyed verify, the seals and the aggregate; the keyless passes hold against H only through the custody-sealed link or a held head; limits as the design's §7 table |
| 22 | a frame read at a weaker form than written | 757 (`:610`) | `:349` | construction: no form byte; the step period is the verifier's profile |
| 23 | frames replayed from an older copy of the store | 294 (`:254`) | `:350` | limit: the record's rollback rows; an older copy is a valid prefix |
| 24 | decode cost driven by the writer: many small frames | 400 (`:345`), 1050 (`:724`) | `:351` | construction: one 2 B read and six compares per frame, the end test and five tests (`docs/arcs/parts/crypto-primitives-K63.md:975`, `:1182-1183`), one permutation call per 19 B stored at worst, at most n + 1 frames under an exact bound; limit under a lower bound: linear in the store, its size `KC74`'s |
| 25 | memory allocated from a length the input names | 789 (`:641`), 770 (`:622`) | `:568` | construction: nothing sized by a length before both length tests; the digest input copy at most 4169 B |
| 26 | memory kept per frame by the passes | 400 (`:345`), 770 (`:622`) | the arena row (`:319`) | limit: the bump arena keeps each frame's digest input and output, at most 4233 B per frame; a region per frame, once `E82` builds (`:78`) |
| 27 | a size claimed by one party drawing a fetch from another | 406 (`:351`), 405 (`:350`) | `:569` | construction under an exact bound: nothing past frame n + 1 is read; limit: a copy's transport and cap are `KC74`'s |
| 28 | a value read as another kind | 843 (`:678`) | `:352` | construction: the body received at the label the verifier names, by `E244`'s receive exit's length rule |
| 29 | a decode branch timed to reveal content | 208 (`:182`) | `:353` | construction in source: the keyless passes branch on public bytes; the tag compare `E244`'s; limit below source, `K54` |
| 30 | a malformed frame crashing the reader | 617 (`:529`), 248 (`:216`) | `:354` | construction: the scan and the fixed reads total, an arm per refusal |
| 31 | padding filled from memory not cleared | 212 (`:186`), 226 (`:196`) | `:469` | construction: no padding; the writer emits exactly the length and the seal's output through a builder sealed at its cursor (`:71-72`) |
| 32 | a field or padding used as a storage channel | 515 (`:441`) | `:470` | construction against H; limit: entries written after a capture |
| 33 | another record's store presented whole | 345 (`:303`) | new | construction: the header's identity compared before any length is read |
| 34 | a crash-torn append read as data | 754 (`:607`) | new | construction: the frame lands before the sealed state, so a crash leaves a tail past the sealed `n` and a cut by H leaves fewer than `n` frames, `short of head`. A torn tail and a tail H appended look alike and neither enters the record: the reader reports it at n + 1 with frames 1 to n checked by every stage that ran and their spans returned, and whether the writer cuts the tail and goes on or stops for full handling is the profile's (`docs/arcs/parts/crypto-primitives-K63.md:1051`, `:920`, `:945`; `records/author-calls.md:612`). Limit: a power loss persisting the state before the frame, until a sync crossing orders the two writes, `sys-face/SF21` (`docs/arcs/parts/crypto-primitives-K63.md:581`) |
| 35 | the sealed state's bytes | 20 (`:12`), 1286 (`:874`) | new | construction: read only after `KC81`'s open authenticates the carrier, then exactly 128 B, identity and `n` checked; the carrier's parse `KC81`'s |
| 36 | a head from an outside holder | 20 (`:12`), 345 (`:303`) | new | construction: exactly 80 B, identity and `n` checked; a head past the store reads `short of head`, a differing link `fork at m`; limit: a forged head is its holder's, `KC74` through T1 |

Two classes go to [[bug-classes]], each as a sharpening of the row it extends (`docs/arcs/parts/crypto-primitives-K63.md:1061`). Row 34's is the persisted-write case of "malformed structure, or a physical condition, mishandled" (`docs/definitions/bug-classes.md:515`, CWE-228 and CWE-1384), and what it adds is the commit point that tells a crash's tail from a cut. Row 6's, a field that selects a code path before authentication, is absent as itself, and the register's downgrade row (`docs/definitions/bug-classes.md:661`, CWE-757) is its case where the path selected is a weaker form; it takes a row of its own at the register's end. The two-readers class is at `docs/definitions/bug-classes.md:660`.

### Shard 11, continued: a bus record keyed by the answering member's view · **swept by `shrednet/SN18`'s revisit SN-80 (2026-11-23), minted `E381`, not built**

Six classes the bus record opens once it is keyed by the member that answered, by the ruling at `records/author-calls.md:833` and FD-258 (`records/findings.md:7076`). A bus member writes only its own pool, so `Heard`'s `peer` names the member whose frames these were; the record is keyed by the bus link id and that view id, every mark, read at the asker's hear, ending with the view. Held as `docs/arcs/parts/shrednet-SN18.md` §23 states.

| class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|
| one member's lie charged to every member of a bus | 346 (`:304`) | BTCNETPROC29:4916-4917 (a shared address not discouraged) | construction: the record keyed by the answering view and read at the asker's hear, so no router denies the bus and honest members serve (§23 items 1, 2) |
| an honest member framed by a record on silence, delay, staleness or another member's parts | 345 (`:303`), 346 (`:304`) | PEERREVIEW07:64, :117; GOSSIPSUB11:536 | construction: written only on `mc-mismatch` of parts one view served, attribution from the pool's one writer (`E349`) (§23 item 4) |
| a departed member's record falling on a newcomer under a reissued view id | 672 (`:573`) | SEL4MAN:3929-3930 (badge reuse needs its sends cancelled) | owed by `E357`: no view id issued twice; `E381`'s Step 0 stops without it (§23 item 3) |
| a lie and a leave filling the record room with records of closed views | 770 (`:622`) | none pinned | construction: a view not live is never recorded, and closed views are dropped before the room test (§23 item 3) |
| a liar shedding its record by rejoining under a fresh view | 799 (`:651`) | GOSSIPSUB11:212-213 (scores retained across a disconnect); BTCBANMAN29:47-50 | limit: one lie per view life, each a retry, paced by `E357`'s owed join pace; a record follows a member across views only by `shrednet/SN33`'s key (§23 item 6) |
| a member holding an asker's entry with one part to keep honest answers out | 400 (`:345`) | none pinned | construction, by design and not built: one view's parts per entry, its lane; a lane silent for its bound shed for a spare view that answered offset 0, which re-reads from offset 0 in the same entry, and the silent view suspected for later entries, so the hold costs one bound per view life (`docs/arcs/parts/shrednet-SN17.md` §21; `E391` SPEC §17, R5). ⚑ *Said until 2026-11-23: "owed to `E391`'s revisit: one view's parts per entry, kept per view until one view's parts complete (§23 owed item 2)"* |

### Shard 11, continued: an asker's entry on a bus, one lane and its spares · **swept by `shrednet/SN17`'s revisit SN-82 (2026-11-23), minted `E391`, not built**

Five classes the asker opens once an entry on a bus joins one view's parts, by the ruling at `records/author-calls.md:833` as SN-80 and SN-81 carry it. Asks on a bus reach every member, and every member holding the value answers. The entry's lane is the first view whose part at offset 0 arrives; every other such view is a spare, kept as its id; a lying lane is recorded by its view and a spare re-reads; a lane silent for its bound is shed for the entry and suspected. Held as `docs/arcs/parts/shrednet-SN17.md` §21 states, gated by `E391`'s SPEC §17.

| class | CWE (`CVCWECSV`) | source | held by |
|---|---|---|---|
| a fast member's answers moving an entry's window past an honest member's source depth, so its parts drop and its lane cannot complete | 400 (`:345`) | none pinned (design §21, shape S2 (a)) | construction: one lane, the window following its member alone; a spare's dropped answers cost nothing, since a promoted spare re-reads from offset 0 at its own pace (§21 (e)) |
| spares and suspects held per view | 770 (`:622`) | none pinned | construction: a view id each, dropped at promotion and pruned at `asker-expire` when `hop-table-view-live` answers the view closed; limit: bounded by the bus's live views, which no room bounds (`E357` SPEC residue 3) |
| a suspicion holding an honest member back | 346 (`:304`) | PEERREVIEW07:46, :117 (a suspicion withdrawn once the node answers) | construction: written only on silence while a spare stood ready, ordering lanes and refusing none, withdrawn when its view's lane passes, ended with the view; no router reads it (§21 (g)) |
| a member pacing its lane at the bound's floor | 400 (`:345`) | none pinned | limit until `shrednet/SN32`: a member answering each ask just inside the bound holds 16 parts per bound, the slowest pace an honest holder is admitted, is never shed, and is judged when its parts complete (§21) |
| views racing for an entry's lane, each to stall or lie | 799 (`:651`) | LTSETTINGSH:453-458 (parole: a peer of a failed piece held to whole pieces alone) | limit: each costs one bound once per view life, then suspected, or one re-read per lie, then recorded and passed by; a later view enrolls behind; fresh views at `E357`'s join pace; `shrednet/SN33`'s key (§21) |
