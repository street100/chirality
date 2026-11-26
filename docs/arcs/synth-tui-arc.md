---
node: arc-synth-tui
layer: navigation
related: [arcs/README, goals/robo-synth, arcs/audio-dsp-arc, arcs/voice-arc, arcs/tool-authority-arc, arcs/terminal-arc, arcs/concurrency-arc, arcs/file-types-arc, status-ledger, index]
status: current
updated: 2026-11-21
---

# Arc: synth-tui, building and playing voices from the terminal

- goals: [[goals/robo-synth]], conditions 7 and 8: "**Live sound.** A voice
  plays through the desktop's audio while the TUI runs, rendered on the one
  thread the tree has." and "**The TUI.** From the terminal, a person builds a
  synth, builds a voice on it, auditions it, and saves the set."
- reserved element block: **none**. Rows carry arc-local ids `UI1` and up, per
  [[decisions/decision-work-ids]], and map to an element or to `unminted`. `UI`
  occurs nowhere under `docs/`, `records/`, `.planning/`, `lib/` or `prog/`,
  measured 2026-11-21.
- build-state authority: [[status-ledger]]
- checklist: none. No `records/` file holds this arc's history yet.

Opened 2026-11-21 on the author's direction *"create arcs"*.

## Why this arc exists

The goal is a tool a person uses, and the tool is a terminal program that plays
what it builds. Two things in the tree shape it: there is one thread, so
rendering and redrawing share one loop, and a plain terminal reports no key
release, so a note cannot end when a key lifts.

It holds when a voice plays on the laptop with zero underruns at a stated
buffer, and when a scripted session fed through a pty builds a synth and a
voice and saves a set equal to a reference.

## What the tree already holds

Measured 2026-11-21 at `860af138`.

| group | what exists today | where | rung |
|---|---|---|---|
| G1 output | `run-filter` takes `input` and never feeds it; `tool-authority/TA16` owns the feed | `lib/runtime/proc.chiral:228-231`, `docs/arcs/tool-authority-arc.md:220` | SEEDED |
| G1 | the permitted set holds ioctl rows for terminal requests only; no ALSA request has a row | `lib/lowering/tal/target-linux.manifest:22-61` | ENFORCED as data |
| G2 loop | `poll` is permitted; no `clone` or `futex`, so one thread | `lib/lowering/tal/target-linux.manifest:38`, [[arcs/concurrency-arc]] G1 | IMPLEMENTED |
| G3 keys | `Key`, `KeySeq`, `Keymap`, `read-key`, raw mode through `nb-tcgets` and `nb-tcsets`, window size | `lib/ports/tty.port:13-29` | IMPLEMENTED |
| G3 | where the key decoder lives is open as `terminal/TM7` | `docs/arcs/terminal-arc.md:197` | open |
| G4 screens | a working TUI editor to take the pattern from | `prog/scriba/` | IMPLEMENTED |
| G5 gate | a pty-held gate is open as `terminal/TM3` | `docs/arcs/terminal-arc.md:193` | open |

## What is missing, and its structure

| group | owns |
|---|---|
| G1 output | the route samples take to the desktop's audio |
| G2 loop | one poll loop over keys, audio and redraw, rendering ahead by a stated margin, counting underruns |
| G3 notes | a note model that works with no key release, and release events where the terminal offers them |
| G4 screens | the synth editor, the voice editor, audition, and the set browser |
| G5 gate | the scripted session fed through a pty |

### The edges that run against the order

| edge | direction | what crosses |
|---|---|---|
| G2 -> G1 | against | the loop's period comes from the output route. A pipe reports no period and ALSA does, so `UI1` decides the loop's shape |
| G4 -> G3 | against | the screen layout decides which keys are free to play notes |
| G1 -> tool-authority | across arcs | the pipe route waits on `TA16`, which this arc consumes and does not build |
| G5 -> terminal | across arcs | the gate's shape is `terminal/TM3`'s |

## REQUIREMENTS

1. **Sound reaches the desktop.** Observed on the laptop: a reference voice
   plays, and the run reports frames written equal to frames rendered.
2. **No underruns.** Observed on the laptop: zero underruns over a stated
   duration at a stated buffer size, counted by the loop and by the output
   route where it reports them.
3. **Notes work on a plain terminal.** Observed: a pty-fed fixture plays and
   ends notes under the release-free model, and a second fixture uses release
   events where the terminal offers them.
4. **The whole flow runs from the terminal.** Observed: a scripted pty session
   builds a synth and a voice, auditions it, and saves a set file equal to a
   reference.
5. **Render and redraw fit the period.** Observed: a `records/` row giving the
   worst measured render plus redraw time per period beside the period length.

## Roster

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `synth-tui/UI1` | the output route: a pipe into a player program first, direct ALSA, or a sound server's own protocol, with the period and underrun signal each one gives | G1 | decision | new | 1, 2 | open | `unminted` |
| `synth-tui/UI2` | samples streamed into a player's stdin over `TA16`'s feed | G1 | port | connect | 1 | open | `unminted` |
| `synth-tui/UI3` | direct ALSA PCM: hardware and software parameters, prepare, write, each request family a row on the permitted set | G1 | port | new | 1, 2 | open | `unminted` |
| `synth-tui/UI4` | the loop: one poll over keys and the audio descriptor, rendering ahead by a stated margin, redraw only when the margin allows | G2 | primitive | new | 2, 5 | open | `unminted` |
| `synth-tui/UI5` | underrun counting and its report | G2 | primitive | new | 2 | open | `unminted` |
| `synth-tui/UI6` | the release-free note model: fixed length, toggle or latch, declared per voice | G3 | decision | new | 3 | open | `unminted` |
| `synth-tui/UI7` | release events from an extended keyboard protocol, detected and used when the terminal offers them, decoded where `TM7` puts the decoder | G3 | port | connect | 3 | open | `unminted` |
| `synth-tui/UI8` | the synth editor screen | G4 | tool | new | 4 | open | `unminted` |
| `synth-tui/UI9` | the voice editor screen: source, mouth mode, the floaty controls, text entry | G4 | tool | new | 4 | open | `unminted` |
| `synth-tui/UI10` | audition and the set browser, saving and loading through `file-types/K10` | G4 | tool | connect | 4 | open | `unminted` |
| `synth-tui/UI11` | the scripted pty session gate, in `TM3`'s shape | G5 | tool | connect | 3, 4 | open | `unminted` |
| `synth-tui/UI12` | the per-period timing measurement | G2 | tool | new | 5 | open | `unminted` |

### Coverage

Requirement 1: `UI1`, `UI2`, `UI3`. Requirement 2: `UI1`, `UI3`, `UI4`, `UI5`.
Requirement 3: `UI6`, `UI7`, `UI11`. Requirement 4: `UI8` to `UI11`.
Requirement 5: `UI4`, `UI12`. Every row names a requirement. The `connect`
rows lean on work owned elsewhere and still open: `UI2` on `TA16`, `UI7` on
`TM7`, `UI10` on `file-types/K10`, `UI11` on `TM3`. The `new` rows have
nothing under them in §3.

## Resume state

Opened 2026-11-21 and paused the same day on the author's word: *"its not time
for this today i just needed to not lose it"*. Nothing designed. It waits on
[[arcs/audio-dsp-arc]] for anything to play and on [[arcs/voice-arc]] for a
voice to edit. `UI1` can be designed first, since it shapes the loop.
Requirements 1 and 2 are observable only on the laptop; this sandbox has no PCM
device.
