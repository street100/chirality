---
node: decision-poly1305-key-generator
layer: decision
related: [crypto-primitives-arc, crypto-primitives-K55, crypto-primitives-K58, author-calls]
status: draft
updated: 2026-10-14
---

# Decision: no duplex squeeze keys a Poly1305 tag

Dissolves `records/author-calls.md:697` by the reconcile stage
(`.planning/protocol/reconcile.md`), on 2026-10-14. It reads `draft` until the
adversarial check runs on it, and the author keeps a veto in the next batch.

## The fork

Whether `crypto-primitives/K55`'s generator set holds a duplex squeeze among the
generators of a Poly1305 one-time key. The row's options:

- (a) ChaCha20's block and the drawn key only;
- (b) a duplex squeeze also allowed.

The call's subject is the squeeze. Option (a) as written also names the drawn key
and leaves out `K55`'s derivation generator (`docs/arcs/parts/crypto-primitives-K55.md:236`),
which rests on SHAKE256 (`docs/elements/catalog.md:665`). Which of those reach
the MAC is a separate question, left open below. This note decides the squeeze
alone.

## The decision

No generator turns a duplex squeeze into a Poly1305 key. `otk-squeeze` is absent
from `K55`'s generator set (`docs/arcs/parts/crypto-primitives-K55.md:238`), and
`s-prf` loses its squeeze member (`:244`). The one Poly1305 key the tree makes
is ChaCha20's counter-0 block inside `K58`.

## The ground it stands on

`records/author-calls.md:696`, narrowed the same day, derives the canonical site
table: the duplex (`E244`) at every site but one, and the pair (`K58`) at a
parcel's payload sealed end to end. Its two survivors are (a) the table fixed in
every profile and (d) another profile moving a 16-byte class *"from one tag
family to the other"*. Both survivors have two families. Poly1305 sits in one of
them, inside RFC 8439's AEAD, and nowhere bare.

## Eliminations

(b) falls on each of four grounds, any one of which suffices.

1. **No site consumes it, under either survivor of `:696`.** Under (a) Poly1305
   appears only inside `K58`. Under (d) a move swaps a class between the pair and
   the duplex. A squeeze-keyed Poly1305 is neither family: it is a third tag
   construction, and no row of either table names it.
2. **The one site fixes its generator by the standard.** `K58` is RFC 8439
   §2.8, and its one-time key is ChaCha20's counter-0 block
   (`docs/arcs/crypto-primitives-arc.md:1223`), the method of RFC8439:975-978.
   Requirement 1 holds the composition to the RFC through
   `docs/translations/aead-chacha20-poly1305.md`. A squeeze at that site makes a
   construction no RFC vector covers.
3. **`:639`, ruled.** One permutation and one keyed mode, and *"The 12-round
   duplex carries sealing, tags, keystream and key wraps"*. A duplex keying a
   second MAC is a second tag construction over the one keyed mode, which the
   ruling's *"small"* counts against. `:80` keeps the pair in use and says the
   one machine of `:639` stays what the roster builds.
4. **P5's catch at `PRINCIPLES.md:172`.** Agreement buys integrity only from independent writers,
   *"the writers must be independent"*, and
   `PRINCIPLES.md:180-181` layers splits *"so breaking one gets nothing"*. At the
   end-to-end site the parcel carries two checks, the duplex's per hop and the
   pair's. With a squeeze key both checks are written from Keccak-p[1600, 12]: a
   break of the 12-round duplex forges the hop check and yields the end-to-end
   key with it. That removes the reason `:696` gives the pair its site.

## The principles and the goals, option by option

