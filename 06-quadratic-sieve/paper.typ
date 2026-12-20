// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let sans = "Libertinus Serif"
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Unconditional smooth relation counts, exact kernel dimension, and the three-class splitting obstruction for the deterministic quadratic sieve", keywords: ("quadratic sieve", "integer factorization", "smooth numbers", "circle method", "Scholz reciprocity", "Gauss-Redei", "preprint"), date: datetime(year: 2026,month:12,day:20))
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
      #link("https://github.com/arturkorb3/faktorisierung-1")[arturkorb3 (Artur Korb) · research preprint] #h(1fr) 20 December 2026  #h(10pt) #text(fill:accent, weight:"bold")[ #context counter(page).display("1 / 1",both:true)]
    ])
  set text(font:"Libertinus Serif", lang:"en",size:10.95pt,fill:ink, hyphenate:true)
  set par(justify:true, leading:.66em,spacing:.68em)
  set heading(numbering:"1.1")
  show heading.where(level:1): set text(13.8pt,weight:"bold",fill:accent)
  show heading.where(level:2): set text(11.8pt,weight:"bold",fill:ink)
  show heading.where(level:3): set text(11.05pt,weight:"bold",fill:ink)
  show heading: set block(above:1.3em,below:.7em,sticky:true)
  show link: set text(fill:accent)
  show math.equation: set text(font:"New Computer Modern Math", size:0.96em)
  show math.equation.where(block: false): set math.frac(style: "horizontal")
  show math.equation.where(block:true): set block(above: .70em, below: .70em)
  show raw.where(block: false): it => {
    text(font: "DejaVu Sans Mono", size: .88em,
      it.text.replace(".", "." + sym.zws).replace("_", "_" + sym.zws).replace("/", "/" + sym.zws))
  }
  set table(stroke:(x:.0pt, y:.45pt + pale),inset:5pt)
  set list(indent:1em,body-indent:.55em,spacing:.52em)
  set enum(indent:1em,body-indent:.55em,spacing:.52em)
  body
}
#let paper(title,abstract) = {
  v(.15em)
  text(size:9pt,weight:"bold",tracking:1.25pt,fill:accent)[PREPRINT VI   /   WORKING DRAFT  1.4]
  v(.55em)
  block(above:0pt,below:10pt,[
    #set par(justify:false,leading:.4em)
    #text(size:19.6pt,weight:"bold",hyphenate:false)[#title]
  ])
  text(size:10pt,fill:muted)[Project curator: #link("https://github.com/arturkorb3")[arturkorb3 (Artur Korb)] (#link("https://orcid.org/0009-0003-3721-1194")[ORCID 0009-0003-3721-1194])  #h(6pt) · #h(6pt) AI-assisted mathematics  #h(6pt) · #h(6pt) Not peer reviewed]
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
#let rank = math.op("rg")
#let supp = math.op("supp")
#let ker = math.op("ker")
#let im = math.op("im")
#let Cl = math.op("Cl")

#paper([Unconditional smooth relation counts, exact kernel dimension, and the three-class splitting obstruction for the deterministic quadratic sieve], [
For $X ≤ N < 2 X$, consider the quadratic-sieve values $z_j = (floor(sqrt(N)) + 1 + j)^2 - N$ ($0 ≤ j < L$), with $ln L = (lambda + o(1)) S$ and $S = sqrt(ln X ln ln X)$. Using a parity-filtered circle method and Harper's restriction theorem for smooth numbers, we prove unconditional logarithmic smooth-row counts, absence of square dependencies for $lambda < sqrt(2/3)$, and the logarithmic kernel-dimension law $(ln nu_N)/S -> (lambda + sqrt(lambda^2 - 1))/2$ for $lambda ≥ 5/(2 sqrt(6))$, outside exponentially small exceptional sets on the $S$-scale. A deterministic algorithm with bit time $exp((3/(2 sqrt(2)) + epsilon) S)$ returns a proper divisor or a certified square congruence for almost all balanced semiprimes; the congruence need not split $N$. Separately, splitting each prime $ell ≡ 3 mod 4$ into its two root branches gives an exact criterion for the Jacobi-sign obstruction. It yields different kernel signatures for primes, $(1,1)$-semiprimes, and Blum semiprimes when the tables attain the stated ranks; no such rank attainment is asserted. We also give a full-rank symmetric decoder, one-row repair criteria on a fixed factor base, and bounds against fixed sign libraries. Only a supplementary word-hit density bound, at least $1 - B^(-5/36 + o(1))$ at $ln B ~ 3 S$, assumes Dirichlet-GRH. Twenty-six finite algebraic and threshold sub-lemmas are verified in Lean 4.37.0. This is an unrefereed working draft; no priority claim is made.
])

= Introduction and main results

In Pomerance's quadratic sieve [1], an odd integer $N$ is tested by evaluating the shifted polynomial $z_j = (floor(sqrt(N)) + 1 + j)^2 - N$ ($0 ≤ j < L$) immediately above $sqrt(N)$, retaining values whose prime factors lie below a smoothness bound $B$, and finding a nonempty subset $I$ whose product $product_(j in I) z_j = W^2$ is an integer square. Setting $A = product_(j in I) x_j mod N$ yields $A^2 ≡ W^2 mod N$, and if $A ≢ plus.minus W mod N$ then $gcd(A - W, N)$ is a proper divisor of $N$. Despite its centrality in computational number theory, two fundamental questions have long remained heuristic: (i) proving that actual sieve windows above $sqrt(N)$ supply the predicted smooth counts and $FF_2$-kernel dimension for almost all balanced semiprimes $N = p q$ ($3 < p < q < 2 p$) without assuming independence of smoothness events or any Generalized Riemann Hypothesis (GRH); and (ii) explaining algebraically *when* and *why* the resulting square dependencies split $N$ rather than collapsing to trivial roots $A ≡ plus.minus W mod N$.

*Relation to classical quadratic-sieve analyses.* For the smoothness heuristic, see Pomerance [1]. Croot, Granville, Pemantle and Tetali [8] and Balister, Bollobás and Morris [9] study the first square dependence among independent uniformly sampled integers. Here the values in a single window are linked by the quadratic polynomial, and the exceptional-set estimates average over $N$, not over independent rows. Theorem 1 gives logarithmic counts in these windows; Theorems 2–5 give algebraic criteria and sign-library obstructions, not a statistical model for the rank or for successful splitting.

== Analytic supply, exact kernel dimension, and deterministic relation generation

Let $X -> infinity$, $n = ln X$, $S = sqrt(n ln n)$, $Q = sqrt(X)$, and write $ln L = (lambda + o(1)) S$, $ln B = (beta + o(1)) S$ with fixed positive constants $lambda, beta > 0$ and $delta := 1/(4 beta)$. For every integer $X ≤ N < 2 X$, let $T_N$ be the number of $B$-smooth values among $z_j = (floor(sqrt(N)) + 1 + j)^2 - N$ ($0 ≤ j < L$), and let $nu_N$ be the $FF_2$-dimension of the space of all square dependencies among these $L$ rows (with *no* smoothness restriction on the prime factors of $z_j$).

*Theorem 1 (Unconditional smooth supply, exact kernel dimension, and relation algorithm).* _Fix the applicable parameters in each part and $epsilon > 0$. Without assuming GRH, the exceptional-set bounds below are $O(X exp(-c S))$ for some $c > 0$ depending on the fixed parameters, in particular on $epsilon$, $lambda$, and $beta$ where applicable. The individual estimates thus hold for almost all integers in $[X, 2 X)$ and also for almost all balanced semiprimes $N = p q$ ($3 < p < q < 2 p$), including the balanced Blum subfamily ($p ≡ q ≡ 3 mod 4$). No uniformity as $lambda$ approaches a threshold is asserted._
+ *(Smooth-row concentration).* _For every fixed $beta > 0$ and $lambda > delta = 1/(4 beta)$,_
  $
    exp((lambda - delta - epsilon) S) ≤ T_N ≤ exp((lambda - delta + epsilon) S),
  $
  _outside the exceptional set, also when counting only even or only odd $x$. For $lambda < delta$, $T_N = 0$ outside the exceptional set._
+ *(Exact kernel dimension and zero-relation threshold).* _Put $b_+(lambda) := (lambda + sqrt(lambda^2 - 1))/2$ for $lambda > 1$ and $lambda_star := 5/(2 sqrt(6)) approx 1.020621$. Outside the exceptional set:_
  - _for $lambda < sqrt(2/3) approx 0.816497$: $nu_N = 0$ (no nonempty square dependency exists even with unbounded prime factorization);_
  - _for $lambda > 1$: $nu_N ≥ exp((b_+(lambda) - epsilon) S)$;_
  - _for $lambda ≥ lambda_star$: $exp((b_+(lambda) - epsilon) S) ≤ nu_N ≤ exp((b_+(lambda) + epsilon) S)$, and the arithmetic mean of $nu_N$ over all integers in $[X, 2 X)$ and over balanced semiprimes alike equals $exp((b_+(lambda) + o(1)) S)$._
