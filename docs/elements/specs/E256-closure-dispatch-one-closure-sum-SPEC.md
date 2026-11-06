---
element: E256
slug: closure-dispatch-one-closure-sum
title: "**Closure dispatch: one closure sum for the program, a dispatcher per application arity, and arity adaptation**"
design: arcs/parts/enforcement-N63.md
status: draft
updated: 2026-11-06
---

# E256 SPEC: **Closure dispatch: one closure sum for the program, a dispatcher per application arity, and arity adaptation**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N63.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read against the tree at `10d87db5`, whose `bin/chirality-bin` is 1,548,664 B,
sha256 `6bdc4d38…`. `lib/`, `prog/`, `bin/` and `tools/test/` are unchanged since
`d4544886`, where the design measured (`git diff --stat d4544886 10d87db5` over those
four paths is empty), so the design's byte counts stand at this head.

This run re-ran the audit's fixtures on the audit's two compilers: `C0`, the
committed binary, and `P2`, shape F's scratch prototype at its `C2 == C3` fixpoint,
1,593,720 B, sha256 `a4f98019…`. It added four probes of its own, `h1`, `h2`, `h3`
and `h5`, whose sources are in §4. The prototype's diff is evidence for what F
does; §2 states what the live files require of the build.

| fixture | right | `C0` | `P2` |
|---|---|---|---|
| f1, f2, f7 | 45 | 126 | 45 |
| f3, f4 | 131 | 72 | 131 |
| f6, f8 | 133 | 72 | 133 |
| f9 | 16 | refused, `family arity disagrees` | 16 |
| f10 | 33 | refused, `reference stays upper: add2` | 33 |
| g11, the effect route | 45, stdout `s` `y` `s` | 80, stdout `s` `s` `s` | 45, `s` `y` `s` |
| g10b, `map-list` producing functions | 29 | refused | 29 |
| g3, g3b, a ground family with no member | 60, 85 | refused | 60, 85 |
| h5, `sub2` exact, curried and over-applied | 45 | refused, `sub2: family arity disagrees` | 45 |
| f5 | 11 | refused, `add2: family arity disagrees` | refused, `partial application`, no name |
| d4 | 45 | 4 | refused, `compile-main <- app <- $applyn1: higher-order application` |
| g9, `foldl` composing functions | 13 | refused | refused, `compile-main <- at5 <- $applyn1: higher-order application` |
| h1, applied at an arity above every constructor's | 4 | refused, `ground: higher-order application` | the same |
| h2, a closure applied to an erased argument | 7 | refused, `usep does not lower: body: I64` | the same |
| **h3, d4's closure made in a def `compile-main` never reaches** | **3** | **3** | **refused, `$applyn1: higher-order application`** |

h3 is new information. §2 carries it.

## 1. Deliverable

- **After this runs:** a closure's constructor names one function program-wide, in
  one sum `$clo`, and `$applyn<n>` dispatches it at application arity `n`. The
  routes of the design's §2 compute the value their source states, on the compiled
  binary: `PRB-124` (`records/lenses/problems.md:1741-1747`), a closure in a `List`,
  in a data field, curried, curried in a `List`, curried from a partial application
  or a capturing lambda, over-applied, under-applied through a variable, and the
  effect route g11. Where F cannot produce the value it refuses by name: f5 names
  `pick`, d4 names `use41`. A closure whose dispatch arm cannot lower stays out of
  the sum and refuses only the programs that use it.
- **Chosen shape:** F, one sum, exact arms per arity, one argument at a time through
  `$applyn1` (`docs/arcs/parts/enforcement-N63.md:201-222`, the call at `:268-287`).
  Its eleven dispositions are carried as written. The return is the word stated at
  the lowering level (`:280`), stored fields are at the site's own domain types
  (`:281`), the dispatcher's effect bits are constant crossing (`:282`), a global
  shallower than its type stays out of the sum and is refused by name (`:283`), and
  the poison channels `st-add-gsite`'s mismatch and the under-applied variable
  retire (`:285`).
- **Non-goals:**
  - An arm reading its dispatcher arguments at the site's domain types. d4 stays
    refused, as the design measured (`:214-222`).
  - Lowering a def at its lambda depth when that is shallower than its type. f5
    stays refused (`:283`).
  - Dispatchers above the largest constructor arity. h1 stays refused, which is the
    design's `M` (`:229`).
  - An arrow capture. `captys-ok` keeps refusing it (`:284`).
  - `ck-prog` on a word return (`lib/lowering/tal/check.chiral:65-70`), and the value
    evidence channel of requirement 7, which is `enforcement/N50` (`:288`).
  - `E39`, `N25` and `N61`. This element promotes ahead of them (`:287`).

