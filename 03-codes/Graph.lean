import Cube

/-!
  Lifting bounded per-color incidences to the weighted cube of Cube.lean.
  Edges may be parallel. The two endpoint positions are counted separately.
  The proof works with arbitrary finite vertex and color sets represented by
  Fin m and Fin n. No labels need to be injective.
-/

namespace CappedCube

variable {n m : Nat}

/-- Number of endpoints at vertex v in one color, counted with multiplicity. -/
def incidence (l : List (Fin m × Fin m)) (v : Fin m) : Nat :=
  (l.filter (fun e => e.1 == v)).length + (l.filter (fun e => e.2 == v)).length

private theorem flip_back (i : Fin n) (w : Word n) : flip n i (flip n i w) = w := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    cases i using Fin.cases with
    | zero =>
      change (!(!w.1), w.2) = w
      exact congrArg (fun b => (b, w.2)) (Bool.not_not w.1)
    | succ i => exact congrArg (fun d => (w.1, d)) (ih i w.2)

private theorem bit_changed (i : Fin n) (w : Word n) :
    bit n i (flip n i w) = !(bit n i w) := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    cases i using Fin.cases with
    | zero => rfl
    | succ i => exact ih i w.2

private theorem mass_flipped (i : Fin n) (f : Word n → Nat) :
    mass n (fun w => f (flip n i w)) = mass n f := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    cases i using Fin.cases with
    | zero => exact Nat.add_comm (mass n (fun w => f (true,w))) (mass n (fun w => f (false,w)))
    | succ i =>
      change mass n (fun w => f (false, flip n i w)) + mass n (fun w => f (true, flip n i w)) =
        mass n (fun w => f (false,w)) + mass n (fun w => f (true,w))
      rw [ih i (fun w => f (false,w)), ih i (fun w => f (true,w))]

private theorem mass_pair (f g : Word n → Nat) :
    mass n (fun w => f w + g w) = mass n f + mass n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [mass]
    rw [ih (fun w => f (false,w)) (fun w => g (false,w)),
        ih (fun w => f (true,w)) (fun w => g (true,w))]
    omega

private theorem mass_scale (a : Nat) (f : Word n → Nat) :
    mass n (fun w => a * f w) = a * mass n f := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [mass, Nat.mul_add]
    rw [ih (fun w => f (false,w)), ih (fun w => f (true,w))]

private theorem sum_zero (m : Nat) : total m (fun _ => 0) = 0 := by
  induction m with
  | zero => rfl
  | succ m ih => simp [total, ih]

private theorem sum_mono {f g : Fin m → Nat} (h : ∀ i, f i ≤ g i) :
    total m f ≤ total m g := by
  induction m with
  | zero => exact Nat.le_refl _
  | succ m ih =>
    rw [total, total]
    exact Nat.add_le_add (h 0) (ih (fun i => h i.succ))

private theorem sum_scale (a : Nat) (f : Fin m → Nat) :
    total m (fun i => a * f i) = a * total m f := by
  induction m with
  | zero => simp [total]
  | succ m ih =>
    rw [total, total, Nat.mul_add]
    rw [ih (fun i => f i.succ)]

private theorem sum_at (i : Fin m) (f : Fin m → Nat) :
    total m (fun j => if i == j then f j else 0) = f i := by
  induction m with
  | zero => exact Fin.elim0 i
  | succ m ih =>
    cases i using Fin.cases with
    | zero =>
      rw [total]
      have nz (j : Fin m) : (0 : Fin (m+1)) ≠ j.succ := Ne.symm (Fin.succ_ne_zero j)
      simp [nz, sum_zero]
    | succ i =>
      rw [total]
      simpa [Fin.succ_ne_zero] using ih i (fun j => f j.succ)

/-- Multiplicity of the endpoint weights at a given word. -/
private def push (weights : Fin m → Nat) (g : Fin m → Word n → Nat) (w : Word n) : Nat :=
  total m (fun v => weights v * g v w)

