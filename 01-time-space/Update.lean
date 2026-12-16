import Index

/-!
  Why the first nonunit gcd splits the modulus (Preprint I, §2).

  The proof works directly with natural numbers and their remainders.
  No squarefreeness, prime-power lifting or order modulo a prime power
  is assumed. The crucial observation is that if the *first* such gcd
  were N, its index would divide every prime predecessor. It would then
  divide N-1, which the initial exponent has already saturated.
-/

namespace OrderUpdate

variable {N a d k B E j n t x p : Nat}

theorem first_nat {P : Nat → Prop} (h : ∃ k, P k) :
    ∃ k, P k ∧ ∀ j, j < k → ¬ P j := by
  obtain ⟨k,hk⟩ := h
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases h : ∃ j, j < k ∧ P j
    · obtain ⟨j,hj,hp⟩ := h
      exact ih j hj hp
    · exact ⟨k,hk,fun j hj hp => h ⟨j,hj,hp⟩⟩

theorem pow_period (hN : 1 < N) (ha : a^d % N = 1) (k : Nat) :
    a^(d*k) % N = 1 := by
  rw [Nat.pow_mul, Nat.pow_mod, ha, Nat.one_pow, Nat.mod_eq_of_lt hN]

theorem period_multiple (hN : 1 < N) (ha : a^d % N = 1) (hk : d ∣ k) :
    a^k % N = 1 := by
  obtain ⟨v,hv⟩ := hk
  rw [hv]
  exact pow_period hN ha v

theorem period_minimal (hN : 1 < N) (hd : 0 < d) (ha : a^d % N = 1)
    (first : ∀ i, 0 < i → i < d → a^i % N ≠ 1)
    (hk : a^k % N = 1) : d ∣ k := by
  have hr : a^(k%d) % N = 1 := by
    calc
      a^(k%d) % N = (a^(k%d) * a^(d*(k/d))) % N := by
        rw [Nat.mul_mod, pow_period hN ha, Nat.mul_one, Nat.mod_mod]
      _ = 1 := by rw [← Nat.pow_add, Nat.mod_add_div, hk]
  apply Nat.dvd_of_mod_eq_zero
  apply Classical.byContradiction
  intro hn
  exact first _ (Nat.pos_of_ne_zero hn) (Nat.mod_lt k hd) hr

theorem period_bound (hN : 1 < N) (ha : a^d % N = 1)
    (first : ∀ i, 0 < i → i < d → a^i % N ≠ 1) : d ≤ N := by
  let f (i : Nat) := a^i % N
  have distinct (i j : Nat) (lt : i < j) (hj : j < d) (he : f i = f j) : False := by
    apply first (j-i) (by omega) (by omega)
    change a^i % N = a^j % N at he
    calc
      a^(j-i) % N = (a^d * a^(j-i)) % N := by
        rw [Nat.mul_mod, ha, Nat.one_mul, Nat.mod_mod]
      _ = (a^(d-i)*a^j) % N := by
        rw [← Nat.pow_add, ← Nat.pow_add, show d + (j-i) = d-i+j by omega]
      _ = (a^(d-i)*a^i) % N := by rw [Nat.mul_mod, ← he, ← Nat.mul_mod]
      _ = 1 := by rw [← Nat.pow_add, Nat.sub_add_cancel (by omega), ha]
  have nd : ((List.range d).map f).Nodup := by
    unfold List.Nodup
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ (List.nodup_range (n:=d))
    intro i j hi hj hne he
    have hi' := List.mem_range.mp hi
    have hj' := List.mem_range.mp hj
    by_cases h : i < j
    · exact distinct i j h hj' he
    · exact distinct j i (by omega) hi' he.symm
  have sub : (List.range d).map f ⊆ List.range N := by
    intro z hz
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp hz
    exact List.mem_range.mpr (Nat.mod_lt _ (by omega))
  simpa using nd.length_le_of_subset sub

/-- A positive period gives a least period no larger than the modulus,
    dividing every exponent with remainder one. -/
theorem small_order (hN : 1 < N) (hk : 0 < k) (ha : a^k % N = 1) :
    ∃ d : Nat, 0 < d ∧ d ≤ N ∧ ∀ j, (a^j % N = 1 ↔ d ∣ j) := by
  obtain ⟨d,⟨hd,h⟩,minimal⟩ :=
    first_nat (P:=fun i => 0 < i ∧ a^i % N = 1) ⟨k,hk,ha⟩
  have hm : ∀ i, 0 < i → i < d → a^i % N ≠ 1 :=
    fun i hi hlt he => minimal i hlt ⟨hi,he⟩
  exact ⟨d,hd,period_bound hN h hm,
    fun _ => ⟨period_minimal hN hd h hm,period_multiple hN h⟩⟩

