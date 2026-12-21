# Complete integer factorization strictly below the heuristic GNFS constant (64/9)^(1/3) under RH and Dirichlet GRH

Preprint IX · Working draft 1.1 · 21 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](below-gnfs.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

Relative to the analytical lattice-counting, smoothness-extraction, and sparse linear-algebra infrastructure of Brown's `OneNorm` (`hexagon:2612.02791v1`, Appendices B, C, E) under RH and Dirichlet GRH together with Cureton–Thorner's Dedekind zero-free region (`hexagon:2610.00200v2`), pushes the provable expected Las Vegas bit complexity of complete integer factorization **strictly below the 1993 Buhler–Lenstra–Pomerance GNFS constant $(64/9)^{1/3} \approx 1.922999$** to **$L_N[1/3, 1.9060]$** in the standard RAM / linear-streamed bit model. Working draft 1.1 supersedes early draft 1.0 and closes all critical gaps identified in external review:

- **Repaired quadratic-character probes (Lemma 2.1):** Resolves both standalone gaps in Brown's `Proposition D.2` ($x = 2 T^8$ failing $T x^{-1/128} \to 0$ and bit-length $T$ confused with $G_0, V_n$) at $x = \lceil \exp((\ln D)^5) \rceil$ with explicit discriminant/unit tests and probe-collision avoidance, scaling simultaneously to all $M_{\mathrm{tot}} = \exp(O(H))$ fan fields at rate $0$ per field (eliminating $d!$).
- **Strict Brown height guards & exact 13-box Phase-2 finite contraction:** Enforces $2\kappa > 1$ and $\delta_{\mathrm{hi}} = \delta_\ell = 1.43 > 1.424 = 2 x$ strictly everywhere, uses Brown's exact $1.415$ elliptic constant, $\zeta_{\mathrm{main}} = 10^{-4}$, and $K = 12$ window-level clearance, and replaces Phase 2's equality boundary by a strict contraction budget $c_{\mathrm{hi}}^* = 0.9525 < A_{\mathrm{col}} = 0.9529$ with a Lean-certified 13-box finite trajectory ($R = 1024 \to A_{\mathrm{col}}$, unclamped $T_{\mathrm{raw}}(A_{\mathrm{col}}) = 0.9518 < A_{\mathrm{col}}$).
- **Prime-denominator strip, Lemma B.7, parity column & Las Vegas renewal:** Uses Brown's exact prime-denominator strip ($0 < a < b \implies \gcd(a, b) = 1$ deterministically) across all 17 Phase-3 steps ($1.0160 \to 0.9529$), verifies Brown's single-point mean and `Lemma B.7` (not B.5) directly at $\mu_1 \ll 1$, retains Brown's common parity column alongside 3-block triangular pivots for nonempty even private support in `Lemma 3.1`, and proves almost-sure termination and expected Las Vegas bit time via stopped-trial renewal.
- **Strictly scoped unconditional obstructions (Theorem 3):** Exact extremal minimax ceiling $\gamma \le 1$ on $\mathcal C_{D,k}$ (explicitly noting the unbalanced `(1/4, 3/4)` profile at $\gamma = 2$), sublinear-degree Resultant–Entropy $k = 2$ floor for $d_1 + d_2 = o(L/\ln L)$ (explicitly documenting the base-$3$ ternary sharpness counterexample at $1.6309 L$), and finite Hildebrand–Tenenbaum LSH / expected centered cosine bounds.

## Lean verification · Edition 1.0 (31 checks)

[Lean package](../packages/Preprint-IX-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone Lean 4.37.0 (`import Std` only, no Mathlib) modules certify 31 finite declarations, replayed by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`:

- `ScheduleMargins.lean` (13 checks): Strict cube bound $(1906/1000)^3 < 64/9$, strict Brown height guards ($2\kappa > 1$, $\delta_u = 1.43 > 2x$), all 10 main-field margins with explicit $\zeta_{\mathrm{main}} = 10^{-4}$ and exact $1.415$ constant, $K = 12$ window-level clearance, the complete 13-box Phase-2 finite contraction trajectory + slope $< 1/2$ + unclamped $T_{\mathrm{raw}}(A_{\mathrm{col}}) < A_{\mathrm{col}}$, and all 17 consecutive Phase-3 fan steps at uniform $\delta_\ell = 1.43$.
- `FanPoisson.lean` (7 checks): Sub-unit Paley–Zygmund, multiplicity-cap counting, `countPos <= listSum`, sum-of-squares domination, triangular pivot peeling, prime-denominator strip $0 < a < b$, and parity-column nonempty even private support.
- `GridConvexity.lean` (6 checks): Exact $k$-subset double-counting identity, strict integer and rational power convexity, 2D `SWAP = I - 2S`, and the unbalanced `(1/4, 3/4)` vs. balanced `(1/2, 1/2)` quantifier witness at $\gamma = 2$.
- `ResultantEntropy.lean` (5 checks): Non-asymptotic Resultant–Entropy inequality with explicit Sylvester/counting error terms (`resultant_entropy_k2_with_errors`, `resultant_entropy_k2_floor`), weighted-average ceiling, power superadditivity, and prime-$2$ cosine maximality.

*Outside Lean:* RH/GRH, Cureton–Thorner's Dedekind zero-free region, Brown's analytic smoothness and Gaussian lattice lemmas (Appendices B, C, E), Chernoff/Markov bounds, and full RAM/machine transition accounting remain outside Lean.

## Evidence and reproduction

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```
