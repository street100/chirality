---
row: clock/TI4
arc: clock
title: Gregorian and Julian dates as values in a named calendar, month and day refined, converted through `FixedDay`
kind: primitive
origin: new
req: 2, 3
status: draft
updated: 2026-11-08
---

# clock/TI4: Gregorian and Julian dates as values in a named calendar, month and day refined, converted through `FixedDay`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a date is a value in a named calendar (Gregorian or Julian),
  never bare fields. Its year, month and day are read as refined values, it
  converts to and from a fixed day with no loss, and no date that does not exist
  can be held.
- **Serves:** requirement 2 of [[arcs/clock-arc]], "Instants, fixed days and
  calendar dates convert totally across year 0 … fixed day 1 is Monday
  1 January year 1 Gregorian and 3 January year 1 Julian … year 0 and negative
  years round trip through both calendars". Also requirement 3, "a month of 13
  and a day past its month's length" refused at the type, of which §5 takes the
  first half now and defers the second.
- **Goal:** [[goals/ambient-primitives]], condition 1.

## 2. What the tree holds

Measured 2026-11-08.

- **Bank:** [[banks/time]], Shard 3, calendars, durations and periods. Its
  build-state reads none written, with field ranges over constants typeable now
  and a day bounded by its month's length an expression bound that the
  refinement row says is out.
- **Position.** Pure arithmetic over values already in range. It builds,
  formats, parses, frees, indexes and crosses nothing; parsing a written date
  is `clock/TI10`'s, rendering's. No sweep applies.

| what exists | where | rung | reached by |
|---|---|---|---|
| `Instant`, `FixedDay` (refined to −99,999,999,999,999 to 100,000,000,000,000), `DayTime`, `day-of-week` | `docs/arcs/parts/clock-TI3.md` §4 Shape B, designed, under audit | DESIGNED | this row |
| Euclidean `/` and `%`, so the algorithms' floor division is native | `records/probes/clock-TI3-floor-division.prog`; `lib/lowering/tal/spec.chiral:86` | IMPLEMENTED | every `/`, `%` |
| refinement with constant bounds and nested-guard narrowing; a constructor applied to an unproven value refused with `load: cannot prove refinement` | `records/probes/clock-TI3-range-guard.prog`, `records/probes/clock-TI3-range-refused.prog`; [[status-ledger]] refinement-types row | IMPLEMENTED | refined fields |
| a refinement atom's operand is a literal or a bare variable only; a saturated application such as `(month-length y m)` is refused, and widening it is `enforcement/N22`, open | `docs/arcs/enforcement-arc.md:576` (`N22`); `docs/arcs/checker-core-arc.md:135` | open | nothing |
| closed arithmetic in a type index is not normalized, `checker-core/CK37`, open | `docs/arcs/checker-core-arc.md:655` | open | nothing |
| the algorithms, exact over year 0 and negative years, public domain (Hinnant) and Apache-2.0 (Reingold and Dershowitz); Julian 1 January year 1 is R.D. −1 | [[records/findings]] FD-176 | pinned | `TI3`, `TI4` |
| the anchors, computed 2026-11-08 by Hinnant's pair and the fixed-from-julian formula: R.D. of Gregorian 1-1-1 is 1, of 1970-1-1 is 719,163, of Gregorian 0-12-30 is −1; Julian 1-1-1 is −1 and Julian 1-1-3 is 1. Years ±273,000,000,000 land inside `FixedDay`'s range in both calendars (Gregorian −99,711,202,500,365 to 99,711,202,500,000; Julian −99,713,250,000,367 to 99,713,249,999,998), and the Gregorian year of `FixedDay`'s two ends is −273,790,700,698 and 273,790,700,699 | computed in session, the formulas as FD-176 states them | measured | the ranges in §4 |
| no date type, no month or year refinement, no leap-year function anywhere under `lib/` or `prog/` | [[arcs/clock-arc]] §3, the calendar group | none | |