private theorem push_mass (weights : Fin m → Nat) (g : Fin m → Word n → Nat)
    (copies : Nat) (h : ∀ v, mass n (g v) = copies) :
    mass n (push weights g) = copies * total m weights := by
  induction m with
  | zero =>
    change mass n (fun _ => 0) = copies * 0
    rw [mass_zero, Nat.mul_zero]
  | succ m ih =>
    change mass n (fun w => weights 0 * g 0 w +
     push (fun i : Fin m => weights i.succ) (fun i => g i.succ) w) =
        copies * (weights 0 + total m (fun i => weights i.succ))
    rw [mass_pair (fun w => weights 0 * g 0 w)
        (push (fun i : Fin m => weights i.succ) (fun i => g i.succ)),
        mass_scale, h, ih _ _ (fun i => h i.succ), Nat.mul_add, Nat.mul_comm copies (weights 0)]

private theorem inc_cons (u v : Fin m) (l : List (Fin m × Fin m)) (i : Fin m) :
    incidence ((u,v)::l) i =
      (if u == i then 1 else 0) + (if v == i then 1 else 0) + incidence l i := by
  unfold incidence
  simp only [List.filter_cons]
  split <;> split <;> (try simp only [List.length_cons]) <;> omega

private theorem inc_sum (l : List (Fin m × Fin m)) :
    total m (incidence l) = 2 * l.length := by
  induction l with
  | nil =>
    have hz : incidence ([] : List (Fin m × Fin m)) = fun _ => 0 := by
      funext i; rfl
    rw [hz, sum_zero]
    rfl
  | cons e l ih =>
    obtain ⟨u,v⟩ := e
    rw [show incidence ((u,v)::l) =
          fun i => (if u == i then 1 else 0) + (if v == i then 1 else 0) + incidence l i
          from funext (inc_cons u v l)]
    rw [total_add, total_add, sum_at u (fun _ => 1), sum_at v (fun _ => 1), ih]
    simp only [List.length_cons]
    omega

private theorem push_cons (u v : Fin m) (l : List (Fin m × Fin m))
    (g : Fin m → Word n → Nat) (w : Word n) :
    push (incidence ((u,v)::l)) g w = g u w + g v w + push (incidence l) g w := by
  unfold push
  have eq : (fun i => incidence ((u,v)::l) i * g i w) =
      fun i => (if u == i then g i w else 0) + (if v == i then g i w else 0)
          + incidence l i * g i w := by
    funext i
    rw [inc_cons, Nat.add_mul, Nat.add_mul]
    split <;> split <;> simp
  rw [eq, total_add, total_add, sum_at u (fun i => g i w), sum_at v (fun i => g i w)]

private theorem push_symmetric (l : List (Fin m × Fin m)) (g : Fin m → Word n → Nat)
    (i : Fin n) (w : Word n)
    (h : ∀ e ∈ l, g e.1 w + g e.2 w =
                   g e.1 (flip n i w) + g e.2 (flip n i w)) :
    push (incidence l) g w = push (incidence l) g (flip n i w) := by
  induction l with
  | nil =>
    simp [push, incidence, sum_zero]
  | cons e l ih =>
    obtain ⟨u,v⟩ := e
    rw [push_cons, push_cons,
        ih (fun e he => h e (List.mem_cons_of_mem _ he))]
    exact congrArg (· + push (incidence l) g (flip n i w)) (h (u,v) (by simp))

/-- Record only the load whose direction bit is false. -/
private def orient (E : Fin n → List (Fin m × Fin m)) (g : Fin m → Word n → Nat)
    (j : Fin n) (w : Word n) : Nat :=
  if bit n j w then 0 else push (incidence (E j)) g w

/-- An edge contributes an invariant histogram across the two endpoints.
    This formulation covers both one copy and two copies per vertex. -/
private def Symmetric (E : Fin n → List (Fin m × Fin m))
    (g : Fin m → Word n → Nat) : Prop :=
  ∀ j e, e ∈ E j → ∀ w,
    g e.1 w + g e.2 w = g e.1 (flip n j w) + g e.2 (flip n j w)

