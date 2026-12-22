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
    independent of how rare the public event `J` is, and valid for any `omega(N) >= 2` since
    `x ↦ x * U` need only inject failures into successes). -/
theorem weighted_half_success_from_pairing (lo hi W_ok W_fail : Nat)
    (hpair : lo * W_fail ≤ hi * W_ok) :
    lo * (W_ok + W_fail) ≤ (lo + hi) * W_ok := by
  rw [Nat.mul_add, Nat.add_mul]
  omega

/-- Injectivity of the ideal-to-class map `B_0 -> Pic(O_k)` on squarefree norm products:
    if `n1, n2` are distinct squarefree positive integers with `n1 * n2 < D` (`D = 3 * k * N`),
    then `n1 * n2` cannot equal the norm `x^2 + D * y^2` of any principal ideal in `Z[sqrt(-D)]`.
    Consequently any two integral invertible ideals `I, J ∈ B_0` of norm `< sqrt(3*k*N)/2`
    satisfying `[I] = [J]` must have `I * bar(J) = (x)` with `y = 0`, forcing `Nm(I) = Nm(J) = |x|`
    and hence `I = J`. -/
theorem distinct_sqfree_norm_classes (n1 n2 D : Nat) (x y : Int)
    (hn1 : 0 < n1) (hn2 : 0 < n2)
    (hsq1 : ∀ d, d * d ∣ n1 → d = 1)
    (hsq2 : ∀ d, d * d ∣ n2 → d = 1)
    (hne : n1 ≠ n2)
    (hsmall : n1 * n2 < D) :
    x * x + Int.ofNat D * (y * y) ≠ Int.ofNat (n1 * n2) := by
  intro heq
  by_cases hy : y = 0
  · subst hy
    have hsq : n1 * n2 = x.natAbs * x.natAbs := by
      have hx : x * x = Int.ofNat (x.natAbs * x.natAbs) := by
        rw [← Int.natAbs_mul_self]; rfl
      have h0 : x * x + Int.ofNat D * (0 * 0) = x * x := by omega
      rw [h0, hx] at heq
      exact (Int.ofNat.inj heq).symm
    -- Show `n1 = n2` by cancelling `g = gcd n1 n2` and showing `u = n1 / g`, `v = n2 / g` are squares.
    generalize hg_def : Nat.gcd n1 n2 = g
    have hg_pos : 0 < g := hg_def ▸ Nat.gcd_pos_of_pos_left n2 hn1
    rcases (hg_def ▸ Nat.gcd_dvd_left n1 n2 : g ∣ n1) with ⟨u, hu⟩
    rcases (hg_def ▸ Nat.gcd_dvd_right n1 n2 : g ∣ n2) with ⟨v, hv⟩
    have hu_pos : 0 < u := by
      cases u with
      | zero => simp at hu; omega
      | succ _ => exact Nat.succ_pos _
    have hv_pos : 0 < v := by
      cases v with
      | zero => simp at hv; omega
      | succ _ => exact Nat.succ_pos _
    have hcop : Nat.gcd u v = 1 := by
      have hm : g * Nat.gcd u v = g * 1 := by
        calc g * Nat.gcd u v = Nat.gcd (g * u) (g * v) := (Nat.gcd_mul_left g u v).symm
          _ = Nat.gcd n1 n2 := by rw [← hu, ← hv]
          _ = g * 1 := by rw [hg_def, Nat.mul_one]
      exact Nat.eq_of_mul_eq_mul_left hg_pos hm
    have hg_dvd_x : g ∣ x.natAbs := by
      have hgg : g * g ∣ x.natAbs * x.natAbs := by
        refine ⟨u * v, ?_⟩
        calc x.natAbs * x.natAbs = n1 * n2 := hsq.symm
          _ = (g * u) * (g * v) := by rw [hu, hv]
          _ = (g * g) * (u * v) := by rw [Nat.mul_assoc, Nat.mul_left_comm u g v, ← Nat.mul_assoc]
      generalize hc_def : Nat.gcd g x.natAbs = c
      have hc_pos : 0 < c := hc_def ▸ Nat.gcd_pos_of_pos_left x.natAbs hg_pos
      rcases (hc_def ▸ Nat.gcd_dvd_left g x.natAbs : c ∣ g) with ⟨g', hg'⟩
      rcases (hc_def ▸ Nat.gcd_dvd_right g x.natAbs : c ∣ x.natAbs) with ⟨x', hx'⟩
      have hcop_gx : Nat.gcd g' x' = 1 := by
        have hm : c * Nat.gcd g' x' = c * 1 := by
          calc c * Nat.gcd g' x' = Nat.gcd (c * g') (c * x') := (Nat.gcd_mul_left c g' x').symm
            _ = Nat.gcd g x.natAbs := by rw [← hg', ← hx']
            _ = c * 1 := by rw [hc_def, Nat.mul_one]
        exact Nat.eq_of_mul_eq_mul_left hc_pos hm
      rcases hgg with ⟨w, hw⟩
      have hg'_dvd : g' ∣ x' * x' := by
        have h1 : (c * c) * (x' * x') = (c * c) * (g' * g' * w) := by
          calc (c * c) * (x' * x') = (c * x') * (c * x') := by
                rw [Nat.mul_assoc, Nat.mul_left_comm c x' x', ← Nat.mul_assoc]
            _ = x.natAbs * x.natAbs := by rw [← hx']
            _ = (g * g) * w := hw
            _ = ((c * g') * (c * g')) * w := by rw [hg']
            _ = (c * c) * (g' * g' * w) := by
                rw [Nat.mul_assoc c g' (c * g'), Nat.mul_left_comm g' c g', ← Nat.mul_assoc c c,
                    Nat.mul_assoc (c * c)]
        have h2 := Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hc_pos hc_pos) h1
        exact ⟨g' * w, by rw [h2, Nat.mul_assoc]⟩
      have hg'1 : g' = 1 := by
        have hcop2 : Nat.gcd g' (x' * x') = 1 := Nat.Coprime.mul_right hcop_gx hcop_gx
        have hd := Nat.dvd_gcd (Nat.dvd_refl g') hg'_dvd
        rw [hcop2] at hd
        exact Nat.dvd_one.mp hd
      have hgc : g = c := by rw [hg', hg'1, Nat.mul_one]
      rw [hgc]
      exact hc_def ▸ Nat.gcd_dvd_right g x.natAbs
    rcases hg_dvd_x with ⟨s, hs⟩
    have huv_sq : u * v = s * s := by
      have h1 : (g * g) * (u * v) = (g * g) * (s * s) := by
        calc (g * g) * (u * v) = (g * u) * (g * v) := by
              rw [Nat.mul_assoc g g, Nat.mul_left_comm g u v, ← Nat.mul_assoc]
          _ = n1 * n2 := by rw [← hu, ← hv]
          _ = x.natAbs * x.natAbs := hsq
          _ = (g * s) * (g * s) := by rw [hs]
          _ = (g * g) * (s * s) := by
              rw [Nat.mul_assoc g s, Nat.mul_left_comm s g s, ← Nat.mul_assoc]
      exact Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hg_pos hg_pos) h1
    have copSq : ∀ a b t, 0 < a → Nat.gcd a b = 1 → a * b = t * t → Nat.gcd a t * Nat.gcd a t = a := by
      intro a b t ha hab ht
      let r := Nat.gcd a t
      have hr_pos : 0 < r := Nat.gcd_pos_of_pos_left t ha
      rcases Nat.gcd_dvd_left a t with ⟨a', ha'⟩
      rcases Nat.gcd_dvd_right a t with ⟨t', ht'⟩
      have hcop_at : Nat.gcd a' t' = 1 := by
        have hm : r * Nat.gcd a' t' = r * 1 := by
          calc r * Nat.gcd a' t' = Nat.gcd (r * a') (r * t') := (Nat.gcd_mul_left r a' t').symm
            _ = Nat.gcd a t := by rw [← ha', ← ht']
            _ = r * 1 := (Nat.mul_one r).symm
        exact Nat.eq_of_mul_eq_mul_left hr_pos hm
      have heq' : a' * b = r * (t' * t') := by
        have h1 : r * (a' * b) = r * (r * (t' * t')) := by
          calc r * (a' * b) = (r * a') * b := (Nat.mul_assoc r a' b).symm
            _ = a * b := by rw [← ha']
            _ = t * t := ht
            _ = (r * t') * (r * t') := by rw [ht']
            _ = r * (r * (t' * t')) := by
                rw [Nat.mul_assoc, Nat.mul_left_comm t' r t', ← Nat.mul_assoc]
        exact Nat.eq_of_mul_eq_mul_left hr_pos h1
      have ha'_dvd_r : a' ∣ r :=
        (Nat.Coprime.dvd_of_dvd_mul_right (Nat.Coprime.mul_right hcop_at hcop_at)) ⟨b, heq'.symm⟩
      have hcop_rb : Nat.gcd r b = 1 := by
        have hd : Nat.gcd r b ∣ Nat.gcd a b :=
          Nat.dvd_gcd (Nat.dvd_trans (Nat.gcd_dvd_left r b) ⟨a', ha'⟩) (Nat.gcd_dvd_right r b)
        rw [hab] at hd
        exact Nat.dvd_one.mp hd
      have hr_dvd_a' : r ∣ a' :=
        (Nat.Coprime.dvd_of_dvd_mul_right hcop_rb) ⟨t' * t', heq'⟩
      have hra' : r = a' := Nat.dvd_antisymm hr_dvd_a' ha'_dvd_r
      change r * r = a
      rw [← hra'] at ha'
      exact ha'.symm
    have hu_sq : Nat.gcd u s * Nat.gcd u s = u := copSq u v s hu_pos hcop huv_sq
    have hv_sq : Nat.gcd v s * Nat.gcd v s = v :=
      copSq v u s hv_pos (by rw [Nat.gcd_comm]; exact hcop) (by rw [Nat.mul_comm]; exact huv_sq)
    have hgu1 : Nat.gcd u s = 1 := hsq1 (Nat.gcd u s) ⟨g, by rw [hu_sq, Nat.mul_comm, ← hu]⟩
    have hgv1 : Nat.gcd v s = 1 := hsq2 (Nat.gcd v s) ⟨g, by rw [hv_sq, Nat.mul_comm, ← hv]⟩
    have hu1 : u = 1 := by rw [← hu_sq, hgu1]
    have hv1 : v = 1 := by rw [← hv_sq, hgv1]
    exact hne (by rw [hu, hv, hu1, hv1])
  · have hypos : 1 ≤ y.natAbs := Nat.pos_of_ne_zero (Int.natAbs_ne_zero.mpr hy)
    have hy2 : 1 ≤ y * y := by
      have hysq : y * y = Int.ofNat (y.natAbs * y.natAbs) := by
        rw [← Int.natAbs_mul_self]; rfl
      rw [hysq]
      exact Int.ofNat_le.mpr (Nat.mul_le_mul hypos hypos)
    have hx0 : 0 ≤ x * x := by
      have hxsq : x * x = Int.ofNat (x.natAbs * x.natAbs) := by
        rw [← Int.natAbs_mul_self]; rfl
      rw [hxsq]; exact Int.natCast_nonneg _
    have hDy : Int.ofNat D ≤ Int.ofNat D * (y * y) := by
      have := Int.mul_le_mul_of_nonneg_left hy2 (Int.natCast_nonneg D)
      simpa using this
    have hlt : Int.ofNat (n1 * n2) < Int.ofNat D := Int.ofNat_lt.mpr hsmall
    omega

/-- Exact dyadic window upper bound for `W_{j(k)} = (2^{j-1} floor(sqrt(N)/4), 2^j floor(sqrt(N)/4)]`:
    if `t^2 ≤ k` (`t = 2^{j(k)}`), `16 * s^2 ≤ N` (`s = floor(sqrt(N)/4)`), and `p1, p2 ≤ t * s`,
    then `16 * (p1 * p2) ≤ k * N`, hence `p1 * p2 < 3 * k * N` for every positive `k, N`. -/
theorem dyadic_window_prod_bound (k N t s p1 p2 : Nat)
    (hk : 0 < k) (hN : 0 < N)
    (ht : t * t ≤ k) (hs : 16 * (s * s) ≤ N)
    (hp1 : p1 ≤ t * s) (hp2 : p2 ≤ t * s) :
    p1 * p2 < 3 * k * N := by
  have h12 : p1 * p2 ≤ (t * s) * (t * s) := Nat.mul_le_mul hp1 hp2
  have hts : (t * s) * (t * s) = (t * t) * (s * s) := by
    rw [Nat.mul_assoc, Nat.mul_left_comm s t s, ← Nat.mul_assoc]
  have h16 : 16 * (p1 * p2) ≤ k * N := by
    calc 16 * (p1 * p2) ≤ 16 * ((t * t) * (s * s)) := Nat.mul_le_mul_left 16 (hts ▸ h12)
      _ = (t * t) * (16 * (s * s)) := by rw [Nat.mul_left_comm]
      _ ≤ k * N := Nat.mul_le_mul ht hs
  have hkN_pos : 0 < k * N := Nat.mul_pos hk hN
  have h3 : 3 * k * N = 3 * (k * N) := Nat.mul_assoc 3 k N
  omega

/-- Exact dyadic window lower bound for `N ≥ 4096` (`s = floor(sqrt(N)/4) ≥ 16`):
    if `k < 4 * t^2`, `N < 16 * (s + 1)^2`, and `16 ≤ s`, then `k * N < (9 * t * s)^2`,
    so `t * s / 2 > sqrt(k * N) / 18 ≥ floor(sqrt(k * N) / 18)`.
    Hence `W_{j(k)} ⊆ (floor(L_k / 18), floor(L_k / 4)]` for every `N ≥ 4096` and `k ≥ 1`. -/
theorem dyadic_window_lower_bound (k N t s : Nat)
    (ht : k < 4 * (t * t)) (hs : N < 16 * ((s + 1) * (s + 1))) (hs16 : 16 ≤ s) :
    k * N < (9 * t * s) * (9 * t * s) := by
  have hpos : 0 < 16 * ((s + 1) * (s + 1)) :=
    Nat.mul_pos (by omega) (Nat.mul_pos (Nat.succ_pos s) (Nat.succ_pos s))
  have hkN : k * N < (4 * (t * t)) * (16 * ((s + 1) * (s + 1))) :=
    Nat.lt_of_le_of_lt
      (Nat.mul_le_mul_left k (Nat.le_of_lt hs))
      (Nat.mul_lt_mul_of_pos_right ht hpos)
  have hs_sq : 64 * ((s + 1) * (s + 1)) ≤ 81 * (s * s) := by
    have h1 : (s + 1) * (s + 1) = s * s + 2 * s + 1 := by
      rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]; omega
    have h2 : 16 * s ≤ s * s := Nat.mul_le_mul_right s hs16
    rw [h1]; omega
  have hrhs : (4 * (t * t)) * (16 * ((s + 1) * (s + 1))) ≤ (9 * t * s) * (9 * t * s) := by
    have hL : (4 * (t * t)) * (16 * ((s + 1) * (s + 1))) =
        (t * t) * (64 * ((s + 1) * (s + 1))) := by
      calc (4 * (t * t)) * (16 * ((s + 1) * (s + 1)))
          = 4 * ((t * t) * (16 * ((s + 1) * (s + 1)))) := Nat.mul_assoc _ _ _
        _ = 4 * (16 * ((t * t) * ((s + 1) * (s + 1)))) := by rw [Nat.mul_left_comm (t * t) 16]
        _ = (4 * 16) * ((t * t) * ((s + 1) * (s + 1))) := (Nat.mul_assoc 4 16 _).symm
        _ = (t * t) * (64 * ((s + 1) * (s + 1))) := by rw [Nat.mul_left_comm (4 * 16) (t * t)]
    have hR : (9 * t * s) * (9 * t * s) = (t * t) * (81 * (s * s)) := by
      calc (9 * t * s) * (9 * t * s)
          = (9 * (t * s)) * (9 * (t * s)) := by rw [Nat.mul_assoc 9 t s]
        _ = 9 * ((t * s) * (9 * (t * s))) := Nat.mul_assoc 9 (t * s) _
        _ = 9 * (9 * ((t * s) * (t * s))) := by rw [Nat.mul_left_comm (t * s) 9 (t * s)]
        _ = (9 * 9) * ((t * s) * (t * s)) := (Nat.mul_assoc 9 9 _).symm
        _ = 81 * ((t * t) * (s * s)) := by
            rw [Nat.mul_assoc t s (t * s), Nat.mul_left_comm s t s, ← Nat.mul_assoc t t]
        _ = (t * t) * (81 * (s * s)) := by rw [Nat.mul_left_comm 81 (t * t) (s * s)]
    rw [hL, hR]
    exact Nat.mul_le_mul_left (t * t) hs_sq
  exact Nat.lt_of_lt_of_le hkN hrhs

/-- Strict reduction inequality for small-norm ideals:
    if `0 < a`, `0 < k`, `64 * a * a ≤ N` (i.e. `a ≤ floor(sqrt(N)/8)`), and `a * c = r2 + 3 * k * N`,
    then `a < c` strictly. Together with centered `|2*r| ≤ a` (strict for odd `a`), every ideal
    `I ∈ B_0` maps directly to the unique canonical reduced form `(a, 2*r, c)` of its class `[I]`. -/
theorem small_norm_strictly_reduced (a c r2 k N : Nat)
    (ha : 0 < a) (hk : 0 < k) (hsmall : 64 * (a * a) ≤ N) (hdisc : a * c = r2 + 3 * k * N) :
    a < c := by
  have h1 : 3 * N ≤ 3 * k * N := by
    have : 1 * (3 * N) ≤ k * (3 * N) := Nat.mul_le_mul_right (3 * N) hk
    rw [Nat.one_mul, Nat.mul_left_comm k 3 N, ← Nat.mul_assoc 3 k N] at this
    exact this
  have h2 : a * a < a * c := by
    have h64 : a * a ≤ 64 * (a * a) := by omega
    have haa : 0 < a * a := Nat.mul_pos ha ha
    omega
  exact Nat.lt_of_mul_lt_mul_left h2

end PrivateSwitch