/-- After n copies of B, another B cannot add a factor of d < 2^n. -/
theorem peel {v : Nat} (hd : 0 < d) (small : d < 2^n)
    (hit : d ∣ B^(n+1)*v) : d ∣ B^n*v := by
  induction n generalizing d with
  | zero => simp at small; omega
  | succ n ih =>
    have step : d ∣ Nat.gcd d B * (B^(n+1)*v) := by
      apply Nat.dvd_gcd_mul_iff_dvd_mul.mpr
      rwa [← Nat.mul_assoc, Nat.mul_comm B, ← Nat.pow_succ]
    have hg := Nat.gcd_pos_of_pos_left B hd
    by_cases one : Nat.gcd d B = 1
    · simpa [one] using step
    · let g := Nat.gcd d B
      let q := d/g
      have eq : g*q = d := Nat.mul_div_cancel' (Nat.gcd_dvd_left d B)
      have hq : 0 < q := by
        by_cases z : q = 0
        · rw [z,Nat.mul_zero] at eq
          omega
        · exact Nat.pos_of_ne_zero z
      have sm : q < 2^n := by
        have hle : 2*q ≤ g*q := Nat.mul_le_mul_right q (by unfold g; omega)
        rw [Nat.pow_succ] at small
        omega
      have dv : g*q ∣ g * (B^(n+1)*v) := eq.symm ▸ step
      have red := ih hq sm (Nat.dvd_of_mul_dvd_mul_left hg dv)
      have prod := Nat.mul_dvd_mul (Nat.gcd_dvd_right d B) red
      rw [← Nat.mul_assoc, Nat.mul_comm B, ← Nat.pow_succ] at prod
      rw [← eq]
      exact prod

theorem saturated (hN : 1 < N) (size : N < 2^n)
    (hB : 0 < B) (hE : 0 < E) (sat : B^n ∣ E)
    (h : (t^E % N)^B % N = 1) : t^E % N = 1 := by
  rw [← Nat.pow_mod, ← Nat.pow_mul] at h
  obtain ⟨d,hd,s,ord⟩ := small_order hN (Nat.mul_pos hE hB) h
  apply (ord E).mpr
  have hit := (ord (E*B)).mp h
  obtain ⟨v,hv⟩ := sat
  rw [hv] at hit ⊢
  apply peel hd (Nat.lt_of_le_of_lt s size)
  rwa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm B v, ← Nat.mul_assoc]

theorem dvd_sub_one_iff (hp : 1 < p) (ha : 0 < a) :
    p ∣ a - 1 ↔ a % p = 1 := by
  constructor
  · intro h
    obtain ⟨k,hk⟩ := h
    rw [show a = 1 + p*k by omega, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hp]
  · intro h
    have e := Nat.mod_add_div a p
    exact ⟨a / p, by omega⟩

theorem product_minus_one (ps : List Nat)
    (h : ∀ p ∈ ps, 0 < p ∧ j ∣ p - 1) :
    0 < ps.prod ∧ j ∣ ps.prod - 1 := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    obtain ⟨hp,dp⟩ := h p List.mem_cons_self
    obtain ⟨hu,du⟩ := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    rw [List.prod_cons]
    refine ⟨Nat.mul_pos hp hu, ?_⟩
    rw [show p*ps.prod-1 = p*(ps.prod-1)+(p-1) by
      rw [Nat.mul_sub, Nat.mul_one]
      have hle : p ≤ p*ps.prod := by
        simpa using Nat.mul_le_mul_left p hu
      omega]
    exact Nat.dvd_add (Nat.dvd_mul_left_of_dvd du _) dp

theorem mem_divides {ps : List Nat} (hp : p ∈ ps) : p ∣ ps.prod := by
  induction ps with
  | nil => simp at hp
  | cons a ps ih =>
    rw [List.prod_cons]
    rcases List.mem_cons.mp hp with he | hm
    · rw [he]; exact Nat.dvd_mul_right _ _
    · exact Nat.dvd_mul_left_of_dvd (ih hm) _

