module

public import Mathlib

/-!
# Erdős problem #757: the Sidon constant of (4,5)-sets is at most 5/9

Erdős problem #757 (erdosproblems.com/757) asks for the largest constant `c` such that every
finite set `A` of reals in which any four elements determine at least five distinct
differences (a "(4,5)-set") contains a Sidon subset of size at least `c |A|`. This is constant
5b in T. Tao's optimization-constants table. Gyárfás and Lehel (1995) proved `c ≤ 3/5`, and
Ma and Tang (arXiv:2602.23282, 2026) proved `c ≤ 4/7`.

The theorem below states `sSup {c | IsAdmissible c} ≤ 5/9`, with the definitions copied
verbatim from the formal-conjectures statement of the problem.
-/

@[expose] public section

open scoped Pointwise

namespace Erdos757Palomar

/-- A Sidon set: all pairwise sums are distinct, apart from the coincidences forced by
commutativity of addition. (Copied verbatim from `IsSidon` in google-deepmind/formal-conjectures,
`FormalConjecturesForMathlib/Combinatorics/Basic.lean`, Apache-2.0.) -/
def IsSidon {α : Type*} [AddCommMonoid α] (A : Set α) : Prop := ∀ᵉ (i₁ ∈ A) (j₁ ∈ A) (i₂ ∈ A) (j₂ ∈ A),
  i₁ + i₂ = j₁ + j₂ → (i₁ = j₁ ∧ i₂ = j₂) ∨ (i₁ = j₂ ∧ i₂ = j₁)

/-- `c` is admissible if every finite set `A` of reals in which every four-element subset `B`
determines at least five distinct positive differences (equivalently `11 ≤ (B - B).ncard`, since
`B - B` contains `0` and the differences come in pairs `±d`) contains a Sidon subset `S` with
`c * |A| ≤ |S|`. (Copied verbatim from `Erdos757.IsAdmissible` in google-deepmind/formal-conjectures,
`FormalConjectures/ErdosProblems/757.lean`, Apache-2.0.) Erdős problem #757 asks for
`sSup {c | IsAdmissible c}`. -/
def IsAdmissible (c : ℝ) : Prop := ∀ {A : Set ℝ}, A.Finite → (∀ B ⊆ A,
  B.ncard = 4 → 11 ≤ (B - B).ncard) → ∃ S ⊆ A, IsSidon S ∧ c * A.ncard ≤ (S.ncard : ℝ)

/-- **Main theorem.** The Erdős #757 constant is at most `5/9 ≈ 0.5556`
(previously `4/7 ≈ 0.5714`, Ma–Tang 2026). -/
theorem sSup_le_five_ninths : sSup {c : ℝ | IsAdmissible c} ≤ (5 / 9 : ℝ) := by
  sorry

end Erdos757Palomar
