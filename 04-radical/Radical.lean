import Std

/-!
The recursive selection in One-sided radical covers.

An item is an occurrence (for instance, a list index).  A marker may be a
prime dividing the ambient exponent.  The mask law records exactly how a
powered entry changes the live markers of a point.  It is an explicit
parameter, not an assertion about a particular group by Lean.
-/
namespace Radical

universe u v w
variable {ι : Type u} {α : Type v} {κ : Type w}

inductive Plan (ι : Type u) where
  | leaf (i : ι)
  | node (left right : Plan ι)

def Plan.items : Plan ι → List ι
  | .leaf i => [i]
  | .node l r => l.items ++ r.items

def run (act : ι → α → α) (is : List ι) (x : α) : α :=
  is.foldr act x

theorem run_append (act : ι → α → α) (l r : List ι) (x : α) :
    run act (l ++ r) x = run act l (run act r x) := by
  simp [run, List.foldr_append]

def Commute (act : ι → α → α) : Prop :=
  ∀ (i j : ι) (x : α), act i (act j x) = act j (act i x)

theorem step_run {act : ι → α → α} (hc : Commute act)
    (i : ι) (js : List ι) (x : α) :
    act i (run act js x) = run act js (act i x) := by
  induction js with
  | nil => rfl
  | cons j js ih =>
    change act i (act j (run act js x)) = act j (run act js (act i x))
    rw [hc i j, ih]

theorem run_comm {act : ι → α → α} (hc : Commute act)
    (is js : List ι) (x : α) :
    run act is (run act js x) = run act js (run act is x) := by
  induction is with
  | nil => rfl
  | cons i is ih =>
    change act i (run act is (run act js x)) = run act js (act i (run act is x))
    rw [ih, step_run hc]

def select [DecidableEq α] (act : ι → α → α) (zero : α) : Plan ι → α → List ι
  | .leaf i, x => if x = zero then [] else [i]
  | .node l r, x =>
    if x = zero then []
    else
      let a := select act zero l (run act r.items x)
      a ++ select act zero r (run act a x)

theorem select_sublist [DecidableEq α] (act : ι → α → α)
    (zero : α) (tree : Plan ι) (x : α) :
    (select act zero tree x).Sublist tree.items := by
  induction tree generalizing x with
  | leaf i =>
    rw [select, Plan.items]
    split
    · exact List.nil_sublist _
    · exact List.Sublist.refl _
  | node l r ihl ihr =>
    rw [select, Plan.items]
    split
    · exact List.nil_sublist _
    · exact List.Sublist.append (ihl _) (ihr _)

/-- Every annihilated input remains annihilated by the extracted sublist. -/
theorem select_kills [DecidableEq α] {act : ι → α → α}
    (hc : Commute act) (zero : α) (tree : Plan ι) (x : α)
    (h : run act tree.items x = zero) :
    run act (select act zero tree x) x = zero := by
  induction tree generalizing x with
  | leaf i =>
    by_cases hz : x = zero
    · simp [select, hz, run]
    · simpa [select, hz, Plan.items] using h
  | node l r ihl ihr =>
    by_cases hz : x = zero
    · simp [select, hz, run]
    · simp only [Plan.items, run_append] at h
      let a := select act zero l (run act r.items x)
      have ha : run act a (run act r.items x) = zero :=
        ihl (run act r.items x) h
      have hb : run act r.items (run act a x) = zero :=
        (run_comm hc r.items a x).trans ha
      simp only [select, ite_eq_right hz, run_append]
      rw [run_comm hc]
      exact ihr (run act a x) hb

def lastFor (hit : ι → κ → Bool) (is : List ι) (p : κ) : Option ι :=
  is.reverse.find? (fun i => hit i p)

def common (hit : ι → κ → Bool) (is : List ι) (markers : List κ) : List ι :=
  markers.filterMap (lastFor hit is)

theorem common_length (hit : ι → κ → Bool) (is : List ι) (markers : List κ) :
    (common hit is markers).length ≤ markers.length :=
  List.length_filterMap_le _ _

def MaskLaw (act : ι → α → α) (hit : ι → κ → Bool)
    (live : α → κ → Prop) : Prop :=
  ∀ (i : ι) (x : α) (p : κ), live (act i x) p ↔ live x p ∧ hit i p = false

theorem live_run {act : ι → α → α} {hit : ι → κ → Bool} {live : α → κ → Prop}
    (hl : MaskLaw act hit live) (is : List ι) (x : α) (p : κ) :
    live (run act is x) p ↔ live x p ∧ lastFor hit is p = none := by
  induction is with
  | nil => simp [run, lastFor]
  | cons i is ih =>
    change live (act i (run act is x)) p ↔ _
    rw [hl, ih]
    simp [lastFor, List.find?_eq_none, and_left_comm, and_comm]