private theorem orient_mass (E : Fin n → List (Fin m × Fin m)) (g : Fin m → Word n → Nat)
    (copies : Nat) (h : ∀ v, mass n (g v) = copies)
    (sym : Symmetric E g) (j : Fin n) :
    mass n (orient E g j) = copies * (E j).length := by
  let f := orient E g j
  have heq : (fun w => f w + f (flip n j w)) = push (incidence (E j)) g := by
    funext w
    have hs := push_symmetric (E j) g j w (fun e he => sym j e he w)
    simp only [f, orient, bit_changed]
    cases bit n j w <;> simp [hs]
  have count := mass_pair f (fun w => f (flip n j w))
  rw [heq, mass_flipped j f, push_mass _ _ copies h, inc_sum, Nat.mul_left_comm copies 2] at count
  change mass n f = _
  omega

private theorem histogram_bound (E : Fin n → List (Fin m × Fin m)) (c : Fin m → Nat)
    (g : Fin m → Word n → Nat) (copies K t : Nat) (hk : copies*K ≤ 2^t)
    (size : ∀ j, (E j).length ≤ K)
    (degrees : ∀ j v, incidence (E j) v ≤ c v)
    (h : ∀ v, mass n (g v) = copies) (sym : Symmetric E g) :
    2 * (copies * total n (fun j => (E j).length)) ≤ potential t (copies * total m c) := by
  have lower (j : Fin n) (w : Word n) : push (incidence (E j)) g w ≤ push c g w :=
    sum_mono (fun v => Nat.mul_le_mul_right _ (degrees j v))
  have valid : Valid (push c g) (orient E g) (copies*K) := by
    constructor
    · intro j w b
      simp [orient, b]
    · intro j w
      unfold orient
      split
      · exact Nat.zero_le _
      · exact lower j w
    · intro j w
      unfold orient
      split
      · exact Nat.zero_le _
      · rw [push_symmetric (E j) g j w (fun e he => sym j e he w)]
        exact lower j (flip n j w)
    · intro j
      rw [orient_mass E g copies h sym j]
      exact Nat.mul_le_mul_left _ (size j)
  have hc := cube_bound valid t hk
  unfold edgeCount at hc
  simp only [orient_mass E g copies h sym, push_mass c g copies h,
             sum_scale copies (fun j => (E j).length)] at hc
  exact hc

private noncomputable def spike (a w : Word n) : Nat := by
  classical
  exact if a = w then 1 else 0

private theorem spike_eq {l : Nat} {a b : Word n} {u v : Word l}
    (h : a = b ↔ u = v) : spike a b = spike u v := by
  by_cases h₁ : a = b
  · have h₂ := h.mp h₁
    simp [spike,h₁,h₂]
  · have h₂ : u ≠ v := fun e => h₁ (h.mpr e)
    simp [spike,h₁,h₂]

private theorem spike_mass (a : Word n) : mass n (spike a) = 1 := by
  induction n with
  | zero =>
    change spike (n := 0) a () = 1
    have ha : a = (show Word 0 from ()) := by cases a; rfl
    unfold spike
    exact ite_eq_left ha
  | succ n ih =>
    obtain ⟨b,a⟩ := a
    have hyes : (fun w : Word n => spike (n := n+1) (b,a) (b,w)) = spike a := by
      funext w
      apply spike_eq
      exact ⟨fun e => congrArg (fun p : Bool × Word n => p.2) e,
             fun e => congrArg (fun u => (b,u)) e⟩
    have hno (c : Bool) (hc : b ≠ c) :
        (fun w : Word n => spike (n := n+1) (b,a) (c,w)) = fun _ => 0 := by
      funext w
      unfold spike
      exact ite_eq_right (fun e => hc (congrArg (fun p : Bool × Word n => p.1) e))
    rw [mass]
    cases b
    · rw [hyes, hno true (by decide), ih, mass_zero]
    · rw [hyes, hno false (by decide), ih, mass_zero, Nat.zero_add]

private theorem spikes_exchange (i : Fin n) (a b w : Word n) (h : a = flip n i b) :
    spike a w + spike b w = spike a (flip n i w) + spike b (flip n i w) := by
  have h₁ : a = flip n i w ↔ b = w := by
    rw [h]
    exact ⟨fun e => by simpa only [flip_back] using congrArg (flip n i) e,
           fun e => congrArg (flip n i) e⟩
  have h₂ : b = flip n i w ↔ a = w := by
    rw [h]
    constructor
    · intro e; rw [e,flip_back]
    · intro e; rw [← e,flip_back]
  rw [spike_eq h₁, spike_eq h₂, Nat.add_comm]

