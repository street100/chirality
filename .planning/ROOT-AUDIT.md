# Root audit: where the tree requires, assumes or leaves room for a root

Report only, written 2026-10-02 for the ruling at `records/author-calls.md:599`.
It edits no other file. A root here is any single thing whose capture or
compromise yields everything beneath it: one secret, one origin of authority,
one trusted judge, or one place trust is anchored. Every citation below was
opened at the line given on 2026-10-02.

## 1. The ruling

Ruled 2026-10-02 by the author, option (a) with a condition, verbatim
(`records/author-calls.md:599`):

> *"Interaction wise we want no root but we also need things like encrypting
> everything which requires we split up "root" and do a very secure handling
> around ceremony. Kinda have to think about what we're already requiring for
> user and capability model, some are unspecified enough that they sound like we
> would have a root which is bad"*

The row's reading: no root. Whatever must encrypt everything is a root split
into pieces that never exist whole outside a ceremony, and the ceremony gets the
most secure handling in the model.

`PRINCIPLES.md` §5 already states the shape, at these lines:

- `PRINCIPLES.md:173`, rung T2: *"one share is meaningless; combine only inside
  a guarded process"*.
- `PRINCIPLES.md:179-180`: *"operate on the shares and never reassemble the
  secret, so there is no moment it exists in one place to steal"*, with
  `:180-181` adding *"layer independent splits so breaking one gets nothing"*.
- `PRINCIPLES.md:182-183`: the reconciler is *"a T0 singleton guarding T1
  material, whose own trust is assumed"*.
- `PRINCIPLES.md:186-189`: the split value *"whose only exit is a guarded
  combine-process"*, whose *"reconstruction is an effect"*.

Two readings follow from these spans. Reconstruction is the ceremony, since it
is the only place the whole exists and §5 makes it an effect. The stronger
form at `:179-180` asks for no reconstruction at all, which the ruling does not
require and which several findings below would need to choose against.

## 2. Findings

Classes: secret root, authority root, judgment root, anchor, underspecified.
The ownership-and-trust track is deferred and its goal asks that its documents
go unaudited (`docs/goals/ownership-and-trust.md:106-107`). The ruling names
three of its texts, so they are read and reported here, and nothing on that
track is edited.

### The user and capability model

