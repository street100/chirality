---
element: E244
slug: keyed-duplex-lake-keyak-motorist
title: "**The keyed duplex: Lake Keyak, Motorist over Keccak-p[1600, 12] at c = 256 and one piston, as published, the stack's one keyed mode**"
design: arcs/parts/crypto-primitives-K19.md
status: draft
updated: 2026-11-23
---

# E244 SPEC: **The keyed duplex: Lake Keyak, Motorist over Keccak-p[1600, 12] at c = 256 and one piston, as published, the stack's one keyed mode**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K19.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

**E244 cannot be built today.** Every step rests on E205's 12-round
permutation, which is step 1 of six built, its steps 2 to 5 waiting on E245
and E247 and its native gate on E248. The plan splits what is specced and
buildable once the permutation and the state map (`E251`, from `crypto-primitives/K73`) land (⚑ *read "the lane load (`crypto-primitives/K67`)" until 2026-10-15, §7*)
(the core, steps 1 and 2) from what waits on further elements and calls (the
entries, the committing pair, the load-time boundary) and from the census,
step 6, which is buildable after step 1 and held for the author's answer to F2.
Read at `ff206b62`. A bare
`:NNN` cites the design, `docs/arcs/parts/crypto-primitives-K19.md`, unless its
sentence or cell names another file; a `PIN:LINE` reads `.planning/sources/PIN.txt`.

## 1. Deliverable

- **After this runs:** two modules. `lib/crypto/keyak-core.chiral`,
  `(module crypto/keyak-core (cat A) (alt upper))`, holds Lake Keyak's Piston,
  Engine and Motorist over E205's `n12`, Π one named constant at 1, the
  session a linear record, and the core start taking a raw key of 0 or 16 to
  32 B, a raw N of 0 to 150 B, a tag length τ of 64 or 128 bits, a start-tag
  flag and a forget flag.
  `lib/crypto/keyak.chiral`, `(module crypto/keyak (cat A) (alt upper))`, holds
  the entries over it: `start`, `wrap`, `unwrap`, `end`, `seal`, `open`, `tag`,
  `keystream`, `wrap-key`, `name`, `seal-committed` and `open-committed`. ⚑ *2026-11-22, CP-88 (§9): the module also holds the output type `DuplexOut`, its send exit `duplex-out-wire`, its receive exit `wire-duplex-out`, the compare `duplex-out-eq` and the guarantee line `keyak-guar`; the core holds `keyak-core-guar`. `start` keeps its name and `end` waits on §9's FLAG A, opened as `records/author-calls.md:831`; read the list alone until this line.* Phase
  48's native judge `prog/gate-keyak.chiral`, fed by the front end
  `tools/test/keyak.sh`, runs gate rows 1 to 15 of the design, row 16a once
  F2 is answered, and the per-block rows R5a, R5p and R5a-map, and every mutant they
  name turns its row red. Row 16, the load-time boundary, and R5b are declared
  and run nothing until their carriers land (§4).
- **Chosen shape:** Shape A with P3, Axis 3 K-com, Lake alone with Π a
  structural point (`docs/arcs/parts/crypto-primitives-K19.md:233-241`), the core
  as Q4 states it (`:248`). Not re-argued here.
- **Non-goals:** Ocean and Lunar Keyak (`records/author-calls.md:725`); the
  multi-stream form (`crypto-primitives/K14`); the keyed snapshot
  (`crypto-primitives/K44`, Q15 at `:259`); the constant-time compare's form
  (`crypto-primitives/K54`, Q18 at `:262`) ⚑ *below source alone since 2026-11-22: the compare over two outputs reads every byte and tests once in source, this element's (§9, row 19)*; a second representation (Q21 at
  `:265`); the once-per-call copy under requirement 5, left open at
  `records/author-calls.md:715`; KEYAKUNIT's `NONCE_200` tag (`:114`), outside
  Q4's bound (`:337`).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the permutation | E205's `n12` member (`:360`) | `lib/crypto/keccak-p.chiral` holds step 1 alone, `rho-off` `:31` and `rc-bit` `:60`, no state and no `keccak-p` def. Step 4 builds it, behind steps 1N, 2 and 3 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:161`, `:164`, `:180`, `:191`) | constrains: every step here waits on E205 step 4. ⚑ *2026-10-15, CP-64: E205 step 2 declares the state `KeccakSt`, constructor `keccak-st` (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:165-174`, CP-62); the session's quantity-1 field holds a `KeccakSt` (§7)* |
| the byte layer | "E206's byte layer" (`:360`) | the lane load and read are E206's step 1, inside the sponge's module (`docs/elements/specs/E206-keccak-sponge-SPEC.md:74`, `:143`), and E206 is `blocked` (`:6`, `:99-104`). The load needs `bits->i64` and `i64->bits`, E245's views at 64 (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:161`), and E245 leaves byte order at a load or store to `crypto-primitives/K67` (`:40`). `K67` is the lane load's roster row: *"First consumer"* E206's byte layer, *"then every module that absorbs bytes into the state"*, `open`, `unminted` (`docs/arcs/crypto-primitives-arc.md:1345`), placed beneath the permutation beside `K2` (`:1371-1372`) | constrains: the core imports the load and read from `K67`'s home and E244 does not rely on E206's step 1 for them; step 1 waits on `K67` designed, minted and built. Whether `K67` carries the whole state load or the lane word alone, with E205's `St` holding the lane order, is `K67`'s design to settle; a second copy in this module is two statements of one mapping ⚑ *2026-10-14, CP-57: the map from the state's 200 bytes to its 25 lanes is roster row `crypto-primitives/K73` (`docs/arcs/crypto-primitives-arc.md:1435`, `open`), over `K67`'s `load-le 64` and `store-le 64`; steps 1 and 2 wait on it beside `K67`* ⚑ *2026-10-15, CP-64: `K73` is minted `E251` and its SPEC audited (`docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:18`); `K67` is `E250`, `K74` is `E252`. The core imports `crypto/keccak-state` and reaches its `KeccakSt` through `E251`'s four defs alone, `ks-xor-in`, `ks-xor-byte`, `ks-out` and `ks-out-xor`, each entering through `E252`'s `range-guard`; it calls no `load-le` or `store-le` of its own and cases no lane. §7 maps each Piston operation onto them. Step 1 waits on `E251` in place of `K67`'s lane load* |
| the session's linearity | carrier `:675`, PRB-113 open; row 8 convicts nothing until it closes (`:336`, `:249`) | PRB-113 is FIXED by E242 (`records/lenses/problems.md:1588-1597`; `docs/elements/catalog.md:673`, phase 45 at `tools/test/run-tests.sh:400`): a data type with a quantity-1 field is linear at load | agrees, and moves row 8's ω mutant forward: it runs at step 1 |
| the session's constructors | kept in the module (`:249`) | GAP-28 stands, rostered as `enforcement/N54` (`records/lenses/gaps.md:394`; `docs/arcs/enforcement-arc.md:608`) | constrains: a caller building a session is the tree's convention until `N54` lands; row 8's third clause waits with it |
| the core's reach | entries and "a judge under `lib/evidence/`" (`:248`) | a native judge never imports the module it judges (`docs/arcs/parts/enforcement-N10.md:222`; `prog/gate-shamir.chiral:17`); the gate's fixture does (`tools/test/samples/e220_shamir_fixture.chiral:34-35`) | constrains: the gate's caller of the core is its fixture root under `tools/test/samples/`, and the allowed set of rows 16 and 16a reads so. FLAG 1 ⚑ *2026-11-22, CP-88: every root loads as `<root>`, so the core's importer list (`enforcement/N91`) never admits a root; the fixture's core calls sit in a keyed fixture module under `tools/test/samples/e244/` that the fixture roots import and the list names, and the allowed set of rows 16 and 16a is that module, `crypto/keyak` and the core's own extents (§9)* |
| row 16a's census | `E219`'s form at phase 44 (`:248`, `:787-797`) | `ur-census` reads crypto extents and the arc's ports alone (`lib/evidence/user-refusal.chiral:57-58`, `:175`) against an allowed set by prefix (`:45-49`); `evidence/blob-owner` gives each symbol's owner over the whole blob (`:7-11`) | constrains: row 16a is a census of every extent, in this gate's judge over `evidence/blob-owner`. E219's module is unchanged |
| requirement 5 | not in the row's `req` (`2, 8`) | `records/author-calls.md:715` holds every kernel a target links to zero allocation per added block under both survivors (a) and (g). The counter exists (`lib/ports/process.port:36`). The prelude holds no indexed byte write (grep for `bset`, `bput`, `bytes-set`, `bmake` over `lib/prelude/`, 2026-10-14) | constrains: R5a measures the absorb loop at an output of fixed length; R5b, the plaintext loop with the output's own bytes outside, waits on the output's form (`crypto-primitives/K57`, `K58`, from `memory-discipline/M4`). ⚑ *2026-10-15, CP-64: R5a's 0 has two accounts beside the core's, E205's permutation and `E251`'s constructions, 208 B a `KeccakSt` (`docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:30`, `:125`); the zero is the cell remedy's, `emitted-speed/X1` to `X3`, under `crypto-primitives/K20`'s law (§7, §8; read "`crypto-primitives/K20`'s" until the re-audit)* |
| the labels | E207's `DuplexUse` with `x-seal` at `TagLen` and a `d-commit` arm (`:253`, `:366`) | E207's SPEC is `audited`, unbuilt, its step 1 waiting on nothing (`docs/elements/specs/E207-domain-separator-SPEC.md:119`); its gate is the shell form (`:64`) that `records/author-calls.md:698` retires; the two arm changes are an owed revisit | constrains: steps 3 and 4 wait on E207 built with that revisit ⚑ *2026-11-22, CP-83, CP-88: the revisit landed and the SPEC was re-audited (`docs/elements/specs/E207-domain-separator-SPEC.md:6`): `x-seal (tlen TagLen)` and `d-commit` in `DeriveUse` at `0x45` (`:97-98`), twelve arms and sixteen strings (⚑ *2026-11-23, CP-113: eighteen arms and twenty-nine strings, `docs/elements/specs/E207-domain-separator-SPEC.md` §11, `:1211-1215`*); step 1 waits on no element and on the order holding the crypto lane (`:119`). Steps 3 to 5 wait on E207 built; read "with that revisit" until this line* |
| the length and the index | E212's `TagLen` and site table, E214's `KeyIx` (`:261`) | both minted and `design` in the ledger (`docs/elements/ledger.md:483`, `:485`), with no SPEC under `docs/elements/specs/` | constrains: steps 3 and 4 wait on both built ⚑ *2026-11-22, CP-88: both SPECs are audited (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md`, `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md`). E212's steps 2 to 4 wait on this SPEC's steps 3 and 4, so step 3 waits on E212 step 1 alone, the table and the floor; it waits on E214 steps 1 and 2, the key, its reader, `Wire`, the guarantee sum and `with-root` (§9)* |
| the token | `K30`'s linear token (`:254`) | `crypto-primitives/K30` is `designed`, `unminted` (`docs/arcs/crypto-primitives-arc.md:231`); `records/author-calls.md:682` and `:683` are now `ruled` | constrains: step 4 waits on K30's mint and build ⚑ *2026-11-23, CP-113: `K30` is `E414`, SPEC `audited` (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:6`); step 4 waits on its step 3, the keep and the reach, which lands after its steps 1 and 2 (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:137-141`, `:159-162`); the token, the receiving start and the cap are §11* |
| the duplex sites | `:696` open (Q19 at `:263`) | `records/author-calls.md:696` is `ruled` 2026-10-14: the duplex at every 8 B site, the lock seal, the vault at rest and every other 16 B site ⚑ *2026-11-22, CP-88: every other but the parcel's payload sealed end to end, which the row gives the ChaCha20-Poly1305 pair (`K58`); the duplex carries the parcel's 8 B per-hop check alone (`docs/banks/wire.md` Shard 7)* | agrees: the module is the same either way, as Q19 says |
| the build rule | outside the compiler's closure | `chirality_blob_file "lib:prog" prog/compiler.prog \| grep -c '(module crypto/'` prints 0 (probe, `e244-spec/`, 2026-10-14) | agrees: no generations owed; each step re-runs the count |
| the gate floor | E208's native judge (`:346`) | E205's form: front end builds, judge observes (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:130-134`); mutants by `edit` over a scratch `lib/` (`tools/test/gate-judge.sh:45-54`) under `JB_LIB` (`:96`) and `CHIRALITY_NO_CACHE=1` (`bin/chirality-resolve.sh:81`); an unchanged or empty mutant reads red (`prog/gate-shamir.chiral:641`), a survivor reads red (`:649`) | agrees |
| the phase | none | phase 45 is the last committed below 50 (`tools/test/run-tests.sh:400`); 46 is E243's, written at `:401` in the working tree and uncommitted; 47 is E245's (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:293`), 49 E247's (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:148`), 50 E248's, registered by `7c3b9a76`; E248's SPEC records 48 as this SPEC's (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:62`), and no other file claims it (grep, audit 2026-10-14) | agrees: 48, its line placed between 47 and 49 |
| pins | KEYAKLAKEKAT, KEYAKUNIT, KEYAKGEN, KEYAKSUPENC read at their lines | all tracked with `.meta` under `.planning/sources/`; E248's `pin-open` is its step 4, unbuilt (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:211`; step 1 built at `7c3b9a76`), its digest carried in each judge (`docs/arcs/parts/crypto-primitives-K24.md:216`) | constrains: rows 1 and 9 wait on E248 step 4, which E205 step 1N already waits on |

