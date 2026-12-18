import Std

/-!
Exact combinatorial 4-cycle decomposition of the second trace
Tr((M^T M)^2) = diag_4 + star_r + star_s + cycle_4 and nonnegativity
of all degenerate terms (Theorem 3 of Preprint VII / Querverbindung Q-2a).
Only Lean's standard library is used.
-/

namespace TraceDecomposition

theorem sq_nonneg (z : Int) : 0 ≤ z * z := by
  by_cases h : 0 ≤ z
  · exact Int.mul_nonneg h h
  · have h' : z ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'

/-- Fourfold sum of a function over a finite index list. -/
def sum4 (I : List Nat) (f : Nat → Nat → Nat → Nat → Int) : Int :=
  (I.map fun r1 => (I.map fun r2 => (I.map fun s1 => (I.map fun s2 => f r1 r2 s1 s2).sum).sum).sum).sum

/-- Exact Tr((M^T M)^2) = ∑_{r1,r2,s1,s2} M(r1,s1) M(r2,s1) M(r2,s2) M(r1,s2). -/
def trace4 (I : List Nat) (M : Nat → Nat → Int) : Int :=
  sum4 I fun r1 r2 s1 s2 => M r1 s1 * M r2 s1 * M r2 s2 * M r1 s2

/-- Diagonal 4th-power term: r1 = r2 and s1 = s2. -/
def diag4 (I : List Nat) (M : Nat → Nat → Int) : Int :=
  sum4 I fun r1 r2 s1 s2 =>
    if r1 = r2 ∧ s1 = s2 then M r1 s1 * M r2 s1 * M r2 s2 * M r1 s2 else 0

/-- Row-star term: r1 = r2 and s1 ≠ s2. -/
def starR (I : List Nat) (M : Nat → Nat → Int) : Int :=
  sum4 I fun r1 r2 s1 s2 =>
    if r1 = r2 ∧ s1 ≠ s2 then M r1 s1 * M r2 s1 * M r2 s2 * M r1 s2 else 0

/-- Column-star term: r1 ≠ r2 and s1 = s2. -/
def starS (I : List Nat) (M : Nat → Nat → Int) : Int :=
  sum4 I fun r1 r2 s1 s2 =>
    if r1 ≠ r2 ∧ s1 = s2 then M r1 s1 * M r2 s1 * M r2 s2 * M r1 s2 else 0

/-- Genuine 4-cycle term: r1 ≠ r2 and s1 ≠ s2. -/
def cycle4 (I : List Nat) (M : Nat → Nat → Int) : Int :=
  sum4 I fun r1 r2 s1 s2 =>
    if r1 ≠ r2 ∧ s1 ≠ s2 then M r1 s1 * M r2 s1 * M r2 s2 * M r1 s2 else 0

theorem list_sum_add (I : List Nat) (f g : Nat → Int) :
    (I.map fun x => f x + g x).sum = (I.map f).sum + (I.map g).sum := by
  induction I with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    omega

theorem list_sum_nonneg (I : List Nat) (f : Nat → Int) (hf : ∀ x, 0 ≤ f x) :
    0 ≤ (I.map f).sum := by
  induction I with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Int.add_nonneg (hf a) ih

theorem sum4_add (I : List Nat) (f g : Nat → Nat → Nat → Nat → Int) :
    sum4 I (fun r1 r2 s1 s2 => f r1 r2 s1 s2 + g r1 r2 s1 s2) =
      sum4 I f + sum4 I g := by
  unfold sum4
  have h1 : ∀ r1 r2 s1,
      (I.map fun s2 => f r1 r2 s1 s2 + g r1 r2 s1 s2).sum =
      (I.map fun s2 => f r1 r2 s1 s2).sum + (I.map fun s2 => g r1 r2 s1 s2).sum :=
    fun r1 r2 s1 => list_sum_add I _ _
  simp only [h1]
  have h2 : ∀ r1 r2,
      (I.map fun s1 => (I.map fun s2 => f r1 r2 s1 s2).sum + (I.map fun s2 => g r1 r2 s1 s2).sum).sum =
      (I.map fun s1 => (I.map fun s2 => f r1 r2 s1 s2).sum).sum +
      (I.map fun s1 => (I.map fun s2 => g r1 r2 s1 s2).sum).sum :=
    fun r1 r2 => list_sum_add I _ _
  simp only [h2]
  have h3 : ∀ r1,
      (I.map fun r2 =>
        (I.map fun s1 => (I.map fun s2 => f r1 r2 s1 s2).sum).sum +
        (I.map fun s1 => (I.map fun s2 => g r1 r2 s1 s2).sum).sum).sum =
      (I.map fun r2 => (I.map fun s1 => (I.map fun s2 => f r1 r2 s1 s2).sum).sum).sum +
      (I.map fun r2 => (I.map fun s1 => (I.map fun s2 => g r1 r2 s1 s2).sum).sum).sum :=
    fun r1 => list_sum_add I _ _
  simp only [h3]
  exact list_sum_add I _ _

