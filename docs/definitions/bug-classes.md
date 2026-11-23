---
node: bug-classes
layer: foundation
related: [goals/enforcement, decisions/decision-full-enforcement, status-ledger, totality, open-edges, tal-spec]
status: current
updated: 2026-11-19
---

# Bug classes: the coverage list

The long road. Every class of failure that is not you reasoning wrong, what
would have to exist for the language to say it, and whether that exists today. Maintainability is outside it, as the author ruled 2026-10-03: *"maintainability is a methodology and bookkeeping and readibility problem so all that's relevant to bug classes would be like, error feedback upgrades and tools in chirality that replace git"*. Those two enter as classes, under `## Classes found 2026-10-03, by the coverage map`.

The bet is that everything can be expressed. That makes this a mechanical job.
A class can be given a way to be said, and once it can be said the checker can
refuse it. Work through the classes until what is left is a mismatch between
your specification and your intent.

Adding a class with no element is expected. The catalog was never going to cover
everything, and a row here with a blank element column is honest about being
unscoped.

## How to read a row
⚑ **2026-10-03: the `crypto` cell**, on the author's ruling of that date (queue CI16), serving queue RE1's two-axis rule: every forgeability class is handled by a type rule and a typed cryptographic check beside it. The cell gives the primitive (seal, tag, keyed mark, register key, signature), the level (memory, storage, wire, code, cache, verdict, ceremony) and the state (owed, designed, built), or reads `none needed` with its reason. A site id in parentheses is the row of `.planning/ENCRYPTION-MAP.md` §The map that serves the class, M1 to M10, W1 to W8, S1 to S3, B1 to B3; `no site` says none does. No cell reads built: the working seal and tag, ChaCha20-Poly1305 at `lib/crypto/chacha.chiral` and `lib/crypto/poly1305.chiral`, are reached only by `tools/test/crypto.sh` and `tools/bench/crypto-kernel.sh`, and every `crypto-primitives` row a cell names is `open`. The cascade cells:
| cell | the row has it when |
|---|---|
| **J** | a `Judg` or `Reason` constructor in `lib/typing/diag.chiral` can say the class |
| **R** | a rule refuses the class, at the `file:line` the cell names |
| **C** | the rule sits in the import closure of `prog/compiler.prog` and the shipping compile calls it |
| **P**, **N** | a positive fixture passes, and a negative fixture is refused with the expected judgment |
| **G** | a phase `tools/test/run-tests.sh` dispatches runs **P** and **N** |
| **M** | a named mutant of the rule runs, and **G** goes red under it |

⚑ **Cells run in build order.** R without C is SEEDED, C without G IMPLEMENTED,
and G over N ENFORCED; full enforcement adds J and M. `next` is the first cell
missing and `owner` builds it. [[goals/enforcement]] quantifies over this list
([[decisions/decision-full-enforcement]]); `## The cascade` gives the sources.

⚑ **2026-10-03: ENFORCED needs M**, on the author's ruling at
`records/author-calls.md:549`: a gate with no run mutant is the basic layer and no trust sign.
G over N is GATED, UNPROVEN. ENFORCED is G over N with M, the rule's derived
mutant set run and killed, which [[arcs/enforcement-arc]] row `N49` derives.
Until `N49` runs, M reads `yes` on a named mutant of the rule that runs in a
dispatched phase. Full enforcement adds J. [[status-ledger]] §The four rungs
carries the split.

## Memory and ownership

| class | how it gets said | J | R | C | P | N | G | M | rung | next | owner | crypto |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| use-after-free, double-free | quantities on binders, 0 erased, 1 used once, ω free | yes, `r-usage` and `r-linear` (`diag.chiral:129`, `:131`) | part. Binders refuse at `kernel.chiral:645`, `:657` and `:1197`. A minted `Fd` captured by a returned closure is closed twice and checks (PRB-101). ⚑ *2026-11-06: a call result at an ω seat closes one `Fd` twice with no closure (`tools/test/samples/punch/reject_unbound_linear_used_twice.prog`, `checker-core/CK20`), and a wildcard arm drops a linear sum's fields (`reject_wildcard_arm_drops_linear.prog`, `reject_wildcard_arm_drops_pool.prog`, `checker-core/CK32`).* | yes | yes, `check-cli.sh:60-66` | yes, `check-cli.sh:69`. Four `e124`, `e126` and `e170` rejects refuse and no phase runs them | yes, phases 3 and 6 | yes, `qfits-q1-accepts-all` (`check-cli.sh:149`), `strip-binder-off` and `close-binder-off` (`linear-mint.sh:489`, `:498`) | ENFORCED for binders | R, the closure capture | `checker-core/CK20` | none needed: the program's own lifetime, and nothing crosses a party |
| null deref | sums, with no null in the language | n-a | by construction for sums. An extern re-typed over a prim breaks it: `(extern str-len (-> I64 I64))` then `(str-len 0)` exits 139 | n-a | n-a | no | no | no | by construction, broken through FFI | R, extern signature agreement | `enforcement/N28`, extern signature agreement, beside `N27`. ⚑ *Read `E75, held by no arc (UNS-26)` until 2026-10-03; `enforcement/N28` holds the class (`docs/arcs/enforcement-arc.md:582`), unminted* | none needed: sums close it; the FFI route is `:87`'s |
| aliasing, shared mutation | linear binders, plus the `(memory linear)` / `(memory region)` profile clause | yes, `r-usage`, `r-linear`, `jg-linear-field` (`diag.chiral:107`), `jg-linear-field-decl` (`:113`) | part. Binders, `kernel.chiral:1041`, `loader.chiral:542`. `Bytes` is immutable and mutation goes through linear `Pool`. `adopt-fd` mints two `Fd`s for one descriptor (`fd.port:32`). ⚑ *2026-11-06: a partial application over a linear argument bound at ω is applied twice, and a type variable at ω takes a linear type (`tools/test/samples/punch/reject_partial_app_bound_omega.prog`, `reject_unbound_linear_drop_at_omega.prog`, `checker-core/CK20`).* | part. `mem-linear`, `mem-region` and `arena` have no importer | yes | part. The two `e106` field rejects refuse and no phase runs them | part. Phase 6; phase 4 gates only the clause's parse | part. None for the field rule | ENFORCED for binders, IMPLEMENTED for fields. ⚑ *2026-10-03, re-read under the ruling at `records/author-calls.md:549`: M's `part` is the field rule, and the binders carry `strip-binder-off` and `close-binder-off` (`linear-mint.sh:489`, `:498`), run in phase 6.* | R, `adopt-fd` and closure capture | `checker-core/CK20`, `CK15` (E8); `memory-discipline/M6`, `M8`, `M9` | none needed: the program's own sharing; `adopt-fd`'s second `Fd` is `:402`'s |
| an access leaves its buffer, the overread and overwrite half | a trap on every access path: an out-of-range access stops the program and never returns a wrong value (`records/author-calls.md:96`, `:97`) | n-a. Held at run time; saying it at compile time is the next row | no. `str-sub`, `bget` and `bslice` read past their buffers, declared bare at `prelude.chiral:83`, `:97-98`; `bget` reads at its inline `n-bget` (`tal/erase.chiral:272-274`); `bover` reads an unchecked `Pix` (PRB-110). ⚑ *2026-11-06: `nb-i64s` (`tal/bytes.chiral:294`) writes below its cell without end for `INT_MIN` and exits 139 (`tools/test/samples/punch/runs_i64str_int_min_segv.prog`, `substrate-floor/SU19`, PRB-78).* ⚑ *2026-11-08: `E259`'s `bbuf-put` (`lib/memory/buf.chiral:60`) writes past its cell at an index every refinement proved, through a length the checker reads twice as one, exit 65 (PRB-147). The route is the checker's and `:449` holds it.* ⚑ *2026-11-08: an overwrite that lands in an adjacent freed value cell rewrites allocator metadata, CWE-122 (`.planning/sources/CVCWECSV.txt:105`, `records/findings.md` FD-167 §2). At `HEAD` the bump arena keeps none in a cell: `heapptr` and `heapend` are globals and a value cell is written only at its allocation (`lib/lowering/x64/mach.chiral:515-526`). `E83`'s free lists are intrusive, a link in each freed cell (`docs/arcs/parts/memory-discipline-M3.md` §9.3 item 4), so a store past a byte cell through `ti-bput` or `ti-sput` (`lib/lowering/tal/ir.chiral:29`, `:32`) could rewrite a link into an address a later pop hands out, `:469`'s forged address made by the allocator itself. M3 keeps the link in the cell and holds the class by this row's bound (§9.5 question 6, §9.6 row 4): a side table grows inside the region it serves (Shape D). The refinement overruns that reach a cell today, PRB-147, PRB-148 and PRB-149, close with `E277`, `E278` and `E279`, each a build `E83` waits on (`docs/banks/attack-position.md:119`).* | no | no | no. `(bget (str->bytes "abc") 99)` exits 0 | no | no | none | R | `diagnostics/L5` (E176) at `nb-bslice`, `L7` at `bget`, `L8` at five routines, `L6` the guard audit; the gate `enforcement/N20` (E198) and `N21`; a link in a freed cell is `memory-discipline/M3`'s (`E83`), held by this row's bound | none needed: a trap on the program's own access |
| a reachable call traps, the bounds half the checker owes | bounds on indexing: a refinement the checker proves before the call | part. `jg-refine-unproved` (`diag.chiral:107`) can say it | no. The three externs carry no bound in their types (`prelude.chiral:83`, `:97-98`) | n-a | no | no | no | no | none | R | `enforcement/N22`, then `N18`, `N19`, `N20` (E198) | none needed: a proof over the program's own index |
| uninitialized read | every surface binder is bound, and a fresh cell is zero by the contract at `x64/mach.chiral:649` | no | none refuses it. Phase 56 (`tools/test/zero-contract.sh`, `E255`) pins the contract: its rows read zero, seven mutants each read an exact status | n-a | n-a | no | no | no | none | J, or a pin on the zero contract | `memory-discipline/M10`, the pin (`2f4f1bb`); `M2` and `M3` keep the contract across a reset and a reused cell | none needed: the zero contract; a previous owner's bytes are `:401`'s |
| stack exhaustion | | no | no. `bin/chirality:149` runs every program under `ulimit -s unlimited` | n-a | n-a | no. `_recurse-ceiling.prog` is KNOWN_FAIL (`run-tests.sh:173`) on an unrelated error | no | no | none | J | `substrate-floor/SU17` the guarded stack and `SU18` its gate (`f131fc6`), blocked on the stack-policy register row; J, depth as a bound in the type, beside `enforcement/N30`'s space grade | none needed: a bound on the program's own depth |

## Effects and authority

| class | how it gets said | J | R | C | P | N | G | M | rung | next | owner | crypto |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| calling a syscall the program never declared | port registries plus the emit chokepoint | no. The verdict is `SysR (sbad Str)` (`sys-check.chiral:19`), turned into `elf-err` text | yes, `ck-tiprog` (`sys-check.chiral:72`) called at `compile-emit.chiral:445`; H8 at `:448`. ⚑ *2026-11-06: H8 holds at the syscall grain only, admitting a crossing outside the port set that shares a wrapper with one inside it (`tools/test/samples/punch/runs_profile_wrapper_alias_close.prog`, `runs_profile_wrapper_alias_intersect.prog`, `runs_profile_wrapper_alias_poll.prog`, `syscall-custody/SC7`)* ⚑ *2026-11-18: closed by `E261`. Erase calls a per-crossing entry and H8 compares entry labels (`h8-key`, `compile-emit.chiral:264`), so the three fixtures are refused at emit with the check-time gate off, naming the crossing called, and at check by `typing/port-gate`.* | yes | yes, `syscall-manifest.sh:113` | yes, poisons at `:115-121`, H8 at `:138-143` | yes, phase 5 | part. The poisons alter registry data; nothing mutates `ck-tiprog`. H8 is mutated since 2026-11-18 by Phase 5's `h8-keyed-on-wrapper` and `erase-calls-wrapper` (`E261`), each on its pinned red set | GATED, UNPROVEN. ⚑ *2026-10-03: read ENFORCED until the ruling at `records/author-calls.md:549`; M reads `part` and no mutant reaches `ck-tiprog` or `manifest-offender`.* ⚑ *Until 2026-10-01 this row cited a comment line in `compile-emit.chiral` as the call site* | J | `syscall-custody/SC1` (E76). J `errors-as-values/EV17` (`a5e2e55`); M `enforcement/N11` | none needed: the chokepoint checks the program's own source; the filter the image carries is `:405`'s |
| IO from something that reads as pure | pure `->` against process `=>` | yes, `jg-pure-crossing` (`diag.chiral:111`), `jg-extern-pure-crossing` (`:112`) | yes, `kernel.chiral:900`, `loader.chiral:471` | yes | yes, `membrane.sh:138-141` | yes, `membrane.sh:97-128`, `extern-honesty.sh:102-110` | yes, phases 36 and 37 | yes, `membrane.sh` m1 to m4, `extern-honesty.sh` m1 and m2 | ENFORCED on the one bit, E171 and E204 | J, the effect row beyond the bit | `enforcement/N25` (E39) | none needed: the effect bit is the program's own type |
| a dependency exceeding its grant | capability types, module datasheet fencing | no. A sheet's refusal arrives as `r-relayed` text (`load-batch.chiral:83`) | part. `cat-fenced` (`loader.chiral:295`) refuses a `(cat A)` module that binds a crossing. Nothing fences per dependency | yes | no | no | no. Phase 8 is unported | no | IMPLEMENTED in part | J | E161, held by no arc; its homing has a register row. Suggested `sys-face` beside `SF20` for Phase 8. J `errors-as-values/EV15` (`a5e2e55`); `tool-authority/TA11` | signature, code, owed (S2): the grant a dependency arrives with is its publisher's claim, verified at fetch |
| secret leaving by the wrong exit | linear `Secret` with one guarded exit | yes, `r-mismatch` (`diag.chiral:127`) | yes, conversion in `kernel.chiral` | yes | part. `e170_port_twin` checks and no phase runs it | part. `e170_reject_secret_leak` is refused and no phase runs it | no. Phase 12 is unported | no | IMPLEMENTED for the refusal; execution SEEDED, no `crossing-wraps` entry | G | `lowering-and-emit/LE22`, `LE23`; `custody-executes` for execution (OT) | seal, memory, storage and wire, owed (M1, M3, W1): a secret that takes any exit leaves sealed |
| ambient authority through globals or environment | | no | part. `Env` is a linear capability (`clock.port:19`). Path naming (`file.port:14`) and raw-`I64` descriptor crossings (`fd.port:34`) are ambient | part, H8 only | no | no | no | no | DESIGNED | J | unrostered. R `tool-authority/TA9`, `TA12`; the reification of `print`, `trace` and the clock is suggested for `enforcement` beside `N25` | none needed: authority passed as a parameter is a type rule over the program's own code |

## Resources and termination

