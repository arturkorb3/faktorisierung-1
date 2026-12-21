import Std

namespace ScoreBounds

/-- Pointwise upper bound on Preprint V's box-masked potential tilde(Psi) at C'_0 = 4:
    Clearing denominator 16, 16 * tilde(Psi) = 16*z - z^2 - 8 - 128*q <= 56 (= 16 * 7/2),
    since 56 - (16*z - z^2 - 8 - 128*q) = (z - 8)^2 + 128*q >= 0. -/
theorem psi_upper_bound_seven_halves (z q : Int) (hq : 0 ≤ q) :
    16 * z - z * z - 8 - 128 * q ≤ 56 := by
  have hsq : 0 ≤ (z - 8) * (z - 8) := by
    by_cases h : 0 ≤ z - 8
    · exact Int.mul_nonneg h h
    · have hn : 0 ≤ -(z - 8) := by omega
      have hm : 0 ≤ (-(z - 8)) * (-(z - 8)) := Int.mul_nonneg hn hn
      have heq : (-(z - 8)) * (-(z - 8)) = (z - 8) * (z - 8) := by
        rw [Int.neg_mul, Int.mul_neg, Int.neg_neg]
      omega
  have hexp : (z - 8) * (z - 8) = z * z - 16 * z + 64 := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub]
    have h1 : 8 * z = z * 8 := Int.mul_comm 8 z
    omega
  omega

/-- Finite reverse Markov inequality: for any list of integers bounded above by M >= 0,
    the total sum is at most M times the number of strictly positive entries. -/
def listSum : List Int → Int
  | [] => 0
  | x :: xs => x + listSum xs

def posCount : List Int → Nat
  | [] => 0
  | x :: xs => (if 0 < x then 1 else 0) + posCount xs

theorem reverse_markov_finite (M : Int) (hM : 0 ≤ M) :
    ∀ L : List Int, (∀ x ∈ L, x ≤ M) → listSum L ≤ M * (posCount L : Int)
  | [], _ => by simp [listSum, posCount]
  | x :: xs, h => by
    have hx : x ≤ M := h x (List.Mem.head xs)
    have hxs : ∀ y ∈ xs, y ≤ M := fun y hy => h y (List.Mem.tail x hy)
    have ih := reverse_markov_finite M hM xs hxs
    simp only [listSum, posCount]
    by_cases hpos : 0 < x
    · simp only [hpos, ↓reduceIte, Int.natCast_add, Int.natCast_one]
      rw [Int.mul_add, Int.mul_one]
      omega
    · simp only [hpos, ↓reduceIte, Int.natCast_add, Int.natCast_zero, Int.zero_add]
      omega

/-- Exact density certificate Pr[tilde(Psi) > 0] >= 1/280:
    If every value in L (scaled by 16) is <= 56 (= 16 * 7/2) and the average is >= 1/80
    (i.e. 80 * listSum L >= 16 * L.length), then 280 * posCount L >= L.length. -/
theorem reverse_markov_one_over_280 (L : List Int)
    (hub : ∀ x ∈ L, x ≤ 56)
    (hmean : 16 * (L.length : Int) ≤ 80 * listSum L) :
    (L.length : Int) ≤ 280 * (posCount L : Int) := by
  have hrm := reverse_markov_finite 56 (by omega) L hub
  have hmul : 80 * listSum L ≤ 80 * (56 * (posCount L : Int)) := by
    have hdiff : 0 ≤ 56 * (posCount L : Int) - listSum L := by omega
    have := Int.mul_nonneg (show (0 : Int) ≤ 80 by omega) hdiff
    rw [Int.mul_sub] at this
    omega
  omega

/-- Exact 5/3 ratio between the coupled Gram floor (5 * c_GNFS) and the decoupled floor (3 * c_GNFS)
    at the RTS-optimal seed multiplier s = 2: 3 * (4*2 + 2) = 5 * (2*2 + 2). -/
