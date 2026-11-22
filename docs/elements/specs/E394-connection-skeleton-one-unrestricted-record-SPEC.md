---
element: E394
slug: connection-skeleton-one-unrestricted-record
title: "**The connection skeleton: one unrestricted record of every established part of a connection, each field held or opaque, the socket the …"
design: arcs/parts/shrednet-SN40.md
status: audited
updated: 2026-11-22
---

# E394 SPEC: **The connection skeleton: one unrestricted record of every established part of a connection, each field held or opaque, the socket the …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN40.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

> **Text-level SPEC.** Written 2026-11-22 at `1ae7a8c5` while builds and
> probes are on hold on this VM: nothing was compiled or run for it, and no
> row below is measured. The design's probes P1 to P4 (design `:86-104`) are
> the design stage's readings, cited as such. Every reading this plan needs is
> Step 1, the measure-first step, which the implementation run executes
> before it writes anything, and whose expected readings are predictions.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/skeleton.chiral` holds
  `(Protocol l)` (`pr-stream`, `pr-tether`, `pr-pool-bus`),
  `(SkeletonField l X)` (`sf-held`, `sf-opaque`) and
  `(ConnectionSkeleton l k s)` with its five fields, client, destination,
  socket, route and protocol, each a `SkeletonField`, and one reader per
  field. `lib/protocol/shrednet/mark.chiral` gains `socket-of`, the mark of
  the party's 24 B name, the service's byte count as 8 B little-endian and the
  service's bytes, and the two arm spellings `mark-alg-word` and
  `mark-chunk-word`. `lib/protocol/shrednet/skeleton-print.chiral` turns each
  part into a `Term` printed by `surface/pretty`'s `pp-term-doc`, a digest as
  48 lowercase hex characters, the text reading back by `surface/sexp` to the
  tree its `Term` gives. Phase 176 (`tools/test/skeleton.sh`, judged by
  `prog/gate-skeleton.chiral`) holds the socket's golden digest, its size,
  its distinctness over party and service, each reader, the read-back, two
  golden printed texts, the hex of every byte, the kind and index refusals,
  and the three modules under an empty port set, with nine module mutants run
  on pinned red sets.
- **Chosen shape:** K1, S1, O1, C2, P-a (design §5, `:254-262`), the face at
  `:264-320`, decisions 1 to 14 at `:326-339`. This element builds the
  record, `socket-of` and the printers; the connection's four fields,
  `connection-open`'s new arguments, `connection-skeleton-of` and
  `ConnectionSkeletonR` are `E357`'s, already written into its SPEC by its
  revisit SN-22 (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md` §8,
  `:710-844`), and `E357` builds after this element (decision 14, `:339`).
- **Non-goals:** every `E357` form named above, and `E357`'s rows SK1 to SK4,
  X6 and mutants M38 to M43 (`E357` SPEC §8). A decoder of the printed text
  (decision 9, `:334`). The peer credential's carrier (decision 7, `:332`,
  `shrednet/SN27`). How a destination learns the socket and the client
  (decision 10, `:335`, a named limit). Kept constructors
  (`enforcement/N54`). The index unfolding (`checker-core/CK64`). No
  compiler change.

## 2. What the code forces

