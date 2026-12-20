/-
  PnP / Module D: clause-activity quadrics and the elliptic bridge.
  Singularity discriminant and regime splits; unweighted M1 no-go on all 256 gadgets;
  weighted M3 regime-I witness; non-faithfulness counterexamples; non-torsion witnesses
  for (-2, 6) on 240c2; clause-splitting equisatisfiability; non-universal clause polynomials.
-/

module

public import Mathlib
public import PnP.QuadricPencil
public import PnP.EllipticCurve240c2

@[expose] public section

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

namespace PnP

/-! ### 1. Singularity discriminant and regime splits -/

/-- The regime discriminant `Δ(a,b,c) = (a-b)(b-c)(c-a)(a-2b+c)(a+b-2c)(2a-b-c)`. -/
def quadricDelta (a b c : ℝ) : ℝ :=
  (a - b) * (b - c) * (c - a) * (a - 2 * b + c) * (a + b - 2 * c) * (2 * a - b - c)

/-- `Δ = 0` exactly on the six planes bounding Regime I (two equal weights, or one weight the
average of the other two). -/
theorem quadricDelta_eq_zero_iff (a b c : ℝ) :
    quadricDelta a b c = 0 ↔
      (a = b ∨ b = c ∨ c = a ∨ a + c = 2 * b ∨ a + b = 2 * c ∨ b + c = 2 * a) := by sorry

/-- Affine scaling/shifting of the weights multiplies `Δ` by `s⁶`. -/
theorem quadricDelta_affine_scaling (s k a b c : ℝ) :
    quadricDelta (s * a + k) (s * b + k) (s * c + k) = s ^ 6 * quadricDelta a b c := by sorry

/-- Hence for `s ≠ 0` the affine change of weights preserves `Δ ≠ 0` (Regime I). -/
theorem quadricDelta_affine_ne_zero_iff (s k a b c : ℝ) (hs : s ≠ 0) :
    quadricDelta (s * a + k) (s * b + k) (s * c + k) ≠ 0 ↔ quadricDelta a b c ≠ 0 := by sorry

/-- Regime II-a identity: if `a = b`, then `Q2 - a Q1 = (c - a)(z² - w²)`. -/
theorem regime_IIa_identity {R : Type*} [CommRing R] (a b c x y z w : R) (hab : a = b) :
    Q2 a b c x y z w - a * Q1 x y z w = (c - a) * (z ^ 2 - w ^ 2) := by sorry

/-- Regime II-a split: if `a = b`, then `Q1 = Q2 = 0` iff `Q1 = 0` and `(c-a)(z-w)(z+w) = 0`;
for `c ≠ a` the intersection is the union of the two plane sections `z = w`, `z = -w`. -/
theorem regime_IIa_two_conic_split {F : Type*} [Field F] (a b c x y z w : F) (hab : a = b)
    (hca : c ≠ a) :
    (Q1 x y z w = 0 ∧ Q2 a b c x y z w = 0) ↔ (Q1 x y z w = 0 ∧ (z = w ∨ z = -w)) := by sorry

/-- Regime II-b identity: if `2b = a + c`, then `Q2 - b Q1 = ((a - c)/2)(x² - z²)`. -/
theorem regime_IIb_identity (a b c x y z w : ℝ) (h : 2 * b = a + c) :
    Q2 a b c x y z w - b * Q1 x y z w = (a - c) / 2 * (x ^ 2 - z ^ 2) := by sorry

/-- Regime II-b split: if `2b = a + c` and `a ≠ c`, then `Q1 = Q2 = 0` iff `Q1 = 0` and
`x = z ∨ x = -z`: the union of the two plane sections `x = z`, `x = -z` of the sphere. -/
theorem regime_IIb_two_conic_split (a b c x y z w : ℝ) (h : 2 * b = a + c) (hac : a ≠ c) :
    (Q1 x y z w = 0 ∧ Q2 a b c x y z w = 0) ↔ (Q1 x y z w = 0 ∧ (x = z ∨ x = -z)) := by sorry

