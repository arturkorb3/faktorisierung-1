import Std

/-!
Finite deterministic transfer from the error bound Q_err < 1/2
to the row-mass and Gram-matrix conditions required by Lemma 6 of Preprint I.
Only Lean's standard library is used.
-/

namespace ErrorTransfer

/-- Square of any integer is nonnegative. -/
theorem sq_nonneg (z : Int) : 0 ≤ z * z := by
  by_cases h : 0 ≤ z
  · exact Int.mul_nonneg h h
  · have h' : z ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'

/-- Elementary inequality (u - v)^2 ≤ 2 u^2 + 2 v^2 for splitting post-deletion
    Gram discrepancies Δ = Δ_raw - A_del. -/
theorem sq_sub_le_two_sq (u v : Int) :
    (u - v) * (u - v) ≤ 2 * (u * u) + 2 * (v * v) := by
  have hsq : 0 ≤ (u + v) * (u + v) := sq_nonneg (u + v)
  have h1 : (u - v) * (u - v) = u * u - 2 * (u * v) + v * v := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm v u]
    omega
  have h2 : (u + v) * (u + v) = u * u + 2 * (u * v) + v * v := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm v u]
    omega
  omega

/-- Row-mass certification from Q_mass < 1/2:
    if (4 / y^2) (M - μ)^2 < 1/2 (cleared: 8 (M - μ)^2 < y^2) and μ ≤ 5 y / 2,
    then M < 3 y. -/
theorem row_mass_from_q (M mu y : Int) (hy : 0 < y)
    (hmu : 2 * mu ≤ 5 * y)
    (hq : 8 * ((M - mu) * (M - mu)) < y * y) :
    M < 3 * y := by
  by_cases h : M < 3 * y
  · exact h
  · have hge : 3 * y ≤ M := by omega
    have hdiff : y ≤ 2 * (M - mu) := by omega
    have hsq := Int.mul_le_mul hdiff hdiff (Int.le_of_lt hy) (by omega)
    have h4 : 2 * (M - mu) * (2 * (M - mu)) = 4 * ((M - mu) * (M - mu)) := by
      have hc : (2 * 2 : Int) = 4 := by rfl
      calc
        2 * (M - mu) * (2 * (M - mu)) = (2 * 2) * ((M - mu) * (M - mu)) := by ac_rfl
        _ = 4 * ((M - mu) * (M - mu)) := by rw [hc]
    rw [h4] at hsq
    have hnn : 0 ≤ (M - mu) * (M - mu) := sq_nonneg _
    omega

/-- Inner product of a list of integer pairs. -/
def dot (ps : List (Int × Int)) : Int :=
  (ps.map (fun p => p.1 * p.2)).sum

/-- Sum of squares of first coordinates. -/
def sq1 (ps : List (Int × Int)) : Int :=
  (ps.map (fun p => p.1 * p.1)).sum

/-- Sum of squares of second coordinates. -/
def sq2 (ps : List (Int × Int)) : Int :=
  (ps.map (fun p => p.2 * p.2)).sum

theorem sq1_nonneg (ps : List (Int × Int)) : 0 ≤ sq1 ps := by
  induction ps with
  | nil => simp [sq1]
  | cons p ps ih =>
    simp only [sq1, List.map_cons, List.sum_cons]
    exact Int.add_nonneg (sq_nonneg p.1) ih

theorem sq2_nonneg (ps : List (Int × Int)) : 0 ≤ sq2 ps := by
  induction ps with
  | nil => simp [sq2]
  | cons p ps ih =>
    simp only [sq2, List.map_cons, List.sum_cons]
    exact Int.add_nonneg (sq_nonneg p.2) ih

/-- Exact discrete Lagrange identity step:
    (a c + b d)^2 ≤ (a^2 + b^2)(c^2 + d^2). -/
theorem cauchy_step (a b c d : Int) :
    (a * c + b * d) * (a * c + b * d) ≤ (a * a + b * b) * (c * c + d * d) := by
  have hsq : 0 ≤ (a * d - b * c) * (a * d - b * c) := sq_nonneg _
  have h1 : (a * c + b * d) * (a * c + b * d) =
      (a * c) * (a * c) + 2 * ((a * c) * (b * d)) + (b * d) * (b * d) := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm (b * d) (a * c)]
    omega
  have h2 : (a * d - b * c) * (a * d - b * c) =
      (a * d) * (a * d) - 2 * ((a * d) * (b * c)) + (b * c) * (b * c) := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm (b * c) (a * d)]
    omega
  have hcross : (a * c) * (b * d) = (a * d) * (b * c) := by ac_rfl
  have h3 : (a * a + b * b) * (c * c + d * d) =
      (a * c) * (a * c) + (a * d) * (a * d) + (b * c) * (b * c) + (b * d) * (b * d) := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add]
    have ha : a * a * (c * c) = (a * c) * (a * c) := by ac_rfl
    have hb : a * a * (d * d) = (a * d) * (a * d) := by ac_rfl
    have hc : b * b * (c * c) = (b * c) * (b * c) := by ac_rfl
    have hd : b * b * (d * d) = (b * d) * (b * d) := by ac_rfl
    rw [ha, hb, hc, hd]
    omega
  omega

