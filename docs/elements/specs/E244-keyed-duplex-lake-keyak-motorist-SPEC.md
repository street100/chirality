---
element: E244
slug: keyed-duplex-lake-keyak-motorist
title: "**The keyed duplex: Lake Keyak, Motorist over Keccak-p[1600, 12] at c = 256 and one piston, as published, the stack's one keyed mode**"
design: arcs/parts/crypto-primitives-K19.md
status: draft
updated: 2026-10-14
---

# E244 SPEC: **The keyed duplex: Lake Keyak, Motorist over Keccak-p[1600, 12] at c = 256 and one piston, as published, the stack's one keyed mode**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K19.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

**E244 cannot be built today.** Every step rests on E205's 12-round
permutation, which is step 1 of six built, its steps 2 to 5 waiting on E245
and E247 and its native gate on E248. The plan splits what is specced and
buildable as soon as the permutation lands (the core, steps 1 and 2, and the
census, step 6) from what waits on further elements and calls (the entries,
the committing pair, the load-time boundary). Read at `ff206b62`. A bare
`:NNN` cites the design, `docs/arcs/parts/crypto-primitives-K19.md`, unless its
sentence or cell names another file; a `PIN:LINE` reads `.planning/sources/PIN.txt`.

## 1. Deliverable

- **After this runs:** two modules. `lib/crypto/keyak-core.chiral`,
  `(module crypto/keyak-core (cat A) (alt upper))`, holds Lake Keyak's Piston,
  Engine and Motorist over E205's `n12`, Π one named constant at 1, the
  session a linear record, and the core start taking a raw key of 0 or 16 to
  32 B, a raw N of 0 to 150 B, a start-tag flag and a forget flag.
  `lib/crypto/keyak.chiral`, `(module crypto/keyak (cat A) (alt upper))`, holds
  the entries over it: `start`, `wrap`, `unwrap`, `end`, `seal`, `open`, `tag`,
  `keystream`, `wrap-key`, `name`, `seal-committed` and `open-committed`. Phase
  48's native judge `prog/gate-keyak.chiral`, fed by the front end
  `tools/test/keyak.sh`, runs gate rows 1 to 16 and 16a of the design and the
  per-block row R5, and every mutant they name turns its row red.
- **Chosen shape:** Shape A with P3, Axis 3 K-com, Lake alone with Π a
  structural point (`docs/arcs/parts/crypto-primitives-K19.md:233-241`), the core
  as Q4 states it (`:248`). Not re-argued here.
