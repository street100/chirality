---
element: E341
slug: security-index-every-shrednet-values
title: "**The security index: every shrednet value's type says whether its reserved crypto is applied**"
design: arcs/parts/shrednet-SN1.md
status: blocked
updated: 2026-11-18
---

# E341 SPEC: **The security index: every shrednet value's type says whether its reserved crypto is applied**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN1.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

**Blocked.** §2 found that the census's exempt position introduces `secure`.
Shape A stands. The census rule in design §5 question 5 does not hold
introduction over the tree, so the gate cannot be specified as the design
states it. That is a `revisit` on `docs/arcs/parts/shrednet-SN1.md`, and this
run's probes S1 to S3 are its trigger. §3 and §4 are withheld until the revisit
lands. §2 records every other constraint, so the re-run starts from them.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/crypto-form.chiral` holds the
  closed kind `CryptoForm` with values `insecure` and `secure`, and a native
  census judges three things over `lib/` and `prog/`: every data under
  `lib/protocol/shrednet/` takes a `CryptoForm` first parameter, `secure` is
  never introduced, and `insecure` appears only in an index constant's body.
  The census reads zero today, and reject fixture R1 is refused at check
  (design §5, §6).
- **Chosen shape:** Shape A, a closed data kind with producer-owned index
  constants spelled `<part>-crypto-form` and one index per part
  (`docs/arcs/parts/shrednet-SN1.md` §4 Shape A, §5 questions 1, 2, 6, 9).
- **Non-goals:** the kernel unfolding an index constant (`checker-core/CK64`).
  Closing introduction structurally (`enforcement/N54`). Which payloads require
  `secure` (`SN2`). Which constant each shrednet type takes (`SN7`, `SN10`,
  `SN16`, `SN21`, `SN23`, `SN24`, `SN25`, `SN40`). No `lib/typing/` change.

## 2. What the code forces

Read at `fb774ce0`. Probes ran on `bin/chirality-bin` `e6a7a6cb` (2,118,008 B),
the binary the design's audit used, under `tools/contain/contain.sh`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/typing/kernel.chiral:1441-1455`, `con-with-targs` | §5 Q5: a `secure` at negative polarity in a written arrow is a seat, which only demands the applied form. The census therefore exempts it, and *"an index reaches a value's type only from an expected type, an explicit erased argument or a constant's body, each a counted position"* | given an expected type `(v-tcon dn targs)`, a constructor takes its parameters from that type with no check on the index (`:1445-1448`). A seat's domain is the expected type at every call site, and the census leaves that one position uncounted. Probes S1 to S3 below each introduce `(Parcel secure)` with no counted `secure` in the program. | **refuses** the census rule of Q5, and the census clause of the catalog row (`docs/elements/catalog.md:772`) |
| the kind module, `lib/protocol/shrednet/crypto-form.chiral` (new) | about 15 lines: `(data CryptoForm () (insecure) (secure))` | `lib/protocol/` holds no `shrednet/` directory, and neither value name appears anywhere (`records/shrednet.md` SN-01) | agrees |
| `CryptoForm`'s own declaration, under the census | every data under `lib/protocol/shrednet/` carries a `CryptoForm` parameter, and every `secure` and `insecure` is counted | the kind is itself a data in that directory with no parameter, and its constructor list spells both value names | **constrains:** the census exempts exactly one form: `(data CryptoForm …)` at `lib/protocol/shrednet/crypto-form.chiral`, matched by path and name together. A mutant moves the declaration to another path and must turn red |
| the gate's form: design §6, *"leaves verdicts to bash"*; `prog/shape-census.prog:11-14` | a walker that asserts nothing, plus a shell gate on `tools/test/closure-linear.sh`'s pattern | since 2026-10-03 every gate is chirality and every gate row owes a run mutant (`records/author-calls.md:545`, `:546`, `:549`). A judge is a raw `.chiral` entry module holding no `extern` (`:698`), built with the promoted binary by `tools/test/judge.sh`'s `judge_build`. `closure-linear.sh:5-9` is itself a front end that builds and judges nothing, so the design's precedent is already this form | **constrains:** the walker stays in `prog/shape-census.prog` and emits instance lines. The verdict is `prog/gate-crypto-form.chiral`, run last by the front end `tools/test/crypto-form.sh`. The residue file is a `.chiral` data module, `tools/test/census/crypto-form.chiral`, following `tools/test/census/gate-reach.chiral:1-12`. The judge blocks on an unlisted site, a stale entry, and an entry with no reason or no owner (`docs/decisions/decision-census-gates.md`, §The ruling) |
| the walk's file set: design §5 Q5 says *"every `.chiral` and `.prog` file"* | crossings are not named | crossings live in `.port` files (`records/author-calls.md:698`), and nine `.port` files sit under `lib/` and `prog/`. An extern's codomain is an expected type. `tools/test/shape-census.sh:194` already hands the walker `.chiral`, `.port` and `.prog` files | **constrains:** the walk takes all three kinds. This keeps Q5's claim that the count covers the whole tree, so the revisit only confirms it |
| `prog/shape-census.prog`, shared with `shrednet/SN41` | the census adds arrow polarity and two names | SN41 adds three register rows, `SC-declare-name`, `SC-extern-name` and `SC-profile-name` (`docs/arcs/parts/shrednet-SN41.md:264`, `:288`). Those land in `register-ids` (`prog/shape-census.prog:467-472`) and the dispatch in `form-hits` (`:419-431`), and `tools/test/shape-census.sh`'s R1 compares the register ids as a set | **constrains:** E341 touches neither. Its walk is a new section, called once from `parsed` (`:571-577`). It prints lines prefixed `cf`, which are not register rows, so R1 and `docs/definitions/shape-census.md` are left alone. **Build order:** SN41 first, since its design is under audit now and this SPEC is blocked. E341 rebuilds on the HEAD that holds SN41's rows. The edit sets are disjoint either way. The walker is a leaf outside the compiler closure (`:16-18`), so neither build owes a compiler generation |
| the phase | none named | `run_phase` lines reach 122 in HEAD and in the working copy. SPECs claim 135 (E338), 136 (E339, committed) and 137 (E340, moved from 136 in the working copy, `docs/elements/specs/E340-hashed-keyed-map-with-seat-SPEC.md:29`). Nothing names 138, re-grepped at `fb774ce0` | **constrains:** Phase 138, re-grepped before the re-run lands it |
| the index lowering, `lib/lowering/compile-front.chiral:71-79` (`E243`'s kind map) | a constant and a generic consumer lower (design §2 V1) | unchanged since the audit | agrees |
| `resolve`, `lib/surface/surface.chiral:207-219`; grid's `clear`, `lib/protocol/grid.chiral:134` | V5's collision is removed by the rename | `insecure` and `secure` are atoms nowhere else in the tree (SN-01) | agrees |
| `lib/memory/buf.chiral:87`, explicit erased arguments | holders name the constant | unchanged | agrees |

**The probes.** Each file starts with this prelude:

```
(import "prelude/prelude")
(data CryptoForm () (insecure) (secure))
(data Parcel ((l CryptoForm)) (parcel (n I64)))
(def need (=> (Parcel secure) I64) (lam (p) (case p ((parcel n) n))))
```

| # | added | `secure` written outside a first-order domain | result |
|---|---|---|---|
| S0 | `(def compile-main (=> I64 I64) (lam (a) (need (the (Parcel insecure) (parcel 3)))))` | none | `load: type mismatch`. The control: an `insecure` value is refused at the seat |
| S1 | `(def compile-main (=> I64 I64) (lam (a) (need (parcel 3))))` | none | lowers and runs, exit 3. The constructor took `secure` from the seat's domain. This is introduction at a first-order seat |
| S2 | `(def use (=> (=> I64 (Parcel secure)) I64) (lam (f) (need (f 4))))`, main `(use (lam (n) (parcel n)))` | none at the call site. `use`'s `(Parcel secure)` has negative polarity | lowers and runs, exit 4. The lambda body was checked against the domain's codomain |
| S3 | `(def g (=> (=> (Parcel secure) I64) I64) (lam (k) (k (parcel 5))))`, main `(g need)` | none in `g`'s body. The inner domain has positive polarity | lowers and runs, exit 5. The callee built the value from its own parameter's domain |

- **Constraints carried into §3:** the `CryptoForm` exemption with its
  mutant. The native judge, its front end and its `.chiral` residue file.
  The walk over `.chiral`, `.port` and `.prog`. The disjoint hook at `parsed`
  with the `cf` line prefix, and the build order after SN41. Phase 138.
- **Refusal:** design §5 Q5 makes the census the only hold on introducing
  `secure` until `enforcement/N54`. It exempts the one position, the seat,
  that introduces at every call site that hands it a constructor term (S1).
  Higher-order positions introduce at either polarity (S2, S3), so polarity
  alone cannot separate a seat from an introduction. A gate built to the
  design's rule passes S1 to S3 and is green over a tree that builds `secure`
  values. The design artifact is `docs/arcs/parts/shrednet-SN1.md`, at §5
  question 5, §3 item 3 and §6. Its census clause is copied into the catalog
  row (`docs/elements/catalog.md:772`) and the ledger row
  (`docs/elements/ledger.md:594`). The revisit picks the rule. Two forms
  are visible from here, and neither is chosen: count `secure` at every
  position, seats included, with each seat a residue entry owned by
  `enforcement/N54`; or count constructor terms of a shrednet data outside its
  producing module, and keep the `secure` count inside it. Question 12's
  `insecure` count and the parameter census are unaffected.

## 3. Change plan (ordered, commit-sized)

Withheld under `status: blocked`. The census, its judge and its fixtures C1 to
C4 depend on the rule the revisit settles. The re-run plans from §2's
constraints. The kind module and its `MAP.md` line stay unchanged by the
revisit, but they would land without the gate that holds them, so they wait
too.

## 4. Conformance gate

Withheld with §3. What any revised census owes is stated now: S1, S2 and S3
become census fixtures, and each must block until it is listed. A census that
passes any of them unlisted holds nothing. They are the mutants that refuted
the design's rule.

## 5. Residue and links

- **Deliberately unbuilt:** everything, pending the revisit on
  `docs/arcs/parts/shrednet-SN1.md` with this SPEC's §2 S1 to S3 as trigger.
  Still in their homes: the unfolding (`checker-core/CK64`), structural
  closure of introduction (`enforcement/N54`), `secure` payloads (`SN2`).
- **Prior art:** the design's rows stand: FD-72 (`records/findings.md:2742`),
  FD-65 (`:2114`) and FD-64 (`:2037`). This run grepped `records/findings.md`
  for `smart constructor`, `abstract type` and `phantom`, and no row covers
  how a phantom-indexed library stops a seat's expected type from supplying a
  constructor's index. Owed research, unpinned: Russo, Claessen and Hughes's
  `Sec` library (Haskell 2008), already owed by the design, read for where it
  closes introduction.
- **Follow-on:** the revisit, then this skill re-run on E341. After that,
  `pipeline-audit` at SPEC level.
- **Related:** [[arcs/parts/shrednet-SN1]], [[arcs/parts/shrednet-SN41]],
  [[arcs/shrednet-arc]], [[decisions/decision-census-gates]], `E212`, `E243`,
  `E201`, `checker-core/CK64`, `enforcement/N54`.
