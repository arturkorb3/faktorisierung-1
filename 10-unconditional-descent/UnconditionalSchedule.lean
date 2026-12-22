import Std

/-!
# UnconditionalSchedule

Exact integer-arithmetic verification of both pure `U14.1` Uniform-Box unconditional
(zero RH, zero GRH, zero `OneNorm` `(B.1)` / Lemma B.3 / Lemma B.6, zero LPP on `Y_0 / Y_1`)
Twisted-Class split high/low recursion schedules — enforcing every `U14.1` range guard
(`4*R_0 < 1`, `v_hi/kappa < 1`, `4*R_1 < v_hi/kappa`, `(5*v_hi + 1)*R_1 < 1`) and every
direct cost item from Brox § 6 (`3A`/`2A`, `v_raw_lo + max(A, 2c/3)`, `v_raw_lo + 2A`,
`v_raw_hi + 2A`, `28c`, `A + 2c`):
1. Headline schedule (`C = 29 / 4 = 7.25`, `-48.6%` vs. Brox's `14.1`):
   Pure `U14.1` elementary uniform integer windows + conservative `28c` probe + deterministic
   streamed stack/Hensel lifting (`OneNorm` App. E–F, zero RH/GRH).
2. Self-contained Brox-only schedule (`C = 87 / 10 = 8.70`, `-38.3%` vs. `14.1`):
   Pure `U14.1` uniform integer windows + `28c` probe + exact non-streamed Brox § 6
   frame-copy and cubic LLL square-root charges (zero imports from `OneNorm`).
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
def Q.pow3 (x : Q) : Q := ⟨x.n * x.n * x.n, x.d * x.d * x.d⟩

def Q.ofNat (k : Nat) : Q := ⟨k, 1⟩

/-- Reduces a positive rational by `gcd` to keep exact integer checks fast. -/
def Q.norm (x : Q) : Q :=
  let g := Nat.gcd x.n x.d
  if g == 0 then x else ⟨x.n / g, x.d / g⟩

/-- Exact integer checker for a pure `U14.1` Uniform-Box unconditional single-scale
    Twisted-Class schedule with parameters `(C, delta, A, c, kap, v_hi, a_hi, a_lo, h_star, s_ex)`
    and machine-model flag `conservativeCopy` (true = Brox § 6 non-streamed frame-copy
    & cubic LLL; false = multitape Bernstein batch smoothness in blocks of size `B` +
    deterministic streamed stack & Hensel lifting):
    1. `v_hi > 2`, `kap > v_hi`, `a_hi > v_hi`, `4*R_0 = 2/kap < 1`, `4*R_1 < v_hi/kap`;
    2. `s_ex >= 101/100` (Rosser–Iwaniec bottom guard `B^{1.005 - s_ex} -> 0`) and `2*s_ex*A > r_star`;
    3. Separated-fraction guard `(5*v_hi + 1)*R_1 < 1`;
    4. Strict deterministic upper field-height constant `h_star`:
       `eta_m = (3 + v_hi/kap + 2*v_hi/(kap*a_hi)) / c^3 < h_star < (a_lo - v_bot)*A/c`;
    5. Bottom large-mean bound `(2*v_bot - 1)*A > a_lo*c/3 + r_star`;
    6. True additive rate slack `delta > 0` on ALL recursive and direct terms (`C_eff := C - delta`):
       - Coordinate recursion: `s + 2^(-1/3)*C < C - delta`, i.e. `((C - delta - s)/C)^3 > 1/2`;
       - High-level algebraic recursion: `v_{A,hi} + theta_guard^(1/3)*C < C - delta`,
         i.e. `((C - delta - v_{A,hi})/C)^3 > theta_guard`;
       - All direct & low-level costs strictly `< C - delta`:
         `28*c`, `A + 2*c`, `la` (`3*A` or `2*A`), `v_{A,lo}`, `s + A`, `s + 2*c/3`,
         `v_{raw,hi}` (or `+ 2*A`), `v_{raw,lo}` (or `+ 2*A`, `+ A`, `+ 2*c/3`). -/
def checkPureUniformSchedule (C delta A c kap v_hi a_hi a_lo h_star s_ex : Q)
    (conservativeCopy : Bool) : Bool :=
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
  let c3     := Q.norm (Q.pow3 c)
  let eta_num := Q.norm (Q.add (Q.add q3 (Q.div v_hi kap)) (Q.div (Q.mul q2 v_hi) (Q.mul kap a_hi)))
  let eta_m  := Q.norm (Q.div eta_num c3)
  let lo_lhs := Q.norm (Q.div (Q.mul (Q.sub a_lo v_bot) A) c)
  let p_hi   := Q.norm (Q.div (Q.mul a_hi c) q3)
  let p_lo   := Q.norm (Q.div (Q.mul a_lo c) q3)
  let mean_lhs := Q.norm (Q.mul (Q.sub (Q.mul q2 v_bot) q1) A)
  let mean_rhs := Q.norm (Q.add p_lo r_star)
  let s       := Q.norm (Q.add A (Q.div (Q.mul kap c) q3))
  let vA_hi   := Q.norm (Q.add s p_hi)
  let vA_lo   := Q.norm (Q.add s p_lo)
  let vraw_hi := Q.norm (Q.add vA_hi r_star)
  let vraw_lo := Q.norm (Q.add vA_lo r_star)
  let C_eff   := Q.norm (Q.sub C delta)
  let frac_s  := Q.norm (Q.div (Q.sub C_eff s) C)
  let frac_vA := Q.norm (Q.div (Q.sub C_eff vA_hi) C)
  let theta_guard := Q.norm (Q.add (Q.div v_hi (Q.mul q2 kap)) ⟨1, 10000⟩)
  let probe   := Q.norm (Q.mul q28 c)
  let char_ev := Q.norm (Q.add A (Q.mul q2 c))
  let batch_B := Q.norm (Q.add s A)
  let batch_S := Q.norm (Q.add s (Q.div (Q.mul q2 c) q3))
  let la      := if conservativeCopy then Q.norm (Q.mul q3 A) else Q.norm (Q.mul q2 A)
  let copy_lo := if conservativeCopy then Q.norm (Q.add vraw_lo (Q.mul q2 A)) else vraw_lo
  let copy_hi := if conservativeCopy then Q.norm (Q.add vraw_hi (Q.mul q2 A)) else vraw_hi
  let scan_lo := if conservativeCopy then Q.norm (Q.add vraw_lo (Q.div (Q.mul q2 c) q3)) else vraw_lo
  let scan_B  := if conservativeCopy then Q.norm (Q.add vraw_lo A) else vraw_lo
  Q.lt q2 v_hi
  && Q.lt v_hi kap
  && Q.lt v_hi a_hi
  && Q.lt q2 kap
  && Q.lt (Q.mul q4 R1) (Q.div v_hi kap)
  && Q.le ⟨101, 100⟩ s_ex
  && Q.lt r_star (Q.mul q2 (Q.mul s_ex A))
  && Q.lt sep q1
  && Q.lt v_bot a_lo
  && Q.lt eta_m h_star
  && Q.lt h_star lo_lhs
  && Q.lt mean_rhs mean_lhs
  && Q.lt delta C
  && Q.lt s C_eff
  && Q.lt vA_hi C_eff
  && Q.lt vA_lo C_eff
  && Q.lt ⟨1, 2⟩ (Q.pow3 frac_s)
  && Q.lt theta_guard (Q.pow3 frac_vA)
  && Q.lt probe C_eff
  && Q.lt char_ev C_eff
  && Q.lt batch_B C_eff
  && Q.lt batch_S C_eff
  && Q.lt la C_eff
  && Q.lt copy_hi C_eff
  && Q.lt copy_lo C_eff
  && Q.lt scan_lo C_eff
  && Q.lt scan_B C_eff

/-- Schedule A (`C = 29 / 4 = 7.25`, `-48.6%` vs. `14.1`) with strict deterministic height
    upper constant `h_* = 222` (`eta_m < 222 < lo_lhs`) and exact certified true additive
    rate slack `delta = 1 / 100` across ALL recursive and direct costs (including multitape
    Bernstein batch smoothness `s + A` and deterministic streamed stack/Hensel lifting). -/
theorem headline_uniform_725_verified :
    checkPureUniformSchedule
      ⟨29, 4⟩ ⟨1, 100⟩ ⟨121, 100⟩ ⟨129, 500⟩ ⟨16, 5⟩
      ⟨401, 200⟩ ⟨7, 1⟩ ⟨101, 2⟩ ⟨222, 1⟩ ⟨101, 100⟩
      false = true := by
  decide

/-- Schedule B (`C = 87 / 10 = 8.70`, `-38.3%` vs. `14.1`) with strict deterministic height
    upper constant `h_* = 121` (`eta_m < 121 < lo_lhs`) and exact certified true additive
    rate slack `delta = 1 / 50` across ALL recursive and Brox § 6 non-streamed direct costs
    (`3*A`, `v_raw + 2*A`, `v_raw + A`, `v_raw + 2*c/3`, `28*c`, `A + 2*c`; zero `OneNorm` imports). -/
theorem conservative_uniform_870_verified :
    checkPureUniformSchedule
      ⟨87, 10⟩ ⟨1, 50⟩ ⟨127, 100⟩ ⟨77, 250⟩ ⟨49, 10⟩
      ⟨401, 200⟩ ⟨36, 5⟩ ⟨65, 2⟩ ⟨121, 1⟩ ⟨101, 100⟩
      true = true := by
  decide

/-- Tighter certified true additive rate slacks (`delta = 26 / 2500 = 0.0104` for `7.25` and
    `delta = 217 / 10000 = 0.0217` for `8.70`) matching the exact recursive & direct maxima. -/
theorem headline_725_true_slack_gt_00104 :
    checkPureUniformSchedule
      ⟨29, 4⟩ ⟨13, 1250⟩ ⟨121, 100⟩ ⟨129, 500⟩ ⟨16, 5⟩
      ⟨401, 200⟩ ⟨7, 1⟩ ⟨101, 2⟩ ⟨222, 1⟩ ⟨101, 100⟩
      false = true := by
  decide

theorem conservative_870_true_slack_gt_00217 :
    checkPureUniformSchedule
      ⟨87, 10⟩ ⟨217, 10000⟩ ⟨127, 100⟩ ⟨77, 250⟩ ⟨49, 10⟩
      ⟨401, 200⟩ ⟨36, 5⟩ ⟨65, 2⟩ ⟨121, 1⟩ ⟨101, 100⟩
      true = true := by
  decide

/-- Both pure unconditional uniform-box schedules cut Brox's `141 / 10 = 14.1` by `48.6%` and `38.3%`. -/
theorem both_schedules_cut_brox_141_sharply :
    29 * 10 < 141 * 4
    ∧ 87 * 10 < 141 * 10 := by
  decide

end UnconditionalSchedule
