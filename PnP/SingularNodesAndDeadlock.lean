/-
  PnP / Module H: singular nodes and the clause-level 2×2 (K, S) deadlock.
  - 3D II-b transverse factorization Q₂ - 3 Q₁ = -2 (x - z)(x + z) and the branch dichotomy.
  - Real singular nodes of the n = 4 and n = 5 diagonal quadric configurations with repeated
    weights: rank A = n - 1, while an explicit real node p has rank J(p) = n - 2.
  - Gradient-support counts of the cubic clause polynomial on {±1}³ and the 2×2 (K, S) deadlock.
  - Explicit rowspace absorption of the nonzero value-weighted row (32, 32, 32, 0) in n = 4.
  Algebraic identities only. Nothing here proves P = NP or separates complexity classes.
-/

module

public import Mathlib
public import PnP.SingularRankCompletion

@[expose] public section

namespace PnP

/-! ### 1. 3D II-b transverse factorization -/

/-- II-b quadric `Q₁ = x² + y² + z² - 3` (weights `(1, 1, 1)`). -/
def Q1_IIb (x y z : ℝ) : ℝ := x ^ 2 + y ^ 2 + z ^ 2 - 3

/-- II-b quadric `Q₂ = x² + 3 y² + 5 z² - 9` (weights `(1, 3, 5)`). -/
def Q2_IIb (x y z : ℝ) : ℝ := x ^ 2 + 3 * y ^ 2 + 5 * z ^ 2 - 9

/-- **II-b transverse factorization:** `Q₂ - 3 Q₁ = -2 (x - z)(x + z)`. -/
theorem transverse_factorization_IIb (x y z : ℝ) :
    Q2_IIb x y z - 3 * Q1_IIb x y z = -2 * (x - z) * (x + z) := by sorry

/-- **Branch dichotomy:** a common zero of `Q₁` and `Q₂` lies on one of the two branches
`x = z` or `x = -z`. -/
theorem branch_dichotomy_IIb (x y z : ℝ) (h1 : Q1_IIb x y z = 0) (h2 : Q2_IIb x y z = 0) :
    x = z ∨ x = -z := by sorry

/-- The recorded real II-b nodes `(0, ±√3, 0)` (chart `w = 1`) lie on both quadrics. -/
theorem IIb_real_nodes :
    (Q1_IIb 0 (Real.sqrt 3) 0 = 0 ∧ Q2_IIb 0 (Real.sqrt 3) 0 = 0) ∧
    (Q1_IIb 0 (-Real.sqrt 3) 0 = 0 ∧ Q2_IIb 0 (-Real.sqrt 3) 0 = 0) := by sorry

/-! ### 2. Rank lemmas -/

