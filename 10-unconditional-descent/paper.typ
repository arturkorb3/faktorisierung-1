// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Unconditional Las Vegas integer factorization in expected time L_N[1/3, 7.25]: Landau-Page twisted-class one-norm reduction, split high/low uniform-box descent, and exact rational schedules", keywords: ("integer factorization", "unconditional", "third-scale", "Landau-Page", "Schur test", "class group", "multilevel descent", "preprint"), date: datetime(year: 2026,month:12,day:22))
  set page(paper: "a4", margin: (left:24mm,right:24mm,top:23.5mm,bottom:21.5mm),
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
  set text(font:"Libertinus Serif", lang: "en", size:10.65pt, fill:ink, hyphenate:true)
  set par(justify:true, leading:.63em, spacing:.63em)
  set heading(numbering:"1.1")
  show heading.where(level:1): set text(13.6pt, weight:"bold", fill:accent)
  show heading.where(level:2): set text(11.6pt, weight:"bold", fill:ink)
  show heading.where(level:3): set text(10.9pt, weight:"bold", fill:ink)
  show heading: set block(above:1.25em, below:.65em, sticky:true)
  show link: set text(fill:accent)
  show math.equation: set text(font:"New Computer Modern Math", size:0.96em)
  show math.equation.where(block: false): set math.frac(style: "horizontal")
  show math.equation.where(block:true): set block(above: .68em, below: .68em)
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
  text(size:9pt,weight:"bold",tracking:1.25pt,fill:accent)[PREPRINT X   /   WORKING DRAFT  1.1]
  v(.55em)
  block(above:0pt,below:10pt,[
    #set par(justify:false,leading:.4em)
    #text(size:18.8pt,weight:"bold",hyphenate:false)[#title]
  ])
  text(size:10pt,fill:muted)[Project curator: #link("https://github.com/arturkorb3")[arturkorb3 (Artur Korb)]  #h(8pt) · #h(8pt) AI-assisted mathematics  #h(8pt) · #h(8pt) Not peer reviewed]
  v(.75em)
  block(fill:rgb("#f1f6f5"),stroke:(left:1.6pt+accent),inset:(x:11pt,y:9pt),width:100%)[
    #set text(10.35pt)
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
Without assuming the Riemann Hypothesis, Dirichlet GRH, discrete-Gaussian smooth-in-AP hypotheses, or any conjectural smoothness law, we establish two unconditional Las Vegas integer-factorization schedules on the third scale $L_(N)[1/3, C]$ strictly inside the pure uniform-box analytic framework of Brox's `U14.1` written proof ($L_(N)[1/3, 14.1]$): *$L_(N)[1/3, 7.25]$* ($-48.6\%$ vs. `14.1`, using deterministic streamed stack sorting and Hensel binary lifting) and *$L_(N)[1/3, 8.70]$* ($-38.3\%$, staying completely inside `U14.1`'s non-streamed frame-copy and cubic LLL square-root machine model with zero imports from `OneNorm`). The reduction rests on two unconditional mechanisms. First (Theorem 1), we construct an effective, GRH-free single-public-norm quadratic class-group engine: choosing a uniformly random odd squarefree twist $k ≤ ceil((ln N)^(10))$ coprime to $6 N$ inside $cal(O)_k = ZZ[sqrt(-3 k N)]$ eliminates the at most one exceptional real character in Page's effective zero-free region via a max-degree-$1$ conflict matching, and a discrete Schur–Gershgorin bound guarantees split-prime density $1/2 + O(L^(-1))$ simultaneously across all $O(ln N)$ fixed dyadic windows together with $h(-12 k N) ≫ L_k / ln L_k$ with probability $≥ 1/3$. Using Kalai's factored-integer sampler ($pp(ln N)$ expected bit time) composed over two independent draws yields pointwise $L_infinity$ multiplicative uniformity $(1 ± O((ln N)^(-1))) / h$ on $Pic(cal(O)_k)$ and $Pic(cal(O)_k)^2$. Pairing even $k_0 = 2 r$ split primes across $2 w_0 + 1$ fixed dyadic offset bands with zero offset sum cancels the prime-density factor $(ln Y_0)^(k_0)$ identically, maps injectively into $Pic(cal(O)_k)$, and cancels the genus-group order $K_(k N) = |Pic(cal(O)_k)[2]|$ identically in the principal-genus hitting probability — valid for *every* $B$-rough composite $N$ regardless of $omega(N)$ — halving the broad-band shape rate to $(1/3) kappa c$ while an injective comparison-experiment switch certifies conditional split probability $≥ 1/3$ for every $omega(N) ≥ 2$. Second (Theorem 2), we split `U14.1`'s uniform-box descent into a high-level regime ($e_i > ceil(sqrt(d)) t$, $v_("hi") = 401/200$, small $a_("hi")$) and a low-level regime ($e_i ≤ ceil(sqrt(d)) t$, where algebraic values have bit length $o(n_b)$ and recursive subcalls have rate zero). Twenty-eight `Std`-only Lean 4.37.0 theorems certify the finite algebraic, combinatorial, spectral, genus-cancellation, factorial-pairing, ideal-injectivity, and exact-rational schedule components; the imported analytic number theory lemmas of Page and Brox (`U100`/`U40`/`U14.1`) and the end-to-end Turing-machine model remain outside Lean and rely on mathematical peer review. This is an unrefereed working draft; no priority claim is made.
])

= Introduction, notation, and main results

In late 2026, unconditional (GRH-free, heuristic-free) randomized integer factorization crossed the $L_(N)[1/2, 1]$ threshold of Lenstra and Pomerance [1] onto the third scale $L_(N)[1/3, O(1)]$: Cogentic / Google Research [2] circulated an unconditional $L_(N)[1/3, 105]$ manuscript, KeyBreak [3] presented a multilevel-descent framework with unconditional constant $10^(13)$, and Brox [4] (`Factoring_after_Google`, `U100` $->$ `U40` $->$ `U14.1`, 27 November 2026) wrote a changed-range parameter optimization tightening the unconditional KeyBreak route via smaller uniform integer coefficient windows, Rosser–Iwaniec linear-sieve denominators ($v = 3.01$), and separate recursive call quotas to $L_(N)[1/3, 14.1]$. Independently, Brown [5] (`OneNorm`, 16 December 2026) achieved the heuristic GNFS constant $(64/9)^(1/3) approx 1.923$ under RH and Dirichlet GRH by replacing two-coordinate relations with a single public norm in a quadratic class group, discrete-Gaussian sampling, and streamed linear algebra. (As their authors note, [2, 3, 4, 5] are unrefereed 2026 preprints; our Theorem 2 is an explicit changed-range transfer building on [3, 4], with full provenance audited in Section 3.2.)

Dissecting `U14.1`'s cost recurrence [4, § 6] exposes two structural inflations behind the constant $14.1$:
1. *Double-coordinate shape entropy ($(2/3) kappa c$ vs. $(1/3) kappa c$):* To avoid GRH on quadratic class groups, `U14.1` masks private square roots via modular unit squares $r^2 equiv u / v mod N$ with *two* unfactored coordinates $|u|, |v| ≤ sqrt(2 N)$, paying twice the broad-band shape rate ($s = A + (2/3) kappa c$) inside the recursive coordinate multiplier $(1 - 2^(-1/3))^(-1) approx 4.8473$.
2. *Monolithic level parameters $(v, a)$:* `U14.1` enforces a single denominator exponent $v = 3.01$ (needed only at the bottom $Y = B$ for the Rosser–Iwaniec linear sieve $V ≫ Y B^(2.005)$) and a single large step ratio $a = 44$ (needed only near the bottom fixed point to absorb the constant uniform-box height $eta_m$) across *all* levels — including level $0$, where algebraic subcalls of size $N^(v/(2 kappa))$ multiply $a c / 3$ by $(1 - (v/(2 kappa))^(1/3))^(-1)$.

We eliminate both inflations completely *without* RH, *without* GRH, *without* discrete-Gaussian smooth-in-AP lemmas, and *without* invoking Lenstra–Pila–Pomerance (LPP) at scales $Y_0, Y_1$.

== Notation and parameter conventions

