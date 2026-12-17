import Mathlib

private noncomputable def triangleArea (a b c : ℝ × ℝ) : ℝ :=
  abs ((b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)) / 2

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ N : ℕ, ∀ n : ℕ, 3 ≤ n → N ≤ n →
      ∀ points : Finset (ℝ × ℝ), points.card = n →
        (∀ p ∈ points, p.1 ^ 2 + p.2 ^ 2 ≤ 1) →
          ∃ a ∈ points, ∃ b ∈ points, ∃ c ∈ points,
            a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
              triangleArea a b c ≤ (n : ℝ) ^ ((-2 : ℝ) + ε)
