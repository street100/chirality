---
element: E210
slug: gate-census
title: **The gate derivation**
design: arcs/parts/enforcement-N48.md
status: audited
updated: 2026-11-19
---

# E210 SPEC: **The gate derivation**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N48.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `a1e78963`, 2026-11-19. Every `file:line` below is at that commit
unless it says otherwise. The working tree carries other lanes' uncommitted
edits under `lib/lowering/`, `lib/ports/` and `tools/test/run-tests.sh`; none
is cited. The measurements are three scratch probes, uncommitted, kept in the
session scratchpad under `e210p/`: `walk.prog` and `sites.prog`, built by
`bin/chirality compile` and run under `tools/contain/contain.sh`, and one
child compile of an `E270` fixture.

⚑ *SPEC audit 2026-11-19, at `3124a498` to `2be99c55`: citations re-read at
HEAD. The design's line numbers are those of `enforcement-N48.md` as
re-audited (`fb92a00e`, which re-lands `9736ea95`). Fixes sit on the lines they
correct, each with a ⚑ where the claim changed.*

## 1. Deliverable

- **After this runs:** suite Phase 161 derives, from the source on every run,
  the gates the kernel's refusal profile owes: one negative obligation per
  refusal site, n+1 per compound guard, one per call of a maker, and one
  positive obligation per arm of the judgment's dispatch over `Term` and per
  toplevel form. It compiles every fixture the index binds under the
  candidate compiler in a child and compares its one stderr line whole. It
  accounts every obligation as a dispatched fixture or a residue entry with a
  reason and an owner, and blocks on an unlisted, stale, unreasoned or unowned
  entry. On failure it prints the blocking items as a tree, profile then
  module then `def` then site; on a pass, the whole tree against the last
  `CR-refusal-<n>` reading. It prints
  `judg arms with a dispatched refusal fixture: <n> of 52`.
- **Chosen shape:** Shape A, the census reads the source and the rules stay
  code (`enforcement-N48.md:151`, chosen at `:190-195`), as amended on 2026-11-19 by §7: the
  fixture runner compiles each fixture in a child (item 4), the profile's
  modules are derived from the sum (item 5), the walk is a `lib/evidence/`
  module the judge and `E211`, `E209` and `E213` import (items 7 and 9), and
  the files are the five item 10 names.
- **What lands, by file:**
  - `lib/evidence/gate-census.chiral` (new, prefix `gc-`): the profile
    record, the site walk, the obligation set, the template read, the index
    and residue findings, the required-set and `def`-list exports, and the
    reading's tokens. Pure; it reads source texts the caller hands it.
  - `prog/gate-census.chiral` (new, prefix `gcj-`, entry `gate-census-main`):
    the judge, a raw `.chiral` on `E208`'s floor (`records/author-calls.md:698`).
  - `tools/test/refusal-census.sh` (new): its front end, Phase 161;
    `--record` writes the reading.
  - `tools/test/census/refusal-kernel.chiral` (new): the kernel profile, its
    fixture index, its owner map and its residue.
  - `tools/test/census/refusal-e210fx.chiral` (new): the fixture profile's
    index and residue, for the judge's own falsifiers.
  - `tools/test/samples/e210/`: the fixture profile's source tree, its fixture
    programs and `fakecc.sh`.
  - `records/census-readings.md`: `CR-refusal-<n>`.
  - `records/enforcement-arc.md`: one row, the first run's finding against
    `docs/definitions/status-ledger.md:222`, written before the index binds a
    fixture (`enforcement-N48.md:235-239`, §7 item 8).
  - `tools/test/run-tests.sh`: one dispatch line.
  - `docs/definitions/status-ledger.md`: `E210`'s row, keyed for `E209`'s L4.
