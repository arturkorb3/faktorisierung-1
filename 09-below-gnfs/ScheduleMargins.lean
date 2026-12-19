import Std

/-!
# ScheduleMargins

Exact integer-certified rational inequalities for the Two-Tier Multi-Field
`OneNorm` cascade at `A_col = 1905 / 2000 = 0.9525` (`2 * A_col = 1.9050 < (64/9)^(1/3)`),
including the strict cube gap below `(64/9)^(1/3)`, the main-field mesh, Vandermonde,
and low-box energy margins, Phase 2 (`P_mid = 1025/1000`, `delta_hi = 142/100`), and
the explicit 16-step Phase-3 rational fan ladder from `1.0250` down to `0.9525` with
strict slack `zeta = 1/5000`.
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

/-- Main-field low-box fixed-point margin `(theta_lo - w) * A / delta > eta_star`
    with `theta_lo = 81/25`, `w = 101/100`, `A = 1905/2000`, `delta = 17/20`, `x = 41/50`.
    Equivalently `(theta_lo - w) * A * delta^2 > 1 + alpha_box * delta / x`. -/
theorem main_low_fixedpoint_pos :
    let den : Nat := 100 * 2000 * 400 * 41
    let lhs : Nat := (324 - 101) * 1905 * 289 * 41
    let rhs : Nat := den + 1001 * 17 * 50 * 100 * 20
    rhs < lhs := by
  decide

/-- Main-field low-box rational energy margin `(2*w - 1) * A / delta > theta_lo / 3 + 1 / (3 * delta^2 * 1024)`. -/
theorem main_low_energy_pos :
    let lhs : Nat := 3 * 102 * 1905 * 20 * 17 * 1024
    let rhs : Nat := 81 * 4 * 2000 * 289 * 1024 + 100 * 2000 * 400
    rhs < lhs := by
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

/-- Phase 2 contraction slope `< 1/2`: `3 * dh^2 * A < 6 + dh^3`. -/
theorem phase2_slope_lt_half :
    let a : Nat := 1905
    let d : Nat := 2840
    let s : Nat := 2000
    3 * d ^ 2 * a < 6 * s ^ 3 + d ^ 3 := by
  decide

/-- Phase 2 auxiliary mesh guard `dh^2 * (A + c_hi)/2 > 6/5` (using `c_hi > 9/10`). -/
theorem phase2_mesh_gt_six_fifths :
    12 * 100 ^ 2 * 2000 < 5 * 142 ^ 2 * 3705 := by
  decide

/-- Explicit 16-step Phase-3 rational fan ladder record `(p_cur, p_next, b2, du)` scaled by `10000`,
    at `A_col = 9525 / 10000` and strict budget `budget = 9523 / 10000 = A_col - 2/10000`. -/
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

/-- Exact integer check for one step `(p0, p1, b2, du)` (scaled by `S = 10000`) at
    `A = 9525`, `budget = 9523`:
    strict descent `p1 < p0`, `b2 < A`, `s_A <= budget`, `s_R + s_A - kappa <= budget`,
    auxiliary mesh `du^2 * e > 6/5`, and RAM probe cost `kappa + du/3 < 2*A`. -/
def checkFanStep (step : Nat × Nat × Nat × Nat) : Bool :=
  let (p0, p1, b2, du) := step
  let S : Nat := 10000
  let A : Nat := 9525
  let B : Nat := 9523
  let kap : Nat := A - b2
  let twoE : Nat := p0 + B
  let sA_num : Nat := 2 * S ^ 3 + du * du * twoE
  let sA_den : Nat := 6 * du * b2 * S
  let sum_num : Nat := 2 * b2 * S ^ 3 + p1 * sA_num
  let sum_den : Nat := 6 * du * b2 * p1 * S
  (p1 < p0)
  && (b2 < A)
  && (sA_num * S ≤ B * sA_den)
  && (sum_num * S ≤ (B + kap) * sum_den)
  && (12 * S ^ 3 < 5 * du * du * twoE)
  && (3 * kap + du < 6 * A)

/-- Verifies chain continuity from `10250` down to `9525`. -/
def checkChain : List (Nat × Nat × Nat × Nat) → Nat → Nat → Bool
  | [], cur, target => cur == target
  | (p0, p1, b2, du) :: rest, cur, target =>
      (p0 == cur) && checkFanStep (p0, p1, b2, du) && checkChain rest p1 target

/-- All 16 steps of the explicit Phase-3 rational fan ladder satisfy every strict inequality
    and descend continuously from `P_mid = 1.0250` to `A_col = 0.9525`. -/
theorem phase3_ladder_verified :
    checkChain phase3Ladder 10250 9525 = true := by
  decide

end ScheduleMargins
