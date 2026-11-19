---
node: decision-pool-seal-kind
layer: decision
related: [records/author-calls, records/findings, records/shrednet, shrednet-SN4, arcs/shrednet-arc, arcs/native-window-arc, shrednet-SN1, decisions/decision-inspiration-policy]
status: settled
updated: 2026-11-18
---

# Decision: a pool's seal set is chosen at creation and carried in its type; only the receiver-mapped kind carries the write seal

Derived 2026-11-18 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:794`, opened from `shrednet/SN4` §5 question 19
(`docs/arcs/parts/shrednet-SN4.md`), which the DESIGN audit of 2026-11-19
raised and blocked on. The adversarial check the protocol requires ran
2026-11-18 and holds (§7): no eliminated option revives, the reason given for
(a) is corrected, since no window path runs today, and the cost leg against
(b′) is weakened by `concurrency/CC4`. §7 stands over §0 to §6. The author keeps a veto. Outside
sources are pinned in `records/findings.md` FD-209 (`WLSHMC`, `SDMEMFDUTIL`,
`LXMEMFDC`, `LXFGETSEALS`).

## 0. The fork

SN-02's settled creator (`records/shrednet.md:26-33`) seals every pool
`pool-create` makes with 23, `SHRINK|GROW|FUTURE_WRITE|SEAL`, after the
creator's own read-write map. A write seal refuses every new writable shared
map (`LXMEMFDC:375-376`). libwayland's compositor maps a client's `wl_shm` pool
`PROT_READ|PROT_WRITE` `MAP_SHARED` and posts `WL_SHM_ERROR_INVALID_FD` when the
map fails (`WLSHMC:398-404`), and a sealed `GROW` refuses the client's grow that
`wl_shm_pool.resize` follows (`WLSHMC:326-347`). Every pool a program under
`prog/demo/` makes or holds today goes to a compositor
(`prog/demo/wl-client.chiral:200-203`; `tomodachi.chiral:19`,
`node-render.chiral:13`, `sprites.chiral:66`). Which pools carry the write
seal?

| option | what it is | source |
|---|---|---|
| (a) | every pool sealed 23; the window path gets a pool kind of its own later | the FLAG |
| (b) | `pool-create` seals `SHRINK` and `GROW` alone; a later crossing adds `FUTURE_WRITE` and `SEAL` before a shrednet hand-off | the FLAG |
| (c) | the seal set chosen at creation and carried in the pool's type | the FLAG |
| (b′) | (b) with a typestate: the created pool unsendable until a crossing either seals it or releases it to a compositor | unlisted |
| (d) | the seal set a run-time argument to `pool-create`, the type unchanged | unlisted |
| (e) | the send crossing seals: `sock-send-fd` of a pool's `Fd` adds the write seal | unlisted |

Refused at step 1, before any principle test: **(a)**. It ships a creator under
which the window path's every pool ends at the compositor (`WLSHMC:398-404`) and
schedules the kind that fixes it for later, which is the improper split
`.planning/protocol/reconcile.md` §Proper or not at all names: an interim that
a later piece replaces. The window kind is the same work under (a) and (c); (a)
only defers it behind a regression of `native-window` requirements 1 and 4
(`docs/arcs/native-window-arc.md:41-49`).

Closed upstream and not entered: the receiver taking unsealed pools behind a
`SIGBUS` trap, libwayland's path (`WLSHMC:736-737`, `:665`), which SN-02 closed
for `pool-map` (`records/shrednet.md:26-33`, `SN4` §5 question 1).

## 1. The measurement

2026-11-18, kernel 6.12.109, `vm.memfd_noexec` 0, HEAD `4996bd93`, CPython
`ctypes` raw syscalls under `tools/contain/contain.sh -m 256 -t 30`, script
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/q19-probe.py`,
outside the repo.

