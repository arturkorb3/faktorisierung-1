import Std

namespace TruncatedSplit

/-- Trichotomy for gcd(x, M) when M > 1: either 1, M, or a proper divisor 1 < g < M. -/
theorem gcd_trichotomy_splits (x M : Nat) (hM : 1 < M) :
    Nat.gcd x M = 1 ∨ Nat.gcd x M = M ∨ (1 < Nat.gcd x M ∧ Nat.gcd x M < M) := by
  have hle : Nat.gcd x M ≤ M := Nat.gcd_le_right x (by omega)
  have hpos : 0 < Nat.gcd x M := Nat.gcd_pos_of_pos_right x (by omega)
  by_cases h1 : Nat.gcd x M = 1
  · exact Or.inl h1
  · by_cases h2 : Nat.gcd x M = M
    · exact Or.inr (Or.inl h2)
    · exact Or.inr (Or.inr ⟨by omega, by omega⟩)

/-- If a prime factor p > 1 divides both M and x, then gcd(x, M) cannot equal 1.
    In Theorem K-0 this guarantees that g_0 = gcd(a^(M V_0) - 1, M) = 1 rules out
    every prime factor p <= Q_0 (since p - 1 | V_0 implies p | a^(M V_0) - 1). -/
theorem small_prime_rules_out_gcd_one (p x M : Nat)
    (hp : 1 < p) (hpM : p ∣ M) (hpx : p ∣ x) : Nat.gcd x M ≠ 1 := by
  intro h1
  have hpg : p ∣ Nat.gcd x M := Nat.dvd_gcd hpx hpM
  rw [h1] at hpg
  have hle : p ≤ 1 := Nat.le_of_dvd (by omega) hpg
  omega

/-- 2-adic dichotomy for the g_0 = 1 branch (Section 2.1):
    Write V_0 = 2^s * R_0 (R_0 odd) and p - 1 = 2^(s_p) * u (u odd).
    If s < s_p, then any order d dividing both V_0 and p - 1 satisfies d | 2^(s_p - 1) * u = (p - 1) / 2,
    forcing every prime t <= Z (which satisfies t^(V_0) == 1 mod p) to be a quadratic residue mod p. -/
theorem two_adic_val_below_max_divides_half (d s sp R0 u : Nat)
    (hoddR : R0 % 2 = 1) (hs : s < sp)
    (hdV : d ∣ 2 ^ s * R0) (hdP : d ∣ 2 ^ sp * u) :
    d ∣ 2 ^ (sp - 1) * u := by
  have hpow : 2 ^ s ∣ 2 ^ (sp - 1) := Nat.pow_dvd_pow 2 (by omega)
  have hgcd_dvd : Nat.gcd (2 ^ s * R0) (2 ^ sp * u) ∣ 2 ^ (sp - 1) * u := by
    have h2s_le : s ≤ sp := by omega
    have hsp_eq : 2 ^ sp = 2 ^ s * 2 ^ (sp - s) := by
      rw [← Nat.pow_add, Nat.add_sub_cancel' h2s_le]
    rw [hsp_eq, Nat.mul_assoc (2 ^ s), Nat.gcd_mul_left]
    have hcop2 : Nat.Coprime R0 (2 ^ (sp - s)) := by
      apply Nat.Coprime.symm
      apply Nat.Coprime.pow_left
      have h2 : Nat.gcd 2 R0 = 1 := by
        have hle : Nat.gcd 2 R0 ≤ 2 := Nat.gcd_le_left R0 (by omega)
        have hpos : 0 < Nat.gcd 2 R0 := Nat.gcd_pos_of_pos_left R0 (by omega)
        have hne2 : Nat.gcd 2 R0 ≠ 2 := by
          intro h2eq
          have h2R : 2 ∣ R0 := h2eq ▸ Nat.gcd_dvd_right 2 R0
          omega
        omega
      exact h2
    have hgcd_u : Nat.gcd R0 (2 ^ (sp - s) * u) ∣ u := by
      have h1 : Nat.gcd R0 (2 ^ (sp - s) * u) ∣ 2 ^ (sp - s) * u := Nat.gcd_dvd_right _ _
      have hcop_g : Nat.Coprime (Nat.gcd R0 (2 ^ (sp - s) * u)) (2 ^ (sp - s)) :=
        Nat.Coprime.coprime_dvd_left (Nat.gcd_dvd_left _ _) hcop2
      exact hcop_g.dvd_of_dvd_mul_left h1
    exact Nat.mul_dvd_mul hpow hgcd_u
  exact Nat.dvd_trans (Nat.dvd_gcd hdV hdP) hgcd_dvd

/-- Minkowski ideal-basis exponent LP (Theorem 1, with the +aY floor margin from u = floor((1-theta) ln Q / ln Y)):
    For scaled integer exponents (unit = U >= 1, so alpha_Y >= U):
    alpha_D = 4 * alpha_Y, alpha_H > alpha_D, and alpha_T >= 2 * (alpha_D + 5 * alpha_H + alpha_Y + U).
    Then (1) 2 * alpha_H > alpha_D + 2 * U (Riemann-sum error in S5),
    (2) 2 * U + 8 * alpha_H < alpha_T (element search dominated by trial division up to T),
    and (3) alpha_T >= 52 * U. -/
theorem minkowski_lp_constraints (U aY aD aH aT : Nat)
    (hU : 0 < U) (haY : U ≤ aY) (haD : aD = 4 * aY)
    (haH : aD < aH) (haT : 2 * (aD + 5 * aH + aY + U) ≤ aT) :
    aD + 2 * U < 2 * aH ∧ 2 * U + 8 * aH < aT ∧ 52 * U ≤ aT := by
  omega

/-- Explicit integer bound certifying the > 1.85 * 10^6-fold reduction from
    Preprint I's §11 exponent (10^6 * 100 = 10^8) to the Minkowski LP exponent (<= 54). -/
theorem minkowski_vs_preprint1_speedup : 1851851 * 54 < 100000000 := by
  decide

/-- Shunia cancellation dominance (Theorem K-1b):
    For any fixed C_hb > 0 and r * C_sh >= 0, once t = (ln b)^(1/6) satisfies
    C_hb * t > r * C_sh, we have r * C_sh * S < C_hb * (S * t) = C_hb * V for every S > 0. -/
theorem shunia_dominates_eventually (C_hb rC_sh t S : Nat)
    (hS : 0 < S) (ht : rC_sh < C_hb * t) :
    rC_sh * S < C_hb * (S * t) := by
  have h1 : rC_sh * S < (C_hb * t) * S := Nat.mul_lt_mul_of_pos_right ht hS
  have h2 : (C_hb * t) * S = C_hb * (S * t) := by
    rw [Nat.mul_assoc, Nat.mul_comm t S]
  omega

/-- Exact dyadic geometric sum identity for Heath-Brown scale summation:
    sum_{j=0}^{K-1} 2^j + 1 = 2^K. -/
def dyadicSum : Nat → Nat
  | 0 => 0
  | n + 1 => dyadicSum n + 2 ^ n

theorem dyadic_sum_exact (n : Nat) : dyadicSum n + 1 = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [dyadicSum, Nat.pow_succ]
    omega

end TruncatedSplit
