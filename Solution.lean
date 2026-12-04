module

public import Mathlib
import OPL.Erdos757.LowerBoundW
import OPL.Erdos757.FiveNinths

/-!
Proof of the statements in `Challenge`. The definitions are repeated verbatim; the theorems
are the ones proved in `OPL.Erdos757.LowerBoundW` and `OPL.Erdos757.FiveNinths` against the formal-conjectures definitions, which unfold to the
same terms.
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

theorem seventeen_thirtyseconds_le_sSup : (17 / 32 : ℝ) ≤ sSup {c : ℝ | IsAdmissible c} := by
  have h : {c : ℝ | IsAdmissible c} = {c : ℝ | Erdos757.IsAdmissible c} := rfl
  rw [h]
  exact OpenProblemsLab.E757.LowerBoundW.lb_le_sSup

theorem sSup_le_five_ninths : sSup {c : ℝ | IsAdmissible c} ≤ (5 / 9 : ℝ) := by
  have h : {c : ℝ | IsAdmissible c} = {c : ℝ | Erdos757.IsAdmissible c} := rfl
  rw [h]
  exact OpenProblemsLab.E757.FiveNinths.sSup_le_five_ninths

end Erdos757Palomar
