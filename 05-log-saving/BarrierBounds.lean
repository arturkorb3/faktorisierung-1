import Std

/-!
Structural sharpness and phase-transition barriers for two-field
Boolean tensor-network contraction (Theorem 4 of Preprint V).
Only Lean's standard library is used.

Proves:
  1. All-depth Cauchy-Hermite series bound G(d, 2) = ∑_{j=1}^d 3/(4^j - 1) < 19/15 < 4/3.
  2. Exact s-way multilinear/FFT blowup: s^4 < 2^(s^2) for every integer s ≥ 3.
  3. Kraft inequality for binary multiplication trees.
  4. Exact cubic AM-GM identity and the binary-tree (log W)^{-1/6} optimality barrier.
-/

namespace BarrierBounds

/-- Exact rational arithmetic pair (num, den) with positive denominator. -/
structure PosFrac where
  num : Nat
  den : Nat
  hden : 0 < den

/-- Exact addition of nonnegative fractions. -/
def PosFrac.add (x y : PosFrac) : PosFrac :=
  ⟨x.num * y.den + y.num * x.den, x.den * y.den, Nat.mul_pos x.hden y.hden⟩

/-- Fraction ordering x ≤ y via cross-multiplication. -/
def PosFrac.le (x y : PosFrac) : Prop :=
  x.num * y.den ≤ y.num * x.den

/-- Fraction strict ordering x < y via cross-multiplication. -/
def PosFrac.lt (x y : PosFrac) : Prop :=
  x.num * y.den < y.num * x.den

/-- Partial sum G(d, 2) = ∑_{j=1}^d 3 / (4^j - 1) of the all-depth
    Cauchy-Hermite log-group series (Etappe CXVI, Satz N-1). -/
def chSeries : Nat → PosFrac
  | 0 => ⟨0, 1, by decide⟩
  | d + 1 =>
    let term : PosFrac := ⟨3, 4 ^ (d + 1) - 1, by
      have h : 1 < 4 ^ (d + 1) := by
        induction d with
        | zero => decide
        | succ d ih =>
          rw [Nat.pow_succ]
          omega
      omega⟩
    PosFrac.add (chSeries d) term

/-- Closed-form majorant: 19/15 - 4 / (15 * 4^(d-1)) for d ≥ 1,
    written uniformly as (19 * 4^d - 16) / (15 * 4^d) for d ≥ 1. -/
