// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Complete integer factorization strictly below the heuristic GNFS constant (64/9)^(1/3) under RH and Dirichlet GRH: two-tier multi-field OneNorm cascade, independent-fan Poisson collapse, and universal grid-contraction obstructions", keywords: ("integer factorization", "number field sieve", "OneNorm", "multi-field", "GRH", "Poisson concentration", "grid contraction", "preprint"), date: datetime(year: 2026,month:12,day:19))
  set page(paper: "a4", margin: (left:24mm,right:24mm,top:25mm,bottom:23mm),
    header: [
      #set text(size:8.7pt, fill:muted)
      #text(fill:accent,weight:"bold",tracking:.75pt)[FAKTORISIERUNG 1   /   #"IX"]
      #h(1fr) #"Complete factorization strictly below (64/9)^(1/3) under RH and GRH"
      #v(-.35em)#line(length:100%,stroke:.5pt+rgb("#97b6b1"))
    ],
    footer: [
      #line(length:100%,stroke:.45pt+rgb("#a6bbb9"))#v(-.45em)
      #set text(size:8.5pt, fill:muted)
      #link("https://github.com/arturkorb3/faktorisierung-1")[arturkorb3 (Artur Korb) · research preprint] #h(1fr) 19 December 2026  #h(10pt) #text(fill:accent, weight:"bold")[ #context counter(page).display("1 / 1",both:true)]
    ])
  set text(font:"Libertinus Serif", lang: "en", size:10.85pt, fill:ink, hyphenate:true)
  set par(justify:true, leading:.66em, spacing:.66em)
  set heading(numbering:"1.1")
  show heading.where(level:1): set text(13.8pt, weight:"bold", fill:accent)
  show heading.where(level:2): set text(11.8pt, weight:"bold", fill:ink)
  show heading.where(level:3): set text(11.05pt, weight:"bold", fill:ink)
  show heading: set block(above:1.3em, below:.7em, sticky:true)
  show link: set text(fill:accent)
  show math.equation: set text(font:"New Computer Modern Math", size:0.96em)
  show math.equation.where(block: false): set math.frac(style: "horizontal")
  show math.equation.where(block:true): set block(above: .70em, below: .70em)
  show raw.where(block: false): it => {
    text(font: "DejaVu Sans Mono", size: .88em,
      it.text.replace(".", "." + sym.zws).replace("_", "_" + sym.zws).replace("/", "/" + sym.zws))
  }
  set table(stroke:(x:.0pt, y:.45pt + pale), inset:4.8pt)
  set list(indent:1em, body-indent:.55em, spacing:.52em)
  set enum(indent:1em, body-indent:.55em, spacing:.52em)
  body
}
#let paper(title,abstract) = {
  v(.15em)
  text(size:9pt,weight:"bold",tracking:1.25pt,fill:accent)[PREPRINT IX   /   EARLY WORKING DRAFT  1.0]
  v(.55em)
  block(above:0pt,below:10pt,[
    #set par(justify:false,leading:.4em)
    #text(size:19.2pt,weight:"bold",hyphenate:false)[#title]
  ])
  text(size:10pt,fill:muted)[Project curator: #link("https://github.com/arturkorb3")[arturkorb3 (Artur Korb)]  #h(8pt) · #h(8pt) AI-assisted mathematics  #h(8pt) · #h(8pt) Not peer reviewed]
  v(.75em)
  block(fill:rgb("#f1f6f5"),stroke:(left:1.6pt+accent),inset:(x:11pt,y:9pt),width:100%)[
    #set text(10.55pt)
    #set par(leading:.54em)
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

#paper([Complete integer factorization strictly below the heuristic GNFS constant $(64/9)^(1/3)$ under RH and Dirichlet GRH: two-tier multi-field `OneNorm` cascade, independent-fan Poisson collapse, and universal grid-contraction obstructions], [
In December 2026, Brown (`OneNorm`) proved under the Riemann hypothesis and Dirichlet GRH that every integer $N ≥ 2$ can be completely factored in expected randomized bit time $L_(N)[1/3, (64/9)^(1/3)]$ ($(64/9)^(1/3) approx 1.922999$), matching the 1993 Buhler–Lenstra–Pomerance heuristic constant of the General Number Field Sieve (GNFS). We show how to push the provable expected bit complexity *strictly below $(64/9)^(1/3)$* in the standard random-access bit model (and streamed linear-stack model) by replacing `OneNorm`'s single-tier auxiliary descent with a *two-tier multi-field cascade*: (i) increasing `OneNorm`'s main-branch screens from $K = 5$ to $K = 12$ lowers the main-descent rate to $1.8757$; (ii) a single high auxiliary field $K_("hi")$ descends rational correction primes from $B_R = U(1024)$ to an intermediate threshold $B_("mid") = U(P_("mid"))$ with terminal rate $c_("hi") < A_("col")$; and (iii) a constant-depth ($L = 16$) *pure-rational Coppersmith fan* of $M_ell = exp(kappa_ell H)$ conditionally independent discrete-Gaussian fields sharing each rational address $(Q, r_f)$ descends primes from $B_("mid")$ to $B_1 = exp(A_("col") H)$ with *zero algebraic children*. Although each individual fan field has exponentially small expected hit count $mu_1 = exp((-kappa_ell + Delta_ell(P) + o(1)) H) ≪ 1$ (uniformly over $P := (ln p)/H in (P_ell, P_(ell-1)]$), `OneNorm`'s existing positive pair bound (`Lemma B.5`, applied to primitive pairs $(a, b)$) implies $Pr(X_1 ≥ 1 | Q, r_f) ≥ (1 - o(1)) mu_1$ via Paley–Zygmund; conditional independence across the $M_ell$ fields, Chernoff concentration around $M_ell mu_1 ≥ e^(zeta_0 H)$ ($zeta_0 = 1/20000$), and a uniform multiplicity cap $max_P N_P ≤ 10$ cancel the raw box size $|Omega| = O(V^2/p)$ identically in $P$ and yield exponentially small per-base failure probability $exp(-1/16 e^(zeta_0 H)) + e^(-5 H)$ and search rate $≤ 0.95233 < A_("col")$. An explicit rational schedule at $A_("col") = 1905/2000$ ($2 A_("col") = 1.9050 < 1.9230$, with exact limiting threshold $c_("TT")^* = 1.90381358$, within $0.00193$ of Coppersmith's heuristic $1.901884$) satisfies all ten `OneNorm` inequalities, all sixteen Phase-3 steps, 3-block upper-triangular pivot independence, and RAM probe/square-root budgets. Complementing this upper bound, we prove three unconditional structural obstructions explaining why classical single-$N$ factoring cannot readily fall far below $1.9019$: a universal $gamma ≤ 1$ convexity ceiling for all rank-conserving $D$-dimensional signed grid clique contractions (beyond Anthropic's October 2026 ETH refutation), a one-line Resultant–Entropy $k = 2$ floor for arbitrary degree pairs $(d_1, d_2)$, and a saddle-point LSH/cosine collapse ($rho_("LSH") = sigma -> 1$, $rho_(cos) ≤ 2^(1 - sigma) - 1 -> 0$). Twenty-nine finite algebraic, combinatorial, and exact rational schedule theorems across four standalone modules are formally certified in Lean 4.37.0 using only `Std`. This is an early, unrefereed working draft; no priority claim is made.
])

