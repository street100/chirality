# The language lobes system: outline and size

Design capture, 2026-10-30. Nothing here is built and no element number is
minted. Sits on `.planning/NATIVE-MODEL-SHAPE.md`. Sections 3 to 5 are a proposal.
Sources are unpinned, and most were read as search summaries.

The author's direction for this work, verbatim:

> "I want to start with 100 examples per lobe (we're going to go with calling
> groups dedicated to one kind of semantic idea) per coverage exposure category
> in each."

Language is the focus. This settles question 2 of `NATIVE-MODEL-SHAPE.md` section
7, against the verdict-first recommendation made there.

The word was already waiting: `AI-LANE-GAP.md:133` says dedication "is what turns
a population into a lobe", and `unit-lane/N40` is that field.

## 1. Readings to confirm

- **TRN** is the thalamic reticular nucleus.
- **"coverage exposure category"**: the kinds of exposure that together cover a
  lobe's domain. For a morphology lobe: inflection, derivation, compounding,
  irregulars and so on. Each gets 100 examples.
- **"split"**: a lobe that segments input into the units the other lobes consume.
  This reading is the least certain of the three.

## 2. What the research says

**The anatomy cannot be read off, which supports the author's call.** Fedorenko's
group reports syntax spread across the language network, with every region that
responds to syntax at least as sensitive to word meaning. So a syntax lobe beside
a meaning lobe is an engineering decomposition and has no cortical twin. That has
one consequence, in section 3's redundancy gate.

**TRN is a gate on relays.** It is entirely inhibitory, wraps the thalamus, and
acts on thalamic relay cells. It is divided into modality-specific sectors defined
by the relays they project to, and prefrontal input targets sectors, which may
select relevant signals and suppress distractors. Crick called it the guardian of
the gateway. Two consequences:

- A TRN alone routes nothing. The system needs relay populations between lobes,
  and TRN inhibits relays.
- A second TRN under the main one has no exact biological twin. The nearest thing
  is a sector with its own teacher. This is a design choice, and a clean one.

**Thalamus in language gates and holds no language.** The selective engagement
model (Crosson 1985, and a 2013 Frontiers review) has thalamus monitoring language
activity without performing linguistic operations. A 1997 review reports no
consensus on the role, so this is one position among several.

**Thalamus can also supply the learning signal.** O'Reilly et al. 2021: top-down
predictions reach the pulvinar weakly, the outcome arrives by sparse bursting
drivers about every 100 ms, and the gap is a temporal-difference error driving
local changes across cortex. Their large visual model learned shape categories
from prediction alone. This is vision. No language result turned up.

**No learned TRN found.** The TRN models that turned up are biophysical or study
propagation and oscillation. One search, so weak evidence, but teaching a TRN to
route looks unprecedented.

**100 per category has precedent as a test size.** BLiMP-NL uses 100 pairs per
paradigm in its large set, and BLiMP uses 1,000 per paradigm across 67 paradigms
in 12 categories, generated from grammar templates. BLiMP covers syntax, morphology
and semantics, with no phonology or pragmatics category in the sources read. No
precedent turned up for 100 as a training size under a local rule.

## 3. The system, top down

| layer | parts | A/B/C |
|---|---|---|
| main TRN | sectors over whole systems; language is one sector | gate rule A, gate weights B |
| language TRN | one sector per language lobe; taught separately | gate rule A, gate weights B |
| relays | one population per lobe boundary; compares prediction with outcome | arithmetic A |
| lobes | split; sound and letter; morphology; word meaning; syntax; sentence meaning; discourse and pragmatics | arithmetic A, weights B |
| fast store | one-shot exact recall, shared | A over B |
| modulators | a centred prediction error per lobe and per task; written only under a held capability | C at the write |
| readout | the only token emitter | A over B |
| bench and gates | section 5 | C |

**Three invariants the language can hold.**

1. **TRN carries no content.** A TRN's output type is inhibition with no payload,
   so a gate cannot become a second language pathway. This is selective engagement
   stated as a port type.
2. **A lobe never writes its own learning signal.** From `NATIVE-MODEL-SHAPE.md`.
3. **Each lobe's boundary has its own type.** The splitting law says a split is
   real only if the halves' types differ. Morphology's output code and syntax's
   output code are different types, or the lobes are one lobe.