/-- Discrete Cauchy-Schwarz inequality over arbitrary finite lists. -/
theorem cauchy_schwarz_list (ps : List (Int × Int)) :
    dot ps * dot ps ≤ sq1 ps * sq2 ps := by
  induction ps with
  | nil => simp [dot, sq1, sq2]
  | cons p ps ih =>
    simp only [dot, sq1, sq2, List.map_cons, List.sum_cons]
    change (p.1 * p.2 + dot ps) * (p.1 * p.2 + dot ps) ≤
      (p.1 * p.1 + sq1 ps) * (p.2 * p.2 + sq2 ps)
    have hnn1 : 0 ≤ p.1 * p.1 := sq_nonneg p.1
    have hnn2 : 0 ≤ p.2 * p.2 := sq_nonneg p.2
    have hsq1 := sq1_nonneg ps
    have hsq2 := sq2_nonneg ps
    have hmix : 2 * (p.1 * p.2 * dot ps) ≤ p.1 * p.1 * sq2 ps + p.2 * p.2 * sq1 ps := by
      by_cases h0 : sq1 ps = 0
      · rw [h0, Int.zero_mul] at ih
        have hd0 : dot ps = 0 := by
          by_cases he : dot ps = 0
          · exact he
          · have hpos : 0 < dot ps * dot ps := by
              by_cases hlt : dot ps < 0
              · exact Int.mul_pos_of_neg_of_neg hlt hlt
              · exact Int.mul_pos (by omega) (by omega)
            omega
        rw [hd0, Int.mul_zero, Int.mul_zero]
        exact Int.add_nonneg (Int.mul_nonneg hnn1 hsq2) (Int.mul_nonneg hnn2 hsq1)
      · have hS1pos : 0 < sq1 ps := by omega
        have hdiff : 0 ≤ (p.2 * sq1 ps - p.1 * dot ps) * (p.2 * sq1 ps - p.1 * dot ps) :=
          sq_nonneg _
        have hterm2 : 0 ≤ p.1 * p.1 * (sq1 ps * sq2 ps - dot ps * dot ps) :=
          Int.mul_nonneg hnn1 (by omega)
        have halg : sq1 ps * (p.1 * p.1 * sq2 ps + p.2 * p.2 * sq1 ps - 2 * (p.1 * p.2 * dot ps)) =
            (p.2 * sq1 ps - p.1 * dot ps) * (p.2 * sq1 ps - p.1 * dot ps) +
            p.1 * p.1 * (sq1 ps * sq2 ps - dot ps * dot ps) := by
          have hl1 : (p.2 * sq1 ps - p.1 * dot ps) * (p.2 * sq1 ps - p.1 * dot ps) =
              (p.2 * sq1 ps) * (p.2 * sq1 ps) - 2 * ((p.2 * sq1 ps) * (p.1 * dot ps)) +
              (p.1 * dot ps) * (p.1 * dot ps) := by
            rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm (p.1 * dot ps) (p.2 * sq1 ps)]
            omega
          have hl2 : p.1 * p.1 * (sq1 ps * sq2 ps - dot ps * dot ps) =
              p.1 * p.1 * (sq1 ps * sq2 ps) - p.1 * p.1 * (dot ps * dot ps) := Int.mul_sub _ _ _
          have hr1 : sq1 ps * (p.1 * p.1 * sq2 ps + p.2 * p.2 * sq1 ps - 2 * (p.1 * p.2 * dot ps)) =
              sq1 ps * (p.1 * p.1 * sq2 ps) + sq1 ps * (p.2 * p.2 * sq1 ps) -
              sq1 ps * (2 * (p.1 * p.2 * dot ps)) := by
            rw [Int.mul_sub, Int.mul_add]
          have heq1 : sq1 ps * (p.1 * p.1 * sq2 ps) = p.1 * p.1 * (sq1 ps * sq2 ps) := by ac_rfl
          have heq2 : sq1 ps * (p.2 * p.2 * sq1 ps) = (p.2 * sq1 ps) * (p.2 * sq1 ps) := by ac_rfl
          have heq3 : sq1 ps * (2 * (p.1 * p.2 * dot ps)) = 2 * ((p.2 * sq1 ps) * (p.1 * dot ps)) := by
            ac_rfl
          have heq4 : (p.1 * dot ps) * (p.1 * dot ps) = p.1 * p.1 * (dot ps * dot ps) := by ac_rfl
          rw [hl1, hl2, hr1, heq1, heq2, heq3, heq4]
          omega
        have hprod_nn : 0 ≤ sq1 ps * (p.1 * p.1 * sq2 ps + p.2 * p.2 * sq1 ps -
            2 * (p.1 * p.2 * dot ps)) := by omega
        by_cases hok : 2 * (p.1 * p.2 * dot ps) ≤ p.1 * p.1 * sq2 ps + p.2 * p.2 * sq1 ps
        · exact hok
        · have hneg : p.1 * p.1 * sq2 ps + p.2 * p.2 * sq1 ps - 2 * (p.1 * p.2 * dot ps) < 0 := by
            omega
          have hbad : sq1 ps * (p.1 * p.1 * sq2 ps + p.2 * p.2 * sq1 ps -
              2 * (p.1 * p.2 * dot ps)) < 0 :=
            Int.mul_neg_of_pos_of_neg hS1pos hneg
          omega
    have hexpL : (p.1 * p.2 + dot ps) * (p.1 * p.2 + dot ps) =
        (p.1 * p.2) * (p.1 * p.2) + 2 * (p.1 * p.2 * dot ps) + dot ps * dot ps := by
      rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm (dot ps) (p.1 * p.2)]
      omega
    have hexpR : (p.1 * p.1 + sq1 ps) * (p.2 * p.2 + sq2 ps) =
        (p.1 * p.2) * (p.1 * p.2) + p.1 * p.1 * sq2 ps + p.2 * p.2 * sq1 ps + sq1 ps * sq2 ps := by
      rw [Int.add_mul, Int.mul_add, Int.mul_add]
      have ha : p.1 * p.1 * (p.2 * p.2) = (p.1 * p.2) * (p.1 * p.2) := by ac_rfl
      have hb : sq1 ps * (p.2 * p.2) = p.2 * p.2 * sq1 ps := by ac_rfl
      rw [ha, hb]
      omega
    omega

