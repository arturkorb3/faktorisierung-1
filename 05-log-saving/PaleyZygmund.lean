import Std

/-!
Finite arithmetic and dyadic greedy bit-fixing for the quadratic
Paley-Zygmund potential in Preprint V (Theorem 3). Only Lean's standard
library is used.

For positive integer parameters C ≥ 1 and common denominator D > 0,
writing z = Z / D and q = Q / D, the scaled numerator of
  Ψ(z, q) = z - z^2 / (4 C) - 1/2 - 2 C q
is given by
  psiNum C D Z Q = 4 C D Z - Z^2 - 2 C D^2 - 8 C^2 D Q.

This module proves:
  1. Pointwise double implication: Ψ > 0 implies 1/2 < z < 4C and q < 1/2.
  2. Finite box-mean lower bound without variance concentration.
  3. Dyadic box embedding preserving strict positivity and box membership.
  4. Exact induction for deterministic dyadic greedy bit-fixing over {0,1}^K.
-/

namespace PaleyZygmund

/-- Cleared-denominator numerator of 4 C D^2 * Ψ(Z/D, Q/D). -/
def psiNum (C D Z Q : Int) : Int :=
  4 * C * D * Z - Z * Z - 2 * C * D * D - 8 * C * C * D * Q

/-- Square of any integer is nonnegative. -/
theorem sq_nonneg (z : Int) : 0 ≤ z * z := by
  by_cases h : 0 ≤ z
  · exact Int.mul_nonneg h h
  · have h' : z ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'

/-- Helper: strict positivity of a product with a positive left factor. -/
theorem pos_of_mul_pos_left {a b : Int} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  by_cases h : 0 < b
  · exact h
  · have hb : b ≤ 0 := by omega
    have hle : a * b ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt ha) hb
    omega

/-- Lower bound z > 1/2 (i.e. D < 2 Z) from Ψ > 0. -/
theorem psi_pos_implies_z_lower (C D Z Q : Int)
    (hC : 0 < C) (hD : 0 < D) (hQ : 0 ≤ Q)
    (hpsi : 0 < psiNum C D Z Q) : D < 2 * Z := by
  have hzz : 0 ≤ Z * Z := sq_nonneg Z
  have hq : 0 ≤ 8 * C * C * D * Q := by
    have h1 : 0 ≤ 8 * C := by omega
    have h2 : 0 ≤ 8 * C * C := Int.mul_nonneg h1 (Int.le_of_lt hC)
    have h3 : 0 ≤ 8 * C * C * D := Int.mul_nonneg h2 (Int.le_of_lt hD)
    exact Int.mul_nonneg h3 hQ
  have hpos : 0 < 2 * C * D * (2 * Z - D) := by
    have hid : 2 * C * D * (2 * Z - D) = 4 * C * D * Z - 2 * C * D * D := by
      have h1 : 2 * C * D * (2 * Z - D) = 2 * C * D * (2 * Z) - 2 * C * D * D :=
        Int.mul_sub (2 * C * D) (2 * Z) D
      have h2 : 2 * C * D * (2 * Z) = 4 * C * D * Z := by
        have h4 : (2 * 2 : Int) = 4 := by rfl
        calc
          2 * C * D * (2 * Z) = (2 * 2) * (C * D * Z) := by ac_rfl
          _ = 4 * (C * D * Z) := by rw [h4]
          _ = 4 * C * D * Z := by ac_rfl
      rw [h1, h2]
    unfold psiNum at hpsi
    omega
  have h2CD : 0 < 2 * C * D := Int.mul_pos (by omega) hD
  have hsub := pos_of_mul_pos_left h2CD hpos
  omega

