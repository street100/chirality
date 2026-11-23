---
element: E256
slug: closure-dispatch-one-closure-sum
title: "**Closure dispatch: one closure sum for the program, a dispatcher per application arity, and arity adaptation**"
design: arcs/parts/enforcement-N63.md
status: audited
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
| h3b, h3's route with an arm that calls `sh`, a def that does not lower | 3 | 3 | refused, `$applyn1 <- sh: extern does not lower: body is not a lambda chain` |
| h3c, a lambda literal whose arm names `use41` | 3 | 3 | refused, `$applyn1: higher-order application` |
| h6, an arm whose callee fails only through the dispatcher | 4 | 4 | refused, `$applyn1: higher-order application` |
| h7, f1's route beside h3's unreached arm | 45 | 126 | refused, `$applyn1: higher-order application` |

h3 is new information. §2 carries it.

`A2` is F with admission read from the lowering, §3 step 3(f): `P2`'s diff plus
216 lines added and 59 removed across `closconv.chiral`, `closconv-driver.chiral`,
`compile-front.chiral`, `compile-back.chiral` and `compile-all.chiral`, 1,610,104 B
at its `C2 == C3` fixpoint, sha256 `c39c51a2…`. It runs h3, h3b, h3c, h6 and h7
right: 3, 3, 3, 4 and 45. On every other fixture it computes `P2`'s value or
refuses where `P2` refuses, and a refusal that went through `$applyn1` now names
the site: d4 `use41: its arm does not lower: higher-order application`, g9
`compose`, the same, f5 `pick: lambda chain shorter than its type`. Over the 107
roots and 98 samples its output is byte-identical to `P2`'s, size, sha256 and
refusal; every root that reaches the closure pass takes one round of it; compile
time over the 107 roots is the same, -0.29% on the sum of per-root minima of three
runs. Fixtures that iterate take two rounds, h3c three. Its diff and the h6 and h7
sources are under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e256-rev/`.

## 1. Deliverable

- **After this runs:** a closure's constructor names one function program-wide, in
  one sum `$clo`, and `$applyn<n>` dispatches it at application arity `n`. The
  routes of the design's §2 compute the value their source states, on the compiled
  binary: `PRB-124` (`records/lenses/problems.md:1741-1747`), a closure in a `List`,
  in a data field, curried, curried in a `List`, curried from a partial application
  or a capturing lambda, over-applied, under-applied through a variable, and the
  effect route g11. Where F cannot produce the value it refuses by name: f5 names
  `pick`, d4 names `use41`. A closure whose dispatch arm does not lower, as the lowering itself measures it,
  stays out of the sum and refuses only the programs that use it, by name: the
  closure pass re-runs on what the lowering measured (§3 step 3(f)). ⚑ *Corrected
  2026-11-06: this read "fails one of §3 step 3(f)'s checks", a predicate computed
  in `closconv` that cannot see whether a callee lowers, so h3b refused every
  program that dispatched a closure; `A2` runs h3b right (EN-65).*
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
    refused, as the design measured (`:214-222`). ⚑ *Built since by `E395`
    (2026-11-22): `u-tl` types every arm binder at the site's domain, supplied as
    well as stored, and R16 reads d4 at `exit 45`.*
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
pins, which the design also owes (`docs/arcs/parts/enforcement-N63.md:308-315`), and a pin of Marlow and Peyton Jones,
"Making a fast curry" (ICFP 2004), which measures the eval/apply slow path this
element's step 7 measures in this tree. One `research` run covers both.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `arrow-key-eq`, `lib/lowering/upper/closconv.chiral:382-386` | the key reads the arity alone | a one-line change; `key-in?`, `fam-has?`, `fam-add-site` and `ka-find` read it unchanged (`:648`, `:656`, `:665`, `:1246`) | agrees |
| `shape-eq`, `shapes-eq`, `cod-key-eq`, `ieq-list` (`closconv.chiral:341-356`, `closconv.chiral:366-380`, `closconv.chiral:388`) | removed once nothing reads them | their only reader is `arrow-key-eq`. `pi-effs` (`closconv.chiral:324-331`) has a reader outside the pass, `lib/module/sig-derive.chiral:24` | constrains: `pi-effs` stays |
| `fv-site`, `closconv.chiral:899-908` | a global value keys by its own type | `fv-own` already does (`closconv.chiral:891-897`) | agrees |
| `st-add-gsite`, `closconv.chiral:720-726` | its mismatch cannot arise once a global keys by its own type | `cwalk-app-head` keys by `ty-of` of the partial application (`closconv.chiral:874-886`), and `ty-of` peels without substituting (`closconv.chiral:536-548`, `peel-n-pi` `closconv.chiral:524-533`), so `ar == k + d` holds at both callers. The `no declared type` arm is unreachable too: `arity` and `ty-of` read the same `sv-type` (`closconv.chiral:491-495`, `closconv.chiral:540`) | agrees, and both arms retire. Five gate mutants aim at it (§3 step 3) |
| the variable route, `cwalk-app-head` `closconv.chiral:869-871` and `rw-app-disp` `closconv.chiral:1352-1358` | `=i` becomes `<=i`, dispatching to `$applyn<n>` by the supplied count | both read the same comparison; `rw-app-disp` looks the dispatcher up by the arity key | agrees. The over-applied arm (`closconv.chiral:871`, `false`) cannot type-check, since `peel-pi-doms` counts every domain; it stays as it is |
| `st-pois-defunc`, `closconv.chiral:692-698`, as the channel for a site left out of the sum | the refusal names the global through E187's channel | `st-pois-defunc` poisons the family. Under an arity key a family is every closure of that arity, so `keep-fams` (`closconv-driver.chiral:97-106`) would drop them all for one shallow global | **constrains:** a per-site cause record beside it, appended to `dsk` with `pois` untouched |
| one `$clo` for the program (`synth-ent`, `closconv-driver.chiral:183-191`) | a site with no arm that lowers stays out, for the one cause of design row 6 | `$applyn1` holds every constructor, so one arm that fails to lower refuses every program that dispatches a closure. h3 measures it: `C0` exits 3, `P2` refuses through `$applyn1`, and the failing arm belongs to a def `compile-main` never reaches. The design's claim that F adds no refusal (`:218-219`) held on the 107 roots and fails on h3. A predicate computed in `closconv` cannot close it: h3b's arm passes every check the pass can make and calls `sh`, whose body the back half refuses (`lib/lowering/upper/lower.chiral:417`) | **constrains:** admission is read from the lowering, §3 step 3(f), with a cause per refused site |
| the seam between the pass and the lowering: `compile-front` (`lib/lowering/compile-front.chiral:487-494`), `lower-defs` and `back-program` (`lib/lowering/compile-back.chiral:249-267`, `lib/lowering/compile-back.chiral:327-331`), `compile-all` (`lib/lowering/compile-all.chiral:18-44`) | none; the design names no reading back | the front and back are separate images that meet only in `compile-all`, which co-loads both (`lib/lowering/compile-back.chiral:11-12`). The back's unit is a def: `lower-defs` records a def `compile-fn` refuses, and `prune-fix` (`lib/lowering/compile-back.chiral:211-216`) drops a caller of a missing name and records its first missing callee, so a dispatcher with one bad arm fails whole and its record does not say which arm. `compile-front` has three readers outside the compiler, `prog/e185-apply-word.prog:117`, `prog/e188-apply-spine.prog:59`, `prog/optimizer-census.prog:207` | **constrains:** the front splits at `closconv-sig` and `compile-all` drives the rounds; the back keeps its pre-prune pool and lowers each arm of a dispatcher that did not survive as a one-arm def of its own. `compile-front` stays as it is, round one, for its three readers, whose fixtures' dispatchers lower |
| `reg-lam`, `closconv.chiral:774-789` | a lambda literal joins the sum | it registers only a first-order inner body (`fob`, `closconv.chiral:779`). That is the admission rule for cs-lam sites already, and a refused lambda is named by its owner in the skip chain (`lambda stays upper`) | agrees; cs-lam sites get no cause record, since `Csite`'s `cs-lam` carries no owner name |
| `Csite`, `closconv.chiral:613-615` | `cs-lam` gains its arrow's domains | the readers are `csite-key-eq` `closconv.chiral:630-635`, `site-m` `closconv.chiral:1193-1194`, `arm-body` `closconv.chiral:1145-1146`, `reg-lam` `closconv.chiral:785-789`, and `site-fields` and `site-ckey`, `closconv-driver.chiral:147-150` | constrains: six match sites. And the cs-lam key, `csite-key-eq` and `ckey-lam` (`closconv.chiral:1224-1236`), compares the inner body and captures only. One sum then merges two literals with one body and different domain types, and a stored field takes whichever site registered first. The domains join both keys |
| stored field types for a cs-g site | the site's own telescope | `g-param-specs` (`closconv.chiral:507-510`) reads g's declared telescope; positions `k` to `k + t - 1` are the stored arguments | agrees |
| `arm-rw-ctx`, `closconv.chiral:1092-1093` | stored arrows at their own types reach the `foldl` case (`docs/arcs/parts/enforcement-N63.md:220-222`) | the arm's rewrite context types the capture binders only, so a stored arrow argument is unknown in the arm and its application stays higher-order. That is g9's refusal under `P2` | constrains: the arm's case binders are typed, captures as today and stored arguments at the site's domains. Dispatcher arguments stay unknown, so d4 stays refused (§1). ⚑ *`E395` (2026-11-22) types them at the site's domains too; R16 reads d4 at `exit 45`* |
| the stated channel, `CCOut` `closconv-driver.chiral:145`, `SynA` `:136-137` | the return is stated beside the domains (`docs/arcs/parts/enforcement-N63.md:280`) | the channel carries parameter types only, `(Pair Str (List NTalTy))`. `peel-def` (`lib/lowering/compile-front.chiral:249-262`) reads `ret` from `ty-cod` and converts it before it consults `sp-get`, so a stated return has to be read first. `peel-why` (`:330-341`) has the same order | **constrains:** a third file, `compile-front.chiral`, which the design's size line (`:329-337`) does not name. The channel entry gains a `(Maybe NTalTy)` return |
| the dispatcher's `Core` type, `apply-ty` `closconv.chiral:1183-1185` | the prototype's `(c-var 0)` is replaced | `(c-var 0)` lowers through `term->ntalty`'s type-variable arm to `nt-word` (`compile-front.chiral:98`), so a stated return of `nt-word` is unfalsifiable over it: drop the statement and the dispatcher reads the same. `(t-type 0)` lowers to nothing (`compile-front.chiral:100`), and the loader already stores it as a placeholder no reader reads (`lib/module/loader.chiral:412`, `:424`) | constrains: every word position of the dispatcher's `Core` type is spelled `(c-type 0)`, and the statement is then the only source of its lowering types |
| `keep-fams`, `closconv-driver.chiral:97-106` | dispatchers `1..M` for `M` the largest family arity (`docs/arcs/parts/enforcement-N63.md:229`) | memberless families are dropped first, so `M` is the largest kept arity; a variable applied above it finds no entry and stays higher-order. h1 measures the refusal | agrees |
| `case-sty`, `lib/lowering/upper/lower.chiral:183-191` | a word scrutinee takes its data from its first arm | every dispatcher result is now the word | agrees; the 71 sample runs match `C0` (`docs/arcs/parts/enforcement-N63.md:253-261`) |
| the gates keyed on the per-family names | `apply-word.sh` R4, `defunc-blame.sh`, `apply-spine.sh` (`docs/arcs/parts/enforcement-N63.md:285`) | `apply-word.sh` R1 to R5 read `$apply0` and `$clo0` (`tools/test/apply-word.sh:227-231`), and all five of its mutants aim at code this element rewrites (`tools/test/apply-word.sh:298-328`). `apply-spine.sh` R4 reads `$apply0` (`tools/test/apply-spine.sh:251`), and its R5 reads the slot-break refusal (`tools/test/apply-spine.sh:107`, `tools/test/apply-spine.sh:208-215`). `capture-fields.sh`, a fourth gate, reads `$clo0` (`tools/test/capture-fields.sh:152-155`). Three probes are Phase 7 roots naming them: `prog/e185-apply-word.prog:75`, `prog/e185-apply-word.prog:121`, `prog/e188-apply-spine.prog:64`, `prog/e186-capture-fields.prog:288-292` | constrains: four gates and three probes in step 3's commit |
| the gate's form, `records/author-calls.md:546`, `prog/gate-registration.chiral:850-852`, `:1285` | a gate script, `tools/test/closure-dispatch.sh` | ruled 2026-10-03: every new gate is chirality, its judgment native on the judge floor. The registration witness refuses a `tools/test/*.sh` outside its seed that holds no `judge_build` call, even with a reasoned residue entry (M16, `:1285`). `E255` is the precedent for the split, `tools/test/zero-contract.sh` the front end and `prog/gate-zero-contract.chiral` the judge (`tools/test/zero-contract.sh:1-25`, `:122-124`), and `E39`'s Phase 58 follows it. A gj-run child inherits the judge's stdin already read to EOF, so a judge reads a compile's refusal by running the compiler under `/bin/sh`, `E242`'s form (`prog/gate-linear-record.chiral:19-21`, `:80`) | constrains: Phase 57's verdicts are rows of `prog/gate-closure-dispatch.chiral`, built through `tools/test/judge.sh`'s `judge_build`; `tools/test/closure-dispatch.sh` builds the compilers and blobs and hands the judge its lines |
| comments naming `$apply0` | none | `lib/prelude/prelude.chiral:90`, `:138`; `lib/lowering/compile-emit.chiral:281-282`; the E185 note at `apply-ty` (`closconv.chiral:1166-1182`) and the E188 note at `st-add-gsite` (`closconv.chiral:697-719`) | constrains: comment edits, which owe the build rule |

**Constraints carried into §3.**

1. Names. The sum is `$clo`; dispatchers are `$applyn<n>`, the prototype's spelling;
   a site's own constructor stays `$k<i>_<j>` and a partial application holding `t`
   stored arguments is `$p<i>_<j>_<t>`. A stale reader of `$apply0` or `$clo0` then
   reads `absent`. A per-family name reused under a per-arity meaning would read a
   different object under the old name.
2. Every `ApplyEnt` carries `$clo` and the whole constructor map, so `gcon-try`'s
   slot-first lookup (`closconv.chiral:1386-1400`) and `lam-con` (`closconv.chiral:1299-1316`) find the right
   constructor whatever arity the slot names.
3. A site is admitted to the sum when its arm lowers, and the lowering is the
   judge: the back half lowers each arm of a dispatcher that did not survive on its
   own, and the closure pass re-runs without the arms that failed. Refusing a site
   can leave another arm naming that global as a value, which fails in the next
   round, cs-lam arms among them. The excluded set only grows and its candidates are
   fixed by `collect`, which does not read it, so the rounds stop within the arm
   count (§3 step 3(f)). ⚑ *Corrected 2026-11-06: this read "the predicate is
   computed at synthesis"; a predicate there reads two causes and cannot read an
   arm calling a def that does not lower, h3b (EN-65).*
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
root's blob is cut once from the tree at `10d87db5`, as the design's census cut it,
and that same blob is compiled under the binary before and after, so a root moves
only when emission moves. The record is its
size, its sha256 and a refusal's first 300 characters. Every sample that compiled
under both is run with stdin empty, and its exit status and stdout are compared.

### Step 1: the stated channel carries a return, and the seam splits
- **Target:** `lib/lowering/upper/closconv-driver.chiral` at `SynA` (`:136-137`),
  `CCOut` (`:145`) and `synth-apply` (`:204-212`); `lib/lowering/compile-front.chiral`
  at `sp-get` (`:239-243`), `peel-def` (`:249-262`), `peel-why` (`:330-341`),
  `peel-globals` (`:344-355`), `bridge-sig` (`:465-485`) and `compile-front`
  (`:487-494`); `lib/lowering/compile-back.chiral` at `lower-defs` (`:249-267`);
  `lib/lowering/compile-all.chiral` at `compile-all` (`:18-44`).
- **Change:** a stated entry becomes a name, its parameter types and a
  `(Maybe NTalTy)` return. `peel-def` consults the statement first; a stated
  `(some r)` is the return and `ty-cod` goes unread, and `(none)` keeps today's
  read. `synth-apply` states `(none)`, so every dispatcher peels as today. Re-needle
  `apply-word.sh` M1, M4 and M5 (`:298`, `:313`, `:318`) onto the new text, with
  their pins unchanged. The seam: `compile-front` splits into `front-load`, the
  load, `tot-gate` and `specialize-singletons`, and `front-round`, the closure pass
  and `bridge-sig`, and `compile-front` becomes the one composed with the other.
  `lower-defs` splits into `lower-pool`, its loop up to and including
  `filter-erasable`, and the prune, so a caller can keep the pool. `compile-all`
  calls `front-load` once and then `front-round` and the back. Nothing re-runs yet.
- **Size:** S, about 55 lines.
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
  (the comment at `:244-247`, which names `cod-key-eq`, and step 1's `front-round`),
  `compile-back.chiral` and `compile-all.chiral` (step 1's seam); the comments in
  `lib/prelude/prelude.chiral:90`, `:138` and `lib/lowering/compile-emit.chiral:281-282`;
  `tools/test/apply-word.sh`, `apply-spine.sh`, `defunc-blame.sh`,
  `capture-fields.sh`; `prog/e185-apply-word.prog`, `prog/e188-apply-spine.prog`,
  `prog/e186-capture-fields.prog`; `tools/test/samples/e188_slot_break.prog`'s
  header and `tools/test/samples/e256_short_chain.prog`, new.
- **Change, in the pass:**
  - (a) `arrow-key-eq` compares domain counts.
  - (b) `fv-site`'s global arm calls `fv-own`, so a global keys by its own type.
  - (c) `st-add-gsite` becomes `st-add-site` at both callers; its two arms and the
    E188 note at `closconv.chiral:697-719` go.
  - (d) the variable route: `<=i` at `closconv.chiral:869` and `closconv.chiral:1355`, and `rw-app-disp` dispatches
    to the `$applyn<n>` entry for the supplied count `n`.
  - (e) synthesis: one `$clo` `DataDecl` holding, per admitted site of arity `m`,
    its own constructor and one partial application for each `t` in `1..m-1`. A
    partial application's fields are the site's kept capture fields, then `t`
    stored arguments typed at the site's domains `0..t-1`: `g-param-specs` from `k`
    for a cs-g site, step 2's `doms` for a cs-lam site. A type variable there lowers
    as the word (`compile-front.chiral:98`). `field-erased?` (`closconv.chiral:765`) applies to
    captures only; a stored domain is an argument the site was applied to. h2
    shows a closure applied to an erased argument refused before this pass, so no
    measured route stores an erased domain, and R19 holds that.
  - (f) admission, read from the lowering. One cause is structural and stays in
    synthesis: a cs-g site whose body `peel-lams` of its arity does not take (design
    row 6) has no arm to build, stays out, and appends
    `(mk-skrec g (sk-defunc g "lambda chain shorter than its type"))` to `dsk`.
    Every other admission is the back half's measurement, in rounds.
    `closconv-sig-x` takes an exclusion list of `(ctor, n, why)`, nil in round one,
    and `closconv-sig` is it at nil. An entry at `n = 1` names one of a site's
    `$applyn1` constructors and takes the site out of the sum: its constructors, its
    arms and its map entry, so a global naming it stays a value and a literal stays
    upper. An entry at `n > 1` names a site's exact arm and takes that arm alone out
    of `$applyn<n>`; the default carries the constructor through `$applyn1` to the
    same value. That is `compose`'s case in R27, whose `$applyn1` arm lowers with
    (g)'s typed binders while its exact arm in `$applyn3` reads every argument
    unknown. R14 does not reach it: g9 applies a variable at one and two arguments
    only, the defaults call `$applyn1` alone (`u-onebyone`), so `$applyn3` is
    unreached, the prune drops it and the program emits in round one. R27 adds
    `ap3f`, which applies `compose` at three. Both are predictions: `A2` lacks (g),
    so g9 and R27's fixture refuse there, naming `compose`, with `$k1_0@3` and
    `$p1_0_2@1` both named in round one.
    ⚑ *`E395` (2026-11-22) deleted the entry at `n > 1`: the exact arm and the
    `$applyn1` arm at `t = m-1` now rewrite one term under the site's domains, so no
    entry takes the exact arm out alone. `u-in?` reads no exclusion, `ex-find` serves
    `ex-site` at `n = 1` only, and R27 and M13 retired.*
    Constructor names are stable across rounds, since `collect` does not read the
    list. `back-program-x` is `back-program` that also answers the failing arms:
    when no `$applyn<n>` carries a skip record it answers nil after one scan of the
    skip list. Otherwise each arm of such a dispatcher becomes a probe def under the
    dispatcher's own parameters, its body a one-arm case and no default, lowered
    through `compile-fn`, `fold` and `filter-erasable` as any def is, then pruned
    with the step 1 pool less the dispatchers' own functions, every `$applyn<n>`
    name taken as present. A probe `compile-fn` refuses states `its arm does not
    lower: ` and the lowering's reason; one the prune drops states `its arm calls `
    and the whole chain below it: `blame-chain` (`lib/lowering/skip-diag.chiral:98-114`)
    walked from the probe's first missing callee over the round's skip records and
    the probe's own prune records, less every `defunc`-tagged record, joined by
    `join-arrows` (`:117-125`) as `format-blame` joins a skip chain, the leaf's
    reason included. The `defunc` records are left out because a `sk-defunc`
    record's `skwhy-name` is its own global (`:25-26`), so `blame-chain`'s callee
    arm (`:113-114`) would walk it to itself until the fuel ran out, and
    `find-skip` (`:81`) answers the first record of a name. The round's records
    carry them: synthesis's records seed `lower-pool`'s list
    (`lib/lowering/compile-back.chiral:253`, `:331-338`), ahead of the prune's.
    Taking the
    dispatcher names as present is what makes the reading exact: an arm is blamed
    for what it does, or for a callee that fails with every dispatcher present. An
    arm calling `mid`, which calls `sh`, reads `its arm calls mid <- sh: extern does
    not lower: body is not a lambda chain`, the chain `C0` prints below `$apply1`
    for the same program (R28). A dispatcher another arm broke blames nothing (h6,
    R25). `compile-all` re-runs the closure pass
    while the round's program does not emit and the probe names an arm not yet
    excluded; when the program emits, or nothing new is named, that round's result
    stands, refusal and all. Each round adds an arm, so the rounds stop within the
    arm count; `A2` takes one round on every root and at most three on the fixtures.
    When the rounds run out, the admitted arms are the greatest set that lower
    together, on one property, measured on `A2` by a three-round cascade through a
    callee, which runs right, and a sum every site leaves, which refuses naming the
    site and its callee:
    taking an arm out never makes another def lower, because a global left without
    a constructor and a literal left upper only refuse more. Synthesis appends
    `(mk-skrec g (sk-defunc g why))` once per global for each cs-g site out at
    `n = 1`, with `pois` untouched. A cs-lam site out appends no record, since
    `Csite`'s `cs-lam` carries no owner name, and its owner refuses by `lambda stays
    upper` (R22). The probe defs live only in the probe and never reach emission.
    ⚑ *Corrected 2026-11-06: the cause named the first missing callee alone,
    `its arm calls mid, which does not lower`, which `A2` prints on R28's fixture;
    the chain says strictly more, the SPEC re-audit's finding 3 (EN-67).*
  - (g) the arm, per constructor `(s, t)` with `r = m - t` remaining, at dispatcher
    `n`: `r = n` runs the body with stored and supplied arguments substituted; `r > n`
    builds `(s, t + n)`. `r < n` does not arise under (h): `$applyn1` has `n = 1 <= r`
    and `$applyn<n>`, `n > 1`, holds only `r = n`, so an over-application reaches
    the default and the generator emits no `r < n` arm. The arm's case binders are typed in its rewrite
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
  - (j) `closconv-sig-x` joins collect's `dsk` and synthesis's causes in `CCOut`.
- **Change, in the gates.** Every pin below is a prediction. A pin is evidence only
  after its mutant runs, and the run records the measured line.
  - `apply-word.sh`: the probe reads `$applyn1` and `(nt-data "$clo" nil)`. R4
    becomes "the return is the stated `nt-word`". M1 to M5 are re-needled onto the
    driver's statement and `peel-def`'s stated branch; M4 becomes "the statement
    returns `nt-i64`", pinned `ok ok ok bad ok ok`. A further mutant drops the stated
    return to `(none)`, which leaves `(c-type 0)` to the peel: pinned
    `bad absent absent absent absent bad`. R6 compares the fixture's image with
    `E185_BASE_REV`'s, and this step moves that image, so R6's default has to name
    the commit holding this step's binary. A commit cannot name its own hash, so
    the move is a one-line commit straight after this one, with the note appended
    after the file's last line (`tools/test/apply-word.sh:336-344` is cited by
    number), as `fe9b6984` moved it to `e8607b9a`. This step's own Phase 25 run sets
    `E185_BASE_CC` to the promoted binary and says so.
  - `apply-spine.sh`: R4 reads `$applyn3`, which `e188-use` calls. R5 becomes "the
    slot-break fixture prints `v: 105`". M2 and M3 aimed at the retired guard
    (`tools/test/apply-spine.sh:314-328`); M2 becomes "`fv-site` keys by the callee slot again", which
    reddens R5, and M3 is struck with a line saying why. M1, M4 and M5 keep their
    needles in `arm-body`.
  - `defunc-blame.sh`: the subject moves from `e188_slot_break.prog` to
    `e256_short_chain.prog`, f5's source. R1 refused; R2 a cause clause; R3 the
    cause segment names `pick`; R4 it reads `lambda chain shorter than its type` and
    not `its arm`; R5 the symptom clause verbatim, today
    `compile-main: extern does not lower: partial application`; R6 the pre-change
    binary's cause names `add2` with `family arity disagrees with the global's`
    (measured on `C0`), so `E187_BASE_REV`'s default (`tools/test/defunc-blame.sh:152`,
    today `21e1b28`, a binary that states no cause) moves to the commit before this
    step's. Its mutants become: the per-site record goes unappended; the
    short-chain `why` spelled `its arm does not lower: `; the record built `(sk-defunc why why)`; M4 unchanged
    (`lib/lowering/skip-diag.chiral`); the short-chain site admitted, so every
    dispatcher refuses and R5 reddens. No row or mutant here reads an arm's
    cause: the subject's is synthesis's, so (f)'s chain moves none of them, and
    R4's "not `its arm`" holds for both arm causes. Phase 57's R28 and M14 pin the
    chain.
  - `capture-fields.sh` and its probe read `$clo`. The fixture's four sites are all
    of arity 1, so no partial application joins the sum and R1's four constructors
    stand.
  - `e188_slot_break.prog`'s header states it as F's value fixture, `v: 105`.
- **Size:** L. About 250 lines added and 120 removed in the pass, the design's
  estimate (`docs/arcs/parts/enforcement-N63.md:329-337`), with steps 1 and 2 already in, and (f)'s rounds and probe,
  inside `A2`'s 216 lines added and 59 removed over `P2`, step 1's split among them; about 150 lines across the four gates and three probes.
- **Gate:** the build rule, first agreement at `C2 == C3`, stop at `C4`. Then the
  census: 53 of 107 roots move and 43 keep their bytes, the three probes among the
  43, since their blobs are the ones cut at `10d87db5` and their rewritten sources
  are read by their own gates; 0 new refusals; every root that reaches
  the closure pass takes one round, read from a scratch build that traces each round; of the 98 samples present
  at step 1, 72 compile, `e188_slot_break` newly; 71 runs match `C0`'s exit and stdout. A mover outside the
  design's 53, or a census line that differs, is stated with the root and its cause
  before promotion. Phases 25 to 28 green, Phase 25 with `E185_BASE_CC` as above.
- **Why one commit.** The pass, the promoted binary and the four gates change
  together: Phases 25 to 28 read the per-family names and the retired guard, so a
  promotion without the rewrites reddens them, and rewrites without the
  promotion read a binary that still emits `$apply0`. Steps 1 and 2 take out every
  part that moves no byte. (f)'s probe reads the `$applyn<n>` names this step
  introduces, so it rides here too. Only R6's revision, above, cannot ride in it.

### Step 4: the gate, Phase 57, judged natively
- **Target:** `prog/gate-closure-dispatch.chiral`, new, the judge, on
  `lib/evidence/gate-judge.chiral` after `prog/gate-linear-record.chiral`, its
  entry `gate-closure-dispatch-main` (`records/author-calls.md:698`);
  `tools/test/closure-dispatch.sh`, new, its front end;
  `tools/test/samples/e256_*.prog`, new; `prog/e256-closure-dispatch.prog`, new, a
  probe and a Phase 7 root; `tools/test/run-tests.sh`, one `run_phase 57` line
  appended after the last `run_phase` line present when the step runs.
- **Change:** §4's rows and mutants, every verdict a row of the judge (§2, the
  gate's form). The front end judges nothing: it resolves the blobs, builds the
  mutant compilers and the base revision's binary, and hands the judge their paths
  as lines, `tools/test/linear-record.sh`'s shape. `registration.sh` reads the new
  front end and judge: the front end holds a `judge_build` call, so the census
  counts it no site, and the judge is reached by G7's rule
  (`prog/gate-registration.chiral:842-848`). Two of the witness's rules bind the
  front end's text: the probe's basename, `e256-closure-dispatch.prog`, stands on a
  non-comment line, since a top-level `prog/*.prog` no run-set line names is an
  unlisted census site (`:845`, `:898-908`); and the judge's basename stands on its
  `judge_build` line or the assignment it reads, G8's (`:35-38`). A move of its reach census reading is
  recorded with `--record`.
- **Size:** L, about 500 lines of gate, the judge about 350 and the front end about
  150, beside `gate-linear-record`'s 253 and `linear-record.sh`'s 116 for
  seventeen rows and four mutants; 26 new fixtures of five to ten lines each, beside f5's,
  being step 3's `e256_short_chain.prog`.
- **Gate:** the front end exits 0, its last command the judge, with every row `ok`
  and every mutant at its measured red set; the registration witness green; Phase 7
  compiles one root more than before the step, the new probe.
- ⚑ *Corrected 2026-11-06: this step planned Phase 57 as a shell gate,
  `tools/test/closure-dispatch.sh` alone, about 250 lines. The ruling at
  `records/author-calls.md:546` refuses a new shell gate and the registration
  witness's M16 reads it red (EN-67).*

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
  exits with a fixed status and writes a marker line to stderr runs over the 71
  sample runs and the suite's run phases, and the doc lists which programs reach
  the default; the marker, not the status alone, is the reading, since a program
  may exit with that status itself. A second scratch compiler marks `$applyn1`'s
  `r > n` arm the same way, since that arm is the other allocation on the slow
  path, and the doc lists its reach beside the first. That compiler is never
  committed.
- **Size:** M.
- **Gate:** none. The record sets no bar (`docs/benchmarks/README.md:29`).
- **Form.** The driver stays shell, after `tools/bench/neuron-loop.sh`. The ruling
  at `records/author-calls.md:546` rules gates, and this driver judges nothing: it
  sets no bar, no phase runs it, and the registration witness's census reaches
  `tools/test/*.sh` and top-level `prog/*.prog` only
  (`prog/gate-registration.chiral:844-846`). Its twin checksums are a check on the
  measurement and refuse no change. Condition 5's wider measurement counts the bench
  harness among the lines outside the language (`docs/goals/enforcement.md:89`), and
  whether a bench driver ports is unruled.

`N61`'s byte baseline is recorded after step 5, the last step that moves a byte.

## 4. Conformance gate

- **Baseline:** Phases 25 to 28 green at `10d87db5` on the saved baseline;
  `tools/test/closure-dispatch.sh` and `prog/gate-closure-dispatch.chiral` absent. Under `C0` the fixtures read the `C0` column of the
  table above §1: f1 to f8 and g11 compute a wrong value with no diagnostic, and so
  does d4.
- **Expected:** Phase 57 green, every row `ok`, on one line. Phases 25 to 28 green
  with step 3's rewrites, and the registration witness green.
- **Named phase:** 57, `run_phase 57 "closure dispatch, one sum (E256)" closure-dispatch.sh`.
  Phases 47 to 56 are claimed by ten of E244 to E255's SPECs, one each (E246 has no
  SPEC and E249 amends phase 38), and 57 by nothing in `tools/test/run-tests.sh`,
  `docs/`, `records/` or `.planning/`.
- **Form:** every verdict below is a row of `prog/gate-closure-dispatch.chiral`,
  built by `judge_build` with the promoted binary and run as the front end's last
  command (§2, `records/author-calls.md:546`). Its inputs arrive on stdin as lines:
  `cc`, the compiler under test; `base`, `E256_BASE_REV`'s binary, which the front
  end reads with `git show` as `defunc-blame.sh` does (`E256_BASE_CC` overrides it,
  and an empty path reads R21 red, never skipped); `fx <row> <blob>`, each fixture
  resolved once under `lib:prog`, one blob set serving every compiler since the
  fixtures import only `prelude/prelude`, `prelude/list` (g9's `foldl` and
  g10b's `map-list`, `lib/prelude/list.chiral:50`, `:37`) and `ports/stdio`, and no mutant edits
  a module under `prelude/` or `ports/`; `tmp <dir>`, where each compile's ELF is
  written, since the judge opens no directory of its own; `probe <label> <blob>`,
  the probe resolved over each `lib/` it is judged under and compiled with `cc`; and `mut <label> <compiler>
  <base-src> <mut-src>`, one per mutant. The judge holds the fourteen labels and
  fails any handed in other than once, `E242`'s M0
  (`prog/gate-linear-record.chiral:248-249`), so a dropped `mut` line reads red. The judge compiles each fixture under each
  compiler as a child, `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"' <cc> <blob>
  <out>`, so the exit and stderr it reads are the compiler's, `E242`'s form with an
  output path (`prog/gate-linear-record.chiral:19-21`, `:80`); then it runs a
  non-empty ELF through `gj-run` and reads its exit and stdout. Every deadline is
  the judge's.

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

; e256_lam_names_refused (h3c), exit 3: d4's defs but its compile-main, plus ground
(def unused (-> I64 I64) (lam (n) (ground (the (-> I64 I64 I64) (lam (x y) (+ x (via use41)))))))
(def compile-main (-> I64 I64) (lam (n) (app I64 other 1)))

; e256_callee_fails (h3b), exit 3: other, app, add2, and ground as h3c's
(def sh (-> I64 I64 I64) add2)
(def hh (-> I64 I64 I64) (lam (x y) (+ x (sh y 1))))
(def unused (-> I64 I64) (lam (n) (ground hh)))
(def compile-main (-> I64 I64) (lam (n) (app I64 other 1)))

; e256_through_disp (h6), exit 4: h3's defs but its compile-main
(def hk (-> I64 I64) (lam (x) (+ x (app I64 other 1))))
(def compile-main (-> I64 I64) (lam (n) (app I64 hk 1)))

; e256_exact_out, exit 25: g9's defs, and compose applied at three
(def ap3f (-> (-> (-> I64 I64) (-> I64 I64) I64 I64) I64) (lam (h) (h inc dbl 5)))
(def compile-main (-> I64 I64) (lam (n)
  (+ (at5 (foldl (-> I64 I64) (-> I64 I64) compose idf (cons inc (cons dbl (cons inc nil))))) (ap3f compose))))

; e256_shared (h7), exit 45: h3's defs but its compile-main
(def via-var (-> (-> I64 I64) I64) (lam (f) (app I64 f 41)))
(def compile-main (-> I64 I64) (lam (n) (+ (via-var inc) (app I64 other 1))))

; e256_chain_blame, refused: h3b's route two calls down, and compile-main uses hh
(def ground (-> (-> I64 I64 I64) I64) (lam (f) (f 2 3)))
(def sh (-> I64 I64 I64) add2)
(def mid (-> I64 I64 I64) (lam (a b) (sh a b)))
(def hh (-> I64 I64 I64) (lam (x y) (+ x (mid y 1))))
(def unused (-> I64 I64) (lam (n) (ground hh)))
(def compile-main (-> I64 I64) (lam (n) (+ (ground hh) (app I64 other 1))))
```

g10b, g3 and g12 are the audit's, at
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/n63-audit/fx/`.
h3c's complete source is the SPEC audit's, at
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e256-audit/fx/h3c_lam.chiral`;
it exits 3 under `C0`. h3b is the SPEC audit's `h3b_callee.chiral` in the same
directory. h6 and h7 are this SPEC's revisit's, at
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e256-rev/fx/h6_through.chiral` and `h7_shared.chiral`.
`e256_chain_blame` is the re-audit's `t5b_used.chiral`, at
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e256-rev2/fx/`;
it also holds `other`, `add2` and `app` as h3b does.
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
| R15 | h3 | 3: a closure whose arm does not lower refuses only what uses it |
| R16 | d4 | no ELF; the cause segment names `use41` and reads `its arm does not lower: higher-order application` |
| R17 | f5 | no ELF; the cause segment names `pick` and reads `lambda chain shorter than its type` |
| R18, R19 | h1, h2 | no ELF; h1's chain names `ground` with `higher-order application`, h2's names `usep` |
| R20 | the probe over `e256_stored_fields` | the partial application's one stored field is `nt-i64`, `add2`'s first domain |
| R21 | the pre-change binary, `E256_BASE_REV` the commit before step 3's | f1 126, f3 72, g11 80 with stdout `s\ns\ns\n`, d4 4, h7 126, h3 3, h3b 3, h3c 3, h6 4: each fixture reaches the defect, and h3, h3b, h3c and h6 are programs `C0` runs right |
| R22 | h3c | 3: a lambda literal whose arm names a refused global stays upper with its owner, and `$applyn1` lowers |
| R23 | g12, `add3` applied one argument at a time and short through `$applyn2`'s default | 46 |
| R24 | h3b | 3: an arm calling a def that does not lower stays out, and `$applyn1` lowers |
| R25 | h6 | 4: an arm whose callee fails only through the dispatcher stays in |
| R26 | h7 | 45: a closure dispatched beside an arm that does not lower keeps its arm |
| R27 | `e256_exact_out` | 25: an exact arm out of `$applyn3` leaves its site in the sum, and the default reaches `$applyn1` for `compose inc dbl 5`, 12 |
| R28 | `e256_chain_blame` | no ELF; the cause segment reads `hh: its arm calls mid <- sh: extern does not lower: body is not a lambda chain`, the whole chain below the arm. The row is a prediction; measured 2026-11-06, `A2` prints `hh: its arm calls mid, which does not lower`, and `C0` the chain `compile-main <- ground <- $apply1 <- mid <- sh: extern does not lower: body is not a lambda chain` |

The cause segment is cut as `defunc-blame.sh` cuts it: the text after the first
`defunctionalization refused: `, empty when absent.

**The mutants.** Each is a substitution in a scratch `lib/`, made by the front end
with an edit refused unless its needle occurs once and the file changed
(`tools/test/linear-record.sh:49-57`, `:85-106`), and a compiler built from
`prog/compiler.prog` over that `lib/` (`records/gate-audit.md` GA-18, GA-19). A
refused edit hands in the base source as the mutant's own, and the judge asserts the
two sources differ before it reads the mutant, so a refused edit reads red. The
judge runs every row under the mutant compiler, the probe resolved over the
mutant's `lib/`, and pins each mutant to its whole red set. A mutant whose red set
is empty fails the phase.

| mutant | substitution | breaks |
|---|---|---|
| M1 | the exact arm, `r = n`, reads its supplied arguments in reverse | R11 |
| M2 | the `r > n` arm stores the new arguments and drops the old stored ones | R14, R23, R27: only a constructor with `t > 0` and `r > 1` reaches it, and the curried rows build from `t = 0` |
| M3 | the `n > 1` default applies its arguments last first | R11, R23, R27; R8's `add2` commutes |
| M4 | the default applies one argument and returns | R8, R11, R23, R27 |
| M5 | `rw-app-disp`'s variable route back to `=i`, collect left at `<=i` | R9 |
| M6 | `compile-all` never re-runs the closure pass, the exclusion count compared as equal | R15, R16, R22, R24, R25, R26, measured on `A2`, and R27 and R28, predicted: each refuses through a dispatcher, R28's through `$applyn2` as `P2` refuses it, and the cause segments of d4 and R28's fixture are empty. R17 holds, since f5's cause is synthesis's |
| M7 | the per-site record is built `(sk-defunc why why)` | R16, R17, measured on `A2`, and R28, predicted: `hh`'s record is a per-site record and renders `skwhy-name`, then `skwhy-detail` (`lib/lowering/skip-diag.chiral:49-52`), so its segment reads the cause twice |
| M8 | a stored field spelled `(t-var 0)`, the prototype's | R20 |
| M9 | `arrow-key-eq` compares the codomains with `core-eq` beside the counts | every row that makes a closure reads refused, R1 to R15, R22 to R27: `gcon-try`'s and `lam-con`'s `ka-find` meet a dispatcher key whose codomain is not the value's |
| M10 | `$applyn1` holds only the constructors with `t = 0` | R4 to R7, R11, R14, R27: a partial application reaching `$applyn1` finds no arm |
| M11 | the probe's prune takes no `$applyn<n>` name as present | R25, the one row of the fourteen run on `A2` that moves: `hk` is blamed for calling `app` |
| M12 | a probe that lowers is blamed as well | R15, R22, R24, R25, R26, measured on `A2`: `other`, `inc` and `hk` are blamed with the arm that fails |
| M13 | an entry at `n > 1` takes its whole site out | R27: `compose` leaves the sum. Not R14, which never names an entry at `n > 1` once (g) is in |
| M14 | a pruned probe's cause names its first missing callee alone, `, which does not lower` after it, `A2`'s form | R28, measured on `A2`: `hh: its arm calls mid, which does not lower` |

The "breaks" column is the prediction. The judge carries the measured red set, and
a mutant whose measured set differs from the prediction is stated at its pin with
each row's cause.

- **Done when:** the judge, run by `tools/test/closure-dispatch.sh`, prints every
  row `ok` and every mutant at its measured red set, the registration witness and
  Phases 25 to 28 are green, and step 3's census reads
  53 movers, 0 new refusals, one round per root and 71 matching runs, or names each
  difference.

## 5. Residue and links

- **Deliberately unbuilt:**
  - d4's route, an arm reading its dispatcher arguments at the site's domains. Under
    F every arrow is one `$clo`, so the change is small. It needs a roster row on
    [[arcs/enforcement-arc]]; none is open. ⚑ *Built by `E395` (2026-11-22,
    `lowering-and-emit/LE83`); R16 reads d4 at `exit 45`.*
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
  (`docs/arcs/parts/enforcement-N63.md:218-219`) is false for the prototype `P2` on
  h3, h3b, h3c, h6 and h7, and holds for all five under §3 step 3(f), measured on
  `A2`. The shape and the call stand; the sentence wants the measurements beside it.
- **Owed research:** one `FD` row for `OCAMLCMMH` and `GHCGENAPPLY`, and a pin of
  "Making a fast curry" for step 7's comparison. A pin of Hovgaard, Henriksen and
  Elsman, "High-Performance Defunctionalisation in Futhark" (TFP 2018), which meets
  step 3(f)'s fork with type restrictions that forbid the functions it cannot
  defunctionalize: shape B's route, ruled out at
  `docs/arcs/parts/enforcement-N63.md:163-167`. Unpinned; read from the abstract
  and the 0.4.0 release notes only. ⚑ *Pinned since as FUTDEFUNC18 (FD-149): Futhark monomorphises before it defunctionalises (`FUTDEFUNC18:1840`), so its route is shape C with a shape-B-like refusal, and it never works under erasure.*
- **Related:** [[arcs/parts/enforcement-N63]], [[arcs/enforcement-arc]],
  [[banks/erasure]], [[decisions/decision-closure-family-key]],
  [[decisions/decision-erased-word-level]], [[E185]], [[E186]], [[E187]], [[E188]],
  [[records/findings]] FD-18.

## Audit, SPEC level, 2026-11-06

**Verdict: BLOCKED on one question. Not marked audited.** The fixes below are in
place. Probes are under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e256-audit/fx/`,
run on the design's `C0` and `P2`.

**Fixes.** Every bare `:NNN` in §2 names its file, and three that resolved into the
wrong file now name the design or the gate script. `term->ntalty`'s type-variable
arm is `compile-front.chiral:98` and its wildcard `:100`; the variable route's
comparison in `rw-app-disp` is `closconv.chiral:1355`. The census blob is the one
cut at `10d87db5`, so step 1 and 2's byte-identical roots read as stated. 3(f)
names the arm it reads, leaves a failing exact arm in `$applyn<n>`, `n > 1`, to the
default, which R14 needs, and reads cs-lam sites (h3c, R22). 3(g) states that no
`r < n` arm exists under (h), so the old M3 aimed at nothing; M3 is now the
default's argument order. M2's prediction moves to R14 and R23, since no curried
row stores into a `t > 0` constructor; R23 is g12. R6 of `apply-word.sh` cannot name
the commit that holds it, so its move is a following commit, as `fe9b6984` was;
`defunc-blame.sh`'s base revision moves to `C0`'s commit. Step 7's reach reads a
stderr marker and covers the `r > n` arm. Phase 57 is free.

**FLAG 1: one arm that does not lower still refuses every program that
dispatches a closure.** h3b:

```
(def sh (-> I64 I64 I64) add2)
(def hh (-> I64 I64 I64) (lam (x y) (+ x (sh y 1))))
(def unused (-> I64 I64) (lam (n) (ground hh)))
(def compile-main (-> I64 I64) (lam (n) (app I64 other 1)))
```

`C0` exits 3. `P2` refuses, `compile-main <- app <- $applyn1 <- sh: extern does
not lower: body is not a lambda chain`. `hh` passes both of 3(f)'s checks, since
its chain is full and its arm is first-order, so the build as specced refuses
h3b the same way: the predicate is computed in `closconv`, and whether a callee
lowers is known only after the peel. Under `C0` the reach of a failing arm is its
family; under F it is the program. The question: **(a)** make admission exact,
"the arm lowers" read back from the peel, a fixpoint across the seam at
`bridge-sig` (`lib/lowering/compile-front.chiral:465-485`), unbuilt and its
compile-time and byte costs unmeasured; **(b)** collect only from defs reachable
from the entry, which closes h3, h3b and h3c when the closure is made in code
`compile-main` never reaches and leaves a reachable closure that is never
applied; **(c)** accept it, with h3b pinned refused as a row and a roster row
opened for the repair. The audit leans to (a), since the design ruled out shape B
for refusing what F runs right (`docs/arcs/parts/enforcement-N63.md:163-167`),
and (a) is the one that makes §1's sentence true.

⚑ *2026-11-06: FLAG 1 is settled as (a) by principle, EN-65, and §3 step 3(f)
carries it, measured on `A2`. The SPEC stays unmarked; 3(f), R24 to R26 and
M11 to M13 are new since this audit and owe a SPEC-level re-audit.*

## Re-audit, SPEC level, 2026-11-06

**Verdict: PASS.** Run on `C0`, `P2`, `A2` and `AX`, `A2` with its exclusions
traced. Probes are under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e256-audit2/fx/`.

**Measured.** The census holds: against `C0`, 53 roots move, 43 keep their bytes and
11 refuse under both with the same message; 72 samples compile, `e188_slot_break`
newly, and 71 runs match. `A2`'s 205 records equal `P2`'s, size, sha256 and
refusal, and the tracing build takes one round on 179 and none on the 26 that
refuse at load. Rounds stop and admission only shrinks on three probes: a cascade
in which `use41` leaves, then a def naming it, then an arm calling that def, runs
right in three rounds, 3; a sum every site leaves refuses, naming `bad` and `sh`;
an arm whose callee fails two calls down stays out while the program that does not
use it runs, 3.

**Fixes.** M13's pin was R14, and nothing in g9 reaches an entry at `n > 1` once
(g) is in: g9 applies a variable at one and two, the defaults call `$applyn1`
alone, so the failing exact arm sits in an unreached `$applyn3` and the program
emits in round one. R27 adds `ap3f`, `compose` applied at three, and M13, M2, M3,
M4, M6, M9 and M10 name it. The three probes keep their bytes in the census, since
their blobs are cut at `10d87db5`; step 3's gate said they move. 3(f) states which
callee a pruned probe names, the first missing one, measured.

**Ready to build.** R14, R27 and M13 are predictions until (g) is built.


## Build notes, step 3, 2026-11-06

Built at `3a2d7a16`. Drift from the plan, measured by the implement run:

- **3(e) corrected toward §1.** A stored field typed at the site's domain dropped the whole `$clo` when that domain was an erased type argument (`(type 0)` lowers to nothing), so a program holding such a closure unused refused, against §1's promise. Stored domains now go through `field-erased?`, the capture rule, and the stored binders are re-addressed after E100's `cap-subst`. `x1_erased_unused` exits 21 under `C0`, `A2` and the build. Its row and mutant (`u-stfields`'s `(field-erased? p)` read as `false`) go to step 4's judge as `e256_erased_unused`.
- **The R6 follow-up is not owed.** The E185 fixture's image stays 57,720 B under `e8607b9a`, `1a1734eb` and the build.
- **Pins that moved from the plan:** `apply-word` M1 now reads `bad absent absent absent absent bad`; `apply-spine` M5 also reddens R5; `defunc-blame` M5 reads `ok ok ok bad ok ok`, so R1, R5 and R6 there have no falsifier, stated in the file; `E187_BASE_REV` moves to `1a1734eb`.
- **A name clash:** the helpers `ex-has`, `ex-new` and `ex-count` collided with `lib/evidence/expect.chiral`'s constructor and are `exn-has`, `exn-new` and `exn-count`.
- **Census:** 53 of 107 roots move, 43 keep their bytes, 11 refuse alike, 0 new refusals, 71 sample runs match, all 205 records identical to `A2`'s. The +2.03% was not re-measured.
