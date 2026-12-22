/-
  PnP / Module L: strong Yao equality and two-sided saddle collapse (added 2026-12-21, UTC+8).
  Convention: M : A → X → ℚ, rows A = algorithm strategies (minimizer), columns X = instances
  (maximizer). maxMin M = max_x min_a M a x, minMax M = min_a max_x M a x (as in Module F).
  1. Certificate-based strong Yao equality: matching primal/dual certificates pin the mixed value.
  2. Orbit symmetry: invariant payoff + transitive actions ⇒ uniform distributions certify the
     strong equality with value = average over A (resp. X).
  3. Two-sided collapse ⇔ pure saddle, and the three-term collapse
     maxMin = Yao value = minMax = M a* x* via point-mass certificates.
  4. Full-rank saturation ⇒ two-sided collapse.
  5. Tseitin cut-rank upper bound r(S) ≤ min(rank H, cycle dim, |S|, |E \ S|), abstractly over GF(2).
  Finite game theory and linear algebra only. Nothing here proves P = NP.
-/

module

public import Mathlib

@[expose] public section

namespace PnP
namespace YaoStrong

open Finset

variable {A X : Type*} [Fintype A] [Fintype X]

/-! ### 0. Distributions and expected payoffs -/

/-- A probability distribution on a finite type, as a rational weight function. -/
def IsDist {γ : Type*} [Fintype γ] (p : γ → ℚ) : Prop := (∀ z, 0 ≤ p z) ∧ ∑ z, p z = 1

/-- Expected payoff E_{(a,x)} M a x. -/
def expect (p : A → ℚ) (q : X → ℚ) (M : A → X → ℚ) : ℚ := ∑ a, ∑ x, p a * q x * M a x

/-- Point mass at z. -/
def pointMass {γ : Type*} [DecidableEq γ] (z : γ) : γ → ℚ := fun w => if w = z then 1 else 0

theorem isDist_pointMass {γ : Type*} [Fintype γ] [DecidableEq γ] (z : γ) : IsDist (pointMass z) := by sorry

theorem expect_eq_left (p : A → ℚ) (q : X → ℚ) (M : A → X → ℚ) :
    expect p q M = ∑ x, q x * ∑ a, p a * M a x := by sorry

theorem expect_eq_right (p : A → ℚ) (q : X → ℚ) (M : A → X → ℚ) :
    expect p q M = ∑ a, p a * ∑ x, q x * M a x := by sorry

theorem expect_pointMass_left [DecidableEq A] (a0 : A) (q : X → ℚ) (M : A → X → ℚ) :
    expect (pointMass a0) q M = ∑ x, q x * M a0 x := by sorry

theorem expect_pointMass_right [DecidableEq X] (p : A → ℚ) (x0 : X) (M : A → X → ℚ) :
    expect p (pointMass x0) M = ∑ a, p a * M a x0 := by sorry

theorem expect_pointMass_both [DecidableEq A] [DecidableEq X] (a0 : A) (x0 : X) (M : A → X → ℚ) :
    expect (pointMass a0) (pointMass x0) M = M a0 x0 := by sorry

/-- Weighted average is at least the minimum. -/
theorem inf_le_weighted {γ : Type*} [Fintype γ] [Nonempty γ] (p g : γ → ℚ)
    (hp : ∀ z, 0 ≤ p z) (hp1 : ∑ z, p z = 1) :
    Finset.univ.inf' Finset.univ_nonempty g ≤ ∑ z, p z * g z := by sorry

/-- Weighted average is at most the maximum. -/
theorem weighted_le_sup {γ : Type*} [Fintype γ] [Nonempty γ] (p g : γ → ℚ)
    (hp : ∀ z, 0 ≤ p z) (hp1 : ∑ z, p z = 1) :
    ∑ z, p z * g z ≤ Finset.univ.sup' Finset.univ_nonempty g := by sorry

/-! ### 1. Certificate-based strong Yao equality -/

