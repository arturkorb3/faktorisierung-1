import Std
import RootKernel

/-!
Finite algebra of the One-Row Splitting Theorem (Theorem 4a / QS-4) and
the Sieve-Internal Multiplier Flip Theorem (Theorem 4b / Q-3b), together
with the exact zero-density impossibility on primes P ≡ 1 (mod 4).
Only Lean's standard library and RootKernel are used.
-/

namespace OneRowRepair

open RootKernel

/-- Count of occurrences of a target boolean in a list. -/
def countBool (b : Bool) : List Bool → Nat
  | [] => 0
  | x :: xs => (if x == b then 1 else 0) + countBool b xs

theorem countBool_partition (s : List Bool) :
    countBool false s + countBool true s = s.length := by
  induction s with
  | nil => rfl
  | cons x xs ih =>
    cases x <;> simp [countBool] <;> omega

/-- Majority-half pigeonhole theorem: either U_0 = s^{-1}(false) or
    U_1 = s^{-1}(true) has size at least ceil(|s| / 2). -/
theorem majority_half_pigeonhole (s : List Bool) :
    s.length ≤ 2 * max (countBool false s) (countBool true s) := by
  have hpart := countBool_partition s
  omega

/-- Parity of the Hamming weight of a bit vector. -/
def weightParity : List Bool → Bool
  | [] => false
  | b :: bs => xor b (weightParity bs)

/-- Predicate: every active coordinate of v lies in the constant-value half
    {r : s_r = target}. -/
def supportedOnHalf (target : Bool) : List Bool → List Bool → Prop
  | [], _ => True
  | _, [] => True
  | a :: as, b :: bs => (a = true → b = target) ∧ supportedOnHalf target as bs

/-- On a constant-value half U = {r : s_r = target}, dot2 v s equals
    (target && weightParity v). In particular, EVERY even-weight word
    (weightParity v = false) supported on U satisfies dot2 v s = false! -/
theorem dot2_on_half (target : Bool) (v s : List Bool) (hlen : v.length = s.length)
    (hsupp : supportedOnHalf target v s) :
    dot2 v s = (target && weightParity v) := by
  induction v generalizing s with
  | nil =>
    cases s <;> simp [dot2, weightParity]
  | cons a vs ih =>
    cases s with
    | nil => simp at hlen
    | cons b ss =>
      simp only [List.length_cons] at hlen
      simp only [supportedOnHalf] at hsupp
      simp only [dot2, weightParity]
      rw [ih ss (Nat.succ.inj hlen) hsupp.2]
      cases a with
      | false =>
        simp
      | true =>
        have hb : b = target := hsupp.1 rfl
        rw [hb]
        cases target <;> cases (weightParity vs) <;> rfl

/-- Even-weight word on the majority half always evaluates to 0 against s. -/
theorem even_word_dot_zero (target : Bool) (v s : List Bool)
    (hlen : v.length = s.length)
    (hsupp : supportedOnHalf target v s)
    (heven : weightParity v = false) :
    dot2 v s = false := by
  rw [dot2_on_half target v s hlen hsupp, heven, Bool.and_false]

/-- Theorem 4 (one-row coset annihilation on the fixed factor base):
    Let (E, y) be a saturated failed Blum table whose solution set at width s.length
    is the 2-element coset {s, s xor c_p}. If ONE single new row (v, b)
    satisfies dot2 v c_p = false (automatic from z_new ≡ x^2 mod p!) and
    dot2 v s ≠ b, then the extended system (v :: E, b :: y) has no solution at that width
    (both s and s xor c_p are falsified simultaneously, flipping Δ_N = 0 -> 1). -/
theorem one_row_kills_coset (E : List (List Bool)) (y s cp v : List Bool) (b : Bool)
    (hs_len : s.length = cp.length)
    (hsat : ∀ x : List Bool, x.length = s.length →
        matVec2 E x = y → x = s ∨ x = xorVec s cp)
    (hcp : dot2 v cp = false)
    (hflip : dot2 v s ≠ b) :
    ¬ ∃ x : List Bool, x.length = s.length ∧ matVec2 (v :: E) x = b :: y := by
  rintro ⟨x, hlen, hx⟩
  simp only [matVec2, List.map_cons] at hx
  have hrow : dot2 v x = b := (List.cons.inj hx).1
  have hold : matVec2 E x = y := (List.cons.inj hx).2
  rcases hsat x hlen hold with rfl | rfl
  · exact hflip hrow
  · rw [dot2_xorVec_right v s cp hs_len, hcp, xor_false_bool] at hrow
    exact hflip hrow

/-- Corollary for word congruences (QS-4 saturated case):
    An even-weight word v supported on either half U_0 or U_1 with negative
    Jacobi bit (b = true) and genus parity dot2 v c_p = false flips Δ_N = 0 -> 1. -/
theorem one_word_row_splits (E : List (List Bool)) (y s cp v : List Bool) (target : Bool)
    (hs_len : s.length = cp.length)
    (hv_len : v.length = s.length)
    (hsat : ∀ x : List Bool, x.length = s.length →
        matVec2 E x = y → x = s ∨ x = xorVec s cp)
    (hsupp : supportedOnHalf target v s)
    (heven : weightParity v = false)
    (hcp : dot2 v cp = false) :
    ¬ ∃ x : List Bool, x.length = s.length ∧ matVec2 (v :: E) x = true :: y := by
  have h0 : dot2 v s = false := even_word_dot_zero target v s hv_len hsupp heven
  exact one_row_kills_coset E y s cp v true hs_len hsat hcp (by rw [h0]; decide)

/-- Theorem 4a Part 4 (Zero-Density Impossibility on Primes P ≡ 1 mod 4):
    On a prime P ≡ 1 (mod 4), every prime u in the chosen half U has the same
    biquadratic bit σ_P(u) = target, so EVERY even-weight word v supported on U
    has biquadratic bit dot2 v σ_P = false (+1), making it algebraically
    impossible to match a negative Legendre sign (r_0 / P) = -1 (true). -/
theorem prime_zero_repair_density (target : Bool) (v sigmaP : List Bool)
    (hlen : v.length = sigmaP.length)
    (hsupp : supportedOnHalf target v sigmaP)
    (heven : weightParity v = false) :
    dot2 v sigmaP ≠ true := by
  rw [even_word_dot_zero target v sigmaP hlen hsupp heven]
  decide

#print axioms majority_half_pigeonhole
#print axioms dot2_on_half
#print axioms even_word_dot_zero
#print axioms one_row_kills_coset
#print axioms one_word_row_splits
#print axioms prime_zero_repair_density

end OneRowRepair
