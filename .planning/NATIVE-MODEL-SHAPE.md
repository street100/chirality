# The native model: a first shape, learning first

Design capture, 2026-10-30. Nothing here is built and no element number is
minted. Sections 1 to 3 report sources. Sections 4 to 6 are a proposal and every
part of them is open. Sources are unpinned; the `research` skill owes `FD` rows.
Several reads were abstracts or search summaries, and section 8 marks which.

Serves [[goals/local-ai]] condition 3. Sits on
`.planning/NEUROMORPHIC-TRANSFORMER-MECHANICS.md` (the `M` and `C` numbers) and
`.planning/LATENT-ORCHESTRATION-RESEARCH.md`. Direction stays the author's:
neuromorphic supplies the arithmetic and the structure, and the transformer
states what that arithmetic has to compute.

## 1. KV is a foreign-model concern

A KV cache is per-token key and value tensors, one set per attention layer, and
it grows with the context. It is what quadratic attention needs. Three things
already in this tree argue against building it natively.

- C2 and C3: the memory read is the bill, about 700x an add, and batch-1 decode
  reads every weight per token. A growing cache adds to the same bill.
- M29: linear attention replaces the cache with a fixed-size state,
  `state = decay * state + outer(k, v)`. That is the LIF membrane update at
  matrix scale. SpikeGPT is built on this observation.
- When Latent Agents Lie measures full-KV exchange at hundreds of MB per example.

So the native model's working memory is a leaky state of fixed size. The KV
cache-in-port and ridge bridge rows apply only at the seam with foreign models.

The cost is recall. A leaky state forgets exact content, and a cache does not.
Section 4 gives that job to a separate fast store.

## 2. What makes three-factor learning good

| property | evidence | consequence here |
|---|---|---|
| Online, with no stored history | BPTT stores all states and replays them backward; e-prop's forward update fits in a per-synapse eligibility trace (Millidge 2025; Bellec 2020) | one or two words per synapse (M22); memory scales with synapses and never with sequence length |
| The trace bridges the delay to the outcome | a trace lets older coincidences still earn credit; a few hundred ms in reinforcement learning, about an hour for synaptic tagging (Fremaux and Gerstner 2016) | the trace's time constant is a declared value on the rule |
| The signal is centred | the modulator must average zero; a wrong baseline breaks learning; one running average fails with tasks in parallel (Fremaux and Gerstner) | the third factor is a prediction error, with its baseline kept per task |
| Learning stops when prediction is right | TD-STDP learns only while the TD error is nonzero (Fremaux and Gerstner) | no error, no writes, so a settled network spends nothing on learning |
| The signal is per neuron | `L_j = sum_k B_jk (y_k - y*_k)`: each neuron reads its own fixed mix of the output error vector; random fixed `B` gave similar TIMIT results to symmetric (Bellec) | see the `N25` flag below |
| Slow variables carry the power | LIF-only networks do not reach good TIMIT even under BPTT; with adaptive thresholds they gain LSTM-like capability (Bellec) | `N32` and adaptive thresholds are required from the first unit |
| Modulators can be small | low-dimensional modulatory populations gate updates, with fixed random feedback (arXiv 2605.00402) | `N35`, `N25` |

⚑ **`unit-lane/N25` reads "one channel".** Bellec's channel is the output error
vector, and each neuron's read differs through `B`. Bellec keeps a global signal
only as a baseline, and Fremaux and Gerstner call covariance learning under a
scalar signal slow, typically thousands of trials. If "one channel" means one
delivery path, `N25` holds. If it means one scalar, it is the weak form. This
wants a `revisit` before `N25` is designed.

## 3. Where it fails

Stated plainly, because the design has to survive all of it.

- **Depth.** Broadcast alignment does not reach backprop on difficult image
  classification (cited inside Bellec). A DFA scaling study on decoder-only
  transformers found no regime where the loss is worth the saved compute (2022).
  An ICLR 2026 paper says DFA performs poorly on modern transformers.
