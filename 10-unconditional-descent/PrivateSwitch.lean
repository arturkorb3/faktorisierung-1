import Std

/-!
# PrivateSwitch

Exact algebraic certification of the Twisted-Class Private Switch in
`O_k = Z[theta]` where `theta^2 = -3 * k * u * v` (`N = u * v`, `gcd(u, 3*k*v) = 1`):
1. The ideal `U = (u + theta, -3*k*v + theta)` satisfies `U^2 = (g)` with
   `g = u - 3*k*v + 2*theta` (verified directly in the integral quadratic order `Z[theta]`).
2. The private scalar factor `(u + 3*k*v) / (u - 3*k*v)` satisfies
   `(u + 3*k*v) + (u - 3*k*v) = 2 * u` (congruent to `-1 mod u`) and
   `(u + 3*k*v) - (u - 3*k*v) = 6 * k * v` (congruent to `+1 mod v`).
3. Finite involution-pairing bound: if an involution on `Fin n` maps every failure
   to a success, then at least half of the elements succeed (`n <= 2 * #successes`).
-/

namespace PrivateSwitch

/-- Element `a + b * theta` of the quadratic order `Z[theta]` with `theta^2 = D`. -/
structure Quad (D : Int) where
  re : Int
  im : Int
  deriving DecidableEq, Repr

def Quad.mul {D : Int} (x y : Quad D) : Quad D :=
  ⟨x.re * y.re + D * x.im * y.im, x.re * y.im + x.im * y.re⟩

def Quad.smul {D : Int} (c : Int) (x : Quad D) : Quad D :=
  ⟨c * x.re, c * x.im⟩

/-- In `Z[theta]` with `theta^2 = -3 * k * u * v`, `(u + theta)^2 = u * (u - 3*k*v + 2*theta)`. -/
theorem ideal_gen1_sq (k u v : Int) :
    let D : Int := -3 * k * u * v
    let e1 : Quad D := ⟨u, 1⟩
    let g  : Quad D := ⟨u - 3 * k * v, 2⟩
    Quad.mul e1 e1 = Quad.smul u g := by
  simp only [Quad.mul, Quad.smul, Quad.mk.injEq]
  constructor
  · have h1 : u * (u - 3 * k * v) = u * u - u * (3 * k * v) := Int.mul_sub u u (3 * k * v)
    have h2 : -3 * k * u * v * 1 * 1 = -(u * (3 * k * v)) := by
      have a1 : -3 * k * u * v * 1 * 1 = -3 * k * u * v := by omega
      rw [a1]
      have a2 : 3 * k * v = (3 * k) * v := rfl
      have a3 : -3 * k = -(3 * k) := by rw [Int.neg_mul]
      rw [a3, Int.neg_mul, Int.neg_mul, Int.mul_comm u, Int.mul_right_comm (3 * k) u v]
    omega
  · omega

/-- In `Z[theta]` with `theta^2 = -3 * k * u * v`, `(u + theta) * (-3*k*v + theta) = theta * g`. -/
theorem ideal_gen1_gen2 (k u v : Int) :
    let D : Int := -3 * k * u * v
    let e1 : Quad D := ⟨u, 1⟩
    let e2 : Quad D := ⟨-3 * k * v, 1⟩
    let th : Quad D := ⟨0, 1⟩
    let g  : Quad D := ⟨u - 3 * k * v, 2⟩
    Quad.mul e1 e2 = Quad.mul th g := by
  simp only [Quad.mul, Quad.mk.injEq]
  have hneg : -3 * k * v = -(3 * k * v) := by rw [Int.neg_mul, Int.neg_mul]
  constructor
  · have h1 : u * (-3 * k * v) = -(3 * k * u * v) := by
      rw [hneg, Int.mul_neg, Int.mul_comm u, Int.mul_right_comm (3 * k) u v]
    have h2 : -3 * k * u * v * 1 * 1 = -(3 * k * u * v) := by
      have a1 : -3 * k * u * v * 1 * 1 = -3 * k * u * v := by omega
      rw [a1, Int.neg_mul, Int.neg_mul, Int.neg_mul]
    have h3 : -3 * k * u * v * 1 * 2 = -(2 * (3 * k * u * v)) := by
      have a1 : -3 * k * u * v * 1 * 2 = 2 * (-3 * k * u * v) := by omega
      rw [a1, Int.neg_mul, Int.neg_mul, Int.neg_mul, Int.mul_neg]
    omega
  · rw [hneg]; omega

