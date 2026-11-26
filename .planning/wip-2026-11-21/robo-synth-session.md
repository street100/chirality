# robo-synth, as worked in session 2026-11-21

Not tracked doctrine. The goal and arcs are the record; this is what fed them.

## The method

Formant synthesis is source plus filter. A voice's source is the buzz, its
mouth the resonant peaks (formants) that make vowels; "ee" and "ah" differ
mostly in where F1 and F2 sit. Every robot voice keeps the mouth and swaps the
buzz. A synth chord as the source gives the chord voice.

    words -> phonemes -> mouth track (formant targets over time)
                                   | moves
    source (patch, chord, recording) -> formant filters -> reverb -> out

Formant filtering happens once. The filters are linear, so filtering a chord
equals filtering each note and summing. That is `voice/VO8`'s law: per-note
mouths with zero variation equal the shared mouth byte for byte. Per-note
mouths are worth their cost only when notes differ (a bigger mouth on the low
note, offset timing), which moves the sound from one robot in chords toward a
choir.

A chord also helps intelligibility: a formant is heard only where the source
has partials, and a chord spreads partials across the spectrum.

## Floaty, by lever (feeds `voice/VO7`)

| harsh | floaty |
|---|---|
| impulse or raw saw source, strong highs | darker source, spectrum tilted down before the formants |
| narrow formants, ringing | wider formant bandwidth |
| formants jump between phonemes | long glides, slow attack and release |
| loud bright consonants | quieter, lowpassed, shorter bursts |
| flat pitch | slow drift, light vibrato, gliding chord tones |
| dry | reverb, delay, chorus, the largest single lever |
| aliasing oscillators | band-limited (PolyBLEP) |
| summed voices clip | scale by voice count, soft saturation |

Breath (filtered noise mixed into the source) is the cheap airy lever.
Consonants carry intelligibility, so float trades against it; one
articulation-to-float control per voice makes the trade explicit.

## Prior art named in session

Channel vocoder and talk box need a human voice. Formant synthesis (Klatt
1980, DECtalk, SAM on 8-bit machines) and LPC (Speak & Spell) need none, and
ran on integer hardware. Text to phonemes for English is the hard layer;
CMUdict is the usual dictionary. None of these were pinned; `voice/VO1`,
`VO2` and `VO10` owe a `research` run before design.

## Live sound (feeds `synth-tui/UI1`)

- Pipe raw samples into a player (`aplay` reaches PipeWire on a desktop).
  Cheapest; waits on `tool-authority/TA16`.
- Direct ALSA ioctls on `/dev/snd/pcmC*D*p`, in `E99`'s per-request shape. On
  a desktop the sound server usually holds the device already.
- The sound server's own protocol: largest.

One thread, so one poll loop over keys and the audio descriptor. A blocking
write paces the loop by itself; the risk is a redraw that overruns the period.

## Keys

A plain terminal sends presses only. A held-key keyboard needs release events
from an extended keyboard protocol (kitty's), which some terminals offer.
Otherwise notes are fixed length, toggled or latched (`synth-tui/UI6`).

## Arithmetic

The tree has no float. Classic audio DSPs were fixed point, a 32-bit wrapping
phase is a free modulo for oscillators, `E189`'s `mulhi` is the Q31 multiply,
and fixed-point output is byte-identical across runs, which turns reference
WAVs into gates. Low-cutoff high-resonance filters need coefficient width
stated (`audio-dsp/WV6`).
