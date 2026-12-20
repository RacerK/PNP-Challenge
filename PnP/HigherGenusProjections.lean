/-
  PnP / Module E: higher-genus complete intersections and sign-flip projections.
  Degree and genus of the diagonal complete intersection C_n ⊂ ℙ^n; algebra of the
  coordinate sign-flip involutions; explicit elimination of one square for the
  examples n = 4 (g = 5) and n = 5 (g = 17); non-degeneracy (nonzero maximal minors,
  nonzero quartic discriminants); Riemann–Hurwitz and Jacobian-dimension identities.
  These are algebraic identities of the configuration. Nothing here proves P = NP.
-/

module

public import Mathlib

@[expose] public section

set_option maxRecDepth 100000

namespace PnP

/-! ### 1. Degree and genus of the complete intersection -/

/-- Degree of the complete intersection of n − 1 quadrics in ℙ^n: 2^(n−1). -/
def ciDegree (n : ℕ) : ℕ := 2 ^ (n - 1)

/-- Genus 1 + 2^(n−2) (n − 3) as a natural number (valid for n ≥ 3; for n = 2 truncated
subtraction gives 0 for n − 3, so use ciGenusZ). -/
def ciGenus (n : ℕ) : ℕ := 1 + 2 ^ (n - 2) * (n - 3)

/-- Genus 1 + 2^(n−2) (n − 3) as an integer, valid for every n ≥ 2. -/
def ciGenusZ (n : ℕ) : ℤ := 1 + (2 : ℤ) ^ (n - 2) * ((n : ℤ) - 3)

theorem ciDegree_values :
    ciDegree 2 = 2 ∧ ciDegree 3 = 4 ∧ ciDegree 4 = 8 ∧ ciDegree 5 = 16 ∧
      ciDegree 6 = 32 ∧ ciDegree 7 = 64 := by sorry

theorem ciGenusZ_two : ciGenusZ 2 = 0 := by sorry
theorem ciGenusZ_three : ciGenusZ 3 = 1 := by sorry
theorem ciGenusZ_four : ciGenusZ 4 = 5 := by sorry
theorem ciGenusZ_five : ciGenusZ 5 = 17 := by sorry
theorem ciGenusZ_six : ciGenusZ 6 = 49 := by sorry
theorem ciGenusZ_seven : ciGenusZ 7 = 129 := by sorry

/-- The values 0, 1, 5, 17, 49, 129 for n = 2, …, 7. -/
theorem ciGenusZ_values :
    ciGenusZ 2 = 0 ∧ ciGenusZ 3 = 1 ∧ ciGenusZ 4 = 5 ∧ ciGenusZ 5 = 17 ∧
      ciGenusZ 6 = 49 ∧ ciGenusZ 7 = 129 := by sorry

/-- For n ≥ 3 the natural-number formula agrees with the integer formula. -/
theorem ciGenus_eq_ciGenusZ (n : ℕ) (hn : 3 ≤ n) : (ciGenus n : ℤ) = ciGenusZ n := by sorry

theorem ciGenus_values :
    ciGenus 3 = 1 ∧ ciGenus 4 = 5 ∧ ciGenus 5 = 17 ∧ ciGenus 6 = 49 ∧ ciGenus 7 = 129 := by sorry

/-- For n ≥ 4 the genus is at least 5. -/
theorem ciGenusZ_ge_five (n : ℕ) (hn : 4 ≤ n) : 5 ≤ ciGenusZ n := by sorry

/-- Elliptic dimension uniqueness: for n ≥ 2, the genus equals 1 exactly for n = 3. -/
theorem ciGenusZ_eq_one_iff (n : ℕ) (hn : 2 ≤ n) : ciGenusZ n = 1 ↔ n = 3 := by sorry

/-- The genus is never 1 away from n = 3 (n ≥ 2). -/
theorem ciGenusZ_ne_one_of_ne_three (n : ℕ) (hn : 2 ≤ n) (h3 : n ≠ 3) : ciGenusZ n ≠ 1 := by sorry

/-- The genus is strictly increasing from n = 3 on, in the weak form g(n) < g(n+1) for n ≥ 3. -/
theorem ciGenusZ_lt_succ (n : ℕ) (hn : 3 ≤ n) : ciGenusZ n < ciGenusZ (n + 1) := by sorry

/-! ### 2. Sign-flip involution algebra on diagonal quadrics -/