theorem sum4_nonneg (I : List Nat) (f : Nat → Nat → Nat → Nat → Int)
    (hf : ∀ r1 r2 s1 s2, 0 ≤ f r1 r2 s1 s2) :
    0 ≤ sum4 I f := by
  unfold sum4
  exact list_sum_nonneg I _ fun r1 =>
    list_sum_nonneg I _ fun r2 =>
      list_sum_nonneg I _ fun s1 =>
        list_sum_nonneg I _ fun s2 => hf r1 r2 s1 s2

/-- Exact 4-class partition of Tr((M^T M)^2) (Theorem 3 / Q-2a). -/
theorem trace4_decomp (I : List Nat) (M : Nat → Nat → Int) :
    trace4 I M = diag4 I M + starR I M + starS I M + cycle4 I M := by
  unfold trace4 diag4 starR starS cycle4
  rw [← sum4_add, ← sum4_add, ← sum4_add]
  congr 1
  funext r1 r2 s1 s2
  by_cases hr : r1 = r2 <;> by_cases hs : s1 = s2 <;> simp [hr, hs]

/-- Every degenerate class (diag_4, star_r, star_s) is strictly nonnegative. -/
theorem diag4_nonneg (I : List Nat) (M : Nat → Nat → Int) : 0 ≤ diag4 I M := by
  apply sum4_nonneg
  intro r1 r2 s1 s2
  by_cases h : r1 = r2 ∧ s1 = s2
  · simp only [h.1, h.2, and_self, ite_true]
    have heq : M r2 s2 * M r2 s2 * M r2 s2 * M r2 s2 = (M r2 s2 * M r2 s2) * (M r2 s2 * M r2 s2) := by ac_rfl
    rw [heq]; exact sq_nonneg _
  · simp [h]

theorem starR_nonneg (I : List Nat) (M : Nat → Nat → Int) : 0 ≤ starR I M := by
  apply sum4_nonneg
  intro r1 r2 s1 s2
  split
  · rename_i h
    rw [h.1]
    have heq : M r2 s1 * M r2 s1 * M r2 s2 * M r2 s2 = (M r2 s1 * M r2 s2) * (M r2 s1 * M r2 s2) := by ac_rfl
    rw [heq]; exact sq_nonneg _
  · decide

theorem starS_nonneg (I : List Nat) (M : Nat → Nat → Int) : 0 ≤ starS I M := by
  apply sum4_nonneg
  intro r1 r2 s1 s2
  split
  · rename_i h
    rw [h.2]
    have heq : M r1 s2 * M r2 s2 * M r2 s2 * M r1 s2 = (M r1 s2 * M r2 s2) * (M r1 s2 * M r2 s2) := by ac_rfl
    rw [heq]; exact sq_nonneg _
  · decide

theorem list_sum_mul_left (I : List Nat) (a : Nat → Int) (c : Int) :
    (I.map fun s => c * a s).sum = c * (I.map a).sum := by
  induction I with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, ih, Int.mul_add]

theorem list_sum_mul_right (I : List Nat) (a : Nat → Int) (c : Int) :
    (I.map fun s => a s * c).sum = (I.map a).sum * c := by
  induction I with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, ih, Int.add_mul]

/-- Bilinear factorization: (∑_s a(s))^2 = ∑_{s1, s2} a(s1) a(s2). -/
theorem sum_mul_sum (I : List Nat) (a : Nat → Int) :
    (I.map a).sum * (I.map a).sum =
      (I.map fun s1 => (I.map fun s2 => a s1 * a s2).sum).sum := by
  have hstep : (I.map fun s1 => (I.map fun s2 => a s1 * a s2).sum) =
      (I.map fun s1 => a s1 * (I.map a).sum) := by
    apply List.map_congr_left
    intro s1 _
    exact list_sum_mul_left I a (a s1)
  rw [hstep, list_sum_mul_right I a (I.map a).sum]

/-- Nonnegativity of Tr((M^T M)^2) = ∑_{r1, r2} ((M M^T)_{r1, r2})^2 >= 0. -/
theorem trace4_nonneg (I : List Nat) (M : Nat → Nat → Int) : 0 ≤ trace4 I M := by
  unfold trace4 sum4
  apply list_sum_nonneg; intro r1
  apply list_sum_nonneg; intro r2
  have hfac :
      (I.map fun s1 => (I.map fun s2 => M r1 s1 * M r2 s1 * M r2 s2 * M r1 s2).sum).sum =
      (I.map fun s => M r1 s * M r2 s).sum * (I.map fun s => M r1 s * M r2 s).sum := by
    rw [sum_mul_sum I (fun s => M r1 s * M r2 s)]
    congr 1
    apply List.map_congr_left
    intro s1 _
    congr 1
    apply List.map_congr_left
    intro s2 _
    ac_rfl
  rw [hfac]
  exact sq_nonneg _

/-- Exact lower bound on the genuine 4-cycle term from Tr((M^T M)^2) >= 0. -/
theorem cycle4_lower_bound (I : List Nat) (M : Nat → Nat → Int) :
    -(diag4 I M + starR I M + starS I M) ≤ cycle4 I M := by
  have hdec := trace4_decomp I M
  have hnn := trace4_nonneg I M
  omega

#print axioms trace4_decomp
#print axioms diag4_nonneg
#print axioms starR_nonneg
#print axioms starS_nonneg
#print axioms trace4_nonneg
#print axioms cycle4_lower_bound

end TraceDecomposition
