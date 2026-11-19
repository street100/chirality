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
raised and blocked on. The adversarial check the protocol requires has not run;
it is the next serial dispatch on this note. The author keeps a veto. Outside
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
