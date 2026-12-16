import Rank
import Minor

/-!
Preprint III, Lemma 6. A positive column rank gain furnishes a short
integer dependence, from the input rank and row norm bounds alone.
The proof constructs a square minor on a sublist of actual integer
columns. The row type needs no decidable equality or chosen enumeration.
-/

namespace RankMinor
open RationalRank

variable {ι : Type}

/-- Regard an integer column as a rational column. -/
def lift (c : ι → Int) : ι → Rat := fun i => (c i : Rat)

/-- If a block increases the rank, at least one of its columns
lies outside the original column span. -/
theorem rank_fresh (T A : List (ι → Int))
    (inc : rank (T.map lift) < rank (T.map lift ++ A.map lift)) :
    ∃ a ∈ A, ¬ Span (T.map lift) (lift a) := by
  apply Classical.byContradiction
  intro hn
  apply Nat.not_le_of_lt inc
  apply rank_le (t := basis (T.map lift))
  intro c hc
  rcases List.mem_append.mp hc with left | right
  · exact (basis_spec _).2.2 c left
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp right
  have h : Span (T.map lift) (lift a) :=
    Classical.byContradiction (fun bad => hn ⟨a,ha,bad⟩)
  exact h.substitute (basis_spec _).2.2

private def dotQ (z : List (ι × Int)) (a : ι → Rat) : Rat :=
  (z.map (fun p => (p.2 : Rat) * a p.1)).sum

private theorem dotQ_add (z : List (ι × Int)) (a b : ι → Rat) :
    dotQ z (fun i => a i + b i) = dotQ z a + dotQ z b := by
  induction z with
  | nil => simp [dotQ, Rat.zero_add]
  | cons p z ih =>
    simp only [dotQ, List.map_cons, List.sum_cons, Rat.mul_add] at ih ⊢
    rw [ih, Rat.add_assoc, Rat.add_left_comm ((p.2 : Rat) * b p.1),
      ← Rat.add_assoc]

private theorem dotQ_smul (z : List (ι × Int)) (c : Rat) (a : ι → Rat) :
    dotQ z (fun i => c * a i) = c * dotQ z a := by
  induction z with
  | nil => simp [dotQ, Rat.mul_zero]
  | cons p z ih =>
    simp only [dotQ, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih, Rat.mul_add, ← Rat.mul_assoc, Rat.mul_comm (p.2 : Rat) c,
      Rat.mul_assoc]

private theorem dotQ_lift (z : List (ι × Int)) (a : ι → Int) :
    dotQ z (lift a) = (dot z a : Rat) := by
  induction z with
  | nil => simp [dotQ, dot]
  | cons p z ih =>
    simp only [dotQ, lift, dot, List.map_cons, List.sum_cons,
      Rat.intCast_add, Rat.intCast_mul] at ih ⊢
    rw [ih]

private theorem dotQ_zero (z : List (ι × Int)) : dotQ z (fun _ => 0) = 0 := by
  induction z with
  | nil => rfl
  | cons p z ih =>
    change (p.2 : Rat) * 0 + dotQ z (fun _ => 0) = 0
    rw [Rat.mul_zero, Rat.zero_add, ih]

private theorem dotQ_span {z : List (ι × Int)} {T : List (ι → Int)} {x : ι → Rat}
    (null : ∀ b ∈ T, dot z b = 0)
    (hx : Span (T.map lift) x) : dotQ z x = 0 := by
  induction hx with
  | gen hm =>
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hm
    rw [dotQ_lift, null a ha, Rat.intCast_zero]
  | zero => exact dotQ_zero z
  | add _ _ h₁ h₂ =>
    rw [dotQ_add, h₁,h₂,Rat.zero_add]
  | smul a _ h =>
    rw [dotQ_smul,h,Rat.mul_zero]

