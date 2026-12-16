import Kernel

/-!
Preprint II, Lemma 5. The finite variance-to-exclusion step, with
nonnegative integer masses (clear a common denominator for rational
weights). The mass of a word is counted once for each letter it contains.
The exceptional set is independent of every later forbidden list.

The argument proves a single explicit second-moment inequality, with
no analytic assumption in Lean. Bounding those moments by Fourier
analysis and supplying the actual prime products are separate steps.
-/
namespace SmoothMixing
open SmoothKernel

variable {P G Y : Type}

/-- Finite sum, retaining multiplicities. -/
def sumOn (l : List Y) (f : Y → Nat) := (l.map f).sum

@[simp] theorem sumOn_nil (f : Y → Nat) : sumOn [] f = 0 := rfl
@[simp] theorem sumOn_cons (y : Y) (l : List Y) (f : Y → Nat) :
    sumOn (y :: l) f = f y + sumOn l f := by simp [sumOn]

theorem sumOn_add (l : List Y) (f g : Y → Nat) :
    sumOn l (fun x => f x + g x) = sumOn l f + sumOn l g := by
  induction l with
  | nil => simp
  | cons y l ih => simp only [sumOn_cons,ih];omega

theorem sumOn_smul (l : List Y) (a : Nat) (f : Y → Nat) :
    sumOn l (fun x => a * f x) = a * sumOn l f := by
  induction l with
  | nil => simp
  | cons y l ih => simp only [sumOn_cons,ih,Nat.mul_add]

theorem sumOn_filter (l : List Y) (keep : Y → Bool) (f : Y → Nat) :
    sumOn (l.filter keep) f ≤ sumOn l f := by
  induction l with
  | nil => simp
  | cons y l ih =>
    cases h : keep y <;> simp [h] <;> omega

theorem sumOn_one {l : List Y} {y : Y} (f : Y → Nat) (hy : y ∈ l) :
    f y ≤ sumOn l f := by
  induction l with
  | nil => simp at hy
  | cons a l ih =>
    rw [sumOn_cons]
    rcases List.mem_cons.mp hy with h | h
    · rw [h]; omega
    · exact Nat.le_trans (ih h) (by omega)

private theorem young (a b : Nat) : 2*a*b ≤ a^2+b^2 := by
  have step (x y : Nat) (h : x ≤ y) : 2*x*y ≤ x^2+y^2 := by
    have e := Nat.mul_le_mul_right (y-x) h
    have low := Nat.mul_le_mul_left x h
    have high := Nat.mul_le_mul_right y h
    rw [Nat.mul_sub, Nat.mul_sub, Nat.mul_comm y x] at e
    simp only [Nat.pow_two, Nat.mul_assoc]
    omega
  rcases Nat.le_total a b with h | h
  · exact step _ _ h
  · rw [Nat.add_comm, Nat.mul_assoc, Nat.mul_comm a b, ← Nat.mul_assoc]
    exact step _ _ h

private theorem young_sum (l : List Y) (f : Y → Nat) (a : Nat) :
    2*a*sumOn l f ≤ l.length * a^2 + sumOn l (fun x => (f x)^2) := by
  induction l with
  | nil => simp
  | cons x l ih =>
    rw [sumOn_cons, Nat.mul_add (2*a), List.length_cons, Nat.succ_mul l.length, sumOn_cons]
    have := young a (f x)
    omega

private theorem sqadd (x y : Nat) : (x+y)^2 = x^2+2*x*y+y^2 := by
  simp only [Nat.pow_two,Nat.mul_add,Nat.add_mul,Nat.mul_comm y x,Nat.mul_assoc]
  omega

/-- Finite Cauchy-Schwarz, with no division and including the empty list. -/
theorem cauchy (l : List Y) (f : Y → Nat) :
    (sumOn l f)^2 ≤ l.length * sumOn l (fun x => (f x)^2) := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have step := young_sum l f (f x)
    rw [sumOn_cons, sqadd, List.length_cons, Nat.succ_mul l.length, sumOn_cons,
        Nat.mul_add l.length]
    omega

/-- Exact, integer-scaled Markov inequality. -/
theorem markov (sample : List G) (f : G → Nat) (threshold : Nat) :
    (sample.filter (fun g => decide (threshold ≤ f g))).length * threshold ≤
    sumOn sample f := by
  induction sample with
  | nil => simp
  | cons g gl ih =>
    by_cases h : threshold ≤ f g
    · simp [h,Nat.succ_mul];omega
    · simp [h];omega