+ *(Deterministic relation algorithm).* _For each fixed $epsilon > 0$, a uniform deterministic algorithm uses at most $exp((3/(2 sqrt(2)) + epsilon) S)$ bit time and workspace and outputs on every input either a verified proper divisor, a square congruence $A^2 ≡ (B')^2 mod N$ certified by a nonempty dependency, or a failure report. On balanced semiprimes the number of failure reports obeys the stated exceptional-set bound._

Theorem 1(3) is a relation-generation result: a certified square congruence may be trivial ($A ≡ plus.minus B' mod N$). A large left kernel does not imply the column-rank conditions used below.

== Root-kernel equivalence, three-class signature, and public decoding

Let $N ≡ 1 mod 4$ be odd and squarefree, $G = (ZZ/N ZZ)^times$, and $cal(P) = {r ≤ B " odd prime" : (N/r) = +1}$ ($d = |cal(P)|$). For the positive even $k = 1$ rows, take $x_i > sqrt(N)$, $gcd(x_i,N) = 1$, and $z_i = x_i^2 - N = product_(r in cal(P)) r^(e_(i r))$. Write $E_("full") = (e_(i r) mod 2)$ for the matrix on the full factor base. For the root-branch construction only, let $E$ be its restriction to $cal(P)^("act") := {r in cal(P) : exists i, e_(i r) ≡ 1 mod 2}$, of size $d_("act")$. The Jacobi column is $y_i = bold(1)_((x_i/N) = -1)$; define $Delta_N = rank[E mid(|) y] - rank E$ (unchanged by restoring all-zero columns). For $p ∣ N$, let $(c_p)_r = bold(1)_((r/p) = -1)$ on $cal(P)$, restricting it to the active columns when using $E$. For Blum semiprimes $N = p q$ ($p ≡ q ≡ 3 mod 4$), splitting by a square dependency is equivalent to
$
  Delta_N = 1,
$
equivalently $y in.not im E$. Indeed, for a dependency with $A^2 ≡ W^2 mod N$, reciprocity gives $(r/N)=+1$ on $cal(P)$, hence $(W/N)=+1$. The Jacobi symbol of $A/W$ is the sign of the dependency's pairing with $y$. It is $-1$ exactly when the two CRT signs differ. The duality $im E=(ker E^top)^perp$ gives the asserted equivalence.

Let $cal(P)_3^("act") := {ell in cal(P)^("act") : ell ≡ 3 mod 4}$. Split each prime $ell in cal(P)_3^("act")$ into its two branch columns $(ell, +)$ and $(ell, -)$ according to $(x_i/ell) = plus.minus 1$, forming the *root-branch parity matrix* $tilde(E) in FF_2^(m × tilde(d))$ ($tilde(d) = d_("act") + |cal(P)_3^("act")|$). Define the canonical injection $iota : FF_2^(d_("act")) arrow.hook FF_2^(tilde(d))$ (duplicating each $ell in cal(P)_3^("act")$ coordinate onto both branches) and the *branch-difference map* $q : FF_2^(tilde(d)) -> FF_2^(cal(P)_3^("act"))$, $q(w)_ell := w_(ell,+) + w_(ell,-) mod 2$, on the full coordinate spaces. They satisfy $ker q = im iota$ and $tilde(E) iota(x) = E x$ for all $x in FF_2^(d_("act"))$. If a branch column is zero, its coordinate vector lies in $ker tilde(E)$ and its image under $q$ has a one at that prime.

*Theorem 2 (Root-kernel equivalence and the three-class signature).* _Unconditionally, for every odd squarefree $N ≡ 1 mod 4$:_
+ *(Root-kernel equivalence).* _There is an explicit vector $u in FF_2^(tilde(d))$ with $tilde(E) u = y$ and $q(u) = bold(1)_(cal(P)_3^("act"))$, giving_
  $
    Delta_N = 0 quad <==> quad bold(1)_(cal(P)_3^("act")) in im(q|_(ker tilde(E))).
  $
  _Dually, if even one prime $ell_star in cal(P)_3^("act")$ satisfies $e_(ell_star, +) + e_(ell_star, -) in im(tilde(E)^top)$, then $Delta_N = 1$ unconditionally._
+ *(Prime barrier and $(1,1)$-semiprimes).* _For $P ≡ 1 mod 4$ prime and $P > B$, the vector $sigma_P(r) = bold(1)_((r/P)_4 = -1)$ solves the sign equation for every row $a^2 ≡ Z mod P$ whose $|Z|$ factors over $cal(P)$, when the row records the parity of the full right-hand side. For negative $Z$, include the $(-1)$-column with bit $bold(1)_(P ≡ 5 mod 8)$. In particular, for MPQS/SIQS rows $a = A_j x + B_j$, $Z = A_j z$, one uses $v_r(A_j) + v_r(|z|)$ modulo two, not $v_r(|z|)$ alone. The Jacobi bit is that of $a$. For the original positive even $k = 1$ table this gives $Delta_P = 0$ and $w_P = u + iota(sigma_P|_(cal(P)^("act"))) in ker tilde(E)$. For a $(1,1)$-semiprime $N = p_1 p_2$ with both primes $> B$, the product of order-four characters $Psi = psi_(p_1) psi_(p_2)$ is real on $cal(P)$, giving $E sigma_N = y$ on the active columns and $Delta_N = 0$. This does not preclude factoring via a square congruence. If $c_(p_1)|_(cal(P)^("act")) ≠ 0$ and $cal(P)_3^("act") ≠ emptyset$, then $iota(c_(p_1)|_(cal(P)^("act")))$ and $w_N = u + iota(sigma_N)$ are independent in $ker tilde(E)$._
+ *(Blum splitting criterion).* _For a Blum semiprime $N = p q$ with $p, q > B$, the restriction of $c_p$ lies in $ker E$. If it is nonzero and $cal(P)_3^("act") ≠ emptyset$, then $dim ker tilde(E) = 1$ implies $Delta_N = 1$. The odd class number and splitting fundamental unit of $QQ(sqrt(N))$ are classical field facts [3, 7]; neither is a rank hypothesis or used in this implication._

#block(breakable:false)[
#set text(size:9.8pt)
#set par(justify:false,leading:.46em)
#table(columns:(1.8fr,0.75fr,0.85fr,0.55fr,2.25fr),align:left,inset:4.8pt,
 table.header(table.cell(fill:pale)[*Input class ($N ≡ 1 mod 4$)*],table.cell(fill:pale)[*$dim ker E$*],table.cell(fill:pale)[*$dim ker tilde(E)$*],table.cell(fill:pale)[*$Delta_N$*],table.cell(fill:pale)[*Basis of $ker tilde(E)$ under saturation*]),
 [Prime $P ≡ 1 mod 4$],[0],[1],[0],[Biquadratic $w_P$],
 [$(1,1)$-semiprime $p_1 p_2$],[1],[2],[0],[$iota(c_(p_1))$ and product $w_N$ ($Psi = psi_(p_1) psi_(p_2)$)],
 [Blum $(3,3)$-semiprime $p q$],[1],[1],[1],[$iota(c_p)$],
)]
*(Table 1: Conditional signatures. Assume $cal(P)_3^("act") ≠ emptyset$, a nonzero active $c_p$ in each semiprime case, and saturation in the sense that the displayed vectors span $ker tilde(E)$. Theorem 1 does not prove these ranks for actual sieve windows.)*

*Theorem 3 (Symmetric sieve public genus and pseudo-square decoder).* _Let $N ≡ 1 mod 4$ be odd and squarefree with all prime factors $> B$. Form $E_("sym") = binom(E^+, E^-)$ from the parities of positive and absolute negative sieve values, with both blocks on the same full factor base $cal(P)$ and no $-1$ column. Let $bold(1)_-$ indicate negative rows._
+ _For every Blum semiprime $N = p q$, the secret Legendre vector $(c_p)_r = bold(1)_((r/p) = -1)$ satisfies $E_("sym") c_p = bold(1)_-$. Whenever $ker E_("sym") = {0}$, public $FF_2$ Gaussian elimination uniquely recovers $c_p$ — simultaneously classifying every pseudo-square modulo $N$ in $cal(P)$ ($r in G^2 <==> (c_p)_r = 0$) and every principal-genus prime ideal $frak(r) in Cl(-4 N)^2$ ($r ≡ 1 mod 4$) — even if $Delta_(N)(E^+) = 0$._
+ _On primes $P ≡ 1 mod 4$, unsolvability $bold(1)_- in.not im E_("sym")$ is equivalent to an odd-negative-row relation, which immediately extracts $sqrt(-1) mod P$._

The decoder requires full column rank on the base being decoded. This is not implied by the smooth-row count, and the classification alone does not give an efficient splitting algorithm.

== One-row splitting repairs and exclusion of fixed sign libraries

*Theorem 4 (One-row splitting repair and multiplier flip).* _Let $N = p q$ be a Blum semiprime with $p, q > B$. Use $E_("full")$ on the fixed base $cal(P)$, including all initially zero columns. Let $s$ solve $E_("full") s = y$, and assume $c_p ≠ 0$ on this base. Set $d_0 = dim ker E_("full")$._
+ *(Word repair).* _Choose a largest constant-sign part $U$ of $s$ on $cal(P)$. A squarefree even-length word $w_0$ on $U$ with a supplied root $r_0^2 ≡ w_0 mod N$ and $(r_0/N) = -1$ gives a row which rejects both $s$ and $s + c_p$. For $d_0 = 1$ it makes the system inconsistent and splits $N$. In general, at most $d_0$ successful appends suffice if a word is supplied at each step for the current solution. For $d ≥ 5$, a two-prime word with such a root exists at each step, without GRH._

  _Supplementary density bound: under Dirichlet-GRH and the dyadic parameters of Section 4.2 ($ln B ~ 3 S$, even word length $2 k$), take $U$ to be a largest constant-sign part of $s$ on $cal(P) inter (B/2, B]$. A uniform Jacobi-negative unit has a matching squarefree $2 k$-word from $U$ with probability at least $1 - B^(-5/36 + o(1))$. This is a coverage statement, not a bound for finding the word or its root._
+ *(Conditional sieve-internal multiplier flip).* _For $d_0 = 1$, let $k in cal(P)$ and let $x_k^2 - k N > 0$ factor over $cal(P)$ with $gcd(x_k,N) = 1$. If its parity vector $v_k$ satisfies $v_k dot s ≠ bold(1)_((x_k/N) = -1)$, appending the row splits $N$._

For a prime $P ≡ 1 mod 4$, the corresponding word-hit density is zero when $U$ is taken relative to the canonical $sigma_P$, not necessarily relative to an arbitrary solution. Eligible multiplier rows cannot falsify $sigma_P$ or make the full system inconsistent.

