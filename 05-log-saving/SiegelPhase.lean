import Std

/-!
Elementary algebraic and combinatorial core of Theorem 2 (Effective
Siegel-zero band-phase suppression) and the explicit universal constant
C_0' = 4 in Theorem 3. Only Lean's standard library is used.
-/

namespace SiegelPhase

/-- Exact polynomial inequality certifying 1 / sqrt(1 + 9/(4 a^2)) < 1 - 1/a^2
    for all a ≥ 4 (used in the uniform Siegel-zero band-phase loss Lemma). -/
theorem sqrt_phase_bound (a : Nat) (ha : 4 ≤ a) :
    4 * a ^ 6 < (a ^ 2 - 1) ^ 2 * (4 * a ^ 2 + 9) := by
  have hx : 16 ≤ a ^ 2 := by
    have : 4 * 4 ≤ a * a := Nat.mul_le_mul ha ha
    simpa [Nat.pow_two] using this
  have hpow6 : a ^ 6 = (a ^ 2) ^ 3 := by rw [← Nat.pow_mul]
  rw [hpow6]
  generalize a ^ 2 = x at hx ⊢
  obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le hx
  have hsub : 16 + y - 1 = 15 + y := by omega
  rw [hsub]
  -- (15+y)^2*(4*(16+y)+9) = 4*(16+y)^3 + y^2 + 18*y + 41 > 4*(16+y)^3.
  have hsq16 : (16 + y) * (16 + y) = 256 + 32 * y + y * y := by
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_comm y 16]; omega
  have hcu16 : (16 + y) ^ 3 = 4096 + 768 * y + 48 * (y * y) + y * y * y := by
    have h1 : (16 + y) ^ 3 = (16 + y) * (16 + y) * (16 + y) := by
      simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    rw [h1, hsq16, Nat.mul_add, Nat.add_mul, Nat.add_mul, Nat.add_mul, Nat.add_mul]
    have c2 : 32 * y * y = 32 * (y * y) := Nat.mul_assoc 32 y y
    have c3 : 32 * y * 16 = 512 * y := by rw [Nat.mul_right_comm]
    have c4 : y * y * 16 = 16 * (y * y) := Nat.mul_comm (y * y) 16
    rw [c2, c3, c4]; omega
  have hL : 4 * (16 + y) ^ 3 = 16384 + 3072 * y + 192 * (y * y) + 4 * (y * y * y) := by
    rw [hcu16, Nat.mul_add, Nat.mul_add, Nat.mul_add]
    have c1 : 4 * (48 * (y * y)) = 192 * (y * y) := by rw [← Nat.mul_assoc]
    rw [c1]; omega
  have hsq15 : (15 + y) ^ 2 = 225 + 30 * y + y * y := by
    rw [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_comm y 15]; omega
  have hlin : 4 * (16 + y) + 9 = 73 + 4 * y := by omega
  have hR : (15 + y) ^ 2 * (4 * (16 + y) + 9) =
      16425 + 3090 * y + 193 * (y * y) + 4 * (y * y * y) := by
    rw [hsq15, hlin, Nat.mul_add, Nat.add_mul, Nat.add_mul, Nat.add_mul, Nat.add_mul]
    have c1 : 30 * y * 73 = 2190 * y := by rw [Nat.mul_right_comm]
    have c2 : y * y * 73 = 73 * (y * y) := Nat.mul_comm (y * y) 73
    have c3 : 225 * (4 * y) = 900 * y := by rw [← Nat.mul_assoc]
    have c4 : 30 * y * (4 * y) = 120 * (y * y) := by
      calc
        30 * y * (4 * y) = (30 * 4) * (y * y) := by ac_rfl
        _ = 120 * (y * y) := rfl
    have c5 : y * y * (4 * y) = 4 * (y * y * y) := by ac_rfl
    rw [c1, c2, c3, c4, c5]; omega
  rw [hL, hR]
  omega

/-- Cleared-denominator band-phase gap for α ≥ 14:
    from 4 a^2 e ≤ E (modeling e^{-α/2} ≤ 1/(4 α^2)) and e ≥ 0,
    1 - e/E - (1 + e/E)(1 - 1/a^2) = (1/a^2)(1 - 2 a^2 e/E + e/E) ≥ 1/(2 a^2). -/
