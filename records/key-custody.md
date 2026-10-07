---
node: records-key-custody
layer: navigation
related: [records/README, arcs/key-custody-arc, goals/key-custody, records/author-calls, arcs/crypto-primitives-arc, goals/password-manager]
status: current
updated: 2026-10-01
---

# Key custody arc

Every row is a finding of `.planning/KEY-STALL-AUDIT.md`, the report-only audit
of 2026-09-30, beside what the key-stall model now says. [[arcs/key-custody-arc]]
is the work, and this file is its finding list. The prefix is `KS`, for key
stalls. The arc's roster already spends `KC` on its rows, so a checklist under
`KC` would make `KC12` name two things. [[records/README]] fixes the six fields
and the rule that a row whose `checked:` date predates the last change to the
files it cites is unverified.

The rows are the audit's sixty findings in its order, so `KS-21` is audit F21
and every citation of an F number in the arc resolves here. `KS-01` to `KS-42`
are the audit's §1, the five key-stall files. `KS-43` to `KS-60` are its §3,
the places outside the model. Each row keeps the audit's severity in
`measured`: 14 `breaks`, 21 `stale` and 25 `gap`.

Every row is `OPEN`. Since the audit's commit `b377a27`, the key file gained
K8 (`.planning/KEY-STALL-KEY.md:18`), the lock file gained L6
(`.planning/KEY-STALL-LOCK.md:15`), and the discussion file gained A13 to A18
(`.planning/KEY-STALL-DISCUSSION.md:39-44`), X9 (`:81`) and the sections after
it. The stall file, the contents view and every file of §3 are unchanged.
Those additions are rulings. None of them edits the text a finding cites, so
no finding is fixed. Where K8 or L6 bears on a finding, `measured` says so.

Every `evidence` line was re-read on 2026-10-01 at today's line. The rulings
above moved the lines below them: the key file by one from `:18` on, the lock
file by one from `:15` on, and the discussion file by six from `:39` on. Each
moved citation says "repointed from" the audit's line. Three citations were
off on the day the audit was written, and those say so too.

`element` names the arc's roster row that names the finding, with the line of
its row. `key-custody/KC11` (`docs/arcs/key-custody-arc.md:292`) is the
consistency pass, and it counts all sixty by severity and folds them in, so a
row whose only owner is that pass names `KC11`. A §3 row that no `key-custody`
row names reads `UNASSIGNED` and points to the arc's list of what is needed
elsewhere, which names the outside row that moves.

## The model's own files, audit §1

### KS-01 audit F1: K6 stands unmarked beside K7

- state:    OPEN
- claim:    K6 stands with no mark. Every share and the lock's commitment carry the expiry, shares recombine only at the same expiry, and what remains is "K stalls compromised" and "a clock rolled back on K stalls".
- measured: K7 takes time out of the binding and the commitment. T2 puts the K shares on one device, so "K stalls" describes the shares-across-stalls state the discussion rejects. Audit severity `stale`.
- evidence: .planning/KEY-STALL-KEY.md:16 (K6), :17 (K7); .planning/KEY-STALL-STALL.md:14 (T2); .planning/KEY-STALL-DISCUSSION.md:55 (repointed from :49); .planning/KEY-STALL-AUDIT.md:11
- checked:  2026-10-01
- element:  `key-custody/KC11` (docs/arcs/key-custody-arc.md:292)

### KS-02 audit F2: what K5 and K6 cost rests on the old mechanism

- state:    OPEN
- claim:    "What K5 and K6 cost": a lock sealed under a dying key dies unless an extension reseals it, and it takes K rolled-back stalls to open after expiry.
- measured: K7: an extension moves the schedule and reseals nothing. T5: one stall reads time. T2: the shares sit on one device. Audit severity `stale`.
- evidence: .planning/KEY-STALL-KEY.md:81-84 (repointed from :80-83), :17 (K7); .planning/KEY-STALL-STALL.md:14 (T2), :17 (T5); .planning/KEY-STALL-AUDIT.md:12
- checked:  2026-10-01
- element:  `key-custody/KC11` (docs/arcs/key-custody-arc.md:292)

### KS-03 audit F3: W3 mint puts the expiry in the binding

- state:    OPEN
- claim:    the W3 mint step sets `b = (p, L, e₀, x)`.
- measured: P6 and K7: the binding is `(p, L, e)` with no time in it. Audit severity `breaks`.
- evidence: .planning/KEY-STALL-KEY.md:71 (repointed from :70), :48 (P6, repointed from :47), :17 (K7); .planning/KEY-STALL-AUDIT.md:13
- checked:  2026-10-01
- element:  `key-custody/KC16` (docs/arcs/key-custody-arc.md:297), `key-custody/KC21` (:302)

### KS-04 audit F4: W5 serve gathers shares by an expiry in their headers

- state:    OPEN
- claim:    the W5 serve step gathers K shares whose headers match `b` and `c`, "with `x` after now (Q3)".
- measured: K7 and T5: expiry lives in the stall's schedule and is enforced by shredding. B6 to B8: the lock key is read from the opened bundle, and the bundle key is recombined from masks and factor answers. Audit severity `breaks`.
- evidence: .planning/KEY-STALL-KEY.md:72 (repointed from :71), :17 (K7); .planning/KEY-STALL-STALL.md:17 (T5); .planning/KEY-STALL-CONTENTS.md:76-78 (B6 to B8); .planning/KEY-STALL-AUDIT.md:14
- checked:  2026-10-01
- element:  `key-custody/KC24` (docs/arcs/key-custody-arc.md:305)

### KS-05 audit F5: W7 rotate is defined as W6, which now makes no key

- state:    OPEN
- claim:    the W7 rotate step is "the same as W6 at `(p, L, e + 1, x′)`".
- measured: W6 is now a schedule change with no new material, so "the same as W6" gives a rotation with no new key. The stall's W7 opens under the old key, seals under a new one and drops the old. The tuple still carries `x′` against K7. Audit severity `breaks`.
- evidence: .planning/KEY-STALL-KEY.md:74 (repointed from :73), :73 (W6, repointed from :72); .planning/KEY-STALL-STALL.md:50 (W7); .planning/KEY-STALL-AUDIT.md:15
- checked:  2026-10-01
- element:  `key-custody/KC16` (docs/arcs/key-custody-arc.md:297), `key-custody/KC49` (:330)

### KS-06 audit F6: the key tables split every lock key

- state:    OPEN
- claim:    each lock key `m` is split into Shamir shares, each share rests under its factor, W4 rests "unchanged", and W5 leaves "the shares unchanged".
- measured: B6 to B10: the split sits at the bundle key, the factor answers are the shares' masks, and every open reseals under a fresh bundle key, a fresh `r` and fresh masks (B9), so nothing rests unchanged across an open. The audit left open whether a lock key is also split, as its question 1. K8 answered it on 2026-10-01: the split sits at the top-level bundle keys only, and each lock key sits whole as an entry inside its sealed parent. The tables still split every lock key. Audit severity `stale`.
- evidence: .planning/KEY-STALL-KEY.md:30-32 (repointed from :29-31), :50 (repointed from :49), :61 (repointed from :60), :71-72 (repointed from :70-71), :18 (K8); .planning/KEY-STALL-CONTENTS.md:76-80 (B6 to B10); .planning/KEY-STALL-AUDIT.md:16
- checked:  2026-10-01
- element:  `key-custody/KC16` (docs/arcs/key-custody-arc.md:297), and the arc's bundle-to-key edge at :175