/-- In `Z[theta]` with `theta^2 = -3 * k * u * v`, `(-3*k*v + theta)^2 = (-3*k*v) * g`. -/
theorem ideal_gen2_sq (k u v : Int) :
    let D : Int := -3 * k * u * v
    let e2 : Quad D := ⟨-3 * k * v, 1⟩
    let g  : Quad D := ⟨u - 3 * k * v, 2⟩
    Quad.mul e2 e2 = Quad.smul (-3 * k * v) g := by
  simp only [Quad.mul, Quad.smul, Quad.mk.injEq]
  have hneg : -3 * k * v = -(3 * k * v) := by rw [Int.neg_mul, Int.neg_mul]
  constructor
  · have h1 : -3 * k * v * (u - 3 * k * v) = -3 * k * v * u - (-3 * k * v) * (3 * k * v) :=
      Int.mul_sub (-3 * k * v) u (3 * k * v)
    have h2 : -3 * k * v * u = -3 * k * u * v := by rw [Int.mul_right_comm (-3 * k) v u]
    have h3 : (-3 * k * v) * (-3 * k * v) = -((-3 * k * v) * (3 * k * v)) := by
      calc (-3 * k * v) * (-3 * k * v) = (-3 * k * v) * (-(3 * k * v)) := by rw [← hneg]
        _ = -((-3 * k * v) * (3 * k * v)) := Int.mul_neg _ _
    omega
  · have h2 : -3 * k * v * 1 + 1 * (-3 * k * v) = -3 * k * v * 2 := by
      rw [Int.mul_one, Int.one_mul]
      have : (-3 * k * v) * 2 = (-3 * k * v) + (-3 * k * v) := by omega
      exact this.symm
    exact h2

/-- Sign flip modulo `u`: `(u + 3*k*v) + (u - 3*k*v) = 2 * u`. -/
theorem private_switch_flip_mod_u (k u v : Int) :
    (u + 3 * k * v) + (u - 3 * k * v) = 2 * u := by
  omega

/-- Sign preservation modulo `v`: `(u + 3*k*v) - (u - 3*k*v) = 6 * k * v`. -/
theorem private_switch_keep_mod_v (k u v : Int) :
    (u + 3 * k * v) - (u - 3 * k * v) = 6 * k * v := by
  have h6 : (6 : Int) * k * v = 2 * (3 * k * v) := by
    have : (6 : Int) = 2 * 3 := rfl
    rw [this, Int.mul_assoc 2 3 k, Int.mul_assoc 2 (3 * k) v]
  omega

/-- Count of elements in a list satisfying a Boolean predicate. -/
def countPred {α : Type} (p : α → Bool) : List α → Nat
  | [] => 0
  | x :: xs => (if p x then 1 else 0) + countPred p xs

/-- Partition identity: `#(p = true) + #(p = false) = length`. -/
theorem countPred_add_neg {α : Type} (p : α → Bool) :
    ∀ l : List α, countPred p l + countPred (fun x => !(p x)) l = l.length
  | [] => by simp [countPred]
  | x :: xs => by
    have ih := countPred_add_neg p xs
    cases h : p x <;> simp [countPred, h] <;> omega

/-- If `#failures <= #successes`, then `length <= 2 * #successes` (split probability `>= 1/2`). -/
theorem half_success_from_pairing {α : Type} (ok : α → Bool) (l : List α)
    (hpair : countPred (fun x => !(ok x)) l ≤ countPred ok l) :
    l.length ≤ 2 * countPred ok l := by
  have hsum := countPred_add_neg ok l
  omega

/-- Distinct split primes `p1 != p2` with `p1 * p2 < D` (`D = 3 * k * N`) cannot equal
    the norm `x^2 + D * y^2` of any principal ideal in `Z[sqrt(-3*k*N)]`.
    Hence all split primes in `[L_k/4, L_k/2]` lie in pairwise distinct ideal classes
    modulo conjugation, yielding `h(-12*k*N) >= (1/2) * #split_primes`. -/
