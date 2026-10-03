# The encryption map: what is sealed with what, when

Opened 2026-10-03 in session with the author, when the security-category call
was set aside for it. A draft for the author's correction, worked one site at a
time. Settled rows move to the arcs that own them.

## The author's direction, verbatim

2026-10-03: *"this one is complicated because we probably wont be able to do most hardened as we would like, or else face massive performance losses. We need to find the sweet spot between vulnerable to this attack but this oher things solves it anyway and it is not vulnerable another useful way. i think we should plan what we're gonna be able to encrypt with what when first"*.

Standing targets (`records/author-calls.md:628`): a 4 KB floor, a small wire,
run-time optimized, constant sealing and opening across many layers.

## What the tree already holds, unjoined

| source | what it gives the map |
|---|---|
| `docs/definitions/secure-datum-model.md:73-116` | the cost-multiplier stack for memory: encryption with the key in registers, uniform entropy, chaff, the bounded window, short residency, refresh, the encrypted split, access-pattern hiding; register-anchored MAC and versioning; redundancy; detection then response |
| `docs/definitions/secure-datum-model.md:133-145` | the per-datum policy: a datum's type declares which layers apply, and the compiler weaves them |
| `.planning/RUNG2-SECURITY-MODEL.md:41-85` | posture per grain, compiled in, frozen at staging; what each dial gives up when turned down |
| `.planning/REACH-MODEL.md:567-677` | the load by party (sender, hop, receiver) and the wire budget with its levers: an 8 B hop MAC, a 24 B digest, a seed in place of a key, size classes |
| `.planning/REACH-MODEL.md:422-485` | the observer ladder and the three defences: cover, cadence, bitwise unlinkability |
| `.planning/CRYPTO-TRANSLATION.md:341-422` | the two regimes: unkeyed for strangers, keyed for everything else, and what the key is worth |
| `docs/arcs/crypto-primitives-arc.md:700-705` | `K44` to `K49`: the keyed snapshot, the cache law, signature to tag, wire erasure, minimization, the compression fence |

## The sizing rule, proposed by the session

Three knobs, each sized by a different question. The category call dissolves
into them.

