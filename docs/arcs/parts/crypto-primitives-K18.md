---
row: crypto-primitives/K18
arc: crypto-primitives
title: the randomness discipline: what consumes entropy, why a source is linear, and where deterministic derivation replaces a draw so `native-protocol/N2`'s crossing is spent once per identity ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §11.** The entropy row names three consumers and this row named none of them: keys, nonces, and cover selection. Cover selection draws every slot under §9's cadence, busy or idle, so the draw rate is a standing cost rather than a function of traffic.
kind: law
origin: new
req: 4
status: draft
updated: 2026-11-22
---

# crypto-primitives/K18: the randomness discipline

The roster cell is at `docs/arcs/crypto-primitives-arc.md:219`. Four designs
since the cell was written state a draw or a derivation: `K30`, `K36`, `K4`
(`E206`) and `K49`. This design fits each of them. It leans on neither answer
to `records/author-calls.md:682` or `:675`, and §4 states what each answer
costs this row.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every value the stack needs to be unpredictable or unique comes
  either from one entropy crossing, drawn once per identity (a pairing, a
  ceremony, an opened key, an epoch), or from a deterministic derivation under
  a key that was itself drawn. No draw is reachable from a per-message,
  per-slot, per-hop or per-parcel position, so the crossing carries no standing
  rate. The source is a linear capability, and the design states what that
  linearity buys and what it leaves to other carriers. Each consumer the tree
  names has a stated disposition and a draw count.
