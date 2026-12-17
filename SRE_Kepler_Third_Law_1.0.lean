/-
  SRE 动力学：Rank=2 / Rank=4 分支轨道周期标度律的机器验证
  ========================================================

  本文件只验证推导中的“代数与标度指数”骨架：

    (1) 若中心加速度 a(r) ∝ r^{-p}，圆轨道平衡 v²/r = a(r) 给出
        v² ∝ r^{1-p}；
    (2) 由 T = 2πr/v 得 T² ∝ r^{p+1}；
        Rank=2 的 1/r 力（p=1）⇒ T² ∝ r²；
        Rank=4 的 1/r² 力（p=2）⇒ T² ∝ r³；
    (3) 标度变换 r→λr 时，Rank=2 的 T²/a² 不变；
        Rank=4 在 a→s²a、T→s³T 下 T²/a³ 不变。

  说明：Lean 核心库不含 Mathlib 的实数分析与场代数，因此这里
  严格验证的是指数律与比例不变量；物理前提（SRE 加速度律本身、
  角动量/能量守恒、椭圆积分步骤）属于输入假设，不在本文件的
  证明义务内。
-/

import Init
import Init.Grind.Ring.Field

namespace SREKepler

/-! ## 1 标度指数 -/

/-- 若 a(r) ∝ r^{-p}，圆轨道 v²/r = a 给出 v² 的 r 指数为 1-p。 -/
def v2Exp (p : Int) : Int := 1 - p

/-- 由 T = 2π r / v，T² ∝ r² / v²，故 T² 的 r 指数为
    2 - (1-p) = p + 1。 -/
def t2Exp (p : Int) : Int := 2 - v2Exp p

theorem t2Exp_eq (p : Int) : t2Exp p = p + 1 := by
  unfold t2Exp v2Exp
  omega

/-- Rank=2：加速度 a ∝ 1/r（p=1），故 T² ∝ r^{2}。 -/
theorem rank2_period_exponent : t2Exp 1 = 2 := by
  decide

/-- Rank=4：加速度 a ∝ 1/r²（p=2），故 T² ∝ r^{3}。 -/
theorem rank4_period_exponent : t2Exp 2 = 3 := by
  decide

/-- Rank=2 的圆轨道速度指数为 0：v² 与 r 无关（v=常数）。 -/
theorem rank2_speed_exponent : v2Exp 1 = 0 := by
  decide

/-- Rank=4 的圆轨道速度指数为 -1：v² ∝ 1/r。 -/
theorem rank4_speed_exponent : v2Exp 2 = -1 := by
  decide

/-! ## 2 标度不变性：T²/a² 与 T²/a³ -/

/-- Rank=2：把轨道整体放大 λ 倍，若 T→λT、a→λa，则 T²/a² 不变。 -/
theorem rank2_ratio_invariant (lam T a : Nat) :
    (lam * T)^2 * a^2 = T^2 * (lam * a)^2 := by
  simp [Nat.pow_two, Nat.mul_comm, Nat.mul_left_comm]

/-- Rank=4：把轨道尺度放大 s² 倍（a→s²a），周期按 s³ 放大
    （T→s³T），则 T²/a³ 不变。 -/
theorem rank4_ratio_invariant (s T a : Nat) :
    ((s^3) * T)^2 * a^3 = T^2 * ((s^2) * a)^3 := by
  simp [Nat.pow_succ, Nat.pow_zero, Nat.mul_comm, Nat.mul_left_comm]

/-! ## 3 具体系数形式（代数恒等式） -/

/-- Rank=2 圆轨道：固定 $k$ 时，$T^2$ 与 $r^2$ 成正比。
    以 $4\pi^2$ 的常数因子记为 `C`；这里证明交叉乘积恒等式。 -/
theorem rank2_circular_proportional
    (k C T1 r1 T2 r2 : Nat) (hk : 0 < k)
    (h1 : k * T1^2 = C * r1^2)
    (h2 : k * T2^2 = C * r2^2) :
    T1^2 * r2^2 = T2^2 * r1^2 := by
  apply Nat.mul_left_cancel hk
  calc
    k * (T1^2 * r2^2) = (k * T1^2) * r2^2 := by
      simp [Nat.mul_assoc]
    _ = (C * r1^2) * r2^2 := by rw [h1]
    _ = (C * r2^2) * r1^2 := by
      simp [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
    _ = (k * T2^2) * r1^2 := by rw [← h2]
    _ = k * (T2^2 * r1^2) := by
      simp [Nat.mul_assoc]

/-- Rank=4 圆轨道：固定 $\mu$ 时，$T^2$ 与 $r^3$ 成正比。 -/
theorem rank4_circular_proportional
    (mu C T1 r1 T2 r2 : Nat) (hmu : 0 < mu)
    (h1 : mu * T1^2 = C * r1^3)
    (h2 : mu * T2^2 = C * r2^3) :
    T1^2 * r2^3 = T2^2 * r1^3 := by
  apply Nat.mul_left_cancel hmu
  calc
    mu * (T1^2 * r2^3) = (mu * T1^2) * r2^3 := by
      simp [Nat.mul_assoc]
    _ = (C * r1^3) * r2^3 := by rw [h1]
    _ = (C * r2^3) * r1^3 := by
      simp [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
    _ = (mu * T2^2) * r1^3 := by rw [← h2]
    _ = mu * (T2^2 * r1^3) := by
      simp [Nat.mul_assoc]

/-! ## 4 椭圆轨道的代数骨架（一般域） -/

section FieldAlgebra

open Lean.Grind

variable {α : Type} [Field α]

/-- 椭圆几何关系：半焦弦 $p=a(1-e^2)$、半短轴满足
    $b^2=a^2(1-e^2)$，则 $b^2=ap$。 -/
theorem ellipse_axes (a b e p : α)
    (hp : p = a * (1 - e^2))
    (hb : b^2 = a^2 * (1 - e^2)) :
    b^2 = a * p := by
  rw [hb, hp]
  grind

/-- 椭圆面积律的代数消去：若 $h^2=\mu a(1-e^2)$、
    $s^2=1-e^2$，且 $T=2\pi a^2 s/h$，则
    $T^2=4\pi^2 a^3/\mu$。 -/
theorem rank4_ellipse_area_algebra
    (h mu a e s T pi : α)
    (hh : h^2 = mu * a * (1 - e^2))
    (hs : s^2 = 1 - e^2)
    (hT : T = 2 * pi * a^2 * s / h)
    (hmu : mu ≠ 0) (hh0 : h ≠ 0) :
    T^2 = 4 * pi^2 * a^3 / mu := by
  subst hT
  rw [Field.div_eq_mul_inv]
  grind

end FieldAlgebra

end SREKepler
