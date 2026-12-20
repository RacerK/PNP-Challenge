/-
  PnP / Module B: the elliptic curve E = 240c2 : Y² = (X+4)(X-1)(X-4),
  its discriminant and j-invariant, 2-torsion points, the points (-2, ±6),
  and the A–B polarity involution swapping the two dual tetrahedra.
  P vs. NP challenge project — Lean 4 formalization (milestone 2026-12-20 15:16 UTC+8).
-/

module

public import Mathlib

@[expose] public section

namespace PnP

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

/-- B–1. The curve `E240c2 : Y² = X³ - X² - 16X + 16 = (X+4)(X-1)(X-4)` over `ℚ`. -/
def E240c2 : WeierstrassCurve ℚ := ⟨0, -1, 0, -16, 16⟩

/-- The affine equation of `E240c2` is `y² = x³ - x² - 16x + 16`. -/
theorem E240c2_equation_iff (x y : ℚ) :
    E240c2.toAffine.Equation x y ↔ y ^ 2 = x ^ 3 - x ^ 2 - 16 * x + 16 := by sorry

/-- B–2. `Δ(E240c2) = 230400`. -/
theorem E240c2_Δ : E240c2.Δ = 230400 := by sorry

/-- B–2. `Δ(E240c2) ≠ 0`. -/
theorem E240c2_Δ_ne_zero : E240c2.Δ ≠ 0 := by sorry

/-- B–2. Hence `E240c2` is a smooth elliptic curve. -/
instance : E240c2.IsElliptic := by sorry

theorem E240c2_isElliptic : E240c2.IsElliptic := by sorry

/-- B–3. `j(E240c2) = 470596 / 225`. -/
theorem E240c2_j : E240c2.j = 470596 / 225 := by sorry

/-! ### Points -/

/-- The point of infinity `O` of `E240c2`. -/
abbrev O240 : E240c2.toAffine.Point := 0

/-- A nonsingular point `(x, y)` of `E240c2`, from a proof that it satisfies the equation. -/
def pt (x y : ℚ) (h : y ^ 2 = x ^ 3 - x ^ 2 - 16 * x + 16) : E240c2.toAffine.Point :=
  .some x y (equation_iff_nonsingular.mp ((E240c2_equation_iff x y).mpr h))

/-- The 2-torsion point `(-4, 0)`. -/
def T_m4 : E240c2.toAffine.Point := pt (-4) 0 (by sorry)
/-- The 2-torsion point `(1, 0)`. -/
def T_1 : E240c2.toAffine.Point := pt 1 0 (by sorry)
/-- The 2-torsion point `(4, 0)`. -/
def T_4 : E240c2.toAffine.Point := pt 4 0 (by sorry)
/-- The point `P_gen = (-2, 6)`. -/
def P_gen : E240c2.toAffine.Point := pt (-2) 6 (by sorry)
/-- The point `P_negV = (-2, -6)`. -/
def P_negV : E240c2.toAffine.Point := pt (-2) (-6) (by sorry)

/-- `negY x y = -y` on `E240c2` (since `a₁ = a₃ = 0`). -/
theorem E240c2_negY (x y : ℚ) : E240c2.toAffine.negY x y = -y := by sorry

/-- A point `(x, 0)` on `E240c2` satisfies `P + P = 0`. -/
theorem two_torsion_of_Y_zero {x y : ℚ} {h : E240c2.toAffine.Nonsingular x y} (hy : y = 0) :
    (Point.some x y h : E240c2.toAffine.Point) + Point.some x y h = 0 := by sorry

/-- B–4. `(-4, 0)` is a nonsingular point of `E240c2` (it is constructed as one) and `2 • T = 0`. -/
theorem T_m4_two_torsion : (2 : ℕ) • T_m4 = 0 := by sorry

/-- B–4. `(1, 0)` satisfies `2 • T = 0`. -/
theorem T_1_two_torsion : (2 : ℕ) • T_1 = 0 := by sorry

/-- B–4. `(4, 0)` satisfies `2 • T = 0`. -/
theorem T_4_two_torsion : (2 : ℕ) • T_4 = 0 := by sorry