= Introduction and main results

Write $L := ln N$, $lambda := ln L$, $D := L / lambda$, $H := D^(1/3) lambda = L^(1/3)(ln L)^(2/3)$, $W := D^(2/3) lambda = L^(2/3)(ln L)^(1/3)$, $n_b := floor(log_2 N) + 1$, and $L_(N)[alpha, c] := exp((c + o(1)) L^alpha (ln L)^(1 - alpha))$. Since Buhler, Lenstra, and Pomerance [1] (1993), the benchmark leading constant of classical integer factorization has been the heuristic GNFS constant
$
  c_("GNFS") := (64/9)^(1/3) approx 1.92299943,
$
refined heuristically by Coppersmith's Multiple Number Field Sieve (MNFS) [2] to
$
  c_("MNFS") := 1/3 (92 + 26 sqrt(13))^(1/3) approx 1.90188361.
$
In late 2026, multilevel descent broke the three-decade gap between heuristic and rigorous $L_(N)[1/3]$ complexity: KeyBreak [3] reached $L_(N)[1/3, 2.97]$ under Dirichlet GRH, Sulmone and Astra [4] tightened the verified-divisor descent to $1.94314$ (while arguing that the two-completion private-row model cannot reach $≤ 1.923$), and Brown's `OneNorm` [5] (16 December 2026, Lean 4.36.0) reduced each private sample to a *single* public ideal norm in $Pic(ZZ[sqrt(-3 N)])$ and matched the exact BLP heuristic constant $L_(N)[1/3, (64/9)^(1/3)]$ under RH and Dirichlet GRH. Simultaneously, DeepMind's *Fan factories* [6] demonstrated how multi-field fans lower batch-NFS constants to $1.7929 -> 1.6386$ under smoothness heuristics, while Robinson's index-based NFS [8] sought one-sided norm reductions for special-form inputs.

Why did `OneNorm` stop exactly at $(64/9)^(1/3) = 2 b_*$ ($b_* := (8/9)^(1/3) approx 0.961500$)? In `OneNorm`'s auxiliary descent [5, Appendix A], a *single* auxiliary field $K_("aux")$ (degree $d_u = delta_u D^(1/3)$) eliminates every high rational correction prime $p in (B_A, B_R]$ ($B_R = U(1024)$) down to $B_A = U(A)$. At the terminal internal box $P = T = e = A$, requiring total rational and algebraic smoothness loss at most $A$ forces
$
  2 / (3 delta_u A) + delta_u / 3 ≤ A
  quad ==> quad
  min_(delta_u > 0) (2 / (3 delta_u A) + delta_u / 3) = 2 sqrt(2 / (9 A)) ≤ A
  quad <==> quad
  9 A^3 ≥ 8,
$
locking $A ≥ b_* = (8/9)^(1/3)$ and linear algebra plus auxiliary searches at $2 A ≥ (64/9)^(1/3)$.

== Statement of main theorems

*Analytic hypotheses.* Theorems 1 and 2 assume the Riemann hypothesis for $zeta(s)$ and the Generalized Riemann Hypothesis for primitive nonprincipal Dirichlet characters (the exact same analytic hypotheses as `OneNorm` [5]), importing the finite rational/algebraic counting and descent lemmas of [5, Appendices B–E] on their stated domains. Theorem 3 is *completely unconditional*.

*Theorem 1 (Two-tier multi-field `OneNorm` strictly below $(64/9)^(1/3)$).* _Assume RH and Dirichlet GRH, and work in the standard random-access bit complexity model (or linear-cost streamed stack model). There is a Las Vegas complete integer factorization algorithm returning the exact prime factorization of every $N ≥ 2$ almost surely (and sound on every halt) with expected bit complexity_
$
  EE[T_N] ≤ L_(N)[1/3, 1.9050]
  quad ("and for any fixed " epsilon > 0, quad L_(N)[1/3, c_("TT")^* + epsilon]),
$
_where $c_("TT")^* = 1.90381358 < (64/9)^(1/3) = 1.92299943$. Specifically, at the explicit rational column-rate schedule $A_("col") = 1905/2000 = 0.9525$ ($2 A_("col") = 1.9050$, satisfying $(1905/1000)^3 < 64/9$ with gap $0.1978$), all main-field, $12$-screen, Phase-2 ($P_("mid") = 1.025$, $delta_("hi") = 1.42$), and 16-step Phase-3 rational-fan inequalities hold with strictly positive rational margins._

*Theorem 2 (Independent-fan sub-unit Poisson collapse).* _Fix any level $ell in {1, dots.c, L}$ of Phase 3 with parent prime $p in (U(P_ell), U(P_(ell-1))]$, write $P := (ln p)/H in (P_ell, P_(ell-1)]$, and fix a good rational address $(Q, r_f)$ supplying $m = exp((2 e_ell - P - s_(R, ell) + o(1)) H)$ primitive $U(P_ell)$-smooth rational points $cal(P)(Q, r_f)$ (pairs $(a, b)$ with $gcd(a, b) = 1$, $b > 0$) inside the raw box $Omega$ of size $|Omega| asymp V^2 / p = exp((2 e_ell - P + o(1)) H)$. Let $F_1, dots.c, F_(M_ell)$ ($M_ell = exp(kappa_ell H)$) be conditionally independent discrete-Gaussian polynomials sharing $(Q, r_f)$, with single-field algebraic smoothness rate $s_(A, ell) > kappa_ell$, concentration excess $Delta_ell(P) := (beta_("bud") - (s_(R, ell) + s_(A, ell) - kappa_ell)) + (P_(ell-1) - P) ≥ zeta_0 := 1/20000$, and uniform sub-unit margin $Delta_ell(P) < kappa_ell / 2$, so that $mu_1 := EE[X_1 | Q, r_f] = exp((-kappa_ell + Delta_ell(P) + o(1)) H) ≤ exp(-kappa_ell H / 2) ≪ 1$. Then:_
1. _By `OneNorm`'s positive pair bound [5, Lemma B.5] on primitive pairs, $EE[X_1^2 | Q, r_f] ≤ mu_1 + D^(O(1)) mu_1^2 = (1 + o(1)) mu_1$, so Paley–Zygmund gives $Pr(X_1 ≥ 1 | Q, r_f) ≥ (1 - o(1)) mu_1 ≥ 1/2 mu_1$._
2. _Across the $M_ell$ independent fields, the winning-field count $Y := sum_(j=1)^(M_ell) 1_(X_j ≥ 1)$ satisfies $EE[Y | Q, r_f] ≥ 1/2 M_ell mu_1 ≥ 1/2 e^(zeta_0 H)$ and $Pr(Y < 1/4 M_ell mu_1 | Q, r_f) ≤ exp(-1/16 e^(zeta_0 H))$._
3. _With per-point multiplicity $N_P := sum_(j=1)^(M_ell) 1_(F_j (P) in cal(S)_(B_(2, ell)))$ and $K_0 = 10$ (using $s_(A, ell) - kappa_ell > 0.70$ and $|cal(P)| ≤ exp(0.73 H)$ across all 16 steps), $Pr(max_(P in cal(P)) N_P ≥ K_0 | Q, r_f) ≤ e^(-5 H)$, whence the set $cal(H) := {P in cal(P) : N_P ≥ 1}$ of *distinct winning primitive points* satisfies $|cal(H)| ≥ 1/(4 K_0) M_ell mu_1$ and hence (canceling $|Omega|$ and $P$ identically!)_
   $
     |cal(H)| / |Omega|
     &≥ 1 / (4 K_0) M_ell c_0 exp((-s_(R, ell) - o(1)) H) \
     &= exp((-(s_(R, ell) + s_(A, ell) - kappa_ell) - o(1)) H)
     ≥ exp(-0.95233 H)
   $
   _with failure probability $≤ e^(-1/16 e^(zeta_0 H)) + e^(-5 H)$._
