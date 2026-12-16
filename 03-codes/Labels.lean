import Data
import Rank

/-!
Preprint III, Section 2. Restricting the span to surviving occurrences
kills the deleted color columns. Reading off one coefficient per vertex
then gives the rational vector labels for the cube argument.
-/

namespace CappedCertificate
open RationalRank

variable {n m : Nat}

private theorem rearrange (a b c d : Rat) :
    (a+b)+(c+d) = (a+c)+(b+d) := by
  rw [← Rat.add_assoc, Rat.add_assoc a b c, Rat.add_comm b c,
    ← Rat.add_assoc, Rat.add_assoc (a+c)]

theorem label_of_span {E : Edges n m} {neg : Obs E → Bool}
    {S : List (Fin n)} {u : Obs E → Rat}
    (hu : Span (auxCols E ++ S.map (signedCol E neg)) u) :
    ∃ f : Fin m → Rat, ∀ e : Obs E, e.color ∉ S →
      u e = f (ends e).1 + f (ends e).2 := by
  induction hu with
  | gen hx =>
    rcases List.mem_append.mp hx with hm | hs
    · obtain ⟨v, _, rfl⟩ := List.mem_map.mp hm
      exact ⟨ind v,fun _ _ => rfl⟩
    · obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hs
      refine ⟨fun _ => 0, ?_⟩
      intro e he
      have ne : e.color ≠ i := fun h => he (h.symm ▸ hi)
      simp [signedCol,ne,Rat.zero_add]
  | zero =>
    exact ⟨fun _ => 0, fun _ _ => (Rat.zero_add 0).symm⟩
  | add _ _ h₁ h₂ =>
    obtain ⟨f, hf⟩ := h₁
    obtain ⟨g, hg⟩ := h₂
    refine ⟨fun v => f v + g v,?_⟩
    intro e he
    dsimp only
    rw [hf e he, hg e he]
    exact rearrange _ _ _ _
  | smul a _ h =>
    obtain ⟨f, hf⟩ := h
    refine ⟨fun v => a * f v,?_⟩
    intro e he
    dsimp only
    rw [hf e he, Rat.mul_add]

/-- Every surviving edge changes exactly its own coordinate.
The two signs on parallel occurrences may be different in the input. -/
theorem surviving_labels (E : Edges n m) (neg : Obs E → Bool)
    (S : List (Fin n)) (K : Nat)
    (hs : ∀ i, Span (auxCols E ++ S.map (signedCol E neg)) (signedCol E neg i)) :
    ∃ x : Fin m → Fin n → Rat,
      (∀ j e, e ∈ keep E S K j → ∀ i, i ≠ j → x e.1 i + x e.2 i = 0) ∧
      (∀ j e, e ∈ keep E S K j →
        x e.1 j + x e.2 j = 1 ∨ x e.1 j + x e.2 j = -1) := by
  have lab (i : Fin n) := label_of_span (hs i)
  let x (v : Fin m) (i : Fin n) : Rat := Classical.choose (lab i) v
  have spec (i : Fin n) (e : Obs E) (he : e.color ∉ S) :
      x (ends e).1 i + x (ends e).2 i = signedCol E neg i e :=
    (Classical.choose_spec (lab i) e he).symm
  refine ⟨x,?_,?_⟩
  · intro j e he i hne
    obtain ⟨hn,l,rfl⟩ := keep_member he
    rw [spec i ⟨j,l⟩ hn]
    simp [signedCol,Ne.symm hne]
  · intro j e he
    obtain ⟨hn,l,rfl⟩ := keep_member he
    rw [spec j ⟨j,l⟩ hn]
    cases h : neg ⟨j,l⟩ <;> simp [signedCol,h]

#print axioms surviving_labels
end CappedCertificate