/-- Diagonal quadric ∑ aᵢ xᵢ². -/
def diagQuadric {m : ℕ} (a x : Fin m → ℚ) : ℚ := ∑ i, a i * (x i) ^ 2

/-- Flip the sign of coordinate j. -/
def signFlip {m : ℕ} (j : Fin m) (x : Fin m → ℚ) : Fin m → ℚ :=
  fun i => if i = j then -x i else x i

theorem signFlip_apply_same {m : ℕ} (j : Fin m) (x : Fin m → ℚ) : signFlip j x j = -x j := by sorry

theorem signFlip_apply_ne {m : ℕ} {j i : Fin m} (x : Fin m → ℚ) (h : i ≠ j) :
    signFlip j x i = x i := by sorry

theorem signFlip_involutive {m : ℕ} (j : Fin m) (x : Fin m → ℚ) :
    signFlip j (signFlip j x) = x := by sorry

theorem signFlip_comm {m : ℕ} (j k : Fin m) (x : Fin m → ℚ) :
    signFlip j (signFlip k x) = signFlip k (signFlip j x) := by sorry

theorem signFlip_sq {m : ℕ} (j i : Fin m) (x : Fin m → ℚ) :
    (signFlip j x i) ^ 2 = (x i) ^ 2 := by sorry

/-- Diagonal quadrics are invariant under every coordinate sign flip. -/
theorem diagQuadric_signFlip {m : ℕ} (a x : Fin m → ℚ) (j : Fin m) :
    diagQuadric a (signFlip j x) = diagQuadric a x := by sorry

theorem signFlip_fix_iff {m : ℕ} (j : Fin m) (x : Fin m → ℚ) :
    signFlip j x = x ↔ x j = 0 := by sorry

/-- Fixed locus of a double flip (j ≠ k): exactly the locus xⱼ = xₖ = 0. -/
theorem double_signFlip_fix_iff {m : ℕ} {j k : Fin m} (hjk : j ≠ k) (x : Fin m → ℚ) :
    signFlip j (signFlip k x) = x ↔ x j = 0 ∧ x k = 0 := by sorry

/-- The composition of two sign flips is an involution. -/
theorem double_signFlip_involutive {m : ℕ} (j k : Fin m) (x : Fin m → ℚ) :
    signFlip j (signFlip k (signFlip j (signFlip k x))) = x := by sorry

/-- Diagonal quadrics are invariant under double flips. -/
theorem diagQuadric_double_signFlip {m : ℕ} (a x : Fin m → ℚ) (j k : Fin m) :
    diagQuadric a (signFlip j (signFlip k x)) = diagQuadric a x := by sorry

/-! ### 3. Explicit n = 4 (g = 5) example and elimination of one square -/

/-- Coefficient rows of the n = 4 example [(6,9,10,13),(1,5,3,14)],
coordinates (x₁, x₂, x₃, x₄, w): rows [1,1,1,1,−4], [6,9,10,13,−38], [1,5,3,14,−23]. -/
def n4Rows : Fin 3 → Fin 5 → ℚ :=
  ![![1, 1, 1, 1, -4], ![6, 9, 10, 13, -38], ![1, 5, 3, 14, -23]]

/-- The three quadrics of C₄. -/
def n4Q (k : Fin 3) (x : Fin 5 → ℚ) : ℚ := diagQuadric (n4Rows k) x

/-- Forget coordinate j (the quotient coordinates). -/
def dropCoord {m : ℕ} (j : Fin (m + 1)) (x : Fin (m + 1) → ℚ) : Fin m → ℚ :=
  fun i => x (j.succAbove i)

-- Quotient rows recorded in part4_quotients_rh.log.
def n4QuotX1 : Fin 2 → Fin 4 → ℚ := ![![3, 4, 7, -14], ![4, 2, 13, -19]]
def n4QuotX2 : Fin 2 → Fin 4 → ℚ := ![![-3, 1, 4, -2], ![-4, -2, 9, -3]]
def n4QuotX3 : Fin 2 → Fin 4 → ℚ := ![![-4, -1, 3, 2], ![-2, 2, 11, -11]]
def n4QuotX4 : Fin 2 → Fin 4 → ℚ := ![![-7, -4, -3, 14], ![-13, -9, -11, 33]]
def n4QuotW  : Fin 2 → Fin 4 → ℚ := ![![-7, -1, 1, 7], ![-19, -3, -11, 33]]

