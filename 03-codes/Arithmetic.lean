import Std

/-!
Preprint III, Section 4, Lemma 6. A zero-sum integer dependence among
the correction and incidence columns cancels all auxiliary bases and
the common multiplier in the group of units. This file proves the
group arithmetic and the concrete modular conclusion from (7).
-/

namespace OrderCertificate

variable {ι : Type} {N : Nat}

/-- A reduced natural representative and a checked reduced inverse. -/
structure UnitMod (N : Nat) where
  val : Nat
  inv : Nat
  reduced : val % N = val
  reducedInv : inv % N = inv
  ok : val * inv % N = 1 % N

namespace UnitMod

def of (a b : Nat) (ok : a*b % N = 1 % N) : UnitMod N where
  val := a % N
  inv := b % N
  reduced := Nat.mod_mod _ _
  reducedInv := Nat.mod_mod _ _
  ok := (Nat.mul_mod _ _ _).symm.trans ok

instance : One (UnitMod N) := ⟨of 1 1 (by simp)⟩

instance : Mul (UnitMod N) where
  mul x y := of (x.val * y.val) (x.inv * y.inv) (by
    rw [show x.val*y.val*(x.inv*y.inv) = x.val*x.inv*(y.val*y.inv) by ac_rfl,
        Nat.mul_mod, x.ok, y.ok, ← Nat.mul_mod, Nat.one_mul])

def flip (x : UnitMod N) : UnitMod N :=
  ⟨x.inv,x.val,x.reducedInv,x.reduced,by rw [Nat.mul_comm,x.ok]⟩

theorem mul_val (x y : UnitMod N) : (x*y).val = x.val*y.val % N := rfl
theorem mul_inv (x y : UnitMod N) : (x*y).inv = x.inv*y.inv % N := rfl
theorem one_val : (1 : UnitMod N).val = 1 % N := rfl
theorem one_inv : (1 : UnitMod N).inv = 1 % N := rfl

theorem ext_pair {x y : UnitMod N} (v : x.val = y.val) (i : x.inv = y.inv) :
    x = y := by
  cases x; cases y
  simp_all

theorem ext_val {x y : UnitMod N} (e : x.val = y.val) : x = y := by
  apply ext_pair e
  calc
    x.inv = x.inv * (1 % N) % N := by
      rw [Nat.mul_mod_mod, Nat.mul_one, x.reducedInv]
    _ = x.inv * (y.val * y.inv) % N := by rw [← y.ok,Nat.mul_mod_mod]
    _ = x.inv * x.val * y.inv % N := by rw [Nat.mul_assoc,e]
    _ = y.inv := by
      rw [Nat.mul_comm x.inv, ← Nat.mod_mul_mod, x.ok, Nat.mod_mul_mod,
          Nat.one_mul, y.reducedInv]

end UnitMod

/-- Only the abelian group laws used for cancellation. -/
class Laws (G : Type) [Mul G] [One G] where
  inv : G → G
  assoc : ∀ x y z : G, x * y * z = x * (y * z)
  comm : ∀ x y : G, x * y = y * x
  right : ∀ x : G, x * 1 = x
  cancel : ∀ x : G, inv x * x = 1

instance : Laws (UnitMod N) where
  inv := UnitMod.flip
  assoc x y z := by
    apply UnitMod.ext_val
    simp only [UnitMod.mul_val,Nat.mod_mul_mod,Nat.mul_mod_mod,Nat.mul_assoc]
  comm x y := by
    apply UnitMod.ext_val
    rw [UnitMod.mul_val, UnitMod.mul_val, Nat.mul_comm]
  right x := by
    apply UnitMod.ext_val
    rw [UnitMod.mul_val,UnitMod.one_val,Nat.mul_mod_mod,Nat.mul_one,x.reduced]
  cancel x := by
    apply UnitMod.ext_val
    change x.inv * x.val % N = 1 % N
    rw [Nat.mul_comm,x.ok]

variable {G : Type} [Mul G] [One G] [Laws G]

def npow (a : G) : Nat → G
  | 0 => 1
  | k+1 => npow a k * a

