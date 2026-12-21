import Std

/-!
# FanPoisson

Finite algebraic and combinatorial building blocks for Phase 3 of the Two-Tier
Multi-Field `OneNorm` cascade:
1. Paley–Zygmund lower bound in the sub-unit mean regime (`mu1 << 1`) directly from
   `OneNorm`'s positive pair bound `E[X_1^2] <= mu1 + C * mu1^2`.
2. Per-point multiplicity-cap counting: bounding `max_P N_P <= K0` turns a lower bound
   on the number of winning fields `sum_j 1{X_j >= 1}` into a lower bound on the number
   of distinct winning rational points `#{P : N_P >= 1}`.
3. Sum-of-squares bound `sum L_j^2 <= (sum L_j)^2` showing Hensel square-root
   reconstruction across `M` fan fields adds zero asymptotic rate above `2 * A_col`.
4. Upper-triangular pivot linear independence: any binary vector in the left kernel
   whose support on pivot columns is nonempty cannot annihilate its highest pivot column.
-/

namespace FanPoisson

/-- Cross-multiplied Paley–Zygmund bound for nonnegative integer moments:
    if `M2 * p >= M1^2` and `M2 <= M1 * (D + C * M1)` with `M1 > 0`,
    then `p * (D + C * M1) >= M1`. -/
theorem paley_zygmund_sub_unit (p M1 M2 D C : Nat)
    (hM1 : 0 < M1)
    (hpz : M1 * M1 ≤ M2 * p)
    (hvar : M2 ≤ M1 * (D + C * M1)) :
    M1 ≤ p * (D + C * M1) := by
  have h1 : M1 * M1 ≤ (M1 * (D + C * M1)) * p :=
    Nat.le_trans hpz (Nat.mul_le_mul_right p hvar)
  have h2 : M1 * M1 ≤ M1 * (p * (D + C * M1)) := by
    calc M1 * M1 ≤ M1 * (D + C * M1) * p := h1
      _ = M1 * ((D + C * M1) * p) := Nat.mul_assoc M1 (D + C * M1) p
      _ = M1 * (p * (D + C * M1)) := by rw [Nat.mul_comm (D + C * M1) p]
  exact Nat.le_of_mul_le_mul_left h2 hM1

/-- Sum of nonnegative values over a list. -/
def listSum : List Nat → Nat
  | [] => 0
  | x :: xs => x + listSum xs

/-- Count of strictly positive entries in a list. -/
def countPos : List Nat → Nat
  | [] => 0
  | x :: xs => (if 0 < x then 1 else 0) + countPos xs

/-- Multiplicity-cap counting lemma: if every entry of `ns` is bounded by `K0`,
    then `listSum ns ≤ K0 * countPos ns`. -/
theorem listSum_le_cap_mul_countPos (K0 : Nat) :
    ∀ ns : List Nat, (∀ x ∈ ns, x ≤ K0) → listSum ns ≤ K0 * countPos ns
  | [], _ => by simp [listSum, countPos]
  | x :: xs, hcap => by
    have hx : x ≤ K0 := hcap x (by simp)
    have hxs : ∀ y ∈ xs, y ≤ K0 := fun y hy => hcap y (by simp [hy])
    have ih := listSum_le_cap_mul_countPos K0 xs hxs
    by_cases hpos : 0 < x
    · simp only [listSum, countPos, hpos, ↓reduceIte]
      rw [Nat.mul_add, Nat.mul_one]
      exact Nat.add_le_add hx ih
    · have hx0 : x = 0 := Nat.eq_zero_of_not_pos hpos
      rw [hx0]
      simp only [listSum, countPos, Nat.lt_irrefl, ↓reduceIte, Nat.zero_add]
      exact ih

/-- Every entry `x >= 1` contributes at least `1`, so `countPos xs ≤ listSum xs`. -/
theorem countPos_le_listSum : ∀ xs : List Nat, countPos xs ≤ listSum xs
  | [] => by simp [countPos, listSum]
  | x :: xs => by
    have ih := countPos_le_listSum xs
    by_cases hpos : 0 < x
    · simp only [countPos, listSum, hpos, ↓reduceIte]
      exact Nat.add_le_add hpos ih
    · simp only [countPos, listSum, hpos, ↓reduceIte, Nat.zero_add]
      exact Nat.le_trans ih (Nat.le_add_left _ _)

