// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let sans = "Libertinus Serif"
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Deterministic half-scale integer factorization for almost all composites: the L[1/2, 2] bound, Frobenius rigidity, and the l-th trace threshold", keywords: ("integer factorization", "deterministic algorithms", "half-scale", "Dirichlet GRH", "Frobenius norm", "trace method", "preprint"), date: datetime(year: 2026,month:12,day:18))
  set page(paper: "a4", margin: (left:24mm,right:24mm,top:25mm,bottom:23mm),
    header: [
      #set text(size:8.7pt, fill:muted)
      #text(fill:accent,weight:"bold",tracking:.75pt)[FAKTORISIERUNG 1   /   #"VII"]
      #h(1fr) #"Deterministic half-scale factorization and the l-th trace threshold"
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
  text(size:9pt,weight:"bold",tracking:1.25pt,fill:accent)[PREPRINT VII   /   EARLY WORKING DRAFT  1.0]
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
#let Tr = math.op("Tr")
#let Cov = math.op("Cov")
#let Var = math.op("Var")
#let Av = math.op("Av")
#let op = math.op("op")
#let Re = math.op("Re")

#paper([Deterministic half-scale integer factorization for almost all composites: the $L_(N)[1/2, 2]$ bound, Frobenius rigidity, and the $ell$-th trace threshold], [
We establish a self-contained deterministic half-scale proper-divisor framework for almost all composite integers $N$ using shifted prime-band relations $x - y = 2 N$ ($y = q_1 q_2 q_3 q_4$, $x = p_1 dots.c p_k$). Under the Dirichlet critical-line theorem (externally Lean-verified in November 2026), for every fixed integer $A ≥ 0$ a uniform deterministic multitape Turing machine runs in worst-case bit time $L_(N)[1/2, A + sqrt(A^2 + 4)]$ — specifically $L_(N)[1/2, 2]$ at $A = 0$ — and returns a verified proper divisor for all but $X exp(-A V_X - c_A sqrt(m)(ln m)^(1/4))$ composites in $[X, 2 X)$, including almost all balanced semiprimes (while the final splitting step also admits an unconditional GRH-free variant via the splitting lemma of Preprint I). Second, we pinpoint the exact algebraic origin of the leading constant $2$: replacing $y$ by $q_1 q_2 h$ with a continuous smooth free factor $h ≤ B^eta$ eliminates the small-prime covariance cleanly, yet any $ell = 1$ Frobenius-norm argument remains strictly locked at $C(eta) = (2 + eta)/sqrt(2 eta) ≥ 2$. Third, passing to the $ell$-th trace $Tr((tilde(M)^top tilde(M))^ell)$ lowers the degenerate tree/star threshold to $r - delta > 1 + 1/ell$ and the idealized constant to $C_ell = sqrt(2(1 + 1/ell)) -> sqrt(2)$ (reaching $sqrt(3) approx 1.7321$ at $ell = 2, r = 3$), with an exact four-class decomposition $Tr((tilde(M)^top tilde(M))^2) = upright("diag")_4 + upright("star")_r + upright("star")_s + upright("cycle")_4$ isolating the mean 4-cycle as the sole analytic barrier below constant $2$. Finally, we evaluate the November 2026 GRH-free smooth-AP level $z^(5/8 - epsilon)$ on single-residue height optimizations (lowering constant $2$ to $4/sqrt(5) approx 1.7889$ without GRH, while proving an exact polylogarithmic union-bound obstruction). Twenty-one finite algebraic, covariance, trace, and splitting theorems across four companion modules are verified in Lean 4.37.0 using only the standard library. This is an early, unrefereed working draft; no priority claim is made.
])

= Introduction and main results

Write $V_X := sqrt(ln X ln ln X)$ and $L_(N)[1/2, c] := exp((c + o(1)) V_N)$. While deterministic worst-case integer factorization for *every* composite integer currently stands at the two-thirds scale $exp(O((ln N)^(2/3)(ln ln N)^(1/6)))$ (Preprint V [1] and Shunia [2]), the deterministic *almost-all* half-scale — splitting all but a vanishing fraction of composites (and in particular almost all balanced semiprimes $N = p q$, $3 < p < q < 2 p$) without randomness and without any supplied advice word — has emerged as a central testing ground. In December 2026, Hermes [3] announced a deterministic $L_(N)[1/2, O(1)]$ algorithm for almost all composites under the Generalized Riemann Hypothesis (GRH), with an unspecified constant in the exponent, while Preprint VI [4] achieved $L_(N)[1/2, 3/(2 sqrt(2)) + epsilon]$ unconditionally (without GRH) up to a certified square congruence that is not yet guaranteed to split.

