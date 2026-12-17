import Mathlib

private def erdos934Bound (d : ℕ) : ℕ :=
  if d % 2 = 0 then (5 * d ^ 2) / 4 else (5 * d ^ 2 - 2 * d + 1) / 4

private def erdos934Far {n : ℕ} (G : SimpleGraph (Fin n))
    (u v x y : Fin n) : Prop :=
  u ≠ x ∧ u ≠ y ∧ v ≠ x ∧ v ≠ y ∧
    ¬ G.Adj u x ∧ ¬ G.Adj u y ∧ ¬ G.Adj v x ∧ ¬ G.Adj v y

private def erdos934DegreeAtMost {n : ℕ} (G : SimpleGraph (Fin n)) (d : ℕ) : Prop :=
  ∀ v, (G.neighborSet v).ncard ≤ d

private def erdos934HasFarPair {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∃ u v x y : Fin n, G.Adj u v ∧ G.Adj x y ∧ erdos934Far G u v x y

def wishpool_target_prop : Prop :=
  ∀ d : ℕ,
    (∀ (n : ℕ) (G : SimpleGraph (Fin n)),
      erdos934DegreeAtMost G d → erdos934Bound d + 1 ≤ G.edgeSet.ncard →
        erdos934HasFarPair G) ∧
    (∃ (n : ℕ) (G : SimpleGraph (Fin n)),
      erdos934DegreeAtMost G d ∧ G.edgeSet.ncard = erdos934Bound d ∧
        ¬ erdos934HasFarPair G)
