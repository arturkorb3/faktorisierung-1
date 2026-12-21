// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Complete integer factorization strictly below the heuristic GNFS constant (64/9)^(1/3) under RH and Dirichlet GRH: two-tier multi-field OneNorm cascade, independent-fan Poisson collapse, and scoped structural obstructions", keywords: ("integer factorization", "number field sieve", "OneNorm", "multi-field", "GRH", "character probes", "Poisson concentration", "grid contraction", "preprint"), date: datetime(year: 2026,month:12,day:21))
  set page(paper: "a4", margin: (left:24mm,right:24mm,top:25mm,bottom:23mm),
    header: [
      #set text(size:8.7pt, fill:muted)
      #text(fill:accent,weight:"bold",tracking:.75pt)[FAKTORISIERUNG 1   /   #"IX"]
      #h(1fr) #"Complete factorization strictly below (64/9)^(1/3) under RH and GRH · v1.2"
      #v(-.35em)#line(length:100%,stroke:.5pt+rgb("#97b6b1"))
    ],
    footer: [
      #line(length:100%,stroke:.45pt+rgb("#a6bbb9"))#v(-.45em)
      #set text(size:8.5pt, fill:muted)
      #link("https://github.com/arturkorb3/faktorisierung-1")[arturkorb3 (Artur Korb) · research preprint] #h(1fr) 21 December 2026  #h(10pt) #text(fill:accent, weight:"bold")[ #context counter(page).display("1 / 1",both:true)]
    ])
  set text(font:"Libertinus Serif", lang: "en", size:10.75pt, fill:ink, hyphenate:true)
  set par(justify:true, leading:.65em, spacing:.65em)
  set heading(numbering:"1.1")
  show heading.where(level:1): set text(13.6pt, weight:"bold", fill:accent)
  show heading.where(level:2): set text(11.6pt, weight:"bold", fill:ink)
  show heading.where(level:3): set text(10.95pt, weight:"bold", fill:ink)
  show heading: set block(above:1.25em, below:.65em, sticky:true)
  show link: set text(fill:accent)
  show math.equation: set text(font:"New Computer Modern Math", size:0.96em)
  show math.equation.where(block: false): set math.frac(style: "horizontal")
  show math.equation.where(block:true): set block(above: .65em, below: .65em)
  show raw.where(block: false): it => {
    text(font: "DejaVu Sans Mono", size: .88em,
      it.text.replace(".", "." + sym.zws).replace("_", "_" + sym.zws).replace("/", "/" + sym.zws))
  }
  set table(stroke:(x:.0pt, y:.45pt + pale), inset:4.5pt)
  set list(indent:1em, body-indent:.55em, spacing:.50em)
  set enum(indent:1em, body-indent:.55em, spacing:.50em)
  body
}
#let paper(title,abstract) = {
  v(.15em)
  text(size:9pt,weight:"bold",tracking:1.25pt,fill:accent)[PREPRINT IX   /   WORKING DRAFT  1.2]
  v(.55em)
  block(above:0pt,below:10pt,[
    #set par(justify:false,leading:.4em)
    #text(size:18.6pt,weight:"bold",hyphenate:false)[#title]
  ])
  text(size:10pt,fill:muted)[Project curator: #link("https://github.com/arturkorb3")[arturkorb3 (Artur Korb)]  #h(8pt) · #h(8pt) AI-assisted mathematics  #h(8pt) · #h(8pt) Not peer reviewed]
  v(.75em)
  block(fill:rgb("#f1f6f5"),stroke:(left:1.6pt+accent),inset:(x:11pt,y:9pt),width:100%)[
    #set text(10.45pt)
    #set par(leading:.53em)
    #text(weight:"bold",fill:accent)[Abstract.] #abstract
  ]
  v(.25em)
}

#show: layout
#let pp = math.op("poly")
#let gcd = math.op("gcd")
#let Pr = math.op("Pr")
#let Var = math.op("Var")
#let Res = math.op("Res")
#let Pic = math.op("Pic")
#let avg = math.op("avg")
#let disc = math.op("disc")

#paper([Complete integer factorization strictly below the heuristic GNFS constant $(64/9)^(1/3)$ under RH and Dirichlet GRH: two-tier multi-field `OneNorm` cascade, independent-fan Poisson collapse, and scoped structural obstructions], [
In December 2026, Brown (`OneNorm`, `hexagon:2612.02791v1`) proved under the Riemann hypothesis (RH) and Dirichlet GRH (together with Cureton–Thorner's Dedekind zero-free region) that every integer $N ≥ 2$ can be completely factored in expected randomized bit time $L_(N)[1/3, (64/9)^(1/3)]$ ($(64/9)^(1/3) approx 1.922999$), matching the 1993 Buhler–Lenstra–Pomerance heuristic constant of the General Number Field Sieve (GNFS). Relative to the analytical lattice-counting, smoothness-extraction, and sparse linear-algebra infrastructure of `OneNorm` (Appendices B, C, D, and E) and Cureton–Thorner's Dedekind zero-free region (`2610.00200v2`), we construct a *two-tier multi-field `OneNorm` cascade* that lowers the provable expected Las Vegas bit complexity strictly below $(64/9)^(1/3)$ to *$L_(N)[1/3, 1.9060]$* in the standard random-access bit model (and linear-cost streamed model). First, we replace `OneNorm`'s single auxiliary field by a two-tier pivot cascade at column rate $A_("col") = 9529/10000 = 0.9529$ ($2 A_("col") = 1.9058$, hard trial clock $1.9060$, $9 dot 1906^3 = 62317668744 < 64 dot 10^9$): Phase 1 retains `OneNorm`'s private class-group construction with $K = 12$ windows, Brown's exact $1.415$ elliptic constant, slack $zeta_("main") = 10^(-4)$, and strict height guards $2 kappa > 1$ and $delta_u = 1.43 > 1.424 = 2 x$; Phase 2 uses a single high auxiliary field $K_("hi")$ ($delta_("hi") = 1.43$) with strict contraction budget $c_("hi")^* = 9525/10000 < A_("col")$, slack $zeta_("hi") = 8/10000$, and a certified 13-box finite trajectory from $R = 1024$ to $A_("col")$ (unclamped fixed-point drop $T_("raw")(A_("col")) = 0.9518 < A_("col")$); and Phase 3 descends rational primes from $B_("mid") = U(1.016)$ to $B_1 = U(A_("col"))$ through a 17-step pure-rational Coppersmith fan at uniform degree $delta_ell = 1.43$ with zero algebraic children. Second, we scale Brown's quadratic-character probe table at $x = 2^(T^8)$ to all $M_("tot") ≤ exp(0.147 H)$ fan fields simultaneously in $pp(n_b)$ bit time per field (without $d!$) while preserving deterministic absence of probe collisions ($ell > 2^(T^8 - 1) > max(2 G_0, |A_0|, V_n)$). Third, on Brown's exact *prime-denominator strip* ($V/2 < b ≤ 3 V/4$ prime, forcing $0 < a < b ==> gcd(a, b) = 1$ deterministically and $|Omega| ≤ 32 V^2/p$ by lattice line-counting even when $p > V$), we verify Brown's single-point mean and *Lemma B.7* (positive pair bound) directly in the sub-unit regime $mu_1 ≪ 1$, proving Poisson-like concentration via Paley–Zygmund, Chernoff, and multiplicity cap $K_0 = 10$; retaining Brown's common parity column alongside 3-block triangular pivots and Brown's five-stage conditioning hierarchy yields $q_N ≥ 41013 / (1048576 K_N)$ and expected Las Vegas bit time $EE[T_N] ≤ L_(N)[1/3, 1.9060]$ via stopped-trial renewal. Fourth, we establish three unconditional, strictly scoped single-$N$ structural obstructions: the exact extremal minimax ceiling $gamma ≤ 1$ on the rank-conservation simplex $cal(C)_(D, k)$ (contrasted with unbalanced profiles such as $(1/4, 3/4)$ at $gamma = 2$), a sublinear-degree Resultant–Entropy $k = 2$ floor for $d_1 + d_2 = o(L / ln L)$ (contrasted with base-$3$ linear-degree polynomials at $1.6309 L$), and finite Hildebrand–Tenenbaum LSH / expected centered cosine bounds. Thirty-two finite algebraic, combinatorial, and exact rational schedule declarations across four `Std`-only modules are verified in Lean 4.37.0. This is an unrefereed working draft; no priority claim is made.
])

= Introduction and main results

Write $L := ln N$, $lambda := ln L$, $D := L / lambda$, $H := D^(1/3) lambda = L^(1/3)(ln L)^(2/3)$, $W := D^(2/3) lambda = L^(2/3)(ln L)^(1/3)$, $n_b := floor(log_2 N) + 1$, $m_b := floor(log_2 n_b) + 1$, $U(a) := 2^(ceil(a d m_b / delta))$, and $L_(N)[alpha, c] := exp((c + o(1)) L^alpha (ln L)^(1 - alpha))$. Since Buhler, Lenstra, and Pomerance [1] (1993), the benchmark leading constant of classical integer factorization has been the heuristic GNFS constant
$
  c_("GNFS") := (64/9)^(1/3) approx 1.92299943,
$
refined heuristically by Coppersmith's Multiple Number Field Sieve (MNFS) [2] to
$
  c_("MNFS") := 1/3 (92 + 26 sqrt(13))^(1/3) approx 1.90188361.
$
In late 2026, multilevel descent bridged the gap between heuristic and provable $L_(N)[1/3]$ complexity: KeyBreak [3] reached $L_(N)[1/3, 2.97]$ under Dirichlet GRH, Sulmone and Astra [4] tightened the verified-divisor descent to $1.94314$ (while establishing a barrier above $1.923$ in the two-completion private-row model), and Brown's `OneNorm` [5] (16 December 2026, Lean 4.36.0) reduced each private sample to a *single* public ideal norm in $Pic(ZZ[sqrt(-3 N)])$ and matched the exact BLP heuristic constant $L_(N)[1/3, (64/9)^(1/3)]$ under RH and Dirichlet GRH. Simultaneously, DeepMind's *Fan factories* [6] explored multi-field fans for batch factorization under smoothness heuristics, while Robinson's index-based NFS [8] sought one-sided norm reductions for special-form inputs.

Why did `OneNorm` stop at $(64/9)^(1/3) = 2 b_*$ ($b_* := (8/9)^(1/3) approx 0.961500$)? In `OneNorm`'s auxiliary descent [5, Appendix A], a *single* auxiliary field $K_("aux")$ (degree $d_u = delta_u D^(1/3)$) eliminates every high rational correction prime $p in (B_A, B_R]$ ($B_R = U(1024)$) down to $B_A = U(A)$. At the terminal internal box $P = T = e = A$, requiring total rational and algebraic smoothness loss at most $A$ forces
$
  2 / (3 delta_u A) + delta_u / 3 ≤ A
  quad ==> quad
  min_(delta_u > 0) (2 / (3 delta_u A) + delta_u / 3) = 2 sqrt(2 / (9 A)) ≤ A
  quad <==> quad
  9 A^3 ≥ 8,
$
locking $A ≥ b_* = (8/9)^(1/3)$ and linear algebra plus auxiliary searches at $2 A ≥ (64/9)^(1/3)$.

== Statement of main theorems

*Analytic hypotheses and dependency boundary.* Theorems 1 and 2 assume: (H1) the Riemann hypothesis for $zeta(s)$ and the Generalized Riemann Hypothesis for primitive nonprincipal Dirichlet characters; (H2) Cureton and Thorner's unconditional zero-free region $Re s > 31/32$ for pole-removed Dedekind zeta functions [11] (used in Lemma 2.1, following [5, Appendix D]); and (H3) the finite lattice-counting, single-point mean, positive pair bound (Lemma B.7), incidence recursion (Lemma B.8), genus-two/elliptic smoothness extraction (Lemma C.1), bounded class-sampling comparison (Lemmas 5.3–5.8), and sparse marked Wiedemann / Hensel square-root lemmas of Brown's `OneNorm` [5, Sections 3–5 and Appendices B, C, D, E] on their stated domains. Theorem 3 is *completely unconditional* (requiring none of (H1)–(H3)).

