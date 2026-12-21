# Effective band-phase suppression in deterministic integer factorization

Preprint V · Working draft 1.3 · 20 December 2026 · [hexagon:2612.04958v1](https://hexagonmath.org/2612.04958v1)

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](log-saving.pdf) · [Hexagon](https://hexagonmath.org/2612.04958v1) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

This preprint supersedes draft 1.0 (whose Theorem 1 claimed an unconditional $\exp(O((\ln N)^{2/3}(\ln\ln N)^{1/6}))$ worst-case time bound in $L_N[1/3]$ space while retaining Preprint I's exhaustive prime scan through $Z = \lfloor M^{1/8} \rfloor$ and resident certificate $V = D!E$, a combination ruled out by Appendix C). The revised manuscript proves an effective approximation for twisted prime sums on the band $[\sqrt{B}, B]$ at polynomial conductors allowing a possible real exceptional zero, constructs common conductor weights via uniform band-phase suppression and an integrated multiplicative large sieve, and derives an effective form of Preprint I's smooth-window distribution estimate (D1) — and conditionally the effective onset of Preprint I (`hexagon:2612.04828v1`) — without Siegel's theorem.

## Reading guide

Section 1 states the problem, scope, and notion of effectivity. Section 2 proves the uniform band-phase loss inequality (Lemma 2.1), truncated exponential stability (Lemma 2.2), and abstract integrated attenuation (Proposition 2.3). Section 3 proves effective prime-band alternatives at polynomial conductors (Theorem 3.1), the integrated large-sieve square bound (Lemma 3.2), and effective phase-preserving conductor weights (Theorem 3.3). Section 4 proves the transfer to the effective smooth-window distribution estimate (D1) relative to listed effective inputs of Preprint I ([hexagon:2612.04828v1](https://hexagonmath.org/2612.04828v1), Corollary 4.1) and states the conditional effectivity of Preprint I's $L_N[2/3]$ time and $L_N[1/3]$ space theorem (Corollary 4.2). Section 5 summarizes all dependencies and proof status. Supplementary Appendices A–D treat: (A) a masked finite-moment quadratic certificate (`Theorem A.1`, `Lemma A.2`, `Proposition A.3`, `Lemmas A.4–A.5`), (B) uniform complex block bounds and absolute finite-precision half-interval Taylor estimates for the convolution density $\psi$ (`Lemma B.1`, `Theorem B.2`), (C) the shared-cutoff resource model obstruction ruling out simultaneous $L_N[1/3]$ space and $o(L_N[2/3])$ time under exhaustive prime scan + resident $D!E$ (`Propositions C.1–C.2`), and (D) elementary bounds in abstract series, weighted binary-tree, and real-valued optimization models (`Propositions D.1–D.3`).

**Scope.** The central analytic estimates in Sections 2–3 use classical effective zero-free regions (Khale, Davenport) and Harcos's multiplicative large sieve, with no GRH and no lower bound from Siegel's theorem on $1 - \beta$. Corollary 4.1 imports listed effective density, smoothing, and large-conductor estimates from Preprint I (`2612.04828v1`); Corollary 4.2 additionally assumes the correctness and effectiveness of the remaining proofs of Preprint I. No numerical values for the effective asymptotic onset thresholds are claimed, and no priority claim is made.

**Points for review.** Check the shifted Perron contour at $\operatorname{Re} s = 1 - w$ / $1 - \frac{7}{4} w$ and partial summation in Theorem 3.1; the telescoping principal-character central error and complementary frequency tail in Corollary 4.1; the pairwise total-variation and residue-class occupancy hypotheses in Lemmas A.4–A.5; and the complex block norm induction and dyadic rounding propagation in Lemma B.1 and Theorem B.2.

## Companion Lean archive · Edition 1.0 (not claimed by the v1.3 manuscript)

[Lean package](../packages/Preprint-V-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

As stated explicitly in Section 5 of draft 1.3, **the v1.3 manuscript itself claims no Lean kernel verification or independently audited formal supplement**. The four standalone `Std`-only Lean 4.37.0 modules carried over from draft 1.0 (29 declarations, 2173 exported transitive declarations accepted by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`) are retained here solely as auxiliary checks of selected elementary algebraic and combinatorial inequalities:

- `PaleyZygmund.lean` (11 checks): Pointwise quadratic implications (`psi_certificate`), box mean lower bound (`box_mean_lower`), dyadic box masking (`maskBox_pos_iff`), and dyadic greedy conditional averaging over binary trees (`BTree.greedy_true_leaf_bound`, `BTree.greedy_certifies_positive`) — cf. Appendix A (`Theorem A.1`, `Proposition A.3`).
- `ErrorTransfer.lean` (6 checks): Elementary square-split and discrete Cauchy–Schwarz inequalities over integer lists (`sq_sub_le_two_sq`, `cauchy_schwarz_list`, `diag_l1_from_l2`) — cf. Appendix A.6.
- `SiegelPhase.lean` (6 checks): Phase-attenuation polynomial (`sqrt_phase_bound`), cleared-denominator band-gap algebra (`band_gap_algebra`), factorial factor (`fac_ge_sub_two`), universal product bound $\prod_{m=5}^M (1 + 4/m^2) < 3$ (`euler_product_lt_three`), and a finite single-exception sum bound (`landau_page_sum_bound`) — cf. Lemmas 2.1–2.2 and Lemma A.2.
- `BarrierBounds.lean` (6 checks): Series majorant $G_h(2) < 19/15 < 4/3$ (`chSeries_upper`, `all_depth_series_lt_four_thirds`), $s^4 < 2^{s^2}$ (`s_way_fft_blowup`), Kraft equality (`BinTree.kraft_eq`), and exact cubic AM–GM & $8 c_1 \lambda F_1^6 \ge 729$ (`cubic_amgm`, `binary_tree_sharpness`) — cf. Appendix D (`Propositions D.1–D.3`).

## Scope of the outstanding work

All analytic components — Perron contour integration, Khale, Davenport, Harcos's large sieve, the transfer to Preprint I (`2612.04828v1`), the complex block bounds and finite-precision Taylor error theorem in Appendix B, and the shared-cutoff trade-off in Appendix C — are proved in the manuscript text and remain outside the auxiliary Lean archive.

## Evidence and reproduction

Run in this directory with Python 3.10+ and Lean 4.37.0 installed:

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```

The standalone Python check `numeric_check.py` (standard library only, reference output `numeric_check.txt`) is automatically executed by `verify.py` and checks the rational Paley–Zygmund grid, dyadic box bit-fixing, the band-phase gap, the 80-digit `Decimal` half-integer Taylor recurrence for $\psi(y)$, and the series/optimization bounds of Appendix D.
