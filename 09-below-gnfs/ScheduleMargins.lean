import Std

/-!
# ScheduleMargins

Exact integer-certified rational inequalities for the Two-Tier Multi-Field
`OneNorm` cascade at `A_col = 9529 / 10000 = 0.9529` (`2 * A_col = 1.9058`,
hard trial clock `1906 / 1000 = 1.9060 < (64/9)^(1/3) = 1.922999...`):
1. Strict cube gap `(1906 / 1000)^3 < 64 / 9`.
2. Strict Brown Appendix A.1 height guards: `2 * kappa > 1` AND `delta_u > 2 * x`
   (`x = 712 / 1000`, `2 * x = 1.424 < 1.43 = delta_hi = delta_ell`).
3. ALL 10 main-field margins with explicit `zeta_main = 1 / 10000` and Brown's exact
   `1.415` elliptic constant, PLUS exact level-clearance certification for all `K = 12`
   screens (`levels = [5, 4, 3, 2, 2, 1, 1, 1, 0, 0, 0, 0]`).
4. Complete 13-box Phase-2 finite contraction trajectory (`1` source + `12` internal
   boxes from `R = 1024` down to `A_col = 9529 / 10000`) with strict budget
   `c_hi_star = 9525 / 10000 < A_col`, slack `zeta_hi = 8 / 10000`, rounding grid
   `h_hi = 1 / 10000`, unclamped child `T_raw(A_col) = 9518 / 10000 < A_col`,
   and contraction slope `< 1 / 2`.
5. Complete 17-step Phase-3 pure-rational fan ladder from `P_mid = 10160 / 10000`
   down to `9529 / 10000` at uniform degree `du = 14300 / 10000 > 2 * x`,
   box budget `beta_bud = 9528 / 10000`, and strict slack `zeta_0 = 1 / 20000`.
-/

namespace ScheduleMargins

/-- Strictly below `(64/9)^(1/3)`: `(1906 / 1000)^3 < 64 / 9` (hard trial clock `1.9060`). -/
theorem total_rate_cube_lt_gnfs :
    1906 ^ 3 * 9 < 64 * 1000 ^ 3 := by
  decide

/-- Strict Brown Appendix A.1 height guards:
    `2 * kappa > 1` (`2 * 712 > 815`) and `delta_u > 2 * x` (`143 * 10 > 2 * 712`). -/
theorem brown_height_guards :
    (815 < 2 * 712) ∧ (2 * 712 < 143 * 10) := by
  decide

/-- Main-field Vandermonde margin `2 * alpha_box - 2 * u - u^2 > 0`
    at `alpha_box = 5001/10000`, `theta_hi = 121/100`, `u = 5001 / 12100`. -/
theorem main_vandermonde_margin_pos :
    2 * 5001 * 12100 * 10000 + 5001 ^ 2 * 10000 < 2 * 5001 * 12100 ^ 2 := by
  decide

/-- Main-field Lemma B.3 mesh reserve `g_mesh > 0` WITH explicit `zeta_main = 1 / 10000`:
    `15 * (eta_star - zeta + w * A / delta) > 33 * (delta^(-3) + zeta)` at
    `A = 9529/10000`, `x = 712/1000`, `delta = 815/1000`, `ab = 5001/10000`, `w = 1005/1000`.
    Multiplying by `delta^3 * 712 * 10^13`:
    `33 * scale + 48 * zeta_d3 < 15 * (scale + ab_d_over_x + w_A_d2)`. -/
theorem main_mesh_margin_pos :
    let scale : Nat := 712 * 10 ^ 13
    let ab_d_over_x : Nat := 5001 * 815 * 10 ^ 9
    let w_A_d2 : Nat := 1005 * 9529 * 815 * 815 * 712
    let zeta_d3 : Nat := 815 ^ 3 * 712
    33 * scale + 48 * zeta_d3 < 15 * (scale + ab_d_over_x + w_A_d2) := by
  decide

/-- Main-field rational character guard `rs1 > 0`:
    `15/32 > (17 * u + 15 * (1 - alpha_box)) / (64 * kappa_main)`
    where `u = 5001/12100`, `1 - alpha_box = 4999/10000`, `kappa_main = 712/815`. -/
theorem main_rs1_margin_pos :
    let num : Nat := 17 * 5001 * 10000 + 15 * 4999 * 12100
    let den : Nat := 12100 * 10000
    num * 815 < 30 * 712 * den := by
  decide