- **Serves:** requirement 4 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:135-138`), "Randomness enters through
  one discipline and everything downstream of it is deterministic and
  reproducible. Observable: no module here reads entropy directly, a randomness
  source is linear so it cannot be reused, and a key derived from a seed
  reproduces byte-for-byte."
- **Goal:** [[goals/own-web]], condition 4.

## 2. What the tree holds

Measured 2026-10-04.

- **Bank:** none names entropy. `docs/banks/INDEX.md` lists twelve. The nearest
  is [[banks/port]]: a draw is a crossing, and the shape a crossing takes is the
  port floor's (`lib/ports/`). The other shards sit in `K30`'s cell
  (`docs/arcs/parts/crypto-primitives-K30.md:197-216`), custody's `Secret`
  (`lib/capability/secret.chiral:21`) and the reach model's primitive table
  (`.planning/REACH-MODEL.md:523`). The concept is small enough to be held by
  this artifact's §2 and the port bank. A bank of its own is reported in the
  return and left unbuilt, since this run writes one file. ⚑ **2026-11-22:** the author's words of 2026-11-18 owe the randomness stack as a document of layers, and §7 seats it in a bank of its own.

### The crossing

| what exists | where | rung | reached by |
|---|---|---|---|
| the entropy crossing, "not started" | `docs/arcs/native-protocol-arc.md:61` | open row | nothing |
| "zero hits for getrandom or any RNG in `lib/` and `prog/`" (2026-09-03) | `docs/arcs/native-protocol-arc.md:36` | measured | n/a |
| `N2` moves up because "entropy feeds share and key generation" | `docs/arcs/native-protocol-arc.md:90-92` | author order | n/a |
| no entropy port: `lib/ports/` holds clock, fd, file, pool, process, pty, sock, stdio, tty, and a grep for random, entropy, getrandom, urandom, rdrand over it finds nothing | `lib/ports/` | absent | n/a |
| no `getrandom` in the backend: the `nb-sys-*` set in `lib/lowering/tal/sys.chiral` has 36 syscall wrappers and none draws | `lib/lowering/tal/sys.chiral` | absent | n/a |
| `getrandom` named once, as a class in the syscall map tool | `tools/syscall-map/syscall-map.py:79-80` | tool text | the map tool |
| "entropy · keys, nonces, cover selection · per use · one crossing" | `.planning/REACH-MODEL.md:523` | design text | this row's amendment |
| the ambient-reader cap shape: a linear porttype whose every read threads the cap back through a result sum with an error arm | `lib/ports/clock.port:17-23`, `:32` | IMPLEMENTED | `lib/runtime/supervisor.chiral` |
| an interim ambient acquisition, deleted when the profile hands caps | `lib/ports/clock.port:35-40` | IMPLEMENTED, interim | `Env` |
| a path becomes a descriptor through `open-rw`, an authority larger than `read` | `lib/ports/file.port:3-7`, `:14` | IMPLEMENTED | `prog/scriba/file-io.chiral` |
| a mutable cell behind a porttype, changed in place by a crossing | `lib/ports/pool.port:13`, `:27` | IMPLEMENTED | `E22` |
| a fork in the backend, named by no port | `lib/lowering/tal/sys.chiral:423`; `docs/arcs/parts/crypto-primitives-K30.md:75` | IMPLEMENTED, internal | the backend |

### The carriers

| what exists | where | rung | reached by |
|---|---|---|---|
| a bare `porttype` is linear: `is-linear` reads `sig-ldatas`, which only the `porttype` path fills | `lib/surface/parse.chiral:705-707`, as PRB-113 measured it (`records/lenses/problems.md:1596`) | IMPLEMENTED | every port |
| a record with a quantity-1 field lacks linearity | PRB-113, `records/lenses/problems.md:1588` | open problem | every linear record |
| a module exports every constructor | GAP-28, `records/lenses/gaps.md:383` | open gap | every guarded type |
| a concrete index does not lower | GAP-29, `records/lenses/gaps.md:397` | open gap | `K36` |
| `Secret`, an opaque linear atom with one reveal exit and a wipe | `lib/capability/secret.chiral:21`, `:36`, `:41`, `:45` | built on the host substrate; does not lower (P5) | `key-custody/KC17` names it (`docs/arcs/key-custody-arc.md:298`) |

### The consumers, as each design states its draw

| consumer | where it is stated | what it draws |
|---|---|---|
| the nonce at every site: link packet, batch, keyed snapshot | `docs/arcs/parts/crypto-primitives-K30.md:250-257` | nothing: a token from a per-key counter cell |
| the epoch under `K30`'s R2 | `docs/arcs/parts/crypto-primitives-K30.md:197-206` | 16 B per open of a link key, crossing the air; the epoch key derived at 24 rounds |
| the at-rest lock's nonce | `docs/arcs/parts/crypto-primitives-K30.md:257`; `key-custody/KC15` | nothing: derived from key, binding and content |
| the derived key, `derive` in `E206` | `docs/arcs/parts/crypto-primitives-K4.md:251`, under both options of `records/author-calls.md:675` (`:214`) | nothing: a key, a label and a context in, a key out |
| a root key under `K36` | `docs/arcs/parts/crypto-primitives-K36.md:165-173`, `:242` | nothing in `K36`: a root enters through a callback generic in its brand, handed the opened key `key-custody/KC17` produces. `K36` names no entropy source |
| custody's stall: bundle key, `r`, masks, challenges | F44 and F45 at `.planning/KEY-STALL-AUDIT.md:72-73`, carried into `docs/arcs/key-custody-arc.md:399-404` | drawn at every open, and the stall's keys are drawn and never derived from a seed; the count per open is the custody rows' |
| cover and padding under `K49` | `docs/arcs/parts/crypto-primitives-K49.md`; a grep for draw, entropy, random and seed over the file finds two hits, `:294` and `:370`, where "draws" means "separates" | nothing |
| a wire field the receiver re-derives | `docs/arcs/parts/crypto-primitives-K47.md:147-149` | nothing; fresh entropy is the floor it cannot erase |
| cover selection | `.planning/REACH-MODEL.md:523`, and the row's amendment | a draw per slot, as written; §3 tests it |
| what cover defends against | `.planning/REACH-MODEL.md:407-410` | the on-path observer, for whom every slot is "opaque and identical"; against the peer being asked, cover does "nothing" |
| what fills a slot | `.planning/REACH-MODEL.md:454-455`, `:582` | "emission is a total function of the schedule and the queue"; choosing what fills a slot costs no crypto |

No status-ledger rung exists for this row, since it is unminted.

### Probes, scratch compiles (2026-10-04, deleted after)

Each compiled with `bin/chirality-bin` over `chirality_blob_file "lib:prog"`.

- **P1, a draw through today's crossings.** `open-rw` on `/dev/urandom`, then
  two `read` calls of 32 B on the raw descriptor. Compiles and exits 32, and the
  two first bytes differ. A program reaches the kernel's generator today with
  no new crossing, through a path any module holding `ports/file` can name. The
  descriptor is a raw `I64` and the bytes are plain `Bytes`, so neither is
  linear.
- **P2, `getrandom`.** `(extern getrandom (=> I64 I64 Bytes))` fails:
  `extern does not lower: getrandom`.
- **P3, a source cap.** `(porttype Src)` with `src-open` and `src-close`. A def
  that closes one `Src` twice fails `load: linear binder usage mismatch`; a def
  that takes a `Src` at quantity 1 and never uses it fails the same way. A
  bare `porttype` is linear and relevant, so a source cap can be neither copied
  nor dropped. A record `(data Box () (box (1 s Src)))` passed through
  `(-> Box (Pair Box Box))` compiles and runs, which is PRB-113's shape.
- **P4, a draw that can refuse.** A result sum `(data DrawR () (drawn (bs Bytes)
  (1 f Fd)) (not-ready (1 f Fd)))` returned by a `=>` def, cased by the caller
  with the cap threaded back and closed in each arm, compiles and exits 16 on a
  16 B read. The refusing shape is spellable today on the clock port's pattern.
- **P5, `Secret`.** Importing `capability/secret` and calling `secret-seal`
  then `secret-wipe` fails: `extern does not lower: secret-seal`. Custody's
  linear carrier for a secret value exists on the host substrate and has no
  native lowering.

**Whether a draw can be refused when the source is unseeded.** Today it cannot.
The one path that runs (P1) reads `/dev/urandom`, which refuses on no kernel and
early in boot serves bytes before the generator is seeded (KERANDOM4:46, :49);
from 5.18 it tries to seed first and still serves (KEURANDOPP:16). The proper
crossing is `getrandom` with `GRND_NONBLOCK`, which returns `EAGAIN` until the
generator is seeded on every kernel since 3.17 (KEGETRANDOM2:104, :162;
KERANDOMC:1395-1396). `GRND_INSECURE`, added in 5.6, refuses on no kernel (KERANDOMC:1395).
It does not lower (P2), and the arm it would fill is spellable (P4).
⚑ **AMENDED 2026-10-04 against FD-97 (`records/findings.md:3665`).** This paragraph cited both kernel behaviours from memory and unpinned. FD-97 pins them, and adds `GRND_INSECURE` as a second path that never refuses.

## 3. The delta

1. **No crossing.** The kernel's generator is reachable only by path (P1),
   through an authority far wider than a draw, with no refusal before the
   source is seeded and no linear cap. `N2` is unstarted and owns the crossing.
   No document states what `N2` must hand this row.
2. **No disposition per consumer.** Each design states its own draw, and no
   document collects them, separates what must be drawn from what can be
   derived, or states the rate. The amendment's standing cost, a draw per slot,
   rests on `.planning/REACH-MODEL.md:523`, and the reach model's own lines
   contradict it: cover defends only against the on-path observer, to whom
   every slot is opaque whatever fills it (`:407-410`), and what fills a slot
   is a total function of the schedule and the queue (`:454-455`). So cover
   selection needs no unpredictability under §9's fixed cadence (`:446-452`), and the standing draw rate is zero.
3. **No answer to "why a source is linear".** P3 shows a cap can be made linear
   today. Nothing states what that buys. Linearity of a kernel-backed cap
   gives authority and sequencing; it gives no freshness, which the kernel
   supplies. What requirement 4 calls reuse lives in two other places: a
   generator state in userspace, whose copy repeats its stream, and a drawn
   secret held as `Bytes` (P1), which can be used as two identities.
4. **No law and no check.** Nothing refuses a draw from a per-hop or per-parcel
   position, nothing shows a crypto module holds no entropy, and requirement
   4's three observables have no gate.

**Verdict:** a real delta. Items 2, 3 and 4 are this row's. Item 1 is `N2`'s,
and this row states what it needs from it.

## 4. The shapes

### Axis 1: where the unpredictable value comes from

**Shape A: a draw at every use.**
- **Form:** every consumer crosses: a nonce per packet, a selection per slot, a
  key per derivation site.
- **Costs:** the crossing at the slot rate, 100 a second per link at a 10 ms
  slot (`.planning/REACH-MODEL.md:583`, `:446-452`), busy or idle; a random
  nonce long enough for birthday safety on air at every packet, where `K47`
  erases a counter (`docs/arcs/parts/crypto-primitives-K47.md:143`); and a
  derived key that no longer reproduces, which requirement 4's third observable
  refuses.
- **Forbids:** nothing the chosen shape allows. `K30` has already put a counter
  where a per-message draw would stand (`docs/arcs/parts/crypto-primitives-K30.md:274`).

**Shape B: a generator in userspace, seeded once.**
- **Form:** one kernel draw at start seeds a duplex-based generator held in a
  cell, and every consumer reads it. A variant reseeds at each open.
- **Costs:** a generator state, which must be linear because a copy repeats its
  stream. A record holding it lacks linearity (PRB-113), so it lives in a cell
  behind a porttype, the pool pattern (`lib/ports/pool.port:27`).
- **Forbids:** less than it appears. The backend forks
  (`lib/lowering/tal/sys.chiral:423`), and a forked child inherits the parent's memory
  image, generator included. Today's fork is followed at once by exec (`:418-420`), so nothing past the branch runs in the child; the case binds once a fork without exec is named. `K30` resolves that a child opens its own cell
  (`docs/arcs/parts/crypto-primitives-K30.md:278`); under R2 that open draws an
  epoch, and a child drawing from a copied generator draws the parent's next
  epoch, derives the same epoch key, starts its counter at zero and repeats
  every nonce, which leaks plaintext differences (KEYAKV2:1081, via
  `docs/arcs/parts/crypto-primitives-K30.md:222`). Reseeding at each open does
  not help, since the copy happens between reseeds. A memory image restored from a snapshot repeats the generator the same way. A kernel draw after a fork
  is fresh in each process (KERANDOMC:17-21; KEVDSO:37-39). The generator also buys
  nothing here: once Axis 1's Shape C holds, every high-rate consumer already
  derives, and the draws left are per identity, a handful per pairing or open.
  **The design finds it improper: it buys nothing, and it repeats under a fork
  without exec, where a kernel draw is fresh, and under every restored image.**
  ⚑ **AMENDED 2026-10-04 against FD-97.** This shape said a kernel draw is fresh after a fork or a restore, from memory. The fork half holds. After a restore the kernel replays its output on a kernel before 5.18 or under a hypervisor without VM Generation ID, and on 5.18 or later with it until the ACPI notification is handled, from the syscall and the vDSO alike (KELWNVMFORK:88-89, :115-118; KEVMFORK:6-10; KEVMGENID:21-22, :28-31). A restore repeats Shape B always and Shape C in that window, so the call stands on the fork case. ⚑ **2026-11-22, against the author's words at `docs/arcs/crypto-primitives-arc.md:219` (§7).** The fork case is weaker than stated: chirality owns its fork crossing, which can reseed or void a child's generator. The call stands on the restore case and on the rate. A generator in the drawing program learns of a restore only if the kernel tells it, which FD-97 §4 leaves owed, and until its next reseed it repeats where the kernel's own generator has already reseeded.

**Shape C: draw per identity, derive per use.**
- **Form:** one linear `Entropy` cap. Each draw crosses to the kernel, and the
  crossing returns a result sum with a `drawn` arm and a `not-ready` arm, the
  cap threaded back through both, on the clock port's pattern
  (`lib/ports/clock.port:21-23`; P4). A draw happens only where a new identity
  begins. Everything below an identity is a deterministic function of a drawn
  key and a counter or context: `E206`'s `derive` at 24 rounds and `K30`'s
  counter, under the one keyed construction `records/author-calls.md:639`
  fixes. No generator state exists in userspace, so nothing a fork copies can
  repeat a draw.
  ⚑ **AMENDED 2026-10-04 against FD-97.** That holds for the crossing called as the syscall. The 6.11 vDSO path keeps a state in userspace, which the kernel wipes on fork only when libc maps it with the kernel's flags (KEVDSO:37-39; KEVDSOC:79, the run's inference). A restored image is the one case Shape C does not close: a draw before the kernel reseeds repeats, and a key drawn before the snapshot, with every key and counter derived from it, comes back with the image (FD-97 §3, the run's reading); row 9 below owns both. ⚑ **2026-11-22 (§7).** "In userspace" means in the drawing program. The generator sits below the cap, in the layer that sees fork and restore: the host kernel at rung 1 and chirality's own OS at rung 2. The author's storage digest (`key-custody/KC96`) reseeds it there, which the author's words place with the full OS.
- **Costs:** a syscall per draw, at the rate of opens and ceremonies;
  `N2`'s crossing and a `getrandom` lowering; a refusal arm every drawing
  caller cases.
- **Forbids:** a draw on the message path. The law below states it as a
  position rule, read against `K33`'s declaration (`docs/arcs/crypto-primitives-arc.md:234`).

### Axis 2: the type a drawn value comes back as

**Shape C1: every draw comes back as `Bytes`.** Spellable today (P4). A drawn
secret, a root key or a KEM's coins, is then an ordinary copyable value, and
one draw can seed two identities. That is requirement 4's reuse in the place it
actually happens.

**Shape C2: two kinds of draw.** A public draw, whose value goes on air or into
a public record (an epoch, a salt), comes back as `Bytes`. A secret draw comes
back only inside custody's linear carrier, so its bytes never exist as a plain
value: the opened key `key-custody/KC17` constructs over `Secret`
(`docs/arcs/key-custody-arc.md:298`). That carrier does not lower today (P5).

### What each answer to `records/author-calls.md:682` costs this row

| answer | epoch draws | nonce draws | what this row carries |
|---|---|---|---|
| R2, an epoch at every open | 1 public draw of 16 B per open of a link key | 0 | the draw must cross to the kernel at each open, which is Shape B's fork case; a refused draw refuses the open |
| R1, a mark on disk | 0 | 0 | no epoch consumer; the restart rule rests on `K30`'s durable mark and leaves this row |

The law is the same under both. R2 adds one row to the consumer table.

### What each answer to `records/author-calls.md:675` costs this row

`derive` is an entry under both options (`docs/arcs/parts/crypto-primitives-K4.md:214`,
`:251`). Under (N) it is one-shot, which a derivation is. Every derivation
here fits under §4's bound at `:214`, and no consumer this row lists streams
from `E206`. The draw counts do not change under either answer.

### The consumer table under Shape C

| consumer | position | draws | kind |
|---|---|---|---|
| nonce: packet, batch, after the keyed snapshot (`K30`) | per parcel | 0 | counter |
| at-rest lock nonce (`KC15`) | per seal | 0 | derived |
| epoch (`K30`, R2 only) | per open of a link key | 1, 16 B | public |
| epoch key, per-layer, per-hop and per-parcel keys, subkeys (`K35`, requirement 7) | per open, creation, hop | 0 | derived by `E206` |
| keyed snapshot (`K44`) | per epoch key | 0 | absorbs a held key |
| cover selection | per slot | 0 | a total function of schedule and queue (`.planning/REACH-MODEL.md:454-455`), under §9's fixed cadence; a randomized schedule would take its values from a derivation under a drawn key, still no draw per slot |
| padding and filler (`K49`) | per message | 0 | padded to a typed class and sealed |
| a root key under `K36`, a drawn root of `K35`'s forest | per root creation; an opening draws 0 | 1, 32 B, at law 4's floor | secret; enters from `KC17`. ⚑ 2026-10-04 against `K35:238`: this row put the root's draw at each opening as custody's bundle key, and `K35` derives each stage key from the register-held root, which a draw per opening would change. Custody's per-open draws are the next row |
| custody's bundle key, `r`, masks, challenges (F44) | per custody open | 1 or more each; count is the custody rows' | secret |
| pairing and ceremony: KEM key generation and encapsulation, PAKE (`K10`, `K12`) | per pairing, per ceremony | per the scheme, owed by `KS5` | secret |
| a fresh key sent as shares over disjoint routes (`K40`) | per split | the key, plus `t` pads of its length for XOR shares (`docs/arcs/crypto-primitives-arc.md:563`) | secret |
| Shamir's split over GF(256) (`native-protocol/N7`) | per split | `k − 1` coefficients per secret byte, from the scheme's definition, unpinned | secret |
| memory-hard salt (`K34`) | per derivation session | 1, length `K34`'s | public |

Steady-state draw rate on a link: zero. Every draw sits at a pairing, a
ceremony, an open or a split.

## 5. The call

- **Chosen:** Shape C with C2. Shape C is the row's own instruction made
  exact, "deterministic derivation replaces a draw so `native-protocol/N2`'s
  crossing is spent once per identity" (`docs/arcs/crypto-primitives-arc.md:219`),
  and every consumer designed since already derives below its identity. Shape
  B is improper on the fork case, and Shape A spends the crossing at the slot
  rate for nothing. C2 puts the linearity requirement 4 asks for where reuse
  happens, on the drawn secret, with the source cap linear for authority. Its
  secret half waits on custody's carrier, and this row offers no `Bytes`
  stand-in for it.

**The law, as the element states it.**

1. One entropy cap, a bare `porttype`, linear (P3). Its crossing reaches the
   kernel's generator on every draw and returns `drawn` or `not-ready`, the
   cap threaded back through both.
   ⚑ **AMENDED 2026-10-04 against FD-97.** On Linux the crossing has one form, the `getrandom` syscall with `GRND_NONBLOCK` and neither `GRND_INSECURE` nor `GRND_RANDOM`; `EAGAIN` fills `not-ready` (KEGETRANDOM2:104; KERANDOMC:1395-1396). `/dev/urandom` and `GRND_INSECURE` never refuse (KERANDOM4:46; KERANDOMC:1395), and `GRND_RANDOM` before 5.6 reads the entropy-limited pool (KEGETRANDOM2:78), so none of the three can stand for it. ⚑ **2026-11-22 (§7).** At rung 2, "the kernel's generator" is chirality's own: the layered stack of §7, with the big key (`key-custody/KC96`) as one of its reseed inputs. The law reads the same on both rungs.
2. No module under the crypto arc imports the entropy registry or `ports/file`.
   A keyed or derived value arrives as an argument or through custody.
3. A draw is reachable only from a per-pairing, per-ceremony, per-open or
   off-path position, and from none of per-message, per-slot, per-hop or
   per-parcel. Read against `K33`'s position declaration.
   ⚑ **Checked 2026-10-04 against `K35`'s forest (`docs/arcs/parts/crypto-primitives-K35.md:238-241`, `:256-258`).** It agrees. Two roots are drawn: the device seed when it is provisioned and a wrapped key when it is wrapped, both off-path. A pairing or ceremony root is a KEM's or PAKE's output, whose coins this law places at the pairing or ceremony. A combined key (`K11`) is drawn nowhere, and opening or unwrapping a held root draws nothing. ⚑ **2026-11-22 (§7).** Whether a public draw may sit at a per-use position is Q11, open for the author. The big key's probe selector draws at a reseed, below the cap, and no position this law reads covers it.
4. A public draw returns `Bytes`. A secret draw returns only into custody's
   linear carrier. A root key's draw is 32 B, one call, which `drawn` returns whole (KEGETRANDOM2:45).
   ⚑ **AMENDED 2026-10-04 against `K35` (`docs/arcs/parts/crypto-primitives-K35.md:199`, `:206-207`, `:272`).** This law stated no root length and no min-entropy, and `K35`'s law takes a root at 256 bits of min-entropy. The pins give a credit and no min-entropy: a draw is served once the pool has credited `POOL_READY_BITS`, set to `BLAKE2S_HASH_SIZE * 8` (KERANDOMC:86, :624-625), and its bytes are ChaCha output under a key hashed from that pool (KERANDOMC:17-21, :294-295), so 32 B carry at most the credit, computationally. ⚑ **AMENDED 2026-10-04 against FD-98 (`records/findings.md:3680`).** This line said no pin sets `BLAKE2S_HASH_SIZE` or makes a credit a bit of min-entropy, and owed `KE2`. At v6.11 `BLAKE2S_HASH_SIZE` is 32 (KEBLAKE2SH:16), so a draw waits for 256 credits, and the commit that set the counter means each credit as a bit of min-entropy (KELINMIN:31). A credit is a heuristic or a trust: by default RDSEED or RDRAND and a bootloader seed are credited in full (KERANDOMC:813-814), and so is any hardware RNG (KEHWRNGC:46). BSI measures at least 256 bits at seeding, in a guest as on native hardware, only with a high-resolution timestamp (KEBSIRNG:4134, :4138-4141), `random.trust_cpu=0` and `random.trust_bootloader=0` (KEBSIRNG:4385-4387), hardware RNGs uncredited unless assessed (KEBSIRNG:4394-4396), and no caller reading `/dev/urandom` or `GRND_INSECURE` before seeding, without which it bounds the root at 136 bits (KEBSIRNG:3205, :3210). After seeding the kernel counts nothing (KEBSIRNG:3698, :3704), so a root carries what the seed carried. **The canonical profile requires of its target's kernel** `random.trust_cpu=0`, `random.trust_bootloader=0`, `rng_core.default_quality=0` (KEHWRNGC:51, :538; the `rng_core` prefix is the module's build name, unpinned), a high-resolution timestamp, and a draw that waits for readiness, which law 1's `not-ready` gives. Under them a root's 256 bits rest on BSI's measurement. **A profile that relaxes any of them** accepts 256 bits on trust in the CPU, the bootloader or the hardware RNG it leaves credited. The target declares its kernel's conditions to `K13`, with Q9's post-restore draw. **Limits.** Law 1 reaches this program's draws alone: another process on the kernel that reads `/dev/urandom` or `GRND_INSECURE` early lowers every root to BSI's 136 bits, and nothing here refuses it. A target with no kernel generator meets none of this and links no draw (Q8). FD-98 names no architecture as high- or low-resolution, x86-64's timestamp included.
5. A key derived from a drawn key reproduces byte for byte. A drawn key does
   not, and the reproduction clause covers derived keys alone.

**Why a source is linear, stated.** The cap's linearity makes the draw an
authority: a module holding no cap cannot draw, and a holder cannot drop or
copy it without the checker refusing (P3). It sequences draws through one
thread. It gives no freshness: the kernel gives that. Reuse in requirement 4's
sense is a repeated value, and under Shape C the only places a value can repeat
are a drawn secret copied as `Bytes`, which C2 closes, and a generator state,
which Shape C never holds.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Draw at every use, a userspace generator, or draw per identity? | RESOLVED | Shape C: the row's own text (`docs/arcs/crypto-primitives-arc.md:219`); Shape B buys nothing at a per-identity rate and repeats under a fork without exec (the backend's fork, `lib/lowering/tal/sys.chiral:423`, execs at once, `:418-420`) or a restored image, read against `K30`'s Q5 (`docs/arcs/parts/crypto-primitives-K30.md:278`). ⚑ 2026-11-22: tested against the author's words at `:219` and holds on where the generator sits (§7). Whether a per-use position draws is open as Q11 (§7) |
| 2 | Does cover selection draw? | RESOLVED | no: `.planning/REACH-MODEL.md:407-410` and `:454-455`, under the fixed cadence at `:446-452`; clocked cover is the measured kind, and adaptive padding falls to Deep Fingerprinting (`records/findings.md` FD-94, `:3600`). The cell at `:523` and the row's amendment are reported for correction |
| 3 | Does a draw refuse when the source is unseeded? | RESOLVED | yes, a `not-ready` arm, on the port floor's result-sum pattern (`lib/ports/clock.port:21-23`); a caller that must wait holds a `Timer` (`:33`). ⚑ The kernel behaviour this rests on was unpinned; FD-97 pins it, and only `getrandom` with `GRND_NONBLOCK` refuses (KEGETRANDOM2:104; KERANDOMC:1395-1396), which law 1 now names |
| 4 | The crossing, its lowering and its registry | DEFERRED(`native-protocol/N2`) | `docs/arcs/native-protocol-arc.md:61`; law 1 is what `N2` hands this row |
| 5 | The secret draw's carrier | DEFERRED(`key-custody/KC17`) | the opened key as a linear value (`docs/arcs/key-custody-arc.md:298`); `Secret` does not lower (P5) |
| 6 | The position declaration law 3 reads | DEFERRED(`K33`) | `docs/arcs/crypto-primitives-arc.md:234` |
| 7 | Custody's draws per open | DEFERRED(`key-custody` rows behind F44) | `docs/arcs/key-custody-arc.md:399-404` |
| 8 | What a target with no kernel generator draws from, on the 4 KB floor | DEFERRED(`K13`) | the target declaration (`docs/arcs/crypto-primitives-arc.md:214`) would state its entropy source; a target stating none links no draw. The session's question for that design, unruled |
| 9 | A memory image restored with its process | DEFERRED(`key-custody/KC68`, `KC70`; the post-restore draw and law 4's kernel conditions to `K13`) | repeats under every shape; the same named limit as `K30` (`docs/arcs/parts/crypto-primitives-K30.md:279`). ⚑ FD-97 §3 states the half those rows hold: bytes drawn before the snapshot, and every key and counter derived from them, come back with the image and no reseed reaches them. It adds a half they do not hold: a draw made after the restore repeats the first run's draw on a kernel before 5.18, under a hypervisor without VM Generation ID, or before its notification is handled (KELWNVMFORK:88-89, :115-118; KEVMGENID:21-22). A hardware counter guards a restored cell and never reaches that draw. Whether a target's kernel and hypervisor deliver the reseed is its entropy source, which row 8's target declaration states. ⚑ 2026-10-04 against FD-98: the same declaration states the boot conditions law 4 sets on the kernel |
| 10 | Requirement 4's reproduction clause narrowed to derived keys | DEFERRED(the arc) | F45's move (`.planning/KEY-STALL-AUDIT.md:73`, `docs/arcs/key-custody-arc.md:404`); law 5 states it, and the requirement's text is the arc's to amend |

No question here needs the author except Q11 (§7, opened 2026-11-22). The design leans on neither answer to
`records/author-calls.md:682` or `:675`.

**Prior art.** Pinned by FD-97 (`records/findings.md:3665`): Linux `getrandom`
and its non-blocking flag, `/dev/urandom` before seeding, a kernel draw being
fresh across `fork`, and the kernel reseeding on a VM generation change, which
holds only on 5.18 or later under VM Generation ID and after its notification.
From memory and unpinned: NIST SP 800-90A's reseed and backtracking rules and
SP 800-90B/C; Fortuna. The design rests on the first three. Research `KE1`
is answered by FD-97.
⚑ **AMENDED 2026-10-04 against FD-97.** This paragraph held all prior art from memory and `KE1` owed. Still owed, from FD-97 §4: which hypervisors besides QEMU and Hyper-V expose VM Generation ID (Firecracker, cloud-hypervisor, libkrun, the major clouds); whether it is reachable without ACPI; whether the kernel tells userspace of a VM fork; how glibc 2.41 holds the vDSO state and whether its `arc4random` reaches it; and `/dev/random` under `O_NONBLOCK` from 5.6 to 6.10.

**Named limit, outside this row's reach.** A module holding `ports/file` can
read entropy by path today (P1), since `open-rw` takes any path
(`lib/ports/file.port:14`). Law 2 refuses that for crypto modules by import.
Refusing it everywhere needs the profile to hand caps, the direction
`lib/ports/clock.port:35-38` names.

## 6. The mint packet

- **Elements:** one. The law and its check are one element, as for `K17`,
  `K33` and `K36` (`docs/arcs/crypto-primitives-arc.md:218`, `:234`, `:237`). The crossing
  is `native-protocol/N2`'s and stays in that arc.
- **Band:** `UNASSIGNED`. The arc holds no reserved block, so the mint takes
  the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The randomness discipline: a draw happens once per identity through one linear cap, and everything below an identity is derived.** The entropy cap is a bare porttype whose crossing reaches the kernel's generator on every draw and returns drawn or not-ready. No crypto module imports the entropy registry or a path crossing. A draw is reachable only from a per-pairing, per-ceremony, per-open or off-path position. A public draw returns Bytes and a secret draw returns only into custody's linear carrier. A derived key reproduces byte for byte. | Not built | Linux getrandom semantics, unpinned, research owed (\`KE1\` suggested) (\`SPEC\`) | SH |`
