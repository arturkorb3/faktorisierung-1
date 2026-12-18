import Std

/-!
Exact algebraic proofs of the half-scale constant identities and
Frobenius rigidity bounds in Preprint VII (Theorems 1, 2, 3, 4):
  1. Exception-time curve c(A) = A + sqrt(A^2 + 4) and t = sqrt(A^2 + 4) - A.
  2. Frobenius rigidity C(eta) = (2 + eta) / sqrt(2 eta) >= 2 for all eta > 0.
  3. l-th trace threshold C_l(r) >= sqrt(2 (1 + 1/l)) > sqrt(2) for all l >= 1.
  4. Single-residue AP-height optimal constant sqrt(2 alpha) (2, 4/sqrt(5), sqrt(2)).
Only Lean's standard library is used.
-/

namespace FrobeniusBarrier

theorem sq_nonneg (z : Int) : 0 ≤ z * z := by
  by_cases h : 0 ≤ z
  · exact Int.mul_nonneg h h
  · have h' : z ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'

/-- Exception-time curve of LVIII (Theorem 1):
    With cleared integers t = T / D and c = C / D satisfying
    T^2 + 2 A D T = 4 D^2 (i.e. t = sqrt(A^2 + 4) - A) and C T = 4 D^2 (c = 4 / t),
    we obtain (i) C^2 = 2 A D C + 4 D^2 (c = A + sqrt(A^2 + 4)) and
    (ii) 4 D^2 - T^2 = 2 A D T (i.e. (2 - t^2 / 2) / t = A). -/
theorem exception_constant_identity (A C T D : Int)
    (hT_pos : 0 < T)
    (ht : T * T + 2 * A * D * T = 4 * D * D)
    (hc : C * T = 4 * D * D) :
    C * C = 2 * A * D * C + 4 * D * D ∧ 4 * D * D - T * T = 2 * A * D * T := by
  refine ⟨?_, by omega⟩
  -- Multiply desired C^2 = 2 A D C + 4 D^2 by T^2 > 0:
  -- LHS * T^2 = (C T)^2 = 16 D^4.
  -- RHS * T^2 = 2 A D (C T) T + 4 D^2 T^2 = 2 A D (4 D^2) T + 4 D^2 T^2 = 4 D^2 (2 A D T + T^2) = 16 D^4!
  have hT2 : 0 < T * T := Int.mul_pos hT_pos hT_pos
  have hmul : (C * C) * (T * T) = (2 * A * D * C + 4 * D * D) * (T * T) := by
    have hL : (C * C) * (T * T) = (4 * D * D) * (4 * D * D) := by
      calc
        (C * C) * (T * T) = (C * T) * (C * T) := by ac_rfl
        _ = (4 * D * D) * (4 * D * D) := by rw [hc]
    have hR : (2 * A * D * C + 4 * D * D) * (T * T) = (4 * D * D) * (T * T + 2 * A * D * T) := by
      rw [Int.add_mul, Int.mul_add]
      have h1 : 2 * A * D * C * (T * T) = (4 * D * D) * (2 * A * D * T) := by
        calc
          2 * A * D * C * (T * T) = (C * T) * (2 * A * D * T) := by ac_rfl
          _ = (4 * D * D) * (2 * A * D * T) := by rw [hc]
      have h2 : 4 * D * D * (T * T) = (4 * D * D) * (T * T) := rfl
      rw [h1, h2]
      omega
    rw [hL, hR, ht]
  have hdiff : (C * C - (2 * A * D * C + 4 * D * D)) * (T * T) = 0 := by
    rw [Int.sub_mul, hmul]; omega
  by_cases heq : C * C = 2 * A * D * C + 4 * D * D
  · exact heq
  · have hne : C * C - (2 * A * D * C + 4 * D * D) ≠ 0 := by omega
    by_cases hlt : C * C - (2 * A * D * C + 4 * D * D) < 0
    · have := Int.mul_neg_of_neg_of_pos hlt hT2; omega
    · have := Int.mul_pos (by omega : 0 < C * C - (2 * A * D * C + 4 * D * D)) hT2; omega

/-- Frobenius rigidity identity (Theorem 2 / Etappe CIII Satz L1(1)):
    (2 D + e)^2 = 8 e D + (2 D - e)^2 >= 8 e D, i.e.
    C(eta) = (2 + eta) / sqrt(2 eta) >= 2 for every eta = e / D > 0,
    with equality iff eta = 2 (e = 2 D). -/
