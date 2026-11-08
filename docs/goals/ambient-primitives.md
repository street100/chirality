---
node: goal-ambient-primitives
layer: navigation
related: [goals/README, status-ledger, bug-classes, decisions/decision-effect-facets, arcs/sys-face-arc, arcs/tool-authority-arc, arcs/crypto-primitives-arc, arcs/key-custody-arc, records/author-calls, index]
status: current
updated: 2026-11-08
---

# Goal: every fact a program reads from outside itself has one typed home that nobody wraps

## The claim, and where the project makes it

This goal is the author's stated ambition, given in session on 2026-11-08 for
the clock and widened the same day to the class the clock opens. The author's
words on the clock: *"i want the primitive clock to be like an actually secured
and sensical thing that is convenient enough that nobody writes another wrapper,
they just use it to get clock info and it's great."* The words, the targets and
the nine rows are carried in `.planning/AMBIENT-PRIMITIVES-ASK.md`, which is the
agent tier and is cited here as the record of the direction, not as authority.

Text already in the tree points the same way:

- `lib/ports/clock.port:10-13` puts `Env` beside `Clock` and `Timer` because it
  is the same shape, *"an ambient reader reified as a linear cap whose every
  read threads the cap back"*, and names this registry as the one to rename
  *"if a fourth ambient-reader cap ever lands"*. The class was foreseen; this
  goal states it.
- [[decisions/decision-effect-facets]] `:20-24` and `:41-49`, read through
  [[bug-classes]] `:278` (P1.e): the clock and the environment become porttypes
  the profile hands to `main`.
- [[bug-classes]] `:67` holds *ambient authority through globals or
  environment* as part covered: `Env` is a linear capability, path naming and
  raw-`I64` descriptor crossings are still ambient.
- [[records/author-calls]] `:754`, unreviewed: how a `Clock` is obtained. Every
  row here meets the same question, and it is answered there.

**Why it is not a neighbour's.** [[arcs/sys-face-arc]] `SF4` lowers the five
time and environment externs: a routing row per crossing, under
[[goals/self-hosting]]. That is the floor this goal stands on, not the goal; a
lowered `clock_gettime` that every caller re-wraps is the state this goal
closes. [[goals/enforcement]] carries P1.e as a check that authority arrives as
a parameter; it claims nothing about what the value is or whether a consumer
can use it without a wrapper. [[arcs/tool-authority-arc]] `TA9` and the
crypto-primitives randomness rows (`:688` to `:690` in [[records/author-calls]])
own the authority and the generator; this goal owns the read's typed shape and
its convenience. [[goals/key-custody]] (`KC43`, `KC73`) and E285's timing model
consume the clock and are its first consumers, not its owners.

## What done means

Each primitive is done when three things hold, and each condition below is
those three for one primitive: the read is impure once, at a crossing with a
lowering row; the value it returns is typed, carrying its trust state where
that is the content and refusing misuse at the type where that is the content;
and no file under `prog/` wraps it. The third is observed by a census over
`prog/` for a def whose body is one of these crossings and nothing else, run as
a gate, which exists for none of the nine today.

1. **The clock.** One read returns one record: the wall instant as signed
   seconds from 0001-01-01T00:00:00 UTC proleptic Gregorian with year 0 as 1 BC
   (the Unix second plus 62,135,596,800), a nanosecond fraction refined to
   0 ≤ n < 10⁹, a monotonic reading in nanoseconds, the kernel's error bound
   and a closed sync state. Over it, a fixed-day hinge, calendars as typed
   views, zones over pinned tzdata, spans for timelines, rendering last.
   Observed by: a gate reading the crossing beside `date +%s` that agrees to
   the second, a round trip from instant to fixed day to Gregorian and Julian
   dates and back across year 0, a refused program that adds a `Period` to an
   instant, and the `prog/` census at zero. **Unopened, and it holds no arc
   file;** the arc is the next run.