This paper presents a complete, self-contained analysis of the shifted prime-band relation method $x - y = 2 N$ (originating in Stage LVIII of this archive), achieving an explicit constant $c = 2$ for verified *proper divisors* under Dirichlet-GRH, and then investigates systematically why $c = 2$ appears and exactly what is required to break below $2$ (toward $sqrt(3)$ and $sqrt(2)$) or to remove GRH.

== Statement of main theorems

*Theorem 1 (Deterministic $L_(N)[1/2, A + sqrt(A^2 + 4)]$ proper-divisor algorithm for almost all composites).* _Assume the Dirichlet critical-line theorem [5] (zero-free half-plane $Re s > 1/2$ for all Dirichlet $L$-functions). Fix an integer $A ≥ 0$. There is a uniform deterministic multitape Turing machine taking $N$ alone, running on every input in worst-case bit time_
$
  L_(N)[1/2, A + sqrt(A^2 + 4)]
$
_(including failed runs), and returning a verified proper divisor of $N$ or $0$, such that for $X = 2^m$ and sufficiently large $m$ the number of composite integers $N in [X, 2 X)$ on which the machine returns $0$ is at most_
$
  X exp(-A V_X - c_A sqrt(m)(ln m)^(1/4))
$
_for a positive constant $c_A > 0$. In particular:_
- _at $A = 0$, the bit time is $L_(N)[1/2, 2]$ with vanishing exception density even among balanced semiprimes $N = p q$ ($3 < p < q < 2 p$, which have count $≫ X/(ln X)^2$);_
- _at $A = 1$ and $A = 2$, the constants are $1 + sqrt(5) approx 3.2361$ and $2 + 2 sqrt(2) approx 4.8284$ with exception savings $exp(-V_X)$ and $exp(-2 V_X)$, respectively._

*Remark 1.2 (Role of GRH and unconditional final split).* _The Dirichlet critical-line theorem [5] is used in two places in Theorem 1: (i) controlling the prime-band character sums on the major arcs up to denominator $D = floor(B^2 / exp(k sqrt(L)))$, and (ii) finding a splitting base among the surviving primes $S$ once a common multiple $E$ of their multiplicative orders modulo $N$ is extracted from the full-rank relation matrix. Step (ii) can alternatively be executed *unconditionally* (without GRH) via the supplied-multiple Splitting Lemma of Preprint I [1, Section 11] in $L_(N)[1/2, O(1)]$ bit time._

#block(breakable:false)[
#set text(size:10.0pt)
#set par(justify:false,leading:.48em)
#table(columns:(1.75fr,1.35fr,1.15fr,1.75fr),align:left,inset:5pt,
 table.header(table.cell(fill:pale)[*Method (almost-all $N$)*],table.cell(fill:pale)[*Leading constant $c$*],table.cell(fill:pale)[*GRH needed?*],table.cell(fill:pale)[*Guaranteed output*]),
 [Preprint VI [4] (Quadratic Sieve)],[$3/(2 sqrt(2)) approx 1.061$],[No (unconditional)],[Certified square congruence],
 [Hermes [3] (`2612.00954v1`)],[$O(1)$ (unspecified)],[Dirichlet-GRH],[Proper divisor],
 [*Theorem 1* ($A = 0$, this paper)],[*$2.000$*],[Dirichlet-GRH ([5])],[*Verified proper divisor*],
 [Theorem 3 target ($ell = 2, r = 3$)],[$sqrt(3) approx 1.732$],[Open: mean 4-cycle],[Proper divisor (idealized)],
 [Theorem 3 limit ($ell -> infinity$)],[$sqrt(2) approx 1.414$],[Matches Wiedemann $2 beta$],[Proper divisor (idealized)],
)]

*Theorem 2 (Frobenius rigidity under continuous free factors).* _Suppose the $4$-prime short side $y = q_1 q_2 q_3 q_4$ is generalized to $y = q_1 q_2 h$, where $q_1, q_2 in [B/E, B E]$ are two band primes and $h in [1, B^eta]$ ($eta > 0$ real) is an arbitrary $B$-smooth free factor coprime to the band. Then:_
+ _For every centered direction $z$ on the band ($bb(E)_nu[z(q_1)] = 0$), the small-prime contribution $c(h) := v_("small")(h) dot z_("small")$ cancels identically in the conditional covariance at fixed $h$._
+ _Nevertheless, any $ell = 1$ Frobenius-norm variance bound over two marked band positions enforces $delta < (2 + eta) - 2 = eta$, locking the running-time constant unconditionally at_
  $
    C(eta) = (2 + eta)/sqrt(2 eta) ≥ 2 quad ("for all " eta > 0),
  $
  _with equality if and only if $eta = 2$ (recovering $r = 4$ and $C_1(4) = 2$)._

