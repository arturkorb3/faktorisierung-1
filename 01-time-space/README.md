# Deterministic integer factorization in two-thirds time and one-third space

Preprint I · Working draft 1.0 · 16 December 2026 · [hexagon:2612.04828v1](https://hexagonmath.org/2612.04828v1)

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](time-space.pdf) · [Hexagon](https://hexagonmath.org/2612.04828v1) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

A two-field construction aims at deterministic splitting of every composite in L[2/3, O(1)] bit time with L[1/3, O(1)] workspace. It also constructs a short common multiple of the prime predecessors unless a divisor appears first.

## Reading guide

Sections 1 and 2 give the proof map and the update algorithm. Sections 3 and 4 explain the two prescribed values. Sections 5 through 10 supply the existence proof for a successful trial. Section 11 proves the independent splitting lemma. Section 12 gives the simultaneous cost and the limitation of the positive moment argument.

**Scope.** The argument uses classical analytic inputs with a potentially ineffective threshold. It makes no claim to a record, a leading constant or a practical algorithm. In particular the first admissible degree in the conservative schedule already requires at least 7 × 10²² input bits.

**Points for review.** Check the uniformity of the distribution estimate in Section 10, its use after conditioning in Sections 7 and 8, and the conversion from rank to an exact certificate in Section 4.

## Lean verification · Edition 1.2

[Lean package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-I-Lean-1.2.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

## New result in this edition

Section 2.1 of the paper uses the first nontrivial gcd and the number of updates to control the cost of the prescribed-base search. `Update.lean` supplies this arithmetic step. It proves the small Fermat theorem, constructs prime factorizations for the reasoning and handles repeated prime divisors. A factorization is not an input to the final declarations.

- `OrderUpdate.first_index` identifies the first positive index with gcd greater than one as a minimum local order and proves that the gcd is proper.
- `OrderUpdate.failed_scan` proves that every local order exceeds the cutoff after an unsuccessful scan under the hypotheses on the exponent, base and modulus.
- `OrderUpdate.scan_bound` proves $Z^{2k}<N$ for a list of $k$ completed updates on a composite. Its premise `Scan` explicitly includes a coprime base, a nontrivial initial power, failure to obtain a proper divisor over the tested range and a checked positive exponent for each update.

The earlier `Index.lean` handles local order calculations and factorial saturation from the supplied counting inequalities. `Quotient.lean` combines the modular power certificates given the two evaluations and an inverse certificate.

## Simultaneous multiple in Section 2.2

In `Products.lean`, the combinatorial count is derived from ordered prime words. The proof bounds a product fiber by a factorial and proves a root bound for a monic polynomial modulo a prime. It obtains the kernel bound without requiring a primitive generator or a factorization as input.

`ProductCount.after_pass` covers the entire successful pass, including skipped bases. Assume that the trial division and exponent checks succeed as specified by `Pass`, that $128\le Z$, $N<2^n$, $N\le Z^J$, $D\le 2^b$ and that every update exponent is at most $2^L$. If there are $k$ updates and $F$ is the final exponent, the theorem proves $Z^{2k}<N$, $0<V=D!F\le 2^{bD+2n^2+Lk}$ and $p-1\mid V$ for every prime divisor $p$ of the composite $N$. The conclusions are conditional on these finite inputs. The prime list and dyadic parameter are defined in the source.

## Scope of the outstanding work

This does not prove Theorem 1 of the manuscript. A formal proof still needs the actual generation of the exponent certificates, the field and real-span argument, the distribution and moment estimates, the asymptotic size estimates for the input parameters and certificates, the final splitting procedure, and bit-time and workspace analysis on a specified model. An external time bound for a different algorithm does not establish this simultaneous time-space theorem.

## Evidence and reproduction

The manuscript is identified by its public URL and SHA-256 digest in [proofs.json](proofs.json). The version of the text remains 1.0. This separate supplement supersedes its description of Lean coverage for the statements listed here. The original six Lean files remain byte-for-byte identical to their version 1.0 counterparts.

All 4 modules use Lean 4.37.0 and its standard library. The list of 20 individually audited results includes lemmas. Every axiom report uses at most `propext`, `Classical.choice` and `Quot.sound`. This does not discharge the explicit hypotheses in theorem statements.

Run in this directory with Python 3.10+ and the pinned Lean toolchain installed.

```text
python verify.py --hash-only
python verify.py
python verify.py --full
```

The first command verifies the package hashes without Lean. The default rebuild copies only the listed sources to an empty temporary directory, compiles in dependency order, then runs a separate axiom audit and prints the types of the main declarations into a temporary verification session. The included `statements.txt` contains those types from the initial check. Use `--lean PATH` if needed. The scripts do not install dependencies. With a toolchain manager such as elan, ensure that the pinned version is installed first.

The full run additionally exports all listed results with their transitive dependencies. It requires the checker executables included with the full Lean distribution used for this release. The Lean kernel, its paranoid checker, con-ron in verified mode, con-leche and nanoda accepted the export. Nanoda was configured to forbid all axioms outside the above list. The export contains 2573 declarations including dependencies. This is not a count of manuscript theorems.

The gzip file `proof.ndjson.gz` contains the exact Lean export, without a build cache. Decompress before giving it to a checker directly. A fresh export can differ in serialization. In that case the full run checks both files. Use `--save DIR` to capture a new report and `--edited` only when intentionally working on edited copies. The hashes provide integrity checks, not a signature.

An exploratory lean4lean run on an earlier Paper III .olean reported an incompatible header. It is not counted among the successful checks. The independent replays above read the Lean export instead. The license notices for bundled Lean dependencies are reproduced in Lean-LICENSE.txt and Lean-LICENSES.txt.


## Manuscript reproduction

To additionally compile the single-file source in isolation, install Typst 0.15.1 and run `python verify.py --full --typst typst`. The two independent checks concern the Lean files and the ability to typeset the text. Rebuilding the manuscript is not a check of the mathematical prose.