theorem coupled_vs_decoupled_five_thirds_ratio (beta : Nat) :
    3 * ((4 * 2 + 2) * beta) = 5 * ((2 * 2 + 2) * beta) := by
  omega

/-- Exact closed-form cube identities linking the decoupled RTS floors to c_GNFS = (64/9)^(1/3):
    (1) 1-field decoupled floor = 3 * c_GNFS (9 * 192 = 27 * 64),
    (2) 2-field decoupled floor^3 = 768 = 4 * 192. -/
theorem one_field_three_times_gnfs (kappa : Nat) :
    9 * (192 * kappa) = 27 * (64 * kappa) ∧ 768 * kappa = 4 * (192 * kappa) := by
  omega

/-- Exact closed-form cube identity for the coupled Gram RTS floor = 5 * c_GNFS:
    (5 * (64/9)^(1/3))^3 = 125 * 64 / 9 = 8000 / 9, and 2-field coupled floor^3 = 32000 / 9. -/
theorem coupled_five_times_gnfs (kappa : Nat) :
    8000 * kappa = 125 * (64 * kappa) ∧ 32000 * kappa = 4 * (8000 * kappa) := by
  omega

/-- Elementary squared-difference triangle bound (Proposition 3.1):
    For any real/integer entry discrepancy Delta = Delta_raw - D,
    (a - b)^2 <= 2 * a^2 + 2 * b^2, since 2*a^2 + 2*b^2 - (a - b)^2 = (a + b)^2 >= 0. -/
theorem weighted_triangle_norm_sq (a b : Int) :
    (a - b) * (a - b) ≤ 2 * (a * a) + 2 * (b * b) := by
  have hsq : 0 ≤ (a + b) * (a + b) := by
    by_cases h : 0 ≤ a + b
    · exact Int.mul_nonneg h h
    · have hn : 0 ≤ -(a + b) := by omega
      have hm : 0 ≤ (-(a + b)) * (-(a + b)) := Int.mul_nonneg hn hn
      have heq : (-(a + b)) * (-(a + b)) = (a + b) * (a + b) := by
        rw [Int.neg_mul, Int.mul_neg, Int.neg_neg]
      omega
  have hexp : 2 * (a * a) + 2 * (b * b) - (a - b) * (a - b) = (a + b) * (a + b) := by
    grind
  omega

/-- Brun pure-sieve candidate guarantee (Lemma 3.3):
    If 2 * R0 * count + 2 * R0 * err >= J_cand and J_cand = 2 * R0 * err + 1,
    then count >= 1 (at least one R0-rough k_i exists among the first J_cand candidates). -/
theorem brun_sieve_guarantees_candidate (R0 err count : Nat)
    (hlb : 2 * R0 * err + 1 ≤ 2 * R0 * count + 2 * R0 * err) :
    1 ≤ count := by
  by_cases hc : count = 0
  · subst hc; omega
  · omega

/-- Conditioned box-geometry cardinality bound (Lemma 3.2):
    For fixed bit-slice lengths l1 + l2 + l3 + l4 <= kb, the number of 4-tuples
    (U1, V1, U2, V2) with U1 <= 2^l1, V1 <= 2^l2, U2 <= 2^l3, V2 <= 2^l4 is at most 2^kb. -/
theorem box_geometry_pow_bound (l1 l2 l3 l4 kb : Nat) (hsum : l1 + l2 + l3 + l4 ≤ kb) :
    2 ^ l1 * 2 ^ l2 * 2 ^ l3 * 2 ^ l4 ≤ 2 ^ kb := by
  have hpow : 2 ^ l1 * 2 ^ l2 * 2 ^ l3 * 2 ^ l4 = 2 ^ (l1 + l2 + l3 + l4) := by
    rw [← Nat.pow_add, ← Nat.pow_add, ← Nat.pow_add]
  rw [hpow]
  exact Nat.pow_le_pow_right (by omega) hsum

end ScoreBounds
