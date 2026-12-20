/-
  PnP / Module E: singular rank completion checks for higher-dimensional N-SAT configurations.
  - Diagonal quadric Jacobians at cube vertices: J(v) = 2 A * diag(v), and rank J(v) = rank A.
  - Gradient trichotomy of the cubic clause polynomial P = (x0 - s0)(x1 - s1)(x2 - s2).
  - The auxiliary quadratic C = (y - 1)(x2 - s2) does NOT satisfy the same trichotomy.
  - Value-weighted gradient criterion: P * dP/dx_k = 32 x_k at a violated vertex, and
    P * grad P = 0  <->  P = 0 at every cube vertex.
  Algebraic identities only. Nothing here proves P = NP or separates complexity classes.
-/

module

public import Mathlib

@[expose] public section

namespace PnP

/-! ### 1. Diagonal quadrics at cube vertices -/

/-- Jacobian of the diagonal quadrics `Q_k = sum_i a_{k,i} (x_i^2 - 1)` at a point `v`. -/
def diagQuadricJacobian {m n : ℕ} (a : Matrix (Fin m) (Fin n) ℝ) (v : Fin n → ℝ) :
    Matrix (Fin m) (Fin n) ℝ :=
  Matrix.of fun k i => 2 * a k i * v i

/-- `J(v) = 2 A * diag(v)`. -/
theorem diagQuadricJacobian_eq {m n : ℕ} (a : Matrix (Fin m) (Fin n) ℝ) (v : Fin n → ℝ) :
    diagQuadricJacobian a v = (2 : ℝ) • (a * Matrix.diagonal v) := by sorry

/-- `diag(v) * diag(v) = 1` for a cube vertex `v`. -/
theorem diagonal_vertex_mul_self {n : ℕ} (v : Fin n → ℝ) (hv : ∀ i, v i = 1 ∨ v i = -1) :
    Matrix.diagonal v * Matrix.diagonal v = 1 := by sorry

/-- Column scaling by a cube vertex is invertible, so `rank J(v) = rank A` at every cube vertex. -/
theorem diagQuadricJacobian_rank_eq {m n : ℕ} (a : Matrix (Fin m) (Fin n) ℝ) (v : Fin n → ℝ)
    (hv : ∀ i, v i = 1 ∨ v i = -1) :
    (diagQuadricJacobian a v).rank = a.rank := by sorry

/-! ### 2. Cubic clause polynomial: gradient trichotomy -/

/-- Cubic clause polynomial for the clause `(x₀ = s₀) ∨ (x₁ = s₁) ∨ (x₂ = s₂)`. -/
def clauseCubic (x0 x1 x2 s0 s1 s2 : ℝ) : ℝ := (x0 - s0) * (x1 - s1) * (x2 - s2)

/-- Unsatisfied clause: value nonzero and gradient nonzero. -/
theorem clauseCubic_unsat (x0 x1 x2 s0 s1 s2 : ℝ)
    (h0 : x0 = -s0) (h1 : x1 = -s1) (h2 : x2 = -s2)
    (hs0 : s0 = 1 ∨ s0 = -1) (hs1 : s1 = 1 ∨ s1 = -1) (hs2 : s2 = 1 ∨ s2 = -1) :
    clauseCubic x0 x1 x2 s0 s1 s2 ≠ 0 ∧
      ((x1 - s1) * (x2 - s2) ≠ 0 ∨ (x0 - s0) * (x2 - s2) ≠ 0 ∨ (x0 - s0) * (x1 - s1) ≠ 0) := by sorry

/-- Uniquely satisfied clause (here: only the first literal true): value zero, gradient nonzero. -/
theorem clauseCubic_unique (x0 x1 x2 s0 s1 s2 : ℝ)
    (h0 : x0 = s0) (h1 : x1 = -s1) (h2 : x2 = -s2)
    (hs1 : s1 = 1 ∨ s1 = -1) (hs2 : s2 = 1 ∨ s2 = -1) :
    clauseCubic x0 x1 x2 s0 s1 s2 = 0 ∧ (x1 - s1) * (x2 - s2) ≠ 0 := by sorry

/-- Multiply satisfied clause (at least the first two literals true): value zero AND gradient zero.
The third literal is arbitrary (`±1`). -/
theorem clauseCubic_multi (x0 x1 x2 s0 s1 s2 : ℝ)
    (h0 : x0 = s0) (h1 : x1 = s1) :
    clauseCubic x0 x1 x2 s0 s1 s2 = 0 ∧
      (x1 - s1) * (x2 - s2) = 0 ∧ (x0 - s0) * (x2 - s2) = 0 ∧ (x0 - s0) * (x1 - s1) = 0 := by sorry