/-- Linear combination of the three n = 4 quadrics. -/
def n4Comb (l : Fin 3 → ℚ) (x : Fin 5 → ℚ) : ℚ := ∑ k, l k * n4Q k x

-- Elimination identities: each recorded quotient row is an explicit combination of the
-- three rows, and that combination has coefficient 0 on the eliminated square.
theorem n4_elim_x1_row0 (x : Fin 5 → ℚ) :
    n4Comb ![-6, 1, 0] x = diagQuadric (n4QuotX1 0) (dropCoord 0 x) := by sorry

theorem n4_elim_x1_row1 (x : Fin 5 → ℚ) :
    n4Comb ![-1, 0, 1] x = diagQuadric (n4QuotX1 1) (dropCoord 0 x) := by sorry

theorem n4_elim_x2_row0 (x : Fin 5 → ℚ) :
    n4Comb ![-9, 1, 0] x = diagQuadric (n4QuotX2 0) (dropCoord 1 x) := by sorry

theorem n4_elim_x2_row1 (x : Fin 5 → ℚ) :
    n4Comb ![-5, 0, 1] x = diagQuadric (n4QuotX2 1) (dropCoord 1 x) := by sorry

theorem n4_elim_x3_row0 (x : Fin 5 → ℚ) :
    n4Comb ![-10, 1, 0] x = diagQuadric (n4QuotX3 0) (dropCoord 2 x) := by sorry

theorem n4_elim_x3_row1 (x : Fin 5 → ℚ) :
    n4Comb ![-3, 0, 1] x = diagQuadric (n4QuotX3 1) (dropCoord 2 x) := by sorry

theorem n4_elim_x4_row0 (x : Fin 5 → ℚ) :
    n4Comb ![-13, 1, 0] x = diagQuadric (n4QuotX4 0) (dropCoord 3 x) := by sorry

theorem n4_elim_x4_row1 (x : Fin 5 → ℚ) :
    n4Comb ![-14, 0, 1] x = diagQuadric (n4QuotX4 1) (dropCoord 3 x) := by sorry

theorem n4_elim_w_row0 (x : Fin 5 → ℚ) :
    n4Comb ![-19, 2, 0] x = diagQuadric (n4QuotW 0) (dropCoord 4 x) := by sorry

theorem n4_elim_w_row1 (x : Fin 5 → ℚ) :
    n4Comb ![-23, 0, 4] x = diagQuadric (n4QuotW 1) (dropCoord 4 x) := by sorry

/-- A combination of vanishing quadrics vanishes. -/
theorem n4Comb_eq_zero (l : Fin 3 → ℚ) (x : Fin 5 → ℚ) (h : ∀ k, n4Q k x = 0) :
    n4Comb l x = 0 := by sorry

/-- Projection: every point of C₄ maps, after forgetting x₁, to the intersection of the two
quotient quadrics in ℙ³. -/
theorem n4_projection_x1 (x : Fin 5 → ℚ) (h : ∀ k, n4Q k x = 0) :
    ∀ r, diagQuadric (n4QuotX1 r) (dropCoord 0 x) = 0 := by sorry

theorem n4_projection_x2 (x : Fin 5 → ℚ) (h : ∀ k, n4Q k x = 0) :
    ∀ r, diagQuadric (n4QuotX2 r) (dropCoord 1 x) = 0 := by sorry

theorem n4_projection_x3 (x : Fin 5 → ℚ) (h : ∀ k, n4Q k x = 0) :
    ∀ r, diagQuadric (n4QuotX3 r) (dropCoord 2 x) = 0 := by sorry

theorem n4_projection_x4 (x : Fin 5 → ℚ) (h : ∀ k, n4Q k x = 0) :
    ∀ r, diagQuadric (n4QuotX4 r) (dropCoord 3 x) = 0 := by sorry

theorem n4_projection_w (x : Fin 5 → ℚ) (h : ∀ k, n4Q k x = 0) :
    ∀ r, diagQuadric (n4QuotW r) (dropCoord 4 x) = 0 := by sorry

/-- The image of the projection depends only on the squares, hence is invariant under all
sign flips of the source point: it factors through the sign quotient. -/
theorem n4_projection_signFlip_invariant (x : Fin 5 → ℚ) (j s : Fin 5) (r : Fin 2)
    (Q : Fin 2 → Fin 4 → ℚ) :
    diagQuadric (Q r) (dropCoord j (signFlip s x)) = diagQuadric (Q r) (dropCoord j x) := by sorry

