import Std

/-!
The finite continuation argument of the accompanying manuscript.

No analytic estimate is assumed as an axiom.  The edge identities,
path lengths, and translated error counts are ordinary hypotheses.
The quotient need only have a cancellative addition. A list models
the uniform sample. Repetitions are permitted.
-/

namespace SmoothRelations

variable {G A Q : Type}

structure Laws (G Q : Type) [Mul G] [Add Q] where
  unit : G
  zero : Q
  mul_assoc : ∀ a b c : G, (a * b) * c = a * (b * c)
  mul_right : ∀ a : G, a * unit = a
  mul_left : ∀ a : G, unit * a = a
  add_assoc : ∀ a b c : Q, (a + b) + c = a + (b + c)
  add_right : ∀ a : Q, a + zero = a
  add_left : ∀ a : Q, zero + a = a
  cancel : ∀ a b c : Q, a + b = a + c → b = c

def total (sample : List G) (h : G → Nat) : Nat :=
  match sample with
  | [] => 0
  | g :: gs => h g + total gs h

theorem total_add (s : List G) (f h : G → Nat) :
    total s (fun g => f g + h g) = total s f + total s h := by
  induction s with
  | nil => rfl
  | cons g gs ih =>
    simp only [total, ih]
    omega

theorem total_zero (s : List G) : total s (fun _ => 0) = 0 := by
  induction s with
  | nil => rfl
  | cons g gs ih => simp [total, ih]

theorem total_lower (s : List G) (h : G → Nat) (pos : ∀ g, h g ≠ 0) :
    s.length ≤ total s h := by
  induction s with
  | nil => exact Nat.zero_le _
  | cons g gs ih =>
    have hg := pos g
    simp only [List.length_cons, total]
    omega

theorem zero_somewhere (s : List G) (h : G → Nat)
    (bound : total s h < s.length) : ∃ g, h g = 0 := by
  apply Classical.byContradiction
  intro neg
  have pos : ∀ g, h g ≠ 0 := fun g eq => neg ⟨g, eq⟩
  exact Nat.not_lt_of_ge (total_lower s h pos) bound

variable [Mul G] [Add Q] (R : Laws G Q) (letter : A → G) (mark : A → Q)
    (bad : G → A → Nat)

def value : List A → G
  | [] => R.unit
  | a :: w => letter a * value w

def weight : List A → Q
  | [] => R.zero
  | a :: w => mark a + weight w

def faults (letter : A → G) (bad : G → A → Nat) (g : G) : List A → Nat
  | [] => 0
  | a :: w => bad g a + faults letter bad (g * letter a) w

theorem value_append (u v : List A) :
    value R letter (u ++ v) = value R letter u * value R letter v := by
  induction u with
  | nil => simp [value, R.mul_left]
  | cons a w ih => simp [value, ih, R.mul_assoc]

theorem weight_append (u v : List A) :
    weight R mark (u ++ v) = weight R mark u + weight R mark v := by
  induction u with
  | nil => simp [weight, R.add_left]
  | cons a w ih => simp [weight, ih, R.add_assoc]

include R in
/-- At each step the partial product gives a fixed translate of the
starting sample. No independence between different steps is needed. -/
theorem count_path (s : List G) (b : Nat)
    (count : ∀ (t : G) (a : A), total s (fun g => bad (g * t) a) ≤ b)
    (w : List A) (t : G) :
    total s (fun g => faults letter bad (g * t) w) ≤ w.length * b := by
  induction w generalizing t with
  | nil => simp [faults, total_zero]
  | cons a w ih =>
    simp only [faults, R.mul_assoc, total_add, List.length_cons, Nat.succ_mul]
    have h₁ := count t a
    have h₂ := ih (t * letter a)
    omega

theorem telescope (f : G → Q)
    (edge : ∀ (g : G) (a : A), bad g a = 0 →
                f (g * letter a) = f g + mark a)
    (w : List A) (g : G) (h : faults letter bad g w = 0) :
    f (g * value R letter w) = f g + weight R mark w := by
  induction w generalizing g with
  | nil => simp [value, weight, R.mul_right, R.add_right]
  | cons a w ih =>
    simp only [faults] at h
    have hb : bad g a = 0 := by omega
    have hw : faults letter bad (g * letter a) w = 0 := by omega
    simp only [value, weight]
    rw [← R.mul_assoc, ih (g * letter a) hw, edge g a hb, R.add_assoc]

