import Std

/-!
Preprint III, Lemma 6. Integer minors in the row expansion convention.
The first-column expansion gives a bounded integral linear functional on
columns, including for a list of rows with repeated indices.
-/

namespace RankMinor

variable {ι : Type}

/-- Alternating sum over the positions of a list. A summand receives
the element at the chosen position and the list with that position omitted. -/
def expand (f : (ι → Int) → List (ι → Int) → Int) : List (ι → Int) → Int
  | [] => 0
  | c::cs => f c cs - expand (fun d rest => f d (c::rest)) cs

/-- Row expansion of the integer determinant. -/
def det : List ι → List (ι → Int) → Int
  | [], [] => 1
  | [], _::_ => 0
  | i::is, cols => expand (fun c rest => c i * det is rest) cols

theorem det_cons (i : ι) (is : List ι) (cols : List (ι → Int)) :
    det (i :: is) cols = expand (fun c rest => c i * det is rest) cols := by
  rw [det]

theorem det_nil : det ([] : List ι) [] = 1 := by rw [det]

/-- Evaluation on a list of row indices and signed integer weights. -/
def dot (z : List (ι × Int)) (a : ι → Int) : Int :=
  (z.map (fun p => p.2 * a p.1)).sum

private theorem expand_opposite (cs : List (ι → Int))
    (f g : (ι → Int) → List (ι → Int) → Int)
    (h : ∀ a t, f a t = -g a t) : expand f cs = -expand g cs := by
  induction cs generalizing f g with
  | nil => simp [expand]
  | cons a t ih =>
    simp only [expand]
    rw [h,ih (fun c rest => f c (a :: rest))
        (fun c rest => g c (a :: rest)) (fun c rest => h c (a :: rest))]
    omega

private theorem expand_swap (l : List (ι → Int)) (a b : ι → Int) (r : List (ι → Int))
    (f : (ι → Int) → List (ι → Int) → Int)
    (h : ∀ c pre post, f c (pre ++ a :: b :: post) = -f c (pre ++ b :: a :: post)) :
    expand f (l ++ a :: b :: r) = -expand f (l ++ b :: a :: r) := by
  induction l generalizing f with
  | nil =>
    have e := expand_opposite r
      (fun c rest => f c (a :: b :: rest)) (fun c rest => f c (b :: a :: rest))
      (fun c rest => h c [] rest)
    simp only [List.nil_append,expand]
    omega
  | cons d l ih =>
    have e := ih (fun c rest => f c (d :: rest)) (fun c pre post => h c (d :: pre) post)
    simp only [List.cons_append,expand]
    rw [h d l r]
    omega

theorem det_swap (rows : List ι) (l : List (ι → Int)) (a b : ι → Int)
    (r : List (ι → Int)) :
    det rows (l ++ a :: b :: r) = -det rows (l ++ b :: a :: r) := by
  induction rows generalizing l r with
  | nil => cases l <;> simp [det]
  | cons i is ih =>
    rw [det_cons,det_cons]
    apply expand_swap
    intro c pre post
    rw [ih pre post,Int.mul_neg]

private theorem det_pair (rows : List ι) (a : ι → Int) (l t r : List (ι → Int)) :
    det rows (l ++ a :: (t ++ a :: r)) = 0 := by
  induction t generalizing l with
  | nil =>
    have h := det_swap rows l a a r
    simp only [List.nil_append]
    omega
  | cons b t ih =>
    have hb := ih (l ++ [b])
    simp only [List.append_assoc,List.cons_append,List.nil_append] at hb
    simp only [List.cons_append]
    rw [det_swap rows l a b (t ++ a :: r),hb]
    rfl

theorem det_repeat {a : ι → Int} {cols : List (ι → Int)} (rows : List ι)
    (h : a ∈ cols) : det rows (a :: cols) = 0 := by
  obtain ⟨l,r,rfl⟩ := List.mem_iff_append.mp h
  exact det_pair rows a [] l r