/-- The factor list can repeat entries. Its role is purely mathematical. -/
structure Context (N n t E : Nat) (ps : List Nat) : Prop where
  large : 1 < N
  size : N < 2^n
  prod : ps.prod = N
  positive : 0 < E
  init : (N*(N-1))^n ∣ E
  reduced : t^E % N ≠ 1
  fermat : ∀ p ∈ ps, 1 < p ∧ t^(p-1) % p = 1

variable {ps : List Nat}

theorem Context.pdiv (ctx : Context N n t E ps) (hp : p ∈ ps) : p ∣ N :=
  ctx.prod ▸ mem_divides hp

theorem Context.local_period (ctx : Context N n t E ps) (hp : p ∈ ps) :
    (t^E % N)^(p-1) % p = 1 := by
  obtain ⟨big,fer⟩ := ctx.fermat p hp
  rw [Nat.pow_mod, Nat.mod_mod_of_dvd _ (ctx.pdiv hp), ← Nat.pow_mod,
      ← Nat.pow_mul, Nat.mul_comm]
  exact pow_period big fer E

theorem Context.xpos (ctx : Context N n t E ps) : 0 < t^E % N := by
  have nonempty : ∃ p, p ∈ ps := by
    have hg := ctx.large
    have h := ctx.prod
    cases ps with
    | nil => simp at h; omega
    | cons p ps => exact ⟨p,List.mem_cons_self⟩
  obtain ⟨p,hp⟩ := nonempty
  have hp1 := (ctx.fermat p hp).1
  have he := ctx.local_period hp
  apply Nat.pos_of_ne_zero
  intro h
  rw [h, Nat.zero_pow (by omega), Nat.zero_mod] at he
  omega

/-- The actual test from the paper. -/
def test (N t E j : Nat) : Nat := Nat.gcd ((t^E % N)^j - 1) N

def proper (N v : Nat) : Prop := 1 < v ∧ v < N ∧ v ∣ N

theorem gcd_hit (ctx : Context N n t E ps) (hp : p ∈ ps)
    (hit : (t^E % N)^j % p = 1) : 1 < test N t E j := by
  have hp1 := (ctx.fermat p hp).1
  have div := (dvd_sub_one_iff hp1 (Nat.pow_pos ctx.xpos)).mpr hit
  exact Nat.lt_of_lt_of_le hp1 (Nat.le_of_dvd
    (Nat.gcd_pos_of_pos_right _ (by have := ctx.large; omega))
    (Nat.dvd_gcd div (ctx.pdiv hp)))

/-- The least positive index with gcd > 1 cannot give gcd N:
    that index would divide p-1 for all p and therefore N-1. -/
theorem first_gcd_proper (ctx : Context N n t E ps)
    (pos : 0 < j) (hit : 1 < test N t E j)
    (first : ∀ i, 0 < i → i < j → test N t E i ≤ 1) :
    proper N (test N t E j) := by
  have hg := ctx.large
  have dv : test N t E j ∣ N := Nat.gcd_dvd_right _ _
  refine ⟨hit,Nat.lt_of_le_of_ne (Nat.le_of_dvd (by omega) dv) ?_,dv⟩
  intro hall
  have allmod : (t^E % N)^j % N = 1 := by
    apply (dvd_sub_one_iff hg (Nat.pow_pos ctx.xpos)).mp
    have hleft : test N t E j ∣ (t^E % N)^j - 1 := Nat.gcd_dvd_left _ _
    rwa [hall] at hleft
  have local_dv (p : Nat) (hp : p ∈ ps) : 0 < p ∧ j ∣ p-1 := by
    have hp1 := (ctx.fermat p hp).1
    have per : (t^E % N)^j % p = 1 := by
      rw [← Nat.mod_mod_of_dvd _ (ctx.pdiv hp), allmod, Nat.mod_eq_of_lt hp1]
    exact ⟨by omega, period_minimal hp1 pos per
      (fun i hi lt h => Nat.not_lt_of_ge (first i hi lt) (gcd_hit ctx hp h))
      (ctx.local_period hp)⟩
  have dj := (product_minus_one ps local_dv).2
  rw [ctx.prod] at dj
  have hs : (N-1)^n ∣ E := by
    apply Nat.dvd_trans _ ctx.init
    rw [Nat.mul_pow]
    exact Nat.dvd_mul_left _ _
  exact ctx.reduced (saturated hg ctx.size (by omega) ctx.positive hs
    (period_multiple hg allmod dj))

/-- If the finite scan finds no divisor, none of the local tests can
    succeed. We do not assume that earlier gcds are units. -/