/-- B–4. `(-4, 0)` is not the point at infinity (so it has exact order 2). -/
theorem T_m4_ne_zero : T_m4 ≠ 0 := by sorry
theorem T_1_ne_zero : T_1 ≠ 0 := by sorry
theorem T_4_ne_zero : T_4 ≠ 0 := by sorry

/-- B–4. The three 2-torsion points are pairwise distinct. -/
theorem two_torsion_points_distinct : T_m4 ≠ T_1 ∧ T_m4 ≠ T_4 ∧ T_1 ≠ T_4 := by sorry

/-- B–4. Exact order 2 in the group `E240c2(ℚ)`. -/
theorem T_m4_order : addOrderOf T_m4 = 2 := by sorry
theorem T_1_order : addOrderOf T_1 = 2 := by sorry
theorem T_4_order : addOrderOf T_4 = 2 := by sorry

/-- B–5. `P_negV = -P_gen`. -/
theorem P_negV_eq_neg_P_gen : P_negV = -P_gen := by sorry

/-- B–5. Explicit doubling: `2 • P_gen = (5, -6)`. -/
theorem two_smul_P_gen : (2 : ℕ) • P_gen = pt 5 (-6) (by sorry) := by sorry

/-- B–5. `P_gen = (-2, 6)` is not 2-torsion: `2 • P_gen ≠ 0`. -/
theorem two_smul_P_gen_ne_zero : (2 : ℕ) • P_gen ≠ 0 := by sorry

/-- B–5. Likewise `P_negV` is not 2-torsion. -/
theorem two_smul_P_negV_ne_zero : (2 : ℕ) • P_negV ≠ 0 := by sorry

/-! ### The two dual tetrahedra and the polarity involution -/

/-- A vertex of the cube `[-1, 1]³`, given by its three signs. -/
abbrev CubeVertex := Fin 3 → Bool

/-- The `±1` value of a sign. -/
def sgn (b : Bool) : ℤ := if b then 1 else -1

/-- The product `x · y · z` of the three `±1` coordinates. -/
def vertexProd (p : CubeVertex) : ℤ := sgn (p 0) * sgn (p 1) * sgn (p 2)

/-- The tetrahedron `T₊ = {p ∈ {-1,1}³ : x y z = 1}`. -/
def T_plus : Set CubeVertex := {p | vertexProd p = 1}

/-- The dual tetrahedron `T₋ = {p ∈ {-1,1}³ : x y z = -1}`. -/
def T_minus : Set CubeVertex := {p | vertexProd p = -1}

/-- The A–B polarity involution `p ↦ -p` (flip all three signs). -/
def polarity (p : CubeVertex) : CubeVertex := fun i => !(p i)

/-- B–6. `polarity` is an involution. -/
theorem polarity_involutive : Function.Involutive polarity := by sorry

/-- B–6. `polarity` is bijective. -/
theorem polarity_bijective : Function.Bijective polarity := by sorry

/-- `polarity` negates the product `x y z`. -/
theorem vertexProd_polarity (p : CubeVertex) : vertexProd (polarity p) = -vertexProd p := by sorry

/-- Every cube vertex lies in exactly one of the two tetrahedra. -/
theorem vertexProd_eq_one_or_neg_one (p : CubeVertex) : vertexProd p = 1 ∨ vertexProd p = -1 := by sorry

/-- B–6. `polarity` maps `T₊` into `T₋`. -/
theorem polarity_maps_T_plus : polarity '' T_plus = T_minus := by sorry

/-- B–6. `polarity` maps `T₋` into `T₊`. -/
theorem polarity_maps_T_minus : polarity '' T_minus = T_plus := by sorry

/-- B–6. Each tetrahedron has 4 vertices, and together they are all 8 cube vertices. -/
theorem tetrahedra_card :
    (Finset.univ.filter (fun p : CubeVertex => vertexProd p = 1)).card = 4 ∧
    (Finset.univ.filter (fun p : CubeVertex => vertexProd p = -1)).card = 4 ∧
    T_plus ∪ T_minus = Set.univ ∧ T_plus ∩ T_minus = ∅ := by sorry

end PnP