- **Constraints carried into §3:** the byte layer imported from `crypto/keccak-state` (`E251`, ⚑ *read `K67`'s home until 2026-10-15*);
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
row pins its whole red set: §4 names the row each mutant must turn red, the
build measures the set and pins it whole, and a set wider than §4's row is
pinned as measured and reported, never narrowed. A mutant that edits the
fixture, and not `lib/`, is an `edit` of a scratch copy of the fixture, the
form of E205 step 5 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:208`);
§4 marks each one. **Output size (PRB-118,
`records/lenses/problems.md:1658`).** A judge capturing a child's large stdout
grows past fork, so no child the judge runs prints more than a few hex lines:
the fixture prints each row's bytes and tags, never a transcript, and row 9
prints the one global tag. Resolved blobs reach the judge as file paths
written by the front end, never as a child's stdout (E219's form,
`tools/test/user-refusal.sh:62-65`); any output larger than a few lines goes
through `gj-write-path` (`lib/evidence/gate-judge.chiral:375`).

### Step 1: the core. Waits on E205 step 4, on E248, and on `E251`'s state map
- **Target:** new `lib/crypto/keyak-core.chiral`; new `tools/test/keyak.sh`,
  the fixture, `prog/gate-keyak.chiral`; one line in `tools/test/run-tests.sh`,
  `run_phase 48 "the keyed duplex, Lake Keyak (E244)"   keyak.sh`.
- **Change:** the constants `ky-rs` 168, `ky-ra` 192, `ky-c` 256, `ky-lk` 40,
  `ky-pi` 1, the round count `n12` (KEYAKV2:987, :561-565, :981). Piston
  `Crypt` (keystream read before the absorb, KEYAKV2:389), `Inject`, `Spark`,
  `GetTag` with its length coded into EOM (KEYAKV2:409-416), each over `E251`'s four defs as §7 maps them. The Engine's
  loops run to `ky-pi`, the SUV's diversification bytes `enc8(Π) ‖ enc8(i)`
  computed from it (KEYAKV2:517-518). Motorist's phases `ready`, `riding`,
  `failed`, the session a data type holding the state, a `KeccakSt`, in a quantity-1 field.
  The core start: lengths outside 0 or 16 to 32 B of key and 0 to 150 B of N
  refused at start; τ taken at start as 64 or 128 bits and refused otherwise,
  Motorist's session constant (KEYAKV2:659), so T(0) and every tag are τ/8 B
  and rows 1, 7 and 9 reach both lengths at the core; SUV `keypack(K, 40) ‖ N` (KEYAKINIT:47-51); forget knots
  after the SUV and before T(0) (KEYAKMOTOR:694-699); with the start-tag flag
  set, sealing returns T(0) and opening compares it and on a mismatch returns
  `failed` with no session (KEYAKMOTOR:670-674). Wrap and unwrap per message
  with the forget flag, the knot condition `(Π > 1) OR forget` (KEYAKV2:687);
  unwrap returns plaintext only on a matching tag (KEYAKV2:689).
- **Gate rows:** 1 (KEYAKLAKEKAT:23-35 at KEYAKSUPENC:31-33 and :51's flags),
  4 and 5 at the core, 7, 11, 15, row 8's first clause, R5a, R5p and R5a-map. Row 6
  is step 3's: at this step no module holds a label, so its mutant would edit
  nothing in `lib/`. Row 8's
  first clause: a fixture variant that unwraps on one session twice fails to
  load; its mutant drops the session's quantity-1 field to ω, and the variant
  loads. R5a: the fixture reads `heap-allocated` around a metadata-only wrap of
  N and of 2N blocks of 192 B and prints the delta, which the judge requires to
  be 0; sub-rows R5p, E205's permutation alone at N and 2N calls, and R5a-map, `E251`'s state calls alone at N and 2N blocks (§7),
  so a red R5a names its owner. Mutants: every mutant of design rows 1, 4, 5, 7, 11
  and 15 (`:329`, `:332-333`, `:335`, `:339`, `:343`), and for R5a a `bcat` of
  each block into an accumulator in the Inject loop, and for R5a-map M-R5MAP, a fixture mutant (§4, added at the re-audit, §8). R5a is red at first build on two accounts beside the
  core's: E205's permutation, R5p's figure, and `E251`'s constructions, 208 B a `KeccakSt`, three a metadata-only block (§7). The step
  reports R5a red with R5p's and R5a-map's figures and the residue, R5a's delta less both, which is the core's own and gates at exactly 0, either sign red (§7), with M-R5MAP its attribution mutant (§4); the
  expectation stays 0, `crypto-primitives/K20`'s law, reached by `emitted-speed/X1` to `X3` (§8; read "gates at 0" and "`crypto-primitives/K20`'s" until the re-audit). ⚑ *Read "R5a's 0 is unmeasured: if R5p shows E205's permutation allocating per call, R5a is red on E205's account, the step reports it with R5p's figure" until 2026-10-15, CP-64.*
- **Size:** L, about 240 module lines and 300 gate lines.
- **Waits on:** `E251` steps 1 and 2 built, and through them `E250` steps 1 to 3 and `E252`'s `range-guard` (§7);
  E205 steps 2 to 4, `KeccakSt` and `n12` (and through them E245, E247 and E248); E248 step 4
  for row 1's pin. ⚑ *Read "`crypto-primitives/K67`, the lane load and read, designed, minted and built" in place of `E251` until 2026-10-15, CP-64.*

### Step 2: row 9, KEYAKUNIT's global tag. Waits on step 1
- **Target:** the fixture and `prog/gate-keyak.chiral` only.
- **Change:** in the fixture, KEYAKUNIT:31-37's byte function, KEYAKGEN's four
  loops at mode 0 (`:466-548`), loop 1's metadata and plaintext the literals
  `ABC` and `DEF` (`:474`), the global a second core session under a 0 B key
  and nonce with both start flags false (`:463`), absorbing each start tag,
  ciphertext and tag as the metadata of an empty wrap (`:56-62`, `:429-430`),
  its tag that of one last empty wrap (`:551`). The judge compares the 16 B
  tag with KEYAKUNIT:146 read through `pin-open`.
- **Gate rows:** 9, with every mutant of design row 9 (`:337`). Row 1's
  module mutants are not run again: each one's red set gains 9 from this step.
  The start's forget ignored is one mutant, red at 9 and 11, run once. The
  start tags left out of the global session edits the fixture, not `lib/`;
  the other row 9 mutants edit `crypto/keyak-core`.
- **Run cost.** FD-132 counts 2672 sessions and 5064 messages per pass
  (`records/findings.md:4358`). `heap-allocated` reads a bump arena
  (`lib/ports/process.port:20`), so before the row runs the step states R5p's
  per-call figure times the pass's permutation count, and the fixture's
  arena use, beside it.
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
  output indexed under E214's key term and its label (Q17) ⚑ *2026-11-22, CP-88: as `(DuplexOut i u)`, `name`'s output `(DuplexOut i x-name)`; the two exits, the 16 B floor, check 8 and the compare land here (§9)*. The start-tag and
  forget flags passed false.
- **Gate rows:** 10 at `tag`'s framing; 2 at these two entries; 17, 18 and 19 (§9, ⚑ *added 2026-11-22, CP-88*); 6, moved
  here from step 1. Row 6 runs at the core: the fixture builds two Ns under
  one value and two labels through this module's framing def, starts two core
  sessions on them, and compares their first keystream blocks; its mutant puts
  the label into the framing's metadata and leaves N the value alone (P1), so
  the two Ns match. Row 2's
  negative program hands `tag` a rate argument and fails to load; its positive
  twin loads; its mutant gives `tag` that parameter, and the negative program
  loads. Under that mutant the base fixture's own `tag` call no longer loads,
  so its red set is row 2 and every row the fixture prints, pinned whole.
- **Size:** M, about 50 module lines and 90 gate lines.
- **Waits on:** step 1; E207 built with its revisit (`x-seal` at `TagLen`,
  the `d-commit` arm); E212 and E214, each owing its SPEC and build. ⚑ *2026-11-22, CP-88: step 1; E207 built, its revisit landed (CP-83); E212 step 1 built, the table and the floor, since E212's steps 2 to 4 wait on this SPEC's steps 3 and 4 and a wait on E212 whole is a cycle; E214 steps 1 and 2 built, and through step 2 `E216`'s `Node` (§9).* ⚑ *SPEC re-audit 2026-11-22: also, if `E214` step 5 has landed first, `E214`'s census reading the receive exit through `Maybe`, with C6's two rows in this step's commit (§9 item 5); and, for row 19's census half, PRB-235's fix (§9 item 1, Extents).*

### Step 4: the token entries. Waits on step 3, K30, and `records/author-calls.md:738`
- **Target:** `lib/crypto/keyak.chiral`; the fixture and judge.
- **Change:** `start` (32 B key, token, label) to a session, `wrap`, `unwrap`, ⚑ *2026-11-23, CP-113: `start` takes `(Key i)`, `(1 n (NonceTok i nm-duplex))` and the label at run time and returns the session beside the token's 8 B `v` (§11 item 1); `unwrap` runs on a receiving session alone, from `recv-start`, which takes the received `v` and `(1 f (FailCap i nm-duplex))` (§11 item 2); `open` and `open-committed` take the cap; every token entry returns `v`*
  `end`; `seal` and `open` as one-message sessions; `keystream` as the wrap of
  `n` zero bytes under `x-keystream` (Q16); `wrap-key` as `seal` of a 32 B key
  under `x-wrap` at τ 128. Forget false everywhere. The start-tag flag of
  `seal`, `open` and the session pair is `:738`'s, written once as a module
  constant of `crypto/keyak` when the call rules.
- **Gate rows:** 3, 4 and 10 at the entries; row 2 extended to every entry;
  row 8's second clause, a second session from one token fails to load. ⚑ *2026-11-23, CP-113: and rows 20 to 22, the cap, the receiving session and the two indices (§11 item 9)*
  Under `:738` (a), row 3 runs the first fragment at `Rs − 16` (KEYAKV2:799)
  and row 4 gains a flipped T(0) refused at start (`:761-767`).
- **Size:** M, about 70 module lines and 130 gate lines.
- **Waits on:** step 3; `crypto-primitives/K30` minted and built; ⚑ *2026-11-23, CP-113: `E414` step 3 built, after its steps 1 and 2 (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:137-141`); `E207` built gives `nm-duplex` through step 3's wait (§11 item 1)*
  `records/author-calls.md:738`. ⚑ *SPEC re-audit 2026-11-22: and `records/author-calls.md:831`, since this step lands `end` and its name is open there (§9 item 2).*

### Step 5: the committing pair. Waits on step 4, and on E206 step 5
- **Target:** `lib/crypto/keyak.chiral`; the fixture and judge.
- **Change:** `seal-committed` writes `derive(d-commit, K, enc(u) ‖ v)` read ⚑ *2026-11-23, CP-113: `K` is `key-bytes`' `Bytes32`, passed to `derive` with no parse, and the 32 B block is `b32-bytes` of `derive`'s `Bytes32` result (`docs/arcs/parts/crypto-primitives-K35.md:1099`; §11 item 4)*
  to 32 B before the cryptogram; `open-committed` recomputes it and refuses
  on a mismatch, naming the commitment, before any session starts (Q14 at
  `:258`). The start-tag flag false. The fixture computes the reference block
  by calling `derive` itself over the framing written in the fixture source.
- **Gate rows:** 12, 13 and 14, with their mutants (`:340-342`).
- **Size:** S, about 30 module lines and 80 gate lines.
- **Waits on:** step 4; E206 step 5's `derive`, behind E206's refusal on GAP-28
  (`enforcement/N54`) and PRB-112 (`enforcement/N53`); E207's `d-commit` arm. ⚑ *2026-11-22, CP-87, CP-88: E206's SPEC reads `draft`, refusal 1 discharged by `E242` and refusal 2 a named wait on `N53` (`E331`), `N54` and `N91`; `d-commit` is in E207's step 1. This step also waits on the clash of top-level names with E206 (§9): E206 renaming its `start`, and the answer to FLAG A on `end` (`records/author-calls.md:831`).*

### Step 6: row 16a, the census. Waits on step 1, and is held for F2
- **Target:** `prog/gate-keyak.chiral` and the front end only.
- **Change:** over each live root's resolved blob, every extent whose key is
  outside `crypto/keyak-core` itself, `crypto/keyak` and the E244 fixture
  roots (the base fixture and its variants) ⚑ *read since 2026-11-22 (CP-88, §9): the keyed fixture module under `tools/test/samples/e244/`, never a root, since every root is `<root>`; the positive half below reads the same*, and that references a
  symbol `evidence/blob-owner` assigns to `crypto/keyak-core`, is a refusal
  naming module, symbol and owner. The roots are the ones E219's front end
  enumerates (`tools/test/user-refusal.sh:11-13`, `:62`). **This row is the session's
  reading of the §9 audit's F2, held for the author's batch** (`:787-797`): it
  convicts the tree's own modules and stands in for no load-time refusal.
- **Gate rows:** 16a, two halves. Its positive half: every live root passes,
  `crypto/keyak-core`'s own extents, `crypto/keyak` and the E244 fixture roots
  among them. Its negative half: a root under `tools/test/samples/e244/`,
  outside E219's live globs, whose product module calls the core under a 0 B
  key, is refused by name. Mutant M16a: the judge copied with the census's
  owner test removed, its inputs baked and built by the front end, and run
  whole by the base judge, the mutant-judge form of
  `tools/test/gate-judge.sh:17-21` and `prog/gate-user-refusal.chiral:13`,
  `:29`. It passes the negative root, so its red set is 16a alone; an empty
  set reads red as a survivor (`prog/gate-shamir.chiral:649`).
- **Size:** S, about 70 judge lines.
- **Waits on:** step 1, and the author's answer to F2 ⚑ *(SPEC re-audit 2026-11-22: and PRB-235's fix, §9 item 1, Extents)*. Under the other
  answer, waiting for the load-time refusal alone, this step is dropped and
  row 16 stands alone.

### Step 7: row 16, the load-time boundary. Waits on N53, N54 and the importer refusal
- **Target:** the front end and judge only.
- **Change:** a product module importing or naming `crypto/keyak-core` fails
  to load, its diagnostic named; the fixture roots and `crypto/keyak` load. ⚑ *2026-11-22, CP-88: in `E206` check 7e's form, three negatives and two twins (§9); read "the fixture roots" as the keyed fixture module the list names.*
- **Gate rows:** 16 (`:344`); row 8's third clause, a session built outside
  `crypto/keyak-core` fails to load.
- **Size:** S, about 40 gate lines.
- **Waits on:** `enforcement/N53`, `enforcement/N54`, and the importer refusal
  no row holds (§5). ⚑ *2026-11-22: the importer refusal is `enforcement/N91` (`docs/arcs/enforcement-arc.md:1698`, `open`, no design), E244 named a consumer.* ⚑ *SPEC re-audit 2026-11-22: and `N91` closing the fixture door, a root identity or a refusal by resolution (§9 item 6).*

## 4. Conformance gate

