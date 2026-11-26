---
node: goal-robo-synth
layer: navigation
related: [goals/README, arcs/audio-dsp-arc, arcs/voice-arc, arcs/synth-tui-arc, goals/display, goals/ambient-primitives, target-tomodachi, decisions/decision-display-numerics, arcs/tool-authority-arc, arcs/terminal-arc, arcs/concurrency-arc, arcs/file-types-arc, records/author-calls, status-ledger, index]
status: current
updated: 2026-11-21
---

# Goal: a robot synth where anything is a voice

Stated by the author 2026-11-21, in session: *"open the goal i want to build a
robo synth where anything is a voice"*. It is an author call rather than a
derivation, on the precedent [[goals/README]] records for [[goals/display]] and
[[goals/local-ai]]. The session that preceded it fixed the method: formant
synthesis, where a source sound is shaped into speech by a mouth, and the
source is whatever synth the person builds. The author asked for the result to
sound floaty, and for the tool to be a TUI. The same day the author widened the
source to recordings: *"yes recordings as sources"*. No arc existed yet, so
nothing it was for moved.

## The claim, and where the project makes it

No tracked text claims audio. The one mention is an exclusion:

- [[target-tomodachi]] lists audio among the deliberate exclusions of that one
  target (`docs/definitions/target-tomodachi.md:76-77`). It rules nothing for
  any other program.

The tree text this goal stands on:

- [[decisions/decision-display-numerics]] rules fixed point with the scale in
  the type for display, and leaves the scale a per-lane choice
  (`docs/decisions/decision-display-numerics.md:70-76`). Its second reason,
  byte-identical output on every run, holds for a rendered sample as it holds
  for a pixel.
- `lib/prelude/prelude.chiral:36-38` closes the `Op` sum over integer ops, and
  `:73-74` carries `mulhi` and `mulhu`, built as `E189` for fixed-point
  multiply-accumulate.
- [[arcs/tool-authority-arc]] row `TA16` owns feeding a child's stdin, the
  first route by which samples reach a player.
- [[arcs/terminal-arc]] row `TM7` owns where the key decoder lives, and
  `lib/ports/tty.port:13-29` declares the keys and the raw-mode crossings a TUI
  reads through.

## What done means

Eight conditions. Seven hold an arc opened 2026-11-21, and condition 6 holds a
row on [[arcs/file-types-arc]].

1. **Audio numerics.** A sample and a coefficient are fixed-point types with
   the scale in the type, and saturating arithmetic is named. Observed: a gate
   phase refuses a fixture that adds two different scales, and renders a
   saturation fixture to a stated byte string. [[arcs/audio-dsp-arc]].
2. **The source.** A synth patch is a typed value built from band-limited
   oscillators, noise, filters, envelopes and chords, and it renders to PCM.
   Observed: a reference WAV per fixture patch, rendered byte-identical on every
   run, and a gate that fails on one changed byte. [[arcs/audio-dsp-arc]].
3. **Anything is a voice.** A mouth turns a phoneme sequence into a formant
   track over time, and that track filters any source: a patch condition 2
   builds, or a loaded recording. The mouth's input type is the source type and
   nothing narrower. A voice
   picks a shared mouth, one filter set over the whole chord, or per-note
   mouths, one varied track per note. Observed: one phoneme fixture rendered
   through at least four structurally different sources (one oscillator, a
   chord, noise, a recording), each against a reference WAV, and a per-note
   fixture whose output differs from the shared one. [[arcs/voice-arc]], with
   the recording decoder on [[arcs/audio-dsp-arc]].
4. **The floaty controls.** Formant bandwidth, glide time between phonemes,
   breath, consonant level and reverb are fields of the voice type, and one
   articulation-against-float control moves them together. Observed: a gate
   renders each control at two settings and checks a stated property of each,
   such as formant -3 dB width, the longest formant step between adjacent
   samples, and the noise share of output energy. [[arcs/voice-arc]].
5. **Words in.** A voice speaks a phoneme string, and then typed English text
   through a pronunciation dictionary with a stated rule for a word the
   dictionary lacks. Observed: a phoneme fixture and a text fixture render to
   reference WAVs, and an absent word takes the stated rule in a fixture of its
   own. [[arcs/voice-arc]].
