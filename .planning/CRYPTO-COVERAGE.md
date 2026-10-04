# Crypto coverage: attack surfaces matched to what covers them

Written 2026-10-03 at the end of the session that produced
`records/author-calls.md:607` to `:639`, on the author's *"note whats left to be
rounded out for crypto using attack surfaces matched to coverage"*. It is the
handoff for the crypto track. The design it summarizes is in
`.planning/ENCRYPTION-MAP.md`; the pinned evidence is `records/findings.md`
FD-54, FD-72, FD-74, FD-75 and FD-77.

⚑ **Read first, 2026-10-03, end of session.** The tables below predate eight rulings and the first two finished crypto documents. `.planning/DISPATCH-QUEUE.md` §Crypto track, resume here holds the current state, the next runs in order, the calls to put and the readings awaiting veto. What moved against these tables: P1 and P8, the width and the small members are ruled and the permutation is translated, minted as E205 and specced; P2, the keyed mode's design is `K3`, audited, and Keyak's standing is unresearched; P6, constant time is `crypto-primitives/K54`, last in the arc; A3, the commitment is exactly SHAKE256 at 64 bytes. The call census counts are stale by those rulings.

**State words.** `ruled`: the author ruled it and no design carries it yet.
`rostered`: an arc row holds it. `designed`: a design part exists. `built`: code
and a gate exist. `limit`: named, with no cover at this rung. `open`: an author
call is owed. `no row`: nothing in the tree holds it.

One fact stands over every row: of all this, only ChaCha20 and Poly1305 are
`built` (`lib/crypto/`). ⚑ Ruled 2026-10-03 (`:80`): they stay and are used for a
long first stretch, beside the one machine of `:639` that the roster builds. The
first cut of this file called their retirement a clerical close, and it was a call.

## Against the primitive

| # | surface | covered by | state | left |
|---|---|---|---|---|
| P1 | cryptanalysis of the unkeyed permutation | the published design unchanged (`:621`), 24 rounds against attacks reaching 6 (FD-54); the ladder's rungs 0 to 3 (`crypto-primitives/K15`, `K16`, `K38`) | `rostered`; `K2` holds a draft design | the width ruled 2026-10-03, f[1600] alone on every target (`:78`); the `K1` translation unwritten; the ladder's cost unmeasured; `K2`'s draft design predates its widened cell and the anchors (queue CO4) |
| P2 | attacks on the keyed mode | the built ChaCha20-Poly1305 for a long first stretch (`:80`); then the 12-round duplex (`:639`), deepest attack 9 rounds at 2^90 or more (FD-54) | `built` for the pair; `ruled`, `rostered` (`K19`) for the duplex | `K19`'s design; `K3`'s translation and the keyed capacity bound; the 3-round margin stated in the design; the pair's own margin holds no pin, and its key and nonce are untyped `Bytes` (`lib/crypto/poly1305.chiral:3-9`) |
| P3 | algebraic and expansion attacks on a light construction | avoided: Farfalle left out, nothing tuned under a published count (`:639`, FD-75) | `ruled` | nothing, unless Farfalle returns as a profile option, when degree, rolling-function and cube instruments are owed and hold `no row` |
| P4 | many keys attacked at once | 256-bit keys at every site; a context bound into every seal (FD-72 surface 2) | `ruled`, `rostered` (`K36`) | `K36`'s carrier exists nowhere in `lib/` |
| P5 | a quantum attacker | Grover's bound against 256-bit keys; tags tried live against a classical check (`:637`); collision carried apart from naming (`:638`) | `ruled` | a pin for NIST's cost model; the category of the KEM and the signature, `:657`, open |
| P6 | timing | the permutation's form, named lanes and no index (`.planning/CRYPTO-MODEL.md:230-247`) | by design for the permutation; `limit` on the built tag | the built Poly1305 picks its result with a branch on a secret carry (`lib/crypto/poly1305.chiral:108-131`), live while it carries the tags; the judgment's home and order, `:660`, open; FD-72 puts the check on emitted code; constant time on every password step (FD-74) |
| P7 | power, emission, faults, speculation | nothing | `limit`, `no row` | a research row; a run-time inverse check against faults; a row in the limit lens; a speculated read past a bounds check is `:656`, the other lane's |
| P8 | an implementation that computes the wrong function | the differential, the laws, the vectors, the mutants (`K15`, `K16`, `K24`, `K38`) | `rostered` | all unbuilt; one writer's misreading passes the first two (`.planning/CRYPTO-TRANSLATION.md:185-207`); the built pair is gated on RFC 8439's vectors alone (phase 31); the small widths ruled out 2026-10-03, the gate at f[1600] alone (`:661`) |

## Against keys and custody

