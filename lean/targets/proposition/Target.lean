import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.Order.Fin.Basic

open Polynomial
open scoped BigOperators

/-- Conditions (a) and (b) for the oriented n-th snake of a majorant. -/
def nikolovIsSnake (μ : ℝ → ℝ) (n : ℕ) (ω : ℝ[X]) : Prop :=
  ω.natDegree ≤ n ∧
    (∀ x ∈ Set.Icc (-1 : ℝ) 1, |ω.eval x| ≤ μ x) ∧
    ∃ τ : Fin (n + 1) → ℝ, StrictAnti τ ∧ τ 0 ≤ 1 ∧ -1 ≤ τ (Fin.last n) ∧
      ∀ i : Fin (n + 1), ω.eval (τ i) = (-1) ^ (i : ℕ) * μ (τ i)

/-- Nikolov's conjecture, including the nonzero admissible polynomial condition. -/
def wishpool_target_prop : Prop :=
  ∀ μ : ℝ → ℝ, ContinuousOn μ (Set.Icc (-1) 1) →
    (∀ x ∈ Set.Icc (-1 : ℝ) 1, 0 ≤ μ x) →
    (∀ x ∈ Set.Icc (-1 : ℝ) 1, μ (-x) = μ x) →
    ConvexOn ℝ (Set.Icc (-1 : ℝ) 1) μ →
    ∀ n : ℕ,
      (∃ p : ℝ[X], p ≠ 0 ∧ p.natDegree ≤ n ∧
        ∀ x ∈ Set.Icc (-1 : ℝ) 1, |p.eval x| ≤ μ x) →
      ∀ ω : ℝ[X], nikolovIsSnake μ n ω →
        ∃ a : ℕ → ℝ, (∀ k, 0 ≤ a k) ∧
          ω = ∑ k ∈ Finset.range (n + 1), C (a k) * Chebyshev.T ℝ (k : ℤ)
