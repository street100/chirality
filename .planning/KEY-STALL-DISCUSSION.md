# Key stalls: the discussion

The relay for the key-stall design, opened 2026-09-30 from a session with the
author. It holds the author's rulings verbatim, what was proposed and rejected
with the reason, and the adversary list the piece designs are checked against.
The pieces are designed one file each, in order: the lock, then the key, then
the stall. Each is worked through with the author in session and written as it
settles. The session does not dispatch a piece design.

| piece | file | state |
|---|---|---|
| lock | `.planning/KEY-STALL-LOCK.md` | in discussion with the author |
| key | `.planning/KEY-STALL-KEY.md` | after the lock |
| stall | `.planning/KEY-STALL-STALL.md` | after the key |

## Where it came from

The crypto pre-wave (`records/findings.md` FD-58 to FD-61) found that a keyless
digest's collision resistance cannot be guaranteed, only bounded, and that the
public mark's length is set by that bound. The author asked whether a
per-instance map changes that, and the model below grew from the answer.

## The author's rulings, verbatim

| # | ruling |
|---|---|
| A1 | *"cant we mathmatically guarantee no collision attacks work and shrink? p sure 1 of the 3 main failures is something we can solve in chirality"* |
| A2 | *"what if the intermediary for larger to smaller were a per instance thing"* |
| A3 | *"if we make the key managing systen the key generating system and keys are per person per lock and many locks are per instance in general. it just begs for a key bundle right?"* |
| A4 | *"new bundle member = new per instance tool? we also have code to sync and syncing codes before that planned already so im not sure how collision immunity isnt achievable here"* |
| A5 | *"flesh this out with storage custody, external verification (confirming with other "key stalls" as in instances of this key maker and storer program), and under the hood shamir and crypto used internally to strengthen model"* |
| A6 | *"nothing should be bound to stall"* |
| A7 | *"we can view this literally as per key contracts with differebt stalls with a way to rehome and a way to revoke stall and drop keys"* |
| A8 | *"each stall instance is per keyring on device, no root"*, corrected at once: *"not per keyring i meant per person"*. A stall is one person's instance on one device, and there is no root secret |
| A9 | *"you wrote out expectations of connectivity guarentee in core security protocol. massively backwards"*. No security property may depend on reaching another party |
| A10 | *"we also control the locks too btw. and how they work"* |
| A11 | *"lets design each individual piece to its own file starting with lock, so we can do key, so we can do stall"* |
| A12 | *"the idea is no sides have to actually send anything fundamentallly exploitable over wire ever"*. The wire carries only what symmetric keys established in person protect, so nothing sent can be harvested now and broken later |
| A13 | The crypto layer supplies Shamir and the crypto to the language as primitives, usable for lower-level memory handling too, and the full guarantee is crypto off the device in hardware the person carries. The author, 2026-10-01: *"crypto will be used to supply shamir and crypto to the language as primitives we can also use for memory handling at a lower level and etc.. I do think full guarantee is off device crypto stuff but there's not a good tool to our standards for that yet. things like nitrokeys are a little below a lot of our ideals. We will always need the full foundation though because if im understanding correctly, if i could get a fully open chirality crypto custom "stall" usb with lots of features, we could totally put storage and operations for full memory crypto on that and then there's and entire new layer of guarantee there that wasnt present before?"*. The goal it serves, from the same exchange: *"even if owner of machine running chirality is attacker, someone's stuff is still just as guarded"* |

## Rejected, and why

| proposal | rejected because |
|---|---|
| a public mark shortened by keyed hashing alone | the publisher picks the instance after crafting two contents, FD-52 |
| names carrying the issuing stall, `(stall, lock, counter)` | breaks A6: a lost stall orphans its names, rehoming renames content, the name leaks which device made it |
| a per-person root, with lock keys derived from it | breaks A8 |
| names issued from counter blocks leased from a quorum | breaks A9: issuing waits on reaching the quorum |
| a stall trusting a quorum's high-water mark after a restore | breaks A9 |
| opening content by gathering K of N shares in daily use | breaks A9: a person offline cannot use their own key |
| a lock allocating the names for what it holds | binds every name to one lock, the A6 defect with a new owner |
| the lock as the one place equivocation is decided | a single point of trust, which A5's splitting exists to remove |
| a symmetric challenge-response in which the lock holds each person's key | concentrates custody in the lock and away from the stalls A5 puts it in |
| "no public-key crypto on the lock path", stated without checking enrollment and strangers | a claim with nothing under it |

The last four were one reply, and the author called it *"shoddier"*. The
lesson for every piece design: each mechanism is checked against every ruling
and every adversary below before it is written, and a mechanism that breaks one
is recorded here as rejected.

## Adversaries, draft

Drafted by the session and open to the author's correction. A piece design
tests itself against each row and may add a row, which it states.

| # | adversary | controls |
|---|---|---|
| X1 | an outsider | the network: reads, drops, delays, replays and injects any message |
| X2 | a thief | one device, with every stall on it, at rest or running |
| X3 | a compromised stall | one person's instance on one device, its state and its code |
| X4 | a compromised lock | one lock's state and code |
| X5 | a dishonest co-holder | a person legitimately holding a key to a shared lock |
| X6 | a restorer | rolls a device, a stall or a lock back to an earlier state |
| X7 | a coercer | one person, made to act |
| X8 | a stranger | a party with no key and no pairing, verifying something shown to them |
| X9 | the machine owner | the operating system, memory, storage, clock and the device's own secure element, while another person uses the machine. Added 2026-10-01 from the author's goal in A13 |

## The layers of guarantee, from A13

The same model runs at every layer. A person-carried device is one more device
with one more stall on it, and the person owns it, so X9 holds nothing there.

| layer | where the person's secrets and operations sit | holds against | does not hold against |
|---|---|---|---|
| G1 the host, software | the stall on the shared machine, rung 1 | X1, X8, and X2 without the person's factors | X9 at every point, and anyone reading memory during an open |
| G2 the host's secure element | rung 2 on the shared machine | X2, X6 for the element's counter | X9, because the element belongs to the machine's owner. It protects the owner's own stall and no one else's |
| G3 a token the person carries | the anchor answers inside the token, which keeps per-bundle freshness | X9 forging or replaying the person's factor | X9 reading what is opened in host memory |
| G4 a chirality stall device the person carries | storage, the factors, and every seal and open run inside the device. The host sees handles, ciphertext and the results the person releases | X9 at rest, in use, and at replay, for everything that stays on the device | X9 reading whatever plaintext the person releases to the host, and the device's own supply chain and firmware |

**What G4 needs to be the full guarantee.**
- Open hardware, and firmware built by the tree's own reproducible build, so the device's trust traces to the bootstrap and to no vendor.
- Its own input and display, so a person confirms and reads on the device and nothing passes through the host.
- A monotonic counter, so X6 rolling back the device is refused.

The author's assessment is that no current device meets this. Nitrokey sits a little below these ideals. G1 to G3 are the foundation G4 runs on, and every layer runs the same lock, key and stall.
