import Radical

/-!
Preprint IV, Lemma 2. A proof with a suffix gcd in place of abstract
live markers. Only laws of the natural scalar action and an annihilating
integer are needed. We use the usual divisor definition of primality.
-/

namespace ScalarCover
open Radical

def IsPrime (p : Nat) : Prop := 1 < p ∧ ∀ d : Nat, d ∣ p → d = 1 ∨ d = p

theorem has_prime (n : Nat) (hn : 1 < n) :
    ∃ p, IsPrime p ∧ p ∣ n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : IsPrime n
    · exact ⟨n,h,Nat.dvd_refl _⟩
    have hex : ∃ k, k ∣ n ∧ k ≠ 1 ∧ k ≠ n := by
      apply Classical.byContradiction
      intro hx
      apply h
      refine ⟨hn, ?_⟩
      intro k hk
      by_cases h1 : k = 1
      · exact Or.inl h1
      exact Or.inr (Classical.byContradiction fun h2 => hx ⟨k,hk,h1,h2⟩)
    obtain ⟨k,hk,h1,h2⟩ := hex
    have lo := Nat.pos_of_dvd_of_pos hk (Nat.lt_trans (by decide : 0 < 1) hn)
    have hi := Nat.le_of_dvd (by omega) hk
    obtain ⟨p,hp,hd⟩ := ih k (by omega) (by omega)
    exact ⟨p,hp,Nat.dvd_trans hd hk⟩

/-- A common power promotes coverage of the support to full divisibility. -/
theorem power_cover (E h V : Nat) (hh : 0 < h) (size : h < 2^E)
    (cover : ∀ p, IsPrime p → p ∣ h → p ∣ V) : h ∣ V^E := by
  induction E generalizing h with
  | zero => simp at size; omega
  | succ E ih =>
    by_cases h1 : h = 1
    · simp [h1]
    obtain ⟨p,hp,hd⟩ := has_prime h (by omega)
    have hv := cover p hp hd
    obtain ⟨z, rfl⟩ := hd
    have hp2 := hp.1
    have hz : z > 0 := by
      by_cases he : z = 0
      · simp [he] at hh
      omega
    rw [Nat.pow_succ] at size
    have cmp := Nat.mul_le_mul_right z hp2
    have hsmall : z < 2^E := by omega
    have cov : ∀ r, IsPrime r → r ∣ z → r ∣ V :=
      fun r hr hzr => cover r hr (Nat.dvd_trans hzr (Nat.dvd_mul_left _ _))
    rw [Nat.pow_succ, Nat.mul_comm (V^E)]
    exact Nat.mul_dvd_mul hv (ih z hz hsmall cov)

variable {α ι : Type}

/-- Elementary laws of ordinary scalar multiplication.
No order mask, support list or selection result is a field. -/
structure Action (α : Type) [Add α] [Zero α] where
  sm : Nat → α → α
  one : ∀ x, sm 1 x = x
  mul : ∀ a b x, sm (a*b) x = sm a (sm b x)
  add : ∀ a b x, sm (a+b) x = sm a x + sm b x
  zero : ∀ a, sm a 0 = 0
  right : ∀ x : α, x + 0 = x

variable [Add α] [Zero α] (A : Action α)

theorem multiple {a b : Nat} {x : α}
    (hd : a ∣ b) (ha : A.sm a x = 0) : A.sm b x = 0 := by
  obtain ⟨k,rfl⟩ := hd
  rw [Nat.mul_comm,A.mul,ha,A.zero]

theorem gcd_kills {x : α} {a b : Nat}
    (ha : A.sm a x = 0) (hb : A.sm b x = 0) : A.sm (a.gcd b) x = 0 := by
  induction a,b using Nat.gcd.induction with
  | H0 b => simpa only [Nat.gcd_zero_left] using hb
  | H1 a b _ ih =>
    rw [Nat.gcd_rec]
    apply ih _ ha
    have hm := multiple A (Nat.dvd_mul_right a (b/a)) ha
    have h := hb
    calc
      A.sm (b%a) x = A.sm (b%a) x + A.sm (a*(b/a)) x := by rw [hm,A.right]
      _ = A.sm b x := by rw [← A.add,Nat.mod_add_div]
      _ = 0 := h

def weight (W : ι → Nat) (l : List ι) : Nat := (l.map W).prod

theorem weight_append (W : ι → Nat) (l r : List ι) :
    weight W (l ++ r) = weight W l * weight W r := by
  simp [weight, List.prod_append]

