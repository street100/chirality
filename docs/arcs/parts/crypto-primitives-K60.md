---
row: crypto-primitives/K60
arc: crypto-primitives
title: the check at unlock. **The problem**: a value stored to refuse a wrong recombination, `commit(key, binding) = c` at B8 (`.planning/KEY-STALL-CONTENTS.md:78`; `key-custody/KC20`, `KC31`, `docs/arcs/key-custody-arc.md:301`, `:312`), lets whoever holds storage test a guess offline. Where a factor is a password, its mask, the challenge `r` and `c` together give a test per guess at the factor's entropy, so the check is an offline guessing oracle and the factor's strength is the cost per guess alone. `key-custody/KC39` put the same check per share as T3's rung (`:320`), and `records/author-calls.md:617` moves share integrity to each share's seal, which is the same oracle at a smaller grain. Candidates: the check under a key the stall holds in registers and the attacker of storage lacks, a tag under `K19` in place of an unkeyed commitment, which assumes register custody (`key-custody/KC62`); the password factor costed by `K34` so each guess pays its memory and time, which assumes the attacker's hardware is priced; no check value at all, a wrong key detected only by the first seal that fails, which assumes a failing open leaks nothing a check would not; and the check placed behind the ceremony's other factors so a password is never tested alone, which assumes at least one factor of full entropy present. It is not `K50`: that commitment is to a public value and binds a publisher, and this one guards a secret. Requirement 6 holds, since the check names no user, and requirement 8 indexes the check by its key and binding. Research owed: `KG1`
kind: decision
origin: new
req: 1, 7, 8
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K60: the check at unlock. **The problem**: a value stored to refuse a wrong recombination, `commit(key, binding) = c` at B8 (`.planning/KEY-STALL-CONTENTS.md:78`; `key-custody/KC20`, `KC31`, `docs/arcs/key-custody-arc.md:301`, `:312`), lets whoever holds storage test a guess offline. Where a factor is a password, its mask, the challenge `r` and `c` together give a test per guess at the factor's entropy, so the check is an offline guessing oracle and the factor's strength is the cost per guess alone. `key-custody/KC39` put the same check per share as T3's rung (`:320`), and `records/author-calls.md:617` moves share integrity to each share's seal, which is the same oracle at a smaller grain. Candidates: the check under a key the stall holds in registers and the attacker of storage lacks, a tag under `K19` in place of an unkeyed commitment, which assumes register custody (`key-custody/KC62`); the password factor costed by `K34` so each guess pays its memory and time, which assumes the attacker's hardware is priced; no check value at all, a wrong key detected only by the first seal that fails, which assumes a failing open leaks nothing a check would not; and the check placed behind the ceremony's other factors so a password is never tested alone, which assumes at least one factor of full entropy present. It is not `K50`: that commitment is to a public value and binds a publisher, and this one guards a secret. Requirement 6 holds, since the check names no user, and requirement 8 indexes the check by its key and binding. Research owed: `KG1`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** no value kept at rest in the stall can test a guess at a factor
  offline. That covers the check `c`, a share's seal, and a lock seal or its key
  commitment. A stored value that is a function of a key is admitted only where
  storage plus a guess at any one guessable factor does not determine that key.
  Each site at rest states which inputs to its key lie outside storage.
- **Serves:** requirement 8 of [[arcs/crypto-primitives-arc]], *"A keyed
  module's output is indexed by the key and the context that produced it"*
  (`docs/arcs/crypto-primitives-arc.md:162`). The provenance of the key is the
  index this row reads. Requirement 7, *"Every primitive carries its position on
  the path"* (`:145`): the check is per-open and off-path. Requirement 1,
  *"Every primitive here is a translation before it is a module"* (`:98`): the
  published remedies are read through FD-107's pins, and no new primitive enters.
- **Goal:** [[goals/own-web]], condition 4, "The primitives". The consumer is
  [[goals/key-custody]] condition 4, through `key-custody/KC20` and `KC31`
  (`docs/arcs/key-custody-arc.md:301`, `:312`).

## 2. What the tree holds

Measured 2026-10-04 against the tree at the scaffold commit `5a93a13`.

- **Bank:** none names an offline oracle, a password verifier or key
  provenance. `docs/banks/INDEX.md` lists twelve, and K55's design reached the
  same result for the adjacent concept (`docs/arcs/parts/crypto-primitives-K55.md:41`).
  The nearest shard is [[banks/evidence-and-split]] Shard 4, the tier ladder
  (`docs/banks/evidence-and-split.md:158-161`). There T2 is plain Shamir and T3
  is a verifiable split, which is K61's axis and not this row's. No bank is
  built here: the concept is one law over shards that live in the rows below,
  and it has no refraction of its own to bank.

