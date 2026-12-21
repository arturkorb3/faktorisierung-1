# Unconditional Las Vegas integer factorization in expected time L_N[1/3, 6.29]: Landau–Page twisted-class one-norm reduction, split high/low multilevel descent, and exact rational schedules

Preprint X · **Early working draft 1.0** · 19 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](unconditional-descent.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

> **Early working draft:** This manuscript has not yet undergone iterative external review or full audit of its analytic arguments; no priority claim is made.

Reduces the leading constant of **completely unconditional** (zero RH, zero GRH, zero heuristic smoothness assumptions, zero LPP on intermediate scales $Y_0, Y_1$) Las Vegas integer factorization on the third scale $L_N[1/3, c]$ by more than **55 %** relative to Brox's `U14.1` ($14.1$). Combines (i) a self-contained, effective **Landau–Page matching + Schur–Gershgorin twisted-class one-norm engine** in $\mathcal O_k = \mathbb Z[\sqrt{-3 k N}]$ ($k \le \lceil (\ln N)^{10} \rceil$) with even $k_0 = 2r$ principal-genus Cauchy–Schwarz pairing that de-GRHs `OneNorm`'s class-group reduction and halves the broad-band shape loss from $\frac{2}{3}\kappa c$ to $\frac{1}{3}\kappa c$, with (ii) **split high/low single-scale multilevel descent** ($v_{\mathrm{hi}} = 401/200$, $a_{\mathrm{hi}}$ vs. rate-zero low-level recursive subcalls of size $N^{o(1)}$ on $a_{\mathrm{lo}}$). Establishes classical unconditional exact rational schedules **$L_N[1/3, 6.29]$** (discrete Gaussian box with strict `OneNorm` Lemma B.3 lattice mesh $> 2.2$ + conservative `28c` probe + streamed Hensel, $-55.4\%$), **$L_N[1/3, 7.29]$** (pure `U14.1` elementary uniform integer windows with zero B.3 dependency + `28c` + streamed, $-48.3\%$), and **$L_N[1/3, 8.72]$** (pure `U14.1` uniform windows + `28c` + non-streamed `U14.1` frame-copy charges, $-38.2\%$); a separate extension contingent on Cureton–Thorner's Dedekind zero-free preprint (`2610.00200v2`) reaches **$L_N[1/3, 5.32]$** ($-62.3\%$).

## Lean verification · Edition 1.0

[Lean package](../packages/Preprint-X-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone Lean 4.37.0 (`import Std` only, no Mathlib) modules certify 24 declarations, replayed by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`:

- `TwistedMatching.lean` (4 checks): Coprime square factorization, squarefree product uniqueness, Landau–Page conflict degree $\le 1$, and greedy independent set of size $\ge |V|/2$.
- `SchurSpectral.lean` (7 checks): Integer AM–GM, double-sum swap, discrete Schur–Gershgorin symmetric Gram quadratic-form bound, finite Markov counting bound, principal-genus Cauchy–Schwarz pairing, capped $L^2$ deviation, and two-draw pointwise $L_\infty$ convolution bound.
- `PrivateSwitch.lean` (8 checks): Exact $\mathbb Z[\sqrt{-3 k u v}]$ ideal identities $U^2 = (g)$, sign flip/preservation mod $u, v$, unweighted & weighted $(1 - \Delta)/2$ involution-pairing split bounds, and distinct split-prime ideal classes ($x^2 + 3 k N y^2 \neq p_1 p_2$).
- `UnconditionalSchedule.lean` (5 checks): Exact rational verification of all 20 inequalities (including `4 R_0 < 1`, `4 R_1 < v_hi/kappa`, strict `OneNorm` B.3 mesh $> 11/5$ on Gaussian schedules, and cube margins) for `6.29`, `7.29`, `8.72`, and `5.32`, plus comparison against `14.1`.

## Evidence and reproduction

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```