/-- The two real nodes `(0, ±√3, 0)` (with `w = 1`) lie on the sphere `Q1 = 0` and on both
planes `x = z`, `x = -z`, hence on both conics of the II-b split. -/
theorem regime_IIb_real_nodes :
    (Q1 0 (Real.sqrt 3) 0 1 = 0 ∧ (0 : ℝ) = 0 ∧ (0 : ℝ) = -0) ∧
    (Q1 0 (-Real.sqrt 3) 0 1 = 0 ∧ (0 : ℝ) = 0 ∧ (0 : ℝ) = -0) := by sorry

/-! ### 2. Unweighted M1 on the 256 three-variable gadgets -/

/-- A cube vertex / complete assignment of 3 variables, as sign bits (`true ↦ +1`). -/
abbrev Gadget := Finset CubeVertex

/-- `±1` value of coordinate `i` at vertex `u`. -/
def pm (u : CubeVertex) (i : Fin 3) : ℤ := sgn (u i)

/-- Coordinate imbalance `b_i(S) = Σ_{u ∈ S} u_i`. -/
def imbalance (S : Gadget) (i : Fin 3) : ℤ := ∑ u ∈ S, pm u i

/-- Unweighted M1 (absolute) weights `w_i = 1 + |b_i|`. -/
def m1Abs (S : Gadget) (i : Fin 3) : ℤ := 1 + |imbalance S i|

/-- Unweighted M1 (squared) weights `w_i = 1 + b_i²`. -/
def m1Sq (S : Gadget) (i : Fin 3) : ℤ := 1 + imbalance S i ^ 2

/-- Integer form of the regime discriminant. -/
def quadricDeltaZ (a b c : ℤ) : ℤ :=
  (a - b) * (b - c) * (c - a) * (a - 2 * b + c) * (a + b - 2 * c) * (2 * a - b - c)

/-- **M1 no-go (absolute version).** For every one of the 256 subsets `S`, the M1 weights have
`Δ = 0`: no unweighted 3-variable gadget reaches Regime I. -/
theorem m1_no_go_all_256 :
    ∀ S : Gadget, quadricDeltaZ (m1Abs S 0) (m1Abs S 1) (m1Abs S 2) = 0 := by sorry

/-- **M1 no-go (squared version).** Same conclusion for `w_i = 1 + b_i²`. -/
theorem m1Sq_no_go_all_256 :
    ∀ S : Gadget, quadricDeltaZ (m1Sq S 0) (m1Sq S 1) (m1Sq S 2) = 0 := by sorry

/-- There are exactly 256 gadgets. -/
theorem gadget_card : Fintype.card Gadget = 256 := by sorry

/-! ### 3. Weighted M3 witness -/

/-- A clause weight assignment on the forbidden vertices `F`. -/
abbrev ClauseWeights := CubeVertex → ℚ

/-- M3, convention W1: `b_i = Σ_{u ∈ S} u_i - Σ_{u ∈ F} w_u u_i`. -/
def m3Imbalance (S F : Gadget) (wv : ClauseWeights) (i : Fin 3) : ℚ :=
  (∑ u ∈ S, (pm u i : ℚ)) - ∑ u ∈ F, wv u * (pm u i : ℚ)

/-- M3 absolute weights `1 + |b_i|`. -/
def m3Abs (S F : Gadget) (wv : ClauseWeights) (i : Fin 3) : ℚ := 1 + |m3Imbalance S F wv i|

/-- Rational form of the regime discriminant. -/
def quadricDeltaQ (a b c : ℚ) : ℚ :=
  (a - b) * (b - c) * (c - a) * (a - 2 * b + c) * (a + b - 2 * c) * (2 * a - b - c)