/-- Upper bound z < 4 C (i.e. Z < 4 C D) from Ψ > 0. -/
theorem psi_pos_implies_z_upper (C D Z Q : Int)
    (hC : 0 < C) (hD : 0 < D) (hZ : 0 ≤ Z) (hQ : 0 ≤ Q)
    (hpsi : 0 < psiNum C D Z Q) : Z < 4 * C * D := by
  have hCD2 : 0 < 2 * C * D * D :=
    Int.mul_pos (Int.mul_pos (by omega) hD) hD
  have hq : 0 ≤ 8 * C * C * D * Q := by
    have h1 : 0 ≤ 8 * C := by omega
    have h2 : 0 ≤ 8 * C * C := Int.mul_nonneg h1 (Int.le_of_lt hC)
    have h3 : 0 ≤ 8 * C * C * D := Int.mul_nonneg h2 (Int.le_of_lt hD)
    exact Int.mul_nonneg h3 hQ
  have hpos : 0 < Z * (4 * C * D - Z) := by
    have hid : Z * (4 * C * D - Z) = 4 * C * D * Z - Z * Z := by
      rw [Int.mul_sub, Int.mul_comm Z (4 * C * D)]
    unfold psiNum at hpsi
    omega
  have hZpos : 0 < Z := by
    by_cases h : 0 < Z
    · exact h
    · have hz0 : Z = 0 := by omega
      rw [hz0, Int.zero_mul] at hpos
      omega
  have hsub := pos_of_mul_pos_left hZpos hpos
  omega

/-- Error bound q < 1/2 (i.e. 2 Q < D) from Ψ > 0 via completing the square. -/
theorem psi_pos_implies_q_bound (C D Z Q : Int)
    (hC : 0 < C) (hD : 0 < D)
    (hpsi : 0 < psiNum C D Z Q) : 2 * Q < D := by
  have hsq : 0 ≤ (2 * C * D - Z) * (2 * C * D - Z) := sq_nonneg _
  have hcomp : 4 * C * D * Z - Z * Z + (2 * C * D - Z) * (2 * C * D - Z) =
      4 * C * C * D * D := by
    have h1 : (2 * C * D - Z) * (2 * C * D - Z) =
        (2 * C * D) * (2 * C * D) - (2 * C * D) * Z - Z * (2 * C * D) + Z * Z := by
      rw [Int.sub_mul, Int.mul_sub, Int.mul_sub]
      omega
    have h2 : (2 * C * D) * (2 * C * D) = 4 * C * C * D * D := by
      have h4 : (2 * 2 : Int) = 4 := by rfl
      calc
        (2 * C * D) * (2 * C * D) = (2 * 2) * (C * C * D * D) := by ac_rfl
        _ = 4 * (C * C * D * D) := by rw [h4]
        _ = 4 * C * C * D * D := by ac_rfl
    have h3 : (2 * C * D) * Z + Z * (2 * C * D) = 4 * C * D * Z := by
      have hcomm : Z * (2 * C * D) = 2 * C * D * Z := by ac_rfl
      have h4 : (2 + 2 : Int) = 4 := by rfl
      rw [hcomm]
      calc
        2 * C * D * Z + 2 * C * D * Z = (2 + 2) * (C * D * Z) := by
          rw [Int.add_mul]; ac_rfl
        _ = 4 * (C * D * Z) := by rw [h4]
        _ = 4 * C * D * Z := by ac_rfl
    omega
  have hCD2 : 0 < 2 * C * D * D := Int.mul_pos (Int.mul_pos (by omega) hD) hD
  have hpos : 0 < 4 * C * C * D * (D - 2 * Q) := by
    have hid : 4 * C * C * D * (D - 2 * Q) = 4 * C * C * D * D - 8 * C * C * D * Q := by
      rw [Int.mul_sub]
      have hmul : 4 * C * C * D * (2 * Q) = 8 * C * C * D * Q := by
        have h8 : (4 * 2 : Int) = 8 := by rfl
        calc
          4 * C * C * D * (2 * Q) = (4 * 2) * (C * C * D * Q) := by ac_rfl
          _ = 8 * (C * C * D * Q) := by rw [h8]
          _ = 8 * C * C * D * Q := by ac_rfl
      rw [hmul]
    unfold psiNum at hpsi
    omega
  have h4C2D : 0 < 4 * C * C * D :=
    Int.mul_pos (Int.mul_pos (by omega) hC) hD
  have hsub := pos_of_mul_pos_left h4C2D hpos
  omega

/-- Combined pointwise double-implication certificate (Theorem 3a). -/
theorem psi_certificate (C D Z Q : Int)
    (hC : 0 < C) (hD : 0 < D) (hZ : 0 ≤ Z) (hQ : 0 ≤ Q)
    (hpsi : 0 < psiNum C D Z Q) :
    D < 2 * Z ∧ Z < 4 * C * D ∧ 2 * Q < D :=
  ⟨psi_pos_implies_z_lower C D Z Q hC hD hQ hpsi,
   psi_pos_implies_z_upper C D Z Q hC hD hZ hQ hpsi,
   psi_pos_implies_q_bound C D Z Q hC hD hpsi⟩

