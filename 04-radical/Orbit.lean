import Std

/-!
Finite witness accounting for the adaptive cover theorem.

Each packet is for one odd prime r. Each entry records the degree f of
an irreducible factor and the exponent a of an eigenvalue order 2^a.
The Frobenius argument supplies the packets, the dimension bound, and
the existence of witnesses. Neither a choice of distinct witnesses nor
either cost inequality is assumed. The logarithmic bound is stated
exactly in integers by exponentiating both sides.
-/
namespace Orbit

structure Entry where
  degree : Nat
  exponent : Nat

structure Packet where
  base : Nat
  entries : List Entry

def Valid (d : Nat) (p : Packet) : Prop :=
  1 < p.base ∧ (p.entries.map Entry.degree).sum ≤ d ∧
  ∀ x ∈ p.entries, 0 < x.degree ∧ 2^x.exponent ∣ p.base^x.degree - 1

def spectrum (ps : List Packet) : List Nat :=
  ps.flatMap (fun p => p.entries.map Entry.exponent)

def Witnesses (ks orders : List Nat) : Prop :=
  ∀ k ∈ ks, k ∈ orders ∨ k+1 ∈ orders

theorem entry_bounds {r : Nat} (hr : 1 < r) (xs : List Entry)
    (h : ∀ x ∈ xs, 0 < x.degree ∧ 2^x.exponent ∣ r^x.degree - 1) :
    xs.length ≤ (xs.map Entry.degree).sum ∧
    2^(xs.map Entry.exponent).sum ≤ r^(xs.map Entry.degree).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hd,hdiv⟩ := h x (by simp)
    have hpow := Nat.one_lt_pow (Nat.ne_of_gt hd) hr
    have hle : 2^x.exponent ≤ r^x.degree :=
      Nat.le_trans (Nat.le_of_dvd (by omega) hdiv) (Nat.sub_le _ _)
    obtain ⟨hlen,hcost⟩ := ih (fun y hy => h y (by simp [hy]))
    simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.pow_add]
    exact ⟨by omega, Nat.mul_le_mul hle hcost⟩

theorem packet_bounds (d : Nat) (ps : List Packet) (h : ∀ p ∈ ps, Valid d p) :
    (spectrum ps).length ≤ d * ps.length ∧
    2^(spectrum ps).sum ≤ (ps.map Packet.base).prod ^ d := by
  induction ps with
  | nil => simp [spectrum]
  | cons p ps ih =>
    obtain ⟨hr,hd,hf⟩ := h p (by simp)
    obtain ⟨hlen,hcost⟩ := entry_bounds hr p.entries hf
    obtain ⟨hlen',hcost'⟩ := ih (fun q hq => h q (by simp [hq]))
    have hp : 2^(p.entries.map Entry.exponent).sum ≤ p.base^d :=
      Nat.le_trans hcost (Nat.pow_le_pow_right (by omega) hd)
    have eq : spectrum (p :: ps) = p.entries.map Entry.exponent ++ spectrum ps := rfl
    rw [eq, List.length_append, List.length_map, List.length_cons, Nat.mul_succ,
      List.sum_append, Nat.pow_add, List.map_cons, List.prod_cons, Nat.mul_pow]
    exact ⟨by omega, Nat.mul_le_mul hp hcost'⟩

theorem erase_sum {xs : List Nat} {a : Nat} (h : a ∈ xs) :
    xs.sum = a + (xs.erase a).sum := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    by_cases he : x = a
    · subst x
      simp
    · have hmem : a ∈ xs := by simpa [Ne.symm he] using h
      rw [List.erase_cons_tail (by simpa using he : ¬(x == a) = true),
        List.sum_cons, List.sum_cons, ih hmem]
      omega

/-- Erase one witness of the first index. The gap between indices
    guarantees that no later witness is lost. -/
theorem disjoint_charges (ks orders : List Nat)
    (sep : ks.Pairwise (fun i j => i+1 < j)) (hits : Witnesses ks orders) :
    ks.length ≤ orders.length ∧ ks.sum ≤ orders.sum := by
  induction ks generalizing orders with
  | nil => simp
  | cons k ks ih =>
    obtain ⟨hgap,hsep⟩ := List.pairwise_cons.mp sep
    have hex : ∃ a ∈ orders, k ≤ a ∧ a ≤ k+1 := by
      rcases hits k (by simp) with h | h
      · exact ⟨k, h, by omega⟩
      · exact ⟨k+1, h, by omega⟩
    obtain ⟨a,ha,h₁,h₂⟩ := hex
    have kept : Witnesses ks (orders.erase a) := by
      intro j hj
      have := hgap j hj
      rw [List.mem_erase_of_ne (by omega : j ≠ a),
          List.mem_erase_of_ne (by omega : j+1 ≠ a)]
      exact hits j (by simp [hj])
    obtain ⟨hlen,hsum⟩ := ih _ hsep kept
    have he := (List.perm_cons_erase ha).length_eq
    rw [List.length_cons] at he
    rw [List.length_cons, List.sum_cons, erase_sum ha]
    omega

