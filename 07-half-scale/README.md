# Deterministic half-scale integer factorization for almost all composites: the L[1/2, 2] bound, Frobenius rigidity, and the l-th trace threshold

Preprint VII · **Early working draft 1.0** · 18 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](half-scale.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

> **Early working draft:** This manuscript has not yet undergone iterative external review or full audit of its analytic arguments; no priority claim is made.

Self-contained deterministic half-scale proper-divisor factorization for almost all composite integers in $L_N[1/2, A + \sqrt{A^2 + 4}]$ bit time (specifically $L_N[1/2, 2]$ at $A = 0$) under the Dirichlet critical-line theorem, together with exact Frobenius rigidity ($C(\eta) \ge 2$), the $\ell$-th trace threshold ($C_\ell = \sqrt{2(1 + 1/\ell)} \to \sqrt 2$, hitting $\sqrt 3$ at $\ell = 2, r = 3$) with exact 4-cycle decomposition, and the precise scope of the November 2026 GRH-free smooth-AP level $z^{5/8 - \epsilon}$.

## Lean verification · Edition 1.0

[Lean package](../packages/Preprint-VII-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone Lean 4.37.0 (`import Std` only, no Mathlib) modules certify 21 declarations, replayed by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`:

- `FrobeniusBarrier.lean` (6 checks): Exception-time curve $c(A) = A + \sqrt{A^2 + 4}$, Frobenius rigidity $C(\eta) \ge 2$, $\ell$-th trace AM–GM threshold, and single-residue AP-height optimal constant $\sqrt{2\alpha}$.
- `MixedCovariance.lean` (4 checks): Weighted Cauchy–Schwarz, Schur matrix bound, constant-direction elimination ($k \neq r$), and full rational rank deduction from $Q_0(z) > 0$.
- `TraceDecomposition.lean` (6 checks): Exact 4-class identity $\operatorname{Tr}((M^\top M)^2) = \mathrm{diag}_4 + \mathrm{star}_r + \mathrm{star}_s + \mathrm{cycle}_4$, nonnegativity of all degenerate terms and total trace, and exact lower bound on $\mathrm{cycle}_4$.
- `HalfScaleSplit.lean` (5 checks): Proper divisor extraction from split residues, 2-primary order descent, modular congruence propagation, and unit cancellation.

## Evidence and reproduction

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```

The standalone check `halfscale_check.py` (reference output `halfscale_check.txt`) verifies all constant families, sparse spectral measurements on $x - y = 2N$ ($m = 28$), end-to-end 4-prime full rational rank + Bareiss determinant + 2-primary descent splitting on semiprimes, 3-prime, and repeated-prime composites, and the polylogarithmic union-bound crossing for `2611.00530v1`.
