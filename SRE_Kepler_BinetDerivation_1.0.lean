import Mathlib

open Real

noncomputable section

namespace SREKepler

/-- SRE spectral radius as a function of the angular parameter θ. -/
def spectralRadius (u : ℝ → ℝ) : ℝ → ℝ :=
  fun θ => (u θ)⁻¹

/-- Angular speed corresponding to constant angular momentum h = r² θ̇:
    θ̇ = h u². -/
def angularSpeed (h : ℝ) (u : ℝ → ℝ) : ℝ → ℝ :=
  fun θ => h * (u θ) ^ 2

/-- Radial velocity as a function of θ, using the angular-momentum
    relation θ̇ = h u². -/
def radialVel (h : ℝ) (u : ℝ → ℝ) : ℝ → ℝ :=
  fun θ => -h * deriv u θ

/-- Kinematic radial velocity dr/dθ · θ̇, equivalent to radialVel above
    whenever u ≠ 0. -/
def radialVelKinematic (h : ℝ) (u : ℝ → ℝ) : ℝ → ℝ :=
  fun θ => deriv (spectralRadius u) θ * angularSpeed h u θ

/-- Radial acceleration a_r = r̈ - r θ̇². -/
def radialAcc (h : ℝ) (u : ℝ → ℝ) : ℝ → ℝ :=
  fun θ => deriv (radialVel h u) θ * angularSpeed h u θ
    - spectralRadius u θ * (angularSpeed h u θ) ^ 2

theorem radialVelKinematic_eq (u : ℝ → ℝ) (h θ : ℝ)
    (hu : u θ ≠ 0) (hdu : DifferentiableAt ℝ u θ) :
    radialVelKinematic h u θ = radialVel h u θ := by
  unfold radialVelKinematic radialVel spectralRadius angularSpeed
  have hder : deriv (fun x : ℝ => (u x)⁻¹) θ = -deriv u θ / (u θ) ^ 2 :=
    deriv_inv'' hdu hu
  rw [hder]
  field_simp [hu]

/-- The kinematic radial acceleration a_r = r̈ - r θ̇², expanded in terms
    of u = 1/r. -/
theorem radialAcc_formula (u : ℝ → ℝ) (h θ : ℝ)
    (hu : u θ ≠ 0) (hd2 : DifferentiableAt ℝ (deriv u) θ) :
    radialAcc h u θ =
      -h^2 * (u θ)^2 * (deriv (deriv u) θ + u θ) := by
  unfold radialAcc radialVel angularSpeed spectralRadius
  have hder2 : deriv (fun x : ℝ => -h * deriv u x) θ =
      -h * deriv (deriv u) θ := by
    simp [hd2]
  rw [hder2]
  field_simp [hu]
  ring

/-- **Step 1: Rank=4 central acceleration ⇒ Binet equation.**
If the SRE emergent radial acceleration is a_Rank4 = -μ/r², and u = 1/r,
then u satisfies the Binet equation u'' + u = μ/h². -/
theorem binet_equation_of_central_accel
    (u : ℝ → ℝ) (h mu θ : ℝ)
    (hu : u θ ≠ 0) (hh : h ≠ 0)
    (hd2 : DifferentiableAt ℝ (deriv u) θ)
    (hacc : radialAcc h u θ = -mu * (u θ)^2) :
    deriv (deriv u) θ + u θ = mu / h^2 := by
  have hf := radialAcc_formula u h θ hu hd2
  have h := hacc
  rw [hf] at h
  have hu2 : (u θ)^2 ≠ 0 := pow_ne_zero 2 hu
  field_simp [hh] at h ⊢
  nlinarith [h, sq_pos_of_ne_zero hu]

/-- **SRE Rank=4 specialization.**  With the SRE Rank=4 acceleration
    a_Rank4 = -(2 α_scale W) / R² and u = 1/R, the Binet equation is
    u'' + u = (2 α_scale W) / h². -/
theorem sre_rank4_binet_equation
    (u : ℝ → ℝ) (h α W θ : ℝ)
    (hu : u θ ≠ 0) (hh : h ≠ 0)
    (hd2 : DifferentiableAt ℝ (deriv u) θ)
    (hacc : radialAcc h u θ = -(2 * α * W) * (u θ)^2) :
    deriv (deriv u) θ + u θ = (2 * α * W) / h^2 :=
  binet_equation_of_central_accel u h (2 * α * W) θ hu hh hd2 hacc

end SREKepler

end