theorem band_gap_algebra (a E e : Int)
    (he : 0 ≤ e)
    (hsmall : 4 * (a * a) * e ≤ E) :
    E ≤ 2 * (E - 2 * (a * a) * e + e) := by
  have h4 : 4 * (a * a) * e = 2 * (2 * (a * a) * e) := by
    have c : (4 : Int) = 2 * 2 := by rfl
    calc
      4 * (a * a) * e = (2 * 2) * ((a * a) * e) := by rw [c]; ac_rfl
      _ = 2 * (2 * (a * a) * e) := by ac_rfl
  omega

/-- Factorial ratio k! ≥ (k - 2)! for k ≥ 3, justifying |P_d(z)| ≤ |z|^2 e^{|z|}. -/
def fac : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fac n

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos n) ih

theorem fac_ge_sub_two (k : Nat) (hk : 3 ≤ k) : fac (k - 2) ≤ fac k := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hk
  have hsub : 3 + m - 2 = m + 1 := by omega
  have heq : 3 + m = (m + 1) + 2 := by omega
  rw [hsub, heq]
  simp only [fac]
  have h1 : 1 ≤ m + 3 := by omega
  have h2 : 1 ≤ m + 2 := by omega
  have h12 : 1 ≤ (m + 3) * (m + 2) := Nat.mul_le_mul h1 h2
  calc
    fac (m + 1) = 1 * fac (m + 1) := (Nat.one_mul _).symm
    _ ≤ ((m + 3) * (m + 2)) * fac (m + 1) := Nat.mul_le_mul_right _ h12
    _ = (m + 3) * ((m + 2) * fac (m + 1)) := Nat.mul_assoc _ _ _

/-- Finite Euler-product numerator ∏_{k=0}^{n-1} ((m0 + k)^2 + 4). -/
def eulerNum (m0 : Nat) : Nat → Nat
  | 0 => 1
  | n + 1 => eulerNum m0 n * ((m0 + n) ^ 2 + 4)

/-- Finite Euler-product denominator ∏_{k=0}^{n-1} (m0 + k)^2. -/
def eulerDen (m0 : Nat) : Nat → Nat
  | 0 => 1
  | n + 1 => eulerDen m0 n * (m0 + n) ^ 2

/-- For every m ≥ 15, (m^2 + 4)(m - 1)(m + 5) ≤ m^2 (m + 4) m,
    certifying the telescoping factor g(m) = (m + 4) / (m - 1). -/
theorem euler_tail_step (m : Nat) (hm : 15 ≤ m) :
    (m ^ 2 + 4) * (m - 1) * (m + 5) ≤ m ^ 2 * (m + 4) * m := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hm
  have hsub : 15 + k - 1 = 14 + k := by omega
  rw [hsub]
  have hL : (14 + k) * (15 + k + 5) = 280 + 34 * k + k * k := by
    have : 15 + k + 5 = 20 + k := by omega
    rw [this, Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_comm k 20]; omega
  have hM : (15 + k) ^ 2 = 225 + 30 * k + k * k := by
    rw [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_comm k 15]; omega
  have hR : (15 + k + 4) * (15 + k) = 285 + 34 * k + k * k := by
    have : 15 + k + 4 = 19 + k := by omega
    rw [this, Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_comm k 15]; omega
  rw [Nat.mul_assoc, hL, hM, Nat.mul_assoc, hR]
  have h5 : 285 + 34 * k + k * k = (280 + 34 * k + k * k) + 5 := by omega
  rw [h5]
  have h45 : 4 * (280 + 34 * k + k * k) ≤ 5 * (225 + 30 * k + k * k) := by omega
  have hstep : ((225 + 30 * k + k * k) + 4) * (280 + 34 * k + k * k) =
      (225 + 30 * k + k * k) * (280 + 34 * k + k * k) + 4 * (280 + 34 * k + k * k) :=
    Nat.add_mul _ _ _
  have hstepR : (225 + 30 * k + k * k) * ((280 + 34 * k + k * k) + 5) =
      (225 + 30 * k + k * k) * (280 + 34 * k + k * k) + 5 * (225 + 30 * k + k * k) := by
    rw [Nat.mul_add, Nat.mul_comm _ 5]
  rw [hstep, hstepR]
  exact Nat.add_le_add_left h45 _

/-- Inductive telescoping upper bound on the tail product from m0 = 15:
    eulerNum 15 n * (14 * (15 + n + 4)) ≤ eulerDen 15 n * (19 * (15 + n - 1)). -/
