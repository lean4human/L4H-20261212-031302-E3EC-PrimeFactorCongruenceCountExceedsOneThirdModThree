import Mathlib

def wishpool_target_prop : Prop :=
  ∀ x : ℝ, 62 ≤ x →
    x / 3 <
      ((Finset.filter
        (fun j : ℕ => 0 < j ∧ (3 : ℤ) ∣ (j : ℤ) - (j.primeFactorsList.length : ℤ))
        (Finset.range (Nat.floor x + 1))).card : ℝ)