/-- Sum of squares of a list of natural numbers. -/
def listSumSq : List Nat → Nat
  | [] => 0
  | x :: xs => x * x + listSumSq xs

/-- Exact sum-of-squares domination: `sum L_j^2 <= (sum L_j)^2` over any finite number of fan fields. -/
theorem listSumSq_le_sq_listSum : ∀ xs : List Nat, listSumSq xs ≤ listSum xs * listSum xs
  | [] => by simp [listSumSq, listSum]
  | x :: xs => by
    have ih := listSumSq_le_sq_listSum xs
    simp only [listSumSq, listSum]
    have hexp : (x + listSum xs) * (x + listSum xs) =
        x * x + listSum xs * listSum xs + 2 * (x * listSum xs) := by
      have h1 : (x + listSum xs) * (x + listSum xs) =
          x * x + x * listSum xs + (listSum xs * x + listSum xs * listSum xs) := by
        rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
      rw [Nat.mul_comm (listSum xs) x] at h1
      omega
    rw [hexp]
    have hstep := Nat.add_le_add_left ih (x * x)
    exact Nat.le_trans hstep (Nat.le_add_right _ _)

/-- One-step triangular peeling: if row `i` is the first row with `c i = true`
    and every row `j > i` has `P j i = false`, while `P i i = true`,
    then column `i` receives a single `true` contribution (from row `i`). -/
theorem triangular_pivot_unique_nonzero {n : Nat} (c : Fin n → Bool)
    (P : Fin n → Fin n → Bool)
    (hdiag : ∀ i, P i i = true)
    (htri : ∀ i j : Fin n, i.val < j.val → P j i = false)
    (i : Fin n) (hci : c i = true)
    (hbelow : ∀ j : Fin n, j.val < i.val → c j = false) :
    ∀ j : Fin n, (c j && P j i) = (decide (j = i)) := by
  intro j
  by_cases heq : j = i
  · subst heq; simp [hci, hdiag]
  · simp only [heq, decide_false]
    have hne : j.val ≠ i.val := fun h => heq (Fin.ext h)
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · simp [hbelow j hlt]
    · simp [htri i j hgt]

/-- Strip primitivity bound: in Brown's prime-denominator strip (`3M < 4Q <= 4M`,
    `2M < 4rf <= 3M`, `2V < 4b <= 3V`, `MV <= 16(rf*b - Q*a) <= 2MV`), every integer
    pair `(a, b)` satisfies `0 < a < b` automatically; hence primality of `b` forces
    `gcd(a, b) = 1` deterministically with no congruence exceptions. -/
