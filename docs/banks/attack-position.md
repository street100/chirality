---
node: banks/attack-position
layer: bank
tier: depth
related: [banks/INDEX, banks/text, banks/memory, banks/port, bug-classes, records/findings]
status: draft
updated: 2026-11-18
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

### Shard 8: a program nobody trusted, run against gates · **swept (2026-11-08)**

The position the author's ruling at `records/author-calls.md:758` opens: code whose source is not trusted (a plugin, model-written code, a peer's program) run under fuel (`enforcement/N74`) and an empty or named effect row, and asked everything one would want to know about a program one did not write (`enforcement/N75`, *"gates that test arbitrary programs for all the things you would want to know about a program you dont know about but can run against gates"*). Researched inline, `records/findings.md` FD-175. Two classes fall out of the port boundary and are not this shard's: code that skipped its producer's type system fails the receiver's checker, and bytes ill-typed at the port fail its verify ([[category-bridge]] `:40-43`, `:66-70`; Necula's proof-carrying code, FD-175 §1). What remains is a program that is well typed and still hostile, or whose cost or behaviour no static check reaches.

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
| the kernel writes a signal frame holding the registers to the user stack | 212 (`:186`) | unpinned: Linux's refusal of a handler without `SA_RESTORER` (`signal_64.c:171-173`, fetched in `LE54` §2) and the forced `SIGSEGV` on a failed frame setup, owed one `FD` row (`LE55` §7) | no handler is ever entered (`lib/lowering/tal/sys.chiral:723-737`) | construction, by the kernel's refusal; a refined handler type is owed by `LE54` §7 |
| a forked child holds a second copy of a live secret | 669 (`:570`) | | `fork` is a hand call (`sys.chiral:454-460`) | gate: V3 at the call; V4 refuses a duplicating syscall with a labelled value live |

Merged, 2026-11-18: a released heap secret read later (226, 244) is Shard 5's row at `:120` and Shard 1's at `:78`, noted at `:120`; a core dump or debugger reading registers (528), secret pages swapped or hibernated (591) and a hardware observer reading a register (1300, 1239) are Shard 10's. Five classes here are absent from [[bug-classes]] by name (`LE55` §5e): a program store of a register-resident secret, ALU scratch residue, the physical register left after an architectural zero, a label dropped below the type, and a flag the zero idiom leaves undefined.

### Shard 10: the process image read from outside · **swept by `lowering-and-emit/LE58`'s design (2026-11-18), not minted**

The position `LE58` takes (`docs/arcs/parts/lowering-and-emit-LE58.md` §5f): a running process's registers and pages read by another party, through a core dump, `ptrace`, `/proc/<pid>/mem`, `process_vm_readv`, a performance sampler, swap or hibernation, and the program's own seal at its entry that refuses them. Assembled from FD-131 (`records/findings.md:4340`), FD-169 (`:5429`), FD-175 (`:5586`), FD-190, FD-191, the pinned CWE view and probes p1 to p7 (archived at `records/probes/session-5ac3cc62-le58.tar.xz`). The kernel's documentation for these paths was fetched unpinned: `PR_SET_DUMPABLE.2const`, `core.5`, `proc_sys_fs.5`, `proc_pid_mem.5`, `proc_pid_syscall.5`, `process_vm_readv.2`, `perf_event_open.2`, `mlock.2`, `memfd_secret.2`, `proc_pid_status.5`, with OpenSSH's `platform-tracing.c` and `ssh-agent.c` and GnuPG's `common/sysutils.c`, all owed one `FD` row (`LE58` §7). Only the ptrace access check is pinned (`TRCPTRACE`, under FD-169). The PG and X rows below are `LE58`'s obligations and gate rows (§5b).