- **Non-goals:**
  - The observer `E211` runs mutants through. The judge here cannot be that
    program (`records/author-calls.md:545`); it is owed to `E211`'s SPEC or
    its revisit (`enforcement-N48.md` §8 item 5).
  - Site attribution for the ten multi-site arms; each prints
    *arm-fixtured, site unattributed* under a `checker-core/CK25` entry until
    `E211` runs (§7 item 6).
  - Writing a fixture for any unfixtured obligation. Each lands declared, and
    the fixture is its owner's work.
  - The key line, a refusal line carrying its `Reason`, `Judg` and `Subject`
    tags: `diagnostics/V11`.
  - The kernel's rules as data (`records/author-calls.md:624`):
    `checker-core/CK66`.
  - A profile for `SkReason`, `TckR` or `TotalR`. Each is a declared entry, owned by `lowering-and-emit/LE70`,
    `errors-as-values/EV7` and `checker-core/CK21`, until `E361` lands after step 4 and moves the three to `tools/test/census/refusal-sums.chiral`, the one declared list (step 3, §5).
    ⚑ *Revisit 2026-11-19, `E361`'s mint (`695e8670`): this read "Each is a declared entry" of this element's residue, with no move, until 2026-11-19.*
  - `E213`'s derived half and `E209`'s step 6. Each reads this element's
    library in its own revisit.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/surface/sexp.chiral:12-16`, `:272-273`, `:286-287`, `:44` | the walk reads source with the compiler's reader, keyed by parsed forms (§7 item 7, §8 item 6) | `Sexp` has four arms and no position. `read-all-forms` gives each toplevel form with the offset of the trivia before it (`fp pos f` at `:284`, `pos` taken before `skip-trivia` at `:278`). Nesting is bounded by `MAX-DEPTH` 200. The probe read all 123 `.chiral` and `.port` files under `lib/` with `read-all-str` and none was refused; the four profile modules took 10 ms and 30 MB peak | **constrains**: a `def`'s printed line is `pos-line` (`:137`) of `skip-trivia` (`:89`) at its form offset. A site's printed line comes from a byte scan of the `def`'s text for the k-th `(<arm>` outside `;` comments and string literals. It is a view aid: no key and no verdict reads it, and a scan that misses prints the `def`'s line |
| the walk's site rule (§2 reading 3, §7 item 1) | a site is a construction of a `Judg` arm or of an originating `Reason` arm | the probe's rule: a list headed by such an arm, in expression position, where a `case` arm's pattern, a `data` form and a `declare` form are not expression positions. It counts 59 `Judg` sites and 22 others at HEAD (`kernel.chiral` 43 and 16, `loader.chiral` 15 and 5, `port-gate.chiral` 0 and 1, `compile-front.chiral` 1 and 0) in 56 `def`s, and 0 in `diag.chiral`, whose arm names sit in patterns and its `data` forms. Every other `lib/` file holds 0 | **agrees**. The originating arms are derived: `Reason`'s arms (`diag.chiral:133-156`) less the container `r-judged` and the two relays `r-relayed` and `r-skipped`, which the profile declares with their reasons; `Judg`'s 52 arms (`:101-123`) |
| the premise forms (§2 reading 4, §7 item 1) | four forms read from the innermost enclosing `case`, and the maker | the probe classifies all 81 at HEAD: 41 boolean, 16 lookup, 2 `nil`, 21 constructor, 1 with no enclosing `case` (`entry-refused`). `port-gate.chiral:110` sits in `(case cp ((pair c p) …))`, a one-arm destructuring whose premise is the enclosing `(some cp)` arm of `pg-first`. `loader.chiral:568` holds the profile modules' one `cond`, with no site under it | **constrains**: a `case` with one arm is passed through, and the premise is the nearest enclosing `case` with two or more arms. A `cond` clause is a choice: its test is the premise of the sites in its body |
| the maker `def` (§7 item 1) | `entry-refused` and `seat-refusal`, read one call level up | `seat-refusal` is `(-> Value Judg)` (`kernel.chiral:633`), its two sites sit in `vrow-crosses`' boolean arms, and its one call is at `:1248`. `entry-refused` (`compile-front.chiral:544-545`) has no `case`; its calls are `:555` and `:556` | **constrains**: a maker is a `def` whose declared codomain is the profile's sum or its inner sum, or a site with no enclosing choice. A maker site owes one negative per call of the maker in the profile's modules, keyed by the site key plus `.c<k>`, `k` the call's ordinal in walk order, and the call's own premise is read as any site's (G3 included) |
| G3, the compound guard (§5) | n+1 per boolean premise with a visible `and`/`or`, or a helper with a compound body, read one level down | the probe expands each leaf of an `and`/`or`/`not` tree once into a helper `def` of the same module whose `lam` body is such a tree. It finds 5 compound sites at HEAD: `ctx-lookup` (`in-range`, 2 leaves), `lam-capture` (2), `ctor-field-types` (2), `load-extern-buf` twice (`buf-carriers-empty?` 5, an `or` of 8). That is 24 obligations for those 5 sites. `operand-ok?` has a `case` body (`kernel.chiral:1830`) | **constrains**: a helper whose body is a `case` is one condition. The MC/DC reach inside it is `E211`'s operator mutants' (§5) |
| G2, the positive set (§5: one per `infer` and `check` arm over `Term`, and per loader toplevel form) | `check` dispatches over `Term` | `infer` cases 17 `Term` constructors (`kernel.chiral:1059-1082`). `check` cases over the expected type (`:1300-1304`); its `Term` dispatch is `check-body` (`:1305-1327`), ten named arms and a wildcard. The toplevel forms are dispatched in `lib/surface/parse.chiral:1371-1410`, `load-form`, a `cond` over `(str-eq head "<form>")`, ten forms and an `else` refusal | **constrains**: the profile declares its positive dispatches by module, `def` and scrutinee: `typing/kernel` `infer` over `t`, `typing/kernel` `check-body` over `t`, `surface/parse` `load-form` over `head`. Each arm is one obligation and a wildcard is one: 17, 11 and 10, 38. A declared dispatch that is missing or has no arm blocks. `parse.chiral` is read for this alone; its text refusals are outside the vocabulary (`errors-as-values/EV15`) |
| the line the child prints (§7 item 4) | a refusal is exit 1 and one stderr line, compared whole | probe: `bin/chirality-bin` over the resolved blob of `tools/test/samples/e270/r3_dom_str.prog` exits 1 in 9 ms, 6 MB peak, with the one stderr line `load: entry type takes I64 or Unit and returns I64: compile-main` and an empty ELF. Every `Judg` refusal reaches stderr as `"load: "` and `dg-msg` (`compile-front.chiral:522`, `:545`); def-batch refusals arrive as `r-relayed` text (`load-batch.chiral:81`), which `dg-relay-msg` renders bare for `rl-batch` (`diag.chiral:573-580`). An `r-port` refusal reads `"profile (ports): "` (`compile-front.chiral:528`) | **constrains**: template confirmation strips an egress prefix the census reads from source, the literal first argument of `str-cat` in `front-load`'s `ld-err` arm, declared in the profile as (module, `def`, arm). An absent prefix blocks. A line under another prefix confirms nothing and blocks visibly. The whole-line compare needs no prefix, so other-arm fixtures under `"profile (ports): "` are compared whole and stay unconfirmed (§7 item 4) |
| the templates (`diag.chiral:466-521`, §7 item 4) | a literal, or a literal joined to one name at either end; collisions read across the eight other arms' helpers | `dg-judg-msg` is `(lam (w j) (let (n (dg-subject-name w)) (case j …)))`; 52 arms; holes are `n` and the arm-bound `k` of `jg-kind-not-erased` (`:513`). The other helpers are reached from `dg-msg`'s arms (`:352-365`). Their bodies join literals to names and to calls: `dg-arity-msg` holds `(dg-arity-noun w)`, which renders `type parameters` with a space (`:527-557`) | **constrains**: the arm-to-helper map is read from `dg-msg`'s `case`, skipping the relays. A hole bound by the arm's pattern or by the `let` of `(dg-subject-name w)` is one reader symbol (bytes outside `is-delim`, `sexp.chiral:74-78`). Any other call is a text hole, non-empty, with no newline, so the collision check over-approximates and cannot miss. Two templates collide when their languages meet, decided by a product walk over the two piece lists |
| `lib/evidence/gate-judge.chiral:130-135`, `:164-190`, `:219` | the child through `gj-run-argv`, HOST from `host-stop` alone, the rest failing rows (§7 item 4) | as assumed. `gj-run-argv` reads both pipes to their end under the deadline. No byte bound exists on the read | **constrains**: the judge refuses, as a failing fixture, any stderr over 65,536 bytes before comparing. A bound inside the read is the floor's, a named limit owned by `enforcement/N10` (§5) |
| the compile form | `prog/gate-entry-type.chiral:23-26`, `:100` | `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"'` over `cc`, a blob and an ELF path, because a `gj-run` child inherits the judge's stdin at EOF (`:23-25`); deadline 120 s (`:95`). On a refusal the `&&` leaves the compiler's exit 1 | **agrees**: the same argv |
| `lib/evidence/gate-judge.chiral:296-349`, the residue | entries are `GjEntry`, judged by `gj-residue` (§7 item 7) | `gj-residue sites entries` reports a site in `sites` with no entry, and an entry whose site is absent from `sites`, empty `why` or empty `owner`. It has no duplicate finding (`:298-302`) | **constrains**: `sites` is the list of keys that owe an entry this run: unfixtured obligations, attribution keys, confirmation keys and declared sums, keyed `sum.<module-key>.<Name>`; from `E361`'s landing the declared sums leave for its discovered keys, every one not profiled, `rs-e` and `rs-x` alike (`enforcement-N90.md:245-247`). ⚑ *Revisit 2026-11-19, `E361`'s mint: this read "declared sums", with no successor, until 2026-11-19.* A fixtured obligation that keeps an entry reads stale, which is the shrink rule (`decision-census-gates.md:41`). The census adds two findings beside the floor's: a second entry for one key, and an owner outside the form `<arc>/<id>` (letters, digits and `-` either side of one `/`). Whether the row exists in its arc is not read |
| the owner map (§5, Residue) | owners come from a declared arm-to-row map | an entry's `owner` is a `Str` field. A map consulted by the entry constructor keeps one owner per arm and still lets `gj-unowned` fire | **constrains**: the residue module declares `rk-owners`, arm to row, and builds an unfixtured negative's entry as `(rk-e <key> <why>)`, whose owner is the row of the arm the key names, or `""` for an arm the map lacks. Every other entry, an inline-only or positive obligation and an `attr.`, `confirm.` or `sum.` key, names no arm or is owned apart from its arm (§5), so it is `(rk-eo <key> <why> <owner>)`, the owner on its own line. Each is a residue entry, so an empty owner reads unowned under L7 (`decision-census-gates.md:32-34`, `:42`). A map line for an arm the sum lacks blocks as stale. ⚑ *Re-audit 2026-11-19: every entry was `rk-e`, so a key with no arm took `""` and an `attr.` or `confirm.` key its arm's row, against §5's owners, until 2026-11-19.* |
| registration's judge set and G8 (`prog/gate-registration.chiral:31-38`, `:420-429`, `:474-487`; `tools/test/registration.sh:77`) | `lib/evidence/gate-census.chiral` and `prog/gate-census.chiral` (§7 item 7) | a judge is any `.chiral` under `prog/` or `tools/test/samples/` carrying the floor import. G8 refuses a non-comment run-set line containing a judge's basename (`gate-census.chiral`) unless it is a `judge_build` call or a variable assignment (`:481`) | **constrains**: the front end names the library's path only on an assignment line, since a mutant's edit line naming `evidence/gate-census.chiral` would read as a bypass. The fixture profile's index imports `evidence/gate-judge`, so it lives in `tools/test/census/`, outside registration's scan, as `gate-reach.chiral` does; the fixture source tree under `samples/e210/` imports nothing of the floor |
| `tools/test/judge.sh:44-55` | the judge built by the promoted binary over a `tools/test/census` root | `judge_blob` resolves over `${JB_LIB:-lib}:prog:tools/test/census`. `JB_LIB` reaches a scratch `lib/`; the census root has no override | **constrains**: the judge's own falsifiers mutate `lib/evidence/gate-census.chiral` in a scratch `lib/` and rebuild with `JB_LIB`, as registration's MC mutants do. No mutant edits a census module; the index and residue checks are falsified over the fixture profile's module, compiled in beside the kernel's |
| where the fixtures are | the first index binds every refusal fixture a dispatched judge holds (§7 item 8) | 15 native judges compare a `load: ` line against files under `tools/test/samples/` (`grep -l 'load: ' prog/gate-*.chiral`, each also naming `samples/`). Phase 13's `diag.sh` reads one file, `samples/e157_diag.prog` (`tools/test/diag.sh:43`); Phase 3's `check-cli.sh` takes each refusal source inline as an argument (`tools/test/check-cli.sh:43`), and other shell gates do the same | **constrains**: the index binds file fixtures only. An obligation whose only fixture is inline in a shell gate is a residue entry, *"fixtured inline in `<script>`; a file fixture is owed when the gate ports"*, owner `enforcement/N39` |
| resolving a fixture's blob | the front end resolves each fixture's blob (§7 item 10) | the fixture paths live in a `.chiral` data module the shell cannot read as data | **constrains**: the front end resolves every string literal matching `"tools/test/samples/[^"]*\.(prog\|chiral)"` in the two census modules over `lib:prog`, and hands `fx <path> <blob>`. An index fixture with no `fx` line, or an empty blob, fails its fixture. An extra literal resolves a blob nothing reads |
| `lib/evidence/dispatch-table.chiral:175` | a fixture's phase dispatched, through `dt-phases` (§7 item 3) | `dt-phases` takes `run-tests.sh`'s text and returns the dispatched and inline phases | **agrees**: the front end hands `table <path>` |
| `E213`'s trace (`E213-gate-witness-SPEC.md:375-399`, `:276`) | the judge's mutants print through `E213`'s floor function (§7 item 3) | unbuilt at HEAD; ahead of this element in the queue. `gj-start` takes the trace path from the judge's input, `gj-mut` grades a mutant's row and records its line, a row id is its label's first word in `[A-Za-z0-9._-]`, 1 to 64 bytes, and every counted row needs a run mutant or a `no-mutant` entry in `E213`'s residue | **constrains**: every row id below fits the alphabet; every base row has a mutant that reddens it, so no `no-mutant` entry is owed. Fixture outcomes fold into one row (L8) with each fixture printed under it, so the row set does not grow with the index. If `E213` has not built when step 2 lands, the judge starts from `gj-zero` and `E213`'s step 3 converts it with the other judges |
| `E209`'s L4 (`E209-ledger-check-SPEC.md:439-443`) | none named | `E209`, ahead in the queue, blocks on a dispatched phase whose title names an element no status-ledger key names | **constrains**: the commit that dispatches Phase 161 appends `E210`'s status-ledger row at the file's end under its rung's heading, keyed `E210 · P161` and its mutant names (step 2), and step 3 extends the key in place |
| the site key's alphabet (§7 item 9, §8 item 5) | module path with `.` for `/`, then `def`, arm and ordinal; at most 64 bytes | the probe: all 56 site-holding `def`s fit; the longest key is `module.loader.load-extern-honest.jg-extern-pure-crossing.1`, 58 bytes. A G3 suffix `.g<i>` and a maker suffix `.c<k>` add 3 bytes: the longest such key at HEAD is `lowering.compile-front.entry-refused.jg-entry-type.1.c1`, 55. Every obligation key, suffixed and positive ones included, is a trace row id `E213` and `E211` read (`E213-gate-witness-SPEC.md:276`; `enforcement-N49.md:468`), so a site key under 64 can still yield a key over it | **agrees**, with the bound on every obligation key: a site key, or any obligation key derived from it, out of the alphabet or over 64 bytes blocks, and that site's obligations are not counted |
| the closure | the library and the judge sit outside the compiler's closure (§7 item 7) | `prog/compiler.prog` imports `lowering/compile-all` alone; registration's C1 asserts no `evidence/` module is in the compiler closure, and C2 bounds the meet check to registration's own closure (`gate-registration.chiral:39-41`). `surface/sexp` imports `prelude/list` alone (`sexp.chiral:9`) | **agrees**: no step changes the compiler's blob |
| the phase number | free across `run-tests.sh`, `docs/`, `records/` and `.planning/` | claims run to 157 (`E198`); `E360`'s SPEC claims 158, `E357`'s 159 (committed at `6761c281`, `E357-connection-type-over-hop-table-SPEC.md:276`) and `E356`'s 160 (`E356-hop-tables-crossings-send-receive-SPEC.md:755`). ⚑ *Audit 2026-11-19: this row read "`grep -rE '[Pp]hases? 159\b'` over the four trees finds nothing" and took 159.* `grep -rE '([Pp]hases? \|run_phase )161\b'` over the four trees finds nothing | **agrees**: Phase 161, re-checked at step 0 |

- **Constraints carried into §3:**
  - Printed lines come from `skip-trivia` and a view-only byte scan.
  - One-arm `case`s pass through; `cond` clauses are choices.
  - Makers by codomain or by no enclosing choice, one obligation per call.
  - `case`-bodied helpers count one condition.
  - G2 over `infer`, `check-body` and `parse`'s `load-form`, 38 at HEAD.
  - The egress prefix and the arm-to-helper map are read from source.
  - Symbol holes and text holes in the collision check.
  - A 65,536-byte stderr bound in the judge, and `gc-vis` on every relayed
    observation.
  - The 64-byte bound on every obligation key, not only the site key.
  - Two census findings beside `gj-residue`'s four, and the owner map.
  - The library's path on assignment lines only; the fixture index in
    `tools/test/census/`.
  - Falsifiers by `JB_LIB` over a scratch `lib/`.
  - File fixtures only; inline ones are `N39`'s entries.
  - Blobs from the census modules' path literals.
  - L8 folds the fixtures; `E213`'s trace from step 2 when it is built.
  - `E210`'s status-ledger row lands with the dispatch line.
- **Refusals:** none. `status: draft`.

### Prior art

- **The method.** FD-73 §7 G1 to G4: P4NEGTEST's dangling premises, one
  negative per refusal-reaching premise and the share some test violates, and
  MCDCTUT's n+1 cases per compound decision (`:662`). The transfer and its
  three losses are the design's (`enforcement-N48.md:101-116`).
- **The nearest published census.** FD-28 §6 pins rustc's tidy check: error
  codes listed from the compiler source (RUSTTIDYEC:5), each owed an
  explanation whose doctest *"fails with the correct error code"* (`:8`) and a
  UI test (`:11`), each checked as emitted (`:16-17`), and the exemptions two
  named lists (`:32-35`). rustc matches by the code in the rendered line
  (FD-24, RUSTDIAG:29). This tree's line carries no code, so the arm is
  confirmed from its template until the key line exists (§5).
- **The gate log.** FD-220 (`docs/banks/attack-position.md:351-365`, Shard 3):
  the child's stderr is a subject's output the judge parses, and the judge's
  own result goes to the trace file `E213` names, a channel the subject cannot
  write. Two of the judge's lines still sit in the phase log beside the
  subject's text: the tally `run_phase` parses (`tools/test/run-tests.sh:142`,
  the last match wins) and, until `E213` builds, every row. The judge prints
  its tally last, and every observation it relays (L8, X10, a mutant child's
  failing row) goes through `gc-vis`, the escape Shard 3 names where the
  channel alone does not hold (`docs/banks/attack-position.md:357`). The
  design's class tables hold the rest (`enforcement-N48.md` §7 item 12, §8
  item 6). ⚑ *Audit 2026-11-19: the relayed text had no escape.*