-- Non-degeneracy of the five n = 4 quotients: all six 2×2 minors are nonzero.
def minor2 (A : Fin 2 → Fin 4 → ℚ) (a b : Fin 4) : ℚ := A 0 a * A 1 b - A 0 b * A 1 a

theorem n4_quotX1_minors_ne_zero : ∀ a b : Fin 4, a < b → minor2 n4QuotX1 a b ≠ 0 := by sorry

theorem n4_quotX2_minors_ne_zero : ∀ a b : Fin 4, a < b → minor2 n4QuotX2 a b ≠ 0 := by sorry

theorem n4_quotX3_minors_ne_zero : ∀ a b : Fin 4, a < b → minor2 n4QuotX3 a b ≠ 0 := by sorry

theorem n4_quotX4_minors_ne_zero : ∀ a b : Fin 4, a < b → minor2 n4QuotX4 a b ≠ 0 := by sorry

theorem n4_quotW_minors_ne_zero : ∀ a b : Fin 4, a < b → minor2 n4QuotW a b ≠ 0 := by sorry

/-- All ten 3×3 minors of the n = 4 coefficient matrix are nonzero. -/
def det3 (A : Fin 3 → Fin 5 → ℚ) (a b c : Fin 5) : ℚ :=
  A 0 a * (A 1 b * A 2 c - A 1 c * A 2 b) - A 0 b * (A 1 a * A 2 c - A 1 c * A 2 a) +
    A 0 c * (A 1 a * A 2 b - A 1 b * A 2 a)

theorem n4_rows_minors_ne_zero :
    ∀ a b c : Fin 5, a < b → b < c → det3 n4Rows a b c ≠ 0 := by sorry

-- Quartic models s² = a t⁴ + c t² + e of the five quotient elliptic curves
-- (part4_quotient_curves.log) and the discriminant 16 a e (c² − 4 a e)².
def evenQuarticDisc (a c e : ℚ) : ℚ := 16 * a * e * (c ^ 2 - 4 * a * e) ^ 2

theorem n4_quartic_disc_x1 : evenQuarticDisc 1824 566 11 = 18506394762240000 := by sorry
theorem n4_quartic_disc_x2 : evenQuarticDisc 119 (-94) 11 = 271434240000 := by sorry
theorem n4_quartic_disc_x3 : evenQuarticDisc 119 1082 1824 = 317791689600000000 := by sorry
theorem n4_quartic_disc_x4 : evenQuarticDisc 102 1061 1862 = 407118961150440000 := by sorry
theorem n4_quartic_disc_w : evenQuarticDisc 42 631 2352 = 14462965440000 := by sorry

/-- All five quartic discriminants are nonzero. -/
theorem n4_quartic_disc_all_ne_zero :
    evenQuarticDisc 1824 566 11 ≠ 0 ∧ evenQuarticDisc 119 (-94) 11 ≠ 0 ∧
      evenQuarticDisc 119 1082 1824 ≠ 0 ∧ evenQuarticDisc 102 1061 1862 ≠ 0 ∧
      evenQuarticDisc 42 631 2352 ≠ 0 := by sorry

/-- Solving the x₁-quotient equations for z², w² (coordinates ordered as in the log) gives
49 z² = x² + 48 y² and 49 w² = 11 x² + 38 y²; their product yields the quartic
(38t² + 11)(48t² + 1) = 1824t⁴ + 566t² + 11 up to the constant 49². -/
theorem n4_quotX1_solved_squares (x y z w : ℚ)
    (h0 : diagQuadric (n4QuotX1 0) ![x, y, z, w] = 0)
    (h1 : diagQuadric (n4QuotX1 1) ![x, y, z, w] = 0) :
    49 * z ^ 2 = x ^ 2 + 48 * y ^ 2 ∧ 49 * w ^ 2 = 11 * x ^ 2 + 38 * y ^ 2 := by sorry

theorem n4_quotX1_quartic_product (t : ℚ) :
    (38 * t ^ 2 + 11) * (48 * t ^ 2 + 1) = 1824 * t ^ 4 + 566 * t ^ 2 + 11 := by sorry

/-! ### 4. Explicit n = 5 (g = 17) example and elimination of one square -/

