import Mathlib

def wishpool_target_prop : Prop :=
  let hasMinDistOne (A : Finset (EuclideanSpace ℝ (Fin 2))) : Prop :=
    (∀ p ∈ A, ∀ q ∈ A, p ≠ q → 1 ≤ dist p q) ∧
    (∃ p ∈ A, ∃ q ∈ A, p ≠ q ∧ dist p q = 1)
  ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    ∀ A : Finset (EuclideanSpace ℝ (Fin 2)),
      A.card = n → hasMinDistOne A →
      (∀ B : Finset (EuclideanSpace ℝ (Fin 2)),
        B.card = n → hasMinDistOne B →
          Metric.diam (A : Set (EuclideanSpace ℝ (Fin 2))) ≤
            Metric.diam (B : Set (EuclideanSpace ℝ (Fin 2)))) →
      ∃ p ∈ A, ∃ q ∈ A, ∃ r ∈ A,
        dist p q = 1 ∧ dist q r = 1 ∧ dist p r = 1
