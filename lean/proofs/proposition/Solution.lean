-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.ArithSums.HannaLaurentAlternatingMoment

open D5.S3.ArithSums.HannaLaurentRowSums
open D5.S3.ArithSums.HannaLaurentAlternatingMoment

private theorem entry_eq (n k : ℕ) (hn : 0 < n) :
    a391810Entry n k = (series n hn).coeff (-(k : ℤ)) := by
  rw [series, HahnSeries.SummableFamily.coeff_hsum]
  rfl

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  obtain ⟨hMoment, _, hOGF⟩ := D5.S3.ArithSums.HannaLaurentAlternatingMoment.result
  have hCoeffs :
      PowerSeries.map (Int.castRingHom ℚ)
          (PowerSeries.mk (fun n => if n = 0 then (0 : ℤ) else A n)) =
        PowerSeries.mk a391810AlternatingFirstMoment := by
    ext n
    rw [PowerSeries.coeff_map, PowerSeries.coeff_mk, PowerSeries.coeff_mk]
    by_cases hn : n = 0
    · simp [hn, a391810AlternatingFirstMoment]
    · simp only [hn, ite_false, a391810AlternatingFirstMoment]
      change (A n : ℚ) = _
      simpa only [rowBound, entry_eq n _ (Nat.pos_of_ne_zero hn)] using
        hMoment n (Nat.pos_of_ne_zero hn)
  have hMapped := congrArg (PowerSeries.map (Int.castRingHom ℚ)) hOGF
  simpa only [map_mul, map_pow, map_add, map_sub, map_one, map_ofNat, PowerSeries.map_X,
    hCoeffs] using hMapped
