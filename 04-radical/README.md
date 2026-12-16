# One-sided radical covers for deterministic factor extraction

Preprint IV · Working draft 1.0 · 16 December 2026  
Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](radical.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

A list covering the prime divisors of one group exponent can suffice for deterministic extraction of a factor. Overlapping entries are allowed. A second curve bound adapts to a hidden sublist.

## Reading guide

Section 1 defines the required input and the two analytic hypotheses. Sections 2 and 3 give the common selector and the transfer. Sections 4 and 5 treat Jacobians, Section 6 treats two cyclic groups, and Section 7 proves the adaptive bound in Theorem 9.

**Scope.** The curve bound of Theorem 1 uses the Chebotarev hypothesis C. The cyclic cases and the adaptive curve bound use the Dirichlet estimate D. Supplying the curve and a covering list is a separate problem. No general worst-case bound for finding them is claimed.

**Points for review.** Check the transfer to a single partner component, the fiber bound of Lemma 8, and the construction of the odd-prime witnesses in Section 7.

## Formal checks

Radical.lean checks the recursive selector under its marker assumptions. Orbit.lean verifies the counting and stopping inequalities given the degree bounds and witnesses. The algebraic transfer, geometric arguments and analytic estimates are outside Lean.

The mathematical argument, assumptions and references are in the manuscript. This package is independent. All typesetting definitions are embedded. The Lean files import only Std and can be checked separately. No complete verification of the main result is claimed.

Use Lean 4.37.0 and Typst 0.15.1 with its bundled fonts. The verification script requires Python 3.10 or later and uses the standard library. Run the following in a fresh copy of the package.

```text
python verify.py --typst typst
```

The check compares file hashes, invokes Lean, inspects the printed axiom lists and compiles a copy of the single Typst file in an empty temporary directory. The report records the compiler output at preparation time. The checksum list is for unmodified files. For an edited copy, run the individual commands instead.

```text
typst compile --ignore-system-fonts paper.typ rebuilt.pdf
lean Radical.lean
lean Orbit.lean
```

The commands require installed tools. No bibliography service, shared style file, additional project, external Lean library or network call is needed to compile these sources using the installed versions.
