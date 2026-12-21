# Complete integer factorization strictly below the heuristic GNFS constant (64/9)^(1/3) under RH and Dirichlet GRH

Preprint IX · **Early working draft 1.0** · 19 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](below-gnfs.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

> **Early working draft:** This manuscript has not yet undergone iterative external review or full audit of its analytic arguments; no priority claim is made.

Pushes the provable expected Las Vegas bit complexity of complete integer factorization under RH and Dirichlet GRH **strictly below the 1993 Buhler–Lenstra–Pomerance GNFS constant $(64/9)^{1/3} \approx 1.922999$** in the standard random-access bit model: achieves **$L_N[1/3, 1.9050]$** at an explicit rational schedule ($A_{\mathrm{col}} = 1905/2000$, limiting threshold **$c_{\mathrm{TT}}^* = 1.90381358$**, within $0.00193$ of Coppersmith's heuristic $1.901884$) by replacing `OneNorm`'s single-tier auxiliary descent with a two-tier multi-field cascade ($K = 12$ screens, Phase 2 high auxiliary field $K_{\mathrm{hi}}$ from $B_R$ to $B_{\mathrm{mid}} = U(1.025)$, and an explicit 16-step Phase-3 pure-rational Coppersmith fan with zero algebraic children, certified via `OneNorm`'s Lemma B.5 + sub-unit Paley–Zygmund + Chernoff + multiplicity cap $K_0 = 10$). Complemented by three unconditional single-$N$ obstructions: the universal $\gamma \le 1$ convexity ceiling for all $D$-dimensional signed grid clique contractions (beyond Anthropic's October 2026 ETH refutation), the Resultant–Entropy $k = 2$ floor, and the saddle-point LSH/cosine collapse.

## Lean verification · Edition 1.0

[Lean package](../packages/Preprint-IX-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone Lean 4.37.0 (`import Std` only, no Mathlib) modules certify 29 declarations, replayed by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`:

- `ScheduleMargins.lean` (15 checks): Strict cube inequalities $(1905/1000)^3 < 64/9$ and $(1904/1000)^3 < 64/9$, all 10 main-field margins (Vandermonde, mesh, `rs1`/`rs2`, low-box fp/gap/energy, `K = 12` & prelim overheads), Phase-2 $9/10 < c_{\mathrm{hi}} < A$, slope $< 1/2$, mesh $> 6/5$, and all 16 consecutive steps of the explicit Phase-3 rational fan ladder at $\beta_{\mathrm{bud}} = 9524/10000$ with excess $\ge 1/20000$, uniform $\Delta_\ell(P) < \kappa_\ell/2$, and $s_{A,\ell} - \kappa_\ell > 7/10$.
- `FanPoisson.lean` (5 checks): Sub-unit Paley–Zygmund lower bound, multiplicity-cap counting, `countPos <= listSum`, sum-of-squares domination $\sum L_j^2 \le (\sum L_j)^2$, and upper-triangular pivot peeling.
- `GridConvexity.lean` (5 checks): Exact $k$-subset double-counting identity, strict integer and rational power convexity ($\gamma > 1$ impossibility), and exact 2D `SWAP = I - 2S` singlet identity.
- `ResultantEntropy.lean` (4 checks): One-line Resultant–Entropy $k = 2$ floor, weighted-average cosine ceiling, integer power superadditivity, and prime-$2$ cosine maximality.

## Evidence and reproduction

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```