### KS-07 audit F7: the works table replaces the key at W6 extend

- state:    OPEN
- claim:    the works table has W6 extend "replaced by a successor at the same epoch and a later expiry".
- measured: K7 and the W6 step: the stall moves the expiry in its schedule and the key is untouched. Audit severity `stale`.
- evidence: .planning/KEY-STALL-KEY.md:33 (repointed from :32), :73 (W6 step, repointed from :72), :17 (K7); .planning/KEY-STALL-AUDIT.md:17
- checked:  2026-10-01
- element:  `key-custody/KC16` (docs/arcs/key-custody-arc.md:297)

### KS-08 audit F8: the bound state and `m` exist inside W6

- state:    OPEN
- claim:    the bound state lasts inside W3, W6 and W7, and the contents view lists `m` inside W6.
- measured: K7: W6 touches no key, so neither `m` nor the bound state exists inside it. Audit severity `stale`.
- evidence: .planning/KEY-STALL-KEY.md:60 (repointed from :59), :17 (K7); .planning/KEY-STALL-CONTENTS.md:25 (C1); .planning/KEY-STALL-AUDIT.md:18
- checked:  2026-10-01
- element:  `key-custody/KC16` (docs/arcs/key-custody-arc.md:297)

### KS-09 audit F9: the commitment and the binding are written into the lock

- state:    OPEN
- claim:    the dropped state leaves `c` "in the lock and public", and W3 writes `c` and `b` into the lock.
- measured: B3: `b` and `c` move into the lock's entry in the bundle, and the lock keeps an opaque handle, `n`, the ciphertext and the tag. L6 ruled that form on 2026-10-01, answering the audit's question 2. P7 at `.planning/KEY-STALL-KEY.md:49` still reads "kept in the lock (S1)". Audit severity `stale`.
- evidence: .planning/KEY-STALL-KEY.md:63 (repointed from :62), :71 (repointed from :70), :49 (P7); .planning/KEY-STALL-CONTENTS.md:64 (B3); .planning/KEY-STALL-LOCK.md:15 (L6); .planning/KEY-STALL-AUDIT.md:19
- checked:  2026-10-01
- element:  `key-custody/KC16` (docs/arcs/key-custody-arc.md:297)

### KS-10 audit F10: K5's irrecoverable expiry holds only against honest code

- state:    OPEN
- claim:    K5: an old key is irrecoverable at expiration.
- measured: the mechanism shreds at the next unlock by an honest stall. Until then the expired entry sits in the sealed bundle. Any party with K factor answers running its own code (X3, X7, or X2 holding the factors) opens the bundle and reads the expired key, and a restore (X6) brings it back. K5 holds only against honest code. Audit severity `breaks`.
- evidence: .planning/KEY-STALL-KEY.md:15 (K5), :75 (W8 step, repointed from :74); .planning/KEY-STALL-CONTENTS.md:102, :123; .planning/KEY-STALL-AUDIT.md:20
- checked:  2026-10-01
- element:  `key-custody/KC43` (docs/arcs/key-custody-arc.md:324)

### KS-11 audit F11: W8 expire shreds at two different moments

- state:    OPEN
- claim:    the works table has W8 shred every share "at expiry".
- measured: the W8 step, the stall's W8 and T5 shred at the first unlock after expiry. The two rows give two different moments. Audit severity `stale`.
- evidence: .planning/KEY-STALL-KEY.md:35 (repointed from :34), :75 (repointed from :74); .planning/KEY-STALL-STALL.md:51 (W8), :17 (T5); .planning/KEY-STALL-AUDIT.md:21
- checked:  2026-10-01
- element:  `key-custody/KC43` (docs/arcs/key-custody-arc.md:324)

### KS-12 audit F12: two stalls on one device are isolated by a public field

- state:    OPEN
- claim:    W10 and Q8 isolate two people's stalls on one device by a public person field that recombining checks.
- measured: a field checked in the stall's code stops nothing that controls the code (X3). B3 moves the field inside the bundle. A8 makes each person's stall its own bundle and factors, and no mechanism says the isolation rests on those. Audit severity `gap`.
- evidence: .planning/KEY-STALL-KEY.md:37 (repointed from :36), :77 (repointed from :76); .planning/KEY-STALL-STALL.md:53 (W10), :66 (Q8); .planning/KEY-STALL-DISCUSSION.md:34 (A8), :75 (X3); .planning/KEY-STALL-AUDIT.md:22
- checked:  2026-10-01
- element:  `key-custody/KC25` (docs/arcs/key-custody-arc.md:306)

### KS-13 audit F13: nothing defines a legitimate extension

- state:    OPEN
- claim:    K5 allows "a legitimate extension made before it", and the key file leaves open what an extension requires and who may make one.
- measured: nothing defines legitimate. Under K7 anyone who opens the bundle can move every expiry, so X3 and X7 keep any key alive without limit. Audit severity `gap`.
- evidence: .planning/KEY-STALL-KEY.md:15 (K5), :88 (repointed from :87), :17 (K7); .planning/KEY-STALL-AUDIT.md:23
- checked:  2026-10-01
- element:  `key-custody/KC44` (docs/arcs/key-custody-arc.md:325), `key-custody/KC45` (:326)

### KS-14 audit F14: Q2 and Q3 still carry the expiry in every share

- state:    OPEN
- claim:    Q2: each share describes itself with person, lock, epoch, expiry, commitment and index. Q3: shares recombine only when those fields match and only before expiry.
- measured: T5 and K7: nothing at rest carries the expiry. B2: the headers move inside the bundle. Q4 is marked superseded, and Q2 and Q3, which carry the same field, are left standing. Audit severity `breaks`.
- evidence: .planning/KEY-STALL-STALL.md:60-61 (Q2, Q3), :62 (Q4), :17 (T5); .planning/KEY-STALL-KEY.md:17 (K7); .planning/KEY-STALL-CONTENTS.md:63 (B2); .planning/KEY-STALL-AUDIT.md:24
- checked:  2026-10-01
- element:  `key-custody/KC11` (docs/arcs/key-custody-arc.md:292)

### KS-15 audit F15: Q6 ends an extension in a new split and a drop

- state:    OPEN
- claim:    Q6: extension and rotation each end "in a new split and a drop".
- measured: K7 and the stall's W6: extension leaves the key and the lock untouched, so it ends in neither a split nor a drop. Audit severity `stale`.
- evidence: .planning/KEY-STALL-STALL.md:64 (Q6), :49 (W6); .planning/KEY-STALL-AUDIT.md:25
- checked:  2026-10-01
- element:  `key-custody/KC11` (docs/arcs/key-custody-arc.md:292)

### KS-16 audit F16: the stall's W3 to W5 keep shares under factors beside public metadata

- state:    OPEN
- claim:    W3 splits the key across the factors, W4 keeps shares sealed under their factors beside public metadata, and W5 gathers K shares.
- measured: B2 and B3 put the metadata inside the bundle. B6 to B9 replace shares sealed under factors with masks answered per open. Audit severity `stale`.
- evidence: .planning/KEY-STALL-STALL.md:46-48; .planning/KEY-STALL-CONTENTS.md:63-64 (B2, B3), :76-79 (B6 to B9); .planning/KEY-STALL-AUDIT.md:26
- checked:  2026-10-01
- element:  `key-custody/KC23` (docs/arcs/key-custody-arc.md:304)