variable [DecidableEq P]
abbrev Fiber (P : Type) := List (List P × Nat)

def mass (F : Fiber P) : Nat := sumOn F Prod.snd
def hits (F : Fiber P) (p : P) : Nat :=
  sumOn F (fun a => if p ∈ a.1 then a.2 else 0)

/-- If no positive-mass representative avoids S, all mass is counted
by the single-position marginals over S. -/
theorem union_bound (F : Fiber P) (S : List P)
    (miss : ¬∃ a ∈ F, 0 < a.2 ∧ apart a.1 S) :
    mass F ≤ sumOn S (hits F) := by
  induction F with
  | nil => exact Nat.zero_le _
  | cons a F ih =>
    have t : mass F ≤ sumOn S (hits F) := by
      apply ih
      intro hx
      obtain ⟨b,hb,hp,ha⟩ := hx
      exact miss ⟨b,List.mem_cons_of_mem _ hb,hp,ha⟩
    let f := fun p : P => if p ∈ a.1 then a.2 else 0
    have step : a.2 ≤ sumOn S f := by
      by_cases pos : 0 < a.2
      · have some : ∃ p ∈ S, p ∈ a.1 := by
          apply Classical.byContradiction
          intro h
          exact miss ⟨a,List.mem_cons_self,pos,fun p hp hs => h ⟨p,hs,hp⟩⟩
        obtain ⟨p,hs,hp⟩ := some
        simpa [f,hp] using sumOn_one f hs
      · omega
    have eq : hits (a::F) = fun p => f p + hits F p := by
      funext p
      simp only [hits,sumOn_cons,f]
    rw [eq,sumOn_add]
    change a.2 + mass F ≤ _
    exact Nat.add_le_add step t

/-- Only one-sided deviations are charged. The sum is over all letters,
not over forbidden sets. -/
def varLetters (alphabet : List P) (mean : P → Nat) (F : Fiber P) :=
    sumOn alphabet (fun p => (hits F p - mean p)^2)

private theorem dev_sum (S : List P) (F : Fiber P) (mean : P → Nat) (b : Nat)
    (small : ∀ p, mean p ≤ b) :
    sumOn S (hits F) ≤ S.length * b + sumOn S (fun p => hits F p - mean p) := by
  induction S with
  | nil => simp
  | cons p l ih =>
    rw [sumOn_cons,List.length_cons,Nat.succ_mul l.length,sumOn_cons]
    have := small p
    omega

/-- Local case of the simultaneous exclusion criterion. No equality
between the stated centers and arithmetic means is required. -/
theorem simultaneous (alphabet : List P) (nd : alphabet.Nodup)
    (mean : P → Nat) (b c r : Nat) (F : Fiber P)
    (support : ∀ a ∈ F, a.1 ⊆ alphabet)
    (small : ∀ p, mean p ≤ b)
    (good : 2*((c - mass F)^2 + r * varLetters alphabet mean F) < (c-r*b)^2)
    (excluded : List P) (length : excluded.length ≤ r) :
    ∃ a ∈ F, 0 < a.2 ∧ apart a.1 excluded := by
  let S := alphabet.filter (fun p => decide (p ∈ excluded))
  have sub : S ⊆ excluded :=
    fun _ h => of_decide_eq_true (List.mem_filter.mp h).2
  have len : S.length ≤ r :=
    Nat.le_trans ((nd.sublist List.filter_sublist).length_le_of_subset sub) length
  apply Classical.byContradiction
  intro no
  have miss : ¬∃ a ∈ F, 0 < a.2 ∧ apart a.1 S := by
    rintro ⟨a,ha,hp,h⟩
    exact no ⟨a,ha,hp,fun p hm he => h p hm (List.mem_filter.mpr
      ⟨support _ ha hm,decide_eq_true he⟩)⟩
  let d := fun p => hits F p - mean p
  let x := c - mass F
  let y := sumOn S d
  have card : S.length * b ≤ r*b := Nat.mul_le_mul_right _ len
  have lo : c-r*b ≤ x+y := by
    have bound := Nat.le_trans (union_bound F S miss) (dev_sum S F mean b small)
    change mass F ≤ S.length * b + y at bound
    unfold x
    omega
  have hy : y^2 ≤ r * varLetters alphabet mean F := by
    apply Nat.le_trans (cauchy S d)
    exact Nat.mul_le_mul len (sumOn_filter alphabet _ _)
  have hi : (c-r*b)^2 ≤ 2*((c-mass F)^2 + r * varLetters alphabet mean F) := by
    apply Nat.le_trans (Nat.pow_le_pow_left lo 2)
    rw [sqadd]
    change x^2 + 2*x*y + y^2 ≤ 2*(x^2 + r * varLetters alphabet mean F)
    have := young x y
    omega
  exact Nat.not_lt_of_ge hi good