| test | (a) no squeeze | (b) squeeze allowed |
|---|---|---|
| P1, `PRINCIPLES.md:23-32` | expressible; the design holds under both (`K55.md:276`) | expressible |
| P2, `PRINCIPLES.md:51-64` | no cost difference in the type | no cost difference in the type |
| P3, `PRINCIPLES.md:76-83` | no port moves | no port moves |
| P4, `PRINCIPLES.md:123-132` | the squeeze leaves `s-prf`; the derivation still shares it, left open below | a squeeze key and a ChaCha20 key share `s-prf` (`K55.md:244`), so the wrong key at the pair's site type-checks |
| P5, `PRINCIPLES.md:172`, `:180-181` | two writers at the end-to-end site | one writer for both checks; out |
| own-web condition 4, `docs/goals/own-web.md:46-47` | holds | adds nothing; see below |
| password-manager condition 2, `docs/goals/password-manager.md:71-73` | the vault seal is `K19` or `K26`, the duplex; untouched | untouched |
| key-custody, `docs/goals/key-custody.md:154-157` | the lock seal is `K19`, one tag; untouched | untouched |

**A target with no ChaCha20.** Own-web condition 4 derives the configuration
from the target, and arc requirement 9 lets a profile lower a named minimum
(`docs/arcs/crypto-primitives-arc.md:1168-1176`). A target without ChaCha20
moves the end-to-end class to the duplex under `:696` (d), and the duplex seals
and tags that payload in one pass (`E244`, Lake Keyak). A squeeze-keyed Poly1305
there adds a machine and a pass on the same assumption. Under `:696` (a) no class
moves at all. A generator is no minimum in requirement 9's sense: a squeeze key
and a ChaCha20 key are both uniform up to a PRF advantage (FD-102 §2 to §4,
`records/findings.md:3760`), so neither is the lower grade. The condition's
*"post-quantum"* does not separate them, since no pin gives a quantum bound for
either (FD-102 §6).

## The inspiration test

RFC 8439 admits any unpredictable generator: RFC8439:977-978 *"it is acceptable
to generate the one-time Poly1305 key pseudorandomly"*, and RFC8439:766-767
quotes Bernstein, *"There is nothing special about AES here"*. That convention
bakes in a stack with one cipher, whose MAC takes its key from whatever cipher is
present. It says nothing about a second, independent assumption. Chirality keeps
Poly1305 for that second assumption alone (`:696`; the coverage direction at
`docs/arcs/crypto-primitives-arc.md:1213-1214`, *"they solve different
issues"*), so the RFC's permission does not transfer to the one site where the
tree uses it.

## What this does not decide

- **Whether the drawn key and the derivation reach the MAC.** `K55`'s rule 3 lets
  the MAC take `s-drawn` or `s-prf` (`K55.md:245`), and `s-prf` holds the
  derivation, a SHAKE256 call. No site in `:696`'s table carries a bare
  Poly1305 tag, and the one caller takes `otk-chacha0`. Whether the MAC's
  accepted set narrows to that one generator is `K55`'s revisit to answer, owed
  already by `:704`. `otk-draw` stays in the set for pads, KC31's masks and
  `K59`'s coefficients.
- **How far the pair's independence reaches.** The parcel's key comes from a KDF
  over a link secret, *"riding whichever hash is chosen"*
  (`.planning/REACH-MODEL.md:520`), which is E216's SHAKE256. So the end-to-end
  seal stands against a break of the 12-round duplex and falls with a break of
  Keccak-f[1600] at 24 rounds as a PRF. That qualifier belongs to `:696` and
  `K58`; it does not separate (a) from (b), since both inherit it.
- **The table itself.** This note rests on `:696`'s derivation, which reads
  `unreviewed`. A ruling there that admits a third tag family reopens this note.

## Gates and residues

- `K55`: Q2 at `docs/arcs/parts/crypto-primitives-K55.md:276` resolves; the
  bullet at `:138-139`, the entry at `:238` and the squeeze in `s-prf` at `:244`
  drop at its revisit.
- `K57`: ChaCha20's counter-0 block stays the only PRF generator of a Poly1305
  key, so PRB-115's wrap to block 0 (`docs/arcs/crypto-primitives-arc.md:1222`)
  stays load-bearing for `K58`.
- `K58`: its site takes `otk-chacha0` and `otk-chacha0-open`, consistent with
  `:714`, which moves `aead-seal` and `aead-open` onto `K55`'s record.
- `E244`: owes no export from a squeeze into `K55`'s record.
