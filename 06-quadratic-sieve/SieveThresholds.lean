import Std

/-!
Exact algebraic identities and threshold bounds for the unconditional
quadratic-sieve constants in Theorem 1 (Etappe C: Sätze A, V, D, W)
and the Blum factor-extraction gcd step.
Only Lean's standard library is used.
-/

namespace SieveThresholds

/-- Square of any integer is nonnegative. -/
theorem sq_nonneg (z : Int) : 0 ≤ z * z := by
  by_cases h : 0 ≤ z
  · exact Int.mul_nonneg h h
  · have h' : z ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'

/-- Relation-excess threshold β + 1/(4 β) ≥ 1 with exact deficit (2 β - 1)^2 / (4 β):
    cleared to integers with β = b / D (b, D > 0):
    4 b^2 + D^2 = 4 b D + (2 b - D)^2 ≥ 4 b D. -/
theorem relation_excess_identity (b D : Int) :
    4 * (b * b) + D * D = 4 * (b * D) + (2 * b - D) * (2 * b - D) := by
  have hexp : (2 * b - D) * (2 * b - D) = 4 * (b * b) - 4 * (b * D) + D * D := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub]
    have c1 : 2 * b * (2 * b) = 4 * (b * b) := by
      have h4 : (2 * 2 : Int) = 4 := by rfl
      calc
        2 * b * (2 * b) = (2 * 2) * (b * b) := by ac_rfl
        _ = 4 * (b * b) := by rw [h4]
    have c2 : 2 * b * D = 2 * (b * D) := by ac_rfl
    have c3 : D * (2 * b) = 2 * (b * D) := by ac_rfl
    rw [c1, c2, c3]
    omega
  omega

theorem relation_excess_min_one (b D : Int) :
    4 * (b * D) ≤ 4 * (b * b) + D * D := by
  have hid := relation_excess_identity b D
  have hsq := sq_nonneg (2 * b - D)
  omega

/-- Kernel-dimension fixed-point equation (Theorem 1b / Satz D):
    b_+ = (λ + √(λ^2 - 1)) / 2 satisfies b_+ + 1/(4 b_+) = λ,
    i.e. in cleared integers (β = b/D, λ = L/D):
    (2 b - L)^2 = L^2 - D^2  <=>  4 b^2 + D^2 = 4 b L. -/
theorem kernel_dim_fixed_point (b L D : Int) :
    (2 * b - L) * (2 * b - L) = L * L - D * D ↔ 4 * (b * b) + D * D = 4 * (b * L) := by
  have hexp : (2 * b - L) * (2 * b - L) = 4 * (b * b) - 4 * (b * L) + L * L := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub]
    have c1 : 2 * b * (2 * b) = 4 * (b * b) := by
      have h4 : (2 * 2 : Int) = 4 := by rfl
      calc
        2 * b * (2 * b) = (2 * 2) * (b * b) := by ac_rfl
        _ = 4 * (b * b) := by rw [h4]
    have c2 : 2 * b * L = 2 * (b * L) := by ac_rfl
    have c3 : L * (2 * b) = 2 * (b * L) := by ac_rfl
    rw [c1, c2, c3]
    omega
  rw [hexp]
  constructor <;> intro h <;> omega

/-- Exact matching of the three upper-bound curves at λ_* = 5 / (2 √6) and b_* = √(3/8)
    (Theorem 1b / Satz D):
    With cleared integers 8 b_*^2 = 3 D^2 and 24 L_*^2 = 25 D^2 (with 3 L_* = 5 b_* * 2?
    Specifically: λ_* = b_* + 1/(4 b_*) = (4 b_*^2 + 1)/(4 b_*) = (3/2 + 1)/(4 b_*) = 5/(8 b_*),
    so 8 b_* L_* = 5 D^2!).
    Then f_3(b_*) = 3 λ_* - 2 b_* - 3/(4 b_*) equals b_* identically! -/