/-- The forbidden vertex `V = (1,1,1)`. -/
def vV : CubeVertex := ![true, true, true]
/-- The forbidden vertex `-B = (1,-1,1)`. -/
def vMB : CubeVertex := ![true, false, true]
/-- The forbidden vertex `-A = (-1,1,1)`. -/
def vMA : CubeVertex := ![false, true, true]
/-- The forbidden vertex `-C = (1,1,-1)`. -/
def vMC : CubeVertex := ![true, true, false]

/-- `Φ_a`: forbidden vertices `{V, -B, -A}` with clause weights `3, 1, 2`. -/
def Fa : Gadget := {vV, vMB, vMA}
/-- `Φ_b`: forbidden vertices `{V, -C, -B, -A}` with clause weights `1, 1, 3, 4`. -/
def Fb : Gadget := {vV, vMC, vMB, vMA}

/-- Clause weights of `Φ_a`. -/
def wa : ClauseWeights := fun u => if u = vV then 3 else if u = vMB then 1 else if u = vMA then 2 else 0
/-- Clause weights of `Φ_b`. -/
def wb : ClauseWeights :=
  fun u => if u = vV then 1 else if u = vMC then 1 else if u = vMB then 3 else if u = vMA then 4 else 0

/-- The M3 (W1, absolute) weight triple of a weighted formula `(F, w)`, with `S = Fᶜ`. -/
def m3Weights (F : Gadget) (wv : ClauseWeights) : ℚ × ℚ × ℚ :=
  (m3Abs Fᶜ F wv 0, m3Abs Fᶜ F wv 1, m3Abs Fᶜ F wv 2)

/-- `Φ_a` has exactly 5 solutions. -/
theorem Fa_solutions : Faᶜ.card = 5 := by sorry
/-- `Φ_b` has exactly 4 solutions. -/
theorem Fb_solutions : Fbᶜ.card = 4 := by sorry

/-- The M3 weights of `Φ_a` are `(4, 6, 10)`. -/
theorem m3Weights_Fa : m3Weights Fa wa = (4, 6, 10) := by sorry

/-- The M3 weights of `Φ_b` are `(4, 6, 10)`. -/
theorem m3Weights_Fb : m3Weights Fb wb = (4, 6, 10) := by sorry

/-- `Δ(4, 6, 10) = 7680 ≠ 0`. -/
theorem quadricDeltaQ_4_6_10 : quadricDeltaQ 4 6 10 = 7680 := by sorry

/-- **M3 regime-I witness.** The SAT gadget `Φ_a` (5 solutions) with positive clause weights
`3, 1, 2` induces weights `(4, 6, 10)` with `Δ ≠ 0`, i.e. a smooth elliptic curve
(the `240c2` curve of weights `(5,2,3)`-type, since `(4,6,10) = 2·(2,3,5)`). -/
theorem m3_regime_I_witness :
    0 < wa vV ∧ 0 < wa vMB ∧ 0 < wa vMA ∧ Faᶜ.card = 5 ∧
    m3Weights Fa wa = (4, 6, 10) ∧ quadricDeltaQ 4 6 10 ≠ 0 := by sorry

/-! ### 4. Non-faithfulness of the naive map -/

/-- M1 absolute weight triple. -/
def m1Weights (S : Gadget) : ℤ × ℤ × ℤ := (m1Abs S 0, m1Abs S 1, m1Abs S 2)

/-- **Non-faithfulness, unweighted M1.** The empty formula (`F = ∅`, SAT with 8 solutions) and the
formula forbidding all 8 vertices (UNSAT, 0 solutions) induce the same M1 weights `(1,1,1)`. -/
theorem naive_map_non_faithful :
    (∅ : Gadget)ᶜ.card = 8 ∧ (Finset.univ : Gadget)ᶜ.card = 0 ∧
    m1Weights (∅ : Gadget)ᶜ = (1, 1, 1) ∧ m1Weights (Finset.univ : Gadget)ᶜ = (1, 1, 1) ∧
    m1Weights (∅ : Gadget)ᶜ = m1Weights (Finset.univ : Gadget)ᶜ := by sorry