*Theorem 1 (Two-tier multi-field `OneNorm` strictly below $(64/9)^(1/3)$).* _Assume (H1)–(H3) and work in the standard random-access bit complexity model (or linear-cost streamed stack model). There is a uniform Las Vegas algorithm that terminates almost surely on every integer $N ≥ 2$, is sound on every halt (returning the exact prime factorization of $N$), and runs in expected bit time_
$
  EE[T_N] ≤ L_(N)[1/3, 1.9060]
  wide (1.9060 < (64/9)^(1/3) = 1.92299943, quad (1906/1000)^3 < 64/9).
$
_Specifically, at the explicit rational schedule $A_("col") = 9529/10000 = 0.9529$ ($2 A_("col") = 1.9058$, hard trial clock $F(N) = ceil(exp(1.9060 H))$ with $+0.0002$ clock reserve), $x = 712/1000$, $delta = 815/1000$, uniform auxiliary/fan degree $delta_("hi") = delta_ell = 143/100 > 1.424 = 2 x$, $K = 12$ main screens, Phase-2 budget $c_("hi")^* = 9525/10000 < A_("col")$ (13 exact boxes from $R = 1024$ to $A_("col")$ with slack $zeta_("hi") = 8/10000$), and 17 Phase-3 rational-fan steps ($1.0160 -> 0.9529$, box budget $beta_("bud") = 9528/10000$, slack $zeta_0 = 1/20000$), all main-field, height, Phase-2 contraction, Phase-3 sub-unit, and global failure-budget inequalities hold strictly._

*Remark (Proved schedule vs. numerical bisection).* Theorem 1 claims *only* the explicitly certified bound $L_(N)[1/3, 1.9060]$ (not a parametric $+epsilon$ family or global optimality). Non-certified numerical bisection of the underlying model equations gives $approx 1.90503$ under strict $delta_u ≥ 1.43 > 2 x$ and $approx 1.90381$ if $delta_u > 2 x$ is relaxed (which only changes `gcd(Q_aux, N)` from impossible to a $O(d_u ln M_u / M_u) = exp(-Omega(W))$ direct-split event); we deliberately enforce strict $delta_u > 2 x$ in Theorem 1 so that every height assumption of [5, Appendix A.1] holds unmodified.

*Theorem 2 (Independent-fan sub-unit Poisson collapse on prime-denominator strips).* _Fix any level $ell in {1, dots.c, 17}$ of Phase 3 with parent prime $p in (U(P_ell), U(P_(ell-1))]$, write $P := (ln p)/H in (P_ell, P_(ell-1)]$, and consider a single fan-base $(Q, r_f)$ ($3 M/4 < Q ≤ M$ prime, $M/2 < r_f ≤ 3 M/4$, $M = floor(N^(1/d_ell))$, $d_ell ~ 1.43 D^(1/3)$) equipped with $M_ell := U(kappa_ell)$ conditionally independent discrete-Gaussian polynomials $F_1, dots.c, F_(M_ell)$ sharing $(Q, r_f)$. Restrict candidates to Brown's exact *prime-denominator strip* $Omega$: integer pairs $(a, b)$ with $V/2 < b ≤ 3 V/4$, $p ∤ b$, $a = s b + p z$, and $M V / 16 ≤ r_f b - Q a ≤ M V / 8$ ($V = U(e_ell)$, $e_ell = (P_(ell-1) + beta_("bud"))/2$), filtering to $b$ prime and $v = (r_f b - Q a)/p$ $U(P_ell)$-smooth (so $0 < a < b$ and hence $gcd(a, b) = 1$ holds deterministically for every surviving point $P_0 in cal(P)(Q, r_f) subset.eq Omega$, and whenever $cal(P) != emptyset$, lattice line-counting yields the deterministic upper bound $|Omega| ≤ 32 V^2 / p$ even when $p > V$). Then:_
1. _*(Rational address event at $q = 1$.)* By [5, Appendix B.1] at $q = 1$, outside a bad set of addresses of probability $≪ e^(-0.6 H) ≤ 1/16$, the population $abs(cal(P)(Q, r_f))$ lies in $[m/2, 2 m]$, where $m := |U| dot |B_("den")| / M asymp (rho_("rat") V^2)/(p ln V) = exp((beta_("bud") + (P_(ell-1) - P) - s_(R, ell) + o(1)) H)$._
2. _*(Sub-unit first and second moments via Lemma B.7.)* Conditioned on any good address $(Q, r_f)$, let $X_1 := sum_(P_0 in cal(P)) f_(P_0)(F_1(P_0))$ count $B_(2, ell)$-smooth algebraic values ($B_(2, ell) = U(b_(2, ell))$). Because $delta_ell^2 e_ell > 6/5$ (Lemma B.3) and every pair in $cal(P)$ is primitive with prime denominators, Brown's single-point mean [5, p. 44] and *Positive pair bound* [5, Lemma B.7, p. 42] hold without requiring $mu_1 ≫ 1$ and yield $mu_1 := EE[X_1 | Q, r_f] = exp((-kappa_ell + Delta_ell(P) + o(1)) H) ≤ exp(-kappa_ell H / 2) ≪ 1$ (with $Delta_ell(P) := (beta_("bud") - (s_(R, ell) + s_(A, ell) - kappa_ell)) + (P_(ell-1) - P) in [zeta_0, kappa_ell / 2)$) and $EE[X_1^2 | Q, r_f] ≤ mu_1 + D^(O(1)) mu_1^2 = (1 + o(1)) mu_1$. Paley–Zygmund gives $Pr(X_1 ≥ 1 | Q, r_f) ≥ (1 - o(1)) mu_1 ≥ 1/2 mu_1$._
3. _*(Chernoff, multiplicity cap, and hitting densities without any lower bound on $|Omega|$.)* Across the $M_ell$ conditionally independent fields, $Y := sum_(j=1)^(M_ell) 1_(X_j ≥ 1)$ obeys $Pr(Y < 1/4 M_ell mu_1 | Q, r_f) ≤ exp(-1/16 e^(zeta_0 H))$, while $K_0 = 10$ (using $10(s_(A, ell) - kappa_ell) - (beta_("bud") + (P_(ell-1) - P_ell) - s_(R, ell)) ≥ 6.365 > 5$) gives $Pr(max_(P_0 in cal(P)) N_(P_0) ≥ 10 | Q, r_f) ≤ e^(-5 H)$. On the intersection of these good events (total single-base failure probability $≤ 1/8$), the distinct winning set $cal(H) := {P_0 in cal(P) : N_(P_0) ≥ 1}$ satisfies simultaneously:_
   $
     abs(cal(H)) / |Omega| ≥ (1 / 40) M_ell (1 - o(1)) c_0 (m/2) / (32 V^2 / p) = exp(-(s_(R, ell) + s_(A, ell) - kappa_ell + o(1)) H) ≥ exp(-0.95275 H), \
     abs(cal(H)) / abs(cal(P)) ≥ (1 / 40) M_ell (1 - o(1)) c_0 = exp(-(s_(A, ell) - kappa_ell + o(1)) H),
   $
   _where the first inequality uses only the deterministic upper bound $|Omega| ≤ 32 V^2/p$ (canceling $V^2/p$ identically) and the second cancels $abs(cal(P))$ identically (requiring no lower bound on $|Omega|$)._
4. _*(Simultaneous pool coverage and stream-bounded search.)* Across a pre-sampled pool of $n_b$ independent fan-bases $(Q^((r)), r_f^((r)), F^((r)))$, every prime $p in (B_1, B_("mid")]$ is simultaneously covered with failure probability $≤ exp(P_("mid") H) dot 8^(-n_b) = exp(-Omega(L))$. Using hard caps `raw_cap` $= ceil(16 L_s / pi_("raw"))$ ($pi_("raw")^(-1) = U(s_(R, ell) + s_(A, ell) - kappa_ell + zeta_1)$, rate $≤ 0.95280 < A_("col")$) and `alg_inv_cap` $= ceil(16 L_s / pi_("alg,inv"))$ ($pi_("alg,inv")^(-1) = U(s_(A, ell) - kappa_ell + zeta_1)$, so total algebraic smoothness tests $M_ell dot "alg_inv_cap"$ have rate $≤ 0.856 < A_("col")$) with $L_s = 2 n_b$, a request at a covered prime fails with conditional probability $≤ 1 / (16 dot 2^(n_b)(n_b + 1))$._

*Theorem 3 (Unconditional, strictly scoped single-$N$ structural obstructions).* _Unconditionally (without RH, GRH, or any `OneNorm` import):_
1. _*(Extremal minimax ceiling $gamma ≤ 1$ on the rank-conservation simplex.)* Let $D ≥ 2$, $1 ≤ k < D$, and $(u_1, dots.c, u_D) in RR_(>0)^D$ with $sum_(j=1)^D u_j = 1$; put $w_S := 1 - sum_(j in S) u_j in (0, 1)$ for each $k$-subset $S subset.eq {1, dots.c, D\}$, and define the rank-conservation simplex $cal(C)_(D, k) := {c in RR_(≥ 0)^(binom(D, k)) : binom(D, k)^(-1) sum_(|S|=k) c_S = 1 - k/D}$. For every $gamma > 0$,_
   $
     sup_(c in cal(C)_(D, k)) min_(|S|=k) c_S / w_S^gamma
     = (1 - k/D) / (binom(D, k)^(-1) sum_(|T|=k) w_T^gamma),
   $
   _which is $≤ 1$ if and only if $gamma ≤ 1$. Hence the uniform minimax recursion $forall c in cal(C)_(D, k), min_(|S|=k)(e(N_S) c_S) ≤ e(N)$ for $e(N) = (ln N)^(-gamma)$ holds if and only if $gamma ≤ 1$ (and likewise any concrete tensor decomposition whose summands include a balanced/axis-symmetric profile with $c_S(alpha_0) ≥ (1 - k/D) w_S^gamma / avg_T(w_T^gamma)$ obeys $gamma ≤ 1$). By contrast, individual unbalanced profiles in $cal(C)_(D, k)$ — such as $(1/4, 3/4)$ at $D = 2, u_1 = u_2 = 1/2, gamma = 2$ — can satisfy $min(c_S / w_S^gamma) ≤ 1$; realizability of unbalanced profiles by actual tensor decompositions is a separate question._
2. _*(Sublinear-degree Resultant–Entropy $k = 2$ floor and linear-degree limitation.)* Let $N in [2^(n_b - 1), 2^(n_b))$ ($L := ln N$). For every coprime pair $(f_1, f_2) in ZZ[X]^2$ of degrees $d_1, d_2 ≥ 1$ and log-heights $h_i := ln norm(f_i)_infinity ≥ 0$ with $N | Res(f_1, f_2) != 0$, the Sylvester matrix satisfies the exact bound $d_2 h_1 + d_1 h_2 ≥ L - (d_2/2) ln(d_1 + 1) - (d_1/2) ln(d_2 + 1)$. Consequently, for every function $D_("max")(L) = o(L / ln L)$ (in particular, across all subexponential NFS degree regimes $d_1 + d_2 = O((L / ln L)^(1/3))$), for a $1 - o(1)$ fraction of $N in [2^(n_b - 1), 2^(n_b))$ every coprime pair $(f_1, f_2)$ with $d_1 + d_2 ≤ D_("max")(L)$ and $N | Res(f_1, f_2) != 0$ obeys_
   $
     (d_1 + d_2 + 1)(h_1 + h_2) ≥ 2 L - (d_2/2) ln(d_1 + 1) - (d_1/2) ln(d_2 + 1) - (d_1 + d_2 + 2)(1 + ln 3) - o(L) = (2 - o(1)) L.
   $
   _Conversely, a sublinear degree restriction cannot be omitted altogether: at linear degree $d_2 = floor(log_3 N)$, the base-$3$ representation $f_1(X) = X - 3$, $f_2(X) = sum_(i=0)^(d_2) b_i X^i$ ($b_i in {0, 1, 2}$) has $Res(f_1, f_2) = N$ and $(d_1 + d_2 + 1)(h_1 + h_2) ≤ (1 + (ln 2)/(ln 3)) L + O(1) approx 1.6309 L < 2 L$ (leaving open whether the logarithmic factor in $o(L / ln L)$ can be refined)._
