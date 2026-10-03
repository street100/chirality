# Crypto coverage: attack surfaces matched to what covers them

Written 2026-10-03 at the end of the session that produced
`records/author-calls.md:607` to `:639`, on the author's *"note whats left to be
rounded out for crypto using attack surfaces matched to coverage"*. It is the
handoff for the crypto track. The design it summarizes is in
`.planning/ENCRYPTION-MAP.md`; the pinned evidence is `records/findings.md`
FD-54, FD-72, FD-74, FD-75 and FD-77.

**State words.** `ruled`: the author ruled it and no design carries it yet.
`rostered`: an arc row holds it. `designed`: a design part exists. `built`: code
and a gate exist. `limit`: named, with no cover at this rung. `open`: an author
call is owed. `no row`: nothing in the tree holds it.

One fact stands over every row: of all this, only ChaCha20 and Poly1305 are
`built` (`lib/crypto/`), and the keyed-mode ruling (`:639`) retires them under
the one machine, which `.planning/CRYPTO-MODEL.md` `C1` and `C10` still list as
open. A clerical close is owed.

## Against the primitive

| # | surface | covered by | state | left |
|---|---|---|---|---|
| P1 | cryptanalysis of the unkeyed permutation | the published design unchanged (`:621`), 24 rounds against attacks reaching 6 (FD-54); the ladder's rungs 0 to 3 (`crypto-primitives/K15`, `K16`, `K38`) | `rostered`; `K2` holds a draft design | the width, `:78`, open; the `K1` translation unwritten; the ladder's cost unmeasured; the arc's revisit against the ladder ruling (queue KR-L) |
| P2 | attacks on the keyed mode | the 12-round duplex (`:639`), deepest attack 9 rounds at 2^90 or more (FD-54) | `ruled` | `K19`'s design under the ruling; `K3`'s translation and the keyed capacity bound; the 3-round margin stated in the design |
| P3 | algebraic and expansion attacks on a light construction | avoided: Farfalle left out, nothing tuned under a published count (`:639`, FD-75) | `ruled` | nothing, unless Farfalle returns as a profile option, when degree, rolling-function and cube instruments are owed and hold `no row` |
| P4 | many keys attacked at once | 256-bit keys at every site; a context bound into every seal (FD-72 surface 2) | `ruled`, `rostered` (`K36`) | `K36`'s carrier exists nowhere in `lib/` |
| P5 | a quantum attacker | Grover's bound against 256-bit keys; tags tried live against a classical check (`:637`); collision carried apart from naming (`:638`) | `ruled` | a pin for NIST's cost model; the category of the KEM and the signature, `open` and unregistered |
| P6 | timing | the permutation's form, named lanes and no index (`.planning/CRYPTO-MODEL.md:230-247`) | by design | the judgment for field arithmetic and sampling has two homes, `E60` and `native-protocol/N5`, `open`; constant time on every password step (FD-74) |
| P7 | power, emission, faults, speculation | nothing | `limit`, `no row` | a research row; a run-time inverse check against faults |
| P8 | an implementation that computes the wrong function | the differential, the laws, the vectors, the mutants (`K15`, `K16`, `K24`, `K38`) | `rostered` | all unbuilt; one writer's misreading passes the first two (`.planning/CRYPTO-TRANSLATION.md:185-207`) |

## Against keys and custody