4. _Across a pool of $n_b$ independent fan-bases $(Q^((r)), r_f^((r)))$ (requiring only failure probability $≤ 1/2$ per base for the rational event `(B.2)`), every prime $p in (B_1, B_("mid")]$ is simultaneously covered with failure probability $≤ exp(P_("mid") H) dot (2/3)^(n_b) = exp(-Omega(L))$, at per-prime raw-draw rate $s_(R, ell) + s_(A, ell) - kappa_ell ≤ 0.95233 < A_("col")$ and algebraic-test rate $s_(A, ell) ≤ 0.833 < A_("col")$._

*Theorem 3 (Unconditional single-$N$ obstructions against falling far below $1.9019$).* _Unconditionally (without RH or GRH):_
1. _*(Universal $gamma ≤ 1$ convexity ceiling for rank-conserving $D$-dimensional signed grid clique contractions.)* Let $D ≥ 2$, merge arity $1 ≤ k < D$, and $N = product_(j=1)^D K_j$ with arbitrary positive aspect ratios $u_j := (ln K_j)/(ln N)$ ($sum_(j=1)^D u_j = 1$). Under any signed multi-term tensor decomposition whose normalized $k$-axis merge bit costs $c_S (alpha)$ obey the rank-conservation average $binom(D, k)^(-1) sum_(|S|=k) c_S (alpha) ≥ 1 - k/D$ (matching single-axis identity pairings), the minimax recursion $min_(|S|=k) (e(N_S) c_S (alpha)) ≤ e(N)$ for $e(N) = (ln N)^(-gamma)$ has a solution if and only if $gamma ≤ 1$. Thus any rank-conserving grid-based successor to Anthropic's October 2026 ETH refutation [7] remains locked at $2^(Omega(s / log s))$ ($theta = 1$), leaving the $theta = 1/2$ Bit-Slice GNFS threshold [10] unreachable._
2. _*(Resultant–Entropy $k = 2$ floor.)* For any coprime two-sided polynomial pair $(f_1, f_2)$ of degrees $(d_1, d_2)$ and log-heights $(h_1, h_2)$ with $N | Res(f_1, f_2) != 0$, adding the Sylvester bound $d_2 h_1 + d_1 h_2 ≥ L - o(L)$ and the Kolmogorov entropy bound $(d_1 + 1) h_1 + (d_2 + 1) h_2 ≥ L - o(L)$ (holding for a $1 - o(1)$ fraction of $N in [2^(n_b - 1), 2^(n_b))$ even with an unbounded polynomial-selection oracle, after splitting off the trivial case $d_2 h_1 + d_1 h_2 ≥ 2 L$) forces $(d_1 + d_2 + 1)(h_1 + h_2) ≥ 2 L - o(L)$ ($k ≥ 2$)._
3. _*(Saddle-point LSH and cosine collapse.)* On the bipartite GNFS smoothness inner-product graph at the Hildebrand–Tenenbaum [9] saddle point $sigma = 1 - x / (ln B)$ ($(e^x - 1)/x = u$), every smooth-congruence LSH family has exact exponent $rho_("LSH") = sigma = 1 - (ln(u ln u) + o(1))/(beta H) -> 1$ (saving only $A^(1 - sigma) = pp(ln N)$, structurally identical to composite Special-$Q$), and every nonnegative prime weighting $w_p ≥ 0$ satisfies the centered cosine ceiling $rho_(cos)(w) ≤ 2^(1 - sigma) - 1 = O((ln u)/(ln B)) -> 0$._

*Scope boundary and model comparison.* Unlike Brown's `OneNorm` [5], which formalizes its full multitape transition count end-to-end in Lean 4.36.0, our Theorem 1 is a mathematical proof in the standard random-access bit complexity model (importing the finite analytical lemmas of [5, Appendices B–E] rather than re-formalizing them). On `OneNorm`'s ultra-conservative fourth-power local stack evaluator [5, Appendix F], computing character probes across $M_ell = exp(kappa_ell H)$ fan fields would incur rate $kappa_ell + 4 delta_ell / 3 approx 1.998$ instead of the standard RAM/streamed bit rate $kappa_ell + delta_ell / 3 approx 0.593 ≪ 1.905$; closing that pure stack-simulation gap requires linear-time probe streaming.

= Two-tier multi-field architecture (Proof of Theorem 1)

Fix the exact rational column-rate parameter $A_("col") := 1905/2000 = 0.9525$, so that $2 A_("col") = 1905/1000 = 1.9050$. Direct integer cross-multiplication certifies
$
  (1905/1000)^3 = 6913292625 / 1000000000 < 64/9 = 7.111111dots.c,
$
establishing $2 A_("col") < c_("GNFS")$ by a margin of $0.01800$. Let $B_1 := U(A_("col")) = exp((A_("col") + o(1)) H)$ be the rational factor-base cutoff and $B_R := U(1024)$ the main-field rational cutoff.

== Phase 1: Main field with $K = 12$ dyadic screens

We retain `OneNorm`'s private class-group sampling in $Pic(ZZ[sqrt(-3 N)])$ (`Lemma 3.1`: one public reduced ideal norm $a_i = N(J_i)$ per private slot, conditional split probability $≥ 1/2$ after arbitrary public selection of rows) and `OneNorm`'s main polynomial law, changing only the numerical main-branch schedule to:
$
  x = 41/50 = 0.82, quad
  delta = 17/20 = 0.85, quad
  alpha_("box") = 1001/2000, quad
  v_("box") = 1019/2000, quad
  theta_("hi") = 61/50 = 1.22, quad
  theta_("lo") = 81/25 = 3.24,
