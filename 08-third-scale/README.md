# Effective unconditional deterministic L[1/3] integer factorization beyond the arithmetic mean: truncated Heath-Brown splitting, Xun–Zuckerman extraction, and exact RTS constant floors

Preprint VIII · Working draft 1.0 · 19 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](third-scale.pdf) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

Unconditional, completely effective deterministic complete prime-factorization on the third scale $L_N[1/3, O(1)]$ — with **no GRH**, **no Siegel ineffectiveness**, and **simultaneous worst-case workspace $S(N) \le L_N[1/3, O(1)]$ on every integer $N \ge 2$** — covering all fixed $r$-th arithmetic moments on $[2^{b-1}, 2^b)$, every short interval $[X, X + X^\delta]$ ($\delta > 0$), rough integers and balanced RSA semiprimes $\mathcal R_\eta(b)$ up to at most $2^{(1 - (1 - 3\varepsilon)\eta)b}$ exceptions, and adversarial worst-case batches with zero distributional assumptions. Introduces truncated factorial saturation at $Z = \exp(\beta_0 H_N)$ and $Q_0 = \exp(C V_N)$ (for every fixed $C > 0$), Minkowski-reduced ideal-basis splitting ($C_{\mathrm{split}} = 43.36\sqrt{C}$ in the unified $\ln N$ scale, a $1.88 \times 10^6$-fold reduction over Preprint I § 11) with dynamically scaled Heath-Brown band $W_{\mathrm{HB}} = \exp(\min(1, 2\sqrt{C}, \beta_0) H_N)$ and a $2$-adic dichotomy, Shunia cancellation eliminating splitting overhead ($C \to 0^+$) via Preprint V's fallback, Xun–Zuckerman seed optimality ($2 + 2\alpha$) on $r$-th moments, exact dual RTS constant floors ($3 c_{\mathrm{GNFS}}(m_f^2 \kappa)^{1/3}$ decoupled and $5 c_{\mathrm{GNFS}}(m_f^2 \kappa)^{1/3}$ under the coupled $B^2 W^2$ Gram scaling), and sharp min-entropy, polynomial-width ($k_{\mathrm{KB}} \approx 2.35 b > b$), and dual Vandermonde ($m = 5$ full determinant, $m = 16$ row norm) barriers.

## Lean verification · Edition 1.0

[Lean package](../packages/Preprint-VIII-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone Lean 4.37.0 (`import Std` only, no Mathlib) modules certify 29 declarations, replayed by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`:

- `TruncatedSplit.lean` (7 checks): `gcd` trichotomy, $g_0 = 1$ exclusion of primes $p \le Q_0$, $2$-adic dichotomy ($s < s_p \implies d \mid (p-1)/2$), Minkowski ideal-basis exponent LP ($\alpha_T \ge 52$, element search $< \alpha_T$), $> 1.85 \times 10^6$-fold speedup, Shunia dominance, and exact dyadic geometric sum.
- `ScoreBounds.lean` (6 checks): Pointwise bound $16\tilde\Psi \le 56$ ($\tilde\Psi \le 7/2$), finite reverse Markov, exact $\Pr[\tilde\Psi > 0] \ge 1/280$, exact $5/3$ coupled/decoupled ratio, and exact cube identities for $3 c_{\mathrm{GNFS}}$ and $5 c_{\mathrm{GNFS}}$.
- `ConstantFloor.lean` (8 checks): Exact nonnegative shift identity $(2p+d)(6p+5d)^3 - 432 p^2(p+d)^2 = 432 p^3 d + 1008 p^2 d^2 + 700 p d^3 + 125 d^4$, left/strict/right/global $\Phi^3 \ge 432$, AM–GM, the complete decoupled RTS floor $(4\max(u, v) + \alpha)^3 \ge 192 m_f^2 \kappa$, and the complete coupled Gram RTS floor $9(4(u+v) + \alpha)^3 \ge 8000 m_f^2 \kappa$.
- `EntropyBarrier.lean` (8 checks): Finite image-list length, black-box min-entropy lower bound $(Q - P) K_{\mathrm{out}} \le Q S D$, composition invariance for $T$ derived masters, `KeyBreak U14.1` width $> 2$ and height guard $h_* < 265$, minimal tuple sizes $r \ge 3, 5$, $2 \times 2$ determinant $\le 2 V^2$, full $m \times m$ Vandermonde blowup ($m = 5$), and row-norm blowup ($m = 16$).

## Evidence and reproduction

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```

The standalone check `thirdscale_check.py` (reference output `thirdscale_check.txt`) verifies truncated factorial saturation in the unified $\ln N$ scale, dynamic $W_{\mathrm{HB}}$ down to $C = 10^{-4}$, the Minkowski LP ($\alpha_T = 53.37$), real-quadratic ideal-basis determinants for both $d \equiv 1 \bmod 4$ and $d \equiv 2, 3 \bmod 4$, finite Heath-Brown sums, reverse-Markov $1/280$, both RTS floors across 998 asymmetric points, Shunia cancellation, and dual Vandermonde thresholds plus $50{,}721$ primitive $2 \times 2$ pairs.
