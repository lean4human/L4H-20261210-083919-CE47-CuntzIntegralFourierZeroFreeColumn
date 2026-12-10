import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Analysis.Real.Sqrt

open scoped BigOperators

def CuntzZeroFreeColumn.FourierAxioms {n : ℕ} (hn : 0 < n)
    (s : Matrix (Fin n) (Fin n) ℤ) (d : Fin n → ℝ) : Prop :=
  (∀ i : Fin n, s i ⟨0, hn⟩ = 1) ∧
  Matrix.det s ≠ 0 ∧
  (∀ i : Fin n, 0 < Real.sqrt (d i)) ∧
  (s.map (Int.cast : ℤ → ℝ)) * (s.map (Int.cast : ℤ → ℝ)).transpose =
    Matrix.diagonal d ∧
  (∀ (i j : Fin n), Real.sqrt (d j) * (s i j : ℝ) =
    Real.sqrt (d i) * (s j i : ℝ)) ∧
  (∀ (i j l : Fin n), ∃ z : ℤ,
    (∑ k : Fin n, (s k i : ℝ) * (s k j : ℝ) * (s k l : ℝ) / d k) = (z : ℝ))

def CuntzZeroFreeColumn.IsIntegralFourierMatrix {n : ℕ} (hn : 0 < n)
    (s : Matrix (Fin n) (Fin n) ℤ) : Prop :=
  ∃ d : Fin n → ℝ, CuntzZeroFreeColumn.FourierAxioms hn s d

def wishpool_target_prop : Prop :=
  ∃ (n : ℕ) (hn : 0 < n) (s : Matrix (Fin n) (Fin n) ℤ),
    CuntzZeroFreeColumn.IsIntegralFourierMatrix hn s ∧
      ∃ k : Fin n, (∀ i : Fin n, s i k ≠ 0) ∧
        ∃ i : Fin n, s i k ≠ 1 ∧ s i k ≠ -1