/-- Exceptional sets from second moments. When c > r*b, divide the
integer estimate by |sample| * (c-r*b)^2 to obtain a proportion bound.
After clearing denominators c models 1, mean p models alpha_p, and b
models a uniform upper bound for the alpha_p. -/
theorem exclusion_estimate (alphabet : List P) (nd : alphabet.Nodup)
    (sample : List G) (mean : P → Nat) (b c r : Nat)
    (F : G → Fiber P) (support : ∀ g, ∀ a ∈ F g, a.1 ⊆ alphabet)
    (small : ∀ p, mean p ≤ b) :
    ∃ bad : List G, bad.Sublist sample ∧
      bad.length * (c - r*b)^2 ≤
        2 * (sumOn sample (fun g => (c-mass (F g))^2) +
              r * sumOn sample (fun g => varLetters alphabet mean (F g))) ∧
      ∀ g ∈ sample, g ∉ bad → ∀ S : List P, S.length ≤ r →
        ∃ a ∈ F g, 0 < a.2 ∧ apart a.1 S := by
  let energy (g : G) := 2*((c - mass (F g))^2 + r*varLetters alphabet mean (F g))
  let t := (c-r*b)^2
  let bad := sample.filter (fun g => decide (t ≤ energy g))
  refine ⟨bad,List.filter_sublist,?_,?_⟩
  · have h := markov sample energy t
    unfold energy at h
    rw [sumOn_smul sample 2, sumOn_add, sumOn_smul sample r] at h
    exact h
  · intro g hg hn S hs
    have low : energy g < t :=
      Nat.lt_of_not_ge (fun ge => hn (List.mem_filter.mpr ⟨hg,decide_eq_true ge⟩))
    exact simultaneous alphabet nd mean b c r (F g) (support g) small low S hs

/-- Specialization to the exact Rich hypothesis used by robust_transfer
in Kernel.lean. The arithmetic realization of every word and the size
of the energy sums are the remaining analytic inputs. -/
theorem rich_from_moments [Mul G] (E : Setting P G) (l : Nat)
    (alphabet : List P) (nd : alphabet.Nodup)
    (sample : List G) (exhaust : ∀ g, g ∈ sample)
    (mean : P → Nat) (b c r : Nat) (room : 3*(E.k+1) ≤ r)
    (F : G → Fiber P) (support : ∀ g, ∀ a ∈ F g, a.1 ⊆ alphabet)
    (valid : ∀ g, ∀ a ∈ F g, 0 < a.2 → Rep E g l E.bound a.1)
    (small : ∀ p, mean p ≤ b) :
    ∃ bad : List G, bad.Sublist sample ∧
      bad.length * (c - r*b)^2 ≤
        2 * (sumOn sample (fun g => (c-mass (F g))^2) +
              r * sumOn sample (fun g => varLetters alphabet mean (F g))) ∧
      ∀ g, g ∉ bad → Rich E g l := by
  obtain ⟨bad,sub,h,cover⟩ :=
    exclusion_estimate alphabet nd sample mean b c r F support small
  refine ⟨bad,sub,h,?_⟩
  intro g hg S hs
  obtain ⟨a,ha,hp,hx⟩ := cover g (exhaust g) hg S (Nat.le_trans hs room)
  exact ⟨a.1,valid g a ha hp,hx⟩


/-! Lemma 6, finite translation. Start with one fixed weighted list of
auxiliary words, filter by the target condition at each translate g,
and charge the mass of words failing an arbitrary admissibility test.
Specialize keep to avoidance of the specified prime. -/
variable [Mul G] [DecidableEq G] (E : Setting P G)

def translated (target : List G) (F : Fiber P) (g : G) : Fiber P :=
  F.filter (fun a => decide (g * E.eval (vec a.1) ∈ target))

def loss (keep : List P → Bool) (F : Fiber P) : Nat :=
  sumOn F (fun a => if keep a.1 then 0 else a.2)

