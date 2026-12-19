import Std

/-!
# ScheduleMargins

Exact integer-certified rational inequalities for the Two-Tier Multi-Field
`OneNorm` cascade at `A_col = 1905 / 2000 = 0.9525` (`2 * A_col = 1.9050 < (64/9)^(1/3)`),
including the strict cube gap below `(64/9)^(1/3)`, ALL 10 main-field margins
(Vandermonde, Lemma B.3 mesh, rational character guards `rs1`/`rs2`, low-box fixed point,
gap, and energy, `K = 12` screen & high/low overhead, and preliminary LPP),
Phase 2 (`P_mid = 1025/1000`, `delta_hi = 142/100`, including `c_hi > 9/10` and `c_hi < A`),
and the explicit 16-step Phase-3 rational fan ladder from `1.0250` down to `0.9525` at
`beta_bud = 9524 / 10000` with strict concentration excess `>= zeta_0 = 1 / 20000`,
uniform sub-unit guarantee `excess + (p0 - p1) < kappa / 2`, and multiplicity margin
`s_A - kappa > 7 / 10`.
-/

namespace ScheduleMargins

/-- Strictly below `(64/9)^(1/3)`: `(1905 / 1000)^3 < 64 / 9`. -/
theorem total_rate_cube_lt_gnfs :
    1905 ^ 3 * 9 < 64 * 1000 ^ 3 := by
  decide

/-- Even the sharper limiting threshold `1904 / 1000` satisfies `(1904/1000)^3 < 64/9`. -/
theorem threshold_rate_cube_lt_gnfs :
    1904 ^ 3 * 9 < 64 * 1000 ^ 3 := by
  decide

/-- Main-field Vandermonde margin `2 * alpha_box - 2 * u - u^2 > 0`
    at `alpha_box = 1001/2000`, `theta_hi = 61/50`, `u = alpha_box / theta_hi = 1001 / 2440`. -/
theorem main_vandermonde_margin_pos :
    2 * 1001 * 2440 * 2000 + 1001 ^ 2 * 2000 < 2 * 1001 * 2440 ^ 2 := by
  decide

/-- Main-field Lemma B.3 mesh reserve `g_mesh > 0` at `A = 1905/2000`, `x = 41/50`,
    `delta = 17/20`, `alpha_box = 1001/2000`, `w = 101/100`.
    Equivalently `15 * (1 + alpha_box * delta / x + w * A * delta^2) > 33`. -/
theorem main_mesh_margin_pos :
    let den : Nat := 100 * 2000 * 400 * 41
    let lhs : Nat := 15 * (den + 1001 * 17 * 50 * 100 * 20 + 101 * 1905 * 289 * 41)
    let rhs : Nat := 33 * den
    rhs < lhs := by
  decide

/-- Main-field rational character guard `rs1 > 0`:
    `15/32 > (17 * u + 15 * (1 - alpha_box)) / (64 * kappa_main)`
    where `u = 1001/2440`, `1 - alpha_box = 999/2000`, `kappa_main = 82/85`. -/
theorem main_rs1_margin_pos :
    let num : Nat := 17 * 1001 * 2000 + 15 * 999 * 2440
    let den : Nat := 2440 * 2000
    num * 85 < 30 * 82 * den := by
  decide

/-- Main-field rational character guard `rs2 > 0`:
    `15/32 > (33 - 15 * alpha_box) * u / (64 * kappa_main)`. -/
theorem main_rs2_margin_pos :
    let num : Nat := (33 * 2000 - 15 * 1001) * 1001
    let den : Nat := 2000 * 2440
    num * 85 < 30 * 82 * den := by
  decide

/-- Main-field low-box fixed-point margin `(theta_lo - w) * A / delta > eta_star`
    with `theta_lo = 81/25`, `w = 101/100`, `A = 1905/2000`, `delta = 17/20`, `x = 41/50`.
    Equivalently `(theta_lo - w) * A * delta^2 > 1 + alpha_box * delta / x`. -/
theorem main_low_fixedpoint_pos :
    let den : Nat := 100 * 2000 * 400 * 41
    let lhs : Nat := (324 - 101) * 1905 * 289 * 41
    let rhs : Nat := den + 1001 * 17 * 50 * 100 * 20
    rhs < lhs := by
  decide

/-- Main-field low-box gap margin `w * (1 - 1/theta_lo) * A / delta > eta_star / theta_lo`,
    equivalently `w * (theta_lo - 1) * A * delta^2 > 1 + alpha_box * delta / x`. -/
theorem main_low_gap_pos :
    let den : Nat := 100 * 2000 * 400 * 41
    let rhs : Nat := den + 1001 * 17 * 50 * 100 * 20
    rhs * 25 < 101 * 56 * 1905 * 289 * 41 := by
  decide

