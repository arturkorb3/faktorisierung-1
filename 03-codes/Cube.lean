import Std

/-!
  A capped edge inequality for weighted cubes.

  Every edge is recorded once at its endpoint whose bit in the given
  direction is false. Parallel edges and repeated words are allowed.
  Vertex capacities are per direction, not total degree bounds.

  All quantities are natural numbers. The potential is twice the edge
  bound, so the proof uses neither logarithms nor real entropy.
-/

namespace CappedCube

/-- Twice the capped potential:
    2 * (m-1)₊ + ∑ i = 1,...,r, (m-2^i)₊. -/
def potential : Nat → Nat → Nat
  | 0, m => 2 * (m - 1)
  | r+1, m => potential r m + (m - 2^(r+1))

theorem potential_double (r a : Nat) :
    potential r (2*a) = 2 * potential r a + 2 * min a (2^r) := by
  induction r with
  | zero => simp [potential]; omega
  | succ r ih =>
    simp only [potential, ih, Nat.pow_succ]
    omega

/-- Midpoint form of convexity for a sum of positive parts. -/
theorem potential_convex (r a b : Nat) (h : a ≤ b) :
    potential r (2*a) + potential r b ≤ potential r (a+b) + potential r a := by
  induction r with
  | zero => simp [potential]; omega
  | succ r ih =>
    simp only [potential]
    omega

theorem potential_merge (r a b t : Nat) (ha : t ≤ a) (hb : t ≤ b)
    (ht : t ≤ 2^r) :
    2*t + potential r a + potential r b ≤ potential r (a+b) := by
  rcases Nat.le_total a b with h | h
  · have hc := potential_convex r a b h
    rw [potential_double] at hc
    omega
  · have hc := potential_convex r b a h
    rw [potential_double, Nat.add_comm b a] at hc
    omega

theorem potential_upper (r m : Nat) :
    potential r m ≤ (r+2)*m := by
  induction r with
  | zero => simp [potential]; omega
  | succ r ih =>
    rw [potential, Nat.succ_mul (r+2) m]
    exact Nat.add_le_add ih (Nat.sub_le m _)

theorem potential_exact (r m : Nat) (h : 2^r ≤ m) :
    potential r m + 2 * 2^r = (r+2)*m := by
  induction r with
  | zero => simp [potential] at *; omega
  | succ r ih =>
    rw [Nat.pow_succ] at h
    have hl := ih (by omega)
    rw [potential, Nat.pow_succ, Nat.succ_mul (r+2) m]
    omega

/-- Binary words with n coordinates, starting with coordinate zero. -/
def Word : Nat → Type
  | 0 => Unit
  | n+1 => Bool × Word n

def bit : (n : Nat) → Fin n → Word n → Bool
  | 0, i, _ => Fin.elim0 i
  | n+1, i, w => Fin.cases w.1 (fun j => bit n j w.2) i

def flip : (n : Nat) → Fin n → Word n → Word n
  | 0, i, _ => Fin.elim0 i
  | n+1, i, w => Fin.cases (!w.1, w.2) (fun j => (w.1, flip n j w.2)) i

/-- Sum over every word, including words of zero capacity. -/
def mass : (n : Nat) → (Word n → Nat) → Nat
  | 0, f => f ()
  | n+1, f => mass n (fun w => f (false,w)) + mass n (fun w => f (true,w))

theorem mass_mono {n : Nat} {f g : Word n → Nat}
    (h : ∀ w, f w ≤ g w) : mass n f ≤ mass n g := by
  induction n with
  | zero => exact h ()
  | succ n ih =>
    rw [mass, mass]
    exact Nat.add_le_add (ih (fun w => h (false,w))) (ih (fun w => h (true,w)))

theorem mass_zero (n : Nat) : mass n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [mass, ih, Nat.add_zero]

def total : (n : Nat) → (Fin n → Nat) → Nat
  | 0, _ => 0
  | n+1, f => f 0 + total n (fun i => f i.succ)