| class | how it gets said | J | R | C | P | N | G | M | rung | next | owner | crypto |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| non-termination, unbounded recursion | structural and numeric-measure classifier | no. The verdict is `tot-holdout` text (`totality-check.chiral:131`) | yes, `tot-gate` (`totality-check.chiral:153`), under a `(total)` profile only | yes, `compile-front.chiral:371` | yes, `profile-target.sh:113` | yes, `profile-target.sh:108` | yes, phase 4 | part. `total-clause-dead` (`profile-target.sh:259`) turns off the demand and leaves the classifier | GATED, UNPROVEN under the opt-in clause. ⚑ *2026-10-03: read ENFORCED until the ruling at `records/author-calls.md:549`; `total-clause-dead` (`profile-target.sh:260`) mutates the demand and no mutant reaches the classifier.* ⚑ *This row said no suite phase fails when it breaks; phase 4 does, measured 2026-10-01* | J; the default flip | `checker-core/CK12` (E11). J unrostered, suggested `checker-core`; the flip is E47, held by no arc (UNS-12) | none needed: the program's own cost |
| unbounded allocation | cost carried in the type | no | no. The fixed arena traps at run time (`x64/mach.chiral:461`). ⚑ *2026-11-08: a failed allocation ends the process and answers nothing a program can branch on, CWE-789's failure half (`docs/banks/attack-position.md:86`). A commit past the 64 GiB reserve (`lib/lowering/compile-emit.chiral:50`) or a refused `mprotect` calls `nb-arena-fail` (`lib/lowering/tal/sys.chiral:133-153`), `nb-pool-create` takes the same exit on a failed crossing (`:1170-1172`), and `E259`'s `bbuf-new` at 2^40 - 1 and at 2^59 - 1 exits 1 (`docs/arcs/parts/memory-discipline-M4.md` §11.1, probes big40 and big59). The failure as a value is the second answer beside the bound: `E84`'s `seal-bld` answers `no-room` at its one site (`memory-discipline/M4`), and every other allocation is `errors-as-values/EV19`'s. A page the kernel overcommitted and cannot back meets the out-of-memory killer, below the language, a named limit.* | n-a | n-a | no | no | no | DESIGNED | J | E38 at `enforcement/N30` (UNS-05 ruled); `memory-discipline/M5` consumes a bound | none needed: the program's own cost |
| handle and fd leaks | linear resources | yes, `r-usage` | part. `kernel.chiral:645`, `:657`. Raw-`I64` descriptors from `file.port:14` are never linear. ⚑ *2026-11-08: a wildcard arm drops a linear value with no release, CWE-404 (`docs/banks/attack-position.md:85`): `(case r ((sp-err m) 1) (_ 0))` leaks two `Sock`s and `(case (pool-create 4096) (_ 0))` a `Pool` (`tools/test/samples/punch/reject_wildcard_arm_drops_linear.prog`, `reject_wildcard_arm_drops_pool.prog`), and a builder handle dropped the same way loads (`docs/arcs/parts/memory-discipline-M4.md` §10.2 P3k, §11.1 k1b). `:51` carries the route for its double close; the leak is this row's. Owned by `checker-core/CK32` (`E269`, specced).* | yes | yes, `linear-mint.sh:196` | yes, `check-cli.sh:73`, `linear-mint.sh:183`. Six more rejects refuse and no phase runs them | yes, phases 3 and 6 | yes, `qfits-q1-accepts-all`, `close-binder-off` | ENFORCED for capabilities | R, raw descriptors and inheritance | `checker-core/CK20`; `tool-authority/TA4` for inheritance, `TA13` for a linear `Fd` from every open (`056b993`) | none needed: the program's own handles |
| time or fuel budget exceeded | the cost gradient | no | no | n-a | n-a | no | no | no | DESIGNED | J | E38 (UNS-05). Suggested `enforcement` | none needed: the program's own cost |

## Data at boundaries

| class | how it gets said | J | R | C | P | N | G | M | rung | next | owner | crypto |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| non-exhaustive branches | case coverage | yes, `jg-nonexhaustive` and `jg-empty-case` (`diag.chiral:105`) | yes, `kernel.chiral:1332`, `:1334` | yes | yes, every root | yes, `diag.sh:173-176` | yes, phase 13 | no. Three gates use the refusal as an oracle and nothing mutates `kernel.chiral:1332` | GATED, UNPROVEN. ⚑ *2026-10-03: read ENFORCED until the ruling at `records/author-calls.md:549`; M reads `no`.* | M | `enforcement/N11`; the 11 unasserted case arms are `checker-core/CK13` | none needed: case coverage over the program's own code |
| unsound recursive data | strict positivity | yes, `jg-not-positive` (`diag.chiral:113`) | yes. `loader.chiral:702-703` refuses a negative occurrence of any member of the declaration's strongly connected component, the direct, mutual and `the` cases (`E7`, `data.chiral:181-515`). ⚑ *2026-11-06: a field type under `the` passed the walk, the `_ (pos-ok)` arm at `b6a0dae0`'s `data.chiral:283` taking `t-ann`; 2026-11-08 the named `t-ann` arm (`data.chiral:293-295`) walks the term and Phase 12 refuses `tools/test/samples/e7_reject_positivity_the_annotation.prog` and `e7_reject_positivity_the_in_param.prog` (`checker-core/CK14`).* | yes | yes, Phase 81's eleven A rows | yes, Phase 81's fourteen R rows (`tools/test/samples/e7/`) | yes, Phase 81 (`tools/test/positivity.sh`) | yes, MK1 to MK9 each red | ENFORCED. ⚑ *This row read `refuses` until 2026-10-01; IMPLEMENTED until `E7` at `df2fb833`, 2026-11-08* | none | `checker-core/CK14` (E7), `CK16` (E79) | none needed: positivity over the program's own declarations |
| out-of-range values | refinement types, **`I64` only** | yes, `diag.chiral:104-107` | part. `kernel.chiral:1452`. A bound at the `I64` maximum admits 0 (PRB-17); PRB-48. ⚑ *2026-11-06: the entry argument's refinement is trusted (`tools/test/samples/e270_reject_entry_refinement_trusted.prog`, moved from `punch/` when `E270` built and refused since, `checker-core/CK33`), and an uninhabitable refinement is accepted (`reject_uninhabitable_refinement.prog`, `checker-core/CK34`).* ⚑ *2026-11-08: a value narrowed into a slot is truncated with no refusal, CWE-197 (`records/findings.md` FD-159 §4, under CWE-681 at `CVCWECSV:579`). `bbuf-put` takes an unrefined `I64` and masks it into a byte slot (`lib/memory/buf.chiral:7`, `:60`, PRB-142), and `Hbuf` masks its 16-bit slots the same way (`:6`). The byte builder's answer, the value proven in 0 to 255, is `docs/banks/attack-position.md` Shard 1's, owned by `memory-discipline/M4` (`E84`).* | yes | yes, `recording.sh:277-282` | yes, `recording.sh:278`. `e170_reject_recv_zero` refuses and no phase runs it | yes, phase 30 | no. `recording.sh` M1 to M6 mutate the pricing | GATED, UNPROVEN in part. ⚑ *2026-10-03: read ENFORCED in part until the ruling at `records/author-calls.md:549`; M reads `no`.* ⚑ *`let`-bound results still fail to check, BA-41 and `records/findings.md` FD-02* | R | `checker-core/CK10` (E9); `enforcement/N22` | none needed: a range, and where a value came from is *data altered in transit or at rest* |
| unchecked parse results | declared crossing plus refinements | part, through a refined consumer | part. Only refined consumers check (`sock.port:69`). `str->i64` (`prelude.chiral:150`) maps junk to 0 and has no failure arm | yes | part | part. `e170_reject_recv_zero`, unrun | part. Phase 30 tests a literal | no | IMPLEMENTED in part | J | `errors-as-values/EV14`, the failure arm for `str->i64` (`a5e2e55`) | none needed: a failure arm, and where the input came from is *data altered in transit or at rest* |
| integer overflow, division by zero | | no. `<>` exists (`refine.chiral:11`) and `/` is declared bare (`prelude.chiral:62`) | no. A zero divisor traps with `ud2` at run time (exit 132) and overflow wraps silently. ⚑ *2026-11-08: `str->i64` accumulates `(+ (* acc 10) (- c 48))` with no bound (`lib/prelude/prelude.chiral:146`), so a twenty-digit input wraps (PRB-144). A wrapped sum taken as a size is CWE-680 (`records/findings.md` FD-159 §1, Rust's `str::repeat`): the refinements on `Bbuf`'s indices and lengths hold at the call (`lib/memory/buf.chiral:17-18`) and a sum computed before the call is unchecked, `docs/banks/attack-position.md` Shard 1's first row.* | n-a | n-a | no | no | no | none | J | `enforcement/N31` (`docs/arcs/enforcement-arc.md:585`) | none needed: arithmetic over the program's own values |
| FFI and ABI signature disagreement | extern declarations checked against the real ABI | part, `jg-extern-nontype` (`diag.chiral:110`), `jg-extern-pure-crossing` (`:112`) | part. The arrow kind is checked (`loader.chiral:471`, `compile-emit.chiral:350`). The declared signature is compared with nothing: a re-typed `str-len` exits 139 and an extra argument is accepted. ⚑ *2026-11-18: the placement half, at every call, compiled defs included: caller and callee disagree on where an argument or result sits, CWE-628, CWE-683 and CWE-685 (`.planning/sources/CVCWECSV.txt:540`, `:581`, `:583`). Held today by uniformity alone, one convention stated positionally in each encoder (`docs/arcs/parts/lowering-and-emit-LE54.md` §2). `E334` (`lowering-and-emit/LE54`, specced) puts one record on each function's type, read by the call, entry and return encoders and by the checker, so both ends read one datum: obligations C1 and C2, gate rows J1, J8, P1 and P2 with mutants (LE54 §5a). The type half stays `enforcement/N28` and `N70`.* | yes, the arrow kind | yes, `extern-honesty.sh:126-135` | yes, `extern-honesty.sh:102-110` | yes, phase 37 | yes, `m1-load-off`, `m2-emit-off` | ENFORCED for the arrow kind, E204. ⚑ *2026-11-06: only for externs with a `crossing-wraps` row; 13 of the 52 `lib/ports/*.port` externs carry none, `time-mono` among them, and pass declared `->` (`enforcement/N71`).* | R, the signature | `enforcement/N28`, beside `N27`. ⚑ *Read `E75 (UNS-26)`, held by no arc, until 2026-10-03; `enforcement/N28` holds the class (`docs/arcs/enforcement-arc.md:582`), unminted*; the placement half `E334` (`lowering-and-emit/LE54`) | keyed mark, memory, owed, no site: a value crossing an extern carries the mark of the type it was made at, checked on use (queue RE1's two-axis rule) |
| config drift | data declared in the file | no | no | n-a | n-a | no | no | no | DESIGNED | J | `file-types/K1` (E163) | none needed: declared data against its use; tampering at rest is *data altered in transit or at rest* |

## Compilation fidelity

| class | how it gets said | J | R | C | P | N | G | M | rung | next | owner | crypto |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| miscompilation | typed assembly, checked at instruction level | no. The verdict is `tck-err` text (`tal/check.chiral:47`) | yes, `ck-fn` (`tal/check.chiral:290`), `ck-prog` (`:309`) | no. `tal/check` is outside the closure, and `fold` ships unjudged (`compile-back.chiral:247`) | yes, `tal-check.sh` | yes, `tal-check.sh` | no. Nothing dispatches `tal-check.sh` (`run-tests.sh:356-360`) | part. Three mutants, run by hand | SEEDED. ⚑ *This row said `upper/optimize` was absent too; it joined the closure at `compile-back.chiral:16` and no longer calls the checker* | C | `enforcement/N8` (E18), `N12`; rewrites `N7` (E17), `N23`, `N24`; J `errors-as-values/EV7` | none needed: the floor checker judges the compiler's own output; binding its verdict to the image is `:418`'s |
| non-reproducible build | fixpoint | n-a. The rule is `cmp` | yes, by hand. `bin/chirality-bin` reproduces itself at 1,261,944 bytes, measured 2026-10-01 | n-a | yes, by hand | no | no | no | IMPLEMENTED | G | `lowering-and-emit/LE24`; placement at `records/author-calls.md:113` | none needed: two builds compared byte for byte; the published binary's identity is `:421`'s |

Three things stand between the miscompilation row and being caught. They are
mechanism state rather than failure classes, so they sit here instead of as rows.

| gap | owner |
|---|---|
| types are erased before emit. `erase-fn` strips every `TFn` to a neutral `NFn`, and `emit-elf-m` takes `NFn` only (`compile-emit.chiral:346`) | `enforcement/N6` (E16), `N8` (E18), `N12` |
| effectful and dependent code never lowers, so there is no `TFn` to check. `eff-lower` is reached only through `sig-driver`, which has no importer | `enforcement/N9` (E70), after `N25` |
| no reference semantics ship to check against. `tal/eval`, `tal/spec` and `evidence/interp` have no importer | `enforcement/N13`; the `eval-prim` repair is unrostered. `tal/spec` is `ownership-and-trust/O2` (E71, OT) |

## Concurrency

No row in the tree owns any of these. ⚑ *2026-10-01: [[arcs/concurrency-arc]] (`9ad8b5c`) owns all four.* Live ports are move-only (`open-edges.md:368-371`), which rules races out only while no thread crossing exists.

| class | how it gets said | J | R | C | P | N | G | M | rung | next | owner | crypto |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| data races | move-only ports. No thread crossing exists in `target-linux.manifest`, and `fork` is locked to fork plus exec (`proc.chiral:4`) | no | no | n-a | n-a | no | no | no | none | J | `concurrency/CC1` to `CC3` pin it by construction in one process; `CC4`, `CC5` across processes (`9ad8b5c`) | none needed: scheduling inside the program's own processes |
| deadlock | expressible today with spawn and pipes | no | no | n-a | n-a | no | no | no | none | J | `concurrency/CC6` to `CC8` (`9ad8b5c`); seams `tool-authority/TA7`, `TA8`, `TA16` | none needed: scheduling inside the program's own processes |
| time-of-check to time-of-use | path naming at `file.port:14` | no | no. ⚑ *2026-11-19: two sites the seal and admission designs name. `LE66` §5f (`E360`, the row folded into `LE58` §5f): a launcher's check of one file followed by the entry of another, by path, CWE-367 (`CVCWECSV:322`); not reachable while no launcher exists, and held by construction once one does, since PG8 enters the descriptor it checked (`execveat`, `AT_EMPTY_PATH`), gate PG8 (d), row C7. `UP25` §5h (`E359`): the bytes run differ from the bytes admitted, CWE-367 and CWE-494 (`:322`, `:424`); held by construction, since the run cell copies the bytes into its own store at the ceremony's close and runs only what it holds under the admitted digest.* | n-a | n-a | no | no | no | none | J | `concurrency/CC9`, `CC10` (`9ad8b5c`); seams `tool-authority/TA9`, `TA13` | none needed: a path swapped between check and use is a naming rule, `concurrency/CC9` |
| memory ordering | no shared-memory threads exist | no | no | n-a | n-a | no | no | no | none | J | `concurrency/CC1` to `CC3` in one process, `CC4` across a shared mapping (`9ad8b5c`); seam `memory-discipline/M9` | none needed: scheduling inside the program's own processes |

## What the checker can actually refuse today

Ground truth is the judgment vocabulary, `lib/typing/diag.chiral:99-113`
(38 `Judg` constructors) and `:123-143` (10 `Reason` evidence shapes).

| group | count | negative fixture in a dispatched phase | mutant of the rule | examples |
|---|---|---|---|---|
| type and arity shape | 17 plus `r-mismatch`, `r-arity` | 1 of 17, plus `r-mismatch` and `r-arity` | `r-arity` only | `jg-apply-nonfn`, `jg-tcon-arity`, `jg-type-as-value` |
| case coverage and constructor use | 10 | 1 of 10 | none | `jg-nonexhaustive`, `jg-empty-case`, `jg-dup-branch` |
| refinements, `I64` only | 5 | 1 of 5 | none | `jg-refine-unproved`, `jg-refine-i64` |
| linearity and usage | 4 | 3 of 4 | `r-usage` only | `jg-linear-field`, `r-usage`, `r-linear`, `r-arrow` |
| strict positivity | 1 | 0 of 1 | none | `jg-not-positive` |
| scope and binding | 4 | 1 of 4 | none on a rule site | `jg-var-range`, `jg-esc-binders`, `r-unbound`, `r-redeclared` |
| lowering skips | 1 | 0 of 1. Nothing constructs it | none | `r-skipped` |
| effects | 2 | 2 of 2 | 2 of 2 | `jg-pure-crossing`, `jg-extern-pure-crossing` |

**No constructor exists for termination, bounds, overflow, allocation, ABI
agreement or concurrency.** A rule cannot refuse what the vocabulary cannot say,
so each of those needs a `Judg` arm before it needs a caller. ⚑ *This sentence
named effects too until E171 and E204 added their two arms on 2026-09-30.*

