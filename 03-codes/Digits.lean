import Minor

/-!
Preprint III, Lemma 6, the signed digit argument.
The coefficients are arbitrary integers with absolute value strictly below L.
The index of the first power is one and repeated colors are allowed.
-/
namespace RankMinor
variable {ι : Type} {n : Nat}

def tag (neg : Bool) : Int := if neg then -1 else 1

def digit (color : ι → Fin n) (neg : ι → Bool) (j : Fin n) (i : ι) : Int :=
  if color i = j then tag (neg i) else 0

def digits (color : ι → Fin n) (neg : ι → Bool) : List (ι → Int) :=
  (List.finRange n).map (digit color neg)

def exponent (color : ι → Fin n) (neg : ι → Bool) (L : Nat) (i : ι) : Int :=
  tag (neg i) * (L : Int) ^ ((color i).val+1)

def pack (L : Nat) : List (ι → Int) → ι → Int
  | [], _ => 0
  | b::bs, i => b i + (L : Int) * pack L bs i

theorem pack_zero (L : Nat) (l : List (ι → Int)) (i : ι)
    (h : ∀ a ∈ l, a i = 0) : pack L l i = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [pack,h a List.mem_cons_self,ih (fun b hb => h b (List.mem_cons_of_mem _ hb))]
    simp

theorem pack_unit (L : Nat) (i : ι) (j : Fin n) (s : Int) (f : Fin n → ι → Int)
    (spec : ∀ v, f v i = if j = v then s else 0) :
    pack L ((List.finRange n).map f) i = s * (L : Int)^j.val := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    rw [List.finRange_succ, List.map_cons, List.map_map, pack]
    cases j using Fin.cases with
    | zero =>
      have hz : pack L ((List.finRange n).map (f ∘ Fin.succ)) i = 0 := by
        apply pack_zero
        intro a ha
        obtain ⟨k,_,rfl⟩ := List.mem_map.mp ha
        simp [spec, Ne.symm (Fin.succ_ne_zero k)]
      rw [hz, spec]
      simp
    | succ j =>
      have he := ih j (f ∘ Fin.succ) (by intro v; simp [spec])
      rw [he,spec]
      simp only [Fin.succ_ne_zero, ↓reduceIte,Int.zero_add,Fin.val_succ,Int.pow_succ]
      ac_rfl

theorem pack_exponent (color : ι → Fin n) (neg : ι → Bool) (L : Nat) :
    exponent color neg L = fun i => (L : Int) * pack L (digits color neg) i := by
  funext i
  have eq := pack_unit L i (color i) (tag (neg i)) (digit color neg) (fun _ => rfl)
  unfold exponent digits
  rw [eq,Int.pow_succ]
  ac_rfl

theorem dot_add (z : List (ι × Int)) (a b : ι → Int) :
    dot z (fun i => a i + b i) = dot z a + dot z b := by
  induction z with
  | nil => simp [dot]
  | cons p l ih =>
    change p.2*(a p.1 + b p.1) + dot l (fun i => a i + b i) =
      (p.2 * a p.1 + dot l a) + (p.2 * b p.1 + dot l b)
    rw [ih,Int.mul_add];omega

theorem dot_mul (z : List (ι × Int)) (x : Int) (a : ι → Int) :
    dot z (fun i => x * a i) = x * dot z a := by
  induction z with
  | nil => simp [dot]
  | cons p l ih =>
    unfold dot at *
    simp only [List.map_cons,List.sum_cons,ih,Int.mul_add]
    rw [Int.mul_left_comm]

theorem dot_one (z : List (ι × Int)) :
    dot z (fun _ => 1) = (z.map Prod.snd).sum := by simp [dot]

theorem small_digits (z : List (ι × Int)) (a : ι → Int) (M : Nat)
    (small : ∀ p ∈ z, p.2.natAbs ≤ M) (unit : ∀ i, (a i).natAbs ≤ 1) :
    (dot z a).natAbs ≤ z.length*M := by
  induction z with
  | nil => simp [dot]
  | cons p l ih =>
    have step := ih (fun q hq => small q (List.mem_cons_of_mem _ hq))
    have top := Nat.mul_le_mul (small p List.mem_cons_self) (unit p.1)
    rw [Nat.mul_one] at top
    change (p.2 * a p.1 + dot l a).natAbs ≤ (l.length+1)*M
    apply Nat.le_trans (Int.natAbs_add_le _ _)
    rw [Int.natAbs_mul,Nat.succ_mul,Nat.add_comm (l.length*M)]
    exact Nat.add_le_add top step

