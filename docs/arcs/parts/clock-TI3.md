---
row: clock/TI3
arc: clock
title: `FixedDay`, a signed day count with day 1 Monday 1 January year 1, and the total conversions instant to fixed day to instant, floor division throughout
kind: primitive
origin: new
req: 2
status: draft
updated: 2026-11-08
---

# clock/TI3: `FixedDay`, a signed day count with day 1 Monday 1 January year 1, and the total conversions instant to fixed day to instant, floor division throughout

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** an instant (signed seconds from 0001-01-01T00:00:00 UTC with a
  nanosecond fraction) and a fixed day (a signed day count, day 1 being Monday
  1 January year 1 Gregorian) exist as types, and an instant converts to its day
  and time of day and back with no loss, for every instant the type admits,
  year 0 and negative years included.
- **Serves:** requirement 2 of [[arcs/clock-arc]], "Instants, fixed days and
  calendar dates convert totally across year 0", whose observation includes
  "the Unix epoch is fixed day 719,163 … and every instant in a sampled range
  returns to itself".
- **Goal:** [[goals/ambient-primitives]], condition 1.

## 2. What the tree holds

Measured 2026-11-08.

- **Bank:** [[banks/time]], opened by this run because no bank named the
  concept. This row is its Shard 2. Shard 1 (the crossing, `clock/TI1`) will
  produce an instant; Shard 3 (calendars, `TI4` to `TI6`) consumes the fixed
  day. Cross-cut C4 holds the seconds-against-days distinction until
  [[goals/ambient-primitives]] condition 7 (units) exists.
- **Position.** This row builds, formats, parses, frees, indexes and crosses
  nothing ([[banks/attack-position]] §2 lists those eight positions); it is pure
  arithmetic over values already in range. No sweep applies. Integer overflow is
  answered by the ranges in §4, not by a position.

