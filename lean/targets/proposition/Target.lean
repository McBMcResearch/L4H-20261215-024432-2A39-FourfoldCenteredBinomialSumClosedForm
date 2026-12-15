import Mathlib

open scoped BigOperators
open Finset

/-- The binomial coefficient with the zero convention of arXiv:1411.1477v1. -/
def brentFourfoldBinomial (top lower : ℤ) : ℤ :=
  if 0 ≤ lower ∧ lower ≤ top then (Nat.choose top.toNat lower.toNat : ℤ) else 0

/-- The absolute value of the six pairwise differences of squared indices. -/
def brentFourfoldWeight (i j k l : ℤ) : ℤ :=
  |(i ^ 2 - j ^ 2) * (i ^ 2 - k ^ 2) * (i ^ 2 - l ^ 2) *
    (j ^ 2 - k ^ 2) * (j ^ 2 - l ^ 2) * (k ^ 2 - l ^ 2)|

/-- The centered sum over four independent inclusive integer intervals. -/
noncomputable def brentFourfoldSum (n : ℤ) : ℤ :=
  ∑ i ∈ Icc (-n) n, ∑ j ∈ Icc (-n) n, ∑ k ∈ Icc (-n) n, ∑ l ∈ Icc (-n) n,
    brentFourfoldBinomial (2 * n) (n + i) * brentFourfoldBinomial (2 * n) (n + j) *
      brentFourfoldBinomial (2 * n) (n + k) * brentFourfoldBinomial (2 * n) (n + l) *
      brentFourfoldWeight i j k l

/-- Conjecture 4.1 of arXiv:1411.1477v1. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℤ, 1 ≤ n →
    brentFourfoldSum n =
      96 * n ^ 5 * (n - 1) ^ 3 * brentFourfoldBinomial (2 * n - 4) (n - 1) *
        brentFourfoldBinomial (2 * n) n ^ 3
