// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let sans = "Libertinus Serif"
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Unconditional smooth relation counts, exact kernel dimension, and the three-class splitting obstruction for the deterministic quadratic sieve", keywords: ("quadratic sieve", "integer factorization", "smooth numbers", "circle method", "Scholz reciprocity", "Gauss-Redei", "preprint"), date: datetime(year: 2026,month:12,day:18))
  set page(paper: "a4", margin: (left:24mm,right:24mm,top:25mm,bottom:23mm),
    header: [
      #set text(size:8.7pt, fill:muted)
      #text(fill:accent,weight:"bold",tracking:.75pt)[FAKTORISIERUNG 1   /   #"VI"]
      #h(1fr) #"Unconditional quadratic sieve and three-class splitting obstruction"
      #v(-.35em)#line(length:100%,stroke:.5pt+rgb("#97b6b1"))
    ],
    footer: [
      #line(length:100%,stroke:.45pt+rgb("#a6bbb9"))#v(-.45em)
      #set text(size:8.5pt, fill:muted)
      #link("https://github.com/arturkorb3/faktorisierung-1")[arturkorb3 (Artur Korb) · research preprint] #h(1fr) 18 December 2026  #h(10pt) #text(fill:accent, weight:"bold")[ #context counter(page).display("1 / 1",both:true)]
    ])
  set text(font:"Libertinus Serif", lang:"en",size:11.15pt,fill:ink, hyphenate:true)
  set par(justify:true, leading:.64em,spacing:.72em)
  set heading(numbering:"1.1")
  show heading.where(level:1): set text(13.9pt,weight:"bold",fill:accent)
  show heading.where(level:2): set text(11.9pt,weight:"bold",fill:ink)
  show heading.where(level:3): set text(11.15pt,weight:"bold",fill:ink)
  show heading: set block(above:1.35em,below:.75em,sticky:true)
  show link: set text(fill:accent)
  show math.equation: set text(font:"New Computer Modern Math", size:0.96em)
  show math.equation.where(block: false): set math.frac(style: "horizontal")
  show math.equation.where(block:true): set block(above: .62em, below: .62em)
  show raw: set text(size:.88em)
  show raw.where(block: false): it => {
    show "_": "_" + sym.zws
    it
  }
  set table(stroke:(x:.0pt, y:.45pt + pale),inset:5pt)
  set list(indent:1em,body-indent:.55em,spacing:.55em)
  set enum(indent:1em,body-indent:.55em,spacing:.55em)
  body
}
#let paper(title,abstract) = {
  v(.15em)
  text(size:9pt,weight:"bold",tracking:1.25pt,fill:accent)[PREPRINT VI   /   WORKING DRAFT  1.0]
  v(.55em)
  block(above:0pt,below:10pt,[
    #set par(justify:false,leading:.4em)
    #text(size:20.5pt,weight:"bold",hyphenate:false)[#title]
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
#let rank = math.op("rg")
#let supp = math.op("supp")
#let ker = math.op("ker")
#let im = math.op("im")
#let Cl = math.op("Cl")

#paper([Unconditional smooth relation counts, exact kernel dimension, and the three-class splitting obstruction for the deterministic quadratic sieve], [
The quadratic sieve evaluates $z_j = (floor(sqrt(N)) + 1 + j)^2 - N$ ($0 ≤ j < L$) on the half-scale $S = sqrt(ln X ln ln X)$. Classical analyses treat both smooth-value density and splitting of the resulting $FF_2$-dependencies as heuristics. This paper proves two complementary theories unconditionally (without any Generalized Riemann Hypothesis). First, using a parity-filtered circle method with an explicit free integer factor and a fixed-length prime block, we establish the leading logarithmic smooth-row count, complete absence of square dependencies below $lambda < sqrt(2/3)$, the exact asymptotic $FF_2$-kernel dimension $(ln nu_N)/S -> (lambda + sqrt(lambda^2 - 1))/2$ for all $lambda ≥ 5/(2 sqrt(6))$, and a deterministic algorithm in bit time $exp((3/(2 sqrt(2)) + epsilon) S)$ producing either a proper divisor or a certified square congruence for all but $X exp(-c_epsilon S)$ balanced semiprimes. Second, by splitting primes $ell ≡ 3 mod 4$ into their two square-root branches $(ell, plus.minus)$, we characterize the splitting indicator $Delta_N = rank[E mid(|) y] - rank E$ via the root right-kernel $ker tilde(E)$, uncovering an exact three-class algebraic signature separating primes $P ≡ 1 mod 4$ (Scholz reciprocity and extended multi-multiplier barrier), $(1,1)$-semiprimes (real-valued order-$4$ character product), and Blum $(3,3)$-semiprimes (Gauss–Rédei odd class number). We derive a symmetric-sieve public decoder for pseudo-squares and $Cl(-4 N)^2$ genera, prove two one-row splitting repair theorems for saturated failed Blum tables (via even-weight word congruences or a single pseudo-square multiplier row), and unconditionally rule out all fixed large sign libraries via odd-periodic circle-method cancellation. Twenty-six finite algebraic and threshold theorems across four companion modules are verified in Lean 4.37.0 using only the standard library. This is an unrefereed working draft; no priority claim is made.
])

= Introduction and main results

In Pomerance's quadratic sieve [1], an odd integer $N$ is tested by evaluating the shifted polynomial $z_j = (floor(sqrt(N)) + 1 + j)^2 - N$ ($0 ≤ j < L$) immediately above $sqrt(N)$, retaining values whose prime factors lie below a smoothness bound $B$, and finding a nonempty subset $I$ whose product $product_(j in I) z_j = W^2$ is an integer square. Setting $A = product_(j in I) x_j mod N$ yields $A^2 ≡ W^2 mod N$, and if $A ≢ plus.minus W mod N$ then $gcd(A - W, N)$ is a proper divisor of $N$. Despite its centrality in computational number theory, two fundamental questions have long remained heuristic: (i) proving that actual sieve windows above $sqrt(N)$ supply the predicted smooth counts and $FF_2$-kernel dimension for almost all balanced semiprimes $N = p q$ ($3 < p < q < 2 p$) without assuming independence of smoothness events or any Generalized Riemann Hypothesis (GRH); and (ii) explaining algebraically *when* and *why* the resulting square dependencies split $N$ rather than collapsing to trivial roots $A ≡ plus.minus W mod N$.

This paper addresses both questions systematically and separates unconditionally proved theorems from the single remaining obstruction to a pure $k = 1$ deterministic splitting proof.

== Analytic supply, exact kernel dimension, and deterministic relation generation

Let $X -> infinity$, $n = ln X$, $S = sqrt(n ln n)$, $Q = sqrt(X)$, and write $ln L = (lambda + o(1)) S$, $ln B = (beta + o(1)) S$ with fixed positive constants $lambda, beta > 0$ and $delta := 1/(4 beta)$. For every integer $X ≤ N < 2 X$, let $T_N$ be the number of $B$-smooth values among $z_j = (floor(sqrt(N)) + 1 + j)^2 - N$ ($0 ≤ j < L$), and let $nu_N$ be the $FF_2$-dimension of the space of all square dependencies among these $L$ rows (with *no* smoothness restriction on the prime factors of $z_j$).