| what exists | where | rung | reached by |
|---|---|---|---|
| Euclidean division and modulus: `/` and `%` floor for a positive divisor, whether the divisor is the literal 2, the literal 3, the literal 146097 or a value known only at run time. Measured by a probe exiting 200 minus the sum of seven bits, one per case set when the result was the floor; it exited 73, every bit set | `records/probes/clock-TI3-floor-division.prog`; the pin `lib/lowering/tal/spec.chiral:86` (*"div (Euclidean / SMT-LIB, the pin the floor obeys)"*) | IMPLEMENTED | every `/` and `%` |
| refinement types over `I64` with constant bounds, a 19-digit and a negative literal accepted as bounds, checked at a constructor's field: a probe with fields refined to ±10¹⁴ and ±8.64×10¹⁸ compiled and ran to the value Python computes (13), and the same constructor applied to a bare `I64` was refused with `load: cannot prove refinement` | `records/probes/clock-TI3-range-guard.prog`, `records/probes/clock-TI3-range-refused.prog`; [[status-ledger]], the refinement-types row; spelling `(refine I64 (>= 0) (< 64))` at `tools/test/samples/punch/runs_entry_refinement_trusted.prog` | IMPLEMENTED | every refined field |
| guard narrowing: nested `case` on `<=i` comparisons proves a computed value into a refined field (the probe's `day-of`); a guard under `and` does not narrow (`checker-core/CK38`) | [[status-ledger]], the refinement-types row; `docs/arcs/checker-core-arc.md:656` | IMPLEMENTED for nested guards | the guards in §4 |
| no arithmetic transfer function: `+ - * /` and `%` propagate no range, owned by `E41` | `docs/arcs/checker-core-arc.md:354-358`; `docs/elements/catalog.md:171` (`E41`, design) | design | nothing |
| no type alias: no `(def … (type 0) …)` in `lib/prelude/` | searched 2026-11-08 | none | |
| no instant, day count or calendar type anywhere under `lib/` or `prog/` | [[arcs/clock-arc]] §3, the calendar group | none | |
| the algorithms: `days_from_civil` and `civil_from_days`, exact over year 0 and negative years to overflow, public domain; R.D. 1 is 1 January year 1 Gregorian and Julian 1 January year 1 is R.D. −1; Reingold and Dershowitz's code under Apache-2.0 | [[records/findings]] FD-176 | pinned | `TI3`, `TI4` |
| a consumer waiting: `prog/scriba/flook.chiral:220`, *"Stub — returns raw epoch until DateTime lands"* | `prog/scriba/flook.chiral:220` | written | nothing |

**Prior art.** FD-176 pins how published code meets the arithmetic: Hinnant
counts days from 1970-01-01 as a bare `Int` and Reingold and Dershowitz's fixed
date is a bare integer, both total under floor division, neither a distinct
type. No pinned source records how a typed date library separates an instant, a
day count and a duration as types; that research is owed before `TI5` is
designed (`java.time`, Rust `chrono`, Haskell `time` are the candidates), and
it does not bear on this row's shape, which §4 settles on the tree's own
measurements.

## 3. The delta

Three types and five functions, none of which exists:

- `Instant`: seconds and a refined nanosecond fraction.
- `FixedDay`: a refined day count.
- `DayTime`: a fixed day, a refined second of the day and the fraction.
- `instant-day`, `instant-split`, `day-time-instant`, `day-start`, and
  `day-of-week`, with the Unix-epoch constant.

The floor division and the refinement machinery they need are built (§2). What
is not built is a way for the checker to see that `at / 86400 + 1` lands in the
day range, so each computed value reaches its field through a guard.

**Verdict:** a real delta.

## 4. The shapes

The ranges are derived once and every shape uses them. With seconds refined to
−8,640,000,000,000,000,000 ≤ `at` ≤ 8,639,999,999,999,999,999 (±10¹⁴ days of
seconds), `floor(at / 86400)` lies in −10¹⁴ to 10¹⁴ − 1, so the day
`floor(at / 86400) + 1` lies in −99,999,999,999,999 to 100,000,000,000,000. The
start of the last day, `(10¹⁴ − 1) × 86400`, and the start of the first,
`−10¹⁴ × 86400`, are both inside `at`'s range, so day to instant cannot
overflow. That is ±273.8 billion years each side of year 1, the round bound
that keeps every product in `I64` (2⁶³ − 1 is 9.22×10¹⁸).

### Shape A: bare integers, as the pinned algorithms have them
- **Form:** `fixed-from-seconds : (-> I64 I64)`, `seconds-from-fixed`, with the
  fraction a second `I64` where it is carried at all.
- **Costs:** nothing beyond the arithmetic; no allocation per value.
- **Forbids:** nothing. A day count passes where seconds are wanted, a fraction
  of 2×10⁹ is accepted, and a day count far enough out wraps on the way back
  with no refusal. The goal's condition 1 asks for the fraction refined, and
  requirement 3 for misuse refused at the type, so this shape fails both.

### Shape B: nominal types with refined fields, guards at the computed seams
- **Form:** in a new module `lib/time/instant.chiral`:
  - `(data Instant () (instant (at (refine I64 (>= -8640000000000000000) (<= 8639999999999999999))) (ns (refine I64 (>= 0) (< 1000000000)))))`
  - `(data FixedDay () (fixed-day (d (refine I64 (>= -99999999999999) (<= 100000000000000)))))`
  - `(data DayTime () (day-time (day FixedDay) (sod (refine I64 (>= 0) (< 86400))) (ns (refine I64 (>= 0) (< 1000000000)))))`
  - `instant-split : (-> Instant DayTime)` and `day-time-instant : (-> DayTime Instant)`, mutually inverse over the whole of each type.
  - `instant-day : (-> Instant FixedDay)` and `day-start : (-> FixedDay Instant)`, the instant at 00:00:00.0 of the day.
  - `day-of-week : (-> FixedDay (refine I64 (>= 1) (<= 7)))`, ISO numbering with Monday 1, so day 1 reads 1.
  - `instant-unix-offset`, the constant 62,135,596,800, which is 719,162 days of seconds.

  Each computed value meets its refined field through nested `<=i` guards. The
  failing arm is unreachable by the derivation above and clamps to the bound.
- **Costs:** a data cell per value, and the arena frees none
  ([[banks/time]] §5). Two or three comparisons per conversion. The guards'
  dead arms are a proof the checker cannot see: until `E41` gives `/` a range,
  the derivation above stands in prose, and a gate drives the extremes through
  every function.
- **Forbids:** a fraction out of range, a day count passed as seconds or the
  reverse, and a day or instant outside the ranges, each refused at
  construction. It also forbids a second of the day equal to 86,400, which is
  the leap-second convention: a day is 86,400 seconds here, as Unix time has
  it, and leap seconds sit outside with the TAI conversion
  ([[goals/ambient-primitives]], Honest limits).

### Shape C: refined `I64`s with no nominal wrapper
- **Form:** the same ranges written as refinements on bare `I64` parameters
  and results, with no data types.
- **Costs:** no allocation. But the tree has no type alias (§2), so the range
  is restated at every signature.
- **Forbids:** out-of-range values, but not confusion between them. The day
  range sits inside the seconds range, so a refined day subtypes into a refined
  second by range inclusion (the `v-refine` subtyping, [[status-ledger]] row
  Subtyping) and passes silently where seconds are wanted. That is the misuse
  requirement 3 names.

## 5. The call

**Shape B.** It is the only shape that meets requirement 2 and requirement 3's
spirit for this row at once. A refused out-of-range fraction is goal
condition 1's own words, and the nominal types refuse the day-for-seconds
confusion that Shape C admits by subtyping. The guards are the price of `E41`
being unbuilt, and the gate in §6 carries the proof the checker cannot.

Decisions, each disposed:

1. **Epoch and day 1.** RESOLVED by [[goals/ambient-primitives]] condition 1:
   seconds from 0001-01-01T00:00:00 UTC, and day 1 is Monday 1 January year 1
   Gregorian, Reingold and Dershowitz's fixed date (FD-176).
2. **The range, ±10¹⁴ days.** RESOLVED by derivation (§4). It is the round
   bound under which every product stays in `I64`.
3. **Leap seconds.** RESOLVED by goal condition 1. The instant is the Unix
   second plus a constant, so every day is 86,400 seconds and `sod` is below
   86,400.
4. **Weekday numbering.** RESOLVED by ISO 8601's week rule (FD-176's week-date
   pins). `TI6`, the ISO week, is the consumer, and Monday 1 to Sunday 7 is its
   numbering.