| what exists | where | rung | reached by |
|---|---|---|---|
| the check: `commit(key, binding) = c`, which refuses a wrong recombination | `.planning/KEY-STALL-CONTENTS.md:78` (B8) | DESIGNED, a draft | `key-custody/KC20`, `KC31` (`docs/arcs/key-custody-arc.md:301`, `:312`), both `open` |
| storage keeps `r` and `mask_i = share_i ⊕ o_i`, and *"a mask alone is uniformly random"* | `.planning/KEY-STALL-CONTENTS.md:76-77` (B6, B7) | DESIGNED | `KC31` |
| the opened bundle is constructed only on a commitment match | `.planning/KEY-STALL-CONTENTS.md:80` (B10); `key-custody/KC17` (`docs/arcs/key-custody-arc.md:298`) | DESIGNED | nothing built. `lib/capability/secret.chiral:21` is the `Secret` porttype that KC17 names |
| each share sealed in its own compartment, with navigation under a register-held key | `records/author-calls.md:617`, ruled; `key-custody/KC81` (`docs/arcs/key-custody-arc.md:528`) | ruled, unbuilt | `KC31`, `KC39` (`:320`) |
| the register root holds *"the first key of one unlock"*, loaded *"from factor answers"* | `key-custody/KC62` (`docs/arcs/key-custody-arc.md:343`) | open | its rung is `records/author-calls.md:600`, `unreviewed`. Rung 1 has no register custody (`docs/definitions/trust-boundary.md:127-129`) |
| every unlock is a ceremony, factors are always required, and the canonical profile is the most hardened | `records/author-calls.md:605`, ruled | ruled | `KC20`, `KC31`, `KC32`, `KC42` |
| a held capability is a ceremony factor | `records/author-calls.md:611`, ruled; `key-custody/KC83` (`docs/arcs/key-custody-arc.md:552`) | ruled, open row | the factor set |
| the person's factors: a memory password, a second password, a hardware token, a 2FA code | `key-custody/KC32` (`docs/arcs/key-custody-arc.md:313`) | open, **waits on the author** | `KC83` |
| the memory-hard derivation for a password factor, with `r` as its salt | `crypto-primitives/K34` (`docs/arcs/crypto-primitives-arc.md:235`) | open, no construction adopted | `KC31`, `KC42` |
| the key source classes `s-drawn`, `s-prf` and `s-pwd`, where `s-pwd` carries *"the password's entropy ... which `K60` prices"* | `docs/arcs/parts/crypto-primitives-K55.md:243-249` | designed, `blocked` on its carrier (`:275`) | the one-time key's generators, `otk-pwd` (`:237`) |
| a secret draw returns only into custody's carrier | E215 (`docs/elements/catalog.md:664`; `docs/elements/ledger.md:486`) | design | the full-entropy source |
| each derivation edge is one SHAKE256 call over label, parent key and context, so a child is as guessable as its parent | E216 (`docs/elements/catalog.md:665`; `docs/elements/ledger.md:487`) | design | the provenance edge |
| the key-and-context index | E214 (`docs/elements/ledger.md:485`). The checker accepts a data-term index, and lowering at a concrete index is GAP-29 (`docs/arcs/crypto-primitives-arc.md:100`) | design | this row's carrier, if it is typed |
| the lock seal must commit to its key; neither built AEAD nor Keyak does | `.planning/KEY-STALL-LOCK.md:15` (L6); FD-101 (`records/findings.md:3737`); `records/author-calls.md:701`, `unreviewed` | open | `key-custody/KC14` (`docs/arcs/key-custody-arc.md:295`), `crypto-primitives/K19` (`docs/arcs/crypto-primitives-arc.md:220`) |
| K61 handed this row the check on the rebuilt secret, TSSDRAFT §4 and SLIP-0039's digest | `docs/arcs/parts/crypto-primitives-K61.md:239-246` | designed, `blocked` | this row |
| SLIP-0039's digest concedes the oracle: T − 1 shares cut the secret to m − 32 bits | `.planning/sources/SLIP39.txt:376-378` | pinned | K61's design |
| code under `lib/crypto/` | `chacha.chiral`, `keccak-p.chiral`, `poly1305.chiral`. None holds a commitment, a check or a verifier | built for N1 and E205 | nothing here |

