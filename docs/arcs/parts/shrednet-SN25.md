---
row: shrednet/SN25
arc: shrednet
title: the unsigned grant: a `Grant` that proves permission and names no holder (`records/author-calls.md:620`), checked at route formation as bearer bytes the endpoint issued, indexed `insecure`. Request honouring and ownership on the canvas side stay `canvas/G7`'s
kind: primitive
origin: new
req: 4, 5
status: draft
updated: 2026-11-22
---

# shrednet/SN25: the unsigned grant, sixteen bearer bytes compared by the tree's one constant-time compare

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a `Grant` exists as a shrednet value indexed `insecure`: bearer
  bytes the endpoint chose and handed out, naming no holder, with one equality
  that both the asker's gated router (`E381`) and the endpoint's check at its
  half-route's formation call, and that compares the bytes in constant form.
- **Serves:** requirement 4 of [[arcs/shrednet-arc]] (`docs/arcs/shrednet-arc.md:151`),
  "**Reach by identity, under rules.** A party is reached by its identity through
  hops and by no global name, and a rule is what puts a value up", through the
  gated position of `.planning/REACH-MODEL.md:106-113`; and requirement 5
  (`docs/arcs/shrednet-arc.md:156`), "**Insecure says so in its type, and the
  upgrade changes only the index.**", since the grant's upgrade is `SN35`
  (`docs/arcs/shrednet-arc.md:203`).
- **Goal:** [[goals/own-web]], condition 3 (`docs/goals/own-web.md:43`).
- **Consumers waiting:** `E381` (`shrednet/SN18`), whose step 0 stops until
  `SN25`'s `Grant`, its constant and its equality land
  (`docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:77`, `:125-128`)
  and whose `joined-gated` names `(Grant g)` (`:171`); `canvas/G7`
  (`docs/arcs/canvas-arc.md:80`), which keeps request honouring and ownership.

## 2. What the tree holds

Measured 2026-11-22 against the working tree.

- **Banks:** [[banks/capability]] defines a grant as "a capability in its active
  role, what a process brings to a crossing to authorize the action it attempts"
  (`docs/banks/capability.md:48-50`). [[banks/wire]] C4 joins the gated `route`'s
  `Grant` to capability Shard D and states that `:620` leaves a key match for
  `K31` to prove (`docs/banks/wire.md:502-505`); its Case 6, a grant presented
  across the wire, puts the secure form as a MAC under the issuing verifier's key
  (`docs/banks/wire.md:603-613`). No bank shard holds a built grant. The position
  is unswept in [[banks/attack-position]]: Shard 11 holds lookups keyed by public
  input (`docs/banks/attack-position.md:311-325`) and states that a secret-typed key
  "would sit with `E336`'s label" (`:321`). This run sweeps it (§The position), as
  the dispatch directed, and appends it to the bank's end.

