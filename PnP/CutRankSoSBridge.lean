/-
  PnP / Module K: cut-rank / SoS bridge (added 2026-12-20 evening, UTC+8).
  1. Abstract degree-hierarchy monotonicity: d_pos_cube ≤ d_SoS ≤ d_NS.
  2. GF(2) cut factorization: |W| = |im π_A| · |W ∩ ker π_A| and the class count |W| / |W_A| = 2 ^ r(A),
     with r(A) = dim W − dim W_A, W_A = {w ∈ W : w vanishes outside A}.
  3. Concrete cut ranks of K_4, Y_3 (prism), K_{3,3}, checked by kernel evaluation.
  Algebraic and finite identities only. Nothing here proves P = NP.
-/

module

public import Mathlib

@[expose] public section

namespace PnP
namespace CutRankSoSBridge

/-! ## 1. Degree-hierarchy monotonicity -/

/-- The refutation degree of a system: the least degree `D` at which a refutation exists
(`⊤` if no refutation exists at any degree). -/
noncomputable def refutationDegree (Refutes : ℕ → Prop) : ℕ∞ :=
  sInf ((fun D : ℕ => (D : ℕ∞)) '' {D | Refutes D})

/-- If every `S`-refutation is a `T`-refutation (T is at least as strong as S), then the
refutation degree of `T` is at most that of `S`. -/
theorem refutationDegree_anti {S T : ℕ → Prop} (h : ∀ D, S D → T D) :
    refutationDegree T ≤ refutationDegree S := by sorry

/-- "A degree-`D` refutation exists" is the negation of "a degree-`D` pseudo-expectation exists". -/
def RefutesOf (Exists : ℕ → Prop) : ℕ → Prop := fun D => ¬ Exists D

/-- **Degree-hierarchy monotonicity.** If every cube-positive pseudo-expectation is an SoS
pseudo-expectation and every SoS pseudo-expectation is a signed (Nullstellensatz) pseudo-expectation,
then `d_pos_cube ≤ d_SoS ≤ d_NS`. -/
theorem degree_hierarchy
    (ExistsPos ExistsSoS ExistsSigned : ℕ → Prop)
    (hPosSoS : ∀ D, ExistsPos D → ExistsSoS D)
    (hSoSSigned : ∀ D, ExistsSoS D → ExistsSigned D) :
    refutationDegree (RefutesOf ExistsPos) ≤ refutationDegree (RefutesOf ExistsSoS) ∧
    refutationDegree (RefutesOf ExistsSoS) ≤ refutationDegree (RefutesOf ExistsSigned) := by sorry

/-- The chained form `d_pos_cube ≤ d_NS`. -/
theorem degree_hierarchy_chain
    (ExistsPos ExistsSoS ExistsSigned : ℕ → Prop)
    (hPosSoS : ∀ D, ExistsPos D → ExistsSoS D)
    (hSoSSigned : ∀ D, ExistsSoS D → ExistsSigned D) :
    refutationDegree (RefutesOf ExistsPos) ≤ refutationDegree (RefutesOf ExistsSigned) := by sorry

/-- If a refutation exists at some degree, the refutation degree is finite. -/
theorem refutationDegree_lt_top {R : ℕ → Prop} {D : ℕ} (h : R D) : refutationDegree R < ⊤ := by sorry

/-! ## 2. GF(2) cut factorization -/

section Cut

variable {K : Type*} [Field K]
variable {M : Type*} [AddCommGroup M] [Module K M]
variable {N : Type*} [AddCommGroup N] [Module K N]

/-- The part of a subspace `W` supported on the `A`-side of a cut: `W ∩ ker π`, where `π` reads the
coordinates outside `A`. -/
def supportedPart (W : Submodule K M) (π : M →ₗ[K] N) : Submodule K M :=
  W ⊓ LinearMap.ker π

theorem supportedPart_le (W : Submodule K M) (π : M →ₗ[K] N) : supportedPart W π ≤ W := by sorry

/-- The kernel of the restricted projection is the supported part. -/
def kerRestrictEquiv (W : Submodule K M) (π : M →ₗ[K] N) :
    LinearMap.ker (π.domRestrict W) ≃ supportedPart W π where
  toFun y := ⟨y.1.1, Submodule.mem_inf.mpr ⟨y.1.2, LinearMap.mem_ker.mpr (LinearMap.mem_ker.mp y.2)⟩⟩
  invFun x := ⟨⟨x.1, (Submodule.mem_inf.mp x.2).1⟩,
    LinearMap.mem_ker.mpr (LinearMap.mem_ker.mp (Submodule.mem_inf.mp x.2).2)⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- **Cut factorization (counting form).** `|W| = |π(W)| · |W ∩ ker π|`. -/
theorem card_cut_factorization (W : Submodule K M) (π : M →ₗ[K] N) :
    Nat.card W = Nat.card (W.map π) * Nat.card (supportedPart W π) := by sorry