*Theorem 5 (Unconditional exclusion of large fixed sign libraries).* _For fixed $lambda > beta + delta$, $0 < 2 eta < lambda - delta$, $eta < beta$, $max(beta/2, eta) < xi < beta$, $0 ≤ gamma < xi$, and a pre-specified ($N$-independent) family $cal(W)_X$ of at most $exp((tau + o(1)) S)$ large-prime sign assignments ($0 ≤ tau < lambda - delta - 2 eta$), there is $c > 0$ such that for all but $O(X exp(-c S))$ balanced Blum semiprimes, unconditionally, every assignment $omega$ within Hamming distance $≤ exp(gamma S)$ of $cal(W)_X$ fails the reduced splitting equation_
$
  (x/h) = gamma_(N)(h) omega(b) quad "(Z1)"
$
_on $1/2+O(exp(-c S))$ of the weighted mass for every choice of signs $gamma_N(h)$ on the whole small factors $h≤exp(eta S)$. In particular, the bound holds simultaneously for all primitive real Dirichlet characters of conductor $q_0≤exp(tau_0 S)$, $0≤tau_0<lambda-delta-2 eta$, used as large-prime assignments with arbitrary signs at primes dividing $q_0$._

= Circle-method supply and exact kernel dimension (Proof of Theorem 1)

We prove the three parts of Theorem 1 sequentially, building a parity-filtered circle method that avoids both GRH and any assumption about prime pairs.

== Weighted smooth products and parity-filtered circle method

Use $Z_("up") = ceil(4 Q L)$ for the whole sieve window and $Z_("low") = floor(Q L/4)$ for the restricted weighted family. Indeed, $x - sqrt(N) ≤ L$ gives $z_j ≤ 2 sqrt(2) Q L + L^2 ≤ Z_("up")$ for large $X$.

*Rankin bound and the upper estimate.* Write $Psi(V,B)$ for the number of $B$-smooth integers up to $V$. With $t_0 = (ln n/2 - ln ln n)/ln B$, Rankin's bound is $Psi(V,B) ≤ V^(1-t_0) product_(p ≤ B)(1-p^(-1+t_0))^(-1)$. The logarithm of the Euler product is $O(B^(t_0) ln ln B) = O(sqrt(n)) = o(S)$, and $t_0 ln V = (delta + o(1)) S$, uniformly for $ln V = n/2 + O(S)$ with a fixed implied constant. Thus $Psi(V,B) ≤ V exp(-delta S + o(S))$ in this range. There are $O(Q)$ choices of $x$, and $(x,z)$ determines $N$, so
$
  sum_(X ≤ N < 2 X) T_N ≪ Q Psi(Z_("up"),B)
  ≤ X exp((lambda - delta + o(1)) S).
$
Markov gives the claimed upper bound for either parity and for all rows. If $lambda < delta$, the number of inputs with $T_N > 0$ is at most $X exp(-(delta-lambda)S/2)$ for large $X$.

*Product weights.* For the lower estimate let $lambda > delta$ and fix $0 < eta < beta$, $max(beta/2,eta) < rho' < beta$, and $rho > delta$. Put $H = floor(exp(eta S))$, $R_0 = exp(rho S)$, and choose a fixed positive integer $m$ with $m beta + eta > 2 rho$. Then $W = B^m H ≥ R_0^2$ and $U = floor(Z_("low")/W)$ satisfies $ln U = n/2 + O(S)$.

Set $u = ln U / ln B$ and take $m_0$ to be an even integer within $2$ of $u(1+2/ln u)$. For $a = (ln U)/m_0 - 1$ and $K = floor(ln B - (ln U)/m_0) ~ 2 ln B / ln u$, use log intervals $(a+i,a+i+1]$ for $-K ≤ i ≤ K$. These lie above $rho' S$ and below or at $ln B$ for large $X$. Count index sequences _before_ choosing any primes: if $A_t$ is the number of sequences of length $m_0/2$ with index sum $t$, then $A_t = A_(-t)$, and there are at most $m_0 K+1$ possible sums. Consequently the number of zero-sum sequences of length $m_0$ is $sum_t A_t^2 ≥ (2 K+1)^(m_0)/(m_0 K+1)$.

