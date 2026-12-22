# Integer factorization · Lean supplement 1.6

22 December 2026 · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3), project curator

[Download the Lean-only archive (1.6)](https://arturkorb3.github.io/faktorisierung-1/packages/Lean-Preprints-1.6.zip) · [Open the collection](https://arturkorb3.github.io/faktorisierung-1/)

Each paper folder is independently verifiable. This supplement covers all [ten working drafts](https://arturkorb3.github.io/faktorisierung-1/) (I–IV retain Lean 1.2 byte-for-byte; V–X add 24 standalone modules and 174 axiom checks; note that Preprint V v1.3 claims no Lean verification in its manuscript text and retains its 4 draft-1.0 modules solely as an auxiliary archive). The checked declarations and their hypotheses are the reference for the scope of formal verification. The manuscripts are AI-assisted working drafts awaiting independent review.

## Which results have been checked?

| Preprint | Lean modules | Axiom checks | Strongest checked conclusions |
|---|---:|---:|---|
| [I · Time and space](01-time-space/README.md) | 4 | 20 | First proper gcd, bound on updates and a simultaneous bounded multiple of the prime predecessors after a valid pass |
| [II · Smooth relation lattices](02-lattice/README.md) | 3 | 19 | Finite transfer from bounds on second moments and short paths to the integer kernel, plus the lower obstruction |
| [III · Rank certificates](03-codes/README.md) | 14 | 45 | Theorem 1 in both forms, refined charge, Lemma 6 arithmetic and the order certificate from valid lift records and a strict score excess |
| [IV · Radical covers](04-radical/README.md) | 5 | 21 | Common selection and transfer under matched traces, two-primary descent, and the spectral counting argument |
| [V · Effective band-phase suppression (v1.3)](05-log-saving/README.md) | 4 | 29 | Auxiliary archive retained from v1.0 (not claimed by the v1.3 text): masked quadratic certificate and dyadic greedy averaging, discrete Cauchy–Schwarz, band-phase polynomial & Euler bound, and Appendix D series/Kraft/optimization bounds |
| [VI · Deterministic quadratic sieve](06-quadratic-sieve/README.md) | 4 | 26 | Root-kernel equivalence & single-prime witness, extended Prime Barrier PB-2, (1,1) real product, Rédei parity, symmetric uniqueness/Fredholm, one-row coset annihilation & sieve threshold identities |
| [VII · Half-scale factorization](07-half-scale/README.md) | 4 | 21 | Exception-time curve c(A), Frobenius rigidity C(η) ≥ 2, ℓ-th trace & AP thresholds, weighted Cauchy–Schwarz & covariance rank, exact 4-cycle decomposition of Tr((MᵀM)²), and 2-primary descent split |
| [VIII · Effective third-scale factorization (v1.4)](08-third-scale/README.md) | 4 | 34 | Truncated factorial saturation, 2-adic dichotomy, local odd-order divisibility (`u ∣ R_0`), 2 × 2 trace-dual inner-product invariance, ideal-basis LP (`α_T ≥ 52`), short-interval tail (`3 ε_0 ≤ δ/2`), reverse-Markov 1/280, weighted squared-difference triangle bound, Brun pure-sieve candidate guarantee, conditioned box-geometry bound, pure-polynomial proofs of both decoupled (3 c_GNFS) and coupled (5 c_GNFS) global RTS floors, min-entropy, KeyBreak-width & dual Vandermonde (m = 5, 16) barriers |
| [IX · Below the GNFS constant (v1.3)](09-below-gnfs/README.md) | 4 | 34 | Strict cube bound (1.906)³ < 64/9, strict Brown height guards 2κ > 1 & δ_u = 1.43 > 2x, all 10 main-field margins with ζ_main = 10⁻⁴ & exact 1.415 constant, K = 12 window-level clearance, complete 13-box Phase-2 finite trajectory + T_raw(A) < A, all 17 Phase-3 fan steps, global per-trial rate dominance < 1.9060, sub-unit Paley–Zygmund, multiplicity-cap counting, prime-denominator strip 1/4 < a/b < 8/9 & \|Ω\| ≤ 32 V²/p, parity-column even private support, triangular pivot peeling, k-subset double counting & (1/4, 3/4) vs. (1/2, 1/2) witness, non-asymptotic Resultant–Entropy with error terms, and prime-2 cosine maximality |
| [X · Unconditional third-scale Las Vegas (v1.3)](10-unconditional-descent/README.md) | 4 | 30 | Landau–Page conflict degree ≤ 1 & greedy independent set ≥ \|V\|/2, discrete Schur–Gershgorin symmetric Gram bound, Markov counting, principal-genus Cauchy–Schwarz pairing, capped L² deviation & two-draw pointwise L∞ convolution, exact K_{kN} genus-factor cancellation, (r!)² C(2r, r) = (2r)!, exact ℤ[√(−3kuv)] ideal identities U² = (g), distinct split-prime classes, squarefree ideal-to-class injectivity Φ : B_0 ↪ Pic(O_k), dyadic window upper & lower bounds W_{j(k)} ⊆ (⌊L_k/18⌋, ⌊L_k/4⌋], strict reduction a < c for 64 a² ≤ N, unweighted & weighted (1−Δ)/2 pairing, and all 27 pure uniform-box rational inequalities, strict deterministic h_* (222, 121), Bernstein batch s + A, Brox § 6 direct costs, and true additive slacks δ_C > 0.0104 (7.25) & > 0.0217 (8.70) |

The 279 checked statements across 50 `Std`-only modules include supporting lemmas. They do not constitute a formal proof of every claim in the ten papers. In particular, the analytic estimates, circle-method integrals, Heath-Brown and Xun–Zuckerman theorems, Brown's `OneNorm` and `KeyBreak` analytic lemmas, external counting-network and critical-line theorems, and asymptotic complexity claims remain outside the Lean exports. See [the GRH note](GRH.md) for the distinction between externally verified critical-line statements and the estimates still needed in these Lean developments.

## Reproduction

In any paper folder, run `python verify.py --full` using Python 3.10+ and the full Lean 4.37.0 toolchain. The option `--hash-only` checks the distributed files. The default `python verify.py` compiles the modules with Lean and audits the declared axioms. The full command also replays exported proof terms via leanchecker, leanchecker-paranoid, con-ron, con-leche and nanoda. Lean4lean is not among the successful checks. An exploratory direct read of an earlier compiled module reported an incompatible header.

Each folder includes a proof manifest with the manuscript URL and SHA-256, the precise types of the principal declarations, a report, a compressed Lean proof export with its dependencies, license notices for Lean, and a checksum list. No Mathlib build, external project files, or credentials are required once the specified toolchain is installed.

## Hinweise auf Deutsch

Die Beilage enthält die Beweisquellen und die transitive Abhängigkeitsmenge der geprüften Aussagen. Die Axiomlisten verwenden ausschließlich Teilmengen von `propext`, `Classical.choice` und `Quot.sound`. Die Voraussetzungen im jeweiligen Satztyp bleiben Teil der Aussage.

In I ist die gemeinsame Teilbarkeit nach einem erfolgreichen Durchlauf bewiesen. Noch fehlt insbesondere, dass alle benötigten Einzelzertifikate im angestrebten Budget erzeugt werden. Der Entwurf beansprucht die allgemeine Schranke ohne offene Zusatzvermutung. In II ist der mathematische Übergang von der extern nachgewiesenen Dirichlet-GRH zur Primzahlschranke von der Einbindung in diese formale Entwicklung zu unterscheiden. Auch die eigenen asymptotischen Schätzungen müssen formalisiert und unabhängig überprüft werden. Die [GRH-Notiz](GRH.md) erläutert den Stand.