theorem total_add (n : Nat) (f g : Fin n → Nat) :
    total n (fun i => f i + g i) = total n f + total n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [total]
    rw [ih (fun i => f i.succ) (fun i => g i.succ)]
    omega

/-- An edge load table on a cube. The upper endpoint of each edge is
    obtained by flipping its direction bit. The same load consumes
    capacity at both endpoints. -/
structure Valid {n : Nat} (cap : Word n → Nat) (edges : Fin n → Word n → Nat)
    (K : Nat) : Prop where
  oriented : ∀ i w, bit n i w = true → edges i w = 0
  lower : ∀ i w, edges i w ≤ cap w
  upper : ∀ i w, edges i w ≤ cap (flip n i w)
  by_color : ∀ i, mass n (edges i) ≤ K

def edgeCount {n : Nat} (edges : Fin n → Word n → Nat) : Nat :=
  total n (fun i => mass n (edges i))

variable {n K : Nat} {cap : Word (n+1) → Nat} {edges : Fin (n+1) → Word (n+1) → Nat}

theorem face_valid (h : Valid cap edges K) (b : Bool) :
    Valid (n := n) (fun w => cap (b,w)) (fun i w => edges i.succ (b,w)) K := by
  constructor
  · intro i w hw
    exact h.oriented i.succ (b,w) (by simpa [bit] using hw)
  · intro i w
    exact h.lower i.succ (b,w)
  · intro i w
    exact h.upper i.succ (b,w)
  · intro i
    have hb := h.by_color i.succ
    rw [mass] at hb
    cases b <;> omega

theorem cross_bound (h : Valid cap edges K) :
    mass (n+1) (edges 0) ≤ mass n (fun w => cap (false,w)) ∧
    mass (n+1) (edges 0) ≤ mass n (fun w => cap (true,w)) := by
  have hz : (fun w : Word n => edges 0 (true,w)) = (fun _ => 0) := by
    funext w
    exact h.oriented 0 (true,w) (by simp [bit])
  rw [mass, hz, mass_zero, Nat.add_zero]
  constructor
  · exact mass_mono (fun w => h.lower 0 (false,w))
  · exact mass_mono (fun w => h.upper 0 (false,w))

theorem edgeCount_split (e : Fin (n+1) → Word (n+1) → Nat) :
    edgeCount e = mass (n+1) (e 0)
     + edgeCount (n := n) (fun i w => e i.succ (false,w))
     + edgeCount (n := n) (fun i w => e i.succ (true,w)) := by
  unfold edgeCount
  rw [total]
  have h := total_add n (fun i => mass n (fun w => e i.succ (false,w)))
    (fun i => mass n (fun w => e i.succ (true,w)))
  simp only [mass] at *
  omega

/-- Weighted cube theorem. K bounds the total number of edges of any
    one color; any exponent r such that K ≤ 2^r is permitted. -/
theorem cube_bound {n K : Nat} {c : Word n → Nat} {e : Fin n → Word n → Nat}
    (valid : Valid c e K) (r : Nat) (hk : K ≤ 2^r) :
    2 * edgeCount e ≤ potential r (mass n c) := by
  induction n with
  | zero =>
    simp only [edgeCount, total, Nat.mul_zero]
    exact Nat.zero_le _
  | succ n ih =>
    have h0 := ih (face_valid valid false)
    have h1 := ih (face_valid valid true)
    have bounds := cross_bound valid
    have hg := potential_merge r _ _ _ bounds.1 bounds.2
      (Nat.le_trans (valid.by_color 0) hk)
    rw [edgeCount_split, show mass (n+1) c =
      mass n (fun v => c (false,v)) + mass n (fun v => c (true,v)) by rfl]
    omega

/-- Rational labels need no assumption on odd denominators. -/
def parity (x : Rat) : Bool := decide (x.floor % 2 = 1)

