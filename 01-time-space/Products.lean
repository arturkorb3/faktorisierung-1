import Update

/-!
Preprint I, Section 2.2. Counting words of prime letters with repetitions.
We obtain the factorial bound on a fiber by removing one prime at a time.
The independent root bound for a monic polynomial modulo a prime then
bounds the power kernel, without assuming a primitive generator or knowing
the factorization in the algorithm. All tables are proof objects.
-/

namespace ProductCount

open OrderUpdate ShortIndex

variable {p a v j E : Nat}

/-- All ordered words of length j. -/
def words (l : List Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | j+1 => l.flatMap (fun x => (words l j).map (List.cons x))

theorem words_length (l : List Nat) (j : Nat) :
    (words l j).length = l.length^j := by
  induction j with
  | zero => simp [words]
  | succ j ih =>
    simp [words,List.length_flatMap,ih,List.map_const',List.sum_replicate_nat,Nat.pow_succ,Nat.mul_comm]

theorem words_distinct {l : List Nat} (hl : l.Nodup) (j : Nat) :
    (words l j).Nodup := by
  induction j with
  | zero => simp [words]
  | succ j ih =>
    rw [words]
    apply List.pairwise_flatMap.mpr
    constructor
    · intro a _
      apply List.pairwise_map.mpr
      exact List.Pairwise.imp (fun h e => h (List.cons.inj e).2) ih
    · apply List.Pairwise.imp _ hl
      intro a b hab x hx y hy he
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp hx
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp hy
      exact hab (List.cons.inj he).1

theorem words_mem {l w : List Nat} (hw : w ∈ words l j) : w.length = j ∧ w ⊆ l := by
  induction j generalizing w with
  | zero => simp [words] at hw; simp [hw]
  | succ j ih =>
    obtain ⟨a,ha,hm⟩ := List.mem_flatMap.mp hw
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hm
    obtain ⟨he,hsub⟩ := ih hu
    exact ⟨by simp [he],List.cons_subset.mpr ⟨ha,hsub⟩⟩

private theorem prime_mem (hp : Prime p) {l : List Nat} (all : ∀ a ∈ l, Prime a)
    (div : p ∣ l.prod) : p ∈ l := by
  induction l with
  | nil =>
    have h := Nat.dvd_one.mp div
    have := hp.1; omega
  | cons a t ih =>
    have ha := all a List.mem_cons_self
    by_cases h : p = a
    · simp [h]
    have cop : p.gcd a = 1 := by
      rcases hp.2 _ (Nat.gcd_dvd_left p a) with e | e
      · exact e
      have hd := Nat.gcd_dvd_right p a
      rw [e] at hd
      exact False.elim ((ha.2 _ hd).elim (fun h1 => by have := hp.1;omega) h)
    exact List.mem_cons_of_mem _ (ih (fun x hx => all x (List.mem_cons_of_mem _ hx))
      (cancel_dvd cop div))

/-- Enumerate possible orders of a fixed multiset by choosing the next
letter from the remaining list. Duplicates are deliberately counted. -/
def orderings : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | j+1, l => l.flatMap (fun a => (orderings j (l.erase a)).map (List.cons a))

private theorem flatten_length {α β : Type} (l : List α) (f : α → List β)
    (k : Nat) (bound : ∀ a ∈ l, (f a).length ≤ k) :
    (l.flatMap f).length ≤ l.length*k := by
  induction l with
  | nil => simp
  | cons a t ih =>
    rw [List.flatMap_cons,List.length_append,List.length_cons,Nat.succ_mul,Nat.add_comm]
    exact Nat.add_le_add (ih (fun x hx => bound x (List.mem_cons_of_mem _ hx)))
      (bound a List.mem_cons_self)

theorem orderings_bound {l : List Nat} (h : l.length = j) :
    (orderings j l).length ≤ fac j := by
  induction j generalizing l with
  | zero => simp [orderings,fac]
  | succ j ih =>
    rw [orderings,fac,Nat.mul_comm,← h]
    apply flatten_length
    intro x hx
    rw [List.length_map]
    exact ih (by rw [List.length_erase_of_mem hx,h];omega)

theorem same_product {l w : List Nat} (same : w.prod = l.prod)
    (pl : ∀ a ∈ l, Prime a) (pw : ∀ a ∈ w, Prime a)
    (hl : l.length = j) (hw : w.length = j) :
    w ∈ orderings j l := by
  induction j generalizing l w with
  | zero => simp [orderings, List.eq_nil_of_length_eq_zero hw]
  | succ j ih =>
    cases w with
    | nil => simp at hw
    | cons a w =>
      have ha := pw a List.mem_cons_self
      have mem := prime_mem ha pl (by rw [← same]; exact mem_divides List.mem_cons_self)
      have e := prod_perm (List.perm_cons_erase mem)
      have eq := Nat.eq_of_mul_eq_mul_left (show 0<a by have := ha.1;omega) (same.trans e)
      refine List.mem_flatMap.mpr ⟨a,mem,List.mem_map.mpr ⟨w,?_,rfl⟩⟩
      exact ih eq (fun x hx => pl x (List.mem_of_mem_erase hx))
        (fun x hx => pw x (List.mem_cons_of_mem _ hx))
        (by rw [List.length_erase_of_mem mem,hl];omega) (by simpa using hw)

/-- The factorial bound at a fixed product, using only primality and
distinctness of the alphabet. -/
theorem fiber_bound {l : List Nat} (hl : l.Nodup) (prime : ∀ a ∈ l, Prime a)
    (j y : Nat) :
    ((words l j).filter (fun w => w.prod == y)).length ≤ fac j := by
  let f := fun w : List Nat => w.prod == y
  let fiber := (words l j).filter f
  have nd : fiber.Nodup := (words_distinct hl j).sublist List.filter_sublist
  by_cases hm : ∃ w, w ∈ fiber
  · obtain ⟨w,hw⟩ := hm
    obtain ⟨hww,hy⟩ := List.mem_filter.mp hw
    obtain ⟨hlen,wsub⟩ := words_mem hww
    have sub : fiber ⊆ orderings j w := by
      intro u hu
      obtain ⟨huw,huy⟩ := List.mem_filter.mp hu
      obtain ⟨ulen,usub⟩ := words_mem huw
      exact same_product ((eq_of_beq huy).trans (eq_of_beq hy).symm)
        (fun a ha => prime a (wsub ha)) (fun a ha => prime a (usub ha)) hlen ulen
    exact Nat.le_trans (nd.length_le_of_subset sub) (orderings_bound hlen)
  · have eq : fiber = [] := by
      cases h : fiber with
      | nil => rfl
      | cons a t => exact False.elim (hm ⟨a,by rw [h];simp⟩)
    change fiber.length ≤ _
    simp [eq]

/-- Every word product occurs on a supplied table. A proof of this condition
for a modular power kernel is given below. -/
theorem product_count {l : List Nat} (hl : l.Nodup) (prime : ∀ a ∈ l, Prime a)
    (j : Nat) (table : List Nat) (cover : ∀ w ∈ words l j, w.prod ∈ table) :
    l.length^j ≤ fac j * table.length := by
  let f := fun y : Nat => (words l j).filter (fun w => w.prod == y)
  have sub : words l j ⊆ table.flatMap f := by
    intro w hw
    exact List.mem_flatMap.mpr ⟨w.prod,cover w hw,List.mem_filter.mpr ⟨hw,by simp⟩⟩
  rw [← words_length,Nat.mul_comm]
  exact Nat.le_trans ((words_distinct hl j).length_le_of_subset sub)
    (flatten_length table f _ (fun y _ => fiber_bound hl prime j y))

/-- Monic polynomials of degree n presented recursively by Horner's rule.
Natural coefficients suffice for the equation X^n = 1. -/
inductive Monic : Nat → (Nat → Nat) → Prop where
  | one : Monic 0 (fun _ => 1)
  | step {n : Nat} {f : Nat → Nat} (c : Nat) (h : Monic n f) :
      Monic (n+1) (fun x => c+x*f x)

theorem monomial (n : Nat) : Monic n (fun x => x^n) := by
  induction n with
  | zero => simpa [Nat.pow_zero] using Monic.one
  | succ n ih =>
    simpa only [Nat.pow_succ',Nat.zero_add] using Monic.step 0 ih

private theorem Monic.lower {n : Nat} {f g : Nat → Nat}
    (h : Monic (n+1) f) (hg : Monic n g) (a : Nat) :
    Monic (n+1) (fun x => f x + a*g x) := by
  induction n generalizing f g with
  | zero =>
    cases hg
    cases h with
    | @step n f c h =>
      have he : (fun x => c+x*f x+a*1) = fun x => c+a+x*f x := by
        funext x;omega
      rw [he]
      exact .step _ h
  | succ n ih =>
    cases hg with
    | @step n g d hg =>
      cases h with
      | @step n' f c hf =>
        have he : (fun x => c+x*f x+a*(d+x*g x)) =
            fun x => c+a*d+x*(f x+a*g x) := by
          funext x
          simp only [Nat.mul_add,Nat.mul_left_comm a x]
          omega
        rw [he]
        exact .step _ (ih hf hg)

/-- The quotient of f(X) - f(a) by X - a, with the equality written
without negative signs. -/
theorem Monic.divide {n : Nat} {f : Nat → Nat} (h : Monic (n+1) f) (a : Nat) :
    ∃ g, Monic n g ∧ ∀ x, f x + a * g x = f a + x * g x := by
  induction n generalizing f with
  | zero =>
    cases h with
    | step c hf =>
      cases hf
      exact ⟨_, .one, fun x => by dsimp only;omega⟩
  | succ n ih =>
    cases h with
    | @step n' f c hf =>
      obtain ⟨g,hg,e⟩ := ih hf
      refine ⟨_, hf.lower hg a, ?_⟩
      intro x
      have hh := congrArg (fun z => a*z) (e x)
      simp only [Nat.mul_add,Nat.mul_left_comm a x] at hh ⊢
      omega

private theorem cancel_add {x y w : Nat} (h : (w+x)%p = (w+y)%p) : x%p = y%p := by
  let k := w+1
  have hp : 0 < p ∨ p = 0 := by omega
  rcases hp with hp | hp
  · have hw : w ≤ k*p := by
      have g := Nat.mul_le_mul_left k hp
      rw [Nat.mul_one] at g
      unfold k at *;omega
    have e := congrArg (fun z => (k*p-w+z)%p) h
    simp only [Nat.add_mod_mod, ← Nat.add_assoc, Nat.sub_add_cancel hw] at e
    simpa only [Nat.add_comm (k*p), Nat.add_mul_mod_self_right] using e
  · simp [hp] at h; simp [hp,h]

private theorem coprime_nonzero (prime : Prime p) {x : Nat} (hx : x%p ≠ 0) :
    p.gcd x = 1 := by
  rcases prime.2 _ (Nat.gcd_dvd_left p x) with he|he
  · exact he
  · have hd := Nat.gcd_dvd_right p x
    rw [he] at hd
    exact False.elim (hx (Nat.mod_eq_zero_of_dvd hd))

/-- A monic polynomial modulo a prime has at most its degree many roots.
No finite field API is needed, only ordinary modular cancellation. -/
theorem Monic.roots {n : Nat} {f : Nat → Nat} (h : Monic n f) (prime : Prime p)
    (table : List Nat) (nd : table.Nodup)
    (range : ∀ a ∈ table, a < p)
    (b : Nat) (nonconst : 0 < n ∨ b = 0)
    (roots : ∀ a ∈ table, f a % p = b) : table.length ≤ n := by
  induction n generalizing f table b with
  | zero =>
    cases h
    have hb : b = 0 := by omega
    cases table with
    | nil => simp
    | cons a t =>
      have he := roots a List.mem_cons_self
      dsimp only at he
      rw [Nat.mod_eq_of_lt prime.1] at he
      omega
  | succ n ih =>
    cases table with
    | nil => simp
    | cons a t =>
      obtain ⟨nm,nd⟩ := List.nodup_cons.mp nd
      obtain ⟨g,hg,e⟩ := h.divide a
      have ha := range a List.mem_cons_self
      have he := roots a List.mem_cons_self
      rw [List.length_cons]
      apply Nat.succ_le_succ
      refine ih hg t nd (fun x hx => range x (List.mem_cons_of_mem _ hx)) 0 (Or.inr rfl) ?_
      intro x hx
      have hx' := range x (List.mem_cons_of_mem _ hx)
      have ex := roots x (List.mem_cons_of_mem _ hx)
      have eq := congrArg (fun z => z%p) (e x)
      rw [← Nat.mod_add_mod (f x),← Nat.mod_add_mod (f a),he,ex] at eq
      have q := cancel_add eq
      by_cases h0 : g x % p = 0
      · exact h0
      rw [Nat.mul_comm a,Nat.mul_comm x] at q
      have ax := cancel_mod (coprime_nonzero prime h0) q
      rw [Nat.mod_eq_of_lt ha,Nat.mod_eq_of_lt hx'] at ax
      exact False.elim (nm (ax.symm ▸ hx))

def kernel (p E : Nat) : List Nat :=
  (List.range' 1 (p-1)).filter (fun a => a^E % p == 1)

theorem mem_kernel (prime : Prime p) :
    a ∈ kernel p E ↔ 0 < a ∧ a < p ∧ a^E % p = 1 := by
  have hp := prime.1
  simp only [kernel, List.mem_filter, List.mem_range',Nat.one_mul,beq_iff_eq]
  constructor
  · rintro ⟨⟨j,hj,h⟩,e⟩;omega
  · rintro ⟨pos,lt,e⟩
    exact ⟨⟨a-1,by omega,by omega⟩,e⟩

/-- Kernel size is bounded by the gcd of the exponent and p-1. -/
theorem kernel_bound (prime : Prime p) (E : Nat) :
    (kernel p E).length ≤ E.gcd (p-1) := by
  have hp := prime.1
  have nd : (kernel p E).Nodup := (List.nodup_range' (s:=1) (n:=p-1)).sublist
    List.filter_sublist
  apply (monomial (E.gcd (p-1))).roots prime _ nd
    (fun a ha => ((mem_kernel prime).mp ha).2.1) 1
    (Or.inl (Nat.gcd_pos_of_pos_right _ (by omega)))
  intro a ha
  obtain ⟨pos,lt,e⟩ := (mem_kernel prime).mp ha
  have cop := coprime_nonzero prime (x:=a) (by rw [Nat.mod_eq_of_lt lt];omega)
  have f := fermat prime cop
  obtain ⟨d,_,_,ord⟩ := small_order hp (by omega : 0 < p-1) f
  exact (ord _).mpr (Nat.dvd_gcd ((ord _).mp e) ((ord _).mp f))

theorem power_word (prime : Prime p) {l : List Nat}
    (all : ∀ a ∈ l, 0 < a ∧ a ≤ v ∧ a^E % p = 1) :
    0 < l.prod ∧ l.prod ≤ v^l.length ∧ l.prod^E % p = 1 := by
  induction l with
  | nil => simp [Nat.mod_eq_of_lt prime.1]
  | cons a t ih =>
    obtain ⟨pos,le,h⟩ := all a List.mem_cons_self
    obtain ⟨tp,tle,ht⟩ := ih (fun x hx => all x (List.mem_cons_of_mem _ hx))
    rw [List.prod_cons,List.length_cons,Nat.pow_succ']
    refine ⟨Nat.mul_pos pos tp, Nat.mul_le_mul le tle, ?_⟩
    rw [Nat.mul_pow,Nat.mul_mod,h,ht,Nat.mul_one,Nat.mod_eq_of_lt prime.1]

/-- Every length-j word has product below p, so reduction loses no further
distinct products. No subgroup cardinality is an input. -/
theorem power_count (prime : Prime p) (j : Nat) (size : 2*v^j ≤ p)
    {l : List Nat} (hl : l.Nodup) (all : ∀ a ∈ l, Prime a ∧ a ≤ v ∧ a^E % p = 1) :
    l.length^j ≤ fac j * E.gcd (p-1) := by
  refine Nat.le_trans (product_count hl (fun a ha => (all a ha).1) j (kernel p E) ?_)
    (Nat.mul_le_mul_left _ (kernel_bound prime E))
  intro w hw
  obtain ⟨h,sub⟩ := words_mem hw
  have hh (a) (ha : a ∈ w) : 0 < a ∧ a ≤ v ∧ a^E % p = 1 := by
    obtain ⟨pa,g⟩ := all a (sub ha)
    exact ⟨Nat.lt_trans (by decide) pa.1,g⟩
  obtain ⟨pos,le,e⟩ := power_word prime hh
  rw [h] at le
  exact (mem_kernel prime).mpr ⟨pos,by omega,e⟩

/-- All rounding is phrased using powers of integers. -/
theorem dyadic_choice {Z J p : Nat} (zbig : 128 ≤ Z) (pz : Z < p) (pj : p ≤ Z^J) :
    ∃ j k : Nat, 2 ≤ j ∧ j ≤ J ∧ 8 ≤ 2^k ∧ 2^k ≤ Z ∧
                  2*(2^k)^j ≤ p ∧ p < 2*(2*2^k)^j := by
  obtain ⟨j,hj,mj⟩ := first_nat (P:=fun j => p ≤ Z^j) ⟨J,pj⟩
  have jJ : j ≤ J := Nat.le_of_not_gt (fun h => mj J h pj)
  have j2 : 2 ≤ j := by
    by_cases h : j ≤ 1
    · have le := Nat.pow_le_pow_right (by omega : 0<Z) h
      rw [Nat.pow_one] at le;omega
    omega
  have lower : 2*8^j ≤ p := by
    have le := Nat.pow_le_pow_right (by decide : 0<16) (by omega : 1 ≤ j-1)
    rw [Nat.pow_one] at le
    have lt : Z^(j-1) < p := Nat.lt_of_not_ge (mj _ (by omega))
    calc
      2*8^j = 16*8^(j-1) := by
        have eq : 8^j = 8*8^(j-1) := by rw [← Nat.pow_succ',show (j-1).succ=j by omega]
        rw [eq];omega
      _ ≤ 16^(j-1)*8^(j-1) := Nat.mul_le_mul_right _ le
      _ = 128^(j-1) := by rw [← Nat.mul_pow]
      _ ≤ Z^(j-1) := Nat.pow_le_pow_left zbig _
      _ ≤ p := Nat.le_of_lt lt
  have big : p < 2*(2*2^p)^j := by
    have h := Nat.le_self_pow (by omega : j ≠ 0) (2*2^p)
    have h' : p < 2^p := Nat.lt_two_pow_self
    omega
  obtain ⟨k,hk,mk⟩ := first_nat (P:=fun k => p < 2*(2*2^k)^j) ⟨p,big⟩
  have eight : 8 ≤ 2^k := by
    by_cases h : k ≤ 2
    · have h2 := Nat.pow_le_pow_right (by decide : 0<2) h
      have lim := Nat.pow_le_pow_left (by omega : 2*2^k ≤ 8) j
      omega
    exact Nat.pow_le_pow_right (by decide : 0<2) (by omega : 3≤k)
  have kp : 0 < k := by
    by_cases z : k=0
    · rw [z,Nat.pow_zero] at eight;omega
    omega
  have lo : 2*(2^k)^j ≤ p := by
    have h := Nat.le_of_not_gt (mk (k-1) (by omega))
    rwa [← Nat.pow_succ', show (k-1).succ=k by omega] at h
  have kz : 2^k ≤ Z := (Nat.pow_le_pow_iff_left (by omega : j ≠ 0)).mp (by omega)
  exact ⟨j,k,j2,jJ,eight,kz,lo,hk⟩

/-- Bounded, executable divisor test for the alphabet. -/
def primeFlag (a : Nat) : Bool :=
  decide (1<a) && (List.range (a+1)).all (fun k => decide (k ∣ a → k=1 ∨ k=a))

theorem primeFlag_spec (a : Nat) : primeFlag a = true ↔ Prime a := by
  simp only [primeFlag,Bool.and_eq_true,decide_eq_true_iff,List.all_eq_true,List.mem_range]
  constructor
  · rintro ⟨h,hh⟩
    exact ⟨h,fun k hd => hh k (Nat.lt_succ_of_le (Nat.le_of_dvd (by omega) hd)) hd⟩
  · rintro ⟨h,hh⟩
    exact ⟨h,fun k _ hd => hh k hd⟩

/-- The selected alphabet at a dyadic threshold. -/
def letters (v : Nat) : List Nat :=
  (List.range (v+1)).filter (fun a => decide (5 ≤ a) && primeFlag a)

theorem letters_nodup (v : Nat) : (letters v).Nodup := by
  unfold letters
  exact List.nodup_range.sublist List.filter_sublist

theorem mem_letters : a ∈ letters v ↔ a ≤ v ∧ 5 ≤ a ∧ Prime a := by
  simp only [letters,List.mem_filter,List.mem_range,Nat.lt_succ_iff,Bool.and_eq_true,
     decide_eq_true_iff,primeFlag_spec]

/-- At every prime divisor p of N, the same V is a multiple of p-1.
The only information about C required here is the elementary dyadic
cutoff inequality. The next proof discharges this from a maximum. -/
theorem common_multiple {N Z J C E : Nat} (zbig : 128 ≤ Z) (jbig : N ≤ Z^J)
    (trial : ∀ p, Prime p → p ∣ N → Z < p)
    (positive : 0 < N) (hc : 0 < C)
    (cut : ∀ k : Nat, 8 ≤ 2^k → 2^k ≤ Z → 2^k ≤ C*(letters (2^k)).length)
    (cert : ∀ a, Prime a → 5 ≤ a → a ≤ Z → a^E % N = 1) :
    ∀ p, Prime p → p ∣ N → p-1 ∣ fac (2*(2*C*J)^J)*E := by
  intro p prime pd
  have hp := prime.1
  obtain ⟨j,k,hj,hJ,h8,hv,small,high⟩ :=
    dyadic_choice zbig (trial p prime pd) (Nat.le_trans (Nat.le_of_dvd positive pd) jbig)
  have detail : ∀ a ∈ letters (2^k), Prime a ∧ a ≤ 2^k ∧ a^E % p = 1 := by
    intro a ha
    obtain ⟨le,h5,pa⟩ := mem_letters.mp ha
    refine ⟨pa,le,?_⟩
    rw [← Nat.mod_mod_of_dvd (a^E) pd, cert a pa h5 (Nat.le_trans le hv), Nat.mod_eq_of_lt hp]
  have cutoff : p-1+1 ≤ 2*(2*C)^j*(letters (2^k)).length^j := by
    have low := Nat.pow_le_pow_left (Nat.mul_le_mul_left 2 (cut k h8 hv)) j
    rw [← Nat.mul_assoc,Nat.mul_pow (2*C)] at low
    rw [Nat.mul_assoc];omega
  exact short_multiple (p-1) (E.gcd (p-1)) E C j J (letters (2^k)).length
    (by omega) (Nat.gcd_pos_of_pos_right _ (by omega)) hc (by omega) hJ
    (Nat.gcd_dvd_right _ _) (Nat.gcd_dvd_left _ _) cutoff
    (power_count prime j small (letters_nodup _) detail)

/-- For v ≥ 8 this is the ceiling v/t(v), with t(v) the prime count
from five to v inclusive. -/
def ratio (v : Nat) : Nat := (v-1)/(letters v).length + 1

theorem ratio_spec (v C : Nat) (hv : 8 ≤ v) :
    ratio v ≤ C ↔ v ≤ C*(letters v).length := by
  have five : Prime 5 := (primeFlag_spec _).mp (by decide)
  have mem : 5 ∈ letters v := mem_letters.mpr ⟨by omega,by omega,five⟩
  have h : 0 < (letters v).length := List.length_pos_iff.mpr (by
    intro he; simp [he] at mem)
  unfold ratio
  rw [Nat.succ_le_iff,Nat.div_lt_iff_lt_mul h]
  omega

def dyadicMax : Nat → Nat
  | 0 => 0
  | k+1 => max (dyadicMax k) (if 8 ≤ 2^(k+1) then ratio (2^(k+1)) else 0)

def parameter (Z : Nat) : Nat := dyadicMax Z.log2

theorem max_spec (k C : Nat) :
    dyadicMax k ≤ C ↔ ∀ i ≤ k, 8 ≤ 2^i → ratio (2^i) ≤ C := by
  induction k with
  | zero =>
    simp [dyadicMax]
  | succ k ih =>
    rw [dyadicMax,Nat.max_le,ih]
    constructor
    · rintro ⟨old,last⟩ i hi hb
      by_cases h : i=k+1
      · subst i; simpa [hb] using last
      exact old i (by omega) hb
    · intro h
      refine ⟨fun i hi => h i (by omega),?_⟩
      split
      · exact h _ (Nat.le_refl _) (by assumption)
      exact Nat.zero_le _

theorem parameter_spec (Z C : Nat) (hz : 0 < Z) :
    parameter Z ≤ C ↔
      ∀ k : Nat, 8 ≤ 2^k → 2^k ≤ Z → 2^k ≤ C*(letters (2^k)).length := by
  rw [parameter,max_spec]
  constructor
  · intro h k lo hi
    exact (ratio_spec _ _ lo).mp (h k ((Nat.le_log2 (by omega)).mpr hi) lo)
  · intro h k hi lo
    exact (ratio_spec _ _ lo).mpr (h k lo ((Nat.le_log2 (by omega)).mp hi))

/-- The entire simultaneous-divisibility assertion in Section 2.2.
Only the trial-division and power certificates, the threshold range and
N ≤ Z^J are inputs. C₀ is computed from the actual lists of primes.
The (potentially large) tables of words never occur in the output term. -/
theorem simultaneous {N Z J E : Nat} (positive : 0 < N)
    (zbig : 128 ≤ Z) (jbig : N ≤ Z^J)
    (trial : ∀ p, Prime p → p ∣ N → Z < p)
    (cert : ∀ a, Prime a → 5 ≤ a → a ≤ Z → a^E % N = 1) :
    ∀ p, Prime p → p ∣ N → p-1 ∣ fac (2*(2*parameter Z*J)^J)*E := by
  have h := (parameter_spec Z (parameter Z) (by omega)).mp (Nat.le_refl _)
  have hc : 0 < parameter Z := by
    have e := h 3 (by decide) (by omega)
    by_cases hz : parameter Z = 0
    · rw [hz,Nat.zero_mul] at e;omega
    omega
  exact common_multiple zbig jbig trial positive hc h cert


/-- Completed pass through an alphabet. This relation includes skipped
bases and records the actual exponent evolution. The update list is
a proof trace, not additional data needed in the output. -/
inductive Pass (N Z : Nat) : Nat → List Nat → List (Nat × Nat) → Nat → Prop where
  | done {E : Nat} : Pass N Z E [] [] E
  | skip {t E : Nat} {ts : List Nat} {xs : List (Nat × Nat)} {F : Nat} (ready : t^E % N = 1) (rest : Pass N Z E ts xs F) :
      Pass N Z E (t::ts) xs F
  | update {t E e : Nat} {ts : List Nat} {xs : List (Nat × Nat)} {F : Nat}
      (cop : Nat.gcd N t = 1) (changed : t^E % N ≠ 1)
      (fail : ∀ i, 0 < i → i ≤ Z → ¬ proper N (test N t E i))
      (positive : 0 < e) (cert : t^e % N = 1) (rest : Pass N Z (E*e) ts xs F) :
      Pass N Z E (t::ts) ((t,e)::xs) F

theorem Pass.summary {N Z F : Nat} {ts : List Nat} {xs : List (Nat × Nat)}
    (run : Pass N Z E ts xs F) (large : 1 < N) (pos : 0 < E) :
    Scan N Z E xs ∧ 0 < F ∧ E ∣ F ∧ ∀ t ∈ ts, t^F % N = 1 := by
  induction run with
  | done => exact ⟨True.intro,pos,Nat.dvd_refl _,by simp⟩
  | skip ready _ ih =>
    obtain ⟨trace,hp,dv,all⟩ := ih pos
    refine ⟨trace,hp,dv,?_⟩
    intro t ht
    rcases List.mem_cons.mp ht with eq | hm
    · rw [eq]; exact period_multiple large ready dv
    exact all t hm
  | update cop changed fail he cert _ ih =>
    obtain ⟨trace,hp,dv,all⟩ := ih (Nat.mul_pos pos he)
    refine ⟨⟨cop,changed,fail,he,cert,trace⟩,hp,
      Nat.dvd_trans (Nat.dvd_mul_right _ _) dv,?_⟩
    intro t ht
    rcases List.mem_cons.mp ht with eq | hm
    · rw [eq]; exact period_multiple large cert (Nat.dvd_trans (Nat.dvd_mul_left _ _) dv)
    exact all t hm

theorem Pass.size {N Z F L : Nat} {ts : List Nat} {xs : List (Nat × Nat)}
    (run : Pass N Z E ts xs F) (bits : ∀ u ∈ xs, u.2 ≤ 2^L) :
    F ≤ E * 2^(L * xs.length) := by
  induction run with
  | done => simp
  | skip _ _ ih => exact ih bits
  | @update t E e ts xs F _ _ _ _ _ _ ih =>
    have ub : e ≤ 2^L := bits (t,e) List.mem_cons_self
    have le := ih (fun u hu => bits u (List.mem_cons_of_mem _ hu))
    rw [List.length_cons,Nat.mul_succ,Nat.add_comm,Nat.pow_add,← Nat.mul_assoc]
    exact Nat.le_trans le (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ ub))

def D (Z J : Nat) : Nat := 2*(2*parameter Z*J)^J

/-- Finite analogue of the simultaneous short multiple bound. Each
completed call supplies at most 2^L, and 2^b bounds the cutoff D.
The positive multiple has at most b*D + 2*n*n + L*k + 1 bits, with
k the number of completed expensive calls. -/
theorem after_pass {N Z n J F L b : Nat} {xs : List (Nat × Nat)}
    (large : 1 < N) (composite : ¬ Prime N) (size : N < 2^n)
    (zbig : 128 ≤ Z) (jbig : N ≤ Z^J)
    (trial : ∀ p, Prime p → p ∣ N → Z < p)
    (run : Pass N Z ((N*(N-1))^n) (letters Z) xs F)
    (bits : ∀ u ∈ xs, u.2 ≤ 2^L) (cutoff : D Z J ≤ 2^b) :
    Z^(2*xs.length) < N ∧
    0 < fac (D Z J)*F ∧
    fac (D Z J)*F ≤ 2^(b*D Z J + 2*n*n + L*xs.length) ∧
    (∀ p, Prime p → p ∣ N → p-1 ∣ fac (D Z J)*F) := by
  have pos : 0 < (N*(N-1))^n := Nat.pow_pos (Nat.mul_pos (by omega) (by omega))
  obtain ⟨scan,hF,_,all⟩ := run.summary large pos
  have hf (d : Nat) : 0 < fac d := by
    induction d with
    | zero => simp [fac]
    | succ k ih => rw [fac]; exact Nat.mul_pos ih (by omega)
  refine ⟨scan_bound large composite size scan,Nat.mul_pos (hf _) hF,?_,?_⟩
  · have fbound : fac (D Z J) ≤ 2^(b*D Z J) := by
      rw [Nat.pow_mul]
      exact Nat.le_trans (factorial_power _ _ (Nat.le_refl _)) (Nat.pow_le_pow_left cutoff _)
    have init : (N*(N-1))^n ≤ 2^(2*n*n) := by
      rw [Nat.pow_mul, Nat.two_mul,Nat.pow_add]
      exact Nat.pow_le_pow_left (Nat.mul_le_mul (by omega) (by omega)) n
    have ub := Nat.le_trans (run.size bits) (Nat.mul_le_mul_right _ init)
    rw [Nat.add_assoc,Nat.pow_add,Nat.pow_add]
    exact Nat.mul_le_mul fbound ub
  · exact simultaneous (by omega) zbig jbig trial
      (fun a ha lo hi => all a (mem_letters.mpr ⟨hi,lo,ha⟩))

#print axioms ProductCount.fiber_bound
#print axioms ProductCount.product_count
#print axioms ProductCount.Monic.roots
#print axioms ProductCount.kernel_bound
#print axioms ProductCount.power_count
#print axioms ProductCount.dyadic_choice
#print axioms ProductCount.parameter_spec
#print axioms ProductCount.simultaneous

#print axioms ProductCount.after_pass

end ProductCount
