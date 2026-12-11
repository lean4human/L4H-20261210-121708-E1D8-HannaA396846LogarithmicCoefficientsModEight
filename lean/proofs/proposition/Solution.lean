-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Parity.LogarithmicQuarterNormalizationModEight

open PowerSeries
open D5.S1.Recurrence.Parity.LogarithmicQuarterNormalizationModEight

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  constructor
  · refine ⟨a, H.map (Int.castRingHom ℚ), ?_⟩
    have hc0 : c 0 = 0 := by rw [c, dif_neg (by omega)]
    have ha0 : a 0 = 0 := by
      change (4 * (0 : ℤ) ^ 2 - 1) * c 0 = 0
      rw [hc0, mul_zero]
    have ha1 : a 1 = 1 := by rfl
    unfold A396846GeneratingEquation
    refine ⟨by simp [ha0], by simp [ha1], by simp [H], by simp [H], coeff_H_rat, ?_⟩
    have hb : B.map (Int.castRingHom ℚ) = mk (fun n => (a n : ℚ)) := by
      ext n
      simp [B]
    have hd : (PowerSeries.derivative (R := ℤ) H).map (Int.castRingHom ℚ) =
        PowerSeries.derivative (R := ℚ) (H.map (Int.castRingHom ℚ)) := by
      ext n
      simp [coeff_derivative]
    have he := congrArg (PowerSeries.map (Int.castRingHom ℚ)) log_derivative_identity
    simpa only [map_mul, map_X, hb, hd] using he
  · intro b h hfit n hn
    unfold A396846GeneratingEquation at hfit
    rcases hfit with ⟨hb0, hb1, hh0, hh1, hshape, heq⟩
    refine ⟨a n, generating_unique b h hb0 hb1 hh0 hh1 hshape heq n, ?_⟩
    exact hanna_conjecture n hn