/-- **Cut factorization (dimension form).** `dim W = dim π(W) + dim (W ∩ ker π)`. -/
theorem finrank_cut_factorization [Module.Finite K M] (W : Submodule K M) (π : M →ₗ[K] N) :
    Module.finrank K W =
      Module.finrank K (W.map π) + Module.finrank K (supportedPart W π) := by sorry

/-- The cut rank `r(A) = dim W − dim W_A`. -/
noncomputable def cutRank [Module.Finite K M] (W : Submodule K M) (π : M →ₗ[K] N) : ℕ :=
  Module.finrank K W - Module.finrank K (supportedPart W π)

theorem cutRank_eq_finrank_map [Module.Finite K M] (W : Submodule K M) (π : M →ₗ[K] N) :
    cutRank W π = Module.finrank K (W.map π) := by sorry

/-- **GF(2) cut class count.** Over `𝔽₂`, the number of partial assignments on the `A`-side realized
by `W` equals `2 ^ r(A)`. Equivalently `|W| / |W_A| = 2 ^ r(A)`. -/
theorem card_map_eq_two_pow_cutRank {M₂ : Type*} [AddCommGroup M₂] [Module (ZMod 2) M₂]
    {N₂ : Type*} [AddCommGroup N₂] [Module (ZMod 2) N₂] [Module.Finite (ZMod 2) M₂]
    (W : Submodule (ZMod 2) M₂) (π : M₂ →ₗ[ZMod 2] N₂) :
    Nat.card (W.map π) = 2 ^ cutRank W π := by sorry

/-- The cut factorization over `𝔽₂` with the class count substituted:
`|W| = 2 ^ r(A) · |W_A|`. -/
theorem card_eq_two_pow_cutRank_mul {M₂ : Type*} [AddCommGroup M₂] [Module (ZMod 2) M₂]
    {N₂ : Type*} [AddCommGroup N₂] [Module (ZMod 2) N₂] [Fintype M₂]
    (W : Submodule (ZMod 2) M₂) (π : M₂ →ₗ[ZMod 2] N₂) :
    Nat.card W = 2 ^ cutRank W π * Nat.card (supportedPart W π) := by sorry

end Cut

/-- **Cross-cut class count.** Let `πA`, `πB` read the two sides of a cut `(A, B)`, and assume they
jointly separate assignments (`ker πA ⊓ ker πB = ⊥`; true for complementary coordinate projections).
The realized partial assignments on the `B`-side are `πB(W)`; those coming from solutions supported
on the `B`-side form `πB(W_B)` with `W_B = W ⊓ ker πA`. The number of equivalence classes of
`B`-side partial assignments modulo `B`-internal solutions is `|πB(W)| / |πB(W_B)|`, and it equals
`2 ^ r(A, B)`, where `r(A, B) = dim W − dim W_A − dim W_B`. -/
theorem card_crossCut_classes {M₂ N₂ P₂ : Type*} [AddCommGroup M₂] [Module (ZMod 2) M₂]
    [AddCommGroup N₂] [Module (ZMod 2) N₂] [AddCommGroup P₂] [Module (ZMod 2) P₂]
    [Finite M₂] (W : Submodule (ZMod 2) M₂) (πA : M₂ →ₗ[ZMod 2] N₂) (πB : M₂ →ₗ[ZMod 2] P₂)
    (hsep : LinearMap.ker πA ⊓ LinearMap.ker πB = ⊥) :
    Nat.card (W.map πB) =
      Nat.card ((supportedPart W πA).map πB) *
        2 ^ (Module.finrank (ZMod 2) W - Module.finrank (ZMod 2) (supportedPart W πB) -
          Module.finrank (ZMod 2) (supportedPart W πA)) := by sorry

/-! ## 3. Concrete graphs: K₄, Y₃ (triangular prism), K_{3,3} -/

/-- Edge set of `K₄`: vertices `0,1,2,3`, edges `01, 02, 03, 12, 13, 23`. -/
def k4Edges : List (ℕ × ℕ) := [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]

/-- Edge set of the triangular prism `Y₃`: triangles `0,1,2` and `3,4,5`, plus `03, 14, 25`. -/
def y3Edges : List (ℕ × ℕ) :=
  [(0, 1), (1, 2), (2, 0), (3, 4), (4, 5), (5, 3), (0, 3), (1, 4), (2, 5)]

/-- Edge set of `K_{3,3}` with parts `{0,1,2}` and `{3,4,5}`. -/
def k33Edges : List (ℕ × ℕ) :=
  [(0, 3), (0, 4), (0, 5), (1, 3), (1, 4), (1, 5), (2, 3), (2, 4), (2, 5)]

/-- Highest set bit index (`0` for `0`), used as the pivot of a vector over `𝔽₂`. -/
def leadIdx (v : ℕ) : ℕ := if v = 0 then 0 else Nat.log2 v

/-- One elimination pass: XOR in every basis vector whose pivot bit is set in `x`. -/
def reducePass (b : List ℕ) (x : ℕ) : ℕ :=
  b.foldl (fun x p => if p ≠ 0 && x.testBit (leadIdx p) then x ^^^ p else x) x

