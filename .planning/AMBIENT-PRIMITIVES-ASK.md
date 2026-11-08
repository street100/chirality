# Ask: the ambient primitives, each one typed home that nobody wraps

Written 2026-11-08 by session 294b32ac from the author's direction in session,
and consolidated the same day. The clock is the first of a class: a fact the
program reads from outside itself, that every consumer needs, and that today
is read bare and re-wrapped per caller. Each row below is its own ask, worked
the same way as the clock's: an arc row, `element-design`, `pipeline-audit`,
mint, SPEC. The order is the author's to set; the two whose trust state is the
content come first. §1 carries the clock in full; the table is the class.

## 1. The clock, and the calendar and timeline primitives over it

Every cited line was read at `0a4f6785`.

### 1.1 The author's direction, verbatim

> "i want the primitive clock to be like an actually secured and sensical thing
> that is convenient enough that nobody writes another wrapper, they just use it
> to get clock info and it's great. the goal is times line up to second level
> with unix clock but we start from like an actually like reasonable decernable
> place in history […] also we track up to a better grain, its secure"

> "what if we went with christ moment and make the clock able to work for
> before year 0? […] time display is one clock feature but calendar and
> timeline primitives under a fully typed clock lense is what a computer clock
> should be built for right? going for christ moment because im not really
> willing to fight with how history is based around that so timelines and
> calendars just directly translate"

### 1.2 What the tree holds today

- `lib/ports/clock.port`: `Clock` and `Timer` porttypes, `time-mono` returning
  milliseconds, `sleep-ms`, and a header that says there is no wall clock on
  purpose ("CLOCK_REALTIME is B-untrusted time"). This ask changes that: the
  wall reading exists, and it carries its trust state instead of being refused.
- `time-mono` is declared and lowered nowhere (`docs/arcs/sys-face-arc.md`
  G3 row: 12 of 51 externs reach no lowering). `records/concurrency.md` CN-04:
  the scheduler waits on it. `records/author-calls.md:754`: how a `Clock` is
  obtained, open. E285 (`docs/elements/specs/E285-timing-model-SPEC.md`)
  steps 2 and 4 wait on the same crossing.
- The refinement checker (E9, E275 built, E286 queued) is what makes a
  calendar field's range a compile-time fact.

### 1.3 Targets, in build order

1. **The crossing.** One read, one record, nobody wraps it:
   - `at`: `I64` seconds since 0001-01-01T00:00:00 UTC, proleptic Gregorian,
     astronomical year numbering (year 0 is 1 BC). Signed; dates before the
     epoch are negative. Exactly the Unix second plus 62,135,596,800
     (719,162 days), so second-level agreement with the host is by construction.
   - `frac`: nanoseconds within the second, refined to 0 ≤ n < 1,000,000,000.
   - `mono`: `I64` nanoseconds, origin unspecified, never stepped
     (`CLOCK_MONOTONIC` or `CLOCK_BOOTTIME`, the design picks and says why).
     Durations and deadlines use this and only this. E285 uses only this.
   - `err`: the kernel's maximum error bound from `adjtimex`, microseconds.
   - `sync`: a closed sum: synchronized, free-running, stepped since the last
     read. The crossing holds the last `at`; a host step backwards leaves `at`
     where it was and sets stepped. A consumer that needs trusted time matches
     on `sync` and `err`; a benchmark matches on nothing.
   - `CLOCK_TAI` is not read: with no daemon offset it returns UTC mislabelled
     (measured 2026-11-08 on this sandbox: offset 0).
   - Acquisition is `:754`'s question and is answered there, not here.
     `adjtimex` is a real syscall; the design states how often it is read.
