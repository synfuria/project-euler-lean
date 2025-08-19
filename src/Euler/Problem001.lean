import Mathlib.Data.Nat.Basic

namespace Euler

/-- Problem 1: Multiples of 3 and 5
If we list all the natural numbers below 10 that are multiples of 3 or 5, 
we get 3, 5, 6 and 9. The sum of these multiples is 23.

Find the sum of all the multiples of 3 or 5 below 1000.
-/

-- Check if a number is divisible by 3 or 5
def isMultipleOf3Or5 (n : ℕ) : Bool :=
  n % 3 = 0 || n % 5 = 0

-- Compute the sum of multiples of k below a given bound
-- Uses the formula for the sum of an arithmetic series:
--   k + 2k + ... + (count * k) = k * (count * (count + 1)) / 2
def sumMultiplesOf (k : ℕ) (below : ℕ) : ℕ :=
  let count := (below - 1) / k  -- number of multiples of k below the limit
  k * count * (count + 1) / 2

-- Use inclusion-exclusion principle:
-- Sum of multiples of 3 + multiples of 5
-- Subtract multiples of 15 (counted twice)
def sumMultiplesOf3Or5Below (n : ℕ) : ℕ :=
  sumMultiplesOf 3 n + sumMultiplesOf 5 n - sumMultiplesOf 15 n

-- The final solution for Problem 1
def problem001_answer : ℕ :=
  sumMultiplesOf3Or5Below 1000

-- Example: below 10 the multiples are 3,5,6,9 → sum = 23
#eval sumMultiplesOf3Or5Below 10  -- Should be 23

-- The actual answer to Project Euler Problem 1
#eval problem001_answer

end Euler