### KS-17 audit F17: the stall's conflict section rests on K6's mechanism

- state:    OPEN
- claim:    the conflict section rests on K6 binding expiry by holding only shares.
- measured: K7: decryptability is bound to expiry by the stall shredding. T2's resolution stands, and its stated premise is superseded. Audit severity `stale`.
- evidence: .planning/KEY-STALL-STALL.md:21-24, :14 (T2); .planning/KEY-STALL-KEY.md:17 (K7); .planning/KEY-STALL-AUDIT.md:27
- checked:  2026-10-01
- element:  `key-custody/KC11` (docs/arcs/key-custody-arc.md:292)

### KS-18 audit F18: the factor table misses two of the author's factors

- state:    OPEN
- claim:    the stall's factor table holds device custody, the person's secret "salted per session" and a separate token, and B14 joins the memory password and the second password into one derivation.
- measured: the author's options are a memory password, a second password, a hardware token and a 2FA code. B6 answers per bundle per open, finer than per session. B14 joins the two passwords into one derivation, which makes them one factor and one share, and the table carries neither the second password nor the 2FA code. Audit severity `gap`.
- evidence: .planning/KEY-STALL-STALL.md:30-34; .planning/KEY-STALL-CONTENTS.md:93 (B14), :76 (B6); .planning/KEY-STALL-AUDIT.md:28
- checked:  2026-10-01
- element:  `key-custody/KC32` (docs/arcs/key-custody-arc.md:313)

### KS-19 audit F19: shares held on other devices die at the first open they miss

- state:    OPEN
- claim:    shares kept on the person's other devices serve recovery.
- measured: B9 draws a fresh bundle key and fresh masks at every open, so a share held elsewhere is dead after the first open it missed. Recovery then fails, the person's locks live in one stall only, and A6 and A7's rehoming lose their path. Audit severity `breaks`.
- evidence: .planning/KEY-STALL-STALL.md:37-38; .planning/KEY-STALL-CONTENTS.md:79 (B9); .planning/KEY-STALL-DISCUSSION.md:32-33 (A6, A7); .planning/KEY-STALL-AUDIT.md:29
- checked:  2026-10-01
- element:  `key-custody/KC55` (docs/arcs/key-custody-arc.md:336), `key-custody/KC9` (:290), and the arc's reach-to-bundle edge at :177

### KS-20 audit F20: B9's reseal drops every absent factor

- state:    OPEN
- claim:    B9 reseals "answered by the factors still present".
- measured: a fresh `r` needs a fresh answer from every factor that keeps a share. An absent factor cannot answer, so under K of N with N above K the absent factors fall out at each open. No move says which of K = N, a factor dropping out, or a refresh path holds. Audit severity `gap`.
- evidence: .planning/KEY-STALL-CONTENTS.md:79 (B9, repointed from :80, which held B10 on the day of the audit too); .planning/KEY-STALL-AUDIT.md:30
- checked:  2026-10-01
- element:  `key-custody/KC31` (docs/arcs/key-custody-arc.md:312), `key-custody/KC33` (:314), `key-custody/KC9` (:290)

### KS-21 audit F21: a secure element on the stolen device is an offline oracle

- state:    OPEN
- claim:    B12 counts a secure element on this device as an anchor, and B13 says an anchor's answer in every check leaves no offline guessing oracle.
- measured: X2 holds the device and its secure element. If the element answers `r` without a presented factor, the thief takes one answer and tests every password guess offline against the bundle's commitment. B13's claim holds only for an anchor the thief lacks, or one that gates its answer with its own retry limit. Audit severity `breaks`.
- evidence: .planning/KEY-STALL-CONTENTS.md:91-92 (B12, B13); .planning/KEY-STALL-DISCUSSION.md:74 (X2); .planning/KEY-STALL-AUDIT.md:31
- checked:  2026-10-01
- element:  `key-custody/KC40` (docs/arcs/key-custody-arc.md:321), `key-custody/KC34` (:315)

### KS-22 audit F22: the bundle's own commitment and binding have no place

- state:    OPEN
- claim:    B8 checks `commit(key, binding) = c` for the bundle key.
- measured: no move says where the bundle's own `c` and binding rest. Kept readable at rest they re-expose E1 and E5 for the bundle, and they are the value a guess is tested against (`KS-21`). Audit severity `gap`.
- evidence: .planning/KEY-STALL-CONTENTS.md:78 (B8), :40 (E1), :44 (E5); .planning/KEY-STALL-AUDIT.md:32
- checked:  2026-10-01
- element:  `key-custody/KC27` (docs/arcs/key-custody-arc.md:308)

### KS-23 audit F23: the contents view puts time in the binding and everything built on it

- state:    OPEN
- claim:    C2 is `p ‖ L ‖ e ‖ x`, and C3, C5, C9 and C10 are built over it.
- measured: K7: the binding carries no time and the commitment covers no time. So `c`, every header, `k_op` and `n` carry time as written. C1 also lists `m` inside W6 (`KS-08`). Audit severity `breaks`.
- evidence: .planning/KEY-STALL-CONTENTS.md:26-34 (C2 to C10), :25 (C1); .planning/KEY-STALL-KEY.md:17 (K7); .planning/KEY-STALL-AUDIT.md:33
- checked:  2026-10-01
- element:  `key-custody/KC16` (docs/arcs/key-custody-arc.md:297)

### KS-24 audit F24: a lock gives X4 its metadata under C8

- state:    OPEN
- claim:    "X4 gains nothing beyond the ciphertext".
- measured: C8 leaves `b` and `c` readable in the lock, so X4 learns `p`, `L`, `x`, `e` and `c`, which are E1 to E5. The consequence holds only once B3 is adopted. L6 adopted that direction on 2026-10-01, and C8 still reads `b` and `c` readable, so the lock file and the contents view still disagree. Audit severity `breaks`.
- evidence: .planning/KEY-STALL-LOCK.md:19 (repointed from :18), :15 (L6); .planning/KEY-STALL-CONTENTS.md:32 (C8), :40-44 (E1 to E5); .planning/KEY-STALL-AUDIT.md:34
- checked:  2026-10-01
- element:  `key-custody/KC11` (docs/arcs/key-custody-arc.md:292)

### KS-25 audit F25: S1 to S4 read as carried in the sealed data itself

- state:    OPEN
- claim:    S1 to S4 are what the sealed data itself carries.
- measured: B3 moves `b` and `c` out of the lock. The lock can then carry S1 only through a seal that commits to its key, and S2 and S3 only as associated data the bundle supplies at open. L6 now rules that the seal commits to its key and binding. The two tables carry no mark of it. Audit severity `stale`.
- evidence: .planning/KEY-STALL-LOCK.md:25-32 (repointed from :24-31), :40-43 (repointed from :39-42), :15 (L6); .planning/KEY-STALL-CONTENTS.md:64 (B3); .planning/KEY-STALL-AUDIT.md:35
- checked:  2026-10-01
- element:  `key-custody/KC11` (docs/arcs/key-custody-arc.md:292)

### KS-26 audit F26: S1's one key per lock meets a shared lock