#block(breakable:false)[
#set text(size:8.65pt)
#set par(justify:false,leading:.42em)
#table(columns:(1.05fr,2.95fr,1.45fr),align:left,inset:3.8pt,
 table.header(table.cell(fill:pale)[*Symbol*],table.cell(fill:pale)[*Definition*],table.cell(fill:pale)[*Asymptotic scale*]),
 [$n_b, m_b, L, lambda$],[$n_b := floor(log_2 N)+1$, $m_b := floor(log_2 n_b)+1$, $L := ln N$, $lambda := ln L$],[Input bit length and log scales],
 [$D, H, W$],[$D := L / lambda$, $H := D^(1/3) lambda = L^(1/3)(ln L)^(2/3)$, $W := D^(2/3) lambda$],[$L_(N)[alpha, c] = exp((c+o(1)) L^alpha (ln L)^(1-alpha))$],
 [$d, t, Lambda_d$],[Least odd $d ≥ 3$ with $d^3 m_b ≥ c^3 n_b$; $t := d m_b$, $Lambda_d := t ln 2$],[$d ~ c D^(1/3)$, $Lambda_d ~ c H$],
 [$A, e_A, B, M$],[Factor-base rate $A > 0$; $e_A := ceil((A/c) t)$, $B := 2^(e_A)$, $M := floor(N^(1/d))$],[$B = exp((A+o(1)) H)$, $ln M ~ W / c$],
 [$K_("tw"), cal(K)_0, cal(O)_k$],[$K_("tw") := ceil(L^(10))$, $cal(K)_0 := {1 ≤ k ≤ K_("tw") : gcd(k, 6 N) = 1, sqfree(k)}$, $cal(O)_k := ZZ[sqrt(-3 k N)]$],[$|cal(K)_0| ~ (3/pi^2) K_("tw")$],
 [$L_k, A_("max"), G, h, K_(k N)$],[$L_k := floor(sqrt(k N))$, $A_("max") := floor(2 sqrt(k N))$, $G := Pic(cal(O)_k)$, $h := |G|$, $K_(k N) := |G[2]|$],[$L_k / ln L_k ≪ h ≪ L_k ln L_k$],
 [$X_("norm"), k_0, r, c_0, w_0$],[$X_("norm") := floor(sqrt(N)/8)$, $r := ceil(kappa d / 2)$, $k_0 := 2 r$, $c_0 := floor((log_2 X_("norm"))/k_0)$, $w_0 := floor(c_0 / m_b^2)$],[$c_0 ln 2 ~ W / (2 kappa c)$, $w_0 = o(c_0)$],
 [$Y_0, e_0, Y_i, V_i$],[$e_0 := c_0 + w_0$, $Y_0 := 2^(e_0)$; level cutoffs $Y_i := 2^(e_i)$ and denominator boxes $V_i$ (Section 3.1)],[$ln Y_0 ~ W / (2 kappa c)$, $Y_i ≥ B$],
 [$v_("hi"), s_0, s_("ex"), v_("bot")$],[$v_("hi") = s_0 = 401/200$, $s_("ex") = 101/100$, $v_("bot") := 2 + s_("ex") = 301/100$],[High- and low-level box exponents],
 [$a_("hi"), a_("lo"), eta_m$],[High/low descent ratios; uniform-box height $eta_m := (3 + v_("hi")/kappa + 2 v_("hi")/(kappa a_("hi"))) / c^3$],[$ln(H_("box") M) / (d Lambda_d) -> eta_m$],
 [$K_("cell"), r_*, p_("hi"), p_("lo")$],[$K_("cell") := ceil(exp(D^(1/6) lambda^2))$, $r_* := (1 + v_("hi")/(2 kappa))/(3 A c)$, $p_("hi") := a_("hi") c / 3$, $p_("lo") := a_("lo") c / 3$],[$K_("cell") = exp(o(H))$; Dickman losses],
 [$s, v_(A, "hi"), v_("raw,hi"), v_("raw,lo")$],[$s := A + kappa c / 3$, $v_(A, "hi") := s + p_("hi")$, $v_("raw,hi") := v_(A, "hi") + r_*$, $v_("raw,lo") := s + p_("lo") + r_*$],[Search-state and proposal rates],
 [$theta_("guard")$],[$theta_("guard") := v_("hi")/(2 kappa) + 10^(-4)$],[Strict upper bound on $(ln X_0)/(ln N)$],
)
]

== Statement of main theorems

*Theorem 1 (Unconditional effective Landau–Page twisted-class one-norm engine).* _Let $N ≥ N_0$ be any odd $B$-rough composite integer ($B = exp((A + o(1)) H)$) that is not a perfect power (perfect powers $N = m^e$, $e ≥ 2$, are detected and reduced to a proper root $m$ in deterministic polynomial time). Put $K_("tw") := ceil(L^(10))$, and let $cal(K)_0$ be the set of odd squarefree integers $k in [1, K_("tw")]$ coprime to $6 N$. Draw $k in cal(K)_0$ uniformly at random and work in the quadratic order $cal(O)_k := ZZ[theta]$ ($theta^2 = -3 k N$, discriminant $-12 k N$) with $L_k := floor(sqrt(k N))$ and $G := Pic(cal(O)_k)$. Then unconditionally and effectively (zero RH, zero GRH, zero Siegel ineffectiveness), with probability at least $1/2 - O(L^(-7)) ≥ 1/3$ over $k in cal(K)_0$, the following four properties hold simultaneously:_
1. _(Simultaneous split-prime uniformity)_ _On every fixed ($k$-independent) dyadic prime window $cal(P)_Z = (Z/2, Z] inter PP$ in the fixed family of $M_("win") = O(L)$ windows comprising (a) all $2 w_0 + 1 ≤ 2 c_0 ≤ L$ dyadic offset bands $(2^(h-1), 2^h]$ with $|h - c_0| ≤ w_0$, and (b) all $J_("max") + 1 = O(ln L)$ fixed windows $cal(W)_j := (2^(j-1) floor(sqrt(N)/4), 2^j floor(sqrt(N)/4)]$ ($0 ≤ j ≤ J_("max") := ceil(log_2 sqrt(K_("tw")))$), the fraction of split primes $p$ with $((-12 k N) / p) = +1$ is $1/2 + O(L^(-1))$._
2. _(Class-number lower bound and $pp(ln N)$-time pointwise-$L_infinity$ sampler)_ _For the unique index $j(k)$ with $2^(j(k)) ≤ sqrt(k) < 2^(j(k)+1)$, the fixed window $cal(W)_(j(k))$ lies inside $(floor(L_k / 17), floor(L_k / 4)]$, every pair $p_1, p_2 in cal(W)_(j(k))$ obeys $p_1 p_2 ≤ k N / 16 < 3 k N$, and distinct split primes in $cal(W)_(j(k))$ lie in pairwise distinct ideal classes modulo conjugation, yielding $h := |G| ≫ L_k / ln L_k$. Sampling each private slot as the reduced composition $T_i := red(R_(i, 1) R_(i, 2))$ of two independent draws from the Kalai factored-integer class sampler (Section 2.3; threshold $M := ceil((ln L_k)^5)$, expected bit time $pp(ln N)$ per draw, halting immediately with a verified proper factor if any proposal hits $gcd(a, N) > 1$) yields a distribution $P^(*2)$ on $G$ obeying pointwise $L_infinity$ multiplicative uniformity_
   $
     (1 - Delta) / h ≤ P^(*2)(x) ≤ (1 + Delta) / h quad (forall x in G), quad Delta = O((ln N)^(-1)),
   $
   _and identically $(1 - Delta)/|G^2| ≤ Pr(red(T_i^2) = J) ≤ (1 + Delta)/|G^2|$ for every $J in G^2 = Pic(cal(O)_k)^2$._
3. _(Dyadic-offset broad-band pairing, ideal-to-class injectivity, and exact $K_(k N)$ cancellation)_ _Let $cal(B)_(0, r)$ be the set of squarefree integral ideal products $I = frak(p)_1 dots.c frak(p)_r$ whose $r$ distinct split primes lie in an ordered dyadic-band tuple $(h_1, dots.c, h_r) in [c_0 - w_0, c_0 + w_0]^r$ with zero offset sum $sum_(i=1)^r (h_i - c_0) = 0$, and let $cal(B)_0 := {I_1 I_2 : I_1, I_2 in cal(B)_(0, r), gcd(Nm(I_1), Nm(I_2)) = 1}$. Then every $I in cal(B)_0$ satisfies $Nm(I) ≤ X_("norm") < sqrt(3 k N)/2$, the class map $Phi : cal(B)_0 -> G$ is strictly injective, and the genus-group order $K_(k N) = |G[2]| = h / |G^2|$ cancels identically in the principal-genus hitting probability: uniformly for *every* $B$-rough composite $N$ (with arbitrary $omega(N) ≤ L/(A H)$),_
   $
     Pr_(J ~ op("Unif")(G^2))[J in Phi(cal(B)_0)] = (K_(k N) / h) |Phi(cal(B)_0) inter G^2| ≥ exp(-((kappa c)/3 + o(1)) H),
   $
   _and hence $Pr(red(T_i^2) in Phi(cal(B)_0)) ≥ (1 - Delta) exp(-((kappa c)/3 + o(1)) H)$._
4. _(Public-transcript invariance and weighted injective switch for all $omega(N) ≥ 2$)_ _Fix any coprime factorization $N = u v$ with $u, v > 2$ (e.g. $u = p^e || N$ for one prime divisor $p | N$). In the comparison experiment where the public procedure observes only the sequence of reduced ideals $(J_1, J_2, dots.c)$ with $J_i = red(T_i^2)$ (and never rejected Kalai proposals, $R_(i,1), R_(i,2)$, $T_i$, or reduction multipliers $gamma_i$), the invertible ideal $U = (u + theta, -3 k v + theta)$ satisfies $U^2 = (u - 3 k v + 2 theta)$ and multiplies the private scalar root by $(u + 3 k v)/(u - 3 k v) equiv -1 mod u, +1 mod v$. For any nonempty dependency $S$ chosen by the public algorithm and any index $i_0 in S$, translating $T_(i_0) |-> T_(i_0) U$ injects failures into successes on the fixed public fiber $cal(F)_(J_(i_0)) = {x in G : x^2 = J_(i_0)}$, guaranteeing conditional split probability $≥ (1 - Delta)/2 ≥ 1/3$ given the entire public transcript and all other private slots._

*Theorem 2 (Unconditional split high/low pure uniform-box descent).* _For any composite integer $N ≥ N_0$ (handling $N < N_0$ by deterministic trial division + AKS, removing primes $≤ B$ by trial division / ECM-free deterministic sieve, and reducing perfect powers $N = m^e$ to $m$ in deterministic polynomial time), replacing `U14.1`'s two-coordinate private sampling by Theorem 1 with even $k_0 = 2 ceil(kappa d / 2)$ (halving the shape rate to $s = A + (1/3) kappa c$) and decoupling the high-level uniform-box regime ($e_i > ceil(sqrt(d)) t$, $V_i = 2^(ceil(v_("hi") e_i))$, $v_("hi") = 401/200$, step ratio $a_("hi")$) from the low-level regime ($e_i ≤ ceil(sqrt(d)) t$, $V_i = 2^(ceil(2 e_i + s_("ex") e_A))$, step ratio $a_("lo")$, rate-zero recursive subcalls of size $N^(o(1))$) inside Brox's unconditional pure uniform-box framework [4] (reusing its finite evaluation-lattice, Rosser–Iwaniec linear-sieve, multiplicative large-sieve, and unconditional small-/large-conductor smooth-in-AP lemmas, with zero RH, zero GRH, and zero discrete-Gaussian / Lemma B.6 imports) yields the following two Las Vegas expected bit-complexity bounds $L_(N)[1/3, C]$:_

