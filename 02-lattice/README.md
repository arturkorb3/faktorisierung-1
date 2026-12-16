# A sharp height threshold for robust generation of smooth relation lattices

Preprint II · Working draft 1.0 · 16 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](lattice.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

How large must two squarefree smooth integers be for their congruences to generate the full integer kernel on selected coordinates after an adversary removes a fixed fraction of residues?

## Reading guide

Section 1 states the threshold in terms of the largest requested prime. Sections 2 and 3 build a large family and establish mixing with exclusions. Section 4 turns local identities into integer relations. Section 5 discusses the implications for factorization.

**Scope.** The lower bound is unconditional. The upper bound assumes the prime character estimate (PS) in Section 1.1. The sharp asymptotic is for fixed retained density strictly between zero and one. The argument gives no deterministic way to find the required residues within the same height budget.

**Points for review.** Check the two-prime completion in Lemma 4, the simultaneous exclusion estimate in Lemma 5 and the coprimality of the four representation plans in Section 4.

## Lean verification · Edition 1.2

[Lean package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-II-Lean-1.2.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

## New result in this edition

`Kernel.lean` connects the continuation proof in `Lattice.lean` to an integer span. It represents words by lists of letters, height by the product of their given sizes and exponent vectors by integer coordinates. The constructors of `Generated` use the allowed coprime squarefree pairs of lengths $k+1$ and $k$, the zero vector, sums and negatives. They do not allow division. `Full` drops the adjacent-length restriction.

- `SmoothKernel.lower_obstruction` deletes the residues hit by the height catalogue at one requested coordinate and constructs an omitted kernel vector. The statement exposes the coverage assumption on that catalogue.
- `SmoothKernel.kernel_equality` proves the kernel equality for the finite witness input.
- `SmoothKernel.four_plans_kernel` derives it from the four representative plans, with bounds on height, errors and paths.
- `SmoothKernel.robust_transfer` takes the separate bad sets and the translation hypothesis, constructs the common target, and proves both versions of the kernel equality on supported integer vectors.

## From moments to the kernel

In `Mixing.lean`, `SmoothMixing.kernel_from_moments` derives the requisite exceptional sets, common exclusions and translation step from inequalities on the input masses. The model uses nonnegative integer weights, so rational masses can be rescaled to clear denominators. The exact constraints are in `PlanBounds` and `TranslationBounds`. In particular, squared deficiencies are expressed using truncated subtraction on natural numbers. The proof uses a complete list of group elements, together with the height, density and short-path hypotheses.

## Scope of the outstanding work

The strengthened transfer retains the explicit evaluation setting, moment inequalities, word lengths, height, density, path and error budgets. The hypotheses need to be instantiated with actual primes and residue classes. The analytic input (PS), the Fourier and prime-product estimates needed to bound the actual moments, construction of the required paths, upper bounds for the counting catalogue and the final asymptotic expansion remain outside this formalization. The sharp height threshold of Theorem 1 is not certified as a whole.

## Evidence and reproduction

The manuscript is identified by its public URL and SHA-256 digest in [proofs.json](proofs.json). The version of the text remains 1.0. This separate supplement supersedes its description of Lean coverage for the statements listed here. The original six Lean files remain byte-for-byte identical to their version 1.0 counterparts.

All 3 modules use Lean 4.37.0 and its standard library. The list of 19 individually audited results includes lemmas. Every axiom report uses at most `propext`, `Classical.choice` and `Quot.sound`. This does not discharge the explicit hypotheses in theorem statements.

Run in this directory with Python 3.10+ and the pinned Lean toolchain installed.

```text
python verify.py --hash-only
python verify.py
python verify.py --full
```

The first command verifies the package hashes without Lean. The default rebuild copies only the listed sources to an empty temporary directory, compiles in dependency order, then runs a separate axiom audit and prints the types of the main declarations into a temporary verification session. The included `statements.txt` contains those types from the initial check. Use `--lean PATH` if needed. The scripts do not install dependencies. With a toolchain manager such as elan, ensure that the pinned version is installed first.

The full run additionally exports all listed results with their transitive dependencies. It requires the checker executables included with the full Lean distribution used for this release. The Lean kernel, its paranoid checker, con-ron in verified mode, con-leche and nanoda accepted the export. Nanoda was configured to forbid all axioms outside the above list. The export contains 2232 declarations including dependencies. This is not a count of manuscript theorems.

The gzip file `proof.ndjson.gz` contains the exact Lean export, without a build cache. Decompress before giving it to a checker directly. A fresh export can differ in serialization. In that case the full run checks both files. Use `--save DIR` to capture a new report and `--edited` only when intentionally working on edited copies. The hashes provide integrity checks, not a signature.

An exploratory lean4lean run on an earlier Paper III .olean reported an incompatible header. It is not counted among the successful checks. The independent replays above read the Lean export instead. The license notices for bundled Lean dependencies are reproduced in Lean-LICENSE.txt and Lean-LICENSES.txt.


## Manuscript reproduction

To additionally compile the single-file source in isolation, install Typst 0.15.1 and run `python verify.py --full --typst typst`. The two independent checks concern the Lean files and the ability to typeset the text. Rebuilding the manuscript is not a check of the mathematical prose.
