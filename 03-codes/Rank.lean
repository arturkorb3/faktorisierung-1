import Std

/-!
  Rational column rank and deletion of colors (Lemma 2 of the preprint).

  A column is a rational-valued function on an arbitrary row type. Repeated
  columns are allowed. We construct rank from an independent subfamily
  spanning all columns, and prove that its size is the minimum over *all*
  generating families, even those not contained in the original list.
  This proof uses only Lean's standard library.
-/

namespace RationalRank

variable {ι : Type}

/-- Finite rational linear combinations of columns. -/
inductive Span (s : List (ι → Rat)) : (ι → Rat) → Prop where
  | gen {x} (hx : x ∈ s) : Span s x
  | zero : Span s (fun _ => 0)
  | add {x y} (hx : Span s x) (hy : Span s y) : Span s (fun i => x i + y i)
  | smul (a : Rat) {x} (hx : Span s x) : Span s (fun i => a * x i)

variable {s t b l : List (ι → Rat)} {x y : ι → Rat}

theorem Span.substitute (hx : Span s x) (h : ∀ z ∈ s, Span t z) : Span t x := by
  induction hx with
  | gen hz => exact h _ hz
  | zero => exact .zero
  | add _ _ ih ig => exact .add ih ig
  | smul a _ ih => exact .smul a ih

theorem Span.mono (hx : Span s x) (h : s ⊆ t) : Span t x :=
  hx.substitute (fun _ hz => .gen (h hz))

/-- Separate the coefficient of an additional generator. -/
theorem Span.isolate (hx : Span (y :: s) x) :
    ∃ (a : Rat) (z : ι → Rat), Span s z ∧ ∀ i, x i = a * y i + z i := by
  induction hx with
  | gen hz =>
    rcases List.mem_cons.mp hz with heq | hm
    · subst_vars
      exact ⟨1, _, .zero, fun i => by simp [Rat.add_zero]⟩
    · exact ⟨0, _, .gen hm, fun i => by simp [Rat.zero_add]⟩
  | zero =>
    exact ⟨0, _, .zero, fun i => by simp [Rat.add_zero]⟩
  | add _ _ ih ig =>
    obtain ⟨a,u,hu,ea⟩ := ih
    obtain ⟨c,v,hv,ec⟩ := ig
    refine ⟨a+c, _, .add hu hv, ?_⟩
    intro i
    dsimp only
    rw [ea, ec, Rat.add_mul, Rat.add_assoc, Rat.add_assoc,
      Rat.add_left_comm (u i)]
  | smul c _ ih =>
    obtain ⟨a,u,hu,ea⟩ := ih
    refine ⟨c*a, _, .smul c hu, ?_⟩
    intro i
    dsimp only
    rw [ea, Rat.mul_add, Rat.mul_assoc]

theorem Span.exchange (hx : Span (y :: s) x) (hn : ¬ Span s x) :
    Span (x :: s) y := by
  obtain ⟨a,z,hz,e⟩ := hx.isolate
  have ha : a ≠ 0 := by
    intro h
    have eq : x = z := by
      funext i
      simpa [h, Rat.zero_add] using e i
    exact hn (eq.symm ▸ hz)
  have he : (fun i => a⁻¹ * (x i + (-1 : Rat) * z i)) = y := by
    funext i
    change a⁻¹ * (x i + (-1 : Rat) * z i) = y i
    rw [e, Rat.neg_mul, Rat.one_mul, Rat.add_assoc, Rat.add_neg_cancel,
        Rat.add_zero, ← Rat.mul_assoc, Rat.inv_mul_cancel a ha, Rat.one_mul]
  have h : Span (x :: s) (fun i => a⁻¹ * (x i + (-1 : Rat) * z i)) :=
    .smul a⁻¹ (.add (.gen List.mem_cons_self)
      (.smul (-1) (hz.mono (fun _ hm => List.mem_cons_of_mem _ hm))))
  exact he ▸ h

/-- If x needs some generator outside b, replace one generator of s by x. -/
theorem Span.replace (hx : Span (s ++ b) x) (hn : ¬ Span b x) :
    ∃ u : List (ι → Rat), u.length + 1 = s.length ∧
        ∀ z ∈ s ++ b, Span (u ++ x :: b) z := by
  induction s with
  | nil => exact False.elim (hn hx)
  | cons y s ih =>
    change Span (y :: s ++ b) x at hx
    by_cases h : Span (s ++ b) x
    · obtain ⟨u,hu,cover⟩ := ih h
      refine ⟨y :: u, by simp only [List.length_cons]; omega, ?_⟩
      intro z hz
      change z ∈ y :: (s ++ b) at hz
      rcases List.mem_cons.mp hz with eq | hm
      · exact .gen (by rw [eq]; exact List.mem_cons_self)
      · exact (cover z hm).mono (by
          change u ++ x :: b ⊆ y :: (u ++ x :: b)
          exact List.subset_cons_of_subset _ (fun _ hmem => hmem))
    · have hy : Span (x :: (s ++ b)) y := Span.exchange hx h
      have sub : x :: (s ++ b) ⊆ s ++ x :: b := by
        intro z hz
        simp only [List.mem_cons, List.mem_append] at hz ⊢
        grind
      refine ⟨s, rfl, ?_⟩
      intro z hz
      change z ∈ y :: (s ++ b) at hz
      rcases List.mem_cons.mp hz with eq | hm
      · rw [eq]
        exact hy.mono sub
      · exact .gen (sub (List.mem_cons_of_mem _ hm))