**Prior art.** FD-176 pins the algorithms, each over bare integers. How a typed
library holds a date, whether as stored fields validated at construction or as
a day count with fields computed on read, is not pinned: `java.time`'s
`LocalDate` and Rust `chrono`'s `NaiveDate` are the candidates, and that
research row is owed before `TI5` is designed. It does not decide this row,
whose shape §4 settles on the tree's own measurements.

## 3. The delta

Two date types, a year, month and day refinement, a leap-year and month-length
function per calendar, the conversions to and from `FixedDay`, a validating
constructor from fields, and the change of calendar. None of it exists. What
the tree cannot do yet is refuse a day past its month's length at the type,
because that bound is an application, `enforcement/N22`'s.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: stored fields, the constructor public
- **Form:** `(data GDate () (gdate (y I64) (m (refine I64 (>= 1) (<= 12))) (d (refine I64 (>= 1) (<= 31)))))`.
- **Costs:** reads are free.
- **Forbids:** month 13 and day 32, at the type. It does not forbid
  30 February: the constructor is the data constructor, and every module can
  apply it. A date that does not exist can be held, which requirement 3 refuses.

### Shape B: a date is its fixed day, fields read through the calendar
- **Form:** in a new module `lib/time/calendar.chiral`:
  - `(data GDate () (gdate (day FixedDay)))` and `(data JDate () (jdate (day FixedDay)))`. Every fixed day is a date in either calendar, so no value of either type names a day that does not exist.
  - The total views `gyear`, `gmonth` and `gday` on a `GDate`, and `jyear`, `jmonth` and `jday` on a `JDate`. Each is computed by FD-176's algorithm. The month is refined to 1-12 and the day to 1-31, and the year to ±274,000,000,000, which covers both calendars' image of `FixedDay`'s range.
  - `gdate-day` and `gdate-of-day`, `jdate-day` and `jdate-of-day`, mutually inverse with `FixedDay`.
  - `greg-to-jul` and `jul-to-greg`. These are the identity on the fixed day, and they are how a historical date says which calendar it is read in.
  - The validating constructors `gregorian-date` and `julian-date`. Each takes a year refined to ±273,000,000,000, a month refined to 1-12 and a day refined to 1-31, and returns `(Maybe GDate)` or `(Maybe JDate)`: `none` when the day passes the month's length in that year.
  - `greg-leap?`, `jul-leap?`, `greg-month-length` and `jul-month-length`, the last two refined to 28-31.
- **Costs:** a field read recomputes the civil date from the day, about ten
  divisions. One data cell per date, which the arena frees none of
  ([[banks/time]] §5). The guards at the computed seams are those of
  `clock/TI3`, for the same reason: no transfer function for `/`, `E41`.
- **Forbids:** every date that does not exist, by construction. Month 13 and
  day 32 are refused at the constructor's parameter types. 30 February is
  `none` at run time, which is the half of requirement 3 the tree cannot yet
  refuse at the type.

### Shape C: stored fields with the length as a field the day is bounded by
- **Form:** `(gdate (y I64) (m Month) (len (refine I64 (>= 28) (<= 31))) (d (refine I64 (>= 1) (<= len))))`. Here the day's bound is a bare in-scope variable, which the refinement rung reaches.
- **Costs:** one extra field.
- **Forbids:** a day past `len`, but nothing ties `len` to the year and month.
  `(gdate 2023 2 31 31)` checks. The bound is a variable the caller chooses, so
  the safety is false, and false safety is worse than none.

## 5. The call

**Shape B.** It is the only shape in which no held date can be a date that does
not exist. Shape A admits 30 February outright, and Shape C admits it behind a
field that looks like a proof. B costs a recomputation per field read and puts
the month-length check at run time until `enforcement/N22` admits
`(month-length y m)` as a refinement operand. On that day a total constructor
`(-> (y Year) (m Month) (d (refine I64 (>= 1) (<= (greg-month-length y m)))) GDate)`
joins `gregorian-date` and the `Maybe` becomes the fallible path for untrusted
input.

