---
node: arc-audio-dsp
layer: navigation
related: [arcs/README, goals/robo-synth, arcs/voice-arc, arcs/synth-tui-arc, decisions/decision-display-numerics, decisions/decision-numeric-width-pluggable, arcs/display-calculus-arc, status-ledger, index]
status: current
updated: 2026-11-21
---

# Arc: audio-dsp, the samples a synth is made of

- goals: [[goals/robo-synth]], conditions 1 and 2: "**Audio numerics.** A
  sample and a coefficient are fixed-point types with the scale in the type, and
  saturating arithmetic is named." and "**The source.** A synth patch is a typed
  value built from band-limited oscillators, noise, filters, envelopes and
  chords, and it renders to PCM." It also carries the recording half of
  condition 3, which the author added 2026-11-21: a loaded recording is a
  source.
- reserved element block: **none**. Rows carry arc-local ids `WV1` and up, per
  [[decisions/decision-work-ids]], and map to an element or to `unminted`. `WV`
  for wave; it occurs nowhere under `docs/`, `records/`, `.planning/`, `lib/` or
  `prog/`, measured 2026-11-21.
- build-state authority: [[status-ledger]]
- checklist: none. No `records/` file holds this arc's history yet.

Opened 2026-11-21 on the author's direction *"create arcs"*, the same day the
goal opened.

## Why this arc exists

Every other arc under [[goals/robo-synth]] consumes a sample. The voice arc
filters one, the TUI arc plays one, and neither can start until a sample has a
type, a patch renders to a buffer of them, and a render can be pinned as a
reference file. This arc is that floor.

It holds when a patch built from the named primitives renders to a WAV file that
is byte-identical on every run, when a recording loads as the same source type,
and when a mixed-scale sum is refused by the checker.

## What the tree already holds

Measured 2026-11-21 at `860af138`. No bank names audio; [[banks/INDEX]] was read.

| group | what exists today | where | rung |
|---|---|---|---|
| G1 numerics | the `Op` sum, integer only; no float type | `lib/prelude/prelude.chiral:36-38` | IMPLEMENTED |
| G1 | `mulhi` and `mulhu`, the widening multiply, built as `E189` | `lib/prelude/prelude.chiral:73-74` | built, catalog `E189` |
| G1 | fixed point with the scale in the type, ruled for display only, the scale left per lane | `docs/decisions/decision-display-numerics.md:70-76` | ruling, no code |
| G1 | no scaled fixed-point type exists. `status-ledger.md` carries no row for one | grep of the ledger for fixed, scale and Q formats, 2026-11-21 | absent |
| G2 signal | nothing: no oscillator, filter, envelope or delay line | `lib/`, `prog/` | absent |
| G3 patch | nothing | | absent |
| G4 recordings in | `open-ro` and `read` lower | `lib/ports/file.port:16`, `lib/ports/fd.port:35`, `lib/lowering/tal/crossing-wraps.chiral:28-29` | IMPLEMENTED |
| G4 | byte buffers in a region, with 8- and 16-bit sign extension | `lib/memory/buf.chiral:73-74`, `:89` | IMPLEMENTED |
| G5 WAV out | `open-create` and `write-fd` lower | `lib/ports/file.port:15`, `lib/ports/fd.port:36`, `lib/lowering/tal/crossing-wraps.chiral:44-45` | IMPLEMENTED |

## What is missing, and its structure

| group | owns |
|---|---|
| G1 numerics | the sample and coefficient formats, the scaled type, saturation, the sine table |
| G2 signal | the primitives a patch is made of: oscillators, noise, filters, envelopes, delay lines, the mixer |
| G3 patch | a synth patch as one typed value over G2, chords included, and its render to a buffer |
| G4 recordings in | a WAV file decoded into the same source type G3 renders |
| G5 out and gate | the WAV writer and the reference-render gate every later fixture uses |

### The edges that run against the order

| edge | direction | what crosses |
|---|---|---|
| G5 -> G1 | against | a reference WAV pins the numeric formats. Changing a scale after the gate lands re-baselines every fixture, so `WV1` settles before `WV13` records anything |
| G4 -> G1 | against | recordings arrive as 16- and 24-bit integers. The sample format's width and headroom must hold a 24-bit recording without loss, so G4's inputs bound G1's choice |
| G3 -> G2 | against | whether a patch processes one sample or one block per call fixes every G2 primitive's interface. The patch shape is decided first and G2 is built to it |
| voice -> G2 | against, across arcs | [[arcs/voice-arc]]'s glides move filter coefficients every sample, so `WV6` owes a coefficient update rule that does not click |

