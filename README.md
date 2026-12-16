# Deterministic integer factorization

Four independent preprints · Working drafts v1.0 · 16 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics. These drafts have not undergone peer review. No priority claim is made. Each paper contains its own definitions, arguments, qualifications and bibliography. The Lean files cover selected lemmas. They do not certify the full theorems.

[Read on GitHub Pages](https://arturkorb3.github.io/faktorisierung-1/) · [Download all four preprints](https://arturkorb3.github.io/faktorisierung-1/packages/Semiprimen-Preprints.zip) · [SHA-256 checksums](SHA256SUMS)

Each package can be extracted and used by itself. The four manuscripts cover 58 pages. All six Lean files use the standard library.

## I · [Deterministic integer factorization in two-thirds time and one-third space](https://arturkorb3.github.io/faktorisierung-1/01-time-space/)

Proposed deterministic integer factorization in L[2/3, O(1)] time and L[1/3, O(1)] space using two number fields and a short common exponent.

The argument uses classical analytic inputs with a potentially ineffective threshold. It makes no claim to a record, a leading constant or a practical algorithm. In particular the first admissible degree in the conservative schedule already requires at least 7 × 10²² input bits.

[PDF](https://arturkorb3.github.io/faktorisierung-1/01-time-space/time-space.pdf) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-I.zip) · [Guide and reproduction](01-time-space/README.md) · [Typst](01-time-space/paper.typ) · [Lean report](01-time-space/lean-report.txt)

## II · [A sharp height threshold for robust generation of smooth relation lattices](https://arturkorb3.github.io/faktorisierung-1/02-lattice/)

A height threshold for integer relations between smooth numbers modulo N, with an unconditional lower bound and a conditional upper bound.

The lower bound is unconditional. The upper bound assumes the prime character estimate (PS) in Section 1.1. The sharp asymptotic is for fixed retained density strictly between zero and one. The argument gives no deterministic way to find the required residues within the same height budget.

[PDF](https://arturkorb3.github.io/faktorisierung-1/02-lattice/lattice.pdf) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-II.zip) · [Guide and reproduction](02-lattice/README.md) · [Typst](02-lattice/paper.typ) · [Lean report](02-lattice/lean-report.txt)

## III · [Rank certificates for modular relations via capped cubes and local decoding](https://arturkorb3.github.io/faktorisierung-1/03-codes/)

A weighted binary cube bound for modular relations gives a finite rank test and links integer factorization with locally decodable codes.

The capped rank criterion is unconditional. Its calibration at a fixed modulus uses (11) and averages over a common multiplier. A corresponding guarantee for multiplier one remains open. The odd-query bound uses the stated external theorem of Janzer and Manohar.

[PDF](https://arturkorb3.github.io/faktorisierung-1/03-codes/codes.pdf) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-III.zip) · [Guide and reproduction](03-codes/README.md) · [Typst](03-codes/paper.typ) · [Lean report](03-codes/lean-report.txt)

## IV · [One-sided radical covers for deterministic factor extraction](https://arturkorb3.github.io/faktorisierung-1/04-radical/)

Conditional deterministic factor extraction from one-sided covers of group exponents, including hyperelliptic Jacobians and two cyclic groups.

The curve bound of Theorem 1 uses the Chebotarev hypothesis C. The cyclic cases and the adaptive curve bound use the Dirichlet estimate D. Supplying the curve and a covering list is a separate problem. No general worst-case bound for finding them is claimed.

[PDF](https://arturkorb3.github.io/faktorisierung-1/04-radical/radical.pdf) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-IV.zip) · [Guide and reproduction](04-radical/README.md) · [Typst](04-radical/paper.typ) · [Lean report](04-radical/lean-report.txt)

## Verification

The source of each paper is a single Typst file. Each Lean file imports only Std. The individual guides give exact commands. With Python 3.10+, Lean 4.37.0 and Typst 0.15.1 installed, run `python verify.py --typst typst` in the relevant paper folder to repeat the checks. The SHA-256 lists give hashes of the release bytes. The third package includes finite checks with expected output.

## About this collection

The project curator set the research direction, selected the results and organized the drafts. AI systems contributed to mathematical arguments, checks and writing. Please identify a paper, version and section when [reporting a correction](https://github.com/arturkorb3/faktorisierung-1/issues). In particular, the proposed general complexity bound in Paper I awaits independent expert review.

## License

The manuscript text in this repository is released under the Creative Commons Attribution 4.0 International License (CC BY 4.0).

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