| class | CWE (`CVCWECSV`) | source | today | held by |
|---|---|---|---|---|
| a core dump exposes registers and pages | 528 (`:450`) | p4; `core.5` and `proc_sys_fs.5` unpinned; which register notes a dump writes unread, owed | dumpable 1, a core written (p4) | gate: PG6 step 1, row X3 with its mutant; root's dump under `suid_dumpable` 2 a limit |
| a debugger reads the registers and memory of a running process | 200 (`:174`), 668 (`:569`) | `TRCPTRACE:2685-2693`: the access check denies a caller without `CAP_SYS_PTRACE` when the target is not dumpable; p1, p2 | attach succeeds at the same uid (p1) | gate: PG6 step 1, row X1 |
| a tracer attached before the process protects itself | 668 (`:569`) | p3; `PR_SET_DUMPABLE.2const` unpinned | the attachment survives the `prctl` (p3) | gate: PG6 step 2, row X4 |
| a proc file or `process_vm_readv` reads another process's memory or registers | 200 (`:174`), 497 (`:427`) | `TRCPTRACE:2640-2648`; `proc_pid_mem.5`, `proc_pid_syscall.5`, `process_vm_readv.2` unpinned | open (p1) | gate: PG6 step 1, row X2 |
| a performance sampler reads user registers | 200 (`:174`) | `perf_event_open.2` unpinned | per-pid by the access check; CPU-wide by `perf_event_paranoid` | gate: PG6 steps 1 and 3, row X6 |
| a secret stored in memory that is not locked, paged to swap | 591 (`:506`) | p6; `mlock.2` unpinned | every virtual register has a slot today (`lib/lowering/x64/mach.chiral:7-9`) | type: `E336` keeps `reg` words out of the program's pages; gate: PG4 refuses `mem`; `key-custody/KC89` under `memory` |
| a power-state transition writes RAM and registers to disk | 1272 (`:860`) | p7 (hibernation cannot run in this VM); `memfd_secret.2` unpinned; whether a frozen task's registers reach the image, and whether `secretmem`'s user count follows the file description, unread and owed | no inhibition | gate: PG6 step 4, row X5; a limit where the declaration is `open` |
| a process undoes its own protection by a credential or `prctl` call | 270 (`:232`) | | no such crossing registered | gate: PG5 (c), row C3 |
| a process hands its own memory out by a descriptor | 669 (`:570`) | | `nb-sys-send-fd` registered (`lib/lowering/tal/target-linux.manifest:40`) | type for `reg` words; PG4 for `mem`; a limit for the program's own effect |
| a privileged observer, firmware, a probe on the die, or hardware reading a register | 1300 (`:888`), 1191 (`:809`), 1239 (`:827`) | | below the language | limit, `key-custody/KC95` |
| the protection skipped on a host it cannot inspect | 276 (`:237`) | | none | gate: PG6 fails closed, rows X4 and X7 |

Merged, 2026-11-18: one exit code carrying two causes (393, 252) is Shard 7's row at `:236`, noted there; the kernel's register copy at an entry (316) is Shard 9's. Three classes here are absent from [[bug-classes]] by name (`LE58` §5f): a tracer attached before the process protects itself, a process undoing its own protection, and a power-state transition writing a secret's registers to disk.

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
| a shared file the sender shrinks after the receiver maps it, the receiver's next touch dying of `SIGBUS` | 367, 400 | | `shrednet/SN4`: the `F_SEAL_SHRINK` bit read before the size, refused otherwise |
| a size read before the guarantee that holds it (check before seal) | 367 | | `shrednet/SN4`: the order kind, seals, size, map |
| pages a sealed sender withdraws by punching a hole, refaulted from an exhausted pool (hugetlbfs) | 400 | a sealed hugetlb memfd still faults `SIGBUS` after a punch (`SN4` probes) | `shrednet/SN4`: every file system but tmpfs refused |
| the mapped size chosen by the peer | 770 | | `shrednet/SN4`: `n` is the receiver's; the peer's `st_size` is compared, never used as a length |
| a peer adding a seal after the hand-off to refuse a third party's map | 400 | | `shrednet/SN4`: the creator seals `F_SEAL_SEAL` at birth |
| a pool's memfd inherited across `exec` | 403 | PRB-230: both memfd callers pass flags 0 | `shrednet/SN4` for `pool-create`; the exec path `sys-face/SF12` |
| a peer-written offset driving a fatal bounds check, so any peer can end the receiver | 617, 400 | | open: `memory-discipline/M15`; the raw arms exit by design today |

### Shard 4, the parcel decoder: a fixed-length frame from a neighbour · **swept (2026-11-19)**

The position `shrednet/SN10` (`E354`) designs: `dec-parcel` reading an untrusted byte string fixed in length by the link's pair. Swept in session by its design run, `docs/arcs/parts/shrednet-SN10.md` §The position; the state column is omitted because `lib/protocol/shrednet/` does not exist yet.