/-- Main-field low-box rational energy margin `(2*w - 1) * A / delta > theta_lo / 3 + 1 / (3 * delta^2 * 1024)`. -/
theorem main_low_energy_pos :
    let lhs : Nat := 3 * 102 * 1905 * 20 * 17 * 1024
    let rhs : Nat := 81 * 4 * 2000 * 289 * 1024 + 100 * 2000 * 400
    rhs < lhs := by
  decide

/-- Main-field `K = 12` screen + high-box + low-box overhead `< A_col = 1905/2000`,
    and preliminary LPP `2.001 / sqrt(3*x) < 2*A_col = 1905/1000`.
    Checked via exact rational upper bounds on square roots (`sqrt(2/(3*x)) < 902/1000`,
    `sqrt(2*u/(3*x)) < 578/1000`, `1/sqrt(3*x) < 638/1000`). -/
theorem main_overheads_lt_budget :
    -- 1. Rational upper bounds on the three square roots (x = 41/50, u = 1001/2440):
    (2 * 50 * 1000 ^ 2 < 3 * 41 * 902 ^ 2)
    ∧ (2 * 1001 * 50 * 1000 ^ 2 < 3 * 41 * 2440 * 578 ^ 2)
    ∧ (50 * 1000 ^ 2 < 3 * 41 * 638 ^ 2)
    -- 2. K = 12 screen overhead: s_scr = (41/150) * (169/650) = 6929 / 97500;
    --    for all 0 <= j <= 12, (13 - j)*s_scr + (j/13)*(902/1000) < 1905/2000 (max at j = 12):
    ∧ (12 * 6929 * 2000 < 1905 * 97500)
    ∧ (1 * 6929 * 13 * 1000 * 2000 + 12 * 902 * 97500 * 2000 < 1905 * 13 * 1000 * 97500)
    -- 3. High-box overhead: delta*theta_hi/3 + 578/1000 = 17*61/3000 + 578/1000 < 1905/2000:
    ∧ ((17 * 61 + 3 * 578) * 2 < 1905 * 3)
    -- 4. Low-box overhead: delta*theta_lo/3 + 1/(3*delta*1024) = 17*81/1500 + 20/(3*17*1024) < 1905/2000:
    ∧ (17 * 81 * 17 * 1024 * 4 + 20 * 500 * 4 < 1905 * 3 * 17 * 1024)
    -- 5. Preliminary LPP: 2001/1000 * 638/1000 < 1905/1000:
    ∧ (2001 * 638 < 1905 * 1000) := by
  decide

/-- Phase 2 (`K_hi`) terminal cost bound `c_hi < A` at `A = 1905/2000`, `P_mid = 1025/1000`, `dh = 142/100`:
    `1/(3*dh)*(1/P_mid + 1/A) + dh/3 < A`. -/
theorem phase2_terminal_cost_lt_A :
    let a : Nat := 1905
    let p : Nat := 2050
    let d : Nat := 2840
    let s : Nat := 2000
    (a + p) * s ^ 2 + d ^ 2 * p * a < 3 * d * p * a ^ 2 := by
  decide

/-- Phase 2 exact lower bound `c_hi > 9/10` (used to certify `phase2_mesh_gt_six_fifths` with no gap):
    since `c_hi = (1/(3*dh)*(1/P_mid + 1/A) + dh/6) / (1 - dh/(6*A)) = (2*s^3*(a+p) + d^2*a*p) / (s*d*p*(6*a - d))`,
    `c_hi > 9/10` is equivalent to `9 * (6*a - d) * d * p * s < 10 * (2*(a+p)*s^3 + d^2*a*p)`. -/
theorem phase2_chi_gt_nine_tenths :
    let a : Nat := 1905
    let p : Nat := 2050
    let d : Nat := 2840
    let s : Nat := 2000
    9 * (6 * a - d) * d * p * s < 10 * (2 * (a + p) * s ^ 3 + d ^ 2 * a * p) := by
  decide

/-- Phase 2 contraction slope `< 1/2`: `3 * dh^2 * A < 6 + dh^3`. -/
theorem phase2_slope_lt_half :
    let a : Nat := 1905
    let d : Nat := 2840
    let s : Nat := 2000
    3 * d ^ 2 * a < 6 * s ^ 3 + d ^ 3 := by
  decide

/-- Phase 2 auxiliary mesh guard `dh^2 * (A + c_hi)/2 > 6/5` (using certified `c_hi > 9/10`). -/
theorem phase2_mesh_gt_six_fifths :
    12 * 100 ^ 2 * 2000 < 5 * 142 ^ 2 * 3705 := by
  decide