/-- Passing through a rational span does not lose the exact integer vanishing. -/
theorem dot_span {z : List (ι × Int)} {T : List (ι → Int)} {a : ι → Int}
    (null : ∀ b ∈ T, dot z b = 0)
    (ha : Span (T.map lift) (lift a)) : dot z a = 0 := by
  have h := dotQ_span null ha
  rw [dotQ_lift, ← Rat.intCast_zero] at h
  exact Rat.intCast_inj.mp h

/-- A row expansion, when the row varies, is an element of the
rational span of its source columns. -/
private theorem expansion_span (T : List (ι → Int))
    (f : (ι → Int) → List (ι → Int) → Int) :
    Span (T.map lift) (lift (fun i => expand (fun c rest => c i * f c rest) T)) := by
  induction T generalizing f with
  | nil =>
    have eq : lift (fun _ : ι => 0) = (fun _ => 0) := by funext i; exact Rat.intCast_zero
    simp only [expand, eq]
    exact .zero
  | cons a t ih =>
    have tail := ih (fun c rest => f c (a :: rest))
    have top : Span ((a :: t).map lift) (lift a) := .gen List.mem_cons_self
    have low := tail.mono (t := (a :: t).map lift)
        (fun _ hm => List.mem_cons_of_mem _ hm)
    have h := Span.add (Span.smul ((f a t : Int) : Rat) top) (Span.smul (-1) low)
    apply Eq.mp _ h
    apply congrArg (Span ((a :: t).map lift))
    funext i
    simp only [lift, expand, Rat.intCast_sub, Rat.intCast_mul,
      Rat.neg_mul, Rat.one_mul, Rat.sub_eq_add_neg, Rat.mul_comm (a i : Rat)]

/-- If every possible next row gave a singular minor, expansion along
that row would express the new column as a rational combination of the
old ones. This is the only step choosing a row by contradiction. -/
theorem extend_minor {T : List (ι → Int)} {rows : List ι} {a : ι → Int}
    (nz : det rows T ≠ 0) (fresh : ¬ Span (T.map lift) (lift a)) :
    ∃ i : ι, det (i :: rows) (a :: T) ≠ 0 := by
  apply Classical.byContradiction
  intro hn
  have he (i : ι) : a i * det rows T =
      expand (fun c rest => c i * det rows (a :: rest)) T := by
    have hz : det (i :: rows) (a :: T) = 0 :=
      Classical.byContradiction (fun h => hn ⟨i,h⟩)
    rw [det_cons,expand] at hz
    exact Int.sub_eq_zero.mp hz
  have inv : (det rows T : Rat) ≠ 0 := by
    intro eq
    exact nz (Rat.intCast_inj.mp (eq.trans Rat.intCast_zero.symm))
  apply fresh
  have h := expansion_span T (fun _ rest => det rows (a :: rest))
  have sol := Span.smul (det rows T : Rat)⁻¹ h
  apply Eq.mp _ sol
  apply congrArg (Span (T.map lift))
  funext i
  change (det rows T : Rat)⁻¹ *
    ((expand (fun c rest => c i * det rows (a :: rest)) T : Int) : Rat) = (a i : Rat)
  rw [← he, Rat.intCast_mul, Rat.mul_comm (a i : Rat),
      ← Rat.mul_assoc, Rat.inv_mul_cancel _ inv, Rat.one_mul]

