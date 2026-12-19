import Std

namespace ConstantFloor

/-- Exact nonnegative Nat identity for the left/right branch after substituting q = p + d:
    (2*p + d)*(6*p + 5*d)^3 = 432*p^2*(p + d)^2 + 432*p^3*d + 1008*p^2*d^2 + 700*p*d^3 + 125*d^4. -/
theorem phi_cube_shift_identity (p d : Nat) :
    (2 * p + d) * ((6 * p + 5 * d) * (6 * p + 5 * d) * (6 * p + 5 * d)) =
    432 * (p * p) * ((p + d) * (p + d)) +
      (432 * (p * p * p) * d + 1008 * (p * p) * (d * d) + 700 * p * (d * d * d) + 125 * (d * d * d * d)) := by
  grind

/-- Left branch (p <= q): (q + p)*(5*q + p)^3 >= 432*p^2*q^2 for all p, q : Nat. -/
theorem phi_cube_left_ge (p q : Nat) (h : p ≤ q) :
    432 * (p * p) * (q * q) ≤ (q + p) * ((5 * q + p) * (5 * q + p) * (5 * q + p)) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  have h1 : p + d + p = 2 * p + d := by omega
  have h2 : 5 * (p + d) + p = 6 * p + 5 * d := by omega
  rw [h1, h2, phi_cube_shift_identity]
  omega

/-- Strict left branch (p < q): (q + p)*(5*q + p)^3 > 432*p^2*q^2. -/
theorem phi_cube_left_strict (p q : Nat) (h : p < q) :
    432 * (p * p) * (q * q) < (q + p) * ((5 * q + p) * (5 * q + p) * (5 * q + p)) := by
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le (Nat.le_of_lt h)
  have hd_pos : 0 < d := by omega
  subst hd
  have h1 : p + d + p = 2 * p + d := by omega
  have h2 : 5 * (p + d) + p = 6 * p + 5 * d := by omega
  rw [h1, h2, phi_cube_shift_identity]
  have hd4 : 0 < d * d * d * d := Nat.mul_pos (Nat.mul_pos (Nat.mul_pos hd_pos hd_pos) hd_pos) hd_pos
  omega

/-- Right branch (q <= p): (q + p)*(q + 5*p)^3 >= 432*p^2*q^2 for all p, q : Nat. -/
theorem phi_cube_right_ge (p q : Nat) (h : q ≤ p) :
    432 * (p * p) * (q * q) ≤ (q + p) * ((q + 5 * p) * (q + 5 * p) * (q + 5 * p)) := by
  have hleft := phi_cube_left_ge q p h
  have hcomm1 : 432 * (p * p) * (q * q) = 432 * (q * q) * (p * p) := by grind
  have hcomm2 : (q + p) * ((q + 5 * p) * (q + 5 * p) * (q + 5 * p)) =
      (p + q) * ((5 * p + q) * (5 * p + q) * (5 * p + q)) := by grind
  omega

/-- Unified global Phi-cube floor over all u, v : Nat:
    432 * u^2 * v^2 <= (u + v) * (4 * max u v + u + v)^3. -/
theorem phi_cube_global_floor (u v : Nat) :
    432 * (u * u) * (v * v) ≤
      (u + v) * ((4 * max u v + u + v) * (4 * max u v + u + v) * (4 * max u v + u + v)) := by
  by_cases h : u ≤ v
  · have hm : max u v = v := Nat.max_eq_right h
    rw [hm]
    have hl := phi_cube_left_ge u v h
    have heq : (u + v) * ((4 * v + u + v) * (4 * v + u + v) * (4 * v + u + v)) =
        (v + u) * ((5 * v + u) * (5 * v + u) * (5 * v + u)) := by grind
    omega
  · have hge : v ≤ u := Nat.le_of_not_le h
    have hm : max u v = u := Nat.max_eq_left hge
    rw [hm]
    have hr := phi_cube_right_ge u v hge
    have heq : (u + v) * ((4 * u + u + v) * (4 * u + u + v) * (4 * u + u + v)) =
        (v + u) * ((v + 5 * u) * (v + 5 * u) * (v + 5 * u)) := by grind
    omega