def zpow (a : G) : Int → G
  | .ofNat k => npow a k
  | .negSucc k => npow (Laws.inv a) (k+1)

/-- Integer pairing with a sparse list of row coefficients. -/
def dot (z : List (ι × Int)) (u : ι → Int) : Int :=
  (z.map (fun p => p.2 * u p.1)).sum

def rowProduct : List (ι → Int) → List G → ι → G
  | c::cs, b::bs, i => zpow b (c i) * rowProduct cs bs i
  | _, _, _ => 1

/-- Every observation uses the same multiplier and auxiliary bases.
The length constraint rules out a truncated row product. -/
def Observations (T : List (ι → Int)) (u : ι → Int) (a g : G)
    (bs : List G) : Prop :=
  T.length = bs.length ∧ ∀ i, g * zpow a (u i) = rowProduct T bs i


open Laws

theorem left (a : G) : 1*a = a := by rw [comm,right]

private theorem cancel_right {x y a : G} (h : x*a = y*a) : x=y := by
  have t := congrArg (fun z => z * inv a) h
  rwa [assoc,assoc,comm a (inv a),cancel,right,right] at t

private theorem shuffle (x y z t : G) : x*y*(z*t) = x*z*(y*t) := by
  rw [← assoc, assoc x y z, comm y z, ← assoc, assoc (x*z)]

private theorem integer_induction {P : Int → Prop}
    (base : P 0) (up : ∀ i, P i → P (i+1)) (down : ∀ i, P (i+1) → P i)
    (k : Int) : P k := by
  have h (n : Nat) : P (n : Int) ∧ P (-(n : Int)) := by
    induction n with
    | zero => simp [base]
    | succ n ih =>
      constructor
      · exact up n ih.1
      · exact down _ (by rw [show -(↑n.succ : Int)+1 = -↑n by omega];exact ih.2)
  cases k with
  | ofNat n => exact (h n).1
  | negSucc n => exact (h (n+1)).2

theorem zpow_zero (a : G) : zpow a 0 = 1 := rfl
theorem zpow_nat (a : G) (k : Nat) : zpow a (k : Int) = npow a k := rfl

theorem zpow_neg_nat (a : G) (k : Nat) :
    zpow a (-(k : Int)) = npow (inv a) k := by
  cases k <;> rfl

theorem zpow_succ (a : G) (k : Int) : zpow a (k+1) = zpow a k * a := by
  cases k with
  | ofNat n => rfl
  | negSucc n =>
    rw [show Int.negSucc n + 1 = -(n : Int) by omega, zpow_neg_nat]
    change npow (inv a) n = npow (inv a) n * inv a * a
    rw [assoc,cancel,right]

theorem zpow_add (a : G) (i j : Int) :
    zpow a (i+j) = zpow a i * zpow a j := by
  induction j using integer_induction with
  | base => rw [Int.add_zero,zpow_zero,right]
  | up j ih => rw [← Int.add_assoc,zpow_succ,zpow_succ,ih,assoc]
  | down j ih =>
    rw [← Int.add_assoc,zpow_succ,zpow_succ,← assoc] at ih
    exact cancel_right ih

theorem zpow_compose (a : G) (i j : Int) :
    zpow (zpow a i) j = zpow a (j*i) := by
  induction j using integer_induction with
  | base => rw [Int.zero_mul,zpow_zero,zpow_zero]
  | up j ih => rw [Int.add_mul,Int.one_mul,zpow_succ,zpow_add,ih]
  | down j ih =>
    rw [Int.add_mul,Int.one_mul,zpow_succ,zpow_add] at ih
    exact cancel_right ih

theorem zpow_product (a b : G) (i : Int) :
    zpow (a*b) i = zpow a i * zpow b i := by
  induction i using integer_induction with
  | base => rw [zpow_zero,zpow_zero,zpow_zero,right]
  | up i ih => rw [zpow_succ,zpow_succ,zpow_succ,ih,shuffle]
  | down i ih =>
    rw [zpow_succ,zpow_succ,zpow_succ,shuffle (zpow a i)] at ih
    exact cancel_right ih