/-- Select independent columns and matching pivot rows simultaneously.
The reverse list reflects the order of the independence test. -/
private theorem pivots (T : List (ι → Int)) :
    ∃ (C : List (ι → Int)) (rows : List ι), C.Sublist T ∧
        rows.length = C.length ∧ det rows C ≠ 0 ∧
        Independent [] (C.map lift).reverse ∧
        ∀ b ∈ T, Span (C.map lift) (lift b) := by
  induction T with
  | nil => exact ⟨[],[],.slnil,rfl,by rw [det_nil];decide,.nil,by simp⟩
  | cons a t ih =>
    obtain ⟨C,rows,sub,len,nz,hi,hs⟩ := ih
    by_cases h : Span (C.map lift) (lift a)
    · refine ⟨C,rows,sub.cons a,len,nz,hi,?_⟩
      intro b hb
      rcases List.mem_cons.mp hb with eq | ht
      · rw [eq]; exact h
      · exact hs b ht
    · obtain ⟨i,hz⟩ := extend_minor nz h
      refine ⟨a :: C,i :: rows,sub.cons_cons a,by simp [len],hz,?_,?_⟩
      · rw [List.map_cons,List.reverse_cons]
        exact hi.join (s := C.map lift) (by simp)
          (fun _ hx => List.mem_reverse.mp hx) (.cons h .nil)
      · intro b hb
        rcases List.mem_cons.mp hb with eq | ht
        · rw [eq]; exact .gen List.mem_cons_self
        · exact (hs b ht).mono (fun _ hx => List.mem_cons_of_mem _ hx)

/-- The pivot minor realizes the rational rank of the full integer table. -/
theorem pivot_minor (T : List (ι → Int)) :
    ∃ (C : List (ι → Int)) (rows : List ι), C.Sublist T ∧
        rows.length = C.length ∧ det rows C ≠ 0 ∧
        C.length = rank (T.map lift) ∧
        ∀ b ∈ T, Span (C.map lift) (lift b) := by
  obtain ⟨C,rows,sub,len,nz,hi,hs⟩ := pivots T
  refine ⟨C,rows,sub,len,nz,?_,hs⟩
  have lo : (C.map lift).reverse.length ≤ rank (T.map lift) := by
    apply le_rank hi
    intro x hx
    exact .gen ((sub.map lift).subset (List.mem_reverse.mp hx))
  have up : rank (T.map lift) ≤ (C.map lift).length := by
    apply rank_le
    intro x hx
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hx
    exact hs b hb
  simp only [List.length_reverse, List.length_map] at lo up
  exact Nat.le_antisymm lo up

private theorem sum_sublist {l r : List Nat} (h : l.Sublist r) : l.sum ≤ r.sum := by
  induction h with
  | slnil => exact Nat.le_refl _
  | cons _ _ ih => rw [List.sum_cons];omega
  | cons_cons _ _ ih => rw [List.sum_cons,List.sum_cons];omega

/-- Lemma 6, the short integral dependency. The weights on at most
rank(T)+1 observations annihilate every column of T and give a nonzero
integer on the additional column. This is an existence theorem, independent
of a machine model for pivot computation. -/
theorem small_witness (T : List (ι → Int)) (a : ι → Int) (H : Nat)
    (bound : ∀ i, (T.map (fun c => (c i).natAbs)).sum ≤ H)
    (fresh : ¬ Span (T.map lift) (lift a)) :
    ∃ z : List (ι × Int), z.length = rank (T.map lift) + 1 ∧
      (∀ p ∈ z, p.2.natAbs ≤ H^rank (T.map lift)) ∧
      (∀ b ∈ T, dot z b = 0) ∧ dot z a ≠ 0 := by
  obtain ⟨C,rows,sub,len,nz,rk,hs⟩ := pivot_minor T
  obtain ⟨i,hi⟩ := extend_minor nz (fun h => fresh (h.mono (sub.map lift).subset))
  have hb (j : ι) : (C.map (fun c => (c j).natAbs)).sum ≤ H :=
    Nat.le_trans (sum_sublist (sub.map (fun c => (c j).natAbs))) (bound j)
  obtain ⟨z,sz,wt,eval⟩ := cofactors (i :: rows) C H (by simp [len]) hb
  have null (b) (h : b ∈ C) : dot z b = 0 := by
    rw [eval,det_repeat _ h]
  rw [rk] at wt
  refine ⟨z,?_,wt,fun b h => dot_span null (hs b h),?_⟩
  · rw [sz,List.length_cons,len,rk]
  · rw [eval]
    exact hi

#print axioms rank_fresh
#print axioms dot_span
#print axioms extend_minor
#print axioms pivot_minor
#print axioms small_witness
end RankMinor