Read 2026-11-22 at `1ae7a8c5`, text only. `E341`, `E342`, `scriba/S16`,
`E385` and `E357` are unbuilt: `lib/protocol/shrednet/` does not exist, so
every shrednet target below is the audited SPEC text of its element, and Step
0 re-reads each one as landed.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `E385`'s mark module, its SPEC Step 2 (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:172-284`) | `socket-of` over `mark-make`, `mark-digest-bytes`, `mark-digest-get`, `party-mark`, `mark-digest-word` and the `socket` constructor at `socket-crypto-form` (design `:272-276`) | `mark-make (-> (0 l CryptoForm) Bytes (Mark l))` (`:213`), `mark-digest-get` (`:228`), `mark-digest-bytes` (`:230`), `party-mark` (`:232`), `mark-digest-word (-> I64 Bytes)` (`:209`), `(socket (sm (Mark l)))` (`:202`), `socket-crypto-form` (`:191`), each at the type the face applies it at. `mark-make`'s size is `blen` of what it hashes (`:216-219`), so a socket's size is 24 plus 8 plus the service's count | agrees |
| `E385`'s census N1, its SPEC `:74`, `:375-390` | `mark.chiral` answers its arm spellings and keeps the census (decision 9, `:334`) | N1 counts every `fnv1a-64` or `ch-whole` atom; the exempt file must read six (`:381-382`): the two data and `mark-make`'s four. `mark-alg-word` and `mark-chunk-word` each name their arm in a pattern, one atom each, so the exempt file reads eight. Their results are `Str` literals, which the reader returns as `s-str` (`lib/surface/sexp.chiral:12-16`), no site; the printer module spells no arm atom | **constrains:** Step 2 moves `prog/gate-mark.chiral`'s exempt count from 6 to 8 in the commit that adds the two defs, or Phase 174 reds between commits; `tools/test/mark.sh --record` then appends the next `CR-mark-arm` reading |
| `E385`'s mutant needles, its SPEC `:464-473` | none named | K1's `(lam (h) (bcat (pack-u32 (band h 4294967295)) (pack-u32 (shr h 32)))))`, K2's `(case (mark-tail-zero-from b mark-word-width)`, K3's `(case (=i (blen b) n)`, K4's `(case (mark-digest-same l d (mark-digest-get l (mark-make l b)))` and K7's `(import "prelude/fnv1a")` occur nowhere in Step 2's added text, so each still matches once (`tools/test/route.sh:46-54`, the count `edit` refuses on). K1 moves the count's encoding inside `socket-of` too; no Phase 174 row reads a socket built by `socket-of`, so its red set holds | agrees |
| `E341`'s census, its SPEC `:27-36` | every data takes `CryptoForm` first; the skeleton module owns no constant (decision 11, `:336`) | the three data take `(l CryptoForm)` first; `SkeletonField`'s second parameter is `(X (type 0))`, which the first-position rule does not read; neither new module spells `insecure` | agrees |
| `E342`'s name check, `docs/arcs/parts/shrednet-SN41.md` questions 5 to 7 (`:268-270`); its walk excludes field names (`docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:126`) | decision 13's names, free at `68888a50` (`:338`) | re-grepped at `1ae7a8c5` with `git grep -w` over tracked `.chiral`, `.prog`, `.port`, `.sh`, `.profile` and `.manifest` files: decision 13's names have no site. The face's "one reader per field" (`:295`) names no reader, and the printer needs a hex digit, a hex walk and an id-list builder that decision 13 does not list | **constrains:** the readers are `connection-skeleton-client`, `-destination`, `-socket`, `-route` and `-protocol`, on `connection-skeleton-of`'s prefix; the helpers are `skeleton-hex-digit`, `skeleton-hex-go`, `skeleton-hex` and `skeleton-ids-term`. Each has no site at `1ae7a8c5`, and no component is a reserved component word or the whole a reserved bare word (`docs/arcs/parts/shrednet-SN41.md:270`). The field binders make no global, and `socket` beside `E385`'s constructor is the design's P1 (`:96`) |
| `lib/surface/syntax.chiral:22-39`, `Term` | a `Term` per part; `t-lit-i` and `t-lit-s` the literal formers (`:34-35`) | `t-con (dn Str) (cn Str) (args (List Term))` (`:35`) builds a constructor by name, `t-lit-i` and `t-lit-s` (`:34`); no `Bytes` literal | agrees |
| `lib/surface/pretty.chiral:303-371`, `pp-term`; `:452-453`, `pp-term-doc` | one printer whose output is source (`:12-15`) | a nullary `t-con` prints its bare `cn` and one with arguments prints `(cn a …)` (`:344-348`); `t-lit-s` prints through `pp-quote` (`:284-287`, `:341`), which escapes a newline, a tab, a quote and a backslash (`:268-275`), none of which a hex digit or a constructor spelling holds; `t-lit-i` prints `i64->str` (`:340`). `d-tag` is zero width (`lib/prelude/doc.chiral:83`), and `doc->str` takes a width and a `Doc` (`:189-192`) | agrees |
| `lib/surface/sexp.chiral:286-287`, `read-all-forms`; `:12-16`, `Sexp`; `:35-36`, `FormPos`; `:44`, `MAX-DEPTH` | the text reads back to the same tree (P3, `:99`) | the reader answers `af-ok` over `FormPos` pairs or `af-err`, and refuses nesting past 200. The route prints as nested `cons` (P3's `skp-ids-term`), one level per step. A route through `connection-open` holds at most `h` steps, and every medium's `h` is 8 or 3 (`E357` SPEC `:192`, the `connection-closed-*` arms); the rows' routes hold at most three | **constrains:** the read-back holds under the reader's depth bound. A skeleton built by the open constructor with a route of about 190 steps prints text the reader refuses: the design's named limit on the open constructor until `enforcement/N54` (`:359`), carried to §5 |
| `lib/surface/sexp.chiral:180-186`, `esc-char` | S3's service `"\0"` (design `:383`) | the reader maps `\X` to `X` for every `X` but `n` and `t`, so `"\0"` is the one byte `0`, decimal 48 | **constrains:** the fixture builds the zero byte as `(bslice (pack-u32 0) 0 1)`, as `E385`'s fixtures build bytes 1, 255 and 237 (its SPEC `:296-297`) |
| `lib/prelude/route.chiral:21-22`, `route-of` | the route as `(Route I64)` (decision 12, `:337`) | `(route-of (first S) (rest (List S)))` | agrees |
| `lib/prelude/prelude.chiral:86-87` | none named | `str-cat` and `i64->str` are externs of the prelude | agrees |
| `records/bounds-census.md:3-8` | the hex digits by a closed case, no `bslice` or `str-sub` (`:300-302`) | every `str-sub` and `bslice` call in `lib/` and `prog/` carries a verdict; P1's printer reads `bget` only while `i < blen` | agrees: the modules and the judge add no `bslice` or `str-sub`; fixtures under `tools/test/samples/` may slice (`E385` SPEC `:79`) |
| the module form, design `:281`, `:296` | both modules `(cat A)` | `E357`'s Step 1 writes `(module protocol/shrednet/hop-table (cat A) (alt upper))` after its imports (`E357` SPEC `:176-179`), as `lib/prelude/route.chiral:19` does; `E385`'s mark module carries none (its SPEC `:168-170`); the design's probe overlay carried none | **constrains:** both modules carry the form after their imports. Step 1's MF1 runs the probes with it |
| the compiler closure | none named | `skeleton-print` imports `surface/syntax` and `surface/pretty`, which the compiler closure holds; no module of the closure imports a `protocol/` module (`E385` SPEC `:65`) | agrees: the three modules are leaves and the build owes no generation |
| `MAP.md:113-130`, the `lib/` tree block | one `MAP.md` line (design size, `:401-407`) | the block lists directories; `E341` writes the `shrednet/` line (`E341` SPEC `:150-151`) | **constrains:** no `MAP.md` line |
| gate row K1 (design `:386-388`) | a party at the socket field and a socket at the client field, each refused, each with a twin (P2b) | P2b was measured at `E357`'s connection (`:98`); the skeleton form is unprobed | **constrains:** Step 1's MF4 runs both at the skeleton |
| gate row K2 (design `:388`); `docs/arcs/parts/shrednet-SN7.md:841-844`; `E357` SPEC `:838-840`, `:875-876`, `:901-903` | *"a `Connection`'s parts at another index refused"* | `Connection` lands after this element (decision 14), so this element's gate cannot name it. `ConnectionSkeleton` takes the same party and socket parts as `k` and `s` (decision 11). While `checker-core/CK64` is unbuilt two distinct index constants are distinct types, so a `(Party mark-crypto-form)` at a skeleton field typed `(Party party-crypto-form)` refuses, as `E385`'s R3 refuses `(party (mark-of …))` at `(Party party-crypto-form)` (its SPEC `:71`); once `CK64` unfolds a constant (`docs/arcs/checker-core-arc.md:682`) both are `insecure` and it loads (`E341` SPEC `:43`, `:384-386`) | **constrains:** K2 is carried at the skeleton, pinned to today's refusal, and `CK64`'s build re-pins it, as `E341`'s R3. K2 at the connection stays without a home (§5) |
| the design's predicted red sets (`:393-396`) | M1, the count dropped, reds S3; M2, the nibbles swapped, reds S2 and T4; M4, two `Protocol` arms swapped in `protocol-term`, reds T3 | the party's name is a fixed 24 B, so the name followed by the service is already a distinct byte string for every distinct pair: under M1, `""` against the zero byte and `"ab"` against `"a"` still give two sockets, and only S2 and S4 (the size 24 plus the count) read red. Two arms swapped still print apart, so T3 stays green under a swap. M2, the nibbles swapped (S2 and T4 predicted), leaves S2 green: the rows child prints `s2` as decimals, and the hex reaches only T4 and the digests T5 prints. S1's party half, S3 and T1 have no mutant in the design | **constrains:** M1's red set is S2, S4 and T5; M2's is T4 and T5; M4 is one arm misprinted, `pr-stream` printing `pr-tether`, which T3 and T5 read; M7, M8 and M9 join for S1, S3 and T1; row F1 (each reader) and its mutant M6, row T5 (a golden printed text), and M5 (the port set) join. The design's parties *"chosen so the bytes would otherwise run together"* (`:384-385`) do not exist under a fixed-width name, so S3 runs over one party |
| the goldens S2, T2, T5 | one golden socket digest for a fixed key and service, little-endian (`:382-383`) | derived, not measured: a Python mirror of RFC 9923's FNV-1a-64 (FD-238, `records/findings.md:6762`) and `E385`'s layout gives, for `party-of "dest-key"` and service `canvas`, the socket digest bytes `189 69 223 60 188 40 49 238` then sixteen zeros and size 38; it reproduces `E385`'s V1 lines for `a` and `foobar` (its SPEC `:359-360`). Size 38 is P1's reading (`:96`) | **constrains:** Step 1's MF6 confirms each golden on the tree before the judge holds it |
| `tools/test/run-tests.sh`, the phase | one phase line (`:401-407`) | `run_phase` lines reach 165 (`:440-441`); SPECs claim 166 to 175 (`E385` 174, `E386` 175). `Phase 176` and `run_phase 176` occur nowhere under `docs/`, `records/`, `tools/` or `.planning/` at `1ae7a8c5`, working tree included | **constrains:** Phase 176, re-grepped at Step 0; the line cut against the index's copy |
| the registration witness, `prog/gate-registration.chiral:31-38` | none named | every judge is named by a `judge_build` call or the one assignment it reads | **constrains:** one `JUDGE=` line, as `tools/test/route.sh:39` |
| the fixtures' link index | none named | the skeleton's `l` is the link part, whose constant `node-link-crypto-form` is `E357`'s (`E357` SPEC `:181`) and absent when this element builds; `E341`'s census walks `git ls-files lib prog` alone (`E341` SPEC `:66`) | **constrains:** each fixture that needs a link index defines `(def skf-link-crypto-form CryptoForm insecure)`; the judge and the modules spell no `insecure` |
| fixture and judge names; `tools/test/arity.sh:39-44` | none | three censuses grep `lib prog tools` for `^\((def\|data\|declare) <name>`; no `skf-` or `gsk-` head exists at `1ae7a8c5` | **constrains:** fixtures take `skf-`, the judge `gsk-`; fixtures under `tools/test/samples/e394/`, which Phase 44's top-level compile does not read (`E385` SPEC `:78`) |

- **Constraints carried into §3:** the order `E341`, `E342`, `scriba/S16`,
  `E385`, then this element, with `E357` absent; Phase 174's exempt count to 8
  in Step 2's commit and a new `CR-mark-arm` reading; the five readers and
  four helpers by name; the module form; the zero byte by `bslice`; the route
  read-back under the depth bound; no `MAP.md` line; K1 and K2 at the
  skeleton, K2 re-pinned by `CK64`; the red sets above, F1, T5 and M5 to M9;
  the goldens confirmed at MF6; `skf-link-crypto-form`; `skf-` and `gsk-`;
  Phase 176; the `JUDGE=` line.
- **Refusals:** none. Every target admits K1, S1, O1, C2 and P-a. The three
  corrections of the packet's predictions (M1, M2, M4) are gate arithmetic
  the packet left for this stage (*"Gate rows, for the SPEC to fix"*,
  `:381`), and change no shape.

**Prior art.** The design's stands: FD-118 (`records/findings.md:4087`,
`:4091`) pins the socket's form, SFS's HostID a hash of the key and SPKI/SDSI's
local name under a key, a service hashed with the party's name and no
registry. The gate's goldens rest on FD-238's RFC 9923 definition and
little-endian order, the vectors `E385`'s gate already holds. Queries of
`records/findings.md` this stage for `9293`, `socket pair` and `virtual port`
matched no row on point (`9293` hits a document number, `socket pair` Linux's
`socketpair` sockets); `onion` matched FD rows on Tor's per-link CircID
(`records/findings.md:1366`), which say nothing of the onion service's
virtual port. Owed, unpinned, as the design left them (`:106-117`): RFC
9293's socket pair, the conventional record a TCP connection holds its ends
in, and Tor's onion-service virtual port, a service number beside the
key-derived address and outside it, the opposite of
`records/author-calls.md:793` (a). Neither moves a row here: that ruling fixes
the service inside the digest.

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check (writes nothing)

