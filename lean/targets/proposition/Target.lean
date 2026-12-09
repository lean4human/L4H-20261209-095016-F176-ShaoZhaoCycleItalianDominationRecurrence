import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.Tactic.Linarith

/-- Each zero on the labelled cycle has a neighbour sum of at least two. -/
def ShaoZhaoCycleItalian.IsItalian {n : ℕ} (f : Fin n → Fin 3) : Prop :=
  ∀ i, f i = 0 → 2 ≤ (f ((finRotate n).symm i)).val + (f (finRotate n i)).val

private instance italianDecidable {n : ℕ} (f : Fin n → Fin 3) :
    Decidable (ShaoZhaoCycleItalian.IsItalian f) := by
  unfold ShaoZhaoCycleItalian.IsItalian
  infer_instance

/-- The number of Italian dominating functions, summed over all weights. -/
def ShaoZhaoCycleItalian.a (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun f : Fin n → Fin 3 => ShaoZhaoCycleItalian.IsItalian f)).card

/-- The recurrence and its five initial values determine every cycle count. -/
def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 3 ≤ n → (ShaoZhaoCycleItalian.a (n + 5) : ℤ) =
    2 * (ShaoZhaoCycleItalian.a (n + 4) : ℤ) + 2 * (ShaoZhaoCycleItalian.a (n + 3) : ℤ) +
      (ShaoZhaoCycleItalian.a (n + 2) : ℤ) - (ShaoZhaoCycleItalian.a (n + 1) : ℤ) -
      (ShaoZhaoCycleItalian.a n : ℤ)) ∧
  ShaoZhaoCycleItalian.a 3 = 23 ∧ ShaoZhaoCycleItalian.a 4 = 60 ∧
    ShaoZhaoCycleItalian.a 5 = 167 ∧ ShaoZhaoCycleItalian.a 6 = 467 ∧
    ShaoZhaoCycleItalian.a 7 = 1297
