# Rank certificates for modular relations via capped cubes and local decoding

Preprint III · Working draft 1.0 · 16 December 2026  
Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](codes.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

An explicit bound on capped counts of modular relations forces a rank gain. The proof uses a weighted binary cube. Two extensions treat observations with more than two auxiliary factors.

## Reading guide

Start with Theorem 1 and its sharpness examples. Section 4 turns the inequality into a deterministic order certificate. Section 5 calibrates the test. Sections 6 and 7 give the coding and entropy extensions. Section 8 contains two reproducible examples.

**Scope.** The capped rank criterion is unconditional. Its calibration at a fixed modulus uses (11) and averages over a common multiplier. A corresponding guarantee for multiplier one remains open. The odd-query bound uses the stated external theorem of Janzer and Manohar.

**Points for review.** Compare the cap with both the uncapped estimate and the active-color test. Section 8.1 exhibits a case where only the capped inequality certifies a positive gain.

## Formal checks

Cube.lean checks the weighted cube estimate, floor-parity encoding and the final finite inequality under explicit counting assumptions. It omits the rational rank reduction, the arithmetic applications and the coding bounds.

The mathematical argument, assumptions and references are in the manuscript. This package is independent. All typesetting definitions are embedded. The Lean files import only Std and can be checked separately. No complete verification of the main result is claimed.

Use Lean 4.37.0 and Typst 0.15.1 with its bundled fonts. The verification script requires Python 3.10 or later and uses the standard library. Run the following in a fresh copy of the package.

```text
python verify.py --typst typst
```

The check compares file hashes, invokes Lean, inspects the printed axiom lists and compiles a copy of the single Typst file in an empty temporary directory. The report records the compiler output at preparation time. The checksum list is for unmodified files. For an edited copy, run the individual commands instead.

```text
typst compile --ignore-system-fonts paper.typ rebuilt.pdf
lean Cube.lean
```

Run `python lift_check.py` without optimization for the 1,134-product enumeration at two settings and the separate example at N = 2,407,453. The expected standard output is in `lift_check.txt`. The finite computation tests certificates and does not establish an asymptotic frequency.

The commands require installed tools. No bibliography service, shared style file, additional project, external Lean library or network call is needed to compile these sources using the installed versions.
