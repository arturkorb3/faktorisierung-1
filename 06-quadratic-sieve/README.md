# Unconditional smooth relation counts, exact kernel dimension, and the three-class splitting obstruction for the deterministic quadratic sieve

Preprint VI · Working draft 1.4 · 20 December 2026 · [hexagon:2612.04448v2](https://hexagonmath.org/2612.04448v2)

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](quadratic-sieve.pdf) · [Hexagon](https://hexagonmath.org/2612.04448v2) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

Unconditional logarithmic smooth-row counts and kernel-dimension bounds for actual quadratic-sieve windows, deterministic relation generation in $\exp((3/(2\sqrt 2)+\epsilon)S)$, and an algebraic characterization of the Jacobi-sign obstruction. The three-class table describes conditional rank signatures; it is not a theorem that those ranks are attained.

## Reading guide

Section 2 gives the two-block circle-method estimates, the kernel upper bounds via pair and three-star counts (including the boundary cases), and the cost of relation generation. Section 3 proves the root-kernel equivalence, states the prime barrier using the full signed right-hand side of each congruence, and separates the classical Blum class-number facts from the matrix-rank conditions. Section 4 gives the full-rank decoder, word and multiplier repair on a fixed full base, and the exclusion of fixed sign libraries. Section 5 states what the Lean and finite checks cover.

**Scope.** Only the supplementary word-hit density bound in Theorem 4(1), at least $1-B^{-5/36+o(1)}$ at dyadic scale $\ln B\sim3S$, uses Dirichlet-GRH. Existence of a word is not a bound for finding it. Theorem 1(3) returns a verified proper divisor or a certified square congruence for almost all balanced semiprimes, not necessarily a proper factor. No priority claim is made.

## Lean verification · Edition 1.0

[Lean package](../packages/Preprint-VI-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone Lean 4.37.0 (`import Std` only, no Mathlib) modules certify 26 declarations, replayed by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`:

- `RootKernel.lean` (7 checks): Duality of $\iota : \ker E \hookrightarrow \ker\widetilde E$, full root-kernel equivalence (`root_kernel_equiv`), dimension-1 splitting (`zero_diff_kernel_forces_split`), and dual single-prime witness (`single_prime_witness_forces_split`).
- `ScholzBarrier.lean` (6 checks): Finite sign identities, assembly of prime row equations from row hypotheses, symmetric uniqueness, and the implication from a dual witness to inconsistency.
- `OneRowRepair.lean` (6 checks): Majority-half pigeonhole, fixed-width one-row coset annihilation (`one_row_kills_coset`, `one_word_row_splits`), and even-word vanishing for a constant canonical prime sign.
- `SieveThresholds.lean` (7 checks): Relation-excess minimum $1$, kernel-dimension fixed point $b_+(\lambda)$, exact meeting & monotonicity at $\lambda_* = 5/(2\sqrt 6)$, algorithm constant $W_1 = 3/(2\sqrt 2)$, and proper gcd extraction (`proper_divisor_from_split`).

## Evidence and reproduction

Run in this directory with Python 3.10+ and Lean 4.37.0 installed:

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```

The standalone check `qs_check.py` (standard library only, reference output `qs_check.txt`) covers root-branch examples with zero columns retained, the full-base decoder, both one-row repairs on saturated Blum tables, threshold constants, and the MPQS and repair-scope counterexamples. Neither the finite examples nor the Lean checks certify the analytic estimates or the algorithmic cost analysis.