/-- **Non-faithfulness, weighted M3.** Two SAT formulas with different numbers of solutions
(`5` and `4`) induce the same M3 weights `(4, 6, 10)`, with `Δ = 7680 ≠ 0`, hence the same
smooth elliptic curve. -/
theorem m3_non_faithful :
    Faᶜ.card = 5 ∧ Fbᶜ.card = 4 ∧ Faᶜ.card ≠ Fbᶜ.card ∧
    m3Weights Fa wa = m3Weights Fb wb ∧ quadricDeltaQ 4 6 10 ≠ 0 := by sorry

/-! ### 5. Non-torsion witnesses on `240c2` -/

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point in
/-- `3 • P_gen = (46/49, -330/343)`. -/
theorem three_smul_P_gen : (3 : ℕ) • P_gen = pt (46 / 49) (-330 / 343) (by sorry) := by sorry

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point in
/-- `4 • P_gen = (1105/144, 29233/1728)`. -/
theorem four_smul_P_gen : (4 : ℕ) • P_gen = pt (1105 / 144) (29233 / 1728) (by sorry) := by sorry

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point in
/-- `6 • P_gen = 2 • (3 • P_gen) = (9160229/148225, -27441345042/57066625)`. -/
theorem six_smul_P_gen :
    (6 : ℕ) • P_gen = pt (9160229 / 148225) (-27441345042 / 57066625) (by sorry) := by sorry

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point in
/-- `8 • P_gen = 2 • (4 • P_gen) = (2016372197185/492231334464, -536842220248793663/345345566409266688)`. -/
theorem eight_smul_P_gen :
    (8 : ℕ) • P_gen =
      pt (2016372197185 / 492231334464) (-536842220248793663 / 345345566409266688) (by sorry) := by sorry

/-- `3 • P_gen ≠ 0`. -/
theorem three_smul_P_gen_ne_zero : (3 : ℕ) • P_gen ≠ 0 := by sorry
/-- `4 • P_gen ≠ 0`: `P_gen` is not 4-torsion. -/
theorem four_smul_P_gen_ne_zero : (4 : ℕ) • P_gen ≠ 0 := by sorry
/-- `6 • P_gen ≠ 0`: `P_gen` is not 6-torsion. -/
theorem six_smul_P_gen_ne_zero : (6 : ℕ) • P_gen ≠ 0 := by sorry
/-- `8 • P_gen ≠ 0`: `P_gen` is not 8-torsion. -/
theorem eight_smul_P_gen_ne_zero : (8 : ℕ) • P_gen ≠ 0 := by sorry

/-- `P_gen = (-2, 6)` is not a torsion point of order dividing `2`, `4`, `6` or `8`, and not of
order `3`. By Mazur's torsion theorem (an external theorem, not formalized in Mathlib), a rational
point on a curve with `E[2] ⊆ E(ℚ)` can have finite order only dividing `2, 4, 6, 8`; hence these
witnesses certify that `P_gen`, the image of the cube vertex `-V`, has infinite order, so
`rank 240c2(ℚ) ≥ 1`. The appeal to Mazur is not part of the Lean statement. -/
theorem P_gen_not_torsion_witness :
    (2 : ℕ) • P_gen ≠ 0 ∧ (3 : ℕ) • P_gen ≠ 0 ∧ (4 : ℕ) • P_gen ≠ 0 ∧
    (6 : ℕ) • P_gen ≠ 0 ∧ (8 : ℕ) • P_gen ≠ 0 := by sorry

/-- The same witnesses for `P_negV = -P_gen`, the point `[-V]` itself. -/
theorem P_negV_not_torsion_witness :
    (2 : ℕ) • P_negV ≠ 0 ∧ (3 : ℕ) • P_negV ≠ 0 ∧ (4 : ℕ) • P_negV ≠ 0 ∧
    (6 : ℕ) • P_negV ≠ 0 ∧ (8 : ℕ) • P_negV ≠ 0 := by sorry