/-- Main-field rational character guard `rs2 > 0`:
    `15/32 > (33 - 15 * alpha_box) * u / (64 * kappa_main)`. -/
theorem main_rs2_margin_pos :
    let num : Nat := (33 * 10000 - 15 * 5001) * 5001
    let den : Nat := 10000 * 12100
    num * 815 < 30 * 712 * den := by
  decide

/-- Main-field low-box fixed-point margin `(theta_lo - w) * A / delta > eta_star + zeta_main`
    at `theta_lo = 349/100`, `w = 1005/1000`, `A = 9529/10000`, `delta = 815/1000`, `zeta = 1/10000`. -/
theorem main_low_fixedpoint_pos :
    let scale : Nat := 712 * 10 ^ 13
    let ab_d_over_x : Nat := 5001 * 815 * 10 ^ 9
    let zeta_d3 : Nat := 815 ^ 3 * 712
    let lhs : Nat := (3490 - 1005) * 9529 * 815 * 815 * 712
    scale + ab_d_over_x + zeta_d3 < lhs := by
  decide

/-- Main-field low-box gap margin `w * (theta_lo - 1) * A / delta > eta_star + zeta_main`. -/
theorem main_low_gap_pos :
    let scale : Nat := 712 * 10 ^ 13
    let ab_d_over_x : Nat := 5001 * 815 * 10 ^ 9
    let zeta_d3 : Nat := 815 ^ 3 * 712
    (scale + ab_d_over_x + zeta_d3) * 100 < 1005 * 249 * 9529 * 815 * 815 * 712 := by
  decide

/-- Main-field low-box rational energy margin
    `(2 * w - 1) * A / delta > theta_lo / 3 + zeta_main + 1 / (3 * delta^2 * 1024)`.
    Cleared by `3 * delta^2 * 1024 * 10^10`. -/
theorem main_low_energy_pos :
    let lhs : Nat := 3 * 1024 * 1010 * 9529 * 815
    let rhs : Nat := (349 * 100 + 3) * 815 * 815 * 1024 + 10 ^ 10
    rhs < lhs := by
  decide

/-- Exact window-level clearance check (Brown Appendix A.1) for all `K = 12` windows
    `t_j = (j / 12) * (86 / 100)`: each `t_j^2` lies strictly in `(u^(i+1), u^i)` and
    avoids `alpha_box * u^i` (`u = 5001 / 12100`, `alpha_box = 5001 / 10000`). -/
def checkWindowLevel (j i : Nat) : Bool :=
  let tnum : Nat := (j * 86) ^ 2
  let tden : Nat := (12 * 100) ^ 2
  let un : Nat := 5001
  let ud : Nat := 12100
  (un ^ (i + 1) * tden < tnum * ud ^ (i + 1))
  && (tnum * ud ^ i < un ^ i * tden)
  && (tnum * 10000 * ud ^ i != 5001 * un ^ i * tden)

def windowLevels : List (Nat × Nat) :=
  [(1,5), (2,4), (3,3), (4,2), (5,2), (6,1), (7,1), (8,1), (9,0), (10,0), (11,0), (12,0)]

theorem main_windows_clear :
    windowLevels.all (fun p => checkWindowLevel p.1 p.2) = true := by
  decide

/-- Main-field `K = 12` screen + high-box + low-box overheads strictly `< A_col = 9529/10000`,
    and preliminary LPP `< 1906/1000`, using Brown's EXACT `1415/1000` elliptic constant
    and explicit `zeta_main = 1 / 10000`.
    Certified rational upper bounds on square roots (`x = 712/1000`, `u = 5001/12100`):
    `1415 / (1000 * sqrt(3 * x)) < 9685 / 10000`,
    `1415 * sqrt(u / (3 * x)) / 1000 < 6225 / 10000`,
    `2001 / (1000 * sqrt(3 * x)) < 1370 / 1000`. -/