theorem equal_short (s : List G) (b : Nat)
    (count : ∀ (t : G) (a : A), total s (fun g => bad (g * t) a) ≤ b)
    (f : G → Q)
    (edge : ∀ (g : G) (a : A), bad g a = 0 →
                f (g * letter a) = f g + mark a)
    (u v : List A) (same : value R letter u = value R letter v)
    (room : (u.length + v.length) * b < s.length) :
    weight R mark u = weight R mark v := by
  have h₁ := count_path R letter bad s b count u R.unit
  have h₂ := count_path R letter bad s b count v R.unit
  simp only [R.mul_right] at h₁ h₂
  rw [Nat.add_mul] at room
  have h : total s (fun g => faults letter bad g u + faults letter bad g v) <
      s.length := by
    rw [total_add]
    omega
  obtain ⟨g, hg⟩ := zero_somewhere s _ h
  have hu : faults letter bad g u = 0 := by omega
  have hv : faults letter bad g v = 0 := by omega
  have pu := telescope R letter mark bad f edge u g hu
  have pv := telescope R letter mark bad f edge v g hv
  rw [same] at pu
  exact R.cancel (f g) _ _ (pu.symm.trans pv)

/-- A positive path to every element extends the good one-step identities
to a single homomorphism on the entire residue group. -/
theorem continuation (s : List G) (n b : Nat) (hn : 1 ≤ n)
    (count : ∀ (t : G) (a : A), total s (fun g => bad (g * t) a) ≤ b)
    (f : G → Q)
    (edge : ∀ (g : G) (a : A), bad g a = 0 →
                f (g * letter a) = f g + mark a)
    (paths : G → List A)
    (reach : ∀ g, value R letter (paths g) = g)
    (short : ∀ g, (paths g).length ≤ n)
    (room : (3 * n) * b < s.length) :
    ∃ h : G → Q, h R.unit = R.zero ∧
        (∀ g t, h (g * t) = h g + h t) ∧ (∀ a, h (letter a) = mark a) := by
  have cmp (u v : List A) (eq : value R letter u = value R letter v)
      (len : u.length + v.length ≤ 3 * n) := by
    exact equal_short R letter mark bad s b count f edge u v eq
      (Nat.lt_of_le_of_lt (Nat.mul_le_mul_right b len) room)
  refine ⟨fun g => weight R mark (paths g), ?_, ?_, ?_⟩
  · have hh := short R.unit
    have he := cmp (paths R.unit) [] (reach R.unit) (by simp; omega)
    exact he
  · intro g t
    have h₁ := short (g * t)
    have h₂ := short g
    have h₃ := short t
    have hcomp := cmp (paths (g * t)) (paths g ++ paths t)
      (by rw [value_append, reach, reach, reach])
      (by rw [List.length_append]; omega)
    rw [weight_append] at hcomp
    exact hcomp
  · intro a
    have hh := short (letter a)
    have ha := cmp (paths (letter a)) [a]
      (by simp [value, reach, R.mul_right])
      (by simp; omega)
    simpa [weight, R.add_right] using ha

theorem all_relations (s : List G) (n b : Nat) (hn : 1 ≤ n)
    (count : ∀ (t : G) (a : A), total s (fun g => bad (g * t) a) ≤ b)
    (f : G → Q)
    (edge : ∀ (g : G) (a : A), bad g a = 0 →
                f (g * letter a) = f g + mark a)
    (paths : G → List A)
    (reach : ∀ g, value R letter (paths g) = g)
    (short : ∀ g, (paths g).length ≤ n)
    (room : (3 * n) * b < s.length)
    (u v : List A) (same : value R letter u = value R letter v) :
    weight R mark u = weight R mark v := by
  obtain ⟨h, hid, hmul, hgen⟩ :=
    continuation R letter mark bad s n b hn count f edge paths reach short room
  have hw (w : List A) : h (value R letter w) = weight R mark w := by
    induction w with
    | nil => exact hid
    | cons a w ih => simp only [value, weight, hmul, hgen, ih]
  rw [← hw u, ← hw v, same]

#print axioms continuation
#print axioms all_relations

end SmoothRelations
