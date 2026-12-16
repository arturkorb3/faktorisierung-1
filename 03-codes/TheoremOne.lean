import Labels
import Graph

/-!
Preprint III, Theorem 1 (both inequalities), in exact integer form.

A row is one occurrence in the list of a color. Its sign is chosen by
'neg'. The auxiliary matrix is the incidence matrix and C is any finite
list of rational correction columns. RationalRank.rank is dimension
over the rationals (see rank_minimum and the exchange proof in Rank).
The potential in Cube is 2 P_t. The first result multiplies (3) by
four. The bipartite result multiplies its variant by two.

No labels, post-deletion bounds, cube capacities or ranks of unspecified
submatrices are required as hypotheses. Parallel occurrences are allowed.
An endpoint listed twice consumes two units, so loops are allowed under
this degree convention too. K can even be zero.
-/
namespace CappedCertificate
open CappedCube RationalRank

variable {n m : Nat}

/-- Equation (1), with the matrices built from the original observations. -/
noncomputable def gain (E : Edges n m) (neg : Obs E → Bool)
    (C : List (Obs E → Rat)) : Nat :=
  rank (auxCols E ++ C ++ colorCols E neg) - rank (auxCols E ++ C)

/-- Lemma 2 and the passage to labels, before deleting any row.
Only after the rank estimate are the lists shortened to length at most K. -/
theorem labelled_remainder (E : Edges n m) (neg : Obs E → Bool)
    (C : List (Obs E → Rat)) (K : Nat) :
    ∃ (S : List (Fin n)) (x : Fin m → Fin n → Rat),
      S.length ≤ rank C + gain E neg C ∧
      (∀ j e, e ∈ keep E S K j → ∀ i, i ≠ j → x e.1 i + x e.2 i = 0) ∧
      (∀ j e, e ∈ keep E S K j →
        x e.1 j + x e.2 j = 1 ∨ x e.1 j + x e.2 j = -1) := by
  obtain ⟨S,_,bound,span⟩ := select_colors (auxCols E) C (signedCol E neg)
  obtain ⟨x,hs,hu⟩ := surviving_labels E neg S K span
  exact ⟨S,x,bound,hs,hu⟩

/-- Theorem 1, equation (3), for the original signed multigraph.
The actual correction rank is used, which is the strongest choice of r. -/
theorem capped_rank (E : Edges n m) (neg : Obs E → Bool)
    (C : List (Obs E → Rat)) (c : Fin m → Nat) (K : Nat)
    (degrees : ∀ j v, degree (E j) v ≤ c v) :
    4 * score E K ≤ 4 * ((rank C + gain E neg C) * K)
      + potential (ceilLog (2*K)) (2 * total m c) := by
  obtain ⟨S,x,hs,labels,signs⟩ := labelled_remainder E neg C K
  have bound := graph_bound (keep E S K) c x K (ceilLog (2*K))
    (power_ceilLog _) (keep_length E S K)
    (fun j v => Nat.le_trans (keep_degree E S K j v) (degrees j v))
    labels signs
  have h₁ := deletion_cost E S K
  have h₂ := Nat.mul_le_mul_right K hs
  omega

/-- Theorem 1, the bipartite refinement. The supplied 2-coloring is
a witness to bipartiteness, independent of edge colors. -/
theorem capped_rank_bipartite (E : Edges n m) (neg : Obs E → Bool)
    (C : List (Obs E → Rat)) (c : Fin m → Nat) (K : Nat)
    (degrees : ∀ j v, degree (E j) v ≤ c v)
    (side : Fin m → Bool)
    (different : ∀ j e, e ∈ E j → side e.1 ≠ side e.2) :
    2 * score E K ≤ 2 * ((rank C + gain E neg C) * K)
      + potential (ceilLog K) (total m c) := by
  obtain ⟨S,x,hs,labels,signs⟩ := labelled_remainder E neg C K
  have hd : ∀ j e, e ∈ keep E S K j → side e.1 ≠ side e.2 := by
    intro j e he
    apply different j e
    unfold keep at he
    split at he
    · simp at he
    · exact List.mem_of_mem_take he
  have bound := bipartite_bound (keep E S K) c x K (ceilLog K)
    (power_ceilLog _) (keep_length E S K)
    (fun j v => Nat.le_trans (keep_degree E S K j v) (degrees j v))
    labels signs side hd
  have h₁ := deletion_cost E S K
  have h₂ := Nat.mul_le_mul_right K hs
  omega

/-- Operational form. A strict excess over any certified correction
rank bound and the potential forces more than d independent directions. -/
theorem score_forces_gain (E : Edges n m) (neg : Obs E → Bool)
    (C : List (Obs E → Rat)) (c : Fin m → Nat) (K r d : Nat)
    (degrees : ∀ j v, degree (E j) v ≤ c v) (hr : rank C ≤ r)
    (excess : 4 * ((r+d)*K) + potential (ceilLog (2*K)) (2 * total m c)
        < 4 * score E K) :
    d < gain E neg C := by
  have hh := capped_rank E neg C c K degrees
  apply Nat.lt_of_not_ge
  intro small
  have le := Nat.mul_le_mul_right K (Nat.add_le_add hr small)
  omega

#print axioms labelled_remainder
#print axioms capped_rank
#print axioms capped_rank_bipartite
#print axioms score_forces_gain

end CappedCertificate
