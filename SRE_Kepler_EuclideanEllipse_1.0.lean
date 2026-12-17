import Mathlib

open Real

noncomputable section

namespace SREKepler

/-- A polar conic with focus at the origin,
    r = a(1-e²)/(1+e cos θ), maps under (x,y)=(r cos θ, r sin θ)
    to the Euclidean ellipse (x+ae)²/a² + y²/b² = 1, b = a√(1-e²). -/
theorem polar_conic_is_ellipse
    (a e θ : ℝ) (ha : a ≠ 0) (he : e^2 < 1)
    (hden : 1 + e * Real.cos θ ≠ 0) :
    let b := a * Real.sqrt (1 - e^2)
    let r := a * (1 - e^2) / (1 + e * Real.cos θ)
    (r * Real.cos θ + a * e)^2 / a^2 + (r * Real.sin θ)^2 / b^2 = 1 := by
  intro b r
  have h1e : 0 < 1 - e^2 := by linarith
  have hb2 : b^2 = a^2 * (1 - e^2) := by
    dsimp [b]
    rw [mul_pow, Real.sq_sqrt (le_of_lt h1e)]
  have hb2ne : b^2 ≠ 0 := by
    rw [hb2]
    exact mul_ne_zero (pow_ne_zero 2 ha) (ne_of_gt h1e)
  have hsin : Real.sin θ ^ 2 = 1 - Real.cos θ ^ 2 := by
    have h := Real.sin_sq_add_cos_sq θ
    linarith
  dsimp [r]
  field_simp [ha, hb2ne, hden]
  rw [hb2, hsin]
  field_simp [ha]
  ring

end SREKepler

end