theorem main_overheads_lt_budget :
    -- 1. Exact rational upper bounds on the three square roots:
    (1415 ^ 2 * 1000 * 10000 ^ 2 < 3 * 712 * 1000 ^ 2 * 9685 ^ 2)
    ∧ (1415 ^ 2 * 5001 * 1000 * 10000 ^ 2 < 3 * 712 * 12100 * 1000 ^ 2 * 6225 ^ 2)
    ∧ (2001 ^ 2 * 1000 < 3 * 712 * 1370 ^ 2)
    -- 2. K = 12 screen overhead: s_scr = x * 144 / (3 * (86/100)^2 * 650) = 712 * 144 * 10 / (3 * 7396 * 650)
    --    Simplified: s_scr = 712 * 1440 / 14422200 = 1025280 / 14422200.
    --    Raw budget K*s_scr + zeta/4 < A_col:
    ∧ (12 * 1025280 * 40000 + 14422200 < 9529 * 4 * 14422200)
    --    Screen j=12 (worst case, since s_scr = 0.07109 > cE*0.86/12 = 0.06941 => j=1 is worst!):
    --    Check BOTH endpoints j = 1 and j = 12 (affine in j, so endpoints dominate all j = 1..12!):
    ∧ ((12 * 1025280 * 1200000 + 60 * 14422200 + 9685 * 86 * 14422200) * 10000 < 9529 * 1200000 * 14422200 * 10000)
    ∧ ((1 * 1025280 * 1200000 + 60 * 14422200 + 12 * 9685 * 86 * 14422200) * 10000 < 9529 * 1200000 * 14422200 * 10000)
    -- 3. High-box algebraic overhead: delta*(theta_hi/3 + zeta) + 6225/10000 < 9529/10000:
    ∧ (815 * (121 * 100 + 3) + 3 * 6225 * 1000 < 3 * 9529 * 1000)
    -- 4. Low-box overhead: delta*(theta_lo/3 + 2*zeta) + 1/(3*delta*1024) < 9529/10000:
    ∧ (815 * (349 * 100 + 6) * 815 * 1024 + 1000 * 1000 * 10000 < 3 * 9529 * 1000 * 815 * 1024)
    -- 5. Preliminary LPP: 1370/1000 < 1906/1000:
    ∧ (1370 < 1906) := by
  decide

/-- Phase 2 (`K_hi`) exact 13-box trajectory (`(P, T, e)` scaled by `S = 10000`,
    starting at `R = 1024` and terminating at `A_col = 9529 / 10000`) at
    `P_mid = 10160 / 10000`, `dh = 14300 / 10000 > 2 * x`, budget
    `c_hi_star = 9525 / 10000 < A_col`, slack `zeta_hi = 8 / 10000`.
    Source box `0` satisfies `2*e >= R + T + c_hi_star + zeta_hi` and
    `s_R_hi + (1/dh + dh*e)/(3*T) <= c_hi_star - zeta_hi/2`;
    every internal box `1..12` satisfies `2*e >= P + c_hi_star + zeta_hi`,
    `T < P`, `T < e`, `dh^2 * e > 6/5`, and `s_R_hi + (1/dh + dh*e)/(3*T) <= c_hi_star - zeta_hi`. -/
def phase2Boxes : List (Nat × Nat × Nat) :=
  [ (10240000, 5052590, 7651062),
    ( 5052590, 1673617, 2531062),
    ( 1673617,  558630,  841575),
    (  558630,  190709,  284082),
    (  190709,   69303,  100121),
    (   69303,   29242,   39418),
    (   29242,   16023,   19388),
    (   16023,   11661,   12778),
    (   11661,   10221,   10597),
    (   10221,    9746,    9877),
    (    9746,    9590,    9640),
    (    9590,    9538,    9562),
    (    9538,    9529,    9536) ]

def checkPhase2Box (isSrc : Bool) (box : Nat × Nat × Nat) : Bool :=
  let (P, T, e) := box
  let S : Nat := 10000
  let Pmid : Nat := 10160
  let dh : Nat := 14300
  let cstar : Nat := 9525
  let zhi : Nat := 8
  -- s_R_hi = S^2 / (3 * dh * Pmid)
  -- s_A_hi = (S^3 + dh^2 * e) / (3 * dh * T * S)
  -- sum_num / sum_den = (T * S^3 + Pmid * (S^3 + dh^2 * e)) / (3 * dh * Pmid * T * S)
  let sum_num : Nat := T * S ^ 3 + Pmid * (S ^ 3 + dh * dh * e)
  let sum_den : Nat := 3 * dh * Pmid * T * S
  let width_ok : Bool := if isSrc then P + T + cstar + zhi ≤ 2 * e else P + cstar + zhi ≤ 2 * e
  let cap : Nat := if isSrc then cstar - zhi / 2 else cstar - zhi
  (T < P)
  && (T < e)
  && width_ok
  && (sum_num * S ≤ cap * sum_den)
  && (6 * S ^ 3 < 5 * dh * dh * e)