theorem pack_vanish {L : Nat} (pos : 0 < L)
    (z : List (ι × Int)) (xs : List (ι → Int))
    (small : ∀ a ∈ xs, (dot z a).natAbs < L) (zero : dot z (pack L xs) = 0) :
    ∀ a ∈ xs, dot z a = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have eq : dot z x + (L : Int) * dot z (pack L xs) = 0 := by
      rw [← dot_mul, ← dot_add]
      exact zero
    have d : (L : Int) ∣ dot z x := by
      refine ⟨-dot z (pack L xs), ?_⟩
      rw [Int.mul_neg];omega
    have e : dot z x = 0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs d
      (by have := small x List.mem_cons_self; omega)
    rw [e,Int.zero_add] at eq
    have rem := (Int.mul_eq_zero.mp eq).resolve_left (Int.ofNat_ne_zero.mpr (by omega))
    intro a ha
    rcases List.mem_cons.mp ha with h | h
    · exact h.symm ▸ e
    · exact ih (fun b hb => small b (List.mem_cons_of_mem _ hb)) rem a h

theorem column_small (color : ι → Fin n) (neg : ι → Bool)
    (a : ι → Int) (ha : a ∈ digits color neg) (i : ι) : (a i).natAbs ≤ 1 := by
  obtain ⟨j,_,rfl⟩ := List.mem_map.mp ha
  unfold digit tag
  split
  · split <;> decide
  · decide

theorem dot_bound (z : List (ι × Int)) (a : ι → Int) (M B : Nat)
    (small : ∀ p ∈ z, p.2.natAbs ≤ M) (unit : ∀ i, (a i).natAbs ≤ B) :
    (dot z a).natAbs ≤ z.length*M*B := by
  induction z with
  | nil => simp [dot]
  | cons p l ih =>
    have step := ih (fun q hq => small q (List.mem_cons_of_mem _ hq))
    have top := Nat.mul_le_mul (small p List.mem_cons_self) (unit p.1)
    change (p.2 * a p.1 + dot l a).natAbs ≤ (l.length+1)*M*B
    apply Nat.le_trans (Int.natAbs_add_le _ _)
    rw [Int.natAbs_mul,Nat.succ_mul,Nat.add_mul,Nat.add_comm (l.length*M*B)]
    exact Nat.add_le_add top step

/-- A nonzero color evaluation of a sufficiently small integer relation
gives a nonzero signed exponent, and its magnitude is below L^(n+1). -/
theorem signed_exponent (color : ι → Fin n) (neg : ι → Bool)
    (L M : Nat) (z : List (ι × Int)) (small : ∀ p ∈ z, p.2.natAbs ≤ M)
    (space : z.length*M < L) (nonzero : ∃ a ∈ digits color neg, dot z a ≠ 0) :
    dot z (exponent color neg L) ≠ 0 ∧
    (dot z (exponent color neg L)).natAbs < L^(n+1) := by
  have pos : 0 < L := by omega
  constructor
  · rw [pack_exponent, dot_mul]
    intro zero
    have rem := (Int.mul_eq_zero.mp zero).resolve_left (Int.ofNat_ne_zero.mpr (by omega))
    obtain ⟨a,ha,hne⟩ := nonzero
    apply hne
    exact pack_vanish pos z (digits color neg)
      (fun b hb => Nat.lt_of_le_of_lt (small_digits z b M small
        (column_small color neg b hb)) space) rem a ha
  · have card (i : ι) : (exponent color neg L i).natAbs ≤ L^n := by
      have tag1 : (tag (neg i)).natAbs = 1 := by unfold tag; split <;> decide
      rw [exponent, Int.natAbs_mul,tag1,Nat.one_mul,Int.natAbs_pow,Int.natAbs_natCast]
      exact Nat.pow_le_pow_right pos (color i).isLt
    have b := dot_bound z _ M _ small card
    rw [Nat.pow_succ, Nat.mul_comm (L^n)]
    exact Nat.lt_of_le_of_lt b (Nat.mul_lt_mul_of_pos_right space (Nat.pow_pos pos))

#print axioms pack_exponent
#print axioms signed_exponent
end RankMinor
