// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Unconditional Las Vegas integer factorization in expected time L_N[1/3, 7.25]: Landau-Page twisted-class one-norm reduction, split high/low uniform-box descent, and exact rational schedules", keywords: ("integer factorization", "unconditional", "third-scale", "Landau-Page", "Schur test", "class group", "multilevel descent", "Bernstein batch smoothness", "preprint"), date: datetime(year: 2026,month:12,day:22))
  set page(paper: "a4", margin: (left:23.5mm,right:23.5mm,top:21.5mm,bottom:19.5mm),
    header: [
      #set text(size:8.7pt, fill:muted)
      #text(fill:accent,weight:"bold",tracking:.75pt)[FAKTORISIERUNG 1   /   #"X"]
      #h(1fr) Unconditional $L_(N)[1/3, 7.25]$ integer factorization via twisted-class descent
      #v(-.35em)#line(length:100%,stroke:.5pt+rgb("#97b6b1"))
    ],
    footer: [
      #line(length:100%,stroke:.45pt+rgb("#a6bbb9"))#v(-.45em)
      #set text(size:8.5pt, fill:muted)
      #link("https://github.com/arturkorb3/faktorisierung-1")[arturkorb3 (Artur Korb) · research preprint] #h(1fr) 22 December 2026  #h(10pt) #text(fill:accent, weight:"bold")[ #context counter(page).display("1 / 1",both:true)]
    ])
  set text(font:"Libertinus Serif", lang: "en", size:10.45pt, fill:ink, hyphenate:true)
  set par(justify:true, leading:.59em, spacing:.59em)
  set heading(numbering:"1.1")
  show heading.where(level:1): set text(13.5pt, weight:"bold", fill:accent)
  show heading.where(level:2): set text(11.5pt, weight:"bold", fill:ink)
  show heading.where(level:3): set text(10.8pt, weight:"bold", fill:ink)
  show heading: set block(above:1.2em, below:.62em, sticky:true)
  show link: set text(fill:accent)
  show math.equation: set text(font:"New Computer Modern Math", size:0.96em)
  show math.equation.where(block: false): set math.frac(style: "horizontal")
  show math.equation.where(block:true): set block(above: .66em, below: .66em)
  show raw.where(block: false): it => {
    text(font: "DejaVu Sans Mono", size: .88em,
      it.text.replace(".", "." + sym.zws).replace("_", "_" + sym.zws).replace("/", "/" + sym.zws))
  }
  set table(stroke:(x:.0pt, y:.45pt + pale), inset:4.3pt)
  set list(indent:1em, body-indent:.55em, spacing:.48em)
  set enum(indent:1em, body-indent:.55em, spacing:.48em)
  body
}
#let paper(title,abstract) = {
  v(.15em)
  text(size:9pt,weight:"bold",tracking:1.25pt,fill:accent)[PREPRINT X   /   WORKING DRAFT]
  v(.55em)
  block(above:0pt,below:10pt,[
    #set par(justify:false,leading:.4em)
    #text(size:18.6pt,weight:"bold",hyphenate:false)[#title]
  ])
  text(size:10pt,fill:muted)[Project curator: #link("https://github.com/arturkorb3")[arturkorb3 (Artur Korb)]  #h(8pt) · #h(8pt) AI-assisted mathematics  #h(8pt) · #h(8pt) Not peer reviewed]
  v(.75em)
  block(fill:rgb("#f1f6f5"),stroke:(left:1.6pt+accent),inset:(x:11pt,y:9pt),width:100%)[
    #set text(10.25pt)
    #set par(leading:.52em)
    #text(weight:"bold",fill:accent)[Abstract.] #abstract
  ]
  v(.25em)
}

#show: layout
#let pp = math.op("poly")
#let gcd = math.op("gcd")
#let Pr = math.op("Pr")
#let Pic = math.op("Pic")
#let sqfree = math.op("sqfree")
#let Nm = math.op("Nm")
#let red = math.op("red")
#let ev = math.op("ev")

#paper([Unconditional Las Vegas integer factorization in expected time $L_(N)[1/3, 7.25]$: Landau–Page twisted-class one-norm reduction, split high/low uniform-box descent, and exact rational schedules], [
Without assuming the Riemann Hypothesis, Dirichlet GRH, discrete-Gaussian smooth-in-AP hypotheses, or any conjectural smoothness law, we establish two unconditional Las Vegas integer-factorization schedules on the third scale $L_(N)[1/3, C]$ strictly inside the pure uniform-box analytic framework of Brox's `U14.1` written proof ($L_(N)[1/3, 14.1]$): *$L_(N)[1/3, 8.70]$* (a $38.3\%$ reduction in the leading asymptotic constant staying completely inside `U14.1`'s exact non-streamed frame-copy and cubic LLL square-root multitape model, with zero imports from `OneNorm` and zero new machine-model assumptions) and *$L_(N)[1/3, 7.25]$* (a $48.6\%$ reduction in the leading constant via a 10-tape multitape realization combining per-state Bernstein product/remainder-tree 1-bit batch screening with reversed-push LIFO survivor compaction, Brown's 7-tape randomized Wiedemann solver, and deterministic streamed Hensel lifting). The reduction rests on two unconditional mechanisms. First (Theorem 1), we construct a self-contained, completely effective, GRH-free single-public-norm quadratic class-group engine: drawing a uniformly random odd squarefree twist $k ≤ ceil((ln N)^(10))$ coprime to $6 N$ inside the (possibly nonmaximal) order $cal(O)_k = ZZ[sqrt(-3 k N)]$ eliminates the at most one exceptional real character in Page's effective zero-free region via a max-degree-$1$ conflict matching, and a discrete Schur–Gershgorin bound guarantees split-prime density $1/2 + O(L^(-1))$ simultaneously across all $O(ln N)$ fixed dyadic windows together with $h(-12 k N) ≫ L_k / ln L_k$ with probability $≥ 1/3$. Kalai's factored-integer sampler ($pp(ln N)$ expected bit time) composed over two independent draws yields pointwise $L_infinity$ multiplicative uniformity $(1 ± O((ln N)^(-1))) / h$ on $Pic(cal(O)_k)$ and $Pic(cal(O)_k)^2$. Restricting *prior* to counting to any prime subset $cal(G)$ of relative density $≥ 3/4 - o(1)$ in every dyadic offset band (matching Brox `U40` § 6 verbatim) with zero offset sum cancels $(ln Y_0)^(k_0)$ up to $exp(o(H))$, maps strictly injectively onto unique canonical reduced forms in $Pic(cal(O)_k)$, and cancels the genus-group order $K_(k N) = |Pic(cal(O)_k)[2]|$ identically in the principal-genus hitting probability — valid for *every* $B$-rough composite $N$ regardless of $omega(N)$ — halving the broad-band shape rate to $(1/3) kappa c$, while a comparison experiment with coprime representatives certifies conditional split probability $≥ 1/3$ for every $omega(N) ≥ 2$. Second (Theorem 2), we split `U14.1`'s uniform-box descent into a high-level regime ($e_i > ceil(sqrt(d)) t$, $v_("hi") = 401/200$, small $a_("hi")$) and a low-level regime ($e_i ≤ ceil(sqrt(d)) t$, rate-zero recursive subcalls of size $N^(o(1))$), using strict deterministic upper field-height constants $h_* > eta_m$ ($222$ and $121$), per-field norm-parity columns eliminating rational square classes individually in every field, an explicit a priori column bound $C_("max")$, finite step caps on every randomized subroutine (yielding deterministic worst-case termination on every coin tape and uniform expected-cost bounds even on bad twists), and true additive rate slacks $delta_C > 0.0104$ (`7.25`) and $delta_C > 0.0217$ (`8.70`). Thirty `Std`-only Lean 4.37.0 theorems certify the finite algebraic, combinatorial, spectral, genus-cancellation, factorial-pairing, ideal-injectivity, strict-reduction, dyadic-window, and exact-rational schedule components; imported analytic number theory lemmas (Page, Brox `U100`/`U40`/`U14.1`), Bernstein/Kalai subroutines, and the end-to-end Turing-machine model remain outside Lean and rely on mathematical peer review. This is an unrefereed working draft; no priority claim is made.
])

= Introduction, notation, and main results

In late 2026, unconditional (GRH-free, heuristic-free) randomized integer factorization crossed the $L_(N)[1/2, 1]$ threshold of Lenstra and Pomerance [1] onto the third scale $L_(N)[1/3, O(1)]$: Cogentic / Google Research [2] circulated an unconditional $L_(N)[1/3, 105]$ manuscript, KeyBreak [3] presented a multilevel-descent framework with unconditional constant $10^(13)$, and Brox [4] (`Factoring_after_Google`, `U100` $->$ `U40` $->$ `U14.1`, 27 November 2026) wrote a changed-range parameter optimization tightening the unconditional KeyBreak route via smaller uniform integer coefficient windows, Rosser–Iwaniec linear-sieve denominators ($v = 3.01$), and separate recursive call quotas to $L_(N)[1/3, 14.1]$. Independently, Brown [5] (`OneNorm`, 16 December 2026) achieved the heuristic GNFS constant $(64/9)^(1/3) approx 1.923$ under RH and Dirichlet GRH by replacing two-coordinate relations with a single public norm in a quadratic class group, discrete-Gaussian sampling, and streamed linear algebra. (As their authors note, [2, 3, 4, 5] are unrefereed 2026 preprints; our Theorem 2 is an explicit changed-range transfer building on [3, 4], with full provenance audited in Section 3.2.)

Dissecting `U14.1`'s cost recurrence [4, § 6] exposes two structural inflations behind the constant $14.1$:
1. *Double-coordinate shape entropy ($(2/3) kappa c$ vs. $(1/3) kappa c$):* To avoid GRH on quadratic class groups, `U14.1` masks private square roots via modular unit squares $r^2 equiv u / v mod N$ with *two* unfactored coordinates $|u|, |v| ≤ sqrt(2 N)$, paying twice the broad-band shape rate ($s = A + (2/3) kappa c$) inside the recursive coordinate multiplier $(1 - 2^(-1/3))^(-1) approx 4.8473$.
2. *Monolithic level parameters $(v, a)$:* `U14.1` enforces a single denominator exponent $v = 3.01$ (needed only at the bottom $Y = B$ for the Rosser–Iwaniec linear sieve $V ≫ Y B^(2.005)$) and a single large step ratio $a = 44$ (needed only near the bottom fixed point to absorb the constant uniform-box height $h_*$) across *all* levels — including level $0$, where algebraic subcalls of size $N^(v/(2 kappa))$ multiply $a c / 3$ by $(1 - (v/(2 kappa))^(1/3))^(-1)$.

We eliminate both inflations completely *without* RH, *without* GRH, *without* discrete-Gaussian smooth-in-AP lemmas, and *without* invoking Lenstra–Pila–Pomerance (LPP) at scales $Y_0, Y_1$.

== Notation and parameter conventions

#block(breakable:false)[
#set text(size:8.55pt)
#set par(justify:false,leading:.41em)
#table(columns:(1.08fr,2.97fr,1.45fr),align:left,inset:3.7pt,
 table.header(table.cell(fill:pale)[*Symbol*],table.cell(fill:pale)[*Definition*],table.cell(fill:pale)[*Asymptotic scale*]),
 [$n_b, m_b, L, lambda$],[$n_b := floor(log_2 N)+1$, $m_b := floor(log_2 n_b)+1$, $L := ln N$, $lambda := ln L$],[Input bit length and log scales],
 [$D, H, W$],[$D := L / lambda$, $H := D^(1/3) lambda = L^(1/3)(ln L)^(2/3)$, $W := D^(2/3) lambda$],[$L_(N)[alpha, c] = exp((c+o(1)) L^alpha (ln L)^(1-alpha))$],
 [$d, t, Lambda_d$],[Least odd $d ≥ 3$ with $d^3 m_b ≥ c^3 n_b$; $t := d m_b$, $Lambda_d := t ln 2$],[$d ~ c D^(1/3)$, $Lambda_d ~ c H$],
 [$A, e_A, B, M$],[Factor-base rate $A > 0$; $e_A := ceil((A/c) t)$, $B := 2^(e_A)$, $M := floor(N^(1/d))$],[$B = exp((A+o(1)) H)$, $ln M ~ W / c$],
 [$K_("tw"), cal(K)_0, c_("P")$],[$K_("tw") := ceil(L^(10))$, $cal(K)_0 := {1 ≤ k ≤ K_("tw") : gcd(k, 6 N) = 1, sqfree(k)}$; $c_("P") > 0$ Page constant],[$|cal(K)_0| ~ (3/pi^2) K_("tw")$],
 [$cal(O)_k, L_k, A_("max")$],[$cal(O)_k := ZZ[sqrt(-3 k N)]$, $L_k := floor(sqrt(k N))$, $A_("max") := floor(2 sqrt(k N))$],[Quadratic order & form bound],
 [$cal(C)_k, h, K_(k N)$],[$cal(C)_k := Pic(cal(O)_k)$, $h := |cal(C)_k|$, $K_(k N) := |cal(C)_k[2]| = |cal(C)_k / cal(C)_k^2|$],[$L_k / ln L_k ≪ h ≪ L_k (ln L_k)^2$],
 [$X_("norm"), k_0, r, c_0, w_0$],[$X_("norm") := floor(sqrt(N)/8)$, $r := ceil(kappa d / 2)$, $k_0 := 2 r$, $c_0 := floor((log_2 X_("norm"))/k_0)$, $w_0 := floor(c_0 / m_b^2)$],[$c_0 ln 2 ~ W / (2 kappa c)$, $w_0 = o(c_0)$],
 [$Y_0, e_0, Y_i, V_i$],[$e_0 := c_0 + w_0$, $Y_0 := 2^(e_0)$; level cutoffs $Y_i := 2^(e_i)$ and denominator boxes $V_i$ (Section 3.1)],[$ln Y_0 ~ W / (2 kappa c)$, $Y_i ≥ B$],
 [$v_("hi"), s_0, s_("ex"), v_("bot")$],[$v_("hi") = s_0 = 401/200$, $s_("ex") = 101/100$, $v_("bot") := 2 + s_("ex") = 301/100$],[High- and low-level box exponents],
 [$a_("hi"), a_("lo"), eta_m, h_*$],[High/low descent ratios; asymptotic height $eta_m := (3 + v_("hi")/kappa + 2 v_("hi")/(kappa a_("hi"))) / c^3$; strict upper constant $h_* > eta_m$ ($222$ or $121$)],[Deterministic bound $log_2(2 X_i) ≤ h_* d t + d log_2 V_i$],
 [$K_("cell"), r_*, p_("hi"), p_("lo")$],[$K_("cell") := ceil(exp(D^(1/6) lambda^2))$, $r_* := (1 + v_("hi")/(2 kappa))/(3 A c)$, $p_("hi") := a_("hi") c / 3$, $p_("lo") := a_("lo") c / 3$],[$K_("cell") = exp(o(H))$; Dickman losses],
 [$s, v_(A, "hi"), v_(A, "lo"), v_("raw,lo")$],[$s := A + kappa c / 3$, $v_(A, "hi") := s + p_("hi")$, $v_(A, "lo") := s + p_("lo")$, $v_("raw,lo") := v_(A, "lo") + r_*$],[Search-state and proposal rates],
 [$theta_("guard"), delta_C, eta_1$],[$theta_("guard") := v_("hi")/(2 kappa) + 10^(-4)$; certified true additive slack $delta_C > 0$; $eta_1(N) := lambda^(-1/2) -> 0$],[Recursion guard & hit-budget excess],
)
]

== Statement of main theorems

