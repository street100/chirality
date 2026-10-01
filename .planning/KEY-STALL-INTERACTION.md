# Key stalls: the interaction processes

Every process a person goes through with a stall, written step by step, so the
experience can be optimized without giving up security. The author, 2026-10-01:
*"We just need to remember to document that actual interaction processes so we
can optimize experience (but we cant sacrifice security)"*.

Each process lists what the person does, what each device shows, and the
security property each step carries. A step that cannot be removed without
losing a property is marked so, and an optimization may only remove the rest.

## Processes to document

| # | process | from |
|---|---|---|
| I1 | enroll a stall on a device, and set up its factors | W1 |
| I2 | unlock, through the factor pipeline | W2, the factor pipeline in `.planning/KEY-STALL-DISCUSSION.md` |
| I3 | make a new lock | W3 |
| I4 | open a lock | W5 |
| I5 | extend an expiry | W6 |
| I6 | rotate a lock | W7 |
| I7 | drop a lock | W9 |
| I8 | bring a lock to a stall to reseal it | L5 |
| I9 | move a stall securely | T4 |
| I10 | add or remove a factor | the factor set, T2 |