/-- Elementary AM-GM over Nat: 4 * a * b <= (a + b)^2. -/
theorem am_gm_nat_sq (a b : Nat) : 4 * a * b ≤ (a + b) * (a + b) := by
  by_cases h : a ≤ b
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    have heq : (a + (a + d)) * (a + (a + d)) = 4 * a * (a + d) + d * d := by grind
    omega
  · have hge : b ≤ a := Nat.le_of_not_le h
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hge
    have heq : (b + d + b) * (b + d + b) = 4 * (b + d) * b + d * d := by grind
    omega

/-- Complete Decoupled RTS Constant Floor Theorem (Theorem 3(b)):
    For any positive u, v and any alpha, kappa, m_f satisfying:
      (1) u + v <= alpha  (mark supply),
      (2) 4 * m_f^2 * kappa * alpha <= 9 * u^2 * v^2  (AM-GM smoothness balance),
    we have unconditionally:
      192 * m_f^2 * kappa <= (4 * max u v + alpha)^3. -/
theorem rts_constant_floor_theorem (u v alpha kappa mf : Nat)
    (hu : 0 < u) (hv : 0 < v)
    (hsupply : u + v ≤ alpha)
    (hsmooth : 4 * (mf * mf) * kappa * alpha ≤ 9 * (u * u) * (v * v)) :
    192 * (mf * mf) * kappa ≤
      (4 * max u v + alpha) * (4 * max u v + alpha) * (4 * max u v + alpha) := by
  let B := 4 * max u v + u + v
  let A := 4 * max u v + alpha
  have hBA : B ≤ A := by omega
  have hB3_le_A3 : B * B * B ≤ A * A * A :=
    Nat.mul_le_mul (Nat.mul_le_mul hBA hBA) hBA
  have hphi : 432 * (u * u) * (v * v) ≤ (u + v) * (B * B * B) :=
    phi_cube_global_floor u v
  have hsm_uv : 4 * (mf * mf) * kappa * (u + v) ≤ 9 * (u * u) * (v * v) := by
    have hmul : 4 * (mf * mf) * kappa * (u + v) ≤ 4 * (mf * mf) * kappa * alpha :=
      Nat.mul_le_mul_left _ hsupply
    exact Nat.le_trans hmul hsmooth
  have h1 : 4 * (mf * mf) * kappa * (432 * (u * u) * (v * v)) ≤
      4 * (mf * mf) * kappa * ((u + v) * (B * B * B)) :=
    Nat.mul_le_mul_left _ hphi
  have h2 : 4 * (mf * mf) * kappa * ((u + v) * (B * B * B)) =
      (4 * (mf * mf) * kappa * (u + v)) * (B * B * B) := by grind
  have h3 : (4 * (mf * mf) * kappa * (u + v)) * (B * B * B) ≤
      (9 * (u * u) * (v * v)) * (B * B * B) :=
    Nat.mul_le_mul_right _ hsm_uv
  have h4 : 4 * (mf * mf) * kappa * (432 * (u * u) * (v * v)) =
      (9 * (u * u) * (v * v)) * (192 * (mf * mf) * kappa) := by grind
  have hchain : (9 * (u * u) * (v * v)) * (192 * (mf * mf) * kappa) ≤
      (9 * (u * u) * (v * v)) * (B * B * B) := by
    rw [← h4]
    exact Nat.le_trans h1 (by rw [h2]; exact h3)
  have hpos : 0 < 9 * (u * u) * (v * v) :=
    Nat.mul_pos (Nat.mul_pos (by omega) (Nat.mul_pos hu hu)) (Nat.mul_pos hv hv)
  have hB3 : 192 * (mf * mf) * kappa ≤ B * B * B :=
    Nat.le_of_mul_le_mul_left hchain hpos
  exact Nat.le_trans hB3 hB3_le_A3