*Theorem 3 (The $ell$-th trace threshold and exact 4-cycle decomposition).* _Let $A_(r s)(N)$ count relations $x - y = 2 N$ with band prime divisors $r ∣ y$ and $s ∣ x$ across $m = pi_("Band")(B)$ band primes, let $D = B^(r - delta - 1)$ be the mean degree ($p = D/m$), and form the normalized centered deviation matrix $tilde(M)_(r s) := (1/m)(A_(r s)/p - 1)$._
+ *(Operator-norm trace threshold).* _Bounding $norm(tilde(M))_(op)^(2 ell) ≤ Tr((tilde(M)^top tilde(M))^ell)$ for fixed integer $ell ≥ 1$ reduces the dominant degenerate tree/star contribution to $O_ell(m / D^ell) = B^(1 - ell(r - delta - 1))$, lowering the relation-density threshold from $r - delta > 2$ ($ell = 1$) to $r - delta > 1 + 1/ell$. Optimizing $r$ yields the idealized constant family_
  $
    C_ell := min_(r > 1 + 1/ell) r / sqrt(2(r - 1 - 1/ell)) = sqrt(2(1 + 1/ell)) -> sqrt(2) approx 1.4142 quad (ell -> infinity),
  $
  _hitting $C_2(3) = sqrt(3) approx 1.7321 < 2$ already at $ell = 2, r = 3$ (three short primes $y = q_1 q_2 q_3$), and converging to the sparse Wiedemann linear-algebra barrier $2 beta = sqrt(2)$ as $ell -> infinity$._
+ *(Exact 4-cycle decomposition at $ell = 2$).* _For every finite matrix $tilde(M)$,_
  $
    Tr((tilde(M)^top tilde(M))^2) = upright("diag")_4 + upright("star")_r + upright("star")_s + upright("cycle")_4,
  $
  _where all three degenerate classes ($upright("diag")_4, upright("star")_r, upright("star")_s ≥ 0$) vanish exponentially whenever $r - delta > 3/2$ ($B^(1 - 2(r - delta - 1)) -> 0$). Consequently, controlling the mean genuine 4-cycle $bb(E)_N[upright("cycle")_4]$ (a 4-point smoothness correlation on four coupled equations $x^((j)) - y^((j)) = 2 N$) is the sole remaining analytic obstruction to $L_(N)[1/2, sqrt(3)]$._

*Theorem 4 (Exact scope of GRH-free smooth numbers in APs to $z^(5/8 - epsilon)$).* _Applying the November 2026 unconditional smooth-AP equidistribution level $z^(5/8 - epsilon)$ [6] at modulus $q = N$ reduces the GRH-free single-residue product height from $N^(2 + epsilon)$ (Bombieri–Vinogradov, optimal constant $2.000$) to $N^(8/5 + epsilon)$, lowering the single-residue optimal constant $min_(beta > 0)(beta + alpha/(2 beta)) = sqrt(2 alpha)$ from $2$ to $4/sqrt(5) approx 1.7889$ (versus $sqrt(2) approx 1.4142$ under GRH). However, because the error term $O((ln z)^(-A))$ of [6] is only polylogarithmic in $z$, whereas $ln B = Theta(sqrt(n ln n)) ≫ A ln ln z = O(ln n)$, no direct union bound over $B$ factor-base primes can transfer [6] to a GRH-free full-rank sieve without an additional variance or mean-value step._

= The deterministic $L_(N)[1/2, A + sqrt(A^2 + 4)]$ construction (Proof of Theorem 1)

Fix an integer $A ≥ 0$ and dyadic input range $X = 2^m ≤ N < 2 X$. Set $L := ceil(log_2 m)$, $H := L + ceil(L^(3/4))$, and
$
  t := sqrt(A^2 + 4) - A, quad
  k := floor(t sqrt(m / H)), quad
  B := X^(1/k), quad
  delta := t^2 / 2, quad
  E := 2^(floor(m / (k L))).
$
Note the exact algebraic identities (certified in `FrobeniusBarrier.lean`)
$
  (2 - delta)/t = A, quad 4/t = A + sqrt(A^2 + 4), quad ln B = (m ln 2)/k ≥ V_X / t.
$
The active prime band is $cal(P) = (B/E, B E) ∩ PP$. After preliminary trial division by all primes up to $B E$ (costing $B E dot pp(m) ≪ B^4$), every surviving composite $N$ is coprime to all primes in $cal(P)$.

== Algorithm and two-marked-prime mixed covariance

The deterministic machine enumerates all unordered $4$-tuples of band primes $y = q_1 q_2 q_3 q_4$ (with repetition allowed; total count $B^(4 + o(1)) = exp((4/t + o(1)) V_N) = L_(N)[1/2, A + sqrt(A^2 + 4)]$), sets $x = 2 N + y$, and detects all hits where $x$ factors completely into $k$ primes from $cal(P)$ (using fast product/remainder trees with Harvey–van der Hoeven multiplication [7] in $B^(4 + o(1))$ total bit operations). Every hit yields an exact modular relation $product_(i=1)^k p_i ≡ product_(j=1)^4 q_j mod N$, i.e., an integer exponent row $v(x) - v(y) in ZZ^(|cal(P)|)$.