3. _*(Finite Hildebrand–Tenenbaum LSH exponent and expected centered cosine collapse.)* (a) In the Hildebrand–Tenenbaum smooth-integer regime ($ln X = Theta(W)$, $ln B = beta H$, $u := (ln X)/(ln B) asymp D^(1/3)$), for every $B$-smooth modulus $2 ≤ Q ≤ B^(O(1))$, the exact finite divisibility probabilities $p_1(Q) := Psi(X/Q, B)/Psi(X, B)$ and $p_2(Q) := floor(X/Q)/floor(X)$ satisfy_
   $
     (ln(1/p_1(Q))) / (ln(1/p_2(Q))) = sigma(X, B) + O(1/(ln X) + (ln(u + 1))/(ln Q dot ln B)) = 1 - O((ln(u + 1))/(beta H)) -> 1,
   $
   _and whenever $ln Q -> infinity$ (the non-degenerate LSH regime), $(ln(1/p_1(Q)))/(ln(1/p_2(Q))) = 1 - ((1 + o(1)) ln(u ln u))/(beta H) -> 1$. In both cases, smooth-congruence Indyk–Motwani LSH savings over $A = exp(alpha H)$ queries are bounded by $A^(1 - rho_("LSH")) = exp(O((alpha/beta) ln(u + 1))) = pp(ln N)$ (applicable to GNFS norms insofar as their divisibility follows the smooth-integer saddle-point law). (b) Under the independent-prime saddle-point product model ($tilde(q)_p = p^(-sigma)$ vs. $q_p = p^(-1)$ for $p ≤ B$), for every nonnegative prime weighting $w_p ≥ 0$ (not all zero), the *expected* normalized centered cosine correlation satisfies_
   $
     overline(rho)_(cos)(w) := (sum_(p ≤ B) w_p^2 (p^(-sigma) - p^(-1))) / (sum_(p ≤ B) w_p^2 (1 - p^(-1))) ≤ max_(p ≤ B) (p^(1 - sigma) - 1)/(p - 1) = 2^(1 - sigma) - 1 = O((ln u)/(ln B)) -> 0.
   $
   _(This bounds the model expectation, not pointwise cosine of identical vectors, and does not assert a complexity lower bound against arbitrary non-LSH algorithms.)_

= Two-tier multi-field architecture (Proof of Theorem 1)

Fix the exact rational column-rate parameter $A_("col") := 9529/10000 = 0.9529$, so $2 A_("col") = 1.9058$, and set the hard trial-clock exponent to $c_("clk") := 1906/1000 = 1.9060$ (providing a $+0.0002$ explicit clock reserve above $2 A_("col")$). Exact integer cross-multiplication (Lean: `ScheduleMargins.total_rate_cube_lt_gnfs`) certifies
$
  (1906/1000)^3 = 6924185416 / 1000000000 < 64/9,
  wide ("i.e. " 1906^3 dot 9 = 62317668744 < 64000000000),
$
giving $c_("clk") < c_("GNFS")$ by a strict margin of $-0.01700$. Let $B_1 := U(A_("col"))$ be the rational factor-base cutoff and $B_R := U(1024)$ the main-field rational cutoff.

== Scaling quadratic-character probes to exponentially many fan fields at rate $0$ per field

In Brown's `OneNorm` [5, Proposition D.2, pp. 55–56], quadratic-character probes for $n_b + 1$ fields are drawn from $(x/2, x]$ with $x = 2^(T^8)$ ($T = 10 + n_b + d + sum_(u in (H_0, Delta_0, D_0, G_0, V_n, n_b+1)) ell(2 u) = pp(n_b)$), using a conservative $d! pp(n_b)$ proposal allowance per field. Because our Phase-3 fan uses $M_("tot") ≤ exp(0.147 H)$ fields rather than $n_b + 1$, we adapt [5, Proposition D.2] directly to $M_("tot")$ fields at the same $x = 2^(T^8)$ while tightening the proposal count from $d! pp(n_b)$ to $pp(n_b)$ (rate $0$ per field).

*Lemma 2.1 (Simultaneous quadratic-character probes for $M_("tot")$ fields at rate $0$ per field).* _Assume (H2) (the Dedekind prime estimate $|Psi_E(y) - y| ≤ C(1 + [E:QQ] + ln |Delta_E|)(y + 1)^(127/128) + 3$ of [11] for $E = K_f$ and quadratic extensions $L = K_f(sqrt(a))$). Let $cal(F)$ be any fixed family of $M_("tot") ≤ exp(0.2 H)$ sampled degree-$d$ irreducible polynomials $f$ (with $d = O(D^(1/3))$, $a_f$ odd, coefficient bit lengths $O(W)$, and $T = pp(n_b)$ as in [5, Lemma D.1] so $H_0, Delta_0, D_0, G_0, V_n < 2^T$). Keep Brown's exact probe ceiling $x := 2^(T^8)$ (bit length $T^8 = pp(n_b)$), and set_
$
  k_("pr") := 20 d (ell(2 H_0) + ceil(log_2(64 M_("tot"))) + 1) = pp(n_b),
  wide
  N_("prop") := ceil(4 d T^8 (ln(64 k_("pr") M_("tot")) + n_b)) = pp(n_b).
$
_For each field $f in cal(F)$, sample $k_("pr")$ independent pairs $(ell_i, r_i)$ by repeating up to $N_("prop")$ proposals per probe: draw uniform integer $ell in (x/2, x]$ and uniform index $j in {1, dots.c, d}$; accept only if $ell$ is prime (tested deterministically via Miller–Bach under GRH, or AKS, in $pp(T^8) = pp(n_b)$ bit time) and $f mod ell$ has at least $j$ distinct roots in $FF_ell$ (found by Cantor–Zassenhaus on $gcd(f(X), X^ell - X) mod ell$), outputting the $j$-th ordered root $r_i$. Then, for all sufficiently large $N$:_
1. _*(Deterministic absence of bad primes and probe collisions.)* Every prime $ell in (2^(T^8 - 1), 2^(T^8)]$ automatically satisfies $ell > max(2 G_0, |A_0|, V_n)$ (since $T^8 - 1 > T$ for $T ≥ 2$). Hence every accepted ideal $frak(q)_i = (ell_i, alpha_f - r_i)$ is unramified in $K_f$ and in every $L = K_f(sqrt(a))$ ($[a] in H(K_f)$), and every occurrence $a - b alpha_f$ (and $a_f$) is deterministically a local unit at $frak(q)_i$ with *zero* probe collisions and zero candidate deletions._
2. _*(Simultaneous separation across all $M_("tot")$ fields.)* The number of valid pairs $(ell, r)$ with $ell in (x/2, x]$ is at least $x / (3 ln x) = x / (3 T^8 ln 2)$, so each proposal succeeds with probability $≥ 2 / (3 d T^8 ln 2) = 1 / pp(n_b)$, and each accepted probe detects every fixed nonsquare $[a] in H(K_f)$ with probability $≥ 1/3$. Conditional on the fixed family $cal(F)$, the probability that any field in $cal(F)$ fails to obtain a complete separating table of $k_("pr")$ probes is at most $1/64$._
3. _*(Zero-rate bit cost per field.)* Constructing all $k_("pr")$ probes takes $pp(n_b)$ bit time per field (no $d!$ factor), hence $M_("tot") dot pp(n_b) = exp((max_ell kappa_ell + o(1)) H) ≤ exp(0.147 H)$ bit time across the entire two-tier cascade._

*Proof.* (1) Immediate from $2^(T^8 - 1) > 2^T > max(2 G_0, |A_0|, V_n)$, where $V_n$ exceeds $|A_0|$ and every integral occurrence norm $|F(a, b)|$ as in [5, Lemma D.1].

(2) For $E in {K_f, L}$ we have $[E:QQ] ≤ 2 d$ and $ln |Delta_E| ≤ ln Delta_0 ≤ T$, so $C(1 + [E:QQ] + ln |Delta_E|) x^(127/128) / x = O(T dot 2^(-T^8 / 128)) -> 0$ exponentially in $T^8$; prime powers and residue degrees $≥ 2$ contribute $O(d sqrt(x) ln^2 x) = o(x)$, and no ramified prime lies in $(x/2, x]$ by (1). Thus $Psi_K(x) - Psi_K(x/2) = x/2 + o(x)$ and $Psi_L(x) - Psi_L(x/2) = x/2 + o(x)$ for every nonsquare $[a] in H(K_f)$, giving at least $x / (3 ln x)$ valid pairs $(ell, r)$ out of $≤ (1/2) d x$ uniform proposals (acceptance $≥ 2/(3 d T^8 ln 2)$), of which at least $1/3$ are inert in $L$ and detect $[a]$ by a negative quadratic symbol. Because $log_2(64 M_("tot")) = O(H) ≪ T$, the union bound over all $≤ H_0$ nonsquares gives separation failure $≤ H_0 (2/3)^(k_("pr")) ≤ 1 / (128 M_("tot"))$ per field; with $N_("prop")$ proposals per probe (and $n_b^2$ Cantor–Zassenhaus trials per prime), sampling failure is $≤ (1 - 2/(3 d T^8 ln 2))^(N_("prop")) dot k_("pr") + e^(-Omega(n_b^2)) ≤ 1 / (128 M_("tot"))$ per field. Summing over all $M_("tot")$ fields gives total failure $≤ 1/64$.

(3) Since $ln x = T^8 ln 2 = pp(n_b)$, every arithmetic operation modulo $ell ≤ x$ (primality testing, $X^ell mod f$, Cantor–Zassenhaus) runs in $pp(d, T^8) = pp(n_b)$ bit operations, and $k_("pr") dot N_("prop") = pp(n_b)$, yielding $pp(n_b)$ total bit time per field. #h(1fr)#box[$square$]

== Phase 1: Main field with $K = 12$ dyadic screens and strict Brown height guards

We retain `OneNorm`'s private class-group sampling in $Pic(ZZ[sqrt(-3 N)])$ (Lemma 3.1: one public reduced ideal norm $a_i = N(J_i)$ per private slot) and `OneNorm`'s main polynomial law, setting the exact rational main-branch schedule:
$
  x = 712/1000 = 0.712, quad
  delta = 815/1000 = 0.815, quad
  alpha_("box") = 5001/10000, quad
  v_("box") = 5049/10000, \
  theta_("hi") = 121/100 = 1.21, quad
  theta_("lo") = 349/100 = 3.49, quad
  zeta_("main") = 1/10000 = 0.0001,
$
with $w = alpha_("box") + v_("box") = 1005/1000$, $u = alpha_("box") / theta_("hi") = 5001/12100$, $kappa_("main") = x / delta = 712/815$, $eta_* = (1 + alpha_("box") / kappa_("main")) / delta^3$, and $eta_0 = eta_* + zeta_("main")$. Notice that BOTH Brown Appendix A.1 height guards hold *strictly* (Lean: `ScheduleMargins.brown_height_guards`):
$
  2 kappa_("main") = 1424/815 approx 1.7472 > 1
  wide ("so " Y_0 < Q_("main")), \
  delta_u = 143/100 = 1.43 > 1.424 = 2 x
  wide ("so " Q_("aux") ≤ M_("aux") < Y_0 " and " Q_("aux") ∤ N " for all " Y_0"-rough " N!).
$
To lower the screening rate below $A_("col") = 0.9529$ even at $x = 0.712$, we refine `OneNorm`'s $K = 5$ dyadic windows to *$K = 12$* windows with top cutoff $T_("top") := 86/100 = 0.86$:
$
  t_j := (j / 12) dot (86 / 100), quad
  z_j := j^2 / sum_(r=1)^(12) r^2 = j^2 / 650, quad
  s_j = (x z_j) / (3 t_j^2) = (712 dot 1440) / 14422200 approx 0.07109
  quad (1 ≤ j ≤ 12).
