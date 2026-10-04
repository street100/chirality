---
node: decision-pin-digest
layer: decision
related: [records/author-calls, arcs/crypto-primitives-arc, arcs/parts/crypto-primitives-K24, arcs/parts/enforcement-N10, definitions/testing-floors, definitions/status-ledger, decisions/decision-primitive-with-consumer, records/findings, working-discipline, index]
status: draft
updated: 2026-10-04
---

# Decision: a native judge checks a pin with a SHA-256 written in chirality, a test instrument in `lib/evidence/`, inside `crypto-primitives/K24`

Derived 2026-10-04 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`.
It is `draft` until the check run that follows every dissolution has tried to
revive an eliminated option. The author keeps a veto ([[records/author-calls]],
the row *"How a native test judge confirms a pinned publication is the one that
was pinned, while chirality has no hash"*).

## 0. The fork

A crypto gate reads its known answers from a tracked pin under
`.planning/sources/`. Before it trusts a pin, `tools/test/keccak-p.sh:122-131`
compares the pin's `sha256sum` against the `sha256:` line of its `.meta`. A
native judge must make the same check, because `records/author-calls.md:546`
makes every gate chirality and `:547` ports every comparator. `lib/` holds no
hash. The question is what a native judge computes, and against what, to know a
pin's bytes are the bytes that were pinned. The second question is which roster
row builds it.

**The answer.** Option (a). A SHA-256 written in chirality as a raw `.chiral`
module under `lib/evidence/`, imported by no `lib/crypto/` module and by no
shipped program, checked against the vectors [[records/findings]] FD-105 pins.
The reader's `pin-open` hashes the pin and compares the result with the `.meta`
line that `tools/xlat/xlat.sh:97` wrote when the pin was taken. It is built
inside `crypto-primitives/K24`, the pin reader, as one element with origin
`pair`.

## 1. The options

| # | option | shape |
|---|---|---|
| a | SHA-256 in chirality, a test instrument in `lib/evidence/`, checking each `.meta`'s existing digest | proper |
| b | the tree's own SHAKE256 (`E206`) once built, each `.meta` gaining a SHAKE256 line | proper |
| c | both: (a) for the pins, (b) for the tree | proper |
| d1 | the whole pin compared byte for byte against a second tracked copy | proper |
| d2 | each judge carries the lines it cites as its own digest | proper |
| e1 | SHA-256 placed in `lib/crypto/` as a stack primitive | proper |
| e2 | a CRC-32 in chirality, each `.meta` gaining a CRC line | proper and smaller |
| e3 | the judge spawns `git` and reads the pin's object id or `git diff --quiet` | proper |
| N | judges read pins unchecked | not at all |
| W | the judge runs `sha256sum` as a child and reads a `pv-external` observation | improper split |

e1, e2, e3 and N are the options no document wrote down.

## 2. Refused at step 1

**W.** The shell digest stays and a native hash replaces it later. That is the
interim `.planning/E208-UNBLOCK-ROADMAP.md:128` refuses under `:546`, and
§Proper or not at all refuses it before any test.

## 3. Eliminated

| option | removed by |
|---|---|
| N | the gate being ported checks the digest today (`tools/test/keccak-p.sh:122-131`), and `:547` ports the comparator with its gate. A port that drops the check loses a verdict the shell gate gives. Under `docs/definitions/testing-floors.md:361-364` clause 3, a `pv-fixed` anchor carries its real digest |
| b | `records/author-calls.md:545`: a judge's import closure holds no module defining what it judges. Under (b) `pin-open` imports `E206`'s sponge, which imports `E205`'s permutation, so neither element's judge may import the reader. Those two are its heaviest readers (§7). `K24`'s reader is designed to import no crypto module so that every crypto judge may import it (`docs/arcs/parts/crypto-primitives-K24.md:138-141`), and (b) breaks that rule. Timing also removes (b): `E205` is building now (step 1 of 5, `docs/arcs/crypto-primitives-arc.md:203`), and its gate's port (`enforcement/N39`) would wait for `E206`, its own downstream consumer, with the pin unchecked in between. That gap is the stand-in §Proper or not at all refuses |
| c | the (b) half fails as (b) fails for the reader. Elsewhere it adds a second digest line to each of 1450 `.meta` files (§7), written by the same tool at the same moment as the first. P5's T1 row says agreement buys integrity only when *"the writers must be independent, not just the copies"* (`PRINCIPLES.md:172`). A second digest from the same writer adds no independence. Two lines meaning one fact, with the gate deciding which it reads, also fail the regularity test (`docs/definitions/design-principles.md:22-24`) |
| d1 | `docs/definitions/testing-floors.md:368-370` clause 5, *"small enough to review"*. A second `KATSHAKE256` copy is 2,685,438 B, and all 1450 pins together are 158,023,164 B (§7). Under P5 (`PRINCIPLES.md:172`) the copy is also the original's kind. A text edit across `.planning/sources/` changes both copies identically, and the gate passes on an edit it was meant to catch. A digest cannot be matched by a text edit |
| d2 | a transcription, which is `K24`'s Shape C. That design rejected it for *"re-creat[ing] the transcription the row exists to end"* (`docs/arcs/parts/crypto-primitives-K24.md:155-164`). The arc row asks that *"a gate cites a number from one place"* (`docs/arcs/crypto-primitives-arc.md:225`). It also leaves every uncited line of the pin unchecked |
| e1 | `records/author-calls.md:639` rules the stack small at one permutation and one keyed mode. A SHA-256 in `lib/crypto/` would be a second hash construction in the stack. In `lib/evidence/` it reaches no shipped program, so `:639` does not reach it |
| e2 | a CRC is linear, so an edit plus four chosen bytes keeps it. It suffices for the tree's claim today, enforcement against error only (`docs/definitions/status-ledger.md:180-182`). An adversary claim, which `:545` says comes from distinct cores, would replace it with a collision-resistant digest. §Proper or not at all admits as proper and smaller only a piece nothing has to replace later, and a CRC fails that. It also adds a second digest line beside the 1450 `sha256` lines, the defect (c) has. SHA-256 stays when that claim arrives: the digest is kept and only where it is stored gains a signature (FD-105 item 5, `SP800107:172`) |
| e3 | `records/author-calls.md:547`: every comparator ports. An outside computation is admitted only as a constant derived once, behind its label, by a data tool. Under e3 a digest is computed outside the language on every run, which is the comparator `:547` ports. `git` also answers a different question: whether the file matches the index. The `.meta` records what was pinned |

## 4. The survivor against the principles

| principle | predicate | (a) |
|---|---|---|
| P1 (`PRINCIPLES.md:26`) | anything that happens outside the framework is *"ungoverned, a hole"* | the pin check moves from `sha256sum` into chirality, so no gate's check sits outside it |
| P2 (`:51-64`) | the cost is in the type | hashing a pin is interior compute that `pin-open`'s type carries like any read. The 2.7 MB cost is unmeasured (§8) |
| P3 (`:85`) | the port-check is the type-check | the read crosses `lib/ports/file.port:14-15`. The hash is interior computation over the bytes read |
| P4 (`:123-130`) | the safe shape is the cheap default | `pin-open` authenticates on every read, so the only read path is the checked one. Under (b) the two heaviest judges would need a second, unchecked read path |
| P5 (`:149-181`) | where proof runs out, independent copies agree, and that is detection only (`:159`) | the trusted copy is the tracked `.meta` line written by GNU `sha256sum` (`tools/xlat/xlat.sh:97`). The checker is chirality's own SHA-256. Writer and checker are independent implementations, so a defect in either shows as disagreement, which T1 asks for (`:172`). The check detects an edit and prevents none, which the principle's verb honesty names |

## 5. Constraints read at their words

- **`records/author-calls.md:545`.** `lib/evidence/` sits outside the
  compiler's closure, and the hash imports no crypto module. Every crypto judge
  may import the reader, `E205`'s and `E206`'s included. The one judge that may
  not use `pin-open` is the SHA-256's own (§8).
- **`:546`.** No step of (a) runs in shell. `tools/xlat/xlat.sh` keeps writing
  the `.meta` line, as the data tool `:547` admits.
- **`:547`.** The `.meta` digest has the shape `:547` names: a constant derived
  once outside the compiler, by a data tool, labeled with its origin. When a
  chirality pinning tool replaces `xlat.sh`, the producer is swapped and no
  gate changes.
- **`:698`.** The hash is a raw `.chiral` module. Its one crossing, the read, is
  imported from `lib/ports/file.port`.
- **`:639`.** Read at its words, it rules the stack's constructions. A test
  instrument in `lib/evidence/` sits outside them (§3, e1).
- **`docs/definitions/testing-floors.md:361-370`.** Clause 5 holds, since a
  32-byte digest is reviewable. Clause 3 asks for the digest *"carried in
  chirality source"*. Whether the reader takes it from the `.meta` at run time
  or each judge carries it is left open (§8).
- **[[decisions/decision-primitive-with-consumer]] `:89-91`.** A pair mints as
  one element where its halves are unbuildable apart. The reader's `pin-open`
  returns nothing until the pin is authenticated
  (`docs/arcs/parts/crypto-primitives-K24.md:234-235`). The hash's own gate
  reads its three KAT pins through the reader's shared `Len/Msg` parser, which
  `K24` Q2 resolved as one shared reader (`:186`). Each half needs the other,
  so it is one element, as `K24` §6 already proposes. Both halves sit in the
  crypto-primitives arc, so the open question at `:126-128` does not arise.
- **The E208 roadmap.** Its gap table already puts the digest *"`lib/evidence/`
  under `crypto-primitives/K24`"* (`.planning/E208-UNBLOCK-ROADMAP.md:123`).
  Its later call *"whether a judge may compare a digest through `lib/crypto/`"*
  (`:216`) does not arise under (a).

## 6. Sources

[[records/findings]] FD-105 and its pins under `.planning/sources/`.

| source | its answer | what it bakes in | transfers |
|---|---|---|---|
| FIPS 180-4 | a digest is used *"to detect whether messages have been changed since the digests"* were generated (`FIPS180:31`) | a trusted copy of the digest | yes. The tracked `.meta` line is that copy, and the property is the one the gate needs |
| NIST SP 800-107 | authentication sits in the signature: *"digital signature provides origin authentication, data integrity"* (`SP800107:172`) | an adversary who can rewrite the digest's store | not today. The tree claims its gates against error only (`docs/definitions/status-ledger.md:180-182`). When an adversary claim comes, the digest's store gains the signature and the hash stays |
| GNU `cksum` and `sha256sum` | compare the output for a received file against the originals given in the distribution (`GNUCKSUM:13-14`, `SHA256SUM:12`) | an outside tool runs the comparison | the algorithm transfers. The tool does not: `:546` keeps the judgment native |
| CAVP byte-oriented SHA-256 files and NIST's two worked examples | a from-scratch SHA-256 is checked against 229 known answers (`KATSHA256S`, `KATSHA256L`, `KATSHA256MC`) and two round-by-round traces (`SHA256EX`) | byte-oriented messages | yes. Every pin is whole bytes, and FD-105 found all 229 match Python's `hashlib` |

Every source that compares a file with a recorded digest keeps the digest the
file was published under and computes the same function to check it. Here the
1450 recorded digests are SHA-256. One `web_search` this run (test-vector file
checksums, Go's Wycheproof loader) returned only unpinned pages, and nothing
here quotes or leans on them. How Wycheproof, CAVP and XKCP authenticate their
own vector files stays `K24`'s owed research
(`docs/arcs/parts/crypto-primitives-K24.md:194`). This fork does not wait on
it, because every option either computes a digest or compares bytes, and the
digests already recorded fix which function.

## 7. Measured

All on 2026-10-04 at `3d64f26`.

| what | command | result |
|---|---|---|
| the largest crypto pin | `ls -l .planning/sources/KATSHAKE256*` | `.txt` 2,685,438 B, `.meta` 280 B |
| other pins crypto gates read | `ls -l` | `KECCAKIV1600` 110,491 B; `RFC8439` 88,847 B; `KATSHA256S`, `L`, `MC` 10,299, 426,209 and 8,751 B |
| `.meta` files, and those carrying a SHA-256 | `ls .planning/sources/*.meta \| wc -l`; `grep -l '^sha256: [0-9a-f]\{64\}$'` | 1450 and 1450. No `.meta` carries another digest kind |
| all pins together | `ls -l .planning/sources/*.txt`, bytes summed | 158,023,164 B over 1450 pins |
| gates reading a pin | `grep -l 'planning/sources' tools/test/*.sh` | one, `tools/test/keccak-p.sh`, with `sha256sum` at `:124`. Five more scripts call `sha256sum` to pin neighbouring gate scripts (`render-doc.sh:510`, `pretty.sh:488`, `row.sh:665`, `doc.sh:595`, `face.sh:547`) and read no publication |
| a hash in `lib/` | `grep -rliE 'sha-?256\|sha2\|crc32' lib`; `ls lib/crypto` | none; `chacha.chiral`, `keccak-p.chiral`, `poly1305.chiral` |
| the floor's one native check | `lib/evidence/test-floor.chiral:358-367` | `or-fixed` compares a file's whole bytes with `bytes=?` |
| who writes the trusted copy | `tools/xlat/xlat.sh:97`, `:113` | `sha256sum` at pin time. `xlat.sh` re-checks drift with the same tool |

## 8. What it leaves open

Each item is work the survivor queues. None is a reason to build less.

- **The row.** `crypto-primitives/K24` carries the hash, its origin `pair` (the
  primitive and the reader that consumes it). Its arc cell says `new`
  (`docs/arcs/crypto-primitives-arc.md:225`). A `revisit` of the arc restates
  it. Then `K24`'s design audit runs, followed by mint, SPEC and implement.
  `K24` §6 estimates about 120 lines for the hash. That figure is an estimate.
- **The SHA-256's own judge.** Under `:545` it may not import `pin-open`,
  because `pin-open` imports the hash. It authenticates its three KAT pins by
  running the probe under test over them and comparing the result with their
  `.meta` digests. A wrong hash then reddens the gate and can never green it.
  For that judge to read its `Len/Msg/MD` lines, the reader's parsers sit in a
  module that imports no hash. `pin-open` sits beside them. The design states
  the split.
- **Clause 3's digest.** `docs/definitions/testing-floors.md:361-364` puts the
  digest in chirality source. Reading it from the `.meta` at run time keeps one
  copy. Carrying it in each judge copies 64 hex characters from the `.meta`.
  `K24`'s design audit picks one, at the clause's words.
- **Cost at 2.7 MB.** Hashing `KATSHAKE256` natively is unmeasured. The E208
  roadmap already asks how `gj-read-path` holds that pin
  (`.planning/E208-UNBLOCK-ROADMAP.md:128`).
- **The five gate-pinning scripts.** Each uses `sha256sum` on shell gate
  scripts (§7). Whether their ports under `enforcement/N39` keep a digest is
  N39's call. If they do, this hash is the one available to them.
- **An adversary claim.** When distinct cores bring one (`:545`), the `.meta`
  digest's store gains a signature (FD-105 item 5). The hash stays.