/-- Primal certificate: distribution R on algorithm strategies with E_R M(·, x) ≤ v for every instance x. -/
def PrimalCert (M : A → X → ℚ) (R : A → ℚ) (v : ℚ) : Prop :=
  IsDist R ∧ ∀ x, ∑ a, R a * M a x ≤ v

/-- Dual certificate: distribution D on instances with v ≤ E_D M(a, ·) for every strategy a. -/
def DualCert (M : A → X → ℚ) (D : X → ℚ) (v : ℚ) : Prop :=
  IsDist D ∧ ∀ a, v ≤ ∑ x, D x * M a x

/-- v is a (certified) Yao minimax value of M. -/
def IsYaoValue (M : A → X → ℚ) (v : ℚ) : Prop :=
  (∃ R, PrimalCert M R v) ∧ (∃ D, DualCert M D v)

/-- Weak duality between any primal-certified value and any dual-certified value. -/
theorem cert_weak_duality (M : A → X → ℚ) (R : A → ℚ) (D : X → ℚ) (v w : ℚ)
    (hR : PrimalCert M R v) (hD : DualCert M D w) : w ≤ v := by sorry

/-- The certified Yao value is unique. -/
theorem yao_value_unique (M : A → X → ℚ) (v w : ℚ) (hv : IsYaoValue M v) (hw : IsYaoValue M w) :
    v = w := by sorry

/-- `v ≤ E_D [E_R M]` whenever D is a dual certificate for v and R is any distribution. -/
theorem le_expect_of_dual (M : A → X → ℚ) (R : A → ℚ) (D : X → ℚ) (v : ℚ)
    (hR : IsDist R) (hD : DualCert M D v) : v ≤ expect R D M := by sorry

/-- `E_D [E_R M] ≤ v` whenever R is a primal certificate for v and D is any distribution. -/
theorem expect_le_of_primal (M : A → X → ℚ) (R : A → ℚ) (D : X → ℚ) (v : ℚ)
    (hR : PrimalCert M R v) (hD : IsDist D) : expect R D M ≤ v := by sorry

/-- Strong Yao equality from certificates, primal side: the certified R is optimal for the
    randomized algorithm, i.e. min_R max_x E_R M(·,x) = v, witnessed by R attaining v and no
    randomized strategy having worst-case expectation below v. -/
theorem yao_strong_equality_of_certificate [Nonempty X] (M : A → X → ℚ) (R : A → ℚ) (D : X → ℚ)
    (v : ℚ) (hR : PrimalCert M R v) (hD : DualCert M D v) :
    Finset.univ.sup' Finset.univ_nonempty (fun x => ∑ a, R a * M a x) = v ∧
    ∀ R', IsDist R' → v ≤ Finset.univ.sup' Finset.univ_nonempty (fun x => ∑ a, R' a * M a x) := by sorry

/-- Strong Yao equality from certificates, dual side: the certified D is the hardest distribution,
    i.e. max_D min_a E_D M(a,·) = v. -/
theorem yao_strong_equality_of_certificate_dual [Nonempty A] (M : A → X → ℚ) (R : A → ℚ)
    (D : X → ℚ) (v : ℚ) (hR : PrimalCert M R v) (hD : DualCert M D v) :
    Finset.univ.inf' Finset.univ_nonempty (fun a => ∑ x, D x * M a x) = v ∧
    ∀ D', IsDist D' → Finset.univ.inf' Finset.univ_nonempty (fun a => ∑ x, D' x * M a x) ≤ v := by sorry

/-- Every certified Yao value lies between maxMin and minMax. -/
theorem maxMin_le_yao_le_minMax [Nonempty A] [Nonempty X] (M : A → X → ℚ) (v : ℚ)
    (hv : IsYaoValue M v) :
    Finset.univ.sup' Finset.univ_nonempty (fun x => Finset.univ.inf' Finset.univ_nonempty (fun a => M a x)) ≤ v ∧
    v ≤ Finset.univ.inf' Finset.univ_nonempty (fun a => Finset.univ.sup' Finset.univ_nonempty (fun x => M a x)) := by sorry

/-! ### 2. Orbit symmetry -/

section Orbit

variable {G : Type*} [Group G] [MulAction G A] [MulAction G X]