- **Target:** none written.
- **Change:** at the build's HEAD confirm `E341`, `E342`, `scriba/S16` and
  `E385` have landed: `run_phase 138`, `run_phase 139` and `run_phase 174` in
  `tools/test/run-tests.sh`; `lib/protocol/shrednet/crypto-form.chiral` and
  `lib/protocol/shrednet/mark.chiral` tracked, the second holding `E385` Step
  2's defs at the signatures §2's first row cites; `prog/gate-mark.chiral`
  printing `exempt lib/protocol/shrednet/mark.chiral 6` from one literal 6
  (read its text and fix that needle); Phase 174 green on HEAD. Confirm
  `lib/protocol/shrednet/hop-table.chiral` absent (`E357` builds after this
  element, decision 14). Re-run §2's name grep over the face, the readers,
  the helpers, `skf-` and `gsk-`; confirm `lib/protocol/shrednet/skeleton.chiral`,
  `lib/protocol/shrednet/skeleton-print.chiral`, `tools/test/samples/e394/`,
  `prog/gate-skeleton.chiral` and `tools/test/skeleton.sh` absent; re-grep
  `Phase 176` and `run_phase 176`. Any miss stops the run and returns to the
  session.
- **Size:** none.

### Step 1: the measure-first probes (writes nothing in the tree)

- **Target:** a scratch overlay outside the tree.
- **Change:** each probe below compiles on the promoted `bin/chirality-bin`
  through `tools/contain/contain.sh`, one at a time, at the cap the session
  sets (the design's probes ran at `-m 1024` and peaked at 47 MB, `:86-88`,
  `:99`), each root resolved by `chirality_blob_file "<overlay>:lib:prog"`
  over an overlay holding Step 2's `mark.chiral` and Steps 3 and 4's modules
  as written below, over the landed tree. Each reading is recorded beside
  its probe in the stage's report, with peak memory. Any reading other than
  the expected one stops the run and returns to the session, naming the
  probe: a refusal of a §3 text is a `revisit` of this SPEC, and of the
  design where it reaches a shape.

  | # | form | expected | gates |
  |---|---|---|---|
  | MF1 | P1 and P3 (design `:96`, `:99`) at this SPEC's text: the module form, the readers, the helper names; Step 5's `rows.chiral` | compiles; the rows child prints every line of §4's table and `end`, exit 0, stderr empty | the module texts, RC |
  | MF2 | P4 (`:100`) at this SPEC's text: Step 5's `a1.chiral` | compiles under `(profile skf-p (ports) (target skf-svc))`; with M5 applied, refused naming `put` outside the port set of `skf-p` | A1, M5 |
  | MF3 | Phases 138 and 139 in a scratch worktree of HEAD (`git worktree add`, never a stash) holding Steps 2 to 4's files | both phases green, Phase 139 naming no collision and no reserved word over the new names | §2's `E341` and `E342` rows |
  | MF4 | K1 at the skeleton: `k1r-socket` and `k1r-client` of Step 5, and their twins | each refused file exits non-zero with no non-empty ELF and its last non-empty stderr line `load: type mismatch`; each twin runs to 42 | K1 |
  | MF5 | K2 at the skeleton: `k2r` and `k2a` of Step 5 | `k2r` `load: type mismatch`; `k2a` runs to 42 | K2 |
  | MF6 | the rows child's `s2`, `s4` and both text blocks | `s2` and `s4` read §4's lines; each text block reads back to §4's golden tree | the goldens S2, S4, T2, T5 |
  | MF7 | each of M1 to M9 applied by Step 6's `edit` to a scratch `lib/` copy, the rows child, the six load fixtures and `a1` re-run over it | each mutant's red set equals §4's table; any row outside it, or a row of it green, stops the run | §4's red sets |
  | MF8 | Phase 174 in that worktree with Step 2's text and the exempt literal at 8 | every row ok, N1 printing `exempt lib/protocol/shrednet/mark.chiral 8`; with the literal left at 6, N1 red | Step 2's paired edit |

