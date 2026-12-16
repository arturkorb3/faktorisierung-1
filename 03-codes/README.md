# Rank certificates for modular relations via capped cubes and local decoding

Preprint III · Working draft 1.0 · 16 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](codes.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

An explicit bound on capped counts of modular relations forces a rank gain. The proof uses a weighted binary cube. Two extensions treat observations with more than two auxiliary factors.

## Reading guide

Start with Theorem 1 and its sharpness examples. Section 4 turns the inequality into a deterministic order certificate. Section 5 calibrates the test. Sections 6 and 7 give the coding and entropy extensions. Section 8 contains two reproducible examples.

**Scope.** The capped rank criterion is unconditional. Its calibration at a fixed modulus uses (11) and averages over a common multiplier. A corresponding guarantee for multiplier one remains open. The odd-query bound uses the stated external theorem of Janzer and Manohar.

**Points for review.** Compare the cap with both the uncapped estimate and the active-color test. Section 8.1 exhibits a case where only the capped inequality certifies a positive gain.

## Lean verification · Edition 1.2

[Lean package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-III-Lean-1.2.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

## Main theorem

**Theorem 1, equation (3), and its bipartite variant are checked from the observation data.** The proof does not take a deletion, a label assignment or a valid cube as input.

An edge occurrence is a position in the list of its color. Repeated edges have separate signs and their own correction entries. Each vertex is numbered by a finite index. Any finite loopless signed multigraph in the paper can be represented in this form by grouping its occurrences by color. A loop, if supplied, consumes two endpoint units. Correction columns have rational entries, which includes the integer case. The capacity premise bounds the degree of each vertex separately in each color. The additional premise for the bipartite case is a two-coloring of the vertices.

| Manuscript | Lean |
|---|---|
| Auxiliary incidence columns and signed color columns | `auxCols`, `signedCol`, `colorCols` in Data |
| Rational rank | `RationalRank.rank` and `rank_minimum` in Rank |
| $\Delta$ in (1), $S_K$, $M$ | `gain`, `score E K`, `CappedCube.total m c` |
| $\lceil\log_2 k\rceil$ for $k\ge 1$ | `ceilLog k` with `ceilLog_spec` |
| $2P_t(m)$ in (2) | `CappedCube.potential t m` |
| Color deletion, Lemma 2 | `select_colors`, `deletion_cost`, `surviving_labels` |
| Weighted cube, Lemma 3 | `cube_bound` |
| Aggregation with two copies or one | `graph_bound`, `bipartite_bound` |
| Theorem 1 | `CappedCertificate.capped_rank`, `capped_rank_bipartite` |
| Exact correction charge in Section 2 | `RationalRank.charge_spec`, `capped_rank_refined` |
| Theorem 7, rank bound (10) | `CappedCertificate.lift_rank` |

### Normalization and checks

The proof uses $r=\mathrm{rank}(C)$, the strongest choice allowed by the paper. Increasing $r$ preserves the bound. The general formula is multiplied by four, and the bipartite formula by two, so all arithmetic is on natural numbers. The proof permits $K=0$ as an extra case using a convention at zero. The potential bounds and the closed form above $2^t$ are proved in Cube. The rank is defined as the size of an independent spanning family over Lean's rational numbers. The exchange proof establishes its minimality. It is not an executable rank algorithm.

In `Lifts.lean` each occurrence contains an index, two distinct endpoints and the divisibility facts. The hypotheses include distinct lift indices within a color, their range, and positive auxiliary numbers coprime to the modulus. The degree bound is derived by injecting divisible indices into quotient blocks. The proof requires no assumption that the auxiliary numbers are prime.

## From rank gain to an order certificate

In `Minor.lean` and `Witness.lean`, an actual rank increase yields an integer dependence with at most $R+1$ entries of magnitude at most $H^R$. These files prove the required determinant and cofactor bounds. `Digits.lean` proves that its signed exponent is nonzero and has magnitude below $L^{J+1}$. `Arithmetic.lean` implements modular units, inverses by extended Euclid and cancellation of the auxiliary bases.

- [Extraction.lean](Extraction.lean) connects these arguments in `RankMinor.exponent_extraction` under the hypotheses of Lemma 6, including (7), the constant column, rank and norm bounds and (8).
- [LiftCertificate.lean](LiftCertificate.lean) proves `CappedCertificate.lift_order`. It combines the rank criterion with the certificate theorem on valid successful lift records. The constant-column condition and the rank bound on the auxiliary matrix are derived. It uses the two divisibilities, index conditions, actual modular equations and a row norm bound. It assumes the strict numerical excess in (10), not a rank increase.
- The conclusion `RankMinor.Certificate` in [Extraction.lean](Extraction.lean) records all bounds on the dependence, the cancellation, the nonzero color contribution and $0<E<L^{J+1}$ with $a^E$ equal to one modulo $N$.

## Scope of the outstanding work

These are existence and correctness results about the certificate with an explicit size bound. The formalization does not give a certified polynomial-time implementation of the pivot search or a bit-complexity proof for Lemma 6. The lift theorem takes the successful input records, modular equations and row bound as data. It does not formalize the construction of these records by stripping all small factors. Frequency estimates, analytic calibration in Theorem 8, the sharpness examples, the coding-theory and entropy extensions and other applications remain separate.

## Evidence and reproduction

The manuscript is identified by its public URL and SHA-256 digest in [proofs.json](proofs.json). The version of the text remains 1.0. This separate supplement supersedes its description of Lean coverage for the statements listed here. The original six Lean files remain byte-for-byte identical to their version 1.0 counterparts.

All 14 modules use Lean 4.37.0 and its standard library. The list of 45 individually audited results includes lemmas. Every axiom report uses at most `propext`, `Classical.choice` and `Quot.sound`. This does not discharge the explicit hypotheses in theorem statements.

Run in this directory with Python 3.10+ and the pinned Lean toolchain installed.

```text
python verify.py --hash-only
python verify.py
python verify.py --full
```

The first command verifies the package hashes without Lean. The default rebuild copies only the listed sources to an empty temporary directory, compiles in dependency order, then runs a separate axiom audit and prints the types of the main declarations into a temporary verification session. The included `statements.txt` contains those types from the initial check. Use `--lean PATH` if needed. The scripts do not install dependencies. With a toolchain manager such as elan, ensure that the pinned version is installed first.

The full run additionally exports all listed results with their transitive dependencies. It requires the checker executables included with the full Lean distribution used for this release. The Lean kernel, its paranoid checker, con-ron in verified mode, con-leche and nanoda accepted the export. Nanoda was configured to forbid all axioms outside the above list. The export contains 3633 declarations including dependencies. This is not a count of manuscript theorems.

The gzip file `proof.ndjson.gz` contains the exact Lean export, without a build cache. Decompress before giving it to a checker directly. A fresh export can differ in serialization. In that case the full run checks both files. Use `--save DIR` to capture a new report and `--edited` only when intentionally working on edited copies. The hashes provide integrity checks, not a signature.

An exploratory lean4lean run on an earlier Paper III .olean reported an incompatible header. It is not counted among the successful checks. The independent replays above read the Lean export instead. The license notices for bundled Lean dependencies are reproduced in Lean-LICENSE.txt and Lean-LICENSES.txt.


## Manuscript reproduction

To additionally compile the single-file source in isolation, install Typst 0.15.1 and run `python verify.py --full --typst typst`. The two independent checks concern the Lean files and the ability to typeset the text. Rebuilding the manuscript is not a check of the mathematical prose.

Run `python lift_check.py` to reproduce the finite examples in the paper. These calculations are also run automatically by the verifier. Their expected output is recorded in `lift_check.txt`. A successful numerical example does not prove a frequency estimate.