| what exists | where | rung | reached by |
|---|---|---|---|
| the ruling: a capability is the yes from a typed key match and names no holder | `records/author-calls.md:620` | ruled | this row, `SN18` decision 5 (`docs/arcs/parts/shrednet-SN18.md:372`) |
| the ruling: where the verifier issued the grant, a MAC under its key proves possession; anonymity against the issuer is `K31`'s | `records/author-calls.md:627` | ruled | `SN35`, `crypto-primitives/K31` (`docs/arcs/crypto-primitives-arc.md:232`) |
| the tag width rule: 16 B wherever gathered pieces could build meaningful information | `records/author-calls.md:637` | ruled | `SN10`'s 16 B end-to-end slot |
| the proposed grant width, 16 to 32 B, marked proposed | `.planning/ENCRYPTION-MAP.md:80` (S3) | proposal | nothing |
| the gated signature and the gate at route formation alone; a grant proves permission, never identity | `.planning/REACH-MODEL.md:106-117` | DESIGNED | `E381` |
| the introduction sealed to the endpoint under its grant; the precondition that the asker holds a grant | `.planning/REACH-MODEL.md:238`, `:716` | DESIGNED | `SN22`, open |
| the gated router's use: a route joined under a grant serves only when the presented grant is equal by `SN25`'s equality | `docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:219-221`; gate row G6 `:341-343`; mutant M3 `:380` | SPEC draft | `E381`, unbuilt |
| no grant in a manifest; gated routes enter at run time | `docs/arcs/parts/shrednet-SN18.md:376` (decision 9) | DESIGNED | `E381` |
| the asker-side compare is the asker's own grant against its own table; the endpoint's compare is `SN25`'s | `docs/arcs/parts/shrednet-SN18.md:408` | DESIGNED | |
| the index: `(data CryptoForm () (insecure))`, producer constants spelled `<part>-crypto-form`, every data under the directory `CryptoForm`-first | `docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:27-40` | SPEC audited, unbuilt | every shrednet module |
| the sibling producer's pattern: `party-of` takes self-asserted key bytes; `mark-digest-same` is the tree's equality spelling for a shrednet value | `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:190`, `:223-224`, `:247-252` | SPEC draft | `E381`, `E391` |
| `lib/protocol/shrednet/`, any `(data Grant`, any `grant-` def outside `prog/prapanca` | `ls lib/protocol/shrednet` fails; grep of `lib/` and `prog/` for `(data grant`, `(def grant` finds only `prog/prapanca/chatter/turn.chiral:634` (`grant-for`) and `prog/prapanca/chatter/turn-test.prog:377-389` (`grant-get`, `grant-has`, `grant-ok`) | none | |
| the constant-form compare: `tag-eq` folds sixteen xored byte pairs into one `bor` and tests once at the end, so every byte is read wherever a mismatch sits | `lib/crypto/poly1305.chiral:230-239` | IMPLEMENTED | `aead-open` alone (`:253`); Phase 31's G6 flips ciphertext byte 0 (`tools/test/crypto.sh:49`, `:365`); no mutant touches the fold's shape |
| `tag-eq`'s byte read: `pl-at` answers 0 for an index at or past the length | `lib/crypto/poly1305.chiral:27-31` | IMPLEMENTED | so `tag-eq` of an empty `Bytes` against sixteen zero bytes answers true; safe in `aead-open`, whose two operands are 16 B by construction (`:248-253`) |
| every other byte equality in the tree exits at the first differing byte | `mark-bytes-same-from` (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:237-244`), `su-cmp-bytes` (`lib/prelude/string.chiral:76-89`) | IMPLEMENTED / SPEC | |
| the constant-time primitive, unbuilt; until it lands each compare or select on a secret is a named limit, the tag check among them | `docs/arcs/crypto-primitives-arc.md:1205` (`K54`); `E60` design (`docs/elements/catalog.md:202`, `docs/elements/ledger.md:249`) | DESIGNED | nothing |
| `E40`'s custody: `Secret` a porttype, bytes out only through `secret-reveal` | `lib/capability/secret.chiral:18-43` | IMPLEMENTED | no TAL routing row: grep of `lib/lowering/` for `secret-seal`, `secret-reveal` returns nothing |
| an entropy crossing | grep of `lib/ports/`, `crossing-wraps.chiral` and `target-linux.manifest` for `getrandom`, `urandom`, `entropy` returns nothing; `E215` design (`docs/elements/ledger.md:486`) | none | |
| a linear data is one with a quantity-1 field (`E242`) | `docs/definitions/status-ledger.md:210` | ENFORCED | a `Grant` with an ω `Bytes` field is unrestricted, as `E381`'s `(List (Pair (Grant g) (Route (Hop r))))` needs |
| the skeleton's printed parts: two ends, socket, route, protocol; no grant field | `docs/elements/specs/E394-connection-skeleton-one-unrestricted-record-SPEC.md:27`, `:432` | SPEC | |

**Prior art.** FD-46 (`records/findings.md:852`, the table at `:860`): Tor v3
client authorisation gates at descriptor formation with one keypair per client
pre-shared out of band, so the tree's own precedent for the gated position
distinguishes callers, which `:620` refuses for the grant. FD-71
(`records/findings.md:2667`, `:2683`, `:2701`): a macaroon is a bearer token the
target service mints with its key, and theft is answered by caveats on the
channel and short lives; that is `:627`'s secure form and `SN26`'s revocation.
FD-88 (`records/findings.md:3486`) pins the constant-time rules: no path, address
or variable-time operand may depend on a secret (`AUCTVERIF:48`, `CSSPECCT:51`).
Queries run with nothing matched: `records/findings.md` for `memcmp`,
`timingsafe`, `CRYPTO_memcmp` and `constant.time compar`; the published
constant-time compare idioms (OpenSSL's `CRYPTO_memcmp`, BSD's `timingsafe_bcmp`)
are unpinned and owed as research, and the design rests on FD-88's path rule
and the tree's own `tag-eq` alone.

## 3. The delta

Absent: the `Grant` value itself, its index constant, the way bytes become a
grant and leave it, and an equality safe against a short operand. The compare's
form exists (`tag-eq`) and is unsafe for an operand shorter than 16 B; the
index and its census exist as an audited SPEC; the consumer's face is fixed by
`E381` (`(Grant g)`, generic in `g`, compared by an equality it does not
define). Owned elsewhere and left there: where the endpoint holds the grants it
honours (`SN27`'s rule, "gated with the grant it accepts",
`docs/arcs/shrednet-arc.md:195`), the introduction that carries a grant
(`SN22`, `:190`), revocation (`SN26`, `:194`), the proof without revealing
(`SN35`), the canvas side (`canvas/G7`).

**Verdict:** a real delta, one small module.

## 4. The shapes

Two forks the tree leaves open: what a grant holds, and how it is compared.

### Shape A: sixteen bearer bytes, unrestricted, compared by `tag-eq` behind a width guard
- **Form:** `(data Grant ((g CryptoForm)) (grant (bs Bytes)))` and
  `(def grant-crypto-form CryptoForm insecure)` in
  `lib/protocol/shrednet/grant.chiral`; `grant-width` 16; `grant-of` takes bytes
  and answers `(Maybe (Grant grant-crypto-form))`, `some` exactly at 16 B;
  `grant-bytes` is the one exit, the bytes for `SN22`'s introduction;
  `grant-same` answers false unless both operands are 16 B, then `tag-eq`.
- **Costs:** the module imports `crypto/poly1305` for one def (a pure `cat A`
  module, no crossing, `lib/crypto/poly1305.chiral:22`); the grant's width is tied
  to the tag compare's. `E342`'s name check runs over a composite that now
  includes poly1305's and chacha's names (probe P1).
- **Forbids:** a short or long grant entering through `grant-of`; a second
  compare form in the tree; a grant that is linear.
- **Fit:** `:627` makes the secure grant a MAC token the verifier issued, and a
  MAC token is verified by a tag compare, so the upgrade keeps the compare and
  its width. `:637` puts 16 B where gathered pieces build meaning, and a forged
  grant is access. 16 B sits inside `.planning/ENCRYPTION-MAP.md:80`'s proposed
  range.

### Shape B: bearer bytes plus what the grant opens
- **Form:** `(grant (to (Party k)) (bs Bytes))`, the destination's party mark
  beside the bytes, so the value names its lock (`:620`, "a key whose type names
  what it opens").
- **Costs:** `Grant` gains `k`, breaking `E381`'s `(Grant g)` face
  (`docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:171`) and its
  audited parameter list; the asker's table already keys gated routes by the
  destination's digest (`:219-221`), so the field is stored twice; the
  destination rides in every introduction a ceremonial hop reads in the
  `insecure` form.
- **Forbids:** a grant presented to an endpoint other than the one named, which
  Shape A forbids already, since an endpoint compares against grants it chose.

### Shape C: the grant held as `E40`'s `Secret`
- **Form:** the bytes in a `Secret`, revealed for each compare.
- **Costs:** `secret-seal` and `secret-reveal` have no lowering route, so no
  native shrednet module can call them; `Secret` is linear, so `E381`'s table
  cannot copy one grant into each joined pair; every compare spends the value.
- **Forbids:** an unaudited read of the bytes, which Shape A gets from one
  named exit (`grant-bytes`), `secret-reveal`'s pattern
  (`lib/capability/secret.chiral:5-7`) without its porttype.

### The compare's sub-fork, under Shape A
- **A1, `tag-eq` reused at 16 B behind the width guard.** One compare form,
  one site for `K54` to check.
- **A2, a fold of its own at 32 B** (the AEAD key's width). A second statement
  of `tag-eq`'s fold, which drifts from the first; 32 B buys nothing against
  online guessing that 16 B lacks (§The position, row 4).
- **A3, `tag-eq` generalised to take a width and guard it.** The right end
  state for `K54`, and an edit to `lib/crypto/poly1305.chiral`, the
  crypto-primitives lane's module under Phase 31, which this row does not own.

## 5. The call

- **Chosen:** Shape A with A1. It is the only shape `E381`'s face admits
  unchanged, it reuses the tree's one constant-form compare, and its width is
  the width `:627`'s upgrade verifies at.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What a grant holds | RESOLVED: 16 bearer bytes, no holder, no destination | `records/author-calls.md:620`; the lock is the endpoint's own record of what it accepts (`docs/arcs/shrednet-arc.md:195`); Shape B breaks `E381:171` |
| 2 | The width | RESOLVED: 16 B | `records/author-calls.md:637`; `:627`'s MAC token verifies by tag compare; inside `.planning/ENCRYPTION-MAP.md:80` |
| 3 | The compare | RESOLVED: `grant-same` checks both lengths equal `grant-width`, then calls `tag-eq` | `lib/crypto/poly1305.chiral:230-239`; the guard closes `pl-at`'s zero read (`:27-31`); lengths are public |
| 4 | Linear or unrestricted | RESOLVED: unrestricted | `E381`'s `joined-gated` copies a grant into each pair (`:171`); bearer bytes copy on the wire in any case. `:620` places a key's position in linearity, and here the position is the table that holds it |
| 5 | Where the bytes come from at issue | RESOLVED: the endpoint program supplies them to `grant-of`, self-chosen as `SN16`'s party key is (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:223-224`) | insecure-first; no entropy crossing exists (§2). A named limit (§The position, row 3) |
| 6 | The byte source in the upgrade | DEFERRED(`shrednet/SN35`) | `:627` makes the secure grant a MAC under the endpoint's key, so its bytes are derived and drawn from `E215`'s cap. SN35's row text names the proof and not the source; the orchestrator may add the source to SN35's row, a clerical amendment |
| 7 | The endpoint's check | RESOLVED: in the `insecure` form the endpoint calls `grant-same` of the presented grant against each grant a rule accepts, before it forms its half-route; the verdict is a `Bool` | `.planning/REACH-MODEL.md:111-113`, `:238`; `docs/arcs/parts/shrednet-SN18.md:372` deferred the check here. Where the accepted grants live is DEFERRED(`shrednet/SN27`); acting on a false verdict by dropping silently is DEFERRED(`shrednet/SN22`) |
| 8 | One grant shared by many askers, or one per asker | DEFERRED(`shrednet/SN27`, `shrednet/SN26`) | a rule naming several grants revokes one without naming a holder (FD-46's point); the grant's face is the same either way |
| 9 | A printed form | RESOLVED: none; the bytes leave only through `grant-bytes` | `E394`'s skeleton holds no grant field (`E394 SPEC:27`); CWE-532 (§The position, row 6) |
| 10 | The constant-time property below the source form | DEFERRED(`crypto-primitives/K54`, `E60`) | `docs/arcs/crypto-primitives-arc.md:1205` names the tag check a site; reusing `tag-eq` keeps one site. Probe P4 reads the emitted code |
| 11 | Generalising `tag-eq` to take a width (A3) | DEFERRED(`crypto-primitives/K54`) | `K54` owns the compare sites; `grant-same` calls whatever `tag-eq` becomes |
| 12 | A hand-built grant through the open constructor | limit until `enforcement/N54` | every constructor leaves its module today (`docs/banks/attack-position.md:320`); `grant-same`'s width guard makes a hand-built grant of the wrong width compare false, and one of the right width is bytes the builder already knew |

No question needs the author.

## The position: Shard 11, a bearer secret compared against bytes nobody trusted

The endpoint compares sixteen bytes a stranger's introduction carried against a
grant it chose. Swept in session by this run as the dispatch directed, from the
pinned CWE research view (`CVCWECSV`, `.planning/sources/CVCWECSV.txt`), and
appended to [[banks/attack-position]] as "Shard 11, continued". No new
[[bug-classes]] row is claimed; the register's coverage of CWE-1254 is
unchecked by this run.

| # | class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|---|
| 1 | compare time revealing the matching prefix, so a grant is forged byte by byte | 208 (`:182`), 1254 (`:842`) | every byte equality but `tag-eq` exits early (§2) | construction in source: `tag-eq` reads all 16 bytes and tests once (`lib/crypto/poly1305.chiral:230-239`); gate: a census row that `grant-same` names `tag-eq` and the module holds no `bget`, with a mutant swapping in an early-exit compare; limit: the property below source is `K54`'s and unmeasured (P4). The endpoint's emission is a total function of `E347`'s schedule (`SN9`), so a compare's time does not reach the wire on its own |
| 2 | a short or empty grant matching an issued grant whose tail is zero | 1023 (`:709`), 697 (`:595`) | `pl-at` reads 0 past the end (`lib/crypto/poly1305.chiral:27-31`) | construction: `grant-of` answers `none` at any width but 16; gate: `grant-same`'s width guard, with a mutant dropping it reddening the 15 B row (P3) |
| 3 | grant bytes predictable to a guesser | 330 (`:288`), 340 (`:298`) | no entropy crossing (§2) | limit in the `insecure` form: the endpoint program chooses the bytes, as `SN16`'s party key is self-chosen; `SN35` derives them under the endpoint's key (`:627`), drawn through `E215` |
| 4 | online guessing at the endpoint | 307 (`:267`) | | construction: 2^128 values, each guess one introduction over a ceremonial route at `E347`'s fixed rate per link; limit: no lockout per source, since the endpoint names no holder (`:620`) |
| 5 | the grant read in transit and replayed | 294 (`:254`), 319 (`:278`), 522 (`:444`) | the `insecure` frame writes key and tag slots as zeros (`docs/arcs/shrednet-arc.md:178`) | limit, said in the type: `grant-crypto-form` is `insecure` (requirement 5); `SN30` seals the payload end to end; `SN35` proves the match without revealing |
| 6 | the grant written to a log or printed | 532 (`:454`) | | construction: no printer arm; `grant-bytes` the one exit, greppable as `secret-reveal` is; gate: a census of `grant-bytes` sites against a residue naming `SN22`'s encoder |
| 7 | a grant stored in source | 798 (`:650`) | | construction by `E381`'s decision 9: no manifest holds a grant (`docs/arcs/parts/shrednet-SN18.md:376`); gated routes enter at run time |
| 8 | a grant honoured after it should end | 613 (`:525`), 672 (`:573`) | no revocation mechanised (`docs/arcs/shrednet-arc.md:194`) | limit until `SN26`: the grant carries no expiry; the endpoint ceasing to honour it is the revocation |
| 9 | the response telling a stranger whether the endpoint exists | 204 (`:178`), 203 (`:177`) | | construction by the reach model: an unauthorised party meets no refusal (`.planning/REACH-MODEL.md:111-113`); the check answers a `Bool`, and dropping on false with no answer is `SN22`'s |
| 10 | a grant for one endpoint accepted by another | 639 (`:544`), 863 (`:680`) | | construction: an endpoint compares only against grants it chose; the asker's table keys gated routes by destination and grant (`E381:219-221`) |
| 11 | the grant left in memory after use | 316 (`:275`), 226 (`:196`) | the arena never frees (`records/author-calls.md:749`) | limit in the `insecure` form: residency is `E336`'s label (Shard 9, `docs/banks/attack-position.md:265`) |

## 6. The mint packet

- **Elements:** one. The type, its constant, its constructor and exit and its
  equality constrain each other (the guard's width is the constructor's), and
  `E381` waits on all of them together.
- **Band:** `UNASSIGNED`. The arc holds no band (`docs/arcs/shrednet-arc.md:16`).
- **Depends on:** `E341` (the kind), `E342` (the name check), `tag-eq` in
  `lib/crypto/poly1305.chiral` (built). Builds before `E381`.
- **Catalog row:**
  `| E<NN> | **The unsigned grant: sixteen bearer bytes the endpoint chose, naming no holder, compared in constant form.** lib/protocol/shrednet/grant.chiral, CryptoForm first per E341: (Grant g) with one constructor holding the bytes at ω, so a grant is unrestricted and E381's joined-gated copies it into each pair; grant-crypto-form, the part's constant, insecure; grant-width 16; grant-of taking bytes and answering some at exactly 16 B and none otherwise; grant-bytes, the one exit, for shrednet/SN22's introduction; grant-same, the equality E381's gated router and the endpoint's check call, answering false unless both operands are 16 B and then lib/crypto/poly1305.chiral's tag-eq, whose fold reads every byte and tests once, so a short operand never meets pl-at's zero read. No printed form. The endpoint's accepted grants are shrednet/SN27's, revocation shrednet/SN26's, the proof without revealing shrednet/SN35's | primitive | records/author-calls.md:620 and :627; FD-46 (Tor v3 client authorisation, the gate at descriptor formation); FD-71 (macaroons, a bearer token the service mints); FD-88 (the constant-time path rule); the constant-time compare idioms owed research | internal | requirements 4 and 5 of the shrednet arc; shrednet/SN25's design, Shape A with A1 | SH |`
- **Ledger row,** appended after the ledger's last row:
  `| E<NN> | grant | design | the unsigned grant: Grant, grant-crypto-form, grant-width, grant-of, grant-bytes and grant-same over tag-eq in lib/protocol/shrednet/grant.chiral; the judge prog/gate-grant.chiral and front end tools/test/grant.sh; rows for equality, a differing byte 0 and 15, widths 0, 15, 17 at grant-of and at grant-same, the census that grant-same names tag-eq and the module holds no bget, the grant-bytes site census; run mutants for the width guard dropped, an early-exit compare, and grant-of at any width | shrednet/SN25, E341, E342, E381, shrednet/SN22, shrednet/SN26, shrednet/SN27, shrednet/SN35, crypto-primitives/K54, enforcement/N54 | SH |`
- **Size:** seven files, about 350 lines: `grant.chiral` about 45, the judge
  about 150, the front end about 90, a subject about 50, a residue file about
  15, one `MAP.md` row and one `run_phase` line. Basis: `E385`'s file set
  (`docs/elements/ledger.md:638`) at a smaller face, six defs against eighteen.
- **Probes the SPEC owes** (none run here; `contain.sh` is on hold):
  - **P1** a module importing `crypto-form`, `crypto/poly1305` and `E385`'s
    `mark` loads, compiles natively, and passes `E342`'s name check.
  - **P2** `(Grant g)` is unrestricted: a `(List (Pair (Grant g) X))` inside an
    `E27` map loads, and binding one grant twice is admitted.
  - **P3** `tag-eq` of a 15 B grant against 16 B whose last byte is 0 answers
    true, the case the width guard exists for; `grant-same` of the same pair
    answers false.
  - **P4** the emitted code of `te-fold` and `grant-same` holds no branch whose
    condition reads a byte value; the loop's branch reads only the index.
  - **P5** `grant-of` at widths 0, 15, 16, 17: `none`, `none`, `some`, `none`.
  - **P6** a hand-built `(grant "short")` through the open constructor
    compares false against an issued grant.
  - **P7** Phase 138's census accepts the module, and a grant at `secure` fails
    to load.
- **Related:** [[arcs/shrednet-arc]], [[arcs/parts/shrednet-SN18]],
  [[arcs/parts/shrednet-SN1]], [[banks/attack-position]], [[banks/wire]],
  [[banks/capability]].
