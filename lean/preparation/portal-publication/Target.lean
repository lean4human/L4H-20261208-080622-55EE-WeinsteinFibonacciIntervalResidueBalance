import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

open scoped BigOperators

/-- Count subsets of the `len` positions with weights `Nat.fib (shift + k + 2)`
whose sum is `n` and whose cardinality has remainder `i` modulo three. -/
def weinsteinIntervalResidueCount (shift len n i : ℕ) : ℕ :=
  let partitions := (Finset.range len).powerset.filter
    (fun s => (∑ k ∈ s, Nat.fib (shift + k + 2)) = n)
  (partitions.filter (fun s => s.card % 3 = i)).card

def wishpool_target_prop : Prop :=
  ∀ a b n : ℕ, 0 < a → a ≤ b → 0 < n →
    let r := weinsteinIntervalResidueCount (a - 1) (b - a + 1) n
    (∀ i j : ℕ, i < 3 → j < 3 → (r i : ℤ) - (r j : ℤ) ≤ 1) ∧
      ((r 0 : ℤ) - (r 1 : ℤ)) * ((r 0 : ℤ) - (r 2 : ℤ)) *
        ((r 1 : ℤ) - (r 2 : ℤ)) = 0
