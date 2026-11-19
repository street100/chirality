---
node: banks/INDEX
layer: bank
tier: depth
related: [module-map, glossary, vocabulary, index, status-ledger]
updated: 2026-10-30
---

# Banks — the depth tier

Banks hold the full **refraction** of one chirality concept each: a thing that is ONE
feature in a conventional language is, here, a **sum of shards**, each in its own
principled home, usually mostly already built. Banks are the depth tier under the
thin relational org-roam notes in `docs/`; thin notes link *into* them.

**Before telling anyone "chirality needs X,"** read X's bank: the feature you are
reaching for is almost always already refracted across homes you have not
connected. Naming a phantom feature is the cardinal working error here — the banks
exist to end it.

## The banks

| Bank | Concept | The monolith it refracts |
|---|---|---|
| [[banks/module]] | a typed process the two laws cut and connect | file / package / class / namespace / compilation unit |
| [[banks/profile]] | a named set of modules over a frozen port set | build config / feature flags / dependency manifest / DI container |
| [[banks/runtime]] | a process at system scale, changing as configured | the RTS / VM / "the interpreter" |
| [[banks/capability]] | a port held; authority = the ports you hold | OS capability / fd / ocap object / ACL entry |
| [[banks/port]] | a typed crossing in a process's membrane | fd / socket / syscall / FFI binding / API |
| [[banks/effect-and-alarm]] | the effect membrane, alarm, and counter-effect as one algebra | exceptions / try-catch / algebraic effects / Result |
| [[banks/memory]] | space as a port; disciplines as profile choices | malloc/free / GC / ownership / the heap |
| [[banks/evidence-and-split]] | category C: cross-checked truth where proof runs out | try/catch validation / trust store / attestation / N-version |
| [[banks/verification]] | layered independent instruments, each blind above its own branch point, ranked by expectation provenance | "the test suite" / CI + coverage % / the self-host fixpoint / golden tests |
| [[banks/text]] | a payload, a way to name a part of it, and total functions between those | the regex engine / the string library / the Unix text tools / the editor buffer |
| [[banks/erasure]] | three independent droppings at three levels: quantity, representation, annotation | type erasure / "the compiler drops types before codegen" |
| [[banks/render]] | a typed value, a total function to one surface's own form, and the style resolved on the way | the renderer / the style engine / the display list / the terminal emulator |
| [[banks/unit]] | a value bound to a capability slot, plus the process that resolves and fires it | the agent / the model call / the neuron / the actor / the microservice / the LLM chain |
| [[banks/ceremony]] | the one handling every recombination, grant, dedication and instance change runs, and what each use asks | the login flow / sudo / the HSM ceremony / the admin console / the key-release runbook |
| [[banks/custody]] | what is sealed under which layer key, bound to which context, split at which rung, and how it is shared and revoked | full-disk encryption / the vault / the keychain / the secrets manager / ACL-on-data |
| [[banks/wire]] | reaching another instance: routes, hops, parcels, the position of each primitive, and the byte budget | TCP/TLS / the VPN / the onion network / the message bus / the RPC framework |
| [[banks/attack-position]] | the position a primitive takes, and the attack classes it draws, read before the primitive is designed | the threat model / the secure-coding checklist / the CWE list |
| [[banks/time]] | one read of the clock with its trust state, and pure typed views over the instant | `time.h` / `java.time` / `chrono` / epoch milliseconds |
| [[banks/unboxed-products]] | a product value held in registers or stack words with no cell: n-ary returns (E263), product unboxing across direct calls (E264), the transparent one-field type (E265) | "the struct" of C and Rust, one memory layout for every product, and the boxed cell of a lisp, one pointer for every product |
| [[banks/benchmarking]] | an outside control and an inside tracer for the emitted code's speed: the gcc control (E281), the cell and slot tracer (E282), the per-target timing model (E285) | "the benchmark suite", a wall-clock number with no stated control, no stated run selection and no stated pass set |
| [[banks/register-placement]] | where a value sits at each boundary, stated as a requirement and checked at four grains: the one convention built today (E263, E76), the placement certificate (E301), the convention record (E334), a secret's residency (E336), the block grain (LE56) and the program grain (LE58), with the rung limits O14 and KC95 | the calling convention kept matched by hand on both sides of a call, and the register allocator trusted as a pass |
| [[banks/map-and-hash]] | a keyed lookup: the structure its site needs, a total order on the key, and a hash drawn from a seat with a keyed instance later: association lists and the ordered map built (E27), the hashed trie and its `KeyHash` seat specced (E340) | "the hash map", one `dict` or `HashMap` at every site with a seeded default hash and the table's own iteration order |
| [[banks/bounds]] | a bounds check as two properties: where it is proved (the kernel's refinement, `E346`'s lower walk), carried (`E363`, `E368`, `E372` across an invented boundary), trapped (`E176`, `L7`, `L8`, `N19`, `N76`'s guard), skipped (`E369`'s check-free entry), and counted as residue (`E314`), with `:796` and `:813` open | the bounds check, one compare-and-panic the compiler inserts at every index and its optimizer removes on a proof nothing re-checks |

## The schema

Every bank follows six sections: **1** the concept in chirality (IS / IS-NOT; the
monoliths it's confused with) · **2** the refraction (each shard → its principled
home → build-state, authoritative from `records/conformance-map.md`) · **3**
cross-cuts (where a shard *is* another concept's shard — the highest-value part) ·
**4** native→chirality translation (the misfire → the correction) · **5** genuinely
new / unbuilt residue (tied to E# / DECISION, gradients preserved) · **6**
relational anchors (the thin notes that link in).

To add a bank: follow the schema, ground every build-state claim in the conformance
map, hunt the cross-cuts, and never name a phantom feature. `ledger-lint` checks
that every bank is listed here and carries sections 1/3/6.