theorem strip_forces_pos_lt_den (M Q rf V b : Nat) (a : Int)
    (hM : 0 < M) (hV : 0 < V)
    (hQ1 : 3 * M < 4 * Q) (_hQ2 : 4 * Q ≤ 4 * M)
    (hrf1 : 2 * M < 4 * rf) (hrf2 : 4 * rf ≤ 3 * M)
    (hb1 : 2 * V < 4 * b) (_hb2 : 4 * b ≤ 3 * V)
    (hs1 : (M * V : Int) ≤ 16 * ((rf : Int) * b - (Q : Int) * a))
    (hs2 : 16 * ((rf : Int) * b - (Q : Int) * a) ≤ 2 * (M * V : Int)) :
    0 < a ∧ a < (b : Int) := by
  have hMV : 0 < M * V := Nat.mul_pos hM hV
  have hQpos : 0 < Q := by omega
  have hbpos : 0 < b := by omega
  have hrfb_lo : 4 * (M * V) < 16 * (rf * b) := by
    have h1 : (2 * M) * (2 * V) < (4 * rf) * (4 * b) :=
      Nat.mul_lt_mul_of_lt_of_lt hrf1 hb1
    have h2 : (2 * M) * (2 * V) = 4 * (M * V) := by
      calc (2 * M) * (2 * V) = 2 * (M * (2 * V)) := Nat.mul_assoc 2 M (2 * V)
        _ = 2 * (2 * (M * V)) := by rw [Nat.mul_left_comm M 2 V]
        _ = 4 * (M * V) := by rw [← Nat.mul_assoc]
    have h3 : (4 * rf) * (4 * b) = 16 * (rf * b) := by
      calc (4 * rf) * (4 * b) = 4 * (rf * (4 * b)) := Nat.mul_assoc 4 rf (4 * b)
        _ = 4 * (4 * (rf * b)) := by rw [Nat.mul_left_comm rf 4 b]
        _ = 16 * (rf * b) := by rw [← Nat.mul_assoc]
    omega
  have hrfb_lo_z : (4 * ((M : Int) * V)) < 16 * ((rf : Int) * b) := by
    have h : ((4 * (M * V) : Nat) : Int) < ((16 * (rf * b) : Nat) : Int) :=
      Int.ofNat_lt.mpr hrfb_lo
    simpa [Int.natCast_mul] using h
  have hQa_pos : (0 : Int) < (16 * Q : Int) * a := by
    have h1 : (16 * Q : Int) * a = 16 * ((Q : Int) * a) := by
      rw [Int.mul_assoc]
    have hMVz : (0 : Int) < ((M * V : Nat) : Int) := Int.ofNat_lt.mpr hMV
    have hMVz' : (0 : Int) < (M : Int) * (V : Int) := by simpa [Int.natCast_mul] using hMVz
    omega
  have ha_pos : 0 < a := by
    by_cases h : 0 < a
    · exact h
    · have hle : a ≤ 0 := by omega
      have hQnn : (0 : Int) ≤ (16 * Q : Int) := by omega
      have h2 : (16 * Q : Int) * a ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos hQnn hle
      omega
  have hrfb_hi : 16 * (rf * b) ≤ 12 * (M * b) := by
    have h1 : (4 * rf) * (4 * b) ≤ (3 * M) * (4 * b) := Nat.mul_le_mul_right (4 * b) hrf2
    have h2 : (4 * rf) * (4 * b) = 16 * (rf * b) := by
      calc (4 * rf) * (4 * b) = 4 * (rf * (4 * b)) := Nat.mul_assoc 4 rf (4 * b)
        _ = 4 * (4 * (rf * b)) := by rw [Nat.mul_left_comm rf 4 b]
        _ = 16 * (rf * b) := by rw [← Nat.mul_assoc]
    have h3 : (3 * M) * (4 * b) = 12 * (M * b) := by
      calc (3 * M) * (4 * b) = 3 * (M * (4 * b)) := Nat.mul_assoc 3 M (4 * b)
        _ = 3 * (4 * (M * b)) := by rw [Nat.mul_left_comm M 4 b]
        _ = 12 * (M * b) := by rw [← Nat.mul_assoc]
    omega
  have hQb_gt : 12 * (M * b) < 16 * (Q * b) := by
    have h1 : (3 * M) * (4 * b) < (4 * Q) * (4 * b) :=
      Nat.mul_lt_mul_of_pos_right hQ1 (by omega)
    have h2 : (3 * M) * (4 * b) = 12 * (M * b) := by
      calc (3 * M) * (4 * b) = 3 * (M * (4 * b)) := Nat.mul_assoc 3 M (4 * b)
        _ = 3 * (4 * (M * b)) := by rw [Nat.mul_left_comm M 4 b]
        _ = 12 * (M * b) := by rw [← Nat.mul_assoc]
    have h3 : (4 * Q) * (4 * b) = 16 * (Q * b) := by
      calc (4 * Q) * (4 * b) = 4 * (Q * (4 * b)) := Nat.mul_assoc 4 Q (4 * b)
        _ = 4 * (4 * (Q * b)) := by rw [Nat.mul_left_comm Q 4 b]
        _ = 16 * (Q * b) := by rw [← Nat.mul_assoc]
    omega
  have hrfb_lt_Qb : 16 * (rf * b) < 16 * (Q * b) := Nat.lt_of_le_of_lt hrfb_hi hQb_gt
  have hrfb_lt_Qb_z : 16 * ((rf : Int) * b) < (16 * Q : Int) * b := by
    have h : ((16 * (rf * b) : Nat) : Int) < ((16 * (Q * b) : Nat) : Int) :=
      Int.ofNat_lt.mpr hrfb_lt_Qb
    have h1 : ((16 * (Q * b) : Nat) : Int) = (16 * Q : Int) * b := by
      simp [Int.natCast_mul, Int.mul_assoc]
    simpa [Int.natCast_mul, h1] using h
  have hQa_lt : (16 * Q : Int) * a < (16 * Q : Int) * b := by
    have h1 : (16 * Q : Int) * a = 16 * ((Q : Int) * a) := by rw [Int.mul_assoc]
    have hMVz : (0 : Int) < (M : Int) * (V : Int) := by
      simpa [Int.natCast_mul] using Int.ofNat_lt.mpr hMV
    omega
  have ha_lt : a < (b : Int) := by
    by_cases h : a < (b : Int)
    · exact h
    · have hge : (b : Int) ≤ a := by omega
      have hQnn : (0 : Int) ≤ (16 * Q : Int) := by omega
      have h2 : (16 * Q : Int) * b ≤ (16 * Q : Int) * a := Int.mul_le_mul_of_nonneg_left hge hQnn
      omega
  exact ⟨ha_pos, ha_lt⟩

