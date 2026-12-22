import Mathlib.Analysis.Convex.Hull
import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Set.Card
import Mathlib.Analysis.SpecialFunctions.Pow.Real

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ, ∀ X : Finset (ℝ × ℝ), N ≤ X.card →
    (∀ T : Finset (ℝ × ℝ), T ⊆ X → T.card = 3 → ¬ Collinear ℝ (T : Set (ℝ × ℝ))) →
    ∀ color : (ℝ × ℝ) → Bool,
      let triangles := {T : Finset (ℝ × ℝ) | T ⊆ X ∧ T.card = 3 ∧
        (∃ b : Bool, ∀ x ∈ T, color x = b) ∧
        (X : Set (ℝ × ℝ)) ∩ convexHull ℝ (T : Set (ℝ × ℝ)) = (T : Set (ℝ × ℝ))}
      c * (X.card : ℝ) ^ (5 / 4 : ℝ) ≤ (triangles.ncard : ℝ)
