import Std

/-!
Exact F_2 linear algebra of the root-branch parity matrix E_tilde,
canonical embedding ι : ker E -> ker E_tilde, branch-difference map q,
and the three parts of Theorem 2a (Root-Kernel Equivalence, QS-1).
Only Lean's standard library is used.
-/

namespace RootKernel

/-- GF(2) dot product on equal-length bit vectors (excess entries ignored). -/
def dot2 : List Bool → List Bool → Bool
  | [], _ => false
  | _, [] => false
  | a :: as, b :: bs => xor (a && b) (dot2 as bs)

/-- Componentwise GF(2) addition. -/
def xorVec : List Bool → List Bool → List Bool
  | [], _ => []
  | _, [] => []
  | a :: as, b :: bs => xor a b :: xorVec as bs

/-- Matrix-vector product over GF(2). -/
def matVec2 (E : List (List Bool)) (x : List Bool) : List Bool :=
  E.map (fun row => dot2 row x)

theorem xor_comm_bool (a b : Bool) : xor a b = xor b a := by
  cases a <;> cases b <;> rfl

theorem xor_assoc_bool (a b c : Bool) : xor (xor a b) c = xor a (xor b c) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem xor_self_bool (a : Bool) : xor a a = false := by
  cases a <;> rfl

theorem xor_false_bool (a : Bool) : xor a false = a := by
  cases a <;> rfl

theorem and_xor_right (a b c : Bool) : (a && xor b c) = xor (a && b) (a && c) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem and_xor_left (a b c : Bool) : (xor a b && c) = xor (a && c) (b && c) := by
  cases a <;> cases b <;> cases c <;> rfl

/-- Linearity of GF(2) dot product in the second argument. -/
theorem dot2_xorVec_right (r x y : List Bool) (hxy : x.length = y.length) :
    dot2 r (xorVec x y) = xor (dot2 r x) (dot2 r y) := by
  induction r generalizing x y with
  | nil => simp [dot2]
  | cons a rs ih =>
    cases x with
    | nil =>
      cases y with
      | nil => simp [dot2, xorVec]
      | cons _ _ => simp at hxy
    | cons b xs =>
      cases y with
      | nil => simp at hxy
      | cons c ys =>
        simp only [List.length_cons] at hxy
        have hlen : xs.length = ys.length := Nat.succ.inj hxy
        simp only [xorVec, dot2]
        rw [ih xs ys hlen, and_xor_right]
        cases (a && b) <;> cases (a && c) <;> cases (dot2 rs xs) <;> cases (dot2 rs ys) <;> rfl

/-- Linearity of GF(2) dot product in the first argument. -/
theorem dot2_xorVec_left (r s x : List Bool) (hrs : r.length = s.length) :
    dot2 (xorVec r s) x = xor (dot2 r x) (dot2 s x) := by
  induction x generalizing r s with
  | nil =>
    cases r <;> cases s <;> simp [dot2, xorVec]
  | cons a xs ih =>
    cases r with
    | nil =>
      cases s with
      | nil => simp [dot2, xorVec]
      | cons _ _ => simp at hrs
    | cons b rs =>
      cases s with
      | nil => simp at hrs
      | cons c ss =>
        simp only [List.length_cons] at hrs
        have hlen : rs.length = ss.length := Nat.succ.inj hrs
        simp only [xorVec, dot2]
        rw [ih rs ss hlen, and_xor_left]
        cases (b && a) <;> cases (c && a) <;> cases (dot2 rs xs) <;> cases (dot2 ss xs) <;> rfl

theorem xorVec_length (x y : List Bool) (h : x.length = y.length) :
    (xorVec x y).length = x.length := by
  induction x generalizing y with
  | nil => simp [xorVec]
  | cons a xs ih =>
    cases y with
    | nil => simp at h
    | cons b ys =>
      simp only [List.length_cons] at h
      simp only [xorVec, List.length_cons]
      exact congrArg Nat.succ (ih ys (Nat.succ.inj h))

theorem xorVec_involutive (x y : List Bool) (h : x.length = y.length) :
    xorVec x (xorVec x y) = y := by
  induction x generalizing y with
  | nil =>
    cases y with
    | nil => rfl
    | cons _ _ => simp at h
  | cons a xs ih =>
    cases y with
    | nil => simp at h
    | cons b ys =>
      simp only [List.length_cons] at h
      simp only [xorVec]
      have hbit : xor a (xor a b) = b := by cases a <;> cases b <;> rfl
      rw [hbit, ih ys (Nat.succ.inj h)]