- **Language.** No local-rule language model turned up. SpikeGPT, the nearest
  object, is trained by backprop. E-prop on realistic language is listed as
  unvalidated, and a 2026 survey says the highest demonstrated scales stay with
  global error propagation. One search finding nothing is weak evidence of
  absence, and it is still the state of what I found.
- **The approximation.** E-prop learns slower than BPTT and drops the recurrent
  route, and Bellec shows a modified task BPTT learns and symmetric e-prop does
  not.

So the outcome is uncertain, and this is research with a real chance of a
negative result. Section 5's baselines exist to find that out early.

## 4. The shape, proposed

| part | what it is | A/B/C | rows |
|---|---|---|---|
| input | a fixed hash from token to a sparse population code, Engram's trick with nothing trained | A | new |
| core | a few local recurrent populations of two-compartment adaptive units, k-WTA sparse, integer weights, sparse fixed long-range links | arithmetic A, weights B | `N15`, `N17`, `N18`, `N32`, `N38`, M21 |
| working memory | slow thresholds plus the fixed-size leaky state | A over B | `N32`, M29 |
| fast store | a one-shot plastic population: a plateau strengthens inputs active seconds around it | A over B | new, `N30` |
| modulators | small populations, each with a fixed random projection and a centred prediction error | C at the write | `N25`, `N34`, `N35` |
| readout | a linear layer, the only part that emits tokens | A over B | new |
| acceptance | the baselines of section 5 | C | `N42`, `N28` |

Why each departs from a plain e-prop network:

- **Shallow and recurrent.** Depth is where broadcast feedback fails, so the
  design spends its capacity on recurrence and sparse long-range links, the
  structure arXiv 2605.00402 uses. This is my inference.
- **Two compartments.** Sacramento 2018, Payeur 2020 and BurstCCN 2022 put the
  error at the apical dendrite, with bursts setting the sign of the change. The
  per-neuron signal then arrives at a local address, which is the compartment
  address `N18` and `AI-LANE-DENDRITES.md` section 4 already call for.
- **Sparse activity.** C1 to C3 say the mechanic worth having is the one that
  avoids a weight read. k-WTA does that. M31's caution stands: skipped work has
  to beat dispatch cost, and that gets measured.
- **A fast store.** BTSP strengthens inputs active seconds before and about a
  second after one plateau, in one shot, which STDP's repetition cannot do. The
  plateau is the same object as step 4 in `AI-LANE-DENDRITES.md`. It takes the
  exact-recall job a KV cache did.
- **Diverse modulators.** Dopamine neurons carry a range of discount factors
  that look cell-specific (Masset 2025) and asymmetric error scaling (Dabney).
  `N34`'s channels are the home.

**The invariant the language gives us.** The modulator is the model's reward
line. A model that can write its own learning signal can reward itself, so a
unit's own output never reaches its modulator. Write access is a held linear
capability, and the sources feeding it are the next-token error and verdicts
from A checkers or the C cascade. This is also where the two halves of this
session meet: the orchestration tool's typed verdicts become the third factor.
No source proposes this. It follows from A/B/C and it is untested.

**Size, by arithmetic only.** 100k neurons at 100 synapses each is 10M synapses:
10 MB of 8-bit weights and 20 MB of 16-bit traces. At 5% active and about 5 ops
per neuron and per synapse event, a tick is about 3M integer ops, so 300 ticks a
second at 1e9 ops per second, or about 60 characters a second at 5 ticks each.
This ignores memory stalls (C2), and chirality's emitted speed for such a loop
is unmeasured. It says the idea fits a CPU. It says nothing about quality.

## 5. Build the learning system first

The rule is a value and the network is a value, so the first thing built is the
bench that runs any rule on any network and records it: `N26` (rule as a port),
`N39` (network value), `N11` (trace), `E197` (record request). Candidate rules
sit behind one port: e-prop, burst-dependent, BTSP, a delta-rule readout.

Each rung is a gate that can fail.

