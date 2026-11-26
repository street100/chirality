---
node: arc-voice
layer: navigation
related: [arcs/README, goals/robo-synth, arcs/audio-dsp-arc, arcs/synth-tui-arc, status-ledger, index]
status: current
updated: 2026-11-21
---

# Arc: voice, a mouth over any source

- goals: [[goals/robo-synth]], conditions 3, 4 and 5: "**Anything is a
  voice.**", "**The floaty controls.**" and "**Words in.**", quoted whole in the
  goal file. Condition 3 counts a loaded recording as a source, added by the
  author 2026-11-21.
- reserved element block: **none**. Rows carry arc-local ids `VO1` and up, per
  [[decisions/decision-work-ids]], and map to an element or to `unminted`. `VO`
  occurs nowhere under `docs/`, `records/`, `.planning/`, `lib/` or `prog/`,
  measured 2026-11-21.
- build-state authority: [[status-ledger]]
- checklist: none. No `records/` file holds this arc's history yet.

Opened 2026-11-21 on the author's direction *"create arcs"*.

## Why this arc exists

The goal's claim is that anything is a voice. That holds when one mouth, a
formant track computed from phonemes, filters every source
[[arcs/audio-dsp-arc]] can produce, a synth patch and a recording alike, and
when the result can be pushed from crisp toward floaty by declared controls.

It holds when a phoneme string and a line of typed text both render through at
least three different sources to reference WAVs, and when the shared mouth
equals the sum of per-note mouths whenever the per-note variation is zero.

## What the tree already holds

Measured 2026-11-21 at `860af138`. No bank names speech or formants.

| group | what exists today | where | rung |
|---|---|---|---|
| G1 inventory | nothing | | absent |
| G2 mouth | nothing. The filters it drives are `audio-dsp/WV6`, open | [[arcs/audio-dsp-arc]] | absent |
| G3 voice | nothing | | absent |
| G4 words | string primitives and a text matcher a phoneme reader could use | `lib/prelude/string.chiral`, `lib/text/matcher.chiral` | IMPLEMENTED |
| G5 timeline | nothing | | absent |

## What is missing, and its structure

| group | owns |
|---|---|
| G1 inventory | the phoneme alphabet and the formant target table for each phoneme |
| G2 mouth | the formant track over time with glides, the consonant noise shapes, and the filter bank the track drives |
| G3 voice | source plus mouth plus controls, the shared and per-note mouth modes |
| G4 words | the phoneme-string reader, the pronunciation dictionary, the rule for an absent word |
| G5 timeline | pitches and chords over time, aligned to the words |

### The edges that run against the order

| edge | direction | what crosses |
|---|---|---|
| G4 -> G1 | against | the dictionary's phoneme alphabet fixes the inventory. Choosing a dictionary chooses `VO1` |
| G3 -> G2 | against | per-note mouths need the track parameterised by a formant scale, so G2's track takes that parameter from the start |
| G2 -> audio-dsp | against, across arcs | glides move filter coefficients every sample, which `audio-dsp/WV6` owes |
| G5 -> G3 | against | a chord that changes mid-word changes the per-note mouth count, so the voice mode decides how voices enter and leave |

## REQUIREMENTS

1. **Every phoneme has a target.** Observed: the table's row count equals the
   alphabet's size, and a gate renders each phoneme through one fixed source
   against a reference WAV.
2. **Any source is voiced.** Observed: one phoneme fixture renders through an
   oscillator, a chord, noise and a recording, each against a reference, and the
   mouth's input type is the source type `audio-dsp/WV10` renders and
   `audio-dsp/WV12` decodes.
3. **Shared and per-note mouths agree where they should.** Observed: with zero
   per-note variation the per-note render equals the shared render byte for
   byte, and a varied fixture differs.
4. **The floaty controls move measured properties.** Observed: each control
   rendered at two settings, checked against a stated property (formant -3 dB
   width, the largest formant step between adjacent samples, the noise share of
   output energy).
5. **Words in.** Observed: a phoneme string and a typed line, each with a chord
   timeline, render to reference WAVs, and an absent word takes the stated rule
   in its own fixture.
6. **The dictionary is pinned.** Observed: the dataset sits under the tree's
   pin tool with its source and licence recorded, and loading checks the pin.

## Roster

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `voice/VO1` | the phoneme alphabet, chosen with the dictionary that uses it | G1 | decision | new | 1, 5 | open | `unminted` |
| `voice/VO2` | the formant target table: per phoneme, its class (vowel, nasal, fricative, plosive, approximant) and its formant frequencies, bandwidths and levels, from published measurements | G1 | primitive | new | 1 | open | `unminted` |
| `voice/VO3` | the mouth track: a phoneme sequence with durations into a formant trajectory with glides, parameterised by a formant scale | G2 | primitive | new | 1, 3, 4 | open | `unminted` |
| `voice/VO4` | consonant sources: frication, aspiration and plosive bursts, shaped per class | G2 | primitive | new | 1, 4 | open | `unminted` |
| `voice/VO5` | the formant filter bank the track drives, taking any value of the source type | G2 | primitive | connect | 2 | open | `unminted` |
| `voice/VO6` | the voice: a source, a mouth, the controls, and the shared or per-note mouth mode | G3 | primitive | new | 2, 3 | open | `unminted` |
| `voice/VO7` | the floaty controls: formant bandwidth, glide time, breath, consonant level, reverb send, and the articulation-to-float control moving them together | G3 | primitive | new | 4 | open | `unminted` |
| `voice/VO8` | the mouth-mode law: per-note with zero variation equals shared, as a gated property | G3 | law | new | 3 | open | `unminted` |
| `voice/VO9` | the phoneme-string reader over `VO1`'s alphabet | G4 | primitive | new | 5 | open | `unminted` |
| `voice/VO10` | the pronunciation dictionary, pinned and loaded | G4 | primitive | new | 5, 6 | open | `unminted` |
| `voice/VO11` | the rule for a word the dictionary lacks: letter-to-sound rules, or a refusal naming the word | G4 | decision | new | 5 | open | `unminted` |
| `voice/VO12` | the timeline: pitches and chords over time, aligned to word and phoneme boundaries | G5 | primitive | new | 2, 5 | open | `unminted` |
| `voice/VO13` | the voice fixtures, registered under `audio-dsp/WV13`'s gate | G3 | tool | connect | 1, 2, 3, 4, 5 | open | `unminted` |

### Coverage

Requirement 1: `VO1` to `VO4`, `VO13`. Requirement 2: `VO5`, `VO6`, `VO12`,
`VO13`. Requirement 3: `VO3`, `VO6`, `VO8`, `VO13`. Requirement 4: `VO3`,
`VO4`, `VO7`, `VO13`. Requirement 5: `VO1`, `VO9` to `VO13`. Requirement 6:
`VO10`. Every row names a requirement. `VO5` and `VO13` are `connect`: the
filter is `audio-dsp/WV6` and the gate is `audio-dsp/WV13`, both open; the
rest is `new`, and §3 shows nothing under G1, G2, G3 or G5.

## Resume state

Opened 2026-11-21 and paused the same day on the author's word: *"its not time
for this today i just needed to not lose it"*. Nothing designed. It waits on
[[arcs/audio-dsp-arc]] `WV1`, `WV6` and `WV10`. `VO1` and `VO2` need a
`research` run on published formant measurements and on the dictionary first,
and that can run before the audio floor exists.