- **Non-goals:** Ocean and Lunar Keyak (`records/author-calls.md:725`); the
  multi-stream form (`crypto-primitives/K14`); the keyed snapshot
  (`crypto-primitives/K44`, Q15 at `:259`); the constant-time compare's form
  (`crypto-primitives/K54`, Q18 at `:262`); a second representation (Q21 at
  `:265`); the once-per-call copy under requirement 5, left open at
  `records/author-calls.md:715`; KEYAKUNIT's `NONCE_200` tag (`:114`), outside
  Q4's bound (`:337`).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the permutation | E205's `n12` member (`:360`) | `lib/crypto/keccak-p.chiral` holds step 1 alone, `rho-off` `:31` and `rc-bit` `:60`, no state and no `keccak-p` def. Step 4 builds it, behind steps 1N, 2 and 3 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:161`, `:164`, `:180`, `:191`) | constrains: every step here waits on E205 step 4 |
| the byte layer | "E206's byte layer" (`:360`) | the lane load and read are E206's step 1, inside the sponge's module (`docs/elements/specs/E206-keccak-sponge-SPEC.md:74`, `:143`), and E206 is `blocked` (`:6`, `:99-104`). The load needs `bits->i64` and `i64->bits`, E245's views at 64 (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:161`) | constrains: the core imports the load from a module both elements import. That home is no roster row's (§5); a second copy in this module is two statements of one mapping |
| the session's linearity | carrier `:675`, PRB-113 open; row 8 convicts nothing until it closes (`:336`, `:249`) | PRB-113 is FIXED by E242 (`records/lenses/problems.md:1588-1597`; `docs/elements/catalog.md:673`, phase 45 at `tools/test/run-tests.sh:400`): a data type with a quantity-1 field is linear at load | agrees, and moves row 8's ω mutant forward: it runs at step 1 |
| the session's constructors | kept in the module (`:249`) | GAP-28 stands, rostered as `enforcement/N54` (`records/lenses/gaps.md:394`; `docs/arcs/enforcement-arc.md:608`) | constrains: a caller building a session is the tree's convention until `N54` lands; row 8's third clause waits with it |
| the core's reach | entries and "a judge under `lib/evidence/`" (`:248`) | a native judge never imports the module it judges (`docs/arcs/parts/enforcement-N10.md:222`; `prog/gate-shamir.chiral:17`); the gate's fixture does (`tools/test/samples/e220_shamir_fixture.chiral:34-35`) | constrains: the gate's caller of the core is its fixture root under `tools/test/samples/`, and the allowed set of rows 16 and 16a reads so. FLAG 1 |
| row 16a's census | `E219`'s form at phase 44 (`:248`, `:787-797`) | `ur-census` reads crypto extents and the arc's ports alone (`lib/evidence/user-refusal.chiral:57-58`, `:175`) against an allowed set by prefix (`:45-49`); `evidence/blob-owner` gives each symbol's owner over the whole blob (`:7-11`) | constrains: row 16a is a census of every extent, in this gate's judge over `evidence/blob-owner`. E219's module is unchanged |
| requirement 5 | not in the row's `req` (`2, 8`) | `records/author-calls.md:715` holds every kernel a target links to zero allocation per added block under both survivors (a) and (g). The counter exists (`lib/ports/process.port:36`). The prelude holds no indexed byte write (grep for `bset`, `bput`, `bytes-set`, `bmake` over `lib/prelude/`, 2026-10-14) | constrains: R5a measures the absorb loop at an output of fixed length; R5b, the plaintext loop with the output's own bytes outside, waits on the output's form (`crypto-primitives/K57`, `K58`, from `memory-discipline/M4`) |
| the labels | E207's `DuplexUse` with `x-seal` at `TagLen` and a `d-commit` arm (`:253`, `:366`) | E207's SPEC is `audited`, unbuilt, its step 1 waiting on nothing (`docs/elements/specs/E207-domain-separator-SPEC.md:119`); its gate is the shell form that `:698` retires (`:65`); the two arm changes are an owed revisit | constrains: steps 3 and 4 wait on E207 built with that revisit |
| the length and the index | E212's `TagLen` and site table, E214's `KeyIx` (`:261`) | both minted and `design` in the ledger (`docs/elements/ledger.md:483`, `:485`), with no SPEC under `docs/elements/specs/` | constrains: steps 3 and 4 wait on both built |
| the token | `K30`'s linear token (`:254`) | `crypto-primitives/K30` is `designed`, `unminted` (`docs/arcs/crypto-primitives-arc.md:231`); `records/author-calls.md:682` and `:683` are now `ruled` | constrains: step 4 waits on K30's mint and build |
| the duplex sites | `:696` open (Q19 at `:263`) | `records/author-calls.md:696` is `ruled` 2026-10-14: the duplex at every 8 B site, the lock seal, the vault at rest and every other 16 B site | agrees: the module is the same either way, as Q19 says |
| the build rule | outside the compiler's closure | `chirality_blob_file "lib:prog" prog/compiler.prog \| grep -c '(module crypto/'` prints 0 (probe, `e244-spec/`, 2026-10-14) | agrees: no generations owed; each step re-runs the count |
| the gate floor | E208's native judge (`:346`) | E205's form: front end builds, judge observes (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:130-134`); mutants by `edit` over a scratch `lib/` (`tools/test/gate-judge.sh:45-54`) under `JB_LIB` (`:96`) and `CHIRALITY_NO_CACHE=1` (`bin/chirality-resolve.sh:81`); an unchanged or empty mutant reads red (`prog/gate-shamir.chiral:641`), a survivor reads red (`:649`) | agrees |
| the phase | none | phase 46 is the last registered (`tools/test/run-tests.sh:401`); 47 is E245's (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:293`); no SPEC, arc, record or `.planning/` file claims 48 (grep, 2026-10-14) | agrees: 48 |
| pins | KEYAKLAKEKAT, KEYAKUNIT, KEYAKGEN, KEYAKSUPENC read at their lines | all tracked with `.meta` under `.planning/sources/`; E248's `pin-open` is unbuilt (`docs/elements/ledger.md:501`), its digest carried in each judge (`docs/arcs/parts/crypto-primitives-K24.md:216`) | constrains: rows 1 and 9 wait on E248 |

- **Constraints carried into §3:** the byte layer imported from a shared home;
  two modules; the gate's core caller is its fixture; row 16a a census of every
  extent in this judge; R5 split into R5a and R5b; private helpers in each
  module take a `ky-` prefix, since every def is exported (GAP-28).
- **Refusals:** none. No target refuses Shape A, P3 or K-com.

## 3. Change plan (ordered, commit-sized)

Every commit touches `lib/crypto/`, outside the compiler's closure (§2), so the
generations clause of `docs/definitions/working-discipline.md` does not reach
it: no compiler is rebuilt or promoted, and each commit re-runs the closure
count and expects 0. Each commit's rows land in phase 48's one native gate. The
front end `tools/test/keyak.sh` builds and never judges: the fixture
`tools/test/samples/e244_keyak_fixture.chiral` with `$CC`, each module mutant
as that fixture over a scratch `lib/` named by `JB_LIB` with one `edit` and
resolved under `CHIRALITY_NO_CACHE=1`, and the judge `prog/gate-keyak.chiral`
with `judge_build`, run last with its inputs as `<key> <path>` lines on stdin.
The judge is a raw entry module, entry `gate-keyak-main`, importing
`evidence/gate-judge`, `evidence/expect`, `evidence/blob-owner` and E248's pin
reader, never `crypto/keyak-core` or `crypto/keyak`. Rows reading a pin carry
its digest copied from the `.meta` and hand it to `pin-open` (Q12). Each mutant
row pins its whole red set.

### Step 1: the core. Waits on E205 step 4, on E248, and on the byte layer's home
- **Target:** new `lib/crypto/keyak-core.chiral`; new `tools/test/keyak.sh`,
  the fixture, `prog/gate-keyak.chiral`; one line in `tools/test/run-tests.sh`,
  `run_phase 48 "the keyed duplex, Lake Keyak (E244)"   keyak.sh`.
- **Change:** the constants `ky-rs` 168, `ky-ra` 192, `ky-c` 256, `ky-lk` 40,
  `ky-pi` 1, the round count `n12` (KEYAKV2:987, :561-565, :981). Piston
  `Crypt` (keystream read before the absorb, KEYAKV2:389), `Inject`, `Spark`,
  `GetTag` with its length coded into EOM (KEYAKV2:409-416). The Engine's
  loops run to `ky-pi`, the SUV's diversification bytes `enc8(Π) ‖ enc8(i)`
  computed from it (KEYAKV2:517-518). Motorist's phases `ready`, `riding`,
  `failed`, the session a data type holding the state in a quantity-1 field.
  The core start: lengths outside 0 or 16 to 32 B of key and 0 to 150 B of N
  refused at start; SUV `keypack(K, 40) ‖ N` (KEYAKINIT:47-51); forget knots
  after the SUV and before T(0) (KEYAKMOTOR:694-699); with the start-tag flag
  set, sealing returns T(0) and opening compares it and on a mismatch returns
  `failed` with no session (KEYAKMOTOR:670-674). Wrap and unwrap per message
  with the forget flag, the knot condition `(Π > 1) OR forget` (KEYAKV2:687);
  unwrap returns plaintext only on a matching tag (KEYAKV2:689).
- **Gate rows:** 1 (KEYAKLAKEKAT:23-35 at KEYAKSUPENC:31-33 and :51's flags),
  4 and 5 at the core, 6, 7, 11, 15, row 8's first clause, R5a. Row 8's
  first clause: a fixture variant that unwraps on one session twice fails to
  load; its mutant drops the session's quantity-1 field to ω, and the variant
  loads. R5a: the fixture reads `heap-allocated` around a metadata-only wrap of
  N and of 2N blocks of 192 B and prints the delta, which the judge requires to
  be 0; a sub-row R5p reads E205's permutation alone at N and 2N calls, so a
  red R5a names its owner. Mutants: every mutant of design rows 1, 4 to 7, 11
  and 15 (`:329`, `:332-335`, `:339`, `:343`), and for R5a a `bcat` of each
  block into an accumulator in the Inject loop.
- **Size:** L, about 240 module lines and 300 gate lines.
- **Waits on:** E205 step 4 (and through it E245, E247 and E248); E248 for row
  1's pin; a home for the lane load and read both E206 and this module import
  (§5, unrostered).

### Step 2: row 9, KEYAKUNIT's global tag. Waits on step 1
- **Target:** the fixture and `prog/gate-keyak.chiral` only.
- **Change:** in the fixture, KEYAKUNIT:31-37's byte function, KEYAKGEN's four
  loops at mode 0 (`:466-548`), loop 1's metadata and plaintext the literals
  `ABC` and `DEF` (`:474`), the global a second core session under a 0 B key
  and nonce with both start flags false (`:463`), absorbing each start tag,
  ciphertext and tag as the metadata of an empty wrap (`:56-62`, `:429-430`),
  its tag that of one last empty wrap (`:551`). The judge compares the 16 B
  tag with KEYAKUNIT:146 read through `pin-open`.
- **Gate rows:** 9, with every mutant of design row 9 (`:337`).
- **Size:** M, about 30 fixture lines and 90 judge lines.
- **Waits on:** step 1. Owed before a red row 9 is read as the module's
  defect: a local XKCP build at `a41913e` under `UT_OUTPUT`, which confirms
  the anchor and writes the transcript (KEYAKGEN:456-458). It runs on CPU here;
  its home is a research run, outside this SPEC's surface.

### Step 3: the tokenless entries, `tag` and `name`. Waits on step 1, E207, E212 and E214
- **Target:** new `lib/crypto/keyak.chiral`; the fixture and judge.
- **Change:** N built as `enc(u) ‖ v` over E207's `enc-duplex` (P3). `tag`
  under `x-tag t` at E212's `TagLen`, and `name` under `x-name` at 16 B with
  N `enc(x-name)` alone (Q7, Q8 at `:251-252`), each with no token, each
  output indexed under E214's key term and its label (Q17). The start-tag and
  forget flags passed false.
- **Gate rows:** 10 at `tag`'s framing; 2 at these two entries. Row 2's
  negative program hands `tag` a rate argument and fails to load; its positive
  twin loads; its mutant gives `tag` that parameter, and the negative program
  loads.
- **Size:** M, about 50 module lines and 90 gate lines.
- **Waits on:** step 1; E207 built with its revisit (`x-seal` at `TagLen`,
  the `d-commit` arm); E212 and E214, each owing its SPEC and build.

### Step 4: the token entries. Waits on step 3, K30, and `records/author-calls.md:738`
- **Target:** `lib/crypto/keyak.chiral`; the fixture and judge.
- **Change:** `start` (32 B key, token, label) to a session, `wrap`, `unwrap`,
  `end`; `seal` and `open` as one-message sessions; `keystream` as the wrap of
  `n` zero bytes under `x-keystream` (Q16); `wrap-key` as `seal` of a 32 B key
  under `x-wrap` at τ 128. Forget false everywhere. The start-tag flag of
  `seal`, `open` and the session pair is `:738`'s, written once as a module
  constant of `crypto/keyak` when the call rules.
- **Gate rows:** 3, 4 and 10 at the entries; row 2 extended to every entry;
  row 8's second clause, a second session from one token fails to load.
  Under `:738` (a), row 3 runs the first fragment at `Rs − 16` (KEYAKV2:799)
  and row 4 gains a flipped T(0) refused at start (`:761-767`).
- **Size:** M, about 70 module lines and 130 gate lines.
- **Waits on:** step 3; `crypto-primitives/K30` minted and built;
  `records/author-calls.md:738`.

### Step 5: the committing pair. Waits on step 4, and on E206 step 5
- **Target:** `lib/crypto/keyak.chiral`; the fixture and judge.
- **Change:** `seal-committed` writes `derive(d-commit, K, enc(u) ‖ v)` read
  to 32 B before the cryptogram; `open-committed` recomputes it and refuses
  on a mismatch, naming the commitment, before any session starts (Q14 at
  `:258`). The start-tag flag false. The fixture computes the reference block
  by calling `derive` itself over the framing written in the fixture source.
- **Gate rows:** 12, 13 and 14, with their mutants (`:340-342`).
- **Size:** S, about 30 module lines and 80 gate lines.
- **Waits on:** step 4; E206 step 5's `derive`, behind E206's refusal on GAP-28
  (`enforcement/N54`) and PRB-112 (`enforcement/N53`); E207's `d-commit` arm.

### Step 6: row 16a, the census. Waits on step 1 alone
- **Target:** `prog/gate-keyak.chiral` and the front end only.
- **Change:** over each live root's resolved blob, every extent whose key is
  outside `crypto/keyak` and the E244 fixture roots, and that references a
  symbol `evidence/blob-owner` assigns to `crypto/keyak-core`, is a refusal
  naming module, symbol and owner. The roots are the ones E219's front end
  enumerates (`tools/test/user-refusal.sh:11-13`, `:62`). **This row is the session's
  reading of the §9 audit's F2, held for the author's batch** (`:787-797`): it
  convicts the tree's own modules and stands in for no load-time refusal.
- **Gate rows:** 16a. Mutant: a root under `tools/test/samples/e244/` whose
  product module calls the core under a 0 B key; the census refuses it, and
  the mutant with the census's owner test removed reads every row green and
  is red as a survivor.
- **Size:** S, about 70 judge lines.
- **Waits on:** step 1.

### Step 7: row 16, the load-time boundary. Waits on N53, N54 and the importer refusal
- **Target:** the front end and judge only.
- **Change:** a product module importing or naming `crypto/keyak-core` fails
  to load, its diagnostic named; the fixture roots and `crypto/keyak` load.
- **Gate rows:** 16 (`:344`); row 8's third clause, a session built outside
  `crypto/keyak-core` fails to load.
- **Size:** S, about 40 gate lines.
- **Waits on:** `enforcement/N53`, `enforcement/N54`, and the importer refusal
  no row holds (§5).

## 4. Conformance gate

| row | lands at step | mutant run |
|---|---|---|
| 1, KEYAKLAKEKAT at the core | 1 | `Rs` 136; `n24`; the diversification bytes dropped; Π 2; keystream after the absorb; the keypack length byte; a start tag with the flag false; a knot at start with forget false |
| 2, no entry takes a parameter | 3, 4 | an entry taking one, so the negative program loads |
| 3, `open ∘ seal` at 0, 1, 167, 168, 169, 191, 192, 193, 400 B | 4 | a law; its mutants are rows 4 and 5 |
| 4, a flipped bit refuses with no plaintext | 1, 4 | unwrap returning plaintext on a failed tag |
| 5, the session sequence | 1 | a fresh session per message |
| 6, label separation at the core | 1 | the label moved from N into metadata |
| 7, tag lengths independent | 1 | τ fixed at 128 and truncated |
| 8, linearity | 1, 4, 7 | the session's field at ω (step 1); a token spent twice (step 4); a session built outside the module (step 7) |
| 9, KEYAKUNIT:146 by KEYAKGEN at mode 0 | 2 | every row 1 mutant at a multi-message session; start tags left out; forget at start ignored; the knot after T(0); T(0)'s 16 B left as keystream; a 0 B key refused |
| 10, entry framing | 3, 4 | `v` before `enc(u)`; the keypack at 36; the label omitted |
| 11, the knot at Π = 1 | 1 | MakeKnot a no-op; the condition `Π > 1` alone; the start's forget ignored |
| 12, the commitment's framing | 5 | N dropped; `enc(u)` dropped; `d-link` for `d-commit`; the block at 16 B |
| 13, a flipped block refuses by name | 5 | the block's check skipped |
| 14, another key refuses at the commitment | 5 | the block computed without the key |
| 15, T(0) checked at start | 1 | the compare skipped; the compare left to the first unwrap |
| 16, the load-time boundary | 7 | a product module calling the core loads |
| 16a, the census (F2, the session's reading) | 6 | a product module calling the core passes the census |
| R5a, zero per added absorbed block | 1 | a `bcat` per block in the Inject loop |
| R5b, zero per added plaintext block, the output's bytes outside | after the output's form | a copy of the output per block |

- **Baseline:** no `lib/crypto/keyak-core.chiral`, `lib/crypto/keyak.chiral`,
  `tools/test/keyak.sh` or `prog/gate-keyak.chiral`; phase 48 unregistered.
  Phases 31, 38 and 41 to 46 are untouched.
- **Expected:** after each step, its rows print `ok` and each mutant it names
  is killed on its pinned red set. Rows 16 and R5b are declared and count
  toward the gate only once they run, as rows 8 and 2 did in the design
  (`:754-759`).
- **Named phase:** 48, "the keyed duplex, Lake Keyak (E244)", `keyak.sh`.
- **Mutant:** each row's, built by the front end's `edit` over a scratch `lib/`
  under `JB_LIB` and `CHIRALITY_NO_CACHE=1`, run by the judge through `gj-run`;
  an edit that matches more than once or changes nothing is refused
  (`tools/test/gate-judge.sh:45-54`), and a mutant whose red set is empty reads
  red as a survivor (`prog/gate-shamir.chiral:649`).
- **Done when:** `prog/gate-keyak.chiral`'s `gj-tally` exits 0 through
  `tools/test/keyak.sh` with every row of the steps built `ok` and every named
  mutant red, and `tools/test/run-tests.sh` shows phase 48 green.

**What the gate does not prove:** the claims are in the ideal-permutation model
(Q2 at `:246`); the start-tag compare's timing is `K54`'s (Q18); row 9's anchor
is XKCP's assertion until a local build confirms it (FD-132 §6,
`records/findings.md:4358`); row 16a covers what the suite resolves and no code
outside the tree.

## 5. Residue and links

- **Deliberately unbuilt:** Ocean and Lunar (`records/author-calls.md:725`);
  `K14`'s independent sessions; `K44`'s snapshot; `K54`'s constant-time form;
  the once-per-call copy (`records/author-calls.md:715`); R5b until the
  output's form (`K57`, `K58`, `memory-discipline/M4`).
- **Needed and unrostered:**
  - a home for the Keccak lane load and read that E206 and this module both
    import, today inside E206's blocked step 1 (§2);
  - the importer refusal for `crypto/keyak-core`, which `crypto-primitives/K72`
    owes for `:674`'s inverse module too (`docs/arcs/crypto-primitives-arc.md:1407`);
  - the local XKCP build at `a41913e` behind row 9 (step 2).
- **Owed revisits** (from the design, `:366`): E207 for `x-seal`'s `TagLen` and
  the `d-commit` arm; E212's site row; `K23` for P3; `K36` (E214) for the
  commitment's released output; `key-custody/KC14` for the lock sites; the
  catalog row at `docs/elements/catalog.md:675` (`:806-809`).
- **Follow-on:** E205, E206, E207, E212, E214, E245, E247, E248;
  `crypto-primitives/K30`; `enforcement/N53`, `N54`.
- **Prior art:** Motorist's start as XKCP builds it (KEYAKMOTOR:688-703);
  SUPERCOP's flags (KEYAKSUPENC:31-33); KEYAKGEN's global tag (FD-132,
  `records/findings.md:4358`); T(0) (FD-133, `:4391`); the census form, the
  tree's own E219 (`lib/evidence/user-refusal.chiral:144-155`). No external
  query was run; the design's pins cover every fork this plan meets.
- **FLAGs:**
  - **FLAG 1.** Q4 names the gate's caller of the core as "a judge under
    `lib/evidence/`" (`:248`). The floor's judge imports no module it judges
    (`docs/arcs/parts/enforcement-N10.md:222`), and its fixture under
    `tools/test/samples/` makes the call. This SPEC reads the allowed set as
    the fixture roots. Owed: a `revisit` of the design's Q4 wording.
  - **FLAG 2.** Row 16a is the session's reading of F2 (`:787-797`), specced
    as the audit read it and held for the author's batch.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/parts/crypto-primitives-K19]],
  [[elements/specs/E205-keccak-p-1600-nr-five-SPEC]],
  [[elements/specs/E206-keccak-sponge-SPEC]],
  [[elements/specs/E207-domain-separator-SPEC]],
  [[elements/specs/E219-user-naming-refusal-no-crypto-SPEC]].