omit [DecidableEq P] in
private theorem loss_eq (keep : List P → Bool) (F : Fiber P)
    (miss : ¬∃ a ∈ F, 0 < a.2 ∧ keep a.1 = true) :
    loss keep F = mass F := by
  induction F with
  | nil => rfl
  | cons a F ih =>
    have t : loss keep F = mass F := by
      apply ih
      rintro ⟨b,hb,hp,hk⟩
      exact miss ⟨b,List.mem_cons_of_mem _ hb,hp,hk⟩
    change (if keep a.1 then 0 else a.2) + loss keep F = a.2 + mass F
    rw [t]
    cases h : keep a.1
    · rfl
    · have he : a.2 = 0 := by
        by_cases e : a.2 = 0
        · exact e
        · exact False.elim (miss ⟨a,List.mem_cons_self,by omega,h⟩)
      simp [he]

private theorem loss_sum (target sample : List G) (distinct : sample.Nodup)
    (F : Fiber P) (keep : List P → Bool) :
    sumOn sample (fun g => loss keep (translated E target F g)) ≤
      target.length * loss keep F := by
  induction F with
  | nil =>
    have eq (s : List G) : sumOn s (fun g => loss keep (translated E target [] g)) = 0 := by
      induction s with
      | nil => rfl
      | cons g s ih => rw [sumOn_cons,ih];rfl
    rw [eq]; exact Nat.zero_le _
  | cons a F ih =>
    let w := if keep a.1 then 0 else a.2
    let x := E.eval (vec a.1)
    have h : sumOn sample (fun g => indicator target (g*x)) ≤ target.length := by
      have eq (s : List G) : sumOn s (fun g => indicator target (g*x)) =
          SmoothRelations.total s (fun g => indicator target (g*x)) := by
        induction s with
        | nil => rfl
        | cons g s ih => rw [sumOn_cons,ih,SmoothRelations.total]
      rw [eq]
      exact shifted_count E sample target x distinct
    have eq : (fun g => loss keep (translated E target (a::F) g)) =
        fun g => w * indicator target (g*x) + loss keep (translated E target F g) := by
      funext g
      by_cases good : g*E.eval (vec a.1) ∈ target <;>
        simp [translated,loss,x,w,indicator,good]
    rw [eq,sumOn_add,sumOn_smul]
    change _ ≤ target.length * (w + loss keep F)
    rw [Nat.mul_add target.length,Nat.mul_comm target.length w]
    exact Nat.add_le_add (Nat.mul_le_mul_left _ h) ih

private theorem loss_criterion (c m : Nat) :
    c^2 ≤ (c-m)^2 + (2*c)*m := by
  by_cases h : m ≤ c
  · have eq := sqadd (c-m) m
    rw [Nat.sub_add_cancel h] at eq
    have repl : 2*c*m = 2*(c-m)*m + 2*(m*m) := by
      conv => lhs;rw [← Nat.sub_add_cancel h]
      rw [Nat.mul_add,Nat.add_mul,Nat.mul_assoc 2 m]
    rw [repl]
    rw [Nat.pow_two m] at eq
    omega
  · have le := Nat.mul_le_mul_left c (show c ≤ m by omega)
    rw [Nat.pow_two c,Nat.mul_assoc 2 c m]
    omega

