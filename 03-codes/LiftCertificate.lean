import Extraction
import Lifts

/-!
Preprint III, Theorem 7. The rank estimate is applied to observed lift
indices and combined with the arithmetic part of Lemma 6. The auxiliary
columns here are the actual endpoint incidences. In particular no
assumption about the constant column or the unknown rank gain is needed.
-/
namespace CappedCertificate
open RationalRank CappedCube
variable {n m : Nat}

def occ (v w : Fin m) : Int := if v = w then 1 else 0

def integerCol (E : Edges n m) (v : Fin m) (i : Obs E) :=
  occ v (ends i).1 + occ v (ends i).2

def table (E : Edges n m) (C : List (Obs E → Int)) :=
  (List.finRange m).map (integerCol E) ++ C

theorem table_cast (E : Edges n m) (C : List (Obs E → Int)) :
    (table E C).map RankMinor.lift = auxCols E ++ C.map RankMinor.lift := by
  rw [table,List.map_append,List.map_map,auxCols]
  have eq : RankMinor.lift ∘ integerCol E = incidenceCol E := by
    funext v i
    have cast (w : Fin m) : (occ v w : Rat) = ind v w := by
      by_cases h : v = w <;> simp [h,occ,ind]
    simp only [Function.comp, RankMinor.lift, integerCol, incidenceCol, Rat.intCast_add,cast]
  rw [eq]

theorem colors_cast (E : Edges n m) (neg : Obs E → Bool) :
    (RankMinor.digits Obs.color neg).map RankMinor.lift = colorCols E neg := by
  rw [RankMinor.digits, List.map_map, colorCols]
  congr 1
  funext j i
  by_cases hc : i.color = j <;> cases hn : neg i <;>
    simp [Function.comp,RankMinor.lift,RankMinor.digit,RankMinor.tag,signedCol,hc,hn]

private theorem incidence_sum {E : Edges n m} (e : Obs E) (vs : List (Fin m)) (nd : vs.Nodup) :
    (vs.map (fun v => incidenceCol (m := m) E v e)).sum =
      (if (ends e).1 ∈ vs then (1:Rat) else 0) +
      (if (ends e).2 ∈ vs then (1:Rat) else 0) := by
  induction vs with
  | nil => simp [Rat.zero_add]
  | cons v vs ih =>
    obtain ⟨nm,nd⟩ := List.nodup_cons.mp nd
    rw [List.map_cons,List.sum_cons,ih nd,incidenceCol]
    have swap (a b c d : Rat) : a+b+(c+d) = a+c+(b+d) := by
      rw [← Rat.add_assoc,Rat.add_assoc a b c,Rat.add_comm b c,← Rat.add_assoc,
        Rat.add_assoc (a+c)]
    have single (w : Fin m) :
        ind v w + (if w ∈ vs then (1:Rat) else 0) =
        if w ∈ v::vs then 1 else 0 := by
      by_cases hw : v = w
      · subst w; simp [ind,nm,Rat.add_zero]
      · simp [ind,hw, Ne.symm hw,Rat.zero_add]
    rw [swap,single,single]

theorem constant_column (E : Edges n m) (C : List (Obs E → Int)) :
    Span ((table E C).map RankMinor.lift) (fun _ => 1) := by
  rw [table_cast]
  have aux (vs : List (Fin m)) : Span (auxCols E ++ C.map RankMinor.lift)
      (fun i => (vs.map (fun v => incidenceCol E v i)).sum) := by
    induction vs with
    | nil => exact .zero
    | cons v vs ih =>
      have gen : Span (auxCols E ++ C.map RankMinor.lift) (incidenceCol E v) :=
        .gen (List.mem_append_left _ (List.mem_map.mpr ⟨v,List.mem_finRange v,rfl⟩))
      simpa only [List.map_cons,List.sum_cons] using
        (Span.add gen ih)
  have eq : (fun i : Obs E =>
      ((1:Rat)+1)⁻¹ * ((List.finRange m).map (fun v => incidenceCol E v i)).sum) =
      fun _ => 1 := by
    funext i
    rw [incidence_sum i _ (List.nodup_finRange m)]
    simp only [List.mem_finRange, ↓reduceIte]
    exact Rat.inv_mul_cancel _ (by decide +kernel)
  rw [← eq]
  exact .smul _ (aux (List.finRange m))

/-- The arithmetic consequence of the strict inequality in Theorem 7,
for an input list of valid successful lift records. The row data (7) and
the norm bound are explicit. The conclusion includes a bounded integral
witness whose exponent satisfies the actual modular equation. -/
theorem lift_order {l : Fin n → List (LiftRow m)} {N U : Nat}
    {w : Fin n → Nat} {p : Fin m → Nat}
    (good : GoodLifts l N U w p)
    (C : List (Obs (liftEdges l) → Int)) (K r L H a : Nat) (size : C.length ≤ r)
    (hN : 1 < N) (cop : Nat.Coprime a N)
    (g : OrderCertificate.UnitMod N) (bs : List (OrderCertificate.UnitMod N))
    (obs : OrderCertificate.Observations (table (liftEdges l) C)
      (RankMinor.exponent Obs.color (fun _ => false) L)
      (OrderCertificate.UnitMod.fromCoprime a hN cop) g bs)
    (bd : ∀ i, ((table (liftEdges l) C).map (fun b => (b i).natAbs)).sum ≤ H)
    (hm : 2 ≤ H) (space : 2*(m+r+1)*H^(m+r+1) < L)
    (excess : 4*(r*K) + potential (ceilLog (2*K)) (2 * total m (fun v => blocks U (p v))) <
      4 * total n (fun j => min (l j).length K)) :
    ∃ z, RankMinor.Certificate (table (liftEdges l) C)
      Obs.color (fun _ => false) L H (m+r) a N z := by
  have main := lift_rank good (C.map RankMinor.lift) K r (by simpa using size)
  have pos : 0 < gain (liftEdges l) (fun _ => false) (C.map RankMinor.lift) := by
    by_cases hz : gain (liftEdges l) (fun _ => false) (C.map RankMinor.lift) = 0
    · rw [hz,Nat.add_zero] at main; omega
    · omega
  apply RankMinor.exponent_extraction _ _ _ _ _ _ _ hN g bs cop obs
    (constant_column _ _) _ bd hm space _
  · have lower (D : List (Obs (liftEdges l) → Rat)) : rank D ≤ D.length :=
      rank_le (fun _ h => .gen h)
    apply Nat.le_trans (lower _)
    simp only [table,List.length_map,List.length_append,List.length_finRange]
    omega
  · rw [table_cast,colors_cast]
    unfold gain at pos
    omega

#print axioms constant_column
#print axioms lift_order
end CappedCertificate