| # | where | what it says | class | judgment against the ruling | what splitting it would take |
|---|---|---|---|---|---|
| R1 | `docs/decisions/decision-grade-factors.md:58`, `:165-170` | *"An authority grade is minted only from a linear port value the profile hands down"*, and promoting a plain value is refused | authority root | The rule closes the ambient root FD-65 finds in Granule and Hack, which the ruling wants. It moves the root one step down: every authority grade traces to the profile's port values, and the text names no holder of those values before the profile hands them on. Whatever holds a profile's whole port set holds every authority beneath it. This is one process at start, and the ruling reaches it | Name the origin as several independent origins: each porttype's instances minted only by crossings in the port file that declares it, into disjoint holders, so no one process ever holds the whole floor. Make the first hand-down a ceremony step after which the handing process holds nothing. The decision itself is ruled superseded (`records/author-calls.md:603`), so the words land in its replacement |
| R2 | `docs/decisions/decision-grade-factors.md:141`; `docs/modules/modules-broker.md:53-55` | no spontaneous rights: *"every supply traces to a linear port value the profile hands down (part 4)"* | underspecified | The invariant guarantees every right a source. It says nothing about the shape of the provenance at its top, so it reads as one tree with one top, which is the root the author worries about | State the invariant over a forest: every supply traces to one of several independent origins, and no origin holds or derives another's |
| R3 | `docs/decisions/decision-effect-facets.md:44-46` | the capabilities (Console, Clock, Env) are *"handed to `main` by the profile the way `spawn` already hands `node-main` its peer port"* | underspecified | The hand-down implies a spawner holding every port it will hand. The text leaves open whether the spawner keeps a copy or a reach-back after the move | Say the spawner moves each port and keeps nothing, which linearity already enforces, and say what holds the port floor before the first `main` runs (R1, R41) |
| R4 | `docs/decisions/decision-profiles.md:26-28` | *"Every profile sees the same finite set of typed ports ... a profile never adds or removes a port"* | underspecified | The port set is fixed as a set of types. The decision names no holder of the instances, so a reader can supply one global holder | Add that the profile names porttypes and that instances are minted at their declaring crossings into disjoint holders (R1) |
| R5 | `docs/decisions/decision-brokers.md:26-29`, `:62-64`, `:93-94`; `docs/modules/modules-broker.md:30-34` | the component broker runs *"lifecycle, dynamic grant and revoke, audit reconciliation against live state"*, one per runtime, and *"the broker hands a value and makes no grade"* | authority root | `:60` makes a global registry inexpressible, so there is no tree-wide root. Inside one runtime the broker is the one dynamic grantor and the one revoker of its population, so its capture yields every dynamic grant in that runtime. The ruling reaches it as a local root | Say what the broker holds between grants. If it holds only ports moved to it for one grant, its capture yields those alone. Revoking a grant whose reach crosses runtimes needs a K-of-N set of supervisors, or stays local expiry as `:76-77` already allows |
| R6 | `docs/decisions/decision-brokers.md:75-80` | no-forge is *"local linear accounting + `derive-not-store` at the authority's home membrane"*; E61 chooses *"home-referenced authority vs offline-verifiable attenuation chains"* | underspecified | Both E61 options can carry a root. A home that derives every grant from one key it holds is a secret root of that authority. An attenuation chain verified offline has a chain root key | Name what the home derives from: a split value combined only inside a ceremony, or a fresh draw per grant. For attenuation chains, the chain root key is born split (R39) |
| R7 | `docs/definitions/permission-model.md:97-101`; `docs/banks/capability.md:237-238` | revocation of copied evidence is re-key: *"derive-not-store means the next derivation excludes the revoked holder"* | underspecified | A next derivation needs an input that survives the revoke. The text names none, so it reads as a master the derivations come from | Replace with a fresh draw and reseal, which is key-custody's W7 rotate (`docs/arcs/key-custody-arc.md:330`, `KC49`), or name the input as a split value combined inside a ceremony |
| R8 | `docs/definitions/permission-model.md:40-41` | at the metal, authority is over resources: *"a device, a span of RAM, a DMA ring, the register root"* | underspecified | The register root appears as one resource a port can grant. A single port over it would reach every secret the register holds | Split the register root's surface into separate typed crossings per operation, as the RR bridge row does (`.planning/KEY-STALL-DISCUSSION.md:231`), with load taking factor answers and no crossing yielding the whole |
| R9 | `docs/decisions/decision-reflective-floor.md:68-69`; `docs/decisions/decision-deployment-custody.md:70-76`; `docs/definitions/trust-boundary.md:106-107` | succession initiation must be a linear capability (`:68-69`); the judgment-change path *"is the top target"*; the reflective floor *"must be gated by a capability itself"* | underspecified | The capability is required and its holder is unnamed. Whoever holds it can start a judgment change for an instance, which the custody decision calls the top target. One holder is an authority root over the judgment | Make succession initiation a K-of-N capability, or require it to be exercised only inside the ceremony (Q5) |
| R10 | `docs/goals/ownership-and-trust.md:60-67`; `docs/arcs/ownership-and-trust-arc.md:67` (`O14`) | condition 7, *"The master secret lives only in registers"*; `O14`, *"one master secret held only in registers, every per-datum key derived from it on demand"* | secret root | The ruling refuses it as written. One master from which every per-datum key derives is the root the ruling names | Restate condition 7 and `O14` as a split root: shares held as factor answers, combined only inside the boot ceremony in register custody. Settle it with `key-custody/KC10` in one ruling so two arcs do not own one register root (`docs/arcs/key-custody-arc.md:414-418`) |

### Secrets

