# Erdős problem #757: Lean proofs of 9001/17000 ≤ c ≤ 5/9

Erdős problem #757 ([erdosproblems.com/757](https://www.erdosproblems.com/757)) asks for the
largest constant `c` such that every finite set `A` of reals in which any four elements determine
at least five distinct differences contains a Sidon subset of size at least `c |A|`. It is
constant 5b in T. Tao's optimization-constants table. Before this work the best bounds were
`9/17 ≤ c ≤ 4/7` (Ma–Tang, arXiv:2602.23282).

This repository contains two Palomar entries:

| Entry | Statement | Challenge | Comparator config | Metadata |
| --- | --- | --- | --- | --- |
| Lower bound | `9001/17000 ≤ sSup {c \| IsAdmissible c}` | `Lower/Challenge.lean` | `Lower/comparator.json` | `Lower/formalization.yaml` |
| Upper bound | `sSup {c \| IsAdmissible c} ≤ 5/9` | `Upper/Challenge.lean` | `Upper/comparator.json` | `Upper/formalization.yaml` |

`IsSidon` and `IsAdmissible` are copied verbatim from the statement of the problem in
[google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures)
(Apache-2.0). The Challenges import Mathlib only.

* **Lower bound** (`OPL/Erdos757/LowerBoundK.lean`, `OPL/HenningYeoK/`): Ma and Tang's reduction
  to transversals of linear, F7-free 3-uniform hypergraphs, plus the Henning–Yeo transversal
  theorem re-proved with perturbed weights: `17000 τ ≤ 4009 n + 3990 m + 983 h` for linear F7-free
  3-uniform hypergraphs with no 3-regular sub-hypergraph.
* **Upper bound** (`OPL/Erdos757/FiveNinths.lean`): the self-similar family
  `S_{k+1} = O ∪ φ(S_k)` from an anonymous reader submission on
  [erdosproblemaday.com](https://erdosproblemaday.com/day/757-reader-five-ninths-refereed)
  (October 2026). The construction is the reader's; the proof for every `k` is ours.

Only the axioms `propext`, `Classical.choice` and `Quot.sound` are used; finite case analyses are
`decide +kernel` (no `native_decide`).

**Provenance.** `OPL/` is a port of the needed files of
[kyleglsn22-spec/open-problems-lab](https://github.com/kyleglsn22-spec/open-problems-lab/tree/83a444058b85a7d4d050e49a0946ce5313e2a298)
to Lean's module system and a newer Lean/Mathlib, with the formal-conjectures definitions copied
into `OPL/Erdos757/Statement.lean`. The generator scripts for the decide tables and the
hand-written notes live in that repository.

**Authorship.** Christopher Gilson directed the work and is responsible for it. The mathematics
and the Lean code were produced by AI agents (Claude Code, Anthropic) and checked by a separate AI
auditor session and by the Lean kernel; no human expert has reviewed the proofs.

Licence: Apache-2.0 (see `LICENSE`).
