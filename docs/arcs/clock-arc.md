---
node: arc-clock
layer: navigation
related: [arcs/README, goals/ambient-primitives, arcs/sys-face-arc, arcs/key-custody-arc, arcs/concurrency-arc, arcs/checker-core-arc, banks/port, banks/capability, banks/attack-position, records/author-calls, status-ledger, index]
status: current
updated: 2026-11-08
---

# Arc: the clock

- goals: [[goals/ambient-primitives]], condition 1: "**The clock.** One read
  returns one record: the wall instant as signed seconds from
  0001-01-01T00:00:00 UTC proleptic Gregorian with year 0 as 1 BC (the Unix
  second plus 62,135,596,800), a nanosecond fraction refined to 0 ≤ n < 10⁹, a
  monotonic reading in nanoseconds, the kernel's error bound and a closed sync
  state. Over it, a fixed-day hinge, calendars as typed views, zones over pinned
  tzdata, spans for timelines, rendering last."
- reserved element block: **none**. Rows carry arc-local ids `TI1` and up, per
  [[decisions/decision-work-ids]], and map to an element or to `unminted`. The
  letter is `TI` because `CL`, `CK` and `TM` are spelled already (the queue's
  `CL` rows, [[arcs/checker-core-arc]], [[arcs/terminal-arc]]); `TI` occurs
  nowhere under `docs/` or `records/`, measured 2026-11-08.
- build-state authority: [[status-ledger]]
- checklist: none. No `records/` file holds this arc's history yet.

Opened 2026-11-08 from the author's direction carried in
`.planning/AMBIENT-PRIMITIVES-ASK.md` §1, whose targets §1.3 orders and whose
§1.5 says what this is not: not a second number line for BC, not a wall clock
that refuses to answer when unsynchronized, not `CLOCK_TAI`, not a wrapper in
any `prog/`.

## Why this arc exists

The condition asks for one read that every consumer takes as it is: an instant
on a signed day count that runs through year 0, a monotonic reading for
durations, and the trust state of the wall reading carried in the value rather
than decided by refusing it. Over that read sit the calendar machinery a
timeline needs, each a pure view the checker has already proved well-formed.

It holds when a program reads the clock once and gets an instant that agrees
with the host to the second, converts it to a dated value in a named calendar
and back without loss across year 0, places it in a named zone under a pinned
rule set, states a historical span at its grain, and renders all of it; when the
misuses (a calendar period added to an instant, a zoneless local time used as an
instant, month 13) are refused at the type; and when no file under `prog/` wraps
any of it.

## What the tree already holds

Measured 2026-11-08, bank first. [[banks/port]] holds a crossing as a typed
membrane point with a lowering row; [[banks/capability]] holds authority as the
ports held. Neither names a clock beyond `clock.port`.

| group | what exists today | where | rung |
|---|---|---|---|
| crossing | `Clock`, `Timer`, `Env` porttypes; `time-mono` returning milliseconds in `TimeR`, `sleep-ms`; the header refuses a wall clock (*"CLOCK_REALTIME is B-untrusted time"*) | `lib/ports/clock.port:8`, `:17-24` | DESIGNED |
| crossing | `nb-sys-clock-gettime`, a built floor over syscall 228, with its manifest row | `lib/lowering/tal/sys.chiral:219-228`, `lib/lowering/tal/target-linux.manifest:42` | IMPLEMENTED |
| crossing | `nb-now-ms`, `CLOCK_MONOTONIC` in milliseconds over that floor, reached only by the bounded runner's deadlines | `lib/lowering/tal/sys.chiral:1377-1393`, called at `:1497` and `:2619` | IMPLEMENTED, internal |
| crossing | `time-mono` routes to no floor: [[arcs/sys-face-arc]] `SF4` records the two time externs as a join, bound by no routing row | `docs/arcs/sys-face-arc.md:181` | unrouted |
| crossing | `adjtimex` (syscall 159): no manifest row, no floor | absent from `lib/lowering/tal/target-linux.manifest` | none |
| crossing | acquisition: no program can hold a `Clock`; `:754` decides minting from `Unit` against handing it to the entry | [[records/author-calls]] `:754` | open, unreviewed |
| calendar | none. No Gregorian, Julian, fixed-day or leap-year code under `lib/` or `prog/` (searched for `gregorian`, `julian`, `leap-year`, `days-in-month`, `fixed-day`) | | none |
| types | refinements over `I64` with a constant or a bare in-scope variable bound, path-sensitive, so `frac` and month can be typed now; a bound that is an expression (day ≤ the month's length in that year) is not reached | [[status-ledger]] `:224`, E275, E286 queued | IMPLEMENTED for constants |
| consumers | the supervisor reads `time-mono`; scriba's file look formats a modified time as *"raw epoch until DateTime lands"*, the wrapper this arc forbids, waiting | `lib/runtime/supervisor.chiral:117`, `prog/scriba/flook.chiral:220` | written, unreached |
| consumers | E285's timing model, steps 2 and 4, and `records/concurrency.md` CN-04's scheduler wait on a monotonic read; [[arcs/key-custody-arc]] `KC43` and `KC73` consume trusted wall time (a high-water mark, a clock set only through the ceremony) | `docs/elements/specs/E285-timing-model-SPEC.md`, `docs/arcs/key-custody-arc.md:324`, `:497` | specced or open |
| pins | none for tzdata, EDTF, the IERS table or the calendar algorithms; `tools/xlat/xlat.sh` is the tool that pins them | `tools/xlat/xlat.sh` | tool built |

## What is missing, and its structure

Six groups, in dependency order:

1. **The crossing** owns the one read: wall instant, fraction, monotonic
   reading, error bound, sync state, and the held last instant that detects a
   backwards step. It needs a routing row for `clock_gettime` on two clocks, a
   new floor and manifest row for `adjtimex`, and `:754`'s answer.
2. **The hinge** owns `FixedDay` and the total conversions between an instant
   and a day count, floor division throughout.
3. **Calendars** own dated values in a named calendar (Gregorian and Julian
   first, ISO week next), the refined fields, and the distinction between an
   exact `Duration` and a calendar `Period`.
4. **Zones** own a local time against a named zone, over a pinned and versioned
   tz database compiled into a data module.
5. **Spans** own a date at a grain with history's qualifiers (approximate,
   uncertain, open-ended) and intervals, translated from EDTF.
