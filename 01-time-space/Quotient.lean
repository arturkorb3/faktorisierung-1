import Std

/-! The two calls in the prescribed-base construction have the same numerator
    h = t*m - 1. This file checks the composition of their certificates
    directly in Nat modulo N. No division in a residue ring is postulated.
    The input m' is an inverse certificate for m. The inputs e and f are
    obtained by a separate argument in the manuscript. -/
namespace TwoQuotients

theorem liftPower {x y N : Nat} (h : x % N = y % N) (k : Nat) :
    x ^ k % N = y ^ k % N := by
  rw [Nat.pow_mod, h, ← Nat.pow_mod]

theorem liftProduct {x y N : Nat} (h : x % N = y % N) (k : Nat) :
    x * k % N = y * k % N := by
  rw [Nat.mul_mod, h, ← Nat.mul_mod]

theorem cancelPower (N m m' t k : Nat) (inv : m * m' % N = 1 % N)
    (h : (t*m)^k % N = m^k % N) : t^k % N = 1 % N := by
  have pair : (m*m')^k % N = 1 % N := by
    simpa using liftPower inv k
  have H := liftProduct h (m'^k)
  rw [← Nat.mul_pow, ← Nat.mul_pow, Nat.mul_assoc, Nat.mul_pow t] at H
  have h' := liftProduct pair (t^k)
  rw [Nat.mul_comm ((m*m')^k), Nat.one_mul] at h'
  exact h'.symm.trans (H.trans pair)

/-- The two modular power comparisons imply a positive order certificate
    on the desired base. The equalities are tests a client can check
    by repeated squaring without knowing any prime divisor of N. -/
theorem prescribedPower (N m m' t h e f : Nat)
    (he : 0 < e) (hf : 0 < f) (inv : m * m' % N = 1 % N)
    (first : h^e % N = m^e % N)
    (second : h^f % N = (t*m)^f % N) :
    0 < e*f ∧ t^(e*f) % N = 1 % N := by
  refine ⟨Nat.mul_pos he hf, cancelPower N m m' t (e*f) inv ?_⟩
  have a := liftPower first f
  have b := liftPower second e
  rw [← Nat.pow_mul, ← Nat.pow_mul] at a b
  rw [Nat.mul_comm f e] at b
  exact b.symm.trans a

/-- Cross-multiplication already removes common signs when the
    two field evaluations are compared through their squares. -/
theorem fromSquares (N m m' t e f : Nat)
    (he : 0 < e) (hf : 0 < f) (inv : m * m' % N = 1 % N)
    (first : ((t*m-1)^e)^2 % N = (m^e)^2 % N)
    (second : ((t*m-1)^f)^2 % N = ((t*m)^f)^2 % N) :
    0 < (e*2)*(f*2) ∧ t^((e*2)*(f*2)) % N = 1 % N := by
  rw [← Nat.pow_mul, ← Nat.pow_mul] at first second
  exact prescribedPower N m m' t (t*m-1) (e*2) (f*2)
    (Nat.mul_pos he (by decide)) (Nat.mul_pos hf (by decide)) inv first second

#print axioms prescribedPower
#print axioms fromSquares
end TwoQuotients
