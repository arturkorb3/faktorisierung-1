import Std

/-!
Finite arithmetic for the local update and the factorial multiplier
in Section 2 of the accompanying manuscript. Only Lean's standard library is used.

For a cyclic group of order m, the E-th power kernel has size gcd(E,m).
The inputs to the first result are the local orders d dividing m, the
failure of all tests d | E*j for 1 ≤ j ≤ Z, and certificates e divisible
by d. The lemma does not assume the growth of the kernel.

The second result starts from the integer inequalities on the number
of products and the subgroup order. It does not construct prime bases,
prove the prime number theorem, or construct order certificates.
-/

namespace ShortIndex

/-- h = d / gcd(E,d) is a positive index which passes the order test. -/
theorem order_test (E d : Nat) (hd : 0 < d) :
    0 < d / Nat.gcd E d ∧ d ∣ E * (d / Nat.gcd E d) := by
  have hp := Nat.gcd_pos_of_pos_right E hd
  have hd' := Nat.gcd_dvd_right E d
  refine ⟨Nat.div_pos (Nat.gcd_le_right E hd) hp, ?_⟩
  let g := Nat.gcd E d
  have hg : g * (d / g) = d := Nat.mul_div_cancel' hd'
  obtain ⟨k, hk⟩ := Nat.gcd_dvd_left E d
  change d ∣ E * (d / g)
  refine ⟨k, ?_⟩
  calc
    E * (d / g) = (g * k) * (d / g) := congrArg (fun z => z * (d / g)) hk
    _ = (g * (d / g)) * k := by rw [Nat.mul_assoc, Nat.mul_comm k, ← Nat.mul_assoc]
    _ = d * k := by rw [hg]

/-- Multiplication by a certificate increases the kernel size by at
least the order of the class of this base modulo the old kernel. -/
theorem kernel_divides (m E d e : Nat) (hd : 0 < d)
    (hm : d ∣ m) (he : d ∣ e) :
    Nat.gcd E m * (d / Nat.gcd E d) ∣ Nat.gcd (E * e) m := by
  let c := Nat.gcd E m
  have hf : Nat.gcd c d = Nat.gcd E d := by
    change Nat.gcd (Nat.gcd E m) d = Nat.gcd E d
    rw [Nat.gcd_assoc, Nat.gcd_eq_right hm]
  have hid : c * (d / Nat.gcd E d) = Nat.lcm c d := by
    apply Nat.eq_of_mul_eq_mul_left (Nat.gcd_pos_of_pos_right E hd)
    calc
      Nat.gcd E d * (c * (d / Nat.gcd E d)) = c * d := by
        rw [Nat.mul_left_comm, Nat.mul_div_cancel' (Nat.gcd_dvd_right E d)]
      _ = Nat.gcd E d * Nat.lcm c d := by
        rw [← hf, Nat.gcd_mul_lcm]
  change c * (d / Nat.gcd E d) ∣ _
  rw [hid]
  have hc : c ∣ E := Nat.gcd_dvd_left E m
  exact Nat.dvd_gcd
    (Nat.lcm_dvd (Nat.dvd_trans hc (Nat.dvd_mul_right E e))
      (Nat.dvd_trans he (Nat.dvd_mul_left e E)))
    (Nat.lcm_dvd (Nat.gcd_dvd_right E m) hm)

/-- A list of pairs (local order of the base, verified exponent). -/
def updates (m Z E : Nat) : List (Nat × Nat) → Prop
  | [] => True
  | (d,e) :: xs =>
    0 < d ∧ d ∣ m ∧ 0 < e ∧ d ∣ e ∧
    (∀ j : Nat, 0 < j → j ≤ Z → ¬ d ∣ E*j) ∧ updates m Z (E*e) xs

theorem update_product (m Z E : Nat) (hm : 0 < m)
    (xs : List (Nat × Nat)) (ok : updates m Z E xs) :
    Z ^ xs.length * Nat.gcd E m ≤ m := by
  induction xs generalizing E with
  | nil => simpa using Nat.gcd_le_right E hm
  | cons pair xs ih =>
    obtain ⟨d,e⟩ := pair
    simp only [updates] at ok
    obtain ⟨hd,hdiv,_,he,fail,rest⟩ := ok
    obtain ⟨pos,pass⟩ := order_test E d hd
    have big : Z < d / Nat.gcd E d := Nat.lt_of_not_ge
      (fun small => fail _ pos small pass)
    have step := Nat.le_of_dvd (Nat.gcd_pos_of_pos_right (E*e) hm)
      (kernel_divides m E d e hd hdiv he)
    have bound : Z * Nat.gcd E m ≤ Nat.gcd (E*e) m := by
      rw [Nat.mul_comm]
      exact Nat.le_trans (Nat.mul_le_mul_left _ (Nat.le_of_lt big)) step
    rw [List.length_cons, Nat.pow_succ, Nat.mul_assoc]
    exact Nat.le_trans (Nat.mul_le_mul_left _ bound) (ih (E*e) rest)

/-- If m = p-1 for the least prime divisor p of a composite N,
then (m+1)^2 ≤ N, giving the logarithmic update bound. -/
theorem update_bound (m Z E N : Nat) (hm : 0 < m)
    (smallest : (m+1)^2 ≤ N)
    (xs : List (Nat × Nat)) (ok : updates m Z E xs) :
    Z ^ (2 * xs.length) < N := by
  have hp := Nat.gcd_pos_of_pos_right E hm
  have h : Z ^ xs.length ≤ m := by
    have u := Nat.mul_le_mul_left (Z ^ xs.length) hp
    rw [Nat.mul_one] at u
    exact Nat.le_trans u (update_product m Z E hm xs ok)
  rw [Nat.mul_comm 2, Nat.pow_mul]
  have hh := Nat.pow_le_pow_left h 2
  have gap : m^2 < (m+1)^2 := by
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.mul_add,
      Nat.add_mul, Nat.mul_one]
    omega
  exact Nat.lt_of_lt_of_le (Nat.lt_of_le_of_lt hh gap) smallest

