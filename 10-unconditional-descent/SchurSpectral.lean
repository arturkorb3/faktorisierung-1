import Std

/-!
# SchurSpectral

Formal verification of the finite spectral and Markov inequalities underlying
Lemma 2.2 (the Schur–Gershgorin bound on the twisted-character Gram matrix `G = T T*`):
1. Elementary AM–GM bound `2 * |a * b| <= a^2 + b^2` over `Int`.
2. Discrete Schur–Gershgorin quadratic-form bound: for any finite symmetric matrix `G`
   with row `L^1`-norm bounded by `R`, `|sum_{i, j} y_i y_j G_{i, j}| <= R * sum_i y_i^2`.
3. Finite discrete Markov counting bound: `B * #{x in L : x >= B} <= sum L`.
-/

namespace SchurSpectral

/-- Elementary integer AM–GM bound: `2 * |a * b| <= a^2 + b^2`. -/
theorem two_mul_abs_mul_le_sq_add_sq (a b : Int) :
    2 * (a * b).natAbs ≤ a.natAbs * a.natAbs + b.natAbs * b.natAbs := by
  have hsq : 0 ≤ (Int.ofNat a.natAbs - Int.ofNat b.natAbs) *
      (Int.ofNat a.natAbs - Int.ofNat b.natAbs) := by
    let d : Int := Int.ofNat a.natAbs - Int.ofNat b.natAbs
    change 0 ≤ d * d
    rcases Int.le_total 0 d with h | h
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
  have hexp : (Int.ofNat a.natAbs - Int.ofNat b.natAbs) *
      (Int.ofNat a.natAbs - Int.ofNat b.natAbs) =
      Int.ofNat (a.natAbs * a.natAbs + b.natAbs * b.natAbs) -
      Int.ofNat (2 * (a.natAbs * b.natAbs)) := by
    let x : Int := Int.ofNat a.natAbs
    let y : Int := Int.ofNat b.natAbs
    have h2 : Int.ofNat (2 * (a.natAbs * b.natAbs)) = 2 * (x * y) := rfl
    have hadd : Int.ofNat (a.natAbs * a.natAbs + b.natAbs * b.natAbs) = x * x + y * y := rfl
    rw [hadd, h2]
    change (x - y) * (x - y) = x * x + y * y - 2 * (x * y)
    have e1 : (x - y) * (x - y) = x * x - x * y - (y * x - y * y) := by
      rw [Int.sub_mul, Int.mul_sub, Int.mul_sub]
    rw [e1, Int.mul_comm y x]
    omega
  have hle : Int.ofNat (2 * (a.natAbs * b.natAbs)) ≤
      Int.ofNat (a.natAbs * a.natAbs + b.natAbs * b.natAbs) := by omega
  rw [Int.natAbs_mul]
  exact Int.ofNat_le.mp hle

/-- Sum of `Nat` values over a list. -/
def sumNat : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumNat xs

/-- Helper: `sumNat` respects pointwise upper bounds. -/
theorem sumNat_le_sumNat {α : Type} (f g : α → Nat) :
    ∀ l : List α, (∀ x ∈ l, f x ≤ g x) → sumNat (l.map f) ≤ sumNat (l.map g)
  | [], _ => by simp [sumNat]
  | a :: t, h => by
    simp only [List.map_cons, sumNat]
    exact Nat.add_le_add (h a (by simp)) (sumNat_le_sumNat f g t (fun x hx => h x (by simp [hx])))

/-- Helper: pulling a constant factor out of `sumNat`. -/
theorem sumNat_map_mul_left {α : Type} (c : Nat) (f : α → Nat) :
    ∀ l : List α, sumNat (l.map (fun x => c * f x)) = c * sumNat (l.map f)
  | [] => by simp [sumNat]
  | a :: t => by
    simp only [List.map_cons, sumNat, sumNat_map_mul_left c f t, Nat.mul_add]

/-- Helper: `sumNat` distributes over pointwise sums. -/
theorem sumNat_map_add {α : Type} (f g : α → Nat) :
    ∀ l : List α, sumNat (l.map (fun x => f x + g x)) = sumNat (l.map f) + sumNat (l.map g)
  | [] => by simp [sumNat]
  | a :: t => by
    simp only [List.map_cons, sumNat, sumNat_map_add f g t]
    omega

/-- Double-sum interchange for `sumNat`. -/
theorem sumNat_swap {α β : Type} (f : α → β → Nat) :
    ∀ (la : List α) (lb : List β),
      sumNat (la.map (fun a => sumNat (lb.map (fun b => f a b)))) =
      sumNat (lb.map (fun b => sumNat (la.map (fun a => f a b))))
  | [], lb => by
    induction lb with
    | nil => simp [sumNat]
    | cons b t ih =>
      simp only [List.map_nil, List.map_cons, sumNat, Nat.zero_add] at ih ⊢
      exact ih
  | a :: ta, lb => by
    simp only [List.map_cons, sumNat]
    rw [sumNat_swap f ta lb, ← sumNat_map_add]