6. **Rendering** owns display, with BC as the rendering of a negative
   astronomical year, over values already proved well-formed.

The census and the consumers sit across all six: the gate that no file under
`prog/` wraps any of it, and the three consumers moved onto the types.

**Edges against that order.**

- **The pure groups do not wait on the crossing.** Groups 2 to 6 are pure
  functions over an `I64` and need no clock to be built or gated; only a
  consumer that reads the time waits on group 1, and group 1 waits on `:754`,
  an author call. So the order is a dependency order and not a schedule: the
  hinge and the calendars can be designed and built while acquisition is open.
- **A consumer constrains the crossing.** `KC43`'s high-water mark and
  `KC73`'s ceremony-only clock set decide what `sync` must distinguish and what
  a backwards step does to the held instant. Group 1's design reads
  [[arcs/key-custody-arc]] before it fixes the sum, rather than the custody arc
  adapting afterwards.
- **The checker bounds the calendar types.** A day refined to the month's
  length in that year is a bound by an expression, which the refinement rung
  does not reach ([[status-ledger]] `:224`). Group 3's design either binds the
  length to a variable first, which the rung does reach, or names the
  [[arcs/checker-core-arc]] row it waits on. Which one is the design's call.
- **Zones need a pin before a design.** Group 4 cannot be designed against an
  unpinned tz database; its `research` row runs first, and so do EDTF's for
  group 5 and the calendar algorithms' for groups 2 and 3, read under the
  inspiration policy at [[records/author-calls]] `:744` and never copied.

## REQUIREMENTS

Done when all six hold.

1. **The crossing answers once, with its trust state.** One read returns `at`,
   `frac`, `mono`, `err` and `sync`. Observed by a native gate: `at` agrees with
   the host's `date +%s` to the second, `frac` is in range by its type, `mono`
   never decreases over a run of reads, `err` is the `adjtimex` maximum error,
   and a held instant later than the host's reading yields `sync` stepped with
   `at` unchanged.
2. **Instants, fixed days and calendar dates convert totally across year 0.**
   Observed by a gate over anchors and round trips: fixed day 1 is Monday
   1 January year 1 Gregorian and 3 January year 1 Julian, the Unix epoch is
   fixed day 719,163, year 0 and negative years round trip through both
   calendars, and every instant in a sampled range returns to itself.
3. **The misuses are refused at the type.** Observed by reject fixtures, each
   refused with its diagnostic: a `Period` added to an instant, a zoneless
   local time used as an instant, a month of 13 and a day past its month's
   length.
4. **Zones follow a pinned rule set.** Observed by a gate: the tz data module
   names its pinned release, and conversions for named zones agree with the
   reference `zdump` output on sampled instants that include transitions.