/-! ### 6. Clause splitting and non-universal clause polynomials -/

/-- **Clause-splitting equisatisfiability.** Splitting `A ∨ B` into `(A ∨ z) ∧ (¬z ∨ B)` with a
fresh variable `z` preserves satisfiability: this is the inductive step of `N-SAT ≤ₚ 3-SAT`. -/
theorem nsat_split_equisat (A B : Bool) :
    (∃ z : Bool, ((A || z) = true) ∧ (((!z) || B) = true)) ↔ (A || B) = true := by sorry

/-- The same statement for an arbitrary finite list of remaining literals (the `rest` of a long
clause), with `B` the truth value of `rest`. -/
theorem nsat_split_equisat_list (A : Bool) (rest : List Bool) :
    (∃ z : Bool, ((A || z) = true) ∧ (((!z) || rest.any id) = true)) ↔
      (A || rest.any id) = true := by sorry

/-- **Non-universal clause polynomial.** For signs `s₀, s₁, s₂ ∈ {-1, 1}` (the values making each
literal true) and `x ∈ {-1, 1}³`, the product `(x₀ - s₀)(x₁ - s₁)(x₂ - s₂)` vanishes iff the
assignment satisfies the clause, i.e. some coordinate equals its satisfying sign. -/
theorem clause_poly_zero_iff_sat (x s : Fin 3 → ℤ)
    (_hx : ∀ i, x i = 1 ∨ x i = -1) (_hs : ∀ i, s i = 1 ∨ s i = -1) :
    (x 0 - s 0) * (x 1 - s 1) * (x 2 - s 2) = 0 ↔ ∃ i, x i = s i := by sorry

/-- The auxiliary `y = (1 + x₀ + x₁ - x₀ x₁)/2` (equivalently `2y = x₀ + x₁ - x₀x₁ + 1`) is the
`±1` encoding of the OR of the two positive literals `x₀ = 1`, `x₁ = 1`. -/
theorem aux_or_encoding (x0 x1 : ℤ) (h0 : x0 = 1 ∨ x0 = -1) (h1 : x1 = 1 ∨ x1 = -1) :
    ((1 + x0 + x1 - x0 * x1) / 2 = 1 ∨ (1 + x0 + x1 - x0 * x1) / 2 = -1) ∧
    ((1 + x0 + x1 - x0 * x1) / 2 = 1 ↔ (x0 = 1 ∨ x1 = 1)) ∧
    2 * ((1 + x0 + x1 - x0 * x1) / 2) = x0 + x1 - x0 * x1 + 1 := by sorry

/-- Signed form: `x = s` iff the signed variable `s * x` equals `1`, for `s, x ∈ {-1, 1}`. -/
theorem eq_iff_signed_eq_one (x s : ℤ) (hx : x = 1 ∨ x = -1) (hs : s = 1 ∨ s = -1) :
    x = s ↔ s * x = 1 := by sorry

/-- **Degree reduction to a non-universal quadratic.** With `y = (1 + s₀x₀ + s₁x₁ - s₀x₀·s₁x₁)/2`,
the cubic clause product vanishes on `{-1,1}` inputs iff `(y - 1)(x₂ - s₂) = 0`. The zero set of
this quadratic condition is exactly the set of satisfying assignments, unlike the universal
8-vertex intersection `Q1 ∩ Q2`. -/
theorem clause_quadratic_reduction (x0 x1 x2 s0 s1 s2 : ℤ)
    (hx0 : x0 = 1 ∨ x0 = -1) (hx1 : x1 = 1 ∨ x1 = -1)
    (hs0 : s0 = 1 ∨ s0 = -1) (hs1 : s1 = 1 ∨ s1 = -1) :
    (x0 - s0) * (x1 - s1) * (x2 - s2) = 0 ↔
      ((1 + s0 * x0 + s1 * x1 - (s0 * x0) * (s1 * x1)) / 2 - 1) * (x2 - s2) = 0 := by sorry

end PnP
