# Integer factorization

Ten independent preprints · Working drafts · 22 December 2026

Project curator · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3) · AI-assisted mathematics. These drafts have not undergone peer review. No priority claim is made. Each paper contains its own definitions, arguments, qualifications and bibliography. The Lean supplement proves Theorem 1 of Paper III and selected finite algebraic, combinatorial and threshold results across all ten papers. It does not certify every claim in these manuscripts.

[Read on GitHub Pages](https://arturkorb3.github.io/faktorisierung-1/) · [Peer feedback (Discussions)](https://github.com/arturkorb3/faktorisierung-1/discussions) · [Download all ten preprints](https://arturkorb3.github.io/faktorisierung-1/packages/Semiprimen-Preprints.zip) · [Lean supplement 1.6](https://arturkorb3.github.io/faktorisierung-1/packages/Lean-Preprints-1.6.zip) · [SHA-256 checksums](SHA256SUMS)

Each package can be extracted and used by itself. The ten manuscripts cover 150 pages. The 50 Lean modules use only the standard library (`Std`). The 279 axiom checks include supporting lemmas.

## I · [Deterministic integer factorization in two-thirds time and one-third space](https://arturkorb3.github.io/faktorisierung-1/01-time-space/)

Proposed deterministic integer factorization in L[2/3, O(1)] time and L[1/3, O(1)] space using two number fields and a short common exponent.

The argument uses classical analytic inputs with a potentially ineffective threshold. It makes no claim to a record, a leading constant or a practical algorithm. In particular the first admissible degree in the conservative schedule already requires at least 7 × 10²² input bits.

[PDF](https://arturkorb3.github.io/faktorisierung-1/01-time-space/time-space.pdf) · [Hexagon (2612.04828v1)](https://hexagonmath.org/2612.04828v1) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-I.zip) · [Guide and reproduction](01-time-space/README.md) · [Typst](01-time-space/paper.typ) · [Lean 1.2](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-I-Lean-1.2.zip) · [Statements](01-time-space/statements.txt) · [Audit](01-time-space/lean-report.txt)

**Checked in Lean.** Sections 2.1–2.2 now include the first proper gcd, the update bound, the prime-product count and a single multiple of every prime predecessor after a successful pass. Lean also bounds the size of that multiple given bounds on the input certificates.

**Still open in Lean.** The generation of those certificates, the analytic estimates, the final split and the simultaneous bit-time and workspace theorem still require formal proofs.

## II · [A sharp height threshold for robust generation of smooth relation lattices](https://arturkorb3.github.io/faktorisierung-1/02-lattice/)

A height threshold for integer relations between smooth numbers modulo N, with an unconditional lower bound and a conditional upper bound.

The lower bound is unconditional. The upper bound assumes the prime character estimate (PS) in Section 1.1. The sharp asymptotic is for fixed retained density strictly between zero and one. The argument gives no deterministic way to find the required residues within the same height budget.

[PDF](https://arturkorb3.github.io/faktorisierung-1/02-lattice/lattice.pdf) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-II.zip) · [Guide and reproduction](02-lattice/README.md) · [Typst](02-lattice/paper.typ) · [Lean 1.2](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-II-Lean-1.2.zip) · [Statements](02-lattice/statements.txt) · [Audit](02-lattice/lean-report.txt)

**Checked in Lean.** The finite proof transfers explicit bounds on the masses and their deviations, with short paths, to both integer kernel equalities. It also constructs the deleted residue set for the lower obstruction.

**Still open in Lean.** The actual prime products, Fourier estimates, availability of short paths and the sharp asymptotic threshold remain outside the checked proof.

## III · [Rank certificates for modular relations via capped cubes and local decoding](https://arturkorb3.github.io/faktorisierung-1/03-codes/)

A weighted binary cube bound for modular relations gives a finite rank test and links integer factorization with locally decodable codes.

The capped rank criterion is unconditional. Its calibration at a fixed modulus uses (11) and averages over a common multiplier. A corresponding guarantee for multiplier one remains open. The odd-query bound uses the stated external theorem of Janzer and Manohar.

[PDF](https://arturkorb3.github.io/faktorisierung-1/03-codes/codes.pdf) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-III.zip) · [Guide and reproduction](03-codes/README.md) · [Typst](03-codes/paper.typ) · [Lean 1.2](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-III-Lean-1.2.zip) · [Statements](03-codes/statements.txt) · [Audit](03-codes/lean-report.txt)

**Checked in Lean.** Lean proves Theorem 1 for general and bipartite graphs, the refined charge, and the rank estimate (10). From valid lift records, their modular equations, norm bounds and strict excess, it obtains a bounded integer dependence and a positive E with aᴱ ≡ 1 (mod N).

**Still open in Lean.** The polynomial bit-time claim, the construction and frequency of the records, and the coding, entropy and other analytic results still require formal proofs.

## IV · [One-sided radical covers for deterministic factor extraction](https://arturkorb3.github.io/faktorisierung-1/04-radical/)

Conditional deterministic factor extraction from one-sided covers of group exponents, including hyperelliptic Jacobians and two cyclic groups.

The curve bound of Theorem 1 uses the Chebotarev hypothesis C. The cyclic cases and the adaptive curve bound use the Dirichlet estimate D. Supplying the curve and a covering list is a separate problem. No general worst-case bound for finding them is claimed.

[PDF](https://arturkorb3.github.io/faktorisierung-1/04-radical/radical.pdf) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-IV.zip) · [Guide and reproduction](04-radical/README.md) · [Typst](04-radical/paper.typ) · [Lean 1.2](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-IV-Lean-1.2.zip) · [Statements](04-radical/statements.txt) · [Audit](04-radical/lean-report.txt)

**Checked in Lean.** Lean verifies the common selection from radical coverage and the common annihilator given matching traces. It also proves the two-primary descent in Section 7.2 and the orbit budget under their stated hypotheses.

**Still open in Lean.** The arithmetic and geometry that supply the traces and witnesses, the prime estimates and the full cost theorems remain outside the checked proof.

## V · [Effective band-phase suppression in deterministic integer factorization](https://arturkorb3.github.io/faktorisierung-1/05-log-saving/)

Version 1.3 supersedes draft 1.0 (whose Theorem 1 combined Preprint I's exhaustive prime scan through Z = ⌊M^(1/8)⌋ and resident certificate V = D!E with a sub-L[2/3] time claim, ruled out by Appendix C). Proves an effective approximation for twisted prime sums on [√B, B] at polynomial conductors allowing an exceptional real zero, constructs common conductor weights of polynomial mass via uniform band-phase suppression and an integrated multiplicative large sieve, and establishes an effective form of Preprint I's smooth-window distribution estimate (D1) — and conditionally the effective onset of Preprint I (`hexagon:2612.04828v1`) — without Siegel's theorem. Supplementary Appendices A–D treat masked finite-moment certificates, absolute finite-precision Taylor bounds for the convolution density ψ, the shared-cutoff resource trade-off, and abstract structural model bounds.

Sections 2–3 use classical effective zero-free regions (Khale, Davenport) and Harcos's large sieve with no GRH and no Siegel theorem. Corollary 4.1 imports listed effective inputs of Preprint I (`hexagon:2612.04828v1`); Corollary 4.2 additionally assumes the remaining proofs of Preprint I.

[PDF](https://arturkorb3.github.io/faktorisierung-1/05-log-saving/log-saving.pdf) · [Hexagon (2612.04958v1)](https://hexagonmath.org/2612.04958v1) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-V.zip) · [Guide and reproduction](05-log-saving/README.md) · [Typst](05-log-saving/paper.typ) · [Auxiliary Lean 1.0](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-V-Lean-1.0.zip) · [Statements](05-log-saving/statements.txt) · [Audit](05-log-saving/lean-report.txt)

**Auxiliary Lean archive (not claimed by the v1.3 manuscript).** Draft 1.3 itself claims no Lean verification. The four modules (29 axiom checks) carried over from draft 1.0 remain reproducibly verifiable as auxiliary checks of finite algebraic/combinatorial inequalities related to Lemmas 2.1–2.2, Appendix A, and Appendix D.

**Outside the auxiliary Lean archive.** All analytic proofs in Sections 2–4 (Perron contour integration, Khale, Davenport, Harcos's large sieve, transfer to Preprint I), Appendix B's complex block and Taylor error bounds, and Appendix C's shared-cutoff trade-off remain outside Lean.

## VI · [Unconditional smooth relation counts, exact kernel dimension, and the three-class splitting obstruction for the deterministic quadratic sieve](https://arturkorb3.github.io/faktorisierung-1/06-quadratic-sieve/)

Version 1.4 proves unconditional logarithmic smooth-row counts and the exact logarithmic F₂-kernel dimension for λ ≥ 5/(2√6) outside the stated exceptional sets. It gives a deterministic relation-generation exponent of 3/(2√2) ≈ 1.061, rank-conditional root-branch signatures, a full-rank symmetric decoder, one-row repair criteria on a fixed factor base, and bounds against fixed sign libraries.

Theorems 1, 2, 3, 4(2) and 5, as well as pigeonhole existence in Theorem 4(1) for d ≥ 5, require no GRH; only the supplementary word-hit density lower bound at ln B ~ 3S in Theorem 4(1) uses Dirichlet-GRH. Theorem 1(3) produces certified square congruences rather than guaranteed proper factors.

[PDF](https://arturkorb3.github.io/faktorisierung-1/06-quadratic-sieve/quadratic-sieve.pdf) · [Hexagon (2612.04448v2)](https://hexagonmath.org/2612.04448v2) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-VI.zip) · [Guide and reproduction](06-quadratic-sieve/README.md) · [Typst](06-quadratic-sieve/paper.typ) · [Lean 1.0](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-VI-Lean-1.0.zip) · [Statements](06-quadratic-sieve/statements.txt) · [Audit](06-quadratic-sieve/lean-report.txt)

**Checked in Lean.** Four modules (26 axiom checks) verify finite root-kernel and character-sign implications, symmetric uniqueness, fixed-width one-row coset annihilation, and threshold identities. The analytic bounds and the application of the algebraic hypotheses to the arithmetic rows are outside these formal checks.

**Still open in Lean.** The circle-method and large-sieve estimates of Theorems 1 and 5, quadratic reciprocity and genus theory over ℚ(√N), and the GRH word-density bound remain outside the checked proof.

## VII · [Deterministic half-scale integer factorization for almost all composites: the L[1/2, 2] bound, Frobenius rigidity, and the l-th trace threshold](https://arturkorb3.github.io/faktorisierung-1/07-half-scale/) *(Early working draft)*

**Early working draft (not yet revised against full external review).** Deterministic half-scale proper-divisor factorization for almost all composites in L[1/2, A + √(A² + 4)] bit time (L[1/2, 2] at A = 0) under Dirichlet-GRH via shifted prime-band relations x − y = 2N, together with Frobenius rigidity C(η) ≥ 2, the ℓ-th trace threshold C_ℓ = √(2(1 + 1/ℓ)) → √2 (reaching √3 at ℓ = 2, r = 3) with exact 4-cycle decomposition, and the scope of GRH-free smooth-AP level z^(5/8 − ε).

Theorem 1 assumes the Dirichlet critical-line theorem (externally Lean-verified in November 2026); Remark 1.2 notes an unconditional final split via Paper I. Theorems 2–4 analyze the exact barriers below constant 2 and for GRH-free smooth APs.

[PDF](https://arturkorb3.github.io/faktorisierung-1/07-half-scale/half-scale.pdf) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-VII.zip) · [Guide and reproduction](07-half-scale/README.md) · [Typst](07-half-scale/paper.typ) · [Lean 1.0](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-VII-Lean-1.0.zip) · [Statements](07-half-scale/statements.txt) · [Audit](07-half-scale/lean-report.txt)

**Checked in Lean.** Four modules (21 axiom checks) certify the exception-time curve c(A) = A + √(A² + 4), Frobenius rigidity C(η) ≥ 2, ℓ-th trace and AP-height AM–GM thresholds, weighted Cauchy–Schwarz and full rational rank deduction from mixed covariance, the exact 4-class decomposition of Tr((MᵀM)²), and 2-primary order-descent splitting.

**Still open in Lean.** The circle-method and Mellin–Plancherel estimates, the invocation of Dirichlet-GRH, the external smooth-AP theorem, and bit-cost accounting remain outside the checked proof.

## VIII · [Effective unconditional deterministic L[1/3] integer factorization beyond the arithmetic mean: truncated Heath-Brown splitting, Xun–Zuckerman extraction, and exact RTS constant floors](https://arturkorb3.github.io/faktorisierung-1/08-third-scale/)

Version 1.4 supersedes drafts 1.0–1.3 by aligning strictly with published Preprint I (`hexagon:2612.04828v1`) and Preprint V v1.3 (`hexagon:2612.04958v1`, removing draft 1.0's withdrawn Shunia-cancellation clause) and closing all analytic, algorithmic, and minor-revision obligations: ideal-basis Fourier duality, exact ordinary-row conditioning `B_j^ord` in `Q_Gram^raw`, rational-target certification for `v(u, m_0)`, uniform predicate encoding across all `5 ≤ t ≤ ⌊M_1^(1/8)⌋`, third-scale base-call preprocessing for `k_i` via Brun's pure sieve (Lemma 3.3), sequential AKS prime enumeration on multitape Turing machines, block-uniform Heath-Brown bands, dedicated `GRHSplit(M, E)` with Bach's unit-witness Theorem 3 on `(ℤ/6Qℤ)^×` under GRH, `poly(b)` batch preprocessing workspace, and small-child handling. Establishes an unconditional, completely effective deterministic L[1/3, O(1)] complete prime-factorization framework with simultaneous worst-case workspace L[1/3, O(1)] (no GRH, no Siegel ineffectiveness, no counting-network assumptions) across every fixed r-th moment on [2^(b-1), 2^b), every short interval [X, X + X^δ], rough integers and balanced RSA semiprimes, and adversarial worst-case batches after bit-length preprocessing (no unconditional single-input worst-case L[1/3] bound is claimed). Combines truncated factorial saturation (for every fixed C > 0), ideal-basis Poisson summation uniform for 1 ≤ X ≤ Q (1.88 × 10⁶-fold sharper exponent constant at η = 0.005, θ = 0.01), GUV and Xun–Zuckerman extraction, and exact dual RTS constant floors 3 c_GNFS (m_f² κ)^(1/3) (decoupled) and 5 c_GNFS (m_f² κ)^(1/3) (coupled symbolic Gram scaling) within the postulated RTS model, alongside model-scoped min-entropy, polynomial-width (k_KB ≈ 2.35 b > b), and dual Vandermonde (m = 5, 16) barriers.

Theorem 1, Theorem 3(b), and Theorem 4(1)–(2) are proved in full here (importing Heath-Brown [4] and Preprint I's elementary PSD matrix (S3) in Theorem 1); Theorem 2(a)–(b) and Theorem 3(a) use only classical effective inputs (Khale, Page, Harcos large sieve, Heath-Brown 1995, GUV 2009, Xun–Zuckerman 2025, Preprint I `2612.04828v1`, and Preprint V v1.3 `2612.04958v1` Corollaries 4.1–4.2 & Appendix A) with no GRH and no Shunia assumption.

[PDF](https://arturkorb3.github.io/faktorisierung-1/08-third-scale/third-scale.pdf) · [Hexagon (2612.05514v1)](https://hexagonmath.org/2612.05514v1) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-VIII.zip) · [Guide and reproduction](08-third-scale/README.md) · [Typst](08-third-scale/paper.typ) · [Lean 1.0](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-VIII-Lean-1.0.zip) · [Statements](08-third-scale/statements.txt) · [Audit](08-third-scale/lean-report.txt)

**Checked in Lean.** Four modules (34 axiom checks) certify truncated factorial saturation, the 2-adic dichotomy, local odd-order divisibility (`u ∣ R_0`), 2 × 2 trace-dual inner-product invariance, the ideal-basis exponent LP (`α_T ≥ 52`), short-interval tail exponent (`3 ε_0 ≤ δ/2`), reverse-Markov 1/280, weighted squared-difference triangle bound, Brun pure-sieve candidate guarantee, conditioned box-geometry bound, pure-polynomial proofs of both the decoupled (3 c_GNFS) and coupled (5 c_GNFS) global RTS constant floors, and the black-box min-entropy, composition, KeyBreak-width and dual Vandermonde (m = 5, 16) barriers.

**Still open in Lean.** Heath-Brown's quadratic large sieve, Xun–Zuckerman's averaging sampler, GUV, the continuous Poisson/integration-by-parts bounds of Section 2.2, the imported analytic estimates of Preprints I and V v1.3, and bit-cost accounting remain outside the checked proof.

## IX · [Complete integer factorization strictly below the heuristic GNFS constant (64/9)^(1/3) under RH and Dirichlet GRH: two-tier multi-field OneNorm cascade, independent-fan Poisson collapse, and scoped structural obstructions](https://arturkorb3.github.io/faktorisierung-1/09-below-gnfs/)

Constructs a two-tier multi-field `OneNorm` cascade lowering provable expected Las Vegas bit complexity to `L_N[1/3, 1.9060]` strictly below the 1993 BLP heuristic GNFS constant `(64/9)^(1/3) ≈ 1.9230` (at `A_col = 9529/10000`, `2 A_col = 1.9058`, hard trial clock `1.9060`, `9 · 1906³ = 62,317,668,744 < 64 · 10⁹`): scales Brown's quadratic-character probes at `x = 2^(T^8)` simultaneously to all `M_tot ≤ exp(0.147 H)` fan fields at rate `0` per field (coupled before conditioning on acceptance, without `d!`, with deterministic absence of probe collisions), enforces strict Brown height guards `2κ > 1` and `δ_u = 1.43 > 1.424 = 2x` everywhere with exact `1.415` elliptic constant and `K = 12` window clearance, certifies a complete 13-box Phase-2 finite contraction trajectory (`c_hi* = 0.9525 < A_col`, unclamped `T_raw(A_col) = 0.9518 < A_col`), tabulates all 17 Phase-3 steps on Brown's exact prime-denominator strip (`1/4 < a/b < 8/9 ⇒ gcd(a, b) = 1` and Lemma B.7 angle separation, with `|Ω| ≤ 32 V² / p` deterministically) with explicit `o(1)`-absorbing reserves, and combines Brown's common parity column, 3-block triangular pivots, complete per-trial operation accounting, adaptivity invariance, and on-time clock transfer across Brown's five-stage conditioning hierarchy (`Lemmas 5.2–5.8`) to yield `q_N ≥ 41013 / (1048576 K_N)` and expected bit time `L_N[1/3, 1.9060]`. Theorem 3 proves three unconditional, strictly scoped single-`N` obstructions: the simplex minimax ceiling `γ ≤ 1` (noting `(1/4, 3/4)` at `γ = 2`), a sublinear-degree Resultant–Entropy floor `d_1 + d_2 = o(L/ln L)` (contrasted with base-3 linear-degree polynomials at `1.6309 L`), and finite Hildebrand–Tenenbaum divisibility-LSH / expected centered cosine bounds.

Theorems 1–2 assume RH, Dirichlet GRH, Cureton–Thorner's Dedekind zero-free region (`2610.00200v2`), and Brown's unrefereed `OneNorm` (`2612.02791v1`, Appendices B–E; audited in Section 5.1) analytical infrastructure in the standard RAM / linear-streamed bit model; Theorem 3's three obstructions are unconditional.

[PDF](https://arturkorb3.github.io/faktorisierung-1/09-below-gnfs/below-gnfs.pdf) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-IX.zip) · [Guide and reproduction](09-below-gnfs/README.md) · [Typst](09-below-gnfs/paper.typ) · [Lean 1.0](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-IX-Lean-1.0.zip) · [Statements](09-below-gnfs/statements.txt) · [Audit](09-below-gnfs/lean-report.txt)

**Checked in Lean.** Four modules (34 axiom checks) certify `(1.906)³ < 64/9`, strict Brown height guards `2κ > 1` & `δ_u = 1.43 > 2x`, all 10 main-field margins with `ζ_main = 10⁻⁴` & exact `1.415` constant, `K = 12` window-level clearance, the complete 13-box Phase-2 finite contraction trajectory + `T_raw(A_col) < A_col`, all 17 consecutive Phase-3 fan steps, global per-trial rate dominance `< 1.9060`, sub-unit Paley–Zygmund, multiplicity-cap counting, prime-denominator strip `1/4 < a/b < 8/9` and `|Ω| ≤ 32 V² / p`, parity-column even private support, upper-triangular pivot peeling, `k`-subset double counting & `(1/4, 3/4)` vs. `(1/2, 1/2)` witness, non-asymptotic Resultant–Entropy with explicit error terms, and prime-2 cosine maximality.

**Still open in Lean.** RH/GRH, Cureton–Thorner's zero-free region, Brown's `OneNorm` analytic lemmas, Chernoff/Markov bounds, and full machine transition accounting remain outside the checked proof.

## X · [Unconditional Las Vegas integer factorization in expected time L_N[1/3, 7.25]: Landau–Page twisted-class one-norm reduction, split high/low uniform-box descent, and exact rational schedules](https://arturkorb3.github.io/faktorisierung-1/10-unconditional-descent/) *(Working draft v1.2)*

Establishes two pure uniform-box unconditional (zero RH, zero GRH, zero unit-cost RAM, zero discrete-Gaussian `(B.1)` / Lemma B.3 / B.6 assumptions) expected Las Vegas factoring bounds strictly inside Brox's `U14.1` analytic framework (`14.1`): `L_N[1/3, 7.25]` (`−48.6%`, using multitape Bernstein (2004) product/remainder-tree batch smoothness in blocks of size `B` plus deterministic streamed stack sorting and Hensel binary lifting, `h_* = 222`, true additive slack `δ_C = 0.01047`) and `L_N[1/3, 8.70]` (`−38.3%`, staying completely inside Brox's non-streamed frame-copy and cubic LLL square-root multitape model with zero imports from `OneNorm`, `h_* = 121`, true additive slack `δ_C = 0.02174`). Combines an effective Landau–Page matching + Schur–Gershgorin Gram-matrix engine in `ℤ[√(−3kN)]` (`3/π²` twist density, `poly(ln N)`-time Kalai factored sampling, two-draw pointwise `L∞` uniformity, good-prime zero-sum dyadic-offset pairing cancelling `(ln Y_0)^{k_0}` up to `exp(o(H))`, strict ideal-to-class injectivity onto unique canonical reduced forms, exact `K_{kN}` cancellation valid for all `B`-rough composite `N`, and a fully specified comparison-experiment switch with coprime representatives for all `ω(N) ≥ 2`) with split high/low uniform-box descent.

Both schedules (`7.25`, `8.70`) use zero RH, zero GRH, zero unit-cost RAM, and zero Siegel ineffectiveness.

[PDF](https://arturkorb3.github.io/faktorisierung-1/10-unconditional-descent/unconditional-descent.pdf) · [Package](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-X.zip) · [Guide and reproduction](10-unconditional-descent/README.md) · [Typst](10-unconditional-descent/paper.typ) · [Lean 1.2](https://arturkorb3.github.io/faktorisierung-1/packages/Preprint-X-Lean-1.0.zip) · [Statements](10-unconditional-descent/statements.txt) · [Audit](10-unconditional-descent/lean-report.txt)

**Checked in Lean.** Four modules (30 axiom checks) certify Landau–Page conflict degree `≤ 1` and greedy independent set `≥ |V|/2`, discrete Schur–Gershgorin symmetric Gram bounds, Markov counting, principal-genus Cauchy–Schwarz pairing, capped `L²` deviation & two-draw pointwise `L∞` convolution, exact `K_{kN}` genus-factor cancellation, `(r!)² C(2r, r) = (2r)!`, exact `ℤ[√(−3kuv)]` ideal identities `U² = (g)`, distinct split-prime classes, squarefree ideal-to-class injectivity `Φ : B_0 ↪ Pic(O_k)`, dyadic window upper & lower bounds `W_{j(k)} ⊆ (⌊L_k/18⌋, ⌊L_k/4⌋]` (`N ≥ 4096`), strict reduction `a < c` for `64 a² ≤ N`, unweighted & weighted `(1 − Δ)/2` pairing, and all 27 pure uniform-box rational inequalities, strict deterministic heights `η_m < h_* < lo_lhs` (`h_* = 222, 121`), Bernstein batch cost `s + A`, Brox § 6 direct costs, and certified true additive rate slacks `δ_C > 0.0104` (`7.25`) and `δ_C > 0.0217` (`8.70`).

**Still open in Lean.** Analytic character-sum bounds (Page, Davenport, Rosser–Iwaniec), Kalai's descending-chain and Bernstein's remainder-tree analyses, `KeyBreak`/`U14.1` smooth-in-AP and concentration lemmas, deterministic streamed Hensel appendices (Schedule A only), and the end-to-end Turing-machine model remain outside the checked proof.

## Verification

[Coverage by theorem](LEAN.md) · [Analytic inputs and GRH (German)](GRH.md)

The PDFs and single-file Typst sources are versions 1.0–1.4 (with VII marked as an early working draft; I, V, VI, and VIII are also archived on Hexagon Math). The Lean 1.6 supplement covers all ten preprints (I–IV retain Lean 1.2 byte-for-byte; V–X add 24 standalone Lean modules). Each package includes the statements and their assumptions, source, proof export, a check report and a hash list.

With Python 3.10+ and the full Lean 4.37.0 toolchain installed, run the following in a paper folder.

```text
python verify.py --full
```

Add `--typst typst` with Typst 0.15.1 to check that the paper compiles as well. The full verification replays proof terms with leanchecker, leanchecker-paranoid, con-ron, con-leche and nanoda. The optional Python scripts in Papers III and V–X provide independent numerical sanity checks. The analytic input conditions and the extent of the verified computations are documented individually.

## About this collection

The project curator set the research direction, selected the results and organized the drafts. AI systems contributed to mathematical arguments, checks and writing. Critical review, bug reports and verification notes are welcome in [GitHub Discussions](https://github.com/arturkorb3/faktorisierung-1/discussions) or when [reporting a correction](https://github.com/arturkorb3/faktorisierung-1/issues) (please identify the paper, version and section). In particular, the proposed general complexity bound in Paper I and the analytic transfers in Papers IX–X await independent expert review.

## License

The manuscript text in this repository is released under the Creative Commons Attribution 4.0 International License (CC BY 4.0).

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