- **Size:** none in the tree; about 12 scratch files.

### Step 2: `socket-of` and the arm spellings, and Phase 174's exempt count (one commit)

- **Target:** `lib/protocol/shrednet/mark.chiral` (`E385`'s), appended after
  `mark-check`; `prog/gate-mark.chiral` (`E385`'s), one literal.
- **Change:** append this text, which carries no needle of `E385`'s §4 and no
  arm atom in its comments:

  ```
  ; a socket is the mark of (party, service): the party's 24 B name, the
  ; service's byte count as 8 B little-endian by mark-digest-word, then the
  ; service's bytes. The service is the destination's choice, unbounded; the
  ; empty service names a socket of its own. Built by E394 (design
  ; docs/arcs/parts/shrednet-SN40.md decisions 2 and 3).
  (def socket-of (-> (0 k CryptoForm) (Party k) Bytes (Socket socket-crypto-form))
    (lam (k p v)
      (socket (mark-make socket-crypto-form
        (bcat (mark-digest-bytes k (mark-digest-get k (party-mark k p)))
              (bcat (mark-digest-word (blen v)) v))))))

  ; the arms' spellings, which the printer reads (E394): only this module
  ; cases an algorithm or a chunking arm
  (def mark-alg-word (-> (0 l CryptoForm) (Mark l) Str)
    (lam (l m) (case m ((mark a d n c) (case a (fnv1a-64 "fnv1a-64"))))))
  (def mark-chunk-word (-> (0 l CryptoForm) (Mark l) Str)
    (lam (l m) (case m ((mark a d n c) (case c (ch-whole "ch-whole"))))))
  ```

  In `prog/gate-mark.chiral`, the literal Step 0 found pinning the exempt
  file's atom count moves from 6 to 8, and its header line naming six atoms
  says eight: the two data, `mark-make`'s four, and one pattern in each of
  `mark-alg-word` and `mark-chunk-word`. One commit, both files; before it
  Phase 174 reads every row ok and each red set as pinned, and Phases 138 and
  139 stay green.
- **Size:** S, 17 lines added, 2 changed.

### Step 3: the skeleton module

- **Target:** `lib/protocol/shrednet/skeleton.chiral`, new.
- **Change:** this text. The header spells no `insecure` and no needle of §4.

  ```
  ; skeleton.chiral -- the connection skeleton (E394,
  ; docs/elements/specs/E394-connection-skeleton-one-unrestricted-record-SPEC.md;
  ; design docs/arcs/parts/shrednet-SN40.md). Every connection has the same
  ; five established parts: its client, its destination, the socket, the route
  ; of link ids with the first link first, and the protocol, the first link's
  ; kind. Each field is held, or opaque when whoever holds this record does not
  ; hold that part, so the record's shape never depends on who holds it. A
  ; ConnectionSkeleton is the unrestricted told form of a linear connection,
  ; read from it by E357's connection-skeleton-of. Crosses nothing and owns no
  ; constant: each index is the caller's, one per part (SN1 decision 6).

  (import "prelude/prelude")
  (import "prelude/route")
  (import "protocol/shrednet/crypto-form")
  (import "protocol/shrednet/mark")

  (module protocol/shrednet/skeleton (cat A) (alt upper))

  (data Protocol ((l CryptoForm)) (pr-stream) (pr-tether) (pr-pool-bus))
  (data SkeletonField ((l CryptoForm) (X (type 0))) (sf-held (v X)) (sf-opaque))
  (data ConnectionSkeleton ((l CryptoForm) (k CryptoForm) (s CryptoForm))
    (connection-skeleton
      (client      (SkeletonField l (Party k)))
      (destination (SkeletonField l (Party k)))
      (socket      (SkeletonField l (Socket s)))
      (route       (SkeletonField l (Route I64)))
      (protocol    (SkeletonField l (Protocol l)))))

  ; one reader per field, each on one line
  (def connection-skeleton-client (-> (0 l CryptoForm) (0 k CryptoForm) (0 s CryptoForm) (ConnectionSkeleton l k s) (SkeletonField l (Party k))) (lam (l k s x) (case x ((connection-skeleton c d so r p) c))))
  (def connection-skeleton-destination (-> (0 l CryptoForm) (0 k CryptoForm) (0 s CryptoForm) (ConnectionSkeleton l k s) (SkeletonField l (Party k))) (lam (l k s x) (case x ((connection-skeleton c d so r p) d))))
  (def connection-skeleton-socket (-> (0 l CryptoForm) (0 k CryptoForm) (0 s CryptoForm) (ConnectionSkeleton l k s) (SkeletonField l (Socket s))) (lam (l k s x) (case x ((connection-skeleton c d so r p) so))))
  (def connection-skeleton-route (-> (0 l CryptoForm) (0 k CryptoForm) (0 s CryptoForm) (ConnectionSkeleton l k s) (SkeletonField l (Route I64))) (lam (l k s x) (case x ((connection-skeleton c d so r p) r))))
  (def connection-skeleton-protocol (-> (0 l CryptoForm) (0 k CryptoForm) (0 s CryptoForm) (ConnectionSkeleton l k s) (SkeletonField l (Protocol l))) (lam (l k s x) (case x ((connection-skeleton c d so r p) p))))
  ```
- **Size:** S, about 35 lines.

### Step 4: the printer module

- **Target:** `lib/protocol/shrednet/skeleton-print.chiral`, new.
- **Change:** this text, P1's printer (design `:96`) at this SPEC's names.

  ```
  ; skeleton-print.chiral -- one printed form per part of a connection (E394,
  ; docs/elements/specs/E394-connection-skeleton-one-unrestricted-record-SPEC.md;
  ; design docs/arcs/parts/shrednet-SN40.md decision 9). Each part becomes a
  ; surface Term printed by surface/pretty's pp-term-doc, the tree's one
  ; printer, whose output is source. A digest prints as its 24 bytes in 48
  ; lowercase hex characters inside a string literal, since Term has no Bytes
  ; literal. The text reads back by surface/sexp to the tree its Term gives; no
  ; decoder reads it into a value. A mark's arm spellings come from
  ; mark.chiral, the one module that cases them. A connection program that
  ; never prints does not import this module.

  (import "prelude/prelude")
  (import "prelude/list")
  (import "prelude/doc")
  (import "prelude/route")
  (import "surface/syntax")
  (import "surface/pretty")
  (import "protocol/shrednet/crypto-form")
  (import "protocol/shrednet/mark")
  (import "protocol/shrednet/skeleton")

  (module protocol/shrednet/skeleton-print (cat A) (alt upper))

  ; one lowercase hex digit for a value 0 to 15, a closed case
  (def skeleton-hex-digit (-> I64 Str)
    (lam (v) (case (=i v 0) (true "0") (false (case (=i v 1) (true "1") (false (case (=i v 2) (true "2") (false (case (=i v 3) (true "3") (false (case (=i v 4) (true "4") (false (case (=i v 5) (true "5") (false (case (=i v 6) (true "6") (false (case (=i v 7) (true "7") (false (case (=i v 8) (true "8") (false (case (=i v 9) (true "9") (false (case (=i v 10) (true "a") (false (case (=i v 11) (true "b") (false (case (=i v 12) (true "c") (false (case (=i v 13) (true "d") (false (case (=i v 14) (true "e") (false "f"))))))))))))))))))))))))))))))))

  ; byte i on, high nibble first, while i < blen b
  (declare skeleton-hex-go (-> Bytes I64 Str Str))
  (def skeleton-hex-go
    (lam (b i acc)
      (case (<i i (blen b))
        (false acc)
        (true (skeleton-hex-go b (+ i 1)
          (str-cat (str-cat acc (skeleton-hex-digit (shr (bget b i) 4))) (skeleton-hex-digit (band (bget b i) 15))))))))
  (def skeleton-hex (-> Bytes Str) (lam (b) (skeleton-hex-go b 0 "")))

  (def mark-term (-> (0 l CryptoForm) (Mark l) Term)
    (lam (l m)
      (t-con "Mark" "mark"
        (cons (t-con "MarkAlg" (mark-alg-word l m) nil)
        (cons (t-con "MarkDigest" "mark-digest" (cons (t-lit-s (skeleton-hex (mark-digest-bytes l (mark-digest-get l m)))) nil))
        (cons (t-lit-i (mark-size l m))
        (cons (t-con "Chunking" (mark-chunk-word l m) nil) nil)))))))
  (def party-term (-> (0 k CryptoForm) (Party k) Term)
    (lam (k p) (t-con "Party" "party" (cons (mark-term k (party-mark k p)) nil))))
  (def socket-term (-> (0 s CryptoForm) (Socket s) Term)
    (lam (s x) (t-con "Socket" "socket" (cons (mark-term s (socket-mark s x)) nil))))

  (declare skeleton-ids-term (-> (List I64) Term))
  (def skeleton-ids-term
    (lam (xs) (case xs
      (nil (t-con "List" "nil" nil))
      ((cons x more) (t-con "List" "cons" (cons (t-lit-i x) (cons (skeleton-ids-term more) nil)))))))
  (def route-term (-> (Route I64) Term)
    (lam (r) (case r ((route-of a rs) (t-con "Route" "route-of" (cons (t-lit-i a) (cons (skeleton-ids-term rs) nil)))))))
  (def protocol-term (-> (0 l CryptoForm) (Protocol l) Term)
    (lam (l p) (case p
      (pr-stream (t-con "Protocol" "pr-stream" nil))
      (pr-tether (t-con "Protocol" "pr-tether" nil))
      (pr-pool-bus (t-con "Protocol" "pr-pool-bus" nil)))))

  (def skeleton-field-term (-> (0 l CryptoForm) (0 X (type 0)) (-> X Term) (SkeletonField l X) Term)
    (lam (l X f x) (case x
      ((sf-held v) (t-con "SkeletonField" "sf-held" (cons (f v) nil)))
      (sf-opaque (t-con "SkeletonField" "sf-opaque" nil)))))

  (def connection-skeleton-term (-> (0 l CryptoForm) (0 k CryptoForm) (0 s CryptoForm) (ConnectionSkeleton l k s) Term)
    (lam (l k s x) (case x ((connection-skeleton c d so r p)
      (t-con "ConnectionSkeleton" "connection-skeleton"
        (cons (skeleton-field-term l (Party k) (lam (v) (party-term k v)) c)
        (cons (skeleton-field-term l (Party k) (lam (v) (party-term k v)) d)
        (cons (skeleton-field-term l (Socket s) (lam (v) (socket-term s v)) so)
        (cons (skeleton-field-term l (Route I64) route-term r)
        (cons (skeleton-field-term l (Protocol l) (lam (v) (protocol-term l v)) p) nil))))))))))

  (def connection-skeleton-text (-> (0 l CryptoForm) (0 k CryptoForm) (0 s CryptoForm) (ConnectionSkeleton l k s) Str)
    (lam (l k s x) (doc->str 80 (pp-term-doc (connection-skeleton-term l k s x)))))
  ```
- **Size:** M, about 75 lines.

### Step 5: the fixtures

- **Target:** `tools/test/samples/e394/`, new. Each file opens with a one-line
  header naming its rows; names take `skf-`. Keys and services are the
  goldens' inputs: client `client-key`, destination `dest-key`, the variants'
  party `other-key`, services `canvas` and `canvaz`.
  - `rows.chiral`, no `compile-main`; imports `prelude/prelude`,
    `prelude/list`, `prelude/doc`, `prelude/route`, `ports/stdio`,
    `surface/syntax`, `surface/pretty`, `surface/sexp`,
    `protocol/shrednet/crypto-form`, `mark`, `skeleton`, `skeleton-print`.
    Defines `skf-link-crypto-form`, the skeletons below at
    `(ConnectionSkeleton skf-link-crypto-form party-crypto-form socket-crypto-form)`,
    `skf-term-sexp` (a `t-con` with arguments to an `s-list` headed by its
    `cn`, a nullary one to `s-sym` of its `cn`, `t-lit-i` to `s-i64`, `t-lit-s`
    to `s-str`, any other former to `s-sym "?"`) and `skf-sexp-same`.
    Skeletons: `p1`, every field held, client and destination `party-of`
    their keys, socket `socket-of` of the destination over `canvas`, route
    `(route-of 3 (cons 5 (cons 7 nil)))`, `pr-stream` (P1's); `hop`,
    `sf-opaque` but the route `(sf-held (route-of 5 nil))` (P1's); five
    variants of `p1` differing in one field each, `v-client` and
    `v-destination` (that end `party-of "other-key"`), `v-socket` (service
    `canvaz`), `v-route` (`(route-of 3 (cons 5 nil))`), `v-protocol`
    (`pr-tether`); and `v-bus`, `v-protocol` with `pr-pool-bus`. Entry
    `skf-rows` at `(=> I64 I64)` prints, in order, then `end`, and answers 0,
    asserting nothing:
    - `s1 <a> <b> <c>`, each `same` or `differs` by `mark-digest-same` over
      the socket marks' digests: (`dest-key`, `canvas`) against itself;
      against (`dest-key`, `canvaz`); against (`client-key`, `canvas`);
    - `s2 <24 bytes>`: the digest bytes of `socket-of` (`dest-key`,
      `canvas`), space-separated decimals;
    - `s3 <a> <b>`: under `dest-key`, the empty service against the one zero
      byte `(bslice (pack-u32 0) 0 1)`; `ab` against `a`;
    - `s4 <n> <n> <n> <n> <n>`: `mark-size` of the socket marks over the
      empty service, the zero byte, `a`, `ab`, `canvas`;
    - `f1 <field> equal|differs|unread`, for `client`, `destination`,
      `socket`, `route`, `protocol`: `p1`'s text read by `read-all-forms`
      gives one `s-list`, whose item 1 to 5 is compared by `skf-sexp-same`
      with the read of `doc->str 80 (pp-term-doc (skeleton-field-term …))`
      over that field's reader's answer and its part's builder; `unread`
      when either read is not one form;
    - `t1 <label> equal|differs|unread` for `p1`, `hop`, `v-client`,
      `v-destination`, `v-socket`, `v-route`, `v-protocol`, `v-bus`:
      `connection-skeleton-text` read by `read-all-forms` to one form,
      compared with `skf-term-sexp` of `connection-skeleton-term`;
    - `t3 <field> same|differs` by `str-eq` of the two texts: `client`
      (`p1`, `v-client`), `destination`, `socket`, `route`, `protocol`
      (`p1`, `v-protocol`), `bus` (`v-protocol`, `v-bus`);
    - `t4 <hex>`: `skeleton-hex` over the 256 bytes 0 to 255 in order, built
      by `bcat` of `(bslice (pack-u32 i) 0 1)`;
    - two text blocks, `text p1` and `text hop`, each that line, then
      `connection-skeleton-text` of the skeleton as printed, then `text-end`.
      No printed line is `text-end`: every one opens with a space or `(`.
  - `k1r-socket.chiral`, `k1a-socket.chiral`, `k1r-client.chiral`,
    `k1a-client.chiral`: one top-level def each, a skeleton at `p1`'s type.
    `k1r-socket` holds `(sf-held <the destination party>)` at the socket
    field, its twin the socket from `socket-of`; `k1r-client` holds
    `(sf-held <that socket>)` at the client field, its twin the party. The
    front end appends `(def compile-main (-> I64 I64) (lam (n) 42))`.
  - `k2r.chiral`, `k2a.chiral`: `p1` with the client `(sf-held (party (mark-of (str->bytes "client-key"))))`,
    a `(Party mark-crypto-form)` at a field typed `(Party party-crypto-form)`;
    its twin `(sf-held (party-of (str->bytes "client-key")))`. The same
    `compile-main`.
  - `a1.chiral`: `prelude/prelude`, `surface/sexp`, the kind, `mark`,
    `skeleton` and `skeleton-print`, `(target skf-svc (require skf-run (-> I64 I64)))`,
    `skf-run` answering the count of forms `read-all-forms` reads from
    `hop`'s text, `(profile skf-p (ports) (target skf-svc))`, no `(total)`.
    The front end appends a `compile-main` calling `skf-run`.
- **Size:** M, about 200 lines over eight files.

### Step 6: the judge

- **Target:** `prog/gate-skeleton.chiral`, new.
- **Change:** a raw entry module, entry `gate-skeleton-main`, on
  `E385`'s judge (its SPEC Step 5, `:338-398`): importing `prelude/prelude`,
  `prelude/list`, `prelude/string`, `ports/ports`, `runtime/proc`,
  `evidence/expect`, `evidence/gate-judge`, `surface/sexp`; no `protocol/` or
  `typing/` module, no `extern`, `porttype`, `str-sub` or `bslice`, and no
  atom `insecure`, `fnv1a-64` or `ch-whole`: the goldens holding those words
  are `Str` literals, read as `s-str`. Names prefixed `gsk-`. Its header lists
  inputs, rows and mutants, as `prog/gate-refine-empty.chiral:1-35` does.
  Inputs on stdin: `cc <path>`; `scratch <dir>`; `set base <dir>` and
  `mut <M> <dir>` for M1 to M9 (a set holds `rows.blob`, the six K blobs,
  `a1.blob` and the three module sources it was resolved over, `mark.chiral`,
  `skeleton.chiral`, `skeleton-print.chiral`); `mode full`.

  Each blob compiles as a child through `gj-run-argv`
  (`lib/evidence/gate-judge.chiral:164-168`), as `E385`'s judge does, then
  runs as a child. Rows over one set, goldens held as literals and never
  computed by the judge:
  - **RC** the rows child exits 0, stderr empty, its last line `end`. A rows
    child failing RC reds every rows line.
  - **S1** `s1 same differs differs`.
  - **S2** `s2 189 69 223 60 188 40 49 238` followed by sixteen ` 0`.
  - **S3** `s3 differs differs`.
  - **S4** `s4 32 33 33 34 38`.
  - **F1** `f1 client equal`, `f1 destination equal`, `f1 socket equal`,
    `f1 route equal`, `f1 protocol equal`.
  - **T1** `t1 <label> equal` for each of the eight labels.
  - **T2** the `text hop` block, read by `read-all-forms`, is one form equal
    to the read of the golden
    `(connection-skeleton sf-opaque sf-opaque sf-opaque (sf-held (route-of 5 nil)) sf-opaque)`.
  - **T3** `t3 client differs`, `t3 destination differs`, `t3 socket differs`,
    `t3 route differs`, `t3 protocol differs`, `t3 bus differs`.
  - **T4** `t4 ` followed by the 256 two-digit lowercase hex numbers `00` to
    `ff` in order, 512 characters, held as one literal.
  - **T5** the `text p1` block, read by `read-all-forms`, is one form equal to
    the read of the golden, compared as trees so the printer's line breaks
    are free:

    ```
    (connection-skeleton
      (sf-held (party (mark fnv1a-64 (mark-digest "a0c970191c563d0e00000000000000000000000000000000") 10 ch-whole)))
      (sf-held (party (mark fnv1a-64 (mark-digest "97a7bb705940809600000000000000000000000000000000") 8 ch-whole)))
      (sf-held (socket (mark fnv1a-64 (mark-digest "bd45df3cbc2831ee00000000000000000000000000000000") 38 ch-whole)))
      (sf-held (route-of 3 (cons 5 (cons 7 nil))))
      (sf-held pr-stream))
    ```

    The three digests are §2's derived goldens, confirmed at MF6; T5 and T2
    are the face's `connection-skeleton-text` at width 80, as printed.
  - **K1** each of `k1r-socket` and `k1r-client` exits non-zero with no
    non-empty ELF and its last non-empty stderr line exactly
    `load: type mismatch`; each twin compiles and runs to 42.
  - **K2** `k2r` refused the same way; `k2a` runs to 42. Its header names
    `checker-core/CK64` as the build that re-pins it.
  - **A1** `a1` compiles, exit 0 and a non-empty ELF. The ELF is not run.

  The base set must read every row ok. Under `mode full`, each `mut` set is
  first checked to hold a module source different from the base set's (equal
  reads that mutant red as unapplied), then judged by the same row functions,
  its whole red set compared with §4's table. The judge prints one line per
  row and per mutant and exits 0 only when every row is ok and every red set
  matches.
- **Size:** L, about 260 lines.

### Step 7: the front end

- **Target:** `tools/test/skeleton.sh`, new.
- **Change:** `E385`'s front end (its SPEC Step 6, `:400-425`) on
  `tools/test/route.sh`'s header and body: it judges nothing. `CC` from
  `CHIRALITY_COMPILE`, else `bin/chirality-bin`; `judge.sh` sourced;
  `JUDGE="$REPO/prog/gate-skeleton.chiral"` on one line. A `set_of LIB DIR`
  helper resolves each fixture with `chirality_blob_file "<lib>:$REPO/prog"`,
  appends its `compile-main` (`(skf-rows x)` at `(=> I64 I64)`; `42` for the
  K files; `(skf-run n)` for A1), and copies the three module sources from
  that lib. The base set resolves over `$REPO/lib`. A
  `mutant LABEL FILE NEEDLE REPL` helper copies `lib/` to a scratch directory
  (refusing a symlink), applies the edit with `route.sh`'s `edit`
  (`tools/test/route.sh:46-54`; refused unless the needle matches once and
  the file changed; a refused edit hands in the base sources, which the judge
  reads red), and resolves its set; §4's nine mutants are its calls. The
  judge is built with `judge_build "$JUDGE" gate-skeleton-main`
  (`tools/test/judge.sh:51-58`) and run last, its lines on stdin. No
  `timeout` and no stderr file: every deadline is the judge's
  (`records/author-calls.md:546`, `:547`).
- **Size:** M, about 110 lines.

### Step 8: the phase line and the census reading

- **Target:** `tools/test/run-tests.sh`; `records/census-readings.md`.
- **Change:** `run_phase 176 "the connection skeleton: socket-of, each field held or opaque, one printed form read back (E394)" skeleton.sh`
  after the last `run_phase` line, found by name. The patch is cut against the
  index's copy (`git show :tools/test/run-tests.sh`) and staged by
  `git apply --cached`, the line also added to the working copy, so no other
  lane's hunk enters it; the commit takes the whole index only when
  `git diff --cached --name-only` lists this step's paths alone, otherwise
  through a scratch index, `E385` Step 7's procedure (its SPEC `:427-439`).
  Steps 5 to 8 land as one commit, so the phase never runs without its judge.
  Then `tools/test/mark.sh --record` once on the green tree appends the next
  `CR-mark-arm` row, its `measured:` reading `exempt=8`, at the end of
  `records/census-readings.md` (append only: rows there are cited by line).
- **Size:** S, one line and one row.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 2, 3, 4 and 6 touch leaves
> outside the compiler closure (§2's closure row), so the promoted binary
> compiles them and nothing is promoted
> (`docs/definitions/working-discipline.md:23`, `:72`); the build confirms it
> by finding no `socket-of` or `skeleton-hex-go` label in the resolved
> `prog/compiler.prog` blob. With no promotion the build takes no promotion
> lock, and Phase 176 runs on the binary HEAD carries. The stage changes
> `lib/`, `prog/` and `tools/` and runs the suite, so it runs as the one gate
> stage live (`docs/decisions/decision-dispatch-cadence.md:56-60`).

## 4. Conformance gate

- **Baseline:** no skeleton, `socket-of` or printed part exists; Phase 176
  is absent; Phase 174 reads `exempt lib/protocol/shrednet/mark.chiral 6`.
- **Expected:** Phase 176 prints every row ok on the base set and each
  mutant's red set as pinned below; Phase 174 reads every row ok with the
  exempt count 8. Every needle occurs once, on one line, in its file's text in
  §3, and the front end's `edit` refuses any other count. The red sets are
  derived from the row arithmetic, not measured; MF7 measures them before the
  judge pins them.

  | mutant | edit (needle → replacement) | breaks | red set |
  |---|---|---|---|
  | M1 | `mark.chiral`: `(bcat (mark-digest-word (blen v)) v)` → `v` | the count dropped from the socket | S2, S4 (`24 25 25 26 30`), T5 |
  | M2 | `skeleton-print.chiral`: `(skeleton-hex-digit (shr (bget b i) 4))) (skeleton-hex-digit (band (bget b i) 15))` → `(skeleton-hex-digit (band (bget b i) 15))) (skeleton-hex-digit (shr (bget b i) 4))` | the nibbles swapped | T4, T5 |
  | M3 | `skeleton-print.chiral`: `((sf-held v) (t-con "SkeletonField" "sf-held" (cons (f v) nil)))` → `((sf-held v) (t-con "SkeletonField" "sf-opaque" nil))` | a held field printed opaque | T2, T3, T5 |
  | M4 | `skeleton-print.chiral`: `(pr-stream (t-con "Protocol" "pr-stream" nil))` → `(pr-stream (t-con "Protocol" "pr-tether" nil))` | a stream connection printed as a tether | T3 (`protocol same`), T5 |
  | M5 | `skeleton-print.chiral`: `(import "surface/pretty")` → that line, then `(import "protocol/render")` | the printer's empty crossings | A1 |
  | M6 | `skeleton.chiral`: `(SkeletonField l (Party k))) (lam (l k s x) (case x ((connection-skeleton c d so r p) c))))` → the same ending `d))))` | the client reader answers the destination | F1 (`client differs`) |
  | M7 | `mark.chiral`: `(bcat (mark-digest-bytes k (mark-digest-get k (party-mark k p)))` → `(bcat (str->bytes "")` | the party's name dropped from the socket | S1 (`same differs same`), S2, S4 (`8 9 9 10 14`), T5 |
  | M8 | `mark.chiral`: `(bcat (mark-digest-word (blen v)) v)` → `(str->bytes "")` | the service and its count dropped | S1 (`same same differs`), S2, S3 (`same same`), S4 (`24 24 24 24 24`), T3 (`socket same`), T5 |
  | M9 | `skeleton-print.chiral`: `(t-con "Protocol" "pr-pool-bus" nil)` → `(t-con "Protocol" "pr pool-bus" nil)` | a spelling that does not read back as one name | T1 (`v-bus differs`) |

  K1 and K2 rest on the kernel and carry no mutant, as `E357`'s X1 to X6 and
  `E385`'s R1 to R3: under `records/author-calls.md:549` they read as gated
  and unproven. RC, a precondition of every rows line, is red under any
  mutant that stops the rows child; none of M1 to M9 does.
- **Named phase:** Phase 176, `tools/test/skeleton.sh`, judged by
  `prog/gate-skeleton.chiral`. Phase 174 runs as before, its N1 at eight.
- **Mutant:** M1 to M9 above, each run by the phase over a scratch `lib/`.
- **Done when:** the suite is green with Phase 176 reading every row ok and
  every red set matching the table, Phase 174 green with
  `exempt lib/protocol/shrednet/mark.chiral 8` and the new `CR-mark-arm` row
  recorded, and Phases 138 and 139 green with the two new modules under their
  subject root.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The connection's four fields, `connection-open`'s ends and service,
    `connection-skeleton-of` and `ConnectionSkeletonR`, with rows SK1 to SK4,
    X6 and mutants M38 to M43: `E357`, by its SPEC §8 and §9, after this
    element. `E357`'s Step 0 confirms Phase 176 beside this element's
    modules (`E357` SPEC §9 fix 6).
  - K2 at the connection, a `Connection`'s part at another index: no home.
    `E357`'s X6 is K1's form (`E357` SPEC `:875-876`), and K2 refuses only
    until `checker-core/CK64`. The session places it. K2 at the skeleton is
    here, and `CK64`'s build re-pins it.
  - The read-back of a route deeper than the reader's bound of 200
    (`lib/surface/sexp.chiral:44`): reachable only through the open
    constructor, until `enforcement/N54` keeps it (design `:359`).
  - The peer credential's carrier: `shrednet/SN27` (decision 7).
  - The destination learning the socket and the client: no row (decision 10,
    the design's residue 5, `:427-429`), the session's to open or the limit
    stands.
  - A decoder of the printed text: no row; one that parses a told skeleton
    sweeps [[banks/attack-position]] Shard 4 first (decision 9).
  - Owed research, unpinned: RFC 9293's socket pair and Tor's onion-service
    virtual port, a `research` run if a later stage leans on either.
- **For the session:**
  - The ledger row reads rows *"S1 to S4, K1, K2, T1 to T4, A1; run mutants M1
    to M4"*; this SPEC adds RC, F1 and T5 and runs M1 to M9, with M1's, M2's
    and M4's red sets corrected (§2). Its size counted a `MAP.md` line, which is
    not owed.
  - `E385`'s SPEC reads N1's exempt count as six (`:381-382`); after Step 2
    the judge reads eight.
  - The design's residues 2, 3, 4 and 6 (`:420-432`) are the session's and
    the owning rows', untouched here.
  - `checker-core/CK64`'s row (`docs/arcs/checker-core-arc.md:682`) names no
    row its build re-pins. K2 here joins `E341`'s R3 and `E385`'s R3 as
    refusals that turn to loads when it lands; the row is the session's to
    amend.
- **Follow-on:** `pipeline-audit` at SPEC level on this file; then implement,
  after `E385` lands; then `E357`.
- **Related:** [[arcs/shrednet-arc]] `SN40`, `SN7` (`E357`), `SN16`
  (`E385`), `SN1` (`E341`), `SN41` (`E342`), `SN17` (`E391`), `SN12`
  (`E358`), `SN13` (`E379`), `SN27`, `SN31`; `scriba/S16`;
  `checker-core/CK64`; `enforcement/N54`; `E181`; `E350`; FD-118, FD-238.

## 6. SPEC audit, 2026-11-22

Run by `pipeline-audit` at SPEC level against the bundle of
`tools/pack/pack.py E394 --audit spec`, at HEAD `eb46a5c5`. Verdict:
**audited, text-level**, no blocking FLAG; the seven FIXes below made in
place. Nothing was compiled or run: builds and `tools/contain/contain.sh` are
on hold on this VM. The text holds; its readings are owed.

**What held.**

- **The goldens.** Recomputed in a scratch Python mirror of RFC 9923's
  FNV-1a-64 (FD-238, `records/findings.md:6762`) and `E385`'s layout (the
  8 B little-endian word, then 16 zero bytes): it reproduces `E385`'s four V1
  lines, and gives S2's bytes `189 69 223 60 188 40 49 238` and sixteen zeros,
  S4's `32 33 33 34 38`, S1's `same differs differs`, S3's `differs differs`,
  T5's three digests (`a0c970191c563d0e…` size 10, `97a7bb7059408096…` size 8,
  `bd45df3cbc2831ee…` size 38), and T4's 512 characters.
- **The red sets.** The same mirror run under M1, M7 and M8 gives each S row
  as §4 pins it (M1 `24 25 25 26 30`; M7 `same differs same`, `8 9 9 10 14`;
  M8 `same same differs`, `same same`, `24 24 24 24 24`). M1's correction
  holds: a fixed 24 B name keeps `""` against the zero byte and `ab` against
  `a` apart without the count, so S3 stays green and only S2, S4 and T5 read
  the drop. M4's holds: a swap of two arms prints them apart, so T3 needs a
  misprint. M2's predicted S2 does not hold, `s2` printing decimals (FIX 1).
  M3, M5, M6 and M9 follow from the row definitions in Step 5: F1 compares
  two texts from the same printer, so only a reader mutant reaches it; T1
  compares text with its own `Term`, so only a spelling that splits on read
  (M9) reaches it.
- **The needles.** Each of M1 to M9 occurs once, on one line, in §3's text
  over `E385`'s Step 2 module; `E385`'s K1 to K4 and K7 still occur once
  each; every module text and every mutated text balances its parentheses
  form by form. M7 and M8 call `str->bytes`, a prelude extern
  (`lib/prelude/prelude.chiral:91`), so no mutant stops the rows child.
- **The exempt count.** An atom count over `E385`'s Step 2 text plus Step 2
  here, comments and string literals dropped, reads eight `fnv1a-64` or
  `ch-whole` atoms, six of them `E385`'s (its SPEC `:381-382`). The literal
  and the two defs land in one commit, or N1 reds between them.
- **K2.** `k2r` is `E385`'s R3 (its SPEC `:71`) one field deeper; it refuses
  while `checker-core/CK64` is unbuilt and loads after (`E341` SPEC `:43`,
  `:384-386`), so `CK64`'s build re-pins it.
- **The order.** Decision 14 (design `:339`): `E357`'s SPEC §8 imports
  `skeleton`, never `skeleton-print` (`E357` SPEC `:176-179`), and its Step 0
  waits on this element's phase line (§9 fix 6).
- **Phase 176.** `Phase 176` and `run_phase 176` occur only in this SPEC
  across `docs/`, `records/`, `tools/`, `prog/`, `lib/` and `.planning/`,
  working tree included; `E383`'s SPEC, drafted since, takes 177.
- **Names.** Every name of the face, the readers, the helpers and
  `skf-link-crypto-form` has no `git grep -w` site at `eb46a5c5`; none meets
  a reserved word (`docs/arcs/parts/shrednet-SN41.md:270`).

**FIXes.**

1. §2's red-set row named M1 and M4 as the packet's corrected predictions
   and left M2's out: the packet's S2 under M2 does not read red, and T5
   does. The row, the refusals line and §5 name it.
2. The refusals line said two corrections; three.
3. §2's needle row and Step 7 cited `tools/test/route.sh:46-53`; `edit`
   closes at `:54`, as `E385`'s SPEC cites it.
4. Prior art cited a bare `:793` after a design citation, which reads as the
   design's line; it names `records/author-calls.md:793`.
5. Prior art said `9293` and `socket pair` matched nothing in
   `records/findings.md`; each matches incidental strings, none on point.
6. §5 named no home for `CK64`'s re-pin of K2; `CK64`'s row lists none. The
   session bullet names it beside `E341`'s and `E385`'s R3.
7. This section.

**Owed measurements.** Step 1's MF1 to MF8, in the implementation run before
it writes anything: the module texts compiling (MF1), A1 and M5 (MF2),
Phases 138 and 139 over the new names (MF3), K1 and K2 at the skeleton (MF4,
MF5), the derived goldens on the tree (MF6), each mutant's red set (MF7), and
Phase 174 at eight (MF8). A reading other than §3's predicted one stops the
run and returns to the session.

⚑ *Pointer, 2026-11-22, from `E405`'s SPEC audit.* `E405` Step 1 appends three
defs to `mark.chiral` (`mark-alg-canon`, `mark-alg-byte`, `mark-alg-of-byte`,
one arm atom each) and moves `prog/gate-mark.chiral`'s exempt literal by 3 in
the same commit
(`docs/elements/specs/E405-holdings-summary-bloom-filter-over-SPEC.md` §3
Step 1). If `E405` builds first, Step 0 here reads the literal at 9, not 6,
Step 2 moves it from 9 to 11, and MF8 reads 11; Step 2's text is appended
after `E405`'s.
