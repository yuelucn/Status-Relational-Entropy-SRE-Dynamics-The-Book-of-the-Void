import Mathlib

open Real

noncomputable section

namespace SREKepler

/-- The trial solution u(θ) = A (1 + e cos(θ - θ₀)) satisfies the
    Binet equation u''(θ) + u(θ) = A. -/
theorem binet_solution (A e θ θ0 : ℝ) :
    deriv (deriv (fun x : ℝ => A * (1 + e * Real.cos (x - θ0)))) θ
      + A * (1 + e * Real.cos (θ - θ0)) = A := by
  have h1 : deriv (fun x : ℝ => A * (1 + e * Real.cos (x - θ0))) =
      fun x => -A * e * Real.sin (x - θ0) := by
    funext x
    simp [_root_.deriv_cos]
    ring
  have h2 : deriv (fun x : ℝ => -A * e * Real.sin (x - θ0)) =
      fun x => -A * e * Real.cos (x - θ0) := by
    funext x
    simp [_root_.deriv_sin]
  rw [h1, h2]
  ring

/-- With A = μ/h², the same function solves the Rank=4 Binet equation
    u'' + u = μ/h². -/
theorem binet_equation_solution (mu h e θ θ0 : ℝ) :
    deriv (deriv (fun x : ℝ => (mu / h^2) * (1 + e * Real.cos (x - θ0)))) θ
      + (mu / h^2) * (1 + e * Real.cos (θ - θ0)) = mu / h^2 :=
  binet_solution (mu / h^2) e θ θ0

/-- General two-constant solution u(θ) = A + B cos θ + C sin θ
    also satisfies u'' + u = A. -/
theorem binet_general_solution (A B C θ : ℝ) :
    deriv (deriv (fun x : ℝ => A + B * Real.cos x + C * Real.sin x)) θ
      + (A + B * Real.cos θ + C * Real.sin θ) = A := by
  have h1 : deriv (fun x : ℝ => A + B * Real.cos x + C * Real.sin x) =
      fun x => -B * Real.sin x + C * Real.cos x := by
    funext x
    simp
  have h2 : deriv (fun x : ℝ => -B * Real.sin x + C * Real.cos x) =
      fun x => -B * Real.cos x - C * Real.sin x := by
    funext x
    simp
    ring
  rw [h1, h2]
  ring

/-- The amplitude–phase form is the general solution with
    B = A e cos θ₀ and C = A e sin θ₀. -/
theorem binet_trial_eq_general (A e θ θ0 : ℝ) :
    A * (1 + e * Real.cos (θ - θ0)) =
      A + (A * e * Real.cos θ0) * Real.cos θ
        + (A * e * Real.sin θ0) * Real.sin θ := by
  simp [Real.cos_sub]
  ring

end SREKepler

end