theorem chSeries_upper (d : Nat) (hd : 1 ≤ d) :
    (chSeries d).num * (15 * 4 ^ d) ≤ (19 * 4 ^ d - 16) * (chSeries d).den := by
  induction d with
  | zero => omega
  | succ d ih =>
    cases d with
    | zero =>
      -- d = 1: chSeries 1 = 0/1 + 3/3 = 3/3 = 1; RHS = (19*4 - 16)/(15*4) = 60/60 = 1.
      decide
    | succ d =>
      have hd1 : 1 ≤ d + 1 := Nat.succ_le_succ (Nat.zero_le d)
      have hprev := ih hd1
      -- Step term: 3 / (4^(d+2) - 1) ≤ 16 / (5 * 4^(d+2)) since 16 ≤ 4^(d+2).
      have h4pow : 16 ≤ 4 ^ (d + 2) := by
        have h1 : 1 ≤ 4 ^ d := Nat.one_le_pow d 4 (by decide)
        calc
          16 = 1 * 16 := (Nat.one_mul 16).symm
          _ ≤ 4 ^ d * 16 := Nat.mul_le_mul_right 16 h1
          _ = 4 ^ (d + 2) := by rw [Nat.pow_succ, Nat.pow_succ, Nat.mul_assoc]
      have hterm : 3 * (5 * 4 ^ (d + 2)) ≤ 16 * (4 ^ (d + 2) - 1) := by omega
      have hpow_step : 4 ^ (d + 2) = 4 * 4 ^ (d + 1) := by
        rw [Nat.pow_succ, Nat.mul_comm]
      have h4pos : 0 < 4 ^ (d + 1) := Nat.pow_pos (by decide)
      have h16le : 16 ≤ 19 * 4 ^ (d + 1) := by omega
      -- Expand chSeries (d + 2) = chSeries (d + 1) + 3 / (4^(d+2) - 1).
      change ((chSeries (d + 1)).num * (4 ^ (d + 2) - 1) + 3 * (chSeries (d + 1)).den) *
          (15 * 4 ^ (d + 2)) ≤
        (19 * 4 ^ (d + 2) - 16) * ((chSeries (d + 1)).den * (4 ^ (d + 2) - 1))
      rw [Nat.add_mul]
      have hpart1 : (chSeries (d + 1)).num * (4 ^ (d + 2) - 1) * (15 * 4 ^ (d + 2)) ≤
          (19 * 4 ^ (d + 1) - 16) * 4 * (chSeries (d + 1)).den * (4 ^ (d + 2) - 1) := by
        have h15step : 15 * 4 ^ (d + 2) = (15 * 4 ^ (d + 1)) * 4 := by
          rw [hpow_step]; ac_rfl
        have hL : (chSeries (d + 1)).num * (4 ^ (d + 2) - 1) * (15 * 4 ^ (d + 2))
            = ((chSeries (d + 1)).num * (15 * 4 ^ (d + 1))) * (4 * (4 ^ (d + 2) - 1)) := by
          rw [h15step]; ac_rfl
        rw [hL]
        calc
          ((chSeries (d + 1)).num * (15 * 4 ^ (d + 1))) * (4 * (4 ^ (d + 2) - 1))
              ≤ ((19 * 4 ^ (d + 1) - 16) * (chSeries (d + 1)).den) * (4 * (4 ^ (d + 2) - 1)) :=
                Nat.mul_le_mul_right _ hprev
          _ = (19 * 4 ^ (d + 1) - 16) * 4 * (chSeries (d + 1)).den * (4 ^ (d + 2) - 1) := by
                ac_rfl
      have hpart2 : 3 * (chSeries (d + 1)).den * (15 * 4 ^ (d + 2)) ≤
          48 * (chSeries (d + 1)).den * (4 ^ (d + 2) - 1) := by
        have h15 : 15 * 4 ^ (d + 2) = 3 * (5 * 4 ^ (d + 2)) := by
          rw [← Nat.mul_assoc]
        have h48 : 16 * 3 = 48 := by rfl
        calc
          3 * (chSeries (d + 1)).den * (15 * 4 ^ (d + 2))
              = (3 * (5 * 4 ^ (d + 2))) * (3 * (chSeries (d + 1)).den) := by
                rw [h15]; ac_rfl
          _ ≤ (16 * (4 ^ (d + 2) - 1)) * (3 * (chSeries (d + 1)).den) :=
                Nat.mul_le_mul_right _ hterm
          _ = (16 * 3) * (chSeries (d + 1)).den * (4 ^ (d + 2) - 1) := by ac_rfl
          _ = 48 * (chSeries (d + 1)).den * (4 ^ (d + 2) - 1) := by rw [h48]
      have hsum : (19 * 4 ^ (d + 1) - 16) * 4 + 48 = 19 * 4 ^ (d + 2) - 16 := by
        rw [hpow_step]
        omega
      calc
        (chSeries (d + 1)).num * (4 ^ (d + 2) - 1) * (15 * 4 ^ (d + 2)) +
            3 * (chSeries (d + 1)).den * (15 * 4 ^ (d + 2))
            ≤ (19 * 4 ^ (d + 1) - 16) * 4 * (chSeries (d + 1)).den * (4 ^ (d + 2) - 1) +
              48 * (chSeries (d + 1)).den * (4 ^ (d + 2) - 1) := Nat.add_le_add hpart1 hpart2
        _ = ((19 * 4 ^ (d + 1) - 16) * 4 + 48) *
              ((chSeries (d + 1)).den * (4 ^ (d + 2) - 1)) := by
              rw [Nat.add_mul, Nat.mul_assoc, Nat.mul_assoc, Nat.mul_assoc]
        _ = (19 * 4 ^ (d + 2) - 16) * ((chSeries (d + 1)).den * (4 ^ (d + 2) - 1)) := by
              rw [hsum]