| # | surface | covered by | state | left |
|---|---|---|---|---|
| C1 | a key read off a stolen, powered-off device | no root (`:599`); the ceremony (`:605`); capability factors (`:611`); Shamir with each share sealed and navigation encrypted (`:617`) | `ruled`; `key-custody/KC82` `designed` and held (queue CF3); `KC83`, `KC84` `rostered` | the factor set, `:597`, open; `K34`'s memory-hard derivation; a hardware anchor, without which a class A compartment is recomputable (`:634`) |
| C2 | a key or clear data read from RAM by a device | the register vault and the masked window, no clear byte in RAM (`.planning/ENCRYPTION-MAP.md` §Memory) | `rostered` as a proposal (`KC89`); the call is `:662` | research `KC3` and `KC94` first; its rung, since register custody is rung 2 unless `:600` brings it forward; keystream reuse on an overwrite; a secret kept out of every spill slot; several cores; measured cost |
| C3 | code on the CPU reading registers | nothing at rung 1 | `limit` (`.planning/ROOT-AUDIT.md` R38) | the register root's rung, `:600`, open; a device that writes RAM arrives here, row C11 |
| C4 | an old sealed state put back | the version in the key derivation (`:619`); a sealed tree with its root in the unlocker | `ruled`, `rostered` (`KC47`) | the design; a whole-device restore stays a `limit` at rung 1 (`:591`), and it revalidates a factor or dedication revoked after the backup |
| C5 | sealed pieces swapped or spliced | seals bound to id, owner, version and place (`:617`) | `ruled` | `K36`'s carrier |
| C6 | a compromised service | a compartment per service, on its own or inside a user (`:634`); four availability classes; views by dedication | `ruled`, `rostered` (`KC85` to `KC88`) | the classes as a set, `:663`; a background service inside a user, `:640`; what seeds the measured chain under no root (`KC88`, over `K35`); the designs |
| C7 | a user who was revoked | keys re-wrapped at once, data re-sealed in the background, the most sensitive shared without a key (`:636`) | `ruled`, `rostered` (`KC91`) | the design, over `KC49` |
| C8 | sharing across compartments | a dedication, with a key under the canonical profile (`:635`) | `ruled`, `rostered` (`KC90`) | `:581`'s second half, one person on two devices, open |
| C9 | a broken or truncated ceremony record | prevention first; the record a sealed split truth; a profile-set response (`:612`) | `ruled`, `rostered` (`KC74`, restated) | independent writers, which one device lacks (`records/key-custody.md` KS-60) and other stalls can be (`:593`); research on truncation (`KC82`'s RQ2, queue CF6); `KC82`'s revisit, held by the author (queue CF3) |
| C10 | a person coerced | nothing yet | `rostered` (`KC80`) | scheduled later |

## Against authenticity

| # | surface | covered by | state | left |
|---|---|---|---|---|
| A1 | a forged tag | 8 bytes only where gathered pieces assemble into nothing, 16 otherwise; the keyed permutation's tag only (`:637`); while Poly carries the tags every tag is 16 bytes (`:80`, the session's reading) | `ruled`, `rostered` (`K27`, restated) | each 8-byte site needs its binding to address and version, and waits on the keyed permutation |
| A2 | a forged answer between pieces | a tag on every answer, a signature on what travels, actions signed under a scheme of their own (`:618`) | `ruled`; `K44` to `K46` `rostered` | the action-signing scheme, undesigned; key confirmation, `no row`; the signature family, `:658`, open |
| A3 | a publisher showing two contents under one name | the name and the collision guard as two carriers: a short name on every reference, a 64-byte commitment once per publication; witnesses (`:638`) | `ruled`, `rostered` (`K5`, `K22`, `K28` restated; `K50` opened) | the witness log's home (`K42`); the reach model's §3 still states the mark per reference; which name a sealed value carries, `:664`, open |
| A4 | a stranger's key bound to the wrong name | introductions, transparency | `rostered` (`K42`) | research KS4 |
| A5 | substituted code | measured boot; a stateful hash-based signature for a build system; DDC | `limit` in part (`.planning/ROOT-AUDIT.md` R31) | deferred with the ownership-and-trust track; whether a signer may keep state, `:658`, open; when DDC is demanded, `:646`, the other lane's |
| A6 | a forged or stale verdict | a cached verdict sealed under the cache law (`K45`) | `rostered` | the verdict cache holds `no row`; the fork at `:630`, open |

## Against the wire