- state:    OPEN
- claim:    S1 asks for one key per lock.
- measured: A3 makes keys per person per lock, and X5 is a co-holder of a shared lock, so a shared lock has more than one key. A8 also leaves open whether a person's two stalls hold one key or two. Audit severity `gap`.
- evidence: .planning/KEY-STALL-LOCK.md:40 (repointed from :39); .planning/KEY-STALL-DISCUSSION.md:29 (A3), :34 (A8), :77 (X5); .planning/KEY-STALL-AUDIT.md:36
- checked:  2026-10-01
- element:  `key-custody/KC53` (docs/arcs/key-custody-arc.md:334)

### KS-27 audit F27: a rung 1 restore brings a dropped key back

- state:    OPEN
- claim:    dropping a key makes every copy of the lock unopenable wherever it sits.
- measured: at rung 1 a restore (X6) brings back the bundle as it was before the drop. The factor answers to the old `r` are the same answers, so the old masks recombine and the dropped key returns. Rotation and expiry come back the same way. Audit severity `breaks`.
- evidence: .planning/KEY-STALL-LOCK.md:21 (repointed from :20); .planning/KEY-STALL-CONTENTS.md:101; .planning/KEY-STALL-DISCUSSION.md:78 (X6); .planning/KEY-STALL-AUDIT.md:37
- checked:  2026-10-01
- element:  `key-custody/KC50` (docs/arcs/key-custody-arc.md:331), `key-custody/KC47` (:328)

### KS-28 audit F28: the epoch's own work is unstated

- state:    OPEN
- claim:    S3 carries the epoch so an old key is refused at a rotated lock.
- measured: every rotation draws fresh `m`, so an old key already fails to decrypt a resealed lock. Old copies left unmet (L5) still open under the old key until it is dropped. The epoch's own work beyond that is unstated. Audit severity `gap`.
- evidence: .planning/KEY-STALL-LOCK.md:31 (repointed from :30), :42 (repointed from :41), :14 (L5); .planning/KEY-STALL-KEY.md:43 (P1); .planning/KEY-STALL-AUDIT.md:38
- checked:  2026-10-01
- element:  `key-custody/KC49` (docs/arcs/key-custody-arc.md:330)

### KS-29 audit F29: the contents view's tension section reads as live

- state:    OPEN
- claim:    the tension section reads as live: Q4 needs the expiry readable, and a whole key at rest is what K6 forbids.
- measured: Q4 is superseded by T5, and K6's mechanism by K7. B1 to B3 moved the headers inside the bundle. Audit severity `stale`.
- evidence: .planning/KEY-STALL-CONTENTS.md:48-54, :62-64 (B1 to B3); .planning/KEY-STALL-STALL.md:62 (Q4); .planning/KEY-STALL-KEY.md:17 (K7); .planning/KEY-STALL-AUDIT.md:39
- checked:  2026-10-01
- element:  `key-custody/KC11` (docs/arcs/key-custody-arc.md:292)

### KS-30 audit F30: B1 carries no mark of what replaced it

- state:    OPEN
- claim:    B1: the bundle key is "born split across the factors, no whole copy at rest (K6)", with shares sealed under factors.
- measured: the factor draft says B6 to B10 replace B1's shares sealed under factors, and the cited mechanism is K6's, which K7 corrected. B1 carries no mark. Audit severity `stale`.
- evidence: .planning/KEY-STALL-CONTENTS.md:62 (B1), :72; .planning/KEY-STALL-KEY.md:17 (K7); .planning/KEY-STALL-AUDIT.md:40
- checked:  2026-10-01
- element:  `key-custody/KC27` (docs/arcs/key-custody-arc.md:308)

### KS-31 audit F31: what B5 costs, and two open items, rest on superseded B5

- state:    OPEN
- claim:    "What B5 costs": the bundle key dies at the earliest expiry. The open list asks whether W8 shreds "when the bundle key dies" and whether the bands cascade.
- measured: B5 is superseded by K7 and T5. No bundle key carries an expiry, so the cost and both open items rest on the superseded mechanism. Audit severity `stale`.
- evidence: .planning/KEY-STALL-CONTENTS.md:68, :122-123, :66 (B5); .planning/KEY-STALL-AUDIT.md:41
- checked:  2026-10-01
- element:  `key-custody/KC11` (docs/arcs/key-custody-arc.md:292)

### KS-32 audit F32: a clock moved forward shreds everything and pins the mark

- state:    OPEN
- claim:    the stall refuses a clock earlier than its high-water mark and raises the mark at every unlock.
- measured: a clock set forward shreds every entry at the next unlock and pins the mark in the future, after which every true clock is refused. X1 reaches this wherever the device takes its time from the network. No defence is written for a clock moved forward. Audit severity `breaks`.
- evidence: .planning/KEY-STALL-CONTENTS.md:100; .planning/KEY-STALL-STALL.md:51 (W8); .planning/KEY-STALL-DISCUSSION.md:73 (X1); .planning/KEY-STALL-AUDIT.md:42
- checked:  2026-10-01
- element:  `key-custody/KC46` (docs/arcs/key-custody-arc.md:327)

### KS-33 audit F33: expired entries off the opened path survive the unlock

- state:    OPEN
- claim:    W8 shreds every expired entry at every unlock, and B16 has one open touch only the bundles on its path.
- measured: an unlock that opens one path leaves expired entries in every bundle off it. B17's forest also leaves open which bundle holds the time mark. B20 narrows the gap and does not close it. Audit severity `gap`.
- evidence: .planning/KEY-STALL-KEY.md:75 (repointed from :74); .planning/KEY-STALL-STALL.md:51 (W8); .planning/KEY-STALL-CONTENTS.md:108 (B16), :109 (B17), :112 (B20); .planning/KEY-STALL-AUDIT.md:43
- checked:  2026-10-01
- element:  `key-custody/KC29` (docs/arcs/key-custody-arc.md:310), `key-custody/KC48` (:329), and the arc's expiry-to-bundle edge at :176

### KS-34 audit F34: a factor from elsewhere names no channel

- state:    OPEN
- claim:    B11: a factor may answer from elsewhere through the same slot.
- measured: a factor from elsewhere counted toward K makes unlock wait on another party, which A9 forbids. Its answer crosses the wire, and A12 lets only what in-person symmetric keys protect cross it. B11 names no channel. Audit severity `gap`.
- evidence: .planning/KEY-STALL-CONTENTS.md:90 (B11); .planning/KEY-STALL-STALL.md:6-7; .planning/KEY-STALL-DISCUSSION.md:35 (A9), :38 (A12); .planning/KEY-STALL-AUDIT.md:44
- checked:  2026-10-01
- element:  `key-custody/KC37` (docs/arcs/key-custody-arc.md:318)

### KS-35 audit F35: a 2FA code has no mechanism as a factor

- state:    OPEN
- claim:    B6: each factor answers the challenge, `o_i = F_i(r)`, and B11 plugs the author's 2FA into the same slot.
- measured: the author's 2FA code has no mechanism here. A code is a function of time and a stored seed and takes no `r`, so it brings a clock into the check against T5. It is a few digits, so as a mask it falls to offline guessing unless it sits inside an anchor's check. Audit severity `gap`.
- evidence: .planning/KEY-STALL-CONTENTS.md:76 (B6), :90 (B11); .planning/KEY-STALL-STALL.md:17 (T5); .planning/KEY-STALL-AUDIT.md:45
- checked:  2026-10-01
- element:  `key-custody/KC36` (docs/arcs/key-custody-arc.md:317)

