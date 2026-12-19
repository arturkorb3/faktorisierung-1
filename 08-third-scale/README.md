# Effective unconditional deterministic L[1/3] integer factorization beyond the arithmetic mean: truncated Heath-Brown splitting, mark-collapsed Xun–Zuckerman extraction, and exact constant floors

Preprint VIII · Working draft 1.0 · 19 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](third-scale.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

Unconditional, completely effective deterministic complete prime-factorization on the third scale $L_N[1/3, c]$ — with **no GRH**, **no Siegel ineffectiveness**, and **simultaneous worst-case workspace $S(N) \le L_N[1/3, O(1)]$ on every integer $N \ge 2$** — covering all fixed $r$-th arithmetic moments on $(X, 2X]$, every short interval $[X, X + X^\delta]$ ($\delta > 0$), balanced RSA semiprimes $\mathcal R_\eta(b)$ up to exception fraction $2^{-(1 - 3\varepsilon)\eta b}$, and adversarial worst-case batches with zero distributional assumptions. Introduces truncated factorial saturation at $Z = \exp(\beta_0 H_b)$, Minkowski-reduced ideal-basis splitting ($C_{\mathrm{split}} = 41.69\sqrt{C}$, a $1.96 \times 10^6$-fold reduction over Preprint I § 11), Shunia cancellation ($C_{\mathrm{split}} \to 0^+$ without GRH), algebraic mark-collapse ($z \equiv a_1 \bmod r$, factor-$5/3$ saving), Xun–Zuckerman extraction reaching the exact closed-form optimum and RTS lower floor $(192 m_f^2 \kappa)^{1/3}$ ($9.158\,\kappa^{1/3}$ two-field, $5.769\,\kappa^{1/3} = 3 c_{\mathrm{GNFS}}\,\kappa^{1/3}$ one-field; $11.54$–$18.32$ unconditionally with Preprint V fallback), and exact min-entropy, polynomial-width ($k_{\mathrm{KB}} \approx 2.35 b > b$), and Vandermonde-truncation barriers.

## Lean verification · Edition 1.0

[Lean package](../packages/Preprint-VIII-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone Lean 4.37.0 (`import Std` only, no Mathlib) modules certify 26 declarations, replayed by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`:

- `TruncatedSplit.lean` (6 checks): `gcd` trichotomy, $g_0 = 1$ exclusion of primes $p \le Q_0$, Minkowski ideal-basis exponent LP ($\alpha_T \ge 50$, element search $< \alpha_T$), $> 1.92 \times 10^6$-fold speedup, Shunia cancellation dominance, and exact dyadic geometric sum.
- `MarkCollapse.lean` (6 checks): Pointwise bound $16\tilde\Psi \le 56$ ($\tilde\Psi \le 7/2$), finite reverse Markov, exact $\Pr[\tilde\Psi > 0] \ge 1/280$, unique residue $z = a \bmod r$, exact $5/3$ mark-collapse ratio, and closed-form cube identities $c_{\mathrm{1F}} = 3 c_{\mathrm{GNFS}}$, $768 = 4 \cdot 192$.
- `ConstantFloor.lean` (7 checks): Exact nonnegative shift identity $(2p+d)(6p+5d)^3 - 432 p^2(p+d)^2 = 432 p^3 d + 1008 p^2 d^2 + 700 p d^3 + 125 d^4$, left/strict/right/global $\Phi^3 \ge 432$, AM–GM, and the complete RTS Constant Floor Theorem $(4\max(u, v) + \alpha)^3 \ge 192 m_f^2 \kappa$.
- `EntropyBarrier.lean` (7 checks): Finite image-list length, black-box min-entropy lower bound $(Q - P) K_{\mathrm{out}} \le Q S D$, composition invariance for $T$ derived masters, `KeyBreak U14.1` width $> 2$ and $h_* < 265$, minimal tuple sizes $r \ge 3, 5$, $2 \times 2$ determinant $\le 2 V^2$, and Vandermonde dichotomy ($m = 15$ vs. $m = 16$).

## Evidence and reproduction

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```

The standalone check `thirdscale_check.py` (reference output `thirdscale_check.txt`) verifies truncated factorial saturation, the Minkowski LP, real-quadratic ideal-basis determinants, finite Heath-Brown sums, exact rational reverse-Markov $1/280$, finite mark-collapse ratios ($624{,}624.6\times$ at $B = 5000$), closed-form optima and RTS floor across 998 asymmetric points, Shunia cancellation, and $50{,}721$ primitive $2 \times 2$ Vandermonde pairs.