theorem xorVec_comm (x y : List Bool) : xorVec x y = xorVec y x := by
  induction x generalizing y with
  | nil => cases y <;> rfl
  | cons a xs ih =>
    cases y with
    | nil => rfl
    | cons b ys =>
      simp only [xorVec]
      rw [xor_comm_bool a b, ih ys]

/-- A column type in the factor base P:
    true  = prime l ≡ 3 (mod 4) (split into two branches (l, +) and (l, -)),
    false = prime r ≡ 1 (mod 4) (single unsplit column). -/
def embed (isSplit : List Bool) (v : List Bool) : List Bool :=
  match isSplit, v with
  | [], _ => []
  | _, [] => []
  | true :: ks, a :: vs => a :: a :: embed ks vs
  | false :: ks, a :: vs => a :: embed ks vs

/-- Collapse a root-split row back to the base parity row by adding (l,+) xor (l,-). -/
def collapseRow (isSplit : List Bool) (r : List Bool) : List Bool :=
  match isSplit, r with
  | [], _ => []
  | true :: ks, p :: m :: rs => xor p m :: collapseRow ks rs
  | true :: _, _ => []
  | false :: ks, a :: rs => a :: collapseRow ks rs
  | false :: _, [] => []

/-- Branch-difference map q on split-space vectors:
    returns [w_(l,+) xor w_(l,-)] for all primes l ≡ 3 (mod 4). -/
def branchDiff (isSplit : List Bool) (w : List Bool) : List Bool :=
  match isSplit, w with
  | [], _ => []
  | true :: ks, p :: m :: ws => xor p m :: branchDiff ks ws
  | true :: _, _ => []
  | false :: ks, _ :: ws => branchDiff ks ws
  | false :: _, [] => []

/-- Expected length of a split-space vector given column split flags. -/
def splitLen : List Bool → Nat
  | [] => 0
  | true :: ks => 2 + splitLen ks
  | false :: ks => 1 + splitLen ks

/-- Number of split primes l ≡ 3 (mod 4). -/
def numSplit : List Bool → Nat
  | [] => 0
  | true :: ks => 1 + numSplit ks
  | false :: ks => numSplit ks

theorem embed_length (isSplit v : List Bool) (h : v.length = isSplit.length) :
    (embed isSplit v).length = splitLen isSplit := by
  induction isSplit generalizing v with
  | nil => simp [embed, splitLen]
  | cons k ks ih =>
    cases v with
    | nil => simp at h
    | cons a vs =>
      simp only [List.length_cons] at h
      cases k <;> simp [embed, splitLen, ih vs (Nat.succ.inj h)] <;> omega

