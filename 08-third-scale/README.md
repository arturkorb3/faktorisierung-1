# Effective unconditional deterministic L[1/3] integer factorization beyond the arithmetic mean: truncated Heath-Brown splitting, Xun–Zuckerman extraction, and exact RTS constant floors

Preprint VIII · Working draft 1.4 · 21 December 2026 · [hexagon:2612.05514v1](https://hexagonmath.org/2612.05514v1)

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics · Not peer reviewed

[Read the paper](third-scale.pdf) · [Hexagon](https://hexagonmath.org/2612.05514v1) · [Single-file Typst source](paper.typ) · [Check report](lean-report.txt)

Unconditional, completely effective deterministic complete prime-factorization framework on the third scale $L_N[1/3, O(1)]$ — with **no GRH**, **no Siegel ineffectiveness**, **no counting-network assumptions**, and **simultaneous worst-case workspace $S(N) \le L_N[1/3, O(1)]$ on every integer $N \ge 2$** — relative to published Preprint I ([`hexagon:2612.04828v1`](https://hexagonmath.org/2612.04828v1)) and Preprint V v1.3 ([`hexagon:2612.04958v1`](https://hexagonmath.org/2612.04958v1)), covering every fixed $r$-th arithmetic moment on $[2^{b-1}, 2^b)$, every short interval $[X, X + X^\delta]$ ($\delta > 0$), rough integers and balanced RSA semiprimes $\mathcal R_{\eta'}(b)$ ($\eta' \in (0, 1/2)$) up to at most $2^{(1 - (1 - 3\varepsilon)\eta')b}$ exceptions, and adversarial worst-case batches after bit-length preprocessing (without claiming an unconditional single-input worst-case $L_N[1/3]$ bound). Working draft 1.4 closes all minor-revision points of the third peer review: (i) the Dirichlet-GRH corollary in Theorem 2(b)(i) now invokes Bach's unit-witness theorem [17, Theorem 3] on $G = \ker(\chi_6|_{(\mathbb Z/6Q\mathbb Z)^\times}) \subsetneq (\mathbb Z/6Q\mathbb Z)^\times$ ($1 \le x \le (4+o(1))(\ln(6Q))^2 \le 5 L^2$, $\gcd(x, 6Q) = 1$) via the dedicated standalone splitter `GRHSplit(M, E)` (bypassing `TruncSplit` and $V_0$); (ii) Theorem 4(3) states explicit per-trial predicate recognition and clock-respecting success rate $p_0$; (iii) fixed algorithmic parameters are specified as positive rationals; (iv) Lemma 3.2 uses the exact bound $|g_i(a)| \le 2^{d+1} X \ll M_1^{102}$; (v) Theorem 2(b)(ii) states upper bounds $\ln D' \le (1+o(1))\sqrt{L_b\ln L_b}$ and $\operatorname{bit}(V') \le L_{2^b}[1/2, 1]$; and (vi) Theorem 3(a) characterizes Xun–Zuckerman accurately as an explicitly quantified sample upper bound replacing GUV's unquantified constant.

## Lean verification · Edition 1.0 (34 checks)

[Lean package](../packages/Preprint-VIII-Lean-1.0.zip) · [Theorem statements](statements.txt) · [Audit](lean-report.txt) · [Manifest](proofs.json) · [Proof export](proof.ndjson.gz)

Four standalone Lean 4.37.0 (`import Std` only, no Mathlib) modules certify 34 declarations, replayed by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`:

- `TruncatedSplit.lean` (9 checks): `gcd` trichotomy, $g_0 = 1$ exclusion of primes $p \le Q_0$, $2$-adic dichotomy ($s < s_p \implies d \mid (p-1)/2$), local odd-order divisibility ($u \mid R_0$), $2 \times 2$ trace-dual inner-product invariance $(B_{\mathrm{adj}}^\top \ell) \cdot (B k) = (\det B)(\ell \cdot k)$, ideal-basis exponent LP ($\alpha_T \ge 52$, element search $< \alpha_T$), $> 1.85 \times 10^6$-fold exponent-constant ratio, short-interval tail exponent ($3\varepsilon_0 \le \delta/2$), and exact dyadic geometric sum.
- `ScoreBounds.lean` (9 checks): Pointwise bound $16\tilde\Psi \le 56$ ($\tilde\Psi \le 7/2$), finite reverse Markov, exact $\Pr[\tilde\Psi > 0] \ge 1/280$, weighted squared-difference triangle bound $(a - b)^2 \le 2a^2 + 2b^2$, Brun pure-sieve candidate guarantee ($\ge 1$ rough $k_i$), conditioned box-geometry bound $2^{\ell_1}\cdots 2^{\ell_4} \le 2^{k_b}$, exact $5/3$ coupled/decoupled ratio, and exact cube identities for $3 c_{\mathrm{GNFS}}$ and $5 c_{\mathrm{GNFS}}$.
- `ConstantFloor.lean` (8 checks): Exact nonnegative shift identity $(2p+d)(6p+5d)^3 - 432 p^2(p+d)^2 = 432 p^3 d + 1008 p^2 d^2 + 700 p d^3 + 125 d^4$, left/strict/right/global $\Phi^3 \ge 432$, AM–GM, the complete decoupled RTS floor $(4\max(u, v) + \alpha)^3 \ge 192 m_f^2 \kappa$, and the complete coupled Gram RTS floor $9(4(u+v) + \alpha)^3 \ge 8000 m_f^2 \kappa$.
- `EntropyBarrier.lean` (8 checks): Finite image-list length, black-box min-entropy lower bound $(Q - P) K_{\mathrm{out}} \le Q S D$, composition invariance for $T$ derived masters, `KeyBreak U14.1` width $> 2$ and height guard $h_* < 265$, minimal tuple sizes $r \ge 3, 5$, $2 \times 2$ determinant $\le 2 V^2$, full $m \times m$ Vandermonde blowup ($m = 5$), and row-norm blowup ($m = 16$).

## Evidence and reproduction

```text
python verify.py --hash-only
python verify.py --lean PATH_TO_LEAN
python verify.py --full --lean PATH_TO_LEAN --typst PATH_TO_TYPST
```

The standalone check `thirdscale_check.py` (reference output `thirdscale_check.txt`) verifies truncated factorial saturation in the unified $\ln N$ scale, dynamic $W_{\mathrm{HB}}$ down to $C = 10^{-4}$, the ideal-basis LP ($\alpha_T = 53.37$, strict margin $> 8$ with $H_m^3$ and $\gamma = 1 - \eta/2$), exact real-quadratic ideal-basis determinants, complete character sums $\Sigma_{\mathfrak b, h}(\ell)$, trace-dual ideal membership and spacing across 5 cases (including composite $Q = 119, 209$), finite Heath-Brown sums, reverse-Markov $1/280$, repeated-root Jacobian uniqueness ($56/56$ eligible pairs), both RTS floors across 998 asymmetric points, and dual Vandermonde thresholds plus $319$ primitive $2 \times 2$ directions.