/-- Exact linear sum identity for psiNum over any finite box list. -/
theorem sum_psiNum (C D : Int) (xs : List (Int × Int)) :
    (xs.map (fun p => psiNum C D p.1 p.2)).sum =
      4 * C * D * (xs.map Prod.fst).sum
      - (xs.map (fun p => p.1 * p.1)).sum
      - 2 * C * D * D * (xs.length : Int)
      - 8 * C * C * D * (xs.map Prod.snd).sum := by
  induction xs with
  | nil =>
    simp
  | cons p xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rw [ih]
    unfold psiNum
    have hlen : ((xs.length + 1 : Nat) : Int) = (xs.length : Int) + 1 := by omega
    rw [hlen]
    simp only [Int.mul_add, Int.mul_one]
    omega

/-- Box expectation lower bound without variance concentration (Theorem 3b):
    from E[Z] ≥ 1 - ε1, E[Z^2] ≤ C + ε2, E[Q] ≤ ε3, we get E[Ψ] ≥ 1/4 - loss. -/
theorem box_mean_lower (C D E1 E2 E3 : Int) (xs : List (Int × Int))
    (hC : 0 < C) (hD : 0 < D)
    (h1 : (xs.length : Int) * D - E1 ≤ (xs.map Prod.fst).sum)
    (h2 : (xs.map (fun p => p.1 * p.1)).sum ≤ C * (xs.length : Int) * D * D + E2)
    (h3 : (xs.map Prod.snd).sum ≤ E3) :
    C * (xs.length : Int) * D * D - 4 * C * D * E1 - E2 - 8 * C * C * D * E3
      ≤ (xs.map (fun p => psiNum C D p.1 p.2)).sum := by
  rw [sum_psiNum]
  have h4CD : 0 ≤ 4 * C * D := Int.mul_nonneg (by omega) (Int.le_of_lt hD)
  have h8C2D : 0 ≤ 8 * C * C * D :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) (Int.le_of_lt hC)) (Int.le_of_lt hD)
  have hm1 := Int.mul_le_mul_of_nonneg_left h1 h4CD
  have hm3 := Int.mul_le_mul_of_nonneg_left h3 h8C2D
  have hsub : 4 * C * D * ((xs.length : Int) * D - E1) =
      4 * C * (xs.length : Int) * D * D - 4 * C * D * E1 := by
    rw [Int.mul_sub]
    have hL : 4 * C * D * ((xs.length : Int) * D) = 4 * C * (xs.length : Int) * D * D := by
      calc
        4 * C * D * ((xs.length : Int) * D) = 4 * C * (D * (xs.length : Int)) * D := by
          simp only [Int.mul_assoc]
        _ = 4 * C * ((xs.length : Int) * D) * D := by rw [Int.mul_comm D (xs.length : Int)]
        _ = 4 * C * (xs.length : Int) * D * D := by simp only [Int.mul_assoc]
    rw [hL]
  have hM2 : 2 * C * D * D * (xs.length : Int) = 2 * C * (xs.length : Int) * D * D := by
    calc
      2 * C * D * D * (xs.length : Int) = 2 * C * D * ((xs.length : Int) * D) := by
        rw [Int.mul_assoc, Int.mul_comm D (xs.length : Int)]
      _ = 2 * C * (D * (xs.length : Int)) * D := by simp only [Int.mul_assoc]
      _ = 2 * C * ((xs.length : Int) * D) * D := by rw [Int.mul_comm D (xs.length : Int)]
      _ = 2 * C * (xs.length : Int) * D * D := by simp only [Int.mul_assoc]
  have hM4 : 4 * C * (xs.length : Int) * D * D - C * (xs.length : Int) * D * D -
      2 * C * (xs.length : Int) * D * D = C * (xs.length : Int) * D * D := by
    have ha : 4 * C * (xs.length : Int) * D * D = 4 * (C * (xs.length : Int) * D * D) := by
      simp only [Int.mul_assoc]
    have hb : 2 * C * (xs.length : Int) * D * D = 2 * (C * (xs.length : Int) * D * D) := by
      simp only [Int.mul_assoc]
    omega
  rw [hsub] at hm1
  rw [hM2]
  omega

