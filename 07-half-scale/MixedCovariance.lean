import Std

/-!
Finite weighted Cauchy-Schwarz matrix bound and rational full-rank
deduction from the mixed covariance form Q_0(z) in Preprint VII
(Theorem 1 / LVIII, Section 2). Only Lean's standard library is used.
-/

namespace MixedCovariance

theorem sq_nonneg (z : Int) : 0 ≤ z * z := by
  by_cases h : 0 ≤ z
  · exact Int.mul_nonneg h h
  · have h' : z ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'

/-- Inner product and quadratic sums for weighted Cauchy-Schwarz. -/
def wDot (ts : List (Int × Int × Int)) : Int :=
  (ts.map (fun t => t.1 * t.2.1 * t.2.2)).sum

def wSq1 (ts : List (Int × Int × Int)) : Int :=
  (ts.map (fun t => t.1 * (t.2.1 * t.2.1))).sum

def wSq2 (ts : List (Int × Int × Int)) : Int :=
  (ts.map (fun t => t.1 * (t.2.2 * t.2.2))).sum

/-- All weights w_k >= 0. -/
def AllNonneg (ts : List (Int × Int × Int)) : Prop :=
  ∀ t, t ∈ ts → 0 ≤ t.1

theorem wSq1_nonneg (ts : List (Int × Int × Int)) (hw : AllNonneg ts) : 0 ≤ wSq1 ts := by
  induction ts with
  | nil => simp [wSq1]
  | cons t ts ih =>
    simp only [wSq1, List.map_cons, List.sum_cons]
    have ht : 0 ≤ t.1 := hw t List.mem_cons_self
    have hrest : AllNonneg ts := fun x hx => hw x (List.mem_cons_of_mem t hx)
    exact Int.add_nonneg (Int.mul_nonneg ht (sq_nonneg t.2.1)) (ih hrest)

theorem wSq2_nonneg (ts : List (Int × Int × Int)) (hw : AllNonneg ts) : 0 ≤ wSq2 ts := by
  induction ts with
  | nil => simp [wSq2]
  | cons t ts ih =>
    simp only [wSq2, List.map_cons, List.sum_cons]
    have ht : 0 ≤ t.1 := hw t List.mem_cons_self
    have hrest : AllNonneg ts := fun x hx => hw x (List.mem_cons_of_mem t hx)
    exact Int.add_nonneg (Int.mul_nonneg ht (sq_nonneg t.2.2)) (ih hrest)

/-- Weighted Cauchy-Schwarz inequality (exact core of LVIII, 06-Form.md):
    For any nonnegative weights w_k >= 0 (e.g. w_(r,s) = nu(r) nu(s) |H_(r,s)|)
    and arbitrary integers z_k, y_k:
      (∑ w_k z_k y_k)^2 <= (∑ w_k z_k^2) (∑ w_k y_k^2). -/