5. **Spans and rendering round trip.** Observed by a gate: EDTF level 0 and
   level 1 strings from the published examples parse to spans and render back
   identical, and a negative astronomical year renders as BC.
6. **Nobody wraps it.** Observed by a census gate over `prog/` that fails on a
   def whose body is a clock crossing or a calendar conversion and nothing else,
   reading zero, with `supervisor.chiral` and `flook.chiral` on the types.

## Roster

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `clock/TI1` | the crossing record: one read returning `at` (signed seconds from 0001-01-01 UTC), `frac` (refined nanoseconds), `mono` (nanoseconds, the clock the design picks between `CLOCK_MONOTONIC` and `CLOCK_BOOTTIME`), `err` (from `adjtimex`) and `sync` (synchronized, free-running, stepped), with the held last instant; routes `clock_gettime` on both clocks, adds the `adjtimex` floor. Waits on `:754` for acquisition | crossing | port | connect | 1 | open | unminted |
| `clock/TI2` | `sleep-ms` and the monotonic read routed to their floors, so the supervisor and CN-04's scheduler read time through `Timer` and the record ⚑ **2026-11-19, consumer registered from 5ac3cc62:** `E359`'s admission term reads `time-mono` in the run cell's supervisor, which has no native lowering until this row lands | crossing | port | connect | 1, 6 | open | unminted |
| `clock/TI3` | `FixedDay`, a signed day count with day 1 Monday 1 January year 1, and the total conversions instant to fixed day to instant, floor division throughout | hinge | primitive | new | 2 | designed | unminted |
| `clock/TI4` | Gregorian and Julian dates as values in a named calendar, month and day refined, converted through `FixedDay` | calendar | primitive | new | 2, 3 | designed | unminted |
| `clock/TI5` | `Duration` (exact seconds and nanoseconds) and `Period` (calendar units) as distinct types: a `Duration` moves an instant, a `Period` moves a date in its calendar, and a `Period` on an instant is refused | calendar | law | new | 3 | open | unminted |
| `clock/TI6` | the ISO week date as a third calendar view over `FixedDay` | calendar | primitive | new | 2 | designed | unminted |
| `clock/TI7` | the tz database, pinned by release and compiled into a data module by a tool that reads the pinned source | zones | tool | new | 4 | open | unminted |
| `clock/TI8` | a local time against a named zone, and the conversions instant to zoned time and back over `TI7`'s rules; a zoneless local time is a distinct type and is not an instant | zones | law | new | 3, 4 | open | unminted |
| `clock/TI9` | spans: a date at a grain (year, month, day, second) with approximate, uncertain and open-ended qualifiers, and intervals between two, translated from EDTF level 0 and level 1 | spans | primitive | new | 5 | open | unminted |
| `clock/TI10` | rendering: ISO 8601 for instants, dates and zoned times, EDTF for spans, and BC as the rendering of a negative astronomical year | rendering | primitive | new | 5 | open | unminted |
| `clock/TI11` | the census gate over `prog/`: a def whose body is one clock crossing or one conversion and nothing else fails it | census | tool | new | 6 | open | unminted |
| `clock/TI12` | the consumers moved onto the types: `supervisor.chiral:117` reads the record, `flook.chiral:220`'s modified time renders through `TI10`, E285's steps read `mono` | census | port | connect | 6 | open | unminted |

The local id and its `E#` stay paired for the life of the row, which is the
invariant [[decisions/decision-work-ids]] carries.

### Coverage

Every requirement is served: 1 by `TI1` and `TI2`; 2 by `TI3`, `TI4` and
`TI6`; 3 by `TI4`, `TI5` and `TI8`; 4 by `TI7` and `TI8`; 5 by `TI9` and
`TI10`; 6 by `TI2`, `TI11` and `TI12`. Every row names at least one
requirement. Origins against the table above: `TI1` and `TI2` are `connect`
because the `clock_gettime` and `nanosleep` floors are built and unrouted, with
`TI1` adding one new floor, `adjtimex`, inside its row; `TI3` to `TI11` are
`new` because the calendar group holds nothing; `TI12` is `connect` because
both consumers are written and wait on the types.

## Resume state

**Where a session picks up.** The pins, as `research` rows: the calendar
algorithms (read against, under `:744`) for `TI3` and `TI4`, then
`element-design` on `TI3`, which waits on nothing. `TI1`'s design reads
[[arcs/key-custody-arc]] `KC43` and `KC73` first and runs the attack-position
sweep ([[banks/attack-position]]) for an exposed wall reading.

**What blocks the arc.** `:754`, acquisition, blocks `TI1`, `TI2` and `TI12`.
Nothing blocks `TI3` to `TI11`.