**Prior art.** FD-18 pins the defunctionalization sources and route one's limit at
POLYDEFUNCX:174-175 (`records/findings.md:182-186`). Reynolds's one sum and one
dispatcher is REYNOLDS:667. OCaml's form is F's: `caml_applyN` tests the arity and
otherwise applies one argument at a time, OCAMLCMMH:1722-1730, and each short
application allocates a partial application, OCAMLCMMH:1866-1869. GHC's three arity
cases are E's, GHCGENAPPLY:554, :686, :710-713. Both pins are in `.planning/sources/`
at `9eda70ef` and `37ad4710`, origin `raw`. **Owed:** the `FD` row for those two
pins, which the design also owes (`:308-315`), and a pin of Marlow and Peyton Jones,
"Making a fast curry" (ICFP 2004), which measures the eval/apply slow path this
element's step 7 measures in this tree. One `research` run covers both.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `arrow-key-eq`, `lib/lowering/upper/closconv.chiral:382-386` | the key reads the arity alone | a one-line change; `key-in?`, `fam-has?`, `fam-add-site` and `ka-find` read it unchanged (`:648`, `:656`, `:665`, `:1246`) | agrees |
| `shape-eq`, `shapes-eq`, `cod-key-eq`, `ieq-list` (`:341-356`, `:366-380`, `:388`) | removed once nothing reads them | their only reader is `arrow-key-eq`. `pi-effs` (`:324-331`) has a reader outside the pass, `lib/module/sig-derive.chiral:24` | constrains: `pi-effs` stays |
| `fv-site`, `:899-908` | a global value keys by its own type | `fv-own` already does (`:891-897`) | agrees |
| `st-add-gsite`, `:720-726` | its mismatch cannot arise once a global keys by its own type | `cwalk-app-head` keys by `ty-of` of the partial application (`:874-886`), and `ty-of` peels without substituting (`:536-548`, `peel-n-pi` `:524-533`), so `ar == k + d` holds at both callers. The `no declared type` arm is unreachable too: `arity` and `ty-of` read the same `sv-type` (`:491-495`, `:540`) | agrees, and both arms retire. Five gate mutants aim at it (§3 step 3) |
| the variable route, `cwalk-app-head` `:869-871` and `rw-app-disp` `:1352-1358` | `=i` becomes `<=i`, dispatching to `$applyn<n>` by the supplied count | both read the same comparison; `rw-app-disp` looks the dispatcher up by the arity key | agrees. The over-applied arm (`:871`, `false`) cannot type-check, since `peel-pi-doms` counts every domain; it stays as it is |
| `st-pois-defunc`, `:692-698`, as the channel for a site left out of the sum | the refusal names the global through E187's channel | `st-pois-defunc` poisons the family. Under an arity key a family is every closure of that arity, so `keep-fams` (`closconv-driver.chiral:97-106`) would drop them all for one shallow global | **constrains:** a per-site cause record beside it, appended to `dsk` with `pois` untouched |
| one `$clo` for the program (`synth-ent`, `closconv-driver.chiral:183-191`) | a site with no arm that lowers stays out, for the one cause of design row 6 | `$applyn1` holds every constructor, so one arm that fails to lower refuses every program that dispatches a closure. h3 measures it: `C0` exits 3, `P2` refuses through `$applyn1`, and the failing arm belongs to a def `compile-main` never reaches. The design's claim that F adds no refusal (`:218-219`) held on the 107 roots and fails on h3 | **constrains:** one admission predicate over every cs-g site, §3 step 3(f), with a cause per refused site |
| `reg-lam`, `:774-789` | a lambda literal joins the sum | it registers only a first-order inner body (`fob`, `:779`). That is the admission rule for cs-lam sites already, and a refused lambda is named by its owner in the skip chain (`lambda stays upper`) | agrees; cs-lam sites get no cause record, since `Csite`'s `cs-lam` carries no owner name |
| `Csite`, `:613-615` | `cs-lam` gains its arrow's domains | the readers are `csite-key-eq` `:630-635`, `site-m` `:1193-1194`, `arm-body` `:1145-1146`, `reg-lam` `:785-789`, and `site-fields` and `site-ckey`, `closconv-driver.chiral:147-150` | constrains: six match sites. And the cs-lam key, `csite-key-eq` and `ckey-lam` (`:1224-1236`), compares the inner body and captures only. One sum then merges two literals with one body and different domain types, and a stored field takes whichever site registered first. The domains join both keys |
| stored field types for a cs-g site | the site's own telescope | `g-param-specs` (`:507-510`) reads g's declared telescope; positions `k` to `k + t - 1` are the stored arguments | agrees |
| `arm-rw-ctx`, `:1092-1093` | stored arrows at their own types reach the `foldl` case (`:220-222`) | the arm's rewrite context types the capture binders only, so a stored arrow argument is unknown in the arm and its application stays higher-order. That is g9's refusal under `P2` | constrains: the arm's case binders are typed, captures as today and stored arguments at the site's domains. Dispatcher arguments stay unknown, so d4 stays refused (§1) |
| the stated channel, `CCOut` `closconv-driver.chiral:145`, `SynA` `:136-137` | the return is stated beside the domains (`:280`) | the channel carries parameter types only, `(Pair Str (List NTalTy))`. `peel-def` (`lib/lowering/compile-front.chiral:249-262`) reads `ret` from `ty-cod` and converts it before it consults `sp-get`, so a stated return has to be read first. `peel-why` (`:330-341`) has the same order | **constrains:** a third file, `compile-front.chiral`, which the design's size line (`:329-337`) does not name. The channel entry gains a `(Maybe NTalTy)` return |
| the dispatcher's `Core` type, `apply-ty` `:1183-1185` | the prototype's `(c-var 0)` is replaced | `(c-var 0)` lowers through `term->ntalty`'s type-variable arm to `nt-word` (`compile-front.chiral:97`), so a stated return of `nt-word` is unfalsifiable over it: drop the statement and the dispatcher reads the same. `(t-type 0)` lowers to nothing (`:99`), and the loader already stores it as a placeholder no reader reads (`lib/module/loader.chiral:412`, `:424`) | constrains: every word position of the dispatcher's `Core` type is spelled `(c-type 0)`, and the statement is then the only source of its lowering types |
| `keep-fams`, `closconv-driver.chiral:97-106` | dispatchers `1..M` for `M` the largest family arity (`:229`) | memberless families are dropped first, so `M` is the largest kept arity; a variable applied above it finds no entry and stays higher-order. h1 measures the refusal | agrees |
| `case-sty`, `lib/lowering/upper/lower.chiral:183-191` | a word scrutinee takes its data from its first arm | every dispatcher result is now the word | agrees; the 71 sample runs match `C0` (design `:253-261`) |
| the gates keyed on the per-family names | `apply-word.sh` R4, `defunc-blame.sh`, `apply-spine.sh` (`:285`) | `apply-word.sh` R1 to R5 read `$apply0` and `$clo0` (`tools/test/apply-word.sh:227-231`), and all five of its mutants aim at code this element rewrites (`:298-319`). `apply-spine.sh` R4 reads `$apply0` (`:251`), and its R5 reads the slot-break refusal (`:107`, `:208-215`). `capture-fields.sh`, a fourth gate, reads `$clo0` (`tools/test/capture-fields.sh:152-155`). Three probes are Phase 7 roots naming them: `prog/e185-apply-word.prog:75`, `:121`, `prog/e188-apply-spine.prog:64`, `prog/e186-capture-fields.prog:288-292` | constrains: four gates and three probes in step 3's commit |
| comments naming `$apply0` | none | `lib/prelude/prelude.chiral:90`, `:138`; `lib/lowering/compile-emit.chiral:281-282`; the E185 note at `apply-ty` (`:1166-1182`) and the E188 note at `st-add-gsite` (`:697-719`) | constrains: comment edits, which owe the build rule |

