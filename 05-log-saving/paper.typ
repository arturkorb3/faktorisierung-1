// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let sans = "Libertinus Serif"
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Effective unconditional deterministic integer factorization in exp(O((ln N)^(2/3)(ln ln N)^(1/6))) time and L[1/3] space", keywords: ("integer factorization", "deterministic algorithms", "number theory", "Siegel zero", "exact counting", "preprint"), date: datetime(year: 2026,month:12,day:19))
  set page(paper: "a4", margin: (left:24mm,right:24mm,top:25mm,bottom:23mm),
    header: [
      #set text(size:8.7pt, fill:muted)
      #text(fill:accent,weight:"bold",tracking:.75pt)[FAKTORISIERUNG 1   /   #"V"]
      #h(1fr) #"Effective unconditional logarithmic saving in time and space"
      #v(-.35em)#line(length:100%,stroke:.5pt+rgb("#97b6b1"))
    ],
    footer: [
      #line(length:100%,stroke:.45pt+rgb("#a6bbb9"))#v(-.45em)
      #set text(size:8.5pt, fill:muted)
      #link("https://github.com/arturkorb3/faktorisierung-1")[arturkorb3 (Artur Korb) · research preprint] #h(1fr) 19 December 2026  #h(10pt) #text(fill:accent, weight:"bold")[ #context counter(page).display("1 / 1",both:true)]
    ])
  set text(font:"Libertinus Serif", lang:"en",size:11.15pt,fill:ink, hyphenate:true)
  set par(justify:true, leading:.68em,spacing:.72em)
  set heading(numbering:"1.1")
  show heading.where(level:1): set text(13.9pt,weight:"bold",fill:accent)
  show heading.where(level:2): set text(11.9pt,weight:"bold",fill:ink)
  show heading.where(level:3): set text(11.15pt,weight:"bold",fill:ink)
  show heading: set block(above:1.35em,below:.75em,sticky:true)
  show link: set text(fill:accent)
  show math.equation: set text(font:"New Computer Modern Math", size:0.96em)
  show math.equation.where(block: false): set math.frac(style: "horizontal")
  show math.equation.where(block:true): set block(above: .72em, below: .72em)
  show raw.where(block: false): it => {
    text(font: "DejaVu Sans Mono", size: .88em,
      it.text.replace(".", "." + sym.zws).replace("_", "_" + sym.zws).replace("/", "/" + sym.zws))
  }
  set table(stroke:(x:.0pt, y:.45pt + pale),inset:5pt)
  set list(indent:1em,body-indent:.55em,spacing:.55em)
  set enum(indent:1em,body-indent:.55em,spacing:.55em)
  body
}
#let paper(title,abstract) = {
  v(.15em)
  text(size:9pt,weight:"bold",tracking:1.25pt,fill:accent)[PREPRINT V   /   WORKING DRAFT  1.0]
  v(.55em)
  block(above:0pt,below:10pt,[
    #set par(justify:false,leading:.4em)
    #text(size:21pt,weight:"bold",hyphenate:false)[#title]
  ])
  text(size:10pt,fill:muted)[Project curator: #link("https://github.com/arturkorb3")[arturkorb3 (Artur Korb)]  #h(8pt) · #h(8pt) AI-assisted mathematics  #h(8pt) · #h(8pt) Not peer reviewed]
  v(.75em)
  block(fill:rgb("#f1f6f5"),stroke:(left:1.6pt+accent),inset:(x:11pt,y:9pt),width:100%)[
    #set text(10.65pt)
    #set par(leading:.55em)
    #text(weight:"bold",fill:accent)[Abstract.] #abstract
  ]
  v(.25em)
}

#show: layout
#let pp = math.op("poly")
#let ord = math.op("ord")
#let bit = math.op("bits")
#let rank = math.op("rank")
#let Re = math.op("Re")
#let Im = math.op("Im")
#let Var = math.op("Var")

#paper([Effective unconditional deterministic integer factorization in $exp(O((ln N)^(2/3)(ln ln N)^(1/6)))$ time and $L_(N)[1/3]$ space], [
We combine the unconditional two-field time–space architecture of Preprint I with the exact counting-network contraction of Shunia (December 2026) to obtain a uniform deterministic complete prime-factorization algorithm with simultaneous worst-case bounds $T(N) ≤ exp(O((ln N)^(2/3)(ln ln N)^(1/6)))$ bit operations and $S(N) ≤ L_(N)[1/3,O(1)]$ work bits, with *no* Generalized Riemann Hypothesis and *no* Siegel ineffectiveness. Three new ingredients make the combination work: (1) an effective Siegel-zero band-phase cancellation theorem showing that any real Landau–Page exceptional zero suffers a uniform phase loss $≥ Lambda_j/(5 alpha^2)$ across the prime band $[sqrt(B),B]$, thereby removing Siegel's ineffective theorem from both Preprint I and the present paper; (2) a box-masked quadratic Paley–Zygmund potential $tilde(Psi)(s)$ that certifies valid sieve polynomials via dyadic greedy bit-fixing without variance concentration, paired with a polynomial-space half-integer Taylor evaluator for the convolution density $psi(y)$ and recursive Preprint I normalizers; and (3) structural sharpness theorems proving that the $(ln ln N)^(1/6)$ saving is tight for binary multiplication trees and all-depth Cauchy–Hermite contractions, with critical wire-overhead threshold $kappa = 1/4$. Twenty-nine finite algebraic and combinatorial results across four companion modules are verified in Lean 4.37.0 using only the standard library. This is an unrefereed working draft; no priority claim is made.
])

= Introduction and main results

Let $N ≥ 2$ be a positive integer of binary length $n = floor(log_2 N) + 1$, and write $L := ln N$ for the natural logarithm, $L_M := ln M = Theta(n^(2/3)(ln n)^(1/3))$ for the per-field base scale of Preprint I ($M = ceil(N^(1/d))$), and $L_(N)[alpha, c] = exp((c + o(1)) L^alpha (ln L)^(1 - alpha))$. We study the worst-case deterministic bit complexity and simultaneous workspace of complete prime factorization on a uniform multitape Turing machine, charging all preprocessing, parameter construction, search, extraction, and verification steps.

Two recent developments frame this paper. First, Preprint I of this series [1] proposed an unconditional deterministic factorization procedure running in simultaneous time $T(N) ≤ L_(N)[2/3, O(1)]$ and workspace $S(N) ≤ L_(N)[1/3, O(1)]$ without assuming any Generalized Riemann Hypothesis (GRH), using classical zero-free regions, the multiplicative large sieve, a prescribed-quotient two-field construction, and an unconditional supplied-multiple splitting lemma. Its sole ineffective ingredient was a single appeal to Siegel's ineffective bound $1 - beta_star scripts(≫)_(epsilon) h^(-epsilon)$ for low-lying real zeros of Dirichlet $L$-functions at polynomial conductors $h ≤ d^J$ in Section 10 of [1]. Second, Shunia [2] (17 December 2026) proved that exact counting over parsimonious $m$-block multiplication networks — combining OpenAI's Cauchy–Hermite interpolation [3], Liu–Zhang–Ren's degree-sensitive contraction [4], and Akshima et al.'s linear-wire multiplication network [5] — accelerates the deterministic selection of two-field sieve polynomials from $L_(N)[2/3, O(1)]$ to $exp(O((ln N)^(2/3)(ln ln N)^(1/6)))$ bit operations. Shunia's reduction, however, relies on the conditional score of `gldanoob` [6, 7] and hence on Dirichlet-GRH (for variance concentration $Var(C) = o(1)$ and for choosing a splitting prime base), calls Cogentic's $exp(O((ln x)^(3/4)))$ divisor finder for the normalizers $phi(q_0)/q_0$, and establishes no $L_(N)[1/3, O(1)]$ workspace bound.

This paper resolves all three limitations simultaneously and proves that the resulting exponent is structurally tight within the binary-tree / Cauchy–Hermite paradigm.

== Statement of main theorems

*Theorem 1 (Effective unconditional time–space factorization).* _Assume the exact counting-network theorem of Shunia [2, Theorem 2.1] (which uses [3, Appendix D], [4, Lemma 5.2], and [5, Theorem 3]) and the classical analytic inputs of Preprint I [1] (Khale's explicit Vinogradov–Korobov region [8], Page's effective zero-free region [9], the multiplicative large sieve [10], and deterministic polynomial-time primality testing [11]). Then there exists a uniform deterministic multitape Turing machine returning the complete prime factorization of every integer $N ≥ 2$ with simultaneous worst-case bounds_
$
  T(N) ≤ exp(O((ln N)^(2/3)(ln ln N)^(1/6))), quad
  S(N) ≤ L_(N)[1/3, O(1)].
$
_No Generalized Riemann Hypothesis is assumed, and every implied constant and asymptotic threshold onset is effective._

*Corollary 1.2 (Full effectiveness of Preprint I).* _Replacing the small-conductor weight $e_(1)(h)$ in Section 10 of Preprint I [1] by the phase-preserving weight $e_1^("eff")(h)$ of Theorem 2 removes the sole appeal to Siegel's theorem in [1]. Consequently, the standalone algorithm of Preprint I achieves $T(N) ≤ L_(N)[2/3, O(1)]$ and $S(N) ≤ L_(N)[1/3, O(1)]$ unconditionally and completely effectively, without using any external counting-network result._

#block(breakable:false)[
#set text(size:10.15pt)
#set par(justify:false,leading:.50em)
#table(columns:(1.55fr,1.75fr,1.1fr,1.05fr,1.0fr),align:left,inset:5.5pt,
 table.header(table.cell(fill:pale)[*Construction*],table.cell(fill:pale)[*Worst-case bit time $T(N)$*],table.cell(fill:pale)[*Workspace $S(N)$*],table.cell(fill:pale)[*Dirichlet-GRH*],table.cell(fill:pale)[*Effective onset*]),
 [Preprint I [1] (v1.0)],[$exp(O(L^(2/3)(ln L)^(1/3)))$],[$L_(N)[1/3,O(1)]$],[Not used],[Ineffective (Siegel)],
 [Shunia [2] (`2612.03218v1`)],[$exp(O(L^(2/3)(ln L)^(1/6)))$],[Not $L_(N)[1/3]$],[Used ([6, 7, 12])],[Effective via GRH],
 [*Corollary 1.2* (Preprint I + Thm. 2)],[$exp(O(L^(2/3)(ln L)^(1/3)))$],[$L_(N)[1/3,O(1)]$],[*Not used*],[*Effective*],
 [*Theorem 1* (this paper)],[$exp(O(L^(2/3)(ln L)^(1/6)))$],[$L_(N)[1/3,O(1)]$],[*Not used*],[*Effective*],
)]