| class | CWE (`CVCWECSV`) | held by, in `E354` |
|---|---|---|
| input not validated before use | 20 (`:12`) | construction: `dec-parcel` is the one way from `Bytes` to a `Parcel`, and every byte is judged before the value exists (decision 10); gate D1 to D4 |
| syntactically invalid input accepted | 1286 (`:874`), 228 (`:197`) | construction: the language is every string of exactly `L` bytes with zero crypto fields, no delimiters, no optional parts; anything else is a named refusal arm, never a trap (errors as values); gate D1, D3 |
| fields inconsistent with each other | 1288 (`:876`), 240 (`:209`) | construction: no byte depends on another (no length, count or kind field, decision 9). Route consistency, a delivery followed by links, is no judgment the secure decoder could make over later slots, so it stays a reader's: a pad at slot 0 reads idle and drops (decision 3, `SN19`) |
| validated before canonicalized | 180 (`:156`) | construction: no canonicalization step exists. Each field has one encoding (decision 3's bijection, decision 8's zeros), so RT2 holds and two byte strings never decode to one parcel; gate G4, D4, mutant K2 |
| untrusted data deserialized into arbitrary objects | 502 (`:432`), 1287 (`:875`) | construction: no byte selects a type or a constructor beyond `SlotId`'s three arms; the parcel's type is fixed by the link's pair and the module's form |
| uncontrolled recursion | 674 (`:575`) | construction: no nesting; the slot walk is bounded by `h`, which is 8 or 3 after the row test |
| data amplification | 409 (`:354`) | construction: no compression and no expansion; the value holds the input's bytes and nothing more. Compression is `K48`'s, inside the seal (`SN36`) |
| recursive entity expansion | 776 (`:628`) | construction: no references or entities in the format |
| read past the input | 125 (`:108`), 126 (`:109`), 805 (`:653`) | gate: `bget` and `unpack-u16` answer past the end with no trap (B2; `docs/definitions/bug-classes.md:54`), so the order in decision 10 carries it: the exact length is tested before any read and every offset is below `parcel-length n h`. Rows D1, mutant K1 (an unchecked 0-byte input decodes as an idle parcel). The trap that would make the order a second line is `bug-classes.md:54`'s owner's |
| a length field inconsistent with the data | 130 (`:113`) | construction: no length field; the content length inside the payload is `SN17`'s and `SN47`'s, which inherit this row |
| a quantity or count read from the input | 1284 (`:872`) | construction: `h` and `n` come from the link at `w` (decision 10) |
| an index or offset read from the input | 1285 (`:873`) | type: the slot-0 id indexes the hop's links and is refined to 1 to 65534 (R5); the lookup and an unknown id are `SN19`'s. A slot index in code is `arr-get`'s refinement (R3) |
| offset arithmetic overflow | 190 (`:165`) | construction by order: the pair is tested a row before `parcel-length` is computed, so no offset exceeds 2400; gate D2 at `(2^40, 8)` |
| wrong byte order | 198 (`:173`) | gate: little-endian by decision 2, fixed by the golden files with the asymmetric id 258; mutant K3 |
| trailing data accepted with the frame | 349 (`:307`) | construction: length equality, never a minimum; gate D1 at `L + 1`, mutant K5 |
| two readers of one frame disagree | 436 (`:376`), 115 (`:98`) | construction: one decoder; the views, forwarding and the outbox read the decoded `Parcel` and never the bytes (decision 18). The accepted set is finite, so the agreement LangSec asks of two parsers (`LSCALI23:11`) is decidable by enumeration had a second existed |
| authenticity not verified | 345 (`:303`), 347 (`:305`) | limit, carried in the type: the `insecure` form verifies nothing, and requirement 5's seat fixture refuses an insecure parcel where `secure` is named (`shrednet/SN44`, `docs/arcs/shrednet-arc.md:212`); `SN30` fills the checks |
| a frame read at a weaker form than written | 757 (`:610`) | construction: the form is the link's type and never a byte (decision 9); the insecure decoder refuses a nonzero check or tag (decision 8), so a sealed frame never reads as an insecure one, and `SN30`'s decoder fails a zero tag; gate D3 |
| a replayed frame accepted | 294 (`:254`) | limit until `SN19`'s replay cache (decision 19); in the insecure form the cache keys a readable slot |
| decode cost driven by the sender | 400 (`:345`) | construction: decode is linear in a length fixed by the pair, at most 2400 B, with no allocation chosen by content; the rate of frames is `SN7`'s read budget per link per wake (`shrednet-SN9.md` §What the call fixes for `SN7`, item 5) |
| an idle, pad or delivery slot read as a link | 843 (`:678`) | type: `SlotId`'s three arms; a parcel at one pair cannot sit at another's seat (L1, R2) |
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