**Five refusals run the other way.** The rule and its gate exist and the verdict
is text. The E76 chokepoint and the H8 profile check build `elf-err` from a
string (`compile-emit.chiral:354`, `:357`), termination answers `tot-holdout`
(`totality-check.chiral:131`), a sheet's fence arrives as relayed text
(`load-batch.chiral:83`), and the floor checker answers `tck-err`
(`tal/check.chiral:47`). `errors-as-values/EV7` rosters the last. ⚑ *2026-10-01, `a5e2e55`: `EV17` takes
the two `elf-err` sites and E204's at `:351`, `EV18` the `tot-holdout` value
beside `checker-core/CK21`'s arm, and `EV15` the relayed sheet text. The four
read unrostered until then.*

**A typed refusal is flattened on the shipping path.** Def, declare and extern
refusals become text at `parse.chiral:580` and `:673` and come back wrapped as
`r-relayed` at `load-batch.chiral:81`, so a gate over any of them compares
strings. Only data-group refusals reach `compile-front.chiral` carrying the
`Reason` the rule built.

## The systemic finding, 2026-09-01, re-measured 2026-10-01

The compiler binary is the transitive import closure of `prog/compiler.prog`:
**61 modules**, of which 51 are `lib/**.chiral` totalling **17,566 LOC**, out of
`lib/`'s 95 `.chiral` modules and 26,510 LOC. The other ten are the nine `.port`
registries and `target-linux.manifest`. ⚑ *The 2026-09-04 reading was 60 modules
and 16,736 LOC. `lowering/upper/optimize` joined through
`lib/lowering/compile-back.chiral:16`, which accounts for the module count.*

**Eight** modules of the set this section has always counted are checking
machinery written and absent from that closure. ⚑ *This read nine, with
`lowering/upper/optimize` at 254 LOC; it left the list when it joined the
closure.*

| module | LOC |
|---|---|
| `lowering/tal/check` | 312 |
| `lowering/tal/eval` | 187 |
| `lowering/upper/eff-lower` | 183 |
| `typing/row-infer` | 137 |
| `lowering/tal/spec` | 126 |
| `typing/kernel-core` | 60 |
| `typing/reflect-floor` | 54 |
| `typing/effects` | 46 |
| **total** | **1,105** |

Six more belong in the set and were never counted, which brings it to **14
modules and 1,546 LOC**, 8.8% of the compiler's own size.

| module | LOC | why it counts |
|---|---|---|
| `evidence/interp` | 109 | the source evaluator a value-agreement check needs |
| `module/sig-derive` | 108 | the effect floor's driver chain |
| `module/sig-driver` | 77 | the only importer of `eff-lower`, and itself imported by nothing |
| `memory/mem-region` | 75 | the referent of `(memory region)` |
| `typing/ty-cmp` | 40 | |
| `memory/mem-linear` | 32 | holds `mem-put-checked`, the pool-offset bound |

Verified two ways: no `(import "<key>")` anywhere in `lib` or `prog`, and no
mention of the full module key anywhere in `lib`, `prog` or `tools`. ⚑
`lowering/tal/check` is **importable** beside the compiler (`5b4fb71`) and its
importers are `prog/optimizer-census.prog` and `tools/test/tal-check.sh`, which
BA-26 measures: being loadable and being adopted are two states and only the
first moved.

Absent for good reasons, since the compiler has no use for them: `protocol/`
(3,729), `evidence/` (1,348) other than `interp`, `runtime/` (379),
`capability/` (216), the C backend. `evidence/ddc` is on the
ownership-and-trust track.

**How it happens.** `tools/test/run-tests.sh:444` says it plainly:

> `compile-only: N roots built, N failed -- gates, but asserts nothing`

96 roots of 107 swept go through that gate, measured 2026-09-30 at `2faa028`. A
module that compiles passes it. Nothing asks whether a module is inside the
compiler's import closure. So a checking rule can be written, compile cleanly,
pass the suite, get marked built in the catalog, and
never run.

The repo named this before. `prog/test-runner.prog:8-9` calls "built but
unadopted" its measured failure mode and counts four occurrences. The sweep says
ten.

⚑ That same comment cites `scaffold/tests/run-native.sh`, a path the doc hoist
removed. Logged, not fixed here: editing `lib/` or `prog/` changes compiler
source and owes a fixpoint rebuild.

**What closes it.** A closure assertion: compute the import closure of
`prog/compiler.prog` and refuse when a named module is absent. The machinery is
already here and already chirality. `lib/module/resolve.chiral` has
`collect-imports`, `parse-imports`, `walk-imports` and `walk-list`.
`lib/evidence/test-floor.chiral` is E168's floor with `Suite` and `Expect`,
adopted by `prog/test-runner.prog`. No element covers the gate itself.

**Every closure scan in the suite asserts the other direction**, that a module
stays outside: `encoding.sh` G5, `recording.sh` R6, `mul-widen.sh` G6,
`render-doc.sh` G9, `matcher.sh` G8, and the undispatched `tal-check.sh` G18.
Three arcs state the closure as their requirement 2 (`checker-core`,
`lowering-and-emit`, `substrate-floor`) and serve it with rows that move modules.
The instrument is unrostered; the suggested home is a `tool` row in
[[arcs/lowering-and-emit-arc]], serving all three.

⚑ The gate reads import keys, and the file-extension scheme that defines the
module key is being reworked. The gate and the resolver move together.

## Test discipline this implies

Three per rule, and the second is the one that has been missing:

1. positive fixture, valid code passes
2. **negative fixture, invalid code is refused with the expected judgment**
3. closure assertion, the module is in the compiler binary

A rule that is wired and never refuses is the same failure in different clothes.
`tools/test/samples/e170_reject_secret_leak.prog` is already a negative fixture
with no runner.

The three are cells **P**, **N** and the closure half of **C**, and the cascade
adds **J**, **G** and **M** around them.

⚑ **Measured 2026-10-01 at constructor grain**, which this section listed as
unmeasured. 13 of the 48 constructors have a negative fixture in a dispatched
phase, and 5 have a mutant of the rule itself that runs. The 22 `*_reject_*`
fixtures are skipped by name at `run-tests.sh:179` and named by no script, and
every one of them refuses at `2faa028`. `lowering-and-emit/LE22` ports Phase 12,
which runs them. Twelve judgments with no fixture were probed on the shipping
binary and all twelve refuse, which puts them at IMPLEMENTED.

## From the principles

[[decisions/decision-full-enforcement]] makes [[goals/enforcement]] claim every
obligation `PRINCIPLES.md` implies. These are the obligations, each one
checkable, with the class row that carries its cascade. Where a goal other than
enforcement owns the obligation, the last column names it.

### P1: to control everything, express everything

| id | obligation | source | class |
|---|---|---|---|
| P1.a | a `sys` op in an unregistered function is refused at one default-deny chokepoint | `docs/decisions/decision-syscall-governance.md:24-40` | calling a syscall the program never declared |
| P1.b | on rung 1 the OS refuses any syscall the permitted set does not name | `decision-syscall-governance.md:42-49` | a syscall issued by a non-chirality path |
| P1.c | a profile attenuates which syscalls one component reaches, as subtyping over the immediate | `decision-syscall-governance.md:51-56` | a dependency exceeding its grant |
| P1.d | who widened the permitted set is recorded where the set is read | `decision-syscall-governance.md:36-40` | a syscall issued by a non-chirality path |
| P1.e | every crossing takes its capability as a parameter; `print`, `trace`, the clock and the environment become porttypes the profile hands to `main` | `docs/decisions/decision-effect-facets.md:20-24`, `:41-49` | ambient authority through globals or environment |
| P1.f | no linear capability is minted from a raw value | `docs/decisions/decision-tool-capability.md:146-150` | a capability forged from a raw value |
| P1.g | a module outside `lib/ports/` that declares a naming crossing is refused | `decision-tool-capability.md:132-144` | a crossing declared outside its registry |
| P1.h | every checking module the compiler ships sits in its import closure, and an assertion refuses its absence | `PRINCIPLES.md:31-32` | a checking rule written and never run |
| P1.i | a tool that judges chirality source is chirality, and something reaches it | `PRINCIPLES.md:30-32` | [[goals/enforcement]] condition 5 |
| P1.j | a module over an untyped referent declares it in its signature, and a pure-looking signature over one is refused | `docs/decisions/decision-b-in-type.md:26-33` | a B referent behind an A signature |
| P1.k | the emitted image carries no segment both writable and executable | `PRINCIPLES.md:37-38` | a writable-executable image |
| P1.l | every caller-indexed byte or string access is checked or refused, and no read sees uninitialized memory | `docs/definitions/trust-boundary.md:104-106` | an access leaves its buffer; a reachable call traps; uninitialized read |

### P2: everything is a process, and the type is the whole cost

| id | obligation | source | class |
|---|---|---|---|
| P2.a | a `->` body that applies a `=>` callee is refused at the call | `PRINCIPLES.md:53-58` | IO from something that reads as pure |
| P2.b | an extern declared `->` reaches no crossing | `PRINCIPLES.md:56-57` | IO from something that reads as pure |
| P2.c | the Pi carries an effect row, and a body exceeding its declared row is refused | `decision-effect-facets.md:34-40`, `:77-83` | IO from something that reads as pure |
| P2.d | the row has a typed-assembly shadow and a preserve-check over the effect claim | `decision-effect-facets.md:130-134` | miscompilation, the effectful gap |
| P2.e | usage, time, space and information flow are grades in one semiring, and a term over its grade is refused | `docs/decisions/decision-graded-kernel.md:29-49` | unbounded allocation; time or fuel budget exceeded |
| P2.f | a non-terminating definition is refused with a judgment | `decision-graded-kernel.md:51-58` | non-termination, unbounded recursion |
| P2.g | the compiler evaluates a subterm early only when that subterm is total | `decision-graded-kernel.md:61-64` | a non-total subterm runs at compile time |
| P2.h | a quantity-0 position requires an empty row and totality | `decision-effect-facets.md:127-129` | an effectful or partial term in an erased position |
| P2.i | a closure's quantity follows its capture, so a port-capturing closure is never ω | `decision-effect-facets.md:57-63` | use-after-free, double-free |
| P2.j | a 1-continuation is never dropped; cancel is synthesized and re-checked | `decision-effect-facets.md:64-71` | a continuation dropped or escaping its node |
| P2.k | recoverable and fatal are told apart by structure | `decision-effect-facets.md:188-198` | a continuation dropped or escaping its node |
| P2.l | binding time is a modality in the type | `decision-graded-kernel.md:66-75` | binding time confused |
| P2.m | a suspension never crosses a node | `decision-effect-facets.md:124-126` | a continuation dropped or escaping its node |

### P3: govern the ports, the interior is free

| id | obligation | source | class |
|---|---|---|---|
| P3.a | a program naming a crossing outside its profile's port set is refused at check | `PRINCIPLES.md:84-85` | a crossing outside the port set passes the check |
| P3.b | a loaded artifact cannot widen the resident port set | `docs/decisions/decision-profiles.md:26-28` | a loaded artifact widens the port set |
| P3.c | a profile is valid only when its connectors preserve, its access goes through ports, and its composite covers the requirement | `decision-profiles.md:61-63` | a profile composite fails its requirement |
| P3.d | allocation and stack depth carry a bound | `PRINCIPLES.md:87-90` | unbounded allocation; stack exhaustion |
| P3.e | `lib/ports/` holds crossing declarations, and an extern outside it is refused | `PRINCIPLES.md:98-102` | a crossing declared outside its registry |
| P3.f | information flow holds a lattice grade, and non-interference is a typed proof over it | `docs/definitions/open-edges.md:60-78` | a covert or timing channel |
| P3.g | constant time is checked at the typed-assembly floor | [[status-ledger]], sharpest gap 1 | a covert or timing channel |
| P3.h | an irreversible crossing passes a pre-commit confinement gate | `open-edges.md:447-450` | an irreversible effect escapes unconfined |
| P3.i | an untyped referent enters typed code only as evidence, re-checked by one generic bridge check | `open-edges.md:301-309` | a B referent behind an A signature |
| P3.j | a live port is move-only, and no shared mutable handle crosses one | `open-edges.md:368-371` | data races |

### P4: the safe path should be the cheap path

| id | obligation | source | class |
|---|---|---|---|
| P4.a | with no profile clause the compile refuses an unproven definition unless it is marked partial | `PRINCIPLES.md:144-147` | non-termination, unbounded recursion |
| P4.b | the checked compile is the default path and takes no flag | `docs/decisions/decision-floor-check-per-compile.md:75-78` | a compile path bypasses the check |
| P4.c | declaring a port set is cheaper than declining to | `decision-syscall-governance.md:75-77` | a dependency exceeding its grant |
| P4.d | the minimum tier per axis defaults high, and lowering it is loud | `docs/definitions/split-role.md:92-95` | a below-minimum tier |
| P4.e | no gate enumerates bad sites where a default-deny chokepoint exists | `PRINCIPLES.md:125-126` | the checker rejects safe code unmeasured |
| P4.f | each conservative checker's false-reject tax is measured, and its sacrifice stated | `PRINCIPLES.md:137-142` | the checker rejects safe code unmeasured |

### P5: where proof runs out, split the truth and require agreement

| id | obligation | rung | source | class |
|---|---|---|---|---|
| P5.a | every shipped program is target well-typed under `ck-prog` | T0 | `docs/decisions/decision-preserve-check.md:19-21` | miscompilation |
| P5.b | type preservation holds over every definition that lowers | T0 | `decision-preserve-check.md:21` | miscompilation |
| P5.c | the source and target evaluators agree on value over the definitions that lower | T1 | `decision-preserve-check.md:22` | executors disagree on a value |
| P5.d | a rewrite the optimizer adopts carries value-agreement evidence, or is refused | T1 | [[arcs/enforcement-arc]] requirement 7 | miscompilation |
| P5.e | a definition that does not lower is routed with a stated fate | | `decision-preserve-check.md:94-101` | a definition silently dropped |
| P5.f | detection is never filed as prevention, and each row names its rung | | `PRINCIPLES.md:159-162` | [[goals/presentability]] |
| P5.g | a split is one type: one guarded combine, move-only shares zeroed on drop, reconstruction an effect | T2, T3 | `PRINCIPLES.md:184-189` | [[goals/ownership-and-trust]] |
| P5.h | a plain Shamir split cannot satisfy an integrity requirement | T1 or T3 | `PRINCIPLES.md:176-178` | a below-minimum tier |
| P5.i | a provider below the named minimum does not conform, and the gap shows in the type | | `PRINCIPLES.md:191-195` | a below-minimum tier |
| P5.j | zeroing on drop survives to the typed-assembly floor | T0 | `PRINCIPLES.md:200-204` | secret residue survives drop |
| P5.k | the combine requires disjoint provenance on the threat's axes | | `split-role.md:46-53` | agreement that is correlated |
| P5.l | a member holds only its typed port set | | `split-role.md:36-45` | a covert or timing channel |
| P5.m | divergence is a typed effect the consumer must handle | | `split-role.md:26-27` | a continuation dropped or escaping its node |
| P5.n | foreign code is seated at its honest rung and contained at its port set | | `PRINCIPLES.md:195-197` | a B referent behind an A signature |
| P5.o | certificate strength is named per site | | `docs/definitions/certificate-discipline.md:58-64` | a vacuous certificate |
| P5.p | a read-back divergence on unowned substrate is recovered, and an irreversible effect accounted | | `open-edges.md:427-445` | an irreversible effect escapes unconfined |

### The mediator: the checker, its floor, its agreement