$
with $w = alpha_("box") + v_("box") = 101/100$, $u = alpha_("box") / theta_("hi") = 1001/2440$, $kappa_("main") = x / delta = 82/85$, and $eta_* = (1 + alpha_("box") / kappa_("main")) / delta^3$. To lower the private screening rate below $1.9050$, we refine `OneNorm`'s $K = 5$ dyadic windows to *$K = 12$* windows:
$
  t_j := j / 13, quad
  z_j := j^2 / sum_(r=1)^(12) r^2 = j^2 / 650, quad
  s_j = (x z_j) / (3 t_j^2) = (169 x) / 1950 = 6929 / 97500 approx 0.07107
  quad (1 ≤ j ≤ 12).
$
Because $K = 12$ is a fixed constant, `OneNorm`'s proof of Lemma 3.2 (five-window lower and upper counts) carries over verbatim with $S_i = i dot s_1$. All ten main-branch inequalities from [5, Appendices A–B] hold strictly (verified in exact rational arithmetic; see Section 5):
- *Vandermonde and mesh reserves:* $2 alpha_("box") - 2 u - u^2 = +0.01221 > 0$; $g_("mesh") = (15(eta_* + w A_("col") / delta) - 33/delta^3)/32 = +0.01059 > 0$.
- *Rational character savings:* $15/32 - (17 u + 15(1 - alpha_("box")))/(64 kappa_("main")) = +0.23444 > 0$ and $15/32 - (33 - 15 alpha_("box")) u / (64 kappa_("main")) = +0.29936 > 0$.
- *Low-box fixed-point, width gap, and energy:* $(theta_("lo") - w) A_("col") / delta - eta_* = +0.02578 > 0$, $w(1 - 1/theta_("lo")) A_("col") / delta - eta_* / theta_("lo") = +0.01916 > 0$, and $(2 w - 1) A_("col") / delta - theta_("lo")/3 - 1/(3 delta^2 R) = +0.06255 > 0$.
- *Main-branch total rate:* The $K = 12$ screens cost $max(12 s_1, max_(1 ≤ j ≤ 12)((13 - j) s_1 + sqrt(2/(3 x)) j/13)) = 0.9222$; high boxes cost $delta theta_("hi")/3 + sqrt(2 u / (3 x)) = 0.9232$; low boxes cost $delta theta_("lo")/3 + 1/(3 delta R) = 0.9184$. Multiplying by $exp(A_("col") H)$ launches gives total main-branch rate *$1.8757 < 1.9050$*, while the preliminary genus-2 LPP branch costs $2.001 / sqrt(3 x) = 1.2758 ≪ 1.9050$.

Phase 1 outputs $O(exp(A_("col") H))$ retained private rows whose high rational correction primes lie in $(B_1, B_R]$, totaling at most $n_b exp(A_("col") H) = exp((A_("col") + o(1)) H)$ distinct rational primes.

== Phase 2: High auxiliary field $K_("hi")$ from $B_R$ down to $B_("mid")$

Set the intermediate cutoff $P_("mid") := 1025/1000 = 1.025$, $B_("mid") := U(P_("mid"))$, and draw an independent auxiliary pool of $n_b$ fields $K_("hi")^((1)), dots.c, K_("hi")^((n_b))$ of degree parameter $delta_("hi") := 71/50 = 1.42$, with algebraic floor $B_A = U(A_("col"))$ and *rational* smoothness bound $B_("mid")$ (instead of $B_A$!).

Because the rational cofactor only needs to be $B_("mid")$-smooth, its smoothness loss drops to $s_(R, "hi") = 1 / (3 delta_("hi") P_("mid")) = 0.22901$. At an internal algebraic node $P ≥ A_("col")$ with box width $e = (P + c_("hi"))/2$, the terminal constraint $P = T = A_("col")$ becomes linear in $c_("hi")$:
$
  s_(R, "hi") + (1/delta_("hi") + delta_("hi") (A_("col") + c_("hi")) / 2) / (3 A_("col")) ≤ c_("hi")
  quad <==>quad
  c_("hi") (1 - delta_("hi") / (6 A_("col"))) ≥ 1/(3 delta_("hi")) (1/P_("mid") + 1/A_("col")) + delta_("hi")/6.
$
Solving yields $c_("hi") = 0.94757 < 0.9525 = A_("col")$ (strict positive margin $+0.00493$), with contraction slope $delta_("hi") / (6(c_("hi") - s_(R, "hi"))) = 0.3294 < 1/2$ and Lemma B.3 auxiliary mesh reserve $delta_("hi")^2 (A_("col") + c_("hi"))/2 = 1.9157 > 1.2$ (all certified in Section 5).

Applying `OneNorm`'s unmodified auxiliary descent [5, Proposition B.1] on $K_("hi")$, every prime $p in (B_("mid"), B_R]$ descends in $O(1)$ steps to algebraic primes $≤ B_A$ (in the matrix!) and at most $pp(n_b)$ rational primes in $(B_1, B_("mid")]$ (handed off to Phase 3). The column count contributed by the $n_b$-field pool is $n_b exp(A_("col") H) = exp((A_("col") + o(1)) H)$, and total Phase-2 work is $exp((A_("col") + c_("hi") + o(1)) H) < exp(1.9001 H) < exp(1.9050 H)$.

== Phase 3: Explicit 16-step pure-rational Coppersmith fan ($B_("mid") -> B_1$)

Every remaining rational prime $p in (B_1, B_("mid")]$ is descended to $B_1 = exp(A_("col") H)$ through a fixed, explicit *$L = 16$-step rational ladder*
$
  1.0250 = P_0 > P_1 > dots.c > P_(16) = 0.9525 = A_("col")
$
with box-budget parameter $beta_("bud") := 9524/10000 = 0.9524$ and strict concentration slack $zeta_0 := 1/20000 = 0.00005$. At each step $ell in {1, dots.c, 16}$ (covering primes $p in (U(P_ell), U(P_(ell-1))]$), we choose rational parameters $(b_(2, ell), kappa_ell, delta_ell)$ with $kappa_ell := A_("col") - b_(2, ell)$ and box width $e_ell := (P_(ell-1) + beta_("bud"))/2$, and pre-sample a pool of $n_b$ independent fan-bases $(Q^((r)), r_f^((r)))$, each equipped with $M_ell := U(kappa_ell)$ conditionally independent discrete-Gaussian polynomials $F_(ell, 1)^((r)), dots.c, F_(ell, M_ell)^((r))$ of degree $d_ell ~ delta_ell D^(1/3)$ sharing $(Q^((r)), r_f^((r)))$.