*Theorem 1 (Unconditional effective Landau–Page twisted-class one-norm engine).* _Let $N ≥ N_0 ≥ 4096$ be any odd $B$-rough composite integer ($B = exp(A H + O(D^(1/3)))$) that is not a perfect power (perfect powers $N = m^e$, $e ≥ 2$, are detected and reduced to a proper root $m$ in deterministic polynomial time). Put $K_("tw") := ceil(L^(10))$, and let $cal(K)_0$ be the set of odd squarefree integers $k in [1, K_("tw")]$ coprime to $6 N$. Draw $k in cal(K)_0$ uniformly at random and work in the quadratic order $cal(O)_k := ZZ[theta]$ ($theta^2 = -3 k N$, discriminant $-12 k N$) with $L_k := floor(sqrt(k N))$ and $cal(C)_k := Pic(cal(O)_k)$. Then unconditionally and effectively (zero RH, zero GRH, zero Siegel ineffectiveness; every threshold constant of Theorem 1 is effectively computable from Page/Davenport/Cox), with probability at least $1/2 - O(L^(-7)) ≥ 1/3$ over $k in cal(K)_0$, the following four properties hold simultaneously:_
1. _(Simultaneous split-prime uniformity)_ _On every fixed ($k$-independent) dyadic prime window $cal(P)_Z = (Z/2, Z] inter PP$ in the fixed family of $M_("win") = O(L)$ windows comprising (a) all $2 w_0 + 1 ≤ 2 c_0 ≤ L$ dyadic offset bands $(2^(h-1), 2^h]$ with $|h - c_0| ≤ w_0$, and (b) all $J_("max") + 1 = O(ln L)$ fixed windows $cal(W)_j := (2^(j-1) floor(sqrt(N)/4), 2^j floor(sqrt(N)/4)]$ ($0 ≤ j ≤ J_("max") := ceil(log_2 sqrt(K_("tw")))$), the fraction of split primes $p$ with $((-12 k N) / p) = +1$ is $1/2 + O(L^(-1))$._
2. _(Class-number lower bound and $pp(ln N)$-time pointwise-$L_infinity$ sampler)_ _For the unique index $j(k)$ with $2^(j(k)) ≤ sqrt(k) < 2^(j(k)+1)$, the fixed window $cal(W)_(j(k))$ lies inside $(floor(L_k / 18), floor(L_k / 4)]$, every pair $p_1, p_2 in cal(W)_(j(k))$ obeys $p_1 p_2 ≤ k N / 16 < 3 k N$, and distinct split primes in $cal(W)_(j(k))$ lie in pairwise distinct ideal classes modulo conjugation, yielding $h := |cal(C)_k| ≫ L_k / ln L_k$. Sampling each private slot as the reduced composition $T_i := red(R_(i, 1) R_(i, 2))$ of two independent draws from the Kalai factored-integer class sampler (Section 2.3; threshold $M := ceil((ln L_k)^5)$, expected bit time $pp(ln N)$ per draw, with early $gcd(a, N) > 1$ proposals yielding an immediate verified split in the real execution and resampled in the virtual experiment) yields a distribution $P^(*2)$ on $cal(C)_k$ obeying pointwise $L_infinity$ multiplicative uniformity_
   $
     (1 - Delta) / h ≤ P^(*2)(x) ≤ (1 + Delta) / h quad (forall x in cal(C)_k), quad Delta = O((ln N)^(-1)),
   $
   _and identically $(1 - Delta)/|cal(C)_k^2| ≤ Pr(red(T_i^2) = J) ≤ (1 + Delta)/|cal(C)_k^2|$ for every $J in cal(C)_k^2 = Pic(cal(O)_k)^2$._
3. _(Good-prime dyadic-offset pairing, canonical-form coincidence, and exact $K_(k N)$ cancellation)_ _Let $cal(G) subset.eq PP$ be any fixed subset of primes ("good primes", chosen independently of the private class draws) containing *at least $3/4 - o(1)$* of the primes in every dyadic offset band $(2^(h-1), 2^h]$ ($|h - c_0| ≤ w_0$; equivalently $≥ 3/4$ of $J_h := ((2^(h-1), 2^h] inter PP) backslash {p : p | N}$). Let $cal(B)_(0, r)(cal(G))$ be the set of squarefree integral ideal products $I = frak(p)_1 dots.c frak(p)_r$ whose $r$ distinct split primes lie in $cal(G)$ and belong to an ordered band tuple $(h_1, dots.c, h_r) in [c_0 - w_0, c_0 + w_0]^r$ with zero offset sum $sum_(i=1)^r (h_i - c_0) = 0$, and set $cal(B)_0(cal(G)) := {I_1 I_2 : I_1, I_2 in cal(B)_(0, r)(cal(G)), gcd(Nm(I_1), Nm(I_2)) = 1}$. Then every $I in cal(B)_0(cal(G))$ has odd norm $a = Nm(I) ≤ X_("norm") < sqrt(3 k N)/2$, maps strictly injectively via $Phi : cal(B)_0(cal(G)) -> cal(C)_k$ directly onto the unique canonical reduced form $(a, 2 r, c)$ of its ideal class (with $|2 r| < a < c$), and the genus-group order $K_(k N) = |cal(C)_k[2]| = h / |cal(C)_k^2|$ cancels identically in the principal-genus hitting probability: uniformly for *every* $B$-rough composite $N$ (with arbitrary $omega(N) ≤ (1 + o(1)) D^(2/3) / A$),_
   $
     Pr_(J ~ op("Unif")(cal(C)_k^2))[J in Phi(cal(B)_0(cal(G)))] = (K_(k N) / h) |Phi(cal(B)_0(cal(G))) inter cal(C)_k^2| ≥ exp(-((kappa c)/3 + o(1)) H),
   $
   _and hence the public norm-acceptance event $cal(A)_0(cal(G))$ (Section 2.4, Step 3b) satisfies $Pr(red(T_i^2) in cal(A)_0(cal(G))) ≥ (1 - Delta) exp(-((kappa c)/3 + o(1)) H)$._
4. _(Comparison-experiment transcript invariance and weighted injective switch for all $omega(N) ≥ 2$)_ _Fix any coprime factorization $N = u v$ with $u, v > 2$ (e.g. $u = p^e || N$ for one prime divisor $p | N$). In the virtual comparison experiment (Section 2.5) where every class $[T_i] in cal(C)_k$ is equipped with a deterministic coprime integral representative $tilde(T)_i$ ($gcd(Nm(tilde(T)_i), N) = 1$, making $ev(gamma_i) mod N$ well-defined without altering $P^(*2)$) and the public procedure observes only the reduced-ideal sequence $(J_1, J_2, dots.c)$ with $J_i = red(T_i^2)$, the invertible ideal $U = (u + theta, -3 k v + theta)$ satisfies $U^2 = (u - 3 k v + 2 theta)$ and multiplies the private scalar root by $(u + 3 k v)/(u - 3 k v) equiv -1 mod u, +1 mod v$. For any nonempty dependency $S$ chosen by the public algorithm and any $i_0 in S$, translating $T_(i_0) |-> T_(i_0) U$ injects failures into successes on the fixed public fiber $cal(F)_(J_(i_0)) = {x in cal(C)_k : x^2 = J_(i_0)}$, guaranteeing conditional split probability $≥ (1 - Delta)/2 ≥ 1/3$ given the entire public transcript and all other private slots (and strictly dominating the virtual event in the real algorithm via early $gcd$ splits)._

*Theorem 2 (Unconditional split high/low pure uniform-box descent).* _For any composite integer $N ≥ N_0$ (handling $N < N_0$ by deterministic trial division + AKS, removing primes $≤ B$ by trial division / deterministic sieve, and reducing perfect powers $N = m^e$ to $m$ in deterministic polynomial time), replacing `U14.1`'s two-coordinate private sampling by Theorem 1 with even $k_0 = 2 ceil(kappa d / 2)$ (halving the shape rate to $s = A + (1/3) kappa c$) and decoupling the high-level uniform-box regime ($e_i > ceil(sqrt(d)) t$, $V_i = 2^(ceil(v_("hi") e_i))$, $v_("hi") = 401/200$, step ratio $a_("hi")$) from the low-level regime ($e_i ≤ ceil(sqrt(d)) t$, $V_i = 2^(ceil(2 e_i + s_("ex") e_A))$, step ratio $a_("lo")$, rate-zero recursive subcalls of size $N^(o(1))$) with strict deterministic upper field-height constant $h_* > eta_m$ inside Brox's unconditional pure uniform-box framework [4] (reusing its finite evaluation-lattice, Rosser–Iwaniec linear-sieve, multiplicative large-sieve, and unconditional small-/large-conductor smooth-in-AP lemmas, with zero RH, zero GRH, zero unit-cost RAM, and zero discrete-Gaussian / Lemma B.6 imports) yields the following two Las Vegas expected bit-complexity bounds $L_(N)[1/3, C]$:_

#block(breakable:false)[
#set text(size:8.75pt)
#set par(justify:false,leading:.44em)
#table(columns:(1.95fr,0.58fr,0.72fr,2.15fr,0.68fr),align:left,inset:4.0pt,
 table.header(table.cell(fill:pale)[*Pure Uniform-Box Multitape Regime (0 RH/GRH)*],table.cell(fill:pale)[*Const. $C$*],table.cell(fill:pale)[*vs. `14.1`*],table.cell(fill:pale)[*Exact rational $(A, c, kappa, a_("hi"), a_("lo"), h_*, s_("ex"))$*],table.cell(fill:pale)[*True $delta_C$*]),
 [Reference: Brox `U14.1` [4] (written bound)],[$14.10$],[—],[$(151/100, 233/1000, 9, 44, 44, 265, 101/100)$],[—],
 [*Schedule A (Headline):* Pure `U14.1` Uniform + `28c` + Bernstein batch [11] + streamed Hensel [5, App. E–F]],[*$7.25$*],[*$-48.6\%$*],[$(121/100, 129/500, 16/5, 7, 101/2, 222, 101/100)$],[*$0.01047$*],
 [*Schedule B (Pure Brox-only):* Pure `U14.1` Uniform + `28c` + Brox § 6 copy/LLL (0 `OneNorm`, 0 batch)], [*$8.70$*],[*$-38.3\%$*],[$(127/100, 77/250, 49/10, 36/5, 65/2, 121, 101/100)$],[*$0.02174$*],
)
]
_Both schedules clear every single `U14.1` range guard, strict deterministic height bound $eta_m < h_* < (a_("lo") - v_("bot")) A / c$, direct-cost bound, and recursive rate inequality with certified true additive rate slack $delta_C > 0.0104$ (Schedule A) and $delta_C > 0.0217$ (Schedule B) across all recursive and direct rates simultaneously. The percentages $-48.6\%$ and $-38.3\%$ measure reductions in the leading asymptotic constant $C$ relative to $14.1$. Schedule B is the zero-new-machine-model benchmark inheriting Brox's conservative non-streamed multitape model verbatim; Schedule A adds the 10-tape Bernstein/streamed realization detailed in Section 3.2. Theorem 1 is completely effective; Theorem 2 is unconditional (zero RH, zero GRH) and inherits the effectivity status of the imported smooth-in-AP and Chebotarev lemmas of [3, 4] (without computing an explicit numerical $N_0$)._

*Provenance classification.* To separate self-contained proofs from external dependencies cleanly: (1) *Proved completely in this paper* are Theorem 1 (Landau–Page matching, Schur–Gershgorin averaging, Kalai factored sampling & two-draw $L_infinity$-uniformity, $3/4$-good dyadic-offset pairing with exact $K_(k N)$ cancellation, canonical-form coincidence, and the virtual comparison-experiment switch), exact rational schedule verification, and 30 Lean 4.37.0 finite checks; (2) *Imported from the literature* are Page/Davenport [8], Cox [13], Buchmann–Vollmer [14], AKS [9], Kalai [10], Bernstein [11], Schönhage–Strassen [12], Brox's unconditional uniform-box smooth-in-AP / concentration / Chebotarev lemmas [4], and (for Schedule A only) Brown's 7-tape randomized Wiedemann and streamed Hensel appendices [5, Lemma E.1, App. E.2–F]; (3) *New transfers and algorithmic modifications proved here* are the two-regime uniform-box transfer through $i_("tr")$ (Section 3.2), per-field norm-parity elimination of individual rational square classes (Section 3.3, Stage 4), the 10-tape reversed-push LIFO block-screening architecture (Section 3.2), the a priori column bound $C_("max")$ with unmarked Lemma E.1 inheritance, and the deterministic-cap strong-induction closure (Section 3.3).

*Remark 1 (Why recursion replaces LPP under current unconditional bounds).* _Under RH (`OneNorm` [5, App. C]), Lenstra–Pila–Pomerance's (1993/2002) hyperelliptic genus-2 test [6, 7] extracts smooth factors $≤ y$ in $L_(y)[1/2, 2.001]$ (which is $L_(N)[1/3]$ at $y = Y_0$). Under current unconditional bounds [6, Theorem 1.1], however, smooth integers in $[p^2, p^2 + p^(3/2)]$ are established only down to $L_(p)[2/3]$, giving unconditional LPP cost $L_(y)[2/3, c_0']$: at $y = B = exp(A H)$ this is $exp(O(L^(2/9)(ln L)^(7/9))) = exp(o(H))$, whereas at $y = Y_0 = exp(Theta(W))$ it reaches $exp(Theta(L^(4/9)(ln L)^(5/9))) ≫ L_(N)[1/3]$. Consequently, under known unconditional bounds, recursive self-calls on $a_i ≤ X_("norm")$ and high-level algebraic values are required — explaining why halving $s$ (Theorem 1) and decoupling $a_("hi")$ from $a_("lo")$ (Theorem 2) directly target the dominant terms._

*Remark 2 (Why discrete-Gaussian boxes are excluded from Theorem 2).* _In Brown's `OneNorm` [5, Appendix B], discrete-Gaussian coefficient sampling replaces the uniform-box height numerator $3 + v_("hi")/kappa + 2 v_("hi")/(kappa a_("hi"))$ by $1 + v_("hi")/kappa$. However, inspection of [5, pp. 31–32 & 41–42] shows that Lemma B.6 invokes the character-sum estimate `(B.1)` ($|sum_(n ≤ x, n in cal(S)_B) chi(n)| ≪ x^(17/32) m_0^(1/32)$), whose proof relies on Dirichlet GRH. Because no unconditional replacement for Lemma B.6 on discrete-Gaussian progressions is proved here, Theorem 2 operates strictly inside `U14.1`'s elementary uniform integer boxes, which rely exclusively on unconditional smooth-in-AP theorems (Hildebrand–Tenenbaum, Drappeau, Harper)._

= Unconditional twisted-class one-norm engine (Proof of Theorem 1)

Fix any odd $B$-rough composite integer $N ≥ N_0 ≥ 4096$ that is not a perfect power, and put $K_("tw") := ceil(L^(10))$. Among integers $1 ≤ k ≤ K_("tw")$, squarefree integers have asymptotic density $6 / pi^2$; imposing $2 divides.not k$ multiplies by $(1 + 1/2)^(-1) = 2/3$, and imposing $3 divides.not k$ multiplies by $(1 + 1/3)^(-1) = 3/4$. Since $N$ is $B$-rough and $B = exp((A + o(1)) H) ≫ K_("tw")$, every integer $k ≤ K_("tw")$ is automatically coprime to $N$. Therefore the admissible twist pool $cal(K)_0 := {1 ≤ k ≤ K_("tw") : gcd(k, 6 N) = 1, sqfree(k)}$ satisfies
$
  |cal(K)_0| = (3 / pi^2 + o(1)) K_("tw") ≫ L^(10).
$

== Lemma 2.1: Landau–Page matching elimination of the exceptional character

By the effective Landau–Page theorem (Page 1935; Davenport [8, Chapter 14, pp. 95–96]), there exists an absolute effective constant $c_("P") > 0$ such that for every $Q ≥ 2$, among all primitive real Dirichlet characters of conductor $q ≤ Q$, *at most one* exceptional primitive real character $chi_1$ can possess a real zero in the effective Page zero-free region
$
  Re(s) > 1 - c_("P") / ln Q,
$
and for every nonprincipal character $chi$ of modulus $q ≤ Q$ whose *primitive inducing character* $chi^*$ differs from $chi_1$, and every $Z ≥ 2$ obeying $ln Q ≤ c_1' sqrt(ln Z)$ (Davenport [8, Chapter 20, pp. 123–125]), the prime character sum obeys the uniform effective bound $|sum_(p ≤ Z) chi(p)| ≤ Z exp(-c_1 sqrt(ln Z))$ with absolute effective constants $c_1', c_1 > 0$. Applying this at $Q := 4 K_("tw")^2 = O(L^(20))$ (so $ln Q = O(ln L) ≪ sqrt(W) = Theta(L^(1/3)(ln L)^(1/6))$ uniformly across all our windows $ln Z ≥ c_Z W$), for every odd squarefree integer $m > 1$ the Kronecker symbol $p |-> (m / p)$ is induced by the *primitive* real character of fundamental discriminant $D(m) = m$ (if $m equiv 1 mod 4$) or $D(m) = 4 m$ (if $m equiv 3 mod 4$). Since $m |-> D(m)$ is injective on odd squarefree integers $m > 1$, at most one odd squarefree integer $m^* > 1$ has primitive inducing character $chi_1$.