| id | obligation | source | class |
|---|---|---|---|
| M.a | `kernel-spec` is a small human-audited rule table held as data | `docs/decisions/decision-split-checker.md:49-50` | [[goals/independent-judgment]] |
| M.b | `kernel-core` re-checks a certificate from every untrusted producer | `decision-split-checker.md:51-59` | a vacuous certificate |
| M.c | the demanded statement is fixed at the socket | `certificate-discipline.md:42-49` | a vacuous certificate |
| M.d | each artifact carries a derivation the trusted core re-checks step by step | `docs/decisions/decision-self-verification.md:161-167` | a vacuous certificate |
| M.e | lowered output is checked by the floor checker, and `conv` stays narrow | `docs/decisions/decision-erased-word-level.md:39-40` | miscompilation |
| M.f | a trusted-core edit is reviewed alone | `decision-effect-facets.md:84-86` | a process rule; [[arcs/enforcement-arc]] carries it with `N25` |
| M.g | the judgment is frozen at staging, and in-place mutation is refused as unsound | `docs/decisions/decision-reflective-floor.md:27-40` | the running judgment reconfigured |
| M.h | no successor core runs uncertified | `decision-reflective-floor.md:61-64` | the running judgment reconfigured |
| M.i | migrated state conforms to the successor's types | `decision-reflective-floor.md:66-67` | the running judgment reconfigured |
| M.j | succession is initiated by a linear capability | `decision-reflective-floor.md:68-69` | a capability forged from a raw value |
| M.k | the port hand-over at cutover is atomic | `decision-reflective-floor.md:54-57` | the running judgment reconfigured |
| M.l | distinct-formulation judgment cores run on one input, and disagreement is a refusal | `decision-self-verification.md:23-26` | agreement that is correlated |
| M.m | the quorum refuses fewer than two live legs | [[goals/independent-judgment]] condition 3 | agreement that is correlated |
| M.n | the referee compares verdicts and names the two legs that disagreed | `open-edges.md:681-699` | agreement that is correlated |
| M.o | each ordered pair of cores owes an encoding, adequacy and conservativity | `decision-self-verification.md:214-224` | agreement that is correlated |
| M.p | only a strict order of cores exchanges soundness, and a cycle is refused | `decision-self-verification.md:233-238` | agreement that is correlated |
| M.q | `ck-prog` runs on every shipping compile in its own process, and output is withheld on `tck-err` | `decision-floor-check-per-compile.md:33-45` | miscompilation |
| M.r | every compile, run, check and build generation goes through one checked entry | `decision-floor-check-per-compile.md:170-174` | a compile path bypasses the check |
| M.s | a gate goes red when the per-compile check is cut | `decision-floor-check-per-compile.md:176-179` | a compile path bypasses the check |
| M.t | a condition holds the compiler's and the checker's own time and memory | `PRINCIPLES.md:66-69` | the mediator runs over budget |
| M.u | the fixpoint compare runs as a phase, each artifact checked non-empty | `docs/goals/self-hosting.md:33-37` | non-reproducible build |
| M.v | a second, independently produced compiler | `decision-self-verification.md:259-266` | a backdoor survives the fixpoint |
| M.w | the shipped form carries its own re-derivation, and `kernel-spec` has a size budget | `decision-self-verification.md:280-286` | [[goals/ownership-and-trust]] |
| M.x | the reference semantics `tal/spec.chiral` is reached as the golden object | [[goals/ownership-and-trust]] condition 3 | executors disagree on a value |
| M.y | the ledger tells enforcement against error from enforcement against an adversary | [[goals/independent-judgment]] condition 5 | [[goals/independent-judgment]] |
| M.z | several small independent proof checkers run over one proof object | `decision-split-checker.md:81-85` | a vacuous certificate |

### The reader's side

| id | obligation | source | class |
|---|---|---|---|
| DP.a | the folder, the reference interpreter and native code compute one value | `docs/definitions/design-principles.md:37-40` | executors disagree on a value |
| DP.b | a note's tense matches its build status | `design-principles.md:41-43` | [[goals/presentability]] |
| DP.c | no surface form carries two meanings | `design-principles.md:34-36` | `records/author-calls.md:538`, a ruling |

## Classes the principles add

These rows come from the obligations above and had no row before 2026-10-01.
Every cascade cell reads `no` unless the `state` cell says otherwise. Rows on the
ownership-and-trust track are marked OT: build-deferred and planned, per
[[decisions/decision-scope]].

| class | category | obligations | how it gets said | state | next | owner | crypto |
|---|---|---|---|---|---|---|---|
| a writable-executable image | memory | P1.k | a typed seal, mapped writable then sealed executable | `lib/lowering/x64/elf.chiral` emits one RWX `PT_LOAD` ([[status-ledger]], the W^X row) | R | `substrate-floor/SU1` (E20) | signature, code, owed (B1, B2): the executable segment is the one measured and signed at boot, and W^X keeps it so |
| secret residue survives drop | memory | P5.j | zeroing carried as a property down to the typed-assembly floor | none. ⚑ *2026-11-08: the floor property is what answers CWE-14, a clear the compiler deletes as a dead store (`records/findings.md` FD-159 §4, under CWE-733 at `CVCWECSV:605`). No shipping pass deletes a store today: `dead` drops only value instructions, and `i-bput` and `i-sput` fall to `(_ false)` (`lib/lowering/upper/optimize.chiral:171-178`); `x64-peep` drops a reload and keeps the store (`lib/lowering/x64/mach.chiral:1263-1264`). Nothing marks a clear as one, so a pass that deletes stores into a dead buffer would delete it. The byte builder's residue is `docs/banks/attack-position.md` Shard 1's, held by `E82`'s reset.* ⚑ *2026-11-18: the register half, two routes `docs/arcs/parts/lowering-and-emit-LE55.md` §5e names. ALU scratch holds secret-derived bits that `E301`'s O3 drops from the register map without clearing, and a status flag the zero idiom leaves undefined keeps a bit of the secret after its register is cleared, CWE-226 and CWE-1239 (`CVCWECSV:196`, `:827`). `E336` (`lowering-and-emit/LE55`, specced) holds both for a labelled value: V5 keeps a content state per register and for the flags, dirty after a step with a labelled source, and zeroes each dirty register at every call, tail call, return, syscall and grow-stub step; V6 makes the zero step `sub r32, r32`, which defines every status flag where `xor r32, r32` leaves AF undefined (LE55 §8 item 16); a mutant per leak-step kind.* | J | `custody-executes/CU4` (E40) for the wipe. The floor property is E56, held by no arc. OT. The register half for a labelled value is `E336` (`lowering-and-emit/LE55`) | seal and register key, memory, owed (M1): residue under the outer layer is ciphertext, its key in registers |
| a capability forged from a raw value | authority | P1.f, M.j | a linear capability mints only at an open or a receive | `adopt-fd` mints a linear `Fd` from any `I64` (`fd.port:32`) | R | `tool-authority/TA6` on the receive path, `TA13` the open mints, `TA14` the rule and its refusal (`056b993`) | keyed mark, memory, owed, no site; tag, wire, owed (S3) for a grant shown across the wire |
| a crossing declared outside its registry | authority | P1.g, P3.e | a module outside `lib/ports/` that declares a crossing is refused | 21 files outside `lib/ports/` declare an `extern` (`decision-tool-capability.md:135`) | J | `tool-authority/TA12`, widened to every extern, and `TA15`, which places each crossing or names it exempt (`056b993`) | none needed: placement over the program's own source |
| a crossing outside the port set passes the check | authority | P3.a | the port-check is the type-check | R, at check. `typing/port-gate` (`E261`, 2026-11-18) refuses it in `front-load` after `tot-gate` (`lib/lowering/compile-front.chiral:525`), its reason the `r-port` arm naming the def, the crossing and the profile (`lib/typing/diag.chiral:152`); H8 stays the floor at emit (`compile-emit.chiral:448`). Gated by Phase 4, 46/0 | none: built | `syscall-custody/SC6` (`ca2e010`). ⚑ *Measured that run: `bin/chirality check` exits 1 here, because the CLI compiles and the emit pass refuses (`bin/chirality:173`); the kernel accepts, and the class names the type checker.* | none needed: a check over the program's own source |
| a syscall issued by a non-chirality path | authority | P1.b, P1.d | a seccomp default-deny filter derived from the permitted set, and the widener recorded where the set is read | none | R | `syscall-custody/SC3` (E77), `SC4` (E162) | signature, code, owed (B1, B2) for the filter the image carries; keyed mark, ceremony, owed (M7) for who widened the set (P1.d) |
| a loaded artifact widens the port set | authority | P3.b | the port set is profile-invariant | none | R | `runtime-loading/RL3` | signature, code, owed (S2, B3): a loaded artifact's port set is its publisher's claim, verified once and cached |
| a B referent behind an A signature | authority | P1.j, P3.i, P5.n | B carried in the type; one generic bridge preserve-check on entry | inbound verification is CUT ([[status-ledger]], the inbound bridge row) | J | `bridge/C1`, `C2`, `C3`, `C5`; `sys-face/SF20` | tag, verdict, owed (B3, M8): the bridge's re-check kept as a tag under the cache law |
| a profile composite fails its requirement | authority | P3.c | three checks per profile | grants take no subtyping ([[status-ledger]], the subtyping row) | R | `bridge/C1` to `C3` for the ports leg. Whole-assembly conformance is E44, held by no arc (UNS-09). OT | none needed: a check over the assembly the profile names |
| a covert or timing channel | authority | P3.f, P3.g, P5.l | an information-flow grade with non-interference as a typed proof; constant time checked at the floor | no port exists for timing, cache or speculation (`PRINCIPLES.md:108-111`). ⚑ *2026-11-08: the class takes an output's length as a channel, CWE-203 (`records/findings.md` FD-159 §3, under CWE-200 at `CVCWECSV:174`): BREACH recovers a secret from compressed length alone. The grade has to cover length beside timing. No compressor exists in the tree to carry the BREACH route; for the byte builder the length is the caller's, a named limit at `docs/banks/attack-position.md` Shard 1.* | J | E44, E59, E60, held by no arc (UNS-09, UNS-19, UNS-20). OT | none needed: a flow and timing property; the crypto's own code owes it at `native-protocol/N5` |
| an irreversible effect escapes unconfined | authority | P3.h, P5.p | outbound confinement with a pre-commit gate | none | J | E73, held by no arc (UNS-24). OT | none needed: a confinement gate before the commit |
| a non-total subterm runs at compile time | resources | P2.g | `fold`, `specialize` and pregeneration run only total subterms | nothing in `lib/lowering/upper/optimize.chiral` reads totality | R | `enforcement/N32` (`docs/arcs/enforcement-arc.md:586`) | none needed: the program's own evaluation order |
| an effectful or partial term in an erased position | resources | P2.h | a quantity-0 position requires an empty row and totality | none | J | the design of `enforcement/N25` (E39). Unrostered at row grain | none needed: the program's own erased positions |
| a continuation dropped or escaping its node | resources | P2.j, P2.k, P2.m, P5.m | one linear closure per continuation; cancel synthesized and re-checked | none | J | `enforcement/N25` (E39) | none needed: the program's own continuations |
| binding time confused | resources | P2.l | a staging modality | nothing represents binding time in a type ([[status-ledger]], the Staging row) | J | E57, held by no arc (UNS-17). OT | none needed: the program's own staging |
| the mediator runs over budget | resources | M.t | a condition on the compiler's and the checker's own time and memory | none | J | `enforcement/N33` (`docs/arcs/enforcement-arc.md:587`) | none needed: the mediator's own cost |
| a below-minimum tier | data | P4.d, P5.h, P5.i | a tier carrier per axis, defaulting high | none | J | E74, held by no arc (UNS-25). OT | seal, tag and signature, every level, owed: the tier is their strength, at each site's size column (`crypto-primitives/K27`) |
| a checking rule written and never run | fidelity | P1.h | a closure assertion over `prog/compiler.prog` | 14 modules, 1,546 LOC, outside the closure (`## The systemic finding`) | G | unrostered. Suggested a `tool` row in [[arcs/lowering-and-emit-arc]] | none needed: a closure assertion over the compiler's own imports |
| a compile path bypasses the check | fidelity | P4.b, M.r, M.s | one checked entry that withholds output until a spawned checker answers `tck-ok` | 28 scripts under `tools/` call the binary directly (`decision-floor-check-per-compile.md:97-98`) | R | `enforcement/N8` (E18), under that draft decision | tag, verdict, owed (B3, M8): output carries the checker's tag, and a load without one refuses |
| a definition silently dropped | fidelity | P5.e | every definition's fate stated with evidence | `sk-defunc` blame is built (E187, phase 27). The success-arm fate is design | R | `enforcement/N1` (E184), `N4` (E187) | none needed: a fate stated for the program's own definitions |
| executors disagree on a value | fidelity | DP.a, P5.c, M.x | the folder, the reference interpreter and native code compute one value | `eval-prim` returns 0 for `=i`, `<i` and `<=i` (`tal/eval.chiral:86-95`) where `fold-cmp` computes them (`optimize.chiral:68`) | R | `enforcement/N13`, `N24`; the `eval-prim` repair is `N35` (`docs/arcs/enforcement-arc.md:589`) | none needed: executors of the program's own code compared |
| a backdoor survives the fixpoint | fidelity | M.v | diverse double-compiling | none | R | `ownership-and-trust/O1` (E53). OT | signature, code, owed (B1, B2): the shipped binary bound to the digest the diverse compile agreed on |
| the running judgment reconfigured | the checker | M.g, M.h, M.i, M.k | the judgment frozen at staging; succession certified | `typing/reflect-floor` is written and has no importer | C | `independent-judgment/J2` wires the model. Succession is E45, held by no arc (UNS-10). OT | signature, code, owed (B2): a successor core runs only under a verified signature |
| a vacuous certificate | the checker | M.b, M.c, M.d, M.z, P5.o | the demanded statement fixed at the socket | none | J | `independent-judgment/J5`. E52 is held by no arc and by no lens row. OT | tag, verdict, owed (M8): a kept certificate's tag binds it to the statement its socket demanded |
| agreement that is correlated | the checker | P5.k, M.l, M.m, M.n, M.o, M.p | distinct-formulation cores; a referee naming the disagreeing legs; a strict order for soundness | `ddc-bad-quorum` exists in `lib/evidence/ddc.chiral` and no fixture produces it | G | `independent-judgment/J1`, `J3`, `J4`; the referee `J6`, the core order `J7`, adequacy per pair `J11` (`fc6375e`) | tag, verdict, owed (M6): a leg's verdict reaches the referee tagged, so no answer from outside the legs counts |
| the checker rejects safe code unmeasured | the checker | P4.e, P4.f | each conservative checker's tax measured, its sacrifice stated | measured for `ck-prog` at 38,333 of 38,333 accepted (`decision-floor-check-per-compile.md:114-116`), and in part by `enforcement/N12`, `N15`, `N16`, `checker-core/CK10`. ⚑ *2026-11-08: two kernel refusals of safe programs, each one probe with no tax counted. Closed arithmetic in a type index is compared unnormalized, so `(Bw s n (+ 0 1))` is refused where `(Bw s n 1)` is wanted (P3c), owned by `checker-core/CK37`. A guard under `and` narrows neither conjunct, so `(and (<=i 0 k) (<i k 4096))` true proves no bound (P7), owned by `checker-core/CK38`. Both from `docs/arcs/parts/memory-discipline-M4.md` §10.2 and §10.5 K-c, K-d; each costs completeness and no soundness, and a variable index or nested guards route around it.* | a measurement per checker | `enforcement/N34` (`docs/arcs/enforcement-arc.md:588`) | none needed: a measurement of the checker's own rejections |

## Classes found 2026-10-01, by research and by probe

Eleven classes the obligations above did not reach. Eight are classes of
source and its reader, named by the research rows FD-66 to FD-68 in
[[records/findings]]. Two belong to the checker and were found by the probes
behind `.planning/FORM-INVENTORY.md`. One is the errors-as-values arc's
principle 1. The checker's own claim, that an accepted program does not fail
for a reason its types rule out, appears in no obligation row above, and that
is a gap in the derivation of 2026-10-01: a list derived by reading is as
complete as the reading. Columns as in `## Classes the principles add`.