| probe | act | read |
|---|---|---|
| Q1 | flags 11, `ftruncate(4096)`, creator map, add 23 | seals 55; a compositor's `PROT_READ\|PROT_WRITE` `MAP_SHARED` map `EPERM`; a grow to 8192 `EPERM` |
| Q2 | flags 11, `ftruncate(4096)`, add `SHRINK\|SEAL` (3) | seals 35; the read-write shared map succeeds; the grow to 8192 succeeds; a later holder's add of `FUTURE_WRITE` `EPERM` |
| Q3 | (b): a second holder opens the unsealed file read-write and maps it, then the creator adds 23 | the add succeeds, seals 55; the second holder writes `PEER` through its map after the seal and the creator reads it |
| Q4 | (b): a second holder of the unsealed fd adds `SEAL` first | the creator's hand-off add of 23 fails `EPERM` |

Q1 is the call's premise measured. Q3 is `LXFGETSEALS:165-166`, the contents
still modifiable through *"shared writable mappings that were created prior to
the seal being set"*, reached from a holder other than the creator. Q4 shows that a seal set left open can be closed by any holder.

## 2. The principle test

**P1, express everything** (`PRINCIPLES.md:24-29`: what happens outside the
framework is *"ungoverned, a hole"*). Under (b) and (e) the `Fd` leaves
`pool-create` with its seal set open, and `PoolR` returns the pool and the `Fd`
as independent linear fields (`lib/ports/pool.port:15`), so between creation
and the seal any act on the `Fd` is outside the seal's reach: a peer's
writable map survives it (Q3), which breaks `SN4` §1's *one writer per pool*,
and a peer's `SEAL` makes the hand-off fail (Q4). Under (c) the seal is the
last act of the creating crossing's body, before the program holds the `Fd`,
so the only writable map that predates it is the creator's own, made one call
earlier in the same body. (a), (c) and (d) pass; (b) and (e) fail.