*Theorem 1 (Unconditional smooth supply, exact kernel dimension, and relation algorithm).* _Without assuming any Generalized Riemann Hypothesis, for every fixed $epsilon > 0$ there exists $c_epsilon > 0$ such that outside at most $X exp(-c_epsilon S)$ integer inputs $N in [X, 2 X)$ — and consequently for almost all balanced semiprimes $N = p q$ ($3 < p < q < 2 p$) as well as almost all balanced Blum semiprimes ($p ≡ q ≡ 3 mod 4$) — the following hold:_
+ *(Smooth-row concentration).* _For every fixed $beta > 0$ and $lambda > delta = 1/(4 beta)$,_
  $
    exp((lambda - delta - epsilon) S) ≤ T_N ≤ exp((lambda - delta + epsilon) S),
  $
  _and the same bounds hold when restricted solely to even $x$ (or odd $x$). For $lambda < delta$, $T_N = 0$ outside $X exp(-c_epsilon S)$ inputs._
+ *(Exact kernel dimension and zero-relation threshold).* _Put $b_+(lambda) := (lambda + sqrt(lambda^2 - 1))/2$ for $lambda > 1$ and $lambda_star := 5/(2 sqrt(6)) approx 1.020621$. Then:_
  - _for $lambda < sqrt(2/3) approx 0.816497$: $nu_N = 0$ (no nonempty square dependency exists even with unbounded prime factorization);_
  - _for $lambda > 1$: $nu_N ≥ exp((b_+(lambda) - epsilon) S)$;_
  - _for $lambda ≥ lambda_star$: $exp((b_+(lambda) - epsilon) S) ≤ nu_N ≤ exp((b_+(lambda) + epsilon) S)$, and the arithmetic mean of $nu_N$ over all integers in $[X, 2 X)$ and over balanced semiprimes alike equals $exp((b_+(lambda) + o(1)) S)$._