| # | where | what it says | class | judgment against the ruling | what splitting it would take |
|---|---|---|---|---|---|
| R11 | `docs/definitions/secure-datum-model.md:66-71` | *"One master secret lives only in registers"*, from a passphrase; *"Everything per-datum is derived from it on demand"*; *"All trust is in registers"* | secret root | This is the text the ruling's encrypt-everything clause describes. It is one secret, and it comes from one passphrase, so it has one factor as well | The master becomes a split value whose shares are K-of-N factor answers, combined only inside the boot ceremony. Whether it then stays whole in registers for the session is Q1 |
| R12 | `docs/definitions/secure-datum-model.md:123-126` | *"The register root is the only shared dependency"* | secret root | The independence argument for the exponential multiplier rests on one root. Under the ruling the shared dependency becomes the shares and the ceremony that combines them | Restate Rule B with the split: the layers share the ceremony's output, and each layer's key comes from it under a distinct label. The multiplier claim holds only if the ceremony's output is itself dropped or split (Q1) |
| R13 | `docs/definitions/secure-datum-model.md:103-109` | register-anchored MAC or Merkle root; *"the attacker can't forge without the register master"*; a monotonic counter in registers | anchor | Anchoring in registers is the point of the layer and stays. The anchor key is derived from the master, so it inherits R11. The counter is one anchor of freshness, an integrity truth with no secret | The anchor key comes from the ceremony's output under its own label. The counter is held at T1 with independent writers or by a hardware monotonic counter, which `KC47` already weighs (`records/author-calls.md:591`) |
| R14 | `docs/decisions/decision-deployment-custody.md:55-62` | custody is *"per-instance `derive-not-store` with a single guarded exit"*; software key levels are *"passphrase-derived, split-K-of-N"* | underspecified | The single guarded exit is one exit point for a `Secret`, which fits the ruling. *Derive* names no input, and the secure datum model supplies one master (R11). The key-custody goal records that the two readings pull apart (`docs/goals/key-custody.md:328-337`) | Add: each key is drawn fresh or derived inside a ceremony from a split value, and no key derives from one master held whole. The *not store* half stands as written |
| R15 | `docs/arcs/crypto-primitives-arc.md:236` (`K35`) | *"keys descend from one seed so that a child reveals nothing about a sibling or a parent"*, for per-stage boot keys | secret root | The child-reveals-nothing property is sound and the ruling leaves it alone. The one seed is a root, and its capture yields every stage key | The seed is a split value combined only in the boot ceremony, the stage keys derived inside it, and the seed dropped before the ceremony ends. Or several independent seeds, one per boot domain. `KC10`'s reading decides it (`docs/arcs/key-custody-arc.md:393-395`) |
| R16 | `docs/arcs/crypto-primitives-arc.md:414-418` | `.planning/AI-RESIDENT-AND-CAPABILITY-RUNG.md` item 7, *"one master secret or N?"*, homed on the RUNG-2 boot-path row, which has no catalog element | underspecified | The ruling answers the question in direction: no whole master outside a ceremony. Its home row has no element to carry the answer | Carry the answer to the boot-path row once it has an element (R26) |
| R17 | `docs/goals/password-manager.md:77-83` | condition 3: *"The vault key is derived from the person's secret and is never stored"* | secret root | One secret, one factor, one vault key. The ruling and A8 refuse it (`docs/goals/key-custody.md:339-342`, audit F55) | Derive the vault key from K factor answers per `key-custody/KC31`, with the person's secret one factor among K |
| R18 | `docs/modules/modules-custody.md:39-46`; `docs/arcs/ownership-and-trust-arc.md:66` (`O13`) | datum-policy weaves *"derive in register ... verify against the root"*; *"The register root it derives from is a B module"* | secret root | The per-datum weave takes the master of R11 as its input | Name the weave's input as the ceremony's output under a per-datum label, which follows R11's restatement |
| R19 | `docs/modules/modules-substrate.md:39-43` | `register-root`: *"The master secret established at boot"*, *"the one dependency every custody layer shares"* | secret root | Same root as R11, stated as a module | Restate the module as the register custody that holds the ceremony and its output, with the master gone |
| R20 | `PRINCIPLES.md:173`, `:186-187`; `docs/definitions/split-role.md:21-28` | combine *"only inside a guarded process"*; the provider's machinery, *"share, guarded combine, agree, alarm, provenance-check"*, lives *"in one place"* | underspecified | The guarded combine is the ceremony's locus, and it is where the whole exists. No named text says what guards it | Define *guarded*: the combine runs in register custody with interrupts off (RR-spec, `docs/arcs/key-custody-arc.md:343`), its inputs and output are linear, its run is an effect visible in the row, and its output never crosses a port whole. This definition is the ceremony's handling |
| R21 | `docs/banks/evidence-and-split.md:216-218`; `docs/banks/memory.md:227-228` | the register root is the *"master secret held only in CPU registers"* | secret root | The banks restate R11 | Each bank follows R11's restatement. `docs/arcs/key-custody-arc.md:441-446` already lists both for a `doc-audit` after `KC10` |

### Trust anchors

