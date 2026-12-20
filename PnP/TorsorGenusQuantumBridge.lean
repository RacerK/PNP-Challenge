/-
  PnP / Module J: torsor–genus–quantum bridge (added 2026-12-20 evening, UTC+8).
  Four pillars:
   1. genus g_n = 1 + (n-3) 2^(n-2) of the diagonal complete intersection, and the handshaking
      parity obstruction for 3-regular graphs;
   2. the Cremona `240c2` point P_gen = (-2, 6): exact multiples, non-integrality of x(4 P_gen),
      and the 2-descent square-class image of order 8;
   3. the Tseitin exact sequence 0 → Z_1 → C_1 → C_0 → F_2 → 0 on connected graphs
      (im ∂ = ker Σ, coker ∂ ≅ F_2) and an explicit K_4 odd-charge witness;
   4. 3-local Pauli operator identities: Z² = X² = I, XZ = -ZX, and the overlap-parity
      commutation rule for Z-strings and X-strings.
  Algebraic, combinatorial and finite identities only. Nothing here proves P = NP.
-/

module

public import Mathlib
public import PnP.HigherGenusProjections
public import PnP.ClauseActivityBridge
public import PnP.CriticalBreakingDegree

@[expose] public section

namespace PnP

/-! ## 1. Complete-intersection genus and handshaking parity -/

/-- The genus formula of the brief, `(n - 3) * 2^(n-2)`, agrees with the existing
`ciGenus n = 1 + 2^(n-2) * (n-3)` of `HigherGenusProjections.lean`. -/
theorem ciGenus_eq_mul_form (n : ℕ) : ciGenus n = 1 + (n - 3) * 2 ^ (n - 2) := by sorry

theorem ciGenus_eight : ciGenus 8 = 321 := by sorry

/-- Values for `n = 3, …, 8`: `1, 5, 17, 49, 129, 321`. -/
theorem ciGenus_values_three_to_eight :
    ciGenus 3 = 1 ∧ ciGenus 4 = 5 ∧ ciGenus 5 = 17 ∧ ciGenus 6 = 49 ∧
      ciGenus 7 = 129 ∧ ciGenus 8 = 321 := by sorry

/-- `g_n < g_{n+1}` for `n ≥ 3`. -/
theorem ciGenus_lt_succ (n : ℕ) (hn : 3 ≤ n) : ciGenus n < ciGenus (n + 1) := by sorry

/-- Strict monotonicity on `n ≥ 3`. -/
theorem ciGenus_strictMonoOn : StrictMonoOn ciGenus (Set.Ici 3) := by sorry

theorem ciGenus_lt_of_lt (a b : ℕ) (ha : 3 ≤ a) (hab : a < b) : ciGenus a < ciGenus b := by sorry

/-- Exponential lower bound: `2^(n-2) ≤ g_n` for `n ≥ 4`. -/
theorem ciGenus_ge_two_pow (n : ℕ) (hn : 4 ≤ n) : 2 ^ (n - 2) ≤ ciGenus n := by sorry

/-- Super-linear growth: `g_n ≥ n - 2` for `n ≥ 3`, and more strongly `n ≤ g_n` for `n ≥ 4`. -/
theorem ciGenus_ge_self (n : ℕ) (hn : 4 ≤ n) : n ≤ ciGenus n := by sorry

/-- **Handshaking divisibility.** If `2 E = N V` (sum of degrees), `N` is odd and `2` and `N`
are coprime in the sense `¬ N ∣ 2`, then `N ∣ E`. -/
theorem handshaking_dvd (N V E : ℕ) (h : 2 * E = N * V) (hN : Nat.Coprime N 2) : N ∣ E := by sorry

/-- For a cubic (`3`-regular) graph, `3 ∣ E`: the number of edges is divisible by `3`. -/
theorem cubic_three_dvd_edges (V E : ℕ) (h : 2 * E = 3 * V) : 3 ∣ E := by sorry

/-- There is no cubic graph with `7` edges (since `3 ∤ 7`). -/
theorem no_cubic_seven_edges : ¬ ∃ V : ℕ, 2 * 7 = 3 * V := by sorry