/-- Count of `true` entries in a Boolean list. -/
def countTrue : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + countTrue bs

/-- XOR parity of a Boolean list (representing the common private-row parity column). -/
def xorList : List Bool → Bool
  | [] => false
  | b :: bs => xor b (xorList bs)

private theorem xorList_eq_odd (bs : List Bool) :
    xorList bs = decide (countTrue bs % 2 = 1) := by
  induction bs with
  | nil => rfl
  | cons b rest ih =>
    cases b
    · simp [xorList, countTrue, ih]
    · simp only [xorList, countTrue, ↓reduceIte, ih]
      by_cases h : countTrue rest % 2 = 1
      · simp [h]; omega
      · have h0 : countTrue rest % 2 = 0 := by omega
        simp [h]; omega

/-- Common parity-column certification for Brown's Private Switch (`Lemma 3.1`):
    if a binary kernel vector has XOR parity `false` across its private rows (enforced
    by the common `1`-on-private / `0`-on-pivot parity column) and at least one `true`
    private entry (enforced by triangular pivot independence + feasible mark), then the
    selected private subset has even cardinality `>= 2`. -/
theorem nonempty_even_private_support (priv : List Bool)
    (hpar : xorList priv = false)
    (hnonempty : 0 < countTrue priv) :
    countTrue priv % 2 = 0 ∧ 2 ≤ countTrue priv := by
  rw [xorList_eq_odd] at hpar
  have hne1 : countTrue priv % 2 ≠ 1 := by
    intro h1
    rw [h1] at hpar
    contradiction
  omega

/-- Deterministic raw-strip upper bound (`|Omega| <= 32 * V^2 / p`):
    when `p <= V^2` and `<= 8 * V^2 / p + 1` parallel lines of the congruence lattice
    each meet the prime-denominator strip in at most `3` points, the total raw strip
    cardinality is at most `27 * V^2 / p <= 32 * V^2 / p` (valid even when `p > V`). -/
theorem strip_lattice_count_le (V p : Nat) (hp : 0 < p) (hVp : p ≤ V * V) :
    3 * (8 * (V * V) / p + 1) ≤ 32 * (V * V) / p := by
  have hq : 1 ≤ V * V / p := (Nat.le_div_iff_mul_le hp).mpr (by simpa using hVp)
  have h1 : 8 * (V * V) / p + 1 ≤ 9 * (V * V) / p := by
    have hmul : 8 * (V * V) + p ≤ 9 * (V * V) := by omega
    have hdiv : (8 * (V * V) + p) / p ≤ 9 * (V * V) / p := Nat.div_le_div_right hmul
    rw [Nat.add_div_right _ hp] at hdiv
    exact hdiv
  have h2 : 3 * (9 * (V * V) / p) ≤ 27 * (V * V) / p := by
    have hmod : p * (9 * (V * V) / p) ≤ 9 * (V * V) := Nat.mul_div_le (9 * (V * V)) p
    have hmul3 : p * (3 * (9 * (V * V) / p)) ≤ 27 * (V * V) := by
      have h3 : p * (3 * (9 * (V * V) / p)) = 3 * (p * (9 * (V * V) / p)) := by
        rw [Nat.mul_left_comm]
      rw [h3]
      omega
    exact (Nat.le_div_iff_mul_le hp).mpr (by rw [Nat.mul_comm]; exact hmul3)
  have h3 : 27 * (V * V) / p ≤ 32 * (V * V) / p :=
    Nat.div_le_div_right (by omega)
  exact Nat.le_trans (Nat.mul_le_mul_left 3 h1) (Nat.le_trans h2 h3)

end FanPoisson