theorem no_local_hit (ctx : Context N n t E ps) {Z : Nat}
    (fail : ∀ i, 0 < i → i ≤ Z → ¬ proper N (test N t E i))
    (hp : p ∈ ps) (pos : 0 < j) (small : j ≤ Z) :
    (t^E % N)^j % p ≠ 1 := by
  intro hit
  obtain ⟨i,⟨hi,hiz,good⟩,minimal⟩ :=
    first_nat (P:=fun i => 0 < i ∧ i ≤ Z ∧ 1 < test N t E i)
      ⟨j,pos,small,gcd_hit ctx hp hit⟩
  apply fail i hi hiz
  exact first_gcd_proper ctx hi good (fun l hl lt =>
    Nat.le_of_not_gt (fun h => minimal l lt ⟨hl,by omega,h⟩))

/-- Each h_p is now known to exceed the scan range. -/
theorem local_order_gt (ctx : Context N n t E ps) {Z : Nat}
    (fail : ∀ i, 0 < i → i ≤ Z → ¬ proper N (test N t E i))
    (hp : p ∈ ps) :
    ∃ h : Nat, Z < h ∧ h ∣ p-1 ∧ ∀ j, ((t^E % N)^j % p = 1 ↔ h ∣ j) := by
  have hp1 := (ctx.fermat p hp).1
  obtain ⟨h,hh,_,ord⟩ := small_order hp1 (by omega) (ctx.local_period hp)
  exact ⟨h,Nat.lt_of_not_ge (fun le =>
    no_local_hit ctx fail hp hh le ((ord h).mpr (Nat.dvd_refl _))),
    (ord _).mp (ctx.local_period hp),ord⟩

/-- This is exactly the single-step premise of ShortIndex.updates,
    including divisibility of a verified certificate by the local order. -/
theorem update_data (ctx : Context N n t E ps) {Z e : Nat}
    (fail : ∀ i, 0 < i → i ≤ Z → ¬ proper N (test N t E i))
    (hp : p ∈ ps) (cert : t^e % N = 1) :
    ∃ d : Nat, 0 < d ∧ d ∣ p-1 ∧ d ∣ e ∧
        (∀ j, 0 < j → j ≤ Z → ¬ d ∣ E*j) ∧ Z < d / Nat.gcd E d := by
  obtain ⟨hp1,fer⟩ := ctx.fermat p hp
  obtain ⟨d,hd,_,ord⟩ := small_order hp1 (by omega) fer
  have test_fail (i : Nat) (hi : 0 < i) (hiz : i ≤ Z) : ¬ d ∣ E*i := by
    intro h
    apply no_local_hit ctx fail hp hi hiz
    rw [Nat.pow_mod, Nat.mod_mod_of_dvd _ (ctx.pdiv hp), ← Nat.pow_mod, ← Nat.pow_mul]
    exact (ord _).mpr h
  have certp : t^e % p = 1 := by
    rw [← Nat.mod_mod_of_dvd _ (ctx.pdiv hp),cert,Nat.mod_eq_of_lt hp1]
  obtain ⟨pos,hit⟩ := ShortIndex.order_test E d hd
  exact ⟨d,hd,(ord _).mp fer,(ord _).mp certp,test_fail,
    Nat.lt_of_not_ge (fun le => test_fail _ pos le hit)⟩

/-- A trace records only calls made after a failed gcd scan. Entries
    are (base, verified exponent). Skipped bases do not affect E. -/
def Trace (N n Z : Nat) (ps : List Nat) (E : Nat) : List (Nat × Nat) → Prop
  | [] => True
  | (t,e) :: xs =>
    Context N n t E ps ∧
    (∀ i, 0 < i → i ≤ Z → ¬ proper N (test N t E i)) ∧
    0 < e ∧ t^e % N = 1 ∧ Trace N n Z ps (E*e) xs

theorem Trace.to_updates {Z : Nat} {xs : List (Nat × Nat)}
    (tr : Trace N n Z ps E xs) (hp : p ∈ ps) :
    ∃ data : List (Nat × Nat), data.length = xs.length ∧
         ShortIndex.updates (p-1) Z E data := by
  induction xs generalizing E with
  | nil => exact ⟨[],rfl,True.intro⟩
  | cons pair xs ih =>
    obtain ⟨t,e⟩ := pair
    obtain ⟨ctx,fail,he,cert,rest⟩ := tr
    obtain ⟨d,hd,hm,hc,hf,_⟩ := update_data ctx fail hp cert
    obtain ⟨data,hlen,ok⟩ := ih rest
    exact ⟨(d,e)::data, by simp [hlen],hd,hm,he,hc,hf,ok⟩

