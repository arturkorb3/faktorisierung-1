import Std

/-!
# UnconditionalSchedule

Exact integer-arithmetic verification of all four unconditional (zero RH, zero GRH,
zero LPP on `Y_0 / Y_1`) Twisted-Class split high/low recursion schedules — enforcing
every `U14.1` range guard (`4*R_0 < 1`, `v_hi/kappa < 1`, `4*R_1 < v_hi/kappa`,
`(5*v_hi + 1)*R_1 < 1`) AND enforcing `OneNorm`'s strict Lemma B.3 lattice mesh reserve
`15 * (1 + v_hi/kappa + v_bot * A * c^2) > 33` whenever discrete-Gaussian sampling is used:
1. Headline schedule (`C = 629 / 100 = 6.29`, `-55.4%` vs. Brox's `14.1`):
   Discrete Gaussian box (strict Lemma B.3 `> 2.2`) + conservative `28c` probe + streamed Hensel.
2. Pure Uniform-box schedule (`C = 729 / 100 = 7.29`, `-48.3%` vs. `14.1`):
   Pure `U14.1` elementary uniform integer windows (zero `OneNorm` B.3 dependency!) + `28c` + streamed Hensel.
3. Non-streamed Uniform-box schedule (`C = 872 / 100 = 8.72`, `-38.2%` vs. `14.1`):
   Pure `U14.1` uniform windows + `28c` + `U14.1` non-streamed frame-copy charges (`3A`, `v_raw_lo + 2A`).
4. Separate conditional extension (`C = 532 / 100 = 5.32`, `-62.3%` vs. `14.1`):
   Discrete Gaussian box (strict Lemma B.3 `> 2.2`) + Cureton–Thorner Dedekind probe (`c / 3`).
-/

namespace UnconditionalSchedule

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
def Q.pow2 (x : Q) : Q := ⟨x.n * x.n, x.d * x.d⟩
def Q.pow3 (x : Q) : Q := ⟨x.n * x.n * x.n, x.d * x.d * x.d⟩

def Q.ofNat (k : Nat) : Q := ⟨k, 1⟩

/-- Reduces a positive rational by `gcd` to keep exact integer checks fast. -/
def Q.norm (x : Q) : Q :=
  let g := Nat.gcd x.n x.d
  if g == 0 then x else ⟨x.n / g, x.d / g⟩

/-- Exact integer checker for an unconditional single-scale Twisted-Class schedule
    with parameters `(C, A, c, kap, v_hi, a_hi, a_lo, s_ex)` and regime flags
    `(useGaussian, include28c, conservativeCopy)`:
    1. `v_hi > 2`, `kap > v_hi`, `a_hi > v_hi`, `4*R_0 = 2/kap < 1`, `4*R_1 < v_hi/kap`;
    2. `s_ex >= 101/100` (Rosser–Iwaniec bottom guard `B^{1.005 - s_ex} -> 0`) and `2*s_ex*A > r_star`;
    3. Separated-fraction guard `(5*v_hi + 1)*R_1 < 1`;
    4. If `useGaussian`, strict `OneNorm` Lemma B.3 lattice mesh reserve
       `15 * (1 + v_hi/kap + v_bot * A * c^2) > 33`;
    5. Low-level fixed-point contraction `(a_lo - v_bot)*A/c > eta_m`;
    6. Bottom large-mean bound `(2*v_bot - 1)*A > a_lo*c/3 + r_star`;
    7. Coordinate cube margin `(1 - s/C)^3 > 1/2` where `s = A + kap*c/3`;
    8. High-level algebraic cube margin `(1 - v_{A,hi}/C)^3 > v_hi/(2*kap) + 1/10000`;
    9. Direct caps: `probe < C`, `la < C`, `v_raw_hi < C`, `copy_lo < C`. -/
def checkSchedule (C A c kap v_hi a_hi a_lo s_ex : Q)
    (useGaussian include28c conservativeCopy : Bool) : Bool :=
  let q1 := Q.ofNat 1
  let q2 := Q.ofNat 2
  let q3 := Q.ofNat 3
  let q4 := Q.ofNat 4
  let q5 := Q.ofNat 5
  let q28 := Q.ofNat 28
  let r_star := Q.norm (Q.div (Q.add q1 (Q.div v_hi (Q.mul q2 kap))) (Q.mul q3 (Q.mul A c)))
  let v_bot  := Q.norm (Q.add q2 s_ex)
  let R1     := Q.norm (Q.div v_hi (Q.mul q2 (Q.mul kap a_hi)))
  let sep    := Q.norm (Q.mul (Q.add (Q.mul q5 v_hi) q1) R1)
  let c2     := Q.norm (Q.pow2 c)
  let c3     := Q.norm (Q.pow3 c)
  let eta_num :=
    if useGaussian then
      Q.norm (Q.add q1 (Q.div v_hi kap))
    else
      Q.norm (Q.add (Q.add q3 (Q.div v_hi kap)) (Q.div (Q.mul q2 v_hi) (Q.mul kap a_hi)))
  let eta_m := Q.norm (Q.div eta_num c3)
  let mesh_ok :=
    if useGaussian then
      let mesh := Q.norm (Q.add (Q.add q1 (Q.div v_hi kap)) (Q.mul v_bot (Q.mul A c2)))
      Q.lt ⟨11, 5⟩ mesh
    else
      true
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
  let la := if conservativeCopy then Q.norm (Q.mul q3 A) else Q.norm (Q.mul q2 A)
  let copy_lo := if conservativeCopy then Q.norm (Q.add vraw_lo (Q.mul q2 A)) else vraw_lo
  Q.lt q2 v_hi
  && Q.lt v_hi kap
  && Q.lt v_hi a_hi
  && Q.lt q2 kap
  && Q.lt (Q.mul q4 R1) (Q.div v_hi kap)
  && Q.le ⟨101, 100⟩ s_ex
  && Q.lt r_star (Q.mul q2 (Q.mul s_ex A))
  && Q.lt sep q1
  && mesh_ok
  && Q.lt v_bot a_lo
  && Q.lt eta_m lo_lhs
  && Q.lt mean_rhs mean_lhs
  && Q.lt s C
  && Q.lt vA_hi C
  && Q.lt ⟨1, 2⟩ (Q.pow3 one_minus_s)
  && Q.lt theta_guard (Q.pow3 one_minus_vA)
  && Q.lt probe C
  && Q.lt la C
  && Q.lt vraw_hi C
  && Q.lt copy_lo C

/-- Headline unconditional schedule (`C = 6.29`, Gaussian box with STRICT `OneNorm` Lemma B.3
    mesh reserve `> 2.2` + conservative `28c` probe + streamed Hensel, 0 RH, 0 GRH, `-55.4%` vs. `14.1`). -/
theorem headline_629_verified :
    checkSchedule
      ⟨629, 100⟩ ⟨110, 100⟩ ⟨22, 100⟩ ⟨26, 10⟩
      ⟨401, 200⟩ ⟨45, 10⟩ ⟨42, 1⟩ ⟨625, 100⟩
      true true false = true := by
  decide

/-- Pure Uniform-box schedule (`C = 7.29`, retaining `U14.1`'s elementary uniform integer windows
    with ZERO `OneNorm` B.3 dependency + `28c` probe + streamed Hensel, `-48.3%` vs. `14.1`). -/
theorem uniform_729_verified :
    checkSchedule
      ⟨729, 100⟩ ⟨122, 100⟩ ⟨26, 100⟩ ⟨32, 10⟩
      ⟨401, 200⟩ ⟨55, 10⟩ ⟨50, 1⟩ ⟨101, 100⟩
      false true false = true := by
  decide

/-- Ultra-conservative non-streamed Uniform-box schedule (`C = 8.72`, pure `U14.1` uniform windows
    + `28c` probe + `U14.1` non-streamed frame-copy charges `3A` & `v_raw_lo + 2A`, `-38.2%` vs. `14.1`). -/
theorem uniform_copy_872_verified :
    checkSchedule
      ⟨872, 100⟩ ⟨130, 100⟩ ⟨31, 100⟩ ⟨48, 10⟩
      ⟨401, 200⟩ ⟨44, 10⟩ ⟨32, 1⟩ ⟨101, 100⟩
      false true true = true := by
  decide

/-- Separate conditional extension (`C = 5.32`, Gaussian box with strict `OneNorm` Lemma B.3 `> 2.2`
    + Cureton–Thorner effective Dedekind probe `c/3`, `-62.3%` vs. `14.1`). -/
theorem extension_ct_532_verified :
    checkSchedule
      ⟨532, 100⟩ ⟨64, 100⟩ ⟨44, 100⟩ ⟨31, 10⟩
      ⟨401, 200⟩ ⟨38, 10⟩ ⟨18, 1⟩ ⟨255, 100⟩
      true false false = true := by
  decide

/-- All four schedules strictly cut Brox's `141 / 10 = 14.1` by `38.2%` to `62.3%`. -/
theorem all_four_cut_brox_141_sharply :
    629 * 10 < 141 * 100
    ∧ 729 * 10 < 141 * 100
    ∧ 872 * 10 < 141 * 100
    ∧ 532 * 10 < 141 * 100 := by
  decide

end UnconditionalSchedule
