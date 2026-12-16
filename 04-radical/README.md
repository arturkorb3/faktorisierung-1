# One-sided radical covers for deterministic factor extraction

Preprint IV · Working draft 1.0 · 16 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](radical.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

A list covering the prime divisors of one group exponent can suffice for deterministic extraction of a factor. Overlapping entries are allowed. A second curve bound adapts to a hidden sublist.

## Reading guide

Section 1 defines the required input and the two analytic hypotheses. Sections 2 and 3 give the common selector and the transfer. Sections 4 and 5 treat Jacobians, Section 6 treats two cyclic groups, and Section 7 proves the adaptive bound in Theorem 9.

**Scope.** The curve bound of Theorem 1 uses the Chebotarev hypothesis C. The cyclic cases and the adaptive curve bound use the Dirichlet estimate D. Supplying the curve and a covering list is a separate problem. No general worst-case bound for finding them is claimed.

**Points for review.** Check the transfer to a single partner component, the fiber bound of Lemma 8, and the construction of the odd-prime witnesses in Section 7.

## Lean verification · Edition 1.2

[Lean package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-IV-Lean-1.2.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

## New result in this edition

`Scalar.lean` gives a different proof of the selection claim of Lemma 2. The assumptions are the elementary laws of natural scalar multiplication in `Action`, a positive common annihilator $h<2^E$, and coverage of each prime divisor of $h$ by the product of the entries. Primality is defined by the ordinary divisor condition. There is no assumption of a live-marker law, a supplied factorization or a supplied list of last occurrences in this proof.

For each suffix, take the gcd of $h$ with its product of powered entries. The fixed sublist consists of precisely those positions where this gcd grows on adding the entry. A strict increase at least doubles the gcd. This bounds the length by a number strictly less than $E$. The selector itself is exactly the original recursion in `Radical.lean`, and does not compute these gcds.

- `ScalarCover.power_cover` derives full divisibility from support coverage and the exponent bound.
- `ScalarCover.scalar_selection` derives annihilation, the uniform sublist and product divisibility.
- `ScalarCover.common_transfer` derives the common partner annihilator in (7) and the upper bound $C\le 2^{EW}$ given the initial successful test on the partner and the equality of the two selection traces.
- The earlier `Orbit.lean` handles the degree budget and adaptive cutoff given the relevant spectral witnesses.

## Two-primary part of Section 7.2

`TwoPrimary.two_primary_obstruction` proves the doubling descent excluding the two-primary part from witnessing the inequality in (17). Its hypotheses include an additive map on an abelian structure killed by a power of two, a period condition, and the action of a specified power being trivial modulo twice the group. The stronger `TwoPrimary.obstruction_from_quotient` derives the needed action on the quotient from its size bound, the additive action, the quotient data and periodicity. The geometric derivation of the bound on the size of the quotient and the odd-prime witness argument are still separate.

## Scope of the outstanding work

The analytic hypotheses C and D, arithmetic over the unknown prime sides, production of matched traces by the actual algebra and zero tests, Chebotarev and auxiliary periods, construction of points, geometric fiber estimates, production of the orbit witnesses, and algorithmic cost bounds still need formal proofs. This does not certify Theorems 1 or 9 in full.

## Evidence and reproduction

The manuscript is identified by its public URL and SHA-256 digest in [proofs.json](proofs.json). The version of the text remains 1.0. This separate supplement supersedes its description of Lean coverage for the statements listed here. The original six Lean files remain byte-for-byte identical to their version 1.0 counterparts.

All 5 modules use Lean 4.37.0 and its standard library. The list of 21 individually audited results includes lemmas. Every axiom report uses at most `propext`, `Classical.choice` and `Quot.sound`. This does not discharge the explicit hypotheses in theorem statements.

Run in this directory with Python 3.10+ and the pinned Lean toolchain installed.

```text
python verify.py --hash-only
python verify.py
python verify.py --full
```

The first command verifies the package hashes without Lean. The default rebuild copies only the listed sources to an empty temporary directory, compiles in dependency order, then runs a separate axiom audit and prints the types of the main declarations into a temporary verification session. The included `statements.txt` contains those types from the initial check. Use `--lean PATH` if needed. The scripts do not install dependencies. With a toolchain manager such as elan, ensure that the pinned version is installed first.

The full run additionally exports all listed results with their transitive dependencies. It requires the checker executables included with the full Lean distribution used for this release. The Lean kernel, its paranoid checker, con-ron in verified mode, con-leche and nanoda accepted the export. Nanoda was configured to forbid all axioms outside the above list. The export contains 2170 declarations including dependencies. This is not a count of manuscript theorems.

The gzip file `proof.ndjson.gz` contains the exact Lean export, without a build cache. Decompress before giving it to a checker directly. A fresh export can differ in serialization. In that case the full run checks both files. Use `--save DIR` to capture a new report and `--edited` only when intentionally working on edited copies. The hashes provide integrity checks, not a signature.

An exploratory lean4lean run on an earlier Paper III .olean reported an incompatible header. It is not counted among the successful checks. The independent replays above read the Lean export instead. The license notices for bundled Lean dependencies are reproduced in Lean-LICENSE.txt and Lean-LICENSES.txt.


## Manuscript reproduction

To additionally compile the single-file source in isolation, install Typst 0.15.1 and run `python verify.py --full --typst typst`. The two independent checks concern the Lean files and the ability to typeset the text. Rebuilding the manuscript is not a check of the mathematical prose.
