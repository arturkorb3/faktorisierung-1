# Unconditional Las Vegas integer factorization in expected time L_N[1/3, 7.25]: Landau–Page twisted-class one-norm reduction, split high/low uniform-box descent, and exact rational schedules

Preprint X · **Working draft 1.1** · 22 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](unconditional-descent.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

> **Working draft 1.1:** This manuscript is an unrefereed working draft; no priority claim is made.

Establishes two **pure uniform-box** unconditional (zero RH, zero GRH, zero discrete-Gaussian `(B.1)` / Lemma B.3 / B.6 assumptions, zero LPP at intermediate scales $Y_0, Y_1$) Las Vegas integer-factorization schedules strictly inside the analytic framework of Brox's `U14.1` written proof ($14.1$): **$L_N[1/3, 7.25]$** (`-48.6%` vs. `14.1`, using deterministic streamed stack sorting and Hensel binary lifting) and **$L_N[1/3, 8.70]$** (`-38.3%`, staying completely inside Brox's non-streamed `U14.1` frame-copy and cubic LLL square-root machine model with zero imports from `OneNorm`). Combines (i) a self-contained, effective **Landau–Page matching + Schur–Gershgorin twisted-class one-norm engine** in $\mathcal O_k = \mathbb Z[\sqrt{-3 k N}]$ ($k \le \lceil (\ln N)^{10} \rceil$, $\gcd(k, 6N)=1$, twist density $3/\pi^2$) with $\operatorname{poly}(\ln N)$-time Kalai factored-integer sampling, two-draw pointwise $L_\infty$-uniformity, zero-sum dyadic-offset broad-band pairing (cancelling $(\ln Y_0)^{k_0}$ identically), strict ideal-to-class injectivity, exact cancellation of the genus-group order $K_{kN}$ valid for every $B$-rough composite $N$, and an injective comparison-experiment private switch valid for every $\omega(N) \ge 2$, with (ii) **split high/low pure uniform-box descent** ($v_{\mathrm{hi}} = 401/200$, small $a_{\mathrm{hi}}$, and rate-zero low-level recursive subcalls of size $N^{o(1)}$).

## Lean verification · Edition 1.1

[Lean package](../packages/Preprint-X-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone Lean 4.37.0 (`import Std` only, no Mathlib) modules certify 28 finite declarations, replayed by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin` (imported analytic number theory lemmas and the end-to-end Turing-machine model remain outside Lean):

- `TwistedMatching.lean` (4 checks): Coprime square factorization, squarefree product uniqueness, Landau–Page conflict degree $\le 1$, and greedy independent set of size $\ge |V|/2$.
- `SchurSpectral.lean` (9 checks): Integer AM–GM, double-sum swap, discrete Schur–Gershgorin symmetric Gram quadratic-form bound, finite Markov counting bound, principal-genus Cauchy–Schwarz pairing, capped $L^2$ deviation, two-draw pointwise $L_\infty$ convolution bound, exact $K_{kN}$ genus-factor cancellation, and $(r!)^2 \binom{2r}{r} = (2r)!$.
- `PrivateSwitch.lean` (10 checks): Exact $\mathbb Z[\sqrt{-3 k u v}]$ ideal identities $U^2 = (g)$, sign flip/preservation mod $u, v$, unweighted & weighted $(1 - \Delta)/2$ pairing bounds, distinct split-prime ideal classes, squarefree ideal-to-class injectivity $\Phi : \mathcal B_0 \hookrightarrow \mathrm{Pic}(\mathcal O_k)$, and dyadic window product bound $16 p_1 p_2 \le k N < 3 k N$.
- `UnconditionalSchedule.lean` (5 checks): Exact rational verification of all 22 pure uniform-box inequalities and Brox § 6 direct costs for Schedule A (`7.25 = 29/4`, margin $> 3/200$) and Schedule B (`8.70 = 87/10`, margin $> 1/50$), plus comparison against `14.1`.

## Evidence and reproduction

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```