The proof of Theorem 1 rests on two self-contained technical theorems, complemented by a fourth theorem delimiting the boundary of this framework.

*Theorem 2 (Effective Siegel-zero band-phase suppression).* _Adopt the parameters of Preprint I, Section 10: $d ≥ 100$ even, $K = d ln d$, $10^13 K ≤ b ≤ 10^18 K$, $B = e^b$, $cal(J) = [sqrt(B), B] ∩ PP$, $T = B^(1/3)$, $H = B^(1/20)$, $cal(K) = [3500 d, 10000 d] ∩ ZZ$, $P_(d)(z) = sum_(k in cal(K)) z^k/(k!)$, $epsilon_0 = d^5 B^(-1/2)$, and $J = 20000$. Define for $1 < h ≤ H$ the phase-preserving weight_
$
  e_1^("eff")(h) := d^4 sum_(3950 d ≤ j ≤ 4130 d) e^(-Lambda_j) sum_(xi mod h)^ast integral_(-T)^T
    (|P_(d)(S_(xi,j)(t))| + 2 e epsilon_0 (|S_(xi,j)(t)|^2 + epsilon_0^2) e^(Lambda_j)) dif t .
$
_Then for every fixed $F, D > 0$ and all $d ≥ d_(0)(F, D)$ with an effective threshold $d_(0)(F, D)$ (using only Khale [8], Page [9], and the large sieve [10], with no Siegel theorem and no GRH):_
+ _The smooth-window distribution estimate (D1) of Preprint I holds uniformly for all $M^99 ≤ Y ≤ M^103$, $I subset.eq [Y, 2Y]$ of length $≥ Y e^(-10^5 K)$, $q ≤ M^2$, and $gcd(v, q) = 1$, with $e_1^("eff")$ in place of $e_1$._
+ _$sum_(1 < h ≤ H) e_1^("eff")(h) ≤ d^40$._
+ _$sum_(1 < h ≤ d^J) e_1^("eff")(h) scripts(≪)_("eff", J, D) d^(-D)$._

*Theorem 3 (Box-masked Paley–Zygmund potential and polynomial-space evaluation).* _Set $C'_0 := 4$, which strictly exceeds $product_(p > 3)(1 + 4/p^2) < 3$, and let $cal(B) = product_(i=1)^2 ([0, U_i) × [0, V_i)) subset.eq Omega = {0, 1}^(K_("bits"))$ be the dyadically embedded four-dimensional search box of Preprint I, Section 3, with density $alpha_(cal(B)) = abs(cal(B)) / 2^(K_("bits")) in (1/16, 1]$. Define_
$
  tilde(Psi)(s) := bold(1)_(s in cal(B))(s) dot (Z_(0)(s) - Z_(0)(s)^2 / (4 C'_0) - 1/2 - 2 C'_0 Q_("err")(s)),
  quad Q_("err")(s) := Q_("mass")(s) + Q_("Gram")^("raw")(s) + Q_("del")^("pure")(s),
$
_where $Q_("mass")$ is centered at the exact finite expectation $mu_i^("exact")$, $Q_("Gram")^("raw")$ sums raw congruence-gated Gram squares of bounded arity ($≤ 4$ product tests and $≤ 2$ linear congruences), and $Q_("del")^("pure")$ uses zero smoothness tests. Then:_
+ _For all sufficiently large $N$ (effectively), $bb(E)_(s in Omega)[tilde(Psi)(s)] ≥ 1/80 > 0$._
+ _For every $s in Omega$, $tilde(Psi)(s) > 0$ implies $s in cal(B)$, $1/2 < Z_(0)(s) < 16$, and $Q_("err")(s) < 1/2$, which deterministically implies every hypothesis of Lemma 6 and the peeling consistency proof of Preprint I, Section 8._
+ _The expansion $tilde(Psi)(s) = sum_(j in J_0) c_j I_(j)(s)$ has $|J_0| = exp(O(K))$ terms of constant test arity; every dyadic approximation $tilde(c)_j$ to absolute error $epsilon = 2^(-ceil(140 b))$ is computable in $exp(O(n^(4/9)(ln n)^(5/9)))$ time and $exp(O(n^(2/9)(ln n)^(7/9))) ≪ L_(N)[1/3, O(1)]$ workspace using an exact half-integer Taylor recurrence for $psi(y)$ and recursive Preprint I normalizers; and dyadic greedy bit-fixing with Shunia's Theorem 2.1 finds a leaf $s_star$ with $tilde(Psi)(s_star) > 0$ in $exp(O(L^(2/3)(ln L)^(1/6)))$ bit operations and $pp(n)$ workspace._

*Theorem 4 (Structural sharpness and phase transitions).* _Within the two-field counting-network contraction framework (binary or $s$-way multiplication trees of $m$ blocks, Cauchy–Hermite interpolation of arbitrary depth $d ≥ 1$ with edge-duplication factor $upright("dup")$, and Liu–Zhang–Ren scalar contraction):_
+ *(All-depth Cauchy–Hermite convergence).* _At $upright("dup") = 2$, the depth-$d$ log-group saving series obeys $G(d, 2) = sum_(j=1)^d 3/(4^j - 1) < 19/15 < 4/3$ for every depth $d ≥ 1$, bounding the gain of arbitrarily deep recursion over depth $d = 1$ to at most $(4/3)^(1/6) < 1.05$. Divergence occurs if and only if $upright("dup") ≤ 1$._
+ *(Tree and multilinear wire bounds).* _Every binary multiplication tree over $m$ blocks obeys Kraft's equality and $M(cal(T)) ≥ W log_(2)(W/Delta_("blk"))$, while every $s$-way multilinear/FFT gadget ($s ≥ 3$) over $D$ bits uses $Omega(s^2 D)$ wires and worsens the binary tree by $(s/2)^2 / log_2 s > 1$ ($s^4 < 2^(s^2)$)._
+ *(Binary-tree sharpness and critical threshold $kappa = 1/4$).* _For general block-tree wire overhead $M = O(W (log_2 m)^kappa)$ ($kappa in [0, 1]$), the optimal two-stage contraction exponent on $W = Theta(L^(2/3)(ln L)^(1/3))$ is_
  $
    exp(O(L^(2/3) (ln L)^(1/3 - 1/(2(2 kappa + 1))))).
  $
  _In particular, $kappa = 1$ (binary tree) is sharp at $(ln L)^(+1/6)$ with explicit algebraic lower bound $8 c_1 lambda F^6 ≥ 729$; $kappa = 1/2$ still sits at $(ln L)^(+1/12)$; and crossing $exp(O(L^(2/3)))$ requires $kappa < 1/4$ (yielding $exp(O(L^(2/3)(ln L)^(-1/6)))$ at $kappa = 0$)._

== Proof map and points for review

Section 2 proves Theorem 2 and Corollary 1.2. Section 3 establishes the algebraic, box-embedding, and greedy bit-fixing properties of $tilde(Psi)$. Section 4 gives the exact arity audit of $Q_("err")$, the deterministic transfer to Preprint I Lemma 6, the half-integer Taylor evaluator for $psi(y)$, and the recursive space accounting for $delta_(i a)$. Section 5 combines these pieces with Shunia [2, Theorem 2.1] to prove Theorem 1. Section 6 proves Theorem 4. Section 7 documents the 29 Lean 4.37.0 axiom checks and the high-precision numerical check script.

*Points for independent review.* Reviewers should pay particular attention to: (i) the contour shift at $Re s = 1 - (7/4) b^(-3/4)$ and partial summation for the Landau–Page character $chi_star$ in Section 2.3; (ii) the exact match between the raw congruence indicator $cal(B)_(j k)^("raw")$, the centered row-mass penalty $Q_("mass")$, and Preprint I Lemmas 5–6 in Section 4.1; (iii) the polynomial-space verification of Shunia's leaf prime-membership query in Section 5.1; and (iv) the truncation and rounding error accounting of the half-integer Taylor series for $psi(y)$ in Section 4.3.

= Effective Siegel-zero band-phase suppression (Theorem 2)

We first inspect the exact point in Preprint I [1, Section 10] where Siegel's ineffective theorem entered. For each integer $3950 d ≤ j ≤ 4130 d$, recall that $alpha = alpha_j > 0$ is uniquely defined by $integral_(1/2)^1 e^(alpha y) dif y = j$, with $sigma = 1 - alpha/b$, $Lambda_j = integral_(1/2)^1 e^(alpha y) (dif y)/y$, and $T = B^(1/3)$. For every admissible degree $d ≥ 100$ we have $j ≥ 395000$, and since $integral_(1/2)^1 e^(14 y) dif y = (e^14 - e^7)/14 < 86000 < 395000$, we have the explicit unconditional lower bound
$
  alpha = alpha_j > 14 quad "for all " d ≥ 100 " and all " 3950 d ≤ j ≤ 4130 d.
$

In Preprint I, the estimate (D3) for primitive characters $xi mod h$ with $h ≤ d^J$ ($J = 20000$) shifts the Perron contour of $-L'_(xi)(s - i t)/L_(xi)(s - i t)$ to $Re s = 1 - b^(-3/4)$ up to height $B^4$. At heights $|Im s| ≥ 10$, Khale's explicit Vinogradov–Korobov region [8, Theorem 1.1] gives an *effective* zero-free width $≫ (ln h + (ln |Im s|)^(2/3)(ln ln |Im s|)^(1/3))^(-1) ≫ b^(-2/3)(ln b)^(-1/3) ≫ 2 b^(-3/4)$. At small heights $|Im s| ≤ 10$, however, Preprint I appealed to Siegel's ineffective estimate $1 - beta_star scripts(≫)_(epsilon) h^(-epsilon)$ to rule out a real exceptional zero $beta_star > 1 - 2 b^(-3/4)$.

Our key observation is that a real exceptional zero $beta_star$ does *not* need to be ruled out at all. Because $L_(chi_star)(s)$ has a *zero* (not a pole) at $s = beta_star$, the residue of $-L'_(chi_star)/L_(chi_star)$ carries a *minus sign*, sending $S_(chi_star, j)(t)$ near $-Z_(j)(t; delta_star)$ instead of $+Z_(j)(t; 0)$. Across the continuous prime band $y in [1/2, 1]$, no real frequency $t in RR$ can simultaneously align $-e^(i b t y)$ with $+1$. The resulting uniform phase loss crushes $|P_(d)(S_(chi_star, j)(t))|$ by an effective superpolynomial factor $exp(-700 d / alpha^2)$.

== Uniform band-phase loss

For $alpha ≥ 14$, $delta_star ≥ 0$, and $theta in RR$, put $alpha' := alpha - delta_star$, $Lambda(alpha) := integral_(1/2)^1 e^(alpha y) (dif y)/y$, and
$
  Z(alpha', theta) := integral_(1/2)^1 e^((alpha' + i theta) y) (dif y)/y.