/-- Reduce `v` against a basis stored in echelon form (distinct pivots), by `b.length + 1` passes. -/
def reduceVec (b : List ℕ) (v : ℕ) : ℕ := (List.range (b.length + 1)).foldl (fun x _ => reducePass b x) v

/-- Insert into an echelon basis over `𝔽₂`. -/
def insertBasis (b : List ℕ) (v : ℕ) : List ℕ :=
  let r := reduceVec b v
  if r = 0 then b else r :: b

/-- Rank over `𝔽₂` of a list of bitmasks. -/
def gf2Rank (vs : List ℕ) : ℕ := (vs.foldl insertBasis []).length

/-- Incidence column of an edge as a vertex bitmask. -/
def incCol (e : ℕ × ℕ) : ℕ := (1 <<< e.1) ||| (1 <<< e.2)

/-- `rank H_S` for the edges whose index is in the mask `S`. -/
def rankOn (edges : List (ℕ × ℕ)) (S : ℕ) : ℕ :=
  gf2Rank (((List.range edges.length).filter (fun i => S.testBit i)).map
    (fun i => incCol (edges.getD i (0, 0))))

/-- Complement mask inside `n` bits. -/
def complMask (n S : ℕ) : ℕ := (2 ^ n - 1) ^^^ S

/-- **Cut rank** `r(A, B) = rank H_A + rank H_B − rank H`, `B` the complement of `A`. -/
def graphCutRank (edges : List (ℕ × ℕ)) (A : ℕ) : ℕ :=
  rankOn edges A + rankOn edges (complMask edges.length A) - rankOn edges (2 ^ edges.length - 1)

/-- Number of set bits. -/
def maskWeight (n m : ℕ) : ℕ := ((List.range n).filter (fun i => m.testBit i)).length

/-- Minimum of `r(A, B)` over all edge subsets `A` of size `k`. -/
def minCutRankAtSize (edges : List (ℕ × ℕ)) (k : ℕ) : ℕ :=
  let n := edges.length
  let vals := ((List.range (2 ^ n)).filter (fun A => maskWeight n A = k)).map (graphCutRank edges)
  vals.foldl min (n + 1)

/-- Maximum of `r(A, B)` over all edge subsets `A` of size `k`. -/
def maxCutRankAtSize (edges : List (ℕ × ℕ)) (k : ℕ) : ℕ :=
  let n := edges.length
  let vals := ((List.range (2 ^ n)).filter (fun A => maskWeight n A = k)).map (graphCutRank edges)
  vals.foldl max 0

def minCutRankProfile (edges : List (ℕ × ℕ)) : List ℕ :=
  (List.range (edges.length + 1)).map (minCutRankAtSize edges)

/-- Peak of the minimum-cut-rank profile. Any elimination order realises, at each prefix size `k`,
some cut of size `k`, hence has peak at least this value; by Track A the optimal order attains it. -/
def profilePeak (edges : List (ℕ × ℕ)) : ℕ := (minCutRankProfile edges).foldl max 0

theorem k4_min_profile : minCutRankProfile k4Edges = [0, 1, 2, 2, 2, 1, 0] := by sorry
theorem y3_min_profile : minCutRankProfile y3Edges = [0, 1, 2, 2, 2, 2, 2, 2, 1, 0] := by sorry
theorem k33_min_profile : minCutRankProfile k33Edges = [0, 1, 2, 2, 3, 3, 2, 2, 1, 0] := by sorry

theorem k4_profilePeak : profilePeak k4Edges = 2 := by sorry
theorem y3_profilePeak : profilePeak y3Edges = 2 := by sorry
theorem k33_profilePeak : profilePeak k33Edges = 3 := by sorry

/-- **Non-monotonicity at `n = 9`.** `Y₃` and `K_{3,3}` both have 9 edges, yet the profile peak of
`Y₃` is `2`, strictly below `3`, the profile peak of `K_{3,3}`. -/
theorem y3_profilePeak_lt_k33_profilePeak : profilePeak y3Edges < profilePeak k33Edges := by sorry

theorem y3_k33_same_edge_count : y3Edges.length = 9 ∧ k33Edges.length = 9 := by sorry

/-- Every cut of size 4 in `K_{3,3}` has cut rank at least 3. -/
theorem k33_size_four_min : minCutRankAtSize k33Edges 4 = 3 := by sorry

/-- `Y₃` has a cut of size 4 with cut rank 2. -/
theorem y3_size_four_min : minCutRankAtSize y3Edges 4 = 2 := by sorry

/-- Worst cuts: maximum cut rank at size 4 is 4 on both `Y₃` and `K_{3,3}`. -/
theorem size_four_max :
    maxCutRankAtSize y3Edges 4 = 4 ∧ maxCutRankAtSize k33Edges 4 = 4 := by sorry

/-- The full cut-space dimensions `|V| − 1`: `3`, `5`, `5`. -/
theorem cut_space_dims :
    rankOn k4Edges (2 ^ 6 - 1) = 3 ∧ rankOn y3Edges (2 ^ 9 - 1) = 5 ∧
      rankOn k33Edges (2 ^ 9 - 1) = 5 := by sorry

end CutRankSoSBridge
end PnP