| # | where | what it says | class | judgment against the ruling | what splitting it would take |
|---|---|---|---|---|---|
| R22 | `docs/definitions/trust-boundary.md:11-12`, `:108-112` | the target trusted base is *"the register root, measured boot, CHERI bounds, the bootstrap floor cross-checked down to the register root"* | anchor | Trust has to start somewhere physical, and the ruling leaves a physical start alone. It reaches the register root inside the list, since that is R11 | Restate the register root in the list as register custody of the ceremony (R11). Measured boot and CHERI stay anchors |
| R23 | `docs/definitions/trust-boundary.md:120-136` | rung 1 converts *"the judgment and authority roots"*; rung 2 moves *"the secret root"* onto silicon | underspecified | The note names each root in the singular and treats each as one thing to convert. That vocabulary is the one the author's worry describes | Name the secret root as a split combined in ceremony, the authority root as a forest of origins (R1), and the judgment root as the deliberate small core (R27 to R29) with its standing set by Q3 |
| R24 | `docs/definitions/bootstrap-sequence.md:24-32` | *"The master secret is established in registers at boot ... This is the base of all trust"*; the pre-IOMMU window is named | secret root | The boot step is the natural ceremony, and the master it establishes is R11. The pre-IOMMU window is an anchor gap the text already names | Boot becomes the reconstruction ceremony from K factor answers inside register custody, or loads only the first key of one unlock as `KC62` reads it (R37) |
| R25 | `docs/definitions/bootstrap-sequence.md:36-39` | *"Trust bottoms out here, at the register root plus the agreement mechanism that compares the runtimes"* | judgment root | The agreement mechanism is the T0 reconciler of `PRINCIPLES.md:182-183` at the floor. It is a structure, and the ruling reaches it only as Q3 decides | Unchanged by R11 except that the register root in the sentence follows R11 |
| R26 | `.planning/RUNG-2-MAP.md:16-19`, `:42`, `:56` | the boot path: *"master secret established in registers at boot"*; the register root as *"derive-not-store, keys never in RAM"* | secret root | Agent-tier restatement of R11 and R24, with no catalog element | Follows R24 when the boot path gains an element |
| R27 | `PRINCIPLES.md:182-183` | the reconciler is *"a trusted component, a T0 singleton guarding T1 material, whose own trust is assumed"* | judgment root | Deliberate. It holds no secret and grants no authority. Its capture lets bad agreement pass, which yields every truth it guards. Whether the ruling reaches it is Q3 | A K-of-N set of reconcilers over independent provenance, which is §5 applied to its own judge, or a reconciler small enough to admit proof and seated at T0 by proof |
| R28 | `docs/decisions/decision-split-checker.md:51-55`, `:89-91` | `kernel-core`, *"one small, trusted ... derivation checker"*; *"a single point, softer than "structurally none." That trade is deliberate"* | judgment root | The decision names the single point and keeps it on purpose. It also records where *no single point* lives: *"N tiny independent proof-checkers over one portable proof object"* (`:81-85`) | The means to split exists at `:81-85`. Making acceptance require K of those checkers is Q3's option (b) |
| R29 | `docs/definitions/certificate-discipline.md:11-14`, `:42-45`; `docs/definitions/split-role.md:111-112` | *"Trust concentrates in the small checker and a fixed demanded statement"*; *"The spec of what is being agreed on stays common-mode"* | judgment root | The demanded statement is one object by nature. Copies of a spec agree with each other while all being wrong. The tree answers it by minimality and audit | A spec cannot be split for integrity. Its handling is review by independent readers before it is frozen, which belongs in the succession ceremony (R30) |
| R30 | `docs/decisions/decision-reflective-floor.md:27-32`, `:61-63` | the judgment is staged in at link or install and frozen there (`:27-28`); *"A stager's core certifies a successor's core against `kernel-spec` before it runs"* | judgment root | Each succession has one certifier, the stager. A captured stager certifies a bad successor, and every runtime staged below it inherits that | Certify a successor by K of N independent checkers (R28), and run succession only inside the ceremony (Q5) |
| R31 | `docs/decisions/decision-deployment-custody.md:80-83`; `docs/arcs/ownership-and-trust-arc.md:54` (`O1`) | *"the first judgment cannot be certified by a prior one"*; *"one author ⇒ authorship-diversity named-not-real"*; `O1` has one leg left of the two DDC needs | judgment root | Today one compiler lineage is the single trusted judge of the first judgment. The ruling reaches it, and the tree already names the cure | A second leg of disjoint provenance, which `O1` holds deferred |
| R32 | `docs/definitions/tal-spec.md:19`; `docs/arcs/ownership-and-trust-arc.md:55` (`O2`); `docs/goals/chirality-machine.md:128-131` | *"This prose is the trust root."*; the golden object; `eval.chiral` seated as *"the golden model every implementation is held to"* | judgment root | A golden object is one reference by design, like R29. Which object it is stays open at `records/author-calls.md:602` | No split. The handling is R29's: independent review before freeze, and the differential gates of `docs/goals/chirality-machine.md:140-145` |
| R33 | `docs/definitions/split-role.md:105-107` | a trustworthy provenance tag needs attestation, *"which bottoms out at the register root like everything else"* | anchor | The attestation key inherits R11 | The attestation key comes from the ceremony's output under its own label, or from a hardware anchor (R34) |
| R34 | `docs/decisions/decision-deployment-custody.md:41`, `:63-66` | *"Trust ties to boot roots + stage-time succession"*; hardware key levels are *"TPM, token, register custody"* | anchor | *Boot roots* is plural and undefined. A TPM or token is a hardware anchor from one vendor, which the ruling leaves as an anchor | Define *boot roots* as the anchors of R22. A token is one factor among K (`KC32`) |