| rung | test | what it must beat |
|---|---|---|
| 0 | next-character prediction on a small corpus, held-out bits per character | establishes two baselines: an n-gram table, and a fixed random reservoir with a ridge readout (M26) |
| 1 | the same task with plasticity in the core | both baselines, at equal memory. Failing here means the rule added nothing over random recurrence |
| 2 | the modulator shuffled | performance must fall, or the signal is doing no work. This is the local form of the mismatched-message audit |
| 3 | delayed credit, the evidence-accumulation task in Bellec | a network with traces disabled |
| 4 | a second corpus after the first | no-consolidation forgetting, measured, then `N33` against it |
| 5 | one-shot recall through the fast store | the leaky state alone |
| 6 | verdicts as the reward channel | the next-token error alone |

## 6. What it owes

Floor, all A: `memory-discipline/M9` then `M8`, an integer RNG, the Q-format
tower, integer `exp`, integer `sqrt` (`N2`), a shaped array over `M8`, a linear
solve for rung 0's ridge. Float is not needed by any part above.

Candidate rows, unminted and not yet on a roster:

- the token hash to a population code
- the apical compartment and burst multiplexing, or an amendment to `N18` and `N30`
- the one-shot rule and the fast store
- modulator write authority as a linear capability
- a per-task centred baseline for the third factor
- the rule bench and the baselines gate, or an amendment to `N42`
- the readout as the only token emitter

## 7. Questions for the author

1. **Scout outside the tree, or native only?** Native stays the model either way.
   The floor is unbuilt and section 3 says the rule may not reach language. A
   scout on shredtower answers rungs 0 to 2 within days, and it would be
   thrown away afterward. Recommended, because it tests the riskiest claim first.
2. **What is the first real job?** Language generation is where evidence is
   weakest. A typed verdict unit is classification under a delayed signal, which
   is where e-prop has evidence (TIMIT, 61 phoneme classes). Recommended: the
   judge first, language after, with the ladder above run regardless.

## 8. Sources, and how far each was read

Paper body read for the points used: Bellec et al. 2020, Fremaux and Gerstner
2016 (first half). Abstract only: Millidge 2025, arXiv 2605.00402, arXiv
2608.19995. Search summaries only: everything else, including the DFA papers,
the dendritic papers, BTSP, the dopamine papers and SpikeGPT.

- Bellec et al. 2020, e-prop: https://pmc.ncbi.nlm.nih.gov/articles/PMC7367848/
- Fremaux and Gerstner 2016: https://pmc.ncbi.nlm.nih.gov/articles/PMC4717313/
- Millidge 2025, Generalising E-prop to Deep Networks: https://arxiv.org/abs/2512.24506
- E-prop on language, open problem summary: https://www.emergentmind.com/open-problems/scaling-e-prop-approximate-algorithms-to-realistic-language-tasks
- Structured recurrent SNNs without backprop: https://arxiv.org/abs/2605.00402
- The Forward-Backward Disconnect: https://arxiv.org/abs/2608.19995
- DFA scales to modern tasks, 2020: https://alphaxiv.org/overview/2006.12878v2
- Scaling Laws Beyond Backpropagation, 2022: https://neurips.cc/virtual/2022/64571
- Scaling Direct Feedback Learning, ICLR 2026: https://iclr.cc/virtual/2026/poster/10007774
- Sacramento et al. 2018: https://arxiv.org/pdf/1810.11393
- Payeur et al. 2020: https://www.biorxiv.org/content/10.1101/2020.03.30.015511.full.pdf
- BurstCCN, NeurIPS 2022: https://proceedings.nips.cc/paper_files/paper/2022/file/99088dffd5eab0babebcda4bc58bbcea-Paper-Conference.pdf
- BTSP in neocortex, 2025: https://www.biorxiv.org/content/10.1101/2025.11.07.687250.full.pdf
- BTSP, Magee seminar abstract: https://srp.med.stanford.edu/wu-tsai-neuro-seminar-w-jeff-magee-srp-livestream-locations-october-9-2025
- Masset et al. 2025, multi-timescale dopamine: https://ideas.repec.org/a/nat/nature/v642y2025i8068d10.1038_s41586-025-08929-9.html
- SpikeGPT: https://arxiv.org/html/2302.13939v5