/-- Bounding the Laplace expansion by the sum of absolute row entries. -/
private theorem expand_bound (cs : List (ι → Int))
    (i : ι) (M : Nat) (f : (ι → Int) → List (ι → Int) → Int)
    (h : ∀ l c r, cs = l ++ c :: r → (f c (l ++ r)).natAbs ≤ (c i).natAbs * M) :
    (expand f cs).natAbs ≤ (cs.map (fun c => (c i).natAbs)).sum * M := by
  induction cs generalizing f with
  | nil => simp [expand]
  | cons a t ih =>
    have e := ih (fun c rest => f c (a :: rest)) (fun l c r hcr =>
      h (a :: l) c r (by simpa only [List.cons_append] using congrArg (List.cons a) hcr))
    have ea := h [] a t rfl
    simp only [List.nil_append] at ea
    rw [expand,List.map_cons,List.sum_cons,Nat.add_mul]
    exact Nat.le_trans (Int.natAbs_sub_le _ _) (Nat.add_le_add ea e)

theorem det_bound (rows : List ι) (cols : List (ι → Int)) (H : Nat)
    (bound : ∀ i, (cols.map (fun c => (c i).natAbs)).sum ≤ H) :
    (det rows cols).natAbs ≤ H^rows.length := by
  induction rows generalizing cols with
  | nil => cases cols <;> simp [det]
  | cons i is ih =>
    rw [det_cons,List.length_cons,Nat.pow_succ,Nat.mul_comm (H^is.length)]
    refine Nat.le_trans (expand_bound cols i (H^is.length) _ ?_)
      (Nat.mul_le_mul_right _ (bound i))
    intro l c r hcr
    rw [Int.natAbs_mul]
    apply Nat.mul_le_mul_left
    apply ih
    intro j
    have e := bound j
    rw [hcr,List.map_append,List.map_cons,List.sum_append,List.sum_cons] at e
    rw [List.map_append,List.sum_append]
    omega

/-- The same alternating sum, acting on row positions. -/
private def alt (f : ι → List ι → Int) : List ι → Int
  | [] => 0
  | i :: is => f i is - alt (fun j rest => f j (i :: rest)) is

private theorem expand_sub (cols : List (ι → Int)) (f g : (ι → Int) → List (ι → Int) → Int) :
    expand (fun c t => f c t - g c t) cols = expand f cols - expand g cols := by
  induction cols generalizing f g with
  | nil => simp [expand]
  | cons a t ih =>
    simp only [expand]
    rw [ih (fun c r => f c (a :: r)) (fun c r => g c (a :: r))]
    omega

private theorem expand_mul (cols : List (ι → Int))
    (a : Int) (f : (ι → Int) → List (ι → Int) → Int) :
    expand (fun c t => a * f c t) cols = a * expand f cols := by
  induction cols generalizing f with
  | nil => simp [expand]
  | cons b t ih =>
    simp only [expand]
    rw [ih (fun c r => f c (b :: r)),Int.mul_sub]

private theorem alt_mul (rows : List ι) (a : Int) (f : ι → List ι → Int) :
    alt (fun i t => a * f i t) rows = a * alt f rows := by
  induction rows generalizing f with
  | nil => simp [alt]
  | cons b t ih =>
    simp only [alt]
    rw [ih (fun i r => f i (b :: r)),Int.mul_sub]

private theorem expand_alt (cols : List (ι → Int)) (rows : List ι)
    (f : ι → List ι → (ι → Int) → List (ι → Int) → Int) :
    expand (fun c t => alt (fun i r => f i r c t) rows) cols =
      alt (fun i r => expand (fun c t => f i r c t) cols) rows := by
  induction rows generalizing f with
  | nil =>
    suffices h : expand (fun _ _ => 0) cols = 0 by simpa only [alt] using h
    induction cols with
    | nil => rfl
    | cons a t ih => simp only [expand,ih,Int.sub_zero]
  | cons i l ih =>
    simp only [alt]
    rw [expand_sub cols (fun c t => f i l c t)
      (fun c t => alt (fun j r => f j (i :: r) c t) l),ih (fun j r => f j (i :: r))]