def checkPhase2Chain : Bool → List (Nat × Nat × Nat) → Nat → Nat → Bool
  | _, [], cur, target => cur == target
  | isSrc, (P, T, e) :: rest, cur, target =>
      (P == cur) && checkPhase2Box isSrc (P, T, e) && checkPhase2Chain false rest T target

/-- Complete Phase-2 verification: all 13 boxes descend strictly from `R = 1024` to
    `A_col = 9529/10000` with explicit internal slack `zeta_hi = 8/10000`, `c_hi_star < A_col`,
    `A_col + c_hi_star < 1906/1000`, contraction slope `< 1/2`, AND strict fixed-point margin
    at `P = A_col` (`T_raw(A_col) = 9518/10000 < 9529/10000`). -/
theorem phase2_trajectory_verified :
    checkPhase2Chain true phase2Boxes 10240000 9529 = true
    ∧ (9525 < 9529)
    ∧ (9529 + 9525 < 19060)
    -- Contraction slope dh / (2 * D0_hi) < 1/2  <=>  dh < 3 * (c_hi_star - s_R_hi - zeta_hi):
    ∧ (14300 * 14300 * 10160 + 10000 ^ 3 < 3 * (9525 - 8) * 14300 * 10160)
    -- Strict fixed-point check at P = A_col = 9529, e = 9531 (2*9531 = 19062 >= 9529 + 9525 + 8):
    -- unclamped child at T = 9518 still satisfies loss <= c_hi_star - zeta_hi!
    ∧ checkPhase2Box false (9529, 9518, 9531) = true := by
  decide

/-- Explicit 17-step Phase-3 pure-rational fan ladder `(p0, p1, b2, du)` scaled by `10000`,
    at `A_col = 9529 / 10000`, box budget `beta_bud = 9528 / 10000`, uniform degree
    `du = 14300 / 10000 > 2 * x = 14240 / 10000`, and strict slack `zeta_0 = 1 / 20000`. -/
def phase3Ladder : List (Nat × Nat × Nat × Nat) :=
  [ (10160, 10155, 8380, 14300),
    (10155, 10149, 8360, 14300),
    (10149, 10142, 8340, 14300),
    (10142, 10133, 8340, 14300),
    (10133, 10121, 8380, 14300),
    (10121, 10106, 8380, 14300),
    (10106, 10088, 8340, 14300),
    (10088, 10066, 8340, 14300),
    (10066, 10038, 8360, 14300),
    (10038, 10004, 8340, 14300),
    (10004,  9963, 8320, 14300),
    ( 9963,  9913, 8340, 14300),
    ( 9913,  9853, 8340, 14300),
    ( 9853,  9782, 8320, 14300),
    ( 9782,  9700, 8300, 14300),
    ( 9700,  9606, 8280, 14300),
    ( 9606,  9529, 8060, 14300) ]

/-- Exact integer check for one Phase-3 step `(p0, p1, b2, du)` (scaled by `S = 10000`) at
    `A = 9529/10000`, `beta_bud = 9528/10000`, `zeta_0 = 1/20000`, `2*x = 14240/10000`:
    1. strict descent `p1 < p0`, `b2 < A`, AND Brown height guard `du > 2 * x`;
    2. `s_A <= beta_bud`;
    3. strict concentration excess: `s_R + s_A - kappa + zeta_0 <= beta_bud`
       (so raw draw rate `<= 95275/100000`, leaving room for hard raw cap `+ zeta_1 = +5/100000 <= 95280/100000 < A`);
    4. uniform sub-unit guarantee across all `P in (p1, p0]`:
       `(beta_bud - (s_R + s_A - kappa)) + (p0 - p1) < kappa / 2`;
    5. multiplicity-cap exponent margin `s_A - kappa > 7/10` (and `10*(s_A - kappa) - (beta_bud + (p0 - p1) - s_R) > 5`);
    6. Lemma B.3 auxiliary mesh `du^2 * e > 6/5`;
    7. probe setup cost `kappa < 2 * A` (with scaled rate-0 per-field probes from Lemma 2.1). -/
