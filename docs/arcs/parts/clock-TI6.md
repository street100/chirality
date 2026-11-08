---
row: clock/TI6
arc: clock
title: the ISO week date as a third calendar view over `FixedDay`
kind: primitive
origin: new
req: 2
status: draft
updated: 2026-11-08
---

# clock/TI6: the ISO week date as a third calendar view over `FixedDay`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** an ISO 8601 week date is a value of its own calendar type. Its
  week-year, week (1 to 53) and weekday (Monday 1 to Sunday 7) are read as
  refined values, it converts to and from a fixed day with no loss, and no week
  that does not exist (week 53 of a 52-week year) can be held.
- **Serves:** requirement 2 of [[arcs/clock-arc]], "Instants, fixed days and
  calendar dates convert totally across year 0".
- **Goal:** [[goals/ambient-primitives]], condition 1.

## 2. What the tree holds

Measured 2026-11-08.

- **Bank:** [[banks/time]], Shard 3. This row is the third calendar of the
  shard, after `clock/TI4`'s two.
- **Position.** Pure arithmetic over values already in range. It builds,
  formats, parses, frees, indexes and crosses nothing; writing `2004-W53-5` is
  `clock/TI10`'s. No sweep applies.

| what exists | where | rung | reached by |
|---|---|---|---|
| `FixedDay` and `day-of-week`, ISO numbered with Monday 1, day 1 reading 1 | `docs/arcs/parts/clock-TI3.md` §4 Shape B, decision 4 | DESIGNED | this row |
| `GDate` over `FixedDay`, `gyear`, `gregorian-date`, `greg-leap?` | `docs/arcs/parts/clock-TI4.md` §4 Shape B | DESIGNED | this row |
| the week rule: *"Week 01 of a year is by definition the first week that has the Thursday in this year, which is equivalent to the week that contains the fourth day of January"*, and *"A week starts with Monday (day 1) and ends with Sunday (day 7)"* | `.planning/sources/KUHNISO.txt:145-152`, cited by [[records/findings]] FD-176 | pinned | this row |
| Euclidean `/` and `%`; refinement with constant bounds and nested-guard narrowing | `records/probes/clock-TI3-floor-division.prog`, `records/probes/clock-TI3-range-guard.prog` | IMPLEMENTED | every `/`, refined fields |
| anchors computed 2026-11-08 with Python's `datetime`, whose `toordinal` is the fixed date (it reads 1 on 0001-01-01): 2004-12-31 is 2004-W53-5 at R.D. 731,946; 2005-01-01 is 2004-W53-6; 2008-12-29 is 2009-W01-1 at R.D. 733,405; 2010-01-03 is 2009-W53-7; 2021-01-03 is 2020-W53-7 at R.D. 737,793 | computed in session; the values go into the gate as constants | measured | the gate in §6 |
| no week-date type or function anywhere under `lib/` or `prog/` | [[arcs/clock-arc]] §3, the calendar group | none | |

**Prior art.** The rule is ISO 8601's, read through the pinned restatement
above. FD-176 pins Reingold and Dershowitz's `iso-from-fixed`, which takes the
Gregorian year of the day three days earlier and steps forward when the day
passes the next week-year's start. The library-shape research `clock/TI4`
records as owed covers this row's type shape the same way.

## 3. The delta

A week-date type, the conversion each way with `FixedDay`, a validating
constructor from fields, and the weeks-in-year function. None exists. The
weekday is `clock/TI3`'s `day-of-week` and needs no new work.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: a week date is its fixed day, fields read through the rule
- **Form:** in `lib/time/calendar.chiral` beside `clock/TI4`:
  - `(data IsoWeekDate () (iso-week-date (day FixedDay)))`.
  - The views `iso-year`, refined like `gyear`; `iso-week`, refined 1 to 53; and `iso-weekday`, which is `day-of-week`.
  - `iso-of-day` and `iso-day`, inverse with `FixedDay`.
  - `iso-weeks-in`, refined 52 to 53. A year has 53 weeks when 1 January is a Thursday, or a Wednesday in a leap year.
  - `iso-week-date`, taking a year, a week refined 1-53 and a weekday refined 1-7, returning `(Maybe IsoWeekDate)`: `none` for week 53 of a 52-week year.

  The week-year's start is the Monday on or before 4 January, and the week is
  `floor((day − start) / 7) + 1`.