Crucially, at step $ell$ we require the algebraic value $F_(ell, j)^((r))(a, b)$ to be *directly $B_(2, ell) = U(b_(2, ell))$-smooth* (*zero algebraic children!*) while the rational cofactor $v = (a - b m) / p$ is $U(P_ell)$-smooth (producing only rational children $≤ U(P_ell)$). The two smoothness losses are
$
  s_(R, ell) = 1 / (3 delta_ell P_ell), quad
  s_(A, ell) = (1/delta_ell + delta_ell e_ell) / (3 b_(2, ell)).
$
Every one of the 16 steps satisfies all seven exact inequalities (certified in exact integer arithmetic in Section 5):
$
  P_ell < P_(ell-1), quad
  s_(A, ell) ≤ beta_("bud"), quad
  s_(R, ell) + s_(A, ell) - kappa_ell + zeta_0 ≤ beta_("bud"), \
  (beta_("bud") - (s_(R, ell) + s_(A, ell) - kappa_ell)) + (P_(ell-1) - P_ell) < kappa_ell / 2, \
  s_(A, ell) - kappa_ell > 7/10, quad
  delta_ell^2 e_ell > 6/5, quad
  kappa_ell + delta_ell / 3 < 2 A_("col").
$
In particular, across all 16 steps the concentration excess obeys $beta_("bud") - (s_(R, ell) + s_(A, ell) - kappa_ell) ≥ 0.000073 > zeta_0 = 0.000050$, the raw draw rate obeys $s_(R, ell) + s_(A, ell) - kappa_ell ≤ 0.952327 < A_("col") = 0.9525$, and $Delta_ell(P) / kappa_ell ≤ 0.0705 < 1/2$ uniformly for every $P in (P_ell, P_(ell-1)]$.

#block(breakable:false)[
#set text(size:9.3pt)
#set par(justify:false,leading:.45em)
#table(columns:(0.55fr,1.35fr,0.8fr,0.8fr,0.65fr,0.85fr,0.85fr,1.05fr),align:center,inset:4.2pt,
 table.header(table.cell(fill:pale)[*$ell$*],table.cell(fill:pale)[*$P_(ell-1) -> P_ell$*],table.cell(fill:pale)[*$b_(2, ell)$*],table.cell(fill:pale)[*$kappa_ell$*],table.cell(fill:pale)[*$delta_ell$*],table.cell(fill:pale)[*$s_(R, ell)$*],table.cell(fill:pale)[*$s_(A, ell)$*],table.cell(fill:pale)[*$s_R + s_A - kappa$*]),
 [1],[1.0250 $->$ 1.0233],[0.832],[0.1205],[1.35],[0.2413],[0.8315],[0.9523],
 [4],[1.0190 $->$ 1.0164],[0.832],[0.1205],[1.36],[0.2411],[0.8317],[0.9523],
 [8],[1.0062 $->$ 1.0018],[0.830],[0.1225],[1.37],[0.2429],[0.8320],[0.9523],
 [12],[0.9853 $->$ 0.9785],[0.828],[0.1245],[1.38],[0.2469],[0.8300],[0.9523],
 [16],[0.9543 $->$ 0.9525],[0.826],[0.1265],[1.40],[0.2500],[0.8269],[0.9503],
)
]
*(Selected rows of the 16-step ladder; all 16 consecutive steps are certified in exact integer arithmetic in Section 5.)*

== Global column count, triangular pivot independence, and bit-cost accounting

1. *Total columns:* Rational primes $≤ B_1$ contribute $exp(A_("col") H)$; main field and $K_("hi")$ pool contribute $(1 + n_b) exp(A_("col") H)$; all $L = 16$ Phase-3 levels contribute $16 n_b dot M_ell B_(2, ell) = 16 n_b exp((kappa_ell + b_(2, ell)) H) = 16 n_b exp(A_("col") H)$. Total columns $C_0 = O(n_b exp(A_("col") H)) = exp((A_("col") + o(1)) H)$, so `OneNorm`'s sparse marked Wiedemann solver [5, Lemma E.1] runs in $O(C_0^2 pp(n_b)) = exp((2 A_("col") + o(1)) H) = exp((1.9050 + o(1)) H)$.
2. *3-block upper-triangular pivot independence:* Order all auxiliary pivot rows and their corresponding non-factor-base columns into three consecutive blocks: (i) Phase-2 rational pivots $p in (B_("mid"), B_R]$ ordered by decreasing $p$ (each introduces only algebraic primes in $K_("hi")$ and strictly smaller rational primes $p' < p$); (ii) Phase-2 internal algebraic pivots $frak(q)$ of $K_("hi")$ with $N(frak(q)) > B_A$ ordered by decreasing norm $N(frak(q))$ (each introduces only strictly smaller algebraic ideals in $K_("hi")$ and rational primes $≤ B_("mid")$); and (iii) Phase-3 rational pivots $p in (B_1, B_("mid")]$ ordered by decreasing $p$ (each introduces zero algebraic children outside the factor base and only strictly smaller rational primes $p' < p$). In this 3-block ordering, the pivot submatrix is strictly upper-triangular with `1`s on the diagonal. Hence the pivot rows are linearly independent over $FF_2$, and every nonzero kernel dependence contains at least one private row, preserving `OneNorm`'s private switch (`Lemma 3.1`) untouched.
3. *Search, probe, and square-root rates:* Since $L = 16$ is constant, each prime $p in (B_1, B_("mid")]$ expands into at most $O(n_b^(16)) = pp(n_b)$ Phase-3 requests (rate $0$). By Theorem 2 below, each request succeeds in $exp((s_(R, ell) + s_(A, ell) - kappa_ell + o(1)) H) ≤ exp(A_("col") H)$ raw draws and $exp((s_(A, ell) + o(1)) H) ≤ exp(0.833 H)$ algebraic smoothness tests (each tested via genus-2 LPP in rate $0$ since $ln B_(2, ell) = O(H)$). Over $exp((A_("col") + o(1)) H)$ primes, Phase-3 search costs $≤ exp(2 A_("col") H)$. In the standard RAM bit model, drawing quadratic-character probes across $M_ell$ fan fields of degree $d_ell ~ delta_ell D^(1/3)$ costs $M_ell dot O((d_ell)! pp(n_b)) = exp((kappa_ell + delta_ell / 3 + o(1)) H) ≤ exp(0.5932 H) ≪ exp(1.9050 H)$. Finally, if the selected kernel dependency uses $L_j$ occurrences in field $j$, then $sum_j L_j ≤ exp((A_("col") + o(1)) H)$, so Hensel binary square-root reconstruction [5, Section E.3] costs $sum_j O(L_j^2 pp(n_b)) ≤ O((sum_j L_j)^2 pp(n_b)) = exp((2 A_("col") + o(1)) H)$. Bisection over $A_("col")$ with $zeta -> 0^+$ yields the exact limiting threshold $c_("TT")^* = 1.90381358$. #h(1fr)#box[$square$]