**Prior art.** FD-107 (`records/findings.md:3853-3868`) is `KG1`'s answer, and
it pins eight sources. Its section 4 is the synthesis this row designs from. A
commitment is no oracle when (a) the committed value carries a full key's
entropy given storage, as 1Password's Secret Key does (OPWHITE:140, :336);
(b) the check is keyed with material storage does not hold, as in
SP80063B4:957, RFC9807:2392, PYTHIA15:77-79 and PHE18:116-119, or that
material is split so t holders must be taken (RFC9807:2399); or (c) the
commitment is hiding, as Pedersen's is (PEDERSEN91:170). *"A cost factor alone
(SP80063B4:953) only slows the oracle."* Two facts in FD-107 bear on what the
check is:

- **A seal is a check.** *"Salted password-based encryption is still exposed to
  brute-force attacks by an attacker who obtained the salts"*
  (PHE18:414, FD-107 §2). A sealed value under a guessable key is a test of
  that key with no separate check value present.
- **A keyed check falls back when its key leaks.** *"service suffices to
  re-enable offline brute-force attacks"* (PYTHIA15:930).

**Unpinned, and named:**

- a hardware element that rate-limits guesses inside the device, from memory;
- FIDO2's `hmac-secret` as a token factor (`.planning/KEY-STALL-CONTENTS.md:82`
  marks it unpinned);
- a post-quantum threshold OPRF. RFC 9807's OPRF is over a prime-order group,
  so Shor reaches it (`.planning/CRYPTO-MODEL.md:45`, as K61 cites it);
- Bitwarden and KeePass verifiers (FD-107 §5).

## 3. The delta

§2 holds the answer to the research and no rule that applies it. Three
measured results reshape the row:

1. **The oracle belongs to the key, not to `c`.** Every value at rest that is a
   function of the bundle key decides a guess: `c`, the lock seal's tag, the
   seal's key commitment if `:701` adds one, and each compartment's seal under a
   key derived from it by E216. PHE18:414 pins the seal case. So removing `c`
   removes no oracle. The defect is a key determined by storage plus a guess,
   and the remedy is a property of the factor set, not of the check's form.
2. **The register-keyed check is circular as drafted.** KC62 loads the register
   root's first key *"from factor answers"* (`docs/arcs/key-custody-arc.md:343`).
   A check keyed by it is therefore keyed by the same guessable inputs, and is
   FD-107 shape (b) only where some input to that key is not in storage. At
   rung 1 there is no register custody (`docs/definitions/trust-boundary.md:127-129`).
3. **`:617`'s per-share seal is a finer oracle where a share's compartment key
   follows from its own factor.** The mask alone tests nothing: any value is a
   possible share, by Shamir's k − 1 secrecy (FD-106, as K61 reads it). A seal
   on one password-answered share under a key derived from that answer tests
   the password **alone**, whatever the other factors are. The same holds for a
   per-share check digest.

**The key commitment `:701` asks about.** It is keyed by the full key, so it is
no oracle beyond what the seal's own tag already is, provided the key does not
derive from a password alone. Where a key does derive from a password alone, the
tag is already the oracle. Committing adds the partitioning multiplier on top
(FD-101; `records/findings.md:2808`), which reaches only a guessable key. `:701`
stays open and unanswered here.

**What is missing.** A law, absent from every row: a provenance grade on keys
with two points, *guessable* below *full*. A `K34` or `s-pwd` source is
guessable. An E215 secret draw, or a factor answer from a secret held outside
storage, is full. An E216 edge keeps its parent's grade, and Shamir recombination
of shares takes the join over the answers that unmask them. Every at-rest site
requires *full*. The law also needs a site table that names each value kept at
rest and the grade its key reaches, and a gate that refuses a site below *full*.
`K34` remains as a second line and is no remedy.

**Verdict:** a real delta. It is one law with its site table and gate, and the
factor-set question it raises is the author's.

## 4. The shapes

The tree does not settle the shape. FD-107 offers three remedies, plus the
cost-only and no-check candidates the cell names, and the tree's rulings
constrain them differently.

### Shape A: the check keyed under a register-held key (FD-107 (b), the cell's first candidate)
- **Form:** `c` becomes a tag under `K19`'s duplex, keyed by KC62's register
  key, and the at-rest seals are keyed under it as well.
- **Costs:** it needs register custody, which rung 1 lacks
  (`docs/definitions/trust-boundary.md:127-129`), and `:600` is unreviewed. As
  KC62 is drafted, the register key comes from the factor answers, so the shape
  only holds if that key has an input outside storage, and then it is Shape D.
  It is undone wherever the key leaks (PYTHIA15:930).
- **Forbids:** nothing by itself. The lock seal and the compartment seals stay
  oracles unless they are also keyed under it.

