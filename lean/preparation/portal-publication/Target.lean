import Mathlib

/-- The logarithmic generating equation for A396846 in derivative form over ℚ.
The argument of the logarithm has coefficients 1 in degrees 0 and 1. -/
def A396846GeneratingEquation (b : ℕ → ℚ) (h : PowerSeries ℚ) : Prop :=
  b 0 = 0 ∧ b 1 = 1 ∧
  PowerSeries.coeff 0 h = 1 ∧ PowerSeries.coeff 1 h = 1 ∧
  (∀ n : ℕ, 2 ≤ n → PowerSeries.coeff n h =
    (4 * n : ℚ) / (4 * (n : ℚ) ^ 2 - 1) * b n) ∧
  PowerSeries.mk b * h = PowerSeries.X * PowerSeries.derivative (R := ℚ) h

def wishpool_target_prop : Prop :=
  (∃ (a : ℕ → ℤ) (h : PowerSeries ℚ), A396846GeneratingEquation (fun n => (a n : ℚ)) h) ∧
  ∀ (b : ℕ → ℚ) (h : PowerSeries ℚ), A396846GeneratingEquation b h →
    ∀ n : ℕ, 1 ≤ n → ∃ z : ℤ, b n = (z : ℚ) ∧
      (n % 4 = 1 → z % 8 = 1) ∧ (n % 4 = 2 → z % 8 = 7) ∧
      (n % 4 = 3 → z % 8 = 5) ∧ (n % 4 = 0 → z % 8 = 7)