/-- The scan and the kernel growth estimate are now linked: a real
    trace of successful updates satisfies the strict length bound. -/
theorem trace_bound {Z : Nat} {xs : List (Nat × Nat)}
    (tr : Trace N n Z ps E xs) (hp : p ∈ ps)
    (big : 1 < p) (least : p^2 ≤ N) : Z^(2*xs.length) < N := by
  obtain ⟨data,hlen,ok⟩ := tr.to_updates hp
  rw [← hlen]
  exact ShortIndex.update_bound (p-1) Z E N (by omega)
    (by rw [Nat.sub_add_cancel (by omega)]; exact least) data ok

/-! We derive the local Fermat condition from the ordinary definition
    of prime and the single public gcd check, to expose the inputs of
    the scan argument without any hidden group-theoretic hypotheses. -/

def Prime (p : Nat) : Prop := 1 < p ∧ ∀ u, u ∣ p → u = 1 ∨ u = p

theorem cancel_dvd (cop : Nat.gcd p a = 1) (hm : p ∣ a*t) : p ∣ t := by
  have h := Nat.dvd_gcd_mul_iff_dvd_mul.mpr hm
  simpa [cop] using h

theorem cancel_mod (cop : Nat.gcd p a = 1) {u v : Nat}
    (h : a*u % p = a*v % p) : u % p = v % p := by
  have sub (x y : Nat) (he : a*x % p = a*y % p) (le : y ≤ x) :
      x % p = y % p := by
    have div : p ∣ a*(x-y) := by
      rw [Nat.mul_sub]
      have hd : p ∣ a*x - (a*x % p) := by
        exact ⟨a*x/p, by have := Nat.mod_add_div (a*x) p; omega⟩
      have hd' : p ∣ a*y - (a*y % p) :=
        ⟨a*y/p, by have := Nat.mod_add_div (a*y) p; omega⟩
      have eq := Nat.dvd_sub hd hd'
      have lt := Nat.mul_le_mul_left a le
      have hby := Nat.mod_add_div (a*y) p
      rwa [show a*x - a*x%p - (a*y - a*y%p) = a*x - a*y by omega] at eq
    obtain ⟨v,hv⟩ := cancel_dvd cop div
    rw [show x = y+p*v by omega, Nat.add_mul_mod_self_left]
  rcases Nat.le_total u v with le | le
  · exact (sub v u h.symm le).symm
  · exact sub u v h le

theorem prod_perm {l r : List Nat} (h : l.Perm r) : l.prod = r.prod := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp only [List.prod_cons,ih]
  | swap x y l => simp only [List.prod_cons, Nat.mul_left_comm y x]
  | trans _ _ ih ig => exact ih.trans ig

theorem prod_eq {l r : List Nat} (h : l.Nodup) (sub : l ⊆ r)
    (len : l.length = r.length) : l.prod = r.prod := by
  induction l generalizing r with
  | nil =>
    have : r = [] := List.eq_nil_of_length_eq_zero len.symm
    rw [this]
  | cons a l ih =>
    obtain ⟨hn,nd⟩ := List.nodup_cons.mp h
    have mem : a ∈ r := sub List.mem_cons_self
    have ss : l ⊆ r.erase a := by
      intro b hb
      exact (List.mem_erase_of_ne (by intro eq; apply hn; rwa [← eq])).mpr
        (sub (List.mem_cons_of_mem _ hb))
    have step := ih nd ss (by rw [List.length_erase_of_mem mem, ← len]; simp)
    rw [prod_perm (List.perm_cons_erase mem), List.prod_cons, List.prod_cons, step]

theorem prod_mod (l : List Nat) (a p : Nat) :
    (l.map (fun x => a*x % p)).prod % p = (a^l.length * l.prod) % p := by
  induction l with
  | nil => simp
  | cons x l ih =>
    rw [List.map_cons, List.prod_cons, Nat.mul_mod, Nat.mod_mod, ih, ← Nat.mul_mod,
      List.length_cons, List.prod_cons, Nat.pow_succ]
    congr 1
    ac_rfl

