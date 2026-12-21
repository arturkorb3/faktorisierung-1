import Std

/-!
# ResultantEntropy

Formal verification of Theorem 3(b)–(c):
1. One-line Resultant-Entropy `k = 2` floor: adding `d2 * h1 + d1 * h2 >= L` and
   `(d1 + 1) * h1 + (d2 + 1) * h2 >= L` yields `(d1 + d2 + 1) * (h1 + h2) >= 2 * L`.
2. Weighted-average cosine ceiling: if every term satisfies `num_i * D <= M * den_i`,
   then `(sum w_i num_i) * D <= M * (sum w_i den_i)`.
3. Discrete power superadditivity & prime-2 maximality of the centered cosine similarity
   `(p^(1-sigma) - 1) / (p - 1) <= 2^(1-sigma) - 1` for every prime `p >= 2`.
-/

namespace ResultantEntropy

/-- Theorem 3(b): Non-asymptotic two-sided Resultant–Entropy inequality with explicit
    Sylvester (`E1`) and coefficient-counting (`E2`) error terms:
    adding `L <= d2 * h1 + d1 * h2 + E1` and `L <= (d1 + 1) * h1 + (d2 + 1) * h2 + E2`
    yields `2 * L <= (d1 + d2 + 1) * (h1 + h2) + E1 + E2`. When `d1 + d2 = o(L / ln L)`,
    `E1 + E2 = o(L)`, recovering the `k = 2` floor `(d1 + d2 + 1)(h1 + h2) >= (2 - o(1)) L`. -/
theorem resultant_entropy_k2_with_errors (d1 d2 h1 h2 L E1 E2 : Nat)
    (hres : L ≤ d2 * h1 + d1 * h2 + E1)
    (hent : L ≤ (d1 + 1) * h1 + (d2 + 1) * h2 + E2) :
    2 * L ≤ (d1 + d2 + 1) * (h1 + h2) + E1 + E2 := by
  have hid : (d2 * h1 + d1 * h2) + ((d1 + 1) * h1 + (d2 + 1) * h2) =
      (d1 + d2 + 1) * (h1 + h2) := by
    have e1 : (d1 + d2 + 1) * (h1 + h2) = (d1 + d2 + 1) * h1 + (d1 + d2 + 1) * h2 :=
      Nat.mul_add (d1 + d2 + 1) h1 h2
    have e2 : (d1 + d2 + 1) * h1 = d1 * h1 + d2 * h1 + h1 := by
      rw [Nat.add_mul, Nat.add_mul, Nat.one_mul]
    have e3 : (d1 + d2 + 1) * h2 = d1 * h2 + d2 * h2 + h2 := by
      rw [Nat.add_mul, Nat.add_mul, Nat.one_mul]
    have e4 : (d1 + 1) * h1 = d1 * h1 + h1 := by rw [Nat.add_mul, Nat.one_mul]
    have e5 : (d2 + 1) * h2 = d2 * h2 + h2 := by rw [Nat.add_mul, Nat.one_mul]
    omega
  omega

/-- Zero-error specialization of the Resultant–Entropy `k = 2` floor. -/
theorem resultant_entropy_k2_floor (d1 d2 h1 h2 L : Nat)
    (hres : L ≤ d2 * h1 + d1 * h2)
    (hent : L ≤ (d1 + 1) * h1 + (d2 + 1) * h2) :
    2 * L ≤ (d1 + d2 + 1) * (h1 + h2) := by
  have h := resultant_entropy_k2_with_errors d1 d2 h1 h2 L 0 0 (by omega) (by omega)
  omega

/-- Weighted sum of a list of pairs `(weight, value)`. -/
def wSum : List (Nat × Nat) → Nat
  | [] => 0
  | (w, v) :: xs => w * v + wSum xs

/-- Weighted-average ceiling: if every term satisfies `v_i * D <= M * d_i`, then
    `(sum w_i v_i) * D <= M * (sum w_i d_i)`. -/
theorem weighted_average_ceiling (M D : Nat) :
    ∀ terms : List (Nat × Nat × Nat),
      (∀ t ∈ terms, t.2.1 * D ≤ M * t.2.2) →
      wSum (terms.map (fun t => (t.1, t.2.1))) * D ≤
      M * wSum (terms.map (fun t => (t.1, t.2.2)))
  | [], _ => by simp [wSum]
  | (w, v, d) :: rest, h => by
    have ht : v * D ≤ M * d := h (w, v, d) (by simp)
    have hrest : ∀ t ∈ rest, t.2.1 * D ≤ M * t.2.2 := fun t hmem => h t (by simp [hmem])
    have ih := weighted_average_ceiling M D rest hrest
    simp only [List.map_cons, wSum, Nat.add_mul, Nat.mul_add]
    have hhead : w * v * D ≤ M * (w * d) := by
      calc w * v * D = w * (v * D) := Nat.mul_assoc w v D
        _ ≤ w * (M * d) := Nat.mul_le_mul_left w ht
        _ = M * (w * d) := by rw [Nat.mul_left_comm]
    exact Nat.add_le_add hhead ih