## REQUIREMENTS

1. **Scale is in the type.** Observed: a gate phase refuses a fixture adding two
   different scales, and a saturation fixture renders to a stated byte string.
2. **Each signal primitive states its property, and a gate holds it.** Observed:
   a filter's -3 dB point within a stated tolerance of its cutoff, an envelope
   reaching each stage at a stated sample count, an oscillator's render against
   its reference.
3. **A patch renders to a reference WAV, byte-identical on every run.**
   Observed: the reference gate passes twice in a row and fails on one changed
   byte.
4. **A recording is a source.** Observed: a 16-bit and a 24-bit WAV fixture
   decode to the source type, a malformed RIFF is refused with a diagnostic, and
   a file at another sample rate takes a stated rule.
5. **Render cost is measured against real time.** Observed: a `records/` row
   stating samples rendered per second for a reference patch beside the 48,000
   real time needs.

## Roster

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `audio-dsp/WV1` | the sample and coefficient formats: width, scale, headroom, and the sample rate as a type-level constant or a value | G1 | decision | new | 1, 4 | open | `unminted` |
| `audio-dsp/WV2` | the scaled fixed-point type: the scale rides the type, a mixed-scale operation is a type error. Display's 1/64 px lanes may share it | G1 | primitive | new | 1 | open | `unminted` |
| `audio-dsp/WV3` | saturating add and multiply over `WV2`, and the sine and exponential tables | G1 | primitive | new | 1 | open | `unminted` |
| `audio-dsp/WV4` | band-limited oscillators (saw, pulse, triangle, sine) over a 32-bit wrapping phase | G2 | primitive | new | 2 | open | `unminted` |
| `audio-dsp/WV5` | a noise source, deterministic from a seed | G2 | primitive | new | 2 | open | `unminted` |
| `audio-dsp/WV6` | the resonant filter (state-variable or biquad) with a stated coefficient width and a per-sample coefficient update that does not click | G2 | primitive | new | 2 | open | `unminted` |
| `audio-dsp/WV7` | the envelope: attack, decay, sustain, release, in samples | G2 | primitive | new | 2 | open | `unminted` |
| `audio-dsp/WV8` | the delay line and the reverb built from it (comb and allpass stages) | G2 | primitive | new | 2 | open | `unminted` |
| `audio-dsp/WV9` | the mixer: gain, pan, scaling by voice count, soft saturation | G2 | primitive | new | 2 | open | `unminted` |
| `audio-dsp/WV10` | the synth patch: one typed value wiring G2 units, a chord as a set of pitches over one patch, rendered to a sample buffer | G3 | primitive | new | 3 | open | `unminted` |
| `audio-dsp/WV11` | the WAV writer: RIFF PCM at 16, 24 and 32 bits | G5 | primitive | new | 3 | open | `unminted` |
| `audio-dsp/WV12` | the WAV reader: RIFF PCM into the source type, a malformed file refused, the rule for a foreign sample rate | G4 | primitive | new | 4 | open | `unminted` |
| `audio-dsp/WV13` | the reference-render gate: a suite phase rendering each fixture and comparing bytes against its pinned WAV | G5 | tool | new | 1, 2, 3, 4 | open | `unminted` |
| `audio-dsp/WV14` | the render-cost measurement for a reference patch, recorded beside real time | G3 | tool | new | 5 | open | `unminted` |

### Coverage

Requirement 1: `WV1`, `WV2`, `WV3`, `WV13`. Requirement 2: `WV4` to `WV9`,
`WV13`. Requirement 3: `WV10`, `WV11`, `WV13`. Requirement 4: `WV1`, `WV12`,
`WV13`. Requirement 5: `WV14`. Every row names a requirement. Every row is
`new`, and §3 shows nothing under G1's type, G2 or G3; `WV11` and `WV12` sit on
crossings that are built, and the code over them is new.

## Resume state

Opened 2026-11-21 and paused the same day on the author's word: *"its not time
for this today i just needed to not lose it"*. Nothing designed. The first stage
when it resumes is `element-design` on `WV1`, since every edge above runs back
to it.