/-- Fundamental duality: dot2 r (embed v) = dot2 (collapseRow r) v. -/
theorem dot2_embed (isSplit r v : List Bool)
    (hr : r.length = splitLen isSplit) (hv : v.length = isSplit.length) :
    dot2 r (embed isSplit v) = dot2 (collapseRow isSplit r) v := by
  induction isSplit generalizing r v with
  | nil =>
    cases r <;> cases v <;> simp [embed, collapseRow, dot2]
  | cons k ks ih =>
    cases v with
    | nil => simp at hv
    | cons a vs =>
      simp only [List.length_cons] at hv
      have hv' : vs.length = ks.length := Nat.succ.inj hv
      cases k with
      | false =>
        cases r with
        | nil => simp [splitLen] at hr; omega
        | cons x rs =>
          simp only [splitLen, List.length_cons] at hr
          have hr' : rs.length = splitLen ks := by omega
          simp only [embed, collapseRow, dot2]
          rw [ih rs vs hr' hv']
      | true =>
        cases r with
        | nil => simp [splitLen] at hr; omega
        | cons p rs =>
          cases rs with
          | nil => simp [splitLen] at hr; omega
          | cons m rs' =>
            simp only [splitLen, List.length_cons] at hr
            have hr' : rs'.length = splitLen ks := by omega
            simp only [embed, collapseRow, dot2]
            rw [ih rs' vs hr' hv', and_xor_left, xor_assoc_bool]

/-- Every embedded vector ι(c) lies in ker(q): its branch differences are all false. -/
theorem branchDiff_embed (isSplit v : List Bool) (hv : v.length = isSplit.length) :
    branchDiff isSplit (embed isSplit v) = List.replicate (numSplit isSplit) false := by
  induction isSplit generalizing v with
  | nil => simp [branchDiff, numSplit]
  | cons k ks ih =>
    cases v with
    | nil => simp at hv
    | cons a vs =>
      simp only [List.length_cons] at hv
      have hv' : vs.length = ks.length := Nat.succ.inj hv
      cases k with
      | false =>
        simp only [embed, branchDiff, numSplit]
        exact ih vs hv'
      | true =>
        simp only [embed, branchDiff, numSplit, xor_self_bool]
        rw [ih vs hv', Nat.add_comm 1, List.replicate_succ]

/-- Linearity of branchDiff under xorVec. -/
theorem branchDiff_xorVec (isSplit u w : List Bool)
    (hu : u.length = splitLen isSplit) (hw : w.length = splitLen isSplit) :
    branchDiff isSplit (xorVec u w) = xorVec (branchDiff isSplit u) (branchDiff isSplit w) := by
  induction isSplit generalizing u w with
  | nil => simp [branchDiff, xorVec]
  | cons k ks ih =>
    cases k with
    | false =>
      cases u with
      | nil => simp [splitLen] at hu; omega
      | cons a us =>
        cases w with
        | nil => simp [splitLen] at hw; omega
        | cons b ws =>
          simp only [splitLen, List.length_cons] at hu hw
          simp only [xorVec, branchDiff]
          exact ih us ws (by omega) (by omega)
    | true =>
      cases u with
      | nil => simp [splitLen] at hu; omega
      | cons p1 us =>
        cases us with
        | nil => simp [splitLen] at hu; omega
        | cons m1 us' =>
          cases w with
          | nil => simp [splitLen] at hw; omega
          | cons p2 ws =>
            cases ws with
            | nil => simp [splitLen] at hw; omega
            | cons m2 ws' =>
              simp only [splitLen, List.length_cons] at hu hw
              simp only [xorVec, branchDiff]
              have hbit : xor (xor p1 p2) (xor m1 m2) = xor (xor p1 m1) (xor p2 m2) := by
                cases p1 <;> cases p2 <;> cases m1 <;> cases m2 <;> rfl
              rw [hbit, ih us' ws' (by omega) (by omega)]

/-- Surjectivity onto ker(q): any split-space vector with zero branchDiff
    is uniquely of the form embed isSplit s. -/
def unembed (isSplit : List Bool) (v : List Bool) : List Bool :=
  match isSplit, v with
  | [], _ => []
  | true :: ks, p :: _ :: vs => p :: unembed ks vs
  | true :: _, _ => []
  | false :: ks, a :: vs => a :: unembed ks vs
  | false :: _, [] => []

theorem unembed_length (isSplit v : List Bool) (hv : v.length = splitLen isSplit) :
    (unembed isSplit v).length = isSplit.length := by
  induction isSplit generalizing v with
  | nil => simp [unembed]
  | cons k ks ih =>
    cases k with
    | false =>
      cases v with
      | nil => simp [splitLen] at hv; omega
      | cons a vs =>
        simp only [splitLen, List.length_cons] at hv
        simp only [unembed, List.length_cons]
        exact congrArg Nat.succ (ih vs (by omega))
    | true =>
      cases v with
      | nil => simp [splitLen] at hv; omega
      | cons p vs =>
        cases vs with
        | nil => simp [splitLen] at hv; omega
        | cons m vs' =>
          simp only [splitLen, List.length_cons] at hv
          simp only [unembed, List.length_cons]
          exact congrArg Nat.succ (ih vs' (by omega))

theorem embed_unembed_of_zero_diff (isSplit v : List Bool)
    (hv : v.length = splitLen isSplit)
    (h0 : branchDiff isSplit v = List.replicate (numSplit isSplit) false) :
    embed isSplit (unembed isSplit v) = v := by
  induction isSplit generalizing v with
  | nil =>
    cases v with
    | nil => rfl
    | cons _ _ => simp [splitLen] at hv
  | cons k ks ih =>
    cases k with
    | false =>
      cases v with
      | nil => simp [splitLen] at hv; omega
      | cons a vs =>
        simp only [splitLen, List.length_cons] at hv
        simp only [branchDiff, numSplit] at h0
        simp only [unembed, embed]
        exact congrArg (List.cons a) (ih vs (by omega) h0)
    | true =>
      cases v with
      | nil => simp [splitLen] at hv; omega
      | cons p vs =>
        cases vs with
        | nil => simp [splitLen] at hv; omega
        | cons m vs' =>
          simp only [splitLen, List.length_cons] at hv
          simp only [branchDiff, numSplit] at h0
          rw [Nat.add_comm 1, List.replicate_succ] at h0
          have hpm : xor p m = false := (List.cons.inj h0).1
          have hrest : branchDiff ks vs' = List.replicate (numSplit ks) false := (List.cons.inj h0).2
          have heq : p = m := by cases p <;> cases m <;> simp at hpm <;> rfl
          subst heq
          simp only [unembed, embed]
          exact congrArg (fun t => p :: p :: t) (ih vs' (by omega) hrest)

/-- Theorem 2a (QS-1 Part 1 — Root-Kernel Equivalence):
    Given E_tilde and a canonical vector u with E_tilde u = y and q(u) = 1,
    the base system E s = y is solvable iff there exists w in ker(E_tilde) with q(w) = 1. -/
theorem root_kernel_equiv (isSplit : List Bool) (Et : List (List Bool)) (u y : List Bool)
    (hrows : ∀ r, r ∈ Et → r.length = splitLen isSplit)
    (hu_len : u.length = splitLen isSplit)
    (hu_sol : matVec2 Et u = y)
    (hu_diff : branchDiff isSplit u = List.replicate (numSplit isSplit) true) :
    (∃ s : List Bool, s.length = isSplit.length ∧ matVec2 (Et.map (collapseRow isSplit)) s = y) ↔
    (∃ w : List Bool, w.length = splitLen isSplit ∧
        matVec2 Et w = List.replicate Et.length false ∧
        branchDiff isSplit w = List.replicate (numSplit isSplit) true) := by
  constructor
  · rintro ⟨s, hs_len, hs_sol⟩
    refine ⟨xorVec u (embed isSplit s), ?_, ?_, ?_⟩
    · rw [xorVec_length u (embed isSplit s) (by rw [hu_len, embed_length isSplit s hs_len]), hu_len]
    · -- matVec2 Et (u xor ι(s)) = 0 because matVec2 Et u = y = matVec2 Et (ι(s))
      have hEm : matVec2 Et (embed isSplit s) = y := by
        rw [← hs_sol]
        unfold matVec2
        rw [List.map_map]
        apply List.map_congr_left
        intro r hr
        exact dot2_embed isSplit r s (hrows r hr) hs_len
      unfold matVec2 at hu_sol hEm ⊢
      have hzip : ∀ (rows : List (List Bool)),
          (∀ r, r ∈ rows → r.length = splitLen isSplit) →
          rows.map (fun r => dot2 r u) = rows.map (fun r => dot2 r (embed isSplit s)) →
          rows.map (fun r => dot2 r (xorVec u (embed isSplit s))) = List.replicate rows.length false := by
        intro rows
        induction rows with
        | nil => intros; rfl
        | cons r rs ih =>
          intro hrl heq
          simp only [List.map_cons, List.length_cons, List.replicate_succ] at heq ⊢
          have h1 : dot2 r u = dot2 r (embed isSplit s) := (List.cons.inj heq).1
          have h2 := (List.cons.inj heq).2
          have hlen_ue : u.length = (embed isSplit s).length := by
            rw [hu_len, embed_length isSplit s hs_len]
          rw [dot2_xorVec_right r u (embed isSplit s) hlen_ue, h1, xor_self_bool]
          exact congrArg (List.cons false) (ih (fun x hx => hrl x (List.mem_cons_of_mem r hx)) h2)
      exact hzip Et hrows (hu_sol.trans hEm.symm)
    · rw [branchDiff_xorVec isSplit u (embed isSplit s) hu_len (embed_length isSplit s hs_len),
          hu_diff, branchDiff_embed isSplit s hs_len]
      have hxf : ∀ n : Nat, xorVec (List.replicate n true) (List.replicate n false) =
          List.replicate n true := by
        intro n
        induction n with
        | zero => rfl
        | succ n ih =>
          simp only [List.replicate_succ, xorVec, xor_false_bool]
          exact congrArg (List.cons true) ih
      exact hxf (numSplit isSplit)
  · rintro ⟨w, hw_len, hw_ker, hw_diff⟩
    let v := xorVec u w
    have hv_len : v.length = splitLen isSplit := by
      rw [xorVec_length u w (hu_len.trans hw_len.symm), hu_len]
    have hv_diff : branchDiff isSplit v = List.replicate (numSplit isSplit) false := by
      rw [branchDiff_xorVec isSplit u w hu_len hw_len, hu_diff, hw_diff]
      have hxt : ∀ n : Nat, xorVec (List.replicate n true) (List.replicate n true) =
          List.replicate n false := by
        intro n
        induction n with
        | zero => rfl
        | succ n ih =>
          simp only [List.replicate_succ, xorVec, xor_self_bool]
          exact congrArg (List.cons false) ih
      exact hxt (numSplit isSplit)
    let s := unembed isSplit v
    have hs_len : s.length = isSplit.length := unembed_length isSplit v hv_len
    have hem : embed isSplit s = v := embed_unembed_of_zero_diff isSplit v hv_len hv_diff
    refine ⟨s, hs_len, ?_⟩
    rw [← hu_sol]
    unfold matVec2 at hw_ker ⊢
    rw [List.map_map]
    have hstep : ∀ (rows : List (List Bool)),
        (∀ r, r ∈ rows → r.length = splitLen isSplit) →
        rows.map (fun r => dot2 r w) = List.replicate rows.length false →
        rows.map (fun r => dot2 (collapseRow isSplit r) s) = rows.map (fun r => dot2 r u) := by
      intro rows
      induction rows with
      | nil => intros; rfl
      | cons r rs ih =>
        intro hrl hker
        simp only [List.map_cons, List.length_cons, List.replicate_succ] at hker ⊢
        have hw0 : dot2 r w = false := (List.cons.inj hker).1
        have hrest := (List.cons.inj hker).2
        have hdot : dot2 (collapseRow isSplit r) s = dot2 r u := by
          rw [← dot2_embed isSplit r s (hrl r (List.mem_cons_self)) hs_len, hem]
          change dot2 r (xorVec u w) = dot2 r u
          rw [dot2_xorVec_right r u w (hu_len.trans hw_len.symm), hw0, xor_false_bool]
        rw [hdot, ih (fun x hx => hrl x (List.mem_cons_of_mem r hx)) hrest]
    exact hstep Et hrows hw_ker

/-- Theorem 2a (QS-1 Part 2 — Dimension-1 Criterion for Blum Semiprimes):
    If every w in ker(E_tilde) satisfies branchDiff w = 0 (for instance when
    ker(E_tilde) = {0, ι(c_p)}) and at least one split prime l ≡ 3 (mod 4) exists,
    then E s = y has NO solution (Δ_N = 1). -/
theorem zero_diff_kernel_forces_split (isSplit : List Bool) (Et : List (List Bool)) (u y : List Bool)
    (hrows : ∀ r, r ∈ Et → r.length = splitLen isSplit)
    (hu_len : u.length = splitLen isSplit)
    (hu_sol : matVec2 Et u = y)
    (hu_diff : branchDiff isSplit u = List.replicate (numSplit isSplit) true)
    (hpos : 0 < numSplit isSplit)
    (hker_zero : ∀ w : List Bool, w.length = splitLen isSplit →
        matVec2 Et w = List.replicate Et.length false →
        branchDiff isSplit w = List.replicate (numSplit isSplit) false) :
    ¬ ∃ s : List Bool, s.length = isSplit.length ∧ matVec2 (Et.map (collapseRow isSplit)) s = y := by
  intro hex
  obtain ⟨w, hw_len, hw_ker, hw_diff⟩ :=
    (root_kernel_equiv isSplit Et u y hrows hu_len hu_sol hu_diff).mp hex
  have h0 := hker_zero w hw_len hw_ker
  have heq : List.replicate (numSplit isSplit) true = List.replicate (numSplit isSplit) false :=
    hw_diff.symm.trans h0
  cases hn : numSplit isSplit with
  | zero => omega
  | succ m =>
    rw [hn, List.replicate_succ, List.replicate_succ] at heq
    have htf : true = false := (List.cons.inj heq).1
    cases htf

/-- Linear combination of rows of E_tilde weighted by a dual selector λ. -/
def rowComb (n : Nat) : List (List Bool) → List Bool → List Bool
  | [], _ => List.replicate n false
  | _, [] => List.replicate n false
  | r :: rs, true :: ls => xorVec r (rowComb n rs ls)
  | _ :: rs, false :: ls => rowComb n rs ls

theorem dot2_replicate_false (n : Nat) (w : List Bool) :
    dot2 (List.replicate n false) w = false := by
  induction n generalizing w with
  | zero => simp [dot2]
  | succ n ih =>
    cases w with
    | nil => simp [dot2]
    | cons a ws =>
      simp only [List.replicate_succ, dot2, Bool.false_and, Bool.false_xor]
      exact ih ws

theorem rowComb_length (n : Nat) (Et : List (List Bool)) (lam : List Bool)
    (hrows : ∀ r, r ∈ Et → r.length = n) :
    (rowComb n Et lam).length = n := by
  induction Et generalizing lam with
  | nil => simp [rowComb]
  | cons r rs ih =>
    cases lam with
    | nil => simp [rowComb]
    | cons b ls =>
      have hr : r.length = n := hrows r List.mem_cons_self
      have hrs : ∀ x, x ∈ rs → x.length = n := fun x hx => hrows x (List.mem_cons_of_mem r hx)
      cases b with
      | false => exact ih ls hrs
      | true =>
        simp only [rowComb]
        rw [xorVec_length r (rowComb n rs ls) (hr.trans (ih ls hrs).symm), hr]

/-- Any dual row combination vanishes on every vector w in ker(E_tilde). -/
theorem dot2_rowComb_kernel (n : Nat) (Et : List (List Bool)) (lam w : List Bool)
    (hrows : ∀ r, r ∈ Et → r.length = n)
    (hker : matVec2 Et w = List.replicate Et.length false) :
    dot2 (rowComb n Et lam) w = false := by
  induction Et generalizing lam with
  | nil =>
    simp only [rowComb]
    exact dot2_replicate_false n w
  | cons r rs ih =>
    cases lam with
    | nil =>
      simp only [rowComb]
      exact dot2_replicate_false n w
    | cons b ls =>
      simp only [matVec2, List.map_cons, List.length_cons, List.replicate_succ] at hker
      have hr0 : dot2 r w = false := (List.cons.inj hker).1
      have hrest : matVec2 rs w = List.replicate rs.length false := (List.cons.inj hker).2
      have hrs : ∀ x, x ∈ rs → x.length = n := fun x hx => hrows x (List.mem_cons_of_mem r hx)
      cases b with
      | false => exact ih ls hrs hrest
      | true =>
        simp only [rowComb]
        have hlen : r.length = (rowComb n rs ls).length :=
          (hrows r List.mem_cons_self).trans (rowComb_length n rs ls hrs).symm
        rw [dot2_xorVec_left r (rowComb n rs ls) w hlen, hr0, ih ls hrs hrest]
        rfl

/-- Theorem 2a (QS-1 Part 3 — Single-Prime Witness Criterion):
    If a dual row combination of E_tilde has dot product 1 against every vector
    with q(w) = 1 (i.e. equals the branch-pair indicator e_(l,+) + e_(l,-) of a
    single prime l ≡ 3 mod 4), then Δ_N = 1 unconditionally. -/
theorem single_prime_witness_forces_split
    (isSplit : List Bool) (Et : List (List Bool)) (u y lam : List Bool)
    (hrows : ∀ r, r ∈ Et → r.length = splitLen isSplit)
    (hu_len : u.length = splitLen isSplit)
    (hu_sol : matVec2 Et u = y)
    (hu_diff : branchDiff isSplit u = List.replicate (numSplit isSplit) true)
    (hwitness : ∀ w : List Bool, w.length = splitLen isSplit →
        branchDiff isSplit w = List.replicate (numSplit isSplit) true →
        dot2 (rowComb (splitLen isSplit) Et lam) w = true) :
    ¬ ∃ s : List Bool, s.length = isSplit.length ∧ matVec2 (Et.map (collapseRow isSplit)) s = y := by
  intro hex
  obtain ⟨w, hw_len, hw_ker, hw_diff⟩ :=
    (root_kernel_equiv isSplit Et u y hrows hu_len hu_sol hu_diff).mp hex
  have h1 := hwitness w hw_len hw_diff
  have h0 := dot2_rowComb_kernel (splitLen isSplit) Et lam w hrows hw_ker
  rw [h0] at h1
  cases h1

#print axioms dot2_xorVec_right
#print axioms dot2_embed
#print axioms branchDiff_embed
#print axioms root_kernel_equiv
#print axioms zero_diff_kernel_forces_split
#print axioms dot2_rowComb_kernel
#print axioms single_prime_witness_forces_split

end RootKernel