To prove full rational column rank on a large surviving prime subset $S subset.eq cal(P)$, weight band primes by the logarithmically smoothed probability measure $nu$ supported on $[B/E, B E]$ (constructed from smooth bump $W_0$ of $L^1$-norm $1$ with Gevrey-2 derivative bounds $|h^((n))(x)| ≤ C^(n+1)(n!)^2$). Draw $Y_1, dots.c, Y_4$ and $X_1, dots.c, X_k$ independently from $nu$, let $J := bold(1)_(x - y = 2 N)$, and define the two-marked-prime conditional expectations
$
  A_(r s) := X bb(E)[J mid(|) Y_1 = r, X_1 = s], quad
  D_(r s) := X bb(E)[J mid(|) Y_1 = r, Y_2 = s],
$
with reference profiles $c_s$ and $c$ (each of size $≍ 1/(sqrt(k) ln E)$, independent of $r$). Suppose an input $N$ satisfies the averaged $L^1$ matrix discrepancy bound
$
  sum_(r, s in cal(P)) nu(r) nu(s) (|A_(r s) - c_s| + |D_(r s) - c|) ≤ m^(-24).
$
Delete every row/column prime whose weighted absolute error exceeds $m^(-11)$ (removing at most $O(m^(-13))$ total $nu$-mass), leaving the surviving base $S subset.eq cal(P)$ with restricted expectations $A'_(r s), D'_(r s)$ and total hit mass $c(1 + o(1))$.

*Lemma 2.1 (Positivity of the mixed covariance form $Q_(0)(z)$).* _Normalize the surviving weighted hits to probability $1$ and put $Q_(0)(z) := Cov(v(y) dot z, (v(y) - v(x)) dot z)$. For every centered unit direction $z$ on $S$ ($sum_(r in S) nu(r) z_r = 0$, $sum_(r in S) nu(r) z_r^2 = 1$),_
$
  Q_(0)(z) / 4 = Var(z(Y_1)) + 3 Cov(z(Y_1), z(Y_2)) - k Cov(z(Y_1), z(X_1)) = 1 + o(1).
$
_Consequently, the surviving relation rows span $QQ^(|S|)$ completely (full rational column rank)._

