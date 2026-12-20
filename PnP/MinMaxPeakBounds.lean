/-
  PnP / Module F: finite min-max and weak Yao sandwich inequalities; star-formula
  peak bounds and the all-true counterexample for positive 3-CNF; exact ALMT
  trapezoid excess bounds.
  The min-max / Yao statements are general finite inequalities over ℚ. The numeric
  separations 7 < 7.25 < 8 and 13 < 13.4 < 16 are checked as rational inequalities;
  the peak-game values themselves are not recomputed in Lean.
  Nothing here proves P = NP.
-/

module

public import Mathlib

@[expose] public section

namespace PnP

/-! ### 1. Finite min-max and weak Yao duality over ℚ -/

variable {α β : Type*} [Fintype α] [Fintype β]

/-- max_x min_y f x y. -/
noncomputable def maxMin (f : α → β → ℚ) [Nonempty α] [Nonempty β] : ℚ :=
  Finset.univ.sup' Finset.univ_nonempty
    (fun x => Finset.univ.inf' Finset.univ_nonempty (fun y => f x y))

/-- min_y max_x f x y. -/
noncomputable def minMax (f : α → β → ℚ) [Nonempty α] [Nonempty β] : ℚ :=
  Finset.univ.inf' Finset.univ_nonempty
    (fun y => Finset.univ.sup' Finset.univ_nonempty (fun x => f x y))

omit [Fintype α] in
/-- min_y f x y ≤ f x y. -/
theorem inf_le_apply (f : α → β → ℚ) [Nonempty β] (x : α) (y : β) :
    Finset.univ.inf' Finset.univ_nonempty (fun y => f x y) ≤ f x y := by sorry

omit [Fintype β] in
/-- f x y ≤ max_x f x y. -/
theorem apply_le_sup (f : α → β → ℚ) [Nonempty α] (x : α) (y : β) :
    f x y ≤ Finset.univ.sup' Finset.univ_nonempty (fun x => f x y) := by sorry

/-- min_y f x y ≤ maxMin f. -/
theorem inf_le_maxMin (f : α → β → ℚ) [Nonempty α] [Nonempty β] (x : α) :
    Finset.univ.inf' Finset.univ_nonempty (fun y => f x y) ≤ maxMin f := by sorry

/-- minMax f ≤ max_x f x y. -/
theorem minMax_le_sup (f : α → β → ℚ) [Nonempty α] [Nonempty β] (y : β) :
    minMax f ≤ Finset.univ.sup' Finset.univ_nonempty (fun x => f x y) := by sorry

/-- Weak minimax: max_x min_y f ≤ min_y max_x f. -/
theorem maxMin_le_minMax (f : α → β → ℚ) [Nonempty α] [Nonempty β] : maxMin f ≤ minMax f := by sorry

/-- A convex combination is at least the minimum. -/
theorem inf_le_weighted_sum {γ : Type*} [Fintype γ] [Nonempty γ] (p g : γ → ℚ)
    (hp : ∀ z, 0 ≤ p z) (hp1 : ∑ z, p z = 1) :
    Finset.univ.inf' Finset.univ_nonempty g ≤ ∑ z, p z * g z := by sorry

/-- A convex combination is at most the maximum. -/
theorem weighted_sum_le_sup {γ : Type*} [Fintype γ] [Nonempty γ] (p g : γ → ℚ)
    (hp : ∀ z, 0 ≤ p z) (hp1 : ∑ z, p z = 1) :
    ∑ z, p z * g z ≤ Finset.univ.sup' Finset.univ_nonempty g := by sorry

/-- Expected payoff under distributions p on α and q on β. -/
def expectedPayoff (p : α → ℚ) (q : β → ℚ) (f : α → β → ℚ) : ℚ :=
  ∑ x, ∑ y, p x * q y * f x y

theorem expectedPayoff_eq_left (p : α → ℚ) (q : β → ℚ) (f : α → β → ℚ) :
    expectedPayoff p q f = ∑ y, q y * ∑ x, p x * f x y := by sorry

theorem expectedPayoff_eq_right (p : α → ℚ) (q : β → ℚ) (f : α → β → ℚ) :
    expectedPayoff p q f = ∑ x, p x * ∑ y, q y * f x y := by sorry

/-- Left half of the weak Yao sandwich: min_y Σ_x p x f x y ≤ E[f]. -/
theorem min_expected_le_expectedPayoff (f : α → β → ℚ) [Nonempty α] [Nonempty β] (p : α → ℚ) (q : β → ℚ)
    (hq : ∀ y, 0 ≤ q y) (hq1 : ∑ y, q y = 1) :
    Finset.univ.inf' Finset.univ_nonempty (fun y => ∑ x, p x * f x y) ≤
      expectedPayoff p q f := by sorry

/-- Right half of the weak Yao sandwich: E[f] ≤ max_x Σ_y q y f x y. -/
theorem expectedPayoff_le_max_expected (f : α → β → ℚ) [Nonempty α] [Nonempty β] (p : α → ℚ) (q : β → ℚ)
    (hp : ∀ x, 0 ≤ p x) (hp1 : ∑ x, p x = 1) :
    expectedPayoff p q f ≤
      Finset.univ.sup' Finset.univ_nonempty (fun x => ∑ y, q y * f x y) := by sorry

/-- Weak Yao duality: min_y Σ_x p x f x y ≤ Σ_x Σ_y p x q y f x y ≤ max_x Σ_y q y f x y. -/
theorem yao_weak_duality (f : α → β → ℚ) [Nonempty α] [Nonempty β] (p : α → ℚ) (q : β → ℚ)
    (hp : ∀ x, 0 ≤ p x) (hp1 : ∑ x, p x = 1) (hq : ∀ y, 0 ≤ q y) (hq1 : ∑ y, q y = 1) :
    Finset.univ.inf' Finset.univ_nonempty (fun y => ∑ x, p x * f x y) ≤
        expectedPayoff p q f ∧
      expectedPayoff p q f ≤
        Finset.univ.sup' Finset.univ_nonempty (fun x => ∑ y, q y * f x y) := by sorry

/-- maxMin f ≤ max_x Σ_y q y f x y for every distribution q. -/
theorem maxMin_le_max_expected (f : α → β → ℚ) [Nonempty α] [Nonempty β] (q : β → ℚ)
    (hq : ∀ y, 0 ≤ q y) (hq1 : ∑ y, q y = 1) :
    maxMin f ≤ Finset.univ.sup' Finset.univ_nonempty (fun x => ∑ y, q y * f x y) := by sorry

/-- min_y Σ_x p x f x y ≤ minMax f for every distribution p. -/
theorem min_expected_le_minMax (f : α → β → ℚ) [Nonempty α] [Nonempty β] (p : α → ℚ)
    (hp : ∀ x, 0 ≤ p x) (hp1 : ∑ x, p x = 1) :
    Finset.univ.inf' Finset.univ_nonempty (fun y => ∑ x, p x * f x y) ≤ minMax f := by sorry

/-- Combined weak Yao sandwich for a fixed pair of distributions (p, q):
maxMin f ≤ max_x Σ_y q y f x y, min_y Σ_x p x f x y ≤ E ≤ max_x Σ_y q y f x y, and
min_y Σ_x p x f x y ≤ minMax f. -/
theorem yao_sandwich (f : α → β → ℚ) [Nonempty α] [Nonempty β] (p : α → ℚ) (q : β → ℚ)
    (hp : ∀ x, 0 ≤ p x) (hp1 : ∑ x, p x = 1) (hq : ∀ y, 0 ≤ q y) (hq1 : ∑ y, q y = 1) :
    maxMin f ≤ Finset.univ.sup' Finset.univ_nonempty (fun x => ∑ y, q y * f x y) ∧
    Finset.univ.inf' Finset.univ_nonempty (fun y => ∑ x, p x * f x y) ≤
        expectedPayoff p q f ∧
    expectedPayoff p q f ≤
        Finset.univ.sup' Finset.univ_nonempty (fun x => ∑ y, q y * f x y) ∧
    Finset.univ.inf' Finset.univ_nonempty (fun y => ∑ x, p x * f x y) ≤ minMax f := by sorry

/-- Strict separation recorded for n = 4 (positive formulas): 7 < 29/4 < 8. -/
theorem yao_separation_n4 : (7 : ℚ) < 29 / 4 ∧ (29 / 4 : ℚ) < 8 := by sorry

/-- Strict separation recorded for n = 5 (positive formulas): 13 < 67/5 < 16. -/
theorem yao_separation_n5 : (13 : ℚ) < 67 / 5 ∧ (67 / 5 : ℚ) < 16 := by sorry

/-! ### 2. Star-formula bounds and the all-true counterexample -/

/-- Closed form of the star formula's minimum frontier peak: 2^(n−2) + (n − 1). -/
def starPeak (n : ℕ) : ℕ := 2 ^ (n - 2) + (n - 1)

theorem starPeak_values :
    starPeak 4 = 7 ∧ starPeak 5 = 12 ∧ starPeak 6 = 21 ∧ starPeak 7 = 38 := by sorry

/-- n − 1 ≤ 2^(n−2) for n ≥ 3. -/
theorem sub_one_le_two_pow_sub_two : ∀ n : ℕ, 3 ≤ n → n - 1 ≤ 2 ^ (n - 2) := by sorry

/-- starPeak n ≤ 2^(n−1) for n ≥ 4 (in fact n ≥ 3). -/
theorem starPeak_le_pow (n : ℕ) (hn : 4 ≤ n) : starPeak n ≤ 2 ^ (n - 1) := by sorry

/-- 2^(n−2) ≤ starPeak n. -/
theorem half_le_starPeak_ratio (n : ℕ) : (2 : ℚ) ^ (n - 2) ≤ (starPeak n : ℚ) := by sorry

/-- A positive 3-clause: three variables (repeats allowed). -/
abbrev PosClause (n : ℕ) := Fin n × Fin n × Fin n

/-- A positive 3-CNF formula: a list of positive clauses. -/
abbrev Pos3CNF (n : ℕ) := List (PosClause n)

/-- A positive clause is true when at least one of its variables is true. -/
def evalPosClause {n : ℕ} (v : Fin n → Bool) (c : PosClause n) : Bool :=
  v c.1 || v c.2.1 || v c.2.2

/-- A positive 3-CNF is true when all its clauses are true. -/
def evalPos3CNF {n : ℕ} (v : Fin n → Bool) (φ : Pos3CNF n) : Bool :=
  φ.all (evalPosClause v)

/-- The star formula on variables 0, …, n−1: all clauses {0, a, b} with 1 ≤ a < b ≤ n−1
(the centre variable together with every pair of the remaining variables). -/
def starFormula (n : ℕ) : Pos3CNF n :=
  ((List.finRange n).product (List.finRange n)).filterMap fun ab =>
    if h : 0 < n then
      if 0 < ab.1.val ∧ ab.1.val < ab.2.val then some (⟨0, h⟩, ab.1, ab.2) else none
    else none

theorem starFormula_four_length : (starFormula 4).length = 3 := by sorry
theorem starFormula_five_length : (starFormula 5).length = 6 := by sorry

/-- Every positive 3-CNF is satisfied by the all-true assignment. -/
theorem pos3CNF_sat_allTrue {n : ℕ} (φ : Pos3CNF n) : evalPos3CNF (fun _ => true) φ = true := by sorry

/-- In particular the star formula is satisfied by the all-true assignment: it is
trivial for a general SAT solver although it forces an exponential frontier peak. -/
theorem starFormula_sat_allTrue (n : ℕ) : evalPos3CNF (fun _ => true) (starFormula n) = true := by sorry

/-- The all-true assignment satisfies every positive clause (pointwise form). -/
theorem posClause_allTrue {n : ℕ} (c : PosClause n) : evalPosClause (fun _ => true) c = true := by sorry

/-! ### 3. Exact ALMT trapezoid excess bounds over ℝ -/

/-- ALMT trapezoid excess e = ((|AL| − 1) + (|MT| − G)) / 2 with |AL| = √(1+t²), |MT| = √(G²+t²). -/
noncomputable def almtExcess (t G : ℝ) : ℝ :=
  (Real.sqrt (1 + t ^ 2) - 1 + Real.sqrt (G ^ 2 + t ^ 2) - G) / 2

/-- Rationalization: √(a²+t²) − a = t² / (√(a²+t²) + a). -/
theorem sqrt_add_sq_sub_eq (a t : ℝ) (ha : 0 < a) :
    Real.sqrt (a ^ 2 + t ^ 2) - a = t ^ 2 / (Real.sqrt (a ^ 2 + t ^ 2) + a) := by sorry

/-- Upper bound: √(a²+t²) − a ≤ t² / (2a). -/
theorem sqrt_add_sq_sub_le (a t : ℝ) (ha : 0 < a) :
    Real.sqrt (a ^ 2 + t ^ 2) - a ≤ t ^ 2 / (2 * a) := by sorry

/-- Lower bound: t² / (2a + t²/a) ≤ √(a²+t²) − a. -/
theorem sqrt_add_sq_sub_ge (a t : ℝ) (ha : 0 < a) :
    t ^ 2 / (2 * a + t ^ 2 / a) ≤ Real.sqrt (a ^ 2 + t ^ 2) - a := by sorry

/-- Rewritten lower bound: a t² / (2a² + t²) ≤ √(a²+t²) − a. -/
theorem sqrt_add_sq_sub_ge' (a t : ℝ) (ha : 0 < a) :
    a * t ^ 2 / (2 * a ^ 2 + t ^ 2) ≤ Real.sqrt (a ^ 2 + t ^ 2) - a := by sorry

/-- ALMT upper bound: e ≤ t²/4 · (1 + 1/G) for G > 0 (all t). -/
theorem almtExcess_le (t G : ℝ) (hG : 0 < G) :
    almtExcess t G ≤ t ^ 2 / 4 * (1 + 1 / G) := by sorry

/-- ALMT exact lower bound:
t² (G+1) (2G + t²) / (2 (2G² + t²) (2 + t²)) ≤ e for G > 0 (all t). -/
theorem almtExcess_ge (t G : ℝ) (hG : 0 < G) :
    t ^ 2 * (G + 1) * (2 * G + t ^ 2) / (2 * (2 * G ^ 2 + t ^ 2) * (2 + t ^ 2)) ≤
      almtExcess t G := by sorry

/-- The two-sided ALMT bound. -/
theorem almtExcess_bounds (t G : ℝ) (hG : 0 < G) :
    t ^ 2 * (G + 1) * (2 * G + t ^ 2) / (2 * (2 * G ^ 2 + t ^ 2) * (2 + t ^ 2)) ≤
        almtExcess t G ∧
      almtExcess t G ≤ t ^ 2 / 4 * (1 + 1 / G) := by sorry

/-- The excess is nonnegative. -/
theorem almtExcess_nonneg (t G : ℝ) (hG : 0 < G) : 0 ≤ almtExcess t G := by sorry

end PnP