- **Owed research, unpinned.** clang's `-verify` mode binds an expected
  diagnostic to a source line by a comment in the test file, the nearest form
  to this fixture index. `grep -c 'FileCheck\|expected-error\|VerifyDiagnostic' records/findings.md`
  finds nothing it pins. No conclusion here rests on it.

## 3. Change plan (ordered, commit-sized)

**The closure check at every step.** Before and after each step, resolve
`chirality_blob_file lib:prog prog/compiler.prog` into a file, check it is
non-empty, and `cmp` it with the first. No step touches compiler source, so
the blobs are identical and nothing is promoted. A differing blob stops the
step, and from then on it owes [[working-discipline]]'s recipe up to `C4`.
Every judge is built by `judge_build` with the promoted binary
(`records/author-calls.md:545`). Measure with single calls through
`tools/contain/contain.sh`, `ulimit -s unlimited`.

### Step 0: re-checks, no commit

- **Target:** the tree, after the builds ahead (`E310` to `E198` in the queue).
- **Change:** none. Re-read and record in the step's report:
  - Phase 161 still free across the four trees.
  - `gate-judge.chiral`'s API after `E176`, `E331` and `E213`: `GjRunR`,
    `gj-run-argv`, `GjEntry`, `gj-residue`, `gj-write-path`, `gj-start`,
    `gj-mut` and `GjMut`. Under `E213`, `trace` is the judge's own path and
    `ptrace` the phase-trace key (`E213-gate-witness-SPEC.md:584-585`); the
    front end hands neither in a child's input.
  - `E209`'s L4 key form and the status-ledger's rung headings.
  - The site probe re-run over HEAD: 81 sites (59 and 22), 56 `def`s, the
    five forms 41/16/2/21/1, 5 compound sites holding 24 G3 obligations,
    `Judg` 52 arms, `Reason` 11. A moved number is written in the report and
    carried into the pins of steps 2 and 3.
  - Registration's scan set and G8 rule, and that nothing else scans
    `tools/test/samples/**/*.chiral` as a judge or a census site.
  - **Owner rows.** The four rows step 3's residue and §5 name are open,
    `open`, `unminted` (`449b9618`): `checker-core/CK66`, the kernel-spec
    row ruled at `records/author-calls.md:624`
    (`docs/arcs/checker-core-arc.md:684`); `diagnostics/V11`, the key line
    (`docs/arcs/diagnostics-arc.md:312`); `lowering-and-emit/LE70`, the
    `SkReason` profile (`docs/arcs/lowering-and-emit-arc.md:711`); and
    `enforcement/N90`, discovering a refusal sum the declared list omits
    (`docs/arcs/enforcement-arc.md:1697`). Re-read that each is still on
    its roster under that id. Step 3 does not start if one is gone, since
    its residue names them as owners. ⚑ *Audit 2026-11-19: this read "three
    rows are open", owed by the session before the first index; they were
    opened at `449b9618`, with `N90` added for §5's discovery.*
  - The closure blob, its size and its first `cmp` baseline.
