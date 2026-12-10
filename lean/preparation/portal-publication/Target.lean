import Mathlib

open Matrix Finset Filter Topology

noncomputable def EvansFrancisJones.katz (n : ℕ) (α : ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  (1 - α • (SimpleGraph.pathGraph n).adjMatrix ℝ)⁻¹ - 1

noncomputable def EvansFrancisJones.katzEntry (n : ℕ) (α : ℝ) (i j : ℕ) : ℝ :=
  if h : i < n ∧ j < n then EvansFrancisJones.katz n α ⟨i, h.1⟩ ⟨j, h.2⟩ else 0

/-- The gap between the minimum at distance one and the maximum at distance two. -/
noncomputable def EvansFrancisJones.katzCutoffGap (n : ℕ) (α : ℝ) : ℝ :=
  (⨅ i : Fin (n - 1), EvansFrancisJones.katzEntry n α i (i + 1)) -
    ⨆ i : Fin (n - 2), EvansFrancisJones.katzEntry n α i (i + 2)

/-- Theorem 19 for distance one supplies the roots in Conjecture 4. -/
def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 6 ≤ n →
    ∃ a : ℝ, 1 / Real.sqrt 5 < a ∧ a < 1 / 2 ∧
      EvansFrancisJones.katzCutoffGap n a = 0) ∧
  ∀ α : ℕ → ℝ,
    (∀ n : ℕ, 6 ≤ n →
      0 < α n ∧ α n < 1 / 2 ∧ EvansFrancisJones.katzCutoffGap n (α n) = 0) →
    (∀ n : ℕ, 6 ≤ n → 1 / Real.sqrt 5 < α n) ∧
      Tendsto α atTop (𝓝 (1 / Real.sqrt 5))