| class | category | obligations | how it gets said | state | next | owner | crypto |
|---|---|---|---|---|---|---|---|
| a block whose extent the reader cannot see | source | DP.c | every grouping delimited, and indentation that disagrees with the delimiters refused (FD-66, CWE-483, goto fail) | s-expressions delimit every form. `paren-audit` checks balance only, and nothing compares indentation with structure | R | `surface-syntax/SY9`, its fixture `SY12` (`13c83be`) | none needed: a reading of the program's own source |
| assignment read as a comparison, or a wrong operator | source | DP.c | binding is its own form and never a value inside a test (FD-66, CWE-481, CWE-480) | by construction: the surface has no assignment expression, and `let` and `<-` are forms | N | `surface-syntax/SY3`, its fixture `SY12` (`13c83be`) | none needed: a reading of the program's own source |
| operator precedence misread | source | DP.c | no precedence table in a reader; where operators mix, grouping is required (FD-66, CWE-783) | by construction in raw s-expressions. The coder surface ruled for `surface-syntax/SY1` owes it | J | `surface-syntax/SY3`, its fixture `SY12` (`13c83be`) | none needed: a reading of the program's own source |
| a case arm falling through | source | DP.c | arms never fall through (FD-66, CWE-484) | by construction: a `case` arm is a separate form, and `jg-nonexhaustive` refuses a missing one | N | `surface-syntax/SY3`, its fixture `SY12` (`13c83be`) | none needed: a reading of the program's own source |
| look-alike, bidirectional or invisible characters in source | source | DP.c, P1.f | a typed text profile per position: identifiers built only from the profile, a scope keyed by confusable skeleton, invisible and bidi code points spelled as escapes (FD-68, `.planning/SYNTAX-REWORK.md`) | the reader accepts all three (`records/lenses/problems.md` PRB-102) | J | `surface-syntax/SY8`, blocked on the typed-text call (`13c83be`) | none needed: a typed text profile over source; a published name's binding is S1's |
| code run while reading source | source | DP.c | the reader reads data and runs nothing (FD-66, FD-67) | by construction today: `lib/surface/sexp.chiral` has no read-time evaluation and no reader extension | N | `surface-syntax/SY12` (`13c83be`) | none needed: the reader runs nothing |
| a reader exhausted by nesting or size | source | DP.c | nesting depth, token length and file size bounded, and the refusal names the bound (FD-67) | `MAX-DEPTH` is defined in `lib/surface/sexp.chiral` and nothing reads it | R | `checker-core/CK3` (`E102`) for depth; `surface-syntax/SY7` for token, file and expansion size (`13c83be`) | none needed: a bound on the reader |
| a literal that silently becomes another value | source | DP.c | an out-of-range literal refused (FD-66, FD-70) | an integer literal past `I64` wraps (PRB-108) | R | `surface-syntax/SY6` (`13c83be`) | none needed: a range on the program's own literals |
| a refinement whose operator silently changes meaning | the checker | DP.c | the operator slot is a closed set, refused outside it | every operator outside `>=`, `>`, `<=` and `<` reads as not-equal (PRB-106) | R | `checker-core/CK27` (`114ca90`) | none needed: a closed operator set |
| the checker accepts a program that crashes | the checker | none above; see the paragraph before this table | a definition's type checked equal to its earlier declaration | a `declare` and a later four-item `def` of another type both load, and the program exits 139 (PRB-107). ⚑ *2026-11-08: a second route, an effectful argument at a dependent seat substituted into a type. `seat-at` (`lib/typing/kernel.chiral:601`) checks a `w` argument at the ambient row and its text enters the codomain, where `conv` compares it by syntax, so two reads of one effectful length type as one index. On `E259`'s built `bbuf-new` (`lib/memory/buf.chiral:59`) at `(rd t)` inside `seal`, a loop to a second `(rd t)` writes 4,000 bytes into a 16 B cell with every refinement proven, and a `Bytes` allocated between reads 65, exit 65 (`records/lenses/problems.md` PRB-147; `docs/arcs/parts/memory-discipline-M4.md` §11.1 t4 to t7, §11.4 item 1). The bank files it under CWE-367 and CWE-787 (`docs/banks/attack-position.md:88`). PRB-147 reaches further: a region-state read, `bbuf-grow`, `buf-new`, `hbuf-new`, `buf-from-arr`, a `1` seat, a partial application, a closure parameter. The answer is a dependent seat that takes a pure argument only, refused as `jg-dep-effectful` (`docs/arcs/parts/checker-core-CK41.md:247`); `E84` closes its own route by binding the block's length (M4 §11.3). The read half of `E84`'s copy, every byte read through an unrefined `bget`, is `:54`'s and `:55`'s, owned by `diagnostics/L7` and `enforcement/N22`.* | R | `checker-core/CK28` (`114ca90`); `checker-core/CK41` (`E277`, specced) for an effectful argument at a dependent seat, PRB-147 | keyed mark, memory, owed, no site: the declaration route of `:468` |
| an error result dropped unhandled | resources | the errors-as-values arc's principle 1 | a result's error side carries quantity 1, and a written discard is the one way to drop it | no result type is declared that way; `r-usage` and `jg-nonexhaustive` are built | J | `errors-as-values/EV13` | none needed: a quantity on the program's own results |

## Classes found 2026-10-03, memory, by research

Ten memory classes the table at `:47-57` did not carry, from FD-78 in
[[records/findings]], read against the published taxonomies of memory failure
and memory attack with cryptography left out. FD-78 names twelve. Two are rows
already: integer overflow into a size or index is the overflow row at `:86`,
whose wrapped size leaves a short buffer that `:54` and `:55` own; stale data on
reuse is `:56`, whose owner cell carries the zero contract across a reset and a
reused cell, with the secret half at `:401`. Heap exhaustion is the
unbounded-allocation row at `:74`, so only its leak half is a row here. The
last two rows sit below the language and are named limits. No obligation in
`## From the principles` names these, so the obligations cell cites FD-78's
group. Columns as in `## Classes the principles add`.

| class | category | obligations | how it gets said | state | next | owner | crypto |
|---|---|---|---|---|---|---|---|
| type confusion: a value read at a type other than the one it was made at | memory | none above; FD-78 §3 | one type per definition, and an extern's declared signature checked against the primitive it names (CWE-843) | two routes check and crash. A `declare` and a later `def` of another type both load, and the program exits 139 (PRB-107, `:449`). An extern re-typed over a prim checks (`:52`, `:87`). `r-mismatch` (`lib/typing/diag.chiral:127`) can say it. ⚑ *2026-11-08: a third route, a compiler-known name re-declared over a library type. `be-base` lowers by its spelling to `nb-id` (`lib/lowering/tal/erase.chiral:124`), so re-declared from `(Bbuf s 4)` to `(Bbuf s 4096)` it reads a 4-byte `Bbuf` at 4096, and a put at 100 lands past the cell and reads back, exit 236 (`docs/arcs/parts/memory-discipline-M4.md` §11.1, probe forge1; §10.6 row 23). CWE-843 carries it into CWE-787.* ⚑ *2026-11-19: a fourth route, below the surface: an element fact broken through an alias typed at the wildcard. A generic callee holds a carrier's element at `tt-word`, which `tal-ty=?` meets with anything (PRB-74, `lib/lowering/tal/check.chiral:68-77`), so a write through that alias breaks a refinement another alias holds on the element (`docs/arcs/parts/lowering-and-emit-LE68.md` §5b, question 5). No element refinement reaches lowered code today. `lowering-and-emit/LE68` (designed, unminted) holds it by construction, carrying none.* | R | `checker-core/CK28` for the declaration route; `enforcement/N28` for the extern route; `enforcement/N70` (`E262`, specced) for a compiler-known name, its table taking `E84`'s four names (M4 §11.5 R3); the wildcard route `enforcement/N15` (`E345`, specced), then `lowering-and-emit/LE71` carries an element refinement | keyed mark, memory, owed, no site: a value carries the mark of the type it was made at, checked on use (queue RE1's two-axis rule) |
| a pointer forged from an integer | memory | none above; FD-78 §3 | an address derives only from an allocation, and no `I64` becomes one (CWE-822, CWE-123) | reachable through an extern re-typed over a prim. Probed 2026-10-03: `(extern str-len (-> I64 I64))` then `(str-len 4194304)` reads the image base and exits 127, the low byte of `\x7fELF`; `(str-len 4096)` exits 139. `:402` is the same shape for a capability. ⚑ *2026-11-18: a route below the surface, in the hand libraries. The arena and pool routines hand a raw address to `nb-get-u64`, `nb-put-u64` and `nb-pool-zero` as a cell at offset `-8`, so the cell routine's payload skip lands on the raw slot (`lib/lowering/tal/sys.chiral:155-158`, `:179-182`, `:1163-1164`), and an integer becomes a cell pointer at five functions, `nb-arena-commit`, `nb-arena-grow`, `nb-pool-write`, `nb-pool-read` and `nb-pool-close` (`docs/arcs/parts/lowering-and-emit-LE56.md` §2), CWE-822 and CWE-843. No program writes lower-level code today, so the route is the compiler's own. `lowering-and-emit/LE56` holds it by type: `tt-addr` only from `i-bptr`, `tt-raw` only from a syscall row or a parameter, neither related to `tt-word` (LE56 §5b).* | R | `enforcement/N28`; the capability half is `tool-authority/TA14` (`:402`); the `-8` route in the hand libraries is `lowering-and-emit/LE56` (designed, unminted) | keyed mark, memory, owed, no site: an address carries a mark only an allocation makes, checked on use |
| a reference outlives its region or its frame | memory | none above; FD-78 §3 | every value's region outlives its uses, and a closure's type names the region it captures (CWE-562) | the frame half holds by construction: no core term takes an address (`lib/surface/syntax.chiral:18-34`). The region half does not. A closure over a region handle escapes its block and checks, and the caller runs it twice (`docs/arcs/parts/memory-discipline-M8.md:228-231`, S4 and S15); a bare handle cannot escape (`docs/arcs/parts/memory-discipline-M8.md:221-223`, S2). No region module reaches the shipping closure (`:53`). ⚑ *2026-11-08: a second region route, a freed value cell crossing a scope's mark, arrives with `E83`'s free lists (`docs/arcs/parts/memory-discipline-M3.md` §9.3 item 5, §9.6 row 14; `docs/banks/attack-position.md:129`, no CWE pinned). Nothing is freed at `HEAD`, so no program reaches it today. Under a list blind to the mark, three routes: an older cell freed and reused inside a scope holds a pointer into the span `E82`'s reset zeroes, since the copy's window leaves a cell outside `[m, t)` as it is (`docs/arcs/parts/memory-discipline-M2.md:184`); a cell of the inner span still listed after the reset is handed out inside the zeroed span; and heads saved at entry and left full let a pop inside the scope take an older cell, which the restore lists again while it is live (M3 §10, the FIX table). `E83` holds it by construction: every consumed word but the link zeroed, then a cell below the current mark left to its region, the heads and the mark saved in the scope site's frame, emptied at entry and restored at its first zero, and the copy neither freeing nor popping, each with a mutant in its check (`docs/elements/ledger.md:174`).* | R | `memory-discipline/M9` the seal and `M6` the region reached, under the ruling at `records/author-calls.md:119`; a closure crossing a return is `checker-core/CK20`; a freed cell crossing a mark is `memory-discipline/M3` (`E83`, audited design, built after `E82`) | none needed: a lifetime rule over the program's own references |
| a format string read from run-time data | memory | none above; FD-78 §3 | a formatter whose arguments the checker types, so no run-time string selects reads (CWE-134) | by construction today: no routine in `lib/` reads a run-time string as directives. Rendering is the pure `Doc` algebra (`lib/prelude/doc.chiral:19-21`), and `fmt-pos` prints a source position (`lib/surface/sexp.chiral:164`) | N | unrostered. Suggested `checker-core`, a fixture that pins it | none needed: no run-time string selects reads |
| a release that does not match its allocation: a double free, the wrong release routine | memory | none above; FD-78 §3 | the linear rule at `:51` extended to the release site (CWE-763, CWE-415) | not reachable while nothing is reclaimed: the value-cell heap has no reclamation on any path (`docs/arcs/memory-discipline-arc.md:32-33`). The one written release, `mem-drop` on a linear `Pool` (`lib/memory/mem-linear.chiral:31-32`), sits in a module with no importer (`:53`) | J | `memory-discipline/M3`, `M6`, where reclamation first ships | none needed: the program's own releases |
| an access crosses a field inside one object, or code relies on layout | memory | none above; FD-78 §4 | bounds per sub-object (CWE-188) | by construction at the surface: no projection or offset form exists, a field is bound only by a `case` arm (`lib/surface/syntax.chiral:33-35`), and a byte buffer is a cell of its own, so a byte access past it is `:54`. Below the surface `ti-bget` takes a raw pointer (`lib/lowering/tal/ir.chiral:27`). Whether lowering can place a field access across a sibling was not measured | N | unrostered. Suggested `memory-discipline` beside `M8`, whose buffer is the first aggregate an index reaches into | none needed: a bound per sub-object |
| heap memory held past its last use, a leak | memory | none above; FD-78 §5 | reclamation under the discipline the profile names, with a ceiling that traps (CWE-401, CWE-770, CWE-1325) | every value cell, by design: peak RSS equals total bytes ever allocated (`docs/arcs/memory-discipline-arc.md:32-33`). The ceiling is the fixed arena's trap (`lib/lowering/x64/mach.chiral:461`), and exhaustion is the row at `:74` | R | `memory-discipline/M2`, `M3`, `M6` for reclamation; `M5` for the per-profile bound | none needed: the program's own reclamation |
| a speculated read past a bounds check | memory | none above; FD-78 §4 | an emit rule chosen per profile: a barrier after the check, or the index masked to its bound | none. `lfence` appears nowhere under `lib/lowering`, and the architectural trap a speculated load would pass is not built (`:54`). `:409` names speculation as a channel, in the authority category | R | unrostered. Suggested `lowering-and-emit`, after `:54`'s trap | none needed: an emit rule |
| bits flipped by a disturbance error (Rowhammer) | memory | none above; FD-78 §6 | none a language has: a typed program's invariants hold only while its bits hold | below the language. For the data they cover, the integrity layers detect it: verification on use against a register-held anchor (`docs/definitions/secure-datum-model.md:103-107`), register-held versioning (`docs/definitions/secure-datum-model.md:108-109`), and detection then response (`docs/definitions/secure-datum-model.md:114-116`) | n-a | none, a named limit | tag, memory, owed (M2): verification on use against a register-held anchor detects a flipped bit |
| memory read after power-off (cold-boot remanence), or by DMA | memory | none above; FD-78 §6 | none a language has | below the language. For the data they cover, encryption at rest with the key in registers (`docs/definitions/secure-datum-model.md:78-80`) and short residency with derive-on-use (`docs/definitions/secure-datum-model.md:91-92`) shrink what a dump yields. FD-78 pinned no source for DMA | n-a | none, a named limit | seal and register key, memory, owed (M1): a dump yields ciphertext, the key held in registers |

## Classes found 2026-10-03, by the coverage map

Twenty-five classes from FD-81 in [[records/findings]], which measured this list
against MITRE's CWE-1000 at its ten pillars and against STRIDE at its six
letters. FD-81 names 24 axes no row plots. The first 23 are rows here, in its
order, each with the CWE id or STRIDE letter it gives. Its 24th, maintainability,
is outside the list's scope (`:11`), and the last two rows are the two classes
the author ruled in its place on 2026-10-03 (queue CI16). Where FD-81 says an
axis is named in FD-72 or FD-80 without a row, the obligations cell cites that
finding. The state cell was measured against the tree on 2026-10-03 where it
names a file, and says so where it was not. Columns as in `## Classes the
principles add`, with `crypto` as at `:24`.