theorem lambda_star_exact_meeting (b L D : Int)
    (hb : 8 * (b * b) = 3 * (D * D))
    (hL : 8 * (b * L) = 5 * (D * D)) :
    24 * (L * L) * (b * b) = 25 * (D * D) * (b * b) ∧
    4 * b * (3 * L - 2 * b) - 3 * (D * D) = 4 * (b * b) := by
  constructor
  · -- From (8 b L)^2 = (5 D^2)^2 => 64 b^2 L^2 = 25 D^4, and 8 b^2 = 3 D^2 => 24 L^2 b^2 = ...
    -- Wait: 64 b^2 L^2 = 25 D^4 and 3 D^2 = 8 b^2 => 3 * (64 b^2 L^2) = 75 D^4 = 25 * (3 D^2) * D^2 = 25 * (8 b^2) * D^2
    -- => 8 * (24 L^2 b^2) = 8 * (25 D^2 b^2) => 24 L^2 b^2 = 25 D^2 b^2!
    have hsq : (8 * (b * L)) * (8 * (b * L)) = (5 * (D * D)) * (5 * (D * D)) :=
      congrArg (fun z => z * z) hL
    have hL64 : (8 * (b * L)) * (8 * (b * L)) = 64 * ((L * L) * (b * b)) := by
      have h64 : (8 * 8 : Int) = 64 := by rfl
      calc
        (8 * (b * L)) * (8 * (b * L)) = (8 * 8) * ((L * L) * (b * b)) := by ac_rfl
        _ = 64 * ((L * L) * (b * b)) := by rw [h64]
    have hR25 : (5 * (D * D)) * (5 * (D * D)) = 25 * ((D * D) * (D * D)) := by
      have h25 : (5 * 5 : Int) = 25 := by rfl
      calc
        (5 * (D * D)) * (5 * (D * D)) = (5 * 5) * ((D * D) * (D * D)) := by ac_rfl
        _ = 25 * ((D * D) * (D * D)) := by rw [h25]
    rw [hL64, hR25] at hsq
    have h3 : 3 * (64 * ((L * L) * (b * b))) = 3 * (25 * ((D * D) * (D * D))) :=
      congrArg (fun z => 3 * z) hsq
    have hA : 3 * (64 * ((L * L) * (b * b))) = 8 * (24 * (L * L) * (b * b)) := by
      have c1 : (3 * 64 : Int) = 8 * 24 := by rfl
      calc
        3 * (64 * ((L * L) * (b * b))) = (3 * 64) * ((L * L) * (b * b)) := by ac_rfl
        _ = (8 * 24) * ((L * L) * (b * b)) := by rw [c1]
        _ = 8 * (24 * (L * L) * (b * b)) := by ac_rfl
    have hB : 3 * (25 * ((D * D) * (D * D))) = 8 * (25 * (D * D) * (b * b)) := by
      calc
        3 * (25 * ((D * D) * (D * D))) = 25 * (D * D) * (3 * (D * D)) := by ac_rfl
        _ = 25 * (D * D) * (8 * (b * b)) := by rw [← hb]
        _ = 8 * (25 * (D * D) * (b * b)) := by ac_rfl
    rw [hA, hB] at h3
    omega
  · -- 4 b (3 L - 2 b) - 3 D^2 = 12 b L - 8 b^2 - 3 D^2; multiply by 2:
    -- 24 b L - 16 b^2 - 6 D^2 = 3*(5 D^2) - 2*(3 D^2) - 6 D^2 = 3 D^2 = 8 b^2 = 2 * (4 b^2)!
    have hexp : 4 * b * (3 * L - 2 * b) = 12 * (b * L) - 8 * (b * b) := by
      rw [Int.mul_sub]
      have c1 : 4 * b * (3 * L) = 12 * (b * L) := by
        have h12 : (4 * 3 : Int) = 12 := by rfl
        calc
          4 * b * (3 * L) = (4 * 3) * (b * L) := by ac_rfl
          _ = 12 * (b * L) := by rw [h12]
      have c2 : 4 * b * (2 * b) = 8 * (b * b) := by
        have h8 : (4 * 2 : Int) = 8 := by rfl
        calc
          4 * b * (2 * b) = (4 * 2) * (b * b) := by ac_rfl
          _ = 8 * (b * b) := by rw [h8]
      rw [c1, c2]
    rw [hexp]
    omega