def act (W : ι → Nat) (i : ι) := A.sm (W i)

theorem eval_run (W : ι → Nat) (l : List ι) (x : α) :
    run (act A W) l x = A.sm (weight W l) x := by
  induction l with
  | nil => simpa [run,weight] using (A.one x).symm
  | cons i l ih =>
    change A.sm (W i) (run (act A W) l x) = _
    rw [ih,← A.mul]
    simp [weight]

theorem commute (W : ι → Nat) : Commute (act A W) := by
  intro i j x
  unfold act
  rw [← A.mul,← A.mul,Nat.mul_comm]

/-- Positions where the right-to-left gcd grows. The selector never has to
compute this list or to know the exponent h. The input t is the product
of the scalars attached to all later leaves. -/
def useful (h : Nat) (W : ι → Nat) : Plan ι → Nat → List ι
  | .leaf i, t => if h.gcd (W i * t) = h.gcd t then [] else [i]
  | .node l r, t => useful h W l (weight W r.items * t) ++ useful h W r t

theorem useful_sublist (h : Nat) (W : ι → Nat) (tree : Plan ι) (t : Nat) :
    (useful h W tree t).Sublist tree.items := by
  induction tree generalizing t with
  | leaf i =>
    rw [useful, Plan.items]
    split
    · exact List.nil_sublist _
    · exact List.Sublist.refl _
  | node l r ihl ihr =>
    rw [useful, Plan.items]
    exact List.Sublist.append (ihl _) (ihr _)

theorem useful_bound {h : Nat} (hh : 0 < h) (W : ι → Nat) (tree : Plan ι) (t : Nat) :
    2^(useful h W tree t).length * h.gcd t ≤ h.gcd (weight W tree.items * t) := by
  induction tree generalizing t with
  | leaf i =>
    have step := Nat.gcd_dvd_gcd_of_dvd_right h (Nat.dvd_mul_left t (W i))
    have pos := Nat.gcd_pos_of_pos_left (W i * t) hh
    simp only [useful, Plan.items, weight, List.map_cons, List.map_nil,
        List.prod_cons, List.prod_nil, Nat.mul_one]
    split
    next eq => simp [eq]
    next ne =>
      obtain ⟨k,hk⟩ := step
      have hk2 : 2 ≤ k := by
        by_cases e : k = 0
        · rw [e,Nat.mul_zero] at hk; omega
        by_cases e : k = 1
        · rw [e,Nat.mul_one] at hk; contradiction
        omega
      simp only [List.length_cons,List.length_nil]
      calc
        2 * h.gcd t ≤ k * h.gcd t := Nat.mul_le_mul_right _ hk2
        _ = _ := by rw [Nat.mul_comm k,hk]
  | node l r ihl ihr =>
    rw [useful, Plan.items, List.length_append, Nat.pow_add, weight_append,
        Nat.mul_assoc,Nat.mul_assoc]
    exact Nat.le_trans (Nat.mul_le_mul_left _ (ihr t)) (ihl _)

/-- If a suffix has already been applied, every selected index is a strict
gcd increase. In particular this remains true at the right subtree, where
some earlier selected factors may additionally have been applied. -/
theorem selected_useful [DecidableEq α] {h : Nat} (all : ∀ x, A.sm h x = 0)
    (W : ι → Nat) (tree : Plan ι) (t : Nat) (y : α)
    (kill : run (act A W) tree.items (A.sm t y) = 0) :
    (select (act A W) 0 tree (A.sm t y)).Sublist (useful h W tree t) := by
  induction tree generalizing t y with
  | leaf i =>
    have killed : A.sm (W i * t) y = 0 := by
      rw [eval_run] at kill
      simpa only [Plan.items,weight,List.map_cons,List.map_nil,List.prod_cons,
         List.prod_nil,Nat.mul_one,A.mul] using kill
    by_cases hz : A.sm t y = 0
    · simp [select,hz]
    have changeGcd : h.gcd (W i * t) ≠ h.gcd t := by
      intro eq
      have g := gcd_kills A (all y) killed
      rw [eq] at g
      exact hz (multiple A (Nat.gcd_dvd_right h t) g)
    simp [select,hz,useful,changeGcd]
  | node l r ihl ihr =>
    by_cases hz : A.sm t y = 0
    · simp [select,hz]
    rw [Plan.items,run_append] at kill
    let a := select (act A W) 0 l (run (act A W) r.items (A.sm t y))
    have left : a.Sublist (useful h W l (weight W r.items * t)) := by
      unfold a
      rw [eval_run A W r.items,← A.mul] at kill ⊢
      exact ihl _ _ kill
    have rightKill : run (act A W) r.items (run (act A W) a (A.sm t y)) = 0 := by
      rw [run_comm (commute A W)]
      exact select_kills (commute A W) 0 l _ kill
    have right : (select (act A W) 0 r (run (act A W) a (A.sm t y))).Sublist
        (useful h W r t) := by
      rw [eval_run A W a, ← A.mul, Nat.mul_comm (weight W a), A.mul] at rightKill ⊢
      exact ihr _ _ rightKill
    rw [select,ite_eq_right hz,useful]
    exact List.Sublist.append left right