/-- Dyadic box masking: multiplying Ψ by 1_{s ∈ B} ensures every strictly
    positive leaf lies inside the box B and satisfies Ψ > 0. -/
def maskBox (inB : Bool) (val : Int) : Int :=
  if inB then val else 0

theorem maskBox_pos_iff (inB : Bool) (val : Int) :
    0 < maskBox inB val ↔ inB = true ∧ 0 < val := by
  cases inB <;> simp [maskBox]

/-- Complete binary tree of depth k modeling exact functions on {0,1}^k. -/
inductive BTree : Nat → Type
  | leaf : Int → BTree 0
  | node : BTree k → BTree k → BTree (k + 1)

/-- Exact sum over all 2^k leaves. -/
def BTree.sum : {k : Nat} → BTree k → Int
  | 0, .leaf v => v
  | _ + 1, .node l r => l.sum + r.sum

/-- Deterministic greedy bit-fixing path choosing the child with larger sum. -/
def BTree.greedyPath : {k : Nat} → BTree k → List Bool
  | 0, .leaf _ => []
  | _ + 1, .node l r =>
    if r.sum ≤ l.sum then false :: l.greedyPath else true :: r.greedyPath

/-- Evaluate a tree at a bit-vector path. -/
def BTree.evalPath : {k : Nat} → BTree k → List Bool → Int
  | 0, .leaf v, _ => v
  | _ + 1, .node l _, false :: bs => l.evalPath bs
  | _ + 1, .node _ r, true :: bs => r.evalPath bs
  | _ + 1, .node l _, [] => l.evalPath []

/-- Pointwise closeness of two depth-k trees within ±eps on every leaf. -/
def BTree.Approx : {k : Nat} → BTree k → BTree k → Int → Prop
  | 0, .leaf v, .leaf w, eps => -eps ≤ v - w ∧ v - w ≤ eps
  | _ + 1, .node l1 r1, .node l2 r2, eps =>
    BTree.Approx l1 l2 eps ∧ BTree.Approx r1 r2 eps