2. **Randomness.** One read of the kernel generator that says what it drew
   from and whether it was seeded, and refuses or marks a virtual machine with
   no generation id. Observed by: a gate on the record's seeded state and the
   census. **Unopened, and it holds no arc file.** `:688` to `:690` stand on it.
3. **Environment and identity.** One capability sheet for environment
   variables, user and group ids, hostname, process id, the executable's path
   and the working directory, every read threading the cap back as `env-view`
   does. Observed by: each read lowered and gated, and the census. **Unopened,
   and it holds no arc file.**
4. **Paths.** A typed path: normalization as a rule, relative and absolute as
   distinct types, a traversal outside a named root refused at the type.
   Observed by: refused programs for each misuse and `open-ro` taking the type
   in place of `Str`. **Unopened, and it holds no arc file.**
5. **Text.** Bytes as text under a declared encoding and profile, over pinned
   Unicode data, encoding at the seam. Observed by: the seam E196 built
   carrying the profile, and the census. **Unopened, and it holds no arc file.**
   `:559` stands on it.
6. **Network addresses and names.** Typed IPv4, IPv6, port, URL and hostname
   values the sockets floor takes in place of bare integers and strings.
   Observed by: the sockets floor's signatures and refused programs.
   **Unopened, and it holds no arc file.**
7. **Quantities and units.** A quantity typed by its unit, so a byte count
   added to a nanosecond is refused. Observed by: that refusal, and E285's
   model module and the cost grade reading units through the type in place of
   comments. **Unopened, and it holds no arc file.**
8. **Machine topology.** One read of cpu count, memory total, page size, cache
   line and the cgroup limits a run sits under. Observed by: the timing model
   and the test wrapper both keying on it, and `tools/contain/contain.sh` no
   longer reading `/proc/meminfo` itself. **Unopened, and it holds no arc file.**
9. **Locale and language.** Number and date formatting, collation and message
   language, rendered over row 5. Observed by: a rendering gate over pinned
   locale data. **Unopened, and it holds no arc file;** it follows condition 5.

The order is the author's. The ask puts the two whose trust state is the
content, the clock and randomness, first.

## Arcs

None open. Condition 1's arc is opened by the next run; the other eight are
unopened and hold no arc file, which is the scheduling hole and not the
standing-gate shape: no rule maintains any of them.

This section carries no element rows and no roster.

## State

2026-11-08. Stated, unbuilt. [[status-ledger]] holds no row for any of the
nine as a typed home. What exists is the floor under two of them: `clock.port`
declares `Clock`, `Timer` and `Env` with `time-mono` in milliseconds, and
[[arcs/sys-face-arc]] `SF4` records `nb-sys-clock-gettime` (nr 228) and
`nb-sys-nanosleep` (nr 35) folded into `sys-lib` and bound by no routing row,
so `time-mono` lowers nowhere. `env-open`, `env-view` and `env-close` have no
floor. No consumer under `prog/` reads a clock or the environment through a
type today.

## Honest limits

- **No wall clock exists.** `clock.port:8` refuses one on purpose
  (*"CLOCK_REALTIME is B-untrusted time"*). Condition 1 reverses that by
  carrying the trust state in the value instead of refusing the read, and the
  reversal is the author's direction of 2026-11-08, not yet a decision file.
- **Acquisition is open.** No program can hold a `Clock`, `Timer` or `Env`:
  they are linear capabilities with no constructor and no crossing that lowers.
  `:754` decides between minting from `Unit` and handing the cap to the entry,
  and every condition here waits on it.
- **The census does not exist.** "Nobody wraps it" is observed by a gate that
  is not written for any row, so today the third clause of every condition is
  unobservable.
- **Leap seconds and TAI sit outside.** Condition 1 is UTC-second aligned and
  reads no `CLOCK_TAI`, which returned UTC mislabelled on this sandbox
  (offset 0, measured 2026-11-08 by the session that wrote the ask). A pure TAI
  conversion over the IERS table is outside the primitive, and its pin is owed.
- **Eight of nine rows have no shape beyond one line each.** The ask's §2
  table is the whole of their design today.