### KS-36 audit F36: what the stall holds between operations is unstated

- state:    OPEN
- claim:    W2 unlock makes factors "available" and "admits operations" while holding nothing opened.
- measured: B9 kills a factor answer after its open. Nothing says what the stall holds between operations. If it keeps factor answers or a session secret, a thief with the running device (X2) takes them. If it keeps nothing, every operation needs every factor again. Audit severity `gap`.
- evidence: .planning/KEY-STALL-KEY.md:29 (repointed from :28); .planning/KEY-STALL-STALL.md:45 (W2); .planning/KEY-STALL-CONTENTS.md:82, :79 (B9); .planning/KEY-STALL-AUDIT.md:46
- checked:  2026-10-01
- element:  `key-custody/KC20` (docs/arcs/key-custody-arc.md:301), `key-custody/KC22` (:303)

### KS-37 audit F37: one factor set opens the whole forest

- state:    OPEN
- claim:    B17: a forest at the top, so no key acts as a root.
- measured: the same factor set answers every top-level bundle at every unlock, so it opens everything the person holds on the device. A8 rules out a root secret, and no ruling says whether a shared factor set is one. K8 confirms that the factors answer only the top-level bundles. Audit severity `gap`.
- evidence: .planning/KEY-STALL-CONTENTS.md:109 (B17), :82; .planning/KEY-STALL-DISCUSSION.md:34 (A8); .planning/KEY-STALL-KEY.md:18 (K8); .planning/KEY-STALL-AUDIT.md:47
- checked:  2026-10-01
- element:  `key-custody/KC28` (docs/arcs/key-custody-arc.md:309), `key-custody/KC38` (:319)

### KS-38 audit F38: no move makes the reseal atomic

- state:    OPEN
- claim:    B18 to B20 split, merge and reseal bundles, and B9 reseals at every open.
- measured: no move makes the reseal atomic. A crash between writing the new bundle and shredding the old leaves the old one, with entries W8 and W9 had already shredded. Audit severity `gap`.
- evidence: .planning/KEY-STALL-CONTENTS.md:110-112 (B18 to B20, repointed from :111, which held B19 alone on the day of the audit too), :79 (B9, repointed from :80); .planning/KEY-STALL-AUDIT.md:48
- checked:  2026-10-01
- element:  `key-custody/KC30` (docs/arcs/key-custody-arc.md:311)

### KS-39 audit F39: A5's confirming and A7's rehome and revoke have no mechanism

- state:    OPEN
- claim:    A5 asks for external verification with other stalls, and A7 for a way to rehome and to revoke a stall.
- measured: none of the five files gives confirming with other stalls, rehoming or revoking a stall a mechanism. A9 forbids any security property resting on the first. T4 leaves the move's channel to later work. Audit severity `gap`.
- evidence: .planning/KEY-STALL-DISCUSSION.md:31 (A5), :33 (A7), :35 (A9); .planning/KEY-STALL-STALL.md:16 (T4); .planning/KEY-STALL-AUDIT.md:49
- checked:  2026-10-01
- element:  `key-custody/KC54` (docs/arcs/key-custody-arc.md:335)

### KS-40 audit F40: the shorter public mark and the stranger have nothing addressing them

- state:    OPEN
- claim:    A1, A2 and A4 ask for a shorter public mark through a per-instance map, and X8 verifies something shown to them.
- measured: nothing in the five files addresses the mark or what a stranger verifies. B3 leaves a lock showing only an opaque handle. Audit severity `gap`.
- evidence: .planning/KEY-STALL-DISCUSSION.md:27-30 (A1 to A4), :80 (X8, repointed from :74); .planning/KEY-STALL-CONTENTS.md:64 (B3); .planning/KEY-STALL-AUDIT.md:50
- checked:  2026-10-01
- element:  `key-custody/KC13` (docs/arcs/key-custody-arc.md:294)

### KS-41 audit F41: X4 controls code a lock does not have

- state:    OPEN
- claim:    X4 controls "one lock's state and code".
- measured: L3: a lock is sealed data with no code of its own. L5's "a lock can talk to a stall" gives the lock a part in a meeting that L3's reading does not describe. Audit severity `stale`.
- evidence: .planning/KEY-STALL-DISCUSSION.md:76 (X4, repointed from :70); .planning/KEY-STALL-LOCK.md:12 (L3), :14 (L5); .planning/KEY-STALL-AUDIT.md:51
- checked:  2026-10-01
- element:  `key-custody/KC51` (docs/arcs/key-custody-arc.md:332)

### KS-42 audit F42: the piece table lags the files it lists

- state:    OPEN
- claim:    the piece table has the lock in discussion and the key and the stall waiting.
- measured: all three files hold settled rows and drafts, and the contents view is missing from the table. Re-read 2026-10-01, the table is unchanged, and `.planning/KEY-STALL-INTERACTION.md`, written after the audit, is missing from it as well. Audit severity `stale`.
- evidence: .planning/KEY-STALL-DISCUSSION.md:10-14; .planning/KEY-STALL-AUDIT.md:52
- checked:  2026-10-01
- element:  `key-custody/KC11` (docs/arcs/key-custody-arc.md:292)

## Outside the model, audit §3

### KS-43 audit F43: K35's single-seed hierarchy cannot source a stall's keys

- state:    OPEN
- claim:    `crypto-primitives/K35`: keys descend from one seed in a derivation hierarchy.
- measured: A8 rules out a root, and the discussion rejects a per-person root with lock keys derived from it. The model moves K35: its boot-stage use stands outside key stalls, and it cannot be the source of a stall's keys. Audit severity `breaks`.
- evidence: docs/arcs/crypto-primitives-arc.md:236; .planning/KEY-STALL-DISCUSSION.md:34 (A8), :52 (repointed from :46); .planning/KEY-STALL-AUDIT.md:71
- checked:  2026-10-01
- element:  `UNASSIGNED`. No `key-custody` row names it. The arc's item 4 of what is needed elsewhere names `crypto-primitives/K35` and has it wait on `KC10` (docs/arcs/key-custody-arc.md:393-395)

### KS-44 audit F44: K18's consumers miss challenges and masks

- state:    OPEN
- claim:    `crypto-primitives/K18`: deterministic derivation replaces a draw so the entropy crossing is spent once per identity, with consumers keys, nonces and cover selection.
- measured: P1 draws each `m` fresh, and B6 and B9 draw a fresh `r`, bundle key and masks at every open. The model moves K18: challenges and masks join its consumers, and the stall's draw rate is per open. Audit severity `gap`.
- evidence: docs/arcs/crypto-primitives-arc.md:219; .planning/KEY-STALL-KEY.md:43 (P1); .planning/KEY-STALL-CONTENTS.md:76 (B6), :79 (B9); .planning/KEY-STALL-AUDIT.md:72
- checked:  2026-10-01
- element:  `UNASSIGNED`. No `key-custody` row names it. The arc's item 6 names `crypto-primitives/K18` (docs/arcs/key-custody-arc.md:399-404)

### KS-45 audit F45: requirement 4's reproduction clause covers keys a stall draws