/-- Transfer of weighted finite-diagonal L2 bound and total row-mass bound
    to the L1 finite-diagonal bound of Preprint I, Lemma 6.
    Writing a_j = √ν_j and b_j = |Δ_jj| / √ν_j (cleared to integers),
    (∑ |Δ_jj|)^2 ≤ (∑ ν_j) * (∑ Δ_jj^2 / ν_j) ≤ M_tot * E_diag. -/
theorem diag_l1_from_l2 (ps : List (Int × Int)) (M_tot E_diag : Int)
    (hM : sq1 ps ≤ M_tot) (hE : sq2 ps ≤ E_diag) (hE_nn : 0 ≤ E_diag) :
    dot ps * dot ps ≤ M_tot * E_diag := by
  have hcs := cauchy_schwarz_list ps
  have h1 := sq1_nonneg ps
  have hstep1 : sq1 ps * sq2 ps ≤ sq1 ps * E_diag := Int.mul_le_mul_of_nonneg_left hE h1
  have hstep2 : sq1 ps * E_diag ≤ M_tot * E_diag := Int.mul_le_mul_of_nonneg_right hM hE_nn
  omega

/-- Combined post-deletion Gram error transfer:
    if Q_Gram_raw + Q_del < 1/2 (with scaling factor 4 d^100, cleared to integers),
    then the post-deletion total error 2*(raw + del) satisfies the d^{-100} threshold. -/
theorem post_deletion_gram_scaled (raw del S D_scale : Int)
    (hq : 8 * D_scale * (raw + del) < S) :
    4 * D_scale * (2 * (raw + del)) < S := by
  have heq : 4 * D_scale * (2 * (raw + del)) = 8 * D_scale * (raw + del) := by
    have h8 : (4 * 2 : Int) = 8 := by rfl
    calc
      4 * D_scale * (2 * (raw + del)) = (4 * 2) * (D_scale * (raw + del)) := by ac_rfl
      _ = 8 * (D_scale * (raw + del)) := by rw [h8]
      _ = 8 * D_scale * (raw + del) := by ac_rfl
  rw [heq]
  exact hq

#print axioms sq_sub_le_two_sq
#print axioms row_mass_from_q
#print axioms cauchy_step
#print axioms cauchy_schwarz_list
#print axioms diag_l1_from_l2
#print axioms post_deletion_gram_scaled

end ErrorTransfer