/-- Coefficient rows of the n = 5 example [(14,8,13,3,6),(11,3,1,6,10),(1,7,11,10,4)],
coordinates (x₁,…,x₅,w). -/
def n5Rows : Fin 4 → Fin 6 → ℚ :=
  ![![1, 1, 1, 1, 1, -5], ![14, 8, 13, 3, 6, -44], ![11, 3, 1, 6, 10, -31], ![1, 7, 11, 10, 4, -33]]

def n5Q (k : Fin 4) (x : Fin 6 → ℚ) : ℚ := diagQuadric (n5Rows k) x

def n5Comb (l : Fin 4 → ℚ) (x : Fin 6 → ℚ) : ℚ := ∑ k, l k * n5Q k x

-- Quotient rows recorded in part4_quotients_rh.log (three diagonal quadrics in ℙ⁴).
def n5QuotX1 : Fin 3 → Fin 5 → ℚ := ![![-6, -1, -11, -8, 26], ![-8, -10, -5, -1, 24], ![6, 10, 9, 3, -28]]
def n5QuotX2 : Fin 3 → Fin 5 → ℚ := ![![6, 5, -5, -2, -4], ![8, -2, 3, 7, -16], ![-6, 4, 3, -3, 2]]
def n5QuotX3 : Fin 3 → Fin 5 → ℚ := ![![1, -5, -10, -7, 21], ![10, 2, 5, 9, -26], ![-10, -4, -1, -7, 22]]
def n5QuotX4 : Fin 3 → Fin 5 → ℚ := ![![11, 5, 10, 3, -29], ![5, -3, -5, 4, -1], ![-9, -3, 1, -6, 17]]
def n5QuotX5 : Fin 3 → Fin 5 → ℚ := ![![8, 2, 7, -3, -14], ![1, -7, -9, -4, 19], ![-3, 3, 7, 6, -13]]
def n5QuotW : Fin 3 → Fin 5 → ℚ := ![![26, -4, 21, -29, -14], ![24, -16, -26, -1, 19], ![-28, 2, 22, 17, -13]]

theorem n5_elim_x1_row0 (x : Fin 6 → ℚ) :
    n5Comb ![-14, 1, 0, 0] x = diagQuadric (n5QuotX1 0) (dropCoord 0 x) := by sorry

theorem n5_elim_x1_row1 (x : Fin 6 → ℚ) :
    n5Comb ![-11, 0, 1, 0] x = diagQuadric (n5QuotX1 1) (dropCoord 0 x) := by sorry

theorem n5_elim_x1_row2 (x : Fin 6 → ℚ) :
    n5Comb ![-1, 0, 0, 1] x = diagQuadric (n5QuotX1 2) (dropCoord 0 x) := by sorry

theorem n5_elim_x2_row0 (x : Fin 6 → ℚ) :
    n5Comb ![-8, 1, 0, 0] x = diagQuadric (n5QuotX2 0) (dropCoord 1 x) := by sorry

theorem n5_elim_x2_row1 (x : Fin 6 → ℚ) :
    n5Comb ![-3, 0, 1, 0] x = diagQuadric (n5QuotX2 1) (dropCoord 1 x) := by sorry

theorem n5_elim_x2_row2 (x : Fin 6 → ℚ) :
    n5Comb ![-7, 0, 0, 1] x = diagQuadric (n5QuotX2 2) (dropCoord 1 x) := by sorry

theorem n5_elim_x3_row0 (x : Fin 6 → ℚ) :
    n5Comb ![-13, 1, 0, 0] x = diagQuadric (n5QuotX3 0) (dropCoord 2 x) := by sorry

theorem n5_elim_x3_row1 (x : Fin 6 → ℚ) :
    n5Comb ![-1, 0, 1, 0] x = diagQuadric (n5QuotX3 1) (dropCoord 2 x) := by sorry

theorem n5_elim_x3_row2 (x : Fin 6 → ℚ) :
    n5Comb ![-11, 0, 0, 1] x = diagQuadric (n5QuotX3 2) (dropCoord 2 x) := by sorry

theorem n5_elim_x4_row0 (x : Fin 6 → ℚ) :
    n5Comb ![-3, 1, 0, 0] x = diagQuadric (n5QuotX4 0) (dropCoord 3 x) := by sorry

theorem n5_elim_x4_row1 (x : Fin 6 → ℚ) :
    n5Comb ![-6, 0, 1, 0] x = diagQuadric (n5QuotX4 1) (dropCoord 3 x) := by sorry