- state:    OPEN
- claim:    `crypto-primitives` requirement 4: no module reads entropy directly, and a key derived from a seed reproduces byte for byte.
- measured: the stall's keys are drawn and never derived from a seed (A8). S4, C9 and C10 derive their subkey and nonce deterministically and fit. The model moves requirement 4's reproduction clause to cover derived subkeys only. Audit severity `gap`.
- evidence: docs/arcs/crypto-primitives-arc.md:135-138; .planning/KEY-STALL-DISCUSSION.md:34 (A8); .planning/KEY-STALL-LOCK.md:32 (S4); .planning/KEY-STALL-CONTENTS.md:33-34 (C9, C10); .planning/KEY-STALL-AUDIT.md:73
- checked:  2026-10-01
- element:  `UNASSIGNED`. No `key-custody` row names it. The arc's item 6 names requirement 4 (docs/arcs/key-custody-arc.md:399-404)

### KS-46 audit F46: K22 has nothing for a stranger to verify

- state:    OPEN
- claim:    `crypto-primitives/K22`: a sealed value rides open infrastructure addressed by a mark a stranger can verify, and waits on R24.
- measured: B3 leaves a lock showing an opaque handle and says nothing of what a stranger verifies (`KS-40`). The model holds no answer for K22 yet, so neither side moves. Audit severity `gap`.
- evidence: docs/arcs/crypto-primitives-arc.md:223; .planning/KEY-STALL-CONTENTS.md:64 (B3); .planning/KEY-STALL-AUDIT.md:74
- checked:  2026-10-01
- element:  `key-custody/KC13` (docs/arcs/key-custody-arc.md:294), with the arc's item 7 at :405-406

### KS-47 audit F47: K23's consumers miss the stall's domains

- state:    OPEN
- claim:    `crypto-primitives/K23`: the domain separator's consumers are the envelope slices, the link and route keys, and the tree's leaf separation.
- measured: C3 uses `"commit"`, C9 `"op"` and C10 `"nonce"`, and the bundle keys and factor challenges need domains of their own. The model moves K23 by adding consumers. Audit severity `gap`.
- evidence: docs/arcs/crypto-primitives-arc.md:224; .planning/KEY-STALL-CONTENTS.md:27 (C3), :33 (C9), :34 (C10); .planning/KEY-STALL-AUDIT.md:75
- checked:  2026-10-01
- element:  `UNASSIGNED`. No `key-custody` row names it. The arc's item 6 names `crypto-primitives/K23` (docs/arcs/key-custody-arc.md:399-404)

### KS-48 audit F48: K30 has a derived nonce to price

- state:    OPEN
- claim:    `crypto-primitives/K30`: whether the mode is misuse-resistant or an unrepeatable counter is enforced, and where the counter lives.
- measured: S4: the nonce is derived from the key and the content, and no counter exists for X6 to reuse. The model moves K30 toward a derived nonce for stall seals. A derived nonce repeats on equal content under one key, which K30 has to price. Audit severity `gap`.
- evidence: docs/arcs/crypto-primitives-arc.md:231; .planning/KEY-STALL-LOCK.md:32 (S4); .planning/KEY-STALL-AUDIT.md:76
- checked:  2026-10-01
- element:  `key-custody/KC15` (docs/arcs/key-custody-arc.md:296), with the arc's item 2 at :387-389

### KS-49 audit F49: K34 is session-scoped where the model answers per open

- state:    OPEN
- claim:    `crypto-primitives/K34`: the derivation from a human-chosen secret is salted and session-scoped.
- measured: B6: the answer is per bundle per open, and the factor draft leaves the cost of a full derivation per bundle open. B15: with no anchor the stall generates the passwords and the person chooses none. The model moves K34 on both points. Audit severity `stale`.
- evidence: docs/arcs/crypto-primitives-arc.md:235; .planning/KEY-STALL-CONTENTS.md:76 (B6), :82, :94 (B15); .planning/KEY-STALL-AUDIT.md:77
- checked:  2026-10-01
- element:  `UNASSIGNED`. No `key-custody` row names it. The arc's item 3 names `crypto-primitives/K34` (docs/arcs/key-custody-arc.md:390-392)

### KS-50 audit F50: K36 lacks the no-time condition

- state:    OPEN
- claim:    `crypto-primitives/K36` and requirement 8: a keyed output is indexed by erased key and domain terms, and the refusal rests on the binding a ciphertext was produced under.
- measured: S1, S2 and B10 agree. K7 adds that the binding it indexes carries no time. Since the index equates terms, S1's runtime commitment still carries the key's value. Neither side moves, and K36 gains the no-time condition. Audit severity `gap`.
- evidence: docs/arcs/crypto-primitives-arc.md:237, :162-180; .planning/KEY-STALL-LOCK.md:29-30 (S1, S2); .planning/KEY-STALL-CONTENTS.md:80 (B10); .planning/KEY-STALL-KEY.md:17 (K7); .planning/KEY-STALL-AUDIT.md:78
- checked:  2026-10-01
- element:  `UNASSIGNED`. No `key-custody` row names it. The arc's item 5 names `crypto-primitives/K36` and requirement 8 (docs/arcs/key-custody-arc.md:396-398)

### KS-51 audit F51: item 7 still reads open where the model answers N

- state:    OPEN
- claim:    item 7: one master secret or N, the same material by different paths or distinct material.
- measured: A8 no root, B7 distinct masks per factor, B17 a forest of bundle keys. The model answers N, distinct material, and the item still reads open. The model moves item 7. Audit severity `stale`.
- evidence: .planning/AI-RESIDENT-AND-CAPABILITY-RUNG.md:511-512; .planning/KEY-STALL-DISCUSSION.md:34 (A8); .planning/KEY-STALL-CONTENTS.md:77 (B7), :109 (B17); .planning/KEY-STALL-AUDIT.md:79
- checked:  2026-10-01
- element:  `UNASSIGNED`. No `key-custody` row names it. The arc's item 17 names the planning-tier rows (docs/arcs/key-custody-arc.md:450-452)

### KS-52 audit F52: item 8 bears toward a type-level check

- state:    OPEN
- claim:    item 8: whether key-material reachability is a conformance row.
- measured: B10: the opened bundle is a type only combine constructs, and opening requires it. The model bears toward a type-level check and does not settle the row. Neither side moves yet. Audit severity `gap`.
- evidence: .planning/AI-RESIDENT-AND-CAPABILITY-RUNG.md:513-514; .planning/KEY-STALL-CONTENTS.md:80 (B10); .planning/KEY-STALL-AUDIT.md:80
- checked:  2026-10-01
- element:  `key-custody/KC17` (docs/arcs/key-custody-arc.md:298), with the arc's item 17 at :450-452

### KS-53 audit F53: the one-time row is session-scoped where the model answers per open

- state:    OPEN
- claim:    the one-time row: a static passphrase reaching the same bundle every time must be session-scoped.
- measured: B6 and B9 scope each answer to one bundle and one open. The model moves the row's mechanism to per open. Audit severity `stale`.
- evidence: .planning/RUNG2-SECURITY-MODEL.md:112; .planning/KEY-STALL-CONTENTS.md:76 (B6), :79 (B9); .planning/KEY-STALL-AUDIT.md:81
- checked:  2026-10-01
- element:  `UNASSIGNED`. No `key-custody` row names it. The arc's item 17 names the row (docs/arcs/key-custody-arc.md:450-452)

### KS-54 audit F54: the cut-off-able row leaves revocation's reach unbounded