/-- The uniform distribution on a finite nonempty type. -/
noncomputable def uniform (γ : Type*) [Fintype γ] : γ → ℚ := fun _ => (Fintype.card γ : ℚ)⁻¹

theorem isDist_uniform (γ : Type*) [Fintype γ] [Nonempty γ] : IsDist (uniform γ) := by sorry
/-- Under an invariant payoff with transitive actions, every instance sees the same total over strategies. -/
theorem sum_strategies_const [Fintype G] (M : A → X → ℚ)
    (hinv : ∀ (g : G) (a : A) (x : X), M (g • a) (g • x) = M a x)
    (htrX : ∀ x x' : X, ∃ g : G, g • x = x') (x x' : X) :
    ∑ a, M a x = ∑ a, M a x' := by sorry
/-- Under an invariant payoff with transitive actions, every strategy sees the same total over instances. -/
theorem sum_instances_const [Fintype G] (M : A → X → ℚ)
    (hinv : ∀ (g : G) (a : A) (x : X), M (g • a) (g • x) = M a x)
    (htrA : ∀ a a' : A, ∃ g : G, g • a = a') (a a' : A) :
    ∑ x, M a x = ∑ x, M a' x := by sorry

/-- Orbit-symmetry strong Yao equality: if a finite group acts on strategies and instances with
    invariant payoff and both actions transitive, the uniform distributions certify the strong
    Yao equality, with value equal to the average of M(·, x₀) over strategies (for any x₀),
    and equal to the average of M(a₀, ·) over instances (for any a₀). -/
theorem yao_strong_equality_of_orbit_invariant [Fintype G] [Nonempty A] [Nonempty X]
    (M : A → X → ℚ) (hinv : ∀ (g : G) (a : A) (x : X), M (g • a) (g • x) = M a x)
    (htrA : ∀ a a' : A, ∃ g : G, g • a = a') (htrX : ∀ x x' : X, ∃ g : G, g • x = x')
    (x0 : X) (a0 : A) :
    IsYaoValue M ((Fintype.card A : ℚ)⁻¹ * ∑ a, M a x0) ∧
    PrimalCert M (uniform A) ((Fintype.card A : ℚ)⁻¹ * ∑ a, M a x0) ∧
    DualCert M (uniform X) ((Fintype.card A : ℚ)⁻¹ * ∑ a, M a x0) ∧
    (Fintype.card A : ℚ)⁻¹ * ∑ a, M a x0 = (Fintype.card X : ℚ)⁻¹ * ∑ x, M a0 x := by sorry

end Orbit

/-! ### 3. Pure saddles and two-sided collapse -/

/-- Pure saddle point: M a* x ≤ M a* x* ≤ M a x* for all x and a. -/
def IsPureSaddle (M : A → X → ℚ) (a0 : A) (x0 : X) : Prop :=
  (∀ x, M a0 x ≤ M a0 x0) ∧ (∀ a, M a0 x0 ≤ M a x0)

/-- A pure saddle implies maxMin = minMax = M a* x*. -/
theorem maxMin_eq_minMax_of_pure_saddle [Nonempty A] [Nonempty X] (M : A → X → ℚ) (a0 : A) (x0 : X)
    (hs : IsPureSaddle M a0 x0) :
    Finset.univ.sup' Finset.univ_nonempty (fun x => Finset.univ.inf' Finset.univ_nonempty (fun a => M a x)) =
      Finset.univ.inf' Finset.univ_nonempty (fun a => Finset.univ.sup' Finset.univ_nonempty (fun x => M a x)) ∧
    Finset.univ.sup' Finset.univ_nonempty (fun x => Finset.univ.inf' Finset.univ_nonempty (fun a => M a x)) =
      M a0 x0 := by sorry

/-- maxMin = minMax implies a pure saddle exists. -/
theorem pure_saddle_of_maxMin_eq_minMax [Nonempty A] [Nonempty X] (M : A → X → ℚ)
    (h : Finset.univ.sup' Finset.univ_nonempty (fun x => Finset.univ.inf' Finset.univ_nonempty (fun a => M a x)) =
      Finset.univ.inf' Finset.univ_nonempty (fun a => Finset.univ.sup' Finset.univ_nonempty (fun x => M a x))) :
    ∃ a0 x0, IsPureSaddle M a0 x0 := by sorry