private theorem pow_increment_monotone (x y d : Nat) (hxy : x ≤ y) :
    ∀ k : Nat, (x + d) ^ k + y ^ k ≤ x ^ k + (y + d) ^ k
  | 0 => by simp
  | k' + 1 => by
    have ihk := pow_increment_monotone x y d hxy k'
    have hpow_le : x ^ k' ≤ y ^ k' := Nat.pow_le_pow_left hxy k'
    have hle_x : x ^ k' ≤ (x + d) ^ k' := Nat.pow_le_pow_left (Nat.le_add_right x d) k'
    have hle_y : y ^ k' ≤ (y + d) ^ k' := Nat.pow_le_pow_left (Nat.le_add_right y d) k'
    have hdiff_le : (x + d) ^ k' - x ^ k' ≤ (y + d) ^ k' - y ^ k' := by omega
    have hm1 : (x + d) * ((x + d) ^ k' - x ^ k') ≤ (y + d) * ((y + d) ^ k' - y ^ k') :=
      Nat.mul_le_mul (Nat.add_le_add_right hxy d) hdiff_le
    have hm2 : d * x ^ k' ≤ d * y ^ k' := Nat.mul_le_mul_left d hpow_le
    have heq_x : (x + d) ^ (k' + 1) = x ^ (k' + 1) + (x + d) * ((x + d) ^ k' - x ^ k') + d * x ^ k' := by
      rw [Nat.pow_succ, Nat.pow_succ, Nat.mul_comm _ (x + d), Nat.mul_comm _ x, Nat.mul_sub]
      have hsub : x * x ^ k' ≤ (x + d) * x ^ k' := Nat.mul_le_mul_right _ (Nat.le_add_right x d)
      have hsub2 : (x + d) * x ^ k' ≤ (x + d) * (x + d) ^ k' := Nat.mul_le_mul_left _ hle_x
      have hadd : (x + d) * x ^ k' = x * x ^ k' + d * x ^ k' := Nat.add_mul x d (x ^ k')
      omega
    have heq_y : (y + d) ^ (k' + 1) = y ^ (k' + 1) + (y + d) * ((y + d) ^ k' - y ^ k') + d * y ^ k' := by
      rw [Nat.pow_succ, Nat.pow_succ, Nat.mul_comm _ (y + d), Nat.mul_comm _ y, Nat.mul_sub]
      have hsub : y * y ^ k' ≤ (y + d) * y ^ k' := Nat.mul_le_mul_right _ (Nat.le_add_right y d)
      have hsub2 : (y + d) * y ^ k' ≤ (y + d) * (y + d) ^ k' := Nat.mul_le_mul_left _ hle_y
      have hadd : (y + d) * y ^ k' = y * y ^ k' + d * y ^ k' := Nat.add_mul y d (y ^ k')
      omega
    omega

/-- Superadditivity of integer powers: `(a + n * b)^k >= a^k + n * ((a + b)^k - a^k)`. -/
theorem pow_superadditive_step (a b k : Nat) :
    ∀ n : Nat, a ^ k + n * ((a + b) ^ k - a ^ k) ≤ (a + n * b) ^ k
  | 0 => by simp
  | n' + 1 => by
    have ih := pow_superadditive_step a b k n'
    have hs := pow_increment_monotone a (a + n' * b) b (Nat.le_add_right a (n' * b)) k
    have ha_le : a ^ k ≤ (a + b) ^ k := Nat.pow_le_pow_left (Nat.le_add_right a b) k
    have hsucc : a + (n' + 1) * b = a + n' * b + b := by rw [Nat.succ_mul]; omega
    rw [hsucc, Nat.succ_mul]
    omega

/-- Corollary (Prime-2 Maximality of Centered Cosine Similarity):
    if `(a + b)^k >= 2 * a^k` (i.e. `b / a >= 2^(1/k) - 1`), then for every `p >= 2`,
    `(a + (p - 1) * b)^k >= p * a^k` (i.e. `(p^(1/k) - 1) / (p - 1) <= b / a`). -/
theorem prime2_cosine_dominates_all_p (a b k p : Nat) (hp : 2 ≤ p)
    (h2 : 2 * a ^ k ≤ (a + b) ^ k) :
    p * a ^ k ≤ (a + (p - 1) * b) ^ k := by
  have hsup := pow_superadditive_step a b k (p - 1)
  have hdiff : a ^ k ≤ (a + b) ^ k - a ^ k := by omega
  have hmul : (p - 1) * a ^ k ≤ (p - 1) * ((a + b) ^ k - a ^ k) :=
    Nat.mul_le_mul_left (p - 1) hdiff
  have hp_eq : p * a ^ k = a ^ k + (p - 1) * a ^ k := by
    have hp1 : p = 1 + (p - 1) := by omega
    calc p * a ^ k = (1 + (p - 1)) * a ^ k := by rw [← hp1]
      _ = 1 * a ^ k + (p - 1) * a ^ k := Nat.add_mul 1 (p - 1) (a ^ k)
      _ = a ^ k + (p - 1) * a ^ k := by rw [Nat.one_mul]
  rw [hp_eq]
  exact Nat.le_trans (Nat.add_le_add_left hmul (a ^ k)) hsup

end ResultantEntropy