- state:    OPEN
- claim:    the cut-off-able row: Revoke, unbuilt, design only.
- measured: L5 and T4: revocation reaches a lock only where it meets a stall, and an unmet copy stays sealed under its old key. The model moves the row: revocation's reach is bounded by design. Audit severity `stale`.
- evidence: .planning/RUNG2-SECURITY-MODEL.md:113; .planning/KEY-STALL-LOCK.md:14 (L5); .planning/KEY-STALL-STALL.md:16 (T4); .planning/KEY-STALL-AUDIT.md:82
- checked:  2026-10-01
- element:  `UNASSIGNED`. No `key-custody` row names it. The arc's item 17 names the row (docs/arcs/key-custody-arc.md:450-452)

### KS-55 audit F55: the password manager's vault key derives from one secret

- state:    OPEN
- claim:    [[goals/password-manager]] condition 3: the vault key is derived from the person's secret and never stored, with K35's `derive-not-store` hierarchy.
- measured: B1: the bundle key is drawn and split. B7: the person's secret is one factor answering a challenge. B15: at rung 1 with no anchor the password is generated. A8 refuses K35's hierarchy for these keys (`KS-43`). "Never stored" still holds. The model moves condition 3. Audit severity `breaks`.
- evidence: docs/goals/password-manager.md:77-83; .planning/KEY-STALL-CONTENTS.md:62 (B1), :77 (B7), :94 (B15); .planning/KEY-STALL-DISCUSSION.md:34 (A8); .planning/KEY-STALL-AUDIT.md:83
- checked:  2026-10-01
- element:  `UNASSIGNED`. No `key-custody` row names it. The arc's item 12 names the goal's conditions 2 and 3 (docs/arcs/key-custody-arc.md:425-428)

### KS-56 audit F56: the password manager's vault seal names no key-committing row

- state:    OPEN
- claim:    [[goals/password-manager]] condition 2: the vault at rest is sealed by `crypto-primitives/K19` or `K26`.
- measured: L3 makes access successful decryption, and S1 asks the seal to commit to one key. K26 is a length-preserving cipher with no tag, so its decryption always yields bytes and grants nothing. K19 states no key commitment. The model moves condition 2 to a key-committing seal, which neither row names. L6 now rules that the seal commits to its key and binding. Audit severity `breaks`.
- evidence: docs/goals/password-manager.md:71-76; docs/arcs/crypto-primitives-arc.md:220 (K19); .planning/KEY-STALL-LOCK.md:12 (L3), :29 (S1), :15 (L6); .planning/KEY-STALL-AUDIT.md:84
- checked:  2026-10-01
- element:  `UNASSIGNED`. No `key-custody` row names it. The arc's item 1 names `crypto-primitives/K19` (docs/arcs/key-custody-arc.md:383-386), and its item 12 names the goal's condition 2 (:425-428)

### KS-57 audit F57: the split sits between T2 and T3 without naming its rung

- state:    OPEN
- claim:    `PRINCIPLES.md` §5: plain Shamir misses a tampered share, T3 names a tampered share, and anything where silent corruption matters lives at T1 or T3 and never at T2.
- measured: B8 and W5 use plain Shamir with one commitment over the recombined key. That detects a wrong result and neither names the bad share nor tolerates one. The model sits between T2 and T3 without naming its rung. The model moves: it names its rung or adopts per-share commitments. Audit severity `gap`.
- evidence: PRINCIPLES.md:173-178; .planning/KEY-STALL-CONTENTS.md:78 (B8); .planning/KEY-STALL-KEY.md:72 (W5 step); .planning/KEY-STALL-AUDIT.md:85
- checked:  2026-10-01
- element:  `key-custody/KC39` (docs/arcs/key-custody-arc.md:320)

### KS-58 audit F58: the model reassembles at every open and does not name the downgrade

- state:    OPEN
- claim:    `PRINCIPLES.md` §5: operate on the shares and never reassemble, and "do what you can, and name it".
- measured: K3, W5 and B8 reassemble at every open and shred after. The model takes the weaker path and does not name the downgrade. The model moves by naming it. Audit severity `gap`.
- evidence: PRINCIPLES.md:179-180, :191; .planning/KEY-STALL-KEY.md:13 (K3), :72 (W5 step); .planning/KEY-STALL-CONTENTS.md:78 (B8); .planning/KEY-STALL-AUDIT.md:86
- checked:  2026-10-01
- element:  `key-custody/KC39` (docs/arcs/key-custody-arc.md:320)

### KS-59 audit F59: §5's three-tier lock uses lock for a tiered unlock

- state:    OPEN
- claim:    `PRINCIPLES.md` §5's example: a three-tier lock with distinct passphrases, and quorum key-release.
- measured: "lock" there is a tiered unlock, while L3's lock is sealed data. Quorum key-release in daily use is rejected under A9. The example's wording moves, since the model's terms are the author's. Audit severity `stale`.
- evidence: PRINCIPLES.md:209-211; .planning/KEY-STALL-LOCK.md:12 (L3); .planning/KEY-STALL-DISCUSSION.md:55 (repointed from :49); .planning/KEY-STALL-AUDIT.md:87
- checked:  2026-10-01
- element:  `UNASSIGNED`. No `key-custody` row names it. The arc's item 16 names the passage (docs/arcs/key-custody-arc.md:447-449)

### KS-60 audit F60: A5's confirming stalls are copies with one writer

- state:    OPEN
- claim:    `PRINCIPLES.md` §5 T1: the writers must be independent as well as the copies.
- measured: A5's confirming with other stalls runs one program for one person, so those stalls are copies with one writer. The model has not placed A5 on a rung (`KS-39`). Audit severity `gap`.
- evidence: PRINCIPLES.md:172; .planning/KEY-STALL-DISCUSSION.md:31 (A5); .planning/KEY-STALL-AUDIT.md:88
- checked:  2026-10-01
- element:  `key-custody/KC54` (docs/arcs/key-custody-arc.md:335)

## What the audit holds beside its findings

The audit's §2 is the adversary table X1 to X8, each with what it can still do
under the current direction and what stops it
(`.planning/KEY-STALL-AUDIT.md:54-65`). It is a reading of the draft adversary
list (`.planning/KEY-STALL-DISCUSSION.md:66-81`), which `key-custody/KC12`
carries to a ruling and `records/author-calls.md:596` registers. Its §4 is
seventeen author questions (`.planning/KEY-STALL-AUDIT.md:90-110`). The author
answered question 1 as K8 (`.planning/KEY-STALL-KEY.md:18`) and question 2 as
L6 (`.planning/KEY-STALL-LOCK.md:15`). Questions 3 to 17 each hold a register
row at `records/author-calls.md:581-595`, and each is a decision row on the
arc's roster. Neither section holds a finding, so neither has a row here.

### KS-61 revisit: the ceremony has parts and no whole, against the rulings at author-calls 605 to 611