/-- Linear independence modulo a fixed list. Each new column must
    increase the span of the base columns and its predecessors. -/
inductive Independent : List (ι → Rat) → List (ι → Rat) → Prop where
  | nil {base} : Independent base []
  | cons {base f fs} (fresh : ¬ Span base f)
      (rest : Independent (f :: base) fs) : Independent base (f :: fs)

theorem Independent.no_mem (hi : Independent b l) (hx : x ∈ l) : x ∉ b := by
  induction hi with
  | nil => simp at hx
  | cons fresh rest ih =>
    rcases List.mem_cons.mp hx with eq | hm
    · subst x
      exact fun ha => fresh (.gen ha)
    · exact fun ha => ih hm (List.mem_cons_of_mem _ ha)

/-- Steinitz bound. Repeated exchange shortens the covering list. -/
theorem Independent.bound (hi : Independent b l)
    (hs : ∀ z ∈ l, Span (s ++ b) z) : l.length ≤ s.length := by
  induction hi generalizing s with
  | nil => exact Nat.zero_le _
  | @cons base f fs fresh _ ih =>
    obtain ⟨u,hu,cover⟩ := (hs f List.mem_cons_self).replace fresh
    have hle : fs.length ≤ u.length :=
      ih (fun z hz => (hs z (List.mem_cons_of_mem _ hz)).substitute cover)
    rw [List.length_cons]
    omega

theorem Independent.antitone (hi : Independent b l) (hs : s ⊆ b) :
    Independent s l := by
  induction hi generalizing s with
  | nil => exact .nil
  | cons fresh rest ih =>
    exact .cons (fun h => fresh (h.mono hs)) (ih (List.cons_subset_cons _ hs))

theorem Independent.join (hi : Independent b l)
    (hb : b ⊆ s) (hl : l ⊆ s) (ht : Independent s t) :
    Independent b (l ++ t) := by
  induction hi with
  | nil => exact ht.antitone hb
  | @cons base f fs fresh rest ih =>
    exact .cons fresh (ih
      (List.cons_subset.mpr ⟨hl List.mem_cons_self,hb⟩)
      (fun _ hx => hl (List.mem_cons_of_mem _ hx)))

/-- Greedy selection on an indexed list. Repeated indices are harmless. -/
theorem choose_independent {α : Type} (b : List (ι → Rat))
    (v : α → ι → Rat) (idx : List α) :
    ∃ sel : List α, sel ⊆ idx ∧ sel.Nodup ∧ Independent b (sel.map v) ∧
      ∀ j ∈ idx, Span (b ++ sel.map v) (v j) := by
  induction idx generalizing b with
  | nil => exact ⟨[], by simp, by simp, .nil, by simp⟩
  | cons a idx ih =>
    by_cases h : Span b (v a)
    · obtain ⟨sel,sub,nd,ind,sp⟩ := ih b
      refine ⟨sel,List.subset_cons_of_subset a sub,nd,ind,?_⟩
      intro j hj
      rcases List.mem_cons.mp hj with eq | hm
      · rw [eq]
        exact h.mono (fun _ hx => List.mem_append_left _ hx)
      · exact sp j hm
    · obtain ⟨sel,sub,nd,ind,sp⟩ := ih (v a :: b)
      have not_mem : a ∉ sel := by
        intro ha
        exact ind.no_mem (List.mem_map.mpr ⟨a,ha,rfl⟩) List.mem_cons_self
      refine ⟨a :: sel,List.cons_subset_cons _ sub,List.nodup_cons.mpr ⟨not_mem,nd⟩,?_,?_⟩
      · rw [List.map_cons]
        exact .cons h ind
      · rw [List.map_cons]
        intro j hj
        rcases List.mem_cons.mp hj with eq | hm
        · rw [eq]
          exact .gen (List.mem_append_right _ List.mem_cons_self)
        · apply (sp j hm).mono
          intro z hz
          simp only [List.mem_append, List.mem_cons] at hz ⊢
          grind

theorem exists_basis (s : List (ι → Rat)) :
    ∃ b : List (ι → Rat), b ⊆ s ∧ Independent [] b ∧ ∀ z ∈ s, Span b z := by
  obtain ⟨sel,sub,_,ind,sp⟩ := choose_independent [] id s
  exact ⟨sel, sub, by simpa using ind, by simpa using sp⟩

noncomputable def basis (s : List (ι → Rat)) : List (ι → Rat) :=
  Classical.choose (exists_basis s)

theorem basis_spec (s : List (ι → Rat)) :
    basis s ⊆ s ∧ Independent [] (basis s) ∧ ∀ z ∈ s, Span (basis s) z :=
  Classical.choose_spec (exists_basis s)

