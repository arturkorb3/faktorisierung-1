import Std

namespace EntropyBarrier

/-- Exact cardinality of the image list produced by evaluating E on a finite source list S
    and finite seed list D: |S.flatMap (fun x => D.map (E x))| = |S| * |D|. -/
theorem image_list_length {α β γ : Type} (E : α → β → γ) (S : List α) (D : List β) :
    (S.flatMap (fun x => D.map (E x))).length = S.length * D.length := by
  induction S with
  | nil => simp
  | cons x xs ih =>
    simp [List.flatMap_cons, List.length_append, List.length_map, ih, Nat.succ_mul, Nat.add_comm]

/-- Elementary Black-Box Min-Entropy Lower Bound (Theorem S-4(1)):
    If the image size Img <= S * D covers all but at most fraction P/Q of the output space K_out
    (i.e. Q * (K_out - Img) <= P * K_out with P <= Q and Img <= K_out),
    then (Q - P) * K_out <= Q * S * D. -/
theorem min_entropy_lower_bound (K_out Img S D P Q : Nat)
    (hImg_le_K : Img ≤ K_out) (hImg_le_SD : Img ≤ S * D)
    (hP : P ≤ Q) (hcov : Q * (K_out - Img) ≤ P * K_out) :
    (Q - P) * K_out ≤ Q * (S * D) := by
  have h1 : Q * K_out = Q * (K_out - Img) + Q * Img := by
    rw [← Nat.mul_add, Nat.sub_add_cancel hImg_le_K]
  have h2 : (Q - P) * K_out + P * K_out = Q * K_out := by
    rw [← Nat.add_mul, Nat.sub_add_cancel hP]
  have h3 : Q * Img ≤ Q * (S * D) := Nat.mul_le_mul_left Q hImg_le_SD
  omega

/-- Composition invariance (Theorem S-4(1)):
    Probing T derived masters h_1(x), ..., h_T(x) and running D seeds on each
    produces a single flat seed list of length T * |D|. -/
theorem composition_invariance {α β γ : Type}
    (E : α → β → γ) (H : List (α → α)) (D : List β) (x : α) :
    (H.flatMap (fun h => D.map (fun s => E (h x) s))).length = H.length * D.length := by
  induction H with
  | nil => simp
  | cons h hs ih =>
    simp only [List.flatMap_cons, List.length_append, List.length_map, List.length_cons, ih]
    grind

/-- KeyBreak U14.1 polynomial-width wall (Theorem S-4(2)):
    With kappa = 9, v = 301/100, a = 44 (common denominator 39600):
    r_H = (2*39600 + 301*44 + 602) / 39600 = 93046 / 39600 = 46523 / 19800 > 2 > 1,
    pair width 2 * r_H > 4, and the height guard h_* < 265 holds strictly. -/
theorem keybreak_width_exceeds_one :
    let num_rH := 2 * 39600 + 301 * 44 + 602
    let den := 39600
    2 * den < num_rH ∧
    4 * den < 2 * num_rH ∧
    (num_rH + den) * 1000 ^ 3 < 265 * den * 233 ^ 3 := by
  decide

/-- Minimal tuple sizes forced by KeyBreak's polynomial width:
    r >= 3 for a single polynomial, r >= 5 for a polynomial pair. -/
theorem constant_tuple_min_size :
    2 * 19800 < 46523 ∧ 46523 < 3 * 19800 ∧
    4 * 9900 < 46523 ∧ 46523 < 5 * 9900 := by
  decide

/-- 2x2 Vandermonde determinant bound (Theorem K-4a):
    For |r1|, |r2| <= V and 0 <= Q1, Q2 <= V, |Q1*r2 - Q2*r1| <= 2*V^2. -/
theorem vandermonde_2x2_det_bound (r1 r2 Q1 Q2 V : Int)
    (hV : 0 ≤ V)
    (hr1l : -V ≤ r1) (hr1u : r1 ≤ V)
    (hr2l : -V ≤ r2) (hr2u : r2 ≤ V)
    (hQ1l : 0 ≤ Q1) (hQ1u : Q1 ≤ V)
    (hQ2l : 0 ≤ Q2) (hQ2u : Q2 ≤ V) :
    -(2 * (V * V)) ≤ Q1 * r2 - Q2 * r1 ∧ Q1 * r2 - Q2 * r1 ≤ 2 * (V * V) := by
  have b1u : Q1 * r2 ≤ V * V := by
    have h1 : Q1 * r2 ≤ Q1 * V := Int.mul_le_mul_of_nonneg_left hr2u hQ1l
    have h2 : Q1 * V ≤ V * V := Int.mul_le_mul_of_nonneg_right hQ1u hV
    omega
  have b1l : -(V * V) ≤ Q1 * r2 := by
    have h1 : Q1 * (-V) ≤ Q1 * r2 := Int.mul_le_mul_of_nonneg_left hr2l hQ1l
    have h2 : V * (-V) ≤ Q1 * (-V) := by
      have := Int.mul_le_mul_of_nonneg_right hQ1u hV
      rw [Int.mul_neg, Int.mul_neg]
      omega
    rw [Int.mul_neg] at h2
    omega
  have b2u : Q2 * r1 ≤ V * V := by
    have h1 : Q2 * r1 ≤ Q2 * V := Int.mul_le_mul_of_nonneg_left hr1u hQ2l
    have h2 : Q2 * V ≤ V * V := Int.mul_le_mul_of_nonneg_right hQ2u hV
    omega
  have b2l : -(V * V) ≤ Q2 * r1 := by
    have h1 : Q2 * (-V) ≤ Q2 * r1 := Int.mul_le_mul_of_nonneg_left hr1l hQ2l
    have h2 : V * (-V) ≤ Q2 * (-V) := by
      have := Int.mul_le_mul_of_nonneg_right hQ2u hV
      rw [Int.mul_neg, Int.mul_neg]
      omega
    rw [Int.mul_neg] at h2
    omega
  exact ⟨by omega, by omega⟩

/-- Exact Vandermonde dichotomy thresholds (Theorem 4(2), denominator 39600):
    r_V0 = 6622/39600, r_H = 93046/39600 ->
    (1) m = 2 pair error has margin > 2*log M (2*r_V0 + 2 < r_H),
    (2) full m x m Vandermonde determinant (degree m*(m-1)) blows up at m = 5 (12*r_V0 < r_H < 20*r_V0),
    (3) even the row-norm scale (degree m-1) blows up at m = 16 (14*r_V0 < r_H < 15*r_V0). -/
theorem vandermonde_full_det_blowup_m5 :
    12 * 6622 < 93046 ∧ 93046 < 20 * 6622 := by
  decide

theorem vandermonde_blowup_m16 :
    2 * 6622 + 2 * 39600 < 93046 ∧
    14 * 6622 < 93046 ∧
    93046 < 15 * 6622 := by
  decide

end EntropyBarrier