theorem parity_unit {x y : Rat} (h : x = y+1 ∨ x = y-1) :
    parity x = !(parity y) := by
  rcases h with h | h
  · rw [h]
    unfold parity
    rw [Rat.floor_add_one]
    by_cases h0 : y.floor % 2 = 1
    · have h1 : (y.floor + 1) % 2 ≠ 1 := by omega
      simp [h0,h1]
    · have h1 : (y.floor + 1) % 2 = 1 := by omega
      simp [h0,h1]
  · rw [h]
    unfold parity
    rw [Rat.floor_sub_one]
    by_cases h0 : y.floor % 2 = 1
    · have h1 : (y.floor - 1) % 2 ≠ 1 := by omega
      simp [h0,h1]
    · have h1 : (y.floor - 1) % 2 = 1 := by omega
      simp [h0,h1]

def encode : (n : Nat) → (Fin n → Rat) → Word n
  | 0, _ => ()
  | n+1, x => (parity (x 0), encode n (fun i => x i.succ))

theorem encode_shift {n : Nat} (x y : Fin n → Rat) (j : Fin n)
    (same : ∀ i, i ≠ j → x i = y i)
    (unit : x j = y j + 1 ∨ x j = y j - 1) :
    encode n x = flip n j (encode n y) := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    cases j using Fin.cases with
    | zero =>
      have tail : (fun i : Fin n => x i.succ) = fun i => y i.succ := by
        funext i
        exact same i.succ (Fin.succ_ne_zero i)
      change (parity (x 0), encode n (fun i => x i.succ)) =
        (!(parity (y 0)), encode n (fun i => y i.succ))
      rw [parity_unit unit, tail]
    | succ j =>
      have tail := ih (fun i => x i.succ) (fun i => y i.succ) j
        (fun i h => same i.succ (by simpa using h)) unit
      change (parity (x 0), encode n (fun i => x i.succ)) =
        (parity (y 0), flip n j (encode n (fun i => y i.succ)))
      rw [same 0 (Ne.symm (Fin.succ_ne_zero j)), tail]

/-- In the double cover the second label is negated. -/
theorem encode_sum {n : Nat} (x y : Fin n → Rat) (j : Fin n)
    (same : ∀ i, i ≠ j → x i + y i = 0)
    (unit : x j + y j = 1 ∨ x j + y j = -1) :
    encode n x = flip n j (encode n (fun i => -y i)) := by
  apply encode_shift
  · intro i h
    calc
      x i = x i + y i - y i := Rat.add_sub_cancel.symm
      _ = -y i := by rw [same i h, Rat.sub_eq_add_neg, Rat.zero_add]
  · have eq : x j = x j + y j - y j := Rat.add_sub_cancel.symm
    rcases unit with u | u
    · left
      rw [u, Rat.sub_eq_add_neg, Rat.add_comm] at eq
      exact eq
    · right
      rw [u, Rat.sub_eq_add_neg, Rat.add_comm] at eq
      exact eq.trans (Rat.sub_eq_add_neg (-y j) 1).symm

/-- Arithmetic step for a double cover after deleting at most u colors
    with at most K retained edges per color. The assumptions on mass,
    counts and the number deleted are supplied by the graph reduction. -/
theorem after_deletion {n K u m kept removed : Nat}
    {c : Word n → Nat} {e : Fin n → Word n → Nat}
    (valid : Valid c e (2*K)) (r : Nat) (hk : 2*K ≤ 2^r)
    (hm : mass n c = 2*m) (he : edgeCount e = 2*kept)
    (hd : removed ≤ u*K) :
    4*(kept+removed) ≤ 4*(u*K) + potential r (2*m) := by
  have h := cube_bound valid r hk
  rw [hm, he] at h
  omega

#print axioms potential_merge
#print axioms potential_upper
#print axioms potential_exact
#print axioms cube_bound
#print axioms encode_shift
#print axioms encode_sum
#print axioms after_deletion

end CappedCube