/-- Two-sided collapse iff a pure saddle exists. -/
theorem two_sided_collapse_iff_pure_saddle [Nonempty A] [Nonempty X] (M : A → X → ℚ) :
    (Finset.univ.sup' Finset.univ_nonempty (fun x => Finset.univ.inf' Finset.univ_nonempty (fun a => M a x)) =
      Finset.univ.inf' Finset.univ_nonempty (fun a => Finset.univ.sup' Finset.univ_nonempty (fun x => M a x))) ↔
    ∃ a0 x0, IsPureSaddle M a0 x0 := by sorry

/-- Three-term strict collapse (forward): a pure saddle gives point-mass certificates and
    maxMin = Yao value = minMax = M a* x*. -/
theorem three_term_collapse_of_pure_saddle [DecidableEq A] [DecidableEq X] [Nonempty A] [Nonempty X]
    (M : A → X → ℚ) (a0 : A) (x0 : X) (hs : IsPureSaddle M a0 x0) :
    PrimalCert M (pointMass a0) (M a0 x0) ∧ DualCert M (pointMass x0) (M a0 x0) ∧
    IsYaoValue M (M a0 x0) ∧
    Finset.univ.sup' Finset.univ_nonempty (fun x => Finset.univ.inf' Finset.univ_nonempty (fun a => M a x))
      = M a0 x0 ∧
    Finset.univ.inf' Finset.univ_nonempty (fun a => Finset.univ.sup' Finset.univ_nonempty (fun x => M a x))
      = M a0 x0 ∧
    ∀ v, IsYaoValue M v → v = M a0 x0 := by sorry

/-- Three-term strict collapse (converse): if maxMin = minMax, a pure saddle exists and every
    certified Yao value is pinned to the saddle value M a* x* = maxMin = minMax. -/
theorem three_term_collapse_converse [Nonempty A] [Nonempty X] (M : A → X → ℚ)
    (h : Finset.univ.sup' Finset.univ_nonempty (fun x => Finset.univ.inf' Finset.univ_nonempty (fun a => M a x)) =
      Finset.univ.inf' Finset.univ_nonempty (fun a => Finset.univ.sup' Finset.univ_nonempty (fun x => M a x))) :
    ∃ a0 x0, IsPureSaddle M a0 x0 ∧
      Finset.univ.sup' Finset.univ_nonempty (fun x => Finset.univ.inf' Finset.univ_nonempty (fun a => M a x))
        = M a0 x0 ∧
      ∀ v, IsYaoValue M v →
        v = Finset.univ.sup' Finset.univ_nonempty
          (fun x => Finset.univ.inf' Finset.univ_nonempty (fun a => M a x)) := by sorry

/-! ### 4. Full-rank saturation -/

/-- Full-rank saturation implies two-sided collapse. `hle`: no entry exceeds the ceiling `R`.
    `hsat`: every instance `x` has some strategy attaining `R` that is also a column minimizer,
    i.e. the optimal (adaptive) choice already reaches `R` on every instance. In an orbit game
    `M a x = peak (x⁻¹ a)` this says `r_max* = R_full`. Conclusion: every entry equals `R`,
    `maxMin = minMax = R`, a pure saddle exists, and every certified Yao value equals `R`. -/
theorem full_rank_saturation_collapse [Nonempty A] [Nonempty X] (M : A → X → ℚ) (R : ℚ)
    (hle : ∀ a x, M a x ≤ R)
    (hsat : ∀ x, ∃ a, M a x = R ∧ ∀ a', M a x ≤ M a' x) :
    (∀ a x, M a x = R) ∧
    Finset.univ.sup' Finset.univ_nonempty (fun x => Finset.univ.inf' Finset.univ_nonempty (fun a => M a x)) = R ∧
    Finset.univ.inf' Finset.univ_nonempty (fun a => Finset.univ.sup' Finset.univ_nonempty (fun x => M a x)) = R ∧
    (∃ a0 x0, IsPureSaddle M a0 x0) ∧
    ∀ v, IsYaoValue M v → v = R := by sorry