/-- Explicit 16-step Phase-3 rational fan ladder record `(p_cur, p_next, b2, du)` scaled by `10000`,
    at `A_col = 9525 / 10000` and box budget `beta_bud = 9524 / 10000` (`twoE = p0 + beta_bud`),
    providing strict concentration slack `zeta_0 = 1 / 20000 = 0.00005` on every step. -/
def phase3Ladder : List (Nat × Nat × Nat × Nat) :=
  [ (10250, 10233, 8320, 13500),
    (10233, 10213, 8320, 13600),
    (10213, 10190, 8320, 13600),
    (10190, 10164, 8320, 13600),
    (10164, 10134, 8320, 13600),
    (10134, 10100, 8320, 13600),
    (10100, 10062, 8300, 13600),
    (10062, 10018, 8300, 13700),
    (10018,  9969, 8300, 13700),
    ( 9969,  9914, 8300, 13700),
    ( 9914,  9853, 8300, 13800),
    ( 9853,  9785, 8280, 13800),
    ( 9785,  9711, 8280, 13900),
    ( 9711,  9630, 8280, 13900),
    ( 9630,  9543, 8280, 14000),
    ( 9543,  9525, 8260, 14000) ]

/-- Exact integer check for one Phase-3 step `(p0, p1, b2, du)` (scaled by `S = 10000`) at
    `A = 9525 / 10000`, `beta_bud = 9524 / 10000`, `zeta_0 = 1 / 20000`:
    1. strict descent `p1 < p0` and `b2 < A`;
    2. `s_A <= beta_bud`;
    3. strict concentration excess: `s_R + s_A - kappa + zeta_0 <= beta_bud`
       (so raw draw rate `s_R + s_A - kappa <= 95235/100000 < A` AND excess `>= zeta_0`);
    4. uniform sub-unit guarantee across all `P in (p1, p0]`:
       `(beta_bud - (s_R + s_A - kappa)) + (p0 - p1) < kappa / 2`, i.e.,
       `2 * (beta_bud + p0 - p1) + kappa < 2 * (s_R + s_A)`;
    5. multiplicity-cap exponent margin `s_A - kappa > 7/10`;
    6. auxiliary mesh `du^2 * e > 6/5`;
    7. RAM probe cost `kappa + du/3 < 2*A`. -/
def checkFanStep (step : Nat × Nat × Nat × Nat) : Bool :=
  let (p0, p1, b2, du) := step
  let S : Nat := 10000
  let A : Nat := 9525
  let B : Nat := 9524
  let kap : Nat := A - b2
  let twoE : Nat := p0 + B
  let sA_num : Nat := 2 * S ^ 3 + du * du * twoE
  let sA_den : Nat := 6 * du * b2 * S
  let sum_num : Nat := 2 * b2 * S ^ 3 + p1 * sA_num
  let sum_den : Nat := 6 * du * b2 * p1 * S
  (p1 < p0)
  && (b2 < A)
  && (sA_num * S ≤ B * sA_den)
  -- (3) s_R + s_A - kappa + 1/20000 <= 9524/10000  <=>  2*(s_R + s_A) <= (2*(B + kap) - 1)/S:
  && (2 * sum_num * S ≤ (2 * (B + kap) - 1) * sum_den)
  -- (4) uniform sub-unit across all P in (p1, p0]: 2*(B + p0 - p1) + kap < 2*(s_R + s_A)*S:
  && ((2 * (B + p0 - p1) + kap) * sum_den < 2 * sum_num * S)
  -- (5) multiplicity cap s_A - kappa > 7/10:
  && ((7000 + kap) * sA_den < sA_num * S)
  -- (6) auxiliary mesh du^2 * e > 6/5:
  && (12 * S ^ 3 < 5 * du * du * twoE)
  -- (7) RAM probe cost kappa + du/3 < 2*A:
  && (3 * kap + du < 6 * A)

/-- Verifies chain continuity from `10250` down to `9525`. -/
def checkChain : List (Nat × Nat × Nat × Nat) → Nat → Nat → Bool
  | [], cur, target => cur == target
  | (p0, p1, b2, du) :: rest, cur, target =>
      (p0 == cur) && checkFanStep (p0, p1, b2, du) && checkChain rest p1 target

/-- All 16 steps of the explicit Phase-3 rational fan ladder satisfy all 7 strict inequalities
    (including strict excess `>= 1/20000`, uniform sub-unit `Delta(P) < kappa/2`, and
    multiplicity margin `s_A - kappa > 7/10`) and descend continuously from `1.0250` to `0.9525`. -/
theorem phase3_ladder_verified :
    checkChain phase3Ladder 10250 9525 = true := by
  decide

end ScheduleMargins