= Independent-fan Poisson collapse (Proof of Theorem 2)

Fix a Phase-3 step $ell$, parent prime $p in (U(P_ell), U(P_(ell-1))]$ with exact exponent $P := (ln p)/H in (P_ell, P_(ell-1)]$, and a single fan-base $(Q, r_f)$ from the $n_b$-element pool. Because the rational population event `(B.2)` of [5, Appendix B.1] depends *solely* on $(Q, r_f)$ and not on the algebraic coefficients, a random $(Q, r_f)$ is good with failure probability $≤ 1/2$ (an elementary constant bound suffices; no exponential failure rate for `(B.2)` is needed). Restrict the raw lattice box $Omega$ of size $|Omega| asymp V^2 / p = exp((2 e_ell - P + o(1)) H)$ to *primitive* pairs $(a, b)$ with $gcd(a, b) = 1$ and $b > 0$ (asymptotic density $6/pi^2 = Omega(1)$). On a good address $(Q, r_f)$, the set $cal(P) = cal(P)(Q, r_f) subset.eq Omega$ of primitive $U(P_ell)$-smooth rational points has cardinality
$
  m := abs(cal(P)) &= |Omega| dot exp((-s_(R, ell) - o(1)) H) \
  &= exp((2 e_ell - P - s_(R, ell) + o(1)) H)
  = exp((beta_("bud") + (P_(ell-1) - P) - s_(R, ell) + o(1)) H).
$

*Proof of Theorem 2.* Condition on a fixed good address $(Q, r_f)$ and the resulting deterministic primitive point set $cal(P)$.
1. For a single discrete-Gaussian polynomial $F_1$ sharing $(Q, r_f)$, let $X_1 := sum_(P_0 in cal(P)) f_(P_0)(F_1 (P_0))$ count $B_(2, ell)$-smooth algebraic values. By [5, Appendix B.2], each point has algebraic smoothness probability $c_0 = exp((-s_(A, ell) - o(1)) H)$, so
   $
     mu_1 := EE[X_1 | Q, r_f] = m c_0 = exp((-kappa_ell + Delta_ell(P) + o(1)) H),
   $
   where $Delta_ell(P) := (beta_("bud") - (s_(R, ell) + s_(A, ell) - kappa_ell)) + (P_(ell-1) - P)$. Across all 16 ladder steps, Section 5 certifies $zeta_0 = 1/20000 < 0.000073 ≤ Delta_ell(P) ≤ 0.0705 kappa_ell < kappa_ell / 2$ uniformly for every $P in (P_ell, P_(ell-1)]$, whence $mu_1 ≤ exp(-kappa_ell H / 2) ≤ exp(-0.06 H) -> 0$ exponentially fast! Crucially, because all points in $cal(P)$ are primitive modulo $± 1$, `OneNorm`'s positive pair bound [5, Lemma B.5 (`ar:angle`)] applies to every distinct pair $P_1 != P_2 in cal(P)$ *without* requiring $m c_0 ≫ 1$ (using only $delta_ell^2 e_ell > 6/5$ for Lemma B.3!):
   $
     EE[X_1^2 | Q, r_f]
     &= sum_(P_0 in cal(P)) EE[f_(P_0) | Q, r_f] + sum_(P_1 != P_2 in cal(P)) EE[f_(P_1) f_(P_2) | Q, r_f] \
     &≤ mu_1 + D^(O(1)) mu_1^2
     = (1 + o(1)) mu_1,
   $
   because $D^(O(1)) mu_1 -> 0$ exponentially fast. By Paley–Zygmund,
   $
     p_1 := Pr(X_1 ≥ 1 | Q, r_f) ≥ mu_1^2 / EE[X_1^2 | Q, r_f] ≥ (1 - o(1)) mu_1 ≥ 1/2 mu_1.
   $
2. Because $F_1, dots.c, F_(M_ell)$ are drawn *independently* given $(Q, r_f)$, the indicators $Y_j := 1_(X_j ≥ 1)$ are i.i.d. Bernoulli($p_1$) variables with $EE[Y | Q, r_f] = M_ell p_1 ≥ 1/2 M_ell mu_1 ≥ 1/2 e^(zeta_0 H)$. Applying the multiplicative Chernoff bound around $M_ell mu_1$ (retaining the full $P$-dependence!) gives
   $
     Pr(Y < 1/4 M_ell mu_1 | Q, r_f) ≤ exp(-1/8 EE[Y | Q, r_f]) ≤ exp(-1/16 e^(zeta_0 H)).
   $
3. For each fixed $P_0 in cal(P)$, the events ${F_j (P_0) in cal(S)_(B_(2, ell))}$ ($1 ≤ j ≤ M_ell$) are independent of probability $c_(P_0) ≤ D^(O(1)) e^(-s_(A, ell) H)$. Thus for $N_(P_0) := sum_(j=1)^(M_ell) 1_(F_j (P_0) in cal(S)_(B_(2, ell)))$ and $K_0 = 10$,
   $
     Pr(N_(P_0) ≥ K_0 | Q, r_f)
     &≤ binom(M_ell, K_0) c_(P_0)^(K_0)
     ≤ (M_ell c_(P_0))^(K_0) \
     &≤ exp(-K_0 (s_(A, ell) - kappa_ell - o(1)) H)
     ≤ exp(-7.003 H),
   $
   since $s_(A, ell) - kappa_ell > 0.7003$ on every step of the 16-step ladder. Moreover, across all 16 steps and every $P in (P_ell, P_(ell-1)]$, $|cal(P)| ≤ exp((beta_("bud") + (P_(ell-1) - P_ell) - s_(R, ell) + o(1)) H) ≤ exp(0.715 H)$, so a union bound over all $P_0 in cal(P)$ gives $Pr(max_(P_0 in cal(P)) N_(P_0) ≥ 10 | Q, r_f) ≤ exp(-6.28 H) ≤ exp(-5 H)$. On the intersection of both good events, elementary multiplicity counting yields
   $
     10 dot abs(cal(H)) ≥ sum_(P_0 in cal(P)) N_(P_0) = sum_(j=1)^(M_ell) X_j ≥ Y ≥ 1/4 M_ell mu_1 = 1/4 M_ell c_0 m,
   $
   where $cal(H) := {P_0 in cal(P) : N_(P_0) ≥ 1}$ is the set of distinct winning primitive rational points!