$
Because $K = 12$ is fixed, `OneNorm`'s Lemma 3.2 carries over verbatim with $S_i = i dot s_1$. All main-branch constraints from [5, Section 6 & Appendices A–B] hold strictly with explicit slack $zeta_("main") = 10^(-4)$ and Brown's exact $1.415$ elliptic constant (Lean: `ScheduleMargins.lean`):
- *Window-level clearance ([5, Appendix A.1]):* Each $t_j^2$ lies strictly inside $(u^(i_j + 1), u^(i_j))$ and avoids $alpha_("box") u^(i_j)$ for the explicit level assignment $(i_1, dots.c, i_(12)) = (5, 4, 3, 2, 2, 1, 1, 1, 0, 0, 0, 0)$ (`main_windows_clear`).
- *Vandermonde and Lemma B.3 mesh reserves:* $2 alpha_("box") - 2 u - u^2 = +0.00277 > 0$; $g_("mesh") = (15(eta_* - zeta_("main") + w A_("col") / delta) - 33(delta^(-3) + zeta_("main")))/32 = +0.00725 > 0$.
- *Rational character savings:* `rs1` $= +0.20897 > 0$ and `rs2` $= +0.28026 > 0$.
- *Low-box fixed-point, gap, and energy:* `low_fp` $= +0.00066 > 0$, `low_gap` $= +0.00603 > 0$, `low_E` $= +0.01697 > 0$.
- *Overheads (with exact $1.415$ elliptic constant and $zeta_("main")$):* $K = 12$ screens cost $≤ 0.92252$; high-box algebraic tests cost $delta(theta_("hi")/3 + zeta_("main")) + 1.415 sqrt(u/(3 x)) = 0.95123$; high-box raw draws cost $0.32933$; low-box counters cost $0.94868$ — every overhead is strictly below $A_("col") = 0.9529$, giving total Phase-1 main-branch rate *$1.90413 < 1.9058 < 1.9060$*. The preliminary genus-2 LPP branch costs $2.001 / sqrt(3 x) = 1.36914 ≪ 1.9060$.

Phase 1 outputs $M_("priv") = 2^(ceil(log_2(8 d_("col")))) = exp((A_("col") + o(1)) H)$ retained private rows whose high rational correction primes lie in $(B_1, B_R]$, totaling at most $n_b M_("priv") = exp((A_("col") + o(1)) H)$ distinct rational primes.

== Phase 2: High auxiliary field $K_("hi")$ with certified 13-box finite contraction

Set the intermediate cutoff $P_("mid") := 1016/1000 = 1.016$, $B_("mid") := U(P_("mid"))$, uniform degree parameter $delta_("hi") := 143/100 = 1.43 > 1.424 = 2 x$, and pre-sample a pool of $n_b$ independent auxiliary fields $K_("hi")^((1)), dots.c, K_("hi")^((n_b))$ with algebraic floor $B_A = U(A_("col"))$ and rational smoothness bound $B_("mid")$ (so $s_(R, "hi") = 1 / (3 delta_("hi") P_("mid")) = 0.22943$).

To guarantee *strict finite-step termination* with positive internal concentration slack at every box, we set the explicit rational budget
$
  c_("hi")^* := 9525/10000 = 0.9525 < 0.9529 = A_("col"),
  quad
  zeta_("hi") := 8/10000 = 0.0008 > 0,
  quad
  h_("hi") := 1/10000,
$
and $D_(0, "hi") := 3(c_("hi")^* - s_(R, "hi") - zeta_("hi")) = 2.16682$. The contraction slope is $q_("hi") := delta_("hi") / (2 D_(0, "hi")) = 0.3300 < 1/2$, and even at $P = A_("col") = 0.9529$ the unclamped rounded child is $T_("raw")(A_("col")) = 0.9518 < 0.9529 = A_("col")$ — strictly below the floor by $-0.0011$! Running Brown's exact box recurrence [5, Appendix A.2] from $P = R = 1024$ terminates in *exactly 13 boxes* (1 source box + 12 internal boxes), every single one certified in exact integer arithmetic (Lean: `ScheduleMargins.phase2_trajectory_verified`) for $T < P$, $T < e$, width $2 e ≥ P + c_("hi")^* + zeta_("hi")$ ($2 e ≥ R + T + c_("hi")^* + zeta_("hi")$ at source), Lemma B.3 mesh $delta_("hi")^2 e > 6/5$, and strict smoothness-loss margin $s_(R, "hi") + (1/delta_("hi") + delta_("hi") e)/(3 T) ≤ c_("hi")^* - zeta_("hi")$ ($≤ c_("hi")^* - zeta_("hi")/2$ at source):

#block(breakable:false)[
#set text(size:9.0pt)
#set par(justify:false,leading:.43em)
#table(columns:(0.65fr,1.4fr,1.4fr,1.35fr,0.65fr,1.4fr,1.4fr,1.35fr),align:center,inset:3.8pt,
 table.header(
   table.cell(fill:pale)[*Box*],table.cell(fill:pale)[*$P$*],table.cell(fill:pale)[*$T$*],table.cell(fill:pale)[*$e$*],
   table.cell(fill:pale)[*Box*],table.cell(fill:pale)[*$P$*],table.cell(fill:pale)[*$T$*],table.cell(fill:pale)[*$e$*]
 ),
 [0 (src)],[1024.0000],[505.2590],[765.1062],[7],[1.6023],[1.1661],[1.2778],
 [1],[505.2590],[167.3617],[253.1062],[8],[1.1661],[1.0221],[1.0597],
 [2],[167.3617],[55.8630],[84.1575],[9],[1.0221],[0.9746],[0.9877],
 [3],[55.8630],[19.0709],[28.4082],[10],[0.9746],[0.9590],[0.9640],
 [4],[19.0709],[6.9303],[10.0121],[11],[0.9590],[0.9538],[0.9562],
 [5],[6.9303],[2.9242],[3.9418],[12],[0.9538],[0.9529],[0.9536],
 [6],[2.9242],[1.6023],[1.9388],[FP],[0.9529],[0.9518 ($< A$)], [0.9531],
)
]

Applying `OneNorm`'s auxiliary descent [5, Proposition B.1] on $K_("hi")$, every rational prime $p in (B_("mid"), B_R]$ descends in at most 13 constant levels to algebraic primes $≤ B_A$ (in the matrix) and at most $pp(n_b)$ rational primes in $(B_1, B_("mid")]$ (handed off to Phase 3). The $n_b$-field pool contributes $n_b exp(A_("col") H) = exp((A_("col") + o(1)) H)$ columns, and total Phase-2 bit work has rate $A_("col") + c_("hi")^* = 0.9529 + 0.9525 = 1.9054 < 1.9058 < 1.9060$.

== Phase 3: Explicit 17-step pure-rational Coppersmith fan ($B_("mid") -> B_1$)

Every remaining rational prime $p in (B_1, B_("mid")]$ is descended to $B_1 = U(A_("col"))$ through a fixed, explicit *$L = 17$-step rational ladder*
$
  1.0160 = P_0 > P_1 > dots.c > P_(17) = 0.9529 = A_("col")
$
at *uniform degree* $delta_ell := 143/100 = 1.43 > 1.424 = 2 x$, box budget $beta_("bud") := 9528/10000 = 0.9528 < A_("col")$, and concentration slack $zeta_0 := 1/20000 = 0.00005$. At each step $ell in {1, dots.c, 17}$ (covering $p in (U(P_ell), U(P_(ell-1))]$), we choose rational $b_(2, ell) < A_("col")$, put $kappa_ell := A_("col") - b_(2, ell)$ and $e_ell := (P_(ell-1) + beta_("bud"))/2$, and pre-sample a pool of $n_b$ independent fan-bases $(Q^((r)), r_f^((r)))$, each equipped with $M_ell := U(kappa_ell)$ conditionally independent discrete-Gaussian polynomials $F_(ell, 1)^((r)), dots.c, F_(ell, M_ell)^((r))$ of degree $d_ell ~ 1.43 D^(1/3)$ sharing $(Q^((r)), r_f^((r)))$.

At step $ell$ we require $|F_(ell, j)^((r))(a, b)|$ to be directly $B_(2, ell) = U(b_(2, ell))$-smooth (*zero algebraic children*), while the rational cofactor $v = (r_f b - Q a)/p$ is $U(P_ell)$-smooth (producing only rational children $≤ U(P_ell)$). The two smoothness losses are $s_(R, ell) = 1 / (3 delta_ell P_ell)$ and $s_(A, ell) = (1/delta_ell + delta_ell e_ell) / (3 b_(2, ell))$. Every one of the 17 steps satisfies all exact inequalities (Lean: `ScheduleMargins.phase3_ladder_verified`):
$
  P_ell < P_(ell-1), quad
  delta_ell = 1.43 > 2 x, quad
  s_(A, ell) ≤ beta_("bud"), quad
  s_(R, ell) + s_(A, ell) - kappa_ell + zeta_0 ≤ beta_("bud"), \
  (beta_("bud") - (s_(R, ell) + s_(A, ell) - kappa_ell)) + (P_(ell-1) - P_ell) < kappa_ell / 2, \
  s_(A, ell) - kappa_ell > 7/10, quad
  delta_ell^2 e_ell > 6/5, quad
  kappa_ell < 2 A_("col").
$
Across all 17 steps, $s_(R, ell) + s_(A, ell) - kappa_ell ≤ 0.952750$, so setting hard raw-draw cap `raw_cap` $= U(s_(R, ell) + s_(A, ell) - kappa_ell + zeta_1)$ ($zeta_1 := 1/20000$) keeps per-prime raw draws at rate $≤ 0.952800 < A_("col") = 0.9529$ and total Phase-3 search rate $≤ 0.9529 + 0.9528 = 1.9057 < 1.9058 < 1.9060$.

#block(breakable:false)[
#set text(size:9.0pt)
#set par(justify:false,leading:.43em)
#table(columns:(0.5fr,1.35fr,0.75fr,0.75fr,0.75fr,0.75fr,0.95fr,0.8fr),align:center,inset:3.8pt,
 table.header(table.cell(fill:pale)[*$ell$*],table.cell(fill:pale)[*$P_(ell-1) -> P_ell$*],table.cell(fill:pale)[*$b_(2, ell)$*],table.cell(fill:pale)[*$kappa_ell$*],table.cell(fill:pale)[*$s_(R, ell)$*],table.cell(fill:pale)[*$s_(A, ell)$*],table.cell(fill:pale)[*$s_R + s_A - kappa$*],table.cell(fill:pale)[*exc*]),
 [1],[1.0160 $->$ 1.0155],[0.838],[0.1149],[0.2295],[0.8381],[0.952746],[0.000054],
 [5],[1.0133 $->$ 1.0121],[0.838],[0.1149],[0.2303],[0.8373],[0.952749],[0.000051],
 [9],[1.0066 $->$ 1.0038],[0.836],[0.1169],[0.2322],[0.8374],[0.952747],[0.000053],
 [13],[0.9913 $->$ 0.9853],[0.834],[0.1189],[0.2366],[0.8351],[0.952743],[0.000057],
 [17],[0.9606 $->$ 0.9529],[0.806],[0.1469],[0.2446],[0.8550],[0.952718],[0.000082],
)
]
*(Selected rows of the 17-step ladder at uniform $delta_ell = 1.43$; all 17 consecutive steps are certified in exact integer arithmetic in `ScheduleMargins.lean`.)*

== Global columns, parity column, stopped trials, renewal, and expected Las Vegas bit time