5. **What the dead arm returns.** RESOLVED by the derivation. The arm is
   unreachable, and clamping to the bound keeps the function total without a
   `Maybe` that no caller could ever see as `none`.
6. **Removing the guards.** DEFERRED to `E41`, minted, which owns arithmetic
   ranges in the refinement domain.

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** one. The three types constrain each other, since `DayTime`
  holds a `FixedDay` and the conversions run between all three, so they are one
  element.
- **Band:** UNASSIGNED. [[arcs/clock-arc]] holds no band.
- **`docs/elements/catalog.md` row:**
  `| E<next> | **The instant and the fixed day**: lib/time/instant.chiral holds Instant (seconds from 0001-01-01T00:00:00 UTC refined to ±10¹⁴ days of seconds, nanoseconds refined below 10⁹), FixedDay (day 1 is Monday 1 January year 1 Gregorian, refined to ±10¹⁴) and DayTime, with instant-split and day-time-instant mutually inverse, instant-day, day-start, day-of-week (ISO, Monday 1) and the Unix offset 62,135,596,800; floor division throughout, guards at the computed seams until E41 | primitive | Reingold and Dershowitz's fixed date; Hinnant's days_from_civil (FD-176) | PAPER | clock/TI3: requirement 2 of the clock arc; flook.chiral:220 waits on a dated instant | CL |`
- **`docs/elements/ledger.md` row:**
  `| E<next> | time | design | The instant and the fixed day: a new module lib/time/instant.chiral, three data types and five functions over Euclidean division, about 120 lines and a gate fixture of about 80 | clock/TI3 | CL |`
  The track `CL` is new. Whether the mint step takes a new track letter or an
  existing one is the mint's to read in [[decisions/decision-lane-split]].
- **Size:** about 120 lines in one new module, plus a gate: a phase script and
  one fixture of about 80 lines. The gate checks:
  - the anchors: fixed day 1 is weekday 1, and the Unix epoch is day 719,163 at
    instant 62,135,596,800;
  - the round trip `day-time-instant` of `instant-split` at the two extreme
    instants, at year 0, at −1 second, at 0 and at a sampled range;
  - `day-start` at both extreme days;
  - a reject fixture constructing `Instant` with `ns` of 10⁹.

  The basis: the probe in §2 is 15 lines for one guarded constructor, and there
  are five functions with two or three guards each.
- **Every follow-on is a row:** `clock/TI4` (calendars) and `clock/TI1` (the
  crossing that produces an instant) exist in [[arcs/clock-arc]].