/-- Laplace expansion down the first column. No reordering or distinctness
of row indices is needed. -/
private theorem det_first (rows : List ι) (a : ι → Int) (cols : List (ι → Int)) :
    det rows (a :: cols) = alt (fun i r => a i * det r cols) rows := by
  induction rows generalizing cols with
  | nil => simp [det,alt]
  | cons i l ih =>
    rw [det_cons,expand,alt]
    apply congrArg (fun z => a i * det l cols - z)
    calc
      expand (fun c t => c i * det l (a :: t)) cols =
        expand (fun c t => alt (fun j r => a j * (c i * det r t)) l) cols := by
          apply congrArg (fun f => expand f cols)
          funext c t
          rw [ih,← alt_mul]
          apply congrArg (fun f => alt f l)
          funext j r
          exact Int.mul_left_comm _ _ _
      _ = alt (fun j r => expand (fun c t => a j * (c i * det r t)) cols) l :=
            expand_alt cols l (fun j r c t => a j * (c i * det r t))
      _ = alt (fun j r => a j * det (i :: r) cols) l := by
          apply congrArg (fun f => alt f l)
          funext j r
          rw [expand_mul cols (a j) (fun c t => c i * det r t),det_cons]

private theorem alt_weights (rows : List ι) (g : ι → List ι → Int) (M : Nat)
    (bound : ∀ i is, is.length + 1 = rows.length → (g i is).natAbs ≤ M) :
    ∃ z : List (ι × Int), z.length = rows.length ∧ (∀ p ∈ z, p.2.natAbs ≤ M) ∧
      ∀ a : ι → Int, dot z a = alt (fun i r => a i * g i r) rows := by
  induction rows generalizing g with
  | nil => exact ⟨[], rfl, by simp, fun _ => rfl⟩
  | cons i l ih =>
    obtain ⟨z,hlen,hb,hs⟩ := ih (fun j r => -g j (i::r)) (by
      intro j r he
      simp only [Int.natAbs_neg]
      apply bound
      simp only [List.length_cons,he])
    refine ⟨(i,g i l)::z, ?_, ?_, ?_⟩
    · simp [hlen]
    · intro p hp
      rcases List.mem_cons.mp hp with heq | hm
      · subst p
        exact bound i l rfl
      · exact hb p hm
    · intro a
      change g i l * a i + dot z a = alt _ (i :: l)
      rw [hs,alt,Int.mul_comm (g i l),Int.sub_eq_add_neg]
      apply congrArg (fun y => a i * g i l + y)
      have neg (f : ι → List ι → Int) :
          alt (fun i r => -f i r) l = -alt f l := by
        simpa only [Int.neg_mul, Int.one_mul] using alt_mul l (-1) f
      simp only [Int.mul_neg]
      exact neg (fun j r => a j * g j (i :: r))

/-- The selected row weights are signed minors. Their absolute-value bound
uses only the given row ℓ¹ bound on the auxiliary and correction columns. -/
theorem cofactors (rows : List ι) (cols : List (ι → Int)) (H : Nat)
    (sz : rows.length = cols.length + 1)
    (bound : ∀ i, (cols.map (fun c => (c i).natAbs)).sum ≤ H) :
    ∃ z : List (ι × Int), z.length = rows.length ∧
      (∀ p ∈ z, p.2.natAbs ≤ H^cols.length) ∧
      ∀ a, dot z a = det rows (a :: cols) := by
  obtain ⟨z,hlen,hb,he⟩ := alt_weights rows (fun _ r => det r cols) (H^cols.length) (by
    intro i r hl
    have e : r.length = cols.length := by omega
    rw [← e]
    exact det_bound r cols H bound)
  exact ⟨z,hlen,hb, fun a => (he a).trans (det_first rows a cols).symm⟩

#print axioms RankMinor.det_repeat
#print axioms RankMinor.det_bound
#print axioms RankMinor.cofactors

end RankMinor