| row | lands at step | mutant run |
|---|---|---|
| 1, KEYAKLAKEKAT at the core | 1 | `Rs` 136; `n24`; the diversification bytes dropped; Π 2; keystream after the absorb; the keypack length byte; a start tag with the flag false; a knot at start with forget false |
| 2, no entry takes a parameter | 3, 4 | an entry taking one, so the negative program loads |
| 3, `open ∘ seal` at 0, 1, 167, 168, 169, 191, 192, 193, 400 B | 4 | a law; its mutants are rows 4 and 5 |
| 4, a flipped bit refuses with no plaintext | 1, 4 | unwrap returning plaintext on a failed tag |
| 5, the session sequence | 1 | a fresh session per message |
| 6, label separation at the core, N from `crypto/keyak`'s framing | 3 | the label moved from N into metadata (P1), in `crypto/keyak`'s framing def |
| 7, tag lengths independent | 1 | τ fixed at 128 and truncated |
| 8, linearity | 1, 4, 7 | the session's field at ω (step 1); a token spent twice (step 4); a session built outside the module (step 7) |
| 9, KEYAKUNIT:146 by KEYAKGEN at mode 0 | 2 | row 1's module mutants, not rerun, their red sets gaining 9; start tags left out of the global session (a fixture mutant); the start's forget ignored (one mutant with row 11's, red at 9 and 11); the knot after T(0); T(0)'s 16 B left as keystream; a 0 B key refused |
| 10, entry framing | 3, 4 | `v` before `enc(u)`; the keypack at 36; the label omitted |
| 11, the knot at Π = 1 | 1 | MakeKnot a no-op; the condition `Π > 1` alone; the start's forget ignored (row 9's too) |
| 12, the commitment's framing | 5 | N dropped; `enc(u)` dropped; `d-link` for `d-commit`; the block at 16 B |
| 13, a flipped block refuses by name | 5 | the block's check skipped |
| 14, another key refuses at the commitment | 5 | the block computed without the key |
| 15, T(0) checked at start | 1 | the compare skipped; the compare left to the first unwrap |
| 16, the load-time boundary | 7 | a product module calling the core loads ⚑ *rows 16 in 7e's form and 17 to 19 are §9's table, 2026-11-22* |
| 16a, the census (F2, the session's reading), held for F2 | 6 | M16a, the judge copy with the owner test removed, which passes a product module calling the core; red at 16a alone |
| R5a, zero per added absorbed block; red on E205's and `E251`'s accounts until `emitted-speed/X1` to `X3`, counted in `K20`'s form once `K20` lands, its residue, the core's own, gating at exactly 0 (§7). ⚑ *Read "zero per added absorbed block" alone until 2026-10-15, CP-64; read "red until `K20`" and "gating at 0" until the re-audit (§8)* | 1 | a `bcat` per block in the Inject loop, red at the residue |
| R5p, E205's permutation alone at N and 2N calls | 1 | none: an attribution row naming R5a's owner, declared with no mutant and its reason stated (`records/author-calls.md:550`) |
| R5a-map, `E251`'s state calls alone at N and 2N blocks, in the core's order for a metadata-only block (§7) | 1 | M-R5MAP, a fixture mutant in E205 step 5's form (§3's opening): the replay makes a fourth call, a second Inject End, so R5a-map reads 832 B and the residue −208 B, red at R5a's residue; the figure by form three `KeccakSt` constructions a block, 624 B, at `E251`'s G9 bar (A-XI, A-XB at A-ST). ⚑ *Read "none: an attribution row as R5p is" until the re-audit (§8)* |
| R5b, zero per added plaintext block, the output's bytes outside | after the output's form | a copy of the output per block |

- **Baseline:** no `lib/crypto/keyak-core.chiral`, `lib/crypto/keyak.chiral`, `tools/test/keyak.sh`
  or `prog/gate-keyak.chiral`; phase 48 unregistered. Phases 31, 38, 41 to 46 and 50 are untouched.
- **Expected:** after each step, its rows print `ok` and each mutant it names
  is killed on its pinned red set. Rows 16 and R5b are declared and count
  toward the gate only once they run, as rows 8 and 2 did in the design
  (`:754-759`); R5a runs from step 1 and counts once `K20` lands, in `K20`'s form, the figure pinned exact with 0 the stated target (`docs/arcs/parts/crypto-primitives-K20.md:205`), its residue gating until then (§7; read "its zero counts once `K20` lands" until the re-audit, §8). Row 16a lands only on the author's answer to F2. No row
  claims a load-time refusal before step 7.
- **Named phase:** 48, "the keyed duplex, Lake Keyak (E244)", `keyak.sh`.
- **Mutant:** each row's, built by the front end's `edit` over a scratch `lib/`
  under `JB_LIB` and `CHIRALITY_NO_CACHE=1`, run by the judge through `gj-run`;
  an edit that matches more than once or changes nothing is refused
  (`tools/test/gate-judge.sh:45-54`), and a mutant whose red set is empty reads
  red as a survivor (`prog/gate-shamir.chiral:649`).
- **Done when:** `prog/gate-keyak.chiral`'s `gj-tally` exits 0 through
  `tools/test/keyak.sh` with every row of the steps built `ok`, R5a as Expected reads it, and every named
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
  output's form (`K57`, `K58`, `memory-discipline/M4`); R5a's zero until `emitted-speed/X1` to `X3`, under `crypto-primitives/K20`'s law (§7; read "until `crypto-primitives/K20`" until the re-audit, §8).
- **Needed and minted, unbuilt:** the Keccak state map that E206 and this module both import, `E251` (`crypto-primitives/K73`, SPEC audited),
  over `E250` (`K67`, SPEC audited) and `E252` (`K74`, SPEC drafted); step 1 waits on them (§2, §7). ⚑ *Read "Needed and rostered, unminted: the Keccak lane load
  and read ..., `crypto-primitives/K67` (`docs/arcs/crypto-primitives-arc.md:1345`), `open`" until 2026-10-15, CP-64.*
- **Needed and unrostered:**
  - the importer refusal for `crypto/keyak-core`, which `crypto-primitives/K72`
    owes for `records/author-calls.md:674`'s inverse module too ⚑ *rostered 2026-11-22 as `enforcement/N91`, E244 a consumer*
    (`docs/arcs/crypto-primitives-arc.md:1407`);
  - the local XKCP build at `a41913e` behind row 9 (step 2).
- **Owed revisits** (from the design, `:366`): E207 for `x-seal`'s `TagLen` and
  the `d-commit` arm; E212's site row ⚑ *both done 2026-11-22, CP-83 and CP-81*; `K23` for P3; `K36` (E214) for the
  commitment's released output; `key-custody/KC14` for the lock sites; the
  catalog row at `docs/elements/catalog.md:675` (`:806-809`).
- **Follow-on:** E205, E206, E207, E212, E214, E245, E247, E248, E250, E251, E252;
  `crypto-primitives/K20`, `K30`; `emitted-speed/X1` to `X3`; `enforcement/N53`, `N54`; ⚑ *added 2026-11-22: `enforcement/N91`, `E216`, `crypto-primitives/K6`.* ⚑ *Read "`K67`" for E250 to E252 until 2026-10-15; `emitted-speed/X1` to `X3` added at the re-audit (§8).*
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
    `crypto/keyak-core` itself, `crypto/keyak` and the fixture roots. Owed: a
    `revisit` of the design's Q4 wording.
  - **FLAG 2.** Row 16a is the session's reading of F2 (`:787-797`), specced
    as the audit read it and held for the author's batch.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/parts/crypto-primitives-K19]],
  [[elements/specs/E205-keccak-p-1600-nr-five-SPEC]],
  [[elements/specs/E206-keccak-sponge-SPEC]],
  [[elements/specs/E207-domain-separator-SPEC]],
  [[elements/specs/E219-user-naming-refusal-no-crypto-SPEC]], [[elements/specs/E251-keccak-state-map-keccak-f-SPEC]].

## 6. SPEC audit, 2026-10-14

Run by `pipeline-audit` at SPEC level on the bundle
`python3 tools/pack/pack.py E244 --audit spec`, at `c45780f0`. Verdict:
**PASS**, no blocking FLAG. The flip, `--mark audited`, is left to the
dispatching session. Every step but the core's waits on an element or a call;
a step that waits is specced and held, and that is no defect at this gate.

**Per step.**
- **Step 1: PASS**, waiting on E205 step 4 and `crypto-primitives/K67`. It
  stands apart from `records/author-calls.md:738`: the core takes both flags,
  and only the entries' constant waits on that call. Three fixes. The lane
  load has a roster row: `K67` (`docs/arcs/crypto-primitives-arc.md:1345`),
  *"First consumer"* E206's byte layer, *"then every module that absorbs
  bytes into the state"*, placed beneath the permutation (`:1371-1372`). The
  draft called that home unrostered. So E244 does not rely on E206's blocked
  step 1, and it builds no copy of the load. The core start now takes τ:
  rows 1, 7 and 9 run 8 and 16 B tags at the core, and Motorist holds τ as a
  session constant (KEYAKV2:659), but the draft's inputs had no tag length.
  Row 6 moves to step 3: at step 1 no module holds a label, so "the label
  moved from N into metadata" would edit nothing in `lib/`, which is check 4's
  defect.
- **Step 2: PASS**, waiting on step 1. Row 9's mutants: row 1's module
  mutants are not rerun, and their red sets gain 9. "Forget at start ignored"
  appeared under rows 9 and 11 as one edit, and now runs once, red at both.
  "Start tags left out of the global session" edits the fixture and is marked
  so. The rule that a red row 9 is no module defect until a local XKCP build
  at `a41913e` under `UT_OUTPUT` stands as drafted (KEYAKGEN:456-458; FD-132
  §6, §8). The run cost is added: `heap-allocated` reads a bump arena
  (`lib/ports/process.port:20`), and FD-132's pass is 2672 sessions.
- **Step 3: PASS**, waiting on E207 with its revisit, E212 and E214. Row 6
  runs here at the core, over N built by `crypto/keyak`'s framing def. Row 2's
  mutant changes `tag`'s arity, so the base fixture no longer loads, and its
  red set is now stated as row 2 and every fixture row.
- **Step 4: PASS, held** on `crypto-primitives/K30` (⚑ *`E414` since 2026-11-23, §11*) and on
  `records/author-calls.md:738`. The start-tag constant is written once when
  the call rules, and option (a)'s row changes are listed, so the hold is
  clear.
- **Step 5: PASS, held** on step 4 and on E206 step 5's `derive`. It
  inherits `:738` through step 4 though its own flag is false either way; the
  token is the wait that binds it.
- **Step 6: PASS, held for F2.** The draft said it waited on step 1 alone,
  while its own body held it for the author's batch; the heading, the opening
  and "Waits on" now agree. Its allowed set missed `crypto/keyak-core`'s own
  extents, which reference core-owned names on every line, so the census as
  drafted refused the core itself; fixed. Its mutant text read as a survivor
  ("reads every row green and is red as a survivor"). It is now M16a, a judge
  copy with the owner test removed, run whole by the base judge in the form
  of `tools/test/gate-judge.sh:17-21` and `prog/gate-user-refusal.chiral:13`,
  red at 16a alone. No row claims a load-time refusal: 16a "stands in for no
  load-time refusal", and row 16 is step 7's, declared.
- **Step 7: PASS, held** on `enforcement/N53`, `N54` and the importer refusal
  no row holds.

**The charter.**
1. **Citation truth.** Checked at their lines: E205's step headings
   (`:161`, `:164`, `:180`, `:191`) and harness (`:130-134`); E206 `:6`,
   `:74`, `:99-104`, `:143`; E245 C8 (`:161`); PRB-113 FIXED
   (`records/lenses/problems.md:1588-1590`); GAP-28 (`records/lenses/gaps.md:394`);
   N53 and N54 (`docs/arcs/enforcement-arc.md:607-608`); the floor
   (`docs/arcs/parts/enforcement-N10.md:222`, `prog/gate-shamir.chiral:17`,
   `:641`, `:649`, `tools/test/gate-judge.sh:45-54`, `:96`,
   `bin/chirality-resolve.sh:81`); E219's census (`lib/evidence/user-refusal.chiral:7-11`,
   `:45-49`, `:57-58`, `:144-155`, `:175`; `tools/test/user-refusal.sh:11-13`,
   `:62`); every KEYAKV2, KEYAKINIT, KEYAKMOTOR, KEYAKLAKEKAT, KEYAKSUPENC,
   KEYAKUNIT and KEYAKGEN line §3 cites. Five were wrong and are fixed. E207's
   shell gate is `:64`, not `:65`. The bare `:698` was meant as
   `records/author-calls.md:698`, but by this SPEC's convention it read as a
   line of E207's SPEC. The same holds for the bare `:674`, meant as
   `records/author-calls.md:674`, which would have read as a line of the arc.
   The phase row was stale: E248 registered 50 at `7c3b9a76`, and 46 is
   uncommitted in the working tree. `pin-open` is E248's step 4
   (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:211`), not the
   element as a whole.
2. **Code-forces honesty.** Every target cited in §2 was opened. The one
   misreport was the byte layer's home (step 1 above). FLAG 1 is reported as
   the floor forcing it, not re-decided: the design's Q4 names *"a judge under
   `lib/evidence/`"* as the core's caller, and no native judge imports what
   it judges.
3. **Plan sizing.** Each step is one commit. Every step that touches `lib/`
   states the closure count at 0, so no generation is owed.
4. **Gate soundness.** Every mutant now names the row it must turn red, each
   on a target a front end edits. Red sets are pinned whole at build, a wider
   set pinned as measured and reported (§3 opening), in E205 step 1N's form.
   R5p has no mutant and is declared as such (`records/author-calls.md:550`).
   **PRB-118** (`records/lenses/problems.md:1658`): no drafted row's child
   prints more than a few hex lines, and the census's blobs reach the judge
   as paths, in E219's form. A sentence now holds every child to that, so
   no row meets it. The one large-output risk would be a transcript printed
   for row 9, and the step forbids it.
5. **Residue.** Every `E#` named is minted (E205 to E207, E212, E214, E219,
   E242, E245, E247, E248). `K67`, `K30`, `K72`, `N53` and `N54` are roster
   rows.

**FLAGs (author tier).** None blocking.
- FLAG 1 stands as drafted, non-blocking: a `revisit` of the design's Q4
  wording, the allowed set read as `crypto/keyak-core`, `crypto/keyak` and
  the fixture roots. That revisit should also add τ to Q4's list of core
  inputs.
- FLAG 2 is F2 (design `:787-797`), held for the author's batch. It holds
  step 6 alone.

**Notes, not fixes.**
- R5a's 0 is unmeasured. If E205's 25-lane `St` allocates on every call, R5a
  is red on E205's account, and R5p names it. Step 1 then reports the red and
  leaves the expectation where it is. E205 holds no allocation row. ⚑ *2026-10-15, CP-64: measured by form, a `KeccakSt` construction allocates 208 B (`docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:202-206`), so R5a is red on E205's account and on `E251`'s; §7 states the report.*