/-- There is no cubic graph whose number of edges is not divisible by `3`. -/
theorem no_cubic_of_not_three_dvd_edges (E : ℕ) (hE : ¬ 3 ∣ E) : ¬ ∃ V : ℕ, 2 * E = 3 * V := by sorry

/-- A simple cubic graph has `2 |E| = 3 |V|`; its edge count is divisible by `3`, so a graph
with `n` edges and `3 ∤ n` (e.g. `n = 7`) cannot be cubic. -/
theorem cubic_simpleGraph_three_dvd_card_edges {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (hG : G.IsRegularOfDegree 3) :
    3 ∣ G.edgeFinset.card := by sorry

/-! ## 2. Cremona `240c2`: non-torsion witness and 2-descent image -/

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point in
/-- `x(2 P_gen) = 5`, an integer. -/
theorem two_smul_P_gen_x : (2 : ℕ) • P_gen = pt 5 (-6) (by sorry) := by sorry

/-- The denominator of `1105/144` (in lowest terms) is `144`. -/
theorem den_1105_144 : ((1105 : ℚ) / 144).den = 144 := by sorry

/-- `1105/144` is not an integer. -/
theorem not_int_1105_144 : ¬ ∃ k : ℤ, (k : ℚ) = 1105 / 144 := by sorry

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point in
/-- **Non-integrality witness.** `4 • P_gen` is an affine point whose `x`-coordinate is not an
integer. By the Nagell–Lutz theorem (external, not formalized here) an integral model torsion
point has integral coordinates, so this certifies that `P_gen` is non-torsion. The appeal to
Nagell–Lutz is not part of the Lean statement. -/
theorem four_smul_P_gen_x_not_integer :
    (4 : ℕ) • P_gen = pt (1105 / 144) (29233 / 1728) (by sorry) ∧
      ((1105 : ℚ) / 144).den = 144 ∧ ¬ ∃ k : ℤ, (k : ℚ) = 1105 / 144 := by sorry

/-- The point `4 P_gen` is not the point at infinity and `P_gen` has no order dividing `4`
(re-export of the Module D facts, combined with non-integrality). -/
theorem P_gen_four_multiple_witness :
    (4 : ℕ) • P_gen ≠ 0 ∧ ((1105 : ℚ) / 144).den ≠ 1 := by sorry

/-! ### 2-descent square classes of `240c2 : y² = (x + 4)(x − 1)(x − 4)` -/

/-- The square-free part of a nonzero integer: sign times the product of primes with odd exponent. -/
def sqFreeInt (m : ℤ) : ℤ :=
  m.sign * ∏ p ∈ m.natAbs.primeFactors, (if Odd (m.natAbs.factorization p) then (p : ℤ) else 1)

/-- Square-free representative of a nonzero rational `q = num/den` (multiplicative modulo squares). -/
def sqFreeRep (q : ℚ) : ℤ := sqFreeInt q.num * sqFreeInt q.den

/-- The eight square-class pairs in the image of the 2-descent map `δ(x, y) = (x + 4, x − 1)`. -/
def descentImagePairs : Finset (ℤ × ℤ) :=
  {(1, 1), (1, -1), (2, -3), (2, 3), (5, -15), (5, 15), (10, -5), (10, 5)}

/-- The descent image recorded in `torsor-cohomology-bridge-1220` has exactly `8` elements,
i.e. `2³ = 8`. -/
theorem descentImagePairs_card : descentImagePairs.card = 8 ∧ (2 : ℕ) ^ 3 = 8 := by sorry


/-! #### Auxiliary factorization facts -/

theorem pf_prime {p : ℕ} (hp : p.Prime) : p.primeFactors = {p} ∧ p.factorization p = 1 := by sorry

theorem pf_mul_primes {p q : ℕ} (hp : p.Prime) (hq : q.Prime) :
    (p * q).primeFactors = {p, q} := by sorry

theorem fact_mul_primes (p q r : ℕ) (hp : p.Prime) (hq : q.Prime) :
    (p * q).factorization r = (if r = p then 1 else 0) + (if r = q then 1 else 0) := by sorry

theorem pf_prime_sq {p : ℕ} (hp : p.Prime) : (p ^ 2).primeFactors = {p} := by sorry

theorem fact_prime_sq {p : ℕ} (hp : p.Prime) : (p ^ 2).factorization p = 2 := by sorry

theorem sqFreeInt_of_prime {p : ℕ} (hp : p.Prime) : sqFreeInt p = p ∧ sqFreeInt (-(p : ℤ)) = -p := by sorry

theorem sqFreeInt_one : sqFreeInt 1 = 1 := by sorry

theorem sqFreeInt_neg_one : sqFreeInt (-1) = -1 := by sorry

theorem sqFreeInt_prime_sq {p : ℕ} (hp : p.Prime) : sqFreeInt ((p : ℤ) ^ 2) = 1 := by sorry

theorem sqFreeInt_mul_primes {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q) :
    sqFreeInt ((p * q : ℕ) : ℤ) = p * q ∧ sqFreeInt (-((p * q : ℕ) : ℤ)) = -(p * q) := by sorry

/-! #### Square-free representatives of the descent images -/

/-- For an integer `m`, the representative of `m/1` is `sqFreeInt m`. -/
theorem sqFreeRep_intCast (m : ℤ) : sqFreeRep (m : ℚ) = sqFreeInt m := by sorry

theorem sqFreeRep_one : sqFreeRep 1 = 1 := by sorry

theorem sqFreeInt_two : sqFreeInt 2 = 2 := by sorry
theorem sqFreeInt_three : sqFreeInt 3 = 3 := by sorry
theorem sqFreeInt_five : sqFreeInt 5 = 5 := by sorry
theorem sqFreeInt_neg_three : sqFreeInt (-3) = -3 := by sorry
theorem sqFreeInt_neg_five : sqFreeInt (-5) = -5 := by sorry
theorem sqFreeInt_ten : sqFreeInt 10 = 10 := by sorry
theorem sqFreeInt_neg_fifteen : sqFreeInt (-15) = -15 := by sorry

theorem sqFreeInt_eight : sqFreeInt 8 = 2 := by sorry

theorem sqFreeInt_nine : sqFreeInt 9 = 1 := by sorry

theorem sqFreeInt_four : sqFreeInt 4 = 1 := by sorry

/-- Square-free value of an integer, as a rational input. -/
theorem sqFreeRep_int (m : ℤ) : sqFreeRep (m : ℚ) = sqFreeInt m := by sorry

/-- **Descent images of the rational points of `240c2`.** For `y² = (x + 4)(x − 1)(x − 4)` the
2-descent map is `δ(x, y) = (x + 4, x − 1)` at points with `x ∉ {−4, 1}`, with the standard
values `δ(A) = ((−4 − 1)(−4 − 4), −4 − 1) = (40, −5) ~ (10, −5)` at `A = (−4, 0)` and
`δ(B) = (1 + 4, (1 + 4)(1 − 4)) = (5, −15)` at `B = (1, 0)`. The square-free representatives are
`δ(O) = (1, 1)`, `δ(A) = (10, −5)`, `δ(B) = (5, −15)`, `δ(C) = (8, 3) ~ (2, 3)`,
`δ(P_gen) = (2, −3)`, `δ(2P_gen) = (9, 4) ~ (1, 1)`, exactly as in
`torsor-cohomology-bridge-1220/REPORT.md` §3.1. -/
theorem descent_square_classes_240c2 :
    (sqFreeRep 1, sqFreeRep 1) = (1, 1) ∧
    (sqFreeRep (((-4 : ℚ) - 1) * ((-4 : ℚ) - 4)), sqFreeRep ((-4 : ℚ) - 1)) = (10, -5) ∧
    (sqFreeRep ((1 : ℚ) + 4), sqFreeRep (((1 : ℚ) + 4) * ((1 : ℚ) - 4))) = (5, -15) ∧
    (sqFreeRep ((4 : ℚ) + 4), sqFreeRep ((4 : ℚ) - 1)) = (2, 3) ∧
    (sqFreeRep ((-2 : ℚ) + 4), sqFreeRep ((-2 : ℚ) - 1)) = (2, -3) ∧
    (sqFreeRep ((5 : ℚ) + 4), sqFreeRep ((5 : ℚ) - 1)) = (1, 1) := by sorry

/-- All six descent images lie in the recorded 8-element set of square-class pairs. -/
theorem descent_images_mem_descentImagePairs :
    (sqFreeRep 1, sqFreeRep 1) ∈ descentImagePairs ∧
    (sqFreeRep (((-4 : ℚ) - 1) * ((-4 : ℚ) - 4)), sqFreeRep ((-4 : ℚ) - 1)) ∈ descentImagePairs ∧
    (sqFreeRep ((1 : ℚ) + 4), sqFreeRep (((1 : ℚ) + 4) * ((1 : ℚ) - 4))) ∈ descentImagePairs ∧
    (sqFreeRep ((4 : ℚ) + 4), sqFreeRep ((4 : ℚ) - 1)) ∈ descentImagePairs ∧
    (sqFreeRep ((-2 : ℚ) + 4), sqFreeRep ((-2 : ℚ) - 1)) ∈ descentImagePairs ∧
    (sqFreeRep ((5 : ℚ) + 4), sqFreeRep ((5 : ℚ) - 1)) ∈ descentImagePairs := by sorry


/-! ## 3. Tseitin exact sequence and the locally trivial torsor obstruction -/

section TseitinBridge

variable {V E : Type*} [DecidableEq V]

/-- The total-charge (augmentation) homomorphism `Σ : (V → F_2) → F_2`. -/
def totalCharge [Fintype V] (σ : V → ZMod 2) : ZMod 2 := ∑ v : V, σ v

/-- The parity boundary map `∂ x v = vertexParity … x v`, as an additive homomorphism. -/
def tseitinBoundary (edges : Finset E) (ends : E → V × V) : (E → ZMod 2) →+ (V → ZMod 2) where
  toFun := fun x v => vertexParity edges ends x v
  map_zero' := by sorry
  map_add' := by sorry

theorem tseitinBoundary_apply (edges : Finset E) (ends : E → V × V) (x : E → ZMod 2) (v : V) :
    tseitinBoundary edges ends x v = vertexParity edges ends x v := by sorry

/-- `Σ ∘ ∂ = 0`: every boundary has even total charge, so `im ∂ ⊆ ker Σ`. -/
theorem totalCharge_tseitinBoundary [Fintype V] (edges : Finset E) (ends : E → V × V)
    (hloop : ∀ e ∈ edges, (ends e).1 ≠ (ends e).2) (x : E → ZMod 2) :
    totalCharge (tseitinBoundary edges ends x) = 0 := by sorry

theorem range_tseitinBoundary_le_ker [Fintype V] (edges : Finset E) (ends : E → V × V)
    (hloop : ∀ e ∈ edges, (ends e).1 ≠ (ends e).2) :
    ∀ σ ∈ Set.range (tseitinBoundary edges ends), totalCharge σ = 0 := by sorry

/-- **Exactness at `C_0`.** On a connected graph, every even-charge pattern is a boundary:
`im ∂ = ker Σ`. (Solve on `V \ {v₀}` by `tseitin_local_surjective`; the last equation follows
from even total charge.) -/
theorem tseitin_even_charge_mem_range [Fintype V] [DecidableEq E] (G : SimpleGraph V) (hG : G.Connected)
    (edges : Finset E) (ends : E → V × V)
    (hloop : ∀ e ∈ edges, (ends e).1 ≠ (ends e).2)
    (hcover : ∀ a b, G.Adj a b → ∃ e ∈ edges, (ends e = (a, b) ∨ ends e = (b, a)))
    (σ : V → ZMod 2) (heven : totalCharge σ = 0) :
    ∃ x : E → ZMod 2, tseitinBoundary edges ends x = σ := by sorry

/-- An odd-charge pattern is never a boundary. -/
theorem tseitin_odd_charge_not_mem_range [Fintype V] (edges : Finset E) (ends : E → V × V)
    (hloop : ∀ e ∈ edges, (ends e).1 ≠ (ends e).2) (σ : V → ZMod 2)
    (hodd : totalCharge σ = 1) : ¬ ∃ x : E → ZMod 2, tseitinBoundary edges ends x = σ := by sorry

/-- **`coker ∂ ≅ F_2` on connected graphs**, in the form: `Σ` is surjective and its kernel is
exactly the range of `∂`, so the quotient of `V → F_2` by `im ∂` is detected by the total charge. -/
theorem tseitin_coker_boundary_detected_by_totalCharge [Fintype V] [DecidableEq E] (G : SimpleGraph V) (hG : G.Connected)
    (edges : Finset E) (ends : E → V × V)
    (hloop : ∀ e ∈ edges, (ends e).1 ≠ (ends e).2)
    (hcover : ∀ a b, G.Adj a b → ∃ e ∈ edges, (ends e = (a, b) ∨ ends e = (b, a)))
    (σ : V → ZMod 2) :
    (∃ x : E → ZMod 2, tseitinBoundary edges ends x = σ) ↔ totalCharge σ = 0 := by sorry

end TseitinBridge

/-! ### Explicit `K_4` witness -/

/-- Edges of `K_4` on vertices `Fin 4`: `01, 02, 03, 12, 13, 23`. -/
def k4Ends : Fin 6 → Fin 4 × Fin 4 :=
  ![(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]

/-- Odd charge on `K_4`: charge `1` at vertex `0`. -/
def k4OddCharge : Fin 4 → ZMod 2 := ![1, 0, 0, 0]

/-- Even charge on `K_4`: zero. -/
def k4EvenCharge : Fin 4 → ZMod 2 := ![0, 0, 0, 0]

theorem k4_no_loops : ∀ e ∈ (Finset.univ : Finset (Fin 6)), (k4Ends e).1 ≠ (k4Ends e).2 := by sorry

theorem k4OddCharge_total : totalCharge k4OddCharge = 1 := by sorry

theorem k4EvenCharge_total : totalCharge k4EvenCharge = 0 := by sorry

/-- **`K_4` odd-charge witness:** no edge assignment realizes the odd charge (the Čech cocycle of
the locally trivial odd-charge torsor is not a coboundary). -/
theorem k4_odd_charge_not_coboundary :
    ¬ ∃ x : Fin 6 → ZMod 2, tseitinBoundary Finset.univ k4Ends x = k4OddCharge := by sorry

/-- The zero assignment realizes the even charge on `K_4`. -/
theorem k4_even_charge_coboundary :
    ∃ x : Fin 6 → ZMod 2, tseitinBoundary Finset.univ k4Ends x = k4EvenCharge := by sorry

/-- Local triviality on `K_4`: dropping the constraint at any single vertex `v₀`, every charge
pattern on the remaining vertices (in particular the restriction of the odd charge) is realized. -/
theorem k4_local_surjective_explicit :
    ∀ v0 : Fin 4, ∀ σ : Fin 4 → ZMod 2, ∃ x : Fin 6 → ZMod 2,
      ∀ v : Fin 4, v ≠ v0 → vertexParity Finset.univ k4Ends x v = σ v := by sorry


/-! ## 4. 3-local Pauli / QMA operator identities -/

open Matrix

/-- Pauli `X = [[0,1],[1,0]]` over `ℤ`. -/
def pauliX : Matrix (Fin 2) (Fin 2) ℤ := !![0, 1; 1, 0]

/-- Pauli `Z = [[1,0],[0,-1]]` over `ℤ`. -/
def pauliZ : Matrix (Fin 2) (Fin 2) ℤ := !![1, 0; 0, -1]

theorem pauliZ_mul_self : pauliZ * pauliZ = 1 := by sorry

theorem pauliX_mul_self : pauliX * pauliX = 1 := by sorry

/-- Anticommutation `X Z = − Z X`. -/
theorem pauliX_mul_pauliZ : pauliX * pauliZ = -(pauliZ * pauliX) := by sorry

/-- `Z X = − X Z`. -/
theorem pauliZ_mul_pauliX : pauliZ * pauliX = -(pauliX * pauliZ) := by sorry

/-- Each diagonal quadric term `a (Z² − I)` vanishes, since `Z² = I`. -/
theorem diagQuadric_pauli_term_zero (a : ℤ) : a • (pauliZ * pauliZ - 1) = 0 := by sorry

/-- **The pure diagonal quadric Hamiltonian vanishes identically:**
`∑ i, aᵢ (Zᵢ² − I) = 0` for every choice of weights (here stated for the single-qubit factor,
which is the only nontrivial factor of each term `Zᵢ²`). -/
theorem diagQuadric_pauli_hamiltonian_zero {ι : Type*} (s : Finset ι) (a : ι → ℤ) :
    ∑ i ∈ s, a i • (pauliZ * pauliZ - 1) = 0 := by sorry

/-! ### Tensor products of single-qubit operators -/

/-- The `n`-fold tensor product `M₀ ⊗ ⋯ ⊗ M_{n−1}`, as a matrix indexed by basis states
`Fin n → Fin 2`. -/
def tensorFam {n : ℕ} (M : Fin n → Matrix (Fin 2) (Fin 2) ℤ) :
    Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℤ :=
  Matrix.of fun r c => ∏ i, M i (r i) (c i)

theorem tensorFam_mul {n : ℕ} (M N : Fin n → Matrix (Fin 2) (Fin 2) ℤ) :
    tensorFam M * tensorFam N = tensorFam (fun i => M i * N i) := by sorry

theorem tensorFam_one (n : ℕ) : tensorFam (fun _ : Fin n => (1 : Matrix (Fin 2) (Fin 2) ℤ)) = 1 := by sorry

theorem tensorFam_neg {n : ℕ} (M : Fin n → Matrix (Fin 2) (Fin 2) ℤ) (k : Fin n) :
    tensorFam (Function.update M k (-M k)) = -tensorFam M := by sorry

/-- The `Z`-string `Z_A = ⊗ᵢ (Z if i ∈ A else I)`. -/
def zString {n : ℕ} (A : Finset (Fin n)) : Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℤ :=
  tensorFam (fun i => if i ∈ A then pauliZ else 1)

/-- The `X`-string `X_B = ⊗ᵢ (X if i ∈ B else I)`. -/
def xString {n : ℕ} (B : Finset (Fin n)) : Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℤ :=
  tensorFam (fun i => if i ∈ B then pauliX else 1)

/-- Local sign: the factors at qubit `i` of `Z_A X_B` and `X_B Z_A` differ by `−1` exactly when
`i ∈ A ∩ B`. -/
theorem local_overlap_sign {n : ℕ} (A B : Finset (Fin n)) (i : Fin n) :
    (if i ∈ A then pauliZ else 1) * (if i ∈ B then pauliX else 1) =
      (if i ∈ A ∩ B then (-1 : ℤ) else 1) •
        ((if i ∈ B then pauliX else 1) * (if i ∈ A then pauliZ else 1)) := by sorry


/-- Scaling every local factor by `c i` scales the tensor product by `∏ c i`. -/
theorem tensorFam_smul {n : ℕ} (c : Fin n → ℤ) (M : Fin n → Matrix (Fin 2) (Fin 2) ℤ) :
    tensorFam (fun i => c i • M i) = (∏ i, c i) • tensorFam M := by sorry

theorem prod_overlap_sign {n : ℕ} (A B : Finset (Fin n)) :
    ∏ i, (if i ∈ A ∩ B then (-1 : ℤ) else 1) = (-1) ^ (A ∩ B).card := by sorry

/-- **Overlap-parity commutation rule.** `Z_A X_B = (−1)^{|A ∩ B|} X_B Z_A`. -/
theorem zString_mul_xString {n : ℕ} (A B : Finset (Fin n)) :
    zString A * xString B = ((-1 : ℤ) ^ (A ∩ B).card) • (xString B * zString A) := by sorry

/-- `Z_A` and `X_B` commute when `|A ∩ B|` is even. -/
theorem zString_xString_commute_of_even {n : ℕ} (A B : Finset (Fin n))
    (h : Even (A ∩ B).card) : zString A * xString B = xString B * zString A := by sorry

/-- `Z_A` and `X_B` anticommute when `|A ∩ B|` is odd. -/
theorem zString_xString_anticommute_of_odd {n : ℕ} (A B : Finset (Fin n))
    (h : Odd (A ∩ B).card) : zString A * xString B = -(xString B * zString A) := by sorry

/-- Commutation is equivalent to even overlap, stated as the sign being `+1`. -/
theorem overlap_sign_eq_one_iff {n : ℕ} (A B : Finset (Fin n)) :
    ((-1 : ℤ) ^ (A ∩ B).card = 1) ↔ Even (A ∩ B).card := by sorry

/-! ### `K_4` vertex stars and triangles -/

/-- Qubits of `K_4` are its edges `01, 02, 03, 12, 13, 23`, indexed by `Fin 6`. -/
def k4Star (v : Fin 4) : Finset (Fin 6) := Finset.univ.filter (fun e => (k4Ends e).1 = v ∨ (k4Ends e).2 = v)

/-- Triangle (face) edge sets of `K_4`: triangles `012, 013, 023, 123`. -/
def k4Triangle : Fin 4 → Finset (Fin 6) :=
  ![{0, 1, 3}, {0, 2, 4}, {1, 2, 5}, {3, 4, 5}]

/-- Every vertex star of `K_4` has 3 edges, and every triangle has 3 edges. -/
theorem k4_star_triangle_card : (∀ v, (k4Star v).card = 3) ∧ (∀ t, (k4Triangle t).card = 3) := by sorry

/-- **CSS tetrahedral code:** every vertex star and every triangle of `K_4` share `0` or `2`
edges, hence every `Z`-star commutes with every `X`-triangle. -/
theorem k4_star_triangle_overlap_even : ∀ v t : Fin 4, Even (k4Star v ∩ k4Triangle t).card := by sorry

theorem k4_css_commute : ∀ v t : Fin 4, zString (k4Star v) * xString (k4Triangle t) =
    xString (k4Triangle t) * zString (k4Star v) := by sorry

/-- **Non-commuting 3-local QMA-type Hamiltonian:** every vertex `Z`-star and the `X`-star of the
same vertex share all `3` edges (odd), hence anticommute. -/
theorem k4_star_star_overlap_odd : ∀ v : Fin 4, Odd (k4Star v ∩ k4Star v).card := by sorry

theorem k4_noncommuting_anticommute : ∀ v : Fin 4, zString (k4Star v) * xString (k4Star v) =
    -(xString (k4Star v) * zString (k4Star v)) := by sorry

/-- Distinct vertex stars of `K_4` share exactly one edge. -/
theorem k4_distinct_stars_overlap : ∀ v w : Fin 4, v ≠ w → (k4Star v ∩ k4Star w).card = 1 := by sorry


/-- Every `X`-string is nonzero (it is a permutation matrix). -/
theorem xString_ne_zero {n : ℕ} (B : Finset (Fin n)) : xString B ≠ 0 := by sorry

/-- Every `Z`-string is nonzero (it is diagonal with entries `±1`). -/
theorem zString_ne_zero {n : ℕ} (A : Finset (Fin n)) : zString A ≠ 0 := by sorry

theorem xString_mul_zString_ne_zero {n : ℕ} (A B : Finset (Fin n)) :
    xString B * zString A ≠ 0 := by sorry

/-- **Overlap-parity criterion, commuting case.** `Z_A` and `X_B` commute iff `|A ∩ B|` is even. -/
theorem zString_xString_commute_iff {n : ℕ} (A B : Finset (Fin n)) :
    zString A * xString B = xString B * zString A ↔ Even (A ∩ B).card := by sorry

/-- **Overlap-parity criterion, anticommuting case.** `Z_A X_B = − X_B Z_A` iff `|A ∩ B|` is odd. -/
theorem zString_xString_anticommute_iff {n : ℕ} (A B : Finset (Fin n)) :
    zString A * xString B = -(xString B * zString A) ↔ Odd (A ∩ B).card := by sorry

end PnP