$

*Lemma 2.1 (Uniform band-phase loss).* _For every real $alpha ≥ 14$, every $delta_star ≥ 0$, and every $theta in RR$,_
$
  Lambda(alpha) - Re(-Z(alpha - delta_star, theta)) ≥ (Lambda(alpha))/(5 alpha^2).
$

*Proof.* Write $Delta := Lambda(alpha) + Re Z(alpha', theta) = integral_(1/2)^1 (e^(alpha y) + e^(alpha' y) cos(theta y)) (dif y)/y$. Since $e^(alpha' y) ≤ e^(alpha y)$ on $[1/2, 1]$, the integrand decomposes into two pointwise nonnegative parts:
$
  e^(alpha y) + e^(alpha' y) cos(theta y)
  = (e^(alpha y) - e^(alpha' y)) + e^(alpha' y)(1 + cos(theta y)) ≥ 0.
$

*Case 1: $delta_star ≥ 1/alpha^2$.* For every $y in [1/2, 1]$ we have $delta_star y ≥ 1/(2 alpha^2)$. Using $1 - e^(-x) ≥ x/2$ on $[0, 1]$ (and $1 - e^(-x) ≥ 1 - e^(-1) > 1/2$ for $x ≥ 1$), we obtain $1 - e^(-delta_star y) ≥ 1/(4 alpha^2)$ throughout $[1/2, 1]$. Hence $Delta ≥ (1/(4 alpha^2)) integral_(1/2)^1 e^(alpha y)(dif y)/y = Lambda(alpha)/(4 alpha^2) > Lambda(alpha)/(5 alpha^2)$.

*Case 2: $0 ≤ delta_star < 1/alpha^2$.* On $[1/2, 1]$, $e^(-delta_star y) ≥ e^(-1/alpha^2) ≥ e^(-1/196) > 99/100$, and $1/y ≥ 1$, so
$
  Delta ≥ 99/100 integral_(1/2)^1 e^(alpha y)(1 + cos(theta y)) dif y.
$
Note also that $Lambda(alpha) ≤ 2 integral_(1/2)^1 e^(alpha y) dif y = 2(e^alpha - e^(alpha/2))/alpha < 2 e^alpha / alpha$, so $e^alpha / alpha > Lambda(alpha)/2$.

*Subcase 2a: $|theta| ≤ pi/2$.* Then $|theta y| ≤ pi/2$ on $[1/2, 1]$, so $cos(theta y) ≥ 0$ and $1 + cos(theta y) ≥ 1$. Thus $Delta ≥ (99/100) integral_(1/2)^1 e^(alpha y) dif y ≥ (99/200) Lambda(alpha) > Lambda(alpha)/(5 alpha^2)$.

*Subcase 2b: $|theta| > pi/2 > 3/2$.* Integrating directly gives
$
  integral_(1/2)^1 e^(alpha y) cos(theta y) dif y
  = [ (e^(alpha y)(alpha cos(theta y) + theta sin(theta y))) / (alpha^2 + theta^2) ]_(1/2)^1
  ≥ - (e^alpha + e^(alpha/2)) / sqrt(alpha^2 + theta^2),
$
using $|alpha cos u + theta sin u| ≤ sqrt(alpha^2 + theta^2)$. Therefore
$
  integral_(1/2)^1 e^(alpha y)(1 + cos(theta y)) dif y
  ≥ e^alpha / alpha (1 - e^(-alpha/2) - (1 + e^(-alpha/2)) / sqrt(1 + theta^2/alpha^2)).
$
Since $|theta| > 3/2$ and $alpha ≥ 14 ≥ 4$, the exact polynomial inequality $4 alpha^6 < (alpha^2 - 1)^2 (4 alpha^2 + 9)$ implies $(1 + theta^2/alpha^2)^(-1/2) < (1 + 9/(4 alpha^2))^(-1/2) < 1 - 1/alpha^2$. Moreover, $alpha^2 e^(-alpha/2)$ decreases for $alpha ≥ 4$, and at $alpha = 14$ we have $14^2 e^(-7) < 0.179 < 1/4$, so $4 alpha^2 e^(-alpha/2) ≤ 1$ for all $alpha ≥ 14$. Hence,
$
  1 - e^(-alpha/2) - (1 + e^(-alpha/2))(1 - 1/alpha^2)
  = 1/alpha^2 - 2 e^(-alpha/2) + e^(-alpha/2)/alpha^2 ≥ 1/(2 alpha^2).
$
Multiplying by $(99/100) (e^alpha/alpha) > (99/200) Lambda(alpha)$ yields $Delta ≥ (99/400) Lambda(alpha)/alpha^2 > Lambda(alpha)/(5 alpha^2)$. #h(0.6em)#h(1fr)#box[$square$]

== Truncated exponential tails and deletion stability

*Lemma 2.2 (Chernoff tails and quadratic prefactor for $P_d$).* _Let $d ≥ 100$, $3950 d ≤ j ≤ 4130 d$, and $cal(K) = [3500 d, 10000 d] ∩ ZZ$. For all complex numbers $z, w in CC$ with $|z|, |w| ≤ Lambda_j + 1$ and $|w - z| ≤ epsilon_0$:_
+ _$|P_(d)(z)| ≤ |z|^2 e^(|z|) ≤ |z|^2 e^(Lambda_j + 1)$._
+ _$|P_(d)(w) - P_(d)(z)| ≤ 2 e epsilon_0 (|z|^2 + epsilon_0^2) e^(Lambda_j)$._
+ _$|P_(d)(z)| ≤ e^(Re z) + 2 e^(Lambda_j - 25 d)$._

*Proof.* For every $k in cal(K)$ we have $k ≥ 3500 d ≥ 3$, hence $k! ≥ (k - 2)!$ and $k! ≥ k (k - 3)!$. Thus $|P_(d)(z)| ≤ |z|^2 sum_(k in cal(K)) |z|^(k-2)/(k-2)! ≤ |z|^2 e^(|z|)$, proving (1). For (2), set $M := max(|z|, |w|) ≤ |z| + epsilon_0 ≤ Lambda_j + 1$. Since $|w^k - z^k| ≤ k |w - z| M^(k-1)$ and $k/k! = 1/(k-1)! ≤ 1/(k-3)!$, we get
$
  |P_(d)(w) - P_(d)(z)| ≤ epsilon_0 M^2 sum_(k in cal(K)) M^(k-3)/(k-3)!
  ≤ epsilon_0 (|z| + epsilon_0)^2 e^(Lambda_j + 1)
  ≤ 2 e epsilon_0 (|z|^2 + epsilon_0^2) e^(Lambda_j).
$
For (3), $P_(d)(z) = e^z - sum_(k < 3500 d) z^k/k! - sum_(k > 10000 d) z^k/k!$, so $|P_(d)(z)| ≤ e^(Re z) + sum_(k < 3500 d) r^k/k! + sum_(k > 10000 d) r^k/k!$ with $r := Lambda_j + 1$. Since $1 ≤ 1/y ≤ 2$ throughout $[1/2, 1]$, we have $j ≤ Lambda_j ≤ 2 j ≤ 8260 d$, hence $3950 d < r ≤ 8261 d$ (for $d ≥ 100$). For any $lambda in (0, 1)$, $sum_(k ≤ K_0) r^k/k! ≤ lambda^(-K_0) e^(lambda r)$. Setting $K_0 = 3500 d$ and $lambda = theta_("lo") := K_0/r ≤ 3500/3950 < 0.8861$ gives $theta_("lo")(1 - ln theta_("lo")) < 0.9933$, hence $sum_(k < 3500 d) r^k/k! ≤ exp(0.9933 r) ≤ e^(Lambda_j - 25 d)$ (since $0.0067 dot 3950 d - 1 > 25 d$ for $d ≥ 100$). Likewise for $K_1 = 10000 d$ and $lambda = theta_("hi") := K_1/r ≥ 10000/8261 > 1.2105$,
$
  sum_(k > K_1) r^k/(k!) ≤ theta_("hi")^(-K_1) e^(theta_("hi") r) = exp(r theta_("hi")(1 - ln theta_("hi"))) < exp(0.98 r) ≤ e^(Lambda_j - 78 d) ≤ e^(Lambda_j - 25 d).
$ Adding the two tails yields (3). #h(0.6em)#h(1fr)#box[$square$]

== Proof of Theorem 2 and Corollary 1.2

*Proof of Theorem 2.* Fix $J = 20000$ and $Q_0 := d^J$. First, (a) follows verbatim from (D4) and (D5) of Preprint I, Section 10: for every character $chi mod q$ induced by a primitive character $xi mod h$ ($1 < h ≤ H$), Lemma 2.2(2) gives $|P_(d)(S'_(chi,j)(t))| ≤ |P_(d)(S_(xi,j)(t))| + 2 e epsilon_0 (|S_(xi,j)(t)|^2 + epsilon_0^2) e^(Lambda_j)$, which is independent of $q$ and the at most two deleted primes, so $e_1^("eff")(h)$ dominates the normalized contribution of every lift of $xi$ to any modulus $q ≤ M^2$ divisible by $h$.

Second, for (b), Lemma 2.2(1) gives $e^(-Lambda_j)|P_(d)(S_(xi,j)(t))| ≤ e |S_(xi,j)(t)|^2$ on $[-T, T]$ (as $|S_(xi,j)(t)| ≤ Lambda_j + 1$ by (D3) at $h = 1$ and the triangle inequality). Summing over $1 < h ≤ H$ and applying Preprint I's integrated large sieve (D6) ($sum_(h ≤ H) sum^ast integral_(-T)^T |S_(xi,j)(t)|^2 dif t scripts(≪)_("eff") e^(2 alpha_j) b^2$) yields
$
  sum_(1 < h ≤ H) e_1^("eff")(h)
  scripts(≪)_("eff") d^5 (e^(2 alpha_("max")) b^2 + H^2 T epsilon_0^3)
  scripts(≪)_("eff") d^11 b^2 + d^20 B^(1/10 + 1/3 - 3/2) ≤ d^40
$
effectively for large $d$ (since $b ≤ 10^18 d ln d$).

Third, we prove (c) effectively without Siegel's theorem. By Page's 1935 effective theorem [9, Ch. 14] on $|Im s| ≤ 10$ combined with Khale's explicit Vinogradov–Korobov region [8, Theorem 1.1] on $10 ≤ |Im s| ≤ 3 B^4$, there is an effective constant $c_0 > 0$ such that across all primitive characters $xi mod h$ with $1 < h ≤ Q_0 = d^J$, *at most one* primitive real character $chi_star mod h_star$ can have a zero in $Re s ≥ 1 - 2 b^(-3/4)$, $|Im s| ≤ 3 B^4$, and any such zero $beta_star$ is real and simple (since $c_0 / ln(12 Q_0) ≍ 1/ln d ≫ 2 b^(-3/4)$ effectively for $d ≥ d_(0)(J)$).

- *All regular characters $xi ≠ chi_star$ ($1 < h ≤ Q_0$):* No zero lies in $Re s ≥ 1 - 2 b^(-3/4)$, $|Im s| ≤ 3 B^4$. Shifting the Perron contour to $Re s = 1 - b^(-3/4)$ exactly as in Preprint I, Section 10 proves $|S_(xi,j)(t)| scripts(≪)_("eff", J, D) d^(-D)$ uniformly on $|t| ≤ T$. Since $k ≥ 3500 d$, $|P_(d)(S_(xi,j)(t))| ≤ |S_(xi,j)(t)|^2 e^(o(1))$; integrating over $[-T, T]$ via (D6) rather than a pointwise length-$T$ bound shows that each regular conductor contributes $e_1^("eff")(h) scripts(≪)_("eff", J, D) d^9 b^2 e^(-Lambda_j) + B^(-1/3) scripts(≪)_("eff", J, D) e^(-3000 d)$.
- *The single possible exceptional character $chi_star mod h_star$:* Decompose the sum over primitive $xi mod h_star$ into the regular characters $xi ≠ chi_star$ (handled by the preceding bullet) and $chi_star$ itself. If $beta_star ≤ 1 - (3/2) b^(-3/4)$, then $beta_star$ lies at distance $≥ (1/2) b^(-3/4)$ to the left of $Re s = 1 - b^(-3/4)$, so the regular bound applies unchanged. Otherwise $beta_star > 1 - (3/2) b^(-3/4)$. Shift the Perron contour for $chi_star$ to the vertical line $Re s = 1 - (7/4) b^(-3/4)$ instead of $1 - b^(-3/4)$. Every other zero of $L(s, chi_star)$ in $|Im s| ≤ 3 B^4$ has real part $< 1 - 2 b^(-3/4)$ and is therefore separated by $≥ (1/4) b^(-3/4)$ to the left of the contour, while the unique simple zero $s = beta_star + i t$ lies at distance $≥ (1/4) b^(-3/4)$ to the right of the contour (and strictly inside the height window $|t| ≤ T = B^(1/3) ≪ B^4$). Picking up the residue $-x^(beta_star + i t)/(beta_star + i t)$ yields, uniformly for $sqrt(B) ≤ x ≤ B$ and $|t| ≤ T$,
  $
    sum_(m ≤ x) Lambda_("vM")(m) chi_(star)(m) m^(i t)
    = - (x^(beta_star + i t))/(beta_star + i t) + O_("eff", J)(x b^4 exp(-7/8 b^(1/4))).
  $
  Partial summation against $x^(-sigma)/ln x$ cancels the denominator $beta_star + i t$ upon differentiating $-x^(beta_star + i t)/(beta_star + i t)$ and substitutes $x = B^y$ with $delta_star := (1 - beta_star) b ≥ 0$:
  $
    S_(chi_star, j)(t) = -Z(alpha_j - delta_star, b t) + O_("eff", J)(e^(alpha_j) b^5 exp(-7/8 b^(1/4))).
  $
  By Lemma 2.1, $Re S_(chi_star, j)(t) ≤ Lambda_j - Lambda_j/(5 alpha_j^2) + o(1) ≤ Lambda_j - 780 d / alpha_j^2$ uniformly for $|t| ≤ T$. Applying Lemma 2.2(3) gives
  $
    max_(|t| ≤ T) |P_(d)(S_(chi_star, j)(t))|
    ≤ exp(Lambda_j - 780 d / alpha_j^2) + 2 exp(Lambda_j - 25 d)
    ≤ 2 exp(Lambda_j - 700 d / alpha_j^2).
  $
  Now split $[-T, T]$ at $|S_(chi_star, j)(t)| ≤ 1$ versus $> 1$: on the first set $|P_(d)(S_(chi_star,j)(t))| ≤ |S_(chi_star,j)(t)|^2 dot e$ by Lemma 2.2(1); on the second set $|P_(d)(S_(chi_star,j)(t))| ≤ |S_(chi_star,j)(t)|^2 dot 2 exp(Lambda_j - 700 d/alpha_j^2)$. Because $Lambda_j - 700 d/alpha_j^2 > 1$, the second factor dominates on both sets. Integrating against (D6) gives
  $
    e_1^("eff")(h_star)
    scripts(≪)_("eff") d^5 e^(2 alpha_("max")) b^2 exp(-700 d / alpha_("max")^2) + d^5 B^(-1/3)
    scripts(≪)_("eff", D) d^(-D),
  $
  since $alpha_("max") = ln d + O(ln ln d)$ makes $d / alpha_("max")^2 ≫ d / (ln d)^2 ≫ D ln d$.

Applying the single-exception pigeonhole sum bound across all $1 < h ≤ d^J$ gives $sum_(1 < h ≤ d^J) e_1^("eff")(h) scripts(≪)_("eff", J, D) d^(-D)$. Finally, the principal character $h = 1$ requires no Siegel bound (only Khale's explicit zeta zero-free region), completing the proof of Theorem 2. Corollary 1.2 follows immediately because every other step of Preprint I (Sections 2–9 and 11) is already effective. #h(0.6em)#h(1fr)#box[$square$]

= The box-masked quadratic Paley–Zygmund potential

To combine Preprint I with Shunia's exact counting-network theorem [2, Theorem 2.1], we must select a certified coefficient tuple $s = (s_1, v_1, s_2, v_2)$ in the four-dimensional box $cal(B) = product_(i=1)^2 ([0, U_i) × [0, V_i))$ via greedy bit-fixing on dyadic conditional averages. Unlike `gldanoob`'s GRH score [6], Preprint I's unconditional moment bound (Lemma 5 of [1]) gives only
$
  bb(E)_(s in cal(B))[Z_(0)(s)] = 1 + o(1), quad
  1 ≤ bb(E)_(s in cal(B))[Z_(0)(s)^2] = Gamma(u, m) + o(1) ≤ product_(p > 3) (1 + 4/p^2),
$
so $Var(Z_0) = Gamma(u, m) - 1$ need not vanish and $bb(E)[(Z_0 - 1)^2]$ does not tend to zero.

*Lemma 3.1 (Explicit universal constant $C'_0 = 4$).* _For every finite $M ≥ 5$, $product_(m=5)^M (1 + 4/m^2) < 3 < 4$. In particular, $Gamma(u, m) ≤ product_(p > 3)(1 + 4/p^2) < 3 < 4 =: C'_0$ uniformly over all $N, u, m$._

*Proof.* For $m ≥ 15$, the rational function $g(m) = (m + 4)/(m - 1)$ satisfies $1 + 4/m^2 ≤ g(m)/g(m+1)$ (equivalently $(m^2 + 4)(m - 1)(m + 5) ≤ m^2(m + 4)m$, since the difference is $m^2 - 16 m + 20 ≥ 5$). Telescoping from $m = 15$ gives $product_(m=15)^M (1 + 4/m^2) ≤ g(15) = 19/14$, while direct integer evaluation on $5 ≤ m ≤ 14$ satisfies $19 dot product_(m=5)^14 (m^2 + 4) < 3 dot 14 dot product_(m=5)^14 m^2$. This finite-to-all-$M$ proof is checked in `SiegelPhase.lean` (Section 7). #h(0.6em)#h(1fr)#box[$square$]

== Pointwise double implication and box masking

For nonnegative quantities $Z_0 ≥ 0$, $Q_("err") ≥ 0$ and any $C'_0 ≥ 1$ (fixed to $C'_0 = 4$ below), define
$
  Psi(Z_0, Q_("err")) := Z_0 - Z_0^2/(4 C'_0) - 1/2 - 2 C'_0 Q_("err").
$
Embed the four-dimensional box $cal(B) = [0, U_1) × [0, V_1) × [0, U_2) × [0, V_2)$ into the power-of-two hypercube $Omega = {0, 1}^(K_("bits"))$ where $K_("bits") = sum_(i=1)^2 (ceil(log_2 U_i) + ceil(log_2 V_i)) = O(L_M)$. Each side covers strictly more than half its power-of-two range, so the box density satisfies $alpha_(cal(B)) = abs(cal(B))/2^(K_("bits")) in (1/16, 1]$.

*Crucial masking requirement.* Notice that $Psi(0, 0) = -1/2 < 0$. If one simply extended $Z_0 = Q_("err") = 0$ outside $cal(B)$ without masking the constant term $-1/2$, the global mean over $Omega$ would become $alpha_(cal(B)) bb(E)_(cal(B))[Psi] - (1/2)(1 - alpha_(cal(B)))$, which turns negative whenever $alpha_(cal(B)) < 2/3$. We therefore multiply *every* term of $Psi$ — including $-1/2$ — by the box indicator:
$
  tilde(Psi)(s) := bold(1)_(s in cal(B))(s) dot Psi(Z_(0)(s), Q_("err")(s)).
$

*Proposition 3.2 (Pointwise certificate, box mean, and greedy bit-fixing).* _Fix $C'_0 = 4$._
+ *(Pointwise certification).* _For every $s in Omega$, $tilde(Psi)(s) > 0$ implies simultaneously $s in cal(B)$, $1/2 < Z_(0)(s) < 16$, and $Q_("err")(s) < 1/2$._
+ *(Global mean on $Omega$).* _If $bb(E)_(cal(B))[Z_0] = 1 + o(1)$, $bb(E)_(cal(B))[Z_0^2] ≤ C'_0 + o(1)$, and $bb(E)_(cal(B))[Q_("err")] = o(1)$, then $bb(E)_(s in Omega)[tilde(Psi)(s)] ≥ (1/16)(1/4 - o(1)) > 1/80$ for all large $N$._
+ *(Exact dyadic greedy bit-fixing).* _Suppose $tilde(Psi)(s) = sum_(j in J_0) c_j I_(j)(s)$ with $I_(j)(s) in {0, 1}$ and fixed dyadic approximations $tilde(c)_j$ obeying $|tilde(c)_j - c_j| ≤ epsilon$. Define the dyadic prefix average $S(pi) := 2^(|pi| - K_("bits")) sum_(j in J_0) tilde(c)_j C_(j)(pi)$, where $C_(j)(pi)$ is the exact count of completions of prefix $pi$ with $I_(j)(s) = 1$. Choosing at each bit the child with larger $S(pi b)$ yields a leaf $s_star in Omega$ satisfying_
  $
    tilde(Psi)(s_star) ≥ bb(E)_(Omega)[tilde(Psi)] - 2 |J_0| epsilon.
  $
  _In particular, $|J_0| epsilon ≤ 1/320$ guarantees $tilde(Psi)(s_star) > 1/160 > 0$, hence $s_star in cal(B)$, $1/2 < Z_(0)(s_star) < 16$, and $Q_("err")(s_star) < 1/2$._

*Proof.* For (1), $tilde(Psi)(s) > 0$ forces $s in cal(B)$ and $Psi(Z_0, Q_("err")) > 0$. Dropping the nonnegative terms $-Z_0^2/(4 C'_0)$ and $-2 C'_0 Q_("err")$ gives $Z_0 > 1/2$; dropping $-1/2$ and $-2 C'_0 Q_("err")$ gives $Z_(0)(1 - Z_0/(4 C'_0)) > 0$, so $Z_0 < 4 C'_0 = 16$; and completing the square $Z_0 - Z_0^2/(4 C'_0) = C'_0 - (2 C'_0 - Z_0)^2/(4 C'_0) ≤ C'_0$ gives $2 C'_0 Q_("err") < C'_0 - 1/2 < C'_0$, hence $Q_("err") < 1/2$. For (2), linearity gives $bb(E)_(cal(B))[Psi] ≥ 1 - 1/4 - 1/2 - o(1) = 1/4 - o(1)$, and multiplying by $alpha_(cal(B)) > 1/16$ gives $bb(E)_(Omega)[tilde(Psi)] > 1/80$. For (3), the exact additivity $C_(j)(pi) = C_(j)(pi 0) + C_(j)(pi 1)$ with fixed $tilde(c)_j$ ensures $2 S(pi) = S(pi 0) + S(pi 1)$, so induction over $K_("bits")$ steps yields $S(s_star) ≥ S(emptyset)$. Since $|S(pi) - bb(E)[tilde(Psi) mid(|) pi]| ≤ |J_0| epsilon$ uniformly in $pi$, two applications of the triangle inequality yield $tilde(Psi)(s_star) ≥ S(s_star) - |J_0| epsilon ≥ S(emptyset) - |J_0| epsilon ≥ bb(E)_(Omega)[tilde(Psi)] - 2 |J_0| epsilon$. All three parts are formally verified in `PaleyZygmund.lean`. #h(0.6em)#h(1fr)#box[$square$]

= Exact error decomposition and polynomial-space coefficients

We now construct $Q_("err")(s) = Q_("mass")(s) + Q_("Gram")^("raw")(s) + Q_("del")^("pure")(s)$ on the four-dimensional box of Preprint I, Section 3, carefully fixing two subtle issues that arise in a naive transcription and verifying that every term fits the constant-arity hypotheses of Shunia's Theorem 2.1.

== Bounded-arity construction of $Q_("err")(s)$

Let $cal(J) = [sqrt(B), B] ∩ PP$, $y = 4040 d$, and $nu_r = e^(alpha (ln r)/b)/r$ as in Preprint I, Section 6. For field $i in {1, 2}$, define the *raw finite-row index set* of all eligible candidate pairs $(r, z)$ with $r in cal(J)$, $r ∤ c$, $z in FF_r$, $z ≢ m mod r$, and $H_(i)(z) ≢ 0 mod r$, and let $cal(R)_i^("raw")(s)$ be the subset where the single linear congruence $f_(i)(z) ≡ 0 mod r$ holds. Note that every ordinary finite row of Preprint I, Section 4 belongs to $cal(R)_i^("raw")(s)$ (which additionally retains repeated or shared roots), so $M_i^("raw")(s) := sum_((r, z) in cal(R)_i^("raw")(s)) nu_r$ deterministically upper-bounds the ordinary row mass.

*1. Row-mass penalty $Q_("mass")(s)$ (exact centering).* Put
$
  mu_i^("exact") := sum_(r in cal(J), r ∤ c) nu_r dot abs({z in FF_r : z ≢ m, H_(i)(z) ≢ 0})/r,
  quad
  Q_("mass")(s) := 4/y^2 sum_(i=1)^2 (M_i^("raw")(s) - mu_i^("exact"))^2.
$
*Remark on centering.* In Preprint I, Section 6, partial summation of Mertens' estimate shows $mu_i^("exact") = Lambda + o(1) = y + O(y/ln d) ≤ 2 y + o(y)$ — an *upper bound* of $2 y$, not an equality $mu_i^("exact") = 2 y + o(y)$. Centering at $2 y$ would leave a non-vanishing bias $(2 y - y)^2 = y^2$ and break $bb(E)[Q_("mass")] = o(1)$. Centering at the directly computable value $mu_i^("exact")$ (costing one $O(B)$-step sequential prime loop in $O(n)$ space) gives $bb(E)[M_i^("raw")] = mu_i^("exact") + O(B^2/M^98)$ and therefore $bb(E)[Q_("mass")] = O(y^(-2) Var(M_i^("raw"))) = o(1)$. Conversely, $Q_("mass")(s) < 1/2$ implies $(M_i^("raw")(s) - mu_i^("exact"))^2 < y^2/8$, hence $M_i^("raw")(s) < mu_i^("exact") + y/2 ≤ 2.5 y + 0.5 y = 3 y$. Expanding the square yields $O(B^4)$ terms, each with *zero* smoothness tests and at most *2* linear congruences.

*2. Raw Gram discrepancy $Q_("Gram")^("raw")(s)$.* Let $cal(A)^("raw")(s)$ be the empirical Gram matrix before final column deletions (summing over all marks $a in [A, 2A]$ with $gcd(m - a, k_1 k_2) = 1$ and $f_(1)(a), f_(2)(a) in cal(S)$) in the reference real basis $v(x)$. Define the raw congruence indicator $bold(1)_(cal(B)_(j k)^("raw"))(s)$ to be $1$ for real–real pairs, $bold(1)_(f_(i)(z_k) ≡ 0 mod r_k)$ for mixed pairs, $bold(1)_(f_(i)(z_j) ≡ 0 mod r_j)$ for finite diagonals, and $bold(1)_(f_(i_1)(z_j) ≡ 0 mod r_j) bold(1)_(f_(i_2)(z_k) ≡ 0 mod r_k)$ for distinct-prime finite pairs $(r_j ≠ r_k)$. Put
$
  Q_("Gram")^("raw")(s) &:= 4 d^100 sum_(j " finite") bold(1)_(cal(B)_j^("raw"))(s) (Z_(1; r_j, z_j) - c_(1; r_j) Z_0)^2 / r_j \
  &quad + 4 d^100 sum'_(j, k) bold(1)_(cal(B)_(j k)^("raw"))(s) (Z_(l_(j k); R_(j k), z_(j k)) - c_(l_(j k); R_(j k)) Z_0)^2 / R_(j k),
$
where the primed sum runs over all ordered pairs $(j, k)$ (real–real, mixed, and distinct-prime finite pairs) excluding same-prime finite pairs, and $R_(j k) in {1, r_j, r_k, r_j r_k}$ is the product of the distinct finite primes in $(j, k)$ (so $1/R_(j k) ≥ 1/(nu_j nu_k R_(j k)^2)$ because $nu_r ≥ 1/r$). On the ordinary-row event $cal(B)_(j k)$ of Preprint I, Lemma 5 (now effective by Theorem 2) gives $bb(E)[Q_("Gram")^("ord")] scripts(≪)_("eff") d^(-490)$. On the non-ordinary difference $cal(B)_(j k)^("raw") without cal(B)_(j k)$, at least one prime $r in {r_j, r_k}$ carries a repeated root ($r ∣ f_(i)(z), f'_(i)(z)$) or shared root ($r ∣ f_(1)(z), f_(2)(z)$), an event of probability $O(1/(r_j^2 r_k))$ (or $O(1/r_j^2)$ for single-prime pairs); combined with the deterministic bound $|Z_l| ≤ 2 d^40 exp(8600 K)$, summing over all pairs (including the $O(d)$ real basis functions in mixed pairs) yields $bb(E)[Q_("Gram")^("raw") - Q_("Gram")^("ord")] ≪ d^221 exp(17200 K) B^(-1/2) ≤ exp(-10^12 K)$, hence $bb(E)[Q_("Gram")^("raw")] scripts(≪)_("eff") d^(-490) = o(1)$. Expanding every square produces at most $O(A^2 B^4) = exp(O(K))$ terms; each term constrains at most *2 marks* $a, a' in [A, 2A]$ (hence $≤ 4$ affine product conditions $f_(i)(a), f_(i)(a') in cal(S)$) and at most *2 linear congruences*.

*3. Smoothness-free deletion majorant $Q_("del")^("pure")(s)$.* In Preprint I, Section 8, a marked column $a$ is deleted if some $r in cal(J)$ satisfies either ($r ∣ c$ and $r ∣ f_(i)(a)$), or a repeated root ($r ∣ f_(i)(a)$ and $r ∣ f'_(i)(a)$), or a shared root ($r ∣ f_(1)(a)$ and $r ∣ f_(2)(a)$). Because every valid weight satisfies $W_a ≤ exp(8600 K)$ and every column hits at most $O(d)$ finite rows, the post-deletion matrix change $cal(A)^("del") = cal(A)^("raw") - cal(A)$ satisfies deterministically
$
  sum_(j " finite") (cal(A)_(j j)^("del"))^2 / nu_j + sum'_(j, k) (cal(A)_(j k)^("del"))^2 / (nu_j nu_k)
  ≤ exp(17200 K) d^(C_2) dot M_("del")^("pure")(s),
$
where $C_2$ is an explicit absolute constant from Section 8 of [1] and
$
  M_("del")^("pure")(s) &:= 1/A sum_(a in [A, 2A], gcd(m-a, k_1 k_2)=1) sum_(r in cal(J))
    (bold(1)_(r ∣ c, r ∣ f_(1)(a)) + bold(1)_(r ∣ c, r ∣ f_(2)(a)) \
     &quad + bold(1)_(r ∣ f_(1)(a), r ∣ f'_(1)(a)) + bold(1)_(r ∣ f_(2)(a), r ∣ f'_(2)(a))
     + bold(1)_(r ∣ f_(1)(a), r ∣ f_(2)(a))).
$
Crucially, we drop the smoothness indicator $bold(1)_(f_(1)(a), f_(2)(a) in cal(S)) ≤ 1$ completely. This is admissible because $b = ln B ≥ 10^13 K ≫ 34400 K$: for every eligible $a$, if $r ∣ 6 P_(i)(a)$ then the special evaluations and $gcd(m - a, k_1 k_2) = 1$ force $r ∤ f_(i)(a)$, while for $r ∤ 6 P_(i)(a)$ the affine map $(s_i, v_i) mapsto (f_(i)(a), f'_(i)(a)) mod r$ has determinant $36 P_(i)(a)^2 ≢ 0 mod r$. Thus $bb(E)[M_("del")^("pure")] ≪ d / sqrt(B)$, so setting
$
  Q_("del")^("pure")(s) := 4 d^100 exp(17200 K) d^(C_2) M_("del")^("pure")(s)
$
still satisfies $bb(E)[Q_("del")^("pure")] ≤ exp(17200 K + O(ln d) - b/2) ≤ exp(-10^12 K) = o(1)$, while requiring *zero smoothness tests* (only $≤ 2$ linear congruences mod $r$).

== Deterministic transfer to Preprint I, Lemma 6

Suppose $s_star in Omega$ satisfies $tilde(Psi)(s_star) > 0$. By Proposition 3.2(1), $s_star in cal(B)$, $1/2 < Z_(0)(s_star) < 16 ≤ d$, and $Q_("mass")(s_star) + Q_("Gram")^("raw")(s_star) + Q_("del")^("pure")(s_star) < 1/2$. Then:
1. $M_i^("raw")(s_star) < 3 y$ for both fields $i = 1, 2$.
2. Same-prime distinct ordinary rows ($r_j = r_k, z_j ≠ z_k$) have zero empirical entry and deterministic squared discrepancy $O(Z_0^2 d^4 (ln d)^2 / sqrt(B)) ≪ d^(-500)$, and the extra diagonal comparison term $O(Z_0 nu_j^2)$ contributes $O(Z_0^2 sum nu_j^3) = O(Z_0^2 d^4 (ln d)^3 / B) ≪ d^(-500)$.
3. By $(a - b - c)^2 ≤ 3(a^2 + b^2 + c^2)$ on the finite diagonal (combining the raw discrepancy, the deletion change, and the extra $O(Z_0 nu_j^2)$ comparison term) and $(u - v)^2 ≤ 2 u^2 + 2 v^2$ off the diagonal, the post-deletion discrepancy $Delta = cal(A) - Z_0 cal(G)$ obeys
   $
     sum_(j " finite") (Delta_(j j)^2)/nu_j + sum'_(j, k) (Delta_(j k)^2)/(nu_j nu_k)
     ≤ 3 (Q_("Gram")^("raw")(s_star) + Q_("del")^("pure")(s_star))/(4 d^100) + O(d^4 (ln d)^2/sqrt(B))
     < d^(-100).
   $
4. By discrete Cauchy–Schwarz,
   $
     (sum_(j " finite") |Delta_(j j)|)^2 ≤ (sum_(j " finite") nu_j) (sum_(j " finite") (Delta_(j j)^2)/nu_j)
     ≤ 6 y dot d^(-100) = 24240 d^(-99) ≪ d^(-30),
   $
   giving $sum |Delta_(j j)| ≤ d^(-15)$ and $sum' |Delta_(j k)|^2/(nu_j nu_k) ≤ d^(-16)$. The real-basis perturbation $v mapsto cal(T) v$ is purely deterministic ($O(exp(-70 K) a_j)$), so every hypothesis of Lemma 6 and the peeling consistency proof in Preprint I, Section 8 holds deterministically at $s_star$, and Lemma 3 extracts a verified exponent $E_t$ in $exp(O(K))$ time and space.

== Exact half-integer Taylor evaluator for $psi(y)$ and recursive normalizers

The coefficients $c_j$ in $tilde(Psi)(s) = sum_(j in J_0) c_j I_(j)(s)$ satisfy $|J_0| ≤ O(A^2 B^4) ≤ exp(85 b) < 2^(123 b)$ and $|c_j| ≤ exp(17200 K + O(ln d)) ≪ exp(b)$ (since $b ≥ 10^13 K$). To guarantee $|J_0| epsilon ≤ 1/320$, we compute every $tilde(c)_j$ to absolute error $epsilon := 2^(-ceil(140 b)) < exp(-97 b)$ (so $|J_0| epsilon ≤ exp(-12 b) ≪ 1/320$), requiring $O(b) = O(K)$ bits per coefficient. Each $c_j$ is an explicit finite combination of:
- *The convolution density $psi(y)$ and integrals $c_l = integral_1^2 l(x) C_(1)(D_1, x) C_(2)(D_2, x) dif x$:* Recall from Preprint I, Section 5 that $psi(x) = 0$ for $x < 1/2$, $psi(x) = 1/x$ for $1/2 ≤ x ≤ 1$, and $x psi(x) = integral_(1/2)^1 psi(x - t) dif t$ for $x > 1$. Differentiating on each open half-integer block $I_k = (k/2, (k+1)/2)$ ($k ≥ 2$) yields the linear delay ODE
  $
    x psi'(x) + psi(x) = psi(x - 1/2) - psi(x - 1),
  $
  with a single jump discontinuity $psi(1^+) = 0 ≠ 1 = psi(1^-)$ at $x = 1$ (since $w(x)$ drops to $0$ and $w^(ast 2)(1) = 0$) and continuity at every $x = k/2$ for $k ≥ 3$. Expand $psi(m_k + u) = sum_(r ≥ 0) a_(k, r) u^r$ around the midpoint $m_k = (2 k + 1)/4$ of $I_k$ ($|u| ≤ 1/4$). Because $m_k - 1/2 = m_(k-1)$ and $m_k - 1 = m_(k-2)$ align *exactly* on the half-integer grid with zero re-centering, comparing coefficients of $u^r$ gives the exact two-term recurrence
  $
    m_k (r + 1) a_(k, r+1) + (r + 1) a_(k, r) = a_(k-1, r) - a_(k-2, r) quad (r ≥ 0).
  $
  By linearity, $a_(k, r) = (-m_k)^(-r) a_(k, 0) + d_(k, r)$ where $d_(k, 0) = 0$ and $d_(k, r+1) = ((a_(k-1, r) - a_(k-2, r))/(r + 1) - d_(k, r))/m_k$. Matching the left-endpoint value $L_k := psi(k/2^+) = 0$ ($k = 2$) or $L_k := sum_(r ≥ 0) a_(k-1, r) (1/4)^r$ ($k ≥ 3$) at $u = -1/4$ fixes the midpoint value explicitly by
  $
    a_(k, 0) = (L_k - sum_(r ≥ 1) d_(k, r) (-1/4)^r) / (sum_(r ≥ 0) (4 m_k)^(-r)) = (1 - 1/(4 m_k)) (L_k - sum_(r ≥ 1) d_(k, r) (-1/4)^r).
  $
  By induction on $k$, the analytic continuation of $psi|_(I_k)$ has singularities only at ${0, 1/2, dots.c, (k-1)/2}$, whose nearest point to $m_k$ is always $(k-1)/2$ at distance $3/4$. Applying Cauchy's estimate on the fixed closed disk $|u| ≤ 2/3 < 3/4$ yields $|a_(k, r)| ≤ C_0 dot 2^k (3/2)^r$ with an explicit absolute constant $C_0$, hence geometric tail ratio $(1/4)/(2/3) = 3/8$ on $|u| ≤ 1/4$ and truncation error $≤ C_0 2^k (3/8)^R$. Stepping across the $O(d)$ blocks up to $y = 4040 d$ (storing only blocks $k - 2, k - 1, k$ at any time; rounding errors amplify by at most a bounded factor per block, hence $2^(O(d)) ≪ 2^(0.001 b)$ in total since $b ≥ 10^13 d ln d$) with $R = ceil(250 b)$ terms (tail $≤ (3/8)^(250 b) < exp(-245 b)$) and $P_("prec") = ceil(500 b)$ fixed-point bits yields $psi(x)$ to relative error $≤ exp(-110 b)$ (since $psi(y) ≥ exp(-4300 K) ≫ exp(-b)$) in $pp(b) = pp(n)$ bit operations and $pp(n)$ space. Because $|Y_(i)(x) - y| = O(d/b) ≪ 1/100$ on $[1, 2]$, each argument $Y_(i)(x)$ and $Y_(i)(x) - (ln D_i)/b$ crosses at most one half-integer breakpoint; splitting $[1, 2]$ into at most $5$ smooth subintervals and applying $O(b)$-node Gauss–Legendre or Clenshaw–Curtis quadrature computes every $c_l$ (and the Gram–Schmidt orthonormal basis $v(x)$) to error $≪ 2^(-ceil(140 b))$ in $pp(n)$ time and space.
- *The arithmetic normalizers $delta_(i a) = phi(6 P_(i)(a))/(6 P_(i)(a))$:* For each $a in [A, 2A]$, the factors $|m - a|$ and $|H_(i)(a)|$ have bit length $O(L_M) = O(n^(2/3)(ln n)^(1/3))$. Instead of calling Cogentic's $exp(O((ln x)^(3/4)))$ algorithm (as in [2, Section 5.2], which would blow up the $L_(N)[1/3]$ workspace), we factor each integer $x$ recursively using *unmodified, now-effective Preprint I* (Corollary 1.2) plus AKS [11] in depth-first traversal:
  - *Time per mark:* $L_(x)[2/3, O(1)] = exp(O(L_M^(2/3)(ln L_M)^(1/3))) = exp(O(n^(4/9)(ln n)^(5/9)))$. Even summed over all $A = exp(O(K))$ marks this is $exp(O(n^(4/9)(ln n)^(5/9))) ≪ exp(O(n^(2/3)(ln n)^(1/6)))$.
  - *Workspace per mark:* $L_(x)[1/3, O(1)] = exp(O(L_M^(1/3)(ln L_M)^(2/3))) = exp(O(n^(2/9)(ln n)^(7/9))) ≪ exp(O(K)) = L_(N)[1/3, O(1)]$.

This completes the proof of Theorem 3. #h(0.6em)#h(1fr)#box[$square$]

= Proof of Theorem 1 (Simultaneous time and space analysis)

We now assemble Theorem 2, Theorem 3, Shunia's exact counting theorem [2, Theorem 2.1], and the outer update/splitting shell of Preprint I [1].

== Verification of all hypotheses of Shunia's Theorem 2.1 and workspace

In each prescribed-base call $(u, m)$ of Preprint I, Section 3, set $W := ceil(200 L_M) = Theta(n^(2/3)(ln n)^(1/3))$. For every term $j in J_0$ in the expansion $tilde(Psi)(s) = sum_(j in J_0) c_j I_(j)(s)$ and every binary prefix $pi in {0, 1}^(≤ K_("bits"))$:
1. *Dimension and arity:* The box dimension is $4$ (constant). Each indicator $I_(j)(s)$ is a conjunction of the $4$ box-interval tests $0 ≤ s_i < U_i$, $0 ≤ v_i < V_i$, the pinned prefix bits $pi$, at most $2$ linear congruences modulo $r_j, r_k ≤ B$, and at most $4$ squarefree band-product conditions $f_(i)(a), f_(i)(a') in cal(S)$ on the integer affine forms $f_(i)(a) = g_(i)(a) + 6(a - m) H_(i)(a)(s_i + v_i a)$ (which are deterministically positive on $cal(B)$).
2. *Bit sizes and band cutoff:* All box coordinates, affine coefficients, moduli, and affine values have $O(L_M) = O(W)$ bits. The band parameter $h = ceil(log_2 B) = Theta(K) = Theta(n^(1/3)(ln n)^(2/3)) = Theta(W^(1/2)(ln W)^(1/2))$ satisfies $h ≤ W^(9/10)$ effectively for all large $n$.
3. *Prime-set membership and polynomial workspace:* The allowed prime set is all primes in $[sqrt(B), B]$ (requiring only the comparison $sqrt(B) ≤ p ≤ B$ in $O(h)$ time and space), matching the squarefree product-condition interface of Shunia [2, Theorem 2.1] (which uses no GRH — unlike Shunia's Theorem 1.1). Assuming Theorem 2.1 of [2] together with polynomial workspace $pp(W)$ across its block-predicate, Cauchy–Hermite [3, Appendix D], and Liu–Zhang–Ren scalar-contraction [4, Lemma 5.2] stages, *every single call to Theorem 2.1 computes $C_(j)(pi)$ deterministically in $2^(O(W/(log W)^(1/6))) = exp(O(L^(2/3)(ln L)^(1/6)))$ bit operations and $pp(W) = pp(n)$ work bits.*

== Streaming bit-fixing and end-to-end cost

*Proof of Theorem 1.* At each bit step $t = 0, dots.c, K_("bits") - 1$ of a base call $(u, m)$ and for $b in {0, 1}$, we evaluate $S(pi b) = 2^(|pi| + 1 - K_("bits")) sum_(j in J_0) tilde(c)_j C_(j)(pi b)$ *in streaming fashion*: iterate sequentially over $j in J_0$ (generating the index tuples $(a, a', r_j, z_j, r_k, z_k)$ in deterministic order with $O(L_M)$ counter bits), compute $tilde(c)_j$ to precision $2^(-ceil(140 b))$ using Section 4.3, call Theorem 2.1 to obtain $C_(j)(pi b)$, and add $tilde(c)_j C_(j)(pi b)$ into a single running dyadic accumulator of $O(b + L_M) = O(L_M)$ bits. No array indexed by $J_0$ is ever stored.

- *Time per base call:* $2 K_("bits") |J_0| = O(L_M) exp(O(K))$ calls to Theorem 2.1 plus normalizer evaluations, totaling
  $
    exp(O(K + n^(4/9)(ln n)^(5/9) + L^(2/3)(ln L)^(1/6))) = exp(O(L^(2/3)(ln L)^(1/6))).
  $
- *Workspace per base call:* $pp(n)$ for the streaming loop and Theorem 2.1, plus $exp(O(n^(2/9)(ln n)^(7/9)))$ for recursive normalizer calls, plus $exp(O(K)) = L_(N)[1/3, O(1)]$ for Lemma 3 matrix extraction at the final leaf $s_star$.
- *Outer update loop and splitting:* By Preprint I, Section 2 (`Update.lean`, `Products.lean`), the preliminary prime pass and local order tests make at most $O(d)$ base calls ($2$ calls per update) and either split $N$ directly or write a positive common multiple $V = D! E$ of bit length $s ≤ exp(O(K)) = L_(N)[1/3, O(1)]$ with $p - 1 ∣ V$ for every prime $p ∣ N$. The unconditional, effective Splitting Lemma of Preprint I, Section 11 extracts a proper divisor in $(s + 1) exp(O(sqrt(n ln(2 n)))) ≪ exp(O(L^(2/3)(ln L)^(1/6)))$ bit operations and $O(s + n^(O(1))) = L_(N)[1/3, O(1)]$ work bits.
- *Complete factorization and uniform finite onset:* Depth-first recursion with AKS primality testing [11] and exact integer root checks for perfect powers has at most $O(n)$ nodes and adds $O(n^2)$ stack bits. Interleaving one bit operation of ordinary trial division per bit operation of the main search covers all bounded $N$ uniformly with effective constants. #h(0.6em)#h(1fr)#box[$square$]

= Structural sharpness and contraction barriers (Theorem 4)

Why does Theorem 1 stop at $exp(O(L^(2/3)(ln L)^(1/6)))$ instead of breaking $exp(O(L^(2/3)))$? We prove that every natural strengthening within the current two-field plus binary multiplication-tree plus Cauchy–Hermite paradigm runs into an unconditional algebraic barrier.

== All-depth Cauchy–Hermite convergence and the $upright("dup") = 1$ transition

In OpenAI's Cauchy–Hermite compression [3, Appendix D] and Liu–Zhang–Ren [4, Lemma 5.1(iii)], one recursion level partitions a wire network of $M = W r_b$ wires into $m_1 = 2^(r_1)$ groups and duplicates edges across the split by a factor $upright("dup") = 2$. At recursion depth $d ≥ 1$ with group counts $(2^(s_1), dots.c, 2^(s_d))$ and valuation parameters $(u_1, dots.c, u_d)$, keeping the contracted wire count $O(W)$ at level $j$ requires $u_j ≥ upright("dup")^(2(j-1)) r_b^2$ (for $upright("dup") = 2$, $u_j ≥ 4^(j-1) r_b^2$). Writing $s_j = c_j (lambda / u_j)$ under the joint label-degree cap $sum u_j s_j ≤ c_1 lambda$, balancing the degree drop across all $d$ levels yields a total log-group saving proportional to
$
  G(d, upright("dup")) := sum_(j=1)^d (upright("dup")^2 - 1) / (upright("dup")^(2 j) - 1)
  quad ("so at " upright("dup") = 2: quad G(d, 2) = sum_(j=1)^d 3/(4^j - 1)).
$

*Proof of Theorem 4(1).* For every $j ≥ 2$ we have $4^j ≥ 16$, so $3/(4^j - 1) ≤ 16/(5 dot 4^j)$. Summing the geometric series gives
$
  G(d, 2) ≤ 1 + 16/5 sum_(j=2)^d 4^(-j) = 1 + 4/15 (1 - 4^(-(d-1))) = 19/15 - 4/(15 dot 4^(d-1)) < 19/15 < 4/3
$
for *every* depth $d ≥ 1$ (certified in `BarrierBounds.lean`, Section 7). Consequently, arbitrarily deep Cauchy–Hermite recursion improves the exponent over depth $d = 1$ by at most the constant factor $(4/3)^(1/6) < 1.0492$. For general $upright("dup") > 1$, the geometric series $G(infinity, upright("dup"))$ converges finitely and locks the saving at $(ln W)^(1/6)$; precisely at $upright("dup") = 1$ (no edge duplication) the series transitions to the divergent harmonic sum $H_d ∼ ln d$, and strict contraction $upright("dup") < 1$ is required for polynomial-in-$lambda$ degree amplification. #h(0.6em)#h(1fr)#box[$square$]

== Kraft–Huffman wire bound and $s^2$-multilinear blowup

*Proof of Theorem 4(2).* Let $cal(T)$ be any binary multiplication tree combining $m$ block products of bit lengths $d_1, dots.c, d_m$ ($sum d_j = W$) with maximum block size $Delta_("blk") = max_j d_j$. Every internal wire along the root-to-leaf path of block $j$ (length $ell_j$) carries the contribution of block $j$, so the total internal wire count is $M(cal(T)) ≥ sum_(j=1)^m d_j ell_j$. By Kraft's equality $sum_(j=1)^m 2^(-ell_j) = 1$, Gibbs' inequality (Shannon's source-coding lower bound) gives
$
  M(cal(T)) ≥ W dot sum_(j=1)^m (d_j/W) log_(2)(W/d_j) ≥ W log_(2)(W / Delta_("blk")).
$
Thus unbalanced or Huffman-shaped binary trees cannot beat balanced trees when the maximum block degree is capped at $Delta_("blk") = W / 2^(r_b)$.

Next, consider replacing the binary multiplication node ($s = 2$) by a direct $s$-way multilinear / Schönhage–Strassen FFT gadget multiplying $s ≥ 3$ factors of $D/s$ bits into a $D$-bit product using polynomials with $k$-bit limbs and transform length $L_0$ ($L_0 k ≥ 2 D$). On the extremal input $B(X)^s$ with all limbs equal to $2^k - 1$, coefficients reach $(2^k - 1)^s = 2^(s k - O(s))$, forcing ring word width $w_s ≥ s k$. Since all $s$ inputs undergo separate forward transforms of length $L_0$, the forward DFT outputs alone require $s L_0 w_s ≥ s^2 L_0 k ≥ 2 s^2 D$ wires — completely invariant in $(k, L_0)$. Over $(log_2 m)/(log_2 s)$ levels, the ratio to a binary tree is $M_s / M_2 = (s/2)^2 / log_2 s > 1$ for every integer $s ≥ 3$, because $s^4 < 2^(s^2)$ for all $s ≥ 3$ (certified in `BarrierBounds.lean`). #h(0.6em)#h(1fr)#box[$square$]

== Binary-tree optimality and the critical wire-overhead threshold $kappa = 1/4$

Finally, decouple all three contraction parameters $(r_b, r_g, u)$ (block count $m_("blk") = 2^(r_b)$, group count $m_("grp") = 2^(r_g)$, valuation $u$) for a general block-multiplication network with wire count $M = O(W D_("tree"))$ where $D_("tree") = r_b^kappa$ ($kappa in [0, 1]$). Under the label-degree constraint $u r_g ≤ c_1 lambda$ ($lambda = log_2 W$) and Liu–Zhang–Ren degree parameter $rho = min(r_b, r_g/2, lambda/10)$, the second-stage contraction exponent is governed by
$
  F_(kappa)(r_b, r_g, u) := (1 + r_b^kappa / sqrt(u)) / sqrt(rho).
$

*Proof of Theorem 4(3).* Since $r_b ≥ rho$ and $u ≤ c_1 lambda / r_g ≤ c_1 lambda / (2 rho)$, we have
$
  F_(kappa)(r_b, r_g, u) ≥ rho^(-1/2) + sqrt(2/(c_1 lambda)) dot rho^kappa.
$
For $kappa > 0$, minimizing $g_(kappa)(rho) = rho^(-1/2) + alpha rho^kappa$ ($alpha := sqrt(2/(c_1 lambda))$) over $rho > 0$ gives the unique stationary point $rho_star = (1/(2 kappa alpha))^(2/(2 kappa + 1)) = Theta(lambda^(1/(2 kappa + 1)))$ and optimal value $g_(kappa)(rho_star) = Theta(lambda^(-1/(2(2 kappa + 1))))$; at the boundary $kappa = 0$, $g_(0)(rho) = rho^(-1/2) + alpha$ is strictly decreasing and attains its minimum on the feasible domain $rho ≤ lambda/10$ at the right endpoint $rho_star = lambda/10$ with $g_(0)(rho_star) = Theta(lambda^(-1/2))$, matching the same exponent formula at $kappa = 0$.
Multiplying by the two-field bit height $W = Theta(L^(2/3)(ln L)^(1/3))$ — which in any scalar two-field polynomial sieve of degree $D$ and smoothness band $b$ is bounded below by $min_(D, b) max(L/D, D(b + 2 u ln u)) = ((8/3)^(1/3) + o(1)) L^(2/3)(ln L)^(1/3)$ with $u = L/(D b)$ (cf. Preprint I [1, Section 12.1]) — produces the exact log-time exponent
$
  W dot g_(kappa)(rho_star) = Theta(L^(2/3) (ln L)^(1/3 - 1/(2(2 kappa + 1)))).
$
- At $kappa = 1$ (binary multiplication tree), the exponent is $1/3 - 1/6 = +1/6$, matching Theorem 1. Moreover, by the exact cubic AM–GM identity $(2 A + B)^3 - 27 A^2 B = (A - B)^2 (8 A + B) ≥ 0$, we obtain the explicit constant-free lower bound $8 c_1 lambda F_(1)(r_b, r_g, u)^6 ≥ 729$ for every admissible triple (certified in `BarrierBounds.lean`).
- At $kappa = 1/2$ (matching a hypothetical $O(W (log m)^(1/2))$ FFT tree), the exponent drops only to $1/3 - 1/4 = +1/12 > 0$, remaining above $exp(O(L^(2/3)))$.
- The exponent crosses $0$ precisely at $1/3 = 1/(2(2 kappa + 1)) <==> kappa = 1/4$. Only $kappa < 1/4$ breaks $exp(O(L^(2/3)))$; in particular, a linear-wire network ($kappa = 0$, $M = O(W)$) allows constant $u = O(1)$, $rho = Theta(lambda)$, and jumps immediately to $exp(O(L^(2/3)(ln L)^(-1/6)))$. #h(0.6em)#h(1fr)#box[$square$]

= Scope of the Lean 4.37.0 verification and finite checks

The companion Lean supplement consists of four standalone modules (`PaleyZygmund.lean`, `ErrorTransfer.lean`, `SiegelPhase.lean`, `BarrierBounds.lean`) compiled with Lean 4.37.0 using *only* `import Std` (no Mathlib, no external axioms beyond subsets of `propext`, `Classical.choice`, `Quot.sound`).

#block(breakable:false)[
#set text(size:9.9pt)
#set par(justify:false,leading:.48em)
#table(columns:(1.35fr,0.55fr,2.8fr,1.45fr),align:left,inset:5pt,
 table.header(table.cell(fill:pale)[*Module*],table.cell(fill:pale)[*Checks*],table.cell(fill:pale)[*Formally certified statements*],table.cell(fill:pale)[*Paper reference*]),
 [`PaleyZygmund.lean`],[11],[Pointwise double implication (`psi_certificate`), box mean without concentration (`box_mean_lower`), box masking (`maskBox_pos_iff`), exact dyadic greedy bit-fixing induction (`BTree.greedy_true_leaf_bound`, `BTree.greedy_certifies_positive`)],[Theorem 3, Prop. 3.2],
 [`ErrorTransfer.lean`],[6],[Row-mass bound from $Q_("mass") < 1/2$ (`row_mass_from_q`), post-deletion split (`sq_sub_le_two_sq`, `post_deletion_gram_scaled`), discrete Cauchy–Schwarz over arbitrary lists (`cauchy_schwarz_list`, `diag_l1_from_l2`)],[Section 4.1–4.2],
 [`SiegelPhase.lean`],[6],[Phase-attenuation polynomial (`sqrt_phase_bound`), band-gap algebra (`band_gap_algebra`), factorial factor (`fac_ge_sub_two`), universal Euler product $product_(m=5)^M (1+4/m^2) < 3 < 4$ (`euler_product_lt_three`), Landau–Page single-exception sum (`landau_page_sum_bound`)],[Theorem 2, Lemma 2.1–2.2, Lemma 3.1],
 [`BarrierBounds.lean`],[6],[All-depth Cauchy–Hermite bound $G(d,2) < 19/15 < 4/3$ (`chSeries_upper`, `all_depth_series_lt_four_thirds`), $s$-way FFT blowup $s^4 < 2^(s^2)$ (`s_way_fft_blowup`), Kraft equality (`BinTree.kraft_eq`), cubic AM–GM & $(log W)^(-1/6)$ sharpness (`binary_tree_sharpness`)],[Theorem 4, Section 6],
)]

*What remains outside the Lean proofs.* Together with the 20 checked declarations of Preprint I (`Index.lean`, `Quotient.lean`, `Update.lean`, `Products.lean`), the finite algebraic, combinatorial, and greedy-search skeletons are machine-checked. Formalization of the analytic ingredients — Perron contour integration, Khale [8], Page [9], the large sieve [10], Preprint I's Lemmas 3–6 and Splitting Lemma, the Taylor error bounds for $psi(y)$, Shunia's Theorem 2.1 [2], and Turing-machine bit-time/workspace accounting — remains outside Lean and relies on mathematical peer review.

*Reproducible finite and high-precision checks (`numeric_check.py`).* The standalone Python script (standard library only) independently confirms: (1) all $4811$ rational grid points of $Psi$ and 8-bit box-masked greedy bit-fixing on high-variance distributions ($Var(Z_0) = 1.5$, box densities $alpha_(cal(B)) in [0.078, 1.0]$); (2) the Euler product $product_(p > 3)(1 + 4/p^2) approx 1.4173 < 3 < 4$, the uniform Siegel-zero band-phase gap ($≥ 5.79 Lambda/alpha^2 ≫ 0.20 Lambda/alpha^2$ across $alpha in [14, 28]$), and Poisson Chernoff tail savings ($> 26 d$ on the lower tail and $> 1800 d$ for $r/d ≤ 4700$, staying $> 78 d$ across the full trivial upper bound $r/d ≤ 8261$); (3) 80-digit `Decimal` evaluation of the half-integer Taylor recurrence for $psi(y)$ up to $y = 11.4$, matching the exact delay-integral equation $x psi(x) = integral_(1/2)^1 psi(x - t) dif t$ to relative error $≤ 1.61 dot 10^(-54)$; and (4) discrete $(r_b, r_g, u)$ optimization matching our Lean lower bound $(729/(8 c_1 lambda))^(1/6)$ to three significant digits (`0.6449 >= 0.6438` at $lambda = 64000$).

= References

*1.* A. Korb (project curator). #link("https://arturkorb3.github.io/faktorisierung-1/01-time-space/")[Deterministic integer factorization in two-thirds time and one-third space]. _Faktorisierung 1_, Preprint I, version 1.0 (16 December 2026), with Lean 1.2 supplement.

*2.* J. M. Shunia. #link("https://hexagonmath.org/2612.03218v1")[A logarithmic saving in deterministic integer factorization]. Hexagon preprint `2612.03218v1` (17 December 2026), 10 pp.

*3.* OpenAI. #link("https://github.com/openai/math/blob/7ef5c0cc5ca4b0e072b7a050fca09ab24bc6fa3a/preprints/The-Exponential-Time-Hypothesis-is-False-October-25-2026/paper.pdf")[The exponential time hypothesis is false]. Preprint, revised 25 October 2026, Appendix D.

*4.* S. Liu, B. Zhang and K. Ren. #link("https://opencryptology.org/2026/3020")[A deterministic subexponential-time algorithm for the discrete logarithm problem]. Cryptology ePrint Archive, Report 2026/3020 (November 2026), Lemma 5.2.

*5.* Akshima, R. Bacho, Y.-H. Huang, E. Kiltz, A. Nishaburi, S. Nooripoor, N. Tittelbach and E. Wiedijk. #link("https://opencryptology.org/2026/3187")[A subexponential time algorithm for elliptic curve discrete logarithm]. Cryptology ePrint Archive, Report 2026/3187 (December 2026), Theorem 3.

*6.* gldanoob (`int-fac`). #link("https://github.com/gldanoob/int-fac/blob/2b406e74ae68e4df1e401a34724b6bb50148b336/research/cogentic-conditional-score.md")[A deterministic conditional score for Cogentic's two polynomial fields]. Research note, 2026.

*7.* gldanoob (`int-fac`). #link("https://github.com/gldanoob/int-fac/blob/2b406e74ae68e4df1e401a34724b6bb50148b336/research/cogentic-deterministic-two-thirds.md")[Deterministic factoring at the two-thirds scale from the Cogentic extractor]. Research note, 2026.

*8.* T. Khale. #link("https://arxiv.org/abs/2210.06457")[An explicit Vinogradov–Korobov zero-free region for Dirichlet $L$-functions]. _Quarterly Journal of Mathematics_ 75 (2024), Theorem 1.1.

*9.* H. Davenport. #link("https://link.springer.com/book/10.1007/978-1-4757-5927-3")[Multiplicative Number Theory]. Third edition, revised by H. L. Montgomery, Graduate Texts in Mathematics 74, Springer, Chapter 14 (Page's 1935 effective zero-free region).

*10.* G. Harcos. #link("https://users.renyi.hu/~gharcos/large_sieve.pdf")[The additive and multiplicative large sieve inequality]. Theorem 2.

*11.* M. Agrawal, N. Kayal and N. Saxena. #link("https://annals.math.princeton.edu/wp-content/uploads/annals-v160-n2-p12.pdf")[PRIMES is in P]. _Annals of Mathematics_ 160 (2004), 781–793.

*12.* L. Alpöge. #link("https://alpo.ge/remark.pdf")[Announcement and Lean proof of the Riemann hypothesis for Dirichlet $L$-functions]. 20 November 2026; MIT verification record at `math.mit.edu/~drew/grh/`.