| # | surface | covered by | state | left |
|---|---|---|---|---|
| W1 | traffic recorded now and opened later | an AEAD under 256-bit keys; a link secret from an in-person seed, shares over routes, or a PAKE over ML-KEM (`:627`, FD-74) | `ruled`, `rostered` (`K12`, `K40`, `K41`) | `K12`'s design, with pairing at `:666`, the combiner at `:659` and the category at `:657`; research KS1 to KS4, KS6, KS7; the in-person pairing ceremony holds no row in either arc (`docs/arcs/crypto-primitives-arc.md:612-615`); cold contact holds no focus |
| W2 | who talks to whom, when, how much | cover, cadence, bitwise unlinkability (`.planning/REACH-MODEL.md:422-485`) | in the relay tier only | the relay question (`K43`, KS1), registered at `:665`; a standing bandwidth cost against the aim of small |
| W3 | which value is wanted | nothing | `limit`, marked research in the reach model | |
| W4 | a replayed packet | the nonce discipline (`K30`); a replay cache an attacker can grow (`.planning/REACH-MODEL.md:662-664`) | `rostered` | the cache's bound |
| W5 | a downgrade | no negotiation; the configuration in the domain separator (`K23`, `K28`) | `rostered` | |
| W6 | a length that reveals content, compression beside a secret | the compression fence (`K49`) | `rostered` | the secrecy grade it needs (queue GS2); the home of size-class padding |
| W7 | exhaustion: amplification by hop count, unbounded holder storage | nothing | `limit` (`.planning/REACH-MODEL.md:652-667`) | |

## Residues no row covers

A specification cannot be proven right (R29). One compiler lineage (R31). The
boot window before the IOMMU (R24). Access patterns in memory and on the wire.
An unknown attack on a published primitive: the seal and the tag have two constructions for a first stretch (`:80`), and every name, commitment and derivation has one.

## Author calls open on this track

| call | row |
|---|---|
| which widths the family starts with | ⚑ ruled 2026-10-03 at `:78`: Keccak-f[1600] alone on every target, an 8-bit device running it slower a stated goal |
| the category of the KEM and the signature | `:657` |
| the signature: stateless against stateful | `:658`, with the family (`C3`, `T10`) |
| the hybrid combiner | `:659`, research KS7 first |
| the constant-time judgment's home | `:660` |
| the `CRY` mint band | answered by `:69`, ruled 2026-09-06: bands are advisory, and the arc mints the next free number |
| the five optimization forks | `:629` to `:633`, reviewed |
| the factor set; two stalls on one device; the register root's rung | `:597`, `:598`, `:600`, reviewed |
| one person on two devices | `:581`, reviewed |
| the masked window and the four classes, as proposed | `:662` and `:663` |
| `K12`'s nine items | pairing at `:666`; the rest at `K12`'s design |

## Runs owed, in the queue

Done since the first cut: DW1 (CP-10), DW2 (KS-62) and DW3 (KS-63), which discharge
DU1, DU2 and the crypto arc's revisit. Owed: DW4 (the key-custody goal), DU3 (after
GS1), DU5 to DU7, CF3 (held by the author) to CF6, CS2's research KS1 to KS4, KS6,
KS7, CO3's KO1 to KO7, KM1, CO4, RA-2, AU1, AU2. Research runs carry two or three
questions and a hard stop, and go one at a time on the author's pick.

## Surfaces the tables lacked (added 2026-10-03)

Each is a surface an arc row or a finding already holds. The columns are the
tables' own.

| # | surface | covered by | state | left |
|---|---|---|---|---|
| P9 | a failed or weak entropy source | one linear source, and deterministic derivation after it (`K18`); the crossing is `native-protocol/N2` | `rostered`; `N2` unstarted | the design |
| P10 | a nonce repeated under one key | the nonce discipline (`K30`): a counter that only advances, or a linear nonce (FD-72 surface 3) | `rostered` | whether the mode resists misuse or the counter is unrepeatable by structure is `K30`'s to decide; the built AEAD takes its nonce as untyped `Bytes` |
| C11 | a device that writes RAM | the IOMMU mapping no compartment to any device, and a write caught by the tag at the next view (`KC60`) | `rostered`; `records/lenses/problems.md` PRB-51 `OPEN` | without an IOMMU a write reaches code execution, which is C3; research `KC4`; the window before the IOMMU is up (R24) |
| C12 | a spoofed prompt, a captured factor | input and display typed at their seams (`KC75`); the factor pipeline (`KC42`); FD-72 surface 5 | `rostered` | a machine owner watching live at rung 1 reads keystrokes, layer G1's limit; research RQ4 |
| C13 | the clock moved | the clock changes only through the ceremony (`KC73`) | `rostered` | `:590`; the host's clock at rung 1 |
| C14 | the dealer moment at enrollment | the key born inside the ceremony and split before anything leaves it (`.planning/ROOT-AUDIT.md` R39, `KC19`) | `rostered` | enrollment's mechanics are open (`KC19`) |
| C15 | a device or a factor lost, shares destroyed | recovery by re-sharing from K of the remaining factors (R40, `KC55`); robust decoding (`KC2`); denial of custody (`KC79`) | `rostered` | no recovery path exists yet (R40, serious); research `KC9`; `:582` |
| A7 | a tag or key made for one use accepted for another | a use label in the key, the tag and the customization bytes (`K23`, `K36`; FD-72 surface 6) | `rostered` | `K36`'s carrier |
| A8 | a valid set that never existed together, a counter pushed far ahead | a snapshot root over the set in the associated data, and a witnessed counter advance (FD-72 §3) | `no row` beyond `KC74` | queue AU1 rosters them |