### Shape B: cost per guess (`K34`, FD-107 shape (i))
- **Form:** every password factor answer goes through the memory-hard derivation
  with `r` as its salt.
- **Costs:** a full derivation per bundle per open, which KEY-STALL-CONTENTS
  already prices (`:82`). There is no construction yet (`K34` open), and Argon2
  or scrypt would import a second machine against `records/author-calls.md:639`.
- **Forbids:** nothing. *"only slows the oracle"* (FD-107 §4;
  SP80063B4:3255). It is kept as a second line under D.

### Shape C: no check value; a wrong key is found when the first seal fails (the cell's third)
- **Form:** drop `c`, and let the first compartment seal's tag refuse a wrong
  recombination.
- **Costs:** B10's *"only on a commitment match"* has no match left to read, so
  the guard moves to a seal's tag, and a failed open names nothing about which
  recombination failed.
- **Forbids:** nothing. The seal's tag is the same test (PHE18:414, §3 item 1),
  and a non-committing seal adds the partitioning multiplier (FD-101).
  **Rejected.**

### Shape D: the provenance law, a full-entropy input outside storage behind every at-rest key (FD-107 (a), the cell's fourth)
- **Form:** keys carry a two-point grade, *guessable* below *full*. A sealed or
  committed value at rest is admitted only over a *full* key. Recombination is
  *full* only if some unmasking answer comes from a secret not in storage: a
  token's keyed function, a printed high-entropy secret like 1Password's
  (OPWHITE:140, :213), or a held capability's key (`:611`). A password share's
  compartment key is derived beneath a *full* parent, never from its own answer
  alone. Once the bundle key is *full*, `c` may stay an unkeyed SHAKE256
  commitment at 24 rounds (`records/author-calls.md:639`). It can also become
  `:701`'s key commitment, one check where there were two. The grade rides
  `K55`'s source index (`s-drawn`/`s-prf` full, `s-pwd` guessable) and
  E216's edges.
- **Costs:**
  - every profile holds one factor of full entropy absent from storage, so a
    person who loses it needs a recovery path, as the Emergency Kit is in
    OPWHITE §3.3;
  - one grade on the index, whose carrier waits on `K55`'s carrier call
    (`docs/arcs/parts/crypto-primitives-K55.md:275`) and on GAP-29's lowering;
  - a site table and its gate.
  - Whole-device theft: if the full-entropy secret sits on the stolen device in
    usable form, the password becomes the only unknown again. What counts as
    outside storage is therefore a threat statement (Q2).
- **Forbids:** a profile whose factors present at unlock are all guessable given
  storage, and a per-share seal keyed by its own password answer. The first is
  wanted only if the author rules it out (Q1). The second is wanted.

### Shape E: the check keyed by material split across t of the owner's devices (FD-107 (b) with a threshold; RFC9807:2399)
- **Form:** unlock asks t other devices to evaluate a keyed function over the
  password's derivation, so a stolen device plus its storage forces online
  guessing against the others.
- **Costs:** t devices online at every unlock. A post-quantum OPRF has no pin
  (§2), and an unblinded symmetric evaluation shows each helper the password's
  hash, which turns every helper into an offline attacker (FD-107 §2, OPAQUE's
  concession at RFC9807:2396-2397). It also brings in a protocol and a
  multi-device ceremony that no row holds.
- **Forbids:** offline guessing after a single-device theft, the one case D
  leaves to Q2. Held as research, not built here.

## 5. The call

- **Chosen:** Shape D, with Shape B kept as a second line on every guessable
  factor, because it is the only shape that removes the oracle at all three at-rest
  sites (`c`, the per-share seal, the lock seal). A and C leave the seals as
  oracles (§3 items 1 and 2), and B only slows. It is FD-107 shape (a), the
  remedy 1Password ships. **What D refuses is the author's (Q1, Q2)**, so the
  call is recorded and the row is `blocked`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | May a profile unlock with no factor of full entropy outside storage, so that every value at rest is an offline test of its password, priced only by `K34`'s cost per guess? | **NEEDS-AUTHOR** | `:605` makes the ceremony configurable through legitimate means, with the canonical profile the most hardened. It does not say whether a profile below this floor is a legitimate configuration or a refused one. **Recommended:** refused in the canonical profile, and admitted elsewhere only as a named limit whose type states the guessable grade and whose cost is `K34`'s declared parameters. Never silent. |