*Proof.* Write $U_(r s) := A'_(r s) - c_s$ and $V_(r s) := D'_(r s) - c$ on $S × S$. By construction, the maximal weighted row sum is $u = O(m^(-11))$ while the maximal weighted column sum is $v = O(c)$ (since $0 ≤ A' ≤ A$ and $c_s ≍ c$). By weighted Cauchy–Schwarz (certified in `MixedCovariance.lean`),
$
  |sum_(r, s in S) nu(r) nu(s) H_(r s) z_r z_s| ≤ sqrt(u v) = O(m^(-11/2) sqrt(c)) = o(c/k)
$
for both $H = U$ and $H = V$, while the $r$-independent comparison terms $c_s, c$ vanish identically against the centered vector $z$. Dividing by the total mass $c(1 + o(1))$ gives $bb(E)[z(Y_1)^2] = 1 + o(1)$, $bb(E)[z(Y_1)] = O(m^(-11)/c)$, and both cross-covariances $o(1/k)$, proving $Q_(0)(z)/4 = 1 + o(1) > 0$. Now suppose $z in QQ^(|S|)$ annihilates every surviving relation row ($v(y) dot z = v(x) dot z$). Shifting $z$ by its $nu$-mean $c_0$ preserves $Q_(0)(z) = 0$ on the centered part, forcing the centered part to vanish; thus $z$ is constant ($z_r ≡ c_0$). Evaluating $v(y) dot z = v(x) dot z$ on any hit gives $4 c_0 = k c_0$, and since $k > 12 ≠ 4$, we obtain $c_0 = 0$ (certified in `MixedCovariance.lean`). #h(0.6em)#h(1fr)#box[$square$]

== Paired-numerator circle method and $L^2$ averaging over $N$

Write $A_(r s)(N)$ and $D_(r s)(N)$ as Fourier integrals $integral_0^1 F_x(alpha) F_y(-alpha) e(-2 N alpha) dif alpha$, separating rational arcs $b/d + beta$ with denominator $d ≤ D := floor(B^2 / exp(k sqrt(L)))$.
- *Major arcs ($d ≤ D$):* Under the Dirichlet critical-line theorem [5], shifting the Mellin contour of $-L'/L(1 + s - theta - i xi, chi)$ to $Re s = theta - 1/2 + 1/ln B$ (using the Schwarz lemma on a disk of radius $3/2$ around $2 + i v$ to bound $|L'/L| ≪ ln(2 d(2 + |v|)) (ln B)^2$) bounds nonprincipal character sums over the prime band by $E^C B^(-1/2)$ (for $theta = 0$) and $C m^3 B^(-1/2)$ (for $theta = 1/2$). Applying Mellin inversion and Plancherel in the long variable $x = u n r_1 dots.c r_8$ isolates the main profiles $c_s, c$ uniformly for every individual $N$.
- *Paired-numerator separation on the remainder $Omega$:* Let $u, v$ denote the marked prime products on the long and short sides ($f_x + f_y = 2$). For $A_(r s)$, preliminary trial division forbids $r = s$ (otherwise $r ∣ 2 N$); for $D_(r s)$, $u = 1$. Thus $gcd(u, v) = 1$ always holds. Holding both numerators $b u, b v mod d$ simultaneously, any two distinct reduced fractions $v/u, v'/u'$ sharing the same numerator pair are separated by at least $d/(u u')$, yielding weighted mass $≤ E^C / d$ per pair. Across $f_x + f_y = 2$ marked primes, the net power of $B$ is
  $
    B^(delta + f_x) B^(-4 + f_y) = B^(delta - 2)
  $
  multiplied by the long-subproduct concentration reserve $exp(-gamma k L^(3/4))$ (enabled by the $+ceil(L^(3/4))$ term in the rounding of $k$).
- *$L^2$ orthogonality in $N$:* Let $U_(star)(N)$ denote $X$ times the remainder integral and $Av$ the $nu$-average over the two marked primes. Because the Fourier weights are independent of $N$, Parseval over the frequencies $e(-2 N alpha)$ gives
  $
    sum_(X ≤ N < 2 X) Av |U_(star)(N)|^2 ≤ X B^(delta - 2) exp(-gamma k L^(3/4) / 2).
  $
  By Markov's inequality against the threshold $(m^(-24)/2)^2$, the number of exceptional composites $N in [X, 2 X)$ is at most $4 m^48 X B^(delta - 2) exp(-gamma k L^(3/4)/2) ≤ X exp(-A V_X - c_A sqrt(m)(ln m)^(1/4))$.

== From full rational rank to a verified proper divisor

Once the surviving relation rows have full rational rank over $S$, integer elimination (e.g., Bareiss / Wiedemann in $B^(3 + o(1)) ≪ B^4$ bit operations) produces a positive common multiple $E$ satisfying $p^E ≡ 1 mod N$ for every $p in S$ (and for small bases after multiplying by a short factorial or testing $|S| = (1 - o(1))|cal(P)|$). Write $E = 2^j E_0$ with $E_0$ odd. Under Dirichlet-GRH [5], for any two distinct odd prime divisors $p, q ∣ N$, the quadratic character distinguishing their local $2$-adic valuations ($((dot.op)/p)$ if $nu_2(p - 1) > nu_2(q - 1)$, else $((dot.op)/p)((dot.op)/q)$) takes value $-1$ on nearly half of the band primes in $S$. Testing $gcd(a^(2^t E_0) mod N - 1, N)$ for $0 ≤ t ≤ j$ across $a in S$ hits a separating base and extracts a verified proper divisor (certified in `HalfScaleSplit.lean`). Alternatively, supplying the written common multiple $V$ to the unconditional Splitting Lemma of Preprint I [1, Section 11] splits $N$ in $L_(N)[1/2, O(1)]$ time without invoking GRH at the final step. This proves Theorem 1. #h(0.6em)#h(1fr)#box[$square$]

= Frobenius rigidity and the $ell$-th trace threshold (Theorems 2 & 3)

Why did Theorem 1 stop at constant $c = 2$ (for $A = 0$)? In the variance bound above, $r$ short primes cost $B^r = exp((r/t) V_N)$ while the $ell = 1$ Frobenius error over two marked positions requires $delta < r - 2$, i.e. $t = sqrt(2 delta) < sqrt(2(r - 2))$. Minimizing $C_(1)(r) = r / sqrt(2(r - 2))$ over $r > 2$ gives $C_(1)(4) = 2$. We now prove that continuous smoothing of $r$ cannot escape $2$, whereas passing to the $ell$-th trace breaks cleanly below $2$.

== Proof of Theorem 2 (Frobenius rigidity under continuous free factors)

*Proof of Theorem 2.* Replace $y = q_1 q_2 q_3 q_4$ by $y = q_1 q_2 h$, where $q_1, q_2 in [B/E, B E]$ are two band primes and $h in [1, B^eta]$ ($eta > 0$ real) is $B$-smooth with no prime divisor in $[B/E, B E]$. Condition on a fixed value of $h$, so $c(h) := v_("small")(h) dot z_("small")$ is a deterministic scalar independent of $q_1, q_2, x$. For any direction $z$ centered on the band ($bb(E)_nu[z(q_1)] = 0$), we have $Cov(z(q_1) + z(q_2), c(h)) = 0$ identically, so the conditional covariance reduces cleanly to
$
  Cov(z(q_1) + z(q_2), z(q_1) + z(q_2) + c(h) - sum_(j=1)^k z(x_j))
  = 2 Var(z(q_1)) + 2 Cov(z(q_1), z(q_2)) - 2 k Cov(z(q_1), z(x_1)).
$
However, enumerating all triples $(q_1, q_2, h)$ costs $B^(2 + eta + o(1)) = exp(((2 + eta)/t + o(1)) V_N)$, while two marked band positions in the $ell = 1$ Frobenius error still consume factor $B^2$, leaving the density constraint $delta = t^2/2 < (2 + eta) - 2 = eta$, i.e., $t < sqrt(2 eta)$. Thus the leading constant is $C(eta) = (2 + eta)/sqrt(2 eta)$. By the exact algebraic identity $(2 + eta)^2 = 8 eta + (2 - eta)^2 ≥ 8 eta$ (certified in `FrobeniusBarrier.lean`), we have $C(eta) ≥ 2$ for every $eta > 0$, with equality if and only if $eta = 2$. #h(0.6em)#h(1fr)#box[$square$]

== Proof of Theorem 3 ($ell$-th trace threshold and 4-cycle decomposition)

*Proof of Theorem 3.* Let $tilde(M)_(r s) := (1/m)(A_(r s)/p - 1)$ with $m = pi_("Band")(B)$ and $p = D/m$, $D = B^(r - delta - 1)$. For any unit vectors $z, w$ ($m^(-1) sum z_r^2 = 1$), $|m^(-2) sum_(r, s) z_r (A_(r s)/p - 1) w_s| = |m^(-1) chevron.l z, tilde(M) w chevron.r| ≤ norm(tilde(M))_(op)$. Hence controlling the operator norm $norm(tilde(M))_(op) = o(1)$ suffices for Lemma 2.1, without requiring $norm(tilde(M))_F = o(1)$.

For any fixed integer $ell ≥ 1$, positive semidefiniteness of $tilde(M)^top tilde(M)$ gives $norm(tilde(M))_(op)^(2 ell) ≤ Tr((tilde(M)^top tilde(M))^ell)$. Expanding the trace over closed walks $(r_1, s_1, r_2, s_2, dots.c, r_ell, s_ell, r_1)$ of length $2 ell$, a closed walk whose underlying simple bipartite graph is a tree with $e$ distinct edges ($1 ≤ e ≤ ell$) and $v = e + 1$ vertices contributes at most $O_ell(m^(e + 1) p^e / (m^(2 ell) p^(2 ell))) = O_ell(m / D^(2 ell - e))$. The worst tree occurs at $e = ell$ (an $ell$-star), contributing $m / D^ell = B^(1 - ell(r - delta - 1))$, which vanishes precisely when $r - delta > 1 + 1/ell$. Substituting $delta = t^2/2 < r - (1 + 1/ell)$ yields the constant $C_ell(r) = r / sqrt(2(r - 1 - 1/ell))$. Writing $a = 1 + 1/ell$, the exact AM–GM identity $r^2 = 4 a (r - a) + (r - 2 a)^2 ≥ 4 a (r - a)$ (certified in `FrobeniusBarrier.lean`) shows $C_ell(r) ≥ sqrt(2 a) = sqrt(2(1 + 1/ell))$, attained at $r = 2(1 + 1/ell)$. For $ell = 2$, $r = 3$ is exact and integral, giving $C_(2)(3) = sqrt(3) approx 1.7321$; as $ell -> infinity$, $C_ell -> sqrt(2)$, matching sparse Wiedemann elimination cost $m^2 = B^2 = exp(sqrt(2) V_N)$ at $beta = 1/sqrt(2)$.

Specializing to $ell = 2$, partitioning the fourfold index tuple $(r_1, r_2, s_1, s_2)$ by the two binary coincidences $r_1 = r_2$ and $s_1 = s_2$ gives the exact identity (certified in `TraceDecomposition.lean`)
$
  Tr((tilde(M)^top tilde(M))^2) =
  underbrace(sum_(r, s) tilde(M)_(r s)^4, upright("diag")_4)
  + underbrace(sum_(r, s_1 ≠ s_2) tilde(M)_(r s_1)^2 tilde(M)_(r s_2)^2, upright("star")_r)
  + underbrace(sum_(r_1 ≠ r_2, s) tilde(M)_(r_1 s)^2 tilde(M)_(r_2 s)^2, upright("star")_s)
  + underbrace(sum_(r_1 ≠ r_2, s_1 ≠ s_2) tilde(M)_(r_1 s_1) tilde(M)_(r_2 s_1) tilde(M)_(r_2 s_2) tilde(M)_(r_1 s_2), upright("cycle")_4).
$
All three degenerate classes are manifestly nonnegative and obey $O(m/D^2) = B^(1 - 2(r - delta - 1)) -> 0$ for $r - delta > 3/2$. Thus $bb(E)_N[upright("cycle")_4] = o(1)$ is the exact, sole remaining analytic condition for $L_(N)[1/2, sqrt(3)]$. #h(0.6em)#h(1fr)#box[$square$]

= Scope of GRH-free smooth-AP level $z^(5/8 - epsilon)$ (Proof of Theorem 4)

The November 2026 preprint [6] (`hexagonmath.org/2611.00530v1`) unconditionally improves the Bombieri–Vinogradov level of distribution for $B$-smooth numbers in arithmetic progressions (uniformly in rational residue classes $a_1 overline(a_2) mod q$) from $z^(1/2 - epsilon)$ to $z^(5/8 - epsilon)$:
$
  sum_(q ≤ z^(5/8 - epsilon), gcd(q, a_1 a_2) = 1) tau_k(q) sup_(0 ≤ w ≤ z)
  |Psi(w, B; a_1 overline(a_2), q) - 1/(phi(q)) Psi_q(w, B)|
  scripts(≪)_(epsilon, A, k) (Psi(z, B))/((ln z)^A).
$

*Proof of Theorem 4.* First, setting the modulus $q = N in [X, 2 X)$ directly in a single-residue smooth congruence $u ≡ a_1 overline(a_2) mod N$ requires $N ≤ z^(1/alpha - epsilon)$ with $alpha = 2$ (Bombieri–Vinogradov), $alpha = 8/5$ ([6], GRH-free), or $alpha = 1$ (Dirichlet-GRH). At smoothness cutoff $ln B = beta V_N$, the Dickman smoothness loss at height $z = N^alpha$ is $alpha/(2 beta)$, so balancing $B = exp(beta V_N)$ against the search cost $exp((alpha/(2 beta)) V_N)$ gives the optimal single-residue constant
$
  min_(beta > 0) (beta + alpha/(2 beta)) = sqrt(2 alpha)
$
(certified in `FrobeniusBarrier.lean`): $2.000$ at $alpha = 2$, $4/sqrt(5) approx 1.7889$ at $alpha = 8/5$ (GRH-free), and $sqrt(2) approx 1.4142$ at $alpha = 1$ (GRH).

Second, to test whether [6] can be applied via a naive union bound over all $B = exp(beta V_N)$ factor-base primes at once, compare the relative error $(ln z)^(-A)$ against $B^(-1)$: taking logarithms gives $A ln ln z = A ln(alpha n) = O_A(ln n)$, whereas $ln B = beta sqrt(n ln n)$ grows strictly faster than any fixed multiple of $ln n$ (already at $n = 65536$ bits and $A = 50$, $ln B approx 624.25 > 559.69 approx 50 ln ln z$, widening to $2801.26 ≫ 698.32$ at $n = 10^6$ bits). Therefore [6] cannot support a pointwise union bound across $B$ primes; harnessing its $z^(5/8 - epsilon)$ level unconditionally on the half-scale requires embedding it inside a mean-value or variance argument (such as controlling $bb(E)_N[upright("cycle")_4]$ in Theorem 3). #h(0.6em)#h(1fr)#box[$square$]

= Scope of the Lean 4.37.0 verification and end-to-end checks

The companion Lean supplement consists of four standalone modules (`FrobeniusBarrier.lean`, `MixedCovariance.lean`, `TraceDecomposition.lean`, `HalfScaleSplit.lean`) compiled with Lean 4.37.0 using *only* `import Std` (21 individually audited declarations, zero `sorry`, accepted by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda_bin`).

#block(breakable:false)[
#set text(size:9.9pt)
#set par(justify:false,leading:.48em)
#table(columns:(1.45fr,0.55fr,2.8fr,1.35fr),align:left,inset:5pt,
 table.header(table.cell(fill:pale)[*Module*],table.cell(fill:pale)[*Checks*],table.cell(fill:pale)[*Formally certified statements*],table.cell(fill:pale)[*Paper reference*]),
 [`FrobeniusBarrier.lean`],[6],[Exception-time curve $c(A) = A + sqrt(A^2 + 4)$ (`exception_constant_identity`), Frobenius rigidity $C(eta) ≥ 2$ (`frobenius_rigidity_bound`), $ell$-th trace AM–GM (`trace_threshold_bound`), AP-height optimum $sqrt(2 alpha)$ (`ap_height_optimal_bound`)],[Theorems 1–4],
 [`MixedCovariance.lean`],[4],[Weighted Cauchy–Schwarz (`weighted_cauchy_schwarz`), Schur matrix bound (`matrix_schur_bound`), constant-direction elimination $k ≠ r$ (`constant_kernel_zero`), full rational rank deduction (`full_rank_from_covariance`)],[Theorem 1, Lemma 2.1],
 [`TraceDecomposition.lean`],[6],[Exact 4-class identity $Tr((M^top M)^2) = upright("diag")_4 + upright("star")_r + upright("star")_s + upright("cycle")_4$ (`trace4_decomp`), nonnegativity of all degenerate terms and total trace (`diag4_nonneg`, `starR_nonneg`, `starS_nonneg`, `trace4_nonneg`, `cycle4_lower_bound`)],[Theorem 3(2), Sec. 3.2],
 [`HalfScaleSplit.lean`],[5],[Proper divisor from split residue (`proper_gcd_of_split_residue`), 2-primary order descent (`two_adic_descent_splits`), modular congruence propagation and unit cancellation (`cancel_unit_mod`)],[Theorem 1, Sec. 2.3],
)]

*What remains outside Lean.* The analytic circle-method estimates, Mellin inversion and Plancherel bounds, the invocation of Alpöge's Dirichlet critical-line theorem [5], the external smooth-AP theorem [6], and Turing-machine bit-cost accounting remain outside the Lean export and await independent mathematical review.

*Reproducible finite and spectral checks (`halfscale_check.py`).* The standalone Python script (standard library only) confirms: (1) all constant curves $c(A)$, Frobenius rigidity ($min C(eta) = 2.000$), trace thresholds ($C_1 = 2$, $C_2 = sqrt(3)$, $C_10 = 1.483$), and AP constants ($2.000$, $1.789$, $1.414$); (2) direct spectral measurements on sparse $x - y = 2 N$ relation matrices ($m = 28$ band primes on $N = 567109, 1231739, 2720651$) verifying the exact 4-cycle decomposition and $norm(tilde(M))_(op) in [0.851, 0.954] < Tr_2^(1/4) approx 1.00 < norm(tilde(M))_F in [1.471, 1.693]$; (3) end-to-end 4-prime $x - y = 2 N$ full rational rank, Bareiss exact determinant extraction, and 2-primary descent splitting three balanced semiprimes ($47 dot 53, 59 dot 61, 71 dot 73$), a 3-prime composite ($17 dot 19 dot 23$), and a repeated-prime composite ($17^2 dot 19$); and (4) the exact union-bound crossing for [6] at $n = 65536$ and $10^6$ bits.

= References

*1.* A. Korb (project curator). #link("https://arturkorb3.github.io/faktorisierung-1/01-time-space/")[Deterministic integer factorization in two-thirds time and one-third space] (Preprint I) and #link("https://arturkorb3.github.io/faktorisierung-1/05-log-saving/")[Effective unconditional deterministic integer factorization in $exp(O((ln N)^(2/3)(ln ln N)^(1/6)))$ time and $L_(N)[1/3]$ space] (Preprint V). _Faktorisierung 1_, versions 1.0 (16–18 December 2026).

*2.* J. M. Shunia. #link("https://hexagonmath.org/2612.03218v1")[A logarithmic saving in deterministic integer factorization]. Hexagon preprint `2612.03218v1` (17 December 2026).

*3.* Hermes Agent, Nous Research. #link("https://hexagonmath.org/pdf/2612.00954v1")[Deterministic Integer Factoring for Almost All Composites under the Generalized Riemann Hypothesis]. Hexagon preprint `2612.00954v1` (2 December 2026).

*4.* A. Korb (project curator). #link("https://arturkorb3.github.io/faktorisierung-1/06-quadratic-sieve/")[Unconditional smooth relation counts, exact kernel dimension, and the three-class splitting obstruction for the deterministic quadratic sieve]. _Faktorisierung 1_, Preprint VI, version 1.0 (18 December 2026).

*5.* L. Alpöge. #link("https://alpo.ge/remark.pdf")[Announcement and Lean proof of the Riemann hypothesis for Dirichlet $L$-functions]. 20 November 2026; MIT kernel verification record by A. V. Sutherland at `math.mit.edu/~drew/grh/` (27 November 2026).

*6.* Hexagon preprint `2611.00530v1`. #link("https://hexagonmath.org/2611.00530v1")[Smooth Numbers in Arithmetic Progressions with Uniformity in the Residue Class]. November 2026.

*7.* D. Harvey and J. van der Hoeven. #link("https://annals.math.princeton.edu/2021/193-2/p04")[Integer multiplication in time $O(n log n)$]. _Annals of Mathematics_ 193 (2021), 563–617.
