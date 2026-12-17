import Mathlib

open Matrix

noncomputable section

namespace SREKepler

theorem offdiag_zero_of_sign_commute (n : ℕ)
    (A : Matrix (Fin n) (Fin n) ℝ)
    (h : ∀ s : Fin n → ℝ, (∀ i, s i = 1 ∨ s i = -1) →
      Matrix.diagonal s * A = A * Matrix.diagonal s)
    {i j : Fin n} (hij : i ≠ j) : A i j = 0 := by
  classical
  let s : Fin n → ℝ := fun k => if k = i then 1 else if k = j then -1 else 1
  have hji : j ≠ i := fun h => hij h.symm
  have hs : ∀ k, s k = 1 ∨ s k = -1 := by
    intro k
    by_cases hki : k = i
    · left; simp [s, hki]
    · by_cases hkj : k = j
      · right; simp [s, hkj, hji]
      · left; simp [s, hki, hkj]
  have hcomm := h s hs
  have h1 : (Matrix.diagonal s * A) i j = s i * A i j := by
    simp [Matrix.diagonal_mul]
  have h2 : (A * Matrix.diagonal s) i j = A i j * s j := by
    simp [Matrix.mul_diagonal]
  have heq : s i * A i j = A i j * s j := by
    rw [← h1, ← h2, hcomm]
  simp [s, hij.symm] at heq
  linarith

/-- A matrix commuting with all permutation matrices has all diagonal
    entries equal. -/
theorem diag_eq_of_perm_commute (n : ℕ)
    (A : Matrix (Fin n) (Fin n) ℝ)
    (hperm : ∀ σ : Equiv.Perm (Fin n),
      σ.permMatrix ℝ * A = A * σ.permMatrix ℝ)
    (i j : Fin n) : A i i = A j j := by
  classical
  let σ : Equiv.Perm (Fin n) := Equiv.swap i j
  by_cases hij : i = j
  · subst hij
    rfl
  · have hji : j ≠ i := Ne.symm hij
    have hcomm := hperm σ
    have h_entry := congrFun (congrFun hcomm (σ i)) i
    simp [Equiv.Perm.permMatrix, Equiv.toPEquiv, Matrix.mul_apply, σ,
      Equiv.swap_apply_def] at h_entry
    have hsum : (∑ x : Fin n,
        if (if x = i then j else if x = j then i else x) = i
          then A j x else 0) = A j j := by
      rw [Finset.sum_eq_single j]
      · simp
      · intro x _ hx
        by_cases hxi : x = i
        · simp [hxi, hji]
        · simp [hxi, hx]
      · intro hx
        exact False.elim (hx (Finset.mem_univ j))
    rw [hsum] at h_entry
    exact h_entry

/-- Conjugation action of an orthogonal transformation on a matrix. -/
def conjAction {n : ℕ} (O A : Matrix (Fin n) (Fin n) ℝ) :
    Matrix (Fin n) (Fin n) ℝ :=
  O * A * Oᵀ

/-- If A is invariant under conjugation by an orthogonal matrix O, then
    A commutes with O. -/
theorem commute_of_orthogonal_conj_invariant {n : ℕ}
    (A O : Matrix (Fin n) (Fin n) ℝ)
    (hO' : Oᵀ * O = 1)
    (hinv : conjAction O A = A) :
    O * A = A * O := by
  unfold conjAction at hinv
  calc
    O * A = (O * A) * (Oᵀ * O) := by rw [hO', Matrix.mul_one]
    _ = (O * A * Oᵀ) * O := by
      simp [Matrix.mul_assoc]
    _ = A * O := by rw [hinv]

/-- The hyperoctahedral commutant theorem: if a matrix commutes with every
    diagonal sign matrix and every permutation matrix, then it is scalar. -/
theorem scalar_of_sign_perm_commute (n : ℕ)
    (A : Matrix (Fin n) (Fin n) ℝ)
    (hsign : ∀ s : Fin n → ℝ, (∀ i, s i = 1 ∨ s i = -1) →
      Matrix.diagonal s * A = A * Matrix.diagonal s)
    (hperm : ∀ σ : Equiv.Perm (Fin n),
      σ.permMatrix ℝ * A = A * σ.permMatrix ℝ) :
    ∃ c : ℝ, A = c • (1 : Matrix (Fin n) (Fin n) ℝ) := by
  classical
  by_cases hn : n = 0
  · subst hn
    refine ⟨0, ?_⟩
    ext i
    exact Fin.elim0 i
  · let i0 : Fin n := ⟨0, Nat.pos_of_ne_zero hn⟩
    refine ⟨A i0 i0, ?_⟩
    ext i j
    by_cases hij : i = j
    · subst hij
      have hdiag : A i i = A i0 i0 := diag_eq_of_perm_commute n A hperm i i0
      simp [hdiag]
    · have hzero : A i j = 0 := offdiag_zero_of_sign_commute n A hsign hij
      simp [hzero, hij]

end SREKepler

end