#block(breakable:false)[
#set text(size:9.0pt)
#set par(justify:false,leading:.46em)
#table(columns:(2.15fr,0.68fr,0.82fr,2.35fr),align:left,inset:4.3pt,
 table.header(table.cell(fill:pale)[*Pure Uniform-Box Regime (0 RH, 0 GRH)*],table.cell(fill:pale)[*Const. $C$*],table.cell(fill:pale)[*vs. `14.1`*],table.cell(fill:pale)[*Exact rational $(A, c, kappa, a_("hi"), a_("lo"), s_("ex"))$*]),
 [Reference: Brox `U14.1` [4] (written bound)],[$14.10$],[—],[$(151/100, 233/1000, 9, 44, 44, 101/100)$],
 [*Schedule A (Headline):* Pure `U14.1` Uniform + `28c` + streamed Hensel [5, App. E–F]],[*$7.25$*],[*$-48.6\%$*],[$(121/100, 129/500, 16/5, 7, 101/2, 101/100)$],
 [*Schedule B (Pure Brox-only):* Pure `U14.1` Uniform + `28c` + Brox § 6 copy/LLL (0 `OneNorm`)],[*$8.70$*],[*$-38.3\%$*],[$(127/100, 77/250, 49/10, 36/5, 65/2, 101/100)$],
)
]
_Both schedules clear every single `U14.1` range guard, Brox § 6 direct-cost bound, and cubic recursion inequality with explicit strict margins $≥ 0.019$ on $C$ (and $≥ 1.02$ on low-level contraction, $≥ 0.32$ on bottom mean, $≥ 1.04$ on sieve gap)._

*Remark 1 (Why recursion replaces LPP under current unconditional bounds).* _Under RH (`OneNorm` [5, App. C]), Lenstra–Pila–Pomerance's (1993/2002) hyperelliptic genus-2 test [6, 7] extracts smooth factors $≤ y$ in $L_(y)[1/2, 2.001]$ (which is $L_(N)[1/3]$ at $y = Y_0$). Under current unconditional bounds [6, Theorem 1.1], however, smooth integers in $[p^2, p^2 + p^(3/2)]$ are established only down to $L_(p)[2/3]$, giving unconditional LPP cost $L_(y)[2/3, c_0]$: at $y = B = exp(A H)$ this is $exp(O(L^(2/9)(ln L)^(7/9))) = exp(o(H))$, whereas at $y = Y_0 = exp(Theta(W))$ it reaches $exp(Theta(L^(4/9)(ln L)^(5/9))) ≫ L_(N)[1/3]$. Consequently, under known unconditional bounds, recursive self-calls on $a_i ≤ X_("norm")$ and high-level algebraic values are required — explaining why halving $s$ (Theorem 1) and decoupling $a_("hi")$ from $a_("lo")$ (Theorem 2) directly target the dominant terms._

*Remark 2 (Why discrete-Gaussian boxes are excluded from Theorem 2).* _In Brown's `OneNorm` [5, Appendix B], discrete-Gaussian coefficient sampling replaces the uniform-box height numerator $3 + v_("hi")/kappa + 2 v_("hi")/(kappa a_("hi"))$ by $1 + v_("hi")/kappa$, which numerically would allow constants near $6.3$ (or $5.3$ under Cureton–Thorner's Dedekind zero-free preprint). However, inspection of [5, pp. 31–32 & 41–42] shows that Lemma B.6 invokes the character-sum estimate `(B.1)` ($|sum_(n ≤ x, n in cal(S)_B) chi(n)| ≪ x^(17/32) m_0^(1/32)$), whose proof relies on Dirichlet GRH. Because no unconditional replacement for Lemma B.6 on discrete-Gaussian progressions is proved here, we deliberately restrict Theorem 2 strictly to `U14.1`'s elementary uniform integer boxes, which rely exclusively on unconditional smooth-in-AP theorems (Hildebrand–Tenenbaum, Drappeau, Harper)._

= Unconditional twisted-class one-norm engine (Proof of Theorem 1)

Fix any odd $B$-rough composite integer $N ≥ N_0$ that is not a perfect power, and put $K_("tw") := ceil(L^(10))$. Among integers $1 ≤ k ≤ K_("tw")$, squarefree integers have asymptotic density $6 / pi^2$; imposing $2 divides.not k$ multiplies by $(1 + 1/2)^(-1) = 2/3$, and imposing $3 divides.not k$ multiplies by $(1 + 1/3)^(-1) = 3/4$. Since $N$ is $B$-rough and $B = exp((A + o(1)) H) ≫ K_("tw")$, every integer $k ≤ K_("tw")$ is automatically coprime to $N$. Therefore the admissible twist pool $cal(K)_0 := {1 ≤ k ≤ K_("tw") : gcd(k, 6 N) = 1, sqfree(k)}$ satisfies
$
  |cal(K)_0| = (3 / pi^2 + o(1)) K_("tw") ≫ L^(10).
$

== Lemma 2.1: Landau–Page matching elimination of the exceptional character

By the effective Landau–Page theorem (Page 1935; Davenport [8, Chapter 14]), there exists an absolute effective constant $c_0 > 0$ such that among all primitive real Dirichlet characters of conductor $q ≤ 4 K_("tw")^2 = O(L^(20))$, *at most one* exceptional primitive real character $chi_1$ can possess a real zero in the effective Page zero-free region
$
  Re(s) > 1 - c_0 / ln(4 K_("tw")^2).
$
For every odd squarefree integer $m > 1$, the Kronecker symbol $p |-> (m / p)$ is induced by a primitive real character of fundamental discriminant $D(m) = m$ (if $m equiv 1 mod 4$) or $D(m) = 4 m$ (if $m equiv 3 mod 4$). Since $m |-> D(m)$ is injective on odd squarefree integers $m > 1$, at most one odd squarefree integer $m^* > 1$ has primitive inducing character $chi_1$.

Define an undirected conflict graph on $cal(K)_0$ joining distinct $k_1 != k_2$ iff $sqfree(k_1 k_2) = m^*$. If $k_1$ were adjacent to both $k_2$ and $k_3$, then $k_1 k_2 = m^* a^2$ and $k_1 k_3 = m^* b^2$ for positive integers $a, b$, whence $k_1^2 k_2 k_3 = (m^* a b)^2$, so $k_2 k_3$ is a perfect square; squarefreeness of $k_2, k_3$ then forces $k_2 = k_3$ (certified in `TwistedMatching.landau_page_conflict_degree_le_one`). Thus every vertex has conflict degree at most $1$ (a matching), so greedy deletion produces an independent subset $cal(K) subset.eq cal(K)_0$ of cardinality
$
  |cal(K)| ≥ 1/2 |cal(K)_0| = (3 / (2 pi^2) + o(1)) K_("tw") ≫ L^(10)
$
(certified in `TwistedMatching.matching_independent_set_ge_half`) such that for *every* distinct pair $k_1 != k_2 in cal(K)$, the nonprincipal character $chi_(k_1 k_2)(p) = ((k_1 k_2) / p)$ has conductor $≤ 4 K_("tw")^2 = O(L^(20))$ and has *no real zero in the effective Page zero-free region* $Re(s) > 1 - c_0 / ln(4 K_("tw")^2)$.

== Lemma 2.2: Discrete Schur–Gershgorin bound across all fixed windows

Let $cal(P)_Z = (Z/2, Z] inter PP$ be any fixed ($k$-independent!) dyadic prime window with $ln Z ≥ c_Z W$ (covering both the $2 w_0 + 1 ≤ 2 c_0 ≤ L$ fixed offset bands $(2^(h-1), 2^h]$ around $c_0$ and the $J_("max") + 1 = O(ln L)$ fixed windows $cal(W)_j := (2^(j-1) floor(sqrt(N)/4), 2^j floor(sqrt(N)/4)]$). Notice that every prime $p in cal(P)_Z$ exceeds $6 K_("tw")$ for $N ≥ N_0$, so $(k / p) in {-1, +1}$ for every $k in cal(K)$, while $p | N$ holds for at most $omega(N) ≤ L / (A H) = o(|cal(P)_Z|)$ primes.

For every distinct $k_1 != k_2 in cal(K)$, since $ln(4 K_("tw")^2) = O(ln L) ≪ sqrt(ln Z)$ and $chi_(k_1 k_2)$ has no real zero in Page's zero-free region, the classical effective Prime Number Theorem for characters (Page 1935; Davenport [8, Chapter 20]) provides absolute effective constants $c_1, c_2 > 0$ such that
$
  abs(sum_(p in cal(P)_Z) ((k_1 k_2) / p)) ≤ Z exp(-c_1 sqrt(ln Z)) ≤ Z exp(-c_2 sqrt(W)).
$
Form the $|cal(K)| times |cal(P)_Z|$ matrix $T_(k, p) := (k / p)$ and its symmetric $|cal(K)| times |cal(K)|$ Gram matrix $G := T T^*$, with entries $G_(k_1, k_2) = sum_(p in cal(P)_Z) ((k_1 k_2) / p)$ and diagonal $G_(k, k) = |cal(P)_Z| = pi(Z) - pi(Z/2) asymp Z / ln Z$. Because $sqrt(W) = Theta(L^(1/3) (ln L)^(1/6)) ≫ ln |cal(K)| = O(ln L)$, every row $ell^1$-norm satisfies
$
  R := max_(k_1 in cal(K)) sum_(k_2 in cal(K)) abs(G_(k_1, k_2)) ≤ |cal(P)_Z| + |cal(K)| dot Z exp(-c_2 sqrt(W)) = (1 + o(1)) |cal(P)_Z|.
