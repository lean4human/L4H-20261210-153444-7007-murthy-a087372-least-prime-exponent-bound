import Mathlib

/-- The least positive exponent yielding a prime, with value zero if none qualifies. -/
noncomputable def murthyA087372FirstPrimeExponent (n : ℕ) : ℕ := by
  classical
  exact if h : ∃ k : ℕ, 1 ≤ k ∧ Nat.Prime (3 ^ k + 2 * n) then Nat.find h else 0

/-- The strict uniform bound conjectured in OEIS A087372. -/
def wishpool_target_prop : Prop :=
  ∃ M : ℕ, ∀ n : ℕ, 1 ≤ n → murthyA087372FirstPrimeExponent n < M
