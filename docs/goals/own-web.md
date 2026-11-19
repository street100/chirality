---
node: goal-own-web
layer: navigation
related: [goals/README, goals/display, goals/native-stack, goals/presentability, arcs/vocabulary-arc, arcs/canvas-arc, arcs/native-protocol-arc, arcs/native-window-arc, arcs/display-calculus-arc, decisions/decision-scope, decisions/decision-work-ids, records/author-calls, status-ledger, index]
status: current
updated: 2026-11-18
---

# Goal: our own form of the web, and the surface it is read on

Stated by the author 2026-09-05, in session. It is an author call rather than a
derivation, on the precedent [[goals/README]] records for [[goals/display]] and
[[goals/presentability]].

The target the author set: **replace the web design stack and the browser with
one design language and one native surface, over a fabric whose addressing is
not IP's**, and integrate the result into a chirality desktop rather than
bolting a browser beside one.

## The claim, and where the project makes it

- [[examples/U13-typed-document-seam]] states the seam this widens: the
  renderer takes the typed value.
- [[goals/display]] supplies the calculus and the element vocabulary. Its
  **seam** condition gets its consumers here.
- [[goals/native-stack]] supplies the wire. Its **document** condition and this
  goal overlap, which is the merge call [[records/author-calls]] carries.
- `lib/protocol/apc.chiral:48` already computes a content address over a
  rendered tree, derived and never stored, recomputed and verified by the
  decoder. E112, built.
- `lib/surface/pretty.chiral` already prints a value back into its own source
  form, which is the round-trip law this goal gates every lens on.

## What done means

Five conditions. Four hold arcs; one is a condition in this file and schedules
nothing.

1. **The vocabulary.** A document is a typed value with one text form, and
   nothing that reads it can be surprised by it. [[arcs/vocabulary-arc]].
2. **The canvas.** One value reaches many hosts through view functions whose
   port sets are frozen and checked. [[arcs/canvas-arc]].
3. **Shrednet, the reach.** One instance gets a value from another with no global
   namespace and no authority, through one connection type for every protocol.
   [[arcs/shrednet-arc]], opened 2026-11-18; §Shrednet below names it.
4. **The primitives.** Every layer's crypto is chirality's own, post-quantum,
   with the configuration derived from the target. [[arcs/crypto-primitives-arc]],
   opened 2026-09-07 with 25 rows. The design is `.planning/CRYPTO-MODEL.md`
   and `.planning/CRYPTO-TRANSLATION.md`. [[arcs/native-protocol-arc]] holds the
   wire rows, and whether its `N10` closes into the new arc is an author call.
5. **The desktop.** A canvas is a layer of the environment rather than a window
   beside it. **Unopened, and it holds no arc file.** It is behind
   [[arcs/native-window-arc]] and the two blockers in the state section below.

## Its relation to the two goals it consumes

[[goals/display]] condition 2, the seam, becomes this goal's condition 2, and
`display-calculus/Z1`'s two-consumer test is satisfied by the hosts named here.
[[goals/native-stack]] condition 1, wire, becomes this goal's condition 3, and
condition 3, document, is absorbed by condition 1.

**Whether [[arcs/native-document-arc]] survives is the open merge call**
[[records/author-calls]] already carries, and this goal gives it a third
option: that arc closes into this one.

## State

Stated 2026-09-05, unbuilt. The measured baseline is
`.planning/OWN-WEB-GAP.md` §1 and the three planning models are the design.

**Two blockers stand between a canvas and a screen**, both measured 2026-09-05,
neither owned by an arc:

| blocker | measurement |
|---|---|
| nothing reaches a screen | `lib/lowering/tal/crossing-wraps.chiral` lowered `sock-send-fd` on 2026-11-19 (`E199`), so `prog/demo/wl-client.chiral` lowers up to its environment open (PRB-89). `sock-listen`, `sock-accept` and `bind` lowered 2026-11-19 (`E338`) |
| nothing draws varying content in linear time | `display-calculus/R3`, the measured wall. `brepeat` makes a solid span and varying content has no linear-time path |

The terminal host is unaffected by either, so condition 1 and most of condition
2 are reachable now.

## Honest limits

- **The scope ruling holds most of 4 out of reach, and held 3 until 2026-11-18.**
  [[decisions/decision-scope]] holds the current track to self-hosting, and the
  2026-09-04 ruling keeps focus on local primitives until the crypto and
  enforcement arcs finish. Rendering HTML, CSS, JS or HTTPS from a foreign
  server is out and stays out.
- **No arc under this goal holds a reserved element block.** Rows carry
  arc-local ids per [[decisions/decision-work-ids]] and map to `unminted`. The
  standing block call in [[records/author-calls]] covers them and this goal
  widens it by two arcs.
- **The primitives condition contradicts a tracked arc.**
  [[arcs/native-protocol-arc]]'s `N1` is scoped to WireGuard's suite, which is
  pre-quantum, and its requirement 1 says so. Re-scoping it is owed.