$
Set $a_p := ((-12 N) / p) in {-1, 0, +1}$ for $p in cal(P)_Z$ (fixed, independent of $k$), so that $sum_(p in cal(P)_Z) ((-12 k N)/p) = (T a)_k$ and $norm(a)_2^2 ≤ |cal(P)_Z|$. By operator-norm duality $norm(T)_(2 -> 2)^2 = norm(T T^*)_(2 -> 2) ≤ R$ (certified in exact integer form by `SchurSpectral.schur_gershgorin_quadratic_bound`),
$
  1 / |cal(K)| sum_(k in cal(K)) abs(sum_(p in cal(P)_Z) ((-12 k N) / p))^2
  = norm(T a)_2^2 / |cal(K)|
  ≤ (R dot norm(a)_2^2) / |cal(K)|
  ≤ (1 + o(1)) |cal(P)_Z|^2 / |cal(K)|.
$

== Proof of Theorem 1(1)–(2): Window inclusion, Kalai factored sampling, and two-draw $L_infinity$ uniformity

*Property (1).* Applying Markov's inequality (`SchurSpectral.markov_count_le_sum`) with threshold $epsilon_0 := L^(-1)$ and a union bound over all $M_("win") = (2 w_0 + 1) + (J_("max") + 1) = O(L)$ fixed ($k$-independent) dyadic windows, the fraction of $k in cal(K)$ for which *any* window violates $abs(abs({p in cal(P)_Z : ((-12 k N)/p) = +1}) / abs(cal(P)_Z) - 1/2) > L^(-1)$ is at most $O(L) dot L^2 / |cal(K)| = O(L^(-7))$. Since $k$ is drawn uniformly from $cal(K)_0$ (without knowing $cal(K)$) and $|cal(K)| / |cal(K)_0| ≥ 1/2$, Property (1) holds with probability at least $1/2 - O(L^(-7)) ≥ 1/3$.

*Property (2a): Dyadic window inclusion and class-number lower bound.* Fix any $k in cal(K)_0$ satisfying Property (1), and let $j(k) in {0, dots.c, J_("max")}$ be the unique integer with $2^(j(k)) ≤ sqrt(k) < 2^(j(k)+1)$. Put $s_N := floor(sqrt(N)/4)$ and $t_k := 2^(j(k))$, so $cal(W)_(j(k)) = (t_k s_N / 2, t_k s_N]$ (for $j(k) ≥ 1$; and $(floor(s_N/2), s_N]$ for $j(k) = 0$). Then:
- Upper bound: $t_k s_N ≤ sqrt(k) dot sqrt(N)/4 = sqrt(k N)/4$, so every pair $p_1, p_2 in cal(W)_(j(k))$ satisfies $16 p_1 p_2 ≤ k N$, hence $p_1 p_2 < 3 k N$ (certified for all $k, N ≥ 1$ in `PrivateSwitch.dyadic_window_prod_bound`).
- Lower bound: for $N ≥ 64$, $s_N > (sqrt(N)/4) - 1 ≥ (15/64) sqrt(N)$ and $t_k > sqrt(k)/2$, so $t_k s_N / 2 > (15/256) sqrt(k N) > floor(L_k / 17)$. Hence $cal(W)_(j(k)) subset.eq (floor(L_k / 17), floor(L_k / 4)]$ and $|cal(W)_(j(k))| ≫ L_k / ln L_k$.

For any two distinct split primes $p_1 != p_2 in cal(W)_(j(k))$ with prime ideals $frak(p)_1 | (p_1)$, $frak(p)_2 | (p_2)$ in $cal(O)_k$, if $[frak(p)_1] = [frak(p)_2]$ or $[frak(p)_1] = [overline(frak(p)_2)]$, then $frak(p)_1 overline(frak(p)_2)$ or $frak(p)_1 frak(p)_2$ is principal, say $(x + y theta)$ with $x, y in ZZ$, giving $x^2 + 3 k N y^2 = p_1 p_2 < 3 k N$. This forces $y = 0$ and $x^2 = p_1 p_2$, impossible for distinct primes $p_1 != p_2$ (`PrivateSwitch.distinct_split_prime_classes`). Thus all split primes in $cal(W)_(j(k))$ lie in pairwise distinct classes modulo conjugation, proving unconditionally
$
  h = |Pic(cal(O)_k)| ≥ 1/2 (1/2 - O(L^(-1))) |cal(W)_(j(k))| ≫ L_k / ln L_k.
$