/-- Full trichotomy, stated with the number `k` of true literals for inputs in `{±1}`. -/
theorem clauseCubic_gradient_zero_iff (x0 x1 x2 s0 s1 s2 : ℝ)
    (hx0 : x0 = 1 ∨ x0 = -1) (hx1 : x1 = 1 ∨ x1 = -1) (hx2 : x2 = 1 ∨ x2 = -1)
    (hs0 : s0 = 1 ∨ s0 = -1) (hs1 : s1 = 1 ∨ s1 = -1) (hs2 : s2 = 1 ∨ s2 = -1) :
    ((x1 - s1) * (x2 - s2) = 0 ∧ (x0 - s0) * (x2 - s2) = 0 ∧ (x0 - s0) * (x1 - s1) = 0) ↔
      ((x0 = s0 ∧ x1 = s1) ∨ (x0 = s0 ∧ x2 = s2) ∨ (x1 = s1 ∧ x2 = s2)) := by sorry

/-! ### 3. Auxiliary quadratic encoding: the trichotomy fails -/

/-- `C(x, y) = (y - 1)(x₂ - s₂)`. Its gradient in coordinates `(x₀, x₁, x₂, y)` is
`(0, 0, y - 1, x₂ - s₂)`. -/
def clauseAuxQuad (y x2 s2 : ℝ) : ℝ := (y - 1) * (x2 - s2)

/-- **Counterexample.** Clause `(x₀ = 1) ∨ (x₁ = 1) ∨ (x₂ = 1)` at the vertex `(1, 1, -1)`, where
the first two literals are true (multiply satisfied, `k = 2`) and `y = 1`: the value is `0`, but the
gradient is `(0, 0, 0, -2) ≠ 0`. So “multiply satisfied ⇒ gradient zero” fails for the auxiliary
quadratic whenever the third literal is false. -/
theorem auxQuad_multi_gradient_ne_zero :
    clauseAuxQuad 1 (-1) 1 = 0 ∧ ((1 : ℝ) - 1, (-1 : ℝ) - 1) = (0, -2) ∧ (-1 : ℝ) - 1 ≠ 0 := by sorry

/-- The auxiliary gradient vanishes exactly when `y = 1` and `x₂ = s₂`, i.e. when the third literal
is true and at least one of the first two is true (given `y` is the OR-encoding). -/
theorem auxQuad_gradient_zero_iff (y x2 s2 : ℝ) :
    (y - 1 = 0 ∧ x2 - s2 = 0) ↔ (y = 1 ∧ x2 = s2) := by sorry

/-! ### 4. Value-weighted gradient criterion -/

/-- At a vertex where the clause is violated (`x_k = -s_k` for all three literals),
`P * ∂P/∂x_k = 32 x_k`. -/
theorem clauseCubic_value_mul_grad_unsat (x0 x1 x2 s0 s1 s2 : ℝ)
    (h0 : x0 = -s0) (h1 : x1 = -s1) (h2 : x2 = -s2)
    (hs0 : s0 = 1 ∨ s0 = -1) (hs1 : s1 = 1 ∨ s1 = -1) (hs2 : s2 = 1 ∨ s2 = -1) :
    clauseCubic x0 x1 x2 s0 s1 s2 * ((x1 - s1) * (x2 - s2)) = 32 * x0 ∧
    clauseCubic x0 x1 x2 s0 s1 s2 * ((x0 - s0) * (x2 - s2)) = 32 * x1 ∧
    clauseCubic x0 x1 x2 s0 s1 s2 * ((x0 - s0) * (x1 - s1)) = 32 * x2 := by sorry

/-- **Value-weighted gradient criterion (single clause).** At a cube vertex, the value-weighted
gradient `P · ∇P` vanishes if and only if the clause is satisfied (`P = 0`). -/
theorem clauseCubic_value_mul_grad_eq_zero_iff (x0 x1 x2 s0 s1 s2 : ℝ)
    (hx0 : x0 = 1 ∨ x0 = -1) (hx1 : x1 = 1 ∨ x1 = -1) (hx2 : x2 = 1 ∨ x2 = -1)
    (hs0 : s0 = 1 ∨ s0 = -1) (hs1 : s1 = 1 ∨ s1 = -1) (hs2 : s2 = 1 ∨ s2 = -1) :
    (clauseCubic x0 x1 x2 s0 s1 s2 * ((x1 - s1) * (x2 - s2)) = 0 ∧
     clauseCubic x0 x1 x2 s0 s1 s2 * ((x0 - s0) * (x2 - s2)) = 0 ∧
     clauseCubic x0 x1 x2 s0 s1 s2 * ((x0 - s0) * (x1 - s1)) = 0) ↔
      clauseCubic x0 x1 x2 s0 s1 s2 = 0 := by sorry

/-- Gradient of the sum of squares `S = Σ_c P_c^2` at a cube vertex, coordinate formula:
for a violated clause containing `x_i`, the contribution `2 P_c ∂P_c/∂x_i` equals `64 x_i`. -/
theorem sos_contribution_unsat (x0 x1 x2 s0 s1 s2 : ℝ)
    (h0 : x0 = -s0) (h1 : x1 = -s1) (h2 : x2 = -s2)
    (hs0 : s0 = 1 ∨ s0 = -1) (hs1 : s1 = 1 ∨ s1 = -1) (hs2 : s2 = 1 ∨ s2 = -1) :
    2 * clauseCubic x0 x1 x2 s0 s1 s2 * ((x1 - s1) * (x2 - s2)) = 64 * x0 := by sorry

end PnP