- E206 stays `blocked` on GAP-28, the same gap this SPEC builds around by
  convention, with row 8's third clause waiting (§2). That makes it a trigger
  for E206's owed revisit, outside this surface.

**Prior art.** Motorist's start and flags as XKCP builds them (KEYAKMOTOR:688-703,
KEYAKSUPENC:31-33), the generator's global tag (FD-132), and T(0) (FD-133). For
the census the precedent is the tree's own E219, and for a judge-copy mutant
E208's M-T and E219's MU rows. No external query was run: the design's pins
cover every fork this audit met.

**Owed outside this file.** A `revisit` of `docs/arcs/parts/crypto-primitives-K19.md`
Q4 for FLAG 1 and τ. The catalog row at `docs/elements/catalog.md:675` lists
the core's inputs without τ. `crypto-primitives/K67`'s design should name E244
as a consumer beside E206.

**Next step.** `python3 tools/pack/pack.py E244 --mark audited` by the
dispatching session. Implementation starts at step 1 once E205 step 4 and
`K67` land. ⚑ *`K67`'s place in that wait is `E251`'s since 2026-10-15 (§7).*

## 7. The core over the state map

`E251`'s SPEC is audited (`docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:18`,
`:182-190`). `crypto/keyak-core` imports `prelude/prelude`, `crypto/keccak-p` and
`crypto/keccak-state`. Its state is E205's `KeccakSt`, held in the session's
quantity-1 field, and every access to it is one of `E251`'s four defs or E205's
`keccak-p` at `n12`. The core builds the zero state once at start, `keccak-st`
over 25 zero lanes, and otherwise neither builds nor cases a `KeccakSt`, so it
states no byte position of the map. A read's `KsOut` is cased for its bytes and
its state.

**The map.** Π is 1, Rs 168 and Ra 192, so EOM, Crypt End, Inject Start and
Inject End are bytes 192 to 195 (KEYAKV2:383; KEYAKMOTOR:18, :22-25). ωC is 0 or the
last tag's ℓ (KEYAKV2:416; KEYAKMOTOR:351), ωI is 0 or Rs (KEYAKV2:396;
KEYAKMOTOR:464-472), and `io` and `ao` are the core's offsets into the input and
the metadata.

| Piston step | KEYAKV2 | XKCP's Motorist | the core's call |
|---|---|---|---|
| Crypt, wrap | `O ← s[ωC] ⊕ x`, `s[ωC] ← s[ωC] ⊕ x` (`:389`, `:393`) | `AddBytes` then `ExtractBytes` (KEYAKMOTOR:367-368) | `(ks-out-xor s I io ωC n)` for the ciphertext, then `(ks-xor-in s I io ωC n)` of the input, `n` `min(Rs − ωC, left)`. XKCP's order, absorb then read, gives the same bytes and state (`E251` SPEC:82) |
| Crypt, unwrap | `O ← s[ωC] ⊕ x`, `s[ωC] ← x` (`:389`, `:391`) | `ExtractAndAddBytes` then `AddBytes` of `O` (KEYAKMOTOR:396-397) | `(ks-out-xor s I io ωC n)` for the plaintext, then `(ks-xor-in s O 0 ωC n)` of the output: `s ⊕ O` is `x`, the overwrite written as an XOR |
| Crypt End | `s[Crypt End] ⊕= enc8(ωC)` (`:395`) | `AddByte` at `OffsetCryptEnd` (KEYAKMOTOR:378, :407, :432) | `(ks-xor-byte s 193 ωC)` |
| Inject Start | `s[Inject Start] ⊕= enc8(ωI)` (`:399`) | `AddByte` at `OffsetInjectStart`, at ωI = Rs alone (KEYAKMOTOR:464-475) | `(ks-xor-byte s 194 ωI)`, at either ωI |
| Inject | `s[ωI] ⊕= X` while ωI < Ra (`:400-402`) | `AddBytes` at `offsetInject` (KEYAKMOTOR:488) | `(ks-xor-in s A ao ωI m)`, `m` `min(Ra − ωI, left)` |
| Inject End | `s[Inject End] ⊕= enc8(ωI)` (`:403`) | `AddByte` at `OffsetInjectEnd`, skipped at ωI = 0 (KEYAKMOTOR:497, :516-520) | `(ks-xor-byte s 195 ωI)` |
| Spark | `s ← f(s)` (`:406-407`) | `State_Permute` (KEYAKMOTOR:176) | E205's `keccak-p` at `n12`; no `E251` call |
| GetTag, EOM | `s[EOM] ⊕= enc8(ℓ)`, 255 at ℓ = 0 (`:410-413`) | `AddByte` at `OffsetEOM`, `0xFF` at 0 (KEYAKMOTOR:158-160) | `(ks-xor-byte s 192 e)`, `e` ℓ or 255, then Spark |
| GetTag, read | `T ← s[0, ℓ)` (`:415`) | `ExtractBytes` from 0 (KEYAKMOTOR:630) | `(ks-out s 0 ℓ)`: τ/8 B for a tag and T(0), c′/8 = 32 B for a knot (KEYAKV2:694), 0 at a start with the start-tag flag false (KEYAKV2:699-700; KEYAKMOTOR:657-660), a read of nothing the core may skip |

The SUV and a knot's chaining value enter by InjectCollective
(KEYAKV2:511-522, :694-695), whose Piston step is the Inject row with Spark
between blocks, so start and every knot reach the state through the same calls.

**The frame bytes at every value.** XKCP writes Inject Start only at ωI = Rs
and skips an Inject End of 0 (KEYAKMOTOR:464-475, :516, *"Optimization: don't xor
zeroes"*), since `enc8(0)` XORs nothing. The core writes each frame byte as
KEYAKV2:395-403 writes it, at every value. The bytes and the state agree either
way, and the elision would put a branch on ωI to save one construction, a cost
`emitted-speed/X1` to `X3` remove for every call. R5a-map counts the calls as made. ⚑ *Re-audit (§8): no output byte or tag can show the choice, since XOR with 0 is the identity, and ωI is public, set by whether the message carries plaintext; it shows in R5a-map alone, whose metadata-only block's Inject Start at ωI = 0 is the one call elided, 208 B of its 624, and in an empty Inject, where XKCP elides both frame bytes. Read "`crypto-primitives/K20` removes" until the re-audit.*

**The bounds.** Each call enters through `E252`'s `range-guard`, on the state
range against 200 and, in `ks-xor-in` and `ks-out-xor`, on the source range
against `(blen src)` (`E251` SPEC:18). The core's ranges sit inside both: Crypt
`[ωC, ωC + n)` within `[0, Rs)`, Inject `[ωI, ωI + m)` within `[0, Ra)`, the
frame bytes at 192 to 195, a read `[0, ℓ)` with ℓ at most 32, and each source
range the core's own walk over its input, `io + n` and `ao + m` at most its
length. ⚑ *Re-audit (§8), the edges: Crypt ends at most at Rs, 168, and runs only while the input has more, so `n` is at least 1; Inject ends at most at Ra, 192, from 168 after a Crypt; the knot's read is `[0, 32)`; an Inject with no metadata left calls `ks-xor-in` at `m` 0 from `ao` = `(blen A)`, and a start without its tag reads at ℓ 0, both inside `E252`'s `0 ≤ len`, `pos + len ≤ lim` (`E252` SPEC:10) and `E251`'s G8i at `len` 0 (`E251` SPEC:120); the unwrap's source `O` is the read's own `n` bytes from 0.* Every frame value is below 256 (KEYAKV2:378, Ra < 248), so
`ks-xor-byte`'s low-byte mask changes none. A guard that ends inside the core is
the core's defect, ending through `E176`'s routine. The guard's edges are
`E251`'s G8 and `E252`'s gate, and no row here repeats them.

**R5a's accounts.** R5a's block is 192 B of metadata alone, so it runs Inject
and no Crypt (KEYAKV2:501-506, Crypt only while the input has more, Spark while either has more), then Spark:
three `E251` calls, Inject Start, the absorb from 0 for 192 and Inject End, and
one permutation. Each `E251` call that returns a state builds one `KeccakSt`,
208 B by form (`lib/lowering/x64/mach.chiral:517`; `E251` SPEC:30, `:125`,
`:202-206`). The block loop threads the `KeccakSt` and its offsets as arguments
and rebuilds the session once per message, so no construction of the core's own
lands per block. ⚑ *Re-audit (§8): this holds on two conditions the core keeps. Spark's argument is always the `KeccakSt` the `E251` call before it returns, Inject End's or EOM's, never a quantity-1 binder, and the block loop takes its state at quantity ω; E205 step 4 states no quantity for `keccak-p`'s state (`docs/elements/specs/E206-keccak-sponge-SPEC.md:71`), and a quantity-1 field binder handed to a quantity-ω parameter is refused (`:70`), so a quantity-1 binder at Spark would cost a rebuild of the 25 lanes a block, the core's own, and the residue would read 208 B. R5p calls `keccak-p` as Spark does, on a state bound at quantity ω, and no `E251` call.* R5a's delta per added block then splits three ways: ⚑ *2026-10-15, CP-68: `keccak-p` takes its state at quantity 1 (E205 SPEC `:200`), so Spark loads directly on a quantity-1 binder and on an E251 result over one, and neither condition above is needed; R5p's per-call figure at `n12` matches E205's A12 pin.*

- **R5p**, E205's permutation, one call a block, its figure per call;
- **R5a-map**, `E251`'s share. The fixture reads `heap-allocated` around N and
  2N repetitions of one metadata-only block's three calls in the core's order,
  on a state no permutation touches. By form it is 3 × 208 = 624 B, each call at
  `E251`'s G9 bar, A-XI and A-XB at A-ST (`E251` SPEC:121, `:125`);
- **the residue**, R5a's delta less R5p's and R5a-map's, the core's own,
  expected 0.

A block that carries plaintext adds the Crypt pair and Crypt End: six
constructions and the Crypt read's 24 B `KsOut`, about 1,272 B (`E251`
SPEC:205-206), beside the read's own output bytes. That block is R5b's, whose
output form waits (§2).

**What step 1 reports.** At first build R5a is red. The step reports R5a's delta
per block, R5p's figure per call, R5a-map's per block, and the residue. The
residue gates: at 0 the core holds its share of requirement 5, and R5a's mutant,
a `bcat` per block, is red there. A residue other than 0 fails the step: above 0 it is this element's allocation,
below 0 an attribution row counting more than the core makes, which M-R5MAP shows the gate reads (§4) (⚑ *read "A residue above 0 is this element's defect and fails the step" until the re-audit, §8*). An R5a-map above 624 B is an allocation inside `E251`, a `Bytes`
that element's and a `Bits 64` value `E247`'s (`E251` SPEC:125). R5a's
expectation stays 0. The zero for E205's and `E251`'s shares is
the cell remedy's, `emitted-speed/X1` to `X3` (`docs/arcs/emitted-speed-arc.md:326-328`; `docs/arcs/parts/crypto-primitives-K20.md:206`), under `crypto-primitives/K20`'s law, unminted (`docs/arcs/crypto-primitives-arc.md:221`),
and R5a counts toward the gate once `K20` lands, in its form, the figure pinned exact with 0 the stated target (`K20.md:205`, §4). ⚑ *Read "`crypto-primitives/K20`'s, unminted (...), the backend's unboxing" until the re-audit (§8).*

**The waits.** Step 1 waits on `E251` steps 1 and 2 (`ks-xor-byte` and `ks-out`
at its step 1, `ks-xor-in` and `ks-out-xor` at its step 2, `E251` SPEC:61-85),
and through them on `E250` steps 1 to 3 and on `E252`, with `E176`'s routine
commit behind both (`E251` SPEC:59); on E205 steps 2 to 4, `KeccakSt`, the
steps and `n12`; and on E248 step 4 for row 1's pin. `E251`'s own waits, E245
steps 1 to 4, E247 steps 1 to 3 and E248 steps 2 and 4 (`E251` SPEC:62), come
with it.

**Prior art.** XKCP's Motorist reaches its state through the SnP calls alone
(KEYAKMOTOR:57-62, :113-122; FD-132, `records/findings.md:4358`), and the table
above reads each of its calls against KEYAKV2's Piston. One fork is this
tree's: XKCP's zero-XOR elision, which the core does not take. No external query
ran. The FD row `E251`'s decision 9 owes, HXXKCP's SnP surface and the
Motorist's calls read as the state map's surface, stays owed.

## 8. SPEC re-audit, 2026-10-15

`pipeline-audit` at SPEC level, bounded to the CP-64 revision onto `E251`:
`:40`, `:58-59`, `:64`, `:109-147`, `:279-298`, `:312-326`, `:452` and §7.
Bundle: `python3 tools/pack/pack.py E244 --audit spec`, read at `36137788`.
No probe ran. **Verdict: PASS**, every finding a FIX made in place, no FLAG.
No line moved: each fix rewrote text inside its own lines, and this section
is appended.

**§7's table against the Piston.** Every row holds at its cited lines.
Wrap: KEYAKV2:389, :393 give `O = s ⊕ x` and `s' = s ⊕ x = O`, so
`ks-out-xor` then `ks-xor-in` of the input is right, and XKCP's order
(KEYAKMOTOR:367-368) agrees. Unwrap: KEYAKV2:391 sets `s' = x`; with
`O = s ⊕ x`, `s ⊕ O = s ⊕ s ⊕ x = x`, so `ks-xor-in` of the output on the
state `ks-out-xor` returned unchanged is the overwrite, which is what XKCP
does (KEYAKMOTOR:396-397, `AddBytes` of `O`, not `OverwriteBytes`). Inject
starts at ωI 0 or Rs (KEYAKV2:384, :396, :404). Rs 168 and Ra 192 follow
from KEYAKV2:664, :668 at b 1600, W 64, c 256, and XKCP's `Ra` and `Rs`
(KEYAKMOTOR:18-19) agree, so the frame bytes are 192 to 195. The tag is
`ks-out` from 0 at 8 or 16 B, 32 B at a knot (c′, KEYAKV2:671, :694), all
within ℓ ≤ Rs (KEYAKV2:409; KEYAKMOTOR:621).

**Fixes.**
1. `:484`: the offsets are KEYAKMOTOR:22-25; `:18` gives `Ra` alone.
2. `:499`: GetTag's read also runs at ℓ 0, at a start without its tag
   (KEYAKV2:699-700; KEYAKMOTOR:657-660). The row named only 8, 16 and 32.