/-- All-depth Cauchy-Hermite barrier (Theorem 4a): G(d, 2) < 4/3 for EVERY depth d. -/
theorem all_depth_series_lt_four_thirds (d : Nat) :
    PosFrac.lt (chSeries d) ⟨4, 3, by decide⟩ := by
  unfold PosFrac.lt
  cases d with
  | zero => decide
  | succ d =>
    have h := chSeries_upper (d + 1) (Nat.succ_le_succ (Nat.zero_le d))
    have hden : 0 < (chSeries (d + 1)).den := (chSeries (d + 1)).hden
    have hstrict : 19 * 4 ^ (d + 1) - 16 < 20 * 4 ^ (d + 1) := by
      have : 1 ≤ 4 ^ (d + 1) := Nat.one_le_pow _ _ (by decide)
      omega
    have h15 : 3 * (5 * 4 ^ (d + 1)) = 15 * 4 ^ (d + 1) := by rw [← Nat.mul_assoc]
    have h20 : 4 * (5 * 4 ^ (d + 1)) = 20 * 4 ^ (d + 1) := by rw [← Nat.mul_assoc]
    apply Nat.lt_of_mul_lt_mul_right (a := 5 * 4 ^ (d + 1))
    calc
      (chSeries (d + 1)).num * 3 * (5 * 4 ^ (d + 1))
          = (chSeries (d + 1)).num * (15 * 4 ^ (d + 1)) := by rw [Nat.mul_assoc, h15]
      _ ≤ (19 * 4 ^ (d + 1) - 16) * (chSeries (d + 1)).den := h
      _ < (20 * 4 ^ (d + 1)) * (chSeries (d + 1)).den :=
            Nat.mul_lt_mul_of_pos_right hstrict hden
      _ = 4 * (chSeries (d + 1)).den * (5 * 4 ^ (d + 1)) := by
            rw [← h20]; ac_rfl

/-- Exact s-way multilinear / FFT blowup (Theorem 4b):
    for every integer s ≥ 3, s^4 < 2^(s^2), i.e. (s/2)^2 / log_2(s) > 1. -/
theorem s_way_fft_blowup (s : Nat) (hs : 3 ≤ s) :
    s ^ 4 < 2 ^ (s * s) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hs
  clear hs
  induction k with
  | zero => decide
  | succ k ih =>
    let n := 3 + k
    have h1 : n + 1 ≤ 2 * n := by omega
    have h2 : (n + 1) ^ 4 ≤ (2 * n) ^ 4 := Nat.pow_le_pow_left h1 4
    have h3 : (2 * n) ^ 4 = 16 * n ^ 4 := by
      rw [Nat.mul_pow]
    have hstep : (n + 1) * (n + 1) = n * n + (2 * n + 1) := by
      simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
      omega
    have h7 : 7 ≤ 2 * n + 1 := by omega
    have h16 : 16 ≤ 2 ^ (2 * n + 1) :=
      Nat.le_trans (by decide : 16 ≤ 2 ^ 7) (Nat.pow_le_pow_right (by decide) h7)
    have hgoal : 3 + (k + 1) = n + 1 := by omega
    rw [hgoal]
    calc
      (n + 1) ^ 4 ≤ 16 * n ^ 4 := by omega
      _ < 16 * 2 ^ (n * n) := Nat.mul_lt_mul_of_pos_left ih (by decide)
      _ ≤ 2 ^ (2 * n + 1) * 2 ^ (n * n) := Nat.mul_le_mul_right _ h16
      _ = 2 ^ (n * n + (2 * n + 1)) := by rw [Nat.mul_comm, ← Nat.pow_add]
      _ = 2 ^ ((n + 1) * (n + 1)) := by rw [hstep]

