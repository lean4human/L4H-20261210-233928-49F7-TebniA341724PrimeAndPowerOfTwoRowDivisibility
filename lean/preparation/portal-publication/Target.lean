import Mathlib

def wishpool_target_prop : Prop :=
  let sinh : PowerSeries ℚ :=
    PowerSeries.mk fun n => if Even n then 0 else (n.factorial : ℚ)⁻¹
  let denominator : PowerSeries ℚ :=
    1 - 2 * PowerSeries.rescale (-1) sinh
  let column (k : ℕ) : PowerSeries ℚ :=
    PowerSeries.X ^ k * (PowerSeries.C ((k.factorial : ℚ)⁻¹) * denominator⁻¹)
  let T (n k : ℕ) : ℚ := (n.factorial : ℚ) * PowerSeries.coeff n (column k)
  (∀ p k : ℕ, Nat.Prime p → 0 < k → k < p →
    ∃ z : ℤ, (z : ℚ) = T p k ∧ (p : ℤ) ∣ z) ∧
  (∀ m k : ℕ, k < 2 ^ m →
    ∃ z : ℤ, (z : ℚ) = T (2 ^ m) k ∧ ((2 ^ m : ℕ) : ℤ) ∣ z)