theorem weight_pow (V : ι → Nat) (E : Nat) (is : List ι) :
    weight (fun i => (V i)^E) is = (weight V is)^E := by
  induction is with
  | nil => simp [weight]
  | cons i l ih =>
    change (V i)^E * weight (fun j => (V j)^E) l = (V i * weight V l)^E
    rw [ih,Nat.mul_pow]

theorem weight_dvd (V : ι → Nat) {l r : List ι} (h : l.Sublist r) :
    weight V l ∣ weight V r := by
  induction h with
  | slnil => exact Nat.dvd_refl _
  | @cons l r a h ih =>
    exact Nat.dvd_trans ih (Nat.dvd_mul_left (weight V r) (V a))
  | @cons_cons l r a h ih =>
    exact Nat.mul_dvd_mul (Nat.dvd_refl (V a)) ih

/-- Lemma 2 in a slightly stronger form. All point-dependent selections are
sublists of one short list and their unpowered products divide its product.
Primality is expressed by the elementary divisor predicate above. -/
theorem scalar_selection [DecidableEq α] (h E : Nat) (V : ι → Nat)
    (tree : Plan ι) (positive : 0 < h) (size : h < 2^E)
    (annihilator : ∀ x, A.sm h x = 0)
    (cover : ∀ p, IsPrime p → p ∣ h → p ∣ weight V tree.items) :
    ∃ commonList : List ι, commonList.Sublist tree.items ∧
      commonList.length < E ∧
      ∀ x, let l := select (act A (fun i => (V i)^E)) 0 tree x
           l.Sublist commonList ∧ weight V l ∣ weight V commonList ∧
           A.sm ((weight V l)^E) x = 0 := by
  let W := fun i => (V i)^E
  have full : h ∣ weight W tree.items := by
    unfold W
    rw [weight_pow]
    exact power_cover E h _ positive size cover
  refine ⟨useful h W tree 1, useful_sublist _ _ _ _,?_,?_⟩
  · have hb := useful_bound positive W tree 1
    rw [Nat.gcd_one_right, Nat.mul_one, Nat.mul_one,Nat.gcd_eq_left full] at hb
    apply Nat.lt_of_not_ge
    intro ge
    have low := Nat.pow_le_pow_right (by decide : 0 < 2) ge
    exact Nat.not_lt_of_ge (Nat.le_trans low hb) size
  · intro x
    have kill : run (act A W) tree.items x = 0 := by
      rw [eval_run]
      exact multiple A full (annihilator x)
    have sub := selected_useful A annihilator W tree 1 x (by rw [A.one];exact kill)
    rw [A.one] at sub
    have result := select_kills (commute A W) 0 tree x kill
    rw [eval_run] at result
    refine ⟨sub,weight_dvd _ sub,?_⟩
    rw [← weight_pow]
    exact result

/-- Transfer to one fixed annihilator after the same list of decisions
has been obtained on the two sides. There is no cover hypothesis on B. -/
theorem partner_annihilator {β : Type} [Add β] [Zero β] [DecidableEq β]
    (B : Action β) (V : ι → Nat) (E : Nat) (l : List ι)
    (tree : Plan ι) (y : β)
    (initial : run (act B (fun i => (V i)^E)) tree.items y = 0)
    (trace : (select (act B (fun i => (V i)^E)) 0 tree y).Sublist l) :
    B.sm ((weight V l)^E) y = 0 := by
  have h := select_kills (commute B _) 0 tree y initial
  rw [eval_run,weight_pow] at h
  have sub := weight_dvd V trace
  obtain ⟨k,hk⟩ := sub
  apply multiple B _ h
  rw [hk,Nat.mul_pow]
  exact Nat.dvd_mul_right _ _

#print axioms power_cover
#print axioms selected_useful
#print axioms scalar_selection
#print axioms partner_annihilator
end ScalarCover