| knob | sized by | so |
|---|---|---|
| the key | who can record, and for how long | 256 bits everywhere. It costs nothing in the keyed regime and an offline attacker has unlimited time |
| the tag | ⚑ ruled 2026-10-03 (the register's tag row): whether gathered pieces can be assembled into anything meaningful | 8 B only where they cannot; 16 B for anything that breaks that; a profile guarantee per kind of site. A short tag is always the keyed permutation's, never a shortened polynomial tag |
| the name (a mark) | ⚑ ruled 2026-10-03 (the register's collision row): naming and collision are separate concerns with separate carriers | the name is short and rides every reference, 16 B keyed inside a domain and 24 B at the seam (proposed); the collision guard is a 64 B commitment held once per published value in the signed publication record. `T9`'s level moves there |

A site is at its sweet spot when the attack its knob leaves open is one of:
closed by another layer that fails independently
(`docs/definitions/secure-datum-model.md:118-131`, Rule B), limited to one
online attempt that raises an alarm, or worth less than it costs.

## The map

Basis: **S** stated in the tree at the cited line, **P** proposed by the session. ⚑ 2026-10-03: the keyed rows name the duplex the roster builds; until it exists the working seal and tag are the built ChaCha20-Poly1305, at 16-byte tags (`records/author-calls.md:80`, the session's reading).

### In memory and at rest, inside the domain

| # | what is sealed | when | with what | faces | also covered by | size, proposed |
|---|---|---|---|---|---|---|
| M1 | every resident datum, the outer layer | every access to protected memory. The hottest path | the keyed duplex, key in registers (S `secure-datum-model.md:78-80`) | a memory read by a device; an offline dump | per-compartment seals under it; short residency; refresh | key 256; confidentiality carries it |
| M2 | integrity of a datum in memory | on use | a MAC anchored in registers, and a version (S `:103-109`) | a blind write, a replayed old block | detection then response: a failed check re-keys (S `:114-116`), so each forgery is one attempt | tag 8 B (P) |
| M3 | a compartment | open and close | AEAD bound to id, owner, version, place (`records/author-calls.md:617`) | an offline image; swap, splice, rollback | the version in the key (`:619`); navigation hides where it sits | key 256, tag 16 B (P) |
| M4 | a layer's keys, wrapped by the layer above | once per session per layer, then cached in custody | one keyed permutation call (`docs/arcs/crypto-primitives-arc.md:161`) | as M3 | as M3 | 32 B key plus a 16 B tag (P) |
| M5 | navigation: where a compartment sits | every lookup | a keyed permutation over positions (`docs/arcs/key-custody-arc.md:528`) | structure read off a dump | uniform entropy (S `secure-datum-model.md:81-84`) | output as wide as the address space; key 256 (P) |
| M6 | a verified response between two pieces | every model answer. Hot | a tag from a keyed snapshot (`K44`, `records/author-calls.md:618`) | a forged answer from outside the two pieces | the user's dedication, the factors, the record (`:611`, `:614`) | tag 8 B on device (P); a signature if it travels |
| M7 | the ceremony's record | each ceremony | a keyed chain, each entry sealed; copies with independent writers (`:612`) | an altered or truncated record | the split copies; the ceremony refusing on a broken chain | chain value 16 B, entries as M3 (P) |
| M8 | a cached verdict or verification | each load | a tag under the cache law (`K45`) | a stale or forged entry | the epoch in the context; re-derivation on a checker change | tag 16 B (P) |
| M9 | a stored chunk and its name | each chunk written or read | AEAD per chunk; a keyed mark; a keyed tree (S `CRYPTO-TRANSLATION.md:341-370`) | an offline image | M3's compartment around it | a keyed mark of 16 B names it (P): no outsider computes marks, and an accidental collision among 2^40 chunks has odds near 2^-49 |
| M10 | a human factor turned into a key | each unlock | the memory-hard derivation (`K34`) | offline guessing of a weak secret | the other factors and capability factors (`:611`) | cost set per profile; deliberate |

### On the wire, between paired parties

| # | what is sealed | when | with what | faces | also covered by | size, proposed |
|---|---|---|---|---|---|---|
| W1 | a parcel's payload, end to end | every parcel | AEAD, wide-block on an unlinkable route (S `REACH-MODEL.md:458-473`) | every hop and observer, recording for later | nothing else. This is the confidentiality | key 256, tag 16 B (P) |
| W2 | a hop's header slice | every packet, every hop | one symmetric open (S `:593`) | an injected or altered packet | W1's tag catches the payload; the hop MAC only stops forwarding of junk | hop MAC 8 B (S `:622`, `:646`, the reach model's own lever) |
| W3 | a hop's key material | every packet, every hop | derived from the route key and a nonce on a ceremonial route (S `:640-642`) | | | 0 B on the wire (`K47`) |
| W4 | the payload peel | every packet, every hop, unlinkable routes only | a wide-block pass, no tag (S `:594`, `:463`) | correlation by content across hops | cadence and cover (S `:470`: all three defences or none) | key 256 |
| W5 | the replay check | every packet, every hop | one keyed hash into the cache (S `:596`) | a replayed packet | W1's nonce discipline | 8 to 16 B keyed (P) |
| W6 | cover | every slot, busy or idle (S `:583`) | W1's seal on a dummy | traffic existing at all | | the standing cost: one seal per slot, 20 to 200 KB/s per link (S `:451-452`) |
| W7 | a message key | each message, each layer | one KDF call from the link secret (S `:511`) | | forward secrecy by deletion | 0 B on the wire |
| W8 | a link secret | once per relationship | an in-person seed; shares over routes (`K40`); the PAKE (`K12`, FD-74) | | | in person 0 B; PAKE about 1.2 KB each way, once |

### At the stranger seam

| # | what is sealed | when | with what | faces | also covered by | size, proposed |
|---|---|---|---|---|---|---|
| S1 | a public value's name | each public value | the unkeyed mark (S `CRYPTO-TRANSLATION.md:350`) | a publisher serving two values under one name; a second preimage | witnessed logs catch equivocation (`records/findings.md` FD-72, surface 9) | ⚑ ruled 2026-10-03 (`records/author-calls.md:638`): a 24 B name on every reference, and a 64 B commitment once per publication (`crypto-primitives/K50`) |
| S2 | a publisher's claim | each publication; verified once per fetch, then cached (`K46`) | a hash-based signature (`K8`, `K9`) | forgery of a publisher | the cache law bounds reuse | category 1 or 3, the small variant; stateful where the signer is a build system (P). ⚑ Both are calls now, `records/author-calls.md:657` and `:658` |
| S3 | a grant shown across the wire | each presentation | a MAC token where the verifier issued it (`K31`) | replay, linking | the dedication (`:614`) | 16 to 32 B (P) |

### Boot and code

| # | what is sealed | when | with what | faces | also covered by | size, proposed |
|---|---|---|---|---|---|---|
| B1 | a stage's measurement | each boot | an unkeyed digest | a substituted stage | DDC and a second leg (`.planning/ROOT-AUDIT.md` R31) | 32 B (P). ⚑ The session's question under `records/author-calls.md:638`: a measurement binds a builder to one stage, which is the commitment's job at 64 B |
| B2 | a stage's signature | each boot, off the message path | a stateful hash-based signature, the case SP 800-208 approves it for (S `CRYPTO-TRANSLATION.md:297-320`) | a forged stage | measured boot | under 8 KB (S `:329-339`) |
| B3 | a verdict on loaded code | each load | M8 | | | as M8 |

## Where the time goes, in order

1. M1 and M2, memory, every access.
2. W6, cover, every slot whether or not there is traffic.
3. M6, verified responses, every model answer.
4. W2, W4, W5, three operations per packet per hop on an unlinkable route.
5. W1 and M9, per byte, at the keyed round count.

Everything else runs once per session, per relationship, per boot or per
publication.

## Open, for the author

- Whether this is the full list of sites.
- Each proposed size above.
- ⚑ Ruled since: the name and the commitment (`records/author-calls.md:638`), and
  the keyed round count, one 12-round duplex (`:639`). The tag rule's per-site
  lengths (`:637`) and B1's 32 B stand for the author's veto. Every open call is
  listed in `.planning/CRYPTO-COVERAGE.md` §The call census.

## Memory: no clear byte in RAM (worked with the author, 2026-10-03)

The author's canonical goal: full memory, in-memory caches and storage sealed at
several layers, *"like luks with layers but tresor style and active instead of
one time at boot full unlock no layers"*, with a TRESOR style that *"never puts
clear in memory and instead it outputs as it calculates into a field with
another layer of obfuscation that shreds after use"*. Configurable, canonical
the full form.

| where clear data may live | capacity | standing |
|---|---|---|
| registers | about 2 KB with wide vector registers | TRESOR's place. Unreadable from the bus |
| the CPU cache as a window | tens of KB | research precedent (Copker 2014, Mimosa 2015; from memory, pins owed). Needs CPU modes that are slow or disabled, and a device read of the window's own address is served from the cache. Set aside |
| a masked window in RAM | unbounded | **the mechanism proposed**: working data sits in RAM under a keystream whose key lives only in registers. A load unmasks into a register, a store masks on the way out. Destroying the key erases the window in one step |

**One operation.** Enter a critical section; unwrap down the chain in registers
(outer, user or service, bundle, entry); stream sealed bytes in, compute in
registers, and send results out sealed under the destination's key or masked
under the operation's key; shred the key slots and the mask key; leave. The
working vault is vector registers, wrapped on preemption under a key in the
debug registers, which the context switch never saves.

**The layers, against the tree.**

| layer | in the tree |
|---|---|
| the outer full encryption, seen into only through register custody | `key-custody/KC81`'s restatement only (`docs/arcs/key-custody-arc.md:528`); no row designs it |
| a user's compartment | a stall per person; `records/author-calls.md:598` open |
| a service's compartment | new 2026-10-03: a kind of compartment that sits on its own under the outer layer or inside a user's compartment |
| a bundle | top-level and nested bundles (`docs/goals/key-custody.md:112-113`) |
| an entry's key | per entry |

**Cost.** Sequential work runs at about the sealing speed. Random access into a
large masked window costs one permutation call per cold cache line. The mask is
full strength, since a snapshot is kept forever. Every figure is unmeasured here.

**Limits.** A masked window is malleable, so what outlives the operation goes
back sealed with a tag. The pattern of lines touched is visible. Code on the CPU
reads registers (`docs/definitions/secure-datum-model.md:147-158`). ⚑ An overwrite
reuses keystream, and a writing device reaches the CPU: `records/author-calls.md:662`.

**Answered** at `records/author-calls.md:634`, in the section that follows. It was:
nothing secret until a person's first ceremony; a hardware anchor; or by
profile, with a pre-unlock service typed at a lower rung.

## Services: autorun or credentialed, sealed in full either way (2026-10-03)

Ruled by the author on the service row of `records/author-calls.md`. The mode
decides which factors release a compartment's key and nothing else.

| class, proposed | the key is available | holds |
|---|---|---|
| A, verified boot | once the measured chain checks out | a hop's routing state, the record keeper |
| B, a manual start for the background | from a person's start of that service until it stops, its dedication expires, or power-off; the person locking does not end it (the author, 2026-10-03: *"manual start for bg run too not only manual run once"*) | the service's own compartment and the views dedicated to it at start |
| C, while unlocked | while that person's compartment is open | a user's own data. The default |
| D, one run | one ceremony, one run | roots, grants, succession, a service run once |

- An autorun compartment's key is derived down the measured chain
  (`crypto-primitives/K35`), its factors all capabilities
  (`records/author-calls.md:611`): the stack's measurements, the service's mark,
  its certificate, its dedication.
- One service may hold compartments of several classes.
- A service that declares nothing is class C and does not autorun.
- Limit: with no hardware anchor a class A key is recomputable from the disk
  and the genuine measurements, so class A is typed at a lower rung there.
- Precedent, from memory, pins owed: DICE for the measured key ladder; Android's
  Direct Boot and iOS's data protection classes for availability classes.

## Storage: the same chain pointed at disk (proposed 2026-10-03)

| | LUKS | here |
|---|---|---|
| unit | the volume, one key | the compartment, its key wrapped by its parent |
| unlock | once at boot | per compartment, on demand, sealed on close |
| the key | in kernel RAM for the session | in the register vault while open |
| a block | encrypted, no integrity by default | sealed with a tag bound to compartment, index and version |
| layout | a plain filesystem under the cipher | block locations derived under the navigation key |
| rollback | undetected | a keyed tree over the blocks, its root's version in the unlocker (`records/author-calls.md:619`) |
| the cache | clear pages in RAM | sealed blocks, unsealed into the masked window at use |
| the slots | one secret per slot | the split root and factor shares (`key-custody/KC31`) |

- The sealed cache is the cost over LUKS: a hot read pays an unseal outside the
  window. Unmeasured.
- A small public area holds the shares and their commitment, so an image shows
  whose format it is and how the factors are arranged.
- ⚑ Ruled (`records/author-calls.md:635`): deduplication by keyed mark runs within
  a compartment, and nothing crosses by coincidence.

## Sharing across compartments (ruled 2026-10-03)

Nothing crosses by coincidence; a dedication carries it (the register's
cross-compartment row). Deduplication by keyed mark runs within a compartment.

| | a key and a dedication, canonical | a dedication alone |
|---|---|---|
| the other user holds | the content key wrapped for them, and the dedication | the dedication |
| who opens it | they do | something of the sharer's that is running |
| while the sharer is locked | works | works only through a background service left up |
| to forge | two things | one |
| a revoke | re-keys | drops the dedication |

**Revocation, ruled 2026-10-03** (the register's revoke row). A revoke re-wraps
the per-item keys at once and shreds the old compartment key. The data is
re-sealed under fresh per-item keys in the background, high-value first. The
most sensitive things are shared by dedication alone. Lazy re-sealing is a
lighter profile's option.

## Two tiers of the one machine (worked 2026-10-03, then superseded by the keyed-round ruling that closes this file)

The author, on the keyed round count: *"can i ask if we have a better
environment to implement and improve farfalle though? id imagine the guarantees
and structure we give kinda plays right towards it. but we'd play around with
amount of rounds and tune it. We'd find minimum full secure to use often with +
big secure to use less often and to reinforce minimum secure. Which plays out
naturally with peripheral devices and full os so"*.

**Why the environment suits it.** A reduced-round keyed construction falls to
attacks with three preconditions: much data under one key, attacker-chosen
structure in the input, and a long-lived key. Each becomes a type here.

| precondition | carrier |
|---|---|
| data under one key | a data budget in the key's type; a spent key is gone (the grade thread's per-event counts, queue row GS1) |
| attacker-chosen input | the secrecy and flow label names which keys see attacker-influenced data; those take smaller budgets |
| a long-lived key | ratcheting by default, linear keys |
| a repeated nonce, a key in the wrong role | `crypto-primitives/K30`, `K36` |
| a confused round count | the round count as a type index (`K2`) |

So a light configuration has to resist only the attacks that fit inside its
budget, and the budget is enforced.

| tier | runs | does |
|---|---|---|
| light, constant | Farfalle-style, few rounds, short-lived budgeted keys | memory sealing, the masked window's keystream, disk blocks, parcels. A peripheral runs this tier alone, on epoch keys the stall hands it |
| heavy, rare | the full-round sponge | derives every light key at each ratchet step; wraps keys between layers; commitments and long-lived tags; re-seals cold data in the background. The stall runs it |

**What is claimed.** Per configuration: trail-weight bounds, algebraic degree,
and the data each known attack class needs, with the budget set under it
(`crypto-primitives/K37`, widened to degree). Each tuned configuration is typed
by its evidence tier (`records/author-calls.md:616`). No absence of unknown
attacks is claimed. Proposed: canonical starts at the published 6 rounds with
budgets, and a configuration goes below it only on evidence computed for it.
Precedent, from memory, pins owed: the 2018 key recovery on the first Kravatte
and its repair; fresh re-keying and ISAP; TLS 1.3's data limits and key update.

### What FD-75 found, and the tiers corrected (2026-10-03)

`records/findings.md` FD-75 tested the section above against published sources.
The fit is partial.

**Two kinds of published attack, where the section named one.**

| kind | needs | a budget's reach |
|---|---|---|
| chosen-input, through the middle and expansion layers | 2^74 to 2^100 blocks of attacker-chosen structured input under one key | a per-key budget removes it |
| expansion: reads consecutive known output of one input | 12 blocks at 2 expansion rounds, 2^11.7 at 3, 2^28.9 at 4, with time up to 2^106 | only a budget counted per input, and at 2 rounds no budget helps |

**Corrections.**
- The three preconditions were wrong as a set: the expansion attacks need no
  chosen input and no long-lived key.
- A data budget bounds data and never an attacker's time. The light tier still
  has to resist a small-data, large-time attack on its own.
- The secrecy label does not name attacker-influenced data. That carrier does
  not exist; the tree has taint tracking as `E59` at no code. The budget is a
  research row (GS1).
- The published data limits (TLS 1.3, QUIC, the CFRG draft) assume a cipher
  with no weakness, and ISAP and fresh re-keying are side-channel precedents.
  The reduction that fits is Abdalla and Bellare's re-keying theorem, which
  charges the light cipher at the attacker's full running time and multiplies
  risk by the number of keys.
- This section put the masked window in the light tier while §Memory requires
  a full-strength mask. The masked window takes the published round count and
  no tuned one.
- Random access costs three permutation calls per cold line, about 10.5 cycles
  per byte for Xoofff, unless rolling state is held per segment, when it costs
  one.
- `crypto-primitives/K37` covers trail weight only. Degree evaluation,
  expansion and rolling-function analysis and cube search have no row.

**The tiers, corrected.**
- Light: the published construction at its published 6 rounds in every
  permutation, a non-linear rolling function, budgets per key and per input,
  keys from a PRF or a one-way ratchet at about twice the target strength, and
  a floor on expansion rounds that no budget lowers.
- Tuning room exists in the compression and middle rounds alone, under a
  per-key budget and evidence computed for the configuration.
- Heavy: as above.

**Speed, published, cycles per byte.** Skylake AVX2: Kravatte 0.63, AES-CTR
0.65, ChaCha20 1.14. Skylake-X AVX-512: Kravatte 0.41. Cortex-M3: Xoofff 8.1,
AES-CTR 33.2. The light tier matches AES where AES has hardware, and leads on
AVX-512 and on cores without it.

## What each level costs (2026-10-03)

The author: *"if its faster that might mean we get to do more can we research and document speed costs for what we want to do for different levels? We usually do less actively by doing more beforehand so having lots of things going on is actually the more performant thing here sometimes"*.

Every figure is from the pin `FARFSWPERF` (the Keccak team's software
performance page, long messages, cycles per byte) or derived from it and marked
**d**. Skylake is AVX2 at 3.2 GHz, Skylake-X is AVX-512 at 3.5 GHz. Nothing here
is measured on this tree's backend, which runs ChaCha20 at 178 to 194 cycles per
byte today (`docs/benchmarks/crypto-kernel-allocation.md:196-198`).

### Seal and tag, per byte

| level | published instance | Skylake | Skylake-X |
|---|---|---|---|
| 6 rounds, Farfalle | Kravatte-SANE | 1.50 | 0.92 |
| 12 rounds, duplex, one stream | Lake Keyak | 3.82 | 2.80 |
| 12 rounds, duplex, four streams | Ocean Keyak | 1.63 | 1.20 |
| 12 rounds, duplex, eight streams | Lunar Keyak | 1.66 | 0.82 |
| 24 rounds, duplex, one stream | twice Lake Keyak, **d** | 7.6 | 5.6 |
| 24 rounds, duplex, eight streams | twice Lunar Keyak, **d** | 3.3 | 1.6 |
| AES-128-GCM, with AES hardware | | 1.45 | 1.55 |

**Filled lanes pay for rounds.** With four to eight things to seal at once, 12
rounds costs what 6-round Farfalle costs, and on AVX-512 even 24 rounds costs
what hardware AES-GCM costs. The heavy levels are slow only on one serial
stream. Several compartments, blocks or packets sealed together fill the lanes.

Margins, from `records/findings.md` FD-54 and FD-75: the deepest keyed attack
reaches 9 of 12 rounds at complexity 2^90 to 2^147, so the 12-round duplex holds
a 3-round margin and 24 rounds holds 15. Farfalle at 6 has no margin stated in
a common unit.

### Other per-byte costs

| what | instance | Skylake | Skylake-X |
|---|---|---|---|
| keystream alone, the masked window read in order | Kravatte | 0.63 | 0.41 |
| a tag over data alone | Kravatte MAC | 0.64 | 0.30 |
| a wide-block pass, the per-hop payload peel | Kravatte-WBC | 2.17 | 1.28 |
| an unkeyed 24-round hash | SHAKE128 | 6.24 | 4.43 |
| a 64-byte commitment at 256-bit collision | SHA3-512 | 14.83 | 11.00 |
| a 12-round tree hash | KangarooTwelve | 1.38 | 0.51 |

### Per operation, Skylake, one stream, all **d**

One 24-round call is about 1,048 cycles (168 bytes at 6.24), so about 44 cycles
a round: 82 ns for 6 rounds, 164 ns for 12, 328 ns for 24.

| operation | cost |
|---|---|
| unwrap one layer's key, one 12-round call | 0.16 µs; five layers 0.8 µs |
| a tag on a short answer from a keyed snapshot, a 6-round step and a 12-round final | 0.25 µs, about 4 million a second per core |
| seal a 4 KB block | 1.9 µs at 6 rounds; 4.9 µs at 12 serial; 2.1 µs at 12 in a four-lane batch |
| one hop on an unlinkable route: peel 2 KB, open the header slice, hash for replay | 1.5 µs, about 650,000 packets a second per core |
| cover at a 10 ms slot | about 0.01% of a core per link |
| open a 1 MB sealed region | 0.47 ms; 100 MB a second of churn is about 5% of a core |
| storage at 500 MB a second | about 23% of a core at 6 rounds; about 26% at 12 rounds in four lanes |
| a cold line of the masked window by random access | three calls, 0.25 µs; one call, 0.08 µs, with rolling state held per segment |

A small core: Xoofff keystream at 8.1 cycles per byte on a Cortex-M3
(FD-75), about 9 MB a second at 72 MHz.

### Doing more beforehand: what may be banked

Sealed outputs and tags may be prepared ahead and held anywhere: cover parcels,
route headers, key wraps for an expected share, verified subtrees, cached
verdicts, cold data re-sealed in the background. Keystream and keys are never
banked outside custody: banked keystream in RAM opens the bytes it will cover.
Keyed snapshots and epoch keys are prepared ahead inside the vault.

### Unpinned

ARM figures beyond the one Cortex-M3 number; short-message costs, where setup
calls dominate; measured overhead of sealed memory in a published system; this
tree's own backend (`X5`).

## The aim this map is sized against (the author, 2026-10-03)

*"My goal is that we go for small. One of my hopes for chirality is that we build a full chirality os with things like scriba as a terminal and the canvas viewer concept that will replace what a browser is, ridiculously smaller in size in all categories except idealogical and shrednet as how we replace communication with something smaller. Eventually we will revamp how data is stored to make compression more of a natural thing that happens with a focus on no loss, and cascade that to further minimize how much physical data churn there ends up being for the language. I want a device with 256mb of storage to be an entire system with room that feels like 512gb does for current systems with unbelievably large apps and storage means and systems in general. So far we operate on kb so im pretty sure this is more than possible"*.

What it asks of this map, the session's reading:
- Small counts constructions as well as bytes: one permutation and as few modes as carry every site.
- The system, programs, documents and structured data shrink by orders of magnitude. Media that is already compressed does not shrink without loss, so a device holds names for it and fetches on demand (`.planning/REACH-MODEL.md` §3).
- Storage is the sealed tree read as a rule: packed typed values, structural sharing by keyed name within a compartment, copy-on-write so an edit re-seals only what changed.
- What pulls against it in the plan: cover at a standing rate (`.planning/REACH-MODEL.md:447-452`), anonymity headers on small payloads (`:630-638`), and per-object sealing overhead where an object carries its own wrapped key.

⚑ Ruled 2026-10-03 (the register's keyed-round row): one keyed mode, the 12-round duplex, for sealing,
tags, keystream and key wraps; 24 rounds for the unkeyed commitment and for
key derivation; no Farfalle unless a measured serial path needs it.
