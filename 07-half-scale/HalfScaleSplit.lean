import Std

/-!
Finite arithmetic for the 2-primary order-descent factor extraction
and balanced-semiprime divisor test in Preprint VII (Theorem 1).
Only Lean's standard library is used.
-/

namespace HalfScaleSplit

/-- If x ≡ 1 (mod p) and x ≢ 1 (mod q) with p > 1, q > 1, x >= 1,
    then gcd(x - 1, p * q) is a proper divisor of p * q (1 < gcd < p * q). -/
theorem proper_gcd_of_split_residue (p q x : Nat)
    (hp : 1 < p) (hq : 1 < q) (hx : 1 ≤ x)
    (hp1 : x % p = 1) (hq1 : x % q ≠ 1) :
    1 < Nat.gcd (x - 1) (p * q) ∧ Nat.gcd (x - 1) (p * q) < p * q := by
  have hpdvd : p ∣ x - 1 := by
    have hdiv := Nat.div_add_mod x p
    rw [hp1] at hdiv
    exact ⟨x / p, by omega⟩
  have hqndvd : ¬ q ∣ x - 1 := by
    rintro ⟨k, hk⟩
    have hx' : x = q * k + 1 := by omega
    have hmod : x % q = 1 := by
      rw [hx', Nat.mul_add_mod, Nat.mod_eq_of_lt hq]
    exact hq1 hmod
  have hp_g : p ∣ Nat.gcd (x - 1) (p * q) := Nat.dvd_gcd hpdvd (Nat.dvd_mul_right p q)
  have hpq_pos : 0 < p * q := Nat.mul_pos (by omega) (by omega)
  have hg_pos : 0 < Nat.gcd (x - 1) (p * q) := Nat.gcd_pos_of_pos_right (x - 1) hpq_pos
  have hp_le : p ≤ Nat.gcd (x - 1) (p * q) := Nat.le_of_dvd hg_pos hp_g
  have hg_le : Nat.gcd (x - 1) (p * q) ≤ p * q := Nat.gcd_le_right (x - 1) hpq_pos
  refine ⟨by omega, ?_⟩
  by_cases heq : Nat.gcd (x - 1) (p * q) = p * q
  · have hpq_dvd : p * q ∣ x - 1 := heq ▸ Nat.gcd_dvd_left (x - 1) (p * q)
    exact False.elim (hqndvd (Nat.dvd_trans (Nat.dvd_mul_left q p) hpq_dvd))
  · omega

/-- Modular power descent: if a^(2^t * E0) % p = 1 and a^(2^t * E0) % q ≠ 1
    with a^(2^t * E0) % (p * q) >= 1, then testing gcd(a^(2^t * E0) % (p*q) - 1, p*q)
    immediately splits N = p * q. -/
theorem two_adic_descent_splits (p q a E0 t : Nat)
    (hp : 1 < p) (hq : 1 < q)
    (hx_pos : 1 ≤ a ^ (2 ^ t * E0) % (p * q))
    (hp1 : a ^ (2 ^ t * E0) % p = 1)
    (hq1 : a ^ (2 ^ t * E0) % q ≠ 1) :
    1 < Nat.gcd (a ^ (2 ^ t * E0) % (p * q) - 1) (p * q) ∧
      Nat.gcd (a ^ (2 ^ t * E0) % (p * q) - 1) (p * q) < p * q := by
  have hmodp : (a ^ (2 ^ t * E0) % (p * q)) % p = 1 := by
    rw [Nat.mod_mod_of_dvd _ (Nat.dvd_mul_right p q), hp1]
  have hmodq : (a ^ (2 ^ t * E0) % (p * q)) % q ≠ 1 := by
    rw [Nat.mod_mod_of_dvd _ (Nat.dvd_mul_left q p)]
    exact hq1
  exact proper_gcd_of_split_residue p q (a ^ (2 ^ t * E0) % (p * q)) hp hq hx_pos hmodp hmodq

/-- Combining two relation products with common modular value x ≡ y (mod N):
    if A ≡ B (mod N) and C ≡ D (mod N), then A * C ≡ B * D (mod N). -/
theorem mul_cong_mod (N A B C D : Nat)
    (h1 : A % N = B % N) (h2 : C % N = D % N) :
    (A * C) % N = (B * D) % N := by
  rw [Nat.mul_mod, h1, h2, ← Nat.mul_mod]

/-- Power compatibility: if A ≡ B (mod N), then A^e ≡ B^e (mod N). -/
theorem pow_cong_mod (N A B e : Nat) (h : A % N = B % N) :
    (A ^ e) % N = (B ^ e) % N := by
  rw [Nat.pow_mod, h, ← Nat.pow_mod]

/-- Extracting r^D ≡ 1 (mod N) from a balanced positive/negative relation product
    r^D * U ≡ U (mod N) with inverse certificate U * U' ≡ 1 (mod N). -/
theorem cancel_unit_mod (N r D U U' : Nat)
    (hinv : (U * U') % N = 1 % N)
    (hrel : (r ^ D * U) % N = U % N) :
    (r ^ D) % N = 1 % N := by
  have hmul : (r ^ D * U * U') % N = (U * U') % N := by
    rw [Nat.mul_mod, hrel, ← Nat.mul_mod]
  rw [Nat.mul_assoc] at hmul
  have h1 : (r ^ D * (U * U')) % N = (r ^ D * 1) % N := by
    rw [Nat.mul_mod, hinv, ← Nat.mul_mod]
  rw [Nat.mul_one] at h1
  exact h1.symm.trans (hmul.trans hinv)

#print axioms proper_gcd_of_split_residue
#print axioms two_adic_descent_splits
#print axioms mul_cong_mod
#print axioms pow_cong_mod
#print axioms cancel_unit_mod

end HalfScaleSplit
