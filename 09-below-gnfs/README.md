# Complete integer factorization strictly below the heuristic GNFS constant (64/9)^(1/3) under RH and Dirichlet GRH

Preprint IX · Working draft 1.3 · 21 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](below-gnfs.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

Relative to the analytical lattice-counting, smoothness-extraction, and sparse linear-algebra infrastructure of Brown's `OneNorm` (`hexagon:2612.02791v1`, Appendices B–E) under RH and Dirichlet GRH together with Cureton–Thorner's Dedekind zero-free region (`hexagon:2610.00200v2`), constructs a two-tier multi-field `OneNorm` cascade lowering the provable expected Las Vegas bit complexity of complete integer factorization **strictly below the 1993 Buhler–Lenstra–Pomerance GNFS constant $(64/9)^{1/3} \approx 1.922999$** to **$L_N[1/3, 1.9060]$** in the standard RAM / linear-streamed bit model ($A_{\mathrm{col}} = 9529/10000$, hard trial clock $1.9060$, $9 \cdot 1906^3 = 62{,}317{,}668{,}744 < 64 \cdot 10^9$):

- **Scaled & coupled quadratic-character probes (Lemma 2.1):** Adapts Brown's Proposition D.2 at $x = 2^{T^8}$ simultaneously to any family $1 \le M_{\mathrm{tot}} \le \exp(0.2 H)$ in $\operatorname{poly}(n_b)$ bit operations per field ($M_{\mathrm{tot}} \operatorname{poly}(n_b)$ aggregate, hence $\le \exp(0.147 H)$ for our cascade, without $d!$), coupling the bounded-proposal sampler to the ideal uniform sampler *before* conditioning on acceptance while preserving deterministic absence of probe collisions ($\ell > 2^{T^8 - 1} > \max(2 G_0, |A_0|, V_n)$).
- **Strict Brown height guards & exact 13-box Phase-2 finite contraction:** Enforces $2\kappa > 1$ and $\delta_{\mathrm{hi}} = \delta_\ell = 1.43 > 1.424 = 2 x$ strictly everywhere, uses Brown's exact $1.415$ elliptic constant, $\zeta_{\mathrm{main}} = 10^{-4}$, and $K = 12$ window-level clearance, and uses a strict Phase-2 contraction budget $c_{\mathrm{hi}}^* = 0.9525 < A_{\mathrm{col}} = 0.9529$ with a Lean-certified 13-box finite trajectory ($R = 1024 \to A_{\mathrm{col}}$, unclamped $T_{\mathrm{raw}}(A_{\mathrm{col}}) = 0.9518 < A_{\mathrm{col}}$).
- **Prime-denominator strip, full 17-step ladder, adaptivity invariance & on-time clock transfer:** Uses Brown's exact prime-denominator strip ($1/4 < a/b < 8/9 \implies \gcd(a, b) = 1$ and Lemma B.7 angle separation, with $|\Omega| \le 32 V^2 / p$ deterministically even when $p > V$) across all 17 fully tabulated Phase-3 steps ($1.0160 \to 0.9529$), verifies Brown's single-point mean and `Lemma B.7` directly at $\mu_1 \ll 1$ with explicit $o(1)$-absorbing reserves ($\zeta_0/2$, $\zeta_1/2$), retains Brown's common parity column alongside 3-block triangular pivots, gives complete per-trial operation-count accounting + three-layer adaptivity invariance + on-time clock transfer across Brown's five-stage conditioning hierarchy (`Lemmas 5.2–5.8`), and includes an Imported-Lemma Transfer Audit table for (H2)–(H3).
- **Strictly scoped unconditional obstructions (Theorem 3):** Exact extremal minimax ceiling $\gamma \le 1$ on $\mathcal C_{D,k}$ (noting the unbalanced `(1/4, 3/4)` profile at $\gamma = 2$), sublinear-degree Resultant–Entropy $k = 2$ floor for $d_1 + d_2 = o(L/\ln L)$ (contrasted with base-$3$ linear-degree polynomials at $1.6309 L$), and finite Hildebrand–Tenenbaum divisibility-LSH / expected centered cosine bounds.

## Lean verification · Edition 1.0 (34 checks)

[Lean package](../packages/Preprint-IX-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone Lean 4.37.0 (`import Std` only, no Mathlib) modules certify 34 finite declarations, replayed by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`:

- `ScheduleMargins.lean` (14 checks): Strict cube bound $(1906/1000)^3 < 64/9$, strict Brown height guards ($2\kappa > 1$, $\delta_u = 1.43 > 2x$), all 10 main-field margins with explicit $\zeta_{\mathrm{main}} = 10^{-4}$ and exact $1.415$ constant, $K = 12$ window-level clearance, the complete 13-box Phase-2 finite contraction trajectory + slope $< 1/2$ + unclamped $T_{\mathrm{raw}}(A_{\mathrm{col}}) < A_{\mathrm{col}}$, all 17 consecutive Phase-3 fan steps at uniform $\delta_\ell = 1.43$, and global per-trial rate dominance strictly below $1.9060$ (`all_trial_rates_lt_clock`).
- `FanPoisson.lean` (9 checks): Sub-unit Paley–Zygmund, multiplicity-cap counting, `countPos <= listSum`, sum-of-squares domination, triangular pivot peeling, prime-denominator strip $0 < a < b$ (`strip_forces_pos_lt_den`) and quantitative ratio $1/4 < a/b < 8/9$ (`strip_ratio_bounded_away_from_one`), parity-column nonempty even private support, and raw-strip lattice upper bound $|\Omega| \le 32 V^2 / p$.
- `GridConvexity.lean` (6 checks): Exact $k$-subset double-counting identity, strict integer and rational power convexity, 2D `SWAP = I - 2S`, and the unbalanced `(1/4, 3/4)` vs. balanced `(1/2, 1/2)` quantifier witness at $\gamma = 2$.
- `ResultantEntropy.lean` (5 checks): Non-asymptotic Resultant–Entropy inequality with explicit Sylvester/counting error terms (`resultant_entropy_k2_with_errors`, `resultant_entropy_k2_floor`), weighted-average ceiling, power superadditivity, and prime-$2$ cosine maximality.

*Outside Lean:* RH/GRH, Cureton–Thorner's Dedekind zero-free region, Brown's analytic smoothness and Gaussian lattice lemmas (Appendices B–E), Chernoff/Markov bounds, and full RAM/machine transition accounting remain outside Lean.

## Evidence and reproduction

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```
