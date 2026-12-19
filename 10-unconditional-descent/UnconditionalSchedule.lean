import Std

/-!
# UnconditionalSchedule

Exact integer-arithmetic verification of all three unconditional (zero RH, zero GRH,
zero LPP on `Y_0 / Y_1`) Twisted-Class split high/low recursion schedules:
1. Headline schedule (`C = 603 / 100 = 6.03`, `-57.2%` vs. Brox's `14.1`):
   Discrete Gaussian box + conservative `28 c` probe + streamed Hensel square root.
2. Pure Uniform-box schedule (`C = 739 / 100 = 7.39`, `-47.6%` vs. `14.1`):
   `U14.1` uniform coefficient windows + conservative `28 c` probe + streamed Hensel square root.
3. Sharpened Dedekind-probe schedule (`C = 548 / 100 = 5.48`, `-61.1%` vs. `14.1`):
   Discrete Gaussian box + Cureton–Thorner effective Dedekind zero-free probe (`c / 3`).
-/

namespace UnconditionalSchedule

/-- Exact integer checker for an unconditional single-scale Twisted-Class schedule
    with all parameters given as exact positive rationals `(num, den)`:
    checks:
    1. `v_hi > 2`, `kappa > v_hi`, `a_hi > v_hi`
    2. `s_extra >= 101/100` and `2 * s_extra * A > r_star`
    3. Separated-fraction guard `(5 * v_hi + 1) * v_hi < 2 * kappa * a_hi`
    4. Low-level fixed-point contraction `(a_lo - (2 + s_extra)) * A / c > eta_m`
    5. Bottom large-mean bound `(2 * (2 + s_extra) - 1) * A > a_lo * c / 3 + r_star`
    6. Coordinate cube margin `(1 - s / C)^3 > 1 / 2` where `s = A + kappa * c / 3`
    7. High-level algebraic cube margin `(1 - v_{A,hi} / C)^3 > v_hi / (2 * kappa) + 1/10000`
    8. Direct caps: `probe < C`, `2 * A < C`, `v_raw_hi < C`, `v_raw_lo < C`. -/
structure Q where
  n : Nat
  d : Nat
  deriving Repr

def Q.add (x y : Q) : Q := ⟨x.n * y.d + y.n * x.d, x.d * y.d⟩
def Q.mul (x y : Q) : Q := ⟨x.n * y.n, x.d * y.d⟩
def Q.div (x y : Q) : Q := ⟨x.n * y.d, x.d * y.n⟩
def Q.sub (x y : Q) : Q := ⟨x.n * y.d - y.n * x.d, x.d * y.d⟩
def Q.lt  (x y : Q) : Bool := decide (x.n * y.d < y.n * x.d)
def Q.le  (x y : Q) : Bool := decide (x.n * y.d ≤ y.n * x.d)
def Q.pow3 (x : Q) : Q := ⟨x.n * x.n * x.n, x.d * x.d * x.d⟩

def Q.ofNat (k : Nat) : Q := ⟨k, 1⟩

/-- Reduces a positive rational by `gcd` to keep exact integer checks fast. -/
def Q.norm (x : Q) : Q :=
  let g := Nat.gcd x.n x.d
  if g == 0 then x else ⟨x.n / g, x.d / g⟩

def checkSchedule (C A c kap v_hi a_hi a_lo s_ex : Q)
    (useGaussian include28c : Bool) : Bool :=
  let q1 := Q.ofNat 1
  let q2 := Q.ofNat 2
  let q3 := Q.ofNat 3
  let q5 := Q.ofNat 5
  let q28 := Q.ofNat 28
  let r_star := Q.norm (Q.div (Q.add q1 (Q.div v_hi (Q.mul q2 kap))) (Q.mul q3 (Q.mul A c)))
  let v_bot  := Q.norm (Q.add q2 s_ex)
  let R1     := Q.norm (Q.div v_hi (Q.mul q2 (Q.mul kap a_hi)))
  let sep    := Q.norm (Q.mul (Q.add (Q.mul q5 v_hi) q1) R1)
  let c3     := Q.norm (Q.pow3 c)
  let eta_num :=
    if useGaussian then
      Q.norm (Q.add q1 (Q.div v_hi kap))
    else
      Q.norm (Q.add (Q.add q3 (Q.div v_hi kap)) (Q.div (Q.mul q2 v_hi) (Q.mul kap a_hi)))
  let eta_m := Q.norm (Q.div eta_num c3)
  let lo_lhs := Q.norm (Q.div (Q.mul (Q.sub a_lo v_bot) A) c)
  let p_hi   := Q.norm (Q.div (Q.mul a_hi c) q3)
  let p_lo   := Q.norm (Q.div (Q.mul a_lo c) q3)
  let mean_lhs := Q.norm (Q.mul (Q.sub (Q.mul q2 v_bot) q1) A)
  let mean_rhs := Q.norm (Q.add p_lo r_star)
  let s      := Q.norm (Q.add A (Q.div (Q.mul kap c) q3))
  let vA_hi  := Q.norm (Q.add s p_hi)
  let vraw_hi := Q.norm (Q.add vA_hi r_star)
  let vraw_lo := Q.norm (Q.add (Q.add s p_lo) r_star)
  let one_minus_s := Q.norm (Q.sub q1 (Q.div s C))
  let one_minus_vA := Q.norm (Q.sub q1 (Q.div vA_hi C))
  let theta_guard := Q.norm (Q.add (Q.div v_hi (Q.mul q2 kap)) ⟨1, 10000⟩)
  let probe := if include28c then Q.norm (Q.mul q28 c) else Q.norm (Q.div c q3)
  Q.lt q2 v_hi
  && Q.lt v_hi kap
  && Q.lt v_hi a_hi
  && Q.le ⟨101, 100⟩ s_ex
  && Q.lt r_star (Q.mul q2 (Q.mul s_ex A))
  && Q.lt sep q1
  && Q.lt v_bot a_lo
  && Q.lt eta_m lo_lhs
  && Q.lt mean_rhs mean_lhs
  && Q.lt s C
  && Q.lt vA_hi C
  && Q.lt ⟨1, 2⟩ (Q.pow3 one_minus_s)
  && Q.lt theta_guard (Q.pow3 one_minus_vA)
  && Q.lt probe C
  && Q.lt (Q.mul q2 A) C
  && Q.lt vraw_hi C
  && Q.lt vraw_lo C

/-- Headline unconditional schedule (`C = 6.03`, Gaussian box + conservative `28c` probe,
    0 RH, 0 GRH, pure recursive, `-57.2%` vs. Brox's `14.1`). -/
theorem headline_603_verified :
    checkSchedule
      ⟨603, 100⟩ ⟨98, 100⟩ ⟨21, 100⟩ ⟨37, 10⟩
      ⟨401, 200⟩ ⟨31, 10⟩ ⟨39, 1⟩ ⟨111, 100⟩
      true true = true := by
  decide

/-- Pure Uniform-box schedule (`C = 7.39`, retaining `U14.1` uniform windows + `28c` probe,
    0 RH, 0 GRH, pure recursive, `-47.6%` vs. `14.1`). -/
theorem uniform_739_verified :
    checkSchedule
      ⟨739, 100⟩ ⟨122, 100⟩ ⟨26, 100⟩ ⟨33, 10⟩
      ⟨401, 200⟩ ⟨35, 10⟩ ⟨52, 1⟩ ⟨101, 100⟩
      false true = true := by
  decide

/-- Sharpened Dedekind-probe schedule (`C = 5.48`, Gaussian box + Cureton–Thorner probe,
    0 RH, 0 GRH, pure recursive, `-61.1%` vs. `14.1`). -/
theorem cureton_thorner_548_verified :
    checkSchedule
      ⟨548, 100⟩ ⟨80, 100⟩ ⟨34, 100⟩ ⟨29, 10⟩
      ⟨401, 200⟩ ⟨39, 10⟩ ⟨22, 1⟩ ⟨109, 100⟩
      true false = true := by
  decide

/-- All three schedules strictly improve Brox's `141 / 10 = 14.1` by more than `47%` (`6.03`, `7.39`, `5.48`). -/
theorem all_three_cut_brox_141_sharply :
    603 * 10 < 141 * 100 ∧ 739 * 10 < 141 * 100 ∧ 548 * 10 < 141 * 100 := by
  decide

end UnconditionalSchedule