6. **Voices persist.** A synth, a voice and a voice set (voices sharing one
   phoneme table) save to files and load back. Observed: a round-trip gate where
   save, load and save again are byte-identical, and a malformed file refused
   with a diagnostic. Row `file-types/K10` on [[arcs/file-types-arc]], which
   owns the kind.
7. **Live sound.** A voice plays through the desktop's audio while the TUI
   runs, rendered on the one thread the tree has. Observed: on the laptop, a run
   at a stated buffer size reports zero underruns over a stated duration.
   [[arcs/synth-tui-arc]]. It leans on `TA16`.
8. **The TUI.** From the terminal, a person builds a synth, builds a voice on
   it, auditions it, and saves the set. Observed: a scripted session fed through
   a pty, in the shape of `terminal/TM3`, ends with a saved file equal to a
   reference. [[arcs/synth-tui-arc]]. It leans on `TM7`.

## Arcs

[[arcs/audio-dsp-arc]] for conditions 1 and 2 and the recording half of 3,
[[arcs/voice-arc]] for 3 to 5, [[arcs/synth-tui-arc]] for 7 and 8, all opened
2026-11-21. Condition 6 is row `file-types/K10` on [[arcs/file-types-arc]],
which serves [[goals/readable-surface]] and owns the file kinds.

This section carries no element rows and no roster.

## State

Stated 2026-11-21, unbuilt, and paused the same day on the author's word:
*"its not time for this today i just needed to not lose it"*. Three arcs and
one file-types row are open, 39 rows in all, none designed. No line of audio
code exists in `lib/` or `prog/`.
What exists beneath it, measured 2026-11-21 at `860af138`:

- WAV output needs no new crossing: `open-create` (`lib/ports/file.port:15`)
  and `write-fd` (`lib/ports/fd.port:36`) are lowered.
- One loop can wait on keys and audio together: `poll` is on the permitted set
  (`lib/lowering/tal/target-linux.manifest:38`).
- Byte buffers with a 16-bit sign-extend exist (`lib/memory/buf.chiral:73-74`).
- A working TUI exists in `prog/scriba/`.

[[status-ledger]] carries no audio row.

## Honest limits

- **Integer arithmetic only, and the audio scale is unchosen.** The language
  has no float type (`lib/prelude/prelude.chiral:36-38`). The display ruling
  covers display; condition 1 applies its reasoning to audio and no ruling
  extends it. A resonant filter at low cutoff loses precision in fixed point
  and owes its coefficient width stated.
- **Every live route runs through host code that is not chirality.** A pipe to
  a player program runs that program and the desktop's sound server. A direct
  route speaks ALSA ioctls on `/dev/snd`, whose request families have no rows on
  the permitted set (its ioctl rows today are terminal requests,
  `lib/lowering/tal/target-linux.manifest`), and on a desktop running a sound
  server the device is usually held already. The kernel driver sits under
  both.
- **One thread.** The permitted set holds no `clone` or `futex`
  ([[arcs/concurrency-arc]] G1). Rendering and the TUI redraw share one loop,
  and a slow redraw is an underrun.
- **Terminals report no key release.** A held-key keyboard cannot end a note
  on a plain terminal. Release events need a terminal that speaks an extended
  keyboard protocol, so condition 8 owes a note model that works without them.
- **This sandbox has no PCM device.** `/dev/snd` holds only `timer`, measured
  2026-11-21. Conditions 1 to 6 are checkable here by reference WAV; condition
  7 is checkable only on the laptop.
- **Floaty is a taste.** Condition 4 checks that the controls exist and move
  measured properties. Whether the result sounds floaty is the author's ear.
- **Typed English needs outside data.** Condition 5's dictionary is an external
  dataset to pin and load, and its licence is unread.
- **Paused, with no lane.** The queue's robo-synth block records the pause,
  and the 2026-09-04 focus ruling holds work on local primitives until the
  crypto and enforcement arcs finish ([[records/author-calls]] `:434`). Audio is a local primitive, so the
  ruling admits it, and its place in the queue is unset.