1. *Total columns and parity column (preserving Lemma 3.1 Private Switch):* Rational primes $≤ B_1$ contribute $exp(A_("col") H)$ columns; the main field and $n_b$-element $K_("hi")$ pool contribute $(1 + n_b) exp(A_("col") H)$; all $17$ Phase-3 levels contribute $17 n_b dot M_ell B_(2, ell) = 17 n_b exp((kappa_ell + b_(2, ell)) H) = 17 n_b exp(A_("col") H)$; and Lemma 2.1's quadratic-character probes add $k_("pr") = pp(n_b)$ columns per field ($M_("tot") k_("pr") = exp((0.1469 + o(1)) H) ≪ exp(A_("col") H)$). Crucially, exactly as in Brown [5, Section 4.3, p. 16], we include *one common parity column* equal to `1` on every retained private row and `0` on every auxiliary pivot row (both Phase 2 and Phase 3). Total columns obey $C_0 = O(n_b exp(A_("col") H)) = exp((A_("col") + o(1)) H)$.
2. *3-block upper-triangular pivot independence and nonempty even private support:* Order all auxiliary pivot rows and their corresponding non-factor-base columns into three consecutive blocks: (i) Phase-2 rational pivots $p in (B_("mid"), B_R]$ ordered by decreasing $p$ (each introduces only algebraic primes in $K_("hi")$ and strictly smaller rational primes $p' < p$); (ii) Phase-2 internal algebraic pivots $frak(q)$ of $K_("hi")$ with $N(frak(q)) > B_A$ ordered by decreasing norm $N(frak(q))$ (each introduces only strictly smaller algebraic ideals in $K_("hi")$ and rational primes $≤ B_("mid")$); and (iii) Phase-3 rational pivots $p in (B_1, B_("mid")]$ ordered by decreasing $p$ (each introduces zero algebraic children outside the factor base and only strictly smaller rational primes $p' < p$). In this ordering, the pivot submatrix is strictly upper-triangular with `1`s on the diagonal (Lean: `FanPoisson.triangular_pivot_unique_nonzero`). Projecting each private row modulo the pivot span as in [5, Section 4.3] shows that at most $d_("col")$ private rows can have infeasible marks, so choosing $M_("priv") = 2^(ceil(log_2(8 d_("col"))))$ gives $Pr("feasible mark" | "completed matrix") ≥ 7/8$, and `OneNorm`'s sparse marked Wiedemann solver [5, Lemma E.1] returns a binary vector $c in ker B^top$ with marked private bit `1` (failure probability $≤ 1 / (16 M)$) in $O(C_0^2 pp(n_b)) = exp((2 A_("col") + o(1)) H)$ bit time. Because the marked private bit is `1`, the selected private index set $S$ is *nonempty*; because $c$ is orthogonal to the common parity column (`1` on private rows, `0` on all pivots), $|S|$ is *even* and $≥ 2$ (Lean: `FanPoisson.nonempty_even_private_support`). Since the quadratic-character probes of Lemma 2.1 certify that the element product in every field is a square and every occurrence is a unit at all probe ideals, Hensel binary square-root reconstruction [5, Appendix E.3] costs $sum_j O(L_j^2 pp(n_b)) ≤ O((sum_j L_j)^2 pp(n_b)) = exp((2 A_("col") + o(1)) H)$ (Lean: `FanPoisson.listSumSq_le_sq_listSum`), and every hypothesis of Brown's Lemma 3.1 (Private Switch) holds verbatim, yielding a verified proper divisor with conditional probability $≥ 1/2$.
3. *Five-stage conditioning hierarchy for $q_N ≥ 41013 / (1048576 K_N)$, stopped trials, and Las Vegas renewal:* Because the useful coset of $Pic(ZZ[sqrt(-3 N)])$ has probability $1/K_N$ (which may tend to $0$), unconditional failure probabilities must *never* be subtracted from $1/K_N$. Following Brown's exact conditioning hierarchy [5, Theorem 5.1 & Lemmas 5.3–5.8], we separate every random draw by its exact conditioning stage:
   - *Stage 1 (Field setup before any class draw, cf. [5, Lemmas 5.5–5.6]):* Draw all $1 + 18 n_b$ prime/offset pairs $(Q, r_f)$ (1 main field, $n_b$ Phase-2 fields, and $17 n_b$ Phase-3 fan-bases, since all $M_ell$ polynomials in a fan-base share one $(Q, r_f)$) and all $M_("tot") = 1 + n_b + 17 n_b max_ell M_ell ≤ exp(0.147 H)$ discrete-Gaussian polynomials *before* any class draws. Replacing uniform $(Q, r_f)$ by bounded binary proposals [5, Lemma 5.6] fails with probability $≤ 2(1 + 18 n_b) exp(-n_b^2 / 16) ≤ 1/32$, retaining factor $≥ 31/32$. Under the uniform pair law, define the field-only event $cal(G)_("fields")$: (a) all $M_("tot")$ fields pass setup (`gcd(Q, N) = gcd(a_f, N) = gcd(f'(m_f), N) = 1`; proper gcds win immediately, while `= N` over all $M_("tot")$ fields with $sigma_f = 2^(ceil(sqrt(n_b)))$ has probability $M_("tot") dot O(1/sigma_f) = exp(0.147 H - Omega(sqrt(n_b))) -> 0$); (b) $K_("main")$ has $≥ 3/4$ usable primes in each of the $K = 12$ bands (failure $o(1)$ by [5, Proposition B.1]); (c) the Phase-2 pool covers every prime $p in (B_("mid"), B_R]$ (failure $≤ B_R 2^(-n_b) = exp(-Omega(L))$); and (d) the Phase-3 pools cover every prime $p in (B_1, B_("mid")]$ (failure $≤ B_("mid") 8^(-n_b) = exp(-Omega(L))$ by Theorem 2(4)). Thus $Pr[cal(G)_("fields") " or early factor"] ≥ 1 - o(1) ≥ 7/8$, completely independent of $K_N$.
   - *Stage 2 (Separating probe tables given continued $cal(G)_("fields")$, cf. Lemma 2.1):* Fix any continued field tuple in $cal(G)_("fields")$. By Lemma 2.1(2) at $x = 2^(T^8)$, drawing the $k_("pr")$ independent probes for all $M_("tot")$ fields succeeds and separates $H(K_f)$ across every field simultaneously with conditional probability $≥ 63/64$ (and with zero probe collisions by Lemma 2.1(1)).
   - *Stage 3 (Shared class draw $I$ given fixed usable fields & separating probes):* Fix any usable field tuple and separating probe tables. By [5, Lemma 3.2] (applied to $K = 12$ windows), there exists a useful coset $I_0 cal(C)^2 subset.eq cal(C)$ containing a fraction $≥ exp(-(S_(12) + o(1)) H)$ of usable products. The uniform shared draw $I in cal(C)$ lands in $I_0 cal(C)^2$ with probability exactly $1 / K_N$.
   - *Stage 4 (Conditional success inside the fixed useful coset, cf. [5, Lemmas 5.3–5.4]):* Now fix $I in I_0 cal(C)^2$ (all errors below are compared against $1$, *not* $1/K_N$!). Setting $R_c - 1 = U(A_("col") + zeta_("main")/4 + 12 s_1)$ and $C_j = U(A_("col") + zeta_("main")/2 + (13 - j) s_1)$ ($1 ≤ j ≤ 13$), [5, Lemma 5.4] gives quota/visit excess $E_("quota") = 4 e^(-(A_("col") + 3 zeta_("main")/16) H) + 13 e^(-5 zeta_("main") H / 32) = o(1)$ and Phase-1 slot omissions $≤ e^(-H)$, so a factor or full archive is reached with conditional probability $≥ p_("pre") := 1 - E_("quota") - e^(-H)$. Conditioned on any reached full archive, the list of required Phase-2 and Phase-3 rational primes is fixed (at most $B_R + B_("mid")$ primes total), and since the fixed pools cover every prime, fresh search bits fail on any pivot with conditional probability $≤ (B_R + B_("mid")) / (16 dot 2^(n_b)(n_b + 1)) ≤ e^(-H)$ (by [5, Lemma 5.2] for Phase 2 and Theorem 2(4) for Phase 3). Given the completed matrix, feasible mark ($≥ 7/8$) and sparse marked Wiedemann ($≥ 15/16$) succeed with conditional probability $≥ 105/128$, and Private Switch (Lemma 3.1 + Lemma 5.3, using nonempty even private support) splits with conditional probability $≥ 1/2$. Thus at fixed $I in I_0 cal(C)^2$, comparison success is $≥ p_("pre") (1 - e^(-H))(105/128)/2 ≥ 1/4$; only now averaging over $I in cal(C)$ yields $P_("cmp") ≥ 1/(4 K_N)$.
   - *Stage 5 (Transfer to bounded machine, hard clock, and renewal, cf. [5, Lemmas 5.7–5.8 & Section 7]):* Averaging over Stages 2 and 1 ($× 63/64 × 7/8 × 31/32$), passing from comparison to literal public return (Lemma 5.7, $× 1/2$), passing from uniform to bounded adaptive class draws (Lemma 5.8, $× 3/4$), and paying the fair branch coin $b_0 in {0, 1}$ ($× 1/2$) gives $q_N ≥ 41013 / (1048576 K_N)$ on all sufficiently large admissible $N ≥ N_0$ (and $q_N ≥ 3/8$ via branch $b_0 = 0$ on large inadmissible $N ≥ N_0$). Prepending a single uniform guess $d in [2, N - 1]$ ($d | N$ checked in $pp(n_b)$ time) ensures $q_N ≥ 1/N > 0$ on *every* composite $N ≥ 4$. Interrupting and resetting each attempt at the hard clock $F(N) := ceil(exp(1.9060 H))$ (which strictly dominates every capped phase: Phase 1 $≤ 1.90413$, Phase 2 $≤ 1.9054$, Phase 3 $≤ 1.9057$, probes $≤ 0.147$, Wiedemann & Hensel $≤ 1.9058 + o(1)$) gives deterministic per-attempt time $≤ F(N) pp(n_b)$, almost-sure termination, node expectation $EE[T_("node")(N)] ≤ F(N) pp(n_b) / q_N = exp((1.9060 + o(1)) H(N))$ (as $ln K_N = o(H)$), and by depth-first induction over at most $2 log_2 N - 1$ tree nodes, $EE[T_N] ≤ L_(N)[1/3, 1.9060]$. #h(1fr)#box[$square$]

= Independent-fan Poisson collapse on prime-denominator strips (Proof of Theorem 2)

Fix a Phase-3 step $ell in {1, dots.c, 17}$, parent prime $p in (U(P_ell), U(P_(ell-1))]$ with exact exponent $P := (ln p)/H in (P_ell, P_(ell-1)]$, and a single fan-base $(Q, r_f)$ from the $n_b$-element pool ($d_ell ~ 1.43 D^(1/3)$, $M = floor(N^(1/d_ell))$, $3 M/4 < Q ≤ M$ prime, $M/2 < r_f ≤ 3 M/4$, $V = U(e_ell)$ with $e_ell = (P_(ell-1) + beta_("bud"))/2$). Note that $delta_ell = 1.43 > 2 x = 1.424$ forces $Q ≤ M < Y_0$ (so $Q ∤ N$ automatically for $Y_0$-rough $N$), while $e_ell ≤ 0.9844 < 1.0160 = P_("mid")$ gives *$V < B_("mid") ≪ Q$* (so every numerator cofactor $≤ B_("mid")$ and denominator $b ≤ 3 V/4$ is coprime to $Q$ automatically).