/-- The non-bipartite case of the graph step. We combine equal words by
    summing capacities and incidences, then invoke the weighted cube theorem.
    Each vertex contributes one positive and one negative copy. -/
theorem graph_bound (E : Fin n → List (Fin m × Fin m)) (c : Fin m → Nat)
    (x : Fin m → Fin n → Rat) (K t : Nat) (hk : 2*K ≤ 2^t)
    (size : ∀ j, (E j).length ≤ K)
    (degrees : ∀ j v, incidence (E j) v ≤ c v)
    (same : ∀ j e, e ∈ E j → ∀ i, i ≠ j → x e.1 i + x e.2 i = 0)
    (unit : ∀ j e, e ∈ E j → x e.1 j + x e.2 j = 1 ∨ x e.1 j + x e.2 j = -1) :
    4 * total n (fun j => (E j).length) ≤ potential t (2 * total m c) := by
  let pos (v : Fin m) := encode n (x v)
  let neg (v : Fin m) := encode n (fun i => -x v i)
  let g (v : Fin m) (w : Word n) := spike (pos v) w + spike (neg v) w
  have copies (v : Fin m) : mass n (g v) = 2 := by
    change mass n (fun w => spike (pos v) w + spike (neg v) w) = _
    rw [mass_pair (spike (pos v)) (spike (neg v)), spike_mass, spike_mass]
  have sym : Symmetric E g := by
    intro j e he w
    have h₁ : pos e.1 = flip n j (neg e.2) :=
      encode_sum (x e.1) (x e.2) j (same j e he) (unit j e he)
    have h₂ : pos e.2 = flip n j (neg e.1) := by
      apply encode_sum (x e.2) (x e.1) j
      · intro i hi; rw [Rat.add_comm]; exact same j e he i hi
      · rw [Rat.add_comm]; exact unit j e he
    have a := spikes_exchange j _ _ w h₁
    have b := spikes_exchange j _ _ w h₂
    unfold g
    omega
  have h := histogram_bound E c g 2 K t hk size degrees copies sym
  rw [← Nat.mul_assoc] at h
  exact h

/-- The bipartite case uses a single copy by negating the labels on one side. -/
theorem bipartite_bound (E : Fin n → List (Fin m × Fin m)) (c : Fin m → Nat)
    (x : Fin m → Fin n → Rat) (K t : Nat) (hk : K ≤ 2^t)
    (size : ∀ j, (E j).length ≤ K)
    (degrees : ∀ j v, incidence (E j) v ≤ c v)
    (same : ∀ j e, e ∈ E j → ∀ i, i ≠ j → x e.1 i + x e.2 i = 0)
    (unit : ∀ j e, e ∈ E j → x e.1 j + x e.2 j = 1 ∨ x e.1 j + x e.2 j = -1)
    (side : Fin m → Bool) (different : ∀ j e, e ∈ E j → side e.1 ≠ side e.2) :
    2 * total n (fun j => (E j).length) ≤ potential t (total m c) := by
  let pos (v : Fin m) := encode n (x v)
  let neg (v : Fin m) := encode n (fun i => -x v i)
  let g (v : Fin m) := spike (if side v then pos v else neg v)
  have copies (v : Fin m) : mass n (g v) = 1 := spike_mass _
  have sym : Symmetric E g := by
    intro j e he w
    have h₁ : pos e.1 = flip n j (neg e.2) :=
      encode_sum (x e.1) (x e.2) j (same j e he) (unit j e he)
    have h₂ : pos e.2 = flip n j (neg e.1) := by
      apply encode_sum (x e.2) (x e.1) j
      · intro i hi; rw [Rat.add_comm]; exact same j e he i hi
      · rw [Rat.add_comm]; exact unit j e he
    have h := different j e he
    cases a : side e.1 <;> cases b : side e.2 <;> simp [g,a,b] at h ⊢
    · have h' := spikes_exchange j _ _ w h₂
      omega
    · exact spikes_exchange j _ _ w h₁
  have h := histogram_bound E c g 1 K t (by omega) size degrees copies sym
  simpa only [Nat.one_mul] using h

#print axioms graph_bound
#print axioms bipartite_bound

end CappedCube