3. `:518`: the bounds' edges named. `m` reaches 0 at an Inject with no
   metadata left, and ℓ reaches 0 as in fix 2. Both pass `E252`'s guard, since
   `len` 0 with `pos + len ≤ lim` returns, and `E251`'s G8i runs `len` 0 at
   `pos` 200. Crypt's `n` is at least 1. The rest sit inside: Crypt at most
   to 168, Inject at most to 192, the knot `[0, 32)`, each source walk its own
   length.
4. `:524`: KEYAKV2:501-504 carries no Spark. The block's Spark is `:505-506`,
   so the cite is `:501-506`.
5. `:530`: the claim "no construction of the core's own lands per block"
   needed Spark's argument to be a returned state and not a quantity-1
   binder. E205 step 4 states no quantity for `keccak-p`'s state, which E206
   already found (`docs/elements/specs/E206-keccak-sponge-SPEC.md:71`). A
   quantity-1 field binder at a quantity-ω parameter is refused (`:70`), and
   the rebuild that gets around it would put 208 B a block into the residue
   and fail the step on E205's signature. The core keeps both conditions,
   and R5p calls `keccak-p` the way Spark does.
6. `:64`, `:143`, `:279`, `:289`, `:312`, `:326`, `:510`, `:552-553`: the zero
   for the constructions was attributed to `K20` as "the backend's unboxing".
   `K20`'s design gives `K20` the law and the gate, and sends the removal of
   cells from products to `emitted-speed/X1` to `X3`
   (`docs/arcs/parts/crypto-primitives-K20.md:206`; `docs/arcs/emitted-speed-arc.md:326-328`).
   Those rows now carry the zero, under `K20`'s law, and they join §5's
   follow-ons. R5a's count toward the gate after `K20` lands now reads in
   `K20`'s resolved form, the figure pinned exact with 0 as the stated target
   (`K20.md:205`).
7. `:142`, `:548-549`: the residue gated only one sign. A replay that counts
   more than the core makes drives the residue below 0, and under "above 0
   fails" it could cancel up to that much of the core's own allocation. The
   residue now gates at exactly 0, and a negative residue is an attribution
   defect.
8. `:140`, `:281`: R5a-map takes a mutant, M-R5MAP. It is a fixture edit in
   E205 step 5's form that adds a fourth call to the replay, and it is red at
   the residue at −208 B. A pure attribution row may go without a mutant
   under `records/author-calls.md:550`. R5a-map is not pure: the residue
   subtracts it, so a wrong replay passes silently unless some mutant shows
   the gate reads it. R5p is also subtracted. Fix 7's exact gate covers R5p
   over-counting, and R5p stays declared, with its stated reason.

**The zero-XOR elision.** This is not an author call. No output can show it:
XOR with `enc8(0)` is the identity, so the state and every later byte and
tag agree. ωI is public, fixed by whether the message carries plaintext, so a
branch on it leaks nothing. The choice shows only in allocation. A
metadata-only block's Inject Start at ωI 0 is the one call XKCP drops, which
is 208 B of R5a-map's 624 B. An empty Inject drops two. The core follows
KEYAKV2:395-403, the element's "as published", and the cost goes to
`emitted-speed/X1` to `X3`. `:510` now says so.

**R5a.** 624 B is right. With an empty input, KEYAKV2:502-504 runs no Crypt
and one Inject, and `:505-506` sparks while metadata remains. That gives
three `E251` calls a block (Inject Start, the 192 B absorb and Inject End),
each one 208 B `KeccakSt` (`E251` SPEC:30, :121, :125), plus one permutation.
The 1,272 B plaintext block checks too: six constructions, counting the
Inject absorb at `m` 0, plus a 24 B `KsOut`. The residue gate is an honest
gate and does not hide a pass. The `bcat` mutant shows it convicts the core's
own allocation, it now reads both signs, M-R5MAP shows it reads the
subtraction, and R5a itself is reported red and not counted until `K20`.
One share is gated nowhere: E205's permutation figure. `K20` decision 7 sends
the pin to E205 once steps 2 to 5 are built (`K20.md:209`), and E205 holds no
allocation row (`:450`).

**The waits.** These are the waits `E251` gives. Step 1 waits on E250
steps 1 and 2, and step 2 on E250 step 3 (`E251` SPEC:62, :75). `E252` and
E176's routine commit come in at `:59`. E205 steps 2 to 4 are the state, the
steps and `n12`. E248 step 4 is `pin-open` (E248 SPEC:211). `:145-147`
and §7's list agree with them.

**Citations.** Every cite in scope opens and carries its claim, apart from
fixes 1 and 4.

**Prior art.** XKCP's Motorist is the published contrast for the elision
(KEYAKMOTOR:464-476, :513-529). The pinned allocation figure follows `K20`'s
resolved decision 3 and phase 33's pinned figure, which it names. No external
query ran, since the pins in the tree settled every fork this audit met.

**Owed outside this file.**
- E205 step 4: give `keccak-p`'s state parameter a quantity, since E206 SPEC:71
  already asks, and add the permutation's allocation row that `K20.md:209`
  sends to E205.
- `E251` SPEC:125: "by unboxing under `crypto-primitives/K20`" should name
  `emitted-speed/X1` to `X3` under `K20`'s law.
- `docs/arcs/parts/crypto-primitives-K73.md:67`: E244's Crypt starts at ωC,
  the last tag's ℓ (KEYAKV2:416; KEYAKMOTOR:351), not at byte 0.
- `K20`'s design: name E244's R5a, R5p and R5a-map, and `E251`'s G9, as
  consumers of its law.

## 9. Revisit against the pre-implement wave, 2026-11-22

`revisit`, one trigger: the wave that amended or audited every element this
SPEC touches, carried by `records/crypto-primitives.md` CP-80 to CP-87 (`:733`
to `:802`) and recorded as CP-88. **Verdict: AMEND.** Shape A, P3 and K-com
stand. The keyed name joins step 3 with its exits, its floor, its check and
its compare; the waits narrow; one name moves on the sponge's side and one is
left for the author. Status `draft` until a bounded SPEC re-audit of this
section and the ⚑ lines it names. Lines 1 to 679 keep their numbers. In
this section a bare `:NNN` cites this SPEC unless its sentence names another
file (SPEC re-audit, 2026-11-22).

**Probes,** `bin/chirality run` at `f8f7df57`, sources in the session
scratchpad's `E244-revisit/`. `w1`, a receive exit generic in a label it takes
at run time, `(=> (0 i KeyIx) (w u DU) Bytes (Maybe (Ct i u)))`, reading the
length from `u`: 16 B at `x-name` accepted and 3 B refused, exit 115. `w2`, its
result at `x-tag` handed where `x-name` is required: `load: type mismatch`.
`w3`, the same over a `DuplexUse` with `TagLen`-bearing arms and a `Wire`
record: 16 B at `x-tag t128` accepted, 8 B refused, exit 66. `w4`, its result
at `x-tag t64` where `x-tag t128` is required: `load: type mismatch`. This is
the probe `K5`'s revisit dropped (`docs/arcs/parts/crypto-primitives-K5.md:462`).

### 1. The keyed name is this element's (CP-86)

`(KName i)` and `kname-of` are gone; the keyed 16 B name is `name` under
`x-name` (`docs/arcs/parts/crypto-primitives-K5.md:412-434`, `:456-465`,
re-audited PASS at `:518`). Step 3 builds, in `crypto/keyak`:

- **The output type.** `(data DuplexOut ((i KeyIx) (u DuplexUse)) (duplex-out
  (ob Bytes)))`, its constructor kept in N54's form. Every entry's output is
  one: `name`'s is `(DuplexOut i x-name)`, `tag`'s `(DuplexOut i (x-tag t))`,
  `seal`'s `(DuplexOut i (x-seal t))`, `keystream`'s `(DuplexOut i
  x-keystream)`, `wrap-key`'s `(DuplexOut i x-wrap)` (`K19` Q17, `:261`;
  `K36` Q2). `name : (-> (0 i KeyIx) (=> (Key i) Bytes (DuplexOut i
  x-name)))`; `tag` takes its `TagLen` at run time, `(w t TagLen)`, the form
  `w1` runs, since the core needs τ. This is the type `E217`'s row 4 fixture
  spells once this step names it
  (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:226-230`,
  `:258`).
- **The send exit.** `duplex-out-wire : (-> (0 i KeyIx) (0 u DuplexUse) (=>
  (DuplexOut i u) Wire))`, total.
- **The receive exit.** `wire-duplex-out : (=> (0 i KeyIx) (w u DuplexUse) Wire
  (Maybe (DuplexOut i u)))`. An erased `u` cannot be read, and an exit per
  concrete label breaks `E214`'s one pair per extent
  (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:274-275`),
  so the exit takes the label the receiving code names at run time, and the
  result's index is that same binder (`w1` to `w4`). One total `case` on `u`
  gives the length rule: `x-tag t` and `x-name`, exactly `duplex-bits u / 8`
  (8 or 16, and 16); `x-wrap`, exactly 32 B of key and its 16 B tag, plus 16
  B when `records/author-calls.md:738`'s constant puts T(0) on the seals;
  `x-seal t`, at least τ/8, plus τ/8 under that constant, the committed
  opener refusing below its 32 B block on its own; `x-keystream`, every length
  refused. The last is this SPEC's reading for the re-audit: no consumer
  receives a keystream (`K19` Q16, Q20 run it in program), and a received one
  is bytes no recompute or tag checks.
- **What the receive exit proves** (SPEC re-audit). Nothing about the sender.
  `Wire` carries no key term and no label, and `i` is erased; the index on
  the exit's result is the receiving code's expectation, the brand and label
  it will check the bytes under, never a record that they were made under
  them (`K36` Q4, `docs/arcs/parts/crypto-primitives-K36.md:238`; `E214`
  SPEC `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:162-163`).
  Sixteen bytes sent as a name and received at `x-tag t128` are accepted as a
  tag, and bytes made under another key are accepted at the receiver's `i`.
  Each is refused at run time where it is used: at `x-seal` and `x-wrap` by
  the opener's tag, and at `x-tag` and `x-name` by `duplex-out-eq` against an
  output the receiver computes under its own `(Key i)` at the same `u`, where
  row 18's separation makes a name differ from a tag. That compare is how
  `keyak-guar`'s `g-tag` holds at those two labels; a consumer that acts on a
  received name or tag without it holds no `g-tag`, and its own SPEC states
  its compare. This is the static index `K36` keeps for values made in the
  program, so the exit constructs no wrong key or context in `E214`'s sense.
  A label read from the wire reaches no concrete-label site: probe `a1`
  (`E244-audit/`, this audit) passes a `u` computed at run time and hands the
  result where `x-name` is required, `load: type mismatch`; its control `a2`,
  the label written `x-name`, runs and exits 16.
- **The compare.** `duplex-out-eq : (-> (0 i KeyIx) (0 u DuplexUse) (=>
  (DuplexOut i u) (DuplexOut i u) Bool))`: lengths compared first, being
  public, then one fold over every byte, XORs ORed into an accumulator tested
  once at the end, `tag-eq`'s construction (`lib/crypto/poly1305.chiral:230-239`),
  under its own name, since `crypto/keyak` imports no other primitive. A plain
  compare leaks, by timing, the keyed name of content an outsider chooses
  (`docs/banks/attack-position.md:519`, the class as held for the grant),
  which breaks the premise of `records/author-calls.md:638` that no outsider
  computes a name inside a domain
  (`docs/arcs/parts/crypto-primitives-K5.md:465`). **Claimed:** the source
  form, every byte read and one test, which row 19's census reads. **Not
  claimed:** the emitted code. Nothing checks lowered or emitted code for
  timing today; `crypto-primitives/K54`, the constant-time primitive, is
  `designed` and `unminted`, and `records/author-calls.md:672` (ruled) writes
  a secret compare before `K54` and reads it again when `K54` lands, a named
  limit until then. The emitted compare waits on `K54`. `SN32`'s keyed check
  composes it.

**Gate rows, step 3:**

| row | check | mutant, red set |
|---|---|---|
| 17, `K5`'s check 3b widened to every arm | the receive exit at `x-name` refuses 15, 17 and 24 B and accepts 16; at `x-tag t64` refuses 7 and 9 and accepts 8; at `x-tag t128` refuses 15 and 17 and accepts 16; at `x-wrap` accepts 48 alone (64 under `:738` (a)); at `x-seal t64` refuses 7 and accepts 8 and 40; at `x-keystream` refuses 0 and 16 | M17a, the length test dropped, the exit reading any length: red {17}. M17b, the length read at `x-name` whatever `u`: red {17} |
| 18, `K5`'s check 8 | under one key and one value, `name` differs from the first 16 B of `tag` at `x-tag t128` | M18, `name`'s framing handed `x-tag t128` in place of `x-name`: red {18}, pinned whole as measured |
| 19, the compare | functional half: `duplex-out-eq` returns true on two equal names and false on names differing at byte 0 and at byte 15, and false on the first 8 B of a 9 B `x-seal t64` output against the whole 9 B, each received through the exit, in that order. Census half, over the resolved blob (`evidence/blob-owner`): `duplex-out-eq`'s body compares the two lengths and calls one fold def; that fold's body holds exactly one `case`, whose scrutinee reads the index against the length alone, whose recursive arm calls the fold with the accumulator `bor`ed with one `bxor` of the two bytes and holds no `case`, no equality and no `Bool` literal, and whose other arm is the one test of the accumulator against 0. The grant row's census against an early exit (`docs/banks/attack-position.md:519`), read over the fold's body, since `crypto/keyak` names no `tag-eq` ⚑ *(SPEC re-audit; read "a census ... that its fold tests the accumulator once, after the last byte, the grant row's form" and a length case over names until this line)* | M19, a fold that cases each byte pair and returns false at the first that differs: the functional half passes, the census half names the nested `case`, red {19}. M19b, the length test dropped and the fold run to the first operand's length: the 8 B against 9 B pair reads true, red {19} |