*Deterministic primitivity and upper bound $|Omega| ≤ 32 V^2/p$ on Brown's prime-denominator strip.* Sample pairs $(a, b)$ in the exact strip $Omega$ of [5, Section 4.2]: $V/2 < b ≤ 3 V/4$, $p ∤ b$, $a = s b + p z$ ($s = r_f / Q mod p$), $M V / 16 ≤ r_f b - Q a ≤ M V / 8$ (sampled uniformly in $pp(n_b)$ time via Euclidean unranking, assigning equal mass $lambda$ to every point with $lambda |Omega| ≥ 1/2$). Filter to *$b$ prime* and $v := (r_f b - Q a)/p$ $U(P_ell)$-smooth, defining the deterministic set $cal(P) = cal(P)(Q, r_f) subset.eq Omega$. For every $(a, b) in Omega$, the inequalities $3 M < 4 Q ≤ 4 M$, $2 M < 4 r_f ≤ 3 M$, $2 V < 4 b ≤ 3 V$, and $M V ≤ 16(r_f b - Q a) ≤ 2 M V$ force (Lean: `FanPoisson.strip_forces_pos_lt_den`)
$
  16 Q a ≥ 16 r_f b - 2 M V > 4 M V - 2 M V = 2 M V > 0,
  quad
  16 Q a ≤ 16 r_f b - M V ≤ 12 M b - M V < 16 Q b,
$
so *$0 < a < b$* holds deterministically. Because $b$ is prime and $0 < a < b$, *$gcd(a, b) = 1$ holds identically for every point in $cal(P)$*, and distinct points $P_1 != P_2 in cal(P)$ automatically satisfy $Delta := a_1 b_2 - a_2 b_1 != 0$. Moreover, whenever $cal(P) != emptyset$, pick any primitive $w_1 = (a_1, b_1) in cal(P)$: its Euclidean length satisfies $V/2 < b_1 < norm(w_1)_2 < sqrt(2) b_1 < 2 V$, and it extends to a $ZZ$-basis $(w_1, w_2)$ of the index-$p$ congruence lattice $Lambda_p := {(a, b) in ZZ^2 : a ≡ s b mod p}$ ($|det(w_1, w_2)| = p$). Thus $Lambda_p$ decomposes into parallel lines $L_k = k w_2 + RR w_1$ spaced by $h_perp = p / norm(w_1)_2 > p / (2 V)$. Every point of $Omega$ lies inside $[0, 3 V/4]^2 subset.eq B(0, 2 V)$ (diameter $≤ 4 V$ and chord length inside $[0, 3 V/4]^2$ at most $(3 sqrt(2)/4) V < 1.07 V$). Hence at most $floor(4 V / h_perp) + 1 ≤ floor(8 V^2 / p) + 1$ lines meet $Omega$, and each line meets $[0, 3 V/4]^2$ in at most $floor(1.07 V / (V/2)) + 1 = 3$ points. Since $2 e_ell - P ≥ 0.9528 > 0 ==> p ≤ V^2$, `FanPoisson.strip_lattice_count_le` yields deterministically (even when $p > V$!)
$
  |Omega| ≤ 3 dot (floor(8 V^2 / p) + 1) ≤ (27 V^2) / p ≤ (32 V^2) / p.
$