/-- Discrete Schur–Gershgorin quadratic-form bound for any symmetric matrix `G`:
    if every row `L^1`-sum `sum_{j in idx} |G i j| <= R` and `|G i j| = |G j i|`,
    then `sum_{i, j in idx} |y i * y j * G i j| <= R * sum_{i in idx} (y i)^2`. -/
theorem schur_gershgorin_quadratic_bound {α : Type} (idx : List α)
    (G : α → α → Int) (y : α → Int) (R : Nat)
    (hsym : ∀ i j, (G i j).natAbs = (G j i).natAbs)
    (hrow : ∀ i ∈ idx, sumNat (idx.map (fun j => (G i j).natAbs)) ≤ R) :
    sumNat (idx.map (fun i => sumNat (idx.map (fun j => (y i * y j * G i j).natAbs)))) ≤
    R * sumNat (idx.map (fun i => (y i).natAbs * (y i).natAbs)) := by
  -- Multiply both sides by 2 and apply 2 |y_i y_j| <= y_i^2 + y_j^2 termwise!
  have h2 : 2 * sumNat (idx.map (fun i => sumNat (idx.map (fun j => (y i * y j * G i j).natAbs)))) ≤
      2 * (R * sumNat (idx.map (fun i => (y i).natAbs * (y i).natAbs))) := by
    rw [← sumNat_map_mul_left]
    have hinner :
        sumNat (idx.map (fun i => 2 * sumNat (idx.map (fun j => (y i * y j * G i j).natAbs)))) ≤
        sumNat (idx.map (fun i =>
          sumNat (idx.map (fun j =>
            ((y i).natAbs * (y i).natAbs + (y j).natAbs * (y j).natAbs) * (G i j).natAbs)))) := by
      apply sumNat_le_sumNat
      intro i _
      rw [← sumNat_map_mul_left]
      apply sumNat_le_sumNat
      intro j _
      rw [Int.natAbs_mul (y i * y j) (G i j)]
      have hgm := two_mul_abs_mul_le_sq_add_sq (y i) (y j)
      calc 2 * ((y i * y j).natAbs * (G i j).natAbs)
          = (2 * (y i * y j).natAbs) * (G i j).natAbs := (Nat.mul_assoc _ _ _).symm
        _ ≤ ((y i).natAbs * (y i).natAbs + (y j).natAbs * (y j).natAbs) * (G i j).natAbs :=
            Nat.mul_le_mul_right _ hgm
    -- Split the RHS into two symmetric double sums!
    have hsplit :
        sumNat (idx.map (fun i =>
          sumNat (idx.map (fun j =>
            ((y i).natAbs * (y i).natAbs + (y j).natAbs * (y j).natAbs) * (G i j).natAbs)))) =
        sumNat (idx.map (fun i =>
          (y i).natAbs * (y i).natAbs * sumNat (idx.map (fun j => (G i j).natAbs)))) +
        sumNat (idx.map (fun j =>
          (y j).natAbs * (y j).natAbs * sumNat (idx.map (fun i => (G j i).natAbs)))) := by
      have h1 : ∀ i,
          sumNat (idx.map (fun j =>
            ((y i).natAbs * (y i).natAbs + (y j).natAbs * (y j).natAbs) * (G i j).natAbs)) =
          (y i).natAbs * (y i).natAbs * sumNat (idx.map (fun j => (G i j).natAbs)) +
          sumNat (idx.map (fun j => (y j).natAbs * (y j).natAbs * (G i j).natAbs)) := by
        intro i
        have hm : idx.map (fun j => ((y i).natAbs * (y i).natAbs + (y j).natAbs * (y j).natAbs) * (G i j).natAbs) =
            idx.map (fun j => (y i).natAbs * (y i).natAbs * (G i j).natAbs + (y j).natAbs * (y j).natAbs * (G i j).natAbs) := by
          apply List.map_congr_left
          intro j _; exact Nat.add_mul _ _ _
        rw [hm, sumNat_map_add, sumNat_map_mul_left]
      have hmap1 : idx.map (fun i =>
          sumNat (idx.map (fun j =>
            ((y i).natAbs * (y i).natAbs + (y j).natAbs * (y j).natAbs) * (G i j).natAbs))) =
          idx.map (fun i =>
            (y i).natAbs * (y i).natAbs * sumNat (idx.map (fun j => (G i j).natAbs)) +
            sumNat (idx.map (fun j => (y j).natAbs * (y j).natAbs * (G i j).natAbs))) := by
        apply List.map_congr_left
        intro i _; exact h1 i
      rw [hmap1, sumNat_map_add]
      congr 1
      rw [sumNat_swap (fun i j => (y j).natAbs * (y j).natAbs * (G i j).natAbs) idx idx]
      congr 1
      apply List.map_congr_left
      intro j _
      rw [← sumNat_map_mul_left]
      congr 1
      apply List.map_congr_left
      intro i _
      rw [hsym i j]
    have hbound1 :
        sumNat (idx.map (fun i =>
          (y i).natAbs * (y i).natAbs * sumNat (idx.map (fun j => (G i j).natAbs)))) ≤
        R * sumNat (idx.map (fun i => (y i).natAbs * (y i).natAbs)) := by
      rw [← sumNat_map_mul_left]
      apply sumNat_le_sumNat
      intro i hi
      rw [Nat.mul_comm R]
      exact Nat.mul_le_mul_left _ (hrow i hi)
    have htot := Nat.le_trans hinner (by rw [hsplit]; exact Nat.add_le_add hbound1 hbound1)
    omega
  omega

