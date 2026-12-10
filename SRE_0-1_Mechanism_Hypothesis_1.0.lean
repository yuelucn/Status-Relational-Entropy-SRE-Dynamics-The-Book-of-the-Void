/-
  SRE 动力学：0-1 机理假说 —— 机器验证
  =====================================

  本文验证三件事：

    (1) 定理 1：三角形的符号积在"顶点翻面"（规范变换）下不变；
    (2) 定理 2：负号计数不是规范不变量（给出具体 3×3 反例）；
    (3) 定理 3 的推论：规范不变的读数无法区分同一轨道上的代表元。

  编码说明
  --------
  ±1 的乘法与布尔异或同构：

        +1 ↦ false ,   -1 ↦ true ,   乘积 ↦ xor

  因此"三角形符号积是否为 −1"等价于"三条边的异或是否为 true"。
  本文件的证明只依赖 Lean 4 标准库，不需要 Mathlib。

  检查方式：lean SRE_0-1_Mechanism_Hypothesis_1.0.lean
-/

namespace SRE

/-! ## 1 一般情形：三角形符号积的规范不变性 -/

/-- 带符号完全图：边 (i,j) 取 ±1，用 Bool 表示（true 表示 −1）。 -/
abbrev SignEdge (n : Nat) := Fin n → Fin n → Bool

/-- 三角形的符号积：三条边之积，对应三重异或。 -/
def triParity {n : Nat} (M : SignEdge n) (i j k : Fin n) : Bool :=
  Bool.xor (Bool.xor (M i j) (M j k)) (M k i)

/-- 顶点规范变换 M ↦ D M D，即 M i j ↦ s i * M i j * s j。 -/
def gauge {n : Nat} (s : Fin n → Bool) (M : SignEdge n) : SignEdge n :=
  fun i j => Bool.xor (Bool.xor (s i) (M i j)) (s j)

/-- **定理 1（规范不变）**
三角形符号积在任意顶点规范变换下保持不变。

直观理由：每个顶点的符号在三角形里恰好出现两次，两次异或相消。 -/
theorem triParity_gauge_invariant {n : Nat}
    (s : Fin n → Bool) (M : SignEdge n) (i j k : Fin n) :
    triParity (gauge s M) i j k = triParity M i j k := by
  simp only [triParity, gauge]
  cases s i <;> cases s j <;> cases s k <;>
  cases M i j <;> cases M j k <;> cases M k i <;> rfl

/-- **推论** "该三角形阻挫（乘积为 −1）"这一判定也不变。 -/
theorem frust_gauge_invariant {n : Nat}
    (s : Fin n → Bool) (M : SignEdge n) (i j k : Fin n) :
    (triParity (gauge s M) i j k = true) ↔ (triParity M i j k = true) := by
  rw [triParity_gauge_invariant]

/-! ## 2 具体反例：负号计数不是规范不变量 -/

/-- 负号计数（把矩阵摊平成列表后数 −1 的个数）。 -/
def negCount (M : List (List Int)) : Nat :=
  M.foldl (fun acc row =>
    acc + row.foldl (fun a x => if x = -1 then a + 1 else a) 0) 0

/-- 顶点规范变换（列表版本）：M i j ↦ s i * M i j * s j。 -/
def gaugeL (s : List Int) (M : List (List Int)) : List (List Int) :=
  List.zipWith (fun row si =>
    List.zipWith (fun mij sj => si * mij * sj) row s) M s

/-- 一个 3×3 的符号矩阵，含 4 个 −1（对角线全为 +1）。 -/
def M3 : List (List Int) :=
  [[ 1, -1, -1],
   [-1,  1,  1],
   [-1,  1,  1]]

/-- 一组顶点符号。 -/
def s3 : List Int := [1, -1, -1]

-- 翻面之前的负号个数：4
example : negCount M3 = 4 := by decide

-- 翻面之后，所有边都变成 +1，负号个数为 0
example : negCount (gaugeL s3 M3) = 0 := by decide

/-- **定理 2（P(−1) 非规范不变）**
存在矩阵与顶点符号，使负号计数在规范变换下改变。 -/
theorem negCount_not_gauge_invariant :
    negCount (gaugeL s3 M3) ≠ negCount M3 := by decide

-- 注：三角形的符号积读数并不因此改变，这正是定理 1 的内容。

/-! ## 3 定理 3 的推论 -/

/-- **定理 3（失明性）**
若 F 只依赖矩阵的取值、且在规范变换下不变，则 F 对同一轨道上的
所有代表元取同一值。

这里把它写成：若 F 满足规范不变，则 F 无法区分 M 与 gauge s M。 -/
theorem blind_to_gauge {n : Nat}
    (F : SignEdge n → Bool)
    (hF : ∀ (s : Fin n → Bool) (M : SignEdge n), F (gauge s M) = F M)
    (s : Fin n → Bool) (M : SignEdge n) :
    F (gauge s M) = F M :=
  hF s M

/-!
  推论（文字表述）：

     既然 0-1 的选择只改变代表元（定理 2），
     而任何规范不变的读数对代表元不敏感（定理 3），
     那么 0-1 就不可能由任何"读矩阵的一致性泛函"内生确定。

  它必须由一次规范固定来给出；而规范固定的依据不在矩阵里。
-/

end SRE