| class | category | obligations | how it gets said | state | next | owner | crypto |
|---|---|---|---|---|---|---|---|
| a principal or peer accepted without being authenticated | authority | none above; FD-81 axis 1, CWE-287, S; FD-72 surface 4 | a peer's identity proved in a handshake before any byte it sends is trusted | none. No handshake exists under `lib/`: `handshake`, `noise` and `x25519` match one comment (`lib/surface/pretty.chiral:291`) | J | `native-protocol/N4` the handshake; `crypto-primitives/K12` the PAKE, `K42` a published key bound to its name | signature and tag, wire, owed (W8; S2 for a stranger) |
| a channel not bound to its intended endpoint, or data of unchecked origin | authority | none above; FD-81 axis 2, CWE-923, CWE-346, S; FD-72 surface 4 | the channel's key derived from the handshake that authenticated its peer, so a datum opens only from that peer | none, as the row above | J | `native-protocol/N4` | tag, wire, owed (W1, W2, W8) |
| a replayed message or stale state accepted | authority | none above; FD-81 axis 3, CWE-294, S; FD-72 surface 3 | a nonce or version carried in the type and checked on receipt | none. Outside `lib/crypto/` no module names a nonce. ⚑ *2026-11-19: a site `UP25` §5h (`E359`) names: an admission replayed, or used for other bytes, CWE-294 (`CVCWECSV:254`), held by the run id drawn from the record's head (`KC82.md:204`), the digest and the term bound in the linear admission value.* | J | `crypto-primitives/K30` the nonce discipline; `key-custody/KC69` per-bundle freshness | keyed mark, wire, owed (W5); tag over a version, memory and storage, owed (M2, M3) |
| a prompt spoofed: the trusted path | authority | none above; FD-81 axis 4, S; FD-72 surface 5 | a factor's input and a ceremony's prompt cross only a seam whose type names the trusted device and the caller | none; no ceremony is built | J | `key-custody/KC75` | none needed: the seam's type names the device; a prompt from off the device is the first row's |
| a security event not recorded | authority | none above; FD-81 axis 5, CWE-778, R | each grant, revocation, ceremony and widening appended to a record the program cannot skip | none. No `.port` under `lib/ports/` declares a log; P1.d (`:277`) records one widener and is unbuilt. ⚑ *2026-11-19: a site `UP25` §5h (`E359`) names: an admission or a stage transition left unrecorded, CWE-778 (`CVCWECSV:630`), held by every event a `KC74` entry and a run cell that refuses to start on a broken record.* | J | `key-custody/KC74` the audit trail; `syscall-custody/SC4` for P1.d | keyed mark, ceremony, owed (M7) |
| a record altered, truncated, or forged by its input | data | none above; FD-81 axis 6, CWE-117, R; FD-72 surface 9 | each entry chained to the one before under a key, copies held by independent writers, and an entry a typed value so no input forges one | none | J | `key-custody/KC74` | keyed mark, ceremony, owed (M7) |
| a message's origin deniable | authority | none above; FD-81 axis 7, R; FD-72 surfaces 7 and 9 | a signature over the message, verified and kept | none. `:423` holds a vacuous certificate, and no message carries a signature | J | `crypto-primitives/K8`, `K9` the signature; `K46` its conversion at the receiver | signature, wire, owed (S2; B2 for code) |
| data altered in transit or at rest | data | none above; FD-81 axis 8, CWE-924, CWE-345, T; FD-72 surfaces 1 and 2 | a tag over every datum that crosses a wire or rests on storage, bound to its context and checked before use | none at any site. The working seal and tag are built at `lib/crypto/chacha.chiral` and `lib/crypto/poly1305.chiral`, and only `tools/test/crypto.sh` and `tools/bench/crypto-kernel.sh` reach them | J | `crypto-primitives/K19` the AEAD; `native-protocol/N4` the framing | tag, wire and storage, owed (W1, W2, M3, M9, S1) |
| data read in transit or in storage | data | none above; FD-81 axis 9, CWE-311, CWE-319, CWE-922, I | a seal over every datum that leaves memory, its key never in the clear | none, as the row above | J | `crypto-primitives/K19`, `K26` the wide-block cipher; `native-protocol/N4` | seal, wire and storage, owed (W1, W4, W6, M3, M9) |
| a broken or weak algorithm, or randomness that is not random | data | none above; FD-81 axis 10, CWE-327, CWE-330 | the algorithm a closed sum the verifier reads, and entropy drawn from one linear source | none. `getrandom` and `urandom` appear nowhere under `lib/`. `:416` holds a tier below minimum, which is strength | J | `crypto-primitives/K28` the `alg` sum, `K18` the randomness discipline; `native-protocol/N2` the entropy crossing | every primitive, every level, owed: the class is the primitives' own (M10 for a key from a human secret) |
| data injected into a downstream interpreter, a command line or a path | data | none above; FD-81 axis 11, CWE-74, CWE-78 | a command built as a typed argument vector, never a string another program parses | in part. No module under `lib/` names `/bin/sh` or `-c`. `raw-proc-spawn` takes one `Bytes` (`lib/runtime/proc.chiral:110`), and how it is split into arguments was not measured | J | `tool-authority/TA7` | none needed: a structural encoding of the program's own output |
| output not encoded for its reader | data | none above; FD-81 axis 12, CWE-116 | output built by a codec derived from a declared form, so no byte of data reads as structure | none for a wire form: the derived codec is open. Terminal output was not measured | J | `diagnostics/W1` (E183) | none needed: a structural encoding of the program's own output |
| a name resolved to another object: path traversal, link following | authority | none above; FD-81 axis 13, CWE-706, CWE-22 | a name resolved beneath a directory descriptor the program holds, with link following a stated flag | none. `open-rw` and `open-create` take a raw path (`lib/ports/file.port:14-15`), and `O_NOFOLLOW` appears nowhere under `lib/`. `:67` holds path naming as ambient authority and `:114` as TOCTOU | J | `tool-authority/TA9`; `concurrency/CC10` | none needed for a path, a resolution rule; a stored object named by content carries a mark (M9, S1) |
| a reference into another sphere controlled from outside | authority | none above; FD-81 axis 14, CWE-610 | a reference taken from input names an object only inside a capability the program holds | none, as the row above | J | `tool-authority/TA9`, `TA13` | none needed: a capability rule; a public value fetched by name is S1's |
| a flood: a rate or a pool exhausted from outside | resources | none above; FD-81 axis 15, CWE-799, CWE-410, D | a budget per peer carried in the session's type, and admission refused past it | none. `:74` and `:76` bound one program's own consumption | J | unrostered. Suggested `native-protocol` beside `N4` | tag, wire, owed (W2): a hop drops unauthenticated junk before spending on it |
| protocol steps taken out of order | data | none above; FD-81 axis 16, CWE-841, CWE-696; FD-80 | the protocol a session type, so a step out of order does not check | none | J | `concurrency/CC8`; `native-protocol/N4` the framing | none needed: a session type over the program's own sends and receives; a peer's forged step is the second row's |
| a process meant to run forever stops being productive | resources | none above; FD-81 axis 17, D; FD-80 | each step of an endless process guarded to finish, and a deliberate stop typed as a branch of the endless type | none. `:73` covers terminating functions only | J | unrostered. Suggested `enforcement` beside `N30` | none needed: the program's own progress |
| a regular expression whose step cost explodes | resources | none above; FD-81 axis 18, CWE-1333, D; FD-80 | the matcher linear per search, which FD-82 finds is a property of the engine | by construction in the one matcher: Antimirov partial derivatives with the live set bounded (`lib/text/matcher.chiral:1-3`), so nothing backtracks. No bound is in its type and nothing gates the cost | N | `zero-python/Z1` (E173); a typed bound is `enforcement/N30` | none needed: the program's own cost |
| arithmetic wrong beyond overflow: off by one, a size, underflow, a shift, precision | data | none above; FD-81 axis 19, CWE-193, CWE-131, CWE-191, CWE-1335, CWE-1339 | refinements over sizes and indices, and a shift count refused past the width | none. `:86` names overflow and division by zero. ⚑ *2026-11-08: a size computed by one walk and bytes written by another is CWE-131's two-pass form (`docs/banks/attack-position.md:84`). Emit computes every offset twice, in `place` (`lib/lowering/mach/asm-reloc.chiral:50-61`) and in `mat-chunks` (`:119-132`); the two agree arm by arm through `asm-size` (`:34-40`), `check-len` halts on a relocation of the wrong size (`:85-89`), and nothing compares the walks' totals. No buffer is sized from `place` today, so a disagreement resolves a label to a wrong offset, `:94`'s miscompilation, and overruns nothing. `memory-discipline/M4` (`E84`) sizes emit's image from `place` and holds the class by type: the allocation and every write read one bound length, a long walk ends at the `(<i c n)` false arm and a short one at `bld-cut` (`docs/arcs/parts/memory-discipline-M4.md` §10.3, §10.4 row 16). Published assemblers check the fill against the size by assertion only (`records/findings.md` FD-160 §1).* | J | unrostered beyond `enforcement/N31`, which refuses overflow and a zero divisor; the shift's two kinds are `lowering-and-emit/LE12` | none needed: arithmetic over the program's own values |
| a regular expression that means other than intended | data | none above; FD-81 axis 20, CWE-185 | a pattern a typed value, checked against named strings it must and must not match | the matcher is built (`text-tools/P1`, E173), and nothing checks a pattern against its intent | J | unrostered. Suggested `text-tools` beside `P1` | none needed: the program's own patterns |
| an exceptional condition handled wrongly | resources | none above; FD-81 axis 21, CWE-755 | a handler discharges a declared effect row at a boundary, its arm typed for the error it takes | none. `:450` holds the dropped error | J | `errors-as-values/EV16` | none needed: the program's own handlers |
| malformed structure, or a physical condition, mishandled | data | none above; FD-81 axis 22, CWE-228, CWE-1384 | every reader refuses malformed input with a judgment naming the bound; a physical condition sits below the language | for source, `:446`. Other readers were not measured. Physical conditions are a named limit beside `:476` and `:477`. ⚑ *2026-11-08: a length field that disagrees with its payload is malformed structure, CWE-130 (`records/findings.md` FD-159 §2, Heartbleed), filed by CWE-1000 under CWE-240 at `CVCWECSV:209` beside CWE-228. The read past the payload is `:54` and `:55`, and the reused bytes it returned are `:56` and `:401`. For the byte builder the sealed length is the cursor and no supplied number sets it (`docs/banks/attack-position.md` Shard 1); parsers and decoders are its Shard 4, unswept.* ⚑ *2026-11-22: a crash-torn append read as data is this row's persisted-write case, instanced by `crypto-primitives/K63` (`E415`) §9.3 row 34 (`docs/arcs/parts/crypto-primitives-K63.md:1051`, `:1061`). The record writes each frame before the sealed state, so a crash leaves a tail past the sealed `n` and a cut leaves fewer frames, and the reader reports a tail at n + 1 with frames 1 to n checked (`docs/arcs/parts/crypto-primitives-K63.md:581`, `:945`). A power loss persisting the state before the frame stays a limit until the sync crossing, `sys-face/SF21`, lowers.* | R | `surface-syntax/SY7`, `checker-core/CK3` for source; physical conditions none, a named limit | tag, wire and storage, owed (W1, M9): input from another party fails its tag before any reader parses it |
| principals confused: ownership, users, privilege misused, the rogue administrator | authority | none above; FD-81 axis 23, CWE-282, CWE-286, E | each person's stall isolated by type and by key, and no root one administrator holds | none. This list states one user and its own programs | J | `key-custody/KC25` two people isolated, `KC10` no root; `crypto-primitives/K17` no principal in a crypto module | register key and seal, ceremony, owed (M3, M4) |
| error feedback that fails its reader: a diagnostic that misleads, or omits the cause or the site | the checker | none above; in place of FD-81 axis 24, ruled by the author 2026-10-03 (queue CI16) | a refusal a value that carries its cause, its site and what was expected, rendered from that value | in part. `Reason` is a typed sum (`diagnostics/V1`, E157). Def, declare and extern refusals arrive as relayed text (`:148-152`), and eight shipping refusals carry no line (PRB-104) | R | `diagnostics/V5`; `errors-as-values/EV15` | none needed: the checker's own text to its own reader |
| a chirality tool replacing git admits a failure it must refuse: history altered, a change of unverifiable origin, a merge that loses a change silently | fidelity | none above; in place of FD-81 axis 24, ruled by the author 2026-10-03 (queue CI16) | history append-only and chained, each change signed by its author, and a merge refused when it drops a change | none. No such tool exists in the tree | J | unrostered. No goal or arc holds a tool that replaces git | keyed mark and signature, storage, owed, no site: each change named by its mark, chained to the one before, and signed |

## The cascade

Where each cell comes from. The cells restate rules the tree already held, so
none of them is new.

| cell | source |
|---|---|
| **J** | `## What the checker can actually refuse today`: a rule cannot refuse what the vocabulary cannot say |
| **R**, **C** | [[status-ledger]]'s rungs: built and adopted are two states, and SEEDED means nothing reaches it |
| **P**, **N** | `## Test discipline this implies`, items 1 and 2 |
| **C**, the closure half | `## Test discipline this implies`, item 3 |
| **G** | [[status-ledger]], ENFORCED: a check in the kernel, the loader or the suite fails when the property stops holding |
| **M** | [[goals/enforcement]] condition 4, a named mutant that is actually run |

A cell reads `yes` with its citation, `part` with what is missing, `no`, or
`n-a` where the cell has no meaning for the class.

**Superseded 2026-10-01: the state column.** Each table carried one `state`
cell, read by this legend. The cascade replaced it because one word could not
say which cell was missing.

| state | meant | cascade reading |
|---|---|---|
| **refuses** | in the compiler binary, with a judgment, and it rejects the bad case | J, R and C; says nothing of P to M |
| **partial** | some of the class is caught | R reads `part` |
| **unwired** | the module is written and is **not in the compiler binary** | R without C, SEEDED |
| **design** | decided on paper, no module | DESIGNED |
| **none** | nothing exists | every cell `no` |
| **by construction** | the language has no way to express the failure | `n-a`, and the row names what would break it |

⚑ **Unwired was the important one, and it is the C cell.** Built and unreached is
a separate state from unbuilt, and `## The systemic finding` measures it.

## Classes found 2026-11-18, by the lowering designs

Fourteen classes that four `lowering-and-emit` designs of 2026-11-18 name as
absent from this list, each in its position sweep: `LE54` (`E334`, calling
conventions) §5a, `LE55` (`E336`, secrets in registers) §5e, `LE56` (checked
blocks) §5b and `LE58` (program placement) §5f, all under
`docs/arcs/parts/lowering-and-emit-LE<NN>.md`. Four were rows already under
another name and carry a dated note there: a placement disagreement between
caller and callee is `:87`'s placement half; ALU scratch residue and a flag
the zero idiom leaves undefined are `:401`'s register half; the `-8` idiom is
a route of `:469`. The ten below are new. This section sits after `## The
cascade` because the tables above it are cited by line across the tree. No
obligation in `## From the principles` names these, so the obligations cell
cites the design's section. Columns as in `## Classes the principles add`,
with `crypto` as at `:24`.

