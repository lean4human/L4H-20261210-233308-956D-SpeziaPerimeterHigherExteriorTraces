import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 0 < n → ∀ (k : ℕ), 2 < k →
    let M : Matrix (Fin n) (Fin n) ℂ := fun i j =>
      if i.val + 1 < 3 ∨ j.val + 1 < 3 then
        ((i.val : ℂ) + 1) * ((j.val : ℂ) + 1)
      else
        2 * (((i.val : ℂ) + 1) + ((j.val : ℂ) + 1)) - 4
    Matrix.trace
      (fun S T : {S : Finset (Fin n) // S.card = k} =>
        letI : LinearOrder (Fin n) := by
          classical
          exact linearOrderOfSTO WellOrderingRel
        @Matrix.det (Fin k) _ _ ℂ _
          (M.submatrix (fun i => S.1.orderEmbOfFin S.2 i)
            (fun j => T.1.orderEmbOfFin T.2 j))) = 0