/-- The two inequalities of (18), in the order count, exponential cost. -/
theorem orbit_budget (d : Nat) (ps : List Packet) (ks : List Nat)
    (valid : ∀ p ∈ ps, Valid d p)
    (sep : ks.Pairwise (fun i j => i+1 < j))
    (hits : Witnesses ks (spectrum ps)) :
    ks.length ≤ d * ps.length ∧ 2^ks.sum ≤ (ps.map Packet.base).prod ^ d := by
  obtain ⟨ha,hb⟩ := disjoint_charges ks _ sep hits
  obtain ⟨hc,hd⟩ := packet_bounds d ps valid
  exact ⟨Nat.le_trans ha hc, Nat.le_trans (Nat.pow_le_pow_right (by decide) hb) hd⟩

/-- The first m stages, with first index k. -/
def stages (k : Nat) : Nat → List Nat
  | 0 => []
  | m+1 => k :: stages (k+2) m

theorem stages_info (k m : Nat) (hk : 0 < k) :
    (∀ i ∈ stages k m, k ≤ i) ∧
    (stages k m).Pairwise (fun i j => i+1 < j) ∧
    (stages k m).length = m ∧
    (stages k m).sum = m * m + m * (k-1) := by
  induction m generalizing k with
  | zero => simp [stages]
  | succ m ih =>
    obtain ⟨hmin,hsep,hlen,heq⟩ := ih (k+2) (by omega)
    rw [stages, List.pairwise_cons, List.length_cons, hlen, List.sum_cons, heq]
    refine ⟨?_, ⟨?_, hsep⟩, rfl, ?_⟩
    · intro i hi
      rcases List.mem_cons.mp hi with rfl | hi
      · exact Nat.le_refl _
      · exact Nat.le_trans (by omega) (hmin _ hi)
    · intro i hi
      have := hmin i hi
      omega
    · rw [show k+2-1 = (k-1)+2 by omega, Nat.mul_add m (k-1) 2,
        Nat.succ_mul m (m+1), Nat.mul_succ m m, Nat.succ_mul m (k-1)]
      omega

/-- A prefix of m unsuccessful stages forces a quadratic exponent
    budget and requires at least m / d packets. -/
theorem adaptive_budget (d : Nat) (ps : List Packet) (k m : Nat)
    (hk : 0 < k) (valid : ∀ p ∈ ps, Valid d p)
    (hits : Witnesses (stages k m) (spectrum ps)) :
    m ≤ d * ps.length ∧ 2^(m*m) ≤ (ps.map Packet.base).prod ^ d := by
  obtain ⟨_,hsep,hlen,hsum⟩ := stages_info k m hk
  obtain ⟨hcount,hcost⟩ := orbit_budget d ps _ valid hsep hits
  rw [hlen] at hcount
  rw [hsum] at hcost
  exact ⟨hcount, Nat.le_trans (Nat.pow_le_pow_right (by decide)
    (Nat.le_add_right _ _)) hcost⟩

/-- The public bit budget is a valid cutoff. The size estimate is
    supplied by divisibility of the odd radical into a covering product. -/
theorem cutoff (d : Nat) (ps : List Packet) (k m S : Nat)
    (hk : 0 < k) (valid : ∀ p ∈ ps, Valid d p)
    (size : (ps.map Packet.base).prod ≤ 2^S)
    (past : d*S < (stages k m).sum) :
    ¬ Witnesses (stages k m) (spectrum ps) := by
  intro hits
  have sep := (stages_info k m hk).2.1
  have cost := (orbit_budget d ps _ valid sep hits).2
  have up := Nat.le_trans cost (Nat.pow_le_pow_left size d)
  rw [← Nat.pow_mul, Nat.mul_comm S d] at up
  exact (Nat.not_le_of_lt past) ((Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp up)

end Orbit

#print axioms Orbit.orbit_budget
#print axioms Orbit.adaptive_budget
#print axioms Orbit.cutoff