/-- Monotonicity of 3 λ - 2 b - 3/(4 b) for b ≥ √(3/8):
    For 0 < b1 ≤ b2 with 8 b1^2 ≥ 3 D^2 (so 8 b1 b2 ≥ 3 D^2),
    we have 2 b1 + 3 D^2/(4 b1) ≤ 2 b2 + 3 D^2/(4 b2), cleared to:
    (8 b1 b2 - 3 D^2)(b2 - b1) ≥ 0. -/
theorem f3_monotone_decreasing (b1 b2 D : Int)
    (hb1 : 0 < b1) (hle : b1 ≤ b2) (hcut : 3 * (D * D) ≤ 8 * (b1 * b1)) :
    0 ≤ (8 * (b1 * b2) - 3 * (D * D)) * (b2 - b1) := by
  have hb12 : b1 * b1 ≤ b1 * b2 := Int.mul_le_mul_of_nonneg_left hle (Int.le_of_lt hb1)
  have h1 : 0 ≤ 8 * (b1 * b2) - 3 * (D * D) := by omega
  have h2 : 0 ≤ b2 - b1 := by omega
  exact Int.mul_nonneg h1 h2

/-- Deterministic algorithm constant 3 / (2 √2) (Theorem 1c / Satz W):
    With β = 1/(2 √2) (8 β^2 = 1) and λ = 3 β = 3/(2 √2),
    we have λ - 1/(4 β) = β AND 8 λ^2 = 9. -/
theorem algorithm_constant_w1 (b D : Int) (hb : 8 * (b * b) = D * D) :
    let L := 3 * b
    8 * (L * L) = 9 * (D * D) ∧ 4 * b * (L - b) = D * D := by
  constructor
  · have hL : 8 * ((3 * b) * (3 * b)) = 9 * (8 * (b * b)) := by
      have h9 : (3 * 3 : Int) = 9 := by rfl
      calc
        8 * ((3 * b) * (3 * b)) = (3 * 3) * (8 * (b * b)) := by ac_rfl
        _ = 9 * (8 * (b * b)) := by rw [h9]
    rw [hL, hb]
  · have h4 : 4 * b * (3 * b - b) = 8 * (b * b) := by
      have hsub : 3 * b - b = 2 * b := by omega
      have h8 : (4 * 2 : Int) = 8 := by rfl
      rw [hsub]
      calc
        4 * b * (2 * b) = (4 * 2) * (b * b) := by ac_rfl
        _ = 8 * (b * b) := by rw [h8]
    rw [h4, hb]

/-- Proper divisor extraction from a splitting square congruence on N = p q:
    If p, q are coprime with p > 1, q > 1, p ∣ (A - W), and q ∤ (A - W),
    then 1 < gcd(A - W, p * q) < p * q. -/
theorem proper_divisor_from_split (p q d : Nat)
    (hp : 1 < p) (hq : 1 < q)
    (hdvd_p : p ∣ d) (hndvd_q : ¬ q ∣ d) :
    1 < Nat.gcd d (p * q) ∧ Nat.gcd d (p * q) < p * q := by
  have hp_dvd_g : p ∣ Nat.gcd d (p * q) := Nat.dvd_gcd hdvd_p (Nat.dvd_mul_right p q)
  have hg_pos : 0 < Nat.gcd d (p * q) := Nat.gcd_pos_of_pos_right d (Nat.mul_pos (by omega) (by omega))
  have hp_le_g : p ≤ Nat.gcd d (p * q) := Nat.le_of_dvd hg_pos hp_dvd_g
  have hg_le_pq : Nat.gcd d (p * q) ≤ p * q := Nat.gcd_le_right d (Nat.mul_pos (by omega) (by omega))
  refine ⟨by omega, ?_⟩
  by_cases heq : Nat.gcd d (p * q) = p * q
  · have hpq_dvd_d : p * q ∣ d := heq ▸ Nat.gcd_dvd_left d (p * q)
    have hq_dvd_d : q ∣ d := Nat.dvd_trans (Nat.dvd_mul_left q p) hpq_dvd_d
    exact False.elim (hndvd_q hq_dvd_d)
  · omega

#print axioms relation_excess_identity
#print axioms relation_excess_min_one
#print axioms kernel_dim_fixed_point
#print axioms lambda_star_exact_meeting
#print axioms f3_monotone_decreasing
#print axioms algorithm_constant_w1
#print axioms proper_divisor_from_split

end SieveThresholds
