import Scalar

/-!
Preprint IV, Equation (7) under its explicit no-split trace conditions.
After the paired runs agree on the list of selected positions, all partner
points are annihilated by one integer C^E with C ≤ 2^(E*W).
-/
namespace ScalarCover
open Radical

theorem weight_bound {ι : Type} {W : Nat} {V : ι → Nat}
    (l : List ι) (bd : ∀ i ∈ l, V i ≤ 2^W) :
    weight V l ≤ 2^(l.length*W) := by
  induction l with
  | nil => simp [weight]
  | cons i l ih =>
    rw [List.length_cons,Nat.succ_mul,Nat.add_comm, Nat.pow_add]
    exact Nat.mul_le_mul (bd i List.mem_cons_self)
      (ih (fun j hj => bd j (List.mem_cons_of_mem _ hj)))

variable {ι α β : Type} [Add α] [Zero α] [DecidableEq α]
    [Add β] [Zero β] [DecidableEq β]

/-- A common scalar for every matched pair, with the size bound on the
unpowered product. The equations for the coupled runs must be supplied
by the no-split geometric argument, not by the selector. -/
theorem common_transfer (A : Action α) (B : Action β)
    (h E W : Nat) (V : ι → Nat) (tree : Plan ι)
    (positive : 0 < h) (size : h < 2^E)
    (annihilator : ∀ x, A.sm h x = 0)
    (cover : ∀ p, IsPrime p → p ∣ h → p ∣ weight V tree.items)
    (bits : ∀ i ∈ tree.items, V i ≤ 2^W) :
    ∃ commonList : List ι, commonList.Sublist tree.items ∧
      commonList.length < E ∧ weight V commonList ≤ 2^(E*W) ∧
      ∀ (x : α) (y : β),
        run (act B (fun i => (V i)^E)) tree.items y = 0 →
        select (act B (fun i => (V i)^E)) 0 tree y =
          select (act A (fun i => (V i)^E)) 0 tree x →
        B.sm ((weight V commonList)^E) y = 0 := by
  obtain ⟨l,sub,short,sel⟩ :=
    scalar_selection A h E V tree positive size annihilator cover
  refine ⟨l,sub,short,?_,?_⟩
  · have st := weight_bound (V := V) (W := W) l (fun i hi => bits i (sub.subset hi))
    exact Nat.le_trans st (Nat.pow_le_pow_right (by decide)
      (Nat.mul_le_mul_right W (Nat.le_of_lt short)))
  · intro x y init trace
    exact partner_annihilator B V E l tree y init (by rw [trace]; exact (sel x).1)

#print axioms weight_bound
#print axioms common_transfer
end ScalarCover