*Proof of Theorem 2.*
1. *(Rational population at $q = 1$.)* In [5, Appendix B.1, pp. 31–33] with $q = 1$ (unmarked source box for fixed prime $p$), $X' = M V / (8 p)$, $U = {v in [X'/2, X'] : v " is " U(P_ell)"-smooth"}$, and $B_("den") = {b in (V/2, 3 V/4] : b " prime", b != p}$, the mean population is
   $
     m := (|U| dot |B_("den")|) / M
     asymp (rho_("rat") V^2) / (p ln V)
     = exp((2 e_ell - P - s_(R, ell) + o(1)) H)
     = exp((beta_("bud") + (P_(ell-1) - P) - s_(R, ell) + o(1)) H)
     ≥ exp(0.70 H),
   $
   defined directly from $|U|, |B_("den")|, M$ without invoking any lower bound on $|Omega|$. The large-sieve second moment over $(Q, r_f)$ [5, p. 33] has relative variance $≪ pp(n_b) rho_("rat")^(-1)(M / (X' V) + 1/M) ≪ pp(n_b)(1/m + 1/(rho_("rat") M)) ≪ exp(-0.69 H)$ (since $rho_("rat") M = exp(Omega(W))$). Chebyshev's inequality yields $Pr[(Q, r_f) " not good"] ≪ e^(-0.6 H) ≤ 1/16$, where a good address has $m/2 ≤ abs(cal(P)) ≤ 2 m$ (in particular $cal(P) != emptyset$, so $|Omega| ≤ 32 V^2/p$ holds deterministically on every good address).
2. *(Exact verification of single-point mean and Lemma B.7 in the sub-unit regime $mu_1 ≪ 1$.)* Condition on any fixed good address $(Q, r_f)$ and its deterministic prime-denominator point set $cal(P)$. For a single discrete-Gaussian polynomial $F_1$ sharing $(Q, r_f)$ (width $sigma_f = 2^(ceil(sqrt(n_b)))$), let $X_1 := sum_(P_0 in cal(P)) f_(P_0)(F_1(P_0))$ count $B_(2, ell)$-smooth algebraic values ($y := B_(2, ell) = U(b_(2, ell))$). Crucially, *neither* Brown's single-point mean [5, p. 44] *nor* Brown's Positive pair bound [5, Lemma B.7, pp. 42–43] ever requires $m c ≫ 1$ — both are *pointwise* bounds (for one fixed $P_0 in cal(P)$ and one fixed distinct pair $P_1 != P_2 in cal(P)$) that depend solely on:
   - *Lattice smoothing:* $sigma_f / V^2 = exp(Omega(sqrt(n_b)) - O(H)) ≫ e^(n_b^(1/2)/2)$ gives bivariate lattice Gaussian relative error $o(e^(-n_b^2))$ [5, p. 36];
   - *Progression room (Lemma B.3, [5, p. 37]):* For an auxiliary box at $q = 1$, Lemma B.3 requires $(15 delta_ell e_ell - 18 / delta_ell)/32 > 0 <==> delta_ell^2 e_ell > 6/5$, which holds with wide margin ($delta_ell^2 e_ell ≥ 1.94 > 1.20$) across all 17 steps (Lean: `ScheduleMargins.phase3_ladder_verified`);
   - *Pairwise interval guards in Lemma B.7 ([5, p. 43]):* Since $q = 1$, $t | k' = |Delta|$, $t theta.alt ≪ V^2$, $ln(2 X_P y t / L_I) = O(H) = O(ln y)$ (as $ln y = b_(2, ell) H asymp H$), $L_I / t ≫ sigma_f M V^(d_ell - 2) exp(-O(d_ell + ln n_b)) ≥ 2 y$ (as $d_ell ln V = delta_ell e_ell W ≫ H$), and $t_0 = e^(-pi n_b^2 / 2) = o(c_(P_1) c_(P_2) D^(-12 B_*))$ (as $c_(P_i) ≥ e^(-H)$ and $H = o(n_b^2)$).
   Hence Brown's single-point argument ($m_0 = h, K = 1$, [5, p. 44]) gives $EE[f_(P_0)(F_1(P_0)) | Q, r_f] = (1 + o(1)) c_(P_0)$ for every $P_0 in cal(P)$ (where all $c_(P_0) = exp((-s_(A, ell) - o(1)) H)$ have bounded pairwise ratio [5, p. 35]), giving
   $
     mu_1 := EE[X_1 | Q, r_f] = (1 + o(1)) sum_(P_0 in cal(P)) c_(P_0) = exp((-kappa_ell + Delta_ell(P) + o(1)) H),
   $
   where $Delta_ell(P) := (beta_("bud") - (s_(R, ell) + s_(A, ell) - kappa_ell)) + (P_(ell-1) - P)$. Across all 17 steps, `ScheduleMargins.phase3_ladder_verified` certifies $zeta_0 = 1/20000 ≤ Delta_ell(P) < kappa_ell / 2$ uniformly for all $P in (P_ell, P_(ell-1)]$, whence $mu_1 ≤ exp(-kappa_ell H / 2) ≤ exp(-0.057 H) -> 0$ exponentially fast. Applying Lemma B.7 directly to every distinct pair $P_1 != P_2 in cal(P)$ yields
   $
     EE[X_1^2 | Q, r_f]
     = sum_(P_0 in cal(P)) EE[f_(P_0) | Q, r_f] + sum_(P_1 != P_2 in cal(P)) EE[f_(P_1) f_(P_2) | Q, r_f]
     ≤ mu_1 + D^(O(1)) (sum_(P_0 in cal(P)) c_(P_0))^2
     = mu_1 + D^(O(1)) mu_1^2
     = (1 + o(1)) mu_1,
   $
   since $D^(O(1)) mu_1 -> 0$ exponentially. By Paley–Zygmund (Lean: `FanPoisson.paley_zygmund_sub_unit`),
   $
     p_1 := Pr(X_1 ≥ 1 | Q, r_f) ≥ mu_1^2 / EE[X_1^2 | Q, r_f] ≥ (1 - o(1)) mu_1 ≥ 1/2 mu_1.
   $
3. *(Chernoff, multiplicity cap, and dual hitting densities.)* Given $(Q, r_f)$, the $M_ell$ polynomials $F_1, dots.c, F_(M_ell)$ are independent, so $Y := sum_(j=1)^(M_ell) 1_(X_j ≥ 1)$ is Binomial($M_ell, p_1$) with mean $EE[Y | Q, r_f] = M_ell p_1 ≥ 1/2 M_ell mu_1 ≥ 1/2 e^(zeta_0 H)$. Multiplicative Chernoff gives $Pr(Y < 1/4 M_ell mu_1 | Q, r_f) ≤ exp(-1/8 EE[Y | Q, r_f]) ≤ exp(-1/16 e^(zeta_0 H))$. For each fixed $P_0 in cal(P)$, the events ${|F_j(P_0)| in cal(S)_(B_(2, ell))}$ ($1 ≤ j ≤ M_ell$) are independent of probability $c_(P_0) ≤ D^(O(1)) e^(-s_(A, ell) H)$, so $N_(P_0) := sum_(j=1)^(M_ell) 1_(|F_j(P_0)| in cal(S)_(B_(2, ell)))$ obeys at $K_0 = 10$:
   $
     Pr(N_(P_0) ≥ 10 | Q, r_f) ≤ binom(M_ell, 10) c_(P_0)^(10) ≤ (M_ell c_(P_0))^(10) ≤ exp(-10(s_(A, ell) - kappa_ell - o(1)) H).
   $
   Union-bounding over all $abs(cal(P)) ≤ 2 m ≤ exp((beta_("bud") + (P_(ell-1) - P_ell) - s_(R, ell) + o(1)) H)$ points — using $10(s_(A, ell) - kappa_ell) - (beta_("bud") + (P_(ell-1) - P_ell) - s_(R, ell)) ≥ 6.365 > 5$ across all 17 steps — gives $Pr(max_(P_0 in cal(P)) N_(P_0) ≥ 10 | Q, r_f) ≤ e^(-5 H)$. On both events, `FanPoisson.listSum_le_cap_mul_countPos` gives
   $
     10 dot abs(cal(H)) ≥ sum_(P_0 in cal(P)) N_(P_0) = sum_(j=1)^(M_ell) X_j ≥ Y ≥ 1/4 M_ell mu_1 ≥ 1/4 M_ell (1 - o(1)) c_0 abs(cal(P)),
   $
   where $cal(H) := {P_0 in cal(P) : N_(P_0) ≥ 1}$, with total single-base failure probability $≤ 1/16 + exp(-1/16 e^(zeta_0 H)) + e^(-5 H) ≤ 1/8$ (and *zero* probe collisions by Lemma 2.1(1)). Dividing $abs(cal(H)) ≥ (1/40) M_ell (1 - o(1)) c_0 abs(cal(P))$ separately by $|Omega| ≤ 32 V^2 / p$ (using $abs(cal(P)) ≥ m/2 ≫ (rho_("rat") V^2)/(p ln V)$, canceling $V^2/p$ identically!) and by $abs(cal(P))$ (canceling $abs(cal(P))$ identically!) yields both inequalities of Theorem 2(3) without ever invoking a lower bound on $|Omega|$.
4. *(Pool coverage and stream-bounded search, cf. [5, Lemma 5.2].)* Across the $n_b$ independent fan-bases in the pool, all $n_b$ bases fail for a fixed $p$ with probability $≤ 8^(-n_b)$, so the union bound over all $≤ exp(P_("mid") H)$ primes $p in (B_1, B_("mid")]$ is $≤ exp(P_("mid") H) dot 8^(-n_b) = exp(-Omega(L))$. At a covered prime $p$, let $pi_("raw")^(-1) := U(s_(R, ell) + s_(A, ell) - kappa_ell + zeta_1)$ and $pi_("alg,inv")^(-1) := U(s_(A, ell) - kappa_ell + zeta_1)$ ($zeta_1 = 1/20000$, $L_s = 2 n_b$). Because each raw unranking draw gives mass $lambda$ to every point with $lambda |Omega| ≥ 1/2$ and genus-2 extraction (Lemma C.1, $L_c = n_b$) misses a hit with probability $≤ 2^(-100 n_b) ≤ 1/2$:
   - Every raw draw wins with conditional probability $≥ (1/2) lambda abs(cal(H)) ≥ abs(cal(H))/(4 |Omega|) ≥ pi_("raw") / 8$ (using only $|Omega| ≤ 32 V^2/p$); thus `raw_cap` $= ceil(16 L_s / pi_("raw"))$ (rate $≤ 0.95280 < A_("col")$) has exhaustion probability $≤ (1 - pi_("raw")/8)^("raw_cap") ≤ e^(-2 L_s) ≤ 1/(32 dot 2^(n_b)(n_b + 1))$.
   - Conditional on $(a, b) in cal(P)$ (advancing the algebraic-invocation counter by $1$, costing $M_ell$ algebraic smoothness tests of rate $0$), $(a, b) in cal(H)$ with probability $abs(cal(H))/abs(cal(P)) ≥ pi_("alg,inv") / 4$ (independent of $|Omega|$!) and wins with conditional probability $≥ pi_("alg,inv") / 8$; thus `alg_inv_cap` $= ceil(16 L_s / pi_("alg,inv"))$ (total algebraic tests $M_ell dot "alg_inv_cap"$ at rate $≤ 0.856 < A_("col")$) has exhaustion probability $≤ (1 - pi_("alg,inv")/8)^("alg_inv_cap") ≤ e^(-2 L_s) ≤ 1/(32 dot 2^(n_b)(n_b + 1))$.
   By the stream-induction argument of [5, Lemma 5.2], the total exhaustion probability of a supplied Phase-3 request is at most $1/(16 dot 2^(n_b)(n_b + 1))$. #h(1fr)#box[$square$]

= Strictly scoped single-$N$ obstructions (Proof of Theorem 3)

== Proof of Theorem 3(1): Extremal minimax ceiling $gamma ≤ 1$ on $cal(C)_(D, k)$

In Anthropic's October 2026 ETH refutation [7], $N = K^2$ vertices of $K_N$ lie on a $K times K$ grid and each rectangle's diagonal swap decomposes as $"SWAP" = I - 2 S$, giving $e(K^2) ≤ rho_2 e(K) + O(1/K)$ and $e(N) = O((ln N)^(-gamma))$ ($theta = 1$). Extending to $D$-dimensional grids $N = product_(j=1)^D K_j$ ($K_j = N^(u_j)$, $sum u_j = 1$) where merging $k$ axes $S$ leaves size $N_S = N^(w_S)$ ($w_S := 1 - sum_(j in S) u_j$) yields the recursion $min_(|S|=k) (e(N_S) c_S) ≤ e(N)$, i.e., $min_(|S|=k) c_S / w_S^gamma ≤ 1$.

*Proof.* For any vector $c in cal(C)_(D, k)$ (so $avg_S(c_S) = 1 - k/D$), let $lambda := min_(|S|=k) c_S / w_S^gamma$. Then $c_S ≥ lambda w_S^gamma$ for every $S$; averaging over all $binom(D, k)$ subsets yields
$
  1 - k/D = 1 / binom(D, k) sum_(|S|=k) c_S ≥ lambda dot 1 / binom(D, k) sum_(|T|=k) w_T^gamma
  quad ==> quad
  lambda ≤ (1 - k/D) / (avg_T(w_T^gamma)).
$
Conversely, the balanced vector $c_S^* := (1 - k/D) w_S^gamma / avg_T(w_T^gamma)$ lies in $cal(C)_(D, k)$ and attains equality for every $S$, proving $sup_(c in cal(C)_(D, k)) min_(|S|=k) c_S / w_S^gamma = (1 - k/D) / avg_T(w_T^gamma)$. At $gamma = 1$, exact double counting (Lean: `GridConvexity.sum_kSubsets_weights`) gives $sum_(|T|=k) u_T = binom(D - 1, k - 1) sum_(j=1)^D u_j = binom(D, k)(k/D)$, so $avg_T(w_T) = 1 - k/D$ identically for every $(u_1, dots.c, u_D)$ and the supremum equals $1$. Because $0 < w_T < 1$ for every $T$, the function $gamma |-> w_T^gamma$ is strictly decreasing (Lean: `GridConvexity.rational_gamma_gt_one_strict`), so $avg_T(w_T^gamma) < 1 - k/D$ for all $gamma > 1$ (supremum $> 1$) and $avg_T(w_T^gamma) ≥ 1 - k/D$ for all $gamma ≤ 1$ (supremum $≤ 1$).

*Quantifier and model boundary.* Notice the essential distinction between the extremal guarantee over $cal(C)_(D, k)$ (or any decomposition containing a balanced summand $c_S(alpha_0) ≥ c_S^*$) and an individual unbalanced vector: at $D = 2, k = 1, u_1 = u_2 = 1/2, gamma = 2$, the unbalanced vector $(c_1, c_2) = (1/4, 3/4) in cal(C)_(2, 1)$ obeys $min(c_1/(1/2)^2, c_2/(1/2)^2) = min(1, 3) = 1$ (Lean: `GridConvexity.unbalanced_vs_balanced_gamma2`), whereas $(1/2, 1/2)$ gives $2 > 1$. Determining which unbalanced cost profiles are realizable by actual signed tensor decompositions (beyond concrete rank-conserving identities such as the 3-cube $T_("diag") = I_("ax3") - 2 S_1 I_2 - 2 I_1 S_2 + 4 S_1 S_2$ checked on all 256 states) is a separate question; Theorem 3(1) proves the sharp extremal barrier over $cal(C)_(D, k)$ and balanced summands. #h(1fr)#box[$square$]

== Proof of Theorem 3(2): Sublinear-degree Resultant–Entropy $k = 2$ floor and linear-degree limitation

*Proof.* Let $f_1, f_2 in ZZ[X]$ be coprime of degrees $d_1, d_2 ≥ 1$ and log-heights $h_i = ln norm(f_i)_infinity ≥ 0$ with $N | Res(f_1, f_2) != 0$. The $(d_1 + d_2) times (d_1 + d_2)$ Sylvester matrix has $d_2$ rows of Euclidean norm $≤ sqrt(d_1 + 1) e^(h_1)$ and $d_1$ rows of Euclidean norm $≤ sqrt(d_2 + 1) e^(h_2)$. Hadamard's inequality therefore gives the *exact* inequality
$
  L ≤ ln |Res(f_1, f_2)| ≤ d_2 h_1 + d_1 h_2 + (d_2 / 2) ln(d_1 + 1) + (d_1 / 2) ln(d_2 + 1),
$
proving the first claim. Now fix any sublinear degree envelope $D_("max")(L) = o(L / ln L)$ and let $epsilon > 0$ be fixed. If $d_2 h_1 + d_1 h_2 ≥ 2 L$, then $(d_1 + d_2 + 1)(h_1 + h_2) ≥ d_2 h_1 + d_1 h_2 ≥ 2 L$ holds immediately. Otherwise $d_2 h_1 + d_1 h_2 < 2 L$, so for all $d_1 + d_2 ≤ D_("max")(L)$ we have $ln |Res(f_1, f_2)| ≤ 2 L + (D_("max")(L)/2) ln(D_("max")(L) + 1) = (2 + o(1)) L ≤ 3 L$. By Wigert's divisor bound, every nonzero integer $R$ with $|R| ≤ e^(3 L)$ has at most $exp((3 ln 2 + o(1)) L / ln L) = exp(o(L))$ divisors in $[2^(n_b - 1), 2^(n_b))$. On the other hand, for each fixed integer tuple $(d_1, d_2, H_1, H_2)$ with $d_1 + d_2 ≤ D_("max")(L)$ and $H_i = ceil(h_i) ≤ 2 L$, the number of integer polynomial pairs with $norm(f_i)_infinity ≤ e^(H_i)$ is at most
$
  (2 e^(H_1) + 1)^(d_1 + 1) (2 e^(H_2) + 1)^(d_2 + 1)
  ≤ exp((d_1 + 1)(h_1 + 1 + ln 3) + (d_2 + 1)(h_2 + 1 + ln 3))
$
(since $2 e^(H_i) + 1 ≤ 3 e^(H_i) ≤ 3 e^(h_i + 1)$). Summing over all $≤ D_("max")(L)^2 (2 L + 1)^2 = exp(o(L))$ tuples with $(d_1 + 1) h_1 + (d_2 + 1) h_2 + (d_1 + d_2 + 2)(1 + ln 3) ≤ (1 - epsilon) L$, the total number of integers $N in [2^(n_b - 1), 2^(n_b))$ divisible by any resulting nonzero resultant is at most $exp((1 - epsilon + o(1)) L) = o(2^(n_b - 1))$. Thus a $1 - o(1)$ fraction of $N in [2^(n_b - 1), 2^(n_b))$ satisfies both exact inequalities for every pair with $d_1 + d_2 ≤ D_("max")(L)$, and adding them (Lean: `ResultantEntropy.resultant_entropy_k2_with_errors`) yields $(d_1 + d_2 + 1)(h_1 + h_2) ≥ (2 - o(1)) L$.

*Failure at linear degree (base-$3$ ternary construction).* Write any $N ≥ 3$ in base $3$: $N = sum_(i=0)^(m) b_i 3^i$ ($b_i in {0, 1, 2}$, $m = floor(log_3 N) = L / ln 3 + O(1)$), and put $f_1(X) = X - 3$ ($d_1 = 1, h_1 = ln 3$) and $f_2(X) = sum_(i=0)^(m) b_i X^i$ ($d_2 = m, h_2 ≤ ln 2$). Then $gcd(f_1, f_2) = 1$, $Res(f_1, f_2) = f_2(3) = N$, and
$
  (d_1 + d_2 + 1)(h_1 + h_2) ≤ (m + 2)(ln 3 + ln 2) = (1 + (ln 2)/(ln 3)) L + O(1) approx 1.6309 L < 2 L.
$
Here both the Sylvester error $(d_2/2) ln 2 = Theta(L)$ and the counting error $(d_2 + 1) ln 3 = Theta(L)$ are linear in $L$, confirming that a sublinear degree restriction cannot be dropped (while leaving open whether the logarithmic factor in $o(L / ln L)$ can be tightened; every $L_N[1/3]$ NFS polynomial family satisfies $d_1 + d_2 = Theta((L / ln L)^(1/3)) ≪ L / ln L$). #h(1fr)#box[$square$]

== Proof of Theorem 3(3): Finite Hildebrand–Tenenbaum LSH and expected centered cosine collapse

*Proof.* (a) Let $ln X = Theta(W)$, $ln B = beta H$, $u = (ln X)/(ln B) asymp D^(1/3)$, and let $Q$ be any $B$-smooth integer with $2 ≤ Q ≤ B^(O(1))$ (so $ln Q = O(H) = o(ln X)$ and $B ≥ (ln X)^2$). By Hildebrand and Tenenbaum [9, Theorem 3 (1986) and Corollary 1.7 (1993)], uniformly in this range,
$
  p_1(Q) = (Psi(X/Q, B)) / (Psi(X, B)) = Q^(-sigma(X, B)) (1 + O((ln Q)/(ln X) + (ln(u + 1))/(ln B))),
$
where the saddle point satisfies $sigma(X, B) = 1 - x_s / (ln B) + O(1/(ln B))$ with $(e^(x_s) - 1)/x_s = u$, hence $x_s = ln(u ln u) + O(1)$. Meanwhile $p_2(Q) = floor(X/Q)/floor(X) = Q^(-1)(1 + O(Q/X))$. Taking negative logarithms and dividing by $ln(1/p_2(Q)) = ln Q + O(Q/X)$ gives
$
  (ln(1/p_1(Q))) / (ln(1/p_2(Q))) = sigma(X, B) + O(1/(ln X) + (ln(u + 1))/(ln Q dot ln B)).
$
Thus uniformly over all $2 ≤ Q ≤ B^(O(1))$ we have $1 - (ln(1/p_1(Q)))/(ln(1/p_2(Q))) = O((ln(u + 1))/(beta H)) -> 0$, and whenever $ln Q -> infinity$ (the non-degenerate LSH regime where $p_2(Q) = Q^(-1) -> 0$) the error $O((ln(u + 1))/(ln Q dot ln B))$ is $o((ln u)/(ln B))$, giving the refined asymptotic $1 - ((1 + o(1)) ln(u ln u))/(beta H) -> 1$. In the Indyk–Motwani LSH complexity model over $A = exp(alpha H)$ queries, $A^(1 - rho_("LSH")) = exp(O((alpha/beta) ln(u + 1))) = pp(ln N)$ for every $2 ≤ Q ≤ B^(O(1))$. (Extending this smooth-integer statistic to GNFS polynomial values $F(a, b)$ requires the standard modeling hypothesis that the prime-divisibility distribution of $B$-smooth values of $F(a, b)$ agrees with that of $B$-smooth integers of size $X$.)

(b) In the independent-prime saddle-point product model ($tilde(q)_p = p^(-sigma)$ on smooth points vs. $q_p = p^(-1)$ on background for $p ≤ B$), the expected normalized inner product of centered residue indicators $(e_(a mod p) - p^(-1) bold(1))$ with nonnegative prime weights $w_p ≥ 0$ equals $overline(rho)_(cos)(w) = (sum_(p ≤ B) w_p^2(p^(-sigma) - p^(-1))) / (sum_(p ≤ B) w_p^2(1 - p^(-1)))$. For each prime $p ≥ 2$, the ratio $(p^(-sigma) - p^(-1))/(1 - p^(-1)) = (p^(1 - sigma) - 1)/(p - 1)$ is maximized at $p = 2$ by strict concavity of $t |-> t^(1 - sigma)$ (Lean: `ResultantEntropy.prime2_cosine_dominates_all_p`), so weighted averaging (Lean: `ResultantEntropy.weighted_average_ceiling`) gives $overline(rho)_(cos)(w) ≤ 2^(1 - sigma) - 1 = O((ln u)/(ln B)) -> 0$. #h(1fr)#box[$square$]

= Dependencies, proof status, and Lean 4.37.0 verification scope

== Analytic dependencies and proof status

#block(breakable:false)[
#set text(size:9.15pt)
#set par(justify:false,leading:.45em)
#table(columns:(1.45fr, 3.05fr), align:left, inset:4.5pt,
 table.header(
   table.cell(fill:pale)[*Component*],
   table.cell(fill:pale)[*Proof status and exact external dependencies*]
 ),
 [Lemma 2.1 (Scaled probes, § 2.1)],[*Proved in full here* from Cureton–Thorner's unconditional Dedekind zero-free region $Re s > 31/32$ [11] and [5, Lemma D.1, Proposition D.2] at $x = 2^(T^8)$ (scales simultaneously to $M_("tot") ≤ exp(0.147 H)$ fields at rate $0$ per field without $d!$, with deterministic absence of probe collisions).],
 [Phase 1–3 schedules & margins (§§ 2.2–2.4)],[*Proved in full here* and machine-checked in exact integer arithmetic in `ScheduleMargins.lean` (strict $2 kappa > 1$, strict $delta_u = 1.43 > 2 x$, exact $1.415$ elliptic constant, $K = 12$ window clearance, complete 13-box Phase-2 trajectory, and complete 17-step Phase-3 ladder).],
 [Theorem 2 (Poisson collapse, § 3)],[*Proved in full here* on Brown's prime-denominator strip (Lean: `FanPoisson.strip_forces_pos_lt_den`, `strip_lattice_count_le` giving $|Omega| ≤ 32 V^2/p$) by importing [5, Appendix B.1] at $q = 1$, [5, Lemma B.3], [5, p. 44] single-point mean, and [5, Lemma B.7] (verified directly in the $mu_1 ≪ 1$ regime), plus [5, Lemma 5.2] stream exhaustion.],
 [Theorem 1 (Expected time $1.9060$, § 2.5)],[*Proved here* from Lemma 2.1, Theorem 2, `ScheduleMargins.lean`, `FanPoisson.lean` (triangular pivots + parity column), and the five-stage conditioning hierarchy + stopped-trial renewal, relative to (H1)–(H3) (in particular [5, Lemmas 3.1, 3.2, 5.2–5.8, B.8, C.1, E.1, Appendix E.3] in the RAM/streamed bit model).],
 [Theorem 3(1)–(3) (Obstructions, § 4)],[*Self-contained & unconditional* (Theorem 3(3)(a) imports Hildebrand–Tenenbaum [9]); exact model boundaries and linear-degree / unbalanced-profile examples (`(1/4, 3/4)` at $gamma = 2$, base-$3$ ternary polynomials at $d_2 = Theta(L)$) stated explicitly.],
)
]

== Scope of the Lean 4.37.0 checks and numerical verification

Four standalone `Std`-only Lean 4.37.0 modules (`ScheduleMargins.lean`, `FanPoisson.lean`, `GridConvexity.lean`, `ResultantEntropy.lean`) certify *32* finite declarations without Mathlib and without axioms beyond subsets of `propext`, `Classical.choice`, and `Quot.sound`, replayed independently by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`.

#block(breakable:false)[
#set text(size:9.1pt)
#set par(justify:false,leading:.44em)
#table(columns:(1.35fr,0.5fr,3.0fr,1.15fr),align:(left,right,left,left),inset:4.4pt,
 table.header(table.cell(fill:pale)[*Module*],table.cell(fill:pale)[*Checks*],table.cell(fill:pale)[*Formally certified finite statements*],table.cell(fill:pale)[*Paper ref.*]),
 [`ScheduleMargins.lean`],[13],[Strict cube bound $(1906/1000)^3 < 64/9$, Brown height guards ($2 kappa > 1$, $delta_u = 1.43 > 2 x$), all 10 main-field margins with explicit $zeta_("main") = 10^(-4)$ & exact $1.415$ constant, $K = 12$ window-level clearance (`main_windows_clear`), complete 13-box Phase-2 finite trajectory + slope $< 1/2$ + unclamped $T_("raw")(A) < A$ (`phase2_trajectory_verified`), and complete 17-step Phase-3 ladder (`phase3_ladder_verified`)],[Thm. 1, §§ 2.2–2.4],
 [`FanPoisson.lean`],[8],[Sub-unit Paley–Zygmund (`paley_zygmund_sub_unit`), multiplicity-cap counting (`listSum_le_cap_mul_countPos`, `countPos_le_listSum`), sum-of-squares domination (`listSumSq_le_sq_listSum`), triangular pivot peeling (`triangular_pivot_unique_nonzero`), prime-denominator strip $0 < a < b$ (`strip_forces_pos_lt_den`), parity-column nonempty even private support (`nonempty_even_private_support`), and raw-strip lattice upper bound $|Omega| ≤ 32 V^2/p$ (`strip_lattice_count_le`)],[Thm. 1–2, §§ 2.5, 3],
 [`GridConvexity.lean`],[6],[Exact $k$-subset cardinality & double-counting identity (`sum_kSubsets_weights`), strict integer & rational power convexity (`strict_power_lt_linear`, `rational_gamma_gt_one_strict`), 2D `SWAP = I - 2S`, and unbalanced `(1/4, 3/4)` vs. balanced `(1/2, 1/2)` witness at $gamma = 2$ (`unbalanced_vs_balanced_gamma2`)],[Thm. 3(1), § 4.1],
 [`ResultantEntropy.lean`],[5],[Non-asymptotic Resultant–Entropy inequality with explicit error terms (`resultant_entropy_k2_with_errors`, `resultant_entropy_k2_floor`), weighted-average ceiling (`weighted_average_ceiling`), power superadditivity (`pow_superadditive_step`), and prime-2 cosine maximality (`prime2_cosine_dominates_all_p`)],[Thm. 3(2)–(3), §§ 4.2–4.3],
)]

*What remains outside Lean.* The Lean supplement verifies *only* the 32 finite algebraic, combinatorial, and rational schedule theorems tabulated above; it is *not* a formal proof of Theorem 1. In particular, RH/GRH, Cureton–Thorner's Dedekind zero-free region [11], the continuous/analytic smoothness and Gaussian lattice lemmas imported from [5, Appendices B, C, D, E], Chernoff/Markov probability arguments, and Turing-machine/RAM bit-cost accounting remain outside Lean and rely on mathematical peer review. Reproducible exact rational and numerical sanity checks are supplied in `belowgnfs_check.py`.

= References

*1.* J. P. Buhler, H. W. Lenstra, Jr., and C. Pomerance. _Factoring integers with the number field sieve_. Lecture Notes in Mathematics 1554, Springer (1993), 50–94.

*2.* D. Coppersmith. _Modifications to the number field sieve_. Journal of Cryptology 6 (1993), 169–180.

*3.* The KeyBreak Cryptanalysis Agent. _Provable integer factorization via multilevel descent: approaching heuristic bounds_. Preprint (26 November 2026), 144 pp.

*4.* Sulmone and Astra. #link("https://hexagonmath.org/2611.01427v1")[Factoring every integer $N ≥ 2$ in expected randomized bit time $L_(N)[1/3, 1.9431417]$ assuming RH, GRH for Dirichlet $L$-functions and the corrected KeyBreak estimates]. Hexagon preprint `2611.01427v1` (30 November 2026).

*5.* A. A. Brown. #link("https://hexagonmath.org/2612.02791v1")[Complete integer factorisation at the heuristic number field sieve constant $L_(N)[1/3, (64/9)^(1/3)]$ — an extension of KeyBreak's multilevel descent with a Lean 4 formalisation]. Hexagon preprint `2612.02791v1` (16 December 2026), 75 pp., Lean 4.36.0.

*6.* Google DeepMind. _Fan factories: multiple number fields in factorization factories and batch NFS_. Working paper (5 November 2026).

*7.* Anthropic / Claude. #link("https://hexagonmath.org/2610.00577v1")[A $2^(o(n))$ time algorithm for 3-SAT]. Hexagon preprint `2610.00577v1` (26 October 2026), with Lean 4 formalization at `github.com/anthropics/formal-math/tree/main/eth`.

*8.* O. Robinson. #link("https://eprint.iacr.org/2026/3085")[An index-based number field sieve for integer factorization]. IACR Cryptology ePrint Archive, Report 2026/3085 (December 2026).

*9.* A. Hildebrand and G. Tenenbaum. _On integers free of large prime factors_. Trans. AMS 296 (1986), 265–290, Theorem 3; and _Integers without large prime factors_, J. Théor. Nombres Bordeaux 5 (1993), 411–484, Corollary 1.7.

*10.* A. Korb (project curator). #link("https://hexagonmath.org/2612.05514v1")[Effective unconditional deterministic $L_(N)[1/3]$ integer factorization beyond the arithmetic mean: truncated Heath-Brown splitting, Xun–Zuckerman extraction, and exact RTS constant floors]. _Faktorisierung 1_, Preprint VIII (`hexagon:2612.05514v1`, 21 December 2026), 27 pp.

*11.* D. Cureton and J. Thorner. #link("https://hexagonmath.org/pdf/2610.00200v2")[A quasi-Riemann hypothesis for Dedekind zeta functions]. Hexagon preprint `2610.00200v2` (2026); Lean formalization `AxiomMath/DedekindZetaZeroFree`.