theorem n5_elim_x4_row2 (x : Fin 6 → ℚ) :
    n5Comb ![-10, 0, 0, 1] x = diagQuadric (n5QuotX4 2) (dropCoord 3 x) := by sorry

theorem n5_elim_x5_row0 (x : Fin 6 → ℚ) :
    n5Comb ![-6, 1, 0, 0] x = diagQuadric (n5QuotX5 0) (dropCoord 4 x) := by sorry

theorem n5_elim_x5_row1 (x : Fin 6 → ℚ) :
    n5Comb ![-10, 0, 1, 0] x = diagQuadric (n5QuotX5 1) (dropCoord 4 x) := by sorry

theorem n5_elim_x5_row2 (x : Fin 6 → ℚ) :
    n5Comb ![-4, 0, 0, 1] x = diagQuadric (n5QuotX5 2) (dropCoord 4 x) := by sorry

theorem n5_elim_w_row0 (x : Fin 6 → ℚ) :
    n5Comb ![-44, 5, 0, 0] x = diagQuadric (n5QuotW 0) (dropCoord 5 x) := by sorry

theorem n5_elim_w_row1 (x : Fin 6 → ℚ) :
    n5Comb ![-31, 0, 5, 0] x = diagQuadric (n5QuotW 1) (dropCoord 5 x) := by sorry

theorem n5_elim_w_row2 (x : Fin 6 → ℚ) :
    n5Comb ![-33, 0, 0, 5] x = diagQuadric (n5QuotW 2) (dropCoord 5 x) := by sorry

theorem n5Comb_eq_zero (l : Fin 4 → ℚ) (x : Fin 6 → ℚ) (h : ∀ k, n5Q k x = 0) :
    n5Comb l x = 0 := by sorry

/-- Projection: every point of C₅ maps, after forgetting coordinate 0, to the intersection of the
three quotient quadrics in ℙ⁴. -/
theorem n5_projection_x1 (x : Fin 6 → ℚ) (h : ∀ k, n5Q k x = 0) :
    ∀ r, diagQuadric (n5QuotX1 r) (dropCoord 0 x) = 0 := by sorry

/-- Projection: every point of C₅ maps, after forgetting coordinate 1, to the intersection of the
three quotient quadrics in ℙ⁴. -/
theorem n5_projection_x2 (x : Fin 6 → ℚ) (h : ∀ k, n5Q k x = 0) :
    ∀ r, diagQuadric (n5QuotX2 r) (dropCoord 1 x) = 0 := by sorry

/-- Projection: every point of C₅ maps, after forgetting coordinate 2, to the intersection of the
three quotient quadrics in ℙ⁴. -/
theorem n5_projection_x3 (x : Fin 6 → ℚ) (h : ∀ k, n5Q k x = 0) :
    ∀ r, diagQuadric (n5QuotX3 r) (dropCoord 2 x) = 0 := by sorry

/-- Projection: every point of C₅ maps, after forgetting coordinate 3, to the intersection of the
three quotient quadrics in ℙ⁴. -/
theorem n5_projection_x4 (x : Fin 6 → ℚ) (h : ∀ k, n5Q k x = 0) :
    ∀ r, diagQuadric (n5QuotX4 r) (dropCoord 3 x) = 0 := by sorry

/-- Projection: every point of C₅ maps, after forgetting coordinate 4, to the intersection of the
three quotient quadrics in ℙ⁴. -/
theorem n5_projection_x5 (x : Fin 6 → ℚ) (h : ∀ k, n5Q k x = 0) :
    ∀ r, diagQuadric (n5QuotX5 r) (dropCoord 4 x) = 0 := by sorry

/-- Projection: every point of C₅ maps, after forgetting coordinate 5, to the intersection of the
three quotient quadrics in ℙ⁴. -/
theorem n5_projection_w (x : Fin 6 → ℚ) (h : ∀ k, n5Q k x = 0) :
    ∀ r, diagQuadric (n5QuotW r) (dropCoord 5 x) = 0 := by sorry

theorem n5_projection_signFlip_invariant (x : Fin 6 → ℚ) (j s : Fin 6) (r : Fin 3)
    (Q : Fin 3 → Fin 5 → ℚ) :
    diagQuadric (Q r) (dropCoord j (signFlip s x)) = diagQuadric (Q r) (dropCoord j x) := by sorry

