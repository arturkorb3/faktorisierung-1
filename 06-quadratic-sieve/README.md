# Unconditional smooth relation counts, exact kernel dimension, and the three-class splitting obstruction for the deterministic quadratic sieve

Preprint VI · Working draft 1.3 · 19 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](quadratic-sieve.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

Unconditional (GRH-free) circle-method smooth relation counts, exact asymptotic $\mathbb F_2$-kernel dimension, deterministic relation generation in $\exp((3/(2\sqrt 2) + \epsilon) S)$, and the complete algebraic theory of the root-branch right-kernel splitting obstruction for the quadratic sieve.

## Reading guide

Section 1 states Theorems 1–5. Section 2 proves Theorem 1 (parity-filtered two-block circle method, exact kernel dimension $(\lambda + \sqrt{\lambda^2 - 1})/2$ above $\lambda_* = 5/(2\sqrt 6)$, zero-relation ceiling $\lambda < \sqrt{2/3}$, and deterministic relation generation at $3/(2\sqrt 2)$). Section 3 proves Theorem 2 (uniform Jacobi factorization on even rows, root-kernel equivalence $\Delta_N = 0 \iff \mathbf 1 \in \operatorname{im}(q\vert_{\ker\widetilde E})$, extended multi-multiplier Prime Barrier `PB-2` via Scholz reciprocity, $(1,1)$-semiprime real-valued order-$4$ character product, and Gauss–Rédei odd class number for Blum semiprimes). Section 4 proves Theorems 3, 4, and 5 (symmetric-sieve public genus/pseudo-square/$\mathrm{Cl}(-4N)^2$ decoding, one-row word repair and sieve-internal pseudo-square multiplier flip, and unconditional odd-periodic exclusion of large fixed sign libraries). Section 5 documents the Lean 4.37.0 verification and end-to-end checks.

**Scope.** Theorems 1, 2, 3, 4(2), and 5 are unconditional (no GRH), as is the pigeonhole existence of a 2-prime repair row for $|\mathcal{P}| \ge 5$ in Theorem 4(1). Only the supplementary word-hit density lower bound of at least $1 - B^{-5/36 + o(1)}$ at dyadic scale $\ln B \sim 3 S$ in Theorem 4(1) uses Dirichlet-GRH. Theorem 1(3) produces certified square congruences (not guaranteed proper factors) for almost all balanced semiprimes. No priority claim is made.

## Lean verification · Edition 1.0

[Lean package](../packages/Preprint-VI-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone Lean 4.37.0 (`import Std` only, no Mathlib) modules certify 26 declarations, replayed by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`:

- `RootKernel.lean` (7 checks): Duality of $\iota : \ker E \hookrightarrow \ker\widetilde E$, full root-kernel equivalence (`root_kernel_equiv`), dimension-1 splitting (`zero_diff_kernel_forces_split`), and dual single-prime witness (`single_prime_witness_forces_split`).
- `ScholzBarrier.lean` (6 checks): Extended Prime Barrier (`prime_barrier_pb2`), real-valuedness & multiplicativity of $\Psi = \psi_{p_1}\psi_{p_2}$ (`one_one_product_is_real`, `realSignBit_add`), Rédei parity (`redei_blum_obstruction`), and symmetric uniqueness & Fredholm alternative (`symmetric_unique_solution`, `symmetric_fredholm_unsolvable`).
- `OneRowRepair.lean` (6 checks): Majority-half pigeonhole, even-word vanishing on constant halves, one-row coset annihilation (`one_row_kills_coset`, `one_word_row_splits`), and prime zero-density impossibility (`prime_zero_repair_density`).
- `SieveThresholds.lean` (7 checks): Relation-excess minimum $1$, kernel-dimension fixed point $b_+(\lambda)$, exact meeting & monotonicity at $\lambda_* = 5/(2\sqrt 6)$, algorithm constant $W_1 = 3/(2\sqrt 2)$, and proper gcd extraction (`proper_divisor_from_split`).

## Evidence and reproduction

Run in this directory with Python 3.10+ and Lean 4.37.0 installed:

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```

The standalone check `qs_check.py` (standard library only, reference output `qs_check.txt`) verifies the three-class signature, symmetric public decoding, both one-row repairs on three saturated failed Blum tables, the multi-multiplier prime countercheck on $P = 36097$, and the threshold constants.