4. Dividing $|cal(H)| ≥ 1/40 M_ell c_0 m$ by the *true* raw box size $|Omega|$ cancels $|Omega|$ (and hence the factor $exp((P_(ell-1) - P) H)$!) *identically*:
   $
     |cal(H)| / |Omega|
     &≥ 1/40 M_ell c_0 dot (m / |Omega|) \
     &= exp((-(s_(R, ell) + s_(A, ell) - kappa_ell) - o(1)) H)
     ≥ exp(-0.95233 H)
     ≫ exp(-A_("col") H),
   $
   uniformly across every $P in (P_ell, P_(ell-1)]$. Upon hitting a smooth point in $cal(P)$ (probability $e^(-s_(R, ell) H)$), testing all $M_ell$ fields takes $M_ell = e^(kappa_ell H)$ algebraic checks, totaling $e^((s_(A, ell) + o(1)) H) ≤ e^(0.833 H) < e^(A_("col") H)$ algebraic tests per prime $p$. Finally, across the $n_b$ independent fan-bases in the pool, the probability that all $n_b$ bases fail for a fixed $p$ is at most $(1/2 + e^(-5 H) + e^(-1/16 e^(zeta_0 H)))^(n_b) ≤ (2/3)^(n_b) = exp(-Omega(L))$, which overwhelms the union bound over all $≤ exp(P_("mid") H)$ primes $p in (B_1, B_("mid")]$ since $H = o(L)$. #h(1fr)#box[$square$]

= Universal single-$N$ obstructions (Proof of Theorem 3)

Why did our improvement move from $1.9230$ to $1.9038$ rather than dropping below $1.50$? Theorem 3 seals the three sharpest structural avenues that could have pushed classical single-$N$ factoring far below $1.9019$.

== Proof of Theorem 3(1): Universal $gamma ≤ 1$ convexity ceiling for $D$-dimensional grid contractions

In Anthropic's October 2026 ETH refutation [7], $N = K^2$ vertices of a clique $K_N$ are arranged on a $K times K$ grid; each rectangle's two diagonals form a 2-bit swap $"SWAP" = I - 2 S$, allowing each summand to be contracted by merging either rows or columns, yielding $e(K^2) ≤ rho_2 e(K) + O(1/K)$ and hence $e(N) = O((ln N)^(-gamma))$ ($theta = 1$). A natural hope for breaking $1.923$ via the Bit-Slice GNFS amplification threshold $theta = 1/2$ [10] is to generalize to $D$-dimensional hypercubes $[K]^D$ ($N = product_(j=1)^D K_j$, $K_j = N^(u_j)$, $sum u_j = 1$) or asymmetric grids, where merging $k$ axes leaves a clique of size $N_S = N^(1 - u_S)$ ($u_S := sum_(j in S) u_j$) with growth factor $1 / (1 - k/D) -> 1^+$.

*Proof.* Substituting $e(N) = (ln N)^(-gamma)$ and $e(N_S) = ((1 - u_S) ln N)^(-gamma)$ into $min_(|S|=k) (e(N_S) c_S (alpha)) ≤ e(N)$ gives $min_(|S|=k) c_S (alpha) / (1 - u_S)^gamma ≤ 1$ for every summand $alpha$. In the rank-conservation simplex $binom(D, k)^(-1) sum_(|S|=k) c_S ≥ 1 - k/D$, the adversarial balanced assignment
$
  c_S^* := (1 - k/D) dot (1 - u_S)^gamma / (binom(D, k)^(-1) sum_(|T|=k) (1 - u_T)^gamma)
$
makes every ratio $c_S^* / (1 - u_S)^gamma$ equal to $(1 - k/D) / (binom(D, k)^(-1) sum_(|T|=k) (1 - u_T)^gamma)$, forcing
$
  1 / binom(D, k) sum_(|T|=k) (1 - u_T)^gamma ≥ 1 - k/D.
$
At $gamma = 1$, exact double counting gives $sum_(|T|=k) u_T = binom(D - 1, k - 1) sum_(j=1)^D u_j = binom(D, k) (k/D)$, so the left-hand side equals $1 - k/D$ identically for every $(u_1, dots.c, u_D)$! For every $gamma > 1$, however, $0 < 1 - u_T < 1$ implies $(1 - u_T)^gamma < 1 - u_T$ strictly on every subset $T$, making the average strictly smaller than $1 - k/D$ — a contradiction. Thus $gamma ≤ 1$ universally across all rank-conserving $D$-dimensional grid contractions satisfying the average condition above, locking them at $e(N) ≥ Omega(1 / (ln N))$, i.e., $2^(Omega(s / log s))$ ($theta = 1$, never $theta = 1/2$). (Concrete $3$-cube rank decomposition $T_("diag") = I_("ax3") - 2 S_1 I_2 - 2 I_1 S_2 + 4 S_1 S_2$ confirms rank conservation across all 256 states; see Section 5.) #h(1fr)#box[$square$]

== Proof of Theorem 3(2)–(3): Resultant–Entropy $k = 2$ and Saddle-Point LSH/Cosine Collapse

*Resultant–Entropy $k = 2$.* If $d_2 h_1 + d_1 h_2 ≥ 2 L$, then $(d_1 + d_2 + 1)(h_1 + h_2) ≥ d_2 h_1 + d_1 h_2 ≥ 2 L$ holds trivially. Assume therefore that $d_2 h_1 + d_1 h_2 < 2 L$. By Hadamard's inequality on the $(d_1 + d_2) times (d_1 + d_2)$ Sylvester matrix, $N | Res(f_1, f_2) != 0$ enforces $L - O((d_1 + d_2) ln(d_1 + d_2)) ≤ ln |Res(f_1, f_2)| ≤ d_2 h_1 + d_1 h_2 + O((d_1 + d_2) ln(d_1 + d_2)) < 2 L + o(L)$. Because $ln |Res(f_1, f_2)| = O(L)$, Wigert's divisor bound applies unconditionally and shows that each nonzero resultant has at most $exp(o(L))$ divisors in $[2^(n_b - 1), 2^(n_b))$ (where $2^(n_b - 1) = exp(L - O(1))$). Since the box of pairs with log-heights $(h_1, h_2)$ has cardinality $exp((d_1 + 1) h_1 + (d_2 + 1) h_2 + O(d_1 + d_2))$, covering a $1 - o(1)$ fraction of $N in [2^(n_b - 1), 2^(n_b))$ forces $(d_1 + 1) h_1 + (d_2 + 1) h_2 ≥ L - o(L)$. Adding both bounds gives $(d_1 + d_2 + 1)(h_1 + h_2) ≥ 2 L - o(L)$, locking $k ≥ 2$ for every degree split $(d_1, d_2)$ even with an unbounded polynomial-selection oracle (complementing the one-sided special-form regime of [8]).