/-- For weighted auxiliary words, deviation of the unfiltered mass and
total forbidden mass control all failed translations. The latter is
charged only in proportion to the size of the target. For a common
denominator c > 0 equal to target density times total word mass, division
by sample.length * c^2 gives the normalized variance term plus twice the
forbidden fraction. -/
theorem translation_estimate (target sample : List G) (distinct : sample.Nodup)
    (exhaust : ∀ g, g ∈ sample)
    (F : Fiber P) (c : Nat) (keep : List P → Bool) :
    ∃ bad : List G, bad.Sublist sample ∧
        bad.length * c^2 ≤
          sumOn sample (fun g => (c - mass (translated E target F g))^2) +
          (2*c)*(target.length * loss keep F) ∧
      ∀ g, g ∉ bad → ∃ a ∈ F, 0 < a.2 ∧ keep a.1 = true ∧
                         g * E.eval (vec a.1) ∈ target := by
  let energy (g : G) := (c - mass (translated E target F g))^2 +
                         (2*c)*loss keep (translated E target F g)
  let bad := sample.filter (fun g => decide (c^2 ≤ energy g))
  refine ⟨bad,List.filter_sublist,?_,?_⟩
  · have h := markov sample energy (c^2)
    unfold energy at h
    rw [sumOn_add, sumOn_smul sample (2*c)] at h
    exact Nat.le_trans h (Nat.add_le_add (Nat.le_refl _)
        (Nat.mul_le_mul_left _ (loss_sum E target sample distinct F keep)))
  · intro g hg
    have low : ¬ c^2 ≤ energy g :=
      fun ge => hg (List.mem_filter.mpr ⟨exhaust g,decide_eq_true ge⟩)
    apply Classical.byContradiction
    intro miss
    apply low
    have absent : ¬∃ a ∈ translated E target F g, 0 < a.2 ∧ keep a.1 = true := by
      rintro ⟨a,ha,hp,hk⟩
      have ⟨m,hit⟩ := List.mem_filter.mp ha
      exact miss ⟨a,m,hp,hk,of_decide_eq_true hit⟩
    unfold energy
    rw [loss_eq _ _ absent]
    exact loss_criterion _ _


/-- A plan for a residue family. Every stated local inequality concerns
finite integer masses. Calculating or estimating them for the actual
prime products is separate from the following transfer. -/
structure PlanBounds (sample : List G) (l height r budget : Nat)
    (allowed : List P → Prop) where
  alphabet : List P
  nd : alphabet.Nodup
  F : G → Fiber P
  support : ∀ g, ∀ a ∈ F g, a.1 ⊆ alphabet
  valid : ∀ g, ∀ a ∈ F g, 0 < a.2 → Rep E g l height a.1 ∧ allowed a.1
  mean : P → Nat
  b : Nat
  c : Nat
  small : ∀ p, mean p ≤ b
  energy : 2 * (sumOn sample (fun g => (c-mass (F g))^2) +
              r * sumOn sample (fun g => varLetters alphabet mean (F g))) <
              (budget+1)*(c-r*b)^2

omit [DecidableEq G] in
theorem plan_cover {sample : List G} (exhaust : ∀ g, g ∈ sample)
    {l height r budget : Nat} {allowed : List P → Prop}
    (plan : PlanBounds E sample l height r budget allowed) :
    ∃ bad : List G, bad.length ≤ budget ∧
      ∀ g, g ∉ bad → ∀ A : List P, A.length ≤ r →
        ∃ w, Rep E g l height w ∧ allowed w ∧ apart w A := by
  obtain ⟨bad,_,bound,good⟩ :=
    exclusion_estimate plan.alphabet plan.nd sample plan.mean plan.b plan.c r
        plan.F plan.support plan.small
  have le : bad.length ≤ budget := by
    by_cases small : bad.length ≤ budget
    · exact small
    · have h := Nat.mul_le_mul_right ((plan.c-r*plan.b)^2)
         (show budget+1 ≤ bad.length by omega)
      exact False.elim (Nat.not_lt_of_ge (Nat.le_trans h bound) plan.energy)
  refine ⟨bad,le,?_⟩
  intro g hg A hA
  obtain ⟨a,ha,hp,hx⟩ := good g (exhaust g) hg A hA
  obtain ⟨hr,hok⟩ := plan.valid _ _ ha hp
  exact ⟨a.1,hr,hok,hx⟩

/-- Boolean filter for a prescribed exclusion (possibly empty). -/
def avoids (exclude w : List P) : Bool := w.all (fun p => decide (p ∉ exclude))

structure TranslationBounds (sample : List G) (l height threshold budget : Nat)
    (aux : List P → Prop) where
  F : Fiber P
  valid : ∀ a ∈ F, 0 < a.2 → Rep E (E.eval (vec a.1)) l height a.1 ∧ aux a.1
  center : List G → Nat
  energy : ∀ target : List G, target.Nodup → threshold ≤ target.length →
    ∀ exclude : List P, exclude.length ≤ 1 →
      let c := center target
      sumOn sample (fun g => (c - mass (translated E target F g))^2) +
      (2*c)*(target.length * loss (avoids exclude) F) < (budget+1)*c^2