- **Size:** S.

### Step 1: the library

- **Target:** `lib/evidence/gate-census.chiral` (new). Imports
  `prelude/prelude`, `prelude/list`, `prelude/string`, `surface/sexp`,
  `evidence/expect` and `evidence/gate-judge`. `(def gc-` occurs nowhere in
  `lib`, `prog` or `tools` at HEAD.
- **Change:**
  - **The profile.** `GcProfile (name vocab sum container inner relays egress
    judg-renderer dispatch-renderer modules positives)`:
    - `vocab`, the module holding the sums (`typing/diag`); `sum` (`Reason`);
      `container` and `inner` (`r-judged`, `Judg`); `relays`, each excluded
      arm with its reason (`r-relayed`, `r-skipped`);
    - `egress`, (module, `def`, arm): (`lowering/compile-front`,
      `front-load`, `ld-err`);
    - `judg-renderer` (`dg-judg-msg`) and `dispatch-renderer` (`dg-msg`);
    - `modules`, the module keys expected to hold sites;
    - `positives`, each (module, `def`, scrutinee name).
  - **Sources.** `GcSrc (path text)`. A module key is the path under the root
    without its extension, `/` written `.`. The library never reads a file.
  - **The arm sets.** From the `data` forms of `sum` and `inner` in `vocab`:
    `inner`'s arms, and `sum`'s arms less `container` and `relays`. A missing
    `data` form, or a relay naming no arm, is a finding.
  - **The walk** `gc-sites (-> GcProfile (List GcSrc) GcWalkR)`, over every
    toplevel `def` of every source, in source order:
    - expression positions only: a `case` arm's pattern, `data`, `declare`,
      `import`, `extern` and `porttype` forms are skipped;
    - a list headed by an arm of either set is a site, and its arguments are
      walked on;
    - the context is the innermost choice: a `case` with two or more arms,
      the arm the site sits in and its siblings, or a `cond` clause's test; a
      one-arm `case` passes through;
    - a maker is a `def` whose declared codomain is `sum` or `inner`, or a
      site with no enclosing choice;
    - each site is `GcSite (profile module def arm ord key form premise
      case-form arm-ix path offset line)`: `ord` counts the arm within the
      `def` from 1; `form` is one of `bool`, `lookup`, `nil`, `ctor`,
      `cond`, `maker`; `case-form` and `arm-ix` give the choice and the arm;
      `path` is the child indices from the `def` form to the construction;
      `offset` is the `def`'s form offset; `line` is the view's;
    - findings: a source `read-all-forms` refuses; a site in a module outside
      `modules`; a module in `modules` with no site; a key outside the
      alphabet or over 64 bytes.
  - **The obligations** `gc-obligations (-> GcProfile (List GcSrc) (List GcSite) (List GcOb))`:
    - one negative per site, keyed by the site key;
    - for a `bool` or `cond` premise whose tree of `and`, `or` and `not`
      holds n > 1 leaves, each leaf expanded once into a same-module helper
      whose `lam` body is such a tree: n+1 obligations keyed `<key>.g0` to
      `<key>.g<n>`, `g0` the decision false with every condition at its
      deciding value;
    - for a maker site, one per call of the maker in the profile's modules,
      keyed `<key>.c<k>`, each call's premise expanded as above;
    - one positive per arm of each declared dispatch, keyed
      `<module>.<def>.<pattern head or form string>`, a wildcard keyed `_`;
    - a declared dispatch that is missing or has no arm is a finding;
    - an obligation key outside the alphabet or over 64 bytes is a finding,
      and the site it derives from adds no obligation (§2, the key row).
  - **The templates** `gc-templates (-> GcProfile (List GcSrc) GcTplR)`:
    - the `case` inside `judg-renderer`'s `lam`, through its `let`: one
      template per `inner` arm, a literal or `(str-cat L H)` or
      `(str-cat H L)`, `H` the `let`'s name or an arm-bound name. Any other
      body, or an arm with no template, is a finding;
    - the other arms' renderers, read from `dispatch-renderer`'s `case`:
      each arm's helper call, then each arm of that helper's `case` as a list
      of pieces, literal, symbol hole or text hole (§2);
    - the egress prefix, the literal first argument of `str-cat` in
      `egress`'s arm; absent is a finding;
    - collisions: any two templates, `Judg` against `Judg` and `Judg` against
      the other pieces, whose languages meet. The product walk keeps a
      position in each piece list and an in-hole flag, a hole consuming one
      or more bytes of its class, so it terminates in at most
      (n1+1)(n2+1)·4 states;
    - `gc-confirm (-> GcTpl Str Str Bool)`: the line less the prefix fits
      the arm's template.
  - **The index and the residue.** `GcFix (id path phase row key polarity
    want)`, `want` an `Expect` over `(obk-given id)`: `(ob-stderr <line>\n)`
    under a `pv-meaning` label for a negative, `(ob-exit 0)` for a positive.
    `gc-index-findings` blocks on a duplicate `id` or `key`, a `key` absent
    from the obligations (stale), an arm in the key that differs from the
    declared one, a phase `dt-phases` does not list, and a profile with
    sites and an empty index. `gc-owe` returns the keys that owe an entry:
    - every obligation no fixture binds;
    - `<profile>.attr.<arm>` for each arm with two or more sites and a fixture;
    - `<profile>.attr.positive` while any positive is bound;
    - `<profile>.confirm.<arm>` for each originating arm outside `inner`;
    - `sum.<module-key>.<Name>` for each declared unprofiled sum whose module in the sources still holds its `data` form, until `E361` replaces this item with every discovered key not profiled (`enforcement-N90.md:245-246`).
      ⚑ *Revisit 2026-11-19, `E361`'s mint: this read `<profile>.sum.<name>`, "a `data` form in the sources", with no successor, until 2026-11-19.*
    `gc-residue-findings` is `gj-residue` over `gc-owe` plus the duplicate
    key and the malformed owner.
  - **The exports.**
    - `gc-required (-> GcProfile (List GcFix) (List (Pair Str Str)))`: each
      bound fixture's (phase, row), for `E213`'s fold.
    - `gc-defs (-> (List GcSite) (List Str))`: the site-holding `def`s, for
      `E209`'s derived clause.
    - `gc-sites` itself, with `path`, `case-form` and `arm-ix`, for `E211`'s
      generation.
    - `gc-tokens`: the reading's `measured:` tokens (step 3).
    - `gc-vis (-> Str Str)`: a subject's text made one printable line, for
      every observation the judge relays to its log: each byte outside
      `0x20` to `0x7e`, and `\`, written `\xHH`, the result clipped at 512
      bytes with ` …<n> bytes` appended. A candidate's stderr then cannot
      spell an `  ok    ` row or a `<n> passed, <n> failed` tally in the
      phase log (Shard 3's first and last classes; §2, Prior art).
- **Gate:** none yet. The module builds inside step 2's judge. Phase 41 and
  registration pass unchanged.
- **Size:** L, about 500 native lines.

### Step 2: the judge's fixture half and Phase 161

- **Target:** `prog/gate-census.chiral` (new); `tools/test/refusal-census.sh`
  (new); `tools/test/census/refusal-e210fx.chiral` (new);
  `tools/test/samples/e210/` (new); `tools/test/run-tests.sh`;
  `docs/definitions/status-ledger.md`.
- **Change:**
  - **The judge's input**, lines on stdin: `mode full|fixture`, `cc <path>`,
    `tmp <dir>`, `table <path>`, `readings <path>`, `src <root> <path>` per
    module, `fx <path> <blob>` per fixture, `fxcc <path>`, and in full mode `mlib <label> <root>`, `mcc <label> <path>`, `mjudge <label> <path>`,
    `minput <path>`, `record yes`, `date`, `commit`; plus `E213`'s `trace`; and from `E361`'s landing `dsrc <root> <path>` per `.chiral`, `.port` and `.prog` file under `lib/` and `prog/`, read by `gc-discover` alone, the site walk still reading `src` only (`enforcement-N90.md:398-401`).
    A missing line the mode needs fails the first row that reads it.
    ⚑ *Revisit 2026-11-19, `E361`'s mint: the input held no `dsrc` line until 2026-11-19.*
  - **The fixture profile** under `tools/test/samples/e210/`:
    - `lib/fx/vocab.chiral`, a fixture `FxReason` and `FxJudg` with a
      container and one relay, and a renderer with a planted collision pair,
      a template out of form, and a clean prefix pair whose rests hold a
      space;
    - `lib/fx/a.chiral` and `lib/fx/b.chiral`, sites in each form: a
      boolean over `(and p (or q r))`, a helper with an `and` body, a helper
      with a `case` body, a lookup, a `nil`, a constructor, a one-arm
      destructure, a `cond` clause, a no-case maker with two calls, a
      codomain maker, an arm name in a pattern and in a `data` form, a
      `def` named outside the alphabet, a 65-byte key, and a 63-byte site key
      under a two-leaf `and`, whose `.g0` key is 66 bytes;
    - `lib/fx/c.chiral`, one site in a module the fixture profile does not
      list;
    - `lib/fx/d.chiral`, two positive dispatches, a `case` with a wildcard
      and a `cond`;
    - `fx/nonexh.prog`, a zero-arm `case`, and `fx/ok.prog`, an accepted
      program;
    - `fakecc.sh`, which reads its stdin and prints a scripted line set per
      input: two stderr lines at exit 1, nothing at exit 1, a stdout write at
      exit 1, one clean line at exit 1, and exit 0.
    None of these is compiled by the judge's build, and none imports the floor.
  - **`refusal-e210fx.chiral`**: the fixture profile record, its index
    (a duplicate id, an arm mismatch, a stale key, a missing blob, an
    undispatched phase, and clean entries for `nonexh.prog`, `ok.prog` and
    the `fakecc.sh` inputs), its owner map and its residue (one unlisted
    obligation left bare, one stale entry, one with no reason, one with no
    owner, one duplicate key, one owner `noslash`).
  - **The rows in fixture mode**, each a base row:
    - X1 the walk yields exactly the pinned key list: patterns and `data`
      forms do not count.
    - X2 each fixture site's form is its pinned one: the one-arm destructure
      passes through and the `cond` clause is read.
    - X3 G3: the `and`/`or` premise gives 4 obligations, the `and`-bodied
      helper is expanded once, the `case`-bodied helper gives 1.
    - X4 makers: the no-case maker gives `.c1` and `.c2`; the codomain maker
      reads its call's premise.
    - X5 keys: the out-of-alphabet `def`, the 65-byte key and the 66-byte
      `.g0` key each block and
      add no obligation.
    - X6 the unlisted module's site blocks.
    - X7 templates: the planted pair collides, the out-of-form template
      blocks, the clean pair passes.
    - X8 index: each planted index defect is reported, by kind.
    - X9 residue: each planted residue defect is reported, by kind.
    - X10 the runner under `fakecc.sh`: the two-line case (its second line
      `  ok    L8`, then `9 passed, 0 failed`) prints its observation as one
      line through `gc-vis`, and the two-line, empty and stdout cases
      fail, the clean line matches, exit 0 matches the positive.
    - X11 lands at step 3 with its mutant, MC1.
    - X12 positive dispatch: the pinned arm keys, the wildcard as one.
    - X13 the reading route over an in-memory readings text appends
      `CR-refusal-<n+1>`, retires `<n>`, and writes only alphabet tokens.
    - X14 the undispatched phase is reported, over a fixture table text.
  - **The mutants of the fixture half**, each an edit of
    `evidence/gate-census.chiral` in a scratch `lib/`, the judge rebuilt with
    `JB_LIB` and run as a child over `minput` in `fixture` mode, by
    `gj-run-argv` over `/bin/sh -c 'exec "$0" <"$1"'`
    (`E332-peel-census-SPEC.md:54`), its red set read from its `  FAIL  ` ids
    and pinned:
    - MF1 patterns walked as expressions: X1.
    - MF2 one-arm `case`s kept as the premise: X2.
    - MF3 leaves not expanded into helpers: X3.
    - MF4 the maker rule dropped: X4.
    - MF5 the 64-byte bound dropped: X5.
    - MF6 the module-list check dropped: X6.
    - MF7 the collision walk answers no: X7.
    - MF8 the duplicate-id check dropped: X8.
    - MF9 the duplicate-entry check dropped: X9.
    - MF10 the runner compares by containment: X10.
    - MF11 the route keeps the previous row open: X13.
    - MF12 the dispatched-phase check dropped: X14.
    - MF13 a wildcard arm dropped from the positives: X12.
    - MF14 `gc-vis` returns its input: X10.
    - M0 an unedited scratch build, the control, every row green.
    A mutant that matched nothing, did not
    build, or left every row green fails, through `gj-mut`.
  - **The front end** sources `judge.sh`, calls `trace_arg "$@"` when
    `E213` is built and pipes `trace_line` into the base judge's input
    alone (`E213-gate-witness-SPEC.md:419-423`), resolves blobs (§2), writes `minput` once with no
    `trace` line, builds the base judge and each MF judge, and runs the base
    judge last. The library's path is an assignment, `GCLIB=evidence/gate-census.chiral`
    (§2, G8). Mutant needles follow the tree's edit rule: each matches
    exactly once and changes the text (`entry-type.sh:50-58`).
  - **The dispatch line:**
    `run_phase 161 "the gate derivation: refusal sites against fixtures and residue (E210)" refusal-census.sh`.
    One line; the design's second (`enforcement-N48.md:287`) is the record
    route, which is a front-end argument as registration's is.
  - **`E210`'s status-ledger row**, appended at the file's end under its
    rung's heading, keyed `E210 · P161 MF1 … MF14 M0`, its claim the fixture
    half and its Evidence naming the live half unbuilt.
- **Gate:** Phase 161 reads `refusal-census: 28 passed, 0 failed`: X1 to
  X10 and X12 to X14, and the fifteen mutant rows, every MF killed on its
  pin and M0 green. Registration
  passes (G7 reaches the judge, G8 finds no bypass, G9 counts nothing new).
  The closure blob is unchanged.
- **Size:** L. About 250 native lines of judge, 90 shell lines, 12 fixture
  files, 60 lines of fixture index.

### Step 3: the kernel profile, the live rows, the first reading's finding

- **Target:** `prog/gate-census.chiral`; `refusal-census.sh`;
  `tools/test/census/refusal-kernel.chiral` (new);
  `records/enforcement-arc.md`; `docs/definitions/status-ledger.md`.
- **Change:**
  - **The survey, before the index.** Enumerate every file fixture a
    dispatched judge holds with a pinned `load: ` or `profile (ports): `
    line: path, phase, row id, line. Bind each to its arm by
    `gc-confirm`. Count the `Judg` arms with one. Write that number, the
    list of arms, and the ledger's `5 of 38` (`status-ledger.md:222`) as a
    `records/enforcement-arc.md` row, six fields, element `E210`, **before**
    any fixture enters the index (`enforcement-N48.md:235-239`, §7 item 8).
  - **`refusal-kernel.chiral`**, on `gate-reach.chiral:1-26`'s model:
    - the profile: `kernel`, `typing/diag`, `Reason`, `r-judged`, `Judg`,
      relays `r-relayed` (*"a lower layer's text handed up"*) and
      `r-skipped` (*"`E97`'s chain joined"*), the egress, the renderers, the
      four modules (`typing/kernel`, `module/loader`, `typing/port-gate`,
      `lowering/compile-front`), and the three positive dispatches;
    - the index, one `GcFix` per surveyed fixture, its id `K<n>`;
    - `rk-owners`, one line per originating arm, each a row cited at
      `file:line` in the header, as `gate-reach.chiral:19-25` cites;
    - the residue, one line per key `gc-owe` returns, `rk-e` for an unfixtured negative and `rk-eo` with its owner for every other key (§2): unfixtured
      negatives under their arm's owner through `rk-owners`; inline-only obligations under
      `enforcement/N39`; unfixtured positives under `checker-core/CK66`,
      the kernel-spec row, which owns generating them per rule (`enforcement-N48.md` Q6); `attr.<arm>` under
      `checker-core/CK25`; `attr.positive` under `enforcement/N49`;
      `confirm.<arm>` under `diagnostics/V11`; `sum.lowering.skip-diag.SkReason` under `lowering-and-emit/LE70`,
      `sum.lowering.tal.check.TckR` under `errors-as-values/EV7` (`docs/arcs/errors-as-values-arc.md:203`, which names `TckR`'s 14 arms), `sum.typing.totality-check.TotalR` under `checker-core/CK21`.
      `E361`'s landing moves these three to `rs-e` lines in `tools/test/census/refusal-sums.chiral`, same keys and owners, and their three `rk-eo` lines leave this module, `rk-owners` holding no line for them (`enforcement-N90.md:394-397`).
      ⚑ *Revisit 2026-11-19, `E361`'s mint: the keys read `sum.SkReason`, `sum.TckR` and `sum.TotalR`, with no move, until 2026-11-19.*
  - **X11**, in both modes: `nonexh.prog` under `cc` exits 1 with
    `load: non-exhaustive case` and confirms against `jg-nonexhaustive`'s
    template, read from the live `typing/diag` with the live egress prefix.
  - **The rows in full mode**, after the X rows:
    - L0 every `src` module is read; at least one module is handed in.
    - L1 every obligation key fits the alphabet and 64 bytes.
    - L2 no site outside the profile's modules.
    - L3 each profile module holds a site.
    - L4 the templates: every `Judg` arm has one in form, no two collide,
      the egress prefix is read.
    - L5 `gc-index-findings` is empty.
    - L6 every positive dispatch is found with an arm.
    - L7 `gc-residue-findings` is empty.
    - L8 every bound fixture compiles under `cc` in a child as pinned:
      negatives exit 1, stdout empty, stderr at most 65,536 bytes and equal
      to the pinned line, the line confirming a `Judg` arm's template;
      positives exit 0. Each fixture prints beneath the row, failing ones
      with their observation through `gc-vis`.
  - **The mutants of the live half**:
    - Source mutants, each a scratch copy of `lib/` with one edit, handed as
      `mlib`. The judge re-walks it with the live index and residue; no
      compiler is built. Pins are the measured red sets, expected:
      - MS1 `kernel.chiral:1071`, `t-primty`'s arm in `infer` refuses with
        `jg-var-range`, a new site: L7.
      - MS2 `port-gate.chiral:110`, the `r-port` construction becomes
        `(port-ok)`: L3 and L7, or L5 if a fixture binds it.
      - MS3 a site appended in `lib/typing/qtt.chiral`, a module outside the
        profile: L2.
      - MS4 `diag.chiral:482`, `jg-dup-branch`'s template becomes
        `"non-exhaustive case"`: L4, and L8 if a `jg-dup-branch` fixture is
        bound.
      - MS5 an unclosed form appended to `lib/typing/qtt.chiral`: L0.
      - MS6 `kernel.chiral:682`, `ctx-lookup` renamed `ctx-lookup?`: L1, and
        L5 or L7 for its key.
      - MS7 `kernel.chiral:1756`, `jg-nonexhaustive` becomes
        `jg-empty-case`: L5 for the bound fixtures' stale key, L7 for the new
        third site.
      - MS8 `kernel.chiral:1305`, `check-body` renamed: L6.
    - MC1 the same edit as MS7, built into a compiler from the scratch
      `lib/` by `cc` (`entry-type.sh:83-91`'s form) and handed as `mcc`. The
      judge runs L8 and X11 under it: L8, X11.
    - M1 an unedited scratch `lib/`, re-walked: every live row green.
  - **The tree view** (`decision-census-gates.md:48-51`): on failure,
    profile, module, `def`, then the site's printed `file:line`, holding
    only blocking items, each with why and the one fix (the fixture to write
    with its pinned line, the entry to add with its key, the line to
    delete). On a pass: per arm, its sites, negatives fixtured over
    required, positives, residue count, and the change since the last
    `CR-refusal-<n>`, or `first reading`. Then
    `judg arms with a dispatched refusal fixture: <n> of 52`.
  - The status-ledger key gains `MS1 … MS8 MC1 M1`.
- **Gate:** Phase 161 reads 48 passed, 23 base rows and 25 mutant rows,
  every mutant killed on its pin, the
  printed figure equal to the survey row's. Registration passes. The closure
  blob is unchanged.
- **Size:** L. About 200 native lines of judge, 40 shell lines, about 300
  lines of residue module (about 100 G1 negatives at HEAD, 38 positives, 10
  `attr`, 8 `confirm`, 3 `sum`, the index, 60 owner lines), and one record row. `E361`'s landing takes the 3 `sum` out of the module.
  ⚑ *Revisit 2026-11-19, `E361`'s mint: the 3 `sum` stayed in the module, with no move, until 2026-11-19.*

### Step 4: the dated reading, and the element's rows

- **Target:** `prog/gate-census.chiral`; `refusal-census.sh`;
  `records/census-readings.md`; the roster row, `docs/elements/ledger.md`,
  `docs/elements/catalog.md`, `docs/definitions/status-ledger.md`.
- **Change:**
  - **The route.** `refusal-census.sh --record` hands `record yes`, `date`
    and `commit`. The judge reads `readings`, takes the last
    `### CR-refusal-<n>` head, appends `CR-refusal-<n+1>` and sets `<n>`
    `RETIRED` with a fresh `checked:` and a pointer forward, in one write
    through `gj-write-path` (E208 SPEC `:150-183`). It refuses a missing
    date, commit or readings file, as registration does
    (`gate-registration.chiral:1249`). A plain run reads and writes nothing.
    The six fields:
    - `state: OPEN` while the residue is non-empty;
    - `claim:` [[goals/enforcement]] condition 4, a passing gate means the
      property holds;
    - `measured:` `sites=<n> obligations=<n> fixtured=<n> residue=<n> positives=<f>of<m> judg=<f>of52`,
      then per arm `<arm>=<sites>s<fixtured>f`, one line, alphabet tokens
      only (§8 item 6);
    - `evidence:` the residue module and the front end at the commit, read
      by `prog/gate-census.chiral`;
    - `checked:` the date;
    - `element: E210`.
  - Run `bash tools/test/refusal-census.sh --record` once, to write
    `CR-refusal-1`.
  - The roster row `enforcement/N48` moves to `built` with the date and what
    was measured. The ledger and catalog rows take `enforcement-N48.md` §6's
    replacement text (`:279`, `:281`) and their state. The QTT core row's
    `5 of 38` (`status-ledger.md:222`) is replaced by the census's figure and
    a pointer to Phase 161 and `CR-refusal-1`, with a dated ⚑.