The prime number theorem in the fixed progression $1 mod 4$ [4] gives at least $c e^(a+i)/ln B$ eligible primes in each interval, uniformly in $i$, for some fixed $c > 0$. Each interval has many more than $m_0$ primes, so, excluding previously chosen primes, a zero-sum sequence admits at least $(c'/ln B)^(m_0) e^(m_0 a)$ ordered prime tuples for a fixed $c'>0$: the factors $e^(i_j)$ cancel. The product is at most $exp(m_0(a+1))=U$, and each product accounts for at most $m_0!$ tuples. This gives a set $cal(D)$ of distinct squarefree products of eligible primes. Since $m_0 ln m_0 = (delta+o(1)) S$ and $m_0 ln((2K+1)/ln B) = o(S)$, Stirling's formula and the Rankin upper bound yield
$
  D_0 := |cal(D)| = U exp(-delta S + o(S)).
$
Let $cal(C)$ contain the products of $m$ distinct primes $p ≡ 1 mod 4$ in $(B/2,B]$, so $C_0 := |cal(C)| = B^m exp(o(S))$ by the same prime number theorem. Define $a_b = |{(b_0,c) in cal(D) × cal(C) : b_0 c = b}|$ and $c_z = sum_(b h = z, 1 ≤ h ≤ H) a_b$. For each $b$, choosing the fixed-size block $c$ from its prime divisors costs at most $n^(O(1))$ possibilities. All its primes exceed $H$, so the split $z=b h$ is unique, as is $w=c h$ on the block support. Every $z$ of positive weight is $B$-smooth and at most $Z_("low")$. In particular,
$
  M := sum_z c_z = D_0 C_0 H = Q L exp(-delta S+o(S)), quad
  sum_z c_z^2 ≤ n^(O(1)) M.
$

*Parity-filtered quadratic exponential sum.* Write $e(t) = exp(2 pi i t)$. Fix a smooth cutoff $g_0 ≥ 0$ equal to $1$ on $[1, 1.5]$ and supported in $[0.8, 1.7]$. For $d in {1, 2}$ put
$
  F_(d)(theta) := sum_(y in ZZ) g_(0)(d y/Q) e(d^2 y^2 theta), quad
  A(theta) := sum_z c_z e(-z theta), quad
  T_(N, d)^ast := sum_(d ∣ x) g_(0)(x/Q) c_(x^2 - N).
$
Then $T_(N,d)^ast$ is the Fourier coefficient of $F_d A$ at $N$. The contributing $x$ are positive and satisfy $0 < x - sqrt(N) ≤ Z_("low")/(2 Q) ≤ L/8$ with $g_0(x/Q)=1$ for large $X$. Dirichlet approximation writes $theta = a/r + t/Q^2$ with $(a,r)=1$, $1 ≤ r ≤ Q$, and $|t| ≤ 2 Q/r$. Set $T = 1+|t|$ and $I(t,v) = integral_RR g_0(u) e(t u^2-v u) dif u$. Poisson summation modulo $r$ gives
$
  F_(d)(theta) = Q/(d r) sum_(nu in ZZ) cal(S)(a d^2, nu; r) I(t, nu Q/(d r)),
  quad |cal(S)(a d^2, nu; r)| ≤ sqrt(8 r),
$
Here $cal(S)(A,nu;r) = sum_(v mod r) e((A v^2 + nu v)/r)$; squaring and summing the complete linear phase gives $|cal(S)(a d^2,nu;r)|^2 ≤ r gcd(2 a d^2,r) ≤ 8 r$ [4]. Stationary phase bounds $I(t,v)$ by $O(T^(-1/2))$. For $|v| ≥ 8T$, integration by parts gives $I(t,v) = O_A(|v|^(-A))$ for fixed $A$, and $I(t,0) = O_A(T^(-A))$ because the support avoids zero. Since $r T ≤ 3Q$, only $O(1)$ sampled frequencies satisfy $|nu Q/(d r)| < 8T$. Summing yields $|F_d| ≪ Q/sqrt(r T)$. When $r T ≤ Q/16$, all nonzero sampled frequencies satisfy $|nu Q/(d r)| ≥ 8|nu| T$, so $|F_d| scripts(≪)_A Q r^(-1/2) T^(-A)$ for every fixed $A ≥ 1$.

*Central arc and variance.* For $|theta| ≤ exp(S)/Q^2$ use $r=1$. The nonzero Poisson frequencies contribute a negligible error by integration by parts. In the zero frequency, substitute $u^2$ for $u$ in $I(t,0)$ and apply Fourier inversion at $(N+z)/Q^2$. Extending the $t$-integral to $RR$ costs $O(M Q^(-1) exp(-S))$, and the resulting term is
$
  sum_z c_z/(2 d sqrt(N+z)) = M/(2 d sqrt(N)) + O(M L/Q^2).
$
The last error is $O(M Q^(-1) exp(-S))$ as well. By Bessel's inequality the variance bound
$
  sum_(X ≤ N < 2 X) |T_(N, d)^ast - M/(2 d sqrt(N))|^2 ≤ M^2 exp(-c S)
$
follows from the same $L^2$ bound outside the central arc. For each frequency there choose one Dirichlet approximation, and overcount by the corresponding full arcs when bounding the integral:
1. *Outer arcs ($r T > Q/16$):* $|F_d|^2 ≪ Q$ and Parseval give $≪ Q n^(O(1)) M = M^2 exp(-(lambda - delta + o(1)) S)$.
2. *Denominator $r=1$ with $r T ≤ Q/16$ away from the central arc:* Integrating $|F_d|^2 ≪ Q^2 T^(-4)$ against $|A|^2 ≤ M^2$ with $dif theta = dif t/Q^2$ gives $O(M^2 exp(-3 S))$.
3. *Large denominators ($R_0 < r ≤ Q$, $r T ≤ Q/16$):* For $D < r ≤ 2 D$ the reduced fractions are separated by at least $1/(4D^2)$ modulo one. The additive large sieve [5, Theorem 1] bounds the sum of $|A(a/r+t/Q^2)|^2$ over these fractions by $O((Z_("low")+D^2) sum_z c_z^2)$. Multiplying by $T^(-4)/D$, integrating in $t$ and summing the dyadic blocks gives $n^(O(1)) M (Z_("low")/R_0+Q) ≤ M^2 exp(-(min(rho,lambda)-delta+o(1))S)$.
4. *Small denominators ($2 ≤ r ≤ R_0$, $r T ≤ Q/16$):* Write $A(a/r+t/Q^2) = sum_(b_0 in cal(D)) V_(b_0,t)(b_0 a/r)$, where $V_(b_0,t)(xi) = sum_(c in cal(C)) sum_(h=1)^H e(-c h xi-b_0 c h t/Q^2)$. For $r ∣ b_0$, there are no terms unless $r > exp(rho' S)$, and there are at most $Psi(U/r,B) ≤ (D_0/r) exp(o(S))$ such $b_0$. The squared contribution after the $1/r$ arc weight and summation over at most $r$ residues is at most $M^2 exp(o(S)) sum_(r > exp(rho' S)) r^(-2)$.

   For $r ∤ b_0$, first use Cauchy–Schwarz over the $D_0$ choices of $b_0$. Set $d'=gcd(b_0,r)$, $r'=r/d'>1$, and $a'=a b_0/d' mod r'$. Each reduced $a'$ has at most $d'$ lifts at fixed $r$, cancelling $d'$ in the arc weight $1/r$. For fixed $b_0,r'$ the choices $d' ∣ b_0$ number $n^(O(1))$, since each has at most $rho/rho'$ prime factors. Thus the sum with arc weights is at most
   $
     n^(O(1)) D_0 sum_(b_0 in cal(D)) sum_(2 ≤ r' ≤ R_0)
      1/r' sum_((a',r')=1) |V_(b_0,t)(a'/r')|^2.
   $
   Put $R_1 = exp(eta S/2)$. For $2 ≤ r' ≤ R_1$, all $c$ are coprime to $r'$. Partial summation in $h$ gives the bound $O((1+|t|L/Q)/norm(c a'/r'))$ for the inner $h$-sum, where the norm is distance to the nearest integer. Cauchy–Schwarz over $c$ and $sum_(j=1)^(r'-1) norm(j/r')^(-2) ≪ r'^2$ give a sum of squares over $a'$ of order at most $C_0^2 r'^2 (1+|t|L/Q)^2$. Summing the arc weights costs at most $n^(O(1)) D_0^2 C_0^2 R_1^2 T^2 = M^2 exp(-eta S+o(S)) T^2$.

   For $R_1 < r' ≤ R_0$, use the additive large sieve [5, Theorem 1] on $w=c h ≤ W$ with squared coefficient mass $C_0 H$, and replace $1/r'$ by $1/R_1$. The bound is $n^(O(1)) D_0^2 (W+R_0^2) C_0 H/R_1 = M^2 exp(-eta S/2+o(S))$, using $W/(C_0 H)=exp(o(S))$. All these small-denominator bounds are integrable against $T^(-6) dif t$.

The variance bound holds with any fixed $0<c<min(1,lambda-delta,rho-delta,rho',eta/2)$. Chebyshev gives $T_(N,d)^ast = M/(2d sqrt(N)) + O((M/Q) exp(-c'S))$ for both $d=1,2$ outside $O(X exp(-c'S))$ inputs, for instance with $c'=c/4$. Use $d=2$ for even $x$ and subtract it from $d=1$ for odd $x$. Both counts are $≫ M/Q$; dividing by $max_z c_z ≤ n^(O(1))$ proves the unweighted lower bounds.

The prime number theorem in the fixed progression $3 mod 4$ gives $≫ X/(ln X)^2$ balanced Blum semiprimes: take one prime in each of $[Q,1.1 Q]$ and $[1.2 Q,1.3 Q]$. The exceptional-set bound thus transfers to both balanced families.

== Exact kernel dimension and deterministic relation algorithm

We isolate the harmonic-analytic input needed for the 3-star upper bound in Theorem 1(2).

*Lemma 2.1 (Harper restriction and Fourier dilation for smooth-up-to-squares sets).* _Fix $C_0,C_1>0$, let $ln W_i = n/2 + O(S)$ and $ln y = beta_0 S + O(1)$ with $beta_0$ in a fixed compact subinterval of $(0,infinity)$. Let $cal(A)_i$ contain the integers $1 ≤ a ≤ W_i$ whose $y$-rough part (the product of prime-power factors $p^e parallel a$ with $p > y$) is a square $b_0^2$ with $b_0 ≤ exp(C_0 S)$. Define $delta_i = 1/(4 beta_0)$, $f_i(theta) = W_i^(-1) sum_(a in cal(A)_i) e(a theta)$, and for fixed $epsilon_0 in (0,1/2)$ put $sigma=1/(1-epsilon_0)$, $Delta=exp(-C_1 S)$, and $G_i(theta)=(|f_i(theta)|-Delta)_+^sigma$. Then, uniformly for these size ranges:_
+ _For every fixed $p > 2$, $integral_(0)^(1) |f_i(theta)|^p dif theta ≤ W_i^(-1) exp(-p delta_i S + o(S))$._
+ _For every $1 ≤ M_1 ≤ exp(O(S))$, $norm(sum_(m ≤ M_1) G_i(m theta))_2 ≤ sqrt(M_1 / W_i) exp(-sigma delta_i S + o(S))$._

*Proof.* For (1) write $a=b_0^2 m$ by separating primes above $y$. The rough square root $b_0$ is unique, including $b_0=1$, and for each such $b_0$ the factor $m$ ranges over all $y$-smooth integers $≤ U_0=W_i/b_0^2$. For fixed $p>2$, Harper's unconditional restriction estimate [6, Theorem 2] applies since $(ln U_0)^(C(p)) ≤ y ≤ U_0$ for all sufficiently large $X$, uniformly by $ln U_0 = n/2+O(S)$. With coefficients $1$ it bounds the $L^p$ norm of the $b_0$-slice by $O_p(U_0^(-1/p) Psi(U_0,y))$. Use the uniform Rankin bound from Section 2.1, measure invariance of $theta |-> b_0^2 theta$, and Minkowski. After division by $W_i$ the sum over $b_0$ costs at most $sum_(b_0≥1) b_0^(-2+2/p)<infinity$, giving $norm(f_i)_p ≤ W_i^(-1/p) exp(-delta_i S+o(S))$.

For (2), write $g_j$ for the Fourier coefficients of $G_i$. By (1), $sum_j |g_j|^2 ≤ W_i^(-1) exp(-2 sigma delta_i S+o(S))$. The inequality $G_i ≤ Delta^(sigma-2)|f_i|^2$ and Parseval give $sup_j |g_j| ≤ W_i^(-1) Delta^(sigma-2)$. Since $|f_i|≤1$, $|G_i'|≤sigma|f_i'|$; Parseval for the derivative gives $sum_j j^2 |g_j|^2 ≤ sigma^2 W_i$.

The squared norm of the dilated zero mode is at most $M_1^2 W_i^(-2) Delta^(2 sigma-4) = (M_1/W_i) X^(-1/2+o(1))$. Cut off at $U_* = W_i exp(C_2 S)$. The triangle inequality and the derivative bound show that the squared norm of the dilated tail $|j|>U_*$ is $O_sigma(M_1^2 W_i/U_*^2)$, negligible by choosing fixed $C_2$ large enough for the implied bound on $ln M_1/S$ and the compact range of $beta_0$. In the middle range, Cauchy–Schwarz at each frequency $nu=m j$ uses at most $tau_0(|nu|)$ divisors, where $tau_0$ counts positive divisors. By submultiplicativity the squared norm is at most
$
  (sum_(m≤M_1) tau_0(m)) sum_(0<|j|≤U_*) tau_0(|j|)|g_j|^2.
$
The first factor is $O(M_1(1+ln M_1))$. For an integer $a≥2$ the divisor-moment bound is $sum_(j≤V) tau_0(j)^a ≪_a V (1+ln(2 V))^(2^a-1)$ (use the pointwise bound by the $2^a$-fold divisor function and sum). Hölder on the coefficient sum, using the squared norm to power $1-1/a$ and the supremum bound squared times the divisor moment to power $1/a$, gives at most $W_i^(-1) exp(-2(1-1/a) sigma delta_i S + O(S/a) + o_a(S))$. First fix $a$, take the normalized upper limit as $X -> infinity$, then let $a -> infinity$. The constant in $O(S/a)$ is independent of $a$, proving (2). #h(0.6em)#h(1fr)#box[$square$]

*Lower bound in Theorem 1(2).* For $lambda>1$, take $beta$ just below $b_+(lambda)$ so that $a=lambda-1/(4 beta)>beta$ and $a>b_+(lambda)-epsilon/2$. This is possible since $b_+>1/2$ is the larger root of $b+1/(4b)=lambda$. By Theorem 1(1) and rank-nullity, $nu_N ≥ exp((a-epsilon')S)-exp((beta+o(1))S)$ outside the exceptional set. Taking $epsilon'>0$ sufficiently small gives $nu_N ≥ exp((b_+(lambda)-epsilon)S)$.

*Kernel jumps and the pair bound.* In the upper estimate use $Z_("up")$ throughout. List square rows first and then add the other rows in groups of increasing largest odd-valuation prime $r$. The kernel jump $d_r(N)$ equals the dimension of the projection of the new dependency space onto the added coordinates, because its projection kernel is the old dependency space. Each coordinate that occurs in this projection has a witnessing dependency containing a second row from the same group: parity at $r$ forces it. Choose such a pair for each coordinate; a pair, or a triple extending that pair below, can represent at most its two endpoint coordinates. The largest odd-valuation prime anywhere in the witnessing dependency is at most $r$.

For fixed $m$ a prime or a product of two distinct primes, write a pair of distinct rows as $z_0=m a$, $z_1=m a'$, $a,a' in cal(A) subset.eq [1,W]$ with $W≤Z_("up")$. The identity $(x_0-x_1)(x_0+x_1)=m(a-a') != 0$ gives at most $4 tau_0(|a-a'|)$ choices, since choosing the positive divisor $x_0+x_1$ determines both $x_i$ and then $N$. The sum of the $h$th powers of this bound over distinct $a,a'≤W$ is $O_h(W^2(1+ln(2W))^(2^h-1))$ by the divisor moment above. Hölder therefore bounds the pair count by
$
  W^2 (|cal(A)|/W)^(2-2/h) exp(o_h(S))
$
for each fixed integer $h≥2$, uniformly in $1≤W≤Z_("up")$. When $cal(A)$ has the rough-square restriction of Lemma 2.1 and $ln W=n/2+O(S)$, the Rankin bound summed over $b_0$ with weights $b_0^(-2)$ gives $|cal(A)| ≤ W exp(-S/(4 beta_0)+o(S))$ at $ln y=beta_0 S+O(1)$.

*Boundary cases.* Discard inputs with any square row (at most $O(Q sqrt(Z_("up"))) = O(X^(3/4) L^(1/2))$ choices), or with a row divisible by a square whose root exceeds $exp(C_0 S)$ (at most $O(Q Z_("up") sum_(d>exp(C_0 S)) d^(-2)) = X exp((lambda-C_0+o(1))S)$ choices). Discard also inputs with the following pairs of endpoints:
- If $r > exp(C_R S)$, use the pair bound at $m=r$, $W=Z_("up")/r$, allowing all quotients. Sum $W^2 exp(o(S))$ over $r>exp(C_R S)$ to get $X exp((2lambda-C_R+o(1))S)$.
- For $r ≤ exp(C_R S)$, discard pairs for which the largest odd-valuation prime $s$ in the two quotients after division by $r$ is absent or $s < exp(eta_0 S)$. Both quotients, including pure squares, are in the rough-square superset at $y=exp(eta_0 S)$, since large square factors have been removed. Use the pair bound with $h=2$, $W=Z_("up")/r$, and sum over $r$, using $sum_r r^(-2)≪1$. The count is at most $X exp((2lambda-1/(4eta_0)+o(1))S)$.

Choose $C_0>2lambda+5$, $C_R>3lambda+5$ and $1/(4eta_0)>3lambda+5$. The union has $O(X exp(-(lambda+4)S))$ inputs and contributes $O(X exp(-3S))$ to the dimension sum since $nu_N≤L$. All remaining witnesses have $exp(eta_0 S)≤s<r≤exp(C_R S)$.

*Three bounds on each band.* For $R≤r<2R$, with $R$ a power of two and $b=(ln R)/S$, bound the mean sum of the jumps on the remaining inputs. The same argument uses a dyadic band $T≤s<2T$ with $t=(ln T)/S≤b$, so $b,t$ range in a fixed compact positive interval for large $X$.
1. *Row count:* The squarefree kernel of each row is $2R$-smooth. Apply the Rankin bound for smooth-up-to-squares with $W=Z_("up")$ and $O(Q)$ choices of $x$. The exponent bound is $f_1(b)=lambda-1/(4b)$.
2. *Paired endpoints:* Apply the pair bound with $m=r$, using $W=Z_("up")/r$ and $y=2R$. Summing over the $O(R)$ primes in the band costs a prefactor $O(Z_("up")^2/R)$. Letting $h -> infinity$ after the normalized upper limit gives $f_2(b)=2lambda-b-1/(2b)$.
3. *Next-prime / 3-star bound ($f_(3)(b)$ via Lemma 2.1):* For each paired jump coordinate, let $s < r$ ($T ≤ s < 2 T$, $0 < t := (ln T)/S ≤ b$) be the largest odd-valuation prime remaining in the two endpoints after removing $r$.
   - If both endpoints carry $s$ with odd valuation, apply the pair bound with $m=r s$, $W=Z_("up")/(R T)$ and $y=2T$. The $O(R T)$ choices of $r,s$ give exponent $2lambda-b-t-1/(2t)$.
   - If $s$ has odd valuation in *only one* endpoint (say $z_0$), parity forces a third row $z_2$ in the dependency with odd valuation of $s$, forming a *3-star* $z_0 = r s u$, $z_1 = r v$, $z_2 = s w$ ($u, v$ $2 T$-smooth up to bounded square parts, $w$ $2 R$-smooth up to bounded square parts). Setting $h_1 := x_1 - x_0 ≠ 0$, $h_2 := x_2 - x_0 ≠ 0$ ($|h_1|, |h_2| ≤ L$, $D_0 := h_1 - h_2 ≠ 0$) and eliminating $x_0$ from $z_1 - z_0 = 2 h_1 x_0 + h_1^2$, $z_2 - z_0 = 2 h_2 x_0 + h_2^2$ yields the linear 3-variable equation
     $
       D_0 r s u + h_2 r v - h_1 s w = h_1 h_2 D_0,
     $
     For each solution, $x_0=(r v-r s u-h_1^2)/(2h_1)$, and hence $x_1,x_2,N$ are determined. Set $W_0=Z_("up")/(R T)$, $W_1=Z_("up")/R$, and $W_2=Z_("up")/T$. In Lemma 2.1 the smoothness bounds are $2T,2T,2R$ for the three quotients, with $delta_0=delta_1=1/(4t)$ and $delta_2=1/(4b)$. Orthogonality bounds the count by $W_0 W_1 W_2$ times the sum, over $h_1,h_2,r,s$, of the integrals of the absolute product of $f_0(D_0 r s theta)$, $f_1(h_2 r theta)$ and $f_2(-h_1 s theta)$.

     Where either of the last two factors is at most $2Delta$ in modulus, apply Cauchy–Schwarz to the other two using $norm(f_i)_2^2≤1/W_i$. With $O(L^2 R T)$ choices of the outer parameters the contribution is $O(Delta L^2 Z_("up")^2 (R^(-1/2)+T^(-1/2)))$, negligible for fixed large $C_1$ in $Delta=exp(-C_1 S)$.

     On the remaining region $|f_1 f_2|≤4(G_1 G_2)^(1-epsilon_0)$ at the respective arguments. Hölder in the sum and integral bounds the count there by $4 W_0 W_1 W_2 I_0^(epsilon_0) I_(12)^(1-epsilon_0)$, where $I_0$ sums the integrals of $|f_0(D_0 r s theta)|^(1/epsilon_0)$ and $I_(12)$ those of $G_1(h_2 r theta)G_2(-h_1 s theta)$. Extend each to the full circle. Measure invariance gives
     $
       I_0 ≪ (L^2 R T/W_0) exp(-delta_0 S/epsilon_0+o_(epsilon_0)(S)).
     $
     The positive dilations $|h_2|r≤2 L R$ and $|h_1|s≤2 L T$ have combined multiplicity $exp(o(S))$ by the divisor bound for integers at most $exp(O(S))$. The functions $G_i$ are even; after extending both dilation ranges, Cauchy–Schwarz and Lemma 2.1(2) give
     $
       I_(12) ≪ (L R T/Z_("up")) exp(-sigma(delta_1+delta_2)S+o_(epsilon_0)(S)).
     $
     Here $sqrt((L R/W_1)(L T/W_2))=L R T/Z_("up")$. The ratio of the two prefactors in the bounds is $L R T$, and $(1-epsilon_0)sigma=1$. Substitution bounds the count by
     $
       (Z_("up")^2 L/(R T)) exp((-(delta_0+delta_1+delta_2)+O(epsilon_0))S+o_(epsilon_0)(S)).
     $
     Take the normalized upper limit first at fixed $epsilon_0$, then let $epsilon_0 -> 0^+$. The resulting exponent is $3lambda-b-t-1/(2t)-1/(4b)$. The constants are uniform on the compact band range. Combining with the paired case and taking the maximum over $t≤b$ gives
     $
       f_(3)(b) = max(2 lambda - b - P(b), quad 3 lambda - b - 1/(4 b) - P(b)).
     $

     Here $P(b)=min_(0<t≤b)(t+1/(2t))$ is $b+1/(2b)$ for $b≤1/sqrt(2)$ and $sqrt(2)$ for $b≥1/sqrt(2)$.

*Optimization and mean.* For $b≤1/sqrt(2)$ the two branches of $f_3$ are bounded by $2lambda-2$ and $3lambda-sqrt(6)$, by AM–GM. Both branches are continuous at $1/sqrt(2)$ and decreasing above it, so the same bounds apply there. If $lambda<sqrt(2/3)$ both are negative. The polynomial number of dyadic bands and the negligible boundary contribution then give $sum_N nu_N ≪ X exp(-c S)$ for some $c>0$, which bounds the number of inputs with $nu_N>0$.

For $lambda≥lambda_star$, put $b_star=b_+(lambda)≥sqrt(3/8)$. For $b≤b_star$ use $f_1(b)≤b_star$. If $b_star≥1/sqrt(2)$, $f_2$ decreases for $b≥b_star$ and $f_2(b_star)=b_star$. If $sqrt(3/8)≤b_star<1/sqrt(2)$, the second branch of $f_3$ dominates for $b≥b_star$ since $lambda-1/(4b)>0$. It equals $b_star$ at $b_star$, decreases on $[b_star,1/sqrt(2)]$ as $3lambda-2b-3/(4b)$, and then decreases as $3lambda-b-1/(4b)-sqrt(2)$. The expressions agree at the join. Hence the mean over all integers is at most $exp((b_star+o(1))S)$, and Markov gives the individual upper bound. Passing to balanced semiprimes costs at most a factor $O((ln X)^2)$ in the mean bound. The individual lower estimate holds for a proportion $1-o(1)$ of either family for every fixed $epsilon>0$, yielding the matching logarithmic mean in each. #h(0.6em)#h(1fr)#box[$square$]

*Proof of Theorem 1(3).* Use the dyadic band containing $N$, and choose a fixed rational $0<epsilon'<epsilon$. Set $beta=1/(2sqrt(2))$ and $lambda=3beta+epsilon'/3$, so $lambda-1/(4beta)>beta$. Choose integer powers of two for $B,L$ by rounding their base-two logarithms within $O(1)$, using fixed absolute precision in the exponents. This is a deterministic computation with polynomial bit cost in $n$. Trial division by primes up to $B$ either finds a proper divisor or leaves unit smooth rows for large $N$ (if $p≤B$ divides both $z_j$ and $N$, it is already detected). Small inputs can be handled separately.

Enumerating primes and computing roots by testing residues modulo each prime $p≤B$ costs $B^2 n^(O(1))$ bit operations. Sieve along each root progression, dividing out the prime powers exactly. There are at most $O(L sum_(p≤B)1/p + B)$ hits; indexing or sorting these $O(n)$-bit locations and doing exact division costs $(L+B^2)n^(O(1))$ bit time and workspace. Theorem 1(1) supplies more than $pi(B)$ smooth rows outside the exceptional set. Use dense $FF_2$ elimination on the first $pi(B)+1$ rows, retaining a nonzero dependency vector, at cost $B^3 n^(O(1))$. Verify the selected nonempty index set and even prime valuations, multiply the modular roots using the half-exponents on the smooth side, and test a gcd. The output is a verified proper divisor, a certified congruence, or a failure report if there are too few rows. The total bit costs are at most $exp((3/(2sqrt(2))+epsilon)S)$ for large $X$. #h(0.6em)#h(1fr)#box[$square$]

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

*Proof of Theorem 2(1).* By Lemma 3.1, $tilde(E)u=y$ for $u_r=bold(1)_((2/r)(N/r)_4=-1)$ if $r≡1 mod 4$, and for $u_(ell,+)=bold(1)_((2/ell)(2/N)=-1)$, $u_(ell,-)=u_(ell,+) xor 1$ on the paired columns. Thus $q(u)=bold(1)_(cal(P)_3^("act"))$. A solution $s$ of $E s=y$ gives $w=u+iota(s) in ker tilde(E)$ with $q(w)=q(u)$. Conversely such a $w$ gives $u+w in ker q=im iota$; writing $u+w=iota(s)$ gives $E s=y$. If $e_(ell_star,+)+e_(ell_star,-)=tilde(E)^top lambda$, then every $w in ker tilde(E)$ has $q(w)_(ell_star)=lambda^top tilde(E)w=0$, ruling out the all-ones image.

The identities $ker q=im iota$ and $tilde(E)iota(s)=E s$ give $ker tilde(E) inter ker q=iota(ker E)$. Rank-nullity on $q|_(ker tilde(E))$ yields the dimension formula
$
  dim ker tilde(E) = dim ker E + dim q(ker tilde(E)).
$
Here both branch columns of each active split prime are retained, even if one is zero. #h(0.6em)#h(1fr)#box[$square$]

== Extended Prime Barrier, $(1,1)$-semiprimes, and Gauss–Rédei parity

*Proof of Theorem 2(2).* For a prime $P≡1 mod 4$, quadratic reciprocity gives $(r/P)=+1$ on $cal(P)$, and $-1$ is also a square. If $a^2≡Z=(-1)^j product_r r^(e_r) mod P$, raising to $(P-1)/4$ gives
$
  (a/P) = ((-1/P)_4)^j product_(r in cal(P)) ((r/P)_4)^(e_r).
$
Indeed $(-1/P)_4=(-1)^((P-1)/4)$. This covers $Z=x^2-k P$ (of either sign) when its prime factors are eligible, and $Z=A_j z$ for MPQS/SIQS with $A_j>0$ and $A_j|z|$ factoring over $cal(P)$. In the latter case the exponents on $|z|$ alone would omit $(A_j/P)_4$. For instance $P=29$, $A_j=5$, $B_j=3$, $x=1$, $z=7$ give $(5x+3)^2=29+5z$ and $(8/29)=-1$, while $(7/29)_4=+1$ and $(5/29)_4=-1$. This is a sign identity on the full signed right-hand side, not an assertion that arbitrary MPQS/SIQS bases are contained in $cal(P)$.

For the original positive even $k=1$ table, restricting $sigma_P$ to the active columns gives $E sigma_P=y$, and the root construction gives $w_P$. The classical link to units is Scholz's reciprocity law [2]: for $ell≡1 mod 4$ with $(P/ell)=+1$, the product $(ell/P)_4(P/ell)_4$ is the quadratic residue symbol of the norm-$-1$ fundamental unit of $QQ(sqrt(P))$ at a prime over $ell$.

For a $(1,1)$-semiprime $N = p_1 p_2$ ($p_1 ≡ p_2 ≡ 1 mod 4$, $p_1, p_2 > B$), choose order-$4$ Dirichlet characters $psi_(p_j) mod p_j$ with $psi_(p_j)^2 = (dot.op/p_j)$ and form $Psi := psi_(p_1) psi_(p_2) : (ZZ/N ZZ)^times -> {plus.minus 1, plus.minus i}$. Then $Psi^2 = (dot.op/N)$, so $Psi(z_i) = Psi(x_i^2) = (x_i/N)$ on every row. Crucially, for *every* prime $r in cal(P)$, $(r/N) = +1$ implies $(r/p_1) = (r/p_2)$, so either both $psi_(p_j)(r) in {plus.minus 1}$ or both $psi_(p_j)(r) in {plus.minus i}$; in *both* cases their product $Psi(r) in {+1, -1}$ is strictly real-valued. Setting $(sigma_N)_r := bold(1)_(Psi(r) = -1)$ yields $E sigma_N = y$, $Delta_N = 0$, and $w_N := u + iota(sigma_N) in ker tilde(E)$. Whenever $c_(p_1)|_(cal(P)^("act")) ≠ 0$ and $cal(P)_3^("act") ≠ emptyset$, we have $iota(c_(p_1)) ≠ 0$ with $q(iota(c_(p_1))) = 0$, whereas $q(w_N) = bold(1)_(cal(P)_3^("act")) ≠ 0$; hence $iota(c_(p_1))$ and $w_N$ are linearly independent in $ker tilde(E)$, forcing $dim ker tilde(E) ≥ 2$.

*Proof of Theorem 2(3).* Every row satisfies $(z_i/p)=(x_i^2/p)=+1$, so $c_p|_(cal(P)^("act")) in ker E$. If this vector is nonzero and $dim ker tilde(E)=1$, its image under $iota$ spans $ker tilde(E)$ and $q$ vanishes on that kernel. For $cal(P)_3^("act") ≠ emptyset$ the all-ones vector is nonzero, so Theorem 2(1) gives $Delta_N=1$. #h(0.6em)#h(1fr)#box[$square$]

*Classical field context (not a saturation argument).* Let $K=QQ(sqrt(N))$ for $N=p q$ as in Theorem 2(3). The norm-$-1$ equation $u^2-N v^2=-4$ has no solution modulo $p$, so the fundamental unit $eta_N$ has norm $+1$ and $h^+(K)=2h(K)$. Gauss genus theory gives $|Cl^+(K)[2]|=2$, hence the narrow $2$-Sylow subgroup is cyclic. In the Rédei–Reichardt criterion [3], the only nontrivial prime-discriminant splitting $(-p)(-q)$ would require both cross symbols to be $+1$ to give an element of order four. But
$
  ((-p)/q)((-q)/p) = (-1/q)(p/q)(-1/p)(q/p) = (-1)(-1)(-1) = -1,
$
Thus the narrow $2$-Sylow subgroup has order two and $h(K)$ is odd; see also Kagawa [7] for classical results on the class number and unit in this family.

To see the unit sign directly, write $eta_N=(u_0+u_1 sqrt(N))/2>1$ with $u_0>2$, $u_1>0$. Then $(u_0-2)(u_0+2)=N u_1^2$ and the factors have gcd dividing four. If both odd primes divided the same factor, the factors would be $g N r^2$ and $g s^2$ in some order. Here $g=1$ for odd $u_0$; $g=2$ for $4 ∣ u_0$; and $g=4$ for $u_0≡2 mod 4$, since one $2$-adic valuation is exactly two and their sum is even. The case $g=2$ is impossible since $s^2-N r^2=plus.minus 2$ cannot hold modulo four. For $g=1$ or $4$, the respective element $(s+r sqrt(N))/2$ or $s+r sqrt(N)$ is an algebraic integer of norm $plus.minus 1$ whose square is $eta_N$. This contradicts fundamentality (and norm $-1$ is already excluded). Thus the two primes divide different factors, and the residue $u_0/2 mod N$ of $eta_N$ has opposite signs at $p,q$, with Jacobi symbol $-1$. Neither this field invariant nor the class number forces any finite sieve matrix to attain the ranks in Table 1.

= Symmetric public decoding, one-row repairs, and fixed sign libraries

== Proof of Theorem 3 (Symmetric public genus and pseudo-square decoder)

*Proof of Theorem 3.* Let $E_("sym") = binom(E^+, E^-)$ over $cal(P)$. For a Blum semiprime $N = p q$ ($p ≡ q ≡ 3 mod 4$, $p, q > B$), positive rows satisfy $z_i = x_i^2 - N ≡ x_i^2 mod p$, so $(z_i/p) = +1$ and $(E^+ c_p)_i = 0$; negative rows satisfy $|z_j| = N - x_j^2 ≡ -x_j^2 mod p$, so $(|z_j|/p) = (-1/p)(x_j^2/p) = -1$ and $(E^- c_p)_j = 1$. Hence $E_("sym") c_p = bold(1)_-$. Whenever $ker E_("sym") = {0}$, $c_p$ is the unique solution. Now for every $r in cal(P)$, $(r/N) = (r/p)(r/q) = +1$ forces $(r/p) = (r/q)$: thus $r in G^2$ (a genuine square mod $N$) iff $(r/p) = +1$ iff $(c_p)_r = 0$, and $r$ is a pseudo-square iff $(c_p)_r = 1$. Furthermore, for $r in cal(P)$ with $r ≡ 1 mod 4$, the discriminant $Delta = -4 p q$ splits into prime discriminants $-4, -p, -q$, and the three genus characters on any prime form $frak(r)$ above $r$ are $chi_(-4)(r) = (-1/r) = +1$ and $chi_(-p)(r) = chi_(-q)(r) = (r/p) = (-1)^((c_p)_r)$; hence $frak(r) in Cl(-4 N)^2 <==> (c_p)_r = 0$.

Conversely, on a prime $P ≡ 1 mod 4$ ($P > B$), by the $FF_2$ Fredholm alternative, $bold(1)_- in.not im E_("sym")$ holds iff there is a left-kernel vector $lambda in ker(E_("sym")^top)$ with $lambda^top bold(1)_- = 1$. Its support $I = supp(lambda)$ has an odd number of negative rows and satisfies $product_(i in I) |z_i| = W^2$, whence $(product_(i in I) x_i)^2 ≡ (-1)^(|I^-|) W^2 = -W^2 mod P$ and $(W^(-1) product x_i)^2 ≡ -1 mod P$ (certified in Section 5). #h(0.6em)#h(1fr)#box[$square$]

== Proof of Theorem 4 (One-row word repair and multiplier flip)

*Fixed-width repair.* Work with $E_("full")$, not its active-column projection. Its affine solution space is $s+ker E_("full")$, with $c_p≠0$ in the kernel. For a word on a constant-sign part $U$ of $s$, the parity row $v_0$ has even weight, so $v_0 dot s=0$. Also $v_0 dot c_p=0$ because the word is a square modulo $p$. The appended right-hand side is $1$, so it rejects both $s$ and $s+c_p$. At $d_0=1$ these are all solutions. Inconsistency gives a row dependency with nonzero Jacobi bit; the normalized square root of unity has Jacobi symbol $-1$, which distinguishes the mixed CRT signs on a Blum modulus and gives a proper divisor. If the system remains consistent, its affine dimension decreases by one and its right kernel still contains $c_p$. Rechoose $s$ and $U$ at each step; at most $d_0$ successful appends are needed.

The width condition is essential. For $N=31 dot 47=1457$ and $B=30$, the full base has five primes but $x=40$ gives one row $z=11 dot 13$ using only two columns. Its active right kernel has dimension one; its full right kernel has dimension four. Appending $68^2≡11 dot 23 mod N$ with negative Jacobi sign introduces a constraint on the initially free $23$-coordinate, and the system remains consistent. Thus saturation of the active projection is not enough to include word primes from the full base.

For $d≥5$, $U$ includes at least three distinct primes inside the Jacobi-$+1$ subgroup, which has two cosets of $G^2$. Two primes in the same coset give a square product modulo $N$. Each such product has two Jacobi-negative square roots: multiplying a root by a sign change on exactly one CRT component flips its Jacobi symbol. This proves existence at each step, without providing a fast root search.

*Supplementary GRH density.* Let $n_b=floor(log_2 N)+1$ and $L_0=ceil(log_2 n_b)$. For sufficiently large $N$ take $h$ the largest odd integer at most $sqrt((n_b-1)/(9 L_0))$, set $2k=h+1$, $b_0=floor(4(n_b-1)/(4h+1))$, and $B=2^(b_0)$. Then $B^h<N$, $|G|/B^h=B^(1/4+o(1))$, $ln B~3 S$, and $h ln n_b/ln B -> 1/9$. Let $A$ be the primes in $(B/2,B]$, $m=|A|~B/(2 ln B)$, and choose $U$ from the larger sign class of $s$ on $cal(P) inter A$. The GRH prime-character bound [4] gives $|m^(-1) sum_(a in A) chi(a)|≤rho=n_b^6 B^(-1/2)$ for each nonprincipal character of $G$; in particular $t=|U|/m≥1/4-o(1)$.

Let $lambda_chi=|U|^(-1) sum_(a in U) overline(chi(a))$ and $F(g)=sum_chi lambda_chi^(2k) chi(g)$ be the normalized ordered-word mass. Orthogonality and $B^h<N$ give $sum_chi |lambda_chi|^(2h) ≤ |G| h!/|U|^h =: R_U$, because equal residues of $h$-letter products must be equal integers with at most $h!$ orderings. Since $ln(h!)+h ln(B/|U|)=h ln n_b+O(h)$, $R_U≤B^(13/36+o(1))$.

On any $j$ characters, the Gram matrix on $A$ has operator norm at most $1+(j-1)rho$. Applying this to $bold(1)_U/t$ gives a sum of squared coefficients at most $(1+(j-1)rho)/t$. Write $J=(dot.op/N)$. If $|lambda_chi|>0.99$ and $chi^2 in.not {1,J}$, the six distinct characters $1,chi,chi^2,J,J chi,J chi^2$ have coefficient moduli at least $0.96$: $J=1$ on $U$, and aligning the phase of $chi$ before squaring gives $1-|lambda_(chi^2)|≤4(1-|lambda_chi|)$. This contradicts $6 (0.96)^2 > (1+5rho)/t$ for large $N$. The case $chi^2=J$ is impossible: $chi^2$ is $+1$ on each involution, whereas $J$ is $-1$ on an involution flipping one CRT component. Thus all characters with modulus above $0.99$ are real. Their terms are nonnegative on $G^2$ since the word length is even, with $1$ and $J$ contributing one each.

For $cal(J)={chi: |lambda_chi|^2>2rho/t}$ the Gram bound gives $sum_(chi in cal(J)) |lambda_chi|^2 ≤ 2/t$. Terms in this set with modulus at most $0.99$ have total modulus at most $(2/t) 0.99^(2k-2)=o(1)$. The contribution outside $cal(J)$ has squared $L^2(G)$ norm at most $R_U (2rho/t)≤B^(-5/36+o(1))$, since $2k=h+1$. The repeated-letter mass has mean at most $binom(2k,2)/|U|=B^(-1+o(1))$. Chebyshev for the former term and Markov for the latter bound the fraction where either error exceeds $1/2$; conditioning on $G^2$ costs a factor four. Elsewhere on $G^2$ the remaining squarefree mass is positive. Squaring maps the Jacobi-negative units two-to-one onto $G^2$, proving the coverage lower bound.

*Prime control.* On $P≡1 mod 4$ use $s=sigma_P$, so any even word on a constant-sign part has quartic symbol $+1$. A root with negative Legendre symbol would give quartic symbol $-1$, a contradiction. Other solutions can exist in $sigma_P+ker E_("full")$ and can be rejected by new rows, without ever rejecting $sigma_P$.

*Part (2): multiplier flip.* For a positive eligible row $z_k=x_k^2-k N$, the congruence $z_k≡x_k^2 mod p$ gives $v_k dot c_p=0$. If $v_k dot s≠y_k$, it rules out both solutions at full-base dimension one. The same dependency extraction splits $N$. For primes the canonical solution persists by Theorem 2(2). #h(0.6em)#h(1fr)#box[$square$]

== Proof of Theorem 5 (Odd-periodic cancellation against fixed sign libraries)

*Proof of Theorem 5.* Use Section 2.1 with $rho'=xi$ and retain the weighted positive even rows $z=b h=x^2-N$. In the balanced Blum family $p,q>B$ for large $X$, and smooth $z$ then forces $gcd(x,z)=1$. Since $b≡1 mod 4$, we have $h≡3 mod 4$. The total weight is $T_(N,2)^ast ≫ M/Q$ outside the exceptional set of Section 2.1.

If the table fails, choose a completely multiplicative sign $s_0$ on primes with $s_0(z)=(x/N)$ on the rows. Lemma 3.1 implies (Z1) by taking $omega_N(r)=s_0(r)(2/r)(N/r)_4$ for each occurring large prime $r$ and $gamma_N(h)=s_0(h)(2/h)(2/N)$ on the occurring $h$. Extend the large-prime signs multiplicatively and arbitrarily on unused primes. This is a necessary condition for failure. With free signs on the whole small factors $h$, the converse is not asserted.

*Key odd-periodic bound.* For any odd periodic function $w : ZZ -> CC$ of period $d$ ($w(-x) = -w(x)$, $|w| ≤ 1$) and $theta = a/r + t/Q^2$ ($r T ≤ 3 Q$), Poisson summation modulo $D = lcm(r, d)$ gives
$
  sum_x w(x) g_(0)(x/Q) e(theta x^2) = Q/D sum_(m in ZZ) C_m I(t, m Q/D),
  quad C_m = sum_(y mod D) w(y) e(a y^2/r + m y/D).
$
The quadratic factor is even and $w$ is odd, so $C_0=0$. Write $g=gcd(r,d)$ and $v=D/r=d/g$. Expand $w$ in Fourier modes $b mod d$, with squared coefficient mass at most one. Splitting the complete sum into residues mod $r$ and their $v$ lifts, the mode $b$ contributes only if $v ∣ m+b D/d$, and then has multiplier of modulus at most $v sqrt(2r)$ by the Gauss-sum bound. In any block of $v$ consecutive $m$ the eligible modes are disjoint sets of size $g$, because $gcd(D/d,v)=1$. Cauchy–Schwarz gives $sum |C_m|^2≤2 v^2 r g=2 D d$ on each block.

Set $M_0=8 D T/Q$ and $M_* = max(1,M_0)$. For $0<|m|<M_0$ there are $O(1)$ blocks and $O(M_0)$ terms, since $M_0/v=8 r T/Q≤24$. The bound $I(t,m Q/D)=O(T^(-1/2))$ and Cauchy–Schwarz give a contribution $O((Q/D) sqrt(M_0 D d/T))=O(sqrt(Q d))$. The tail $|m|≥M_*$ uses $I(t,m Q/D)=O((D/(|m|Q))^2)$. On a dyadic block starting at $M_1=2^j M_*$ the contribution divided by $sqrt(Q d)$ is $O((D/(Q M_1))^(3/2) + (D/(Q M_1)) sqrt(r/Q))$. Since $D/(Q M_*)≤1/(8T)$ and $r≤Q$, summing these geometric bounds proves the same estimate for the tail.

Combining both zones proves the uniform circle bound $|sum_x w(x) g_(0)(x/Q) e(theta x^2)| ≪ sqrt(Q d)$.

Apply this to $w_h(x)=bold(1)_(2∣x)(x/h)$, odd of period $2h$. For each fixed $omega$, sum $a_b omega(b)(x/h)$ over the weighted positive even rows with $x^2-N=b h$ and denote the sum by $D_(N,h)$. This is the Fourier coefficient at $N$ of the odd-periodic sum times $sum_b a_b omega(b)e(-b h theta)$, since $g_0=1$ on those rows and vanishes at negative $x$. Bessel and Parseval give $sum_(X≤N<2X) |D_(N,h)|^2≪ Q h sum_b a_b^2$. Cauchy–Schwarz over $h≤H$ gives
$
  sum_(X ≤ N < 2 X) (sum_(h ≤ H, h ≡ 3 (4)) |D_(N, h)|)^2
  ≪ Q H^3 sum_b a_b^2 ≤ M^2 exp(-(lambda - delta - 2 eta + o(1)) S).
$
The sum of absolute values controls the correlation for all choices of $gamma_N(h)$ at once. Markov and a union bound over the fixed library give a bound $(M/Q) exp(-c_1 S)$ outside $O(X exp(-c_1 S))$ inputs if $3c_1<lambda-delta-2eta-tau$.

For post-hoc changes let $T_(N,ell)$ be the weighted mass of hits with $ell ∣ b$. In $sum_(N,ell) T_(N,ell)^2$, the diagonal of equal positions costs $n^(O(1)) Q M$: each $z$ has $O(Q)$ possible $x$, $O(n)$ prime divisors, one decomposition $b h$, and polynomially bounded weight. This is at most $M^2 exp(-xi S+o(S))$ because $lambda-delta>beta>xi$.

Off the diagonal use the pair bound of Section 2.2 with common divisor $ell$ and $V=Z_("low")/ell$. The two distinct quotients are $B$-smooth, so uniformly for $exp(xi S)<ell≤B$ they lie in a set of size at most $V exp(-delta S+o(S))$. The polynomial weights are harmless. Hölder with fixed divisor-moment parameter followed by its limit gives $V^2 exp(-2delta S+o(S))$ per $ell$. Summing $ell^(-2)$ then yields
$
  sum_(N,ell) T_(N,ell)^2 ≤ M^2 exp(-xi S+o(S)).
$
For fixed $0<c_2<xi-gamma$, Markov bounds the inner sum by $(M/Q)^2 exp(-(xi-c_2)S)$ outside $O(X exp(-c_2 S/2))$ inputs. Cauchy–Schwarz bounds the change in the correlation from at most $exp(gamma S)$ prime flips by $2(M/Q) exp(-(xi-c_2-gamma)S/2)$. Divide by the total mass $T_(N,2)^ast ≫ M/Q$. Each summand is a sign, so the mismatch fraction is $1/2+O(exp(-c S))$ for some $c>0$.

For the character corollary use primitive real characters with conductor $q_0≤exp(tau_0 S)$ (one for each signed fundamental discriminant, including the trivial character). There are $O(exp(tau_0 S))$ of them. Each $q_0$ has at most $tau_0/xi$ distinct prime divisors above $exp(xi S)$, so all sign extensions at zeros still give a library of size $exp((tau_0+o(1))S)$. The theorem applies to this library. It does not rule out arbitrary assignments depending on $N$. #h(0.6em)#h(1fr)#box[$square$]

= Scope of the Lean 4.37.0 verification and end-to-end checks

The companion Lean supplement consists of four standalone modules (`RootKernel.lean`, `ScholzBarrier.lean`, `OneRowRepair.lean`, `SieveThresholds.lean`) compiled with Lean 4.37.0 using *only* `import Std` (26 individually audited declarations, zero `sorry`, accepted by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`).

#block(breakable:false)[
#set text(size:9.8pt)
#set par(justify:false,leading:.46em)
#table(columns:(1.35fr,0.55fr,2.85fr,1.4fr),align:left,inset:4.8pt,
 table.header(table.cell(fill:pale)[*Module*],table.cell(fill:pale)[*Checks*],table.cell(fill:pale)[*Formally certified statements*],table.cell(fill:pale)[*Paper reference*]),
 [`RootKernel.lean`],[7],[Linearity & duality of $iota : ker E arrow.hook ker tilde(E)$ (`dot2_embed`, `branchDiff_embed`), full root-kernel equivalence (`root_kernel_equiv`), dimension-1 splitting (`zero_diff_kernel_forces_split`), dual single-prime witness (`single_prime_witness_forces_split`)],[Theorem 2(1), Sec. 3.1],
 [`ScholzBarrier.lean`],[6],[Assembly of the prime sign equations from row hypotheses, finite character-product and Rédei sign identities, symmetric uniqueness and the implication from a dual witness to inconsistency],[Theorems 2–3],
 [`OneRowRepair.lean`],[6],[Majority-half pigeonhole, fixed-width one-row coset annihilation, and even-word vanishing for a constant canonical prime sign],[Theorem 4, Sec. 4.2],
 [`SieveThresholds.lean`],[7],[Relation-excess minimum $1$ (`relation_excess_identity`, `relation_excess_min_one`), fixed point $b_+(lambda)$ (`kernel_dim_fixed_point`), exact meeting & monotonicity at $lambda_star = 5/(2 sqrt(6))$ (`lambda_star_exact_meeting`, `f3_monotone_decreasing`), $W_1 = 3/(2 sqrt(2))$ (`algorithm_constant_w1`), proper gcd split (`proper_divisor_from_split`)],[Theorem 1, Sec. 2.2],
)]

*What remains outside Lean.* The Lean statements verify finite consequences of explicit hypotheses; Sections 3–4 supply the arithmetic and apply them to the specified matrices. In particular, the fixed-width repair lemma quantifies only over vectors on the same column set. Neither the analytic estimates of Theorems 1 and 5, the arithmetic character and class-group inputs, nor the GRH word-hit bound and algorithmic cost analysis are certified by the export.

*Reproducible finite verification (`qs_check.py`).* The checks use both branch columns of each active split prime. The primes $1000033$ and $1000037$ have $Delta=0$ and root-nullities $1$ and $2$, respectively; the latter retains one zero branch. The $(1,1)$-example $1009 dot 1033$ has nullity $2$ and $Delta=0$; the Blum example $1019 dot 1031$ has nullity $1$ and $Delta=1$. Further checks cover the full-base decoder, the two repairs on saturated Blum tables, threshold constants, and the MPQS and repair-scope counterexamples at $P=29$ and $N=1457$.

= References

*1.* C. Pomerance. #link("https://math.dartmouth.edu/~carlp/PDF/qs08.pdf")[Smooth numbers and the quadratic sieve]. In _Algorithmic Number Theory: Lattices, Number Fields, Curves and Cryptography_, MSRI Publications 44 (2008), 69–81.

*2.* A. Scholz. Über die Lösbarkeit der Gleichung $t^2 - D u^2 = -4$. _Mathematische Zeitschrift_ 39 (1935), 95–111.

*3.* L. Rédei and H. Reichardt. Die Anzahl der durch vier teilbaren Invarianten der Klassengruppe eines beliebigen quadratischen Zahlkörpers. _Journal für die reine und angewandte Mathematik_ 170 (1934), 69–74.

*4.* H. Davenport. #link("https://link.springer.com/book/10.1007/978-1-4757-5927-3")[Multiplicative Number Theory]. Third edition, revised by H. L. Montgomery, Graduate Texts in Mathematics 74, Springer (2000).

*5.* G. Harcos. #link("https://users.renyi.hu/~gharcos/large_sieve.pdf")[The additive and multiplicative large sieve inequality]. Theorem 1 (additive large sieve).

*6.* A. J. Harper. #link("https://arxiv.org/abs/1408.1662")[Minor arcs, mean values, and restriction theory for exponential sums over smooth numbers]. _Compositio Mathematica_ 152 (2016), 1121–1158.

*7.* T. Kagawa. #link("https://doi.org/10.3792/pjaa.76.141")[Nonexistence of elliptic curves having everywhere good reduction and cubic discriminant]. _Proceedings of the Japan Academy, Series A_ 76 (2000), 141–142.

*8.* E. Croot, A. Granville, R. Pemantle, and P. Tetali. #link("https://doi.org/10.4007/annals.2012.175.3.10")[On sharp transitions in making squares]. _Annals of Mathematics_ 175 (2012), 1507–1550.

*9.* P. Balister, B. Bollobás, and R. Morris. #link("https://doi.org/10.4007/annals.2018.188.1.2")[The sharp threshold for making squares]. _Annals of Mathematics_ 188 (2018), 49–143.
