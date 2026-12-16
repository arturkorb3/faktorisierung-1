import TheoremOne

/-!
Sharp correction charge from Section 2, evaluated *before* truncation.
Here submodularity is proved from the original definition of rational rank.
-/

namespace RationalRank

variable {ι : Type}

/-- A spanning list modulo D still spans modulo the larger base D+C. -/
theorem submodular (D C A : List (ι → Rat)) :
    rank (D ++ C ++ A) + rank D ≤ rank (D ++ C) + rank (D ++ A) := by
  obtain ⟨sel,_,_,he,hs⟩ := select_basis D id A
  simp only [List.map_id, id_eq] at he hs
  have step : rank (D ++ C ++ A) ≤ (basis (D ++ C) ++ sel).length := by
    have in_span : ∀ x ∈ D ++ C, Span (basis (D ++ C) ++ sel) x := by
      intro x hx
      exact ((basis_spec _).2.2 x hx).mono (fun _ hm => List.mem_append_left _ hm)
    apply rank_le
    intro x hx
    rcases List.mem_append.mp hx with hb | ha
    · exact in_span x hb
    · apply (hs x ha).substitute
      intro y hy
      rcases List.mem_append.mp hy with hd | hs'
      · exact in_span y (List.mem_append_left _ hd)
      · exact .gen (List.mem_append_right _ hs')
  rw [List.length_append] at step
  change rank (D ++ C ++ A) ≤ rank (D ++ C) + sel.length at step
  omega

noncomputable def charge (D C A : List (ι → Rat)) : Nat :=
  (rank (D ++ C) - rank D) - (rank (D ++ C ++ A) - rank (D ++ A))

theorem charge_spec (D C A : List (ι → Rat)) :
    charge D C A ≤ rank C ∧
    rank (D ++ A) - rank D =
    charge D C A + (rank (D ++ C ++ A) - rank (D ++ C)) := by
  have h := submodular D C A
  have h1 := rank_append_le D C
  have h2 : rank D ≤ rank (D ++ C) :=
    rank_mono (fun _ hx => List.mem_append_left _ hx)
  have h3 : rank (D ++ A) ≤ rank (D ++ C ++ A) := by
    apply rank_mono
    intro x hx
    simp only [List.mem_append] at hx ⊢
    grind
  have h4 : rank (D ++ C) ≤ rank (D ++ C ++ A) :=
    rank_mono (fun _ hx => List.mem_append_left _ hx)
  have h5 : rank D ≤ rank (D ++ A) :=
    rank_mono (fun _ hx => List.mem_append_left _ hx)
  unfold charge
  omega

end RationalRank

namespace CappedCertificate
open RationalRank CappedCube
variable {n m : Nat}

theorem exact_remainder (E : Edges n m) (neg : Obs E → Bool)
    (C : List (Obs E → Rat)) (K : Nat) :
    ∃ (S : List (Fin n)) (x : Fin m → Fin n → Rat),
      S.length = charge (auxCols E) C (colorCols E neg) + gain E neg C ∧
      (∀ j e, e ∈ keep E S K j → ∀ i, i ≠ j → x e.1 i + x e.2 i = 0) ∧
      (∀ j e, e ∈ keep E S K j →
        x e.1 j + x e.2 j = 1 ∨ x e.1 j + x e.2 j = -1) := by
  obtain ⟨S,_,_,bound,span⟩ :=
    select_basis (auxCols E) (signedCol E neg) (List.finRange n)
  obtain ⟨x,hs,hu⟩ := surviving_labels E neg S K (fun j => span j (List.mem_finRange j))
  refine ⟨S,x,?_,hs,hu⟩
  unfold gain
  rw [← (charge_spec (auxCols E) C (colorCols E neg)).2]
  unfold colorCols
  omega

theorem capped_rank_refined (E : Edges n m) (neg : Obs E → Bool)
    (C : List (Obs E → Rat)) (c : Fin m → Nat) (K : Nat)
    (degrees : ∀ j v, degree (E j) v ≤ c v) :
    4 * score E K ≤
      4 * ((charge (auxCols E) C (colorCols E neg) + gain E neg C) * K)
      + potential (ceilLog (2*K)) (2 * total m c) := by
  obtain ⟨S,x,hs,labels,signs⟩ := exact_remainder E neg C K
  have bound := graph_bound (keep E S K) c x K (ceilLog (2*K))
    (power_ceilLog _) (keep_length E S K)
    (fun j v => Nat.le_trans (keep_degree E S K j v) (degrees j v))
    labels signs
  have h := deletion_cost E S K
  rw [hs] at h
  omega

#print axioms RationalRank.submodular
#print axioms RationalRank.charge_spec
#print axioms capped_rank_refined

end CappedCertificate