| class | category | obligations | how it gets said | state | next | owner | crypto |
|---|---|---|---|---|---|---|---|
| a callee changes a register its caller relies on | fidelity | none above; `LE54` §5a | a convention record on each function's type naming the registers a callee saves and the ones it keeps untouched, checked at every call and return. No CWE entry (`LE54` §2's queries) | held under one convention: `E301`'s O3 and O5 check its boundaries (specced), and no slot encoding writes `rbx` or `r12` to `r15` (`docs/arcs/parts/emitted-speed-X19.md:418-420`). A second convention arrives with `emitted-speed/X23`, per known callee | R | `lowering-and-emit/LE54` (`E334`, specced): C1's drop and C2 in `E301`'s checker, C3 for `kept`, C5 for conformer-written labels | none needed: a placement rule over the program's own emitted code |
| a tail call returns through a convention its caller's caller does not expect | fidelity | none above; `LE54` §5a | at a tail call the callee's result locations equal the caller's, and the callee saves or keeps every register the caller promised (C4). No CWE entry | not reachable while one convention exists | R | `E334`: C4 in the emit judge, gate rows J5 and J6 | none needed: a placement rule over the program's own emitted code |
| a foreign callee entered with its entry state unmet: the stack misaligned, `DF` set, or the x87, MXCSR or vector-count state it assumes | fidelity | none above; `LE54` §5a | a foreign record carrying the callee's obligations beyond registers, and a foreign callee refused until a row admits one. No CWE entry; the System V psABI states the entry state (`.planning/sources/PSABILEVELS.txt:472`, `:523-527`) | not reachable: one `PT_LOAD`, no import table, and an unknown label refused at assembly, so no foreign symbol links (`LE54` §5.3 row 9). The stack residue is measured at 0 at every encoder-emitted call and 8 under `arena-grow` (`LE54` §2) | R | `E334`: `cv-foreign` refused at emit, gate row J4 and its mutant; the obligations listed on `conv-sysv-c` pass to the row that admits a foreign callee, which no arc holds | none needed: machine state at a call the image never makes |
| a register-resident secret stored into memory by the program | memory | none above; `LE55` §5e | a residency rung on the secrecy label, `reg` by default and `mem` stated, and a store of a `reg` word into memory refused, CWE-316 and CWE-212 (`CVCWECSV:275`, `:186`) | nothing refuses it: a program writes a labelled value into a heap cell and checks. The compiler's own spill of it is `E301`'s O10 | R | `lowering-and-emit/LE55` (`E336`, specced): V2, refusal `rf-store`, its mutant; the label's carrier waits on `crypto-primitives/K68` | seal, memory, owed (M1): a value that must reach memory is stated `mem`, or leaves the label as ciphertext through `K68`'s declassification (`LE55` §5d row 4) |
| a secret-derived value the lowering leaves unlabelled, outside every check | fidelity | none above; `LE55` §5e | label closure over every lowered step: a step with a labelled source writes a labelled destination at the strongest source rung, a continuation jump and a return included, and `K68`'s declassification is the one exit, CWE-200 (`CVCWECSV:174`) | the labelled set is the lowering's annotation, and nothing on the shipping path checks that a secret-derived value stays in it (`LE55` §8 item 17) | R | `E336`: V8, refusal `rf-flow`, its mutant | none needed: a closure over the compiler's own annotations |
| the physical register file or a microarchitectural buffer keeps the bits an architectural zero cleared | memory | none above; `LE55` §5e | none a language has: a zero idiom may rename the register and leave the old physical copy (CWE-1342, CWE-1421, CWE-1303 at `CVCWECSV:922`, `:937`, `:891`) | below the language. Whether an x86 zero idiom overwrites the physical register or only renames it is owed research, the `FD` row `LE55` §7 names | n-a | none, a named limit at `key-custody/KC95` | none needed: below the language, and the register-held key is the datum it exposes (`KC95`) |
| the allocator re-entered from inside itself | memory | none above; `LE56` §5b; `docs/banks/attack-position.md:126` | the blocks reachable from the allocator's grow routine hold no allocation and call none that does, checked over the call graph, CWE-1265 (`CVCWECSV:853`) | holds by review: `nb-arena-grow` runs inside the `alo` and `bnw` encodings, and its closure, `nb-arena-commit`, `nb-arena-fail`, `nb-get-u64`, `nb-put-u64`, `nb-put-u32` and `nb-sys-mprotect`, allocates nothing (`lib/lowering/tal/sys.chiral:176-205`; `LE56` §5a row B7). Nothing gates it | R | `lowering-and-emit/LE56` (designed, unminted): B7 with a mutant | none needed: the allocator's own call graph |
| a tracer attached before the process protects itself | authority | none above; `LE58` §5f | the entry reads its own tracer after it turns dumping off and before the program's first instruction, and exits when one is present, CWE-668 (`CVCWECSV:569`) | a tracer attached at start survives a later `prctl` (`LE58` probe p3), and nothing reads `TracerPid` | R | `lowering-and-emit/LE58` (designed, unminted): PG6 step 2, exit `seal-traced`, executed row X4 with a mutant | none needed: a check of the process's own state at its entry |
| a process undoes its own protection by a credential or `prctl` call | authority | none above; `LE58` §5f | an image refused when it holds a relaxing registry row: `ptrace`, `prctl` outside the seal routine, or a `set*id` call, each of which resets dumpable, CWE-270 (`CVCWECSV:232`) | not reachable: no relaxing crossing is registered, and no rule guards the registry's next row | R | `LE58`: PG5 (c), refusal `pg-relax`, gate row C3 | none needed: a refusal over the image's own registry rows |
| a power-state transition writes RAM and registers to disk | memory | none above; `LE58` §5f | hibernation inhibited for the process's life, and a kernel that cannot inhibit it refused at the entry, CWE-1272 (`CVCWECSV:860`) | no inhibition. A hibernation image holds each frozen task's kernel stack, where its user registers sit (FD-190, an inference `LE58` §5c states) | R | `LE58`: PG6 step 4, a `memfd_secret` mapping held for the process's life, exit `seal-hibernate`, executed row X5; a limit where the requirement reads `open` | none needed: a transition inhibited at the entry |

## Counts, 2026-10-01

**54 classes**: the 28 the six categories carried, and 26 the principles add.
⚑ *2026-10-01, later the same day: **65 classes**, with 11 found by research and
probe (`## Classes found 2026-10-01`). Three of them hold by construction and owe
a negative fixture to be gated, and the other eight sit at `none` or `part`.
The tables below count the original 28.*
⚑ *2026-10-01, R6: **66 classes**. [[records/author-calls]] `:96` (c) split
buffer overread and overwrite into two properties, *an access leaves its
buffer*, enforced by a trap on every access path, and *a reachable call traps*,
cell J. The tables below count the pair once, as the one class of the 28.*
⚑ *2026-10-03: **76 classes**, with 10 memory classes found by research
(`## Classes found 2026-10-03, memory, by research`, from FD-78). Two hold by
construction and owe a fixture, one is not reachable while nothing is
reclaimed, two sit below the language as named limits, and the other five sit at
`none` or `part`. FD-78's other two categories were rows already.*
⚑ *2026-10-03, CI16: **101 classes**, with 25 found by the coverage map (`## Classes found 2026-10-03, by the coverage map`, from FD-81): its axes 1 to 23, and the two the author ruled in place of axis 24. One holds by construction and owes a gate, three sit at `part`, and the other 21 at `none`. Every class row now carries a `crypto` cell (`:24`): 33 read owed, 20 of the 76 and 13 of the 25, and 68 read none needed; none reads designed or built.*
⚑ *2026-11-18, later: **112 classes**, hash flooding (CWE-407) added from `LE53`'s design.* ⚑ *2026-11-18: **111 classes**, with 10 found by four `lowering-and-emit` designs (`## Classes found 2026-11-18, by the lowering designs`): three from `LE54`, three from `LE55`, one from `LE56`, three from `LE58`. Four more the designs named were rows already and carry a note at `:87`, `:401` and `:469`. Of the ten, one holds under one convention, three are not reachable today, one holds by review, one sits below the language as a named limit, and four sit at `none`. One new crypto cell reads owed, so 34 read owed and 77 none needed.* ⚑ *2026-11-19: **134 classes**, with the five of `## Classes found 2026-11-19, by the shrednet designs` and seventeen of `## Classes found 2026-11-19, by the seal, provenance, index-proof and admission designs`: seven from `LE58` and its folded `LE66`, two from `LE64`, eight from `UP25`. Four more those designs named were rows already and carry a note at `:114`, `:496` and `:498`. Of the seventeen none is built: fifteen are held in the design of a specced element (`E360`, `E346`, `E359`), one is removed by construction in `E360`'s design, and one is a named limit at rung 1, `O15`'s. Two new crypto cells read owed and fifteen none needed.*

The 28, by rung:

⚑ *2026-10-03: recounted on the rung split at `records/author-calls.md:549`. ENFORCED in whole or in part falls from 9 to 5, and GATED, UNPROVEN holds the 4 moved: syscalls never declared, non-termination, non-exhaustive branches and out-of-range values. The second table is the 2026-10-01 count.*

| rung | classes, 2026-10-03 |
|---|---|
| ENFORCED, in whole or in part | 5 |
| GATED, UNPROVEN, in whole or in part | 4 |
| IMPLEMENTED | 5 |
| SEEDED | 1 |
| DESIGNED | 4 |
| none | 8 |
| by construction | 1 |


| rung | classes |
|---|---|
| ENFORCED, in whole or in part | 9 |
| IMPLEMENTED | 5 |
| SEEDED | 1 |
| DESIGNED | 4 |
| none | 8 |
| by construction | 1 |

The 28, by the next cell missing:

| next | classes |
|---|---|
| J | 16 |
| R | 8 |
| C | 1 |
| G | 2 |
| M | 1 |
| an attacker chooses keys that collide in a hash map, so each lookup degrades to a scan (hash flooding) | resources | none above; `LE53` §5a, Shard 11 of [[banks/attack-position]] | a map whose collision cost is bounded by construction: `LE53`'s hashed trie keeps each leaf's bucket an ordered map under the key's order, so a colliding key set costs a logarithm with no secret (CWE-407) | not reachable today: the compiler's hot maps are association lists and `E27` ordered maps (the label table, `SigV`'s ctors), linear or logarithmic for every key | `LE53` minted as `E340`, SPEC audited (Phase 137) | `lowering-and-emit/LE53` | none needed (a keyed hash upgrades the seat, `records/author-calls.md:773`) |

**One class is fully enforced**, IO from something that reads as pure, on its
one bit: every cell from J to M reads `yes`. Sixteen of the 28 have J as the
next cell, that one included for the effect row beyond its bit. Of the 26 the
principles add, 9 are OT and the other 17 sit at `none` or `part`.

⚑ *The 2026-09-01 counts read: 28 classes, 6 refuses, 5 partial, 3 unwired, 2
design, 1 by construction, 11 none.*

⚑ Deduplicated 2026-09-01. Five rows came out. "FFI signature disagreement" and
"link and ABI mismatch" were one class written twice. "Memory discipline per
program", "effectful and dependent code never lowering", "type information
discarded at codegen" and "reference semantics to check against" are features and
mechanism state. They moved into the rows and notes they belong to.

## Classes found 2026-11-19, by the shrednet designs

Five classes that `shrednet` designs name as absent from this list: `SN10`
(`E354`, the parcel codec) §The position, `SN9` (`E347`, the beat) residue and
`SN42` (`E350`, the route primitive) residue, under
`docs/arcs/parts/shrednet-SN<NN>.md`. This section sits at the end because the
tables above are cited by line. Columns as in `## Classes found 2026-11-18`.

| class | category | obligations | how it gets said | state | next | owner | crypto |
|---|---|---|---|---|---|---|---|
| two readers of one wire format disagree on what a frame says (a parser differential) | fidelity | none above; `SN10` §The position | one decoder per format, every other reader holding the decoded value and never the bytes, CWE-436 and CWE-115 (`CVCWECSV:376`, `:98`) | held by construction in `E354`'s design | `E354` built | `shrednet/SN10` | no |
| a frame read at a weaker protection form than it was written | authority | none above; `SN10` §The position | the form is the link's type index, never a byte of the frame, and the weaker decoder refuses a frame carrying the stronger form's fields, CWE-757 (`CVCWECSV:610`) | held by construction in `E354`'s design | `E354` built | `shrednet/SN10` | yes |
| trailing data accepted after a fixed-length frame | fidelity | none above; `SN10` §The position | length equality at decode, never a minimum, CWE-349 (`CVCWECSV:307`) | held by construction in `E354`'s design | `E354` built | `shrednet/SN10` | no |
| traffic shape leaks what a link carries (timing, volume, rate) | authority | none above; `SN9` residue | a fixed per-link schedule sending one parcel per beat, real or idle, the rate never adapting; idle and real indistinguishable only under the seal | the schedule designed (`E347`), indistinguishability waits on `SN30`, `SN31` | `E347` built | `shrednet/SN9` | yes |
| a route that makes a node send more than it received (route amplification) | authority | none above; `SN42` residue | a route is a value one router decides; a node reads only its own step and forwards one parcel per parcel, so no route can name a node twice to multiply load | open: `SN12`'s hop view and `SN18`'s router carry it | `SN18` designed | `shrednet/SN18` | no |

## Classes found 2026-11-19, by the seal, provenance, index-proof and admission designs

Seventeen classes that four designs name as absent from this list: `LE58`
(`E360`, program placement and the sealed entry) §5f, with the four of the
folded `LE66` (the sealed image's provenance, closed into `E360`) from its §5
and §5f sweep; `LE64` (`E346`, a checked proof of each index at the lower
level) §5b, which §5 owes here; and `UP25` (`E359`, the admission ceremony for
unchecked code) §5h, its CWE-1188 and CWE-345 rows added by the re-audit of
2026-11-19. All under `docs/arcs/parts/`. Four more the designs named were rows
already and carry a dated note: a launcher's check raced against its exec and
the bytes run differing from the bytes admitted at `:114`, an admission
replayed at `:496`, an admission left unrecorded at `:498`. This section sits
at the end because the tables above are cited by line. Columns as in `##
Classes found 2026-11-18`; a probe, gate row or step named in a cell is the
design's own.

| class | category | obligations | how it gets said | state | next | owner | crypto |
|---|---|---|---|---|---|---|---|
| an observer keeps what it acquired before the protection was applied: a perf event, a memory descriptor, a seccomp notifier | authority | none above; `LE58` §5f, the first table | the protection precedes every acquisition an observer could keep: the image enters through a set-group-id `execve`, which removes perf events and leaves an earlier memory descriptor on the old image, `no_new_privs` withholds the group, and step 0 refuses an entry that arrived otherwise, CWE-367 and CWE-696 (`CVCWECSV:322`, `:594`) | open today: an event opened before the seal samples registers after it, the descriptor reads and writes, and the notifier answers the seal's calls (`LE58` probes p9, p10). The kernel half is measured (p11, H3; C3, C4) | R | `lowering-and-emit/LE58` (`E360`, specced): step 0, gate row X8 | none needed: the order of the process's own entry |
| an observer holding every capability in the user namespace the process runs in (a namespace owner) | authority | none above; `LE58` §5f, the first table | the entry refuses to run under a namespace whose owner is not admitted, and the program's placement clause names the admitted holders by name (`namespace-owner`), CWE-269 (`CVCWECSV:231`) | open today: attach after the seal succeeds from the namespace's owner (`LE58` probe p8) | R | `E360`: PG6 step 1b, gate row X11; under the launcher the kernel's mapping rule first (N1), row X12 | none needed: a privilege the kernel grants, refused at the entry |
| a sealed image rewritten or replaced between entries by a party that can write the file or its directory | authority | none above; `LE66` §5f, folded into `LE58` §5f | the install owner is the root of trust: root installs the image in a root-only chain, and a check outside the image walks that chain on the descriptor it executes, CWE-732 and CWE-276 (`CVCWECSV:604`, `:237`) | open today: every image is its compiler's user's at 0755 (`bin/chirality:137`), and one rewritten (`LE66` R1c) or replaced at its path (R3) passes step 0 | R | `lowering-and-emit/LE66` (closed into `E360`): PG8's chain predicate, gate rows V4, V5; step 0b's witness, rows V1, V2; the install `ownership-and-trust/O15` | signature, code, owed (B1, B2) at rung 2, `ownership-and-trust/O16`; at rung 1 root's install holds it with no crypto (`LE66` §5) |
| a sealed image's pages served by a filesystem its observer controls | authority | none above; `LE66` §5f, folded into `LE58` §5f | the fixed path lies in root's tree, and the kernel withholds set-id on a mount the party made, CWE-345 (`CVCWECSV:303`) | open today: an unprivileged mount reports any owner (FD-215) | R | `E360`: under the launcher the kernel's set-id rule (LXNAMESPACEC:5722-5723); without it step 0b's set-id test | none needed: a mount the kernel refuses to confer set-id from |
| an image's authenticity read from the image itself | authority | none above; `LE66` §5f, folded into `LE58` §5f | every holding check sits outside what it checks, and a check inside the image witnesses honest error alone, CWE-345 and CWE-693 (`CVCWECSV:303`, `:591`) | removed by construction: `LE66` Shape A, a measured hash checked by the seal, is refused (§5), and steps 0, 0b and 2 are witnesses | n-a | `lowering-and-emit/LE66` (closed into `E360`) | none needed: the class is a check placed inside the bytes it checks; the outside check at rung 2 is `O16`'s |
| a set-id program steered by process state its caller set: environment, arguments, descriptors, resource limits, signals and the signal mask, personality | authority | none above; `LE58` §5f, the third table | the launcher passes `[path, NULL]` and an empty environment (PG8 (b)), neither image reads an argument or an environment variable or installs a handler, the image gives the group up before its first `open`, and every failed crossing exits with its cause and never falls through, CWE-454, CWE-15, CWE-427, CWE-20, CWE-403, CWE-636, CWE-400, CWE-364, CWE-705 (`CVCWECSV:389`, `:11`, `:368`, `:12`, `:348`, `:541`, `:345`, `:320`, `:599`) | not reachable: no launcher or set-id image exists. The kernel's own halves are read: `AT_SECURE` from the group, argc 0 made one empty string, `RLIMIT_STACK` clamped, personality flags cleared (`LE58` §5f) | R | `E360`: PG8 (b), PG6, gate row X14. A denial by a limit, a stop or a timer stays a limit at rung 1 | none needed: state the caller hands across `execve`, refused by construction |
| a party that already holds the launcher's group: a subordinate gid range, a user namespace map, the group database, a group password | authority | none above; `LE58` §5f, the third table | the install keeps the launcher's group out of every other party's reach, CWE-269 and CWE-250 (`CVCWECSV:231`, `:217`) | a named limit of the seal at rung 1: `LE58` K1 and U1 measured the routes; step 0b refuses a direct `execve` while the party runs honestly | n-a | `ownership-and-trust/O15`, PG8 (e) (`LE58` §5e row 23) | none needed: the host's group policy |
| a discharge mark reaching the encoder unverified: a checker sheds a run-time check on a proof nobody checked | fidelity | none above; `LE64` §5b | a judge refuses a proved access mark in any function the lower checker did not admit, CWE-345 (`CVCWECSV:303`) | none: lowered output reaches bytes unchecked (PRB-70) | R | `lowering-and-emit/LE64` (`E346`, specced): judge E1 with a mutant; `enforcement/N8` puts `ck-fn` on lowered output | none needed: a judge over the compiler's own output |
| a fact outliving the register it was read from: a bound learned from a register still trusted after the register is redefined | fidelity | none above; `LE64` §5b | the checker's fact walk drops every fact naming a redefined register, a comparison's record included, so a compare whose operand is redefined before its branch teaches nothing, CWE-367 (`CVCWECSV:322`) | none: no fact walk exists at the lower level | R | `E346`: F8, with F5's comparison record | none needed: the checker's own inference |
| an admission that never expires | authority | none above; `UP25` §5h | a term on the linear admission value, failing closed on an untrusted clock, CWE-613 (`CVCWECSV:525`) | none: no admission exists | R | `unknown-program/UP25` (`E359`, specced): §5d | none needed: a term on the program's own admission |
| a program run with more authority than it needs | authority | none above; `UP25` §5h; `LE58` §5f, the third table | the empty floor by default, a grant only by name, and an over-grant rule at release; for a set-id image, the group given up before the program's first instruction, CWE-250, CWE-271, CWE-273 (`CVCWECSV:217`, `:233`, `:235`) | none: no run cell or admission exists, and no image gives a privilege up | R | `E359`: §5c, §5e's over-grant rule; `E360`: PG6 step 0c, gate row X13, exit `seal-group` | none needed: the program's own grants |
| the admitter's authority used by the program it admits (a confused deputy) | authority | none above; `UP25` §5h | the run cell runs at its floor and never at the admitter's authority, and a grant only narrows the admitter's allowance, CWE-441 (`CVCWECSV:380`) | none: no run cell exists | R | `E359`: §5c | none needed: the cell's own authority |
| an admission's stage held as state the program or a user can edit | authority | none above; `UP25` §5h | the stage carried in the linear admission value's type and in the `KC74` record, CWE-642 (`CVCWECSV:547`) | none: no admission exists | R | `E359`: Shape A, Shape B set aside for this; `key-custody/KC74` | keyed mark, ceremony, owed (M7): the stage's copy in the `KC74` record |
| an admission by someone not allowed to admit | authority | none above; `UP25` §5h | an invoke capability, an allowance and the ceremony's factors, each checked by another piece, CWE-863 (`CVCWECSV:680`) | none: no admit ceremony exists | R | `E359`: `key-custody/KC76`, `KC92`, `KC83` (`docs/decisions/decision-ceremony.md:72-75`) | none needed here: the factors' cells are `KC83`'s |
| a person admits a program without the facts the decision needs | authority | none above; `UP25` §5h | the admission prompt shows the digest, the needs, the grants, the term and the prior record, CWE-223 (`CVCWECSV:194`) | none: no prompt exists | R | `E359`: `key-custody/KC75`'s prompt | none needed: what a prompt shows |
| early use of an unchecked program admitted by a setting alone (an insecure default) | authority | none above; `UP25` §5h, added by the re-audit of 2026-11-19 | the early-use grant's two constructors take a closed `early-use` run or a recorded guard verdict and never a setting, and the canonical profile names no holder for either, CWE-1188 (`CVCWECSV:806`) | none: no early-use grant exists | R | `E359`: §5a | none needed: a constructor rule over the program's own grants |
| an unvetted stage 2 result taken as a vetted one | data | none above; `UP25` §5h, added by the re-audit of 2026-11-19 | the port marks every early-use output, a reader reads through the mark only by an explicit step, and the mark is carried across an instance seam, CWE-345 (`CVCWECSV:303`) | none: no early-use output exists | R | `E359`: §5a | none needed in one instance: a mark in the output's type; across a wire the value rides `:501`'s tag |

## Classes found 2026-11-19, by the stack-switch and carried-refinement designs

Five classes that two `lowering-and-emit` designs name as absent from this
list, each in its position sweep and owed here by its mint packet:
`LE65` (a user-level context switch, designed, unminted) §5b, and `LE68`
(upper refinements carried into lowered code, designed, unminted) §5b, both
under `docs/arcs/parts/lowering-and-emit-LE<NN>.md`. A sixth `LE68` named was
a row already and carries a dated note: an element fact broken through an
alias typed at the wildcard is a route of `:468`. This section sits at the end
because the tables above are cited by line. Columns as in `## Classes found
2026-11-18`; a rule, gate row or mutant named in a cell is the design's own.

| class | category | obligations | how it gets said | state | next | owner | crypto |
|---|---|---|---|---|---|---|---|
| a one-shot context resumed twice: two computations on one stack | memory | none above; `LE65` §5b, question 4 | every context and stack region read exactly once on every path from its definition, a `ck-fn` rule over `tt-ctx` and `tt-stk` ahead of `CM10`'s general discipline, and the kernel's quantity on the upper `Ctx`, CWE-416, CWE-825, CWE-1341 (`CVCWECSV:360`, `:661`, `:921`) | not reachable: no form moves `rsp` and no context exists (`LE65` §5b). Boost's context is one-shot by its contract alone (BCTXCC:68) | R | `lowering-and-emit/LE65` (designed, unminted): S3, and the mutant dropping it, under which the double swap compiles | none needed: the program's own control state |
| a frame larger than the stack guard stepping over it into adjacent memory (stack clash) | memory | none above; `LE65` §5b, question 6 | a guard at least the image's largest stretch of stack nothing writes (frame plus call zone plus the 8-byte return address, 9,592 B measured, `LE65` rule S8, LE-23), rounded up to pages and written by the conformer as a constant, and one guarded mint the only region a context runs on, CWE-121, CWE-787 (`CVCWECSV:104`, `:639`) | not reachable: no fiber stack exists. A one-page guard (BCTXSTK:55) would be jumped: over the 2,230 prologues of `bin/chirality-bin` the largest frame is 9,584 B and seven exceed 4,096 B (`LE65` §2). The main stack's depth is `:57`'s | R | `LE65`: question 6's guard constant, S5, the fault row with a frame over one page, and the mutant sizing the guard one page; the stated stop on overflow is `substrate-floor/SU17`'s | none needed: a size over the program's own frames |
| a ghost value read at run time: an erased index the lowering keeps for the checker reaches an emitted operand | fidelity | none above; `LE68` §5b | a `tt-ghost` register read only as a ghost argument, a fact's key or a capacity reference, every other operand use refused (G1); `tal-sub?` meets `tt-ghost` with `tt-ghost` alone; `erase` drops ghosts, and a judge at emit refuses an erased instruction naming one, CWE-457, CWE-665, CWE-704 (`CVCWECSV:392`, `:566`, `:598`) | open: the placeholder for an erased parameter binder is defined at 0 and travels through `outline` as an argument (`lib/lowering/upper/lower.chiral:442-452`), and nothing refuses a read of it | R | `lowering-and-emit/LE68` (designed, unminted): G1 and the G-judge, with the mutants G1 admitting a ghost operand and `erase` keeping ghost arguments | none needed: the compiler's own erasure |
| a callee assuming a fact some caller never proved: a carried refinement at a parameter one call does not meet, or at a seat whose caller is outside the image | fidelity | none above; `LE68` §5b | every carried parameter fact met at every call (F7) and `ck-fn` run on the settled image; the entry, a def used as a value and a dispatcher arm carried at base (T8); a seat a call fails weakened until a round weakens nothing (the settle step S), CWE-345, CWE-20 (`CVCWECSV:303`, `:12`) | not reachable: no refinement is carried below the upper level, which lowers each one as its base (`lib/lowering/compile-front.chiral:99`) | R | `LE68`: F7 at every call, T8, the settle step; the mutants S skipping the weakening and T8 skipped for the entry | none needed: the checker's own entailment over the program's calls |
| a length word moved below an access the type allows, so a check reading it refuses or traps a legal access | fidelity | none above; `LE68` §5b, owed note (1) | an access proved against its carrier's capacity, which no write moves, by each carrier's extent law (A4), never against the length word; a run-time trap reads a bound no write lowers, CWE-787 (`CVCWECSV:639`) | open: `bbuf-used` lowers a `Bbuf`'s length word below its capacity (`lib/memory/buf.chiral:64`, `lib/lowering/upper/lower.chiral:240`) where `bbuf-put` stays legal (`buf.chiral:60`), so a trap comparing against the length word traps a write `E259`'s types allow. The lowering's own `bbuf-used` write at `-1` fails A3 and A4 and stays open | R | `LE68`: A4, with the mutant A4 reading the length word for a `Bbuf`; the trap's bound `enforcement/N19`, or a stored capacity under `memory-discipline`, `E259`'s owner | none needed: a bound over the program's own cell |
| a ghost reaching a frame slot or the calling convention: an erased index numbered as an ordinary register, so the emitter gives it a frame slot or a calling-convention record counts it, and emitted bytes move | fidelity | none above; `E363` (`LE68`) DESIGN audit, fix 1 | ghosts numbered outside `nregs` and `nparams` counting kept parameters only, so `E334`'s records, built from `nparams` (E334 SPEC:324), never see one; a gate row compares the image byte for byte with ghosts on and off | designed | R | `E363`: the ghost numbering and its byte-equality row | none needed |
| a field interval its hand-written builder never proved: a refined field of a data type a hand-written TAL function constructs, read as a fact although the builder's arithmetic can leave the interval (`ExitStatus`'s `signaled` refined `(< 64)`, built as status mod 128 by `nb-wait-end`, `sys.chiral:3113-3114`, with Linux's `SIGRTMAX` 64) | fidelity | none above; `E363` (`LE68`) DESIGN audit | field intervals installed only for data types no prim or hand builder reaches; a builder that reaches one proves the interval or the refinement widens, CWE-681, CWE-1284 | open: `signaled` (`enforcement/N52` note) | R | `E363` narrows the trust roots; the builder or the refinement, `enforcement/N52` | none needed |
| a call resolved to another routine by an inverted label: a lookup from a wrapper or entry label back to its crossing answers a different routine, so the call lands on code it never named | fidelity | none above; `E366` (`LE69`) §5 | the route found at erase carried to emit in the `n-cross` arm, so no stage inverts a label; `cw-lookup` and `cw-entry-of` deleted; H8 judges the carried route, CWE-706 | designed; a hand-built `n-cross` naming another crossing's wrapper admitted by H8 is a named limit (§5 row 13) | R | `E366` | none needed |
| a decision taken at one stage and acted on at another: a routing or resolution answer recomputed later from a name, so the two stages can disagree | fidelity | none above; `E366` (`LE69`) §5 | the answer carried as a value from the stage that decides to the stage that acts, never looked up again; a gate row compares the carried route with the emitted call | designed | R | `E366`; the same shape for other passes, owner per site | none needed |
| a range fact forged by an unchecked downward cast: a cast whose target type carries a range, capacity, ghost or element fact makes that fact true by assertion, so a later read trusts a bound nobody proved | fidelity | none above; `LE71` §5b | a cast never creates a fact: `E345`'s cast order refuses a target holding `tt-rng`, `tt-ix` or `tt-ghost`, and `LE71`'s C-el refuses one holding an element fact (CWE-704 at the cast, CWE-20 at the trusting read) | designed | R | `LE71`; `E345` and `E346`/`E363`, whichever lands second | none needed |
| a precondition weakened to admit a caller: a pass that fails to prove a call against a callee's declared seat lowers the seat instead, so the callee runs on facts nobody proved | fidelity | none above; `LE72` §5b | a declared library seat is pinned and never weakened (`LE72`'s S.3p, against `E363`'s T8, T9 and step 3); the failing call demotes to the checked entry and is recorded in the census | designed | R | `E369` (`LE72`); `E363` | none needed |
| a checked twin whose guard is weaker than its unchecked twin's precondition: the entry that guards and the body it calls drift apart, so a call that passes the guard violates the body's assumption | fidelity | none above; `LE72` §5b | the checked entry is the guard followed by a call into the check-free body, and `ck-fn` verifies the guard against the body's seats, so one cannot drift from the other unchecked (CWE-1284) | designed | R | `E369` (`LE72`) | none needed |
| a check-free entry reached from code no checker read: hand-written or category B code, a label taken as a value, or a program extern of the same name calls the unchecked body directly | fidelity | none above; `LE72` §5b | the entry has no upper name and no crossing; `ck-fn` runs over every block, and an emit judge (U1) over the whole image admits a call to it only from a checked function and refuses `ti-calln` (CWE-1284 at the skipped check) | designed | R | `E369` (`LE72`) | none needed |
| a case below the kernel with no matching arm runs on to a value: a synthesized case lacks an arm, and the emitter's no-default tail returns the scrutinee word, so a compiler fault reads as a result (the source-case row above covers only cases the kernel checked) | fidelity | none above; `N82` | a no-default case whose arms miss a declared constructor is refused at the lowering by name, and the emitter's no-default tail ends through the `invariant` alarm, never a value (CWE-478, CWE-484) | designed | R | `enforcement/N82` | none needed |
| a dispatch table read past its end: a lookup or jump table indexed by a tag assumed total over the sum, so a tag outside it reads the bytes after the table and, for a jump table, jumps where they point | fidelity | none above; `N82` §tables | a tag is built only from the sum's declared constructors, so no index exceeds the table; a tag outside the sum needs a TAL typing fault or an erasure fault, a named limit (CWE-129, CWE-125) | designed | R | `enforcement/N8`, `enforcement/N50` | none needed |

## Classes found 2026-11-22, by the audit record's chain design

One class that `crypto-primitives/K63` (`E415`, the audit record's chain) names as absent from this list in its Shard 4 sweep, §9.3 row 6 (`docs/arcs/parts/crypto-primitives-K63.md:1023`, `:1061`). Its case where the path selected is a weaker form is the downgrade row at `docs/definitions/bug-classes.md:661`. The sweep's other class, a crash-torn append, is the persisted-write case of `docs/definitions/bug-classes.md:515` and carries a dated note there. This section sits at the end because the tables above are cited by line. Columns as in `## Classes found 2026-11-18`.

| class | category | obligations | how it gets said | state | next | owner | crypto |
|---|---|---|---|---|---|---|---|
| a field that selects a code path before authentication: a byte of untrusted input names the profile, form, label, tag width or step the reader then runs under | authority | none above; `K63` §9.3 row 6 | no stored byte names a reader's parameters, which are the reader's own: the record stores two kinds of number, an identity compared for equality and a length sizing one span, and the profile, the step period, the label and the tag width are the verifier's (`docs/arcs/parts/crypto-primitives-K63.md:836-837`, `:1023`), CWE-807 (`CVCWECSV:655`) | designed: `lib/crypto/record.chiral` does not exist (`docs/arcs/parts/crypto-primitives-K63.md:1013`) | R | `crypto-primitives/K63` (`E415`) | none needed: which bytes the reader consults, before any key |