2. **The fixed-day hinge.** `FixedDay`, an `I64` count of days from the epoch,
   day 1 being Monday 1 January year 1 (Reingold and Dershowitz's fixed date).
   `Instant` to `FixedDay` and back are total; floor division throughout, never
   truncation, so year 0 and negative years hold.
3. **Calendars as typed views.** `Date` is a value in one named calendar, never
   bare fields: Gregorian and Julian first (1 January year 1 Gregorian is
   3 January year 1 Julian, and 1 January year 1 Julian is R.D. -1, 30 December
   year 0 Gregorian; corrected 2026-11-08 by FD-176, the line read the reverse;
   so a historical date names its calendar),
   ISO week next, Hebrew, Islamic and others as rows when a consumer needs
   them. Fields refined: month 1 to 12, day 1 to the month's length in that
   year. `Duration` (exact seconds) and `Period` (calendar units) are distinct
   types; a `Period` added to an `Instant` is a refusal.
4. **Zones.** A local time exists only against a named zone; the zone rules
   are the IANA tz database, pinned and versioned, since it changes several
   times a year. A zoneless local time is not an `Instant` and cannot be used as
   one.
5. **Spans, for timelines.** A date at a grain (year, month, day, second) with
   the qualifiers history needs: approximate, uncertain, open-ended, and an
   interval between two of them. ISO 8601-2:2019, published free as the Library
   of Congress's EDTF, is the form to translate.
6. **Rendering.** "BC" is a rendering of a negative astronomical year. Display
   is the last row, over values the checker has already proved well-formed.

### 1.4 Pins the designs owe (`research` runs, one row each)

IANA tzdata (public domain); EDTF (Library of Congress); the IERS leap-second
table, for the pure TAI conversion that sits outside the primitive; Reingold
and Dershowitz's algorithms, whose code has been Apache-2.0 since its header was
harmonized with the LICENSE file (merged 2022-02-04; FD-176 corrects the
non-commercial reading this line carried), still read under the inspiration
policy (`records/author-calls.md:744`). The leap-second convention: the 27th CGPM (2022) ends insertions
by 2035 and reports from the October 2026 meeting put the stop at May 2027,
unverified on the BIPM site at this writing.

### 1.5 What this is not

Not a second number line for BC. Not a wall clock that refuses to answer when
unsynchronized: it answers and says so. Not `CLOCK_TAI`. Not a wrapper layer
over the clock in any `prog/`: if a consumer writes one, that is a row against
this ask.

## 2. The class

| # | primitive | what is read | the convenience that stops the wrappers | where the tree stands | open rows |
|---|---|---|---|---|---|
| 1 | the clock | wall instant, monotonic time, error bound, sync state | one record, signed epoch at year 1, Unix-second aligned | §1 below | `:754` acquisition |
| 2 | randomness | bytes from the kernel generator, with whether it is seeded | one read that says what it drew from and refuses or marks a VM with no generation id | a crypto-primitives row, no convenience shape | `:688`, `:689`, `:690` |
| 3 | environment and identity | `Env` variables, user and group ids, hostname, process id, the executable's path, the working directory | one capability sheet, every read threading the cap back as `env-view` does | `Env` in `lib/ports/clock.port`; the rest read nowhere through a type | the answer to `:754` applies to all of these at once |
| 4 | paths and filenames | a filesystem path | a typed path: normalization rules, relative against absolute as distinct types, a traversal outside a named root refused at the type | re-parsed per caller; `open-ro` and the read-only floor (E240) take `Str` | none opened |
| 5 | text | bytes as text under a declared encoding and profile | pinned Unicode data, a profile per position, encoding at the seam | E196 (the encoding seam, built), `:559` open | `:559` |
| 6 | network addresses and names | IPv4, IPv6, port, URL, hostname | typed addresses the sockets floor takes in place of bare integers and strings | the sockets floor (E29, E125 to E129) takes `I64` and `Str` | none opened |
| 7 | quantities and units | bytes, seconds, steps, picoseconds per step, heap words | a quantity typed by its unit; a byte count added to a nanosecond is a refusal | units live in comments: E285's model module, the cost grade (E38) | none opened; bears on `:759` |
| 8 | machine topology | cpu count, memory total, page size, cache line, the cgroup limits a run sits under | one read the timing model and the test wrapper both key on | E285 keys on a host hash and reads none of this through a type; `tools/test/contain.sh` reads `/proc/meminfo` in shell | none opened |
| 9 | locale and language | number and date formatting, collation, message language | rendering over the text row, last | nothing | after row 5 |

## 3. What the class has in common

- The read is impure once, at a crossing with a lowering row; everything over
  it is a pure view the checker has already proved well-formed.
- The value carries its own trust state where that is the content (rows 1, 2),
  and the type refuses the misuse where that is the content (rows 4, 6, 7).
- A consumer under `prog/` that wraps one of these is a row against the ask
  that owns it.
- Each design owes its pins as `research` rows before it mints: the published
  source every grammar or table is read against.

## 4. What this is not

Not a standard library sweep. Each row earns its place by being read from
outside the program by nearly every program; a convenience that is not ambient
(a sort, a map) is not on this list.