theorem zpow_one (i : Int) : zpow (1 : G) i = 1 := by
  induction i using integer_induction with
  | base => rfl
  | up i ih => rw [zpow_succ,ih,right]
  | down i ih => rwa [zpow_succ,right] at ih


/-- Product of row values raised to the signed coefficients in z. -/
def combine : List (ι × Int) → (ι → G) → G
  | [], _ => 1
  | (i,k)::z, f => zpow (f i) k * combine z f

theorem combine_mul (z : List (ι × Int)) (f g : ι → G) :
    combine z (fun i => f i * g i) = combine z f * combine z g := by
  induction z with
  | nil => rw [combine,combine,combine,right]
  | cons p z ih =>
    obtain ⟨i,k⟩ := p
    rw [combine,combine,combine,zpow_product,ih,shuffle]

theorem combine_const (z : List (ι × Int)) (g : G) :
    combine z (fun _ => g) = zpow g (z.map Prod.snd).sum := by
  induction z with
  | nil => rfl
  | cons p z ih =>
    obtain ⟨i,k⟩ := p
    rw [combine,ih,List.map_cons,List.sum_cons,zpow_add]

theorem combine_col (z : List (ι × Int)) (a : G) (u : ι → Int) :
    combine z (fun i => zpow a (u i)) = zpow a (dot z u) := by
  induction z with
  | nil => rfl
  | cons p z ih =>
    obtain ⟨i,k⟩ := p
    rw [combine,ih,zpow_compose]
    change _ = zpow a (k * u i + dot z u)
    rw [zpow_add]

theorem combine_aux (z : List (ι × Int)) (T : List (ι → Int)) (bs : List G)
    (len : T.length = bs.length)
    (ann : ∀ b ∈ T, dot z b = 0) : combine z (rowProduct T bs) = 1 := by
  induction T generalizing bs with
  | nil =>
    cases bs with
    | nil =>
      change combine z (fun _ => 1) = (1 : G)
      rw [combine_const,zpow_one]
    | cons => simp at len
  | cons c T ih =>
    cases bs with
    | nil => simp at len
    | cons b bs =>
      have hz := ann c List.mem_cons_self
      have tail := ih bs (Nat.succ.inj len) (fun x hx =>
        ann _ (List.mem_cons_of_mem _ hx))
      change combine z (fun i => zpow b (c i) * rowProduct T bs i) = 1
      rw [combine_mul,combine_col,hz,zpow_zero,tail,right]

/-- Group part of Lemma 6. The exponent is the signed sum over all
    chosen rows, still before taking its absolute value. -/
theorem signed_certificate {T : List (ι → Int)} {u : ι → Int}
    {a g : G} {bs : List G}
    (obs : Observations T u a g bs)
    (z : List (ι × Int)) (ann : ∀ b ∈ T, dot z b = 0)
    (zero : (z.map Prod.snd).sum = 0) : zpow a (dot z u) = 1 := by
  have eq : (fun i => g * zpow a (u i)) = rowProduct T bs := funext obs.2
  have h := combine_aux z T bs obs.1 ann
  rw [← eq,combine_mul z (fun _ => g) (fun i => zpow a (u i)),
      combine_const, combine_col, zero, zpow_zero,left] at h
  exact h

theorem abs_power {a : G} {k : Int} (hk : zpow a k = 1) :
    npow a k.natAbs = 1 := by
  by_cases h : 0 ≤ k
  · rw [← zpow_nat, Int.natAbs_of_nonneg h,hk]
  have e := zpow_add a k (-k)
  rw [Int.add_right_neg, zpow_zero, hk, left] at e
  rw [← zpow_nat, show (k.natAbs : Int) = -k by omega, ← e]

theorem mod_nat_power (a : UnitMod N) (k : Nat) :
    (npow a k).val = a.val^k % N := by
  induction k with
  | zero => rw [Nat.pow_zero]; rfl
  | succ k ih =>
    rw [npow, UnitMod.mul_val, ih, Nat.mod_mul_mod, Nat.pow_succ]

/-- A concrete positive modular certificate, including negative row
    coefficients, signs in u, and cancellation of the shared multiplier. -/
