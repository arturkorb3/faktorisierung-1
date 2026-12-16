import TheoremOne

/-!
Preprint III, ordinary lifts in Section 4.1.
This file proves the rank inequality (10). It also proves the condition
for positive gain. The determinant construction of Lemma 6 and its running
time are separate questions. Each input record is a successful lift with
its index and its two distinct endpoint indices. We require only the two
divisibilities, not primality or maximality of the stripped part.
-/
namespace CappedCertificate
open CappedCube RationalRank

variable {m n : Nat}

abbrev LiftRow (m : Nat) := Nat × (Fin m × Fin m)

def uses (v : Fin m) (x : LiftRow m) : Bool := x.2.1 == v || x.2.2 == v

/-- Ceiling of the quotient for positive U and p. -/
def blocks (U p : Nat) : Nat := (U-1)/p + 1

theorem blocks_spec {U p : Nat} (hu : 0 < U) (hp : 0 < p) (b : Nat) :
    blocks U p ≤ b ↔ U ≤ b*p := by
  unfold blocks
  have eq := Nat.div_lt_iff_lt_mul (x := U-1) (y := b) hp
  omega

private theorem slot_injective {N p w i j : Nat}
    (hp : 0 < p) (cop : Nat.Coprime p N)
    (hi : p ∣ w+i*N) (hj : p ∣ w+j*N) (eq : i/p = j/p) :
    i=j := by
  have step (x y : Nat) (hx : p ∣ w+x*N) (hy : p ∣ w+y*N)
      (e : x/p = y/p) : x ≤ y := by
    have dd := Nat.dvd_sub hx hy
    rw [Nat.add_sub_add_left, ← Nat.sub_mul] at dd
    have dv := cop.dvd_of_dvd_mul_right dd
    have ax := Nat.mod_add_div x p
    have ay := Nat.mod_add_div y p
    rw [e] at ax
    have lt := Nat.mod_lt x hp
    by_cases h : x ≤ y
    · exact h
    · exact False.elim (Nat.not_dvd_of_pos_of_lt (by omega) (by omega) dv)
  exact Nat.le_antisymm (step i j hi hj eq) (step j i hj hi eq.symm)

theorem count_slots (l : List (LiftRow m)) {N p w U : Nat}
    (hp : 0 < p) (cop : Nat.Coprime p N)
    (nd : (l.map Prod.fst).Nodup)
    (record : ∀ a ∈ l, a.1 < U ∧ p ∣ w+a.1*N) :
    l.length ≤ blocks U p := by
  let f := fun a : LiftRow m => a.1/p
  have h : (l.map f).Nodup := by
    unfold List.Nodup at nd ⊢
    rw [List.pairwise_map] at nd ⊢
    exact nd.imp_of_mem (fun ha hb ne eq =>
      ne (slot_injective hp cop (record _ ha).2 (record _ hb).2 eq))
  have sub : l.map f ⊆ List.range (blocks U p) := by
    intro k hk
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hk
    have lt := (record a ha).1
    have bd := (blocks_spec (U := U) (by omega) hp (blocks U p)).mp (Nat.le_refl _)
    exact List.mem_range.mpr ((Nat.div_lt_iff_lt_mul hp).mpr (Nat.lt_of_lt_of_le lt bd))
  simpa only [List.length_map, List.length_range] using h.length_le_of_subset sub

theorem endpoints_count (l : List (LiftRow m)) (v : Fin m)
    (distinct : ∀ a ∈ l, a.2.1 ≠ a.2.2) :
    degree (l.map Prod.snd) v = (l.filter (uses v)).length := by
  induction l with
  | nil => simp [degree]
  | cons a l ih =>
    have tail := ih (fun b hb => distinct b (List.mem_cons_of_mem _ hb))
    have ne := distinct a List.mem_cons_self
    unfold degree at tail ⊢
    rw [List.map_cons]
    by_cases h : a.2.1 = v
    · have h' : a.2.2 ≠ v := fun eq => ne (h.trans eq.symm)
      simp [uses, h,h']
      omega
    · by_cases h' : a.2.2 = v
      · simp [uses, h,h']
        omega
      · simpa [List.filter_cons, uses, h,h'] using tail

def liftEdges (l : Fin n → List (LiftRow m)) : Edges n m :=
  fun j => (l j).map Prod.snd

/-- Observable arithmetic conditions satisfied by the ordinary lifts in (9). -/
structure GoodLifts (l : Fin n → List (LiftRow m)) (N U : Nat)
    (w : Fin n → Nat) (p : Fin m → Nat) : Prop where
  positive : ∀ v, 0 < p v
  coprime : ∀ v, Nat.Coprime (p v) N
  once : ∀ j, ((l j).map Prod.fst).Nodup
  distinct : ∀ j a, a ∈ l j → a.2.1 ≠ a.2.2
  hits : ∀ j a, a ∈ l j → a.1 < U ∧
    p a.2.1 ∣ w j + a.1*N ∧ p a.2.2 ∣ w j + a.1*N

theorem lift_capacity {l : Fin n → List (LiftRow m)} {N U : Nat}
    {w : Fin n → Nat} {p : Fin m → Nat}
    (good : GoodLifts l N U w p) (j : Fin n) (v : Fin m) :
    degree (liftEdges l j) v ≤ blocks U (p v) := by
  unfold liftEdges
  rw [endpoints_count (l j) v (good.distinct j)]
  apply count_slots (w := w j) _ (good.positive v) (good.coprime v)
  · exact (good.once j).sublist (List.filter_sublist.map Prod.fst)
  · intro a ha
    obtain ⟨mem, flag⟩ := List.mem_filter.mp ha
    obtain ⟨lt, left, right⟩ := good.hits j a mem
    refine ⟨lt,?_⟩
    simp [uses] at flag
    rcases flag with h | h
    · rw [← h]; exact left
    · rw [← h]; exact right

/-- Theorem 7, equation (10), multiplied through by 4 K.
The actual correction column count can be replaced by any upper bound. -/
theorem lift_rank {l : Fin n → List (LiftRow m)} {N U : Nat}
    {w : Fin n → Nat} {p : Fin m → Nat}
    (good : GoodLifts l N U w p)
    (C : List (Obs (liftEdges l) → Rat)) (K r : Nat) (size : C.length ≤ r) :
    4 * total n (fun j => min (l j).length K) ≤
      4 * ((r + gain (liftEdges l) (fun _ => false) C) * K)
      + potential (ceilLog (2*K)) (2 * total m (fun v => blocks U (p v))) := by
  have h := capped_rank (liftEdges l) (fun _ => false) C
    (fun v => blocks U (p v)) K (lift_capacity good)
  have lower : rank C ≤ C.length := rank_le (fun _ h => .gen h)
  have eq : score (liftEdges l) K = total n (fun j => min (l j).length K) := by
    simp [score,liftEdges]
  rw [eq] at h
  exact Nat.le_trans h (Nat.add_le_add_right
    (Nat.mul_le_mul_left 4 (Nat.mul_le_mul_right K
       (Nat.add_le_add_right (Nat.le_trans lower size) _))) _)

#print axioms blocks_spec
#print axioms lift_capacity
#print axioms lift_rank
end CappedCertificate