/-- Any selected leaf is the last occurrence of a marker live at input. -/
theorem selected_last [DecidableEq α] {act : ι → α → α}
    {hit : ι → κ → Bool} {live : α → κ → Prop} {zero : α}
    (hl : MaskLaw act hit live) (nz : ∀ x, x ≠ zero → ∃ p, live x p)
    (empty : ∀ p, ¬live zero p) (hc : Commute act)
    (tree : Plan ι) (x : α) (h : run act tree.items x = zero)
    (i : ι) (hi : i ∈ select act zero tree x) :
    ∃ p, live x p ∧ lastFor hit tree.items p = some i := by
  induction tree generalizing x with
  | leaf j =>
    by_cases hz : x = zero
    · simp [select, hz] at hi
    · have he : i = j := by simpa [select, hz] using hi
      subst i
      obtain ⟨p,hp⟩ := nz x hz
      change act j x = zero at h
      have ha : hit j p = true := by
        cases he : hit j p with
        | false =>
          have bad := (hl j x p).mpr ⟨hp,he⟩
          rw [h] at bad
          exact False.elim (empty p bad)
        | true => rfl
      exact ⟨p,hp,by simp [Plan.items,lastFor,ha]⟩
  | node l r ihl ihr =>
    by_cases hz : x = zero
    · simp [select, hz] at hi
    · simp only [Plan.items, run_append] at h
      let a := select act zero l (run act r.items x)
      have ha : run act a (run act r.items x) = zero :=
        select_kills hc zero l (run act r.items x) h
      have hb : run act r.items (run act a x) = zero :=
        (run_comm hc r.items a x).trans ha
      simp only [select, ite_eq_right hz, List.mem_append] at hi
      rcases hi with hi | hi
      · obtain ⟨p,hp,hs⟩ := ihl (run act r.items x) h hi
        obtain ⟨hx,hn⟩ := (live_run hl r.items x p).mp hp
        refine ⟨p,hx,?_⟩
        simp only [Plan.items,lastFor,List.reverse_append,List.find?_append]
        change (lastFor hit r.items p).or (lastFor hit l.items p) = some i
        rw [hn,hs]
        rfl
      · obtain ⟨p,hp,hs⟩ := ihr (run act a x) hb hi
        refine ⟨p,((live_run hl a x p).mp hp).1,?_⟩
        simp only [Plan.items,lastFor,List.reverse_append,List.find?_append]
        change (lastFor hit r.items p).or (lastFor hit l.items p) = some i
        rw [hs]
        rfl

/-- A single, input-independent list contains every selection. -/
theorem common_cover [DecidableEq α] {act : ι → α → α}
    {hit : ι → κ → Bool} {live : α → κ → Prop} {zero : α}
    (hl : MaskLaw act hit live) (nz : ∀ x, x ≠ zero → ∃ p, live x p)
    (empty : ∀ p, ¬live zero p) (hc : Commute act)
    (tree : Plan ι) (markers : List κ)
    (support : ∀ x p, live x p → p ∈ markers) :
    ∀ x, run act tree.items x = zero →
      ∀ i ∈ select act zero tree x, i ∈ common hit tree.items markers := by
  intro x h i hi
  obtain ⟨p,hp,hs⟩ := selected_last hl nz empty hc tree x h i hi
  exact List.mem_filterMap.mpr ⟨p,support x p hp,hs⟩

/-- Under coverage the full input is killed, and the algorithm returns a short
    annihilating sublist of indices, all from one fixed common set. -/
theorem radical_selection [DecidableEq α] {act : ι → α → α}
    {hit : ι → κ → Bool} {live : α → κ → Prop} {zero : α}
    (hl : MaskLaw act hit live) (nz : ∀ x, x ≠ zero → ∃ p, live x p)
    (empty : ∀ p, ¬live zero p) (hc : Commute act)
    (tree : Plan ι) (markers : List κ)
    (indices : tree.items.Nodup)
    (support : ∀ x p, live x p → p ∈ markers)
    (covered : ∀ p ∈ markers, ∃ i ∈ tree.items, hit i p = true)
    (x : α) :
    run act (select act zero tree x) x = zero ∧
      select act zero tree x ⊆ common hit tree.items markers ∧
      (select act zero tree x).length ≤ markers.length := by
  have h : run act tree.items x = zero := by
    by_cases hn : run act tree.items x = zero
    · exact hn
    obtain ⟨p,hp⟩ := nz _ hn
    obtain ⟨hx,hnone⟩ := (live_run hl tree.items x p).mp hp
    obtain ⟨i,hi,hy⟩ := covered p (support x p hx)
    have hmiss : ∀ j ∈ tree.items, ¬hit j p = true := by
      simpa [lastFor,List.find?_eq_none] using hnone
    exact False.elim (hmiss i hi hy)
  have sub : select act zero tree x ⊆ common hit tree.items markers := by
    intro i hi
    exact common_cover hl nz empty hc tree markers support x h i hi
  have nd := (select_sublist act zero tree x).nodup indices
  exact ⟨select_kills hc zero tree x h,sub,
    Nat.le_trans (nd.length_le_of_subset sub) (common_length hit tree.items markers)⟩

#print axioms Radical.select_sublist
#print axioms Radical.select_kills
#print axioms Radical.common_length
#print axioms Radical.selected_last
#print axioms Radical.common_cover
#print axioms Radical.radical_selection

end Radical