Define an undirected conflict graph on $cal(K)_0$ joining distinct $k_1 != k_2$ iff $sqfree(k_1 k_2) = m^*$. If $k_1$ were adjacent to both $k_2$ and $k_3$, then $k_1 k_2 = m^* a^2$ and $k_1 k_3 = m^* b^2$ for positive integers $a, b$, whence $k_1^2 k_2 k_3 = (m^* a b)^2$, so $k_2 k_3$ is a perfect square; squarefreeness of $k_2, k_3$ forces $k_2 = k_3$ (`TwistedMatching.landau_page_conflict_degree_le_one`). Thus every vertex has conflict degree at most $1$ (a matching), so greedy deletion produces an independent subset $cal(K) subset.eq cal(K)_0$ of cardinality
$
  |cal(K)| ≥ 1/2 |cal(K)_0| = (3 / (2 pi^2) + o(1)) K_("tw") ≫ L^(10)
$
(`TwistedMatching.matching_independent_set_ge_half`) such that for *every* distinct pair $k_1 != k_2 in cal(K)$, the nonprincipal character $chi_(k_1 k_2)(p) = ((k_1 k_2) / p)$ has primitive inducing character $chi^*_(k_1 k_2) != chi_1$ of conductor $≤ 4 K_("tw")^2 = O(L^(20))$ and hence *no real zero in the effective Page zero-free region* $Re(s) > 1 - c_("P") / ln(4 K_("tw")^2)$.

== Lemma 2.2: Discrete Schur–Gershgorin bound across all fixed windows

Let $cal(P)_Z = (Z/2, Z] inter PP$ be any fixed ($k$-independent!) dyadic prime window with $ln Z ≥ c_Z W$ (covering both the $2 w_0 + 1 ≤ 2 c_0 ≤ L$ fixed offset bands $(2^(h-1), 2^h]$ around $c_0$ and the $J_("max") + 1 = O(ln L)$ fixed windows $cal(W)_j := (2^(j-1) floor(sqrt(N)/4), 2^j floor(sqrt(N)/4)]$). Notice that every prime $p in cal(P)_Z$ exceeds $6 K_("tw")$ for $N ≥ N_0$, so $(k / p) in {-1, +1}$ for every $k in cal(K)$, while $((-12 k N)/p) = 0$ occurs *only* if $p | N$ — at most $omega(N) ≤ (ln N)/(ln B) = (1 + o(1)) D^(2/3) / A$ primes in $cal(P)_Z$! In particular, the exact number of split primes in $cal(P)_Z$ satisfies
$
  abs({p in cal(P)_Z : ((-12 k N)/p) = +1}) = 1/2 (abs(cal(P)_Z) - abs({p in cal(P)_Z : p | N}) + sum_(p in cal(P)_Z) ((-12 k N)/p)),
$
where the zero-symbol contribution obeys $abs({p in cal(P)_Z : p | N}) / abs(cal(P)_Z) ≤ omega(N) / abs(cal(P)_Z) = exp(-Omega(W)) ≪ L^(-1)$.

For every distinct $k_1 != k_2 in cal(K)$, Lemma 2.1's uniform effective bound (applied at endpoints $Z$ and $Z/2$) gives absolute effective constants $c_1, c_2 > 0$ such that
$
  abs(sum_(p in cal(P)_Z) ((k_1 k_2) / p)) ≤ 2 Z exp(-c_1 sqrt(ln(Z/2))) ≤ Z exp(-c_2 sqrt(W)).
$
Form the $|cal(K)| times |cal(P)_Z|$ matrix $T_(k, p) := (k / p)$ and its symmetric $|cal(K)| times |cal(K)|$ Gram matrix $G := T T^*$, with entries $G_(k_1, k_2) = sum_(p in cal(P)_Z) ((k_1 k_2) / p)$ and diagonal $G_(k, k) = |cal(P)_Z| = pi(Z) - pi(Z/2) asymp Z / ln Z$. Because $sqrt(W) = Theta(L^(1/3) (ln L)^(1/6)) ≫ ln |cal(K)| = O(ln L)$, every row $ell^1$-norm satisfies
$
  R := max_(k_1 in cal(K)) sum_(k_2 in cal(K)) abs(G_(k_1, k_2)) ≤ |cal(P)_Z| + |cal(K)| dot Z exp(-c_2 sqrt(W)) = (1 + o(1)) |cal(P)_Z|.
$
Set $a_p := ((-12 N) / p) in {-1, 0, +1}$ for $p in cal(P)_Z$ (fixed, independent of $k$), so that $sum_(p in cal(P)_Z) ((-12 k N)/p) = (T a)_k$ and $norm(a)_2^2 ≤ |cal(P)_Z|$. By operator-norm duality $norm(T)_(2 -> 2)^2 = norm(T T^*)_(2 -> 2) ≤ R$ (certified in exact integer form by `SchurSpectral.schur_gershgorin_quadratic_bound`),
$
  1 / |cal(K)| sum_(k in cal(K)) abs(sum_(p in cal(P)_Z) ((-12 k N) / p))^2
  &= norm(T a)_2^2 / |cal(K)| \
  &≤ (R dot norm(a)_2^2) / |cal(K)|
  ≤ (1 + o(1)) |cal(P)_Z|^2 / |cal(K)|.
$

== Proof of Theorem 1(1)–(2): Window inclusion, Kalai factored sampling, and two-draw $L_infinity$ uniformity

*Property (1).* Applying Markov's inequality (`SchurSpectral.markov_count_le_sum`) with threshold $epsilon_0 := L^(-1)$ and a union bound over all $M_("win") = (2 w_0 + 1) + (J_("max") + 1) = O(L)$ fixed ($k$-independent) dyadic windows, the fraction of $k in cal(K)$ for which *any* window violates $abs(abs({p in cal(P)_Z : ((-12 k N)/p) = +1}) / abs(cal(P)_Z) - 1/2) > L^(-1)$ is at most $O(L) dot L^2 / |cal(K)| = O(L^(-7))$. Since $k$ is drawn uniformly from $cal(K)_0$ (without knowing $cal(K)$) and $|cal(K)| / |cal(K)_0| ≥ 1/2$, Property (1) holds with probability at least $1/2 - O(L^(-7)) ≥ 1/3$.

*Property (2a): Dyadic window inclusion and class-number lower bound.* Fix any $k in cal(K)_0$ satisfying Property (1), and let $j(k) in {0, dots.c, J_("max")}$ be the unique integer with $2^(j(k)) ≤ sqrt(k) < 2^(j(k)+1)$. Put $s_N := floor(sqrt(N)/4)$ and $t_k := 2^(j(k))$, so $cal(W)_(j(k)) = (t_k s_N / 2, t_k s_N]$ (for $j(k) ≥ 1$; and $(floor(s_N/2), s_N]$ for $j(k) = 0$). Then:
- *Upper bound:* Since $t_k^2 ≤ k$ and $16 s_N^2 ≤ N$, every pair $p_1, p_2 in cal(W)_(j(k))$ satisfies $16 p_1 p_2 ≤ k N$, hence $p_1 p_2 < 3 k N$ (`PrivateSwitch.dyadic_window_prod_bound`).
- *Lower bound:* For every $N ≥ 4096$, we have $s_N ≥ 16$, $N < 16(s_N + 1)^2$, and $k < 4 t_k^2$, whence `PrivateSwitch.dyadic_window_lower_bound` proves $k N < (9 t_k s_N)^2$, i.e. $t_k s_N / 2 > sqrt(k N) / 18 ≥ floor(L_k / 18)$. Thus $cal(W)_(j(k)) subset.eq (floor(L_k / 18), floor(L_k / 4)]$ and $|cal(W)_(j(k))| ≫ L_k / ln L_k$.

For any two distinct split primes $p_1 != p_2 in cal(W)_(j(k))$ with prime ideals $frak(p)_1 | (p_1)$, $frak(p)_2 | (p_2)$ in $cal(O)_k$, if $[frak(p)_1] = [frak(p)_2]$ or $[frak(p)_1] = [overline(frak(p)_2)]$, then $frak(p)_1 overline(frak(p)_2)$ or $frak(p)_1 frak(p)_2$ is principal, say $(x + y theta)$ with $x, y in ZZ$, giving $x^2 + 3 k N y^2 = p_1 p_2 < 3 k N$. This forces $y = 0$ and $x^2 = p_1 p_2$, impossible for distinct primes $p_1 != p_2$ (`PrivateSwitch.distinct_split_prime_classes`). Thus all split primes in $cal(W)_(j(k))$ lie in pairwise distinct classes modulo conjugation, proving unconditionally
$
  h = |Pic(cal(O)_k)| ≥ 1/2 (1/2 - O(L^(-1))) |cal(W)_(j(k))| ≫ L_k / ln L_k.
$