theorem euler_tail_bound (n : Nat) :
    eulerNum 15 n * (14 * (15 + n + 4)) ≤ eulerDen 15 n * (19 * (15 + n - 1)) := by
  induction n with
  | zero =>
    simp [eulerNum, eulerDen]
  | succ n ih =>
    simp only [eulerNum, eulerDen]
    have hstep := euler_tail_step (15 + n) (by omega)
    have h1 : 15 + (n + 1) - 1 = 15 + n := by omega
    have h2 : 15 + (n + 1) + 4 = (15 + n) + 5 := by omega
    rw [h1, h2]
    apply Nat.le_of_mul_le_mul_right _ (show 0 < 15 + n + 4 by omega)
    calc
      eulerNum 15 n * ((15 + n) ^ 2 + 4) * (14 * (15 + n + 5)) * (15 + n + 4)
          = (eulerNum 15 n * (14 * (15 + n + 4))) * (((15 + n) ^ 2 + 4) * (15 + n + 5)) := by
            ac_rfl
      _ ≤ (eulerDen 15 n * (19 * (15 + n - 1))) * (((15 + n) ^ 2 + 4) * (15 + n + 5)) :=
            Nat.mul_le_mul_right _ ih
      _ = eulerDen 15 n * 19 * (((15 + n) ^ 2 + 4) * (15 + n - 1) * (15 + n + 5)) := by
            ac_rfl
      _ ≤ eulerDen 15 n * 19 * ((15 + n) ^ 2 * (15 + n + 4) * (15 + n)) :=
            Nat.mul_le_mul_left _ hstep
      _ = eulerDen 15 n * (15 + n) ^ 2 * (19 * (15 + n)) * (15 + n + 4) := by ac_rfl

/-- Hence for every n, 14 * eulerNum 15 n ≤ 19 * eulerDen 15 n. -/
theorem euler_tail_ratio (n : Nat) :
    14 * eulerNum 15 n ≤ 19 * eulerDen 15 n := by
  have h := euler_tail_bound n
  have h1 : 15 + n - 1 ≤ 15 + n + 4 := by omega
  have hpos : 0 < 15 + n + 4 := by omega
  apply Nat.le_of_mul_le_mul_right _ hpos
  calc
    14 * eulerNum 15 n * (15 + n + 4) = eulerNum 15 n * (14 * (15 + n + 4)) := by ac_rfl
    _ ≤ eulerDen 15 n * (19 * (15 + n - 1)) := h
    _ ≤ eulerDen 15 n * (19 * (15 + n + 4)) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ h1)
    _ = 19 * eulerDen 15 n * (15 + n + 4) := by ac_rfl

/-- Splitting eulerNum / eulerDen at 10 steps (5..14 and 15..). -/
theorem eulerNum_split (m0 a b : Nat) :
    eulerNum m0 (a + b) = eulerNum m0 a * eulerNum (m0 + a) b := by
  induction b with
  | zero => simp [eulerNum]
  | succ b ih =>
    rw [← Nat.add_assoc, eulerNum, eulerNum, ih, Nat.mul_assoc]
    have : m0 + (a + b) = m0 + a + b := by omega
    rw [this]

theorem eulerDen_split (m0 a b : Nat) :
    eulerDen m0 (a + b) = eulerDen m0 a * eulerDen (m0 + a) b := by
  induction b with
  | zero => simp [eulerDen]
  | succ b ih =>
    rw [← Nat.add_assoc, eulerDen, eulerDen, ih, Nat.mul_assoc]
    have : m0 + (a + b) = m0 + a + b := by omega
    rw [this]

/-- Exact universal bound on the head product 5..14: 19 * N(5..14) < 3 * 14 * D(5..14). -/
theorem euler_head_check :
    19 * eulerNum 5 10 < 3 * 14 * eulerDen 5 10 := by
  decide

theorem eulerDen_pos (m0 n : Nat) (hm : 0 < m0) : 0 < eulerDen m0 n := by
  induction n with
  | zero => simp [eulerDen]
  | succ n ih =>
    rw [eulerDen]
    exact Nat.mul_pos ih (Nat.pow_pos (by omega))

/-- Universal bound ∏_{m=5}^{4+n} (1 + 4/m^2) < 3 < 4 for EVERY n : Nat,
    certifying the explicit constant C_0' = 4 in Preprint V (Theorem 3). -/