- **One of the five conditions is unopened, 5.** It is citable from this file
  and not scheduled.

## Shrednet, named 2026-11-18

Condition 3 is shrednet. The author defined it on 2026-09-22, in session
(`-workspace-chirality/619b6457…`, lines 572 and 622, recovered verbatim in
`.planning/SHREDNET-RECOVERY.md` §1 `A9` and `A10`):

> Shrednet is going to be the sum of exposed tools that come together for the
> type of "web browser" experience we are going to go for with chirality, as
> typed canvas that use a chirality native crypto identity model for shrednet.

> The goal is we have things similar to what is normally sockets? but it would
> be made secure using crypto for all levels and angles of internet routing. We
> dont want people directly using shrednet manually all the time but be more
> like a configurable set of things that provide similar primitives to dns but
> with more of a crypto based identity and routing model. This would be used to
> create rules to allow a cavas to be put up on the chirality native internet

On 2026-11-18, in session, the author named it the fundamental, *"the
fundamental was shrednet"*, and set the direction: *"I need the fundamentals
required for me to start using one fundamental to handle all specific protocols
(which we can also further narrow without losing features) so we can have
chirality sockets acrost devices and between programs"*, and *"crypto needs
memopts and i need this stuff so we need to build what we can"*. The same day
the author set the form: *"we cant do the secure form. so we can do the insecure
versions ready to be upgraded"*, *"if we cant content address there is an
obvious next best thing"*, *"we can still do insecure hops until we're able
too"*, and the reason it is safe, *"why would i put sensitive info here"*.

So every part of shrednet is built now, the parts that need crypto in an
insecure form whose shape is the secure form's, and condition 4 upgrades each in
place without changing a shape.

### What the condition observes

1. **One connection.** A single connection type carries program to program on one
   machine and across devices. Observed: two programs exchange a typed value
   through it, and no second connection type exists in `lib/`.
2. **A protocol is a narrowing.** Each kind of sending is a protocol narrowing the
   base connection, and a protocol that reaches an operation outside its set fails to
   compile, by the same profile gate `canvas/G3` instantiates.
3. **Resolution by identity, under rules.** A party is reached by its identity,
   never by a global name, and a rule is what puts a canvas up. Observed: the
   public walk of `.planning/SHREDNET-WALKTHROUGH.md`, steps 0 to 3, runs.
4. **The shape is the secure shape.** Compute sits at creation and reading,
   one model serves every reachability, and IP enters as a primitive that breaks
   the model on purpose (`.planning/REACH-MODEL.md:14-18`). *A hop learns
   nothing* holds only after condition 4, and the frame already carries the
   slots that make it hold.
5. **Insecure says so in its type.** Every value in its insecure form carries
   that in its type, so code that requires the secure form refuses it at
   compile time, and condition 4's upgrade is a change of that index with no
   caller rewritten.

### The insecure form now, and its upgrade

| built now, insecure form | condition 4 upgrades it to |
|---|---|
| the connection as a type, and the socket as an address, which `.planning/SHREDNET-WALKTHROUGH.md` step 1 names missing | unchanged |
| the narrowing profiles, one per kind of sending | unchanged |
| the transport: unix listen, accept, bind and fd passing locally, and IP across devices | the same transport under the seal |
| a mark whose digest is a non-cryptographic hash, FNV-1a-64, already built in `lib/protocol/apc.chiral:122` and named in the mark's `alg` field | the same mark under the crypto arc's hash. No hash is built today: `lib/crypto/keccak-p.chiral` holds the constants only, its steps waiting on `E205` |
| frames with the seal slot and the per-hop envelope reserved and carried in the clear | sealed frames, per-hop unlinkability |
| hops that route and can read what they carry | hops that learn nothing |
| a self-asserted identity in the identity slot, the pairing as a plain code exchange, and an unsigned grant | a key identity, the ceremony and the two-code pairing, `Grant` (`crypto-primitives/K31`) |
| routing, discovery and the rule layer, a canvas put up through a rule | unchanged, plus shrinking the post-quantum bundle |

### State, 2026-11-18

The second blocker in §State is cleared: `display-calculus/R3` built as `E200`,
`bover`, on 2026-09-18. The first stands, re-measured today:
`lib/lowering/tal/crossing-wraps.chiral` lowers `sock-connect`, `sock-send`,
`sock-recv` and `sock-close`, and since 2026-11-19 `sock-listen`,
`sock-accept` and `bind` (`E338`) and `sock-send-fd` (`E199`). **The missing crossings were both what keeps a canvas
off the screen and shrednet's local transport**, since Wayland is itself a unix
socket that passes the pixel buffer as an fd.

`docs/arcs/native-protocol-arc.md:18` and `:63` attribute *"the shrednet mesh's
identity model"* to the author, which `.planning/SHREDNET-RECOVERY.md` §5 rows 1
and 2 show was a session's reading of an IPv4 subnet table. `shrednet/SN37`
carries the correction.
