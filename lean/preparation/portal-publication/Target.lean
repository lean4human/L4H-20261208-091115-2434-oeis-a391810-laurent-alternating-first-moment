import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.PowerSeries.Basic

open scoped BigOperators

/-- For a positive row index, the coefficient of `x^(-k)` in the bilateral Laurent sum. -/
noncomputable def a391810Entry (n k : ℕ) : ℚ :=
  ∑ᶠ j : ℤ,
    let monomial : LaurentSeries ℚ := HahnSeries.single j 1
    (monomial * (1 - monomial) ^ ((n : ℤ) + j)).coeff (-(k : ℤ))

/-- The alternating first moment, with coefficient zero at index zero. -/
noncomputable def a391810AlternatingFirstMoment (n : ℕ) : ℚ :=
  if n = 0 then 0 else
    -∑ k ∈ Finset.range (((n + 1) / 2) ^ 2 + 1),
      (-1 : ℚ) ^ k * (k : ℚ) * a391810Entry n k

/-- Formula (6), after multiplication by the denominator of the OGF. -/
def wishpool_target_prop : Prop :=
  PowerSeries.mk a391810AlternatingFirstMoment *
      ((1 + PowerSeries.X) ^ 2 * (1 - 2 * PowerSeries.X) ^ 2) =
    PowerSeries.X * (1 - PowerSeries.X + 8 * PowerSeries.X ^ 2)
