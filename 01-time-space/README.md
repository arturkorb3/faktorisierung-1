# Deterministic integer factorization in two-thirds time and one-third space

Preprint I · Working draft 1.0 · 16 December 2026  
Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](time-space.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

A two-field construction aims at deterministic splitting of every composite in L[2/3, O(1)] bit time with L[1/3, O(1)] workspace. It also constructs a short common multiple of the prime predecessors unless a divisor appears first.

## Reading guide

Sections 1 and 2 give the proof map and the update algorithm. Sections 3 and 4 explain the two prescribed values. Sections 5 through 10 supply the existence proof for a successful trial. Section 11 proves the independent splitting lemma. Section 12 gives the simultaneous cost and the limitation of the positive moment argument.

**Scope.** The argument uses classical analytic inputs with a potentially ineffective threshold. It makes no claim to a record, a leading constant or a practical algorithm. In particular the first admissible degree in the conservative schedule already requires at least 7 × 10²² input bits.

**Points for review.** Check the uniformity of the distribution estimate in Section 10, its use after conditioning in Sections 7 and 8, and the conversion from rank to an exact certificate in Section 4.

## Formal checks

Quotient.lean composes two modular certificates. Index.lean checks the finite order test, kernel growth and factorial saturation given the local data. The construction of the certificates, analytic estimates, rank argument and final splitter are outside Lean.

The mathematical argument, assumptions and references are in the manuscript. This package is independent. All typesetting definitions are embedded. The Lean files import only Std and can be checked separately. No complete verification of the main result is claimed.

Use Lean 4.37.0 and Typst 0.15.1 with its bundled fonts. The verification script requires Python 3.10 or later and uses the standard library. Run the following in a fresh copy of the package.

```text
python verify.py --typst typst
```

The check compares file hashes, invokes Lean, inspects the printed axiom lists and compiles a copy of the single Typst file in an empty temporary directory. The report records the compiler output at preparation time. The checksum list is for unmodified files. For an edited copy, run the individual commands instead.

```text
typst compile --ignore-system-fonts paper.typ rebuilt.pdf
lean Quotient.lean
lean Index.lean
```

The commands require installed tools. No bibliography service, shared style file, additional project, external Lean library or network call is needed to compile these sources using the installed versions.