| 2 | Under whole-device theft, which factors count as outside storage: only a separate thing (a token, another device, a printed secret, a capability held elsewhere), or also a secret element inside the same device? | **NEEDS-AUTHOR** | It sets what D's grade calls *full*. An element inside the device counts only if it rate-limits guesses in hardware, which is unpinned (§2), and KC32, the person's factors, already waits on the author (`docs/arcs/key-custody-arc.md:313`). **Recommended:** only a separate thing counts, until a pin shows a same-device element's limit. |
| 3 | Is the unkeyed `c` of B8 an oracle once the bundle key is *full*? | RESOLVED | No. FD-107 §4 (a): the committed value carries a full key's entropy given storage. |
| 4 | Is a key commitment on the lock seal (`:701`) itself an oracle? | RESOLVED | Only where the seal's key is guessable, and then the tag already is one (PHE18:414). It is keyed by the full key, so under D it adds none. Which transform to use stays `records/author-calls.md:701`'s, unanswered and not raised again. |
| 5 | Does `:617`'s per-share seal survive the law? | RESOLVED | Yes, if each share's compartment key derives beneath a *full* parent (E216 edges keep grade), never from that share's own factor answer alone. This follows from D and FD-107; `:617`'s ruling is unchanged, and its session reading stays for the author to veto. |
| 6 | Is `c` kept separate from the lock seal's commitment, or merged into it? | DEFERRED(`key-custody/KC31`, `records/author-calls.md:701`) | Under D both forms are safe. Merging waits on which transform `:701` takes. |
| 7 | The grade's carrier: a typed index, or a census over the site table? | DEFERRED(`crypto-primitives/K55`) | It rides `K55`'s `Src`, whose carrier is K55's NEEDS-AUTHOR (`docs/arcs/parts/crypto-primitives-K55.md:275`). The site table and gate stand under either answer. |
| 8 | A threshold check across the owner's devices (Shape E) | research owed | A post-quantum or symmetric threshold evaluation has no pin. The question is not opened as a `KG` row here, since the arc file is outside this run's write surface (see the final report). |
| 9 | Register custody at rung 1 for Shape A | DEFERRED(`records/author-calls.md:600`, `key-custody/KC62`) | Not answered here. D does not need it. |

NEEDS-AUTHOR 1 and 2 set `status: blocked` and are owed rows in
[[records/author-calls]], to be written by the session that carries this row.
This run writes only this artifact.

## 6. The mint packet

Held: the row is `blocked` on Q1 and Q2. The packet below is executable once
they are ruled.

- **Elements:** one. The grade, the site table and the gate constrain each
  other: the gate reads the table, and the table states a grade per site. It is
  a law, not a primitive. The construction of `c` is `KC31`'s, and the seal is
  `K19`'s.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md`, its header), so the mint takes the next
  free number tree-wide, which is E221 at this run (`docs/elements/catalog.md:669`
  holds E220, the last).
- **Catalog row:**
  `| E<NN> | **The at-rest check law: no value kept at rest decides a guess at a factor offline.** A key carries a provenance grade, guessable below full; a K34 or s-pwd source is guessable, an E215 secret draw or an answer from a secret outside storage is full, an E216 edge keeps its parent's grade, and a recombination takes the join over the answers that unmask it. A check, seal or key commitment kept at rest is admitted only over a full key, and a gate over the site table refuses one below it. | law | NIST SP 800-63B-4, RFC 9807, Pythia, PHE, 1Password 2SKD, \`records/findings.md\` FD-107 | OURS | FD-107 §4: an unkeyed stored check over anything a guess determines is an offline oracle, closed only by full entropy, outside keying or hiding; a seal is such a check (PHE18:414), so the law is on the key and not on the check | SH |`
- **Ledger row:**
  `| E<NN> | atrest-law | design | the provenance grade on keys, the site table (c at B8, per-share seals, the lock seal and its commitment), and the gate refusing a site below full | E214, E215, E216, K55 | SH |`
- **Size:** `unmeasured`. The estimate is one `lib/crypto/` module, about 80
  to 150 lines for the grade and the site table, plus one gate fixture of
  similar size. The basis is the rule count: two grade points, four edge rules,
  and four sites. No probe was run. The carrier follows `K55`'s answer.
- **Related:** `crypto-primitives/K34`, `K55`, `K19`, `K61`, `K35` (E216),
  `K36` (E214), `K18` (E215); `key-custody/KC20`, `KC31`, `KC32`, `KC39`,
  `KC62`, `KC81`, `KC83`; `records/author-calls.md:600`, `:605`, `:611`,
  `:617`, `:701`; FD-101, FD-107.

Every `E#` named here is already minted. The owed threshold research (Q8) has no
row; the session that carries this row opens it.