theorem frobenius_rigidity_identity (e D : Int) :
    (2 * D + e) * (2 * D + e) = 8 * e * D + (2 * D - e) * (2 * D - e) := by
  have h1 : (2 * D + e) * (2 * D + e) = 4 * (D * D) + 4 * (e * D) + e * e := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add]
    have c1 : 2 * D * (2 * D) = 4 * (D * D) := by
      have h4 : (2 * 2 : Int) = 4 := by rfl
      calc
        2 * D * (2 * D) = (2 * 2) * (D * D) := by ac_rfl
        _ = 4 * (D * D) := by rw [h4]
    have c2 : 2 * D * e = 2 * (e * D) := by ac_rfl
    have c3 : e * (2 * D) = 2 * (e * D) := by ac_rfl
    rw [c1, c2, c3]; omega
  have h2 : (2 * D - e) * (2 * D - e) = 4 * (D * D) - 4 * (e * D) + e * e := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub]
    have c1 : 2 * D * (2 * D) = 4 * (D * D) := by
      have h4 : (2 * 2 : Int) = 4 := by rfl
      calc
        2 * D * (2 * D) = (2 * 2) * (D * D) := by ac_rfl
        _ = 4 * (D * D) := by rw [h4]
    have c2 : 2 * D * e = 2 * (e * D) := by ac_rfl
    have c3 : e * (2 * D) = 2 * (e * D) := by ac_rfl
    rw [c1, c2, c3]; omega
  have h8 : 8 * e * D = 8 * (e * D) := by ac_rfl
  rw [h1, h2, h8]
  omega

theorem frobenius_rigidity_bound (e D : Int) :
    8 * e * D ≤ (2 * D + e) * (2 * D + e) := by
  have hid := frobenius_rigidity_identity e D
  have hsq := sq_nonneg (2 * D - e)
  omega

/-- General l-th trace threshold AM-GM bound (Theorem 3 / Etappe CIII Satz L1(2)):
    Writing r = s / (ell * D) and a = (ell + 1) * D (so r > 1 + 1/ell iff s > a),
    C_l(r)^2 = r^2 / (2 (r - (1 + 1/ell))) >= 2 (1 + 1/ell)
    clears to: 4 a (s - a) <= s^2, with exact deficit (s - 2 a)^2! -/
theorem trace_threshold_identity (s a : Int) :
    s * s = 4 * a * (s - a) + (s - 2 * a) * (s - 2 * a) := by
  have h1 : (s - 2 * a) * (s - 2 * a) = s * s - 4 * (a * s) + 4 * (a * a) := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub]
    have c1 : 2 * a * (2 * a) = 4 * (a * a) := by
      have h4 : (2 * 2 : Int) = 4 := by rfl
      calc
        2 * a * (2 * a) = (2 * 2) * (a * a) := by ac_rfl
        _ = 4 * (a * a) := by rw [h4]
    have c2 : s * (2 * a) = 2 * (a * s) := by ac_rfl
    have c3 : 2 * a * s = 2 * (a * s) := by ac_rfl
    rw [c1, c2, c3]; omega
  have h2 : 4 * a * (s - a) = 4 * (a * s) - 4 * (a * a) := by
    rw [Int.mul_sub]
    have c1 : 4 * a * s = 4 * (a * s) := by ac_rfl
    have c2 : 4 * a * a = 4 * (a * a) := by ac_rfl
    rw [c1, c2]
  rw [h1, h2]
  omega

theorem trace_threshold_bound (s a : Int) :
    4 * a * (s - a) ≤ s * s := by
  have hid := trace_threshold_identity s a
  have hsq := sq_nonneg (s - 2 * a)
  omega

/-- Single-residue AP-height optimal constant (Theorem 4 / Querverbindung Q-2b):
    For any height exponent alpha = a / D > 0 and beta = b / D > 0,
    (beta + alpha / (2 beta))^2 >= 2 alpha clears to:
    8 * a * D * (b * b) <= (2 * (b * b) + a * D)^2, with deficit (2 b^2 - a D)^2. -/
theorem ap_height_optimal_bound (a b D : Int) :
    8 * (a * D) * (b * b) ≤ (2 * (b * b) + a * D) * (2 * (b * b) + a * D) := by
  have hid := frobenius_rigidity_identity (a * D) (b * b)
  have hsq := sq_nonneg (2 * (b * b) - a * D)
  omega

#print axioms exception_constant_identity
#print axioms frobenius_rigidity_identity
#print axioms frobenius_rigidity_bound
#print axioms trace_threshold_identity
#print axioms trace_threshold_bound
#print axioms ap_height_optimal_bound

end FrobeniusBarrier
