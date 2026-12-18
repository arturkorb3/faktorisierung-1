# Effective unconditional deterministic integer factorization in exp(O((log N)^(2/3)(log log N)^(1/6))) time and L[1/3] space

Preprint V · Working draft 1.0 · 18 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](log-saving.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

This preprint combines the unconditional two-field time–space architecture of Preprint I with Shunia's exact counting-network contraction (`2612.03218v1`) to obtain simultaneous deterministic worst-case bounds $T(N) \le \exp(O((\ln N)^{2/3}(\ln\ln N)^{1/6}))$ and $S(N) \le L_N[1/3, O(1)]$ with **no Generalized Riemann Hypothesis** and **no Siegel ineffectiveness**, and establishes structural sharpness bounds for the binary-tree / Cauchy–Hermite framework.

## Reading guide

Section 1 states Theorems 1–4 and Corollary 1.2 (full effectiveness of Preprint I). Section 2 proves Theorem 2 (effective Siegel-zero band-phase suppression via Page's 1935 theorem, Khale's explicit Vinogradov–Korobov region, and the uniform band-phase loss $\ge \Lambda_j/(5\alpha^2)$). Section 3 proves the pointwise double implication, box masking, and dyadic greedy bit-fixing properties of the quadratic Paley–Zygmund potential $\widetilde\Psi$. Section 4 audits the bounded-arity error decomposition $Q_{\mathrm{err}} = Q_{\mathrm{mass}} + Q_{\mathrm{Gram}}^{\mathrm{raw}} + Q_{\mathrm{del}}^{\mathrm{pure}}$, proves the deterministic transfer to Preprint I Lemma 6, derives the exact half-integer Taylor recurrence for $\psi(y)$ in $\operatorname{poly}(n)$ space, and accounts for recursive Preprint I normalizers. Section 5 verifies all hypotheses of Shunia Theorem 2.1 and proves Theorem 1. Section 6 proves Theorem 4 (all-depth Cauchy–Hermite convergence $G(d, 2) < 19/15 < 4/3$, $s^2$-multilinear blowup, Kraft–Huffman wire bound, binary-tree sharpness, and critical wire-overhead threshold $\kappa = 1/4$). Section 7 details the scope of the Lean 4.37.0 proofs and numerical checks.

**Scope.** Theorem 1 assumes Shunia's exact counting theorem (`2612.03218v1`, Theorem 2.1, built on OpenAI, Liu–Zhang–Ren, and Akshima et al.) together with the classical analytic inputs of Preprint I (Khale, Page, Harcos's large sieve, and AKS). Corollary 1.2 (full effectiveness of Preprint I at $L_N[2/3]$ time and $L_N[1/3]$ space) requires no external counting-network input. No claim to a practical algorithm, leading constant, or historical priority is made.

**Points for review.** Check the shifted Perron contour at $\operatorname{Re} s = 1 - \frac{7}{4} b^{-3/4}$ and partial summation for the Landau–Page character in Section 2.3; the exact match between $Q_{\mathrm{mass}}, Q_{\mathrm{Gram}}^{\mathrm{raw}}, Q_{\mathrm{del}}^{\mathrm{pure}}$ and Preprint I Lemmas 5–6 in Section 4.1; the polynomial-space verification of Shunia's block prime checks in Section 5.1; and the truncation/precision bounds of the half-integer Taylor recurrence for $\psi(y)$ in Section 4.3.

## Lean verification · Edition 1.0

[Lean package](../packages/Preprint-V-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone modules use Lean 4.37.0 and `import Std` only (no Mathlib, 29 individually audited declarations, 2173 exported transitive declarations accepted by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`):

- `PaleyZygmund.lean` (11 checks): Pointwise double implication (`psi_certificate`), box mean without variance concentration (`box_mean_lower`), dyadic box masking (`maskBox_pos_iff`), and exact dyadic greedy bit-fixing induction over binary trees (`BTree.greedy_true_leaf_bound`, `BTree.greedy_certifies_positive`).
- `ErrorTransfer.lean` (6 checks): Row-mass bound $M < 3y$ from $Q_{\mathrm{mass}} < 1/2$ (`row_mass_from_q`), post-deletion discrepancy split (`sq_sub_le_two_sq`, `post_deletion_gram_scaled`), and discrete Cauchy–Schwarz over arbitrary lists (`cauchy_schwarz_list`, `diag_l1_from_l2`).
- `SiegelPhase.lean` (6 checks): Phase-attenuation polynomial (`sqrt_phase_bound`), band-gap algebra (`band_gap_algebra`), factorial factor (`fac_ge_sub_two`), universal Euler product bound $\prod_{m=5}^M (1 + 4/m^2) < 3 < 4 = C_0'$ (`euler_product_lt_three`), and Landau–Page single-exception sum bound (`landau_page_sum_bound`).
- `BarrierBounds.lean` (6 checks): All-depth Cauchy–Hermite bound $G(d, 2) < 19/15 < 4/3$ (`chSeries_upper`, `all_depth_series_lt_four_thirds`), $s$-way FFT blowup $s^4 < 2^{s^2}$ (`s_way_fft_blowup`), Kraft equality (`BinTree.kraft_eq`), and exact cubic AM–GM & $(\log W)^{-1/6}$ binary-tree sharpness (`cubic_amgm`, `binary_tree_sharpness`).

## Scope of the outstanding work

The Lean modules certify the finite algebraic, combinatorial, and greedy-search skeletons of Theorems 2, 3, and 4. The analytic components — Perron contour integration, Khale, Page, the large sieve, Preprint I's Lemmas 3–6 and Splitting Lemma, the analytic error bounds for $\psi(y)$, Shunia's Theorem 2.1, and Turing-machine complexity accounting — remain outside the Lean export.

## Evidence and reproduction

Run in this directory with Python 3.10+ and Lean 4.37.0 installed:

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```

The standalone Python check `numeric_check.py` (standard library only, reference output `numeric_check.txt`) is automatically executed by `verify.py` and confirms the rational Paley–Zygmund grid, 8-bit non-dyadic box bit-fixing on high-variance distributions, the Siegel-zero band-phase gap, the 80-digit `Decimal` half-integer Taylor recurrence for $\psi(y)$ (relative DDE error $\le 1.61 \times 10^{-54}$), and the contraction optimality bounds.