/-- Finite discrete Markov counting bound: `B * #{x in L : x >= B} <= sum L`. -/
def countGe (B : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if B ≤ x then 1 else 0) + countGe B xs

theorem markov_count_le_sum (B : Nat) :
    ∀ L : List Nat, B * countGe B L ≤ sumNat L
  | [] => by simp [countGe, sumNat]
  | x :: xs => by
    have ih := markov_count_le_sum B xs
    by_cases h : B ≤ x
    · simp only [countGe, sumNat, h, ↓reduceIte, Nat.mul_add, Nat.mul_one]
      exact Nat.add_le_add h ih
    · simp only [countGe, sumNat, h, ↓reduceIte, Nat.zero_add]
      exact Nat.le_trans ih (Nat.le_add_left _ _)

/-- Helper: `2 * x * sumNat xs <= xs.length * (x * x) + sumNat (xs.map (fun y => y * y))`. -/
theorem two_mul_sum_le_len_sq_add_sum_sq (x : Nat) :
    ∀ xs : List Nat,
      2 * x * sumNat xs ≤ xs.length * (x * x) + sumNat (xs.map (fun y => y * y))
  | [] => by simp [sumNat]
  | y :: ys => by
    have ih := two_mul_sum_le_len_sq_add_sum_sq x ys
    have hgm : 2 * (x * y) ≤ x * x + y * y := by
      have h := two_mul_abs_mul_le_sq_add_sq (Int.ofNat x) (Int.ofNat y)
      rw [Int.natAbs_mul] at h
      simpa using h
    simp only [sumNat, List.map_cons, List.length_cons, Nat.mul_add, Nat.add_mul, Nat.one_mul] at ih ⊢
    have hassoc : 2 * x * y = 2 * (x * y) := Nat.mul_assoc 2 x y
    omega

/-- Finite Cauchy–Schwarz over genus-coset counts `L`:
    `(sumNat L)^2 <= L.length * sumNat (L.map (fun x => x * x))`.
    Used in Theorem 1 / Section 3.2 to show that pairing even `k_0 = 2r` split-prime
    ideals in the same genus coset hits the principal genus `Pic(O_k)^2` unconditionally. -/
theorem principal_genus_pairing_lower :
    ∀ L : List Nat,
      sumNat L * sumNat L ≤ L.length * sumNat (L.map (fun x => x * x))
  | [] => by simp [sumNat]
  | x :: xs => by
    have ih := principal_genus_pairing_lower xs
    have hcross := two_mul_sum_le_len_sq_add_sum_sq x xs
    simp only [sumNat, List.map_cons, List.length_cons]
    have hlhs : (x + sumNat xs) * (x + sumNat xs) =
        x * x + 2 * x * sumNat xs + sumNat xs * sumNat xs := by
      have e1 : (x + sumNat xs) * (x + sumNat xs) =
          x * x + x * sumNat xs + (sumNat xs * x + sumNat xs * sumNat xs) := by
        rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
      have e2 : sumNat xs * x = x * sumNat xs := Nat.mul_comm _ _
      have e3 : 2 * x * sumNat xs = x * sumNat xs + x * sumNat xs := by
        rw [Nat.two_mul, Nat.add_mul]
      omega
    have hrhs : (xs.length + 1) * (x * x + sumNat (xs.map (fun y => y * y))) =
        xs.length * (x * x) + xs.length * sumNat (xs.map (fun y => y * y)) +
        x * x + sumNat (xs.map (fun y => y * y)) := by
      rw [Nat.add_mul, Nat.mul_add, Nat.one_mul]
      omega
    rw [hlhs, hrhs]
    omega

end SchurSpectral