-- Non-degeneracy: all ten 3×3 minors of each of the six n = 5 quotient matrices are nonzero.

theorem n5_quotX1_minors_ne_zero :
    ∀ a b c : Fin 5, a < b → b < c → det3 (n5QuotX1) a b c ≠ 0 := by sorry

theorem n5_quotX2_minors_ne_zero :
    ∀ a b c : Fin 5, a < b → b < c → det3 (n5QuotX2) a b c ≠ 0 := by sorry

theorem n5_quotX3_minors_ne_zero :
    ∀ a b c : Fin 5, a < b → b < c → det3 (n5QuotX3) a b c ≠ 0 := by sorry

theorem n5_quotX4_minors_ne_zero :
    ∀ a b c : Fin 5, a < b → b < c → det3 (n5QuotX4) a b c ≠ 0 := by sorry

theorem n5_quotX5_minors_ne_zero :
    ∀ a b c : Fin 5, a < b → b < c → det3 (n5QuotX5) a b c ≠ 0 := by sorry

theorem n5_quotW_minors_ne_zero :
    ∀ a b c : Fin 5, a < b → b < c → det3 (n5QuotW) a b c ≠ 0 := by sorry

/-- 3×3 determinant of rows 1, 2, 3 of a 4×6 matrix on columns x, y, z. -/
def det3tail (A : Fin 4 → Fin 6 → ℚ) (x y z : Fin 6) : ℚ :=
  A 1 x * (A 2 y * A 3 z - A 2 z * A 3 y) - A 1 y * (A 2 x * A 3 z - A 2 z * A 3 x) +
    A 1 z * (A 2 x * A 3 y - A 2 y * A 3 x)

/-- 4×4 determinant by cofactor expansion along the first row. -/
def det4 (A : Fin 4 → Fin 6 → ℚ) (a b c d : Fin 6) : ℚ :=
  A 0 a * det3tail A b c d - A 0 b * det3tail A a c d +
    A 0 c * det3tail A a b d - A 0 d * det3tail A a b c

/-- All fifteen 4×4 minors of the n = 5 coefficient matrix are nonzero. -/
theorem n5_rows_minors_ne_zero :
    ∀ a b c d : Fin 6, a < b → b < c → c < d → det4 n5Rows a b c d ≠ 0 := by sorry

/-! ### 5. Riemann–Hurwitz and Jacobian-dimension identities -/

/-- n = 4: 2g − 2 = 2(2g′ − 2) + R with g = 5, g′ = 1 gives R = 8 branch points. -/
theorem riemann_hurwitz_n4 : 2 * 5 - 2 = 2 * (2 * 1 - 2) + 8 := by sorry

/-- n = 4: the branch count R = 8 solves the Riemann–Hurwitz equation uniquely. -/
theorem riemann_hurwitz_n4_branch_count (R : ℤ) :
    2 * 5 - 2 = 2 * (2 * 1 - 2) + R ↔ R = 8 := by sorry

/-- n = 4: Jacobian dimension decomposition into 5 elliptic curves, 5 · 1 = 5 = g(C₄). -/
theorem jacobian_dim_n4 : 5 * 1 = 5 ∧ ciGenusZ 4 = 5 := by sorry

/-- n = 5: 2g − 2 = 2(2g′ − 2) + R with g = 17, g′ = 5 gives R = 16 branch points. -/
theorem riemann_hurwitz_n5 : 2 * 17 - 2 = 2 * (2 * 5 - 2) + 16 := by sorry

theorem riemann_hurwitz_n5_branch_count (R : ℤ) :
    2 * 17 - 2 = 2 * (2 * 5 - 2) + R ↔ R = 16 := by sorry

/-- n = 5: a double flip has no fixed points, so 2g − 2 = 4(2g′ − 2) gives g′ = 9. -/
theorem riemann_hurwitz_n5_double_flip : 2 * 17 - 2 = 2 * (2 * 9 - 2) := by sorry

/-- n = 5: Jacobian dimension decomposition into 15 elliptic curves and 1 genus-2 curve. -/
theorem jacobian_dim_n5 : 15 * 1 + 2 = 17 ∧ ciGenusZ 5 = 17 := by sorry

/-- Consistency of the genus values used above with the complete-intersection formula. -/
theorem rh_genera_match_formula :
    ciGenusZ 3 = 1 ∧ ciGenusZ 4 = 5 ∧ ciGenusZ 5 = 17 := by sorry

end PnP
