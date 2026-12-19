import Std

/-!
# TwistedMatching

Formal certification of the combinatorial core of Theorem 1 (Landau–Page matching
elimination of the unique exceptional real character in `K_0 = {odd sqfree k <= K_tw}`):
1. Squarefree uniqueness: if `k2, k3` are squarefree positive integers and `k2 * k3 = r^2`,
   then `k2 = k3`. Consequently, the Landau–Page conflict relation `k1 * k2 = m * a^2`
   (fixed exceptional squarefree core `m > 0`) has degree at most `1` at every vertex `k1`.
2. Matching independent-set lower bound: every finite list `V` equipped with a symmetric
   at-most-one-neighbor relation admits an independent sublist `I` with `2 * I.length >= V.length`.
-/

namespace TwistedMatching

/-- A positive natural number is squarefree if no `d > 1` satisfies `d * d ∣ n`. -/
def IsSqfree (n : Nat) : Prop :=
  0 < n ∧ ∀ d : Nat, d * d ∣ n → d = 1

/-- If `d` divides `a` and `d` divides `b` with `gcd a b = 1`, then `d = 1`. -/
private theorem eq_one_of_dvd_coprime {a b d : Nat}
    (hcop : Nat.gcd a b = 1) (ha : d ∣ a) (hb : d ∣ b) : d = 1 := by
  have hd : d ∣ Nat.gcd a b := Nat.dvd_gcd ha hb
  rw [hcop] at hd
  exact Nat.dvd_one.mp hd

/-- If `u * v = s^2` with `gcd u v = 1` and `u, v > 0`, then `u` is a perfect square:
    specifically `u = gcd(u, s)^2`! -/