*Property (2b): Explicit $pp(ln N)$-time Kalai factored-integer class sampler and two-draw $L_infinity$ bound.* Every class in $cal(C)_k = Pic(cal(O)_k)$ has a unique canonical primitive positive-definite reduced binary quadratic form $(a, 2 r, c)$ of discriminant $-12 k N$, where $a c = r^2 + 3 k N$, $r$ is taken as the unique centered integer representative $r in (-a/2, a/2]$ (equivalently $2 r in (-a, a]$), $a ≤ c$, and at either boundary $|2 r| = a$ or $a = c$ we enforce Gauss's canonical tie-break $r ≥ 0$. In particular $1 ≤ a ≤ A_("max") := floor(2 sqrt(k N)) ≤ 2 L_k + 1$. Set $M := ceil((ln L_k)^5)$. One single-draw proposal runs as follows:
1. Run Kalai's descending-chain factored-integer generator [10] on $[1, A_("max")]$ using deterministic AKS primality tests [9] to obtain a uniformly random integer $a in [1, A_("max")]$ *together with its complete prime factorization* $a = product_j q_j^(e_j)$ in expected $pp(ln N)$ bit operations.
2. Compute $g_a := gcd(a, N)$. Since $A_("max") ≤ 2 L^5 sqrt(N) < N$ for $N ≥ N_0$, if $g_a > 1$ then $g_a$ is a verified proper divisor of $N$: the real algorithm halts immediately and outputs $g_a$, whereas the virtual comparison experiment of Section 2.5 records an early-split flag and simply restarts Step 1 (so $P$ is defined strictly on $gcd(a, N) = 1$ with zero subsequent rejection bias).
3. Otherwise $gcd(a, N) = 1$. Using $a = product_j q_j^(e_j)$, compute the exact number $w'(a)$ of solutions $r in (-a/2, a/2]$ to $r^2 equiv -3 k N mod a$ via Legendre symbols and Hensel lifting at each prime power $q_j^(e_j)$ ($pp(ln N)$ deterministic bit time). Since $gcd(a, N) = 1$ and $3 k$ is odd squarefree, $w'(a) ≤ 4 dot 2^(omega(a))$ (at most $4$ solutions mod $2^(e_2)$ and at most $2$ mod each odd prime power $q_j^(e_j)$).
4. Accept $a$ with probability $min(w'(a), M) / M$ (reject and restart Step 1 otherwise).
5. Sample one centered solution $r in (-a/2, a/2]$ uniformly among all $w'(a)$ solutions by solving $r^2 equiv -3 k N mod q_j$ via Las Vegas Tonelli–Shanks (unconditional, expected $pp(ln N)$ bit time), lifting to $q_j^(e_j)$ via Hensel, combining via CRT into $[0, a)$, and shifting $r |-> r - a$ if $2 r > a$.
6. Set $c := (r^2 + 3 k N)/a$; accept and return the class $x = (a, 2 r, c)$ iff $gcd(a, 2 r, c) = 1$, $a ≤ c$, and ($r ≥ 0$ whenever $2 r = -a$ or $a = c$); reject and restart Step 1 otherwise.

*Local root multiplicities and unconditional proposal mass.* For any positive integer $a ≤ A_("max")$, factor $a = product_j q_j^(e_j)$ and let $w'(a)$ be the number of centered solutions $r in (-a/2, a/2]$ to $r^2 equiv -3 k N mod a$. By CRT, $w'(a) = product_j w'_(q_j^(e_j))$ where:
- At every prime $q divides.not N$: if $q = 2$, $r^2 equiv -3 k N mod 2^e$ has at most $4$ solutions (since $-3 k N$ is odd); if $q$ is odd and $q divides.not 3 k$, Hensel lifting gives at most $2$ solutions; if $q | 3 k$ ($3 k$ is odd squarefree), $r^2 equiv -3 k N mod q^e$ has $1$ solution for $e = 1$ and $0$ solutions for $e ≥ 2$. Thus whenever $gcd(a, N) = 1$, $w'(a) ≤ 4 dot 2^(omega(a))$.
- At any prime $p | N$ with $p^e || a$ ($e ≥ 1$) and $v_p(N) = f ≥ 1$: if $e ≤ f$, the congruence $r^2 equiv 0 mod p^e$ holds iff $p^(ceil(e/2)) | r$, giving $p^(floor(e/2))$ solutions; if $e > f$, solutions exist only when $f$ is even, in which case writing $r = p^(f/2) r'$ gives at most $2 p^(f/2) ≤ 2 p^(floor(e/2))$ solutions. Hence for *every* $a ≤ A_("max")$ (even for non-squarefree $N$), $w'(a) ≤ 4 dot 2^(omega(a)) product_(p^e || a, p | N) p^(floor(e/2))$.

Before conditioning on acceptance, each canonical primitive reduced form $x = (a, 2 r, c) in cal(C)_k$ with $gcd(a, N) = 1$ is proposed by Steps 1–6 on $[1, A_("max")]$ with *exact unconditional probability*
$
  (1 / A_("max")) dot (min(w'(a), M) / M) dot (1 / w'(a)) = min(1, M / w'(a)) / (A_("max") M).
$
Let $Z := sum_(x in cal(C)_k, gcd(a(x), N) = 1) min(1, M / w'(a(x)))$, so the total acceptance probability per proposal is $p_("acc") = Z / (A_("max") M)$, and conditioning on acceptance yields $P(x) = min(1, M / w'(a(x))) / Z$ for every $x in cal(C)_k$ with $gcd(a(x), N) = 1$ (and $P(x) = 0$ if $gcd(a(x), N) > 1$).

Now bound $h - Z$ in two separate sums. First, for reduced forms with $gcd(a, N) > 1$, factor every integer $a in [1, A_("max")]$ with $gcd(a, N) > 1$ *uniquely* into its $N$-part $g > 1$ and its $N$-free part $m$:
$
  a = g dot m, quad op("rad")(g) | N, quad g > 1, quad gcd(m, N) = 1.
$
Because $gcd(g, m) = 1$ and $gcd(m, N) = 1$, multiplicativity gives $w'(a) = w'(g) w'(m)$ with $w'(m) ≤ 4 dot 2^(omega(m))$ (hence $sum_(m ≤ A_("max")/g) w'(m) ≪ (A_("max") / g) ln A_("max")$) and $w'(p^e) ≤ 2 p^(floor(e/2))$ for every prime power $p^e || g$ ($p | N$). At any prime $p ≥ B ≥ 16$,
$
  1 / p + sum_(e ≥ 2) (2 p^(floor(e/2))) / p^e
  = 1 / p + 2 / p dot (1 + 1/p) / (1 - 1/p) ≤ 4 / p.
$
Summing over all $g > 1$ with $op("rad")(g) | N$ via the exact Euler product (using $1 + x ≤ e^x$ and $e^y - 1 ≤ 2 y$ for $0 ≤ y ≤ 1$, as $4 omega(N)/B ≪ 1$) yields
$
  abs({x in cal(C)_k : gcd(a(x), N) > 1})
  &≤ sum_(g > 1, op("rad")(g) | N) w'(g) sum_(m ≤ A_("max")/g, gcd(m, N) = 1) w'(m) \
  &≪ A_("max") ln A_("max") (product_(p | N) (1 + 4 / p) - 1)
  ≪ (omega(N) / B) A_("max") ln A_("max") = exp(-A H + o(H)) h.
$
Second, for $gcd(a, N) = 1$, the truncation loss from $w'(a) > M$ is at most
$
  sum_(x in cal(C)_k, gcd(a(x), N) = 1) (1 - min(1, M / w'(a(x))))
  &≤ 1 / M sum_(a ≤ A_("max"), gcd(a, N) = 1) w'(a)^2 \
  &≤ 16 / M sum_(a ≤ A_("max")) 4^(omega(a))
  ≪ (A_("max") (ln A_("max"))^3) / (ln L_k)^5 = O((ln L_k)^(-1) h).
$
Hence $Z ≥ (1 - delta) h$ with $delta = O((ln N)^(-1))$, and $p_("acc") = Z / (A_("max") M) = Omega((L_k / ln L_k) / (L_k (ln L_k)^5)) = Omega((ln N)^(-6))$, so each accepted draw takes expected $O((ln N)^6)$ proposals and expected bit time $pp(ln N)$ (for $k in cal(E)_("tw")$; Section 3.3 caps every loop deterministically so bad twists also cost $pp(ln N)$!). The accepted distribution $P$ on $cal(C)_k$ satisfies $0 ≤ P(x) ≤ 1 / Z$ for every $x in cal(C)_k$, giving the $L^2$ bound (`SchurSpectral.two_draw_l2_cap_bound`)
$
  sum_(x in cal(C)_k) (P(x) - 1/h)^2 = sum_(x in cal(C)_k) P(x)^2 - 1/h ≤ 1/Z - 1/h = Delta / h, quad Delta := (h - Z)/Z ≤ delta/(1 - delta) = O((ln N)^(-1)).
$
Now draw *two* independent accepted classes $R_(i, 1), R_(i, 2) ~ P$ and set $T_i := red(R_(i, 1) R_(i, 2))$ (one form composition + reduction in $O(L^2)$ bit ops; still $pp(ln N)$ bit time, with *no* post-composition rejection in the virtual experiment). By Cauchy–Schwarz (`SchurSpectral.two_draw_convolution_linf_step`), for *every* $x in cal(C)_k$,
$
  abs(P^(*2)(x) - 1/h) = abs(sum_(y in cal(C)_k) (P(y) - 1/h)(P(x y^(-1)) - 1/h)) ≤ sum_(y in cal(C)_k) (P(y) - 1/h)^2 ≤ Delta / h,
$
establishing $(1 - Delta)/h ≤ P^(*2)(x) ≤ (1 + Delta)/h$ pointwise on $cal(C)_k$. Summing over the $K_(k N) = h / |cal(C)_k^2|$ preimages of each $J in cal(C)_k^2$ under $x |-> x^2$ gives identically $(1 - Delta)/|cal(C)_k^2| ≤ Pr(red(T_i^2) = J) ≤ (1 + Delta)/|cal(C)_k^2|$ for every $J in cal(C)_k^2$.

== Proof of Theorem 1(3): Good-prime dyadic-offset pairing, canonical-form coincidence, and exact $K_(k N)$ cancellation

Put $X_("norm") := floor(sqrt(N)/8)$ (independent of $k$, with $X_("norm") < sqrt(3 k N)/2$ for every $k ≥ 1$), $r := ceil(kappa d / 2)$, $k_0 := 2 r$ (even), $c_0 := floor((log_2 X_("norm"))/k_0) ~ W / (2 kappa c ln 2)$, $w_0 := floor(c_0 / m_b^2)$, and $e_0 := c_0 + w_0$, $Y_0 := 2^(e_0)$. The union of the $2 w_0 + 1$ fixed dyadic bands $(2^(h-1), 2^h]$ ($|h - c_0| ≤ w_0$) is the interval $(2^(c_0 - w_0 - 1), 2^(c_0 + w_0)] subset.eq [Y_0^(127/128), Y_0]$, every band is simultaneously covered by Property (1), and accounting for both $m_b$-rounding ($m_b ln 2 = lambda + O(1)$) and $w_0 / c_0 = O(m_b^(-2))$ gives $ln Y_0 = (1 + O(lambda^(-1))) W / (2 kappa c)$.

Let $cal(G) subset.eq PP$ be any subset of primes (fixed independently of the private draws — in Section 3.3, the set of descent-good primes supplied by Brox `U40` § 6) containing *at least $3/4 - o(1)$* of the primes in every band $(2^(h-1), 2^h]$ ($|h - c_0| ≤ w_0$; equivalently $≥ 3/4$ of $J_h := ((2^(h-1), 2^h] inter PP) backslash {p : p | N}$, since at most $omega(N) = exp(-Omega(W)) |cal(P)_(2^h)|$ primes divide $N$). By incorporating $cal(G)$ *before* counting and applying Cauchy–Schwarz, we avoid any invalid rare-event conditioning of the form $Pr(F | E) = 1 - o(1)$!

*Step 1 (Zero-sum dyadic offset tuples cancel $(ln Y_0)^r$ up to $exp(o(H))$).* Put $cal(T)_r := {(h_1, dots.c, h_r) in [c_0 - w_0, c_0 + w_0]^r : sum_(i=1)^r (h_i - c_0) = 0}$. Convolution with the indicator of the symmetric interval $[-w_0, w_0]$ preserves symmetry and unimodality around $0$, so the central sum $0$ is the most frequent among the $2 r w_0 + 1$ possible sums:
$
  |cal(T)_r| ≥ (2 w_0 + 1)^r / (2 r w_0 + 1).
$
For each split prime $p in cal(G) inter (2^(c_0 - w_0 - 1), 2^(c_0 + w_0)]$, fix one of the two conjugate prime ideals $frak(p)$ above $p$. Let $cal(B)_(0, r)(cal(G))$ be the set of squarefree integral ideal products $I = frak(p)_1 dots.c frak(p)_r$ whose $r$ distinct primes lie in $cal(G)$ and satisfy $p_i in (2^(h_i - 1), 2^(h_i)]$ for some $(h_1, dots.c, h_r) in cal(T)_r$. Since split primes have density $≥ 1/2 - O(L^(-1))$ (Property (1)) and non-good primes have density $≤ 1/4$ in every band $(2^(h-1), 2^h]$, each band contains $M_h(cal(G)) ≥ (1/4 - O(L^(-1))) |cal(P)_(2^h)| ≥ 2^h / (12 c_0) + r$ simultaneously split and $cal(G)$-good primes (for $N ≥ N_0$). Choosing $p_1, dots.c, p_r$ sequentially without replacement for each $(h_1, dots.c, h_r) in cal(T)_r$ yields at least $product_(i=1)^r (2^(h_i) / (12 c_0)) = 2^(r c_0) / (12 c_0)^r$ ordered prime tuples. Because each prime $p_i$ uniquely determines its dyadic band $h_i = ceil(log_2 p_i)$, each unordered ideal $I in cal(B)_(0, r)(cal(G))$ is counted at most $r!$ times. Hence
$
  |cal(B)_(0, r)(cal(G))|
  &≥ 1 / (r!) dot (2 w_0 + 1)^r / (2 r w_0 + 1) dot 2^(r c_0) / (12 c_0)^r \
  &= (2^(r c_0) / (r!)) dot 1 / (2 r w_0 + 1) dot ((2 w_0 + 1) / (12 c_0))^r.
$
Since $(2 w_0 + 1) / (12 c_0) ≥ 1 / (12 m_b^2)$ and $r = O(D^(1/3))$, the last two factors satisfy $(2 r w_0 + 1)^(-1) (12 m_b^2)^(-r) = exp(-O(D^(1/3) ln ln L)) = exp(-o(H))$: even with only $≥ 3/4$ good primes per band, the prime-density denominator $c_0^r asymp (ln Y_0)^r$ is cancelled up to an $exp(-O(D^(1/3) ln lambda))$ factor.

*Step 2 (Double-counting bound on non-coprime pairs).* Let $M_("min") := min_(|h - c_0| ≤ w_0) M_h(cal(G)) ≥ 2^(c_0 - w_0) / (12 c_0) = exp(Omega(W))$. Fix any $I_1 in cal(B)_(0, r)(cal(G))$ and any prime $p | Nm(I_1)$ (lying in band $h = ceil(log_2 p)$). For every $I_2 in cal(B)_(0, r)(cal(G))$ divisible by $p$, replacing $p$ by any split $cal(G)$-good prime $p' in (2^(h-1), 2^h]$ not dividing $Nm(I_2)$ yields a distinct ideal $I'_2 in cal(B)_(0, r)(cal(G))$ with the *exact same* balanced band tuple in $cal(T)_r$, and each $I'_2$ arises from at most $r$ choices of $I_2$ (the at most $r$ primes of $I'_2$ in band $h$). Thus $abs({I_2 in cal(B)_(0, r)(cal(G)) : p | Nm(I_2)}) ≤ (r / (M_h(cal(G)) - r)) |cal(B)_(0, r)(cal(G))|$. Summing over the $r$ primes of $I_1$ and all $I_1 in cal(B)_(0, r)(cal(G))$ gives
$
  abs({(I_1, I_2) in cal(B)_(0, r)(cal(G))^2 : gcd(Nm(I_1), Nm(I_2)) > 1}) ≤ (r^2 / (M_("min") - r)) |cal(B)_(0, r)(cal(G))|^2.
$

*Step 3a (Strict injectivity $Phi : cal(B)_0(cal(G)) -> cal(C)_k$).* Put $cal(B)_0(cal(G)) := {I_1 I_2 : I_1, I_2 in cal(B)_(0, r)(cal(G)), gcd(Nm(I_1), Nm(I_2)) = 1}$. Every $I in cal(B)_0(cal(G))$ is a squarefree integral invertible ideal with odd norm $a = Nm(I) ≤ 2^(2 r c_0) ≤ X_("norm") = floor(sqrt(N)/8) < sqrt(3 k N)/2$. Suppose $I, J in cal(B)_0(cal(G))$ satisfy $[I] = [J]$ in $cal(C)_k = Pic(cal(O)_k)$. Then $I overline(J) = (x + y theta)$ is principal for some $x, y in ZZ$ with $x^2 + 3 k N y^2 = Nm(I) Nm(J) ≤ X_("norm")^2 < 3 k N$. Since $Nm(I)$ and $Nm(J)$ are squarefree positive integers with $Nm(I) Nm(J) < 3 k N$, `PrivateSwitch.distinct_sqfree_norm_classes` forces $Nm(I) = Nm(J)$ and $y = 0$, hence $I overline(J) = (|x|) = (Nm(J)) = J overline(J)$; cancelling the invertible ideal $overline(J)$ gives $I = J$. Thus $Phi : cal(B)_0(cal(G)) -> cal(C)_k$ is strictly injective.

*Step 3b (Canonical reduced form coincidence and algorithmic norm acceptance).* Every $I in cal(B)_0(cal(G))$ is primitive of odd norm $a = Nm(I) ≤ X_("norm")$, hence $64 a^2 ≤ N$. Writing $I = (a, r + theta)$ with centered $r in (-a/2, a/2]$ and $c := (r^2 + 3 k N)/a$, `PrivateSwitch.small_norm_strictly_reduced` certifies $a < c$ strictly, and oddness of $a$ implies $|2 r| < a < c$ strictly! By Gauss's uniqueness theorem for reduced positive-definite primitive forms, $(a, 2 r, c)$ is *already* the unique canonical reduced representative of the ideal class $[I] in cal(C)_k$; in particular, the public norm of the reduced representative $J = red(I)$ equals $a = Nm(I)$ identically.

Define the public norm-acceptance event on canonical reduced forms $J = (a, 2 r, c) in cal(C)_k^2$:
$
  cal(A)_0(cal(G)) := {J = (a, 2 r, c) in cal(C)_k^2 : a ≤ X_("norm"), a = p_1 dots.c p_(k_0) " with distinct " p_j in cal(G) inter (2^(c_0 - w_0 - 1), 2^(c_0 + w_0)]}.
$
By the preceding paragraph, $Phi(cal(B)_0(cal(G))) inter cal(C)_k^2 subset.eq cal(A)_0(cal(G))$! (The algorithm tests only the public integer $a ≤ X_("norm")$ after factoring $a$ recursively, without needing to check ideal orientations or zero-sum band offsets; every prime factor $p_j | a$ of an accepted $J in cal(A)_0(cal(G))$ is automatically in $[Y_0^(127/128), Y_0] inter cal(G)$ and descends publicly modulo $N$.)

*Step 4 (Cauchy–Schwarz and exact algebraic cancellation of $K_(k N)$ for arbitrary $omega(N)$).* Partition $cal(B)_(0, r)(cal(G))$ into its counts $N_g$ across the $K_(k N) = |cal(C)_k / cal(C)_k^2|$ genus cosets $g in cal(C)_k / cal(C)_k^2$. Every coprime pair $(I_1, I_2)$ in the same coset $g$ satisfies $[I_1 I_2] in g^2 = cal(C)_k^2$, and each product $I_1 I_2 in cal(B)_0(cal(G))$ arises from at most $binom(2 r, r)$ ordered pairs $(I_1, I_2)$. By finite Cauchy–Schwarz (`SchurSpectral.principal_genus_pairing_lower`) and Step 2,
$
  |Phi(cal(B)_0(cal(G))) inter cal(C)_k^2|
  &≥ 1 / binom(2 r, r) (sum_g N_g^2 - (r^2 / (M_("min") - r)) |cal(B)_(0, r)(cal(G))|^2) \
  &≥ 1 / binom(2 r, r) (1 / K_(k N) - r^2 / (M_("min") - r)) |cal(B)_(0, r)(cal(G))|^2.
$
For a general $B$-rough composite $N$, by Gauss's genus theory for arbitrary (possibly nonmaximal) quadratic orders of discriminant $Delta = -12 k N$ (Cox [13, § 3.B]; Buchmann–Vollmer [14, Proposition 5.3.4 & Theorem 6.6.4]), $K_(k N) = |cal(C)_k[2]| = 2^(mu(Delta) - 1) ≤ 2^(omega(12 k N) + 1)$, and $omega(N) ≤ (ln N)/(ln B) = (1 + o(1)) D^(2/3) / A$, so $ln K_(k N) ≤ (ln 2) omega(12 k N) + O(1) = O(D^(2/3))$ is *not* $o(H)$. However, multiplying by $1 / |cal(C)_k^2| = K_(k N) / h$ *cancels $K_(k N)$ identically* (`SchurSpectral.genus_cancellation_lower`):
$
  Pr_(J ~ op("Unif")(cal(C)_k^2))[J in cal(A)_0(cal(G))]
  &≥ (K_(k N) / h) |Phi(cal(B)_0(cal(G))) inter cal(C)_k^2| \
  &≥ (1 - (K_(k N) r^2) / (M_("min") - r)) dot |cal(B)_(0, r)(cal(G))|^2 / (h binom(2 r, r)).
$
Since $ln(K_(k N) r^2) ≤ (1 + o(1)) (ln 2 / A) D^(2/3) + O(ln L) = o(W)$ (whereas $W = D^(2/3) ln L$) while $ln(M_("min") - r) = (1 - o(1)) W / (2 kappa c) = Theta(W)$, we have $(K_(k N) r^2) / (M_("min") - r) = exp(o(W) - Theta(W)) = exp(-Omega(W)) -> 0$ unconditionally for *every* $B$-rough composite $N$. For the class-number upper bound — valid for *arbitrary* (possibly nonmaximal) imaginary quadratic orders $cal(O)_Delta$ of discriminant $Delta = -12 k N = f^2 Delta_0 < -4$ ($Delta_0 < 0$ fundamental, conductor $f ≥ 1$) — Dirichlet's class-number formula $h(Delta_0) = (w(Delta_0) sqrt(|Delta_0|) / (2 pi)) L(1, chi_(Delta_0))$ combined with Cox [13, Theorem 7.24] and $w(Delta) = w(Delta_0) / [cal(O)_(Delta_0)^times : cal(O)_Delta^times] = 2$ (for every $Delta < -4$) yields the exact identity
$
  h(Delta)
  &= h(Delta_0) dot f / ([cal(O)_(Delta_0)^times : cal(O)_Delta^times]) product_(p | f) (1 - (Delta_0 / p) 1/p) \
  &= sqrt(|Delta|) / pi L(1, chi_(Delta_0)) product_(p | f) (1 - (Delta_0 / p) 1/p)
  ≪ sqrt(k N) (ln(12 k N))^2 ≪ L^7 X_("norm"),
$
using the elementary unconditional bound $L(1, chi_(Delta_0)) ≤ 2 + ln |Delta_0|$ and $product_(p | f)(1 + 1/p) ≪ ln ln(3 f) ≤ ln |Delta|$. Substituting Step 1, $(r!)^2 binom(2 r, r) = (2 r)! = k_0!$ (`SchurSpectral.double_factorial_binom_identity`), and $2^(2 r c_0) ≥ 2^(-k_0) X_("norm")$, and noting quantitatively that all secondary factors total $exp(-O(D^(1/3) ln lambda + ln L))$, we obtain
$
  Pr_(J ~ op("Unif")(cal(C)_k^2))[J in cal(A)_0(cal(G))]
  &≥ (1 - o(1)) dot (2^(2 r c_0)) / (h dot (2 r)!) dot exp(-O(D^(1/3) ln lambda)) \
  &≥ exp(-((kappa c)/3) H - O(D^(1/3) ln lambda)),
$
where Stirling gives $ln(k_0!) = k_0 ln k_0 - k_0 + O(ln k_0) = ((kappa c)/3) D^(1/3) lambda - ((kappa c)/3) D^(1/3) ln lambda + O(D^(1/3))$. Combining with Property (2)'s pointwise $(1 ± Delta)$-uniformity on $cal(C)_k^2$ yields $Pr(red(T_i^2) in cal(A)_0(cal(G))) ≥ (1 - Delta) exp(-((kappa c)/3) H - O(D^(1/3) ln lambda))$.

== Proof of Theorem 1(4): Virtual comparison experiment, well-defined evaluation, and injective switch

Since $N$ is odd, composite, and not a prime power, pick one prime divisor $p | N$ and put $u := p^e || N$, $v := N / u$; then $N = u v$, $u, v > 2$, and $gcd(u, 3 k v) = 1$ (since $N$ is $B$-rough and $3 k < B$). Set $U := (u + theta, -3 k v + theta)$ and $g := u - 3 k v + 2 theta$ in $cal(O)_k = ZZ[theta]$ ($theta^2 = -3 k u v$). Direct expansion (`PrivateSwitch.ideal_gen1_sq`, `ideal_gen1_gen2`, `ideal_gen2_sq`) gives $(u + theta)^2 = u g$, $(u + theta)(-3 k v + theta) = theta g$, and $(-3 k v + theta)^2 = (-3 k v) g$. Since $gcd(u, 3 k v) = 1$, these three products generate $(g)$, so $U^2 = (g)$ ($U in cal(C)_k[2]$ is invertible of norm $Nm(U) = u + 3 k v$).

*Well-definedness of $ev(gamma_i) mod N$ on every class in $G$.* Following Brown [5, Lemma 3.1], every class $[T] in cal(C)_k$ — even if its canonical reduced form $(a, 2 r, c)$ happens to satisfy $gcd(a, N) > 1$ — admits an equivalent integral representative $tilde(T)$ with $gcd(Nm(tilde(T)), N) = 1$: since $gcd(a, 2 r, c) = 1$, for each prime $p | N$ the quadratic $q(j) := a j^2 + 2 r j + c$ does not vanish identically mod $p$ and has at most $2 < B ≤ p$ roots mod $p$; choosing $j in ZZ$ avoiding all roots mod $p | N$ (by CRT) and setting $z := a j + r + theta$, the equivalent integral ideal $tilde(T) := (overline(z) / a) T$ satisfies $Nm(tilde(T)) = q(j)$ with $gcd(Nm(tilde(T)), N) = 1$.

Now set $L_i := tilde(T)_i^2$, so $gcd(Nm(L_i), N) = 1$, and write the canonical reduced ideal of $[L_i]$ as $J_i = (gamma_i) L_i$ with $gamma_i in K^times$. Because
$
  gamma_i dot Nm(L_i) cal(O)_k = gamma_i L_i overline(L_i) = J_i overline(L_i) subset.eq cal(O)_k,
$
the element $alpha_i := gamma_i dot Nm(L_i)$ is an exact algebraic integer in $cal(O)_k = ZZ[theta]$ while $Nm(L_i)$ is strictly invertible modulo $N$! Because $theta^2 = -3 k N equiv 0 mod N$, the map $ev : ZZ[theta] -> ZZ / N ZZ$, $ev(x + y theta) := x mod N$, is a ring homomorphism agreeing on conjugates ($ev(overline(alpha)) = ev(alpha)$). Hence
$
  ev(gamma_i) := ev(alpha_i) dot Nm(L_i)^(-1) mod N, quad
  h_i := ev(gamma_i) Nm(tilde(T)_i) mod N
$
are completely well-defined modulo $N$. Taking norms of $alpha_i cal(O)_k = J_i overline(L_i)$ yields $ev(alpha_i)^2 equiv Nm(alpha_i) = Nm(J_i) Nm(L_i) mod N$, and dividing by $Nm(L_i) = Nm(tilde(T)_i)^2$ gives $a_i = Nm(J_i) equiv h_i^2 mod N$. Replacing $tilde(T)_i$ by any other coprime representative $lambda tilde(T)_i$ multiplies $gamma_i$ by $lambda^(-2)$ and $Nm(tilde(T)_i)$ by $lambda overline(lambda)$, leaving $h_i$ invariant up to global sign mod $N$. *Crucial distinction between real and virtual tracking:* the existentially chosen coprime representative $tilde(T)_i$ (constructed via CRT using the unknown prime factors of $N$) exists strictly inside the *virtual comparison experiment* for the mathematical analysis. In the *real algorithm*, if any reduced form encountered during sampling, composition, or squaring satisfies $gcd(a, N) > 1$ (automatically $< N$ since $a ≤ A_("max") < N$), the real algorithm halts immediately with that verified proper factor; otherwise every reduced basis norm is already coprime to $N$, and at each unimodular basis-reduction step (of which there are $O(L)$ per binary form reduction; see [5, pp. 8–9]), the algorithm updates the scalar $ev(gamma_i) mod N$ *directly modulo $N$* in $O(L^2)$ total bit ops and $O(n_b)$ bits of working space — never computing CRT over unknown factors and never expanding unreduced rational multipliers!

*Virtual comparison experiment and injective switch.* Define the virtual experiment as follows:
- *Private randomness* draws independent pairs $R_(i, 1), R_(i, 2) ~ P$ (resampling early $gcd(a, N) > 1$ Kalai proposals as in Step 2 of Section 2.3), sets $T_i := red(R_(i, 1) R_(i, 2))$ (exact law $P^(*2)$ on $cal(C)_k$, with *zero* post-composition rejection), computes $J_i := red(T_i^2)$ and the well-defined private root $h_i$ via a deterministic coprime representative $tilde(T)_i$.
- *Public randomness* (field polynomials, descent coins, linear algebra) observes *only* $(J_1, J_2, dots.c)$ (never rejected Kalai proposals, $R_(i, 1), R_(i, 2)$, $T_i$, or $gamma_i$) and outputs a nonempty subset $S$ of accepted slots with $gcd(a_i, N) = 1$ and a public unit root $w in (ZZ / N ZZ)^times$ satisfying $w^2 equiv product_(i in S) a_i mod N$.

Condition on the entire public transcript $cal(T)_("pub")$ (fixing $(J_1, J_2, dots.c)$, $S$, $w$), choose the least index $i_0 in S$, and condition further on all other private slots ${T_j}_(j != i_0)$. By mutual independence of slots, the conditional law of $T_(i_0)$ on the fiber $cal(F)_(J_(i_0)) := {x in cal(C)_k : x^2 = J_(i_0)}$ is proportional to $P^(*2)(x)$. Translating $T_(i_0) |-> T_(i_0) U$ preserves $J_(i_0)$ (since $U^2 = (g)$ is principal) and hence fixes $cal(T)_("pub")$ and ${T_j}_(j != i_0)$ identically, while multiplying $h_(i_0)$ (up to global sign) by
$
  (u + 3 k v) / (u - 3 k v) equiv cases(-1 mod u, +1 mod v)
$
(`PrivateSwitch.private_switch_flip_mod_u`, `private_switch_keep_mod_v`; both $u ± 3 k v$ are units mod $N$ since $gcd(u, 3 k v) = 1$). Let $H(x) := h_(i_0)(x) product_(i in S backslash {i_0}) h_i mod N$. An element $x in cal(F)_(J_(i_0))$ fails to split $N$ iff $w equiv ± H(x) mod N$ (same sign mod $u$ and mod $v$); its translate $x U$ flips sign mod $u$ while preserving sign mod $v$, so $u | (w - H(x U))$ and $v divides.not (w - H(x U))$ (or vice versa with $+H(x U)$), making $gcd(N, w - H(x U))$ a verified proper divisor of $N$. Thus for every $omega(N) ≥ 2$, $x |-> x U$ injects failures $cal(F)_("fail")$ into successes $cal(F)_("ok") subset.eq cal(F)_(J_(i_0))$. Using $P^(*2)(x) ≤ ((1 + Delta)/(1 - Delta)) P^(*2)(x U)$ (`PrivateSwitch.weighted_half_success_from_pairing`),
$
  Pr("virtual splits " N | cal(T)_("pub"), {T_j}_(j != i_0)) = W_("ok") / (W_("ok") + W_("fail")) ≥ (1 - Delta) / 2 ≥ 1/3.
$
Finally, every sample path on which the real algorithm stops early at a proper divisor ($1 < gcd(a, N) < N$ during Kalai sampling, composition, squaring, or public root extraction) already succeeds, so $1["real splits " N] ≥ 1["virtual splits " N]$ pointwise, completing the proof of Theorem 1. #h(1fr)#box[$square$]

= Split high/low pure uniform-box descent and strong induction (Proof of Theorem 2)

Fix either pure uniform-box rational schedule $(C, delta_C, A, c, kappa, v_("hi"), a_("hi"), a_("lo"), h_*, s_("ex"))$ from Theorem 2 (Schedule A: $C = 29/4 = 7.25$, $h_* = 222$; Schedule B: $C = 87/10 = 8.70$, $h_* = 121$), with $v_("hi") = s_0 = 401/200$ and $s_("ex") = 101/100$ ($v_("bot") = 301/100$). Let $d$ be the least odd integer $≥ 3$ with $d^3 m_b ≥ c^3 n_b$, $t := d m_b$, $e_A := ceil((A/c) t)$, $B := 2^(e_A)$, $M := floor(N^(1/d))$, $k_0 := 2 ceil(kappa d / 2)$, and $c_0, w_0, e_0, Y_0$ as in Section 2.4.

== Two-regime uniform-box recurrence with strict upper height $h_* > eta_m$

Retain Brox's [4, § 2] elementary uniform integer coefficient distribution $F = F_0 + 2(w hat(F) + G R_(bold(c)))$ with $w in (W_("box"), 2 W_("box")]$, $bold(c) in [-H_("box"), H_("box")]^d$, $R_("box") := 2^(t ceil(sqrt(d)))$, $W_("box") := M^2 V_0^2 Y_1^2 R_("box")$, and $H_("box") := 2^(d + 20) d^(10) W_("box") Y_1^2 R_("box")$. Accounting for the $O(d^(-1/2))$ contribution of $R_("box")$, the $O(m_b^(-2))$ relative widening of $e_0 = c_0 + w_0$, and $m_b$-rounding ($m_b ln 2 = lambda + O(1)$), its normalized log-height satisfies
$
  ln(H_("box") M) / (d Lambda_d) = eta_m + O(lambda^(-1)) = eta_m + o(1) < h_*
$
strictly for all $N ≥ N_0$, because `UnconditionalSchedule.lean` certifies the strict rational reserves $eta_m = 221.5959 < h_* = 222 < 222.7244$ (Schedule A) and $eta_m = 120.5706 < h_* = 121 < 121.5984$ (Schedule B) — strictly absorbing all positive $o(1)$ contributions of $w_0$, $m_b$, $R_("box")$, $2^(d+20) d^(10)$, and $16(d+2)(2 H_("box") + 1)$ just as in Brox [4, § 2, Eq. (1)].

Define the split high/low level recurrence ($Y_i := 2^(e_i)$) using this *strict upper constant $h_*$*:
- *High levels ($e_i > ceil(sqrt(d)) t$):*
  $
    V_i := 2^(ceil(v_("hi") e_i)), quad
    e_(i+1) := max(e_A, ceil((h_* t + ceil(v_("hi") e_i)) / a_("hi"))).
  $
- *Low levels ($e_i ≤ ceil(sqrt(d)) t$):*
  $
    V_i := 2^(ceil(2 e_i + s_("ex") e_A)), quad
    e_(i+1) := max(e_A, ceil((h_* t + ceil(2 e_i + s_("ex") e_A)) / a_("lo"))).
  $
Consequently, for all $N ≥ N_0$, the deterministic height checks $16 d M H_("box") ≤ 2^(h_* d t)$ and $log_2(2 X_i) ≤ h_* d t + d log_2 V_i$ hold *deterministically and strictly* at every level ($X_i := 16(d + 2)(2 H_("box") + 1) M V_i^d$), forcing the exact finite inequalities
$
  log_2(2 X_i) / e_(i+1) ≤ a_("hi") d " (high levels), " quad
  log_2(2 X_i) / e_(i+1) ≤ a_("lo") d " (low levels),"
$
with $u_i = log_2(2 X_i) / e_(i+1) = Theta(d)$ uniformly across every level (including the transition level and clamp $e_(i+1) = e_A$).

== Complete analytic transfer across both regimes and multitape machine models

Theorem 2 operates exclusively on Brox's elementary uniform integer boxes [4, §§ 2–6] and avoids any unit-cost RAM assumption. Because splitting the descent into two parameter regimes alters the box exponent $V_i$ and step ratio $a_i$ across levels, we first verify explicitly every single parameter-dependent hypothesis of the imported `U100`/`U40`/`U14.1` analytic chain across *both* regimes and across the transition level $i_("tr")$ (where $e_(i_("tr")) > ceil(sqrt(d)) t ≥ e_(i_("tr")+1)$):

1. *Absolute vs. relative total-variation error (Brox `U14.1` § 2):* Before root conditioning, the uniform-box TV error against the ideal evaluation lattice is $O(1 / (Y_1^2 R_("box")))$. Conditioning on a unit-slope root mod $q ≤ Y_1$ multiplies this by $O(q)$, giving *absolute* conditional TV error $O(q / (Y_1^2 R_("box")))$. For any specified semismooth parent $ell ≤ Y_1$, its single-point mean is at least $ell^(-1) rho_("min")$ (where $rho_("min") ≥ exp(-(p_("lo") + r_* + o(1)) H)$), so the *relative* TV error against the individual parent mean is
$
  O(q ell / (Y_1^2 R_("box") rho_("min"))) ≤ O(1 / (R_("box") rho_("min"))) = exp(-Omega(sqrt(d) H)) = o(1),
$
and its $m$-th root ($m = 1000(j+10)^3 = O((ln D)^3) = o(sqrt(d))$) divided by $rho_("min")$ remains $o(1)$ uniformly on both high and low levels!
2. *Rational supply, Rosser–Iwaniec linear sieve, and multiplicative large sieve (Brox `U14.1` § 3):* With $K_("cell") = ceil(exp(D^(1/6) lambda^2)) = exp(o(H))$, the linear-sieve relative error $K_("cell") Y_i B^(s_0) ln B / V_i$ is $exp(-Omega(sqrt(d) H))$ on high levels and $≤ K_("cell") ln B dot B^(2.005 - 1 - 1.01) = exp(-0.005 A H + o(H)) -> 0$ on low levels. For the multiplicative large sieve $D^C K_("cell")^4 rho^(-1)(Y_i^4 / V_i^2 + Y_i^4 / M)$, the sharp Dickman estimate gives the asymptotic lower bound $rho ≥ exp(-(r_* + o(1)) H)$: on high levels $Y_i^4 / V_i^2 = Y_i^(-0.01) = exp(-Omega(sqrt(d) H)) ≪ rho$; on low levels $Y_i^4 / V_i^2 = B^(-2 s_("ex")) = exp(-2 s_("ex") A H) ≪ rho$ because $2 s_("ex") A - r_* ≥ 1.04 > 0$ strictly absorbs the $o(1)$ Dickman error. Top ratios $V_0^2 / M = M^(v_("hi")/kappa - 1) -> 0$, $4 R_0 = 2/kappa ≤ 0.625 < 1$, and $4 R_1 < v_("hi")/kappa$ hold strictly.
3. *Pair determinants, projection/chord geometry, semismooth progression lengths, and algebraic lower envelope (Brox `U14.1` § 4, `U100` §§ 1, 5):* On internal high levels ($Y_i ≤ Y_1$), the pair-determinant modulus ceiling is $K ≤ 16 V_i^2 ≤ 16 Y_1^(2 v_("hi"))$ with $theta.alt ≪ V_i^2$, and the separated-fraction guard $(5 v_("hi") + 1) R_1 < 1$ holds strictly ($0.4934$ / $0.3133$); on all low levels ($e_i ≤ ceil(sqrt(d)) t$), $V_i ≤ exp(O(sqrt(d) H)) = M^(o(1))$, so $K ≤ 16 V_i^2 = M^(o(1))$ and the separated-fraction ratio is $o(1) ≪ 1$. Across *both* high and low regimes, $log V_i asymp log Y_i$ (on low levels $V_i = Y_i^2 B^(s_("ex"))$ with $Y_i ≥ B$!), so:
   - Projection/chord/area ratio: $K / L_2 ≪ 2^d V_i^(2 - d) / (H_("box") M) = exp(-Omega(d log Y_i))$, keeping all lattice-counting and central-strip relative errors exponentially small;
   - Semismooth progression lower lengths (`B.9`): subtracting $O(log Y_i + log d)$ (from $Y_i, K, theta.alt, y^(C_X), d$) from $Theta(d log Y_i)$ leaves $log(lambda_1 / (4 Y_i)), log(lambda_2 / (2 Y_i K)) = Theta(d log Y_i) ≫ log(2 Y_(i+1))$, so $lambda_1 / (4 Y_i), lambda_2 / (2 Y_i K) ≥ 2 Y_(i+1)$ hold uniformly on both regimes;
   - Algebraic lower envelope $h_0 M 2^(-C d) V_i^d y^(-C_X) / (C(d+2) Y_i^2 V_i^2)$: its log-height is uniformly $Theta(d log Y_i)$ across both regimes and the transition level $i_("tr")$, the upper/lower log-endpoint ratio tends uniformly to $1$, $u_i asymp d$, $y in [(ln x_+)^(21), x_-^(1/100)]$, and $(1 - beta_i) log Y_i = O(log D)$ uniformly at every level!
4. *Local Bonferroni cutoffs, shared rational environment $g$, common-determinant summation, and $≥ 3/4$ good-parent pool (Brox `U100` §§ 2.1, 3–7, `U40` §§ 3–6):* Let $g ~ bar(mu)$ denote Brox's shared rational environment (`U100` § 2.1, drawn in Stage 1 independently of $k$), and let $cal(E)_("rat")$ denote Brox's common rational environment event (written $G$ in `U100` § 2.1 / `U14.1` § 3; we use $cal(E)_("rat")$ to distinguish it cleanly from the class group $cal(C)_k = Pic(cal(O)_k)$), which controls whole-box counts, cell upper bounds, and thin-determinant strip bounds simultaneously across all levels and broad bands with probability $Pr(cal(E)_("rat")) = 1 - o(1)$ by item (2) above. With $j = O(ln D)$ across both regimes, put $A_("conc") := (j + 10)^3 = O((ln D)^3)$, $m := 1000 A_("conc") = D^(o(1))$, and set the exact `U100` § 3 cutoffs $z := D^(8 A_("conc")), Q_o, eta, U, E_c, nu$: then $log z = D^(o(1)) ≪ log B ≤ log Y_(i+1)$, $log(S_0 E_c) = o(d log Y_i)$, $log B_nu = o(d log Y_i)$, $-log E_nu ≫ m C H + log K$, $log eta^(-1) = o(log Y_(i+1))$, and the hierarchy $D^(1/4) ≫ D^(1/6) lambda^2 ≫ A_("conc")(ln D)^2$ remains strict across both regimes. Conditioned on $g in cal(E)_("rat")$, in Brox `U40` (S6)–(S7) the exceptional parent-in-modulus sum is $O((ln K) P^(-1/4)) = O(sqrt(d) H exp(-A H / 4)) = o(1)$ uniformly across both regimes; both algebraic and rational saddles exceed any fixed $beta_0 < 1$ eventually, so the common-determinant convolution (`U100` § 5.3, `U40` (S8)–(S11)) applies verbatim. In Brox's linear bad-child recursion (S12)–(S14), the deterministic profiles $B_i(q)$ depend only on the fixed cutoffs $Y_i, Y_(i+1), X_i$, and $W_(i+1)/W_i ≤ D^C$ uses solely $Y_(i+1)^(gamma_(i, e)) = D^(O(1))$, which holds through the transition level $i_("tr")$. Iterating (S14) gives $delta_1 ≤ D^(-A_("conc"))$. Conditionally on $g in cal(E)_("rat")$, Stage 1 samples $J = 2^(m_b^2)$ independent raw uniform-box polynomials $cal(F) = (F^{(1)}, dots.c, F^{(J)})$ from $(W_("box"), 2 W_("box")] times [-H_("box"), H_("box")]^d$, retaining any slot failing the derivative/shape guards (`A.2`, `H.18–H.19`, probability $O(H_("box")^(-1))$) as a *charged failed slot* without resampling (matching Brox `U100` § 7 & `U40` § 6 verbatim). By Brox `U40` § 6 + `U100` § 7, uniformly for every $g in cal(E)_("rat")$, the concentration event $cal(E)_("conc")$ — asserting that in every dyadic offset band $J_h := ((2^(h-1), 2^h] inter PP) backslash {p : p | N}$ ($|h - c_0| ≤ w_0$), *at least three quarters ($≥ 3/4$) of the primes in $J_h$* satisfy the pooled usable count ($≥ J tau / 2$) and total count ($≤ 5 J tau / 4$) inequalities simultaneously across all $2 w_0 + 1 ≤ L$ bands — satisfies $Pr(cal(E)_("conc") | g) = 1 - o(1)$!

*Explicit 10-tape reversed-push LIFO realization of Schedule A (`7.25`) vs. Brox's model in Schedule B (`8.70`).* Schedule B (`8.70`) inherits Brox's conservative non-streamed multitape frame-copy and cubic LLL model [4, §§ 5–6] verbatim, requiring zero new tape-layout analysis. Schedule A (`7.25`) lowers the leading constant via a fixed *10-tape* multitape Turing-machine architecture (zero unit-cost RAM) with an explicit amortized head-movement bound and exact top-vs-internal rational cofactor matching:
- *Exact top-level vs. internal-level rational cofactor predicate:* At the *top level ($i = 0$)* descending a target rational prime $p in J_h$, every lattice proposal $(r_k, Q_k)$ already satisfies $p | (r_k + Q_k M)$ [4, § 2], so we set the *normalized rational cofactor* $u_k := |r_k + Q_k M| / p$ (one exact integer division in $O(n_b (ln n_b)^2)$ bit ops per proposal); at every *internal level ($i ≥ 1$)* descending an algebraic prime ideal above $q$, the target prime divides $F(r_k, Q_k)$ rather than the rational value, so we set $u_k := |r_k + Q_k M|$. Bernstein's 1-bit batch predicate `is_B_rough(Q_k) && is_B_smooth(u_k)` thus matches KeyBreak / Brox `U14.1`'s exact rational acceptance condition identically on *both* top and internal levels (never rejecting top candidates due to the target prime $p > B$!).
- *Exact block size & reversed-push LIFO compaction (Tapes 1–3, Tape 9):* Each $B$-proposal block for an active input $m ≤ N$ holds $B(m)$ tuples $(r_k, Q_k, u_k)$ (each integer of bit length $≤ log_2(2 M V_0) ≤ O(n_b)$), their balanced binary product trees (level-by-level overwriting, total bit length per level $≤ C_1 B(m) n_b$), and the top-down $P_(B(m))$ remainders (bit length $O(B(m) H(m)) ≪ B(m) n_b$), giving uniform block tape length $L_("blk")(m) := C_1 B(m) n_b = exp((A + o(1)) H(m))$. For each search state $u$, a single block executes in five sequential passes on Tapes 1–3:
  1. Generate $B(m)$ proposals $(r_k, Q_k)$ and cofactors $u_k$ on Tapes 1–3 and run Bernstein's product/remainder trees [11] via Schönhage–Strassen 3-tape multiplication [12] ($O(L_("blk")(m) pp(n_b)) = O(B(m) pp(n_b))$ bit ops and head moves).
  2. Scan the $B(m)$ 1-bit verdicts in *reverse order* $k = B(m), B(m) - 1, dots.c, 1$ (one single rewind pass of length $L_("blk")(m)$!), pushing every surviving pair $(r_k, Q_k)$ (size $O(n_b)$ bits each) onto the top (right end) of *Tape 9* (the pure LIFO survivor & state-descriptor stack). Because survivors are pushed in reverse order, the *rightmost* entry of Tape 9 is the exact first survivor $k_1$ (smallest $k$)!
  3. *Erase and rewind Tapes 1–3 completely back to cell $0$* (one pass of length $L_("blk")(m)$) *before* invoking any child descent or recursive factoring call! Consequently, Tapes 1–3 are *100% empty* whenever any child or recursive call begins — no two $B$-proposal blocks ever coexist on Tapes 1–3, and no interrupted block is ever copied or crossed!
  4. Pop survivor $k_1$ from the right end of Tape 9 in $O(n_b)$ head moves, run its recursive factoring calls ($|F(r_(k_1), Q_(k_1))|$ and rate-zero $u_(k_1) ≤ 2 M V_0 = N^(o(1))$) and adaptive child descents (using the empty Tapes 1–3 and the right end of Tape 9!). Upon return, Tape 9's head rests *immediately* at survivor $k_2$ (resumption cost: $O(n_b)$ head moves — *zero crossing of any deeper stack frame*!).
  5. If state $u$ hits $q_s$ verified candidates or $r_A$ algebraic calls before exhausting the block's survivors, pop and discard the remaining unvisited survivors of that block from the right end of Tape 9 (exact head movement already amortized to the push in step 2!).
- *Exact amortized head-movement accounting across all 10 tapes:*
  - *Tapes 1–7:* During Stages 2–3, Tapes 1–3 are erased to cell $0$ after every block; total head movement per block is $O(B(m) pp(n_b))$. During Stage 4 (once all descents finish and Tapes 1–7 are empty), Tapes 1–7 execute *Brown's exact 7-tape randomized Wiedemann solver* [5, Lemma E.1, pp. 57–58] and streamed Hensel lifting [5, App. E.2–F] in $exp((2 A + o(1)) H)$ physical transitions.
  - *Tape 8 (Read-only epoch setup stack for $P_B$ and polynomials):* For input $N$, stores $P_(B(N))$ (size $O(B(N) H(N))$) and the $J$ polynomials (size $J pp(n_b)$); read and rewound once per block ($O(B(N) H(N))$, charged to that block). A nested recursive call on $m' < m$ (with $H(m') ≤ theta_("guard")^(1/3) H(m)$ or $o(H(m))$) appends its own $P_(B(m'))$ strictly to the right of $P_(B(m))$'s end marker, operates strictly to the right of that marker, and erases/rewinds back to that marker on return: total head moves on Tape 8 inside call $m'$ are charged entirely to $m'$ (zero crossing of $P_(B(m))$!).
  - *Tape 9 (Pure LIFO stack of state descriptors & reversed block survivors):* Every push and pop operates strictly at the right end of Tape 9 in $O(n_b)$ head moves — *zero traversal across deeper frames ever occurs!* Total head movement on Tape 9 over an epoch is $O(n_b dot ("#states" + "#raw proposals")) = exp((v_("raw,lo") + o(1)) H)$.
  - *Tape 10 (Strict append-only surviving-relation tape):* Head moves strictly right during Stages 2–3 (total length $≤ R_("rows") pp(n_b) = exp((A + o(1)) H)$), then rewinds *once* at Stage 4 into Tapes 1–7.
- *Pointwise coupling to Brox's adaptive stopped stream:* On any fixed infinite coin tape $xi = (xi_1, xi_2, dots.c)$ for state $u$, Brox's unbatched stream evaluates `accept(xi_k)` sequentially and halts at stopping index $tau_u ≤ r_s$; our reversed-push blocked procedure reads $(xi_1, dots.c, xi_(B ceil(tau_u / B)))$ in chunks of $B$, computes the exact same Boolean predicate `accept(xi_k)`, pops survivors in exact ascending order $k = 1, 2, dots.c$, halts at the *exact same* stopping index $tau_u$, and emits the *identical* accepted proposals and adaptive child calls pointwise on every coin tape $xi$!

Summing block costs over all $M_("states") ≤ exp((s + o(1)) H)$ adaptive search states gives total multitape bit cost $≤ (M_("states") B + sum_u "#proposals"(u)) pp(n_b) = exp(max(s + A, v_("raw,hi"), v_("raw,lo")) H + o(H))$, where $s + A = 2.6952 ≪ 7.25$ and $v_("raw,lo") = 7.23047 < 7.25 - 0.0104$. Table 1 summarizes all seven audited obligations.

#block(breakable:false)[
#set text(size:8.15pt)
#set par(justify:false,leading:.38em)
#table(columns:(1.15fr,1.45fr,2.90fr),align:left,inset:3.4pt,
 table.header(table.cell(fill:pale)[*Obligation*],table.cell(fill:pale)[*Imported source*],table.cell(fill:pale)[*Explicit verification across high & low regimes (with all prefactors)*]),
 [1. Linear sieve (denominators)],[Rosser–Iwaniec (`s_0 = 401/200`), Brox [4, § 3] (`K_("cell") = ceil(exp(D^(1/6) lambda^2))`)],[Require $K_("cell") Y_i B^(s_0) ln B / V_i = o(1)$, where $K_("cell") ln B = exp(o(H))$. High levels: $Y_i B^(s_0)/V_i = Y_i^(-1.005) B^(2.005) = exp(-Omega(sqrt(d) H)) -> 0$. Low levels: $Y_i B^(s_0)/V_i ≤ B^(s_0 - 1 - s_("ex")) = B^(-0.005) = exp(-0.005 A H) ≪ K_("cell")^(-1)(ln B)^(-1)$.],
 [2. Multiplicative large sieve],[Brox [4, § 3] (`U100` § 2.1, `B.19–B.20`)],[Require $D^C K_("cell")^4 rho^(-1) (Y_i^4 / V_i^2 + Y_i^4 / M) = o(1)$ with $D^C K_("cell")^4 = exp(o(H))$ and $rho ≥ exp(-(r_* + o(1)) H)$, yielding $Pr(cal(E)_("rat")) = 1 - o(1)$ for $g ~ bar(mu)$. Low: $2 s_("ex") A - r_* ≥ 1.04 > 0$. Top ratios: $V_0^2/M -> 0$, $4 R_0 ≤ 0.625 < 1$, $4 R_1 < v_("hi")/kappa$.],
 [3. Smooth-in-AP & geometry],[Hildebrand–Tenenbaum, Drappeau, Harper via Brox [4, § 4] (`U100` §§ 1, 5)],[Pure uniform boxes only (zero `(B.1)` / zero GRH). High ($Y_i ≤ Y_1$): $(5 v_("hi") + 1) R_1 ≤ 0.4934$ (A) / $0.3133$ (B). Low: $V_i = M^(o(1))$, $K ≤ 16 V_i^2 = M^(o(1))$. Both regimes: $K/L_2 = exp(-Omega(d log Y_i))$, $lambda_1/(4 Y_i), lambda_2/(2 Y_i K) ≥ 2 Y_(i+1)$, $u_i asymp d$, $(1 - beta_i) log Y_i = O(log D)$ through $i_("tr")$.],
 [4. Concentration & $≥ 3/4$ good parents],[Brox [4, § 4] (`U100` §§ 3–7, `U40` §§ 3–6, (S6)–(S14))],[Absolute conditional TV error $O(q / (Y_1^2 R_("box")))$ gives relative individual-parent error $O(1/(R_("box") rho_("min"))) = exp(-Omega(sqrt(d) H))$. Given $g in cal(E)_("rat")$, `U100` § 3 cutoffs & `(S6)–(S14)` hold through $i_("tr")$ ($j = O(ln D)$), giving $Pr(cal(E)_("conc") | g) = 1 - o(1)$ ($≥ 3/4$ good primes in every $J_h$).],
 [5. Search-state & call caps],[Brox [4, § 5] (`H.4`, `H.15`)],[Retain Brox's exact deterministic state cap $M_("att") (q_s(n_b + 1) + 1)^(O(j)) = exp((s + o(1)) H)$ and algebraic call quota $r_A$ (exact recursive calls, no inherited timeout). High-level algebraic calls $≤ exp((v_(A, "hi") + o(1)) H)$; low-level & rational calls $≤ exp((v_(A, "lo") + o(1)) H)$; raw proposals $≤ exp((v_("raw,lo") + o(1)) H)$.],
 [6. Multitape bit-operation model],[Schedule B: Brox [4, §§ 5–6]; Schedule A: 10-tape reversed-push LIFO [11, 12] + [5, Lemma E.1, App. E.2–F]],[Zero unit-cost RAM. Schedule B pays Brox's exact non-streamed charges: $max(3 A, v_("raw,lo") + 2 A, v_("raw,hi") + 2 A, v_("raw,lo") + A, v_("raw,lo") + 2 c/3, 28 c, A + 2 c, v_(A, "lo")) = 8.676246 < 8.70 - 0.0217$. Schedule A uses exact top cofactor $u_k = |r_k + Q_k M|/p$, 10-tape reversed-push LIFO (zero parent crossing!), 7-tape randomized Wiedemann + streamed Hensel: $max(2 A, s + A, s + 2 c/3, v_("raw,lo"), v_("raw,hi"), 28 c, A + 2 c, v_(A, "lo")) = 7.230469 < 7.25 - 0.0104$.],
 [7. Individual square-class separation],[KeyBreak `E.3`/`E.27`/`F.7`/`H.7` via Brox [4, § 5] & `U100` § 8],[For every fixed $(g, cal(F))$, fresh probes at rate $28 c$ satisfy $Pr(cal(E)_("sep") | g, cal(F)) ≥ 1 - o(1)$ uniformly. Per-field probe + *per-field norm-parity* columns (inside a priori ceiling $C_("max")$) eliminate nonrational AND rational square classes *individually* in each field $K_m$; global rational columns close $w_("rat")^2$.],
)
]

== Strong induction, five-stage epoch closure, true rate slacks, and deterministic backup

We prove by strong induction on $N$ that the algorithm terminates deterministically in finite worst-case time, outputs the exact prime factorization of $N$, and has expected bit complexity $EE[T_("total")(N)] ≤ C_0 exp((C + epsilon(N)) H(N))$ with $epsilon(N) -> 0$ ($C in {7.25, 8.70}$).

*Base cases and pre-filtering.* For $N < N_0$ (fixed effective threshold $≥ 4096$), deterministic trial division and AKS [9] factor $N$ in $O(1)$ time. For $N ≥ N_0$: (i) deterministic AKS tests primality in $pp(n_b)$ bit time; (ii) deterministic perfect-power detection reduces any $N = m^e$ ($e ≥ 2$) to one recursive call on $m ≤ sqrt(N)$; (iii) deterministic trial division / segmented sieve up to $B = exp((A + o(1)) H)$ (rate $A < C$) strips all prime factors $≤ B$ and recurses on the reduced cofactor. Thus we may assume $N ≥ N_0$ is odd, $B$-rough, composite, and not a perfect power.

*Five-stage independent epoch with complete deterministic step caps, three-tier abort discipline, and $K_("back") = 12 n_b$ fallback.* Put $eta_1(N) := lambda^(-1/2) -> 0$, so $eta_1(N) H(N) = D^(1/3) lambda^(1/2)$. Quantitatively, every secondary error term across Theorem 1(3) and column counting is strictly dominated by $eta_1(N) H(N)$: because $m_b = floor(log_2 n_b) + 1$ gives $m_b ln 2 = lambda + O(1)$ and $t ln 2 = c H + O(D^(1/3))$, we have $ln B = A H + O(D^(1/3))$ and $ln R_("rows") = A H + O(D^(1/3))$ (since $J = 2^(m_b^2) = exp(O(lambda^2)) ≪ exp(O(D^(1/3)))$), while Steps 1–4 of Section 2.4 and Stirling incur at most $O(D^(1/3) ln lambda + ln L)$. Crucially, $O(D^(1/3) ln lambda + D^(1/3)) = o(D^(1/3) lambda^(1/2)) = o(eta_1(N) H(N))$!

To ensure *deterministic worst-case termination on every single infinite random tape* AND *uniform polynomial bit cost even on bad twists $k in.not cal(E)_("tw")$*, every randomized sampling primitive inside an epoch carries an explicit finite deterministic cap (with *no* algorithmic restart altering the law inside a Kalai chain):
- *Binary index rejection (all uniform draws):* Every uniform draw from a finite range — including $k in cal(K)_0$, Brox's polynomial coefficients $(w, bold(c))$, geometric point sampler (`A.3`), probe sampler (`F.7`), and Schedule A's randomized Wiedemann packet (`Lemma E.1`) — is capped at $2 n_b$ coin blocks per draw (failure probability $≤ 2^(-2 n_b)$);
- *Inner Kalai descending chain:* Each single continuous chain $A_("max") ≥ r_1 ≥ r_2 ≥ dots.c ≥ 1$ is capped at $v_("Kal") := 8 n_b^2$ steps (no algorithmic restart occurs inside a chain; analytically, dividing the continuous chain into $2 n_b$ segments of length $4 n_b$ and applying Markov's inequality to each segment using memorylessness of the uniform bound gives failure probability $≤ 2^(-2 n_b)$ while agreeing *identically* with the uncapped chain whenever length $≤ 8 n_b^2$);
- *Outer Kalai chain retries (to obtain one uniform factored $a in [1, A_("max")]$):* Each single chain succeeds with probability $≥ (1/2) c_(A_("max")) ≥ (1/2)(2 n_b)^(-4)$ (where $c_B = product_(p ≤ B)(1 - 1/p) ≥ (b + 2)^(-4)$ as in [5, p. 11]); capping at $R_("Kal") := 64 n_b^5$ independent chains gives failure probability $≤ (1 - (32 n_b^4)^(-1))^(64 n_b^5) ≤ e^(-2 n_b) < 2^(-2.8 n_b)$;
- *Tonelli–Shanks nonresidue search:* Capped at $s_("TS") := 2 n_b$ trials per prime factor (failure probability $≤ 2^(-2 n_b)$);
- *Outer class-form proposals (for each $R_(i, 1)$ or $R_(i, 2)$):* Capped at $R_("prop") := ceil(n_b^8)$ factored-$a$ proposals (for $k in cal(E)_("tw")$, $p_("acc") = Omega(n_b^(-6))$, failure probability $≤ exp(-Omega(n_b^2)) ≪ 2^(-2 n_b)$).

We explicitly distinguish *three levels of failure/abort*:
- *(i) Local slot / search-state failure (does NOT abort the epoch):* If a candidate slot $J_i$ fails $a_i ≤ X_("norm")$, fails $a_i in cal(A)_0$, or if any prime $p_j | a_i$ exhausts its per-state descent caps ($q_s, r_s, r_A$), that single slot $i$ is discarded and the epoch continues cleanly to slot $i + 1$ (preserving the full $M_("att")$-slot stream for Chernoff!).
- *(ii) Epoch-level abort:* Only if one of the exponentially rare finite sampling caps above triggers, or fewer than $R_("rows")$ completed rows are collected after all $M_("att")$ slots, or Stage 4's linear solver / square-root verification fails does the current epoch abort and proceed to the next independent epoch.
- *(iii) Backup trigger:* Only if $K_("back") := 12 n_b$ consecutive independent epochs all fail to split $N$ does the machine execute deterministic trial division up to $floor(sqrt(N))$.

Each epoch executes five stages with fresh independent coins:
1. *Twist, shared rational environment $g$, field pool $cal(F)$, probes, and a priori column ceiling $C_("max")$:* Sample $k in cal(K)_0$ uniformly (Theorem 1). Independently sample Brox's shared rational environment $g ~ bar(mu)$ (`U100` § 2.1). Conditionally on $g$, sample Brox's public pool $cal(F) = (F^{(1)}, dots.c, F^{(J)})$ of $J = 2^(m_b^2)$ uniform-box degree-$d$ polynomials (charging rejected slots without resampling). Conditionally on $(g, cal(F))$, run Brox's random quadratic-character probe sampler (`F.7`, checked prime by deterministic AKS [9], rate $28 c < C - delta_C$) using fresh independent coins. Fix *a priori* the deterministic column ceiling
   $
     C_("max") := (B + 1) + J dot ((d + 1) B + C_("probe") + C_("bad")) = exp(A H + O(D^(1/3))), quad R_("rows") := C_("max") + 1,
   $
   where $B + 1$ covers the global rational factor base $≤ B$ plus sign, $J (d + 1) B$ covers for *each individual field $m in {1, dots.c, J}$* its small good degree-$1$ ideals ($≤ d B$) *plus its own per-field rational norm-prime & sign parity columns* ($≤ B + 1$), $C_("probe") ≤ S^* pp(n_b) ≪ B$ caps the per-field character probes, and $C_("bad") := ceil(4 d^2 h_* t) = pp(n_b)$ deterministically upper-bounds all ramified/leading-coefficient bad primes of $F^{(m)}$ (since $omega(op("disc")(F^{(m)}) a_d^{(m)}) ≤ O(d^2 h_* t)$ — hence even late-registered bad-prime columns [4, `U100` § 8] can never exceed $C_("max")$!). In Schedule A, precompute $P_B$ on Tape 8 (rate $A < C - delta_C$).
2. *Candidate class draws, $a_i ≤ X_("norm")$ pre-filter, and coordinate factorizations:* Draw $M_("att") := ceil(exp((s + eta_1(N)) H))$ independent private slots $T_i = red(R_(i, 1) R_(i, 2))$ via Theorem 1(2) (each draw deterministically capped at $pp(n_b)$ bit ops for *every* $k in cal(K)_0$, good or bad; halt immediately with a verified proper divisor if any $1 < gcd(a, N) < N$ occurs). For each canonical reduced form $J_i = (a_i, 2 r_i, c_i)$, *first* check $a_i ≤ X_("norm") = floor(sqrt(N)/8)$ in $O(n_b)$ bit ops and discard immediately if $a_i > X_("norm")$. Only when $a_i ≤ X_("norm")$, invoke the factoring algorithm recursively with *fresh independent coins* (exact call, no inherited timeout) to factor $a_i$; retain $J_i$ iff $a_i = p_1 dots.c p_(k_0)$ with $k_0$ distinct primes in $(2^(c_0 - w_0 - 1), 2^(c_0 + w_0)]$.
3. *Multilevel descent:* For each retained hit $J_i$ (until collecting $R_("rows") = C_("max") + 1$ completed rows), run `U14.1`'s deterministic-cap descent on each $p_j | a_i$ using *fresh independent descent coins* $omega_i^("desc")$ for slot $i$, checking deterministically that every high-level algebraic call satisfies $X_i ≤ ceil(N^(theta_("guard")))$ (as in Brox [4, § 6]) and every low-level / surviving-rational call satisfies $X_i ≤ N^(o(1))$:
   - *High-level algebraic subcalls ($e_i > ceil(sqrt(d)) t$):* $log_2 X_i ≤ h_* d t + d ceil(v_("hi") e_0) ≤ theta_("guard") n_b$, count $≤ exp((v_(A, "hi") + o(1)) H)$.
   - *Low-level algebraic subcalls ($e_i ≤ ceil(sqrt(d)) t$) and Schedule-A surviving rational cofactors ($u_k ≤ 2 M V_0$):* input log-size $o(L)$ (rate zero by strong induction), count $≤ exp((v_(A, "lo") + o(1)) H)$.
4. *Linear algebra, individual-field square-class elimination, and verified public square root:* Once $R_("rows") = C_("max") + 1$ completed rows are collected, the final binary matrix $B$ has $M := R_("rows")$ rows (every row corresponding to a distinct accepted private slot $i$) and $C_0 ≤ C_("max") < M$ columns, guaranteeing $r := op("rank")(B) ≤ C_0 < M$ and $dim ker B^t = M - r ≥ 1$ deterministically! Find a nonzero binary kernel vector $S in ker B^t backslash {0}$:
   - *Schedule B:* Deterministic Gaussian elimination (rate $3 A$, failure probability $0$).
   - *Schedule A:* Brown's 7-tape *randomized* Wiedemann solver [5, Lemma E.1, pp. 57–58] on Tapes 1–7 (rate $2 A$) over $FF_(Q')$ ($Q' = 2^j$, $j = ceil(log_2(64 M^2))$), *without requiring a marked coordinate*: preconditioning $T = D_1 B D_2 B^t$ succeeds except w.p. $≤ 2 r / Q'$ (giving complementary projection $pi$ onto $ker B^t$); since $dim ker B^t ≥ 1$, *some* coordinate $i_* in {1, dots.c, M}$ does not vanish identically on $ker B^t$, so $Pr(pi v = 0) ≤ Pr((pi v)_(i_*) = 0) = 1 / Q'$ (without the algorithm needing to know $i_*$!); Hankel detection succeeds except w.p. $≤ m / Q'$; Euclidean recovery outputs $q(T) v = q(0) pi v in ker B^t backslash {0}$ over $FF_(Q')$, at least one of whose $j$ binary bit-planes is a verified nonzero binary vector $S in ker B^t backslash {0}$. Total solver failure probability is $≤ (2 r + 1 + m)/Q' ≤ 1 / (16 R_("rows")) = o(1)$, inheriting Lemma E.1's exact bound!
   - *Eliminating nonrational AND rational square classes individually in every field $K_m$:* For any $S in ker B^t backslash {0}$, descending each $p_(i, j) | a_i$ inside its chosen field $K_m$ gives the public congruence
     $
       product_(i in S) a_i equiv (product_(i in S) R_i) dot product_(m = 1)^J phi_m(Gamma_m) mod N,
     $
     where $R_i$ collects all $B$-smooth rational numerators and rational corrections $Q / G(P)$ of row $i$, and $Gamma_m in K_m^times$ is the algebraic product in field $K_m$.
     - *(a) Nonrational classes per field $K_m$:* On the separation event $cal(E)_("sep")$ (holding uniformly with conditional probability $Pr(cal(E)_("sep") | g, cal(F)) ≥ 1 - o(1)$ via Stark's Lemma 8 & Lagarias–Odlyzko Thm. 1.3 at $S = (2 d)! T^4$, $x = 2^S$), oddness of $d$ ensures $K_m(sqrt(gamma))$ has no quadratic subfield over $QQ$ for any nonrational class $gamma in H_D$, so field $K_m$'s quadratic-character columns force $Gamma_m = q_m beta_m^2$ with $q_m in QQ^times$ for each $m = 1, dots.c, J$.
     - *(b) Individual rational square classes per field $K_m$:* Taking the field norm $N_(K_m / QQ)(Gamma_m) = q_m^d N_(K_m / QQ)(beta_m)^2$ with $d$ *odd* gives $v_p(N_(K_m / QQ)(Gamma_m)) equiv d v_p(q_m) equiv v_p(q_m) mod 2$ for every prime $p$ (and identical sign parity). Because *each individual field $K_m$ carries its own separate norm-prime & sign parity columns* (never pooled across distinct fields $m != m'$!), $S in ker B^t$ forces $v_p(q_m)$ even for every $p$ and $q_m > 0$ *individually for each $m = 1, dots.c, J$* — ruling out cross-field cancellation such as $q_1 = q_2 = 3$ and certifying $q_m in (QQ^times)^2$, hence $Gamma_m = tilde(beta)_m^2$ as an *exact square in $K_m$ for every $m$*!
     - *(c) Global rational square & deterministic verification:* Separately, the global rational factor-base parity columns force $product_(i in S) R_i = w_("rat")^2$ ($w_("rat") in QQ^times$). Reconstructing each $tilde(beta)_m$ via Brox's characteristic-0 LLL square root (Schedule B, rate $3 A$) or Brown's deterministic streamed Hensel lifting [5, App. E.2–F] (Schedule A, rate $2 A$) produces $w := w_("rat") product_(m=1)^J phi_m(tilde(beta)_m) mod N$, and the machine *deterministically verifies* $w^2 equiv product_(i in S) a_i mod N$ (aborting the epoch if verification fails, or halting immediately with a verified factor if $1 < gcd(w, N) < N$).
5. *Private root evaluation, $gcd$ split, and post-split recursion:* Compute $H_S := product_(i in S) h_i mod N$ from the real modulo-$N$ reduction multipliers (Section 2.5) and test $g_("split") := gcd(N, w - H_S)$. If $1 < g_("split") < N$, recurse with fresh independent coins on $g_("split")$ and $N / g_("split")$.

*Four-layer conditional setup probability, conditional i.i.d. Chernoff, and cap coupling.* Put $cal(E)_1 := (k, g, cal(F), "probes")$. Because $k$ is independent of $(g, cal(F), "probes")$, $Pr(cal(E)_("rat")) = 1 - o(1)$, $Pr(cal(E)_("conc") | g) = 1 - o(1)$ uniformly on $g in cal(E)_("rat")$, and $Pr(cal(E)_("sep") | g, cal(F)) ≥ 1 - o(1)$ uniformly for every accepted pool $cal(F)$ (Brox `U100` § 8 — *without* assuming independence between $cal(E)_("rat"), cal(E)_("conc"), cal(E)_("sep")$!),
$
  Pr(cal(E)_1 in cal(E)_("tw") inter cal(E)_("rat") inter cal(E)_("conc") inter cal(E)_("sep"))
  &= Pr(cal(E)_("tw")) dot EE_g[1_(cal(E)_("rat"))(g) dot EE_(cal(F) | g)[1_(cal(E)_("conc"))(g, cal(F)) \
  &quad dot Pr(cal(E)_("sep") | g, cal(F))]]
  ≥ (1/3)(1 - o(1))^3 = 1/3 - o(1).
$
Fix and condition on any $cal(E)_1 in cal(E)_("tw") inter cal(E)_("rat") inter cal(E)_("conc") inter cal(E)_("sep")$. Then $cal(E)_1$ deterministically fixes the good-prime set $cal(G)(cal(E)_1)$ containing *at least $3/4$ of every band $J_h$* (hence $≥ 3/4 - o(1)$ of $(2^(h-1), 2^h] inter PP$; Section 3.2(4)), where each $p in cal(G)(cal(E)_1)$ satisfies Brox [4, § 5]'s stopped-stream failure bound $≤ epsilon_s := 1 / (16 dot 2 k_0 (n_b + 1))$ with $q_s = 128 L_s$, $r_A = 4096 p_A^(-1) L_s$, $r_s = 4096 p_("den")^(-1)(q_s + L_s)$.

On the fixed-length virtual stream $i = 1, dots.c, M_("att")$ with mutually independent coin pairs $(omega_i^("priv"), omega_i^("desc"))$ (independent of $cal(E)_1$), define the indicator $Z_i in {0, 1}$ that (a) $J_i = red(T_i^2) in cal(A)_0(cal(G)(cal(E)_1))$ *and* (b) all $k_0$ `U14.1` descents on $p_(i, 1), dots.c, p_(i, k_0) | a_i$ succeed within their caps using $omega_i^("desc")$. *Conditioned on $cal(E)_1 in cal(E)_("tw") inter cal(E)_("rat") inter cal(E)_("conc") inter cal(E)_("sep")$, the indicators $Z_1, dots.c, Z_(M_("att"))$ are strictly i.i.d. Bernoulli random variables* with mean
$
  p(cal(E)_1) ≥ (1 - Delta) exp(-((kappa c)/3) H - O(D^(1/3) ln lambda)) dot (1 - k_0 epsilon_s) ≥ 1/2 exp(-((kappa c)/3) H - O(D^(1/3) ln lambda))
$
(by Theorem 1(3) applied to the fixed $(3/4 - o(1))$-dense set $cal(G)(cal(E)_1)$). Because local slot failures do *not* abort the epoch, collecting $≥ R_("rows")$ completed rows before cap $M_("att")$ *contains* (one-sided inclusion) the event $sum_(i=1)^(M_("att")) Z_i ≥ R_("rows")$. By our quantitative $O(D^(1/3) ln lambda) = o(eta_1(N) H)$ bound, $mu := M_("att") p(cal(E)_1) ≥ R_("rows") exp((1/2) eta_1(N) H) ≫ 2 R_("rows")$, so the multiplicative Chernoff bound yields
$
  Pr(sum_(i=1)^(M_("att")) Z_i < R_("rows") | cal(E)_1) ≤ exp(-mu / 8) ≤ exp(-R_("rows") / 4) = o(1).
$
In Stage 4, the linear solver succeeds with probability $1$ (Schedule B) or $≥ 1 - 1/(16 R_("rows")) = 1 - o(1)$ (Schedule A, randomized Wiedemann), reconstructing a verified public square root $w$ on $cal(E)_("sep")$; conditioned on the public transcript and all other slots, Theorem 1(4) splits $N$ with probability $≥ 1/3$. Thus the unbounded virtual epoch splits $N$ with probability $≥ (1/3 - o(1))(1 - o(1))(1/3) ≥ 1/10$. Coupling the bounded-cap epoch and unbounded virtual epoch on the *same* infinite random tape, a union bound over all $≤ exp(O(H)) ≪ 2^(n_b)$ capped primitives shows $Pr(not cal(E)_("cap") | cal(E)_("tw")) ≤ exp(O(H)) dot 2^(-2 n_b) = 2^(-Omega(n_b)) = o(1)$; on $cal(E)_("cap")$ both trajectories coincide identically, giving unconditional bounded-epoch split probability
$
  p_("ep") ≥ 1 / 10 - 2^(-Omega(n_b)) ≥ 1 / 11.
$

*Direct expected-cost bound on BOTH good and bad twists, deterministic worst-case termination, and strong-induction closure.* Crucially, we do *not* bound the expected runtime of the bounded-cap epoch by the unbounded virtual epoch (whose Kalai proposals could be slow on bad twists $k in.not cal(E)_("tw")$!). Instead, because *every* randomized loop inside the bounded-cap epoch is capped deterministically (every Kalai/class draw costs $≤ R_("prop") dot R_("Kal") dot v_("Kal") dot pp(n_b) = pp(n_b)$ bit ops *even on bad twists*!), and every recursive call count and input bit length is capped deterministically uniformly across *all* Stage-1 realizations $(k, F^{(1)}, dots.c, F^{(J)}, "probes")$ — good or bad! — conditional expectation over fresh recursive coins and the strong induction hypothesis bound the expected bit cost of *one* bounded-cap epoch at any composite node $m ≤ N$ *uniformly for every twist $k in cal(K)_0$* by
$
  EE[T_("ep")(m) | k, "Stage 1"] ≤ 5 C_0 exp((C - delta_C + o(1)) H(m)) ≤ 5 C_0 exp((C - delta_C + o(1)) H(N)),
$
where Table 2 lists every exact component rate and the certified true additive rate slack $delta_C = C - max("all recursive & direct rates")$:

#block(breakable:false)[
#set text(size:8.55pt)
#set par(justify:false,leading:.42em)
#table(columns:(1.30fr,0.82fr,0.88fr,0.78fr,0.86fr,0.78fr,1.22fr),align:left,inset:3.6pt,
 table.header(table.cell(fill:pale)[*Schedule*],table.cell(fill:pale)[*Coord. rec.*],table.cell(fill:pale)[*Alg. high rec.*],table.cell(fill:pale)[*Alg. low*],table.cell(fill:pale)[*Direct max*],table.cell(fill:pale)[*Batch $s+A$*],table.cell(fill:pale)[*True slack $delta_C$*]),
 [Schedule A ($C = 7.25$)],[$7.239529$],[$7.011702$],[$5.828200$],[$7.230469$],[$2.695200$],[*$0.010471 > 0.0104$*],
 [Schedule B ($C = 8.70$)],[$8.678261$],[$7.639536$],[$5.109733$],[$8.676246$],[$3.043133$],[*$0.021739 > 0.0217$*],
)
]

Taking expectation over Stage 1 gives unconditionally $EE[T_("ep")(m)] ≤ 5 C_0 exp((C - delta_C + o(1)) H(N))$! Furthermore, because every direct subroutine inside an epoch carries a deterministic finite bit-step cap, every epoch invokes a deterministically bounded number of recursive calls to strictly smaller integers $m < N$ (each halting in deterministic worst-case time $T_("max")(m) < infinity$ by strong induction), and at most $K_("back") = 12 n_b$ epochs execute before deterministic trial division up to $floor(sqrt(N))$, *strong induction on $N$ proves deterministic worst-case termination on every single random tape* (with zero error).

Since epochs are independent and each splits $m$ with probability $≥ 1/11$, the expected number of epochs before splitting $m$ is $≤ 11$, while the deterministic trial-division backup after $K_("back") = 12 n_b$ failed epochs triggers with probability $≤ (10/11)^(12 n_b) < 2^(-1.64 n_b)$, adding at most $2^(-1.64 n_b) dot O(N^(1/2) pp(n_b)) = O(2^(-1.1 n_b)) = o(1)$ to expected bit time. Even when splits $m = g dot (m / g)$ are arbitrarily unbalanced, the top-level prime-factorization tree of $N$ has fewer than $Omega(N) ≤ n_b$ internal split nodes (each with input $m ≤ N$, $H(m) ≤ H(N)$) and at most $n_b$ prime leaves verified by AKS in $pp(n_b)$ bit time. Summing expected splitting work over all internal nodes gives
$
  EE[T_("total")(N)] ≤ n_b dot (11 dot 5 C_0 exp((C - delta_C + o(1)) H(N)) + O(2^(-1.1 n_b))) + n_b dot pp(n_b)
  ≤ C_0 exp((C + epsilon(N)) H(N))
$
for all $N ≥ N_0$, since $55 n_b = exp(O(ln L)) ≪ exp((delta_C / 2) H(N))$, closing the strong induction cleanly and proving unconditional Las Vegas factorization in expected bit time $L_(N)[1/3, C]$ with deterministic worst-case termination. #h(1fr)#box[$square$]

= Scope of the Lean 4.37.0 verification and reproducibility

Four standalone `Std`-only Lean 4.37.0 modules (`TwistedMatching.lean`, `SchurSpectral.lean`, `PrivateSwitch.lean`, `UnconditionalSchedule.lean`) certify *30* finite theorems without Mathlib and without axioms beyond subsets of `propext`, `Classical.choice`, and `Quot.sound`, verified across all five independent proof-term checkers (`leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, `nanoda_bin`) via `verify.py --full`.

#block(breakable:false)[
#set text(size:8.25pt)
#set par(justify:false,leading:.39em)
#table(columns:(1.28fr,0.38fr,2.44fr,1.90fr),align:left,inset:3.4pt,
 table.header(table.cell(fill:pale)[*Module*],table.cell(fill:pale)[*Chk*],table.cell(fill:pale)[*Formally certified Lean 4.37.0 statements (`Std` only)*],table.cell(fill:pale)[*Assumed hypotheses & analytic interface*]),
 [`TwistedMatching.lean`],[4],[`coprime_mul_eq_sq_left`, `squarefree_mul_eq_sq_imp_eq`, `landau_page_conflict_degree_le_one`, `matching_independent_set_ge_half` (conflict degree $≤ 1$, independent set $≥ |V|/2$)],[Hypotheses: finite duplicate-free squarefree list, fixed $m^* > 0$. Outside Lean: Page's unique exceptional character & $3/pi^2$ density (Lemma 2.1).],
 [`SchurSpectral.lean`],[9],[`two_mul_abs_mul_le_sq_add_sq`, `sumNat_swap`, `schur_gershgorin_quadratic_bound`, `markov_count_le_sum`, `principal_genus_pairing_lower`, `two_draw_l2_cap_bound`, `two_draw_convolution_linf_step`, `genus_cancellation_lower`, `double_factorial_binom_identity`],[Hypotheses: finite integer matrix with row $ell^1$-bound $R$, capped list $p ≤ M$, genus/pair counts. Outside Lean: Page character-sum decay & Cox class-number bound (Lemma 2.2, § 2.4).],
 [`PrivateSwitch.lean`],[12],[`ideal_gen1_sq`, `ideal_gen1_gen2`, `ideal_gen2_sq`, `private_switch_flip_mod_u`, `private_switch_keep_mod_v`, `half_success_from_pairing`, `weighted_half_success_from_pairing`, `distinct_split_prime_classes`, `distinct_sqfree_norm_classes`, `dyadic_window_prod_bound`, `dyadic_window_lower_bound`, `small_norm_strictly_reduced`],[Hypotheses: $k, u, v, N$ positive, $N ≥ 4096$, $64 a^2 ≤ N$, fiber weights in $["lo", "hi"]$. Outside Lean: Gauss form uniqueness, Kalai chain analysis & comparison-experiment coupling (§§ 2.3–2.5).],
 [`UnconditionalSchedule.lean`],[5],[`headline_uniform_725_verified` ($C = 29/4, h_* = 222, delta_C ≥ 1/100$), `conservative_uniform_870_verified` ($C = 87/10, h_* = 121, delta_C ≥ 1/50$), `headline_725_true_slack_gt_00104`, `conservative_870_true_slack_gt_00217`, `both_schedules_cut_brox_141_sharply`],[Hypotheses: exact rational arithmetic (`decide`, 0 axioms). Outside Lean: Brox `U100`/`U40`/`U14.1` smooth-in-AP & concentration lemmas, Bernstein/Schönhage–Strassen & multitape TM model (§ 3).],
)]

*What remains outside Lean.* Page's effective zero-free region and prime-sum error bound [8], Cox's nonmaximal class-number formula [13], Kalai's descending-chain analysis [10], Bernstein/Schönhage–Strassen multitape complexity [11, 12], the imported unconditional smooth-in-AP, linear-sieve, large-sieve, Chebotarev separation, and pair-determinant concentration lemmas of Brox [4] (`U100`/`U40`/`U14.1`), Brown's deterministic streamed-stack/Hensel appendices [5, App. E–F] (used only in Schedule A; not used in Schedule B), and the end-to-end Turing-machine model remain outside Lean and rely on mathematical peer review. All Lean source files, exact `#check` statements (`statements.txt`), axiom audits (`lean-report.txt`), compressed proof exports (`proof.ndjson.gz`), SHA-256 manifests (`SHA256SUMS`), and the independent Python checker `unconditional_check.py` are archived under `Preprints/10-unconditional-descent/` in the public repository `arturkorb3/faktorisierung-1` (verified reproducibly via `python verify.py --full`).

= References

*1.* H. W. Lenstra, Jr. and C. Pomerance. _A rigorous time bound for factoring integers_. J. Amer. Math. Soc. 5 (1992), 483–516.

*2.* Cogentic / Google Research. _Unconditional integer factorization in time $L_(N)[1/3, O(1)]$_. Unrefereed manuscript (November 2026).

*3.* The KeyBreak Cryptanalysis Agent. _Provable integer factorization via multilevel descent: approaching heuristic bounds_. Unrefereed preprint (26 November 2026), 144 pp., SHA-256 `2b534eaf77fb2b9712018879059d8d4667c40c0a4adf2fff90efc22fb356cfc9`.

*4.* J. Brox. #link("https://github.com/JoseBrox/Factoring_after_Google")[Factoring after Google: U100, U40, and optimized U14.1 written proofs]. Public research repository (27 November 2026), `docs/keybreak_u142_proof.md`, `docs/keybreak_u40_proof.md`, and `docs/keybreak_u100_proof.md`, pinned checker Git blob `25feb8ef` (unrefereed written checkpoints).

*5.* A. A. Brown. #link("https://hexagonmath.org/2612.02791v1")[Complete integer factorisation at the heuristic number field sieve constant $L_(N)[1/3, (64/9)^(1/3)]$]. Hexagon unrefereed preprint `2612.02791v1` (16 December 2026), 75 pp.

*6.* H. W. Lenstra, Jr., J. Pila, and C. Pomerance. _A hyperelliptic smoothness test, I_. Phil. Trans. Royal Soc. London A 345 (1993), 397–408.

*7.* H. W. Lenstra, Jr., J. Pila, and C. Pomerance. _A hyperelliptic smoothness test, II_. Proc. London Math. Soc. 84 (2002), 105–146.

*8.* H. Davenport. _Multiplicative number theory_. 3rd ed., revised by H. L. Montgomery, GTM 74, Springer (2000), Chapters 14 and 20 (Page's 1935 effective zero-free region and uniform character prime-sum bound).

*9.* M. Agrawal, N. Kayal, and N. Saxena. _PRIMES is in P_. Ann. of Math. 160 (2004), 781–793.

*10.* A. Kalai. _Generating random factored numbers, easily_. J. Cryptology 16 (2003), 287–289.

*11.* D. J. Bernstein. #link("https://cr.yp.to/factorization/smoothparts-20040510.pdf")[_How to find smooth parts of integers_]. Manuscript (2004), deterministic product/remainder-tree batch smoothness.

*12.* A. Schönhage and V. Strassen. _Schnelle Multiplikation großer Zahlen_. Computing 7 (1971), 281–292 (deterministic multitape Turing-machine $O(K log K log log K)$ multiplication).

*13.* D. A. Cox. _Primes of the form $x^2 + n y^2$_. 2nd ed., Wiley (2013), § 3.B and Theorems 2.8, 7.7, and 7.24 (binary quadratic forms, genus theory, and nonmaximal quadratic order class numbers).

*14.* J. Buchmann and U. Vollmer. _Binary Quadratic Forms: An Algorithmic Approach_. Springer (2007), Proposition 5.3.4 and Theorem 6.6.4 (2-torsion and genus theory of arbitrary quadratic orders).