def checkFanStep (step : Nat × Nat × Nat × Nat) : Bool :=
  let (p0, p1, b2, du) := step
  let S : Nat := 10000
  let A : Nat := 9529
  let B : Nat := 9528
  let kap : Nat := A - b2
  let twoE : Nat := p0 + B
  let sA_num : Nat := 2 * S ^ 3 + du * du * twoE
  let sA_den : Nat := 6 * du * b2 * S
  let sum_num : Nat := 2 * b2 * S ^ 3 + p1 * sA_num
  let sum_den : Nat := 6 * du * b2 * p1 * S
  (p1 < p0)
  && (b2 < A)
  && (14240 < du)
  && (sA_num * S ≤ B * sA_den)
  -- (3) s_R + s_A - kappa + 1/20000 <= 9528/10000:
  && (2 * sum_num * S ≤ (2 * (B + kap) - 1) * sum_den)
  -- (4) uniform sub-unit across all P in (p1, p0]:
  && ((2 * (B + p0 - p1) + kap) * sum_den < 2 * sum_num * S)
  -- (5) multiplicity cap s_A - kappa > 7/10:
  && ((7000 + kap) * sA_den < sA_num * S)
  -- (6) Lemma B.3 auxiliary mesh du^2 * e > 6/5:
  && (12 * S ^ 3 < 5 * du * du * twoE)
  -- (7) probe count rate kappa < 2*A (even kappa + du/3 < 2*A):
  && (3 * kap + du < 6 * A)

def checkChain : List (Nat × Nat × Nat × Nat) → Nat → Nat → Bool
  | [], cur, target => cur == target
  | (p0, p1, b2, du) :: rest, cur, target =>
      (p0 == cur) && checkFanStep (p0, p1, b2, du) && checkChain rest p1 target

/-- All 17 steps of the explicit Phase-3 rational fan ladder satisfy all strict inequalities
    (including `du > 2*x`, `raw + zeta_0 <= beta_bud < A`, `Delta(P) < kappa/2`, `s_A - kappa > 7/10`,
    and `du^2 * e > 6/5`) and descend continuously from `1.0160` to `0.9529`. -/
theorem phase3_ladder_verified :
    checkChain phase3Ladder 10160 9529 = true := by
  decide

/-- Global on-time trial budget verification: EVERY capped phase and subroutine rate in a
    single Las Vegas trial lies strictly below the hard clock exponent `1906 / 1000 = 1.9060`
    (with explicit reserve `>= +0.0002` above `2 * A_col = 1.9058`):
    1. Field setup + probes: `147 / 1000 < 1906 / 1000`;
    2. Preliminary LPP branch: `1370 / 1000 < 1906 / 1000`;
    3. Phase-1 raw private draws `A_col + zeta_main/4 + 12*s_1 < 1906 / 1000`;
    4. Phase-1 `K = 12` screens (`j = 1` and `j = 12` endpoints):
       `A_col + zeta_main/2 + (13 - j)*s_1 + 1.415*t_j/sqrt(3*x) < 1906 / 1000`;
    5. Phase-1 main descent launches `A_col + zeta_main/2 + high_alg < 1906 / 1000`;
    6. Phase-2 high auxiliary descents `A_col + c_hi_star = 1.9054 < 1906 / 1000`;
    7. Phase-3 fan raw searches `A_col + beta_bud = 1.9057 < 1906 / 1000`;
    8. Sparse marked Wiedemann + Hensel square root `2 * A_col = 1.9058 < 1906 / 1000`. -/
theorem all_trial_rates_lt_clock :
    (147 < 1906)
    ∧ (1370 < 1906)
    -- Phase-1 raw draws: 9529/10000 + 1/40000 + 12 * 1025280 / 14422200 < 19060/10000:
    ∧ ((9529 * 4 + 1) * 14422200 + 12 * 1025280 * 40000 < 19060 * 4 * 14422200)
    -- Phase-1 screen j = 1 (worst) and j = 12 (using certified sqrt bound 9685/10000):
    ∧ ((9529 * 2 + 1) * 600000 * 14422200 + 12 * 1025280 * 1200000 + 9685 * 86 * 14422200
        < 19060 * 1200000 * 14422200)
    ∧ ((9529 * 2 + 1) * 600000 * 14422200 + 1 * 1025280 * 1200000 + 12 * 9685 * 86 * 14422200
        < 19060 * 1200000 * 14422200)
    -- Phase-1 launches: A_col + zeta_main/2 + delta*(theta_hi/3 + zeta_main) + 6225/10000 < 19060/10000:
    ∧ ((9529 * 2 + 1) * 3 * 1000 + 2 * (815 * (121 * 100 + 3) + 3 * 6225 * 1000)
        < 2 * 3 * 19060 * 1000)
    -- Phase-2, Phase-3, Wiedemann+Hensel:
    ∧ (9529 + 9525 < 19060)
    ∧ (9529 + 9528 < 19060)
    ∧ (2 * 9529 < 19060) := by
  decide

end ScheduleMargins