/-- Lower bound on the rank from a square submatrix with nonzero determinant. -/
theorem le_rank_of_submatrix_det_ne_zero {m n k : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (r : Fin k → Fin m) (c : Fin k → Fin n) (h : (A.submatrix r c).det ≠ 0) :
    k ≤ A.rank := by sorry

/-- Upper bound on the rank when all columns outside a finite set `S` vanish. -/
theorem rank_le_card_of_col_eq_zero {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (S : Finset (Fin n)) (h : ∀ j, j ∉ S → A.col j = 0) : A.rank ≤ S.card := by sorry

/-! ### 3. n = 4 real-node configuration `(1,1,1,1), (1,2,3,4), (1,1,3,3)` -/

/-- Coefficient matrix of the n = 4 repeated-weight configuration. -/
def A4_realNode : Matrix (Fin 3) (Fin 4) ℝ :=
  !![1, 1, 1, 1; 1, 2, 3, 4; 1, 1, 3, 3]

/-- Affine Jacobian `J(p)_{k,i} = 2 a_{k,i} p_i` of the diagonal quadrics
`Q_k = Σ_i a_{k,i} (x_i² - 1)`. -/
def jacDiag {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (p : Fin n → ℝ) :
    Matrix (Fin m) (Fin n) ℝ :=
  Matrix.of fun k i => 2 * A k i * p i

/-- The recorded real singular node `p = (-√2, 0, 0, √2)` of the n = 4 configuration. -/
noncomputable def p4_node : Fin 4 → ℝ := ![-Real.sqrt 2, 0, 0, Real.sqrt 2]

/-- `rank A = 3 = n - 1` for the n = 4 real-node configuration (nonzero `3×3` minor on columns
`0, 1, 2`). -/
theorem A4_realNode_rank : A4_realNode.rank = 3 := by sorry

/-- The node `p = (-√2, 0, 0, √2)` lies on all three quadrics. -/
theorem p4_node_on_quadrics : ∀ k : Fin 3, ∑ i : Fin 4, A4_realNode k i * (p4_node i ^ 2 - 1) = 0 := by sorry

/-- Explicit Jacobian at the n = 4 node: columns `1` and `2` vanish. -/
theorem jac4_node_eq :
    jacDiag A4_realNode p4_node =
      !![-2 * Real.sqrt 2, 0, 0, 2 * Real.sqrt 2;
         -2 * Real.sqrt 2, 0, 0, 8 * Real.sqrt 2;
         -2 * Real.sqrt 2, 0, 0, 6 * Real.sqrt 2] := by sorry

/-- Every `3×3` minor of `J(p)` vanishes at the n = 4 node. -/
theorem jac4_node_minors3_zero (c : Fin 3 → Fin 4) :
    ((jacDiag A4_realNode p4_node).submatrix id c).det = 0 := by sorry

/-- A nonzero `2×2` minor of `J(p)` at the n = 4 node (rows `0, 1`, columns `0, 3`), equal to
`-24`. -/
theorem jac4_node_minor2_ne_zero :
    ((jacDiag A4_realNode p4_node).submatrix ![0, 1] ![0, 3]).det = -24 := by sorry

/-- **Rank drop at the real node (n = 4):** `rank J(p) = 2 = n - 2`. -/
theorem jac4_node_rank : (jacDiag A4_realNode p4_node).rank = 2 := by sorry

/-! ### 4. n = 5 real-node configuration -/

/-- Coefficient matrix of the n = 5 real-node configuration
`(1,1,1,1,1), (2,4,6,4,6), (5,3,5,4,5), (3,1,1,3,4)`. -/
def A5_realNode : Matrix (Fin 4) (Fin 5) ℝ :=
  !![1, 1, 1, 1, 1; 2, 4, 6, 4, 6; 5, 3, 5, 4, 5; 3, 1, 1, 3, 4]

/-- The recorded real singular node `p = (-√2/2, 0, -√6/2, -√3, 0)`. -/
noncomputable def p5_node : Fin 5 → ℝ :=
  ![-Real.sqrt 2 / 2, 0, -Real.sqrt 6 / 2, -Real.sqrt 3, 0]

/-- `rank A = 4 = n - 1` for the n = 5 real-node configuration. -/
theorem A5_realNode_rank : A5_realNode.rank = 4 := by sorry

/-- The node `p = (-√2/2, 0, -√6/2, -√3, 0)` lies on all four quadrics. -/
theorem p5_node_on_quadrics : ∀ k : Fin 4, ∑ i : Fin 5, A5_realNode k i * (p5_node i ^ 2 - 1) = 0 := by sorry

/-- Explicit Jacobian at the n = 5 node: columns `1` and `4` vanish. -/
theorem jac5_node_eq :
    jacDiag A5_realNode p5_node =
      !![-Real.sqrt 2, 0, -Real.sqrt 6, -2 * Real.sqrt 3, 0;
         -2 * Real.sqrt 2, 0, -6 * Real.sqrt 6, -8 * Real.sqrt 3, 0;
         -5 * Real.sqrt 2, 0, -5 * Real.sqrt 6, -8 * Real.sqrt 3, 0;
         -3 * Real.sqrt 2, 0, -Real.sqrt 6, -6 * Real.sqrt 3, 0] := by sorry

set_option maxRecDepth 100000 in
/-- Every `4×4` minor of `J(p)` vanishes at the n = 5 node. -/
theorem jac5_node_minors4_zero (c : Fin 4 → Fin 5) :
    ((jacDiag A5_realNode p5_node).submatrix id c).det = 0 := by sorry

/-- A nonzero `3×3` minor of `J(p)` at the n = 5 node (rows `0, 1, 2`, columns `0, 2, 3`),
equal to `48`. -/
theorem jac5_node_minor3_ne_zero :
    ((jacDiag A5_realNode p5_node).submatrix ![0, 1, 2] ![0, 2, 3]).det = 48 := by sorry

/-- **Rank drop at the real node (n = 5):** `rank J(p) = 3 = n - 2`. -/
theorem jac5_node_rank : (jacDiag A5_realNode p5_node).rank = 3 := by sorry

/-! ### 5. Clause-level 2×2 (K, S) gradient support -/

open scoped Classical in
/-- Number of nonzero partial derivatives of `P_c = (x₀ - s₀)(x₁ - s₁)(x₂ - s₂)` among the
three clause coordinates. `K = 1` means `gradSupport ≥ 1`. -/
noncomputable def gradSupport (x0 x1 x2 s0 s1 s2 : ℝ) : ℕ :=
  (if (x1 - s1) * (x2 - s2) ≠ 0 then 1 else 0) +
  (if (x0 - s0) * (x2 - s2) ≠ 0 then 1 else 0) +
  (if (x0 - s0) * (x1 - s1) ≠ 0 then 1 else 0)

/-- The gradient `∇P_c` is nonzero iff `gradSupport ≥ 1`. -/
theorem gradSupport_pos_iff (x0 x1 x2 s0 s1 s2 : ℝ) :
    1 ≤ gradSupport x0 x1 x2 s0 s1 s2 ↔
      ((x1 - s1) * (x2 - s2) ≠ 0 ∨ (x0 - s0) * (x2 - s2) ≠ 0 ∨ (x0 - s0) * (x1 - s1) ≠ 0) := by sorry

/-- **Violated clause (0 true literals):** `gradSupport = 3`, and each partial has absolute
value `4`. -/
theorem gradSupport_violated (x0 x1 x2 s0 s1 s2 : ℝ)
    (h0 : x0 = -s0) (h1 : x1 = -s1) (h2 : x2 = -s2)
    (hs0 : s0 = 1 ∨ s0 = -1) (hs1 : s1 = 1 ∨ s1 = -1) (hs2 : s2 = 1 ∨ s2 = -1) :
    gradSupport x0 x1 x2 s0 s1 s2 = 3 ∧
      |(x1 - s1) * (x2 - s2)| = 4 ∧ |(x0 - s0) * (x2 - s2)| = 4 ∧ |(x0 - s0) * (x1 - s1)| = 4 := by sorry

/-- **Uniquely satisfied clause, first literal true:** `gradSupport = 1`; the nonzero partial is
`∂P_c/∂x₀` with absolute value `4`, the other two vanish. -/
theorem gradSupport_unique_fst (x0 x1 x2 s0 s1 s2 : ℝ)
    (h0 : x0 = s0) (h1 : x1 = -s1) (h2 : x2 = -s2)
    (hs1 : s1 = 1 ∨ s1 = -1) (hs2 : s2 = 1 ∨ s2 = -1) :
    gradSupport x0 x1 x2 s0 s1 s2 = 1 ∧ |(x1 - s1) * (x2 - s2)| = 4 ∧
      (x0 - s0) * (x2 - s2) = 0 ∧ (x0 - s0) * (x1 - s1) = 0 := by sorry

/-- **Uniquely satisfied clause, second literal true:** `gradSupport = 1`. -/
theorem gradSupport_unique_snd (x0 x1 x2 s0 s1 s2 : ℝ)
    (h0 : x0 = -s0) (h1 : x1 = s1) (h2 : x2 = -s2)
    (hs0 : s0 = 1 ∨ s0 = -1) (hs2 : s2 = 1 ∨ s2 = -1) :
    gradSupport x0 x1 x2 s0 s1 s2 = 1 ∧ |(x0 - s0) * (x2 - s2)| = 4 ∧
      (x1 - s1) * (x2 - s2) = 0 ∧ (x0 - s0) * (x1 - s1) = 0 := by sorry

/-- **Uniquely satisfied clause, third literal true:** `gradSupport = 1`. -/
theorem gradSupport_unique_thd (x0 x1 x2 s0 s1 s2 : ℝ)
    (h0 : x0 = -s0) (h1 : x1 = -s1) (h2 : x2 = s2)
    (hs0 : s0 = 1 ∨ s0 = -1) (hs1 : s1 = 1 ∨ s1 = -1) :
    gradSupport x0 x1 x2 s0 s1 s2 = 1 ∧ |(x0 - s0) * (x1 - s1)| = 4 ∧
      (x1 - s1) * (x2 - s2) = 0 ∧ (x0 - s0) * (x2 - s2) = 0 := by sorry

/-- **Uniquely satisfied clause (1 true literal), all three positions:** `gradSupport = 1`. -/
theorem gradSupport_unique (x0 x1 x2 s0 s1 s2 : ℝ)
    (hs0 : s0 = 1 ∨ s0 = -1) (hs1 : s1 = 1 ∨ s1 = -1) (hs2 : s2 = 1 ∨ s2 = -1)
    (h : (x0 = s0 ∧ x1 = -s1 ∧ x2 = -s2) ∨ (x0 = -s0 ∧ x1 = s1 ∧ x2 = -s2) ∨
      (x0 = -s0 ∧ x1 = -s1 ∧ x2 = s2)) :
    gradSupport x0 x1 x2 s0 s1 s2 = 1 := by sorry

/-- **Multiply satisfied clause (≥ 2 true literals):** `gradSupport = 0`. -/
theorem gradSupport_multi (x0 x1 x2 s0 s1 s2 : ℝ)
    (h : (x0 = s0 ∧ x1 = s1) ∨ (x0 = s0 ∧ x2 = s2) ∨ (x1 = s1 ∧ x2 = s2)) :
    gradSupport x0 x1 x2 s0 s1 s2 = 0 := by sorry

/-- **The cell `(S = 0, K = 0)` is empty:** on `{±1}³`, a violated clause has nonzero gradient. -/
theorem ks_cell_00_impossible (x0 x1 x2 s0 s1 s2 : ℝ)
    (hx0 : x0 = 1 ∨ x0 = -1) (hx1 : x1 = 1 ∨ x1 = -1) (hx2 : x2 = 1 ∨ x2 = -1)
    (hs0 : s0 = 1 ∨ s0 = -1) (hs1 : s1 = 1 ∨ s1 = -1) (hs2 : s2 = 1 ∨ s2 = -1)
    (hP : clauseCubic x0 x1 x2 s0 s1 s2 ≠ 0) :
    (x1 - s1) * (x2 - s2) ≠ 0 ∨ (x0 - s0) * (x2 - s2) ≠ 0 ∨ (x0 - s0) * (x1 - s1) ≠ 0 := by sorry

/-- **First-order 2×2 (K, S) deadlock witness.** For the clause with signs `(1, 1, 1)`,
`v_sat = (1, -1, -1)` satisfies it (`P_c = 0`) and `v_unsat = (-1, -1, -1)` violates it
(`P_c = -8 ≠ 0`), yet both have `gradSupport ≥ 1`, i.e. both lie in the cell `K = 1`. -/
theorem ks_first_order_deadlock_witness :
    clauseCubic 1 (-1) (-1) 1 1 1 = 0 ∧ clauseCubic (-1) (-1) (-1) 1 1 1 ≠ 0 ∧
      1 ≤ gradSupport 1 (-1) (-1) 1 1 1 ∧ 1 ≤ gradSupport (-1) (-1) (-1) 1 1 1 := by sorry

/-! ### 6. n = 4 rowspace absorption of the value-weighted row -/

/-- Coefficient matrix of the n = 4 recorded singular configuration
`(1,1,1,1), (2,3,5,7), (1,3,7,12)`. -/
def A4_recordedSingular : Matrix (Fin 3) (Fin 4) ℝ :=
  !![1, 1, 1, 1; 2, 3, 5, 7; 1, 3, 7, 12]

/-- `J(1,1,1,1) = [[2,2,2,2],[4,6,10,14],[2,6,14,24]]` for the recorded singular configuration. -/
theorem jac4_recorded_vertex_eq :
    jacDiag A4_recordedSingular ![1, 1, 1, 1] = !![2, 2, 2, 2; 4, 6, 10, 14; 2, 6, 14, 24] := by sorry

/-- **Rowspace absorption counterexample.** With coefficients `(c₀, c₁, c₂) = (-32, 32, -16)`,
`c₀ row₀ + c₁ row₁ + c₂ row₂` of `J(1,1,1,1)` equals the nonzero value-weighted row
`(32, 32, 32, 0)`. Hence appending that row to `J` does not raise the rank. -/
theorem rowspace_absorption_n4 :
    (∀ i : Fin 4, (-32 : ℝ) * jacDiag A4_recordedSingular ![1, 1, 1, 1] 0 i +
        32 * jacDiag A4_recordedSingular ![1, 1, 1, 1] 1 i +
        (-16) * jacDiag A4_recordedSingular ![1, 1, 1, 1] 2 i = ![32, 32, 32, 0] i) ∧
      (![32, 32, 32, 0] : Fin 4 → ℝ) ≠ 0 := by sorry

end PnP
