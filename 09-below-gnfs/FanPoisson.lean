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

end FanPoisson
