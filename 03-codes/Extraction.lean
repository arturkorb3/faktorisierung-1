import Digits
import Witness
import Arithmetic

/-!
Preprint III, Lemma 6, arithmetic assertion. All integer coefficients and
the explicit modular exponent are linked to the original rational rank
increase. No determinant, kernel vector or inverse is supplied by the caller.
The time cost of constructing the witness is outside this theorem.
-/

namespace RankMinor
open RationalRank

variable {ι : Type} {n N : Nat}

/-- The output is tied to a short dependence, rather than an arbitrary
multiple of the order known to exist in a finite group. -/
def Certificate (T : List (ι → Int)) (color : ι → Fin n) (neg : ι → Bool)
    (L H R a N : Nat) (z : List (ι × Int)) : Prop :=
  z.length ≤ R+1 ∧
  (∀ p ∈ z, p.2.natAbs ≤ H^R) ∧
  (∀ b ∈ T, dot z b = 0) ∧ (z.map Prod.snd).sum = 0 ∧
  (∃ b ∈ digits color neg, dot z b ≠ 0) ∧
  let E := (dot z (exponent color neg L)).natAbs
  0 < E ∧ E < L^(n+1) ∧ a^E % N = 1

/-- Lemma 6 from the actual modular observations (7), the row and
rank bounds and the spacing (8). -/
theorem exponent_extraction (T : List (ι → Int)) (color : ι → Fin n)
    (neg : ι → Bool) (L H R a : Nat) (hN : 1 < N)
    (g : OrderCertificate.UnitMod N) (bs : List (OrderCertificate.UnitMod N))
    (cop : Nat.Coprime a N)
    (obs : OrderCertificate.Observations T (exponent color neg L)
      (OrderCertificate.UnitMod.fromCoprime a hN cop) g bs)
    (constant : Span (T.map lift) (fun _ => 1))
    (rk : rank (T.map lift) ≤ R)
    (bound : ∀ i, (T.map (fun b => (b i).natAbs)).sum ≤ H)
    (hm : 2 ≤ H) (space : 2*(R+1)*H^(R+1) < L)
    (gain : rank (T.map lift) < rank (T.map lift ++ (digits color neg).map lift)) :
    ∃ z, Certificate T color neg L H R a N z := by
  obtain ⟨b,hb,out⟩ := rank_fresh T (digits color neg) gain
  obtain ⟨z,len,sz,kill,ne⟩ := small_witness T b H bound out
  have short : z.length ≤ R+1 := by omega
  have wt : ∀ p ∈ z, p.2.natAbs ≤ H^R :=
    fun p hp => Nat.le_trans (sz p hp) (Nat.pow_le_pow_right (by omega) rk)
  have ex : ∃ b ∈ digits color neg, dot z b ≠ 0 := ⟨b,hb,ne⟩
  have spacing : z.length * H^R < L := by
    exact Nat.lt_of_le_of_lt (Nat.mul_le_mul (by omega : z.length ≤ 2*(R+1))
      (Nat.pow_le_pow_right (by omega : 0 < H) (by omega : R ≤ R+1))) space
  have hz : (z.map Prod.snd).sum = 0 := by
    rw [← dot_one]
    apply dot_span kill
    have eq1 : lift (fun _ : ι => 1) = fun _ => 1 := by
      funext i; exact Rat.intCast_one
    rw [eq1]
    exact constant
  obtain ⟨nz,upper⟩ := signed_exponent color neg L (H^R) z wt spacing ex
  obtain ⟨pos,ok⟩ := OrderCertificate.certificate_of_coprime hN cop obs z kill hz nz
  exact ⟨z,short,wt,kill,hz,ex,pos,upper,ok⟩

#print axioms exponent_extraction
end RankMinor