- **Costs:** a field read recomputes, as `TI4`'s do. One data cell per value.
  The guards are `TI3`'s.
- **Forbids:** week 53 of a 52-week year, and every other week that does not
  exist, by construction.

### Shape B: stored fields
- **Form:** `(data IsoWeekDate () (iso-week-date (y I64) (w (refine I64 (>= 1) (<= 53))) (d (refine I64 (>= 1) (<= 7)))))`.
- **Costs:** reads are free.
- **Forbids:** week 54 and weekday 8, but not week 53 of a 52-week year, for
  the reason `clock/TI4` §4 Shape A gives: the data constructor is public.

### Shape C: no type, a view function returning a field record
- **Form:** `iso-fields : (-> FixedDay IsoFields)`, the record holding three
  plain refined numbers, with `fixed-of-iso` going back through a `Maybe`.
- **Costs:** the cheapest; nothing is held but the fixed day.
- **Forbids:** nothing a consumer builds. An `IsoFields` constructed by hand
  can name a week that does not exist, and it reads as a date.

## 5. The call

**Shape A.** It matches `clock/TI4`'s representation, so the three calendars
are one pattern: a date is its fixed day and a calendar is how its fields are
read. It is also the only shape that refuses a week that does not exist.

Decisions, each disposed:

1. **Representation.** RESOLVED by `clock/TI4` decision 1, same reason.
2. **Week 1.** It holds the year's first Thursday, so it contains 4 January,
   and weeks start on Monday. RESOLVED by ISO 8601, read at
   `.planning/sources/KUHNISO.txt:145-152` through FD-176.
3. **Weekday numbering.** RESOLVED by `clock/TI3` decision 4.
4. **Same module as `clock/TI4`.** RESOLVED by the dependency: the week-year
   start reads `gregorian-date`, and one calendar module holds the three
   calendars' shared pattern. It stays a separate element (§6) because it can
   be built and gated after `TI4` without changing it.

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** one. It depends on `clock/TI4`'s element and changes nothing in
  it, so it mints apart and builds after it.
- **Band:** UNASSIGNED. [[arcs/clock-arc]] holds no band.
- **`docs/elements/catalog.md` row:**
  `| E<next> | **The ISO week date over the fixed day**: IsoWeekDate in lib/time/calendar.chiral is one FixedDay, read as week-year, week 1-53 and weekday 1-7 (Monday 1); iso-week-date validates fields to a Maybe, so week 53 of a 52-week year is none, and iso-weeks-in reads 52 or 53 | primitive | ISO 8601 week dates (restated, KUHNISO via FD-176); Reingold and Dershowitz's iso-from-fixed | SPEC | clock/TI6: requirement 2 of the clock arc | CL |`
- **`docs/elements/ledger.md` row:**
  `| E<next> | time | design | The ISO week date over the fixed day: one data type and five functions added to lib/time/calendar.chiral, about 60 lines and gate rows of about 40 | clock/TI6 | CL |`
- **Size:** about 60 lines added to `clock/TI4`'s module, and rows in its gate
  fixture: the five anchors in §2, the round trip over a sampled run of days
  crossing year 0, `iso-week-date 2021 53 1` is `none` while
  `iso-week-date 2020 53 1` is not, and a reject fixture for week 54. The basis:
  `iso-from-fixed` is about 10 lines in its pinned form, and the constructor and
  weeks-in-year about 15 each with their guards.
- **Every follow-on is a row or an element:** `clock/TI10` renders and parses
  the week notation, and it is a row in [[arcs/clock-arc]].