/-- Complete Coupled Gram RTS Constant Floor Theorem (Theorem 3(b)):
    When the Gram l1-norm retains the coupled B^2 * W^2 scaling (C_2 >= 2*(u + v)),
    for any positive u, v and any alpha, kappa, m_f satisfying u + v <= alpha and
    4 * m_f^2 * kappa * alpha <= 9 * u^2 * v^2, we have unconditionally:
      8000 * m_f^2 * kappa <= 9 * (4 * (u + v) + alpha)^3,
    i.e., 4*(u + v) + alpha >= (8000/9 * m_f^2 * kappa)^(1/3) = 5 * c_GNFS * (m_f^2 * kappa)^(1/3). -/
theorem coupled_rts_constant_floor_theorem (u v alpha kappa mf : Nat)
    (hu : 0 < u) (hv : 0 < v)
    (hsupply : u + v ≤ alpha)
    (hsmooth : 4 * (mf * mf) * kappa * alpha ≤ 9 * (u * u) * (v * v)) :
    8000 * (mf * mf) * kappa ≤
      9 * ((4 * (u + v) + alpha) * (4 * (u + v) + alpha) * (4 * (u + v) + alpha)) := by
  let s := u + v
  have hs_pos : 0 < s := by omega
  have ham : 4 * u * v ≤ s * s := am_gm_nat_sq u v
  have ham2 : 16 * (u * u) * (v * v) ≤ s * s * s * s := by
    have hmul := Nat.mul_le_mul ham ham
    have h1 : (4 * u * v) * (4 * u * v) = 16 * (u * u) * (v * v) := by grind
    have h2 : (s * s) * (s * s) = s * s * s * s := by grind
    omega
  have hsm_s : 4 * (mf * mf) * kappa * s ≤ 9 * (u * u) * (v * v) :=
    Nat.le_trans (Nat.mul_le_mul_left _ hsupply) hsmooth
  have h16 : 64 * (mf * mf) * kappa * s ≤ 9 * (s * s * s * s) := by
    have h1 : 16 * (4 * (mf * mf) * kappa * s) ≤ 16 * (9 * (u * u) * (v * v)) :=
      Nat.mul_le_mul_left 16 hsm_s
    have h2 : 16 * (9 * (u * u) * (v * v)) = 9 * (16 * (u * u) * (v * v)) := by grind
    have h3 : 9 * (16 * (u * u) * (v * v)) ≤ 9 * (s * s * s * s) :=
      Nat.mul_le_mul_left 9 ham2
    have h4 : 16 * (4 * (mf * mf) * kappa * s) = 64 * (mf * mf) * kappa * s := by grind
    omega
  have hs3 : 64 * (mf * mf) * kappa ≤ 9 * (s * s * s) := by
    have h1 : s * (64 * (mf * mf) * kappa) ≤ s * (9 * (s * s * s)) := by
      have hl : s * (64 * (mf * mf) * kappa) = 64 * (mf * mf) * kappa * s := by grind
      have hr : s * (9 * (s * s * s)) = 9 * (s * s * s * s) := by grind
      omega
    exact Nat.le_of_mul_le_mul_left h1 hs_pos
  have h5s_le : 5 * s ≤ 4 * s + alpha := by omega
  have hcube : (5 * s) * (5 * s) * (5 * s) ≤ (4 * s + alpha) * (4 * s + alpha) * (4 * s + alpha) :=
    Nat.mul_le_mul (Nat.mul_le_mul h5s_le h5s_le) h5s_le
  have h125 : 125 * (64 * (mf * mf) * kappa) ≤ 125 * (9 * (s * s * s)) :=
    Nat.mul_le_mul_left 125 hs3
  have heqL : 125 * (64 * (mf * mf) * kappa) = 8000 * (mf * mf) * kappa := by grind
  have heqR : 125 * (9 * (s * s * s)) = 9 * ((5 * s) * (5 * s) * (5 * s)) := by grind
  have h9c : 9 * ((5 * s) * (5 * s) * (5 * s)) ≤
      9 * ((4 * s + alpha) * (4 * s + alpha) * (4 * s + alpha)) :=
    Nat.mul_le_mul_left 9 hcube
  rw [← heqL]
  exact Nat.le_trans h125 (by rw [heqR]; exact h9c)

end ConstantFloor

