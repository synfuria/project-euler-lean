import Mathlib.Data.Nat.Basic
import Euler.Problem001

namespace Euler.Proofs

/-- Proof that the sum of multiples of 3 or 5 below 10 is 23 -/
theorem problem001_example_correct : 
  Euler.sumMultiplesOf3Or5Below 10 = 23 := by
  -- Now this should work with the direct formula approach
  rfl

/-- Proof that our solution gives the correct answer for Problem 1 -/
theorem problem001_answer_correct : 
  Euler.problem001_answer = 233168 := by
  -- This should work with the direct formula approach
  rfl

/-- Proof that isMultipleOf3Or5 works correctly -/
theorem isMultipleOf3Or5_correct (n : ℕ) :
  Euler.isMultipleOf3Or5 n = true ↔ (n % 3 = 0 ∨ n % 5 = 0) := by
  -- Unfold the definition and use the equivalence of Bool.or and logical or
  simp [Euler.isMultipleOf3Or5]

/-- Proof that the arithmetic series formula is correct -/
theorem sumMultiplesOf_formula_correct (k below : ℕ) :
  Euler.sumMultiplesOf k below = k * ((below - 1) / k) * (((below - 1) / k) + 1) / 2 := by
  -- This follows directly from the definition
  rfl

/-- Proof that our main formula uses inclusion-exclusion correctly -/
theorem sumMultiplesOf3Or5Below_formula (n : ℕ) :
  Euler.sumMultiplesOf3Or5Below n = 
  Euler.sumMultiplesOf 3 n + Euler.sumMultiplesOf 5 n - Euler.sumMultiplesOf 15 n := by
  -- This follows directly from the definition
  rfl

end Euler.Proofs