/-- Recursive factorial, including the empty product. -/
def fac : Nat → Nat
  | 0 => 1
  | n+1 => fac n * (n+1)

theorem factorial_multiple (k n : Nat) (hk : 0 < k) (hle : k ≤ n) :
    k ∣ fac n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [fac]
    by_cases h : k = n+1
    · rw [h]; exact Nat.dvd_mul_left _ _
    · exact Nat.dvd_trans (ih (by omega)) (Nat.dvd_mul_right _ _)

theorem factorial_power (j J : Nat) (hj : j ≤ J) : fac j ≤ J^j := by
  induction j with
  | zero => simp [fac]
  | succ j ih =>
    rw [fac, Nat.pow_succ]
    exact Nat.mul_le_mul (ih (by omega)) hj

/-- A subgroup of order H and index at most D, killed by E, gives
the stated multiple of the order m of the ambient cyclic group. -/
theorem saturate (m H E D : Nat) (hm : 0 < m) (hH : 0 < H)
    (subgroup : H ∣ m) (annihilates : H ∣ E) (index : m ≤ D*H) :
    m ∣ fac D * E := by
  obtain ⟨k,hk⟩ := subgroup
  obtain ⟨v,hv⟩ := annihilates
  have pos : 0 < k := by
    by_cases h : k = 0
    · simp [h] at hk; omega
    · omega
  rw [hk, Nat.mul_comm D H] at index
  have le := Nat.le_of_mul_le_mul_left index hH
  obtain ⟨a,ha⟩ := factorial_multiple k D pos le
  refine ⟨a*v, ?_⟩
  rw [hk, hv, ha]
  ac_rfl

/-- Product counting supplies (m+1) ≤ 2 (2 C)^j t^j and
t^j ≤ j! H. Their combination leads to D = 2 (2 C J)^J. -/
theorem short_multiple (m H E C j J t : Nat) (hm : 0 < m)
    (hH : 0 < H) (hC : 0 < C) (hJ : 0 < J) (hj : j ≤ J)
    (subgroup : H ∣ m) (annihilates : H ∣ E)
    (cutoff : m+1 ≤ 2 * (2*C)^j * t^j)
    (products : t^j ≤ fac j * H) :
    m ∣ fac (2*(2*C*J)^J) * E := by
  apply saturate m H E _ hm hH subgroup annihilates
  have pos : 0 < 2*C*J := Nat.mul_pos (Nat.mul_pos (by decide) hC) hJ
  calc
    m ≤ 2*(2*C)^j * t^j := by omega
    _ ≤ 2*(2*C)^j * (fac j * H) := Nat.mul_le_mul_left _ products
    _ ≤ 2*(2*C)^j * (J^j * H) := Nat.mul_le_mul_left _
      (Nat.mul_le_mul_right _ (factorial_power j J hj))
    _ = 2*(2*C*J)^j * H := by rw [Nat.mul_pow (2*C) J]; simp only [Nat.mul_assoc]
    _ ≤ 2*(2*C*J)^J * H := Nat.mul_le_mul_right _
      (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right pos hj))

#print axioms order_test
#print axioms kernel_divides
#print axioms update_bound
#print axioms short_multiple

end ShortIndex