/-- Rational column rank, the size of an independent spanning sublist
    (up to order). The next two lemmas prove its minimum and maximum
    characterizations without relying on the chosen basis. -/
noncomputable def rank (s : List (ι → Rat)) : Nat := (basis s).length

theorem rank_le (hs : ∀ z ∈ s, Span t z) : rank s ≤ t.length := by
  unfold rank
  apply (basis_spec s).2.1.bound
  intro z hz
  rw [List.append_nil]
  exact hs z ((basis_spec s).1 hz)

theorem le_rank (hi : Independent [] b) (hs : ∀ z ∈ b, Span s z) :
    b.length ≤ rank s := by
  unfold rank
  apply hi.bound
  intro z hz
  rw [List.append_nil]
  exact (hs z hz).substitute (basis_spec s).2.2

theorem rank_minimum (s : List (ι → Rat)) :
    (∃ t : List (ι → Rat), t ⊆ s ∧ (∀ z ∈ s, Span t z) ∧ t.length = rank s) ∧
    ∀ t : List (ι → Rat), (∀ z ∈ s, Span t z) → rank s ≤ t.length :=
  ⟨⟨basis s,(basis_spec s).1,(basis_spec s).2.2,rfl⟩,fun _ h => rank_le h⟩

theorem rank_mono (h : s ⊆ t) : rank s ≤ rank t := by
  apply rank_le (t := basis t)
  exact fun z hz => (basis_spec t).2.2 z (h hz)

theorem rank_append_le (s t : List (ι → Rat)) :
    rank (s ++ t) ≤ rank s + rank t := by
  unfold rank
  rw [← List.length_append]
  apply rank_le
  intro z hz
  rcases List.mem_append.mp hz with hs | ht
  · exact ((basis_spec s).2.2 z hs).mono (fun _ hx => List.mem_append_left _ hx)
  · exact ((basis_spec t).2.2 z ht).mono (fun _ hx => List.mem_append_right _ hx)

/-- The selected indices are a basis modulo D. Their number is exactly
    the rank increment contributed by the entire color family. -/
theorem select_basis {α : Type} (D : List (ι → Rat)) (A : α → ι → Rat)
    (idx : List α) :
    ∃ sel : List α, sel ⊆ idx ∧ sel.Nodup ∧
      rank D + sel.length = rank (D ++ idx.map A) ∧
      ∀ j ∈ idx, Span (D ++ sel.map A) (A j) := by
  obtain ⟨sel,sub,nd,hi,sp⟩ := choose_independent D A idx
  refine ⟨sel,sub,nd,?_,sp⟩
  have eq : rank D + sel.length = (basis D ++ sel.map A).length := by
    rw [List.length_append, List.length_map]
    rfl
  rw [eq]
  apply Nat.le_antisymm
  · have join : Independent [] (basis D ++ sel.map A) :=
      (basis_spec D).2.1.join (by simp) (basis_spec D).1 hi
    apply le_rank join
    intro z hz
    rcases List.mem_append.mp hz with hb | hs
    · exact .gen (List.mem_append_left _ ((basis_spec D).1 hb))
    · obtain ⟨j,hj,hz⟩ := List.mem_map.mp hs
      exact .gen (List.mem_append_right _ (List.mem_map.mpr ⟨j,sub hj,hz⟩))
  · have transfer : ∀ z ∈ D ++ sel.map A, Span (basis D ++ sel.map A) z := by
      intro z hz
      rcases List.mem_append.mp hz with hd | hs
      · exact ((basis_spec D).2.2 z hd).mono (fun _ hx => List.mem_append_left _ hx)
      · exact .gen (List.mem_append_right _ hs)
    apply rank_le
    intro z hz
    rcases List.mem_append.mp hz with hd | hs
    · exact transfer z (List.mem_append_left _ hd)
    · obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hs
      exact (sp j hj).substitute transfer

/-- Deletion bound (Lemma 2). In an incidence table the selected
    columns vanish on every row whose color is not selected. -/
theorem select_colors {n : Nat} (D C : List (ι → Rat)) (A : Fin n → ι → Rat) :
    ∃ selected : List (Fin n), selected.Nodup ∧
      selected.length ≤ rank C +
        (rank (D ++ C ++ ((List.finRange n).map A)) - rank (D ++ C)) ∧
      ∀ j, Span (D ++ selected.map A) (A j) := by
  obtain ⟨selected,_,nd,he,sp⟩ := select_basis D A (List.finRange n)
  refine ⟨selected,nd,?_,fun j => sp j (List.mem_finRange j)⟩
  have ha := rank_append_le D C
  have hb : rank (D ++ ((List.finRange n).map A)) ≤
      rank (D ++ C ++ ((List.finRange n).map A)) := by
    apply rank_mono
    intro z hz
    simp only [List.mem_append] at hz ⊢
    grind
  omega

#print axioms RationalRank.Span.exchange
#print axioms RationalRank.Independent.bound
#print axioms RationalRank.rank_minimum
#print axioms RationalRank.select_basis
#print axioms RationalRank.select_colors

end RationalRank