**Constraints carried into §3.**

1. Names. The sum is `$clo`; dispatchers are `$applyn<n>`, the prototype's spelling;
   a site's own constructor stays `$k<i>_<j>` and a partial application holding `t`
   stored arguments is `$p<i>_<j>_<t>`. A stale reader of `$apply0` or `$clo0` then
   reads `absent`. A per-family name reused under a per-arity meaning would read a
   different object under the old name.
2. Every `ApplyEnt` carries `$clo` and the whole constructor map, so `gcon-try`'s
   slot-first lookup (`:1386-1400`) and `lam-con` (`:1299-1316`) find the right
   constructor whatever arity the slot names.
3. A site is admitted to the sum when its arm lowers. The predicate is computed at
   synthesis, where the complete map exists, and iterated: refusing a site can leave
   another arm naming that global as a value, which then fails to lower. The set
   only shrinks, so the iteration stops within the site count.
4. The return statement comes first in `peel-def`, and the step that adds it moves
   no byte.

**Refusals:** none. Every target admits F.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

The root census used below is the design's: `grep -rl '^(def compile-main' lib prog`
less symlinks, 107 roots, with the 98 under `tools/test/samples/` beside them. Each
root's blob is compiled under the binary before and after, and the record is its
size, its sha256 and a refusal's first 300 characters. Every sample that compiled
under both is run with stdin empty, and its exit status and stdout are compared.

### Step 1: the stated channel carries a return
- **Target:** `lib/lowering/upper/closconv-driver.chiral` at `SynA` (`:136-137`),
  `CCOut` (`:145`) and `synth-apply` (`:204-212`); `lib/lowering/compile-front.chiral`
  at `sp-get` (`:239-243`), `peel-def` (`:249-262`), `peel-why` (`:330-341`),
  `peel-globals` (`:344-355`) and `bridge-sig` (`:465-485`).
- **Change:** a stated entry becomes a name, its parameter types and a
  `(Maybe NTalTy)` return. `peel-def` consults the statement first; a stated
  `(some r)` is the return and `ty-cod` goes unread, and `(none)` keeps today's
  read. `synth-apply` states `(none)`, so every dispatcher peels as today. Re-needle
  `apply-word.sh` M1, M4 and M5 (`:298`, `:313`, `:318`) onto the new text, with
  their pins unchanged.
- **Size:** S, about 30 lines.
- **Gate:** emission is untouched, so the fixpoint is `C1 == C2`. All 106 roots
  other than `prog/compiler.prog` and all 98 samples are byte-identical to the
  committed binary's. Phases 25 to 28 read as before.

### Step 2: `cs-lam` carries its arrow's domains
- **Target:** `lib/lowering/upper/closconv.chiral` at `Csite` (`:613-615`), `reg-lam`
  (`:785-789`), `csite-key-eq` (`:630-635`), `site-m` (`:1193-1194`), `arm-body`
  (`:1145-1146`); `closconv-driver.chiral` at `site-fields` and `site-ckey`
  (`:147-150`).
- **Change:** `cs-lam` gains `doms (List Core)`, filled by `reg-lam` from
  `(peel-pi-doms aty)`. Read by nothing yet; the keys stay as they are, because
  under per-family keying a domain in the key could split constructors and move
  bytes.
- **Size:** S, about 10 lines.
- **Gate:** as step 1, `C1 == C2` and 106 roots and 98 samples byte-identical.

### Step 3: shape F, its promotion, and the gates it changes
- **Target:** `closconv.chiral`, `closconv-driver.chiral`, `compile-front.chiral`
  (the comment at `:244-247`, which names `cod-key-eq`); the comments in
  `lib/prelude/prelude.chiral:90`, `:138` and `lib/lowering/compile-emit.chiral:281-282`;
  `tools/test/apply-word.sh`, `apply-spine.sh`, `defunc-blame.sh`,
  `capture-fields.sh`; `prog/e185-apply-word.prog`, `prog/e188-apply-spine.prog`,
  `prog/e186-capture-fields.prog`; `tools/test/samples/e188_slot_break.prog`'s
  header and `tools/test/samples/e256_short_chain.prog`, new.
- **Change, in the pass:**
  - (a) `arrow-key-eq` compares domain counts.
  - (b) `fv-site`'s global arm calls `fv-own`, so a global keys by its own type.
  - (c) `st-add-gsite` becomes `st-add-site` at both callers; its two arms and the
    E188 note at `:697-719` go.
  - (d) the variable route: `<=i` at `:869` and `:1352`, and `rw-app-disp` dispatches
    to the `$applyn<n>` entry for the supplied count `n`.
  - (e) synthesis: one `$clo` `DataDecl` holding, per admitted site of arity `m`,
    its own constructor and one partial application for each `t` in `1..m-1`. A
    partial application's fields are the site's kept capture fields, then `t`
    stored arguments typed at the site's domains `0..t-1`: `g-param-specs` from `k`
    for a cs-g site, step 2's `doms` for a cs-lam site. A type variable there lowers
    as the word (`compile-front.chiral:97`). `field-erased?` (`:765`) applies to
    captures only; a stored domain is an argument the site was applied to. h2
    shows a closure applied to an erased argument refused before this pass, so no
    measured route stores an erased domain, and R19 holds that.
  - (f) admission: a cs-g site is admitted when `peel-lams` of its arity succeeds on
    its body (design row 6) and its rewritten arm is first-order by `fob` (`:433-445`)
    with no value-position arrow global left outside the constructor map. Iterate
    until the admitted set is stable. Each refused site appends
    `(mk-skrec g (sk-defunc g why))` to `dsk`, once per global, with `pois`
    untouched. `why` is `lambda chain shorter than its type` for the first cause and
    `its arm applies an arrow it receives` for the second. A site refused for
    naming a refused global states the second.
  - (g) the arm, per constructor `(s, t)` with `r = m - t` remaining, at dispatcher
    `n`: `r = n` runs the body with stored and supplied arguments substituted; `r > n`
    builds `(s, t + n)`; `r < n` runs the body on `r` arguments and passes its result
    and the rest to `$applyn<n - r>`. The arm's case binders are typed in its rewrite
    context: captures as `arm-rw-ctx` does today, stored arguments at the site's
    domains. Dispatcher arguments stay unknown.
  - (h) dispatchers `$applyn1` to `$applyn<M>`, `M` the largest kept family arity.
    `$applyn1` holds every constructor. `$applyn<n>` for `n > 1` holds the
    constructors with `t = 0` and `m = n`, and a default that applies its arguments
    one at a time through `$applyn1`.
  - (i) the dispatcher's `Core` type is `$clo` then `n` positions, ending in one
    more; every word position is `(c-type 0)`; the leading arrow is pure and the
    `n` that follow are crossing. Its statement is `(nt-data "$clo" nil)` then `n`
    `nt-word`, and `(some (nt-word))` as the return.
  - (j) `closconv-sig` joins collect's `dsk` and synthesis's causes in `CCOut`.
- **Change, in the gates.** Every pin below is a prediction. A pin is evidence only
  after its mutant runs, and the run records the measured line.
  - `apply-word.sh`: the probe reads `$applyn1` and `(nt-data "$clo" nil)`. R4
    becomes "the return is the stated `nt-word`". M1 to M5 are re-needled onto the
    driver's statement and `peel-def`'s stated branch; M4 becomes "the statement
    returns `nt-i64`", pinned `ok ok ok bad ok ok`. A further mutant drops the stated
    return to `(none)`, which leaves `(c-type 0)` to the peel: pinned
    `bad absent absent absent absent bad`. R6's default revision moves to the commit
    holding this step's binary, with the note appended after the file's last line
    (`:327-335` is cited by number).
  - `apply-spine.sh`: R4 reads `$applyn3`, which `e188-use` calls. R5 becomes "the
    slot-break fixture prints `v: 105`". M2 and M3 aimed at the retired guard
    (`:328-346`); M2 becomes "`fv-site` keys by the callee slot again", which
    reddens R5, and M3 is struck with a line saying why. M1, M4 and M5 keep their
    needles in `arm-body`.
  - `defunc-blame.sh`: the subject moves from `e188_slot_break.prog` to
    `e256_short_chain.prog`, f5's source. R1 refused; R2 a cause clause; R3 the
    cause segment names `pick`; R4 it reads `lambda chain shorter than its type` and
    not the second `why`; R5 the symptom clause verbatim, today
    `compile-main: extern does not lower: partial application`; R6 the pre-change
    binary's cause names `add2` with `family arity disagrees with the global's`
    (measured on `C0`). Its mutants become: the per-site record goes unappended; the
    two `why` strings swapped; the record built `(sk-defunc why why)`; M4 unchanged
    (`lib/lowering/skip-diag.chiral`); the short-chain site admitted, so every
    dispatcher refuses and R5 reddens.
  - `capture-fields.sh` and its probe read `$clo`. The fixture's four sites are all
    of arity 1, so no partial application joins the sum and R1's four constructors
    stand.
  - `e188_slot_break.prog`'s header states it as F's value fixture, `v: 105`.
- **Size:** L. About 250 lines added and 120 removed in the pass, the design's
  estimate (`:329-337`), with steps 1 and 2 already in; about 150 lines across the
  four gates and three probes.
- **Gate:** the build rule, first agreement at `C2 == C3`, stop at `C4`. Then the
  census: 53 of 107 roots move and 43 keep their bytes, the three probes among the
  movers since their blobs hold the pass; 0 new refusals; of the 98 samples present
  at step 1, 72 compile, `e188_slot_break` newly; 71 runs match `C0`'s exit and stdout. A mover outside the
  design's 53, or a census line that differs, is stated with the root and its cause
  before promotion. Phases 25 to 28 green.

### Step 4: the gate, Phase 57
- **Target:** `tools/test/closure-dispatch.sh`, new; `tools/test/samples/e256_*.prog`,
  new; `prog/e256-closure-dispatch.prog`, new, a probe and a Phase 7 root;
  `tools/test/run-tests.sh`, one `run_phase 57` line appended after the last
  `run_phase` line present when the step runs.
- **Change:** §4's rows and mutants. `registration.sh` reads the new script and the
  new sources, and its reach census reading may move; a move is recorded with
  `--record`.
- **Size:** M, about 250 lines and twenty fixtures of five to ten lines each.
- **Gate:** the script exits 0 with every mutant at its measured pin; Phase 7's
  census reads 108 roots.

### Step 5: the per-family path goes
- **Target:** `closconv.chiral` at `shape-eq`, `shapes-eq`, `cod-key-eq`, `ieq-list`,
  `apply-ty`, `apply-body`, `build-arms`, `apply-name`, `clo-name`;
  `closconv-driver.chiral` at `build-sites`, `SitesR`, `synth-ent`, `synth-ents`,
  `synth-apply`, `synth-applies`, `apply-ptys`. Each name is grepped across `lib/`,
  `prog/` and `tools/test/` first; a name with a reader stays.
- **Change:** removal of what step 3 left unread.
- **Size:** M, about 120 lines removed.
- **Gate:** the build rule. Roots whose blob holds `closconv.chiral` move; every
  other root and sample is byte-identical to step 3's binary. Phases 25 to 28 and 57
  green.

### Step 6: the tree reads the change
- **Target:** `docs/definitions/status-ledger.md:203`; the `E256` rows at
  `docs/elements/catalog.md:687` and `docs/elements/ledger.md:509`;
  `records/lenses/problems.md` `PRB-124`; `docs/banks/erasure.md` shard E (`:82`);
  an `EN` row in `records/enforcement-arc.md` carrying step 3's census.
- **Change:** E256 joins the closure-conversion honesty row with Phase 57; E188's
  guard retires there and its call spine stays; E187's channel gains its per-site
  callers. `PRB-124` closes on Phase 57's R1. Shard E names the one sum.
- **Size:** S.

### Step 7: the slow path's cost, measured
- **Target:** `tools/bench/closure-dispatch.sh` and
  `docs/benchmarks/closure-dispatch.md`, new, listed in `docs/benchmarks/README.md`.
- **Change:** the driver follows `tools/bench/neuron-loop.sh`. Allocation is read
  from `heap-allocated` (`lib/ports/process.port:36`), the arena's bump cursor, so
  bytes per call are exact. Time is eleven runs per subject, the band and the
  minimum, with host and date. Inputs arrive at run time, every subject prints a
  checksum, and twins must print the same one. Four subjects in a loop of `N`
  calls: (a) `add2` called directly; (b) a 2-ary closure through `$applyn2`'s exact
  arm; (c) f9's route, a 1-ary partial application applied at two, through the
  default; (d) f3's route, a curried application at one through `$applyn1`, which
  builds a partial application per call. (a) and (b) run under `C0` as well, since
  both are right there; (c) and (d) have no `C0` figure, since `C0` refuses or
  answers wrong. **Reach:** a scratch compiler whose `$applyn<n>` default, `n > 1`,
  exits with a fixed status runs over the 71 sample runs and the suite's run phases,
  and the doc lists which programs reach the default. That compiler is never
  committed.
- **Size:** M.
- **Gate:** none. The record sets no bar (`docs/benchmarks/README.md:29`).

`N61`'s byte baseline is recorded after step 5, the last step that moves a byte.

## 4. Conformance gate

- **Baseline:** Phases 25 to 28 green at `10d87db5` on the saved baseline;
  `closure-dispatch.sh` absent. Under `C0` the fixtures read the `C0` column of the
  table above §1: f1 to f8 and g11 compute a wrong value with no diagnostic, and so
  does d4.
- **Expected:** Phase 57 green, every row `ok`, on one line. Phases 25 to 28 green
  with step 3's rewrites.
- **Named phase:** 57, `run_phase 57 "closure dispatch, one sum (E256)" closure-dispatch.sh`.
  Phases 47 to 56 are claimed by E244 to E255's SPECs and 57 by none.

**The rows.** Each fixture imports `prelude/prelude` and returns its value as the
exit status. f1 to f10 and d4 are the design's (`docs/arcs/parts/enforcement-N63.md`
§2, the routes table, over the shared defs it states first). The block shows the
others' own defs; each also holds the shared defs it names, and a def shown here
replaces the shared one of its name. The complete sources are in the audit's
`fx/` and this run's
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e256-spec/fx/`,
and the run copies them in verbatim.

```
; e256_effect (g11), stdout s y s, exit 45
(import "ports/stdio")
(def say  (=> I64 I64) (lam (x) (let ((_ (put "s\n"))) (* x 10))))
(def yell (=> I64 I64) (lam (x) (let ((_ (put "y\n"))) (+ x 1))))
(def appe (=> (0 B (type 0)) (=> I64 B) I64 B) (lam (B f x) (f x)))
(def twice (=> (=> I64 I64) I64) (lam (f) (f 3)))
(def via (=> (=> I64 I64) I64) (lam (f) (appe I64 f 4)))
(def compile-main (=> I64 I64) (lam (n) (+ (twice say) (+ (via yell) (appe I64 say 1)))))

; e256_order (h5), exit 45: 5 exact, 30 curried, 2 x 5 over-applied
(def sub2 (-> I64 I64 I64) (lam (x y) (- x y)))
(def ground (-> (-> I64 I64 I64) I64) (lam (f) (f 9 4)))
(def compile-main (-> I64 I64) (lam (n)
  (+ (ground sub2) (+ (use1 (app (-> I64 I64) sub2 50)) (* 2 (ground (app (-> I64 I64) sub2)))))))

; e256_foldl (g9), exit 13; dbl doubles, foldl the prelude's
(def idf (-> I64 I64) (lam (x) x))
(def compose (-> (-> I64 I64) (-> I64 I64) I64 I64) (lam (f g x) (g (f x))))
(def at5 (-> (-> I64 I64) I64) (lam (g) (g 5)))
(def compile-main (-> I64 I64) (lam (n)
  (at5 (foldl (-> I64 I64) (-> I64 I64) compose idf (cons inc (cons dbl (cons inc nil)))))))

; e256_unreached_arm (h3), exit 3: d4's defs, and compile-main never reaches them
(def unused (-> I64 I64) (lam (n) (via use41)))
(def compile-main (-> I64 I64) (lam (n) (app I64 other 1)))

; e256_above_max (h1), refused
(def k1 (-> (0 B (type 0)) B I64 B) (lam (B b x) b))
(def compile-main (-> I64 I64) (lam (n) (ground (k1 (-> I64 I64) inc))))

; e256_erased_arg (h2), refused
(def idp (-> I64 (0 A (type 0)) A A) (lam (k A x) x))
(def usep (-> (-> (0 A (type 0)) A A) I64) (lam (f) (f I64 7)))
(def compile-main (-> I64 I64) (lam (n) (usep (idp 1))))
```

g10b and g3 are the audit's, at
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/n63-audit/fx/`.
`e256_stored_fields` holds `add2` reaching `$applyn1` once, so `$p<i>_<j>_1` exists
for it.

| row | subject | `ok` when |
|---|---|---|
| R1 | f1, `PRB-124` | exit 45 |
| R2, R3 | f2 a `List`, f7 a field | 45 each |
| R4, R5 | f3 curried, f4 curried in a `List` | 131 each |
| R6, R7 | f6 from a partial application, f8 a capturing lambda | 133 each |
| R8, R9 | f9 over-applied, f10 under-applied through a variable | 16, 33 |
| R10 | g11 | 45, and stdout is `s\ny\ns\n` |
| R11 | h5 | 45; a swapped operand anywhere gives another value |
| R12, R13, R14 | g10b, g3, g9 | 29, 60, 13 |
| R15 | h3 | 3: a closure whose arm cannot lower refuses only what uses it |
| R16 | d4 | no ELF; the cause segment names `use41` and reads `its arm applies an arrow it receives` |
| R17 | f5 | no ELF; the cause segment names `pick` and reads `lambda chain shorter than its type` |
| R18, R19 | h1, h2 | no ELF; h1's chain names `ground` with `higher-order application`, h2's names `usep` |
| R20 | the probe over `e256_stored_fields` | the partial application's one stored field is `nt-i64`, `add2`'s first domain |
| R21 | the pre-change binary, `E256_BASE_REV` the commit before step 3's | f1 126, f3 72, g11 80 with stdout `s\ns\ns\n`, d4 4, h3 3: each fixture reaches the defect, and h3 is a program `C0` runs right |

The cause segment is cut as `defunc-blame.sh` cuts it: the text after the first
`defunctionalization refused: `, empty when absent.

**The mutants.** Each is a substitution with its occurrence count asserted at 1,
the mutated file `cmp`'d against the base before it is built, and a compiler built
from the scratch `lib/` (`records/gate-audit.md` GA-18, GA-19). Each pins the whole
line.

| mutant | substitution | breaks |
|---|---|---|
| M1 | the exact arm, `r = n`, reads its supplied arguments in reverse | R11 |
| M2 | the `r > n` arm stores the new arguments and drops the old stored ones | R4 to R7, R11 |
| M3 | the `r < n` arm hands on every argument, `(cdrop r args)` to `args` | R8, R11 |
| M4 | the default applies one argument and returns | R8, R11 |
| M5 | `rw-app-disp`'s variable route back to `=i`, collect left at `<=i` | R9 |
| M6 | the admission predicate admits every site | R15, R16 |
| M7 | the per-site record is built `(sk-defunc why why)` | R16, R17 |
| M8 | a stored field spelled `(t-var 0)`, the prototype's | R20 |
| M9 | `arrow-key-eq` compares the codomains with `core-eq` beside the counts, so a variable's arrow finds no dispatcher entry | every row whose route applies a variable reads refused: R1 to R14 |
| M10 | `$applyn1` holds only the constructors with `t = 0` | R4 to R7, R11: a partial application reaching `$applyn1` finds no arm |

The "breaks" column is the prediction. The script carries the measured line, and
a mutant whose measured line differs from the prediction is stated at its pin.

- **Done when:** `tools/test/closure-dispatch.sh` prints every row `ok` and every
  mutant at its measured pin, Phases 25 to 28 are green, and step 3's census reads
  53 movers, 0 new refusals and 71 matching runs, or names each difference.

## 5. Residue and links

- **Deliberately unbuilt:**
  - d4's route, an arm reading its dispatcher arguments at the site's domains. Under
    F every arrow is one `$clo`, so the change is small. It needs a roster row on
    [[arcs/enforcement-arc]]; none is open.
  - f5's route, a def lowered at its lambda depth (design row 6). A roster row is
    owed there as well.
  - h1's route, dispatchers up to the largest applied arity. A roster row is owed;
    the dispatchers it adds move bytes, so it is measured on its own.
  - an arrow capture, `captys-ok` (design row 7).
  - the value evidence channel, `enforcement/N50` (design row 11).
- **Follow-on:** `enforcement/N25` and `E39`: the key reads no effect, so `E39`
  moves no bytes for it (`docs/arcs/parts/enforcement-N25.md:206-207`).
  `enforcement/N61` records its baseline after step 5. `records/author-calls.md:750`
  option (c) waits on `PRB-124`'s repair, which is this element.
- **Revisit:** the design's claim that F adds no refusal
  (`docs/arcs/parts/enforcement-N63.md:218-219`) is false for the prototype on h3 and
  holds under §3 step 3(f). The shape and the call stand; the sentence wants
  the measurement beside it.
- **Owed research:** one `FD` row for `OCAMLCMMH` and `GHCGENAPPLY`, and a pin of
  "Making a fast curry" for step 7's comparison.
- **Related:** [[arcs/parts/enforcement-N63]], [[arcs/enforcement-arc]],
  [[banks/erasure]], [[decisions/decision-closure-family-key]],
  [[decisions/decision-erased-word-level]], [[E185]], [[E186]], [[E187]], [[E188]],
  [[records/findings]] FD-18.