- **Gate:** X13 holds with MF11 killed. `CR-refusal-1` exists, written by the
  route. A plain suite run leaves `git status` clean.
- **Size:** S to M. About 80 native lines and one record row.

## 4. Conformance gate

- **Baseline:** no phase derives a required gate from a refusal site. The
  figure `5 of 38` at `status-ledger.md:222` is a hand count of 2026-10-01
  against 38 arms; HEAD holds 52 `Judg` arms and 8 other originating arms
  built at 81 sites. No Phase 161 exists.
- **Expected:** Phase 161 green: X1 to X14 and L0 to L8 pass, and every
  mutant line reads `RUN, killed` on its pinned red set, M0 and M1 green
  controls. The judge prints the tree and the `<n> of 52` line, equal to the
  survey row. `E213`'s witness reads every Phase 161 row enforced, and
  `E209`'s L4 finds `E210`'s key.
- **Named phase:** 161, `tools/test/refusal-census.sh`.
- **Mutant:** MS1, a refusal added to `infer`'s `t-primty` arm in a scratch
  `lib/`: the census finds a site no entry lists and L7 goes red. MC1, a
  compiler whose finish-case refuses with `jg-empty-case`: every fixture bound
  to `jg-nonexhaustive` prints `load: empty case` and L8 and X11 go red. MF1
  to MF14 break the library one rule each and redden their X row. Each is run
  on every suite run, and one that matches nothing, fails to build, or leaves
  every row green fails its own row.
