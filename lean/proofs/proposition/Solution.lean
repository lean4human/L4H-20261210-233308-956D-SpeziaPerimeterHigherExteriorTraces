-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Matrix.SpeziaPerimeterHigherExteriorTraces

namespace D5.S3.Quantum.Matrix.SpeziaPerimeterHigherExteriorTraces

-- The factorization through Fin 2 works for any choice of row and column maps.
private theorem minor_det_zero (n k : ℕ) (hk : 2 < k) (rows cols : Fin k → Fin n) :
    ((M n).submatrix rows cols).det = 0 := by
  classical
  let A : Matrix (Fin n) (Fin 2) ℂ := fun i t =>
    if t = 0 then (i.val : ℂ) + 1 else ((i.val - 1 : ℕ) : ℂ)
  let B : Matrix (Fin 2) (Fin n) ℂ := fun t j =>
    if t = 0 then (j.val : ℂ) + 1 else -((j.val - 1 : ℕ) : ℂ)
  have factor : M n = A * B := by
    ext i j
    simp only [Matrix.mul_apply, Fin.sum_univ_two]
    dsimp [A, B, M]
    split_ifs with h
    · rcases h with hi | hj
      · have hi0 : i.val - 1 = 0 := by omega
        simp [hi0]
      · have hj0 : j.val - 1 = 0 := by omega
        simp [hj0]
    · have hi : 1 ≤ i.val := by omega
      have hj : 1 ≤ j.val := by omega
      simp only [Nat.cast_sub hi, Nat.cast_sub hj, Nat.cast_one]
      ring
  have hempty : IsEmpty {S : Finset (Fin 2) // S.card = k} := ⟨fun S => by
    have hc : S.1.card ≤ 2 := card_finset_fin_le S.1
    omega⟩
  rw [factor, Matrix.submatrix_mul A B rows (id : Fin 2 → Fin 2) cols Function.bijective_id]
  rw [cauchyBinet]
  exact Finset.sum_eq_zero fun S _ => (hempty.false S).elim

theorem _root_.wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n _hn k hk
  simp only [Matrix.trace, Matrix.diag]
  refine Finset.sum_eq_zero ?_
  intro S _
  exact minor_det_zero n k hk _ _

end D5.S3.Quantum.Matrix.SpeziaPerimeterHigherExteriorTraces
