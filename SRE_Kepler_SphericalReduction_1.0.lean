import Mathlib

open Matrix

noncomputable section

namespace SREKepler

/-- Rank-one radial operator: A_{ij} = A · v_i · v_j. -/
def radialMatrix {ι : Type*} [Fintype ι] (v : ι → ℝ) (A : ℝ) :
    Matrix ι ι ℝ :=
  Matrix.of (fun i j => A * v i * v j)

/-- If v is a unit vector, the product of two radial rank-one operators is
    again a radial rank-one operator with product coefficient. -/
theorem radialMatrix_mul {ι : Type*} [Fintype ι]
    (v : ι → ℝ) (A B : ℝ) (hv : ∑ i, v i * v i = 1) :
    radialMatrix v A * radialMatrix v B = radialMatrix v (A * B) := by
  ext i j
  simp only [radialMatrix, Matrix.of_apply, Matrix.mul_apply]
  have h : ∀ k, (A * v i * v k) * (B * v k * v j)
      = (A * B * v i * v j) * (v k * v k) := by
    intro k; ring
  simp_rw [h]
  rw [← Finset.mul_sum, hv]
  ring

/-- Trace of a radial rank-one operator. -/
theorem trace_radialMatrix {ι : Type*} [Fintype ι] [DecidableEq ι]
    (v : ι → ℝ) (A : ℝ) (hv : ∑ i, v i * v i = 1) :
    Matrix.trace (radialMatrix v A) = A := by
  simp only [radialMatrix, Matrix.trace, Matrix.diag, Matrix.of_apply]
  have h : ∀ i, A * v i * v i = A * (v i * v i) := by
    intro i; ring
  simp_rw [h]
  rw [← Finset.mul_sum, hv]
  ring

/-- Product trace of two radial rank-one operators reduces to the scalar
    product A·B under spherical symmetry (rank-one radial sector). -/
theorem trace_radialMatrix_mul {ι : Type*} [Fintype ι] [DecidableEq ι]
    (v : ι → ℝ) (A B : ℝ) (hv : ∑ i, v i * v i = 1) :
    Matrix.trace (radialMatrix v A * radialMatrix v B) = A * B := by
  rw [radialMatrix_mul v A B hv]
  exact trace_radialMatrix v (A * B) hv

end SREKepler

end
