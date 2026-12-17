import Mathlib

open Real

noncomputable section

namespace SREKepler

/-- The scalar dissipation tensor entry
    D = ln(1 + σ_i σ_j / ε) from SRE §2.2. -/
def dissipation (σi σj ε : ℝ) : ℝ :=
  Real.log (1 + σi * σj / ε)

/-- The scalar compensation operator of SRE:
    C = α⁻¹ sin²(π α D). -/
def compensation (D α : ℝ) : ℝ :=
  α⁻¹ * (Real.sin (π * α * D)) ^ 2

/-- The SRE squared metric distance from the dissipation–compensation trace
    inner product, in the central/radial scalar sector:
    R² = D · C(D, α) · exp(-γ μ_loss). -/
def metricDistanceSq (D α γ μ : ℝ) : ℝ :=
  D * compensation D α * Real.exp (-γ * μ)

/-- The SRE radial coordinate R = sqrt(R²). -/
def radialCoordinate (D α γ μ : ℝ) : ℝ :=
  Real.sqrt (metricDistanceSq D α γ μ)

/-- Under the radial (isotropic) reduction, the trace inner product depends
    on the pair only through the scalar dissipation D. -/
theorem metricDistanceSq_eq_formula (D α γ μ : ℝ) :
    metricDistanceSq D α γ μ =
      D * (α⁻¹ * (Real.sin (π * α * D)) ^ 2) * Real.exp (-γ * μ) := by
  rfl

/-- The radial coordinate is nonnegative. -/
theorem radialCoordinate_nonneg (D α γ μ : ℝ) :
    0 ≤ radialCoordinate D α γ μ :=
  Real.sqrt_nonneg _

/-- In the physically relevant sector D ≥ 0, α > 0, the squared distance is
    nonnegative and the radial coordinate recovers the trace inner product:
    R² = D · C(D, α) · exp(-γ μ_loss). -/
theorem radialCoordinate_sq (D α γ μ : ℝ) (hD : 0 ≤ D) (hα : 0 < α) :
    (radialCoordinate D α γ μ) ^ 2 = metricDistanceSq D α γ μ := by
  apply Real.sq_sqrt
  unfold metricDistanceSq compensation
  have hC : 0 ≤ α⁻¹ * (Real.sin (π * α * D)) ^ 2 := by
    apply mul_nonneg
    · exact inv_nonneg.mpr (le_of_lt hα)
    · exact sq_nonneg _
  have hExp : 0 ≤ Real.exp (-γ * μ) := le_of_lt (Real.exp_pos _)
  exact mul_nonneg (mul_nonneg hD hC) hExp

/-- Radial reduction theorem: the metric distance is a scalar function of D;
    if two pairs have the same dissipation scalar, they have the same SRE
    radial distance. -/
theorem radial_reduction (D α γ μ : ℝ) :
    radialCoordinate D α γ μ =
      Real.sqrt (D * (α⁻¹ * (Real.sin (π * α * D)) ^ 2)
        * Real.exp (-γ * μ)) := by
  rfl

/-- Specialization: substituting the SRE dissipation entry
    D = ln(1 + σ_i σ_j / ε) into the trace-inner-product radial coordinate. -/
theorem radialCoordinate_of_dissipation
    (σi σj ε α γ μ : ℝ) :
    radialCoordinate (dissipation σi σj ε) α γ μ =
      Real.sqrt
        (Real.log (1 + σi * σj / ε)
          * (α⁻¹ * (Real.sin (π * α * Real.log (1 + σi * σj / ε))) ^ 2)
          * Real.exp (-γ * μ)) := by
  rfl

/-- The metric distance is unchanged by replacing the pair by another pair
    with the same radial dissipation scalar D. -/
theorem radialCoordinate_congr {D₁ D₂ α γ μ : ℝ} (h : D₁ = D₂) :
    radialCoordinate D₁ α γ μ = radialCoordinate D₂ α γ μ := by
  subst h
  rfl

/-! ## Matrix-trace reduction -/

section MatrixTrace

open Matrix

/-- Trace of a product of two diagonal operators is the sum of their
    eigenvalue products. -/
theorem trace_diagonal_mul {ι : Type*} [Fintype ι] [DecidableEq ι]
    (d c : ι → ℝ) :
    Matrix.trace (Matrix.diagonal d * Matrix.diagonal c) =
      ∑ i, d i * c i := by
  rw [Matrix.diagonal_mul_diagonal, Matrix.trace_diagonal]

/-- In a central radial sector where only one radial mode i₀ carries
    dissipation D and compensation C, the matrix trace inner product reduces
    to the scalar product D·C. -/
theorem trace_radial_mode {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i0 : ι) (D C : ℝ) :
    Matrix.trace
      (Matrix.diagonal (fun i => if i = i0 then D else 0) *
       Matrix.diagonal (fun i => if i = i0 then C else 0)) =
      D * C := by
  rw [trace_diagonal_mul]
  simp

/-- The one-dimensional scalar trace inner product: the SRE formula in the
    radial scalar sector is exactly the 1×1 matrix trace. -/
theorem trace_scalar_eq (D C : ℝ) :
    Matrix.trace
      (Matrix.diagonal (fun _ : Unit => D) *
       Matrix.diagonal (fun _ : Unit => C)) = D * C := by
  simp

end MatrixTrace

end SREKepler

end