theorem weighted_cauchy_schwarz (ts : List (Int × Int × Int)) (hw : AllNonneg ts) :
    wDot ts * wDot ts ≤ wSq1 ts * wSq2 ts := by
  induction ts with
  | nil => simp [wDot, wSq1, wSq2]
  | cons t ts ih =>
    have ht : 0 ≤ t.1 := hw t List.mem_cons_self
    have hrest : AllNonneg ts := fun x hx => hw x (List.mem_cons_of_mem t hx)
    have hih := ih hrest
    have hS1 := wSq1_nonneg ts hrest
    have hS2 := wSq2_nonneg ts hrest
    simp only [wDot, wSq1, wSq2, List.map_cons, List.sum_cons]
    change (t.1 * t.2.1 * t.2.2 + wDot ts) * (t.1 * t.2.1 * t.2.2 + wDot ts) ≤
      (t.1 * (t.2.1 * t.2.1) + wSq1 ts) * (t.1 * (t.2.2 * t.2.2) + wSq2 ts)
    have hwa2 : 0 ≤ t.1 * (t.2.1 * t.2.1) := Int.mul_nonneg ht (sq_nonneg t.2.1)
    have hwb2 : 0 ≤ t.1 * (t.2.2 * t.2.2) := Int.mul_nonneg ht (sq_nonneg t.2.2)
    have hmix : 2 * (t.1 * t.2.1 * t.2.2 * wDot ts) ≤
        t.1 * (t.2.1 * t.2.1) * wSq2 ts + t.1 * (t.2.2 * t.2.2) * wSq1 ts := by
      by_cases h0 : wSq1 ts = 0
      · rw [h0, Int.zero_mul] at hih
        have hD0 : wDot ts = 0 := by
          by_cases he : wDot ts = 0
          · exact he
          · have hpos : 0 < wDot ts * wDot ts := by
              by_cases hlt : wDot ts < 0
              · exact Int.mul_pos_of_neg_of_neg hlt hlt
              · exact Int.mul_pos (by omega) (by omega)
            omega
        rw [hD0, Int.mul_zero, Int.mul_zero]
        exact Int.add_nonneg (Int.mul_nonneg hwa2 hS2) (Int.mul_nonneg hwb2 hS1)
      · have hS1pos : 0 < wSq1 ts := by omega
        have ht1 : 0 ≤ t.1 * ((t.2.2 * wSq1 ts - t.2.1 * wDot ts) * (t.2.2 * wSq1 ts - t.2.1 * wDot ts)) :=
          Int.mul_nonneg ht (sq_nonneg _)
        have ht2 : 0 ≤ t.1 * (t.2.1 * t.2.1) * (wSq1 ts * wSq2 ts - wDot ts * wDot ts) :=
          Int.mul_nonneg hwa2 (by omega)
        have halg : wSq1 ts * (t.1 * (t.2.1 * t.2.1) * wSq2 ts + t.1 * (t.2.2 * t.2.2) * wSq1 ts -
              2 * (t.1 * t.2.1 * t.2.2 * wDot ts)) =
            t.1 * ((t.2.2 * wSq1 ts - t.2.1 * wDot ts) * (t.2.2 * wSq1 ts - t.2.1 * wDot ts)) +
            t.1 * (t.2.1 * t.2.1) * (wSq1 ts * wSq2 ts - wDot ts * wDot ts) := by
          have hl1 : (t.2.2 * wSq1 ts - t.2.1 * wDot ts) * (t.2.2 * wSq1 ts - t.2.1 * wDot ts) =
              (t.2.2 * wSq1 ts) * (t.2.2 * wSq1 ts) - 2 * ((t.2.2 * wSq1 ts) * (t.2.1 * wDot ts)) +
              (t.2.1 * wDot ts) * (t.2.1 * wDot ts) := by
            rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm (t.2.1 * wDot ts) (t.2.2 * wSq1 ts)]; omega
          rw [hl1, Int.mul_add, Int.mul_sub, Int.mul_sub, Int.mul_sub, Int.mul_add]
          have e1 : wSq1 ts * (t.1 * (t.2.1 * t.2.1) * wSq2 ts) =
              t.1 * (t.2.1 * t.2.1) * (wSq1 ts * wSq2 ts) := by ac_rfl
          have e2 : wSq1 ts * (t.1 * (t.2.2 * t.2.2) * wSq1 ts) =
              t.1 * ((t.2.2 * wSq1 ts) * (t.2.2 * wSq1 ts)) := by ac_rfl
          have e3 : wSq1 ts * (2 * (t.1 * t.2.1 * t.2.2 * wDot ts)) =
              t.1 * (2 * ((t.2.2 * wSq1 ts) * (t.2.1 * wDot ts))) := by ac_rfl
          have e4 : t.1 * ((t.2.1 * wDot ts) * (t.2.1 * wDot ts)) =
              t.1 * (t.2.1 * t.2.1) * (wDot ts * wDot ts) := by ac_rfl
          rw [e1, e2, e3, e4]
          omega
        by_cases hok : 2 * (t.1 * t.2.1 * t.2.2 * wDot ts) ≤
            t.1 * (t.2.1 * t.2.1) * wSq2 ts + t.1 * (t.2.2 * t.2.2) * wSq1 ts
        · exact hok
        · have hneg : t.1 * (t.2.1 * t.2.1) * wSq2 ts + t.1 * (t.2.2 * t.2.2) * wSq1 ts -
              2 * (t.1 * t.2.1 * t.2.2 * wDot ts) < 0 := by omega
          have hbad := Int.mul_neg_of_pos_of_neg hS1pos hneg
          omega
    have hL : (t.1 * t.2.1 * t.2.2 + wDot ts) * (t.1 * t.2.1 * t.2.2 + wDot ts) =
        (t.1 * t.2.1 * t.2.2) * (t.1 * t.2.1 * t.2.2) + 2 * (t.1 * t.2.1 * t.2.2 * wDot ts) + wDot ts * wDot ts := by
      rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm (wDot ts) (t.1 * t.2.1 * t.2.2)]; omega
    have hR : (t.1 * (t.2.1 * t.2.1) + wSq1 ts) * (t.1 * (t.2.2 * t.2.2) + wSq2 ts) =
        (t.1 * t.2.1 * t.2.2) * (t.1 * t.2.1 * t.2.2) + t.1 * (t.2.1 * t.2.1) * wSq2 ts +
        t.1 * (t.2.2 * t.2.2) * wSq1 ts + wSq1 ts * wSq2 ts := by
      rw [Int.add_mul, Int.mul_add, Int.mul_add]
      have e1 : t.1 * (t.2.1 * t.2.1) * (t.1 * (t.2.2 * t.2.2)) =
          (t.1 * t.2.1 * t.2.2) * (t.1 * t.2.1 * t.2.2) := by ac_rfl
      have e2 : wSq1 ts * (t.1 * (t.2.2 * t.2.2)) = t.1 * (t.2.2 * t.2.2) * wSq1 ts := by ac_rfl
      rw [e1, e2]; omega
    rw [hL, hR]
    omega