*Saddle-Point LSH and Cosine Collapse.* Writing $L_(a, b) = sum_(p ≤ B) w_p^2 1_(p | F(a, b))$ as an inner product in $RR^D$ ($D approx B^2 / (2 ln B)$), a smooth modulus $Q = product p_j$ divides a random value with probability $p_2 = Q^(-1)$ and a $B$-smooth value at the Hildebrand–Tenenbaum [9] saddle point $sigma = 1 - x / (ln B)$ ($(e^x - 1)/x = u$) with probability $p_1 = Q^(-sigma)$. Hence the Indyk–Motwani LSH exponent is $rho_("LSH") = (ln(1/p_1)) / (ln(1/p_2)) = sigma -> 1$, saving only $A^(1 - sigma) = e^(alpha x / beta) = (u ln u)^(alpha / beta) = pp(ln N)$. For centered indicators $(e_(a mod p) - 1/p dot bold(1))$ with arbitrary nonnegative weights $w_p ≥ 0$, the ratio $(p^(-sigma) - p^(-1))/(1 - p^(-1)) = (p^(1 - sigma) - 1)/(p - 1)$ is maximized at $p = 2$ by concavity, so by weighted averaging $rho_(cos)(w) ≤ 2^(1 - sigma) - 1 = O((ln u)/(ln B)) -> 0$. #h(1fr)#box[$square$]

= Scope of the Lean 4.37.0 verification and finite checks

Four standalone `Std`-only Lean 4.37.0 modules (`ScheduleMargins.lean`, `FanPoisson.lean`, `GridConvexity.lean`, `ResultantEntropy.lean`) certify 29 core theorems without Mathlib and without axioms beyond subsets of `propext`, `Classical.choice`, and `Quot.sound`, verified across all five independent proof-term checkers (`leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, `nanoda_bin`).

#block(breakable:false)[
#set text(size:9.7pt)
#set par(justify:false,leading:.48em)
#table(columns:(1.4fr,0.55fr,2.85fr,1.35fr),align:left,inset:5pt,
 table.header(table.cell(fill:pale)[*Module*],table.cell(fill:pale)[*Checks*],table.cell(fill:pale)[*Formally certified statements*],table.cell(fill:pale)[*Paper reference*]),
 [`ScheduleMargins.lean`],[15],[Strict cube bounds $(1905/1000)^3 < 64/9$ and $(1904/1000)^3 < 64/9$, all 10 main-field margins (Vandermonde, mesh, `rs1`/`rs2`, low-box fp/gap/energy, `K = 12` & prelim overheads), Phase-2 $9/10 < c_("hi") < A$, slope $< 1/2$, mesh $> 6/5$, and all 16 consecutive steps of the explicit Phase-3 ladder at $beta_("bud") = 9524/10000$ with excess $≥ 1/20000$, uniform $Delta_ell(P) < kappa_ell/2$, and $s_(A, ell) - kappa_ell > 7/10$ (`phase3_ladder_verified`)],[Theorem 1, Section 2],
 [`FanPoisson.lean`],[5],[Sub-unit Paley–Zygmund (`paley_zygmund_sub_unit`), multiplicity-cap counting (`listSum_le_cap_mul_countPos`, `countPos_le_listSum`), sum-of-squares domination (`listSumSq_le_sq_listSum`), and upper-triangular pivot peeling (`triangular_pivot_unique_nonzero`)],[Theorem 2, Section 2–3],
 [`GridConvexity.lean`],[5],[Exact $k$-subset cardinality and double-counting identity (`sum_kSubsets_weights`), strict integer and rational power convexity (`strict_power_lt_linear`, `rational_gamma_gt_one_strict`), and exact 2D `SWAP = I - 2S` identity (`swap_2d_singlet_identity`)],[Theorem 3(1), Section 4.1],
 [`ResultantEntropy.lean`],[4],[One-line Resultant–Entropy $k = 2$ floor (`resultant_entropy_k2_floor`), weighted-average ceiling (`weighted_average_ceiling`), integer power superadditivity (`pow_superadditive_step`), and prime-2 cosine maximality (`prime2_cosine_dominates_all_p`)],[Theorem 3(2)–(3), Section 4.2],
)]

*What remains outside Lean.* The imported RH/GRH analytic inputs and finite rational/algebraic counting lemmas of `OneNorm` [5, Appendices B–E], the Chernoff tail bound, and the full end-to-end RAM/machine transition accounting remain outside Lean and rely on mathematical review. Reproducible exact rational and numerical checks (including bisection for $c_("TT")^* = 1.90381358$, 256-state exact $QQ$-verification of the 3-cube identity, and LSH/cosine tables at $n = 2048$ and $65536$ bits) are supplied in `belowgnfs_check.py`.

= References

*1.* J. P. Buhler, H. W. Lenstra, Jr., and C. Pomerance. _Factoring integers with the number field sieve_. Lecture Notes in Mathematics 1554, Springer (1993), 50–94.

*2.* D. Coppersmith. _Modifications to the number field sieve_. Journal of Cryptology 6 (1993), 169–180.

*3.* The KeyBreak Cryptanalysis Agent. _Provable integer factorization via multilevel descent: approaching heuristic bounds_. Preprint (26 November 2026), 144 pp.

*4.* Sulmone and Astra. #link("https://hexagonmath.org/2611.01427v1")[Factoring every integer $N ≥ 2$ in expected randomized bit time $L_(N)[1/3, 1.9431417]$ assuming RH, GRH for Dirichlet $L$-functions and the corrected KeyBreak estimates]. Hexagon preprint `2611.01427v1` (30 November 2026).

*5.* A. A. Brown. #link("https://hexagonmath.org/2612.02791v1")[Complete integer factorisation at the heuristic number field sieve constant $L_(N)[1/3, (64/9)^(1/3)]$ — an extension of KeyBreak's multilevel descent with a Lean 4 formalisation]. Hexagon preprint `2612.02791v1` (16 December 2026), 75 pp., Lean 4.36.0.

*6.* Google DeepMind. _Fan factories: multiple number fields in factorization factories and batch NFS_. Working paper (5 November 2026).

*7.* Anthropic / Claude. #link("https://hexagonmath.org/2610.00577v1")[A $2^(o(n))$ time algorithm for 3-SAT]. Hexagon preprint `2610.00577v1` (26 October 2026), with Lean 4 formalization at `github.com/anthropics/formal-math/tree/main/eth`.

*8.* O. Robinson. #link("https://eprint.iacr.org/2026/3085")[An index-based number field sieve for integer factorization]. IACR Cryptology ePrint Archive, Report 2026/3085 (December 2026).

*9.* A. Hildebrand and G. Tenenbaum. _On integers free of large prime factors_. Trans. AMS 296 (1986), 265–290; and _Integers without large prime factors_, J. Théor. Nombres Bordeaux 5 (1993), 411–484.

*10.* A. Korb (project curator). #link("https://hexagonmath.org/2612.05514v1")[Effective unconditional deterministic $L_(N)[1/3]$ integer factorization beyond the arithmetic mean: truncated Heath-Brown splitting, Xun–Zuckerman extraction, and exact RTS constant floors]. _Faktorisierung 1_, Preprint VIII (`hexagon:2612.05514v1`, 21 December 2026), 27 pp.