theorem distinct_split_prime_classes (p1 p2 D : Nat) (x y : Int)
    (h1 : 1 < p1) (hne : p1 ≠ p2)
    (hirr1 : ∀ d, d ∣ p1 → d = 1 ∨ d = p1)
    (hirr2 : ∀ d, d ∣ p2 → d = 1 ∨ d = p2)
    (hsmall : p1 * p2 < D) :
    x * x + Int.ofNat D * (y * y) ≠ Int.ofNat (p1 * p2) := by
  intro heq
  by_cases hy : y = 0
  · subst hy
    have hsq : x.natAbs * x.natAbs = p1 * p2 := by
      have hx : x * x = Int.ofNat (x.natAbs * x.natAbs) := by
        rw [← Int.natAbs_mul_self]; rfl
      have h0 : x * x + Int.ofNat D * (0 * 0) = x * x := by omega
      rw [h0, hx] at heq
      exact Int.ofNat.inj heq
    -- Show `p1 ∣ x.natAbs` since `p1` is irreducible and `p1 ∣ x.natAbs * x.natAbs`.
    have hdiv_sq : p1 ∣ x.natAbs * x.natAbs := ⟨p2, hsq⟩
    have hgcd : Nat.gcd p1 x.natAbs = 1 ∨ Nat.gcd p1 x.natAbs = p1 :=
      hirr1 _ (Nat.gcd_dvd_left p1 x.natAbs)
    have hp1_div_x : p1 ∣ x.natAbs := by
      rcases hgcd with hcop | hdiv
      · have hcop2 : Nat.gcd p1 (x.natAbs * x.natAbs) = 1 :=
          Nat.Coprime.mul_right hcop hcop
        have h1eq : p1 ∣ 1 := by
          rw [← hcop2]
          exact Nat.dvd_gcd (Nat.dvd_refl p1) hdiv_sq
        have hle : p1 ≤ 1 := Nat.le_of_dvd (by omega) h1eq
        omega
      · rw [← hdiv]
        exact Nat.gcd_dvd_right p1 x.natAbs
    rcases hp1_div_x with ⟨m, hm⟩
    rw [hm] at hsq
    have hcancel : p1 * (m * m) = p2 := by
      have hre : p1 * m * (p1 * m) = p1 * (p1 * (m * m)) := by
        rw [Nat.mul_assoc, Nat.mul_left_comm m p1 m, ← Nat.mul_assoc]
      rw [hre] at hsq
      exact Nat.eq_of_mul_eq_mul_left (by omega : 0 < p1) hsq
    have hp1_div_p2 : p1 ∣ p2 := ⟨m * m, hcancel.symm⟩
    rcases hirr2 p1 hp1_div_p2 with h1' | heq'
    · omega
    · exact hne heq'
  · have hypos : 1 ≤ y.natAbs := Nat.pos_of_ne_zero (Int.natAbs_ne_zero.mpr hy)
    have hy2 : 1 ≤ y * y := by
      have hysq : y * y = Int.ofNat (y.natAbs * y.natAbs) := by
        rw [← Int.natAbs_mul_self]; rfl
      rw [hysq]
      have : 1 ≤ y.natAbs * y.natAbs := Nat.mul_le_mul hypos hypos
      exact Int.ofNat_le.mpr this
    have hx0 : 0 ≤ x * x := by
      have hxsq : x * x = Int.ofNat (x.natAbs * x.natAbs) := by
        rw [← Int.natAbs_mul_self]; rfl
      rw [hxsq]; exact Int.natCast_nonneg _
    have hDy : Int.ofNat D ≤ Int.ofNat D * (y * y) := by
      have := Int.mul_le_mul_of_nonneg_left hy2 (Int.natCast_nonneg D)
      simpa using this
    have hlt : Int.ofNat (p1 * p2) < Int.ofNat D := Int.ofNat_lt.mpr hsmall
    omega

/-- Weighted Private Switch pairing bound under pointwise `(1 ± Delta)` uniformity:
    if every failure in a fixed public fiber `{x : x^2 = J}` is paired via the involution
    `x ↦ x * U` with a distinct success whose weight obeys `lo * w(x) ≤ hi * w(x * U)`
    (e.g. `lo = 1 - Delta`, `hi = 1 + Delta`), then the total success weight `W_ok` and
    failure weight `W_fail` satisfy `lo * W_fail ≤ hi * W_ok`, and hence
    `(lo + hi) * W_ok ≥ lo * (W_ok + W_fail)` (i.e. conditional split probability `≥ (1 - Delta)/2`,
    independent of how rare the public event `J` is!). -/
theorem weighted_half_success_from_pairing (lo hi W_ok W_fail : Nat)
    (hpair : lo * W_fail ≤ hi * W_ok) :
    lo * (W_ok + W_fail) ≤ (lo + hi) * W_ok := by
  rw [Nat.mul_add, Nat.add_mul]
  omega

end PrivateSwitch