/-- Schur / matrix-norm bound from row-sum bound U and column-sum bound V:
    if ∑ w_k z_k^2 <= U * Z2 and ∑ w_k y_k^2 <= V * Y2,
    then (∑ w_k z_k y_k)^2 <= U * V * Z2 * Y2. -/
theorem matrix_schur_bound (ts : List (Int × Int × Int)) (U V Z2 Y2 : Int)
    (hw : AllNonneg ts)
    (hV_nn : 0 ≤ V) (hY2_nn : 0 ≤ Y2)
    (hrow : wSq1 ts ≤ U * Z2) (hcol : wSq2 ts ≤ V * Y2) :
    wDot ts * wDot ts ≤ (U * V) * (Z2 * Y2) := by
  have hcs := weighted_cauchy_schwarz ts hw
  have hS1 := wSq1_nonneg ts hw
  have h1 : wSq1 ts * wSq2 ts ≤ wSq1 ts * (V * Y2) := Int.mul_le_mul_of_nonneg_left hcol hS1
  have h2 : wSq1 ts * (V * Y2) ≤ (U * Z2) * (V * Y2) :=
    Int.mul_le_mul_of_nonneg_right hrow (Int.mul_nonneg hV_nn hY2_nn)
  have h3 : (U * Z2) * (V * Y2) = (U * V) * (Z2 * Y2) := by ac_rfl
  omega

/-- Constant-direction elimination in LVIII (Theorem 1 / 06-Form.md):
    If every surviving hit has y = product of r primes (r = 4) and x = product of
    k primes (k ≠ r), then any constant kernel vector z_p = c satisfies r * c = k * c,
    forcing c = 0. -/
theorem constant_kernel_zero (r k c : Int) (hne : r ≠ k) (hbal : r * c = k * c) :
    c = 0 := by
  have hsub : (r - k) * c = 0 := by rw [Int.sub_mul]; omega
  by_cases hc : c = 0
  · exact hc
  · by_cases hrk : r - k < 0
    · by_cases hcneg : c < 0
      · have := Int.mul_pos_of_neg_of_neg hrk hcneg; omega
      · have := Int.mul_neg_of_neg_of_pos hrk (by omega : 0 < c); omega
    · have hrkpos : 0 < r - k := by omega
      by_cases hcneg : c < 0
      · have := Int.mul_neg_of_pos_of_neg hrkpos hcneg; omega
      · have := Int.mul_pos hrkpos (by omega : 0 < c); omega

/-- Combining positive mixed covariance on centered directions with k ≠ r:
    if a direction z satisfies Q_0(z) = 0 on the centered part and r * c = k * c
    on the mean shift c, then z is identically zero (full rational column rank). -/
theorem full_rank_from_covariance (r k c Q0 normSq : Int)
    (hne : r ≠ k)
    (hmean : r * c = k * c)
    (hker : Q0 = 0)
    (hpos : normSq ≤ Q0)
    (hnn : 0 ≤ normSq) :
    c = 0 ∧ normSq = 0 :=
  ⟨constant_kernel_zero r k c hne hmean, by omega⟩

#print axioms weighted_cauchy_schwarz
#print axioms matrix_schur_bound
#print axioms constant_kernel_zero
#print axioms full_rank_from_covariance

end MixedCovariance