**Extents (PRB-235, SPEC re-audit).** Row 19's census half and row 16a read
extents through `bo-read` (`lib/evidence/blob-owner.chiral`), and a module can
write its own extent marker, so `bo-split` files its forms under a key it
chose (`records/lenses/problems.md` PRB-235, OPEN, whose reach is every reader
of `bo-read`). A product module writing `crypto/keyak`'s or the keyed fixture
module's marker routes around row 16a's negative half, and `crypto/keyak`
writing one moves its own fold out of the extent row 19 reads. Both rows wait
on PRB-235's fix, the paired markers of
`docs/decisions/decision-extent-boundary-paired.md` (`draft`, under its
adversarial check; `records/author-calls.md:830`), owner
`crypto-primitives/K76`: step 3 for row 19's census half, step 6 for row 16a.
Row 16, at load, reads no extent through `bo-read`.

The step's size grows by about 40 module lines and 120 gate lines.

### 2. A name defined in two modules (CP-87)

`E206`'s product module defines `start` and `end`
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:436-449`), and so does
`crypto/keyak`; two modules defining one name fail at the label stage
(`lib/lowering/compile-emit.chiral:465`; probe at `dc4504ae`), and step 5
imports `E206` into `crypto/keyak`. `records/author-calls.md:121` (ruled)
bars a name carrying its module, so `keyak-start` or `sponge-start` is no
answer.

- **`start`: the sponge renames.** The published construction fixes the
  keyed side's: Motorist's interface is StartEngine (KEYAKV2:675, its small
  capitals extracted as `S E`; Wrap at `:682` as `W`), *"To
  start a session, Motorist takes as input a string that must be secret"*
  (KEYAKV2:173), and `start` is that call (`K19.md:248`). The sponge's
  published steps are Initialization, the absorbing phase and the squeezing
  phase (KECCAKSUM:206-216), none called a start; its `start`,
  which absorbs the use label into the root, is the tree's own word. `E206`'s
  SPEC renames its `start` under rules 1 and 5 of
  `records/author-calls.md:121`, the spelling its own; `E217` and `K50` call
  `digest` and are untouched.
- **`end`: FLAG A.** Neither construction names an end: Motorist's interface
  is StartEngine and Wrap (KEYAKV2:675, :682), the sponge's
  initialization, absorbing and squeezing (KECCAKSUM:206-216). Each `end` consumes its module's linear state, so rule 1 reads the
  same for both, and neither side's callers can be counted with neither built.
  The rules do not tell the sides apart, and this SPEC does not pick.
- **Not this element's:** `finish` against `lib/surface/data.chiral:168` is
  `E206`'s alone. `wrap` is also defined at `lib/lowering/x64/mach.chiral:410`,
  inside the compiler's closure, where no `crypto/` module sits (§2, this
  SPEC's `:69`);
  the two meet only in a blob holding both, and by the published-name rule
  Motorist's Wrap (KEYAKV2:682) keeps its name.

Step 4 lands `start` as written, and `end` under the name FLAG A gives, so it
waits on FLAG A, opened as `records/author-calls.md:831`. Step 5 waits on
`E206`'s rename and on FLAG A. ⚑ *SPEC re-audit: read "Step 4 lands `start` as ⚑ *2026-11-22 (CP-91): the rename is done in the `E206` SPEC (`start` is `initialize`, `finish` is `pad-tail`); step 5 waits on `records/author-calls.md:831` alone. Row 16a's F2 is `records/author-calls.md:701`, ruled 2026-10-06, so that wait is on a ruled row.*
written. Step 5 waits on `E206`'s rename and on FLAG A." until this line; step
4 lands `end` (`:197-198`).*

### 3. The wait cycle with `E212` (CP-81)

`E212`'s steps 2 to 4 wait on this SPEC's steps 3 and 4
(`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:142`,
`:156`, `:169`, `:183-186`). What step 3 needs of `E212` is the table and the
floor, its step 1 (`:102-140`), which waits on `E207` alone. This SPEC's
`:192-193` now wait on `E212` step 1. `E212`'s `x-seal` rows stay in its step 4, behind this
SPEC's step 4 (`seal`), `crypto-primitives/K30` and `records/author-calls.md:738`
(`unreviewed`).

### 4. The domain separator (CP-83)

`E207`'s SPEC reads `audited` (`:6`): `x-seal (tlen TagLen)`, `d-commit` in
`DeriveUse` at `0x45`, thirteen arms and eighteen strings (`:97-98`; ⚑ *2026-11-22: twelve and sixteen until `d-ratchet p` joined `DeriveUse` at `0x46`*; ⚑ *2026-11-23: eighteen arms and twenty-nine strings, thirteen and eighteen until CP-103, sixteen and twenty-three until CP-108, `docs/elements/specs/E207-domain-separator-SPEC.md:1211-1215`*); its step 1
waits on no element and on the order holding the crypto lane (`:119`), which
this SPEC's `:65` now carries. Step 4's seals run under `x-seal t`, and
`wrap-key` under `x-wrap` at 128. Step 5's `derive(d-commit, K, enc(u) ‖ v)`,
this SPEC's `:213`, reads `DeriveUse` 69 at 256 bits, 32 B, the arm's one
consumer (`docs/elements/specs/E207-domain-separator-SPEC.md:339`). Both
SPECs state one order: `E207` step 1 lands every arm, and this SPEC's steps 3
to 5 wait on it built.

### 5. The key index (CP-82)

`crypto/keyak` and `crypto/keyak-core` against `E214`'s rules:

- **Indices.** Every `crypto/keyak` output is `(DuplexOut i u)` (item 1). The
  session record over the core's carries `(… i u)` as `K19:149` writes it, and
  it has no exit: the pair is per extent, over `DuplexOut`, and a session
  never leaves.
- **Guarantee lines.** Each module imports `crypto/keyguar` and holds exactly
  one `(List KeyGuar)` def, named in `E214` step 4's form
  (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:244-245`):
  `keyak-guar`, the four arms `g-brand g-path g-label g-tag`, as `E214`'s C1
  fixture prints for a keyed module (`:283-284`); `keyak-core-guar`, `g-tag`
  alone, since a key enters the core as bytes and its one refusal is the tag's.
  `keyak-core-guar` lands at step 1, `keyak-guar` at step 3. ⚑ *SPEC
  re-audit: step 1 does not wait on `E214` (`:145-147`), and the line
  imports `E214` step 1's `crypto/keyguar`. So `keyak-core-guar` lands at
  step 1 if `crypto/keyguar` is built by then, else at step 3, which waits
  on it. A core with no line is a `crypto/` non-carrier outside `E214`'s
  pin, which C6 names, so if `E214` step 5 lands between them, its commit
  carries the line, as C6's rows below. Read "lands at step 1" alone until
  this line.*
- **One exit pair.** `crypto/keyak` declares an indexed output and holds one
  send and one receive exit (item 1). The core declares no indexed type and
  holds none.
- **The key's one reader.** `crypto/keyak` reads `(Key i)` through `key-bytes` ⚑ *2026-11-23, CP-113: and `b32-bytes` of its `Bytes32`, so `crypto/keyak` imports `crypto/keccak-sponge` from step 3 (`docs/arcs/parts/crypto-primitives-K35.md:1100`; §11 item 4); read "alone" as no other reader of the key*
  alone and hands the bytes to the core; it cases no `Key`.
- **Openers.** `unwrap`, `open` and `open-committed` return plaintext with a
  `(DuplexOut i u)` or the session at the same `i` in the domain, the
  admitted case (`E214` SPEC
  `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:311-316`).
- **What the census does not see.** The core's start takes a raw key as
  `Bytes`, which no census rule reads as naming a key (C5's class, `E214`
  SPEC `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:287-288`).
  Its reach is `N91`'s and row 16a's (item 6).
- **Owed to `E214`,** a consumer condition for its step 5: the receive exit's
  result is `(Maybe (DuplexOut i u))` and its domain holds a run-time
  `DuplexUse`, so "`Wire` to an indexed output" (`:274-276`) must read through
  `Maybe`. C6's tree row gains `crypto/keyak` (four arms, two exits) and
  `crypto/keyak-core` (`g-tag`) in whichever commit lands second.
  **The wait, stated** (SPEC re-audit). Read as `E214` writes it today, the
  census counts no receive exit in `crypto/keyak`, since `Maybe` heads the
  result, and names the extent. If `E214` step 5 lands first, step 3 waits
  on `E214`'s census reading through `Maybe` and carries C6's two rows in
  its own commit (`:193`); if step 3 lands first, `E214` step 5 carries
  both. Neither order skips it: either commit leaves C6 red without it.

### 6. Named importers (`enforcement/N91`)