| # | surface | covered by | state | left |
|---|---|---|---|---|
| C1 | a key read off a stolen, powered-off device | no root (`:599`); the ceremony (`:605`); capability factors (`:611`); Shamir with each share sealed and navigation encrypted (`:617`) | `ruled`; `key-custody/KC82` `designed` and held (queue CF3); `KC83`, `KC84` `rostered` | the factor set, `:597`, open; `K34`'s memory-hard derivation; a hardware anchor, without which a class A compartment is recomputable (`:634`) |
| C2 | a key or clear data read from RAM by a device | the register vault and the masked window, no clear byte in RAM (`.planning/ENCRYPTION-MAP.md` §Memory) | proposed in session, `no row` | the author's confirmation of the mechanism; rows beside `KC62` (queue DU2); several cores; measured cost |
| C3 | code on the CPU reading registers | nothing at rung 1 | `limit` (`.planning/ROOT-AUDIT.md` R38) | the register root's rung, `:600`, open |
| C4 | an old sealed state put back | the version in the key derivation (`:619`); a sealed tree with its root in the unlocker | `ruled` | a design row; a whole-device restore stays a `limit` at rung 1 (`:591`) |
| C5 | sealed pieces swapped or spliced | seals bound to id, owner, version and place (`:617`) | `ruled` | `K36`'s carrier |
| C6 | a compromised service | a compartment per service, on its own or inside a user (`:634`); four availability classes; views by dedication | `ruled` | rows (queue DU2); the measured key chain (`K35`); the classes' confirmation as a set |
| C7 | a user who was revoked | keys re-wrapped at once, data re-sealed in the background, the most sensitive shared without a key (`:636`) | `ruled` | a row |
| C8 | sharing across compartments | a dedication, with a key under the canonical profile (`:635`) | `ruled` | `:581`'s second half, one person on two devices, open |
| C9 | a broken or truncated ceremony record | prevention first; the record a sealed split truth; a profile-set response (`:612`) | `ruled` | `KC74` restated; independent writers on one device (`records/key-custody.md` KS-60); research on truncation (`KC82`'s RQ2) |
| C10 | a person coerced | nothing yet | `rostered` (`KC80`) | scheduled later |

## Against authenticity

| # | surface | covered by | state | left |
|---|---|---|---|---|
| A1 | a forged tag | 8 bytes only where gathered pieces assemble into nothing, 16 otherwise; the keyed permutation's tag only (`:637`) | `ruled` | `K27` restated; each 8-byte site needs its binding to address and version |
| A2 | a forged answer between pieces | a tag on every answer, a signature on what travels, actions signed under a scheme of their own (`:618`) | `ruled`; `K44` to `K46` `rostered` | the action-signing scheme, undesigned; key confirmation, `no row` |
| A3 | a publisher showing two contents under one name | the name and the collision guard as two carriers: a short name on every reference, a 64-byte commitment once per publication; witnesses (`:638`) | `ruled` | `K5`, `K22`, `K28` restated; the witness log's home (`K42`); `T9`'s relocation written into `.planning/CRYPTO-TRANSLATION.md` |
| A4 | a stranger's key bound to the wrong name | introductions, transparency | `rostered` (`K42`) | research KS4 |
| A5 | substituted code | measured boot; a stateful hash-based signature for a build system; DDC | `limit` in part (`.planning/ROOT-AUDIT.md` R31) | deferred with the ownership-and-trust track |
| A6 | a forged or stale verdict | a cached verdict sealed under the cache law (`K45`) | `rostered` | the verdict cache holds `no row`; the fork at `:630`, open |

## Against the wire

| # | surface | covered by | state | left |
|---|---|---|---|---|
| W1 | traffic recorded now and opened later | an AEAD under 256-bit keys; a link secret from an in-person seed, shares over routes, or a PAKE over ML-KEM (`:627`, FD-74) | `ruled`, `rostered` (`K12`, `K40`, `K41`) | `K12`'s design and its nine items; research KS1 to KS4, KS6, KS7; cold contact holds no focus |
| W2 | who talks to whom, when, how much | cover, cadence, bitwise unlinkability (`.planning/REACH-MODEL.md:422-485`) | in the relay tier only | the relay question (`K43`, KS1); a standing bandwidth cost against the aim of small |
| W3 | which value is wanted | nothing | `limit`, marked research in the reach model | |
| W4 | a replayed packet | the nonce discipline (`K30`); a replay cache an attacker can grow (`.planning/REACH-MODEL.md:662-664`) | `rostered` | the cache's bound |
| W5 | a downgrade | no negotiation; the configuration in the domain separator (`K23`, `K28`) | `rostered` | |
| W6 | a length that reveals content, compression beside a secret | the compression fence (`K49`) | `rostered` | the secrecy grade it needs (queue GS2); the home of size-class padding |
| W7 | exhaustion: amplification by hop count, unbounded holder storage | nothing | `limit` (`.planning/REACH-MODEL.md:652-667`) | |

## Residues no row covers

A specification cannot be proven right (R29). One compiler lineage (R31). The
boot window before the IOMMU (R24). Access patterns in memory and on the wire.
Availability. An unknown attack on a published primitive.

## Author calls open on this track

| call | row |
|---|---|
| which widths the family starts with | `:78`; the session recommends Keccak-f[1600] on 64-bit targets and f[800] on 32-bit, one module |
| the category of the KEM and the signature | unregistered; put in session, set aside for the map |
| the signature: stateless against stateful | `.planning/CRYPTO-MODEL.md` `C3`, `.planning/CRYPTO-TRANSLATION.md` `T10` |
| the hybrid combiner | `C5`, `crypto-primitives/K11` |
| the constant-time judgment's home | `docs/arcs/crypto-primitives-arc.md:428-436` |
| the `CRY` mint band | queue, "Owed to the author" |
| the five optimization forks | `:629` to `:633` |
| the factor set; two stalls on one device; the register root's rung | `:597`, `:598`, `:600` |
| one person on two devices | `:581` |
| the masked window and the four classes, as proposed | `.planning/ENCRYPTION-MAP.md` |
| `K12`'s nine items | FD-74, when its design runs |

## Runs owed, in the queue

DU1 (the ceremony decision), DU2 (the key-custody arc), the crypto arc's revisit
against `:621`, `:637` to `:639` and the ladder ruling, DU3 (the grade decision,
after GS1), DU5 to DU7, CF3 to CF6, CS2's research KS1 to KS4, KS6, KS7, CO3's
KO1 to KO7, RA-2. Research runs cost 180k to 460k tokens each this session and
go one at a time on the author's pick.
