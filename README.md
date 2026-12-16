# Deterministic integer factorization

Four independent preprints · Working drafts v1.0 · 16 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics. These drafts have not undergone peer review. No priority claim is made. Each paper contains its own definitions, arguments, qualifications and bibliography. The Lean supplement proves Theorem 1 of Paper III and selected results from all four papers. It does not certify every claim in these manuscripts.

[Read on GitHub Pages](https://arturkorb3.github.io/faktorisierung-1/) · [Download all four preprints](https://arturkorb3.github.io/faktorisierung-1/packages/Semiprimen-Preprints.zip) · [Lean supplement 1.2](https://arturkorb3.github.io/faktorisierung-1/packages/Lean-Preprints-1.2.zip) · [SHA-256 checksums](SHA256SUMS)

Each package can be extracted and used by itself. The four manuscripts cover 58 pages. The 26 Lean modules use the standard library. The 105 axiom checks include supporting lemmas.

## I · [Deterministic integer factorization in two-thirds time and one-third space](https://arturkorb3.github.io/faktorisierung-1/01-time-space/)

Proposed deterministic integer factorization in L[2/3, O(1)] time and L[1/3, O(1)] space using two number fields and a short common exponent.

The argument uses classical analytic inputs with a potentially ineffective threshold. It makes no claim to a record, a leading constant or a practical algorithm. In particular the first admissible degree in the conservative schedule already requires at least 7 × 10²² input bits.

[PDF](https://arturkorb3.github.io/faktorisierung-1/01-time-space/time-space.pdf) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-I.zip) · [Guide and reproduction](01-time-space/README.md) · [Typst](01-time-space/paper.typ) · [Lean 1.2](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-I-Lean-1.2.zip) · [Statements](01-time-space/statements.txt) · [Audit](01-time-space/lean-report.txt)

**Checked in Lean.** Sections 2.1–2.2 now include the first proper gcd, the update bound, the prime-product count and a single multiple of every prime predecessor after a successful pass. Lean also bounds the size of that multiple given bounds on the input certificates.

**Still open in Lean.** The generation of those certificates, the analytic estimates, the final split and the simultaneous bit-time and workspace theorem still require formal proofs.

## II · [A sharp height threshold for robust generation of smooth relation lattices](https://arturkorb3.github.io/faktorisierung-1/02-lattice/)

A height threshold for integer relations between smooth numbers modulo N, with an unconditional lower bound and a conditional upper bound.

The lower bound is unconditional. The upper bound assumes the prime character estimate (PS) in Section 1.1. The sharp asymptotic is for fixed retained density strictly between zero and one. The argument gives no deterministic way to find the required residues within the same height budget.

[PDF](https://arturkorb3.github.io/faktorisierung-1/02-lattice/lattice.pdf) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-II.zip) · [Guide and reproduction](02-lattice/README.md) · [Typst](02-lattice/paper.typ) · [Lean 1.2](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-II-Lean-1.2.zip) · [Statements](02-lattice/statements.txt) · [Audit](02-lattice/lean-report.txt)

**Checked in Lean.** The finite proof transfers explicit bounds on the masses and their deviations, with short paths, to both integer kernel equalities. It also constructs the deleted residue set for the lower obstruction.

**Still open in Lean.** The actual prime products, Fourier estimates, availability of short paths and the sharp asymptotic threshold remain outside the checked proof.

## III · [Rank certificates for modular relations via capped cubes and local decoding](https://arturkorb3.github.io/faktorisierung-1/03-codes/)

A weighted binary cube bound for modular relations gives a finite rank test and links integer factorization with locally decodable codes.

The capped rank criterion is unconditional. Its calibration at a fixed modulus uses (11) and averages over a common multiplier. A corresponding guarantee for multiplier one remains open. The odd-query bound uses the stated external theorem of Janzer and Manohar.

[PDF](https://arturkorb3.github.io/faktorisierung-1/03-codes/codes.pdf) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-III.zip) · [Guide and reproduction](03-codes/README.md) · [Typst](03-codes/paper.typ) · [Lean 1.2](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-III-Lean-1.2.zip) · [Statements](03-codes/statements.txt) · [Audit](03-codes/lean-report.txt)

**Checked in Lean.** Lean proves Theorem 1 for general and bipartite graphs, the refined charge, and the rank estimate (10). From valid lift records, their modular equations, norm bounds and strict excess, it obtains a bounded integer dependence and a positive E with aᴱ ≡ 1 (mod N).

**Still open in Lean.** The polynomial bit-time claim, the construction and frequency of the records, and the coding, entropy and other analytic results still require formal proofs.

## IV · [One-sided radical covers for deterministic factor extraction](https://arturkorb3.github.io/faktorisierung-1/04-radical/)

Conditional deterministic factor extraction from one-sided covers of group exponents, including hyperelliptic Jacobians and two cyclic groups.

The curve bound of Theorem 1 uses the Chebotarev hypothesis C. The cyclic cases and the adaptive curve bound use the Dirichlet estimate D. Supplying the curve and a covering list is a separate problem. No general worst-case bound for finding them is claimed.

[PDF](https://arturkorb3.github.io/faktorisierung-1/04-radical/radical.pdf) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-IV.zip) · [Guide and reproduction](04-radical/README.md) · [Typst](04-radical/paper.typ) · [Lean 1.2](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-IV-Lean-1.2.zip) · [Statements](04-radical/statements.txt) · [Audit](04-radical/lean-report.txt)

**Checked in Lean.** Lean verifies the common selection from radical coverage and the common annihilator given matching traces. It also proves the two-primary descent in Section 7.2 and the orbit budget under their stated hypotheses.

**Still open in Lean.** The arithmetic and geometry that supply the traces and witnesses, the prime estimates and the full cost theorems remain outside the checked proof.

## Verification

[Coverage by theorem](LEAN.md) · [Analytic inputs and GRH (German)](GRH.md)

The PDFs and single-file Typst sources remain version 1.0. The Lean 1.2 supplement extends the scope described in those documents. Each package includes the statements and their assumptions, source, proof export, a check report and a hash list.

With Python 3.10+ and the full Lean 4.37.0 toolchain installed, run the following in a paper folder.

```text
python verify.py --full
```

Add `--typst typst` with Typst 0.15.1 to check that the paper compiles as well. The full verification replays proof terms with leanchecker, leanchecker-paranoid, con-ron, con-leche and nanoda. The optional experiments in Paper III are numerical checks. The analytic input conditions and the extent of the verified computations are documented individually.

## About this collection

The project curator set the research direction, selected the results and organized the drafts. AI systems contributed to mathematical arguments, checks and writing. Please identify a paper, version and section when [reporting a correction](https://github.com/arturkorb3/faktorisierung-1/issues). In particular, the proposed general complexity bound in Paper I awaits independent expert review.

## License

The manuscript text in this repository is released under the Creative Commons Attribution 4.0 International License (CC BY 4.0).

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