`crypto/keyak-core`'s importer list holds `crypto/keyak` and one keyed
fixture module under `tools/test/samples/e244/`, never `<root>`: every root
loads as `<root>` (`docs/arcs/enforcement-arc.md:1698`; `E206` SPEC
`:304-318`), so a list admitting the fixture roots admits every product root.
The fixture roots import that module and call the core only through it, so
no root extent references a core-owned name; module mutants that edit the
fixture edit the module's scratch copy. The front end resolves it with the
samples directory on the search path, `chirality_blob_file "<mods>:lib:prog"`
(CP-80's rerun). Whether that key can be claimed from a product source's own
search path is `N91`'s design, as `E206` records. Unlike `E206`, no outside
gate needs the core: every vector row runs in this gate.

Step 7's rows take `E206` check 7e's form: a product module importing
`crypto/keyak-core` is refused at load; one naming a core def without
importing it is refused (`N53`, `E331`); a root outside the fixture importing
the core is refused. Positive twins: `crypto/keyak` and the keyed fixture
module load. Mutants: the list widened to every module, under which the first
loads; the list admitting `<root>`, under which the third loads. Row 16a's
allowed set is the core's own extents, `crypto/keyak` and the keyed fixture
module.

**The fixture as a door** (SPEC re-audit). A listed importer admits an
identity, and the fixture module exports every def it holds (GAP-28,
`enforcement/N54`), its core calls among them. A module that imports the
fixture module is not on the core's list and names no core def, so `N91`'s
list and `N53`'s scope both pass it, and it reaches the core through the
fixture's defs, a 0 B key included. A list on the fixture module itself does
not close it, since the fixture roots that import it load as `<root>` and
such a list admits every root. Nothing refuses it today: the fixture's key
resolves only on the gate's search path, which is how the front end resolves
and no refusal. The same question as a product source claiming the key on
its own path, one level down, so it goes to `N91`'s design as a consumer
condition beside that one, in one of two forms: (a) `N91` gives a root an
identity, the list names the fixture roots, and no fixture module exists; or
(b) a key under `tools/test/samples/` is refused at load from any search path
but a gate's, so no product root resolves or claims it. Step 7 waits on it
(`:256`). Under (b) step 7 gains a fourth negative, a product root built
outside a gate with the samples directory on its search path, importing the
keyed fixture module, refused at load (a root on the bare product path fails
to resolve the key, which refuses nothing); mutant, the refusal of a samples
key dropped, under which it loads. Under (a) the fixture module goes and the third negative
covers the case. `E206`'s keyed fixture module under `tools/test/samples/e206/`
is the same door (`E206` SPEC `:304-318`, check 7e at `:373`).

### 7. The parcel seal's owner

`records/author-calls.md:696` (ruled), `docs/banks/wire.md` Shard 7 and
`shrednet/SN30` give the parcel's end-to-end seal to the ChaCha20-Poly1305
pair and its 8 B per-hop check to the duplex. No line here claims the
end-to-end site; `:68`'s paraphrase read "every other 16 B site" without the
exception and now names it.

### 8. Older items owed on this SPEC

- **`K6`'s three labels on `name`'s framing**, a tokenless entry: still owed
  to `K6`'s mint; `K6` is `designed`, unminted, behind
  `records/author-calls.md:693` (`unreviewed`).
- **Row 16a** stays held for F2 (design `:787-793`). F2 has no row in
  `records/author-calls.md`.
- **The start tag**, step 4's constant and rows 3 and 4's `:738` (a) changes:
  still owed to `records/author-calls.md:738` (`unreviewed`).
- **The `HXXKCP` and `KEYAKMOTOR` cites:** still owed. The re-pointing is
  `docs/decisions/decision-xkcp-source-reads.md` §7 item 2, a trigger of its
  own, "each owner's file by its own run", and this run takes one trigger.
  Its lines here: to `KEYAKV2` or `XKCPSNPDOC` restatements, `:124`, `:126`,
  `:327`, `:457`, `:484`-`:486`, `:493`, `:495`, `:497`-`:499`, `:564`,
  `:588`, `:590`, `:593`, `:595`, `:677` (§5's first table there);
  implementation-only, for the Tier O run or withdrawal, `:491`, `:492`,
  `:494`, `:496`, `:506`, `:582`, `:585`, `:666`; provenance, `:411`, `:567`.

### FLAGs

- **FLAG A (author tier), opened as `records/author-calls.md:831`
  (`unreviewed`, held by the author), verbatim:** *"`crypto/keyak` (E244) and
  `crypto/keccak-sponge` (E206) both define a top-level `end`, each consuming
  its module's linear state, and two modules sharing a name fail at the label
  stage when one blob holds both, which E244's committing pair forces. Neither
  published construction names an end, `:121` bars a module name in the def,
  and neither side is built, so no rule separates them. Which module renames
  `end`?"*

**Prior art.** Motorist's interface names (KEYAKV2:675, :682) and the keyed
name as the duplex's PRF use (FD-99, `records/findings.md:3695`). The
compare's path rule is ct-verif's (FD-88, `records/findings.md:3486`,
AUCTVERIF:48). A function whose result type names its own run-time argument
is the dependent-function form, here measured by `w1` to `w4`; no `FD` row
pins a published library's typed wire exit, and no query ran.

**Owed outside this file.** A bounded SPEC re-audit of §9 and the ⚑ lines at
`:6-7`, `:37`, `:49`, `:62`, `:65`, `:66`, `:68`, `:179`, `:181`, `:193`,
`:221`, `:227`, `:251`, `:256`, `:277`, `:318`, `:322`, `:326`. `E206`'s SPEC:
the `start` rename, and step 5's wait on FLAG A. `E214`'s SPEC: the
receive-exit reading through `Maybe` and C6's two rows. `E217`'s SPEC: row 4
spells `(DuplexOut i x-name)`. F2's row in `records/author-calls.md`. `K19`
Q4 (`:248`): the importer list read as never `<root>`. ⚑ *Added at the SPEC
re-audit, 2026-11-22: `enforcement/N91`'s design, the fixture door as a
consumer condition, form (a) or (b) (item 6); `E206`'s SPEC, the same door
for its keyed fixture module; `crypto-primitives/K54`'s design,
`duplex-out-eq` as a named compare site; PRB-235's owner
(`crypto-primitives/K76`), rows 16a and 19 as readers of `bo-read`.*

## 10. SPEC re-audit, 2026-11-22 (bounded)

`pipeline-audit` at SPEC level, bounded to §9 and the ⚑ lines it names, and
any earlier line they make false. Bundle `pack.py E244 --audit spec`;
probes `a1`, `a2` in the session scratchpad's `E244-audit/`, run with
`bin/chirality run`. **Verdict: PASS after 14 fixes.** No author-tier FLAG
blocks: FLAG A stays at `records/author-calls.md:831`, held by the author,
and steps 4 and 5 wait on it.

**Citation truth.**
1. `E217` row 4 cited at `:221-225`, `:253`, which hold row 1b and a table
   rule; row 4 is `:226-230` and `:258`, and it spells no `DuplexOut` yet.
   FIX: the lines, and "spells once this step names it".
2. "`records/author-calls.md:638` rules out" a timing leak: `:638` rules the
   name's length apart from collision, and holds that no outsider computes a
   name. FIX: the premise read as `:638` states it (`K5.md:465`), and
   `:672` (ruled) cited for a secret compare written before `K54`.
3. Item 4's bare `:213` read, by the header's rule, as the design's; it is
   this SPEC's, and the figure 69 at 256 bits is `E207` SPEC `:339`. FIX,
   and the order both SPECs state written out.
4. Bare cites in §9 whose sentence named another file (`:121`, `:69`,
   `:192-193`, `:65`, `:311-316`, `:287-288`). FIX: a reading rule at §9's
   head, and each named.
5. FLAG A is now `records/author-calls.md:831`. FIX: `:37`, `:221`, the
   FLAGs entry. Every other §9 cite checked true: `E212` `:102-140`, `:142`,
   `:156`, `:169`, `:183-186`; `E214` `:244-245`, `:274-276`, `:283-288`,
   `:311-316`; `E207` `:6`, `:97-98`, `:119`; `E206` `:304-318`, `:436-449`;
   `K5.md` `:412-434`, `:456-465`, `:518`; `K19` `:149`, `:248`, `:261`;
   `compile-emit.chiral:465`; `mach.chiral:410`; `data.chiral:168`;
   `poly1305.chiral:230-239`; `attack-position.md:519`;
   `enforcement-arc.md:1698`; `author-calls.md` `:121`, `:693`, `:696`,
   `:738`; KEYAKV2 `:173`, `:675`, `:682`; KECCAKSUM `:206-216`. The `HXXKCP`
   and `KEYAKMOTOR` cites, 28 lines, match item 8's list whole (not opened).

**Code-forces honesty.**
6. The receive exit. Its acceptance was stated and its meaning was not: a
   receiver naming `x-tag t128` accepts 16 bytes sent as a name, and any
   receiver types bytes at its own `i`. FIX: "What the receive exit proves"
   (item 1), the index as the receiver's expectation, refused at use by the
   opener's tag or by `duplex-out-eq` against a recompute, the `K36:238`
   model; probes `a1` (a run-time label at an `x-name` site, `load: type
   mismatch`) and `a2` (control, exit 16). The exit is `E214`'s one receive
   exit for the extent, and constructs no wrong key or context.
7. The census through `Maybe` was stated as owed to `E214` and not as a wait
   on step 3. FIX: the wait in both orders (item 5, `:193`).
8. `keyak-core-guar` "lands at step 1", whose waits hold no `E214`, though
   the line imports `crypto/keyguar`. FIX: step 1 or step 3 by what is built.
9. Step 4 lands `end` (`:197-198`) and only step 5 waited on FLAG A. FIX:
   step 4 waits on `:831` (`:209`, item 2).
10. The fixture module in the importer list is a door: a module importing it
    reaches the core through its exported defs, and a list on the fixture
    itself admits every root. FIX: item 6's paragraph, the condition owed to
    `N91` in form (a) or (b), step 7's wait (`:256`) and, under (b), a fourth
    negative with its mutant. `E206` has the same door.
11. Rows 16a and 19 read extents through `bo-read` and inherit PRB-235. FIX:
    the Extents paragraph, and the wait at `:193` and `:244`.

**Plan sizing.** Step 3 grows to about 90 module lines and 230 gate lines,
one commit as step 1's L is. No step touches the compiler's closure.

**Gate soundness.**
12. Row 19's census read "tests the accumulator once", with no form a judge
    can check, so M19's conviction rested on a guess. FIX: the census names
    the fold's shape (one `case` on the index, a recursive arm with no
    `case`, equality or `Bool` literal, one test at the end), which M19's
    nested `case` fails. The functional half cannot see timing and M19
    passes it; the row says so.
13. The length rule had no mutant, and "names differing in length" is
    unconstructible once `N54` keeps the constructor. FIX: the length case
    moved to `x-seal t64` outputs through the exit, the shorter first, and
    M19b, the length test dropped, red {19}.
14. What row 19 claims: the source form. What it does not: emitted code,
    which nothing checks today; the wait is `K54`, `designed`, `unminted`.
    FIX: stated in item 1's compare bullet.
    Rows 17 and 18: each arm's length matches `E207` SPEC `:102-104`'s
    `duplex-bits`; M18 makes `name`'s N `enc(x-tag t128)`, equal to `tag`'s
    since a tokenless `v` is empty (`K19` `:187`), so row 18 convicts it.

**Residue.** Every `E#` §9 names is minted: `E205` to `E207`, `E212`,
`E214`, `E216`, `E217`, `E242`, `E251`, `E331`. Names: `DuplexOut`,
`duplex-out`, `duplex-out-wire`, `wire-duplex-out`, `duplex-out-eq`,
`keyak-guar` and `keyak-core-guar` are free in `lib/` and `prog/` (grep,
2026-11-22); `wrap` at `lib/lowering/x64/mach.chiral:410` and `finish` at
`lib/surface/data.chiral:168` are as item 2 states. No line claims the
parcel's end-to-end seal (item 7). Owed and stated with reasons: `K6`'s
labels (`records/author-calls.md:693`), row 16a on F2 with no register row, `:738`, the XKCP
re-pointing.

**Lines moved.** None in 1 to 679. In §9, item 1's added bullet and Extents
paragraph, item 5's notes and item 6's paragraph move every later line;
nothing outside this file cites a line of §9.

**Prior art.** No external query: the forks this run met are the tree's
own (`K36:238` for the exit, FD-88 for the compare's path rule).

## 11. Revisit against the nonce cell's SPEC, 2026-11-23 (CP-113)

`revisit`, one trigger: `docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md`,
`audited` (its §6 at `:598-692`), the element that supplies the unique session
value step 4 rests on, written after this SPEC. **Verdict: AMEND.** Shape A, P3
and K-com stand, and so do steps 1 to 3 and 5 to 7. Step 4's entries gain their
forms: the token on the sending side, a receiving start carrying the failure
cap, and a plain statement of what neither guarantees. Status `draft` until a
bounded SPEC re-audit of this section and the ⚑ lines at `:6-7`, `:65`, `:67`,
`:197`, `:204`, `:208`, `:213`, `:381` and `:883`. Lines 1 to 1101 keep their
numbers. In this section a bare `:NNN` cites this SPEC unless its sentence
names another file.

**Probes,** `bin/chirality run` at 512 MB at `890da273`, one at a time, peak
22 MB, sources in the session scratchpad's `e244-rev/final/`. Each declares
`E214`'s `KeyIx` and `Key`, `E414`'s records over an `Fd` minted by `adopt-fd`
as `E414`'s own probes do
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:46-48`), and a
label sum with `E207`'s five duplex arms.

| probe | the program | the loader |
|---|---|---|
| 1 | the receiving session and its result sums declaring a field `(1 f (FailCap i nm-duplex))`, a concrete mode inside a `data` | `load: data-group: unknown name nm-duplex` |
| 2 | the same records with the mode a parameter `(m NonceMode)` and the field `(FailCap i m)`, every signature naming `nm-duplex`; `recv-start` refusing a `v` other than 8 B, `unwrap` returning the cap on a failed check, `recv-end` returning it; one receiving start and one unwrap under a generic index | runs, exit 1 |
| 3 | a receiving session handed to `wrap` | `load: type mismatch` |
| 3, twin | a session from `start` handed to `wrap`, the `v` returned beside it read for its length | runs, exit 8 |
| 4 | `start` given `(Key a)` and `(NonceTok b nm-duplex)` | `load: type mismatch` |
| 5 | `recv-start` given `(FailCap i nm-chacha)` | `load: type mismatch` |

Probe 2's first draft nested the unwrap's `case` inside an arm of the receiving
start's and failed `load: field binder usage mismatch`; split into two defs it
loads, the form `E414`'s probe 18 met
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:66-69`). The
failure is the draft's and no form here depends on it.

### 1. The sending side

```
start : (-> (0 i KeyIx) (=> (Key i) (1 n (NonceTok i nm-duplex)) (w u DuplexUse) (DuplexStarted i u)))
(data DuplexStarted ((i KeyIx) (u DuplexUse)) (dx-started (sv Bytes) (1 ss (Riding i u))))
seal  : (-> (0 i KeyIx) (=> (Key i) (1 n (NonceTok i nm-duplex)) (w t TagLen) Bytes Bytes (DuplexSealed i (x-seal t))))
(data DuplexSealed ((i KeyIx) (u DuplexUse)) (dx-sealed (sv Bytes) (so (DuplexOut i u))))
```

`start` spends the token through `nonce-take-duplex`, which yields its value as
8 B little-endian (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:280`,
`:282`), and those 8 B are `v` in N = `enc(u) ‖ v` (P3, `:176`). At 5 B of label
N is 13 B, inside the core's 150 B (Q4, `:120`). The key and the token share the
index `i`, and a token's index is its open's, so a token from one key's cell
cannot start a session under another key: probe 4 is refused. That is `E414`'s
L2 at this consumer, whose convicting mutant lands here as M22a
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:459-460`). The
session is `(Riding i u)`, the design's name
(`docs/arcs/parts/crypto-primitives-K19.md:149`); the label is taken at run time,
as `tag` takes its `TagLen` (`:715`), since the core needs `enc(u)` and τ.
`seal` takes the plaintext, then the metadata.

**Every token entry returns `v`.** `start` consumes the token and only the take
reads its value, so a caller handed nothing back could not put `v` on air, and
`K47`'s erasure needs the sender to hold it as well
(`docs/arcs/parts/crypto-primitives-K30.md:266`). `E246`'s `otk-chacha0` returns
its nonce in its result record for the same reason
(`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:89`). `seal`,
`wrap-key`, `keystream` and `seal-committed` return `DuplexSealed` at
`(x-seal t)`, `x-wrap`, `x-keystream` and `(x-seal t)`. `v` is public and
travels as plain bytes; the output keeps its own exit (§9 item 1).

Names taken: `NonceTok` and `nonce-take-duplex` from `crypto/nonce-cell`,
`nm-duplex` from `crypto/domain`
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:264-266`), both
imported by `crypto/keyak` at step 4.

**T(0).** Under `records/author-calls.md:738` (a) the started and sealed records
also carry T(0), whose bytes travel; under (b) the flag is false and nothing is
added. The call is open and this SPEC does not choose; the field is written with
step 4's constant.

### 2. The receiving side

The receiver holds no token. Its key comes from `recv-epoch-duplex` or
`recv-child-duplex`, which hand a callback `(Key j)` and
`(1 f (FailCap j nm-duplex))` and no cell
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:287`), and it starts
from the received `v`:

```
recv-start : (-> (0 i KeyIx) (=> (Key i) (1 f (FailCap i nm-duplex)) (w u DuplexUse) Bytes (RecvStartR i u nm-duplex)))
(data RecvRiding ((i KeyIx) (u DuplexUse) (m NonceMode)) (recv-riding (1 rs <the core's session>) (1 rf (FailCap i m))))
(data RecvStartR ((i KeyIx) (u DuplexUse) (m NonceMode)) (rs-ok (1 s (RecvRiding i u m))) (rs-short (1 f (FailCap i m))))
unwrap     : (-> (0 i KeyIx) (0 u DuplexUse) (=> (1 s (RecvRiding i u nm-duplex)) Bytes (DuplexOut i u) (UnwrapR i u nm-duplex)))
(data UnwrapR ((i KeyIx) (u DuplexUse) (m NonceMode)) (uw-ok (pt Bytes) (1 s (RecvRiding i u m))) (uw-bad (1 f (FailCap i m))) (uw-stopped (1 d (CapDead i m))))
recv-end   : (-> (0 i KeyIx) (0 u DuplexUse) (=> (1 s (RecvRiding i u nm-duplex)) (FailCap i nm-duplex)))
open       : (-> (0 i KeyIx) (=> (Key i) (1 f (FailCap i nm-duplex)) (w t TagLen) Bytes Bytes (DuplexOut i (x-seal t)) (DuplexOpened i nm-duplex)))
(data DuplexOpened ((i KeyIx) (m NonceMode)) (dx-plain (pt Bytes) (1 f (FailCap i m))) (dx-bad (1 f (FailCap i m))) (dx-short (1 f (FailCap i m))) (dx-stopped (1 d (CapDead i m))))
```

What each refuses:

- `recv-start` refuses a `v` other than 8 B as `rs-short`, the cap returned
  unchanged and no permutation called; no tag was checked, so nothing counts.
  Under `:738` (a) it also compares T(0), `nonce-admit-duplex` first and
  `nonce-fail` on a mismatch, with two more arms, `rs-bad` holding the live cap
  and `rs-stopped` the `CapDead`; under (b) it checks nothing and holds the two
  arms written.