/-- Greedy bit-fixing never drops below the root average (exact dyadic case). -/
theorem BTree.greedy_ge_avg : {k : Nat} → (a : BTree k) →
    a.sum ≤ (2 ^ k : Int) * a.evalPath a.greedyPath
  | 0, .leaf v => by simp [BTree.sum, BTree.evalPath]
  | k + 1, .node l r => by
    simp only [BTree.sum, BTree.greedyPath]
    split
    · rename_i hle
      simp only [BTree.evalPath]
      have ih := BTree.greedy_ge_avg l
      have hp' : (2 ^ (k + 1) : Int) = 2 * (2 ^ k : Int) := by
        rw [Int.pow_succ, Int.mul_comm]
      rw [hp', Int.mul_assoc]
      omega
    · rename_i hgt
      simp only [BTree.evalPath]
      have ih := BTree.greedy_ge_avg r
      have hp' : (2 ^ (k + 1) : Int) = 2 * (2 ^ k : Int) := by
        rw [Int.pow_succ, Int.mul_comm]
      rw [hp', Int.mul_assoc]
      omega

/-- Sum difference between two pointwise ε-close trees is at most 2^k · ε. -/
theorem BTree.approx_sum_bound : {k : Nat} → (t a : BTree k) → (eps : Int) →
    BTree.Approx t a eps →
    -(2 ^ k : Int) * eps ≤ t.sum - a.sum ∧ t.sum - a.sum ≤ (2 ^ k : Int) * eps
  | 0, .leaf v, .leaf w, eps, h => by
    simpa [BTree.sum, BTree.Approx] using h
  | k + 1, .node l1 r1, .node l2 r2, eps, ⟨hl, hr⟩ => by
    have ihl := BTree.approx_sum_bound l1 l2 eps hl
    have ihr := BTree.approx_sum_bound r1 r2 eps hr
    have hp' : (2 ^ (k + 1) : Int) = 2 * (2 ^ k : Int) := by
      rw [Int.pow_succ, Int.mul_comm]
    simp only [BTree.sum]
    rw [hp']
    have hmul : 2 * (2 ^ k : Int) * eps = (2 ^ k : Int) * eps + (2 ^ k : Int) * eps := by
      rw [Int.mul_assoc]
      omega
    have hneg : -(2 * (2 ^ k : Int)) * eps = -((2 ^ k : Int) * eps) + -((2 ^ k : Int) * eps) := by
      have h1 : -(2 * (2 ^ k : Int)) * eps = -((2 * (2 ^ k : Int)) * eps) := Int.neg_mul _ _
      rw [h1, hmul]
      omega
    have hnegk : -(2 ^ k : Int) * eps = -((2 ^ k : Int) * eps) := Int.neg_mul _ _
    rw [hnegk] at ihl ihr
    rw [hneg, hmul]
    omega

/-- Pointwise closeness along any chosen path (in particular greedyPath a). -/
theorem BTree.approx_eval_greedy : {k : Nat} → (t a : BTree k) → (eps : Int) →
    BTree.Approx t a eps →
    -eps ≤ t.evalPath a.greedyPath - a.evalPath a.greedyPath ∧
      t.evalPath a.greedyPath - a.evalPath a.greedyPath ≤ eps
  | 0, .leaf v, .leaf w, eps, h => by
    simpa [BTree.greedyPath, BTree.evalPath, BTree.Approx] using h
  | k + 1, .node l1 r1, .node l2 r2, eps, ⟨hl, hr⟩ => by
    simp only [BTree.greedyPath]
    split
    · simpa [BTree.evalPath] using BTree.approx_eval_greedy l1 l2 eps hl
    · simpa [BTree.evalPath] using BTree.approx_eval_greedy r1 r2 eps hr

/-- Helper: 2^k > 0 in Int. -/
theorem two_pow_pos (k : Nat) : (0 : Int) < (2 : Int) ^ k := by
  induction k with
  | zero => decide
  | succ k ih => rw [Int.pow_succ]; omega

/-- Main dyadic greedy bit-fixing bound (Theorem 3c):
    choosing children via an ε-accurate additive approximation a reaches a leaf
    whose true value t(s_*) is at least E[t] - 2 ε. -/
theorem BTree.greedy_true_leaf_bound {k : Nat} (t a : BTree k) (eps : Int)
    (h : BTree.Approx t a eps) :
    t.sum - 2 * (2 ^ k : Int) * eps ≤ (2 ^ k : Int) * t.evalPath a.greedyPath := by
  have havg := BTree.greedy_ge_avg a
  have hsum := (BTree.approx_sum_bound t a eps h).2
  have heval := (BTree.approx_eval_greedy t a eps h).1
  have h2k : 0 ≤ (2 ^ k : Int) := Int.le_of_lt (two_pow_pos k)
  have hmul := Int.mul_le_mul_of_nonneg_left heval h2k
  rw [Int.mul_sub, Int.mul_neg] at hmul
  have h2eps : 2 * (2 ^ k : Int) * eps = (2 ^ k : Int) * eps + (2 ^ k : Int) * eps := by
    rw [Int.mul_assoc]; omega
  omega

/-- Strict leaf certification: whenever the global true sum exceeds 2 · 2^k · ε,
    greedy bit-fixing deterministically outputs a strictly positive leaf. -/
theorem BTree.greedy_certifies_positive {k : Nat} (t a : BTree k) (eps : Int)
    (h : BTree.Approx t a eps) (hmargin : 2 * (2 ^ k : Int) * eps < t.sum) :
    0 < t.evalPath a.greedyPath := by
  have hb := BTree.greedy_true_leaf_bound t a eps h
  have h2k : 0 < (2 ^ k : Int) := two_pow_pos k
  exact pos_of_mul_pos_left h2k (by omega)

#print axioms psi_pos_implies_z_lower
#print axioms psi_pos_implies_z_upper
#print axioms psi_pos_implies_q_bound
#print axioms psi_certificate
#print axioms sum_psiNum
#print axioms box_mean_lower
#print axioms maskBox_pos_iff
#print axioms BTree.greedy_ge_avg
#print axioms BTree.approx_sum_bound
#print axioms BTree.greedy_true_leaf_bound
#print axioms BTree.greedy_certifies_positive

end PaleyZygmund
