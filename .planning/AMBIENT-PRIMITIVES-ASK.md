# Ask: the ambient primitives, each one typed home that nobody wraps

Written 2026-11-08 by session 294b32ac from the author's direction in session,
after `.planning/CLOCK-ASK.md`. The clock is the first of a class: a fact the
program reads from outside itself, that every consumer needs, and that today
is read bare and re-wrapped per caller. Each row below is its own ask, worked
the same way as the clock's: an arc row, `element-design`, `pipeline-audit`,
mint, SPEC. The order is the author's to set; the two whose trust state is the
content come first.

| # | primitive | what is read | the convenience that stops the wrappers | where the tree stands | open rows |
|---|---|---|---|---|---|
| 1 | the clock | wall instant, monotonic time, error bound, sync state | one record, signed epoch at year 1, Unix-second aligned | `.planning/CLOCK-ASK.md` | `:754` acquisition |
| 2 | randomness | bytes from the kernel generator, with whether it is seeded | one read that says what it drew from and refuses or marks a VM with no generation id | a crypto-primitives row, no convenience shape | `:688`, `:689`, `:690` |
| 3 | environment and identity | `Env` variables, user and group ids, hostname, process id, the executable's path, the working directory | one capability sheet, every read threading the cap back as `env-view` does | `Env` in `lib/ports/clock.port`; the rest read nowhere through a type | the answer to `:754` applies to all of these at once |
| 4 | paths and filenames | a filesystem path | a typed path: normalization rules, relative against absolute as distinct types, a traversal outside a named root refused at the type | re-parsed per caller; `open-ro` and the read-only floor (E240) take `Str` | none opened |
| 5 | text | bytes as text under a declared encoding and profile | pinned Unicode data, a profile per position, encoding at the seam | E196 (the encoding seam, built), `:559` open | `:559` |
| 6 | network addresses and names | IPv4, IPv6, port, URL, hostname | typed addresses the sockets floor takes in place of bare integers and strings | the sockets floor (E29, E125 to E129) takes `I64` and `Str` | none opened |
| 7 | quantities and units | bytes, seconds, steps, picoseconds per step, heap words | a quantity typed by its unit; a byte count added to a nanosecond is a refusal | units live in comments: E285's model module, the cost grade (E38) | none opened; bears on `:759` |
| 8 | machine topology | cpu count, memory total, page size, cache line, the cgroup limits a run sits under | one read the timing model and the test wrapper both key on | E285 keys on a host hash and reads none of this through a type; `tools/test/contain.sh` reads `/proc/meminfo` in shell | none opened |
| 9 | locale and language | number and date formatting, collation, message language | rendering over the text row, last | nothing | after row 5 |

## What the class has in common

- The read is impure once, at a crossing with a lowering row; everything over
  it is a pure view the checker has already proved well-formed.
- The value carries its own trust state where that is the content (rows 1, 2),
  and the type refuses the misuse where that is the content (rows 4, 6, 7).
- A consumer under `prog/` that wraps one of these is a row against the ask
  that owns it.
- Each design owes its pins as `research` rows before it mints: the published
  source every grammar or table is read against.

## What this is not

Not a standard library sweep. Each row earns its place by being read from
outside the program by nearly every program; a convenience that is not ambient
(a sort, a map) is not on this list.