- **Done when:** a suite run shows Phase 161 passing with every mutant killed
  on its pin, `CR-refusal-1` is in `records/census-readings.md` written by
  the route, and a plain run leaves the tree clean.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The observer `E211` runs fixtures through, a probe outside every judge's
    closure built by `cc` as `prog/e270-entry-probe.prog` is: `E211`'s SPEC
    or its revisit (`enforcement-N48.md` §8 item 5).
  - Site attribution for the ten multi-site arms and the reach of a bound
    positive: `E211`'s kill matrix; the entries are owned by
    `checker-core/CK25` and `enforcement/N49`.
  - MC/DC inside a `case`-bodied helper (`operand-ok?`, `all-covered?`):
    `E211`'s operator mutants, which edit inside the helper.
  - A premise the code omits, and positives generated per rule:
    `checker-core/CK66`, the kernel-spec row ruled at
    `records/author-calls.md:624` (`docs/arcs/checker-core-arc.md:684`).
  - Arm confirmation for the eight other originating arms and every
    `Subject`: `diagnostics/V11`, the key line
    (`docs/arcs/diagnostics-arc.md:312`).
  - Profiles for `SkReason` (`lowering-and-emit/LE70`,
    `docs/arcs/lowering-and-emit-arc.md:711`), `TckR`
    (`errors-as-values/EV7`), `TotalR` (`checker-core/CK21`).
  - Discovering a refusal sum the declared list omits. The census sees only the sums a profile or an entry names: `E361` (`enforcement/N90`, `docs/arcs/enforcement-arc.md:1697`), built after step 4 inside this element's library, judge and Phase 161.
    It reads the `dsrc` lines and the one declared list, `tools/test/census/refusal-sums.chiral`, takes step 3's three `sum.` entries, adds the reading's `sums=` tokens, and adds X15, L9, MF15 to MF18 and MS9 to the phase, 55 rows by its design's list (`enforcement-N90.md:389-421`); its SPEC pins that count and MS5's red set, since `gc-discover` reads the scratch `lib/` MS5 edits (MS9's form, `:416-417`).
    ⚑ *Revisit 2026-11-19, `E361`'s mint: this named the open row `enforcement/N90` until 2026-11-19.*
  - Inline shell fixtures: `enforcement/N39`, as each gate ports.
  - A byte bound inside the floor's read of a child's pipes:
    `enforcement/N10` (`E208`'s floor). The judge bounds after the read.
  - The reader is shared with the compiler, so a reader defect that drops a
    form drops its site from both: the limit `enforcement-N48.md:382` names,
    whose second axis is `checker-core/CK66`.
  - The owner field is checked for its form, and the row's existence in its
    arc is not read.
  - clang `-verify`: owed research, one `research` run pinning its manual.
- **Follow-on:**
  - `E213`, minted, SPEC audited: its derived half reads `gc-required` and
    keys a derived item under the site key, in its revisit
    (`E213-gate-witness-SPEC.md:79`, `:828-833`).
  - `E209`, minted, SPEC audited: its step-6 revisit reads `gc-defs` for a
    `derived kernel:` clause (`E209-ledger-check-SPEC.md:70`, `:585`).
  - `E211`, minted, its design re-audited and its SPEC scaffolded (`5a61a605`): it imports `gc-sites` with
    `path`, `case-form` and `arm-ix` for RD generation, names an RD mutant by
    this element's site key, keys its base line's rows by each `GcFix`'s
    `key` with the entry's line in the index module as a view aid
    (`docs/arcs/parts/enforcement-N49.md:468-470`), and fits its operator
    keys to `trc-id?`. Its observer is a probe outside every judge's
    closure, built by `cc`, and its rows X1 and X2 compare against this
    element's pinned lines (`:424-432`); this element builds none of it.
  - A revisit of `checker-core/CK19` against this element: the two census
    the same arms (`enforcement-N48.md` Q7).
  - `enforcement/N21`: the per-arm figures in the reading.
- **NEEDS-AUTHOR:** none. Every fork above follows from the design's calls,
  the rulings it cites and the live code.
- **Related:** [[arcs/parts/enforcement-N48]]; [[decisions/decision-census-gates]];
  [[banks/attack-position]] Shard 3 (FD-220) and Shard 4;
  [[banks/verification]] Shard 7; `records/findings.md` FD-24, FD-28, FD-73;
  `records/author-calls.md:545-547`, `:553`, `:556`, `:624`, `:698`;
  `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md`;
  `docs/elements/specs/E213-gate-witness-SPEC.md`;
  `docs/elements/specs/E209-ledger-check-SPEC.md`.