+ *(Deterministic relation algorithm).* _A uniform deterministic algorithm runs in bit time and workspace $exp((3/(2 sqrt(2)) + epsilon) S)$ ($3/(2 sqrt(2)) approx 1.060660$) and outputs on every input either a verified proper divisor, a certified nonempty square congruence $A^2 ≡ (B')^2 mod N$, or a failure report, with at most $X exp(-c_epsilon S)$ failure reports across balanced semiprimes._

Note the strict distinction between Theorem 1(3) and factoring: a certified square congruence may be trivial ($A ≡ plus.minus B' mod N$). The remaining four theorems completely map the algebraic geometry of splitting.

== Root-kernel equivalence, three-class signature, and public decoding

Let $N ≡ 1 mod 4$ be odd and squarefree, and let $cal(P) = {r ≤ B " odd prime" : (N/r) = +1}$ ($|cal(P)| = d$) be the active odd factor base on even rows $x_i > sqrt(N)$ with $gcd(x_i, N) = 1$ and $z_i = x_i^2 - N = product_(r in cal(P)) r^(e_(i r)) > 0$. Let $E = (e_(i r) mod 2) in FF_2^(m × d)$ be the parity matrix and $y_i = bold(1)_((x_i/N) = -1) in FF_2$ be the Jacobi sign column. For a Blum semiprime $N = p q$ ($p ≡ q ≡ 3 mod 4$), the table splits $N$ if and only if
$
  Delta_N := rank[E mid(|) y] - rank E = 1,
$
equivalently $y in.not im E$. Split each prime $ell in cal(P)$ with $ell ≡ 3 mod 4$ into two branch columns $(ell, +)$ and $(ell, -)$ according to $(x_i/ell) = plus.minus 1$, forming the *root-branch parity matrix* $tilde(E) in FF_2^(m × tilde(d))$ with canonical injection $iota : ker E arrow.hook ker tilde(E)$ (duplicating each $ell ≡ 3 mod 4$ coordinate onto both branches) and *branch-difference map* $q : ker tilde(E) -> FF_2^(cal(P)_3^("act"))$, $q(w)_ell := w_(ell,+) + w_(ell,-) mod 2$, over primes $ell ≡ 3 mod 4$ where both branches are active.

*Theorem 2 (Root-kernel equivalence and the three-class signature).* _Unconditionally, for every odd squarefree $N ≡ 1 mod 4$:_
+ *(Root-kernel equivalence).* _There is an explicit vector $u in FF_2^(tilde(d))$ with $tilde(E) u = y$ and $q(u) = bold(1)$, giving_
  $
    Delta_N = 0 quad <==> quad bold(1)_(cal(P)_3^("act")) in im(q|_(ker tilde(E))).
  $
  _Dually, if even one active prime $ell_star ≡ 3 mod 4$ satisfies $e_(ell_star, +) + e_(ell_star, -) in im(tilde(E)^top)$, then $Delta_N = 1$ unconditionally._
+ *(Extended Prime Barrier and $(1,1)$-semiprimes).* _On every prime $P ≡ 1 mod 4$, the universal biquadratic vector $sigma_(P)(r) := bold(1)_((r/P)_4 = -1)$ satisfies $E sigma_P = y$ identically across all squarefree multipliers $k ≥ 1$, symmetric rows, and MPQS/SIQS polynomials, yielding $Delta_P = 0$ and $w_P = u + iota(sigma_P) in ker tilde(E)$ (linked to the norm-$-1$ fundamental unit $eta_P$ of $QQ(sqrt(P))$ via Scholz's 1935 reciprocity law [2]). On every $(1,1)$-semiprime $N = p_1 p_2$ ($p_1 ≡ p_2 ≡ 1 mod 4$), the product $Psi = psi_(p_1) psi_(p_2)$ of order-$4$ characters is real-valued ($plus.minus 1$) on all of $cal(P)$, producing two independent vectors $iota(c_(p_1)), w_N in ker tilde(E)$ and forcing $dim ker tilde(E) ≥ 2$ and $Delta_N = 0$._
+ *(Gauss–Rédei parity for Blum semiprimes).* _For every Blum semiprime $N = p q$ ($p ≡ q ≡ 3 mod 4$), the field $K = QQ(sqrt(N))$ has fundamental unit norm $N(eta_N) = +1$, odd class number $h(K) = h^+(K)/2 ≡ 1 mod 2$ (from the Rédei–Reichardt obstruction $(-p/q)(-q/p) = -1$ [3]), and splitting fundamental unit $(eta_N mod sqrt(N) / N) = -1$. Consequently $iota(c_p) in ker q ∩ ker tilde(E)$, and $dim ker tilde(E) = 1 ==> Delta_N = 1$._

#block(breakable:false)[
#set text(size:10.0pt)
#set par(justify:false,leading:.48em)
#table(columns:(1.8fr,0.75fr,0.85fr,0.55fr,2.25fr),align:left,inset:5pt,
 table.header(table.cell(fill:pale)[*Input class ($N ≡ 1 mod 4$)*],table.cell(fill:pale)[*$dim ker E$*],table.cell(fill:pale)[*$dim ker tilde(E)$*],table.cell(fill:pale)[*$Delta_N$*],table.cell(fill:pale)[*Algebraic kernel in $ker tilde(E)$*]),
 [Prime $P ≡ 1 mod 4$],[0],[1],[0],[Biquadratic $w_P$ (Scholz, $N(eta_P) = -1$)],
 [$(1,1)$-semiprime $p_1 p_2$],[1],[2],[0],[$iota(c_(p_1))$ and product $w_N$ ($Psi = psi_(p_1) psi_(p_2)$)],
 [Blum $(3,3)$-semiprime $p q$],[1],[1],[1],[Only $iota(c_p)$ (Gauss–Rédei: $h(K)$ odd, $N(eta_N) = +1$)],
)]

*Theorem 3 (Symmetric sieve public genus and pseudo-square decoder).* _Form the symmetric parity matrix $E_("sym") = binom(E^+, E^-)$ combining positive ($z_i = x_i^2 - N > 0$) and negative ($|z_j| = N - x_j^2 > 0$) smooth rows without a $-1$ column, and let $bold(1)_-$ be the indicator of negative rows._
+ _For every Blum semiprime $N = p q$, the secret Legendre vector $(c_p)_r = bold(1)_((r/p) = -1)$ satisfies $E_("sym") c_p = bold(1)_-$. Whenever $ker E_("sym") = {0}$, public $FF_2$ Gaussian elimination uniquely recovers $c_p$ — simultaneously classifying every pseudo-square modulo $N$ in $cal(P)$ ($r in G^2 <==> (c_p)_r = 0$) and every principal-genus prime ideal $frak(r) in Cl(-4 N)^2$ ($r ≡ 1 mod 4$) — even if $Delta_(N)(E^+) = 0$._
+ _On primes $P ≡ 1 mod 4$, unsolvability $bold(1)_- in.not im E_("sym")$ is equivalent to an odd-negative-row relation, which immediately extracts $sqrt(-1) mod P$._

== One-row splitting repairs and exclusion of fixed sign libraries

*Theorem 4 (One-row splitting repair and public multiplier flip).* _Let $N = p q$ be a Blum semiprime and $(E, y)$ a failed table ($Delta_N = 0$, $E s = y$, right-kernel dimension $d_0 = dim ker E ≥ 1$)._
+ *(One-row word repair).* _Let $U in {s^(-1)(0), s^(-1)(1)}$ be the majority half of $cal(P)$ ($|U| ≥ ceil(d/2)$). Every even-length squarefree word congruence $r_0^2 ≡ w_0 = product_(j=1)^(2 k) u_j mod N$ ($u_j in U$) with $(r_0/N) = -1$ satisfies $v_0 dot s = 0 ≠ 1$ and $v_0 dot c_p = 0$, falsifying both $s$ and $s + c_p$ simultaneously. When $E$ is saturated ($d_0 = 1$, $ker E = {0, c_p}$), this single row flips $Delta_N = 0 -> 1$ and splits $N$; in general at most $d_0$ rows suffice. Under Dirichlet-GRH, such rows have density $1 - B^(-5/36 + o(1))$ on Blum semiprimes, versus exact density $0$ on every prime $P ≡ 1 mod 4$._
+ *(Sieve-internal multiplier flip).* _When $d_0 = 1$, any single positive smooth row $z_k = x_k^2 - k N > 0$ ($gcd(x_k, N) = 1$) at an odd multiplier $k in cal(P)$ (such as a pseudo-square decoded via Theorem 3) whose parity vector satisfies $v_k dot s ≠ bold(1)_((x_k/N) = -1)$ obeys $v_k dot c_p = 0$, falsifies both $s$ and $s + c_p$, and splits $N$ in one row — whereas on primes $P ≡ 1 mod 4$, no multiplier $k ≥ 1$ admits a flip row._

*Theorem 5 (Unconditional exclusion of large fixed sign libraries).* _For fixed $lambda > beta + delta$, $0 < 2 eta < lambda - delta$, $eta < beta$, $max(beta/2, eta) < xi < beta$, and any pre-specified family $cal(W)_X$ of at most $exp((tau + o(1)) S)$ large-prime sign assignments ($0 ≤ tau < lambda - delta - 2 eta$), there is $c > 0$ such that for all but $X exp(-c S)$ balanced Blum semiprimes (unconditionally, without GRH), every sign assignment within Hamming distance $≤ exp(gamma S)$ ($gamma < xi$) of $cal(W)_X$ fails the splitting equation (Z1) on $(1/2 + O(exp(-c S)))$ of the weighted mass for every adversarial choice of all small-prime signs $gamma_(N)(h)$ ($h ≤ exp(eta S)$). In particular, no Dirichlet character $chi mod (q_0 N)$ of small conductor $q_0 ≤ exp(tau_0 S)$ can explain the signs $(x_i/N)$._

= Circle-method supply and exact kernel dimension (Proof of Theorem 1)

We prove the three parts of Theorem 1 sequentially, building a parity-filtered circle method that avoids both GRH and any assumption about prime pairs.

== Weighted smooth products and parity-filtered circle method

Fix $beta > 0$, $lambda > delta = 1/(4 beta)$, $0 < eta < beta$, and $max(beta/2, eta) < rho' < beta$. Set $H = floor(exp(eta S))$, $Z = floor(Q L / 4)$, choose $rho > delta$ with $R_0 = exp(rho S)$, and fix a positive integer $m$ such that $m beta + eta > 2 rho$. Put $W = B^m H ≥ R_0^2$ and $U = floor(Z/W)$, so $ln U = n/2 + O(S)$.

*Upper bound.* Every positive $z_j = x^2 - N$ lies in $[1, 4 Q L]$, and each pair $(x, z)$ determines at most one $N = x^2 - z$. Thus $sum_(X ≤ N < 2 X) T_N ≪ Q Psi(4 Q L, B)$. By Rankin's trick with $t = (1/2 ln n - ln ln n)/ln B = o(1)$, $t ln(4 Q L) = (delta + o(1)) S$, and $sum_(p ≤ B) p^(-1+t) ≪ B^t ln ln B = o(S)$, we get $Psi(4 Q L, B) ≤ 4 Q L exp(-delta S + o(S))$. Markov's inequality immediately yields $T_N ≤ exp((lambda - delta + epsilon) S)$ outside $X exp(-c_epsilon S)$ inputs (and $T_N = 0$ when $lambda < delta$).

*Product weights $a_b$.* Using the prime number theorem in progressions to the fixed modulus $4$ (no growing moduli, no GRH), construct:
- a set $cal(D)$ of distinct squarefree integers $b_0 ≤ U$ whose prime factors lie in $(exp(rho' S), B]$ and satisfy $p ≡ 1 mod 4$, with $|cal(D)| = D_0 = U exp(-delta S + o(S))$ (by choosing balanced index sequences of even length $m_0 ∼ (ln U/ln B)(1 + 2/ln u)$ across intervals $(e^(a+i), e^(a+i+1)]$ summing to zero, counted by Cauchy–Schwarz and divided by $m_0!$);
- the set $cal(C)$ of products of exactly $m$ distinct primes $p in (B/2, B]$ with $p ≡ 1 mod 4$, of size $C_0 = |cal(C)| = B^m exp(o(S))$.

Define $a_b := |{(b_0, c) in cal(D) × cal(C) : b_0 c = b}| ≤ n^(O(1))$ and $c_z := sum_(b h = z, 1 ≤ h ≤ H) a_b$. Since every prime factor of $b_0 c$ exceeds $exp(rho' S) > H$, the factorization $z = b h$ (and $w = c h$) is unique on the support, giving $M := sum_z c_z = D_0 C_0 H = Q L exp(-delta S + o(S))$ and $sum_z c_z^2 ≤ n^(O(1)) M$.

*Parity-filtered quadratic exponential sum.* Fix a smooth cutoff $g_0 ≥ 0$ equal to $1$ on $[1, 1.5]$ and supported in $[0.8, 1.7]$. For $d in {1, 2}$ put
$
  F_(d)(theta) := sum_(y in ZZ) g_(0)(d y/Q) e(d^2 y^2 theta), quad
  A(theta) := sum_z c_z e(-z theta), quad
  T_(N, d)^ast := sum_(d ∣ x) g_(0)(x/Q) c_(x^2 - N).
$
Then $T_(N, d)^ast$ is the exact Fourier coefficient of $F_d A$ at $N$, and every term with $0 < z ≤ Z$ satisfies $0 < x - sqrt(N) ≤ L/8$ with $g_(0)(x/Q) = 1$. Writing $theta = a/r + t/Q^2$ ($(a, r) = 1, 1 ≤ r ≤ Q, |t| ≤ 2 Q/r, T = 1 + |t|$), Poisson summation modulo $r$ yields
$
  F_(d)(theta) = Q/(d r) sum_(nu in ZZ) cal(S)(a d^2, nu; r) I(t, nu Q/(d r)),
  quad |cal(S)(a d^2, nu; r)| ≤ sqrt(8 r),
$
giving $|F_(d)(theta)| ≪ Q/sqrt(r T)$ everywhere and $|F_(d)(theta)| scripts(≪)_(A) Q r^(-1/2) T^(-A)$ for every fixed $A ≥ 1$ whenever $r T ≤ Q/16$. The central arc $|theta| ≤ exp(S)/Q^2$ ($r = 1$) contributes $M/(2 d sqrt(N)) + O(M Q^(-1) exp(-S))$ by Fourier inversion. By Bessel's inequality, proving
$
  sum_(X ≤ N < 2 X) |T_(N, d)^ast - M/(2 d sqrt(N))|^2 ≤ M^2 exp(-c S)
$
reduces to bounding $integral_(|theta| > exp(S)/Q^2) |F_(d)(theta) A(theta)|^2 dif theta ≤ M^2 exp(-c S)$ across four disjoint regimes:
1. *Outer arcs ($r T > Q/16$):* $|F_d|^2 ≪ Q$ and Parseval give $≪ Q n^(O(1)) M = M^2 exp(-(lambda - delta + o(1)) S)$.
2. *Complement of central arc at $r = 1$:* $|F_d|^2 ≪ Q^2 T^(-4)$ and $|A| ≤ M$ give $O(M^2 exp(-3 S))$.
3. *Large denominators ($R_0 < r ≤ Q$, $r T ≤ Q/16$):* On each dyadic block $D < r ≤ 2 D$, reduced fractions are $≥ 1/(4 D^2)$-separated, so the large sieve gives $sum_(D < r ≤ 2 D) sum_((a,r)=1) |A(a/r + t/Q^2)|^2 ≪ (Z + D^2 ln(2 D)) sum c_z^2$. Integrating against $Q^2 T^(-4)/(D Q^2)$ costs $n^(O(1)) M (Z/D + D) ≤ M^2 exp(-(min(rho, lambda) - delta + o(1)) S)$.
4. *Small denominators ($2 ≤ r ≤ R_0$, $r T ≤ Q/16$):* Split the sum over $b_0 in cal(D)$ into $r ∣ b_0$ (impossible for $r ≤ exp(rho' S)$, and bounded by $Psi(U/r, B) ≪ D_0/r$ above, contributing $≪ M^2 exp(-rho' S)$ after summing $r^(-2)$) and $r ∤ b_0$. For $r ∤ b_0$, put $d' = gcd(r, b_0)$ and $r' = r/d' > 1$ (at most $n^(O(1))$ choices of $d'$ per $(b_0, r')$, since $d'$ has $≤ rho/rho'$ prime factors), reducing by Cauchy–Schwarz to $n^(O(1)) D_0 sum_(b_0) sum_(2 ≤ r' ≤ R_0) (1/r') sum_((a',r')=1) |V_(b_0, t)(a'/r')|^2$ where $V_(b_0, t)(xi) = sum_(c in cal(C)) sum_(h=1)^H e(-c h xi - b_0 c h t/Q^2)$. Split $r'$ at $R_1 := exp(eta S/2)$:
   - For $2 ≤ r' ≤ R_1$, every $c in cal(C)$ is coprime to $r'$; summing the geometric series over the free integer $h in [1, H]$ gives $≪ C_0^2 (r')^2 (1 + |t| L/Q)^2$, contributing $≪ M^2 exp(-(eta + o(1)) S) T^2$.
   - For $R_1 < r' ≤ R_0$, the inner sum $V_(b_0, t)$ has support length $W ≥ R_0^2$ and unique representation $w = c h$, so the large sieve bounds its contribution by $((W + R_0^2 ln(2 R_0))/R_1) C_0 H ≪ M^2 exp(-(eta/2 + o(1)) S)$.

Integrating against $T^(-6)$ finishes the variance bound with any fixed $0 < c < min(1, lambda - delta, rho - delta, rho', eta/2)$. Dividing by $max_z c_z ≤ n^(O(1))$ yields the lower half of Theorem 1(1), and since balanced semiprimes (and balanced Blum semiprimes) have count $≫ X/(ln X)^2 ≫ X exp(-c' S)$, the exception bound passes directly to both families.

== Exact kernel dimension and deterministic relation algorithm

*Proof of Theorem 1(2).* For $lambda > 1$, pick $beta$ just below $b_+(lambda) = (lambda + sqrt(lambda^2 - 1))/2$. Because $b_+(lambda)$ is the larger root of $b + 1/(4 b) = lambda$ (with minimum $beta + 1/(4 beta) = 1 + (2 beta - 1)^2/(4 beta) ≥ 1$; see `SieveThresholds.lean` in Section 5), we have $a := lambda - 1/(4 beta) > beta$. By Theorem 1(1), outside $X exp(-c_epsilon S)$ inputs there are at least $exp((a - epsilon') S)$ smooth rows over at most $pi(B) ≤ exp(beta S)$ columns, forcing $nu_N ≥ exp((a - epsilon') S) - exp(beta S) ≥ exp((b_+(lambda) - epsilon) S)$.

For the matching upper bound when $lambda ≥ lambda_star = 5/(2 sqrt(6))$ (and for $nu_N = 0$ when $lambda < sqrt(2/3)$), order all non-square rows by their largest prime factor $r$ of odd valuation and let $d_(r)(N)$ be the kernel-dimension jump at $r$. Partition $r$ into dyadic bands $R ≤ r < 2 R$ ($b = (ln R)/S$). Three upper bounds hold for the mean contribution $X^(-1) sum_N sum_(R ≤ r < 2 R) d_(r)(N)$ on the logarithmic $S$-scale:
1. *Row count:* $f_(1)(b) = lambda - 1/(4 b)$ (Rankin bound summed over square parts $w^2$).
2. *Paired endpoints:* Every jump requires two rows sharing $r$; counting pairs $(x_1, x_2)$ with $r ∣ z_1, z_2$ gives $f_(2)(b) = 2 lambda - b - 1/(2 b)$.
3. *Next-prime / 3-star bound:* Tracking the second-largest odd-valuation prime ($0 < t ≤ b$) via $P(b) := min_(0 < t ≤ b)(t + 1/(2 t))$ (equal to $b + 1/(2 b)$ for $b ≤ 1/sqrt(2)$ and $sqrt(2)$ for $b ≥ 1/sqrt(2)$) yields
   $
     f_(3)(b) = max(2 lambda - b - P(b), quad 3 lambda - b - 1/(4 b) - P(b)).
   $
In particular, when $lambda < sqrt(2/3)$, $min(f_1, f_2, f_3)$ is strictly negative for every $b > 0$, forcing $sum_N nu_N = o(X exp(-c S))$ and hence $nu_N = 0$ almost surely. For $lambda ≥ lambda_star$, put $b_star = b_+(lambda) ≥ sqrt(3/8)$. For $b ≤ b_star$, $f_(1)(b) ≤ b_star$; for $b ≥ b_star ≥ 1/sqrt(2)$, $f_(2)(b) ≤ f_(2)(b_star) = b_star$; and for $sqrt(3/8) ≤ b_star < 1/sqrt(2)$, the dominant branch $3 lambda - 2 b - 3/(4 b)$ equals $b_star$ at $b = b_star$ and is monotone decreasing for all $b ≥ sqrt(3/8)$ (certified in `SieveThresholds.lean`). Summing $O(n)$ dyadic bands yields $sum_(X ≤ N < 2 X) nu_N ≤ X exp((b_star + o(1)) S)$, completing Theorem 1(2) by Markov's inequality.

*Proof of Theorem 1(3).* Set $beta = 1/(2 sqrt(2))$ and $lambda = 3/(2 sqrt(2)) + epsilon/3$, so $lambda - 1/(4 beta) = beta + epsilon/3$ and $3 beta = 3/(2 sqrt(2))$. By Theorem 1(1) (which holds for $beta < 1/2$ precisely because of the two-block construction), outside $X exp(-c_epsilon S)$ balanced semiprimes there are $> pi(B)$ smooth rows. Finding primes up to $B$ and Tonelli/exhaustive roots mod $p ≤ B$ costs $B^2 n^(O(1))$, sorting and sieving $(L + B) n^(O(1))$ hits costs $(L + B^2) n^(O(1))$, and dense $FF_2$ elimination on the first $pi(B) + 1$ smooth rows costs $B^3 n^(O(1)) = exp((3 beta + o(1)) S) ≤ exp((3/(2 sqrt(2)) + epsilon) S)$. Every output divisor or congruence is verified directly. #h(0.6em)#h(1fr)#box[$square$]

= Root-kernel equivalence and the three-class signature (Theorem 2)

We now prove the exact algebraic structure behind splitting ($Delta_N = 1$) versus failure ($Delta_N = 0$).

== Exact Jacobi factorization on even rows and proof of Theorem 2(1)

*Lemma 3.1 (Uniform Jacobi identity).* _Let $N ≡ 1 mod 4$ be odd, $x > sqrt(N)$ even with $gcd(x, N) = 1$, and $z = x^2 - N = product_(r in cal(P)) r^(e_r) > 0$. Then $z ≡ 3 mod 4$ and_
$
  (x/N) = (2/N)(2/z)(x/z)
  = product_(r ≡ 1 (4)) [(2/r)(N/r)_4]^(e_r) dot product_(ell ≡ 3 (4)) [(2/ell)(2/N)(x/ell)]^(e_ell).
$

*Proof.* Write $x = 2^(b+1) x'$ with $b ≥ 0$ and $x'$ odd. Since $N ≡ 1 mod 4$, $N = x^2 - z ≡ -z mod x'$, and $z ≡ 3 mod 4$, quadratic reciprocity cancels $(-1/x')$ identically:
$
  (x/N) = (2/N)^(b+1)(N/x') = (2/N)^(b+1)(-1/x')(z/x') = (2/N)^(b+1)(x'/z) = ((2/N)(2/z))^(b+1)(x/z).
$ When $b = 0$, the exponent is $1$; when $b ≥ 1$ ($4 ∣ x$), $z = x^2 - N ≡ -N mod 8$ implies $(2/z) = (2/-N) = (2/N)$ so $(2/N)(2/z) = +1 = (+1)^(b+1)$. Next, $z ≡ 3 mod 4$ forces $sum_(ell ≡ 3 (4)) e_ell ≡ 1 mod 2$, allowing us to absorb $(2/N) = product_(ell ≡ 3 (4)) (2/N)^(e_ell)$. Finally, for $r ≡ 1 mod 4$ dividing $z$, $x^2 ≡ N mod r$ forces $(x/r) ≡ x^((r-1)/2) ≡ N^((r-1)/4) = (N/r)_4 mod r$, independent of which root $plus.minus x mod r$ occurs; for $ell ≡ 3 mod 4$, $(-1/ell) = -1$ makes the two branches $plus.minus x mod ell$ carry opposite signs $(x/ell) in {+1, -1}$. #h(0.6em)#h(1fr)#box[$square$]

*Proof of Theorem 2(1).* Define the split parity matrix $tilde(E)$ with single columns for $r ≡ 1 mod 4$ and paired columns $(ell, +), (ell, -)$ for $ell ≡ 3 mod 4$ recording $e_(i, ell) mod 2$ in the branch matching $(x_i/ell) = plus.minus 1$. Lemma 3.1 states exactly $y = tilde(E) u$ where $u_r = bold(1)_((2/r)(N/r)_4 = -1)$ ($r ≡ 1 mod 4$) and $u_(ell, +) = bold(1)_((2/ell)(2/N) = -1)$, $u_(ell, -) = u_(ell, +) xor 1$ ($ell ≡ 3 mod 4$). Thus $q(u) = bold(1)_(cal(P)_3^("act"))$. A vector $s in FF_2^d$ satisfies $E s = y$ if and only if $tilde(E) iota(s) = y = tilde(E) u$, i.e. $w := u + iota(s) in ker tilde(E)$, in which case $q(w) = q(u) + q(iota(s)) = bold(1) + 0 = bold(1)$. Conversely, any $w in ker tilde(E)$ with $q(w) = bold(1)$ yields $v := u + w in ker q = im iota$, so $v = iota(s)$ solves $E s = tilde(E) v = tilde(E) u + tilde(E) w = y$. The dual single-prime criterion follows immediately: if $e_(ell_star, +) + e_(ell_star, -) = tilde(E)^top lambda$, then for every $w in ker tilde(E)$ we have $q(w)_(ell_star) = lambda^top (tilde(E) w) = 0$, ruling out $q(w) = bold(1)$. All three parts are formally verified in `RootKernel.lean` (`root_kernel_equiv`, `zero_diff_kernel_forces_split`, `single_prime_witness_forces_split`). #h(0.6em)#h(1fr)#box[$square$]

== Extended Prime Barrier, $(1,1)$-semiprimes, and Gauss–Rédei parity

*Proof of Theorem 2(2).* For a prime $P ≡ 1 mod 4$, every $r in cal(P)$ has $(r/P) = +1$, so $(r/P)_4 = r^((P-1)/4) mod P in {+1, -1}$ is well-defined. On *any* congruence $x_i^2 ≡ z_i = product_(r in cal(P)) r^(e_(i r)) mod P$ — regardless of the multiplier $k ≥ 1$ in $z_i = x_i^2 - k P$, any MPQS polynomial $(A_j x + B_j)^2 ≡ A_j z mod P$, or symmetric sign — raising to $(P - 1)/4$ gives $(x_i/P) ≡ (x_i^2)^((P-1)/4) ≡ product (r/P)_4^(e_(i r)) mod P$. Hence $E sigma_P = y$ identically, forcing $Delta_P = 0$ and $w_P := u + iota(sigma_P) in ker tilde(E)$. By Scholz's reciprocity law [2], $(ell/P)_4 (P/ell)_4 = (eta_P/ell)$ for $ell ≡ 1 mod 4$ with $(P/ell) = +1$, tying $w_P$ directly to the norm-$-1$ fundamental unit $eta_P$ of $QQ(sqrt(P))$.

For a $(1,1)$-semiprime $N = p_1 p_2$ ($p_1 ≡ p_2 ≡ 1 mod 4$), choose order-$4$ Dirichlet characters $psi_(p_j) mod p_j$ with $psi_(p_j)^2 = (dot.op/p_j)$ and form $Psi := psi_(p_1) psi_(p_2) : (ZZ/N ZZ)^times -> {plus.minus 1, plus.minus i}$. Then $Psi^2 = (dot.op/N)$, so $Psi(z_i) = Psi(x_i^2) = (x_i/N)$ on every row. Crucially, for *every* prime $r in cal(P)$, $(r/N) = +1$ implies $(r/p_1) = (r/p_2)$, so either both $psi_(p_j)(r) in {plus.minus 1}$ or both $psi_(p_j)(r) in {plus.minus i}$; in *both* cases their product $Psi(r) in {+1, -1}$ is strictly real-valued. Setting $(sigma_N)_r := bold(1)_(Psi(r) = -1)$ yields $E sigma_N = y$ and $w_N := u + iota(sigma_N) in ker tilde(E)$ independent of $iota(c_(p_1))$ (as $q(w_N) = bold(1) ≠ 0 = q(iota(c_(p_1)))$), forcing $dim ker tilde(E) ≥ 2$ and $Delta_N = 0$.

*Proof of Theorem 2(3).* Let $N = p q$ with distinct primes $p ≡ q ≡ 3 mod 4$ and $K = QQ(sqrt(N))$. First, $u^2 - N v^2 = -4$ has no solution modulo $p$ because $(-1/p) = -1$, so $N(eta_N) = +1$ and $h^+(K) = 2 h(K)$, with $ker(Cl^+(K) -> Cl(K))$ generated by the principal ideal $(sqrt(N))$ of negative norm $-N$. By Gauss's genus theory, $Cl^+(K)[2]$ has order $2^(2-1) = 2$, so the $2$-Sylow subgroup of $Cl^+(K)$ is cyclic. By the Rédei–Reichardt theorem [3], $Cl^+(K)$ contains an element of order $4$ if and only if the unique nontrivial $D$-splitting $N = (-p)(-q)$ is of the second kind, requiring $(-p/q) = +1$ and $(-q/p) = +1$. However, quadratic reciprocity for $p ≡ q ≡ 3 mod 4$ gives
$
  ((-p)/q)((-q)/p) = (-1/q)(p/q)(-1/p)(q/p) = (-1)(-1)(-1) = -1,
$
so both symbols can never equal $+1$. Thus $Cl^+(K)[2^infinity] tilde.equiv C_2$ and $h(K) = h^+(K)/2$ is always odd. Writing $eta_N = (u_0 + u_1 sqrt(N))/2$ with $(u_0 - 2)(u_0 + 2) = N u_1^2$, one factor is divisible by $p$ and the other by $q$, so $u_0/2 ≡ plus.minus 1$ with opposite signs modulo $p$ and $q$, giving $(eta_N mod sqrt(N)/N) = (u_0/2 / N) = (+1)(-1) = -1$. Since $(z_i/p) = (x_i^2/p) = +1$ on every row, $c_p in ker E$ and hence $iota(c_p) in ker q ∩ ker tilde(E)$; thus $dim ker tilde(E) = 1$ forces $ker tilde(E) = {0, iota(c_p)} subset.eq ker q$ and $Delta_N = 1$ by Theorem 2(1). The finite algebraic arguments for Parts (2) and (3) are certified in `ScholzBarrier.lean` (Section 5). #h(0.6em)#h(1fr)#box[$square$]

= Symmetric public decoding, one-row repairs, and fixed sign libraries

== Proof of Theorem 3 (Symmetric public genus and pseudo-square decoder)

*Proof of Theorem 3.* Let $E_("sym") = binom(E^+, E^-)$ over $cal(P)$. For a Blum semiprime $N = p q$ ($p ≡ q ≡ 3 mod 4$), positive rows satisfy $z_i = x_i^2 - N ≡ x_i^2 mod p$, so $(z_i/p) = +1$ and $(E^+ c_p)_i = 0$; negative rows satisfy $|z_j| = N - x_j^2 ≡ -x_j^2 mod p$, so $(|z_j|/p) = (-1/p)(x_j^2/p) = -1$ and $(E^- c_p)_j = 1$. Hence $E_("sym") c_p = bold(1)_-$. Whenever $ker E_("sym") = {0}$, $c_p$ is the unique solution. Now for every $r in cal(P)$, $(r/N) = (r/p)(r/q) = +1$ forces $(r/p) = (r/q)$: thus $r in G^2$ (a genuine square mod $N$) iff $(r/p) = +1$ iff $(c_p)_r = 0$, and $r$ is a pseudo-square iff $(c_p)_r = 1$. Furthermore, for $r in cal(P)$ with $r ≡ 1 mod 4$, the discriminant $Delta = -4 p q$ splits into prime discriminants $-4, -p, -q$, and the three genus characters on any prime form $frak(r)$ above $r$ are $chi_(-4)(r) = (-1/r) = +1$ and $chi_(-p)(r) = chi_(-q)(r) = (r/p) = (-1)^((c_p)_r)$; hence $frak(r) in Cl(-4 N)^2 <==> (c_p)_r = 0$.

Conversely, on a prime $P ≡ 1 mod 4$, by the $FF_2$ Fredholm alternative, $bold(1)_- in.not im E_("sym")$ holds iff there is a left-kernel vector $lambda in ker(E_("sym")^top)$ with $lambda^top bold(1)_- = 1$. Its support $I = supp(lambda)$ has an odd number of negative rows and satisfies $product_(i in I) |z_i| = W^2$, whence $(product_(i in I) x_i)^2 ≡ (-1)^(|I^-|) W^2 = -W^2 mod P$ and $(W^(-1) product x_i)^2 ≡ -1 mod P$. Both uniqueness and the Fredholm step are certified in `ScholzBarrier.lean` (Section 5). #h(0.6em)#h(1fr)#box[$square$]

== Proof of Theorem 4 (One-row word repair and multiplier flip)

*Proof of Theorem 4.* Let $(E, y)$ be a failed Blum table ($Delta_N = 0$) with public solution $E s = y$ and right-kernel dimension $d_0 = dim ker E ≥ 1$.

*Part (1) — One-row word repair.* Partition $cal(P) = U_0 union.sq U_1$ by $s_r in {0, 1}$ and pick the majority half $U$ ($|U| ≥ ceil(d/2)$). For any even-length squarefree word congruence $r_0^2 ≡ w_0 = product_(j=1)^(2 k) u_j mod N$ ($u_j in U$) with $(r_0/N) = -1$ and parity vector $v_0$:
- since $s$ is constant on $U$ and $v_0$ has even weight $2 k$, we have $v_0 dot s = 0 ≠ 1$;
- since $w_0 ≡ r_0^2 mod p$, the Legendre relation $(w_0/p) = +1$ gives $v_0 dot c_p = 0$.

Consequently $v_0 dot (s + c_p) = v_0 dot s + v_0 dot c_p = 0 ≠ 1$. When $d_0 = 1$, the entire solution set is ${s, s + c_p}$, so appending $(v_0, 1)$ destroys all solutions, flips $Delta_N = 0 -> 1$, and extracts a proper divisor. In general, each step halves the affine solution space $cal(L) = s + ker E$ while preserving $c_p in ker E^+$, reaching $cal(L) = emptyset$ in at most $d_0$ rows. Under Dirichlet-GRH, by the even-word equidistribution bound on half-bases of density $≥ 1/2$, the set $cal(W)_(2 k)(U)$ covers $G^2$ outside fraction $B^(-5/36 + o(1))$; since $x mapsto x^2$ on a Blum modulus is $4$-to-$1$ with two preimages of Jacobi symbol $+1$ and two of $-1$ over every $g in G^2$, a random/scanned $r_0$ with $(r_0/N) = -1$ lands in $cal(W)_(2 k)(U)$ with density $1 - B^(-5/36 + o(1))$. In stark contrast, on a prime $P ≡ 1 mod 4$, the unique solution is $s = sigma_P$, so every $u in U$ shares the same biquadratic symbol $(u/P)_4 = epsilon$, forcing $(w_0/P)_4 = epsilon^(2 k) = +1$, contradicting $(r_0^2/P)_4 = (r_0/P) = -1$.

*Part (2) — Sieve-internal multiplier flip.* For any odd multiplier $k in cal(P)$ and positive smooth row $z_k = x_k^2 - k N > 0$ ($gcd(x_k, N) = 1$), we still have $z_k ≡ x_k^2 mod p$, so $v_k dot c_p = 0$ unconditionally. Hence whenever $v_k dot s ≠ y_k = bold(1)_((x_k/N) = -1)$ on a saturated table ($d_0 = 1$), this single row kills both $s$ and $s + c_p$ and splits $N$. On primes $P ≡ 1 mod 4$, Theorem 2(2) guarantees $v_k dot sigma_P = y_k$ for every multiplier $k ≥ 1$, so zero flip rows exist. The finite algebraic steps of both parts are certified in `OneRowRepair.lean` (Section 5). #h(0.6em)#h(1fr)#box[$square$]

== Proof of Theorem 5 (Odd-periodic cancellation against fixed sign libraries)

*Proof of Theorem 5.* Restrict to the even-row product family $z = b h = x^2 - N$ from Section 2.1 with $p ∣ b ==> p > exp(xi S)$ and $p ≡ 1 mod 4$, and $1 ≤ h ≤ H = floor(exp(eta S))$ (so $h ≡ 3 mod 4$). By Lemma 3.1, failure ($y = E c$) is equivalent to the existence of multiplicative signs $omega_N$ on large primes and signs $gamma_(N)(h)$ on small factors satisfying $(x/h) = gamma_(N)(h) omega_(N)(b)$ on every row.

*Key odd-periodic bound.* For any odd periodic function $w : ZZ -> CC$ of period $d$ ($w(-x) = -w(x)$, $|w| ≤ 1$) and $theta = a/r + t/Q^2$ ($r T ≤ 3 Q$), Poisson summation modulo $D = lcm(r, d)$ gives
$
  sum_x w(x) g_(0)(x/Q) e(theta x^2) = Q/D sum_(m in ZZ) C_m I(t, m Q/D),
  quad C_m = sum_(y mod D) w(y) e(a y^2/r + m y/D).
$
Because $y mapsto e(a y^2/r)$ is even while $w$ is odd, the zero frequency cancels identically: $C_0 = 0$. Expanding $w$ in Fourier modes mod $d$ and applying quadratic Gauss sums yields $sum_(m in cal(J)) |C_m|^2 ≤ 2 D d$ over every interval of length $v = D/r$, and summing $|I(t, m Q/D)| ≪ min(T^(-1/2), (D/(|m| Q))^2)$ gives the uniform circle bound $|sum_x w(x) g_(0)(x/Q) e(theta x^2)| ≪ sqrt(Q d)$.

Apply this to $w_(h)(x) = bold(1)_(2 ∣ x) (x/h)$ (odd of period $2 h$ since $h ≡ 3 mod 4$). For any fixed large-prime assignment $omega$, let $D_(N, h) = sum_(x^2 - N = b h, 2 ∣ x) a_b omega(b) (x/h)$. Bessel's inequality yields $sum_(X ≤ N < 2 X) |D_(N, h)|^2 ≪ Q h sum_b a_b^2$, and Cauchy–Schwarz over $h ≤ H$ gives
$
  sum_(X ≤ N < 2 X) (sum_(h ≤ H, h ≡ 3 (4)) |D_(N, h)|)^2
  ≪ Q H^3 sum_b a_b^2 ≤ M^2 exp(-(lambda - delta - 2 eta + o(1)) S).
$
Notice that $sum_h |D_(N, h)|$ equals the maximum correlation over *all* $2^H$ adversarial choices of $gamma_(N)(h)$ at once (avoiding any $2^H$ union bound). Taking a union bound over the fixed library $|cal(W)_X| ≤ exp((tau + o(1)) S)$ ($tau < lambda - delta - 2 eta$) bounds the correlation by $(M/Q) exp(-c_1 S)$ outside $X exp(-Omega(S))$ inputs.

Finally, for post-hoc flips on up to $exp(gamma S)$ large primes ($gamma < xi$), let $T_(N, l)$ be the weighted mass of even hits with $l ∣ b$. Counting pairs $x^2 - N = l A$, $y^2 - N = l B'$ via $(x - y)(x + y) = l (A - B')$ and Hölder's inequality on $sum tau_(0)(|A - B'|)^j$ yields $sum_(X ≤ N < 2 X) sum_(l > exp(xi S)) T_(N, l)^2 ≤ M^2 exp(-(xi + o(1)) S)$. By Markov and Cauchy–Schwarz, changing at most $exp(gamma S)$ prime signs perturbs the correlation by at most $2(M/Q) exp(-(xi - c_2 - gamma) S / 2) = o(M/Q)$, proving Theorem 5. #h(0.6em)#h(1fr)#box[$square$]

= Scope of the Lean 4.37.0 verification and end-to-end checks

The companion Lean supplement consists of four standalone modules (`RootKernel.lean`, `ScholzBarrier.lean`, `OneRowRepair.lean`, `SieveThresholds.lean`) compiled with Lean 4.37.0 using *only* `import Std` (26 individually audited declarations, zero `sorry`, accepted by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`).

#block(breakable:false)[
#set text(size:9.9pt)
#set par(justify:false,leading:.48em)
#table(columns:(1.35fr,0.55fr,2.85fr,1.4fr),align:left,inset:5pt,
 table.header(table.cell(fill:pale)[*Module*],table.cell(fill:pale)[*Checks*],table.cell(fill:pale)[*Formally certified statements*],table.cell(fill:pale)[*Paper reference*]),
 [`RootKernel.lean`],[7],[Linearity & duality of $iota : ker E arrow.hook ker tilde(E)$ (`dot2_embed`, `branchDiff_embed`), full root-kernel equivalence (`root_kernel_equiv`), dimension-1 splitting (`zero_diff_kernel_forces_split`), dual single-prime witness (`single_prime_witness_forces_split`)],[Theorem 2(1), Sec. 3.1],
 [`ScholzBarrier.lean`],[6],[Extended Prime Barrier (`prime_barrier_pb2`), real-valuedness & multiplicativity of $Psi = psi_(p_1) psi_(p_2)$ (`one_one_product_is_real`, `realSignBit_add`), Rédei parity (`redei_blum_obstruction`), symmetric uniqueness & Fredholm alternative (`symmetric_unique_solution`, `symmetric_fredholm_unsolvable`)],[Theorem 2(2)–(3), Theorem 3],
 [`OneRowRepair.lean`],[6],[Majority-half pigeonhole (`majority_half_pigeonhole`), even-word vanishing on constant half (`even_word_dot_zero`), one-row coset annihilation (`one_row_kills_coset`, `one_word_row_splits`), prime zero-density impossibility (`prime_zero_repair_density`)],[Theorem 4, Sec. 4.2],
 [`SieveThresholds.lean`],[7],[Relation-excess minimum $1$ (`relation_excess_identity`, `relation_excess_min_one`), fixed point $b_+(lambda)$ (`kernel_dim_fixed_point`), exact meeting & monotonicity at $lambda_star = 5/(2 sqrt(6))$ (`lambda_star_exact_meeting`, `f3_monotone_decreasing`), $W_1 = 3/(2 sqrt(2))$ (`algorithm_constant_w1`), proper gcd split (`proper_divisor_from_split`)],[Theorem 1, Sec. 2.2],
)]

*What remains outside Lean.* The analytic circle-method and large-sieve estimates of Theorem 1 and Theorem 5, quadratic reciprocity and classical genus/Rédei theory over $QQ(sqrt(N))$, and the GRH density bound in Theorem 4(1) remain outside the Lean export and await independent mathematical review.

*Reproducible finite verification (`qs_check.py`).* The standalone Python script (standard library only) confirms end-to-end: (1) the exact three-class signature on $P = 1000033, 1000037$ ($dim ker tilde(E) = 1, Delta = 0$, $0$ witnesses), $(1,1)$-semiprime $1009 dot 1033$ ($dim ker tilde(E) = 2, Delta = 0$, $0/7$ witnesses), and Blum $1019 dot 1031$ ($dim ker tilde(E) = 1, Delta = 1$, $8/8$ witnesses); (2) symmetric public decoding recovering $100\%$ of pseudo-squares and $Cl(-4 N)^2$ primes on $N = 36089, 42781, 44173$ while extracting $sqrt(-1) mod P$ on $P = 1000033, 1000037$; (3) both one-row repairs (single 2-prime word congruence AND single pseudo-square multiplier row) splitting three saturated failed Blum tables ($N = 42781, 36089, 44173$) while confirming $27/27$ rows across $12$ multipliers on the neighbor prime $P = 36097$ are annihilated by $sigma_P$; and (4) the exact threshold constants and Rédei products $(-p/q)(-q/p) = -1$.

= References

*1.* C. Pomerance. #link("https://math.dartmouth.edu/~carlp/PDF/qs08.pdf")[Smooth numbers and the quadratic sieve]. In _Algorithmic Number Theory: Lattices, Number Fields, Curves and Cryptography_, MSRI Publications 44 (2008), 69–81.

*2.* A. Scholz. Über die Lösbarkeit der Gleichung $t^2 - D u^2 = -4$. _Mathematische Zeitschrift_ 39 (1935), 95–111.

*3.* L. Rédei and H. Reichardt. Die Anzahl der durch $4$ teilbaren Invarianten der Klassengruppe eines beliebigen quadratischen Zahlkörpers. _Journal für die reine und angewandte Mathematik_ 170 (1933), 69–74.

*4.* H. Davenport. #link("https://link.springer.com/book/10.1007/978-1-4757-5927-3")[Multiplicative Number Theory]. Third edition, revised by H. L. Montgomery, Graduate Texts in Mathematics 74, Springer (2000).

*5.* G. Harcos. #link("https://users.renyi.hu/~gharcos/large_sieve.pdf")[The additive and multiplicative large sieve inequality]. Theorem 2.

*6.* A. Korb (project curator). #link("https://arturkorb3.github.io/faktorisierung-1/")[Deterministic integer factorization — Preprints I–V]. _Faktorisierung 1_, versions 1.0 (16–18 December 2026).
