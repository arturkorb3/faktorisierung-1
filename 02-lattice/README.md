# A sharp height threshold for robust generation of smooth relation lattices

Preprint II · Working draft 1.0 · 16 December 2026  
Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](lattice.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

How large must two squarefree smooth integers be for their congruences to generate the full integer kernel on selected coordinates after an adversary removes a fixed fraction of residues?

## Reading guide

Section 1 states the threshold in terms of the largest requested prime. Sections 2 and 3 build a large family and establish mixing with exclusions. Section 4 turns local identities into integer relations. Section 5 discusses the implications for factorization.

**Scope.** The lower bound is unconditional. The upper bound assumes the prime character estimate (PS) in Section 1.1. The sharp asymptotic is for fixed retained density strictly between zero and one. The argument gives no deterministic way to find the required residues within the same height budget.

**Points for review.** Check the two-prime completion in Lemma 4, the simultaneous exclusion estimate in Lemma 5 and the coprimality of the four representation plans in Section 4.

## Formal checks

Lattice.lean checks translated path counting, telescoping and continuation given short representatives and the local identity budget. The analytic estimates and the construction of the representatives are mathematical arguments in the paper.

The mathematical argument, assumptions and references are in the manuscript. This package is independent. All typesetting definitions are embedded. The Lean files import only Std and can be checked separately. No complete verification of the main result is claimed.

Use Lean 4.37.0 and Typst 0.15.1 with its bundled fonts. The verification script requires Python 3.10 or later and uses the standard library. Run the following in a fresh copy of the package.

```text
python verify.py --typst typst
```

The check compares file hashes, invokes Lean, inspects the printed axiom lists and compiles a copy of the single Typst file in an empty temporary directory. The report records the compiler output at preparation time. The checksum list is for unmodified files. For an edited copy, run the individual commands instead.

```text
typst compile --ignore-system-fonts paper.typ rebuilt.pdf
lean Lattice.lean
```

The commands require installed tools. No bibliography service, shared style file, additional project, external Lean library or network call is needed to compile these sources using the installed versions.