## Read along the tree's own axes (2026-10-03)

- **The verb.** `PRINCIPLES.md` §5 asks which covers prevent and which detect. The typed covers prevent: a wrong key, context or use does not construct. The tags detect. The memory rows raise cost, in the secure datum model's own words.
- **The rung.** C2's cover and the map's memory rows need register custody, which `docs/definitions/trust-boundary.md:127-129` places at rung 2. Rung 1 gets it only through `:600`.
- **Independence.** One permutation sits under every name, commitment, derivation and signature. The seal and the tag have two constructions for a first stretch (`:80`).
- **Carriers.** Most `ruled` covers rest on types the tree lacks: the key-and-context index (`K36`, absent from `lib/`), the rung as a grade and the secrecy label (queue GS2), and the profile's guarantees clause with its conformance check (`KC82`'s U1 to U3, unrostered).
- **Lenses.** No `limit` in these tables holds a row in `records/lenses/limits.md`, so none carries the author's marker. A `no row` cell is unspoken territory in the lenses' sense.

## The call census, crypto and key custody (2026-10-03)

Every open call on this track is a row in `records/author-calls.md`. 37 stood
open after the sweep of 2026-10-03, which reviewed the older rows and registered
ten that lived only in `.planning`, the arcs and FD-74. ⚑ 35 stand open since `:78` and `:661` were ruled the same day. Calls go to the author
one at a time, each with a plain summary.

**To put now, evidence in hand, in this order.**

| row | the call | recommended |
|---|---|---|
| `:78` | ⚑ ruled 2026-10-03: which Keccak width is built first | f[1600] alone, on every target |
| `:661` | ⚑ ruled 2026-10-03: the small widths | none, the gate at f[1600] alone |
| `:660` | the constant-time judgment's home and order | both seams, before the kernels |
| `:658` | the signature family, and a signer's state | stateless hash-based |
| `:657` | the category of the KEM and the signature | per kind of site, canonical the highest its budget holds |
| `:79` | whether `N10` closes into the crypto arc | yes |
| `:53` | whether the secret's custody build comes forward | yes |
| `:629` to `:633`, with `:54` | the five optimization forks | as each row's review states |
| `:663`, `:640` | the availability classes; a background service inside a user | the four as a closed set; sealed with its user under the canonical profile |
| `:581`, `:583` to `:587`, `:592`, `:596`, `:597` | the key-custody forks | as each row states |
| `:664`, `:666` | a sealed value's name; pairing by a human secret | two names; the PAKE with a compared string |

**Research first, then the call.** `:582` after `KC9`. `:589`, `:600` and `:662`
together after `KC3` and `KC94`. `:659` after KS7. `:665` after KS1.

**Read as settled by rulings since, put for a veto.** `:588`, `:590`, `:593`,
`:594`, `:598`.

**Decided at a design stage, with no row until a design raises one.** The target
declaration and its cost model (`K13`: `C9`, `T2`, `T3`). A representation's
admission (`K14`: `T4`, `T5`). Where the laws and vectors live (`K16`, `K24`:
`T6`, `C7`, under `:546`). The materialization schedule (`K21`: `T16`, with
`:629`). The Winternitz parameter (`K9`: `T11`). The chunk size and fanout (`K6`:
`T14`). The user-naming refusal (`K17`: `T17`). The limb form (`K25`: `C11`). A
linear sponge state (`K4`, `K19`: `C12`). The grant across the wire (`K31`, after
KS6). Shares over routes, a key through a relationship, a key bound to a name
(`K40` to `K42`, after KS2 to KS4). The wide-block cipher (`K26`, after KM1). The
action-signing scheme of `:618`. What seeds the measured chain (`KC88`). The
in-person pairing ceremony, which holds no row.

**Readings standing for the author's veto, inside ruled rows.** `:80`, `:591`,
`:609`, `:612`, `:617`, `:619`, `:620`, `:627`, `:634`, `:635`, and `:637`'s
per-site lengths. Two more from the map: a boot stage's measurement at 32 B
against `:638`, and `T13` read as one digest under `:638` and `:639`.

**Held by the author.** `KC82`'s revisit (queue CF3). Coercion (`KC80`), scheduled
later. The size goal (queue SM1).

**Outside this walk.** `:601` and `:602`, the chirality machine. The reach
model's forks other than `R11`, `R17` and `R24`. `:646` and `:656`, the other
lane's.