### The new goals and arcs

| # | where | what it says | class | judgment against the ruling | what splitting it would take |
|---|---|---|---|---|---|
| R35 | `docs/goals/key-custody.md:108-113`; `docs/arcs/key-custody-arc.md:319` (`KC38`); `records/author-calls.md:588` | whether *"one factor set that answers every top-level bundle is a root under A8"* | secret root | Under the ruling it is a root, and it is already split K of N. The ruling permits a split root combined only inside a ceremony, so `KC38` reduces to whether each unlock is a ceremony (R36, Q2) | Settled by Q2. The ruling settles the rest of `KC38` |
| R36 | `docs/arcs/key-custody-arc.md:301` (`KC20`), `:312` (`KC31`); `docs/goals/key-custody.md:358-362` | W2 unlock: *"K factor answers strip the masks and recombine each top-level bundle key"*; the split *"reassembles at every open and shreds after, which is the weaker path `PRINCIPLES.md:179-180` warns of"* | secret root | Each open makes a top-level bundle key whole. The ruling allows that only inside a ceremony, so either every open is a ceremony with the full handling, or the key is never recombined | Every open runs inside the guarded combine of R20, or the bundle key is used on its shares and never recombined (Q2) |
| R37 | `docs/arcs/key-custody-arc.md:343` (`KC62`); `.planning/KEY-STALL-DISCUSSION.md:241-244` | RR-spec holds *"the first key of one unlock"*, with operations load from factor answers, seal, view, derive and shred; *"holds no master secret"* | anchor | This reading fits the ruling. Load from factor answers is the combine, and if it runs as the ceremony, the register holds one unlock's key at a time | Write RR-spec's load as the ceremony (R20). It collides with R10 until `KC10` records the ruling |
| R38 | `docs/goals/key-custody.md:320-327` | RR-C *"converts cold boot, DMA, swap and dumps, and leaves ring 0"* | anchor | At rung 1 any ring-0 code reads the debug registers, so ring 0 sits above the register root. Whatever is whole in registers is whole to ring 0 | Name it as a rung-1 limit, or keep the whole out of registers at rung 1 by Q1's option (b) or (c). `KC61` (`records/author-calls.md:600`) carries the rung |
| R39 | `docs/arcs/key-custody-arc.md:300` (`KC19`) | W1 enroll: *"create the person's stall on this device and set up its custody factors"*, mechanics open | underspecified | Enrollment is where a key is born. A dealer that draws the key and then splits it holds it whole for that moment, and the text names no dealer | The key is born inside the ceremony and split before anything leaves it, or drawn by a distributed key generation so it is never whole. `docs/decisions/decision-split-checker.md:76` already names a threshold DKG |
| R40 | `docs/arcs/key-custody-arc.md:336` (`KC55`); `docs/goals/key-custody.md:363-367` | recovery has no path; a share held elsewhere dies at the first open it missed | underspecified | Recovery is the usual door for a root: an escrow key or a recovery secret held whole | Recovery is a re-sharing ceremony from K of the remaining factors, with no recovery key held whole between ceremonies |
| R41 | `docs/goals/chirality-machine.md:233-236`; `docs/arcs/chirality-machine-arc.md:237` (`CM15`), `:109` (FD-71) | a privilege field, a class of privileged instructions *"refused outside the program's grant"*, and the step at which the register root is established; CHERI hands *"initial capabilities to the firmware"* at boot | authority root | A privilege field is a mode, and a mode is one origin of authority. CHERI's reset capability is the published form of R1 in silicon. The grant at reset has no named holder | Hand the reset capabilities to disjoint holders, or make the first grant a ceremony after which the reset holder keeps nothing. Seat privilege as a capability tag so no mode outranks the grants |
| R42 | `docs/arcs/chirality-machine-arc.md:231` (`CM9`); `records/author-calls.md:601` | the silicon re-checks every rule as a third independent enforcement, or only what the load-time check cannot prove | judgment root | Under the second option a statically proven rule has one enforcement, the load-time checker, which makes it a single judge for that rule | Q3 and `CM9` are one question at two layers, and one ruling can answer both |