- `unwrap` calls `nonce-admit-duplex` before the tag check and `nonce-fail`
  after a failed one
  (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:290`, `:292`). A
  match returns the plaintext and the session. A mismatch ends the session,
  Motorist's `failed` (`:119`, `:128`), and returns the cap from `fail-live` as
  `uw-bad` or the `CapDead` from `fail-stopped` as `uw-stopped`; the admit's
  stopped arm returns its `CapDead` the same way. No plaintext leaves a failed
  check (row 4; KEYAKV2:689).
- `recv-end` returns the cap, so the next receiving start under the same
  receiving open counts on from it. Its name follows the one
  `records/author-calls.md:831` gives `end`, written with it.
- `open` is `recv-start`, one `unwrap` and `recv-end`; its arguments are the key,
  the cap, τ, the received `v`, the metadata and the cryptogram from
  `wire-duplex-out` (§9 item 1). `open-committed` takes the cap the same way. A
  commitment mismatch returns the cap uncounted, since a 32 B block is guessed at
  2^-256 a try and adds nothing beside 2^-50; its session's tag check counts as
  `open`'s does.

**Records carry the mode as a parameter.** A `data` field naming a concrete mode
is refused (probe 1). With `(m NonceMode)` a parameter the records load and
thread the cap (probe 2), the form of `E414`'s `NextR`, `AdmitR` and `FailR`
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:269-271`) and of
`E246`'s verdict
(`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:253`). Every
signature here fixes `nm-duplex`, so a cap at `nm-chacha` is refused (probe 5).
The received `v` is `Bytes` with a refusal arm; `E414` parses its epoch and
parent value into types because its opens' results are the callback's `R` and
leave no arm (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:84`),
and `recv-start` has one.

**The receiving session unwraps alone.** `wrap` takes `(Riding i u)` and refuses
a `RecvRiding` (probe 3; its twin runs, exit 8). The published mode exempts only
such a session from the nonce requirement: *"case of a session that is dedicated
to unwrapping only, the Motorist session being started"* (KEYAKV2:182) *"does
not have to impose the nonce requirement to the SUV"* (KEYAKV2:183). A receiver
that wrapped on a session started from a `v` an attacker replays would run in
sync with its own earlier reply and leak the first differing block's difference
(KEYAKV2:1088-1090). A reply therefore goes out in the replier's own sending
session under its own token, and two-way traffic in one session
(KEYAKV2:178-181) waits on `K47` accepting each value once. The sending session
holds no `unwrap`, since no peer wraps into it.

**The cap.** `cap-duplex` is 16384, 2^14, under both tag lengths
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:85`, `:294`;
`records/author-calls.md:683`). One cap rides through every receiving session
under one receiving open's key, and two receiving opens under one key count
apart (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:518-523`). The
ruled 2^-50 per key holds per receiving open; over `r` receiving opens under one
key the bound is `r · 2^-50`
(`docs/arcs/parts/crypto-primitives-K30.md:905-914`). The admit's stopped arm is
unreachable from typed code: `nonce-fail` hands back a `CapDead` at the cap, so
no live cap stands at or above it, and `cap-duplex` is above 0. It is kept
because the admit returns it, is convicted at `E414`'s subject by MC3
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:442`), and carries
no mutant here.

### 3. Replay

This SPEC guarantees nothing about replay. `recv-start` accepts any 8 B `v` under
one key any number of times, so a receiver handed a replayed `v` and its
cryptogram starts the same session, the tag matches, and `unwrap` returns the
replayed plaintext as genuine. A replayed epoch frame also lets a receiver open
its key twice and start a second count (§2, the cap). Accepting each received
value at most once per key, across the receiver's restart, is `K47`'s
(`docs/arcs/parts/crypto-primitives-K47.md:195`;
`docs/arcs/parts/crypto-primitives-K30.md:930-934`). Once its window exists the
receiving start takes its linear acceptance in place of `Bytes`, a revisit of
this SPEC against `K47`'s design. A consumer that needs replay refused names
`K47` in its own SPEC; `keyak-guar` claims no replay refusal.

### 4. What the mode requires of the nonce

The pin is KEYAKV2 (`.planning/sources/KEYAKV2.txt`, FD-86):

- the session value: *"Motorist takes as input a string that must be secret and
  (globally)"* (KEYAKV2:173) unique, *"the secret and unique value (SUV)"*
  (KEYAKV2:174), whose requirement *"plays at the level of the session"*
  (KEYAKV2:639);
- a key unique to its session needs none: *"requires a secret key and possibly
  a nonce, if the secret key is not unique for this session"* (KEYAKV2:101);
- the cost of a repeat: *"A nonce-violation on N in general breaks
  conﬁdentiality of part of the plaintext"* (KEYAKV2:1081); in-sync sessions
  *"leak equality of input up to the"* first differing block (KEYAKV2:1089) and
  the *"bitwise diﬀerence of this diﬀering block"* (KEYAKV2:1090); integrity and
  the key survive, the violation having *"no consequences"* (KEYAKV2:1094)
  *"for integrity and do not put the key in danger"* (KEYAKV2:1095);
- the designers' advice, *"respect the nonce requirement on N at all times"*
  (KEYAKV2:1079).

The mechanism beside it: one token per session start, from a cell that hands each
value out once under one open's key
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:21-24`), spent by
`start` at that key's index. The pair (K, N) is unique per key and N alone recurs
under other keys, the multi-target erosion KEYAKV2:1052-1058 prices and
*"universal nonce uniqueness"* (KEYAKV2:1060) avoids; at a 32 B key the erosion
leaves above 128 bits (`docs/arcs/parts/crypto-primitives-K30.md:238`), so the
tree holds uniqueness per key. Step 4 lands after `E414` step 3, which shuts three
of the nonce cell's four doors. The fourth, a compiler-known name declared at a
false type, stays open until `E262` builds, and `keyak-guar`'s line names it until
then (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:155-163`).

### 5. The key's bytes as `Bytes32`

`key-bytes` returns `Bytes32`
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:158`), and a
cipher reads `b32-bytes` of it. `crypto/keyak` hands the core `b32-bytes` of
`key-bytes` (`:883`), and `seal-committed` passes `key-bytes`' `Bytes32` to
`derive` as the `d-commit` parent with no parse, the block being `b32-bytes` of
`derive`'s result (`:213`), as
`docs/arcs/parts/crypto-primitives-K35.md:1023` lists that parent. `b32-bytes`
lives in `crypto/keccak-sponge`
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:34`), so `crypto/keyak` imports
the sponge from step 3, where `name` and `tag` first read a key, beside
`derive`'s use at step 5; under `E331` a module names only what it defines and
its imports export, as `crypto/otk` imports the sponge for the same reader
(`docs/arcs/parts/crypto-primitives-K35.md:967`). Step 3's wait on `E214` steps 1
and 2 brings `E206` step 0, which holds `Bytes32`, with it.

### 6. Labels

`E207`'s SPEC is `audited` at eighteen arms and twenty-nine strings
(`docs/elements/specs/E207-domain-separator-SPEC.md:1211-1215`). `:849` states it;
`:65` read twelve and sixteen and now carries the count. No other line here
counts arms or strings. `d-commit` stays tag 69 at 256 bits
(`docs/elements/specs/E207-domain-separator-SPEC.md:339`).

### 7. The census

`E214`'s re-audit reads `seal` and `start` as returning indexed types and passing
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:1314-1315`), and
holds a receive exit to `Wire` alone with no indexed argument
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:1343-1356`).
Against that rule:

| def | domain | result | reading |
|---|---|---|---|
| `start`, `seal` | a key, a token, run-time label or τ, bytes | `DuplexStarted`, `DuplexSealed` | indexed result; `seal`'s output leaves through `duplex-out-wire` |
| `recv-start` | a key, a cap, a run-time label, `Bytes` | `RecvStartR` | indexed result; it takes `Bytes` and no `Wire`, so the census counts no second receive exit |
| `unwrap`, `recv-end` | a receiving session | `UnwrapR`, a cap | indexed result |
| `open` | a key, a cap, τ, bytes, a `DuplexOut` from the exit | `DuplexOpened` | indexed result, the opener's case (§9 item 5) |
| `wire-duplex-out` | `(0 i KeyIx)`, `(w u DuplexUse)`, `Wire` | `(Maybe (DuplexOut i u))` | the one receive exit, unchanged: `Wire` alone and no indexed type |

The receiving records hold a core session or bytes beside their caps, so none is
an indexed handle; each is an indexed type of `crypto/keyak`'s extent, which holds
its one exit pair over `DuplexOut` (§9 item 5). `v` is taken as `Bytes` for this
reason too: a `Wire` beside a key into an indexed result would read as a second
receive exit.

### 8. A key that seals once (`E415`)

`E415`'s chain seals entry `i` under `K_i`, derived for that entry alone from the
`Ratchet`'s step under `d-log lk-seal`, and opens it under the same key at verify
(`docs/arcs/parts/crypto-primitives-K63.md:529-536`; its owed line at `:797-798`).
KEYAKV2:101 puts such a key outside the nonce requirement. By the nonce design:

- **No tokenless seal.** `Key` holds its bytes at ω
  (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:95`), so a seal
  that takes no token takes any key any number of times, and every caller of
  `seal` could bypass the cell. `seal` keeps its token for every key.
- **The child open does not fit.** It derives under `d-child m` from a parent
  token's 8 B and hands a cell that seals many times
  (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:286`;
  `docs/arcs/parts/crypto-primitives-K30.md:475-481`). `K_i` derives from the
  `Ratchet`'s step (`docs/arcs/parts/crypto-primitives-K63.md:348`) and is owed one
  seal.
- **A form of its own, owed by the nonce design.** An open beside the derivation
  that makes the key, consuming that derivation's linear value and handing its
  callback `(Key j)` and exactly one `(NonceTok j nm-duplex)` with no cell, and a
  receiving twin handing `(Key j)` and `(FailCap j nm-duplex)`. Only a linear
  source keeps the token single: an open over an ω `Key` or `Node` mints a second
  token on a second call. In `E415`'s use that source is the `Ratchet`, linear by
  its `RTok` (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:264`).
  The entry is `seal` and `open` as items 1 and 2 write them; nothing is added
  here.

A step rolled back with the writer's state derives `K_i` again, and a second seal
under it repeats `v`. That is the at-rest fork `records/author-calls.md:736` leaves
open under `:682`'s direction, and `E415`'s named limit, a rollback of record and
state together (`docs/arcs/parts/crypto-primitives-K63.md:348`); this SPEC does
not close it.

### 9. Gate rows, step 4

| row | check | mutant, red set |
|---|---|---|
| 20, the cap at the receiving entries | under one `recv-epoch-duplex` at the fixture's root and epoch: `open` with a 7 B and a 9 B `v` returns `dx-short` twice; then 16383 direct `nonce-fail` calls each return `fail-live`; then `open` of a cryptogram with its tag's last bit flipped returns `dx-stopped`. Under a second receiving open: 16382 direct calls, the flipped open returns `dx-bad`, and its cap opens the genuine cryptogram to `dx-plain` with the plaintext. Each line is printed and a missing line reads red | M20a, `unwrap` returning the cap unchanged on a failed tag: the first half reads `dx-bad`, red {20}. M20b, `recv-start`'s length test dropped: the 7 B `v` starts a session whose tag fails and counts, so the 16383rd direct call returns `fail-stopped`, red {20}. M20c, `unwrap` calling `nonce-fail` twice on a failed tag: the second half reads `dx-stopped`, red {20} |
| 21, the receiving session unwraps alone | a fixture handing `recv-start`'s session to `wrap`: `load: type mismatch` (probe 3); twin, `start`'s session handed to `wrap`, loads and exits (probe 3's twin) | M21, `rs-ok` holding a `(Riding i u)`: the negative loads, red {21} and every row whose program calls `recv-start`, pinned whole |
| 22, the two indices | `start` given `(Key a)` and a token at `b` (probe 4); `open` given a cap at `nm-chacha` (probe 5's form); `open` given a cap from a second receiving open's index: each `load: type mismatch`; twins, rows 3 and 20 | M22a, `start` taking the token at a second index: the first loads, red {22} and every row calling `start`, pinned whole. M22b, `open` generic in the cap's mode: the second loads, red {22} and every row calling `open`. M22c, `open` taking the cap at a second index: the third loads, red as M22b |

Row 20's run is 32,765 direct calls and four opens, beside `E414`'s K2 at 16385
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:378`). Rows 3 and 4 at
the entries now open through `open` with the `v` that `seal` returned.

**The count.** Rows: twenty-four before this section (1 to 19, 16a, R5a, R5p,
R5a-map, R5b), twenty-seven now. Mutants: forty-five before, by the tables at
`:262-282` and `:778-780` with row 16 in §9 item 6's form (row 1 eight; 2, 4, 5, 6,
7, 13, 14, 16a, R5a, R5a-map, R5b, 18 one each; 8, 10 three each; 9 five new; 11,
15, 16, 17, 19 two each; 12 four; 3 and R5p none), fifty-two now, fifty-three under
`N91`'s form (b) (§9 item 6). Step 4's own rows are 2 extended, 3, 4, 8's second
clause, 10, 20, 21 and 22.

### Owed outside this file

- `docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:561-569`: answered
  here; "a receiving start is a form the SPEC does not yet hold" reads as held at
  this SPEC's §11 item 2, with `unwrap` on the receiving session alone.
- `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:1314-1315`:
  `seal` returns `(DuplexSealed i (x-seal t))` and `start` `(DuplexStarted i u)`,
  each with the 8 B `v`; rows for `recv-start`, `unwrap` and `open`, each an
  indexed result.
- `docs/arcs/parts/crypto-primitives-K35.md:966`: `crypto/keyak` imports the sponge
  from step 3 for `b32-bytes`, and for `derive` at step 5.
- `docs/arcs/parts/crypto-primitives-K19.md:149`: the session splits into the
  sending `Riding` and the receiving `RecvRiding`, `unwrap` on the second alone,
  under KEYAKV2:182-183.
- `docs/arcs/parts/crypto-primitives-K30.md:264-269` and `:462-485`: a site row for
  a key derived for one seal, its open the form of item 8, with the rollback limit
  beside it; already owed by `docs/arcs/parts/crypto-primitives-K63.md:797-798`.
  `E414` gains the open and its receiving twin by revisit once `K30` writes them.
- `docs/arcs/parts/crypto-primitives-K63.md:529-536`: `seal` returns
  `(DuplexSealed j (x-seal t128))` holding `v`; `K_i`'s token comes from item 8's
  form; the verify's `open` takes `(FailCap j nm-duplex)`.
- `docs/arcs/parts/crypto-primitives-K47.md:195`: the acceptance replaces
  `recv-start`'s `Bytes` (item 3), beside the line `E414` already owes there.

**Prior art.** KEYAKV2 as pinned (FD-86) for the requirement, the exemption of an
unwrap-only session and the cost of a repeat; FD-99 (`records/findings.md:3695`)
for a nonce fixed per key against the nominal claim, which a key sealing once
meets. A cap counted per connection across keys is QUIC's (RFC9001:1821-1825
through FD-75, `docs/arcs/parts/crypto-primitives-K30.md:936-940`), and the cap
here is per receiving open until `K47`'s link state holds it. Returning the nonce
beside the output is the tree's own (`E246`). Query run over
`records/findings.md` headings for `replay`, `receiv`, `unwrap` and `nonce`: no row
prices a receive-only session or a typed replay refusal; none owed beyond `K47`'s
`KO4`.
