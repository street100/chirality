---
node: banks/time
layer: bank
tier: depth
related: [glossary, status-ledger, open-edges, arcs/clock-arc, goals/ambient-primitives, banks/port, banks/capability, banks/ceremony, records/findings]
status: draft
updated: 2026-11-08
---

# Bank: time

> **What a bank is.** The depth tier under the thin relational notes in
> `docs/`. A bank holds the full *refraction* of ONE concept: what it is, the
> shards it decomposes into with their principled homes and honest build-state,
> the cross-cuts where one shard *is* a shard of another concept, and the
> native monoliths it gets mistaken for.
>
> **Why this bank exists.** Time is one library elsewhere (`time.h`,
> `java.time`, `chrono`), and the recurring misfire is to reach for one module
> that reads the clock, does calendar arithmetic and formats, all at once and
> all over a bare integer. Here the read is one crossing, everything over it is
> pure, and each shard is a type the checker holds. Build-state is from
> [[status-ledger]]; where a shard is unbuilt it is named as such. Opened
> 2026-11-08 for [[arcs/clock-arc]].

---

## 1. The concept in chirality

**The one-sentence truth.** Time is one impure read at a crossing, returning an
instant with its trust state, and a set of pure, typed views over that instant:
a day count, dates in named calendars, zoned local times, historical spans, and
their renderings.

**What time IS.** A capability-held crossing (`Clock`, `Timer`) whose result
carries how far it can be trusted; a signed instant on one number line through
year 0; total conversions between the instant and its views, each a value whose
type refuses the misuse. · **What it IS NOT.** Not a refusal to read the wall
clock (the trust state answers instead, [[goals/ambient-primitives]]
condition 1); not a second number line for BC; not `CLOCK_TAI`; not a wrapper
any program writes over the read.

---

## 2. The refraction — the shards, their homes, their build-state

### Shard 1 — the crossing · **BUILD (E32 split; `clock/TI1`, `TI2`)**
- **What.** One read: wall instant, nanosecond fraction, monotonic reading,
  error bound, sync state.
- **Home.** `lib/ports/clock.port` for the porttypes and result sums;
  `lib/lowering/tal/sys.chiral` for the floors.
- **Build-state.** `Clock`, `Timer`, `Env` and `time-mono` (milliseconds) are
  declared at `lib/ports/clock.port:17-24`, and the header refuses a wall clock
  at `:8`. `nb-sys-clock-gettime` is a built floor (`sys.chiral:219-228`,
  manifest row 228), reached only by `nb-now-ms` for the bounded runner's
  deadlines (`sys.chiral:1377-1393`). `time-mono` routes to no floor
  ([[arcs/sys-face-arc]] `SF4`); `adjtimex` has no floor; acquisition is
  `records/author-calls.md:754`, open.

### Shard 2 — the instant and the day count · **BUILD (`clock/TI3`)**
- **What.** The instant as signed seconds from 0001-01-01T00:00:00 UTC with a
  refined nanosecond fraction; the fixed day, day 1 being Monday 1 January
  year 1 Gregorian; total conversions between them.
- **Home.** Pure, under `lib/`; no module holds it today.
- **Build-state.** None written. The arithmetic it needs is native: `/` and `%`
  floor on every divisor shape (measured 2026-11-08, `docs/arcs/parts/clock-TI3.md`
  §2), which `lib/lowering/tal/spec.chiral:86` pins as Euclidean division.
  FD-176 in [[records/findings]] pins the algorithms.

### Shard 3 — calendars, durations and periods · **BUILD (`clock/TI4` to `TI6`)**
- **What.** Dates in a named calendar (Gregorian, Julian, ISO week) with refined
  fields; `Duration` against `Period`.
- **Home.** Pure, beside shard 2.
- **Build-state.** None written. Field ranges over constants are typeable now
  ([[status-ledger]], the refinement-types row); a day bounded by its month's
  length is an expression bound that row says is out.

### Shard 4 — zones · **BUILD (`clock/TI7`, `TI8`)**
- **What.** A local time against a named zone over a pinned, versioned tz
  database compiled into a data module.
- **Home.** A data module and its generator tool.
- **Build-state.** None. No tzdata pin.

### Shard 5 — spans and rendering · **BUILD (`clock/TI9`, `TI10`)**
- **What.** A date at a grain with history's qualifiers and intervals (EDTF);
  ISO 8601 and EDTF rendering, BC as a rendering of a negative year.
- **Home.** Pure, beside the calendars; rendering over [[banks/render]].
- **Build-state.** None. No EDTF pin. `prog/scriba/flook.chiral:220` waits on it
  (*"raw epoch until DateTime lands"*).

---

## 3. Cross-cuts — where a shard of "time" IS a shard of another concept

**C1 · the crossing is a port (Shard 1 ↔ [[banks/port]], [[banks/capability]]).**
The read is a typed crossing with a lowering row, and holding `Clock` is the
authority to read it. How the capability is obtained is the capability bank's
question, asked at `records/author-calls.md:754`.

**C2 · the trust state is custody's input (Shard 1 ↔ [[banks/ceremony]]).**
[[arcs/key-custody-arc]] `KC43` refuses a clock earlier than a sealed
high-water mark and `KC73` sets the clock only through the ceremony. What
`sync` distinguishes is fixed by what those rows consume.

**C3 · the monotonic reading is the timing model's input (Shard 1 ↔
[[goals/emitted-speed]]).** E285's steps 2 and 4 and `records/concurrency.md`
CN-04 read durations and deadlines from the monotonic field only.

**C4 · units (Shards 2 and 3 ↔ [[goals/ambient-primitives]] condition 7).**
Seconds, days and nanoseconds are distinct quantities; until the units row
exists, the distinction lives in nominal types here.

---

## 4. Native → chirality translation (the misfire → the correction)

- **"You need a time library."** → Correction: one crossing plus pure views,
  each its own row in [[arcs/clock-arc]]; the read is the only impure part.
- **"Use `time_t` / epoch milliseconds."** → Correction: the instant is
  seconds from year 1 with a refined fraction, Unix-second aligned by a
  constant offset of 62,135,596,800, and a day count is a different type.
- **"Refuse untrusted wall time."** → Correction: answer, and carry `err` and
  `sync` in the value; the consumer that needs trust matches on them.

---

## 5. What's genuinely new / unbuilt — the honest residue

1. **Acquisition — DECISION, `records/author-calls.md:754`.** No program can
   hold a `Clock` today.
2. **The checker reasons about no arithmetic — limit, E41.** A value computed by
   `/` or `*` reaches a refined field only through a guard, so each shard's
   conversions carry guards whose failing arm is unreachable by arithmetic the
   checker cannot see.
3. **Allocation per value — limit, `memory-discipline` M2.** Every instant,
   day and date is a data cell, and the arena frees none of them.

---

## 6. Relational anchors — thin notes that should link INTO this bank

- [[arcs/clock-arc]] — the roster this bank refracts.
- [[goals/ambient-primitives]] — condition 1 is this bank's goal.
- [[banks/port]] — the crossing in Shard 1.
