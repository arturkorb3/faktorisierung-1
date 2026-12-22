# Unconditional Las Vegas integer factorization in expected time L_N[1/3, 7.25]: Landau–Page twisted-class one-norm reduction, split high/low uniform-box descent, and exact rational schedules

Preprint X · **Working draft 1.2** · 22 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](unconditional-descent.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

> **Working draft:** This manuscript is an unrefereed working draft; no priority claim is made.

Establishes two **pure uniform-box** unconditional (zero RH, zero GRH, zero unit-cost RAM, zero discrete-Gaussian `(B.1)` / Lemma B.3 / B.6 assumptions, zero LPP at intermediate scales $Y_0, Y_1$) Las Vegas integer-factorization schedules strictly inside the analytic framework of Brox's `U14.1` written proof ($14.1$): **$L_N[1/3, 7.25]$** (`-48.6%` vs. `14.1`, using multitape Bernstein (2004) product/remainder-tree batch smoothness in blocks of size $B$ plus deterministic streamed stack sorting and Hensel binary lifting, $h_* = 222$, true additive rate slack $\delta_C = 0.01047 > 0.0104$) and **$L_N[1/3, 8.70]$** (`-38.3%`, staying completely inside Brox's non-streamed `U14.1` frame-copy and cubic LLL square-root multitape model with zero imports from `OneNorm`, $h_* = 121$, true additive rate slack $\delta_C = 0.02174 > 0.0217$).

## Lean verification · Edition 1.2

[Lean package](../packages/Preprint-X-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone Lean 4.37.0 (`import Std` only, no Mathlib) modules certify 30 finite declarations, replayed by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin` (imported analytic number theory lemmas, Bernstein/Kalai subroutines, and the end-to-end Turing-machine model remain outside Lean):

- `TwistedMatching.lean` (4 checks): Coprime square factorization, squarefree product uniqueness, Landau–Page conflict degree $\le 1$, and greedy independent set of size $\ge |V|/2$.
- `SchurSpectral.lean` (9 checks): Integer AM–GM, double-sum swap, discrete Schur–Gershgorin symmetric Gram quadratic-form bound, finite Markov counting bound, principal-genus Cauchy–Schwarz pairing, capped $L^2$ deviation, two-draw pointwise $L_\infty$ convolution bound, exact $K_{kN}$ genus-factor cancellation, and $(r!)^2 \binom{2r}{r} = (2r)!$.
- `PrivateSwitch.lean` (12 checks): Exact $\mathbb Z[\sqrt{-3 k u v}]$ ideal identities $U^2 = (g)$, sign flip/preservation mod $u, v$, unweighted & weighted $(1 - \Delta)/2$ pairing bounds, distinct split-prime ideal classes, squarefree ideal-to-class injectivity $\Phi : \mathcal B_0 \hookrightarrow \mathrm{Pic}(\mathcal O_k)$, dyadic window upper & lower bounds $\mathcal W_{j(k)} \subseteq (\lfloor L_k/18 \rfloor, \lfloor L_k/4 \rfloor]$ ($N \ge 4096$), and strict reduction $a < c$ for $64 a^2 \le N$.
- `UnconditionalSchedule.lean` (5 checks): Exact rational verification of all 27 pure uniform-box inequalities, strict deterministic upper height $\eta_m < h_* < (a_{\mathrm{lo}} - v_{\mathrm{bot}}) A / c$ ($h_* = 222, 121$), Bernstein batch cost $s + A$, Brox § 6 direct costs, and certified true additive rate slacks $\delta_C > 0.0104$ (`7.25`) and $\delta_C > 0.0217$ (`8.70`).

## Evidence and reproduction

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```