Decisions, each disposed:

1. **Representation.** The fixed day, so the date is valid by construction.
   RESOLVED by requirement 3 of [[arcs/clock-arc]] together with Shape A's and
   C's admitted non-dates: the representation is the only form in this tree
   that refuses them.
2. **Two types, one per calendar.** RESOLVED by [[goals/ambient-primitives]]
   condition 1, "calendars as typed views", and the arc's row text "a value in
   a named calendar". A calendar tag inside one `Date` type would let a
   Julian-read field pass where a Gregorian one is wanted.
3. **Year numbering.** Astronomical, so year 0 is 1 BC. RESOLVED by goal
   condition 1, "year 0 as 1 BC".
4. **Year ranges.** Constructor ±273,000,000,000; view ±274,000,000,000.
   RESOLVED by the measurement in §2: the first lands inside `FixedDay`'s range
   in both calendars, and the second covers `FixedDay`'s image.
5. **A day past its month's length refused at the type.** DEFERRED to
   `enforcement/N22`, open, which admits a saturated application of a total
   `I64` primitive as a refinement operand. A literal date also needs
   `checker-core/CK37`, open, to fold the closed application. Until both land,
   that half of requirement 3 is a run-time `none`, and the arc's reject
   fixture for it waits with them.
6. **Removing the guards.** DEFERRED to `E41`, as in `clock/TI3`.

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** one. The two calendars share the representation, the
  constructor shape and the change of calendar, and constrain each other
  through `greg-to-jul`.
- **Band:** UNASSIGNED. [[arcs/clock-arc]] holds no band.
- **`docs/elements/catalog.md` row:**
  `| E<next> | **Gregorian and Julian dates over the fixed day**: lib/time/calendar.chiral holds GDate and JDate, each one FixedDay, so no held date is a day that does not exist; gyear/gmonth/gday and jyear/jmonth/jday read refined fields (month 1-12, day 1-31, astronomical year), gregorian-date and julian-date validate fields to a Maybe, greg-to-jul and jul-to-greg change calendar, leap-year and month-length per calendar; a day past its month's length is a run-time none until enforcement/N22 | primitive | Hinnant's civil_from_days and the Julian pair; Reingold and Dershowitz's fixed-from-julian (FD-176) | PAPER | clock/TI4: requirements 2 and 3 of the clock arc | CL |`
- **`docs/elements/ledger.md` row:**
  `| E<next> | time | design | Gregorian and Julian dates over the fixed day: a new module lib/time/calendar.chiral over clock/TI3's FixedDay, two data types and about fourteen functions, about 200 lines and a gate fixture of about 100 | clock/TI4 | CL |`
- **Size:** about 200 lines in one new module, plus a gate: a phase script and a
  fixture of about 100 lines. The gate checks:
  - the anchors: Gregorian 1-1-1 is day 1, Julian 1-1-3 is day 1, Julian
    1-1-1 is day −1, and 1970-1-1 is day 719,163;
  - a round trip of field-construct to day to fields over a sampled run of
    days that crosses year 0, the Gregorian leap rules at 1900, 2000 and −100,
    and both ends of the year range;
  - `gregorian-date 2023 2 29` is `none` and `gregorian-date 2024 2 29` is not;
  - reject fixtures for a month of 13 and a day of 32.

  The basis: Hinnant's pair is about 15 lines each in its pinned form, the
  Julian formula about 8, and each view carries the guards `clock/TI3` sizes.
- **Every follow-on is a row or an element:** `clock/TI5` (durations and
  periods), `clock/TI6` (ISO week) and `clock/TI10` (rendering and parsing) are
  rows in [[arcs/clock-arc]]. `enforcement/N22` and `checker-core/CK37` are open
  rows, and `E41` is minted.
