import Cube

/-!
Preprint III, Theorem 1. Input data and the exact effect of truncating
and deleting colors. Vertices and colors are numbered by finite types.
An occurrence, not an endpoint pair, determines a sign and a correction row.
The upper bounds are valid even for a loop if it is counted twice.
-/
namespace CappedCertificate
open CappedCube

abbrev Edges (n m : Nat) := Fin n → List (Fin m × Fin m)

variable {n m : Nat}

structure Obs (E : Edges n m) where
  color : Fin n
  occurrence : Fin (E color).length

def ends {E : Edges n m} (e : Obs E) : Fin m × Fin m :=
  (E e.color).get e.occurrence

def ind (v w : Fin m) : Rat := if v = w then 1 else 0

def incidenceCol (E : Edges n m) (v : Fin m) (e : Obs E) : Rat :=
  ind v (ends e).1 + ind v (ends e).2

def auxCols (E : Edges n m) : List (Obs E → Rat) :=
  (List.finRange m).map (incidenceCol E)

def signedCol (E : Edges n m) (neg : Obs E → Bool) (i : Fin n) (e : Obs E) : Rat :=
  if e.color = i then (if neg e then -1 else 1) else 0

def colorCols (E : Edges n m) (neg : Obs E → Bool) : List (Obs E → Rat) :=
  (List.finRange n).map (signedCol E neg)

def degree (l : List (Fin m × Fin m)) (v : Fin m) : Nat :=
  (l.filter (fun e => e.1 == v)).length + (l.filter (fun e => e.2 == v)).length

def score (E : Edges n m) (K : Nat) : Nat :=
  total n (fun j => min (E j).length K)

def keep (E : Edges n m) (S : List (Fin n)) (K : Nat) : Edges n m :=
  fun i => if i ∈ S then [] else (E i).take K

theorem keep_member {E : Edges n m} {S : List (Fin n)} {K : Nat}
    {j : Fin n} {e : Fin m × Fin m} (h : e ∈ keep E S K j) :
    j ∉ S ∧ ∃ i : Fin (E j).length, ends (E := E) ⟨j,i⟩ = e := by
  by_cases hj : j ∈ S
  · simp [keep,hj] at h
  · rw [keep, ite_eq_right hj] at h
    exact ⟨hj, List.get_of_mem (List.mem_of_mem_take h)⟩

theorem keep_length (E : Edges n m) (S : List (Fin n)) (K : Nat) (i : Fin n) :
    (keep E S K i).length ≤ K := by
  by_cases hi : i ∈ S
  · simp [keep,hi]
  · simp only [keep, ite_eq_right hi, List.length_take]
    omega

theorem keep_degree (E : Edges n m) (S : List (Fin n)) (K : Nat)
    (j : Fin n) (v : Fin m) : degree (keep E S K j) v ≤ degree (E j) v := by
  by_cases hj : j ∈ S
  · simp [keep,hj,degree]
  · rw [keep, ite_eq_right hj]
    exact Nat.add_le_add
      ((List.take_sublist K (E j)).filter (fun e => e.1 == v)).length_le
      ((List.take_sublist K (E j)).filter (fun e => e.2 == v)).length_le

theorem total_zero (n : Nat) : total n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [total, ih, Nat.zero_add]

theorem total_single (n : Nat) (j : Fin n) (K : Nat) :
    total n (fun i => if i = j then K else 0) = K := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    cases j using Fin.cases with
    | zero => simp [total, Fin.succ_ne_zero, total_zero]
    | succ j => simp [total, Ne.symm (Fin.succ_ne_zero j), ih]

theorem total_le {n : Nat} {f g : Fin n → Nat} (h : ∀ i, f i ≤ g i) :
    total n f ≤ total n g := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    rw [total, total]
    exact Nat.add_le_add (h 0) (ih (fun i => h i.succ))

/-- The deletion budget is proved for the original list, with K charged per
deleted color. No monotonicity of a post-truncation matrix rank is needed. -/
theorem deletion_cost (E : Edges n m) (S : List (Fin n)) (K : Nat) :
    score E K ≤ total n (fun i => (keep E S K i).length) + S.length*K := by
  induction S with
  | nil => simp [score, keep, Nat.min_comm]
  | cons j S ih =>
    have step : total n (fun i => (keep E S K i).length) ≤
        total n (fun i => (keep E (j::S) K i).length + (if i = j then K else 0)) := by
      apply total_le
      intro i
      by_cases e : i = j
      · subst i
        simpa [keep] using keep_length E S K j
      · simp [keep,e]
    rw [total_add, total_single] at step
    rw [List.length_cons, Nat.succ_mul]
    omega

/-- Ceiling of the binary logarithm, with value zero also at zero. -/
def ceilLog (k : Nat) : Nat := if k ≤ 1 then 0 else (k-1).log2 + 1

theorem ceilLog_spec (k t : Nat) : ceilLog k ≤ t ↔ k ≤ 2^t := by
  by_cases h : k ≤ 1
  · have h1 := Nat.one_le_pow t 2 (by decide)
    simp only [ceilLog, ite_eq_left h]
    omega
  · rw [ceilLog, ite_eq_right h]
    have z : k-1 ≠ 0 := by omega
    rw [Nat.succ_le_iff, Nat.log2_lt z]
    omega

theorem power_ceilLog (k : Nat) : k ≤ 2^(ceilLog k) :=
  (ceilLog_spec k _).mp (Nat.le_refl _)

#print axioms deletion_cost
#print axioms ceilLog_spec
end CappedCertificate