/-- Finite binary tree (for Kraft's inequality on multiplication trees). -/
inductive BinTree where
  | leaf : BinTree
  | node : BinTree → BinTree → BinTree

/-- Maximum leaf depth (height) of a binary tree. -/
def BinTree.height : BinTree → Nat
  | .leaf => 0
  | .node l r => max l.height r.height + 1

/-- Cleared Kraft sum ∑_{leaves} 2^(D - depth). -/
def BinTree.kraftNum (D : Nat) : BinTree → Nat
  | .leaf => 2 ^ D
  | .node l r => l.kraftNum (D - 1) + r.kraftNum (D - 1)

/-- Exact Kraft equality for every binary tree of height ≤ D. -/
theorem BinTree.kraft_eq (t : BinTree) (D : Nat) (hD : t.height ≤ D) :
    t.kraftNum D = 2 ^ D := by
  induction t generalizing D with
  | leaf => rfl
  | node l r ihl ihr =>
    simp only [BinTree.height] at hD
    have hl : l.height ≤ D - 1 := by omega
    have hr : r.height ≤ D - 1 := by omega
    simp only [BinTree.kraftNum]
    rw [ihl (D - 1) hl, ihr (D - 1) hr]
    have hD1 : D = (D - 1) + 1 := by omega
    calc
      2 ^ (D - 1) + 2 ^ (D - 1) = 2 ^ (D - 1) * 2 := by omega
      _ = 2 ^ ((D - 1) + 1) := (Nat.pow_succ 2 (D - 1)).symm
      _ = 2 ^ D := by rw [← hD1]

/-- Helper: square of any integer is nonnegative. -/
theorem sq_nonneg (z : Int) : 0 ≤ z * z := by
  by_cases h : 0 ≤ z
  · exact Int.mul_nonneg h h
  · have h' : z ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'

/-- Exact cubic AM-GM identity: (2 A + B)^3 - 27 A^2 B = (A - B)^2 (8 A + B) ≥ 0. -/
theorem cubic_amgm (A B : Int) (hA : 0 ≤ A) (hB : 0 ≤ B) :
    27 * (A * A) * B ≤ (2 * A + B) * (2 * A + B) * (2 * A + B) := by
  have hsq : 0 ≤ (A - B) * (A - B) := sq_nonneg (A - B)
  have hlin : 0 ≤ 8 * A + B := by omega
  have hprod : 0 ≤ (A - B) * (A - B) * (8 * A + B) := Int.mul_nonneg hsq hlin
  have hid : (2 * A + B) * (2 * A + B) * (2 * A + B) - 27 * (A * A) * B =
      (A - B) * (A - B) * (8 * A + B) := by
    have hL : (2 * A + B) * (2 * A + B) * (2 * A + B) =
        8 * (A * A * A) + 12 * (A * A * B) + 6 * (A * B * B) + B * B * B := by
      simp only [Int.add_mul, Int.mul_add]
      have h8 : (2 * 2 * 2 : Int) = 8 := by rfl
      have h4 : (2 * 2 : Int) = 4 := by rfl
      have c1 : 2 * A * (2 * A) * (2 * A) = 8 * (A * A * A) := by
        calc
          2 * A * (2 * A) * (2 * A) = (2 * 2 * 2) * (A * A * A) := by ac_rfl
          _ = 8 * (A * A * A) := by rw [h8]
      have c2 : 2 * A * (2 * A) * B = 4 * (A * A * B) := by
        calc
          2 * A * (2 * A) * B = (2 * 2) * (A * A * B) := by ac_rfl
          _ = 4 * (A * A * B) := by rw [h4]
      have c3 : 2 * A * B * (2 * A) = 4 * (A * A * B) := by
        calc
          2 * A * B * (2 * A) = (2 * 2) * (A * A * B) := by ac_rfl
          _ = 4 * (A * A * B) := by rw [h4]
      have c4 : B * (2 * A) * (2 * A) = 4 * (A * A * B) := by
        calc
          B * (2 * A) * (2 * A) = (2 * 2) * (A * A * B) := by ac_rfl
          _ = 4 * (A * A * B) := by rw [h4]
      have c5 : 2 * A * B * B = 2 * (A * B * B) := by ac_rfl
      have c6 : B * (2 * A) * B = 2 * (A * B * B) := by ac_rfl
      have c7 : B * B * (2 * A) = 2 * (A * B * B) := by ac_rfl
      rw [c1, c2, c3, c4, c5, c6, c7]
      omega
    have hR : (A - B) * (A - B) * (8 * A + B) =
        8 * (A * A * A) - 15 * (A * A * B) + 6 * (A * B * B) + B * B * B := by
      have hsqAB : (A - B) * (A - B) = A * A - 2 * (A * B) + B * B := by
        rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm B A]; omega
      rw [hsqAB, Int.add_mul, Int.sub_mul, Int.mul_add, Int.mul_add, Int.mul_add]
      have d1 : A * A * (8 * A) = 8 * (A * A * A) := by ac_rfl
      have d2 : 2 * (A * B) * (8 * A) = 16 * (A * A * B) := by
        have h16 : (2 * 8 : Int) = 16 := by rfl
        calc
          2 * (A * B) * (8 * A) = (2 * 8) * (A * A * B) := by ac_rfl
          _ = 16 * (A * A * B) := by rw [h16]
      have d3 : 2 * (A * B) * B = 2 * (A * B * B) := by ac_rfl
      have d4 : B * B * (8 * A) = 8 * (A * B * B) := by ac_rfl
      rw [d1, d2, d3, d4]
      omega
    have h27 : 27 * (A * A) * B = 27 * (A * A * B) := by ac_rfl
    omega
  omega