theorem prod_unit (l : List Nat) (prime : Prime p)
    (range : ∀ i ∈ l, 0 < i ∧ i < p) : Nat.gcd p l.prod = 1 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨ha,lt⟩ := range a List.mem_cons_self
    have cop : Nat.gcd p a = 1 := by
      rcases prime.2 _ (Nat.gcd_dvd_left p a) with eq | eq
      · exact eq
      · have : p ∣ a := eq ▸ Nat.gcd_dvd_right p a
        exact False.elim (Nat.not_dvd_of_pos_of_lt ha lt this)
    rw [List.prod_cons, Nat.gcd_mul_right_right_of_gcd_eq_one cop]
    exact ih (fun i hi => range i (List.mem_cons_of_mem _ hi))

theorem fermat (prime : Prime p) (cop : Nat.gcd p t = 1) :
    t^(p-1) % p = 1 := by
  have hp := prime.1
  let l := List.range' 1 (p-1)
  have range (x : Nat) : x ∈ l ↔ 0 < x ∧ x < p := by
    simp only [l,List.mem_range',Nat.one_mul]
    constructor
    · rintro ⟨i,hi,e⟩; omega
    · intro h; exact ⟨x-1,by omega,by omega⟩
  let f (x : Nat) := t*x % p
  have sub : l.map f ⊆ l := by
    intro z hz
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz
    obtain ⟨pos,lt⟩ := (range x).mp hx
    apply (range _).mpr
    exact ⟨Nat.pos_of_ne_zero (fun he =>
      Nat.not_dvd_of_pos_of_lt pos lt (cancel_dvd cop (Nat.dvd_of_mod_eq_zero he))),
      Nat.mod_lt _ (by omega)⟩
  have nd : (l.map f).Nodup := by
    unfold List.Nodup
    apply List.pairwise_map.mpr
    have hl : l.Nodup := List.nodup_range'
    apply List.Pairwise.imp_of_mem _ hl
    intro x y hx hy ne eq
    have hc := cancel_mod cop eq
    rw [Nat.mod_eq_of_lt ((range x).mp hx).2,
        Nat.mod_eq_of_lt ((range y).mp hy).2] at hc
    exact ne hc
  have eq := prod_eq nd sub (List.length_map (f:=f))
  have h : (l.prod * t^(p-1)) % p = (l.prod * 1) % p := by
    have q := prod_mod l t p
    have len : l.length = p-1 := List.length_range'
    rw [len] at q
    rw [Nat.mul_comm, ← q, Nat.mul_one]
    exact congrArg (fun z => z % p) eq
  have e := cancel_mod (prod_unit l prime (fun x => (range x).mp)) h
  rwa [Nat.mod_eq_of_lt hp] at e

theorem least_prime (hN : 1 < N) :
    ∃ p, Prime p ∧ p ∣ N ∧ (p = N ∨ p^2 ≤ N) := by
  obtain ⟨p,⟨hp,dv⟩,minimal⟩ := first_nat
    (P:=fun k => 1 < k ∧ k ∣ N) ⟨N,hN,Nat.dvd_refl N⟩
  have prime : Prime p := by
    refine ⟨hp,?_⟩
    intro k hk
    have le := Nat.le_of_dvd (by omega) hk
    by_cases h : k = 1 ∨ k = p
    · exact h
    · have hpos : 0 < k := by
        obtain ⟨l,e⟩ := hk
        exact Nat.pos_of_mul_pos_right (by rw [← e]; omega)
      exact False.elim (minimal k (by omega) ⟨by omega,Nat.dvd_trans hk dv⟩)
  refine ⟨p,prime,dv,?_⟩
  obtain ⟨l,hl⟩ := dv
  have hlpos : 0 < l := Nat.pos_of_mul_pos_left (by rw [← hl]; omega)
  by_cases eq : l = 1
  · left; simp [hl,eq]
  · have hle : p ≤ l := Nat.le_of_not_gt (fun lt =>
      minimal l lt ⟨by omega,by rw [hl]; exact Nat.dvd_mul_left _ _⟩)
    right
    rw [hl, Nat.pow_two]
    exact Nat.mul_le_mul_left _ hle

theorem factors (hN : 0 < N) : ∃ ps : List Nat, ps.prod = N ∧ ∀ p ∈ ps, Prime p := by
  induction N using Nat.strongRecOn with
  | ind N ih =>
    by_cases h : N = 1
    · exact ⟨[],by simp [h],by simp⟩
    obtain ⟨p,pr,⟨k,eq⟩,_⟩ := least_prime (N:=N) (by omega)
    have pos : 0 < k := Nat.pos_of_mul_pos_left (by rw [← eq]; omega)
    have lt : k < N := by
      have := Nat.mul_lt_mul_of_pos_right pr.1 pos
      rwa [Nat.one_mul,← eq] at this
    obtain ⟨ps,prod,all⟩ := ih k lt pos
    refine ⟨p::ps,by rw [List.prod_cons,prod,← eq],?_⟩
    intro a ha
    rcases List.mem_cons.mp ha with e | mem
    · exact e.symm ▸ pr
    · exact all a mem

theorem factor_at (hN : 0 < N) (prime : Prime p) (dv : p ∣ N) :
    ∃ ps : List Nat, ps.prod = N ∧ (∀ p ∈ ps, Prime p) ∧ p ∈ ps := by
  obtain ⟨k,hk⟩ := dv
  have pos : 0 < k := Nat.pos_of_mul_pos_left (by rwa [← hk])
  obtain ⟨ps,prod,all⟩ := factors pos
  refine ⟨p::ps,by rw [List.prod_cons,prod,← hk],?_,List.mem_cons_self⟩
  intro a ha
  rcases List.mem_cons.mp ha with e | mem
  · exact e.symm ▸ prime
  · exact all a mem

theorem make_context (large : 1 < N) (size : N < 2^n)
    (prod : ps.prod = N) (all : ∀ p ∈ ps, Prime p)
    (positive : 0 < E) (sat : (N*(N-1))^n ∣ E)
    (cop : Nat.gcd N t = 1) (changed : t^E % N ≠ 1) : Context N n t E ps := by
  refine ⟨large,size,prod,positive,sat,changed,?_⟩
  intro p hp
  have pd : p ∣ N := prod ▸ mem_divides hp
  have h := Nat.gcd_dvd_gcd_of_dvd_left t pd
  rw [cop] at h
  exact ⟨(all p hp).1,fermat (all p hp) (Nat.eq_one_of_dvd_one h)⟩


/-- The scan detects precisely those exponents that annihilate the
    current residue at at least one prime divisor of N. -/
theorem hit_iff (large : 1 < N) (positive : 0 < t^E % N) :
    1 < test N t E j ↔ ∃ p, Prime p ∧ p ∣ N ∧ (t^E % N)^j % p = 1 := by
  constructor
  · intro h
    obtain ⟨p,hp,dv,_⟩ := least_prime h
    exact ⟨p,hp,Nat.dvd_trans dv (Nat.gcd_dvd_right _ _),
      (dvd_sub_one_iff hp.1 (Nat.pow_pos positive)).mp
        (Nat.dvd_trans dv (Nat.gcd_dvd_left _ _))⟩
  · rintro ⟨p,hp,dv,h⟩
    have d := (dvd_sub_one_iff hp.1 (Nat.pow_pos positive)).mpr h
    exact Nat.lt_of_lt_of_le hp.1 (Nat.le_of_dvd
      (Nat.gcd_pos_of_pos_right _ (by omega)) (Nat.dvd_gcd d dv))

/-- The first index giving a nonunit gcd is the minimum over all local
    orders. The witness prime realizes that order and no smaller
    positive exponent works at any prime divisor. -/
theorem first_index (large : 1 < N) (size : N < 2^n)
    (positive : 0 < E) (sat : (N*(N-1))^n ∣ E)
    (cop : Nat.gcd N t = 1) (changed : t^E % N ≠ 1)
    (pos : 0 < j) (hit : 1 < test N t E j)
    (first : ∀ i, 0 < i → i < j → test N t E i ≤ 1) :
    proper N (test N t E j) ∧
    (∃ p, Prime p ∧ p ∣ N ∧ ∀ i, ((t^E % N)^i % p = 1 ↔ j ∣ i)) ∧
    ∀ q, Prime q → q ∣ N → ∀ i, 0 < i → (t^E % N)^i % q = 1 → j ≤ i := by
  obtain ⟨ps,prod,all⟩ := factors (N:=N) (by omega)
  have ctx := make_context large size prod all positive sat cop changed
  have min (q : Nat) (hq : Prime q) (dv : q ∣ N) (i : Nat) (hi : 0 < i)
      (h : (t^E % N)^i % q = 1) : j ≤ i := by
    have good := (hit_iff large ctx.xpos).mpr ⟨q,hq,dv,h⟩
    exact Nat.le_of_not_gt (fun lt => Nat.not_lt_of_ge (first i hi lt) good)
  obtain ⟨p,hp,dv,h⟩ := (hit_iff large ctx.xpos).mp hit
  refine ⟨first_gcd_proper ctx pos hit first,⟨p,hp,dv,?_⟩,min⟩
  exact fun _ => ⟨period_minimal hp.1 pos h
    (fun i hi lt he => Nat.not_lt_of_ge (min p hp dv i hi he) lt),
    period_multiple hp.1 h⟩

/-- No factorization data are needed among the hypotheses. -/
theorem first_split (large : 1 < N) (size : N < 2^n)
    (positive : 0 < E) (sat : (N*(N-1))^n ∣ E)
    (cop : Nat.gcd N t = 1) (changed : t^E % N ≠ 1)
    (pos : 0 < j) (hit : 1 < test N t E j)
    (first : ∀ i, 0 < i → i < j → test N t E i ≤ 1) :
    proper N (test N t E j) := by
  obtain ⟨ps,prod,all⟩ := factors (N:=N) (by omega)
  exact first_gcd_proper (make_context large size prod all positive sat cop changed)
    pos hit first

/-- At every prime divisor a failed scan forces the local order of
    the current power above Z. The local order is characterized on
    all exponents, not just those in the scan. -/
theorem failed_scan {Z : Nat} (large : 1 < N) (size : N < 2^n)
    (positive : 0 < E) (sat : (N*(N-1))^n ∣ E)
    (cop : Nat.gcd N t = 1) (changed : t^E % N ≠ 1)
    (fail : ∀ i, 0 < i → i ≤ Z → ¬ proper N (test N t E i))
    (prime : Prime p) (dv : p ∣ N) :
    ∃ h : Nat, Z < h ∧ h ∣ p-1 ∧ ∀ j, ((t^E % N)^j % p = 1 ↔ h ∣ j) := by
  obtain ⟨ps,prod,all,hp⟩ := factor_at (by omega) prime dv
  exact local_order_gt (make_context large size prod all positive sat cop changed) fail hp

/-- Publicly checkable conditions for the expensive updates, in order.
    They do not refer to any latent factors or local orders. -/
def Scan (N Z E : Nat) : List (Nat × Nat) → Prop
  | [] => True
  | (t,e) :: xs =>
    Nat.gcd N t = 1 ∧ t^E % N ≠ 1 ∧
    (∀ i, 0 < i → i ≤ Z → ¬ proper N (test N t E i)) ∧
    0 < e ∧ t^e % N = 1 ∧ Scan N Z (E*e) xs

theorem Scan.trace {Z : Nat} {xs : List (Nat × Nat)}
    (scan : Scan N Z E xs) (large : 1 < N) (size : N < 2^n)
    (prod : ps.prod = N) (all : ∀ p ∈ ps, Prime p)
    (positive : 0 < E) (sat : (N*(N-1))^n ∣ E) :
    Trace N n Z ps E xs := by
  induction xs generalizing E with
  | nil => exact True.intro
  | cons pair xs ih =>
    obtain ⟨t,e⟩ := pair
    obtain ⟨cop,changed,fail,he,cert,rest⟩ := scan
    exact ⟨make_context large size prod all positive sat cop changed,fail,he,cert,
      ih rest (Nat.mul_pos positive he) (Nat.dvd_mul_right_of_dvd sat _)⟩

/-- Bound on the number of completed expensive calls. No factorization,
    candidate least prime, Fermat congruences, or orders are supplied.
    The existence and cost of obtaining the certificates are separate. -/
theorem scan_bound {Z : Nat} {xs : List (Nat × Nat)}
    (large : 1 < N) (composite : ¬ Prime N) (size : N < 2^n)
    (scan : Scan N Z ((N*(N-1))^n) xs) : Z^(2*xs.length) < N := by
  obtain ⟨p,hp,dv,least⟩ := least_prime large
  obtain ⟨ps,prod,all,mem⟩ := factor_at (by omega) hp dv
  have pos : 0 < (N*(N-1))^n := Nat.pow_pos (Nat.mul_pos (by omega) (by omega))
  apply trace_bound (scan.trace large size prod all pos (Nat.dvd_refl _)) mem hp.1
  exact least.resolve_left (fun h => composite (h ▸ hp))

#print axioms OrderUpdate.fermat
#print axioms OrderUpdate.first_split
#print axioms OrderUpdate.first_index
#print axioms OrderUpdate.failed_scan
#print axioms OrderUpdate.scan_bound

end OrderUpdate