**P2, the type is the whole cost** (`:52-57`, and on the work `:236`: *"Every
claim carries its state"*). Whether a pool can reach a receiver or a compositor
is fixed for the file's life once sealed (seals only add, `LXFGETSEALS:45`,
`:48`), so it is a property of the value. (d) and (b) without (b′) leave it out
of the type, and a program cannot tell its two kinds of pool apart: the defect
`SN4` §4 already found in Shape D (*"two kinds of `(Pool n)` a reader cannot
tell apart"*). (c) carries it. (b′) carries it as a state the program passes
through, which buys nothing over (c): `FUTURE_WRITE` spares the creator's map,
so a pool sealed at creation is written exactly as one sealed later, and the
deferred choice has no use that creation cannot serve. Its cost is the
typestate over built `E122` that SN-02 already refused for its (Q)
(`records/shrednet.md:26-33`). (b′) fails P6's own predicate on the work
(`:223`: *"every rule, tool and check must earn its keep"*), and survives only
as (c) with an extra step.

**P3, govern the ports** (`:85`: *"Crossing a port is the point a computation
becomes checkable"*). The seal set is the creating crossing's output. Under (c)
the crossing's result type states it, and crossings whose kernel act depends
on it are typed by it: a resize (`native-window/W3`) only at the kind whose
`GROW` is clear, a hand-off at the kind its peer can map. Under (e) the send
crossing would act on a file it does not own the history of (Q3, Q4).

**P4, the safe path is the cheap path** (`:124-128`), and its limit (`:140`:
where a check cannot see safety *"the tax lands on safe code"*). Under (c) each
kind is the safe shape for its own consumer, named once at creation. A misroute
fails closed at the peer under every option: a compositor posts
`WL_SHM_ERROR_INVALID_FD` on a sealed pool (`WLSHMC:400-404`), and `pool-map`
answers `pm-unsealed` on an unsealed one (`SN4` §4). (c) moves the error to the
creator's check where the hand-off crossing names its kind. The tax is the
index or the second porttype on `E120` and `E122`'s faces, the cost `SN4`
weighed against Shape C when the index forbade nothing; here it forbids the
resize and the misrouted hand-off, so the cost has something to carry. The
form is §6's.

**P5, split the truth** (`:153-158`). Inside the creator the seal set is
provable from the crossing's own body, so the type is its one witness, the T0
rung. Across the process the receiver never trusts the creator's type: the
creator is the untrusted peer, and `pool-map` takes an `Fd` and reads the seal
word from the kernel at run time (`SN4` §4 step 2). Two witnesses written by
independent parties, the creator's checker and the kernel, must agree, and
their disagreement is a refusal. (c) is that split; (d) has only the run-time
read.

Survivor of step 2: **(c)**.

## 3. The standing constraints

- SN-02's settled order (`records/shrednet.md:26-33`): the write seal follows
  the creator's map inside `pool-create` because `FUTURE_WRITE` refuses later
  writable maps and spares earlier ones (`LXFGETSEALS:166`). (b) and (e) move
  the seal out of the creating body, the window SN-02's rejected (Q) names:
  *"sending the `Fd` leaves the pool touchable while the receiver can still
  punch"*. (c) keeps SN-02's order for the sealed kind unchanged.
- `SN4` §5 question 6: the creator's change is part of this element. Under (c)
  both kinds change in it, since both are `pool-create`'s.
- The author's rule that canonical carries the most hardened handling
  (`records/author-calls.md:605`, `:612`). It is met per kind: each kind takes
  the largest seal set its consumer admits. For the receiver-mapped kind that is
  23 (55 read). For the window kind the write bits are forced clear
  (`WLSHMC:398-404`) and `GROW` clear by `W3`'s resize (`WLSHMC:326-347`);
  `SHRINK` and `SEAL` are admitted (Q2), and libwayland reads `SHRINK` to know a
  pool cannot shrink under it (`WLSHMC:382-387`).
- `docs/arcs/native-window-arc.md:41-49`: a window on a stock compositor and a
  resize honored. Only the window kind serves them.

None removes (c).

## 4. The inspiration test

Sources under `docs/decisions/decision-inspiration-policy.md`, behaviour alone.

- **libwayland** (`WLSHMC`, `f2ecaa61`, FD-209). The compositor maps every
  client pool read-write shared (`:398-400`), refuses a shrink and follows a
  grow (`:326-347`), and reads `SHRINK` with the size to skip its `SIGBUS` trap
  (`:382-387`). It bakes in the compositor's read-write map, which no client
  can change. Chirality refuses nothing here: the compositor is a fixed peer,
  so its map is a constraint on the window kind, and it transfers as one.
- **systemd memfd-util** (`SDMEMFDUTIL`, `v258.9`, FD-209). Two constructors:
  `memfd_new_full` (`:37`) makes an unsealed memfd, and `memfd_new_and_seal`
  (`:126-147`) makes one with `MFD_ALLOW_SEALING` (`:135`), writes it and seals
  `SEAL|SHRINK|GROW|WRITE` (`:147`, `:91-93`) before the descriptor leaves the
  function. journald demands that set before it maps (`:104`). So systemd
  chooses the seal set by which constructor is called, and seals inside it:
  (c)'s structure, with the kind held in the caller's head because C has no
  type for it. It bakes in `WRITE`, a parcel final when sent; chirality's
  creator keeps writing, so its sealed kind takes `FUTURE_WRITE` (SN-02), and
  that assumption does not transfer. The choice at creation does.
- **Smithay** (niri's compositor), `src/wayland/shm/pool.rs:262-268` at
  `7ff0ede4`, read by the audit and **unpinned**. It maps the same way as
  libwayland by the audit's reading. Not leaned on: libwayland alone forces the
  window kind's seal set. Its pin stays `SN4`'s owed research.

No surveyed system adds a write seal to a descriptor after it has left its
creator, which is (b) and (e).

## 5. The verdict

**`DISSOLVED` to (c).** Two kinds of pool, the seal set fixed by the creating
crossing and carried in the pool's type. Only the kind a shrednet receiver maps
carries the write seal: 23 after the creator's map, SN-02's word and order
unchanged. The window kind carries neither write bit and no `GROW`. The receiver
re-reads the seals at run time whatever the creator's type says.

| eliminated | by |
|---|---|
| (a) | §Proper or not at all, step 1: the window kind deferred behind a regression of every built caller |
| (b) | P1, Q3 and Q4: a writable map or a `SEAL` made before the later crossing survives it; SN-02's (Q) |
| (b′) | P2 and P6: the deferred choice serves nothing creation cannot, at the typestate cost SN-02 refused |
| (d) | P2: the kind out of the type; P5: one witness |
| (e) | P1 and P3, as (b): the send acts on a file whose prior holders it cannot see (Q3, Q4) |

## 6. What it leaves open

The re-design of `SN4` takes these, under its own shape test:

- **The form.** An index on `Pool`, the in-tree precedent for a guarantee fixed
  at creation (`SN1`'s `CryptoForm`, `docs/arcs/shrednet-arc.md:169`; `E212`'s
  `TagLen`, `docs/elements/ledger.md:483`), or a second porttype. `SN4` §4
  rejected Shape C's index for re-typing `E120` and `E122` while forbidding
  nothing; that weighing is redone now the index forbids something. Names under
  `SN41`.
- **Which kind is unmarked**, and so which built callers change.
- **The window kind's seal set** beyond the forced bits: `SHRINK` and `SEAL`
  admitted (Q2) and the most hardened, and with them the creator's `fallocate`,
  since libwayland skips its `SIGBUS` trap for a `SHRINK`-sealed pool
  (`WLSHMC:386-387`, `:736-737`) and a hole would then reach the compositor
  under strict overcommit (`LXSHMEMC:198-199`). A grown region's allocation is
  `W3`'s.
- **Whether the `Fd` carries the kind.** `PoolR`'s `Fd` is a plain linear field
  (`lib/ports/pool.port:15`), and `sock-send-fd` takes any `Fd`. A misrouted
  hand-off is refused at check only if the kind reaches the `Fd` or the
  hand-off takes the pool; otherwise it fails closed at the peer (§2, P4).
  `SN5`'s and `native-window`'s hand-off rows read the answer.
- `SN4` §4's creator, Shape D's rejection, §6's mint packet and the gate's rows
  for the window kind, rewritten by the re-run.

## 7. The adversarial check, 2026-11-18: holds

Run under `.planning/protocol/reconcile.md` §What keeps a dissolution honest,
at `bf784061`, on this note and `records/author-calls.md:794`. Verdict:
**holds**. No eliminated option revives and no unlisted option beats (c). Two
lines of the derivation were stronger than the tree: (a)'s reason and (b′)'s
cost, corrected below; neither elimination moves. Probes ran 2026-11-18 on
kernel 6.12.109, `vm.memfd_noexec` 0, under `tools/contain/contain.sh -m 256
-t 30`: §1's script re-run unchanged, and a second script,
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/q19-check.py`,
outside the repo.

| probe | what ran | result |
|---|---|---|
| Q1 to Q4 | §1's script, read and re-run | as §1: seals 55, the compositor's map and the grow `EPERM`; seals 35, map and grow succeed, a later `FUTURE_WRITE` `EPERM`; the peer writes `PEER` after the seal and the creator reads it; the peer's `SEAL` first makes the add of 23 `EPERM` |
| C1 | Q3 across a process boundary: the `Fd` crosses by `SCM_RIGHTS` to a forked receiver, which maps the received descriptor read-write itself; then the creator adds 23 | seals 55; the receiver writes `PEER` through its earlier map and the creator reads it; the receiver's new read-write map `EPERM`; its `MADV_REMOVE` through the earlier map `EPERM` |
| C2 | (c)'s sealed kind: 23 added after the creator's map, then a holder reopens the file read-write and maps it | the new map `EPERM`; the creator writes `MINE` through its map; its `MADV_REMOVE` `EPERM` |

C1 measures §1's claim from a real second process, where Q3 reopened the file
in one. It also bounds what (b) loses: the earlier writer keeps writing and
cannot punch, since the punch path tests the inode's seals (`LXSHMEMC:3485`).
So (b) breaks one writer per pool (`SN4` §1) and leaves SN-02's memory safety
standing, which is what §2 P1 claims.

| attempt | result |
|---|---|
| (a) against its stated reason | §0, §5 and the row say (a) regresses every built window caller. No window path runs today: `sock-send-fd` has no lowering (`lib/lowering/tal/crossing-wraps.chiral`, zero hits), so `prog/demo/wl-client.chiral:201` does not lower and no pool reaches a compositor (`docs/arcs/native-window-arc.md:57`, `:108-113`; `docs/arcs/concurrency-arc.md:58`), and the built `pool-create` makes its memfd with flags 0 and no seal (`lib/lowering/tal/sys.chiral:1183`). The reason is corrected: (a) breaks no running path. It stays out on §Proper or not at all as written. Its creator would be wrong by construction for every window caller the tree holds (`wl-client.chiral:200-203`, `tomodachi.chiral:19`, `node-render.chiral:13`, `sprites.chiral:66`), each of whose pools a later row must replace, which is the interim the rule names. A proper and smaller piece needs nothing replaced later and a reason the full scope cannot be taken now; Q2 shows the window kind's seal set works today, so there is none |
| (a) by a compositor that maps read-only | The window kind is forced if any stock compositor maps a client pool read-write. libwayland's `wl_shm` does, with no fallback (`WLSHMC:398-404`), and native-window requirement 1 is a stock compositor (`docs/arcs/native-window-arc.md:41-42`). A compositor that maps read-only, if one exists, revives nothing; none was surveyed |
| (b′) on a use creation cannot serve | Three candidates. A size fixed after creation: every shrednet pool size is a per-medium constant (`docs/arcs/shrednet-arc.md:176`), and no row grows a receiver-mapped pool. A window pool later sent to a receiver: the compositor's map predates the seal and keeps writing (C1), so that conversion is unsafe and no typestate should admit it. A writer that cannot create its own pool and is handed one, a broker's case: no row or profile denies `memfd_create` to a writer, and if one did, its pool is a third kind chosen at creation by the broker, which is (c)'s rule, and leaves the two kinds alone. P6 still removes (b′) |
| (b′) on its cost | §2 calls the typestate over `E122` the cost SN-02 refused. `concurrency/CC4` already rosters a typestate on `Pool` once its `Fd` moves, lent at commit and writable after release (`docs/arcs/concurrency-arc.md:151`), so that cost is coming for the window path anyway. The cost leg is weakened. The elimination rests on the use leg, which holds |
| (b) and (e) by linearity | Linear `Fd` and pool make the creator's process the only holder until the first send, so a peer's earlier map needs a send before the seal. Nothing orders the seal before every send: `sock-send-fd` takes any `Fd` (`lib/ports/sock.port:68`), and the raw `mmap` takes any descriptor (`lib/ports/process.port:16`, closed only by the unbuilt `concurrency/CC5`). Ordering them is (b′). A send crossing that seals only the `Fd`s a shrednet hand-off sends needs the kind in the type to tell them apart, which is (c) with the seal moved later, also (b′) |
| (d) and P5 read too strongly | P5 keeps one source of truth where the thing is provable and the type is the proof (`PRINCIPLES.md:156-157`). The seal set is provable inside the creating body, so P5 puts it in the type, which is P2's ground; across the process the receiver's kernel read is the second witness under every option. (d) falls on P5's provable clause and on P2; "one witness" in §2 says it loosely |
| an option nobody listed: a private pool | `grid-new` (`lib/protocol/grid.chiral:155-160`) makes a pool and closes its `Fd` at once, so it reaches no peer. Either kind serves it, since `FUTURE_WRITE` spares the creator's map and `pool-write` copies into that map (`lib/lowering/tal/sys.chiral:1383`). It adds no seal set and moves no option. ⚑ It is a built caller §6's "which kind is unmarked" did not count |
| an option nobody listed: a seal set without a write bit, the receiver trusting the creator | SN-02 rules that only a write seal stops a punch (`records/shrednet.md:26-33`), a standing constraint; it is closed upstream of this fork |
| the citations | `LXFGETSEALS:45`, `:48`, `:165-166`; `LXMEMFDC:375-376`; `WLSHMC:326-347`, `:382-387`, `:398-404`, `:665`, `:736-737`; `SDMEMFDUTIL:37`, `:91-93`, `:104`, `:126-147`; `PRINCIPLES.md:24-29`, `:52-57`, `:85`, `:124-128`, `:140`, `:153-158`, `:223`, `:236`; `records/author-calls.md:605`, `:612`; `SN4`'s Shape D line (`docs/arcs/parts/shrednet-SN4.md:318`): each says what the note quotes it for |

Left open by the check, for §6's re-design: ⚑ `grid-new`'s pool is a built caller of
`pool-create` that the re-design's "which kind is unmarked" places; ⚑
`concurrency/CC4`'s typestate on `Pool` lands on a tree with two kinds and
names which it covers; the date of `SN4`'s
audit, 2026-11-19 in `SN4` and §0, falls after this derivation and is
`SN4`'s to correct.