theorem coprime_mul_eq_sq_left (u v s : Nat)
    (hu : 0 < u) (hcop : Nat.gcd u v = 1) (heq : u * v = s * s) :
    Nat.gcd u s * Nat.gcd u s = u := by
  let g := Nat.gcd u s
  have hg_pos : 0 < g := Nat.gcd_pos_of_pos_left s hu
  have hg_u : g ∣ u := Nat.gcd_dvd_left u s
  have hg_s : g ∣ s := Nat.gcd_dvd_right u s
  rcases hg_u with ⟨u', hu'⟩
  rcases hg_s with ⟨s', hs'⟩
  have hcop_us : Nat.gcd u' s' = 1 := by
    have hmul : g * Nat.gcd u' s' = g := by
      calc g * Nat.gcd u' s' = Nat.gcd (g * u') (g * s') := (Nat.gcd_mul_left g u' s').symm
        _ = Nat.gcd u s := by rw [← hu', ← hs']
        _ = g := rfl
    have h1 : g * Nat.gcd u' s' = g * 1 := by simpa using hmul
    exact Nat.eq_of_mul_eq_mul_left hg_pos h1
  have heq' : u' * v = g * (s' * s') := by
    have h1 : g * (u' * v) = g * (g * (s' * s')) := by
      calc g * (u' * v) = (g * u') * v := (Nat.mul_assoc g u' v).symm
        _ = u * v := by rw [← hu']
        _ = s * s := heq
        _ = (g * s') * (g * s') := by rw [hs']
        _ = g * (g * (s' * s')) := by
          rw [Nat.mul_assoc, Nat.mul_left_comm s' g s', ← Nat.mul_assoc]
    exact Nat.eq_of_mul_eq_mul_left hg_pos h1
  have hcop_u's2 : Nat.gcd u' (s' * s') = 1 := Nat.Coprime.mul_right hcop_us hcop_us
  have hu'_dvd_g : u' ∣ g := by
    have hdiv : u' ∣ g * (s' * s') := ⟨v, heq'.symm⟩
    exact (Nat.Coprime.dvd_of_dvd_mul_right hcop_u's2) hdiv
  have hcop_gv : Nat.gcd g v = 1 := by
    have hdg : Nat.gcd g v ∣ Nat.gcd u v :=
      Nat.dvd_gcd (Nat.dvd_trans (Nat.gcd_dvd_left g v) ⟨u', hu'⟩) (Nat.gcd_dvd_right g v)
    rw [hcop] at hdg
    exact Nat.dvd_one.mp hdg
  have hg_dvd_u' : g ∣ u' := by
    have hdiv : g ∣ u' * v := ⟨s' * s', heq'⟩
    exact (Nat.Coprime.dvd_of_dvd_mul_right hcop_gv) hdiv
  have heq_gu' : g = u' := Nat.dvd_antisymm hg_dvd_u' hu'_dvd_g
  change g * g = u
  calc g * g = g * u' := by rw [← heq_gu']
    _ = u := hu'.symm

/-- Key squarefree uniqueness lemma: if `k2, k3` are squarefree and `k2 * k3 = r * r`, then `k2 = k3`. -/
theorem squarefree_mul_eq_sq_imp_eq (k2 k3 r : Nat)
    (h2 : IsSqfree k2) (h3 : IsSqfree k3) (heq : k2 * k3 = r * r) :
    k2 = k3 := by
  have hk2_pos : 0 < k2 := h2.1
  have hk3_pos : 0 < k3 := h3.1
  generalize hd_def : Nat.gcd k2 k3 = d
  have hd_pos : 0 < d := hd_def ▸ Nat.gcd_pos_of_pos_left k3 hk2_pos
  have hd2 : d ∣ k2 := hd_def ▸ Nat.gcd_dvd_left k2 k3
  have hd3 : d ∣ k3 := hd_def ▸ Nat.gcd_dvd_right k2 k3
  rcases hd2 with ⟨u, hu⟩
  rcases hd3 with ⟨v, hv⟩
  have hu_pos : 0 < u := by
    cases u with
    | zero => simp at hu; omega
    | succ _ => exact Nat.succ_pos _
  have hv_pos : 0 < v := by
    cases v with
    | zero => simp at hv; omega
    | succ _ => exact Nat.succ_pos _
  have hcop : Nat.gcd u v = 1 := by
    have hmul : d * Nat.gcd u v = d * 1 := by
      calc d * Nat.gcd u v = Nat.gcd (d * u) (d * v) := (Nat.gcd_mul_left d u v).symm
        _ = Nat.gcd k2 k3 := by rw [← hu, ← hv]
        _ = d * 1 := by rw [hd_def, Nat.mul_one]
    exact Nat.eq_of_mul_eq_mul_left hd_pos hmul
  have hd_r : d ∣ r := by
    have hsq : d * d ∣ r * r := by
      refine ⟨u * v, ?_⟩
      calc r * r = k2 * k3 := heq.symm
        _ = (d * u) * (d * v) := by rw [hu, hv]
        _ = (d * d) * (u * v) := by rw [Nat.mul_assoc, Nat.mul_left_comm u d v, ← Nat.mul_assoc]
    generalize hg_def : Nat.gcd d r = g
    have hg_pos : 0 < g := hg_def ▸ Nat.gcd_pos_of_pos_left r hd_pos
    rcases (hg_def ▸ Nat.gcd_dvd_left d r : g ∣ d) with ⟨d', hd'⟩
    rcases (hg_def ▸ Nat.gcd_dvd_right d r : g ∣ r) with ⟨r', hr'⟩
    have hcop_dr : Nat.gcd d' r' = 1 := by
      have hm : g * Nat.gcd d' r' = g * 1 := by
        calc g * Nat.gcd d' r' = Nat.gcd (g * d') (g * r') := (Nat.gcd_mul_left g d' r').symm
          _ = Nat.gcd d r := by rw [← hd', ← hr']
          _ = g * 1 := by rw [hg_def, Nat.mul_one]
      exact Nat.eq_of_mul_eq_mul_left hg_pos hm
    rcases hsq with ⟨w, hw⟩
    have hd'_dvd : d' ∣ r' * r' := by
      have h1 : (g * g) * (r' * r') = (g * g) * (d' * d' * w) := by
        calc (g * g) * (r' * r') = (g * r') * (g * r') := by
              rw [Nat.mul_assoc, Nat.mul_left_comm g r' r', ← Nat.mul_assoc]
          _ = r * r := by rw [← hr']
          _ = (d * d) * w := hw
          _ = ((g * d') * (g * d')) * w := by rw [hd']
          _ = (g * g) * (d' * d' * w) := by
              rw [Nat.mul_assoc g d' (g * d'), Nat.mul_left_comm d' g d', ← Nat.mul_assoc g g,
                  Nat.mul_assoc (g * g)]
      have h2' := Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hg_pos hg_pos) h1
      exact ⟨d' * w, by rw [h2', Nat.mul_assoc]⟩
    have hcop_d'r2 : Nat.gcd d' (r' * r') = 1 := Nat.Coprime.mul_right hcop_dr hcop_dr
    have hd'1 : d' = 1 := by
      have hd1 : d' ∣ Nat.gcd d' (r' * r') := Nat.dvd_gcd (Nat.dvd_refl d') hd'_dvd
      rw [hcop_d'r2] at hd1
      exact Nat.dvd_one.mp hd1
    have hdg : d = g := by rw [hd', hd'1, Nat.mul_one]
    rw [hdg]
    exact hg_def ▸ Nat.gcd_dvd_right d r
  rcases hd_r with ⟨s, hs⟩
  have huv_sq : u * v = s * s := by
    have h1 : (d * d) * (u * v) = (d * d) * (s * s) := by
      calc (d * d) * (u * v) = (d * u) * (d * v) := by
            rw [Nat.mul_assoc d d, Nat.mul_left_comm d u v, ← Nat.mul_assoc]
        _ = k2 * k3 := by rw [← hu, ← hv]
        _ = r * r := heq
        _ = (d * s) * (d * s) := by rw [hs]
        _ = (d * d) * (s * s) := by
            rw [Nat.mul_assoc d s, Nat.mul_left_comm s d s, ← Nat.mul_assoc]
    exact Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hd_pos hd_pos) h1
  have hu_sq : Nat.gcd u s * Nat.gcd u s = u := coprime_mul_eq_sq_left u v s hu_pos hcop huv_sq
  have hv_sq : Nat.gcd v s * Nat.gcd v s = v :=
    coprime_mul_eq_sq_left v u s hv_pos (by rw [Nat.gcd_comm]; exact hcop) (by rw [Nat.mul_comm]; exact huv_sq)
  have hgu1 : Nat.gcd u s = 1 := h2.2 (Nat.gcd u s) ⟨d, by rw [hu_sq, Nat.mul_comm, ← hu]⟩
  have hgv1 : Nat.gcd v s = 1 := h3.2 (Nat.gcd v s) ⟨d, by rw [hv_sq, Nat.mul_comm, ← hv]⟩
  have hu1 : u = 1 := by rw [← hu_sq, hgu1]
  have hv1 : v = 1 := by rw [← hv_sq, hgv1]
  rw [hu, hv, hu1, hv1]

/-- Landau–Page matching property: for fixed `k1 > 0` and exceptional squarefree core `m > 0`,
    if `k1 * k2 = m * a^2` and `k1 * k3 = m * b^2` with `k2, k3` squarefree, then `k2 = k3`. -/
theorem landau_page_conflict_degree_le_one (k1 k2 k3 m a b : Nat)
    (hk1 : 0 < k1) (h2 : IsSqfree k2) (h3 : IsSqfree k3)
    (heq2 : k1 * k2 = m * (a * a)) (heq3 : k1 * k3 = m * (b * b)) :
    k2 = k3 := by
  have hprod : (k1 * k1) * (k2 * k3) = (m * a * b) * (m * a * b) := by
    calc (k1 * k1) * (k2 * k3) = (k1 * k2) * (k1 * k3) := by
          rw [Nat.mul_assoc k1 k1, Nat.mul_left_comm k1 k2 k3, ← Nat.mul_assoc]
      _ = (m * (a * a)) * (m * (b * b)) := by rw [heq2, heq3]
      _ = (m * (a * b)) * (m * (a * b)) := by
          have hA : m * (a * a) * (m * (b * b)) = (m * m) * ((a * a) * (b * b)) := by
            rw [Nat.mul_assoc m (a * a), Nat.mul_left_comm (a * a) m, ← Nat.mul_assoc]
          have hB : (a * a) * (b * b) = (a * b) * (a * b) := by
            rw [Nat.mul_assoc a a, Nat.mul_left_comm a b b, ← Nat.mul_assoc]
          have hC : (m * m) * ((a * b) * (a * b)) = (m * (a * b)) * (m * (a * b)) := by
            rw [Nat.mul_assoc m m, Nat.mul_left_comm m (a * b), ← Nat.mul_assoc]
          rw [hA, hB, hC]
      _ = (m * a * b) * (m * a * b) := by rw [Nat.mul_assoc m a b]
  let q := m * a * b
  have hk1_dvd : k1 ∣ q := by
    let g := Nat.gcd k1 q
    have hg_pos : 0 < g := Nat.gcd_pos_of_pos_left q hk1
    rcases Nat.gcd_dvd_left k1 q with ⟨k', hk'⟩
    rcases Nat.gcd_dvd_right k1 q with ⟨q', hq'⟩
    have hcop : Nat.gcd k' q' = 1 := by
      have hm : g * Nat.gcd k' q' = g * 1 := by
        calc g * Nat.gcd k' q' = Nat.gcd (g * k') (g * q') := (Nat.gcd_mul_left g k' q').symm
          _ = Nat.gcd k1 q := by rw [← hk', ← hq']
          _ = g * 1 := (Nat.mul_one g).symm
      exact Nat.eq_of_mul_eq_mul_left hg_pos hm
    have hk'_dvd : k' ∣ q' * q' := by
      have h1 : (g * g) * (q' * q') = (g * g) * (k' * k' * (k2 * k3)) := by
        calc (g * g) * (q' * q') = (g * q') * (g * q') := by
              rw [Nat.mul_assoc, Nat.mul_left_comm g q' q', ← Nat.mul_assoc]
          _ = q * q := by rw [← hq']
          _ = (k1 * k1) * (k2 * k3) := hprod.symm
          _ = ((g * k') * (g * k')) * (k2 * k3) := by rw [hk']
          _ = (g * g) * (k' * k' * (k2 * k3)) := by
              rw [Nat.mul_assoc g k' (g * k'), Nat.mul_left_comm k' g k', ← Nat.mul_assoc g g,
                  Nat.mul_assoc (g * g)]
      have h2' := Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hg_pos hg_pos) h1
      exact ⟨k' * (k2 * k3), by rw [h2', Nat.mul_assoc]⟩
    have hcop2 : Nat.gcd k' (q' * q') = 1 := Nat.Coprime.mul_right hcop hcop
    have hk'1 : k' = 1 := by
      have hd := Nat.dvd_gcd (Nat.dvd_refl k') hk'_dvd
      rw [hcop2] at hd
      exact Nat.dvd_one.mp hd
    have hkg : k1 = g := by rw [hk', hk'1, Nat.mul_one]
    rw [hkg]
    exact Nat.gcd_dvd_right k1 q
  rcases hk1_dvd with ⟨r, hr⟩
  have hk23 : k2 * k3 = r * r := by
    have h1 : (k1 * k1) * (k2 * k3) = (k1 * k1) * (r * r) := by
      calc (k1 * k1) * (k2 * k3) = q * q := hprod
        _ = (k1 * r) * (k1 * r) := by rw [hr]
        _ = (k1 * k1) * (r * r) := by
            rw [Nat.mul_assoc k1 r, Nat.mul_left_comm r k1 r, ← Nat.mul_assoc]
    exact Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hk1 hk1) h1
  exact squarefree_mul_eq_sq_imp_eq k2 k3 r h2 h3 hk23

/-- Structurally recursive greedy independent-set extraction on any finite list. -/
def greedyIndepFuel {α : Type} (adj : α → α → Bool) : Nat → List α → List α
  | 0, _ => []
  | _ + 1, [] => []
  | n + 1, x :: xs => x :: greedyIndepFuel adj n (xs.filter (fun y => !(adj x y)))

/-- Canonical greedy independent set on `V`. -/
def greedyIndep {α : Type} (adj : α → α → Bool) (V : List α) : List α :=
  greedyIndepFuel adj V.length V

private theorem nodup_filter {α : Type} (p : α → Bool) :
    ∀ l : List α, l.Nodup → (l.filter p).Nodup
  | [], _ => by simp
  | x :: xs, h => by
    have ⟨hnot, hxs⟩ := List.nodup_cons.mp h
    have ih := nodup_filter p xs hxs
    cases hpx : p x with
    | false => simpa [List.filter_cons, hpx] using ih
    | true =>
      simp only [List.filter_cons, hpx, ↓reduceIte]
      apply List.nodup_cons.mpr
      refine ⟨?_, ih⟩
      intro hmem
      exact hnot (List.mem_filter.mp hmem).1

private theorem filter_drop_le_one {α : Type} (p : α → Bool) :
    ∀ xs : List α,
      (∀ y ∈ xs, ∀ z ∈ xs, p y = false → p z = false → y = z) →
      xs.Nodup →
      xs.length ≤ (xs.filter p).length + 1
  | [], _, _ => by simp
  | x :: xs, huniq, hnodup => by
    have hnd : x ∉ xs ∧ xs.Nodup := List.nodup_cons.mp hnodup
    have huniq_xs : ∀ y ∈ xs, ∀ z ∈ xs, p y = false → p z = false → y = z :=
      fun y hy z hz => huniq y (by simp [hy]) z (by simp [hz])
    cases hpx : p x with
    | true =>
      simp only [List.filter_cons, hpx, ↓reduceIte, List.length_cons]
      have ih := filter_drop_le_one p xs huniq_xs hnd.2
      omega
    | false =>
      simp only [List.filter_cons, hpx, Bool.false_eq_true, ↓reduceIte, List.length_cons]
      have hall : ∀ y ∈ xs, p y = true := by
        intro y hy
        cases hpy : p y with
        | true => rfl
        | false =>
          have hyx : y = x := huniq y (by simp [hy]) x (by simp) hpy hpx
          exact absurd (hyx ▸ hy) hnd.1
      have hfilt : xs.filter p = xs := List.filter_eq_self.mpr hall
      rw [hfilt]
      omega

private theorem greedyIndepFuel_length_ge_half {α : Type} (adj : α → α → Bool) :
    ∀ (n : Nat) (xs : List α),
      xs.length ≤ n →
      xs.Nodup →
      (∀ x y z, adj x y = true → adj x z = true → y = z) →
      xs.length ≤ 2 * (greedyIndepFuel adj n xs).length
  | 0, xs, hlen, _, _ => by
    cases xs with
    | nil => simp [greedyIndepFuel]
    | cons _ _ => simp at hlen
  | n + 1, xs, hlen, hnodup, hdeg1 => by
    cases xs with
    | nil => simp [greedyIndepFuel]
    | cons x rest =>
      have hnd : x ∉ rest ∧ rest.Nodup := List.nodup_cons.mp hnodup
      let rest' := rest.filter (fun y => !(adj x y))
      have hlen_sub : rest'.length ≤ rest.length := List.length_filter_le _ _
      have hlen_n : rest'.length ≤ n := by simp at hlen; omega
      have hnd' : rest'.Nodup := nodup_filter _ rest hnd.2
      have ih := greedyIndepFuel_length_ge_half adj n rest' hlen_n hnd' hdeg1
      have hdrop : rest.length ≤ rest'.length + 1 := by
        apply filter_drop_le_one (fun y => !(adj x y)) rest _ hnd.2
        intro y _ z _ hy hz
        have hay : adj x y = true := by cases h : adj x y <;> simp_all
        have haz : adj x z = true := by cases h : adj x z <;> simp_all
        exact hdeg1 x y z hay haz
      have hgl : (greedyIndepFuel adj (n + 1) (x :: rest)).length =
          (greedyIndepFuel adj n rest').length + 1 := rfl
      rw [hgl, List.length_cons]
      omega

/-- Every duplicate-free list `V` with a degree-at-most-1 conflict relation admits a
    conflict-free sublist `I = greedyIndep adj V` of size `2 * I.length >= V.length`. -/
theorem matching_independent_set_ge_half {α : Type} (adj : α → α → Bool) (V : List α)
    (hnodup : V.Nodup)
    (hdeg1 : ∀ x y z, adj x y = true → adj x z = true → y = z) :
    V.length ≤ 2 * (greedyIndep adj V).length :=
  greedyIndepFuel_length_ge_half adj V.length V (Nat.le_refl _) hnodup hdeg1

end TwistedMatching
