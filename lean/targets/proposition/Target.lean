import Mathlib

/-- Four ones in any two distinct rows and any two distinct columns. -/
def A191873Target.HasRectangle {n : ℕ} (M : Matrix (Fin n) (Fin n) (Fin 2)) : Prop :=
  ∃ (i i' j j' : Fin n), i ≠ i' ∧ j ≠ j' ∧
    M i j = 1 ∧ M i j' = 1 ∧ M i' j = 1 ∧ M i' j' = 1

/-- Attained weights with no rectangle and all main-diagonal entries zero. -/
def A191873Target.diagonalWeights (n : ℕ) : Set ℕ :=
  {w | ∃ (M : Matrix (Fin n) (Fin n) (Fin 2)),
    ¬ A191873Target.HasRectangle M ∧ (∀ (i : Fin n), M i i = 0) ∧ ((Finset.univ : Finset (Fin n × Fin n)).filter
      (fun ij => M ij.1 ij.2 = 1)).card = w}

/-- Physically possible entry counts that force a rectangle in every binary matrix. -/
def A191873Target.forcingCounts (n : ℕ) : Set ℕ :=
  {k | k ≤ n * n ∧ ∀ (M : Matrix (Fin n) (Fin n) (Fin 2)),
    ((Finset.univ : Finset (Fin n × Fin n)).filter
      (fun ij => M ij.1 ij.2 = 1)).card = k → A191873Target.HasRectangle M}

/-- Alekseyev's conjecture in OEIS A191873: for every n at least three,
the diagonal-constrained extremum equals the unrestricted Zarankiewicz number
and is one less than the least number of entries forcing a rectangle.
The extrema and threshold must exist; they are not extra hypotheses. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 3 ≤ n → ∃ (d k : ℕ),
    IsGreatest (A191873Target.diagonalWeights n) d ∧
    IsLeast (A191873Target.forcingCounts n) k ∧
    d = SimpleGraph.zarankiewicz n n 2 2 ∧ d + 1 = k