Record lag, outside the table: `docs/arcs/key-custody-arc.md:137-140` and
`:291` (`KC10`) still read the master-secret question as waiting on the author,
and `docs/decisions/decision-grade-factors.md:5` still reads `settled` after
the supersede at `records/author-calls.md:603`. The texts this brief attributes
to the key-custody arc's needed-elsewhere item 8 sit at item 15
(`docs/arcs/key-custody-arc.md:441-446`). Item 8 is `native-protocol/N7`.

Counts: secret root 12, authority root 3, judgment root 8, anchor 6,
underspecified 13, 42 in all.

## 3. The ceremony

What the findings need a ceremony to do. Each is a moment at which a whole
exists or a first authority is handed, and each gets the guarded combine's
handling (R20).

| ceremony step | what it does | findings |
|---|---|---|
| enrollment | a key or seed is born inside the ceremony and split before anything leaves it, or drawn by distributed generation | R11, R15, R17, R39 |
| boot reconstruction | K factor answers are combined inside register custody, the working keys of each layer derived under distinct labels, and the whole dropped or held per Q1 | R10, R11, R12, R13, R15, R18, R19, R24, R26, R33, R37, R38 |
| unlock | if Q2 keeps recombination, every open of a top-level bundle runs as a ceremony | R35, R36, R37 |
| re-sharing and rotation | each reseal draws fresh shares, and each revoke by re-key draws fresh and reseals | R7, R36 |
| recovery | K of the remaining factors re-share after a loss, and no recovery key exists whole between ceremonies | R40 |
| the first grant | the port floor is handed to disjoint holders, and the hand-down leaves the handing process holding nothing | R1, R2, R3, R4, R41 |
| succession | a judgment change is initiated, its successor certified, and its spec frozen inside the ceremony | R9, R29, R30 |

## 4. Author questions

Only the forks the ruling leaves open.

- **Q1. After the boot ceremony, may the root stay whole in registers for the
  session?** ⚑ **Ruled 2026-10-02: (b).** (a) Yes: register custody counts as the ceremony's space for as
  long as the session runs. (b) No: the ceremony derives each layer's working
  key, drops the whole, and each working key is a root of its layer alone.
  (c) Never whole: every use operates on shares, at the cost of threshold
  operations on every derive. R11, R12, R24, R38.
- **Q2. Is every unlock a ceremony?** ⚑ **Ruled 2026-10-02: (a), with factors always required, the ceremony's asks configurable through legitimate means, and the canonical configuration the most hardened.** (a) Yes: each open recombines inside the
  guarded combine with the full handling. (b) No: a bundle key is used on its
  shares and never recombined. (c) Recombination happens at a ceremony on a
  named schedule, and opens between ceremonies use a short-lived per-bundle key
  it issues. R35, R36, and `KC38`.
- **Q3. Does no-root reach the judgment root?** ⚑ **Ruled 2026-10-02: none of the listed options. Root logic is replaced by verification built into the structure, under the hood, with the capability and user model on top of the type system deciding what can happen.** (a) No: `kernel-core`,
  `kernel-spec` and the reconciler stay a deliberate small T0 whose trust is
  assumed and named. (b) Yes: a certificate is accepted only when K of N
  independent proof-checkers agree (`docs/decisions/decision-split-checker.md:81-85`).
  (c) Everyday checking stays T0, and the quorum is required only at
  succession and staging. R25, R27 to R32, R42, and `CM9`.
- **Q4. Where does authority originate?** (a) One boot process holds the
  whole port floor and hands it down in a first-grant ceremony, after which it
  holds nothing. (b) Several independent origins: each porttype is minted only
  by its declaring port file, into disjoint holders, so no process ever holds
  the whole floor. (c) Both. R1 to R4, R41.
- **Q5. Who may start a succession?** (a) One linear capability held by the
  instance's person. (b) A K-of-N capability. (c) Any holder, but only inside
  the ceremony. R9, R30.