- state:    FIXED
- claim:    The arc holds the ceremony as parts: `KC62` the section and the shred, `KC74` to `KC76` the record, the input and the invoker, `KC31` and `KC32` the factors, `KC42` their pipeline. `KC32` reads as the whole factor set, and `KC75` and `KC76` name the stall alone as the ceremony's caller.
- measured: RESCOPE. The trigger moved. `records/author-calls.md:611` makes a held capability a ceremony factor for every ceremony, and `:610` runs grants and succession starts through a ceremony and names the dedication its own core. The arc's boundary widened: `KC82` the ceremony as one profile-configured whole, `KC83` the factor set of person factors plus named capabilities, `KC84` the dedication. `KC32` amended to the person's half, `KC75` and `KC76` widened past the stall, each marked ⚑. A decision note on the ceremony and its factors is owed and unwritten.
- evidence: records/author-calls.md:605, :607-611; docs/arcs/key-custody-arc.md:313, :499-500, :530-585; .planning/ROOT-AUDIT.md:212; docs/decisions/decision-profiles.md:79-82
- checked:  2026-10-02
- element:  `key-custody/KC82` (docs/arcs/key-custody-arc.md:551), with `KC83` and `KC84`

### KS-62 revisit: services, sharing, revocation and the user, against the rulings at author-calls 634 to 636

- state:    FIXED
- claim:    The arc names no service, and the outer layer of full encryption stands only in `KC81`'s restatement. `KC84` holds the succession dedication alone, `KC74` sets detection beside prevention, `KC57` gates a view on one capability, `KC49` rotates by opening and resealing each lock, `KC20`, `KC31` and `KC42` read the unlock as factor answers over stored masks, and `KC22`, `KC39` and `KC47` wait on the author.
- measured: RESCOPE. The trigger moved. `records/author-calls.md:634` makes a service a compartment kind on its own or inside a user, autorun truly verified or credentialed, sealed in full either way, with a manual start for the background as a class of its own; `:635` rules sharing by dedication, with a key as well under the canonical profile; `:636` rules a revoke as keys re-wrapped at once and data re-sealed in the background. Read with `:591`, `:612`, `:614`, `:617`, `:619`, `:620` and `:637`. Rows `KC85` to `KC94` appended: the service compartment, the outer layer, the availability classes, the measured key chain, the register vault and the masked window, sharing, revocation, the user as verifier, and two research rows. `KC20`, `KC22`, `KC31`, `KC39`, `KC42`, `KC47`, `KC49`, `KC57`, `KC74` and `KC84` amended in place, each marked ⚑. Three things are the session's proposals awaiting the author: the register vault and the masked window, the four classes as a set, and `KC22`'s answer. One fork found in `:634`'s own text, a background service inside a user, holds no register row.
- evidence: records/author-calls.md:591, :612, :614, :617, :619-620, :634-637; docs/arcs/key-custody-arc.md:301, :303, :312, :320, :323, :328, :330, :338, :498, :553, :587-684; .planning/ENCRYPTION-MAP.md:110-215; .planning/CRYPTO-COVERAGE.md:33-46
- checked:  2026-10-03
- element:  `key-custody/KC85` to `KC94` (docs/arcs/key-custody-arc.md:611-620)

### KS-63 revisit: the ceremony decision's dedication, uses and landings, against the rulings at author-calls 612, 614 and 634 to 636

- state:    FIXED
- claim:    `docs/decisions/decision-ceremony.md`, settled 2026-10-02, holds the dedication as the act that issues the succession grant (`:80-83`) and names `KC84` for succession alone in its uses table (`:94-95`). Its uses stop at recombination, unlock, grant, succession and clock change, it lands in `KC82` to `KC84`, `KC62`, `KC74` to `KC76`, `KC31`, `KC32` and `KC42`, and it holds nothing on a broken record, a service, a share or a revoke.
- measured: AMEND. The trigger moved. `records/author-calls.md:614` makes a typed dedication what a user needs to use any capability it is allowed, made through a ceremony that requires a key and factors under the canonical profile, and `:635` and `:634` make a share and a service's open dedications too. `:612` puts prevention first, makes the record a sealed split truth, and sets the response to a broken record by profile, canonical the full handling. `:634` makes autorun a per-service setting, truly verified or else credentialed, every service sealed in full, with a manual start for the background. `:636` re-wraps keys at once on a revoke. The note's shape holds: one handling, factors always required, a profile the only configuration. Amended in place in `docs/decisions/decision-ceremony.md`, each marked ⚑: decision 7's dedication (`:83`) and the uses table's grant and succession start rows (`:94`, `:95`), with `updated:` at `:6`. Appended at `:191-327`: the ceremony whose factors are all capabilities, the start for the background, the dedication as the general act, the broken record, the revoke as a ceremony use, the uses and rows added (`KC85` to `KC92`), and what stays open, among it the fork at `records/author-calls.md:640`. No "Left open" item (`docs/decisions/decision-ceremony.md:148-170`) is settled by these rulings: the list named no broken record, service, share or revoke. Other files cite the note by line at `:36`, `:52-54`, `:61-63`, `:64-66`, `:67-69`, `:67-71`, `:80-83`, `:95`, `:96`, `:152-154`, `:157-158` and `:187-189`, so no line above the end moved.
- evidence: records/author-calls.md:612, :614, :634-636, :640; docs/decisions/decision-ceremony.md:6, :76-86, :88-97, :148-170, :191-327; docs/arcs/key-custody-arc.md:498, :553, :587-684
- checked:  2026-10-03
- element:  `key-custody/KC84` (docs/arcs/key-custody-arc.md:553), with `KC74`, `KC82` and `KC85` to `KC92` (docs/arcs/key-custody-arc.md:611-618)

### KS-64 revisit: the opened key's carrier owns no gap, against the ruling at author-calls 708

- state:    FIXED
- claim:    `key-custody/KC17` builds the opened key as a linear value over the `Secret` porttype (`lib/capability/secret.chiral:21`), waits on `custody-executes/CU1` and `ownership-and-trust/O7`, and owns no gap; `records/lenses/gaps.md` GAP-31 has no owner, `KC17` only suggested.
- measured: AMEND. The trigger moved. `records/author-calls.md:708`, ruled 2026-10-06, puts GAP-31 (custody's `Secret` lowering natively) into `KC17`, fifth in the dependency order PRB-112, GAP-28, PRB-113, GAP-29, GAP-31. The row's shape holds. Measured 2026-10-04 by `crypto-primitives/K18` probe P5: a program using `Secret` fails `extern does not lower: secret-seal` (`lib/lowering/upper/lower.chiral:278`), and the lowering is `custody-executes/CU1` to `CU7`'s (`docs/arcs/custody-executes-arc.md:163-169`). PRB-113: a record holding a `Secret` in a quantity-1 field is duplicable, now `checker-core/CK31` (`docs/arcs/checker-core-arc.md:231`), so the opened bundle is linear only once `CK31` lands. `KC17` amended in place to own GAP-31, name its consumers (`K18`'s law part 4, `E214` and `E215`'s root key, `K55`'s one-time key at `records/author-calls.md:704`) and wait on `CK31` as well, marked ⚑; GAP-31's owner set to `KC17`, marked ⚑. Prior art: no published system was surveyed for this fork. The ruling places a gap on a row and settles no design question, so no `FD` row is owed.
- evidence: records/author-calls.md:704, :708; records/lenses/gaps.md:425-437 (GAP-31); records/lenses/problems.md PRB-113; docs/arcs/key-custody-arc.md:298; docs/arcs/checker-core-arc.md:231; docs/arcs/custody-executes-arc.md:163-169; docs/arcs/parts/crypto-primitives-K18.md:79, :121-122, :228, :312; lib/capability/secret.chiral:21, :36-45; lib/lowering/upper/lower.chiral:278
- checked:  2026-10-06
- element:  `key-custody/KC17` (docs/arcs/key-custody-arc.md:298)
