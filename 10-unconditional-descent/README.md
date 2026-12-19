# Unconditional Las Vegas integer factorization in expected time L_N[1/3, 6.03]: Landau–Page twisted-class one-norm reduction, split high/low multilevel descent, and exact rational schedules

Preprint X · Working draft 1.0 · 19 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](unconditional-descent.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

Reduces the leading constant of **completely unconditional** (zero RH, zero GRH, zero heuristic smoothness assumptions, zero LPP on intermediate scales $Y_0, Y_1$) Las Vegas integer factorization on the third scale $L_N[1/3, c]$ by more than **57 %** relative to Brox's `U14.1` ($14.1$). Combines (i) a self-contained, effective **Landau–Page matching + Schur–Gershgorin twisted-class one-norm engine** in $\mathcal O_k = \mathbb Z[\sqrt{-3 k N}]$ ($k \le \lceil (\ln N)^{10} \rceil$) that de-GRHs `OneNorm`'s class-group reduction and halves the broad-band shape loss from $\frac{2}{3}\kappa c$ to $\frac{1}{3}\kappa c$, with (ii) **split high/low single-scale multilevel descent** ($v_{\mathrm{hi}} = 401/200$, $a_{\mathrm{hi}}$ vs. rate-zero low-level recursive subcalls of size $N^{o(1)}$ on $a_{\mathrm{lo}}$). Establishes exact rational schedules **$L_N[1/3, 6.03]$** (discrete Gaussian box + conservative `28c` probe + streamed Hensel square root), **$L_N[1/3, 7.39]$** (retaining `U14.1`'s exact uniform windows + `28c`), **$L_N[1/3, 5.48]$** (Gaussian + Cureton–Thorner Dedekind probe), and **$L_N[1/3, 9.83]$** even under `U14.1`'s non-streamed frame-copy charge.

## Lean verification · Edition 1.0

[Lean package](../packages/Preprint-X-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone Lean 4.37.0 (`import Std` only, no Mathlib) modules certify 18 declarations, replayed by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`:

- `TwistedMatching.lean` (4 checks): Coprime square factorization, squarefree product uniqueness, Landau–Page conflict degree $\le 1$, and greedy independent set of size $\ge |V|/2$.
- `SchurSpectral.lean` (4 checks): Integer AM–GM, double-sum swap, discrete Schur–Gershgorin symmetric Gram quadratic-form bound, and finite Markov counting bound.
- `PrivateSwitch.lean` (6 checks): Exact $\mathbb Z[\sqrt{-3 k u v}]$ ideal identities $U^2 = (g)$, sign flip/preservation mod $u, v$, and involution-pairing $\ge 1/2$ split bound.
- `UnconditionalSchedule.lean` (4 checks): Exact rational verification of all 17 inequalities (including cube recursion margins) for `6.03`, `7.39`, and `5.48`, plus comparison against `14.1`.

## Evidence and reproduction

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```