**The redundancy gate.** The ICML latent-agents result found role-labelled agents
carrying largely overlapping information. Fedorenko predicts the same pressure
here. So a probe measures overlap between lobes, and two lobes that fail it merge.

**Teaching the language TRN.** Proposed and untested: it runs its own three-factor
rule, where opening a gate is the action and the drop in downstream prediction error
is the signal. Its examples are routing cases: an input, and which lobes it needed.
Language TRN trains after the lobes it routes have started to work, because a gate
over untrained lobes has nothing to measure.

## 4. Scale of the first test

By arithmetic, using the assumptions shown.

| quantity | value | assumption |
|---|---|---|
| lobes | 8 | the 7 above plus language TRN |
| categories per lobe | 12 | borrowed from BLiMP's count; the real number is unset |
| examples | 9,600 | 8 x 12 x 100; add held-out sets on top |
| ticks per pass | 720k | 15 tokens per example, 5 ticks per token |
| neurons | 40k | 5k per lobe |
| synapses | 4M | 100 each: 4 MB weights at 8-bit, 8 MB traces at 16-bit |
| per tick | 40k neuron updates, 200k synapse events | 5% active |

So the example count is small. Memory fits anywhere. Compute is where it bites.

### Measured 2026-10-30: the native loop today

One membrane update per neuron, 100k neurons for 100 ticks, 10M updates, through
`pool-read`, `unpack-u32`, `pack-u32`, `pool-write`, the only in-place path the tree
has. Against the same loop in `gcc -O2`. Five runs each on this sandbox. Both exit
112, so both computed the same state.

| | median | per update | peak RSS |
|---|---|---|---|
| gcc -O2 | 16 ms | 1.6 ns | 8 MB |
| chirality, `Pool` | 1,168 ms | 117 ns | 547 MB |

That is 73x, and about 55 B allocated per update with nothing reclaimed. This
answers the verdict `NEUROMORPHIC-TRANSFORMER-MECHANICS.md` section 11 owes on
per-element `Pool` writes: **not affordable.** At neuron updates alone, 40k neurons
allocate 2.2 MB a tick, so 7.5 GB is gone in about 3,400 ticks, against 720k per
pass. Today the first test does not finish one pass. `memory-discipline/M9` then
`M8` are a hard floor.

One loop on one host, so read it as an order of magnitude.

A second session the same day, on a quieter host, with pure CPython beside it and
the arithmetic alone with no store at all:

| | median | per update |
|---|---|---|
| gcc -O2, array loop | 12 ms | 1.2 ns |
| chirality, `Pool` | 788 ms | 79 ns |
| CPython 3.11, list | 936 ms | 94 ns |
| gcc -O2, arithmetic alone | 20 ms | 2.0 ns |
| chirality, arithmetic alone | 34 ms | 3.4 ns |

So the `Pool` path sits at CPython's speed, and the arithmetic alone is 1.7x gcc.
About 96% of the `Pool` loop's time is the store path and its allocation rather
than the arithmetic. The scalar loops are one serial dependency chain, which is why
gcc's scalar figure is slower than its array figure, so 1.7x is not a forecast for
the array loop after `M8`. numpy is not installed here and was not compared.

### Estimated per pass

Synapse events are unmeasured and assumed at 5 ns in C.

| path | per tick | per pass | 20 passes |
|---|---|---|---|
| C, single core | 1.1 ms | 13 min | 4.4 h |
| chirality after `M8`, at the 5 to 8x band | 5.5 to 9 ms | 1.1 to 1.8 h | 22 to 36 h |

The 5 to 8x band predates the migration. The 2026-10-31 driver reads 3.3x on a
one-load read, with no store figure yet, so `M8` has to re-measure it. Lobes are a natural
parallel split over 12 cores, which needs the concurrency arc and is not counted.
A rule search needs many such runs, which is why the emitted loop is real work here.

## 5. Size of the project

⚑ 2026-10-31: `E39` joined the floor, since `M9` blocks on its effect-row seat. The
memory and speed asks against this workload, with their gaps, are in
`docs/benchmarks/neuron-loop-allocation.md`.