*Property (2b): Explicit $pp(ln N)$-time Kalai factored-integer class sampler and two-draw $L_infinity$ bound.* Every class in $G = Pic(cal(O)_k)$ has a unique canonical primitive positive-definite reduced binary quadratic form $(a, 2 r, c)$ of discriminant $-12 k N$ ($a c = r^2 + 3 k N$, $|2 r| ≤ a ≤ c$, with $r ≥ 0$ at equality), satisfying $1 ≤ a ≤ A_("max") := floor(2 sqrt(k N)) ≤ 2 L_k + 1$. Set $M := ceil((ln L_k)^5)$. One single-draw proposal runs as follows:
1. Run Kalai's descending-chain factored-integer generator [10] on $[1, A_("max")]$ using deterministic AKS primality tests to obtain a uniformly random integer $a in [1, A_("max")]$ *together with its complete prime factorization* $a = product_j q_j^(e_j)$ in expected $pp(ln N)$ bit operations.
2. Compute $g_a := gcd(a, N)$. Since $A_("max") ≤ 2 L^5 sqrt(N) < N$ for $N ≥ N_0$, if $g_a > 1$ then $g_a$ is a verified proper divisor of $N$ (the algorithm halts and outputs $g_a$; in the virtual comparison experiment of Section 2.5 we record an automatic success).
3. Otherwise $gcd(a, N) = 1$. Using the known factorization $a = product_j q_j^(e_j)$, compute the exact number $w'(a)$ of solutions $r mod a$ to $r^2 equiv -3 k N mod a$ via Legendre symbols and Hensel lifting at each prime power $q_j^(e_j)$ ($pp(ln N)$ deterministic bit time). Since $gcd(a, N) = 1$ and $3 k$ is odd squarefree, $w'(a) ≤ 4 dot 2^(omega(a))$ (at most $4$ solutions mod $2^(e_2)$ and at most $2$ mod every odd prime power $q_j^(e_j)$).
4. Accept $a$ with probability $min(w'(a), M) / M$ (reject and restart proposal otherwise).
5. Sample one solution $r mod a$ uniformly at random by solving $r^2 equiv -3 k N mod q_j$ via Las Vegas Tonelli–Shanks (unconditional, expected $pp(ln N)$ bit time), lifting to $q_j^(e_j)$ via Hensel, and combining by CRT.
6. Set $c := (r^2 + 3 k N)/a$; accept and return the class $x = (a, 2 r, c)$ iff $(a, 2 r, c)$ is a canonical primitive reduced form (reject otherwise).

Conditioned on no early split ($gcd(a, N) = 1$), each canonical primitive reduced form $x = (a, 2 r, c) in G$ with $gcd(a, N) = 1$ has exact proposal probability
$
  (1 / A_("max")) dot (min(w'(a), M) / M) dot (1 / w'(a)) = min(1, M / w'(a)) / (A_("max") M).
$
Let $Z := sum_(x in G, gcd(a(x), N) = 1) min(1, M / w'(a(x)))$. Even if $N$ is not squarefree, for any $p | N$ ($p ≥ B$) and $p^e || a$ ($e ≥ 1$), $r^2 equiv -3 k N mod p^e$ has at most $2 p^(floor(e/2))$ roots, so reduced forms with $gcd(a, N) > 1$ number at most $O(A_("max") ln A_("max") (product_(p | N)(1 + 5/p) - 1)) ≤ O((L / B) A_("max") ln A_("max")) = exp(-A H + o(H)) h$. For $gcd(a, N) = 1$, the missing mass from $w'(a) > M$ is at most
$
  sum_(x in G, gcd(a(x), N) = 1) (1 - min(1, M / w'(a(x)))) ≤ 1 / M sum_(a ≤ A_("max"), gcd(a, N) = 1) w'(a)^2 ≤ 16 / M sum_(a ≤ A_("max")) 4^(omega(a)) ≪ (A_("max") (ln A_("max"))^3) / (ln L_k)^5 = O((ln L_k)^(-1) h).
$
Hence $Z ≥ (1 - delta) h$ with $delta = O((ln N)^(-1))$. The acceptance probability per proposal is $Z / (A_("max") M) = Omega((L_k / ln L_k) / (L_k (ln L_k)^5)) = Omega((ln N)^(-6))$, so the expected number of proposals per accepted draw is $O((ln N)^6)$ and the expected *bit time* per accepted draw is $pp(ln N)$. The accepted distribution $P$ on $G$ satisfies $0 ≤ P(x) ≤ 1 / Z$ for every $x in G$, giving the $L^2$ bound (`SchurSpectral.two_draw_l2_cap_bound`)
$
  sum_(x in G) (P(x) - 1/h)^2 = sum_(x in G) P(x)^2 - 1/h ≤ 1/Z - 1/h = Delta / h, quad Delta := (h - Z)/Z ≤ delta/(1 - delta) = O((ln N)^(-1)).
$
Now draw *two* independent accepted classes $R_(i, 1), R_(i, 2) ~ P$ and set $T_i := red(R_(i, 1) R_(i, 2))$ (one form composition + reduction in $O(L^2)$ bit ops, still $pp(ln N)$ bit time). By Cauchy–Schwarz (`SchurSpectral.two_draw_convolution_linf_step`), for *every* $x in G$,
$
  abs(P^(*2)(x) - 1/h) = abs(sum_(y in G) (P(y) - 1/h)(P(x y^(-1)) - 1/h)) ≤ sum_(y in G) (P(y) - 1/h)^2 ≤ Delta / h,
$
establishing $(1 - Delta)/h ≤ P^(*2)(x) ≤ (1 + Delta)/h$ pointwise on $G$. Summing over the $K_(k N) = h / |G^2|$ preimages of each $J in G^2$ under $x |-> x^2$ gives identically $(1 - Delta)/|G^2| ≤ Pr(red(T_i^2) = J) ≤ (1 + Delta)/|G^2|$ for every $J in G^2$.

== Proof of Theorem 1(3): Dyadic-offset pairing, injectivity, and exact $K_(k N)$ cancellation

Put $X_("norm") := floor(sqrt(N)/8)$ (independent of $k$, with $X_("norm") < sqrt(3 k N)/2$ for every $k ≥ 1$), $r := ceil(kappa d / 2)$, $k_0 := 2 r$ (even), $c_0 := floor((log_2 X_("norm"))/k_0) ~ W / (2 kappa c ln 2)$, $w_0 := floor(c_0 / m_b^2)$, and $e_0 := c_0 + w_0$, $Y_0 := 2^(e_0)$. Note that $ln Y_0 = (1 + O(m_b^(-2))) W / (2 kappa c)$ is asymptotically unchanged, every prime in the $2 w_0 + 1$ fixed dyadic bands $(2^(h-1), 2^h]$ ($|h - c_0| ≤ w_0$) lies in $[2^(c_0 - w_0), 2^(c_0 + w_0)] subset.eq [Y_0^(127/128), Y_0]$, and all $2 w_0 + 1 ≤ 2 c_0 ≤ L$ bands are simultaneously covered by Property (1).

*Step 1 (Zero-sum dyadic offset tuples cancel $(ln Y_0)^r$).* Put $cal(T)_r := {(h_1, dots.c, h_r) in [c_0 - w_0, c_0 + w_0]^r : sum_(i=1)^r (h_i - c_0) = 0}$. Convolution with the indicator of the symmetric interval $[-w_0, w_0]$ preserves symmetry and unimodality around $0$, so the central sum $0$ is the most frequent among the $2 r w_0 + 1$ possible sums:
$
  |cal(T)_r| ≥ (2 w_0 + 1)^r / (2 r w_0 + 1).
$
For each split prime $p$ in $[2^(c_0 - w_0), 2^(c_0 + w_0)]$, fix one of the two conjugate prime ideals $frak(p)$ above $p$. Let $cal(B)_(0, r)$ be the set of squarefree integral ideal products $I = frak(p)_1 dots.c frak(p)_r$ whose $r$ distinct primes satisfy $p_i in (2^(h_i - 1), 2^(h_i)]$ for some $(h_1, dots.c, h_r) in cal(T)_r$. By Property (1), each band $(2^(h-1), 2^h]$ contains $M_h ≥ (1/2 - O(L^(-1))) (2^(h-1) / (h ln 2)) ≥ 2^h / (6 c_0) + r$ split primes (for $N ≥ N_0$). Choosing $p_1, dots.c, p_r$ sequentially without replacement for each $(h_1, dots.c, h_r) in cal(T)_r$ yields at least $product_(i=1)^r (2^(h_i) / (6 c_0)) = 2^(r c_0) / (6 c_0)^r$ ordered prime tuples. Because each prime $p_i$ uniquely determines its dyadic band $h_i = ceil(log_2 p_i)$, each unordered ideal $I in cal(B)_(0, r)$ is counted at most $r!$ times. Hence
$
  |cal(B)_(0, r)| ≥ 1 / (r!) dot (2 w_0 + 1)^r / (2 r w_0 + 1) dot 2^(r c_0) / (6 c_0)^r
  = (2^(r c_0) / (r!)) dot 1 / (2 r w_0 + 1) dot ((2 w_0 + 1) / (6 c_0))^r.
$
Since $(2 w_0 + 1) / (6 c_0) ≥ 1 / (6 m_b^2)$ and $r = O(D^(1/3))$, the last two factors satisfy $(2 r w_0 + 1)^(-1) (6 m_b^2)^(-r) = exp(-O(D^(1/3) ln ln L)) = exp(-o(H))$: *the prime-density denominator $c_0^r asymp (ln Y_0)^r$ is cancelled identically by $(2 w_0 + 1)^r$!*

*Step 2 (Double-counting bound on non-coprime pairs).* Let $M_("min") := min_(|h - c_0| ≤ w_0) M_h ≥ 2^(c_0 - w_0) / (6 c_0) = exp(Omega(W))$. Fix any $I_1 in cal(B)_(0, r)$ and any prime $p | Nm(I_1)$ (lying in band $h = ceil(log_2 p)$). For every $I_2 in cal(B)_(0, r)$ divisible by $p$, replacing $p$ by any split prime $p' in (2^(h-1), 2^h]$ not dividing $Nm(I_2)$ yields a distinct ideal $I'_2 in cal(B)_(0, r)$ with the *exact same* balanced band tuple in $cal(T)_r$, and each $I'_2$ arises from at most $r$ choices of $I_2$ (the at most $r$ primes of $I'_2$ in band $h$). Thus $abs({I_2 in cal(B)_(0, r) : p | Nm(I_2)}) ≤ (r / (M_h - r)) |cal(B)_(0, r)|$. Summing over the $r$ primes of $I_1$ and all $I_1 in cal(B)_(0, r)$ gives
$
  abs({(I_1, I_2) in cal(B)_(0, r)^2 : gcd(Nm(I_1), Nm(I_2)) > 1}) ≤ (r^2 / (M_("min") - r)) |cal(B)_(0, r)|^2.
$

*Step 3 (Strict injectivity $Phi : cal(B)_0 -> G$).* Put $cal(B)_0 := {I_1 I_2 : I_1, I_2 in cal(B)_(0, r), gcd(Nm(I_1), Nm(I_2)) = 1}$. Every $I in cal(B)_0$ is a squarefree integral invertible ideal with $Nm(I) ≤ 2^(2 r c_0) ≤ X_("norm") = floor(sqrt(N)/8) < sqrt(3 k N)/2$. Suppose $I, J in cal(B)_0$ satisfy $[I] = [J]$ in $G = Pic(cal(O)_k)$. Then $I overline(J) = (x + y theta)$ is principal for some $x, y in ZZ$ with $x^2 + 3 k N y^2 = Nm(I) Nm(J) ≤ X_("norm")^2 < 3 k N$. Since $Nm(I)$ and $Nm(J)$ are squarefree positive integers with $Nm(I) Nm(J) < 3 k N$, `PrivateSwitch.distinct_sqfree_norm_classes` forces $Nm(I) = Nm(J)$ and $y = 0$, hence $I overline(J) = (|x|) = (Nm(J)) = J overline(J)$; cancelling the invertible ideal $overline(J)$ gives $I = J$! Thus $Phi : cal(B)_0 -> G$ is strictly injective (every ideal in $cal(B)_0$ represents a distinct ideal class).

*Step 4 (Cauchy–Schwarz and exact cancellation of $K_(k N)$ for arbitrary $omega(N)$).* Partition $cal(B)_(0, r)$ into its counts $N_g$ across the $K_(k N) = |G / G^2|$ genus cosets $g in G / G^2$. Every coprime pair $(I_1, I_2)$ in the same coset $g$ satisfies $[I_1 I_2] in g^2 = G^2$, and each product $I_1 I_2 in cal(B)_0$ arises from at most $binom(2 r, r)$ ordered pairs $(I_1, I_2)$. By finite Cauchy–Schwarz (`SchurSpectral.principal_genus_pairing_lower`) and Step 2,
$
  |Phi(cal(B)_0) inter G^2| = |{I in cal(B)_0 : [I] in G^2}|
  ≥ 1 / binom(2 r, r) (sum_g N_g^2 - (r^2 / (M_("min") - r)) |cal(B)_(0, r)|^2)
  ≥ 1 / binom(2 r, r) (1 / K_(k N) - r^2 / (M_("min") - r)) |cal(B)_(0, r)|^2.
$
Crucially, for a general $B$-rough composite $N$, the number of prime factors can be as large as $omega(N) ≤ L / (A H) = D^(2/3) / A$, so $ln K_(k N) ≤ (ln 2) omega(12 k N) = O(D^(2/3))$ is *not* bounded by $o(H)$! Nevertheless, because $J_i = red(T_i^2)$ lies in $G^2$ of size $|G^2| = h / K_(k N)$, multiplying by $1 / |G^2| = K_(k N) / h$ *cancels $K_(k N)$ identically* (certified in `SchurSpectral.genus_cancellation_lower`):
$
  Pr_(J ~ op("Unif")(G^2))[J in Phi(cal(B)_0)]
  = (K_(k N) / h) |Phi(cal(B)_0) inter G^2|
  ≥ (1 - (K_(k N) r^2) / (M_("min") - r)) dot |cal(B)_(0, r)|^2 / (h binom(2 r, r)).
$
Now compare $K_(k N) r^2$ against $M_("min") - r$: we have $ln(K_(k N) r^2) ≤ (ln 2 / A) D^(2/3) + O(ln L) = o(W)$ (since $W = D^(2/3) ln L$ grows by an extra factor $ln L -> infinity$!), whereas $ln(M_("min") - r) = (1 - o(1)) W / (2 kappa c) = Theta(W)$. Therefore $(K_(k N) r^2) / (M_("min") - r) = exp(o(W) - Theta(W)) = exp(-Omega(W)) -> 0$ unconditionally for *every* $B$-rough composite $N$!

Finally, substitute Step 1, the exact factorial identity $(r!)^2 binom(2 r, r) = (2 r)! = k_0!$ (certified in `SchurSpectral.double_factorial_binom_identity`), $2^(2 r c_0) ≥ 2^(-k_0) X_("norm") = exp(-o(H)) X_("norm")$, and Dirichlet's unconditional upper bound $h = h(-12 k N) ≪ L_k ln L_k ≪ L^6 X_("norm")$:
$
  Pr_(J ~ op("Unif")(G^2))[J in Phi(cal(B)_0)]
  ≥ (1 - o(1)) dot (2^(2 r c_0)) / (h dot (2 r)!) dot exp(-o(H))
  ≥ exp(-o(H)) / (k_0!)
  = exp(-((kappa c) / 3 + o(1)) H),
$
using Stirling $ln(k_0!) = k_0 ln k_0 + O(k_0) = (kappa c / 3 + o(1)) D^(1/3) lambda = ((kappa c)/3 + o(1)) H$. Combining with Property (2)'s pointwise $(1 ± Delta)$ uniformity on $G^2$ yields $Pr(red(T_i^2) in Phi(cal(B)_0)) ≥ (1 - Delta) exp(-((kappa c)/3 + o(1)) H)$.

== Proof of Theorem 1(4): Public-transcript invariance and injective switch for all $omega(N) ≥ 2$

Since $N$ is odd, composite, and not a prime power, pick one prime divisor $p | N$ and put $u := p^e || N$, $v := N / u$; then $N = u v$, $u, v > 2$, and $gcd(u, 3 k v) = 1$ (since $N$ is $B$-rough and $3 k < B$). Set $U := (u + theta, -3 k v + theta)$ and $g := u - 3 k v + 2 theta$ in $cal(O)_k = ZZ[theta]$ ($theta^2 = -3 k u v$). Direct expansion (certified in `PrivateSwitch.ideal_gen1_sq`, `ideal_gen1_gen2`, `ideal_gen2_sq`) gives
$
  (u + theta)^2 = u g, quad
  (u + theta)(-3 k v + theta) = theta g, quad
  (-3 k v + theta)^2 = (-3 k v) g.
$
Since $gcd(u, 3 k v) = 1$, these three products generate $(g)$, so $U^2 = (g)$ (hence $U in G[2]$ is invertible of norm $Nm(U) = det mat(u, 1; -3 k v, 1) = u + 3 k v$).

Following Brown [5, Lemma 3.1], define the *virtual comparison experiment*:
- Private randomness generates independent slots $T_i = red(R_(i, 1) R_(i, 2))$ ($R_(i, 1), R_(i, 2) ~ P$), recording the reduced ideals $J_i = red(T_i^2) = (gamma_i) T_i^2$, their norms $a_i = Nm(J_i)$, and the private scalar roots $h_i := ev(gamma_i) Nm(T_i) mod N$ satisfying $a_i equiv h_i^2 mod N$ (where $ev$ maps $theta |-> 0 mod N$, and each $T_i$ is normalized to a representative coprime to $N$ as in [5, p. 9]). If an early Kalai proposal or norm check hits $1 < gcd(a, N) < N$, the real algorithm halts immediately with that verified proper factor, whereas the virtual experiment records `early_split = true` and continues with fresh draws.
- Public randomness (polynomial selection, descent trees, linear algebra) receives *only* the public ideal sequence $(J_1, J_2, dots.c)$ (and never rejected Kalai proposals, $R_(i, 1), R_(i, 2)$, $T_i$, or $gamma_i$) and outputs a nonempty subset $S$ of accepted slots together with a public root $w in (ZZ / N ZZ)^times$ satisfying $w^2 equiv product_(i in S) a_i mod N$.

Condition on the entire public transcript $cal(T)_("pub")$ (which fixes $(J_1, J_2, dots.c)$, $S$, and $w$), choose the least index $i_0 in S$, and condition further on all other private slots ${T_j}_(j != i_0)$. Because the slots are mutually independent, the conditional law of $T_(i_0)$ on the fiber $cal(F)_(J_(i_0)) := {x in G : x^2 = J_(i_0)}$ is proportional to $P^(*2)(x)$. Translating $T_(i_0) |-> T_(i_0) U$ preserves $J_(i_0)$ (since $U^2 = (g)$ is principal) and hence preserves $cal(T)_("pub")$ and ${T_j}_(j != i_0)$ identically, while multiplying $h_(i_0)$ (up to global sign) by
$
  (u + 3 k v) / (u - 3 k v) equiv cases(-1 mod u, +1 mod v)
$
(certified in `PrivateSwitch.private_switch_flip_mod_u` and `private_switch_keep_mod_v`; both $u ± 3 k v$ are units mod $N$ since $gcd(u, 3 k v) = 1$). Let $H(x) := h_(i_0)(x) product_(i in S backslash {i_0}) h_i mod N$. An element $x in cal(F)_(J_(i_0))$ fails to split $N$ iff $gcd(N, w - H(x)) in {1, N}$, i.e., $w equiv +H(x) mod N$ or $w equiv -H(x) mod N$ (so the same sign holds both mod $u$ and mod $v$). For any failure $x$, its translate $x U$ flips sign mod $u$ while preserving sign mod $v$, so $u | (w - H(x U))$ and $v divides.not (w - H(x U))$ (or vice versa with $+H(x U)$), making $gcd(N, w - H(x U))$ a verified proper divisor of $N$.

Thus — even when $omega(N) ≥ 3$, where some pairs $(x, x U)$ both succeed — the involution $x |-> x U$ is a strict *injection* from the failure set $cal(F)_("fail")$ into the success set $cal(F)_("ok") subset.eq cal(F)_(J_(i_0))$. By Property (2)'s pointwise $L_infinity$ bound, $P^(*2)(x) ≤ ((1 + Delta)/(1 - Delta)) P^(*2)(x U)$ for every $x in cal(F)_("fail")$. Summing over $cal(F)_("fail")$ yields $(1 - Delta) W_("fail") ≤ (1 + Delta) W_("ok")$, so `PrivateSwitch.weighted_half_success_from_pairing` certifies
$
  Pr("split" | cal(T)_("pub"), {T_j}_(j != i_0)) = W_("ok") / (W_("ok") + W_("fail")) ≥ (1 - Delta) / 2 = 1/2 - O((ln N)^(-1)) ≥ 1/3,
$
completing the proof of Theorem 1. #h(1fr)#box[$square$]

= Split high/low pure uniform-box descent and strong induction (Proof of Theorem 2)

Fix either pure uniform-box rational schedule $(C, A, c, kappa, v_("hi"), a_("hi"), a_("lo"), s_("ex"))$ from Theorem 2 (Schedule A: $C = 29/4 = 7.25$; Schedule B: $C = 87/10 = 8.70$), with $v_("hi") = s_0 = 401/200$ and $s_("ex") = 101/100$ ($v_("bot") = 301/100$). Let $d$ be the least odd integer $≥ 3$ with $d^3 m_b ≥ c^3 n_b$, $t := d m_b$, $e_A := ceil((A/c) t)$, $B := 2^(e_A)$, $M := floor(N^(1/d))$, $k_0 := 2 ceil(kappa d / 2)$, and $c_0, w_0, e_0, Y_0$ as in Section 2.4.

== Two-regime uniform-box recurrence

Retain Brox's [4, § 2] elementary uniform integer coefficient distribution $F = F_0 + 2(w hat(F) + G R_(bold(c)))$ with $w in (W_("box"), 2 W_("box")]$, $bold(c) in [-H_("box"), H_("box")]^d$, $R_("box") := 2^(t ceil(sqrt(d)))$, $W_("box") := M^2 V_0^2 Y_1^2 R_("box")$, and $H_("box") := 2^(d + 20) d^(10) W_("box") Y_1^2 R_("box")$, giving uniform-box field height parameter
$
  eta_m := (3 + v_("hi")/kappa + 2 v_("hi")/(kappa a_("hi"))) / c^3, quad
  ln(H_("box") M) / (d Lambda_d) -> eta_m.
$
Define the split high/low level recurrence ($Y_i := 2^(e_i)$) by:
- *High levels ($e_i > ceil(sqrt(d)) t$):*
  $
    V_i := 2^(ceil(v_("hi") e_i)), quad
    e_(i+1) := max(e_A, ceil((eta_m t + ceil(v_("hi") e_i)) / a_("hi"))).
  $
- *Low levels ($e_i ≤ ceil(sqrt(d)) t$):*
  $
    V_i := 2^(ceil(2 e_i + s_("ex") e_A)), quad
    e_(i+1) := max(e_A, ceil((eta_m t + ceil(2 e_i + s_("ex") e_A)) / a_("lo"))).
  $
Across all levels, the reference scale $X_i := 16(d + 2)(2 H_("box") + 1) M V_i^d$ satisfies $log_2(2 X_i) / e_(i+1) ≤ a_("hi") d$ on high levels and $≤ a_("lo") d$ on low levels (and $u_i = log_2(2 X_i) / e_(i+1) = Theta(d)$ uniformly across *every* level, including the transition level $i_("tr") + 1$ where $e_(i_("tr")+1) ≤ ceil(sqrt(d)) t$ and the clamp $e_(i+1) = e_A$, because $eta_m t + 2 e_i + s_("ex") e_A asymp a_("lo") e_(i+1)$ everywhere!).

== Imported-lemma and prefactor transfer audit (`U14.1` pure uniform-box framework)

Because Theorem 2 drops discrete-Gaussian sampling completely and operates exclusively on Brox's elementary uniform integer windows [4, §§ 2–6], every imported unconditional analytic lemma transfers directly once its parameter range and full prefactors are verified across both regimes. Table 1 audits all seven obligations explicitly.

#block(breakable:false)[
#set text(size:8.45pt)
#set par(justify:false,leading:.40em)
#table(columns:(1.20fr,1.45fr,2.85fr),align:left,inset:3.8pt,
 table.header(table.cell(fill:pale)[*Obligation*],table.cell(fill:pale)[*Imported source*],table.cell(fill:pale)[*Explicit verification across high & low regimes (with all prefactors)*]),
 [1. Linear sieve (denominators)],[Rosser–Iwaniec (`s_0 = 401/200`), Brox [4, § 3] (`K_("cell") = ceil(exp(D^(1/6) lambda^2))`)],[Require $K_("cell") Y_i B^(s_0) ln B / V_i = o(1)$. Here $K_("cell") ln B = exp(o(H))$. High levels: $Y_i B^(s_0)/V_i = Y_i^(-1.005) B^(2.005) = exp(-Omega(sqrt(d) H)) -> 0$. Low levels: $Y_i B^(s_0)/V_i ≤ B^(s_0 - 1 - s_("ex")) = B^(-0.005) = exp(-0.005 A H) ≪ K_("cell")^(-1) (ln B)^(-1)$.],
 [2. Multiplicative large sieve],[Brox [4, § 3] (`U100` § 2.1, `B.19–B.20`)],[Require $D^C K_("cell")^4 rho^(-1) (Y_i^4 / V_i^2 + Y_i^4 / M) = o(1)$ with $D^C K_("cell")^4 = exp(o(H))$ and $rho ≥ exp(-r_* H)$. High: $Y_i^4/V_i^2 = Y_i^(-0.01) = exp(-Omega(sqrt(d) H)) ≪ rho$. Low: $Y_i^4/V_i^2 = B^(-2 s_("ex")) = exp(-2 s_("ex") A H) ≪ rho$ by $2 s_("ex") A - r_* ≥ 1.04 > 0$. Top ratios: $V_0^2/M = M^(v_("hi")/kappa - 1) -> 0$, $4 R_0 = 2/kappa ≤ 0.625 < 1$, $4 R_1 < v_("hi")/kappa$.],
 [3. Smooth-in-AP (uniform boxes)],[Hildebrand–Tenenbaum, Drappeau, Harper via Brox [4, § 4] (`U100` §§ 1, 5)],[Pure uniform boxes only (zero `(B.1)` / zero GRH!). Internal high boxes ($Y_i ≤ Y_1$): separated-fraction guard $(5 v_("hi") + 1) R_1 ≤ 0.4934 < 1$ (Schedule A) and $0.3133 < 1$ (Schedule B). Low boxes: $V_i ≤ exp(O(sqrt(d) H)) = M^(o(1))$, conductor ceiling $16 V_i^2 = M^(o(1))$. Both algebraic & rational saddles satisfy $u_i = Theta(d)$, $y in [(ln x_+)^(21), x_-^(1/100)]$.],
 [4. Concentration & bad-child recursion],[Brox [4, § 4] (`U40` (S6)–(S14))],[TV relative error on uniform box is $O(q / (Y_1^2 R_("box"))) = exp(-Omega(sqrt(d) H))$, with $m = 1000(j+10)^3 = O((ln D)^3) = o(sqrt(d))$. Bottom large mean: $(2 v_("bot") - 1) A - (p_("lo") + r_*) ≥ 0.3289 > 0$ (A) / $2.0122 > 0$ (B). Contraction: $v_("hi")/a_("hi") ≤ 0.287 < 1$ (high), $(a_("lo") - v_("bot")) A / c - eta_m ≥ 1.02 > 0$ (low); depth $j = Theta(ln D)$, bad-prime fraction $delta_1 ≤ D^(-A_("conc"))$ with $A_("conc") = (j+10)^3$.],
 [5. Search-state & call caps],[Brox [4, § 5] (`H.4`, `H.15`)],[Retain Brox's exact deterministic state cap $M_("att") dot (q_s(n_b + 1) + 1)^(O(j)) = exp((s + o(1)) H)$ (no modification to `H.4`!). Algebraic call quota $r_A = 4096 p_A^(-1) L_s$ gives at most $exp((v_(A, "hi") + o(1)) H)$ high-level algebraic calls and $exp((v_(A, "lo") + o(1)) H)$ low-level algebraic calls; raw proposals $≤ exp((v_("raw,lo") + o(1)) H)$.],
 [6. Bit-operation machine model],[Schedule B: Brox [4, §§ 5–6]; Schedule A: Brown [5, App. E–F] (0 RH/GRH)],[No unit-cost RAM assumption. Schedule B uses Brox's exact conservative non-streamed frame-copy & cubic LLL square-root charges: $max(3 A, v_("raw,lo") + 2 A, v_("raw,hi") + 2 A, v_("raw,lo") + 2 c / 3, 28 c, A + 2 c, v_(A, "lo")) = 8.67625 < 8.70$. Schedule A replaces only the deterministic linear-algebra / square-root / archive-copy stage by [5, App. E–F]'s streamed stack sort and Hensel binary lifting (100% deterministic, zero RH/GRH): $max(2 A, v_("raw,lo"), v_("raw,hi"), 28 c, A + 2 c, v_(A, "lo")) = 7.23047 < 7.25$.],
 [7. Private/public separation],[Theorem 1(3)–(4) + Brox [4, § 6]],[Public descent & matrix selection see *only* $(J_1, dots.c, J_(M_("att")))$; recursive coordinate factorizations on $a_i ≤ X_("norm")$ check $a_i in cal(B)_0$ using only public $a_i$. Every recursive call uses fresh independent random coins.],
)
]

== Strong induction, adaptive subcalls, epoch closure, and Las Vegas termination

We prove by strong induction on $N$ that the algorithm terminates with probability $1$, outputs the exact prime factorization of $N$, and has expected bit complexity $T(N) ≤ C_0 exp((C + epsilon(N)) H(N))$ with $epsilon(N) -> 0$ (where $C in {7.25, 8.70}$ and $C_0 ≥ 1$ is a fixed constant depending only on the schedule).

*Base cases and pre-filtering.* For $N < N_0$ (a fixed threshold depending only on the effective constants of Page's theorem, `U14.1`, and our strict schedule margins), deterministic trial division and AKS certify the exact prime factorization in $O(1)$ time. For $N ≥ N_0$: (i) deterministic AKS tests primality in $pp(ln N)$ bit time; (ii) deterministic perfect-power detection reduces any $N = m^e$ ($e ≥ 2$) to a single recursive call on $m ≤ sqrt(N)$ ($H(m) ≤ 2^(-1/3) H(N)$); (iii) trial division / deterministic sieve up to $B = exp((A + o(1)) H)$ (rate $A < C$) strips any prime factor $≤ B$ and recurses on the reduced cofactor. Thus we may assume $N ≥ N_0$ is odd, $B$-rough, composite, and not a perfect power.

*One independent epoch.* Each epoch uses completely fresh random coins and proceeds through five deterministic-cap stages (aborting the epoch cleanly if any stage fails or exceeds its cap, and proceeding to the next independent epoch — plus Brox's [4, § 6] persistent trial-division backup on exponentially rare overflow paths):
1. *Twist & field setup:* Sample $k in cal(K)_0$ uniformly (Theorem 1), and sample `U14.1`'s pool of $J = 2^(m_b^2)$ independent uniform-box polynomials and character probes (cost rate $28 c < C$, deterministic cap).
2. *Candidate class draws & coordinate factorizations:* Draw at most $M_("att") := ceil(exp((s + eta_1) H))$ independent private slots $T_i = red(R_(i, 1) R_(i, 2))$ via Theorem 1(2) ($pp(ln N)$ expected bit time per draw; halt immediately on any $1 < gcd(a, N) < N$). For each public norm $a_i = Nm(red(T_i^2)) ≤ X_("norm") = floor(sqrt(N)/8)$, invoke the factoring algorithm recursively with *fresh independent coins* to obtain the complete prime factorization of $a_i$. Retain $J_i$ as a broad-band hit iff $a_i = p_1 dots.c p_(k_0)$ lies in $cal(B)_0$ (a purely public predicate of $a_i$).
3. *Multilevel descent:* For each retained hit $J_i in cal(B)_0$ (until collecting $R_("rows") := abs("factor-base + parity columns") + 1 = exp((A + o(1)) H)$ completed rows), run `U14.1`'s deterministic-cap descent on each of the $k_0$ primes $p_j | a_i$ (all lying in $[Y_0^(127/128), Y_0]$). Every algebraic factorization subcall inside the descent invokes the factoring algorithm recursively with *fresh independent coins* on a strictly smaller integer $X < N$:
   - On *high levels* ($e_i > ceil(sqrt(d)) t$), every algebraic value satisfies $log_2 X_i ≤ eta_m d t + d ceil(v_("hi") e_0) ≤ theta_("guard") n_b$ (for $N ≥ N_0$, since $v_("hi") / (2 kappa) < theta_("guard")$), so $H(X_i) ≤ theta_("guard")^(1/3) H(N)$; by Brox's deterministic quota $r_A$, at most $exp((v_(A, "hi") + o(1)) H)$ such calls occur.
   - On *low levels* ($e_i ≤ ceil(sqrt(d)) t$), every algebraic value satisfies $ln X_i ≤ (eta_m d t + 2 d e_i + d s_("ex") e_A) ln 2 = O(L^(5/6) (ln L)^(1/6)) = o(L)$, so by the strong induction hypothesis each low-level recursive call has expected bit time $L_(X_i)[1/3, C] = exp(O(L^(5/18) (ln L)^(13/18))) = exp(o(H))$ (*rate zero!*), and at most $exp((v_(A, "lo") + o(1)) H)$ such calls occur.
4. *Linear algebra, square root, and gcd:* Once $R_("rows") > abs("columns")$ completed rows are collected, the binary exponent matrix necessarily has a *nonzero* $FF_2$-kernel vector $S != emptyset$ (which automatically contains at least one private slot since columns span only factor-base and character-parity entries). Reconstruct the public square root $w$ with $w^2 equiv product_(i in S) a_i mod N$ (cubic LLL in Schedule B, cost $3 A$; deterministic streamed Hensel in Schedule A, cost $2 A$), form the private root $H_S = product_(i in S) h_i mod N$, and test $gcd(N, w - H_S)$. If this yields a verified proper divisor $1 < g < N$, recurse with fresh coins on $g$ and $N / g$.

*Epoch success probability and linearity of expectation.* Condition on the event $cal(E)_("tw")$ that $k in cal(K)_0$ satisfies Theorem 1(1)–(4) ($Pr(cal(E)_("tw")) ≥ 1/3$). Given $cal(E)_("tw")$, `U14.1`'s concentration proof [4, § 4] ensures with probability $1 - o(1)$ that at least $1 - D^(-A_("conc"))$ of primes in every dyadic offset band are good ($k_0 D^(-A_("conc")) = o(1)$), so each slot $J_i$ hits $Phi(cal(B)_0)$ and completes its descent with probability $≥ (1 - o(1)) exp(-((kappa c)/3 + o(1)) H)$. Hence after $M_("att") = exp((s + o(1)) H)$ draws, $≥ R_("rows")$ completed rows are collected with probability $1 - o(1)$, yielding a nonempty dependency $S$ with probability $1 - o(1)$. Conditioned on the entire public transcript and all slots $j != i_0$, Theorem 1(4) guarantees a verified proper divisor $g | N$ with probability $≥ 1/3$. Thus each independent epoch splits $N$ with unconditional probability
$
  p_("ep") ≥ (1/3) dot (1 - o(1)) dot (1/3) ≥ 1 / 10.
$

Now bound the expected bit cost $EE[T_("ep")(N)]$ of *one* epoch (whether it succeeds or aborts!). Because the total number of coordinate calls ($≤ M_("att")$), high-level algebraic calls ($≤ exp((v_(A, "hi") + o(1)) H)$), and low-level algebraic calls ($≤ exp((v_(A, "lo") + o(1)) H)$) are bounded *deterministically* by the epoch caps — and every adaptive recursive subcall uses fresh random coins independent of the history that generated its input $m < N$ — conditional expectation plus the strong induction hypothesis $EE[T(m) | m] ≤ C_0 exp((C + epsilon(m)) H(m))$ yield:
- Coordinate subcalls ($m ≤ sqrt(N)/8$): expected bit cost $≤ C_0 exp((s + 2^(-1/3) C + o(1)) H)$;
- High-level algebraic subcalls ($m ≤ N^(theta_("guard"))$): expected bit cost $≤ C_0 exp((v_(A, "hi") + theta_("guard")^(1/3) C + o(1)) H)$;
- Low-level algebraic subcalls ($m ≤ N^(o(1))$): expected bit cost $≤ C_0 exp((v_(A, "lo") + o(1)) H)$;
- Direct work (Schedule A or B): deterministic bit cost $≤ exp((C_("dir") + o(1)) H)$.

In both Schedule A ($C = 7.25$) and Schedule B ($C = 8.70$), `UnconditionalSchedule.lean` certifies a strict uniform safety margin $delta_C > 0$ ($delta_C ≥ 0.0195$ for `7.25`, $delta_C ≥ 0.0237$ for `8.70`) such that
$
  max(s + 2^(-1/3) C, v_(A, "hi") + theta_("guard")^(1/3) C, v_(A, "lo"), C_("dir")) ≤ C - delta_C.
$
Hence the expected bit cost of one epoch at any composite node $m ≤ N$ (counting direct work plus all recursively factored coordinate and algebraic subcalls of that epoch, prior to recursing on the resulting split of $m$) satisfies $EE[T_("ep")(m)] ≤ 5 C_0 exp((C - delta_C + o(1)) H(m)) ≤ 5 C_0 exp((C - delta_C + o(1)) H(N))$. Because epochs are independent and each splits $m$ into proper divisors $g, m/g < m$ with probability $≥ 1/10$, the expected splitting time at each internal node $m$ of the top-level prime-factorization tree of $N$ is at most $10 dot EE[T_("ep")(m)]$. Even when splits $m = g dot (m/g)$ are arbitrarily unbalanced, the top-level factorization tree of $N$ contains fewer than $Omega(N) ≤ log_2 N ≤ n_b$ internal split nodes (plus at most $Omega(N) ≤ n_b$ prime leaves verified by AKS in $pp(n_b)$ bit time). Summing expected splitting costs over all internal nodes of this tree gives
$
  EE[T_("total")(N)] ≤ n_b dot 10 dot 5 C_0 exp((C - delta_C + o(1)) H(N)) + n_b dot pp(n_b)
  ≤ C_0 exp((C + epsilon(N)) H(N))
$
for all $N ≥ N_0$, since $50 n_b = exp(O(ln L)) ≪ exp((delta_C / 2) H(N))$! This closes the strong induction cleanly for arbitrarily unbalanced splits, proving unconditional Las Vegas termination with probability $1$ and expected bit complexity $L_(N)[1/3, C]$. #h(1fr)#box[$square$]

= Scope of the Lean 4.37.0 verification and reproducibility

Four standalone `Std`-only Lean 4.37.0 modules (`TwistedMatching.lean`, `SchurSpectral.lean`, `PrivateSwitch.lean`, `UnconditionalSchedule.lean`) certify *28* finite theorems without Mathlib and without axioms beyond subsets of `propext`, `Classical.choice`, and `Quot.sound`, verified across all five independent proof-term checkers (`leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, `nanoda_bin`) via the repository script `verify.py --full`.

#block(breakable:false)[
#set text(size:8.65pt)
#set par(justify:false,leading:.40em)
#table(columns:(1.45fr,0.48fr,2.92fr,1.25fr),align:left,inset:3.6pt,
 table.header(table.cell(fill:pale)[*Module*],table.cell(fill:pale)[*Checks*],table.cell(fill:pale)[*Formally certified statements (Lean 4.37.0, `Std` only)*],table.cell(fill:pale)[*Paper reference*]),
 [`TwistedMatching.lean`],[4],[`coprime_mul_eq_sq_left`, `squarefree_mul_eq_sq_imp_eq`, `landau_page_conflict_degree_le_one`, `matching_independent_set_ge_half` (conflict degree $≤ 1$ and independent set $≥ |V|/2$)],[Theorem 1, Lemma 2.1],
 [`SchurSpectral.lean`],[9],[`two_mul_abs_mul_le_sq_add_sq`, `sumNat_swap`, `schur_gershgorin_quadratic_bound`, `markov_count_le_sum`, `principal_genus_pairing_lower`, `two_draw_l2_cap_bound`, `two_draw_convolution_linf_step`, `genus_cancellation_lower` (exact $K_(k N)$ cancellation), `double_factorial_binom_identity` ($(r!)^2 binom(2 r, r) = (2 r)!$)],[Theorem 1(2)–(3), Lemma 2.2, § 2.4],
 [`PrivateSwitch.lean`],[10],[`ideal_gen1_sq`, `ideal_gen1_gen2`, `ideal_gen2_sq` ($U^2 = (g)$ in $ZZ[sqrt(-3 k u v)]$), `private_switch_flip_mod_u`, `private_switch_keep_mod_v`, `half_success_from_pairing`, `weighted_half_success_from_pairing`, `distinct_split_prime_classes`, `distinct_sqfree_norm_classes` (injectivity $Phi : cal(B)_0 -> G$), `dyadic_window_prod_bound` ($16 p_1 p_2 ≤ k N < 3 k N$)],[Theorem 1(2)–(4), §§ 2.3–2.5],
 [`UnconditionalSchedule.lean`],[5],[`headline_uniform_725_verified` ($C = 29/4$), `conservative_uniform_870_verified` ($C = 87/10$), `headline_725_margin_gt_three_twohundredths`, `conservative_870_margin_gt_one_fiftieth`, `both_schedules_cut_brox_141_sharply` (checking all 22 pure uniform-box inequalities and Brox § 6 direct costs)],[Theorem 2, § 3],
)]

*What remains outside Lean.* Page's effective zero-free region and prime-sum error bound [8], Dirichlet's class-number upper bound, Kalai's descending-chain analysis [10], the imported unconditional smooth-in-AP, linear-sieve, large-sieve, and pair-determinant concentration lemmas of Brox [4] (`U100`/`U40`/`U14.1`), Brown's deterministic streamed-stack/Hensel appendices [5, App. E–F] (used only in Schedule A; not used in Schedule B), and the end-to-end Turing-machine model remain outside Lean and rely on mathematical peer review. All Lean source files, axiom audits, build instructions, and the independent Python checker `unconditional_check.py` (which reproduces exact `Fraction` audits of Schedules A & B plus finite tests of the $3/pi^2$ twist density, matching graph, Schur bound, dyadic zero-sum peak, and 3-factor private switch) are archived in the public repository `arturkorb3/faktorisierung-1` under `Preprints/10-unconditional-descent/`.

= References

*1.* H. W. Lenstra, Jr. and C. Pomerance. _A rigorous time bound for factoring integers_. J. Amer. Math. Soc. 5 (1992), 483–516.

*2.* Cogentic / Google Research. _Unconditional integer factorization in time $L_(N)[1/3, O(1)]$_. Unrefereed manuscript (November 2026).

*3.* The KeyBreak Cryptanalysis Agent. _Provable integer factorization via multilevel descent: approaching heuristic bounds_. Unrefereed preprint (26 November 2026), 144 pp.

*4.* J. Brox. #link("https://github.com/JoseBrox/Factoring_after_Google")[Factoring after Google: U100, U40, and optimized U14.1 written proofs]. Public research repository (27 November 2026), `docs/keybreak_u142_proof.md` and `docs/keybreak_u100_proof.md` (unrefereed written checkpoints).

*5.* A. A. Brown. #link("https://hexagonmath.org/2612.02791v1")[Complete integer factorisation at the heuristic number field sieve constant $L_(N)[1/3, (64/9)^(1/3)]$]. Hexagon unrefereed preprint `2612.02791v1` (16 December 2026), 75 pp.

*6.* H. W. Lenstra, Jr., J. Pila, and C. Pomerance. _A hyperelliptic smoothness test, I_. Phil. Trans. Royal Soc. London A 345 (1993), 397–408.

*7.* H. W. Lenstra, Jr., J. Pila, and C. Pomerance. _A hyperelliptic smoothness test, II_. Proc. London Math. Soc. 84 (2002), 105–146.

*8.* H. Davenport. _Multiplicative number theory_. 3rd ed., revised by H. L. Montgomery, GTM 74, Springer (2000), Chapters 14 and 20 (Page's 1935 effective zero-free region).

*9.* M. Agrawal, N. Kayal, and N. Saxena. _PRIMES is in P_. Ann. of Math. 160 (2004), 781–793.

*10.* A. Kalai. _Generating random factored numbers, easily_. J. Cryptology 16 (2003), 287–289.