/-- Constant payoff form: if every ordering has peak `R`, the whole orbit matrix is constantly `R`
    and the collapse follows. -/
theorem full_rank_saturation_collapse_of_const [Nonempty A] [Nonempty X] (M : A → X → ℚ) (R : ℚ)
    (hconst : ∀ a x, M a x = R) :
    Finset.univ.sup' Finset.univ_nonempty (fun x => Finset.univ.inf' Finset.univ_nonempty (fun a => M a x)) = R ∧
    Finset.univ.inf' Finset.univ_nonempty (fun a => Finset.univ.sup' Finset.univ_nonempty (fun x => M a x)) = R ∧
    ∀ v, IsYaoValue M v → v = R := by sorry

/-! ### 5. Tseitin cut-rank upper bound (abstract GF(2) form) -/

section CutRank

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]

/-- `r(S) = rank H_S + rank H_{E∖S} − rank H`, where the rank of a set of columns is the finrank of
    its span. -/
noncomputable def cutRank (H : ι → (κ → ZMod 2)) (S : Finset ι) : ℤ :=
  (Module.finrank (ZMod 2) (Submodule.span (ZMod 2) (H '' (S : Set ι))) : ℤ) +
  (Module.finrank (ZMod 2) (Submodule.span (ZMod 2) (H '' ((Finset.univ \ S : Finset ι) : Set ι))) : ℤ) -
  (Module.finrank (ZMod 2) (Submodule.span (ZMod 2) (Set.range H)) : ℤ)

omit [Fintype ι] [DecidableEq ι] [Fintype κ] in
theorem span_image_le_range (H : ι → (κ → ZMod 2)) (S : Finset ι) :
    Submodule.span (ZMod 2) (H '' (S : Set ι)) ≤ Submodule.span (ZMod 2) (Set.range H) := by sorry

/-- `r(S) ≤ rank H`. -/
theorem cutRank_le_rank (H : ι → (κ → ZMod 2)) (S : Finset ι) :
    cutRank H S ≤ (Module.finrank (ZMod 2) (Submodule.span (ZMod 2) (Set.range H)) : ℤ) := by sorry

/-- `r(S) ≤ |S|`. -/
theorem cutRank_le_card (H : ι → (κ → ZMod 2)) (S : Finset ι) : cutRank H S ≤ (S.card : ℤ) := by sorry

/-- `r(S) ≤ |E ∖ S|`. -/
theorem cutRank_le_card_compl (H : ι → (κ → ZMod 2)) (S : Finset ι) :
    cutRank H S ≤ ((Finset.univ \ S).card : ℤ) := by sorry

/-- `r(S) = cycle dim − (deficiency of S + deficiency of E∖S) ≤ cycle dim`, where
    `cycle dim = |E| − rank H` and the deficiency of a column set `T` is `|T| − rank H_T ≥ 0`. -/
theorem cutRank_le_cycleDim (H : ι → (κ → ZMod 2)) (S : Finset ι) :
    cutRank H S ≤ (Fintype.card ι : ℤ) - (Module.finrank (ZMod 2) (Submodule.span (ZMod 2) (Set.range H)) : ℤ) := by sorry

/-- The Tseitin cut-rank upper bound: `r(S) ≤ min (rank H) (cycle dim) |S| |E ∖ S|`. -/
theorem cutRank_upper_bound (H : ι → (κ → ZMod 2)) (S : Finset ι) :
    cutRank H S ≤ min (min (Module.finrank (ZMod 2) (Submodule.span (ZMod 2) (Set.range H)) : ℤ)
      ((Fintype.card ι : ℤ) - (Module.finrank (ZMod 2) (Submodule.span (ZMod 2) (Set.range H)) : ℤ)))
      (min (S.card : ℤ) ((Finset.univ \ S).card : ℤ)) := by sorry

end CutRank

end YaoStrong
end PnP