| group | what | rows open today | new rows | total |
|---|---|---|---|---|
| numeric and memory floor | `E39`, `M9`, `M8`, `N1` to `N5`, Q tower, integer `exp`, RNG, shaped array, linear solve | 8 | 5 | 13 |
| neuron types | `N6`, `N7`, `N12` to `N16`, `N32`, `N35`, plus two-compartment, burst mode, plateau, TRN and relay units | 9 | 4 | 13 |
| lobes and routes | `N17` to `N20`, `N31`, `N36` to `N40`, plus relay routes, nested TRN sectors, typed lobe messages | 10 | 3 | 13 |
| stepping | `N21` to `N23`, `N30`, plus per-lobe parallelism | 4 | 1 | 5 |
| learning | `N24` to `N26`, `N33`, `N34`, plus centred baseline, one-shot rule, modulator capability, TRN gate rule, relay prediction error | 5 | 5 | 10 |
| bench and gates | `N11`, `N27` to `N29`, `N41`, `N42`, plus rule bench, baselines, shuffled-modulator gate, redundancy probe | 6 | 4 | 10 |
| language | encoder, readout, corpus format, template generator, label gate, category taxonomy | 0 | 6 | 6 |
| **total** | | **42** | **28** | **70** |

The new-row count is a first pass and will grow, since designs reveal elements.

**Numbers.** A band says where to look first and owns nothing: an arc with no band or
a full one mints the next number free tree-wide (`tools/pack/pack.py`, `mint_mode`). So
numbering blocks nothing. An earlier note here that seventy rows needed a new block was
wrong.

**Time.** Measured rates, from dates in `docs/elements/catalog.md` and commit
close-outs: about 7 elements a week across August and September, some under an
earlier lighter pipeline, and about 2.5 a week in October's first half under the
full one. Work is bursty. At 2.5 to 7 a week, 70 rows is **10 to 28 active weeks**.
That ignores the 9,600 examples, the emitted-speed work and any failed rule.

**Tokens.** Six pipeline stages at the 160k to 300k per agent measured on
2026-09-29 is about 1M to 1.8M per element, or **70M to 125M tokens** across 70.

**Order, and where each stage first answers something.**

| stage | delivers | rows | first answer |
|---|---|---|---|
| 0, scout, if ruled | one lobe in C on shredtower, outside the tree | 0 | does the rule beat both baselines at all, in days |
| 1, floor | fast in-place integer arrays | 12 | the native loop's real ratio |
| 2, one native lobe | units, one population, trace, modulator, bench | about 20 | one lobe learns natively |
| 3, routes | relays, TRN, nested sectors, typed messages | about 12 | two lobes talk, and a gate helps or fails |
| 4, language | corpus, generator, all lobes | about 15 | the full 100-per-category test |
| 5, language TRN taught | gate rule, consolidation | about 10 | the second TRN earns its place or goes |

## 6. The risks, in order

1. **The learning rule may not reach language.** Unprecedented, per
   `NATIVE-MODEL-SHAPE.md` section 3. Stage 0 or stage 2 finds out.
2. **100 examples may only teach rote.** Each category needs a held-out set from
   the first day to tell learning from memorizing. The lexicon may need far more.
3. **Lobes may refuse to separate.** Fedorenko's result predicts pressure toward
   one blended network. The probe measures it.
4. **The teacher for a TRN is unproven.** Nobody found doing it.

## 7. Sources

- Fedorenko, MIT McGovern summary: https://mcgovern.mit.edu/2025/01/23/evelina-fedorenko-receives-troland-award-from-national-academy-of-sciences
- TRN sectors and attention: https://pmc.ncbi.nlm.nih.gov/articles/PMC6773087 , https://pmc.ncbi.nlm.nih.gov/articles/PMC3044616
- TRN subnetworks, frontiers: https://public-pages-files-2025.frontiersin.org/journals/systems-neuroscience/articles/10.3389/fnsys.2018.00041/text
- Thalamic gating model: https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7053175/
- Thalamus in language, reviews: https://pmc.ncbi.nlm.nih.gov/articles/PMC3712252 , https://frontiersin.org/articles/10.3389/fpsyg.2021.682199/full , https://link.springer.com/doi/10.1007/s11910-022-01242-2
- O'Reilly et al., Deep Predictive Learning in Neocortex and Pulvinar: https://arxiv.org/pdf/2006.14800
- BLiMP: https://arxiv.org/pdf/1912.00582
- BLiMP-NL: https://data.ru.nl/collections/ru/cls/blimp-nl_dsc_550