/-- Exact (log W)^{-1/6} binary-tree optimality barrier (Theorem 4c / Etappe CXV S-2b):
    for any positive parameters with u * r_g ≤ c * lam, rho ≤ r_b, 2 * rho ≤ r_g,
    and rational representatives X/D ≥ 1/√rho and Y/D ≥ r_b/√(u * rho),
    we obtain 8 * c * lam * (X + Y)^6 ≥ 729 * D^6. -/
theorem binary_tree_sharpness
    (D X Y rho r_b r_g u c lam : Int)
    (hX : 0 ≤ X) (hY : 0 ≤ Y)
    (hrho : 0 < rho) (hu : 0 < u) (hc : 0 < c) (hlam : 0 < lam)
    (h1 : rho ≤ r_b) (h2 : 2 * rho ≤ r_g) (h3 : u * r_g ≤ c * lam)
    (hX_rep : D * D ≤ X * X * rho)
    (hY_rep : D * D * (r_b * r_b) ≤ Y * Y * u * rho) :
    729 * D ^ 6 ≤ 8 * c * lam * (X + Y) ^ 6 := by
  -- Step 1: 4 (X + Y)^3 ≥ 27 X^2 Y from cubic_amgm on (A = X, B = 2 Y).
  have hcubic := cubic_amgm X (2 * Y) hX (by omega)
  have htwo : (2 * X + 2 * Y) * (2 * X + 2 * Y) * (2 * X + 2 * Y) =
      8 * ((X + Y) * (X + Y) * (X + Y)) := by
    have hfactor : 2 * X + 2 * Y = 2 * (X + Y) := by omega
    have h8 : (2 * 2 * 2 : Int) = 8 := by rfl
    rw [hfactor]
    calc
      2 * (X + Y) * (2 * (X + Y)) * (2 * (X + Y))
          = (2 * 2 * 2) * ((X + Y) * (X + Y) * (X + Y)) := by ac_rfl
      _ = 8 * ((X + Y) * (X + Y) * (X + Y)) := by rw [h8]
  have hstep1 : 27 * (X * X) * Y ≤ 4 * ((X + Y) * (X + Y) * (X + Y)) := by
    have h27 : 27 * (X * X) * (2 * Y) = 2 * (27 * (X * X) * Y) := by ac_rfl
    omega
  -- Step 2: Square both sides: 729 X^4 Y^2 ≤ 16 (X + Y)^6.
  have hnnL : 0 ≤ 27 * (X * X) * Y :=
    Int.mul_nonneg (Int.mul_nonneg (by decide) (sq_nonneg X)) hY
  have hnnR : 0 ≤ 4 * ((X + Y) * (X + Y) * (X + Y)) := by
    have hXY : 0 ≤ X + Y := by omega
    exact Int.mul_nonneg (by decide) (Int.mul_nonneg (Int.mul_nonneg hXY hXY) hXY)
  have hsq := Int.mul_le_mul hstep1 hstep1 hnnL hnnR
  have hsqL : 27 * (X * X) * Y * (27 * (X * X) * Y) = 729 * (X * X) * (X * X) * (Y * Y) := by
    have h729 : (27 * 27 : Int) = 729 := by rfl
    calc
      27 * (X * X) * Y * (27 * (X * X) * Y) = (27 * 27) * (X * X) * (X * X) * (Y * Y) := by ac_rfl
      _ = 729 * (X * X) * (X * X) * (Y * Y) := by rw [h729]
  have hsqR : 4 * ((X + Y) * (X + Y) * (X + Y)) * (4 * ((X + Y) * (X + Y) * (X + Y))) =
      16 * (X + Y) ^ 6 := by
    have hp6 : (X + Y) ^ 6 =
        ((X + Y) * (X + Y) * (X + Y)) * ((X + Y) * (X + Y) * (X + Y)) := by
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul]; ac_rfl
    have h16 : (4 * 4 : Int) = 16 := by rfl
    rw [hp6]
    calc
      4 * ((X + Y) * (X + Y) * (X + Y)) * (4 * ((X + Y) * (X + Y) * (X + Y)))
          = (4 * 4) * (((X + Y) * (X + Y) * (X + Y)) * ((X + Y) * (X + Y) * (X + Y))) := by ac_rfl
      _ = 16 * (((X + Y) * (X + Y) * (X + Y)) * ((X + Y) * (X + Y) * (X + Y))) := by rw [h16]
  rw [hsqL, hsqR] at hsq
  -- Step 3: Chain D^6 * (2 * u * rho^3) ≤ c * lam * (X^2 rho)^2 * (Y^2 u rho).
  have hD2 : 0 ≤ D * D := sq_nonneg D
  have hX2rho : 0 ≤ X * X * rho := Int.mul_nonneg (sq_nonneg X) (Int.le_of_lt hrho)
  have hX4rho2 : (D * D) * (D * D) ≤ (X * X * rho) * (X * X * rho) :=
    Int.mul_le_mul hX_rep hX_rep hD2 hX2rho
  have hr2 : rho * rho ≤ r_b * r_b :=
    Int.mul_le_mul h1 h1 (Int.le_of_lt hrho) (by omega)
  have hY2 : D * D * (rho * rho) ≤ Y * Y * u * rho :=
    Int.le_trans (Int.mul_le_mul_of_nonneg_left hr2 hD2) hY_rep
  have hD6 : D ^ 6 = (D * D) * (D * D) * (D * D) := by
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul]; ac_rfl
  have hprod : D ^ 6 * (rho * rho) ≤ (X * X * rho) * (X * X * rho) * (Y * Y * u * rho) := by
    have hD2rho2_nn : 0 ≤ D * D * (rho * rho) :=
      Int.mul_nonneg hD2 (sq_nonneg rho)
    calc
      D ^ 6 * (rho * rho) = ((D * D) * (D * D)) * (D * D * (rho * rho)) := by rw [hD6]; ac_rfl
      _ ≤ ((X * X * rho) * (X * X * rho)) * (Y * Y * u * rho) :=
            Int.mul_le_mul hX4rho2 hY2 hD2rho2_nn (Int.mul_nonneg hX2rho hX2rho)
  have hclam : 2 * u * rho ≤ c * lam := by
    have hu2 := Int.mul_le_mul_of_nonneg_left h2 (Int.le_of_lt hu)
    have heq : u * (2 * rho) = 2 * u * rho := by ac_rfl
    omega
  have hpos_scale : 0 < 2 * u * (rho * rho * rho) := by
    have h2u : 0 < 2 * u := by omega
    exact Int.mul_pos h2u (Int.mul_pos (Int.mul_pos hrho hrho) hrho)
  have hbig : 2 * u * (rho * rho * rho) * (729 * D ^ 6) ≤
      2 * u * (rho * rho * rho) * (8 * c * lam * (X + Y) ^ 6) := by
    have hD6rho2_nn : 0 ≤ D ^ 6 * (rho * rho) := by
      have : 0 ≤ D ^ 6 := by rw [hD6]; exact Int.mul_nonneg (Int.mul_nonneg hD2 hD2) hD2
      exact Int.mul_nonneg this (sq_nonneg rho)
    have h729c : 0 ≤ 729 * (c * lam) := Int.mul_nonneg (by decide) (Int.mul_nonneg (Int.le_of_lt hc) (Int.le_of_lt hlam))
    have hclam_pos : 0 ≤ c * lam := Int.mul_nonneg (Int.le_of_lt hc) (Int.le_of_lt hlam)
    have hu_rho3_nn : 0 ≤ u * (rho * rho * rho) :=
      Int.mul_nonneg (Int.le_of_lt hu) (Int.mul_nonneg (sq_nonneg rho) (Int.le_of_lt hrho))
    have h16 : (16 : Int) = 2 * 8 := by rfl
    calc
      2 * u * (rho * rho * rho) * (729 * D ^ 6)
          = 729 * (2 * u * rho) * (D ^ 6 * (rho * rho)) := by ac_rfl
      _ ≤ 729 * (c * lam) * (D ^ 6 * (rho * rho)) :=
            Int.mul_le_mul_of_nonneg_right (Int.mul_le_mul_of_nonneg_left hclam (by decide)) hD6rho2_nn
      _ ≤ 729 * (c * lam) * ((X * X * rho) * (X * X * rho) * (Y * Y * u * rho)) :=
            Int.mul_le_mul_of_nonneg_left hprod h729c
      _ = (c * lam * (u * (rho * rho * rho))) * (729 * (X * X) * (X * X) * (Y * Y)) := by ac_rfl
      _ ≤ (c * lam * (u * (rho * rho * rho))) * (16 * (X + Y) ^ 6) :=
            Int.mul_le_mul_of_nonneg_left hsq (Int.mul_nonneg hclam_pos hu_rho3_nn)
      _ = 2 * u * (rho * rho * rho) * (8 * c * lam * (X + Y) ^ 6) := by
            rw [h16]; ac_rfl
  by_cases hok : 729 * D ^ 6 ≤ 8 * c * lam * (X + Y) ^ 6
  · exact hok
  · have hneg : 8 * c * lam * (X + Y) ^ 6 < 729 * D ^ 6 := by omega
    have hbad := Int.mul_lt_mul_of_pos_left hneg hpos_scale
    omega

#print axioms chSeries_upper
#print axioms all_depth_series_lt_four_thirds
#print axioms s_way_fft_blowup
#print axioms BinTree.kraft_eq
#print axioms cubic_amgm
#print axioms binary_tree_sharpness

end BarrierBounds