theorem translation_cover {sample : List G} (exhaust : ∀ g, g ∈ sample)
    (distinct : sample.Nodup) {l height threshold budget : Nat}
    {aux : List P → Prop} (plan : TranslationBounds E sample l height threshold budget aux)
    (target : List G) (nd : target.Nodup) (large : threshold ≤ target.length) :
    ∃ ws : List P → List G,
      (∀ a : List P, a.length ≤ 1 → (ws a).length ≤ budget) ∧
      ∀ g (exclude : List P), g ∉ ws exclude → exclude.length ≤ 1 →
        ∃ (v : G) (w : List P), Rep E v l height w ∧ aux w ∧
          apart w exclude ∧ g*v ∈ target := by
  let c := plan.center target
  have cover (a : List P) := translation_estimate E target sample distinct exhaust plan.F c (avoids a)
  refine ⟨fun a => Classical.choose (cover a), ?_, ?_⟩
  · intro l hl
    have le := (Classical.choose_spec (cover l)).2.1
    have lt := Nat.lt_of_le_of_lt le (plan.energy target nd large l hl)
    apply Nat.le_of_lt_succ
    apply Nat.lt_of_mul_lt_mul_right lt
  · intro g ex hn _
    obtain ⟨a,ha,hp,keep,hit⟩ := (Classical.choose_spec (cover ex)).2.2 g hn
    obtain ⟨rep,ok⟩ := plan.valid a ha hp
    refine ⟨_,_,rep,ok,?_,hit⟩
    intro p hm
    have hk := List.all_eq_true.mp keep p hm
    simpa using hk

/-- The full finite implication from mass data and short paths to the
two versions of the integer kernel equality. No coverage set or
translated-error list remains to be provided as input. -/
theorem kernel_from_moments {A : Type} (name : A → P)
    (plan : Plans E) (main aux : List P → Prop)
    (disjoint : ∀ x w, main x → aux w → apart x w)
    (sample : List G) (distinct : sample.Nodup) (exhaust : ∀ g, g ∈ sample)
    (xerr yerr₀ yerr₁ threshold werr : Nat)
    (xPlan : PlanBounds E sample plan.mainLength plan.mainHeight 1 xerr main)
    (yPlan₀ : PlanBounds E sample E.k E.bound (3*(E.k+1)) yerr₀ (fun _ => True))
    (yPlan₁ : PlanBounds E sample (E.k+1) E.bound (3*(E.k+1)) yerr₁ (fun _ => True))
    (wPlan : TranslationBounds E sample plan.extraLength plan.extraHeight threshold werr aux)
    (omega : List G) (distinctΩ : omega.Nodup)
    (allowed : ∀ g ∈ omega, E.allowed g)
    (density : threshold + yerr₀ + yerr₁ ≤ omega.length)
    (n : Nat) (hn : 1 ≤ n) (paths : G → List A)
    (reach : ∀ g, E.eval (vec ((paths g).map name)) = g)
    (short : ∀ g, (paths g).length ≤ n)
    (height : ∀ a, E.size (name a) * (plan.mainHeight * plan.extraHeight) ≤ E.bound)
    (room : 3*n*(2*xerr + 2*werr) < sample.length)
    (requested : List A) (x : Vec P) (hx : Supported name requested x) :
    (Generated E x ↔ E.eval x = E.unit) ∧
    (Full E E.allowed x ↔ E.eval x = E.unit) := by
  obtain ⟨xs,ex,goodX⟩ := plan_cover E exhaust xPlan
  obtain ⟨ys₀,ey₀,goodY₀⟩ := plan_cover E exhaust yPlan₀
  obtain ⟨ys₁,ey₁,goodY₁⟩ := plan_cover E exhaust yPlan₁
  refine robust_transfer E name plan main aux disjoint xs ys₀ ys₁ goodX ?_ ?_
    threshold werr (translation_cover E exhaust distinct wPlan) omega distinctΩ allowed
    (by omega) sample distinct n hn paths reach short height ?_ requested x hx
  · intro g hg l hl
    obtain ⟨w,rep,_,apart⟩ := goodY₀ g hg l hl
    exact ⟨w,rep,apart⟩
  · intro g hg l hl
    obtain ⟨w,rep,_,apart⟩ := goodY₁ g hg l hl
    exact ⟨w,rep,apart⟩
  · exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left (3*n) (by omega)) room

#print axioms plan_cover
#print axioms translation_cover
#print axioms kernel_from_moments

#print axioms cauchy
#print axioms markov
#print axioms union_bound
#print axioms simultaneous
#print axioms exclusion_estimate
#print axioms rich_from_moments
#print axioms translation_estimate
end SmoothMixing

