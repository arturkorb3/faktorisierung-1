# Complete integer factorization strictly below the heuristic GNFS constant (64/9)^(1/3) under RH and Dirichlet GRH

Preprint IX · Working draft 1.2 · 21 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](below-gnfs.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

Relative to the analytical lattice-counting, smoothness-extraction, and sparse linear-algebra infrastructure of Brown's `OneNorm` (`hexagon:2612.02791v1`, Appendices B–E) under RH and Dirichlet GRH together with Cureton–Thorner's Dedekind zero-free region (`hexagon:2610.00200v2`), constructs a two-tier multi-field `OneNorm` cascade lowering the provable expected Las Vegas bit complexity of complete integer factorization **strictly below the 1993 Buhler–Lenstra–Pomerance GNFS constant $(64/9)^{1/3} \approx 1.922999$** to **$L_N[1/3, 1.9060]$** in the standard RAM / linear-streamed bit model ($A_{\mathrm{col}} = 9529/10000$, hard trial clock $1.9060$, $9 \cdot 1906^3 = 62{,}317{,}668{,}744 < 64 \cdot 10^9$):

- **Scaled quadratic-character probes (Lemma 2.1):** Adapts Brown's Proposition D.2 at $x = 2^{T^8}$ simultaneously to all $M_{\mathrm{tot}} \le \exp(0.147 H)$ fan fields in $\operatorname{poly}(n_b)$ bit time per field (rate $0$, without $d!$), preserving deterministic absence of probe collisions ($\ell > 2^{T^8 - 1} > \max(2 G_0, |A_0|, V_n)$).
- **Strict Brown height guards & exact 13-box Phase-2 finite contraction:** Enforces $2\kappa > 1$ and $\delta_{\mathrm{hi}} = \delta_\ell = 1.43 > 1.424 = 2 x$ strictly everywhere, uses Brown's exact $1.415$ elliptic constant, $\zeta_{\mathrm{main}} = 10^{-4}$, and $K = 12$ window-level clearance, and uses a strict Phase-2 contraction budget $c_{\mathrm{hi}}^* = 0.9525 < A_{\mathrm{col}} = 0.9529$ with a Lean-certified 13-box finite trajectory ($R = 1024 \to A_{\mathrm{col}}$, unclamped $T_{\mathrm{raw}}(A_{\mathrm{col}}) = 0.9518 < A_{\mathrm{col}}$).
- **Prime-denominator strip, Lemma B.7, parity column & five-stage Las Vegas renewal:** Uses Brown's exact prime-denominator strip ($0 < a < b \implies \gcd(a, b) = 1$ and $|\Omega| \le 32 V^2 / p$ deterministically, even when $p > V$) across all 17 Phase-3 steps ($1.0160 \to 0.9529$), verifies Brown's single-point mean and `Lemma B.7` directly at $\mu_1 \ll 1$, retains Brown's common parity column alongside 3-block triangular pivots for `Lemma 3.1`, and follows Brown's five-stage conditioning hierarchy (`Lemmas 5.2–5.8`) to yield $q_N \ge 41013/(1048576 K_N)$ and expected Las Vegas bit time $L_N[1/3, 1.9060]$.
- **Strictly scoped unconditional obstructions (Theorem 3):** Exact extremal minimax ceiling $\gamma \le 1$ on $\mathcal C_{D,k}$ (noting the unbalanced `(1/4, 3/4)` profile at $\gamma = 2$), sublinear-degree Resultant–Entropy $k = 2$ floor for $d_1 + d_2 = o(L/\ln L)$ (contrasted with base-$3$ linear-degree polynomials at $1.6309 L$), and finite Hildebrand–Tenenbaum LSH / expected centered cosine bounds.

## Lean verification · Edition 1.0 (32 checks)

[Lean package](../packages/Preprint-IX-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone Lean 4.37.0 (`import Std` only, no Mathlib) modules certify 32 finite declarations, replayed by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`:

- `ScheduleMargins.lean` (13 checks): Strict cube bound $(1906/1000)^3 < 64/9$, strict Brown height guards ($2\kappa > 1$, $\delta_u = 1.43 > 2x$), all 10 main-field margins with explicit $\zeta_{\mathrm{main}} = 10^{-4}$ and exact $1.415$ constant, $K = 12$ window-level clearance, the complete 13-box Phase-2 finite contraction trajectory + slope $< 1/2$ + unclamped $T_{\mathrm{raw}}(A_{\mathrm{col}}) < A_{\mathrm{col}}$, and all 17 consecutive Phase-3 fan steps at uniform $\delta_\ell = 1.43$.
- `FanPoisson.lean` (8 checks): Sub-unit Paley–Zygmund, multiplicity-cap counting, `countPos <= listSum`, sum-of-squares domination, triangular pivot peeling, prime-denominator strip $0 < a < b$, parity-column nonempty even private support, and raw-strip lattice upper bound $|\Omega| \le 32 V^2 / p$.
- `GridConvexity.lean` (6 checks): Exact $k$-subset double-counting identity, strict integer and rational power convexity, 2D `SWAP = I - 2S`, and the unbalanced `(1/4, 3/4)` vs. balanced `(1/2, 1/2)` quantifier witness at $\gamma = 2$.
- `ResultantEntropy.lean` (5 checks): Non-asymptotic Resultant–Entropy inequality with explicit Sylvester/counting error terms (`resultant_entropy_k2_with_errors`, `resultant_entropy_k2_floor`), weighted-average ceiling, power superadditivity, and prime-$2$ cosine maximality.

*Outside Lean:* RH/GRH, Cureton–Thorner's Dedekind zero-free region, Brown's analytic smoothness and Gaussian lattice lemmas (Appendices B–E), Chernoff/Markov bounds, and full RAM/machine transition accounting remain outside Lean.

## Evidence and reproduction

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```