theorem order_certificate {T : List (ι → Int)} {u : ι → Int}
    {a g : UnitMod N} {bs : List (UnitMod N)}
    (hN : 1 < N) (obs : Observations T u a g bs)
    (z : List (ι × Int)) (ann : ∀ b ∈ T, dot z b = 0)
    (zero : (z.map Prod.snd).sum = 0) (ne : dot z u ≠ 0) :
    0 < (dot z u).natAbs ∧ a.val ^ (dot z u).natAbs % N = 1 := by
  have h := abs_power (signed_certificate obs z ann zero)
  refine ⟨Int.natAbs_pos.mpr ne, ?_⟩
  rw [← mod_nat_power, h, UnitMod.one_val,Nat.mod_eq_of_lt hN]



/-- Extended Euclid. This construction allows callers to build units
    from a gcd test without supplying inverse data. -/
def bezout (m n : Nat) : Int × Int :=
  if _ : m = 0 then (0,1)
  else
    let r := bezout (n%m) m
    (r.2 - (n/m : Nat) * r.1, r.1)
termination_by m
decreasing_by exact Nat.mod_lt _ (by omega)

theorem bezout_eq (m n : Nat) :
    (m : Int) * (bezout m n).1 + (n : Int) * (bezout m n).2 = ↑(m.gcd n) := by
  induction m,n using Nat.gcd.induction with
  | H0 n => rw [bezout]; simp
  | H1 m n hm ih =>
    rw [bezout,dite_eq_right (Nat.ne_of_gt hm),Nat.gcd_rec,← ih]
    dsimp only
    have e : (n : Int) = ↑(n%m) + ↑m * ↑(n/m) := by
      exact_mod_cast (Nat.mod_add_div n m).symm
    rw [Int.mul_sub,← Int.mul_assoc]
    have h := congrArg (fun z : Int => z * (bezout (n%m) m).1) e
    rw [Int.add_mul] at h
    omega

def inverse (m n : Nat) := ((bezout m n).1 % (n : Int)).toNat

theorem inverse_ok {m n : Nat} (hn : 1 < n) (cop : Nat.Coprime m n) :
    m * inverse m n % n = 1 % n := by
  have hb := bezout_eq m n
  rw [Nat.coprime_iff_gcd_eq_one.mp cop] at hb
  have h := congrArg (fun z : Int => z % (n : Int)) hb
  change ((m : Int) * (bezout m n).1 + (n : Int) * (bezout m n).2) % (n : Int) = (1: Int) % n at h
  rw [Int.add_mul_emod_self_left] at h
  have e : (inverse m n : Int) = (bezout m n).1 % n :=
    Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))
  apply Int.ofNat_inj.mp
  rw [Int.natCast_emod,Int.natCast_mul,e,Int.natCast_emod,Int.natCast_one,← h,Int.mul_emod,
      Int.emod_emod,← Int.mul_emod]

def UnitMod.fromCoprime (a : Nat) (hN : 1 < N) (cop : Nat.Coprime a N) : UnitMod N :=
  UnitMod.of a (inverse a N) (inverse_ok hN cop)

/-- The conclusion for an unnormalized natural base. -/
theorem certificate_of_coprime {T : List (ι → Int)} {u : ι → Int}
    {a : Nat} {g : UnitMod N} {bs : List (UnitMod N)}
    (hN : 1 < N) (cop : Nat.Coprime a N)
    (obs : Observations T u (UnitMod.fromCoprime a hN cop) g bs)
    (z : List (ι × Int)) (ann : ∀ b ∈ T, dot z b = 0)
    (zero : (z.map Prod.snd).sum = 0) (ne : dot z u ≠ 0) :
    0 < (dot z u).natAbs ∧ a ^ (dot z u).natAbs % N = 1 := by
  obtain ⟨pos,eq⟩ := order_certificate hN obs z ann zero ne
  exact ⟨pos, (Nat.pow_mod a (dot z u).natAbs N).trans eq⟩

#print axioms UnitMod.ext_val
#print axioms signed_certificate
#print axioms order_certificate
#print axioms inverse_ok
#print axioms certificate_of_coprime
end OrderCertificate