theorem euler_product_lt_three (n : Nat) :
    eulerNum 5 n < 3 * eulerDen 5 n := by
  by_cases hlt : n ≤ 10
  · match n with
    | 0 => decide
    | 1 => decide
    | 2 => decide
    | 3 => decide
    | 4 => decide
    | 5 => decide
    | 6 => decide
    | 7 => decide
    | 8 => decide
    | 9 => decide
    | 10 => decide
    | _ + 11 => omega
  · obtain ⟨b, rfl⟩ : ∃ b, n = 10 + b := ⟨n - 10, by omega⟩
    rw [eulerNum_split 5 10 b, eulerDen_split 5 10 b]
    have htail := euler_tail_ratio b
    have hhead := euler_head_check
    have hdenpos : 0 < eulerDen 15 b := eulerDen_pos 15 b (by decide)
    apply Nat.lt_of_mul_lt_mul_left (a := 14)
    calc
      14 * (eulerNum 5 10 * eulerNum 15 b) = eulerNum 5 10 * (14 * eulerNum 15 b) := by ac_rfl
      _ ≤ eulerNum 5 10 * (19 * eulerDen 15 b) := Nat.mul_le_mul_left _ htail
      _ = (19 * eulerNum 5 10) * eulerDen 15 b := by ac_rfl
      _ < (3 * 14 * eulerDen 5 10) * eulerDen 15 b := Nat.mul_lt_mul_of_pos_right hhead hdenpos
      _ = 14 * (3 * (eulerDen 5 10 * eulerDen 15 b)) := by ac_rfl

/-- Helper: sum of a list whose every entry is bounded by R. -/
theorem list_sum_le_mul (xs : List Nat) (R : Nat)
    (h : ∀ i (hi : i < xs.length), xs[i] ≤ R) :
    xs.sum ≤ xs.length * R := by
  induction xs with
  | nil => simp
  | cons y ys ih =>
    simp only [List.sum_cons, List.length_cons]
    have hy : y ≤ R := h 0 (Nat.zero_lt_succ _)
    have hys : ys.sum ≤ ys.length * R :=
      ih (fun i hi => h (i + 1) (Nat.succ_lt_succ hi))
    have hmul : (ys.length + 1) * R = ys.length * R + R := by
      rw [Nat.add_mul, Nat.one_mul]
    omega

/-- Landau-Page single-exception sum bound: if at most one conductor in a finite
    list exceeds the regular bound R and that exceptional conductor is at most
    E_star, then the total sum is at most length * R + E_star. -/
theorem landau_page_sum_bound (xs : List Nat) (R E_star : Nat)
    (h_one : ∃ badIdx : Nat,
      (∀ i (hi : i < xs.length), i ≠ badIdx → xs[i] ≤ R) ∧
      (∀ (hb : badIdx < xs.length), xs[badIdx] ≤ E_star)) :
    xs.sum ≤ xs.length * R + E_star := by
  obtain ⟨badIdx, hreg, hex⟩ := h_one
  induction xs generalizing badIdx with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons, List.length_cons]
    cases badIdx with
    | zero =>
      have hx : x ≤ E_star := hex (Nat.zero_lt_succ _)
      have hrest : xs.sum ≤ xs.length * R :=
        list_sum_le_mul xs R (fun i hi => hreg (i + 1) (Nat.succ_lt_succ hi) (Nat.succ_ne_zero i))
      have hmul : (xs.length + 1) * R = xs.length * R + R := by
        rw [Nat.add_mul, Nat.one_mul]
      omega
    | succ k =>
      have hx : x ≤ R := hreg 0 (Nat.zero_lt_succ _) (Nat.ne_of_lt (Nat.zero_lt_succ k))
      have hrest : xs.sum ≤ xs.length * R + E_star :=
        ih k
          (fun i hi hne => hreg (i + 1) (Nat.succ_lt_succ hi) (fun heq => hne (Nat.succ.inj heq)))
          (fun hb => hex (Nat.succ_lt_succ hb))
      have hmul : (xs.length + 1) * R = xs.length * R + R := by
        rw [Nat.add_mul, Nat.one_mul]
      omega

#print axioms sqrt_phase_bound
#print axioms band_gap_algebra
#print axioms fac_ge_sub_two
#print axioms euler_tail_ratio
#print axioms euler_product_lt_three
#print axioms landau_page_sum_bound

end SiegelPhase
