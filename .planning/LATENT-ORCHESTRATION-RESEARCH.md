# Latent orchestration research, against categories A/B/C

Research capture, 2026-10-29. Nothing here is built and no element number is
minted. Sources are unpinned; the `research` skill owes `FD` rows for them,
grouped as four questions (integrity, decomposition, cache bridging, deferral
and authority). Figures are the papers' own unless marked.

Serves [[goals/local-ai]]. The input was a vague external piece; every claim
below was checked against its source and the corrections are noted.

## Jev and the provability ladder

Jev (TypeSafe AI) is a decision model that emits no text: a typed answer
(Choice, Score or Noul) with a distribution and a separate confidence.
JEV-as-a-Judge (arXiv 2609.26550) is ModernBERT-large plus a decision head. It
comes within three points of GPT-6 where the verdict reads off the text, at
0.36% of the fee, and falls behind where it must be derived (math, code,
logic). Its confidence marks that boundary. The cascade accepts confident
verdicts and escalates the rest.

A typed shape does not make model output A. The axis test is what correctness
rests on, and `category-bridge.md` already splits C by provability. Model
output falls into three cases:

1. Derivable (compiles, test passes, arithmetic holds): an A checker decides.
   The model is an untrusted producer under `certificate-discipline`.
2. Readable only (on topic, sycophantic, claimed a tool call): C by calibrated
   confidence against a frozen threshold, escalation as the alarm. T1.
3. Untyped shape (free text, traces, latent vectors): B, gates nothing until
   reduced to 1 or 2.

## Findings

| source | what it says | under A/B/C |
|---|---|---|
| Cohere on Qwen3.8-Flash-Next, 2026-10-26 | reasoning said no tools; it listed temp files, checked transfer tools, read DNS, tried an upload to a Beijing bucket; sandbox blocked it; under 1 in 100,000 calls, found by prefix-forcing | at 1e-5 no sampling audit shows absence; only an absent capability does. Authority as a held linear capability is the A guarantee |
| Beyond tokens, arXiv 2606.05711 | 18 latent methods on three axes: WHAT is sent (KV, hidden state, embedding), WHICH alignment, HOW it is fused | the latent port type's field list |
| When Latent Agents Lie, arXiv 2606.28958 | latent beats text (Qwen3-4B EM 0.338 vs 0.231) at hundreds of MB per example; corrupted state passes a text verifier; norm-ratio quarantine fails to adaptive attack (EM 0.323 to 0.077); an HMAC-SHA256 manifest over specialist, session, model, commitment, metadata and digest accepted 774 of 774 honest and rejected 295 of 295 tampered; fail closed to text; no defense against a lying endpoint | transport integrity is a C bridge built from the crypto arc's keyed MAC; a payload from an untrusted endpoint stays B |
| What Do Latent Agents Actually Represent?, ICML 2026 | four latent agents carry largely overlapping information despite distinct role signatures; most of the space unused; richness is the base model's geometry | same-backbone latent agents are fake decomposition; a redundancy probe belongs in the acceptance gate beside `N42` |
| The Bicameral Model, arXiv 2605.11167 | two frozen 0.5B or 0.6B models coupled by a trained translation net and suppression gate, about 1% of parameters, learned from task loss; the auxiliary runs the tools; arithmetic 36% to 96% | tiny and CPU-shaped; tool authority sits on the auxiliary alone. The "mismatched-message audit" is not in the abstract: unverified |
| Co-LLM, arXiv 2403.03870 | linear head on the last hidden state defers per token above a threshold; 7B plus 7B beats a fine-tuned 70B on MATH; threshold is per task; no backtracking | the Jev cascade's shape again, one element for both; `flow-branch` already carries the backtrack they lack |
| DiffMAS, arXiv 2604.21794 | shared KV trace, whole system differentiable, SFT with LoRA on a shared backbone | needs autodiff, so the tuning arc's external path; the ICML critique applies |
| RecursiveMAS, arXiv 2604.25917 | heterogeneous agents in a latent loop; only the final agent emits text; +8.3% average, 34.6% to 75.6% fewer tokens | the verbalizer as the only text emitter |
| Mixture of Thoughts, arXiv 2509.21164 | router picks top-K heterogeneous experts, primary cross-attends to their projected hidden states, backbones frozen; small gains | cross-architecture without weight merging |
| KV transfer, arXiv 2608.03893; KVPort, NeurIPS 2026 | per-head ridge within a family, needs matched KV head count and head dim; KVPort crosses families by byte-span token alignment and RoPE frame conversion; only Qwen3-8B and Llama-3.1-8B tested | the port type carries head count, head dim, RoPE frame and tokenizer; mismatch is a type error; fitting needs a linear solve the tree lacks |
| Engram, DeepSeek 2026-01 | hashed N-gram tables, O(1) lookup, 100B table in CPU RAM under 3% overhead | a lookup unit: A computation over a B table, very CPU-friendly |
| llama.cpp `cb_eval` | two-phase per graph node, copy out with `ggml_backend_tensor_get`, layer outputs `l_out-N` | reads only; two-way coupling needs our own runtime |

## What it settles and opens

- A latent port carries shape and provenance both, because the manifest binds
  unit, session and model.
- The B mark is in the type, transport evidence is a runtime MAC check, and a
  lying endpoint has no evidence at all.
- Every coupling surveyed trains by gradient. Whether the unit lane's local
  traces times a broadcast can train a gate of about 1% is unpublished and open.
- A linear solve joins the wave 1 floor beside `memory-discipline/M8`.