- **Ledger row:**
  `| E<NN> | entropy-law | design | one linear entropy cap drawing per identity, the consumer table, the import and position checks, public and secret draws, derived-key reproduction | N2, KC17, K33, E206 | SH |`
- **Size:** no new module of more than a few lines; the element is a gate.
  One gate written in chirality on `E208`'s floor, since no new gate is written in shell (`records/author-calls.md:546`), of 100 to 150 lines on the basis of `K30`'s 80 to 120
  (`docs/arcs/parts/crypto-primitives-K30.md:318`), and five to seven fixtures
  of about 20 lines each, on the basis of P3 and P4. All `unmeasured`. The gate
  carries: an import check over the crypto modules for the entropy registry
  and `ports/file`; a cap closed twice and a cap dropped, both refused at load
  (P3's rows); a caller that omits the `not-ready` arm, refused; a per-hop
  entry reaching a draw, refused under `K33`; a key derived twice from one
  drawn key, byte-identical, on `E206`'s vector. Mutants: a crypto module that
  imports the registry, a crossing that returns bare `Bytes` without the cap,
  and a per-parcel entry that draws.
- **Waits on:** `native-protocol/N2`'s crossing and a `getrandom` lowering;
  `key-custody/KC17` for the secret kind; `K33`'s declaration for law 3;
  `E206`'s `derive` for law 5; the research row on kernel semantics.
  ⚑ **AMENDED 2026-10-04 against FD-97.** The research row is answered and leaves the waits. The catalog row's evidence cell, "Linux getrandom semantics, unpinned, research owed", now reads against FD-97, and `E215` at `docs/elements/catalog.md:664` still carries the old cell.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/native-protocol-arc]],
  [[arcs/key-custody-arc]], `docs/arcs/parts/crypto-primitives-K30.md`,
  `docs/arcs/parts/crypto-primitives-K36.md`, `docs/arcs/parts/crypto-primitives-K4.md`.

Every `E#` named here is already minted.

## 7. The author's randomness words, 2026-11-18

⚑ **2026-11-22, revisit against the roster row's notes of 2026-11-18 (`docs/arcs/crypto-primitives-arc.md:219`).** Those notes postdate this design and were written by commits `a52b51aa`, `9d67f029` and `bd2e1240`; `bd942ba6` added FD-212 to `key-custody/KC96` (`docs/arcs/key-custody-arc.md:693`). Axis 1 holds, restated at `:211`. The section adds the layered stack and where it lives, the routing reading, and one question for the author (Q11).

### What binds

Only the author's words bind. The row carries two passages, both verbatim, and the second is repeated at `KC96`:

1. *"Why isnt randomization just based on some stupidly long digest based around random portions of a drive being hashed, varied based on storage groups and files in them that chirality means to do for full os which should be documented (with the actual randomization and hashing layers obv)"*
2. *"Back to big key, how performant? we need randomness beforehand as well to deal with the routing and then loop the big key onto that again. And i dont think the seed has to be random and meaningless bites remember that this is a small part of a large system. And i think it should be a randomness primitive optimized enough to just be the under the hood"*

The session wrote the rest of the row and quotes no author in it: the layer list naming SP 800-90B, a ChaCha20 DRBG and SP 800-90A/C; the big-key and bounded-retrieval reading; and the closing sentence, "noise and conditioning feed a seeded generator on the hot path, the big key (`KC96`) reseeds it on a schedule and on every event that could duplicate state (a fork, a VM snapshot restored), and its routing loops as `KC96` states". The E215 SPEC's R1 (`docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:93-105`) rests on that closing sentence. Since it quotes no author, it does not bind.

What the words settle:

- **A document of the layers is owed** ("should be documented (with the actual randomization and hashing layers obv)").
- **The storage digest belongs to the full OS** ("that chirality means to do for full os"). The author ruled today, on another subject, that the real register root is rung 2 on a chirality OS and Linux carries a marked stand-in of the same spec (`records/author-calls.md:600`). These words split the randomness stack the same way on their own terms. `:600` is not extended here.
- **One primitive, fast enough to sit under everything** ("a randomness primitive optimized enough to just be the under the hood").
- **The big key's seed may be system state** ("i dont think the seed has to be random and meaningless bites"). That is `KC96`'s region, below this design's cap, and is `KC96` direction (2).

What the words leave open: whether a per-use position draws. That is Q11.

### Axis 1 against the words

The words name no generator in the drawing program and no hot path. So the test is whether the one fast primitive the author asks for can sit below the cap. It can, on both rungs:

| test | a generator in the drawing program | the generator below the cap (Axis 1, as restated at `:211`) |
|---|---|---|
| fork without exec | safe once chirality's fork crossing reseeds or voids the child's copy (`:199`) | fresh in each process (KERANDOMC:17-21) |
| a restored image | repeats until its next reseed. It learns of the restore only if the kernel tells it, which FD-97 §4 leaves owed | repeats only until the kernel handles VM Generation ID (KELWNVMFORK:88-89, :115-118; KEVMGENID:21-22) |
| the rate | buys nothing while draws stay per identity (`:265-266`) | one crossing per draw. Its cost is unmeasured, since `getrandom` does not lower (P2), and the 6.11 vDSO path keeps it out of the syscall (KEVDSO:37-39) |
| rung 1, on a host kernel | duplicates the host kernel's ChaCha generator (KERANDOMC:17-21) and does worse on restore | the host kernel's generator is the primitive |
| rung 2, chirality's OS | chirality owns both sides of the cap there, so wherever the generator sits, the OS voids it on fork and restore | the full layered stack, the big key among its reseed inputs |

Under either answer to Q11, the generator sits below the cap. The fast primitive the author asks for is the cap's crossing.

### The randomness stack, as layers

| layer | what it is | credited with | rung 1 | rung 2 | owner |
|---|---|---|---|---|---|
| L0 noise | CPU jitter, interrupt timing, a silicon TRNG | min-entropy, only under law 4's boot conditions (FD-98) | the host kernel's | chirality's | `crypto-primitives/K13`'s target declaration (Q8, Q9) |
| L1 conditioning | a hash over raw noise into the pool | what L0 is credited with, at most | the host kernel's | chirality's | the bank below |
| L2 storage digest, the big key | positions chosen per round from a fresh seed, the reads hashed with that seed, the output seeding the next round (`KC96` direction 1) | its region's estimated min-entropy (`KC96` direction 2); holds against bounded exfiltration and fails against an observer of the probes as they load (FD-212, BKR16, DZI06) | `KC96`'s to state | a reseed input, per the author's "for full os" | `key-custody/KC96` |
| L3 seeded generator | expands the pool, reseeds, is voided on fork and restore | computational; carries what its seeds carried | the host kernel's (FD-97) | chirality's | the bank below; this design states what it requires of L3 |
| L4 the cap's crossing | one linear `Entropy` cap; `drawn` or `not-ready` | none of its own | `getrandom` with `GRND_NONBLOCK` (law 1) | chirality's generator (law 1) | `native-protocol/N2`, under this design's law 1 |
| L5 below an identity | derivation under a drawn key, and counters | reproduces byte for byte (law 5) | the same | the same | this design, laws 2 to 5; `E206`, `K30` |

This design holds L4 and L5. It requires four things of L3, whatever runs it: L3 sits below the cap; it refuses before it is seeded; the layer that sees a fork or a restore voids it there; and it combines L2 with fresh L0 draws so its output holds while either input holds (`crypto-primitives/K11`'s combiner, as `KC96` names it).

**Where the document lives.** The stack is one concept with homes in `N2`, this row, `KC96`, `K13`, `K11` and `KC68`/`KC70`. Under `MAP.md:174-175` that makes it a bank. It is owed under `docs/banks/`, opened with `doc.py new-bank`, and this row is its home for L4 and L5. `KC96`'s research row feeds L2 and does not hold the whole stack.

### The routing

The author's "randomness beforehand as well to deal with the routing and then loop the big key onto that again" sits in a sentence about the big key. `KC96` direction (1) reads it as the probe selector. Under that reading the selector's seed comes from L0 and L1 at each reseed, below the cap. No position law 3 reads covers it, and no row goes in the table. If the words mean network routing instead, the sender's path selection (`.planning/REACH-MODEL.md:654`) is a consumer the table at `:247-264` lacks. It comes in either way:

| consumer | position | draws | kind |
|---|---|---|---|
| path selection (`.planning/REACH-MODEL.md:654`) | per ask | under Q11 (a), 0: derived under a drawn key, as a randomized schedule is (`:256`); under Q11 (b), 1 public draw per ask | public |

### Q11, for the author

**Does a per-use position (a slot, a hop, a parcel, a route choice) draw from the randomness primitive, or keep deriving from a key drawn once per identity?** The words "optimized enough to just be the under the hood" fit both readings.

- **(a) Derive per use, the design as written.** The primitive serves the identity-rate draws only. Law 3 stays whole, the steady draw rate stays zero, and per-use values reproduce under test. Cost: whoever later takes a held key can recompute every value derived under it, so past path choices and schedules leak with it. Preventing that takes a ratchet in the drawing program, which is generator state there and meets the restore case above.
- **(b) Per-use public draws allowed.** A slot, hop, parcel or route choice draws from the cap directly. Law 3 then refuses secret draws at per-use positions and admits public ones. The costs: a standing draw rate, 100 a second per link at the 10 ms slot (`:170-171`), each draw a crossing of unmeasured cost (P2); a `not-ready` arm at every per-use position that draws; and per-use values that stop reproducing, so the gate needs a seam to fix them. Gain: a value no later theft of a held key recomputes. That rests on the kernel erasing its generator key as it goes, which is unpinned and owed to the bank's research.
- **Kept under both:** the generator below the cap; nonces as counters (`K30`) and keys derived (`E206`, `K35`, requirement 4), for those rows' own reasons; C2's secret kind; the cap's linearity and `not-ready`; laws 1, 2, 4 and 5; the bank.

**Prior art.** FD-97 (`records/findings.md:3665`) pins `getrandom`, the vDSO state, and the reseed on VM Generation ID. FD-98 (`:3680`) pins the seeding credit. FD-212 pins BKR16 and DZI06: each bounds what leaks before the probes are drawn, so the big key's rung is bounded exfiltration. Unpinned and owed to the bank's research: SP 800-90A/B/C, Fortuna, the kernel's key erasure, and FD-97 §4's open items (whether userspace learns of a VM fork). No query run.
