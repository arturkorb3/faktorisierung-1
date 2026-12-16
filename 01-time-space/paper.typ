// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let sans = "Libertinus Serif"
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Deterministic integer factorization in two-thirds time and one-third space", keywords: ("integer factorization", "number theory", "preprint"), date: datetime(year: 2026,month:12,day:16))
  set page(paper: "a4", margin: (left:24mm,right:24mm,top:25mm,bottom:23mm),
    header: [
      #set text(size:8.7pt, fill:muted)
      #text(fill:accent,weight:"bold",tracking:.75pt)[FAKTORISIERUNG 1   /   #"I"]
      #h(1fr) #"Time and space in deterministic factorization"
      #v(-.35em)#line(length:100%,stroke:.5pt+rgb("#97b6b1"))
    ],
    footer: [
      #line(length:100%,stroke:.45pt+rgb("#a6bbb9"))#v(-.45em)
      #set text(size:8.5pt, fill:muted)
      #link("https://github.com/arturkorb3/faktorisierung-1")[arturkorb3 (Artur Korb) · research preprint] #h(1fr) 16 December 2026  #h(10pt) #text(fill:accent, weight:"bold")[ #context counter(page).display("1 / 1",both:true)]
    ])
  set text(font:"Libertinus Serif", lang:"en",size:11.15pt,fill:ink, hyphenate:true)
  set par(justify:true, leading:.64em,spacing:.72em)
  set heading(numbering:"1.1")
  show heading.where(level:1): set text(13.9pt,weight:"bold",fill:accent)
  show heading.where(level:2): set text(11.9pt,weight:"bold",fill:ink)
  show heading.where(level:3): set text(11.15pt,weight:"bold",fill:ink)
  show heading: set block(above:1.35em,below:.75em,sticky:true)
  show link: set text(fill:accent)
  show math.equation: set text(font:"New Computer Modern Math", size:10.65pt)
  show math.equation.where(block:true): set block(above: .62em, below: .62em)
  show raw: set text(size:.88em)
  set table(stroke:(x:.0pt, y:.45pt + pale),inset:5pt)
  set list(indent:1em,body-indent:.55em,spacing:.55em)
  set enum(indent:1em,body-indent:.55em,spacing:.55em)
  body
}
#let paper(title,abstract) = {
  v(.15em)
  text(size:9pt,weight:"bold",tracking:1.25pt,fill:accent)[PREPRINT   /   WORKING DRAFT  1.0]
  v(.55em)
  block(above:0pt,below:10pt,[
    #set par(justify:false,leading:.4em)
    #text(size:23pt,weight:"bold",hyphenate:false)[#title]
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
#let tag(x) = h(1fr) + text(size:9pt, fill:muted)[(#x)]
#let pp = math.op("poly")
#let ord = math.op("ord")
#let bit = math.op("bits")
#let rank = math.op("rank")
#let lcm = math.op("lcm")
#paper([Deterministic integer factorization in two‑thirds time and one‑third space], [
We propose a deterministic proper-divisor algorithm using $exp(O(n^(2/3)(log n)^(1/3)))$ bit operations and $exp(O(n^(1/3)(log n)^(2/3)))$ work bits on an $n$-bit composite. The construction prescribes two rational values in auxiliary fields. Their ratio isolates a chosen base. A local order test limits the number of costly updates and yields a short, explicitly written multiple of every prime predecessor. We give the analytic estimates for the search, including the effect of conditioning on root rows. The argument uses classical zero-free regions and a large sieve, with a possibly ineffective onset. It is an unrefereed mathematical draft. Only the finite statements identified at the end have a companion Lean proof.
])

= The problem and the proposed bound

Write $n=floor(log_2 N)+1$ and use natural logarithms elsewhere. A proper divisor is an integer $f$ with $1<f<N$ and $f ∣ N$. Costs count bit operations and work bits, including the construction of every parameter. Statements involving a limit are for $N$ tending to infinity. We write
$ L_N[alpha,c] = exp((c+o(1))(ln N)^(alpha)(ln ln N)^(1-alpha)). $
In a bound with $O(1)$ in the second position, one fixed constant in the exponent suffices.

*Theorem 1 (proposed).* There is a uniform deterministic procedure which takes a composite integer $N ≥ 4$ alone and returns a proper divisor, with simultaneous bounds
$ T(N) ≤ L_N[2/3,O(1)], quad S(N) ≤ L_N[1/3,O(1)]. $
Before the final split it either finds a divisor or writes a positive integer $V$ of at most $L_N[1/3,O(1)]$ bits such that $p-1 ∣ V$ for every prime $p ∣ N$. Repeated prime divisors and unequal factor sizes are allowed.

This is a statement about one split. With deterministic polynomial-time primality testing [1] and recursive splitting it gives complete factorization in the same asymptotic classes. A depth-first traversal needs only polynomially many additional bits for the pending inputs, and there are at most $2 n$ nodes.

*Context.* The starting point is the two-field method of Cogentic [2]. The deterministic two-thirds exponent and simultaneous workspace bounds have also been studied in the int-fac project [3]. Brox [4] gives a related supplied-order splitter. We claim no record or priority. The argument below focuses on a quotient construction with prescribed evaluations, an explicit simultaneous-exponent budget and a route to the required uniform estimates using classical inputs. The bounds have very large constants. A finite experiment cannot certify the asymptotic claim.

*Proof map.* Section 2 reduces the problem to prescribed bases. Sections 3 and 4 explain which real span suffices and how to extract an integer certificate from it. Sections 5–9 establish existence of the span for each prescribed call by averaging only over boxes that are exhaustively searched. The last two technical sections give the distribution estimate and the final split. Any subroutine may report failure if a stated check fails. Interleaving ordinary trial division covers all finite initial ranges. We never need to know their endpoint.

== How to read the argument

There are two different certificates in the proof. A *base certificate* asserts one congruence $t^E equiv 1 mod N$. It can be checked by repeated squaring. A *common multiple* gives divisibility by every $p-1$ with $p∣N$ prime. The second assertion concerns unknown primes. Section 2 derives it from a family of checked congruences, using the small tests made before each update. Section 11 uses it without factoring the multiple.

#block(breakable:false)[
#set text(size:10.45pt)
#set par(justify:false,leading:.52em)
#table(columns:(1.25fr,2.4fr,2.3fr),align:left,inset:6pt,
 table.header(table.cell(fill:pale)[*Step*],table.cell(fill:pale)[*Information obtained*],table.cell(fill:pale)[*Where the cost enters*]),
 [§ 2 \ Update],[One exponent controls all small prime bases. A factorial covers each remaining group index.],[The expensive routine runs only $O(d)$ times. The final exponent occupies $exp(O(K))$ bits.],
 [§ 3 \ Search],[Two separate polynomial pairs suffice for one prescribed base.],[At most $M^400$ choices for each pair. A new choice replaces the old one in memory.],
 [§ 4 \ Extraction],[A real span implies an exact modular certificate.],[The matrices have at most $A+1$ columns. The necessary precision has polynomial cost in $A+n$.],
 [§§ 5–10 \ Existence],[A positive fraction of the finite choices gives the required span at fixed input and base.],[No analytic weight or average is computed during the search.],
 [§ 11 \ Split],[A proper divisor follows from the written common multiple.],[The dependence on its bit length is linear in time, with an additional factor of half-scale size.],
)]
The scales $M,A,d,K$ are defined just below. Roughly, the cost of enumeration is exponential in $ln M$, whereas the size of one trial is exponential in $K$. Their ratio on the logarithmic scale grows proportionally to $d$. This separation is why retaining only one trial matters.

Readers interested in the analytic part can start with the estimate at the beginning of Section 7, read its proof in Section 10, and then follow its use in Sections 7–9. The splitting lemma in Section 11 is independent of that estimate. Section 12 explains the limit of the chosen positive moment argument.

= Reducing the problem to prescribed bases

Take the largest even integer $d ≥ 100$ satisfying
$ 10^16 d^3 ceil(log_2 d) ≤ n . $
If none exists, use trial division. Put
$ M=ceil(N^(1/d)), quad A=floor(M^(1/d)), quad B=floor(A^(1/40)), quad Z=floor(M^(1/8)), $
$ L=ln M, quad b=ln B, quad K=d ln d, quad W=d^(100d). $
Rounding to a neighboring even degree has relative cost $1+o(1)$ in the degree rule. Thus $L ∼ 10^16 d^2 ln d$, $L-40d b=o(1)$, $b/K -> 2.5 dot 10^14$, $K=Theta(n^(1/3)(ln n)^(2/3))$ and $L=Theta(n^(2/3)(ln n)^(1/3))$. The search parameters use integer powers, root extraction and comparisons. The real quantities $L,b,K$ serve only in the analysis. The first admissible degree alone requires $7 dot 10^22$ input bits with this deliberately conservative rule.

*Proposition 2 (base routine).* For each integer $t ≤ Z$, $t ≥ 1$, $gcd(t,6)=1$, given the above parameters, one can find a divisor or a positive exponent $E_t$ with $t^(E_t) ≡ 1 mod N$. The time bound is $M^(400+o(1))$, the work space and the output length are $exp(O(K))$. Sections 3–9 and the product estimate below prove this proposition for sufficiently large composite inputs.

== The update rule

Remove even inputs, multiples of three and perfect powers by integer tests. Test all primes through $Z$ as divisors, generating them one at a time, for instance by trial division. This preliminary pass costs at most $Z^(3/2) pp(n)$ time. Start with $E=(N(N-1))^n$. Process the primes $5 ≤ t ≤ Z$. Skip $t$ if $x=t^E mod N$ equals one. Otherwise, in increasing order for $1 ≤ j ≤ Z$, test $gcd(x^j-1,N)$. A proper divisor finishes the algorithm. If this gives no divisor, use Proposition 2, verify the answer by modular powering, and replace $E$ by $E E_t$.

For $p^e ∥ N$ the order of $x$ modulo $p^e$ is coprime to $N(N-1)$, since the initial exponent contains at least $n$ copies of every prime factor of that integer and any local order is below $2^n$. It equals the order $h_p$ modulo $p$, since the reduction kernel is a $p$-group. If all $h_p$ were equal, their common value would divide each $p-1$, hence $N-1$, hence be one. This contradicts $x ≠ 1$. The first nontrivial gcd at $j=min_p h_p$ would therefore split $N$. After an unsuccessful preliminary test every $h_p>Z$.

The order of the class of $t$ modulo the kernel of the old $E$-th power map on $𝔽_p^×$ is $h_p$. Each successful update thus increases the kernel size by a factor exceeding $Z$ on every side. Taking the smallest prime divisor shows that the number of updates is less than $(ln N)/(2 ln Z)=(4+o(1))d$. No list of the exponents is stored.

== A short written multiple

Let $t(v)$ count primes from 5 through $v$. Compute
$ C_0=max_(8 ≤ v ≤ Z, v=2^i) ceil(v/(t(v))), quad J=min{j ≥ 1:Z^j ≥ N}, quad D=2(2 C_0 J)^J. $
Here the maximum runs only over powers of two. By the prime number theorem $C_0=O(ln Z)$ and $J=O(d)$. For any $p ∣ N$, let $j$ be the least exponent with $p ≤ Z^j$. Then $2 ≤ j ≤ J$, $z=(p/2)^(1/j)>sqrt(Z/2)$ and $z ≤ Z$. The greatest power of two $v ≤ z$ gives $t(v)> z/(2 C_0)$. Unordered products of $j$ of these primes with repetition are distinct integers at most $p/2$. Consequently the subgroup generated modulo $p$ has size at least
$ binom(t(v)+j-1,j) ≥ (t(v)^j)/(j!) ≥ p/(2 (2 C_0)^j j!). $
Its index is at most $D$, and $E$ annihilates it. Hence $V=D! E$ annihilates the entire local group. Cyclicity gives $p-1 ∣ V$. Now $ln D=O(K)$ and the bit length of $E$ is $exp(O(K))$, so the factorial and its product with $E$ can be written by elementary arithmetic within $exp(O(K))$ bits and time. The final splitting lemma below takes $exp(o(L))$ time here while retaining this space bound.

= Two rational targets and the search boxes

For $t=1$ the exponent one works. For $t>1$ make the calls $(u,m)=(t,M)$ and $(1,t M)$, separately. In each call seek a certified power of
$ v(u,m)=(u m-1)/m mod N. $
We have $(v(t,M))/(v(1,t M))=t$. The product of two certified exponents suffices. All divisions in congruences use units. Check gcds with $6,u,m,u m-1$, the leading coefficient below, primes in the band $cal(J)=[sqrt(B),B] ∩ ℙ$ and all $m-a$ with $A ≤ a ≤ 2 A$. For sufficiently large $N$ all are positive and smaller than $N$. A failed unit test then gives a divisor.

== Constructing the fields

Put $H_(1)(T)=u T-1$, $H_(2)(T)=T$, $h_1=u$, $h_2=1$. Take the least $c ≥ M^100$ with $c ≡ 1 mod u$ and $c ≡ 3 mod 6$. Then $c=M^100+O(u)$ and $X=c A^d=(1+o(1))M^101$. We construct polynomials
$ f_(i)(T)=F_i^((0))(T)+H_(i)(T) P_(i)(T), quad F_1^((0))(T)=T^d, quad F_2^((0))(T)=1, $
of degree $d$ and leading coefficient $c$, so $P_i$ has degree $d-1$ and leading coefficient $(c-1)/u$ or $c$, respectively. In particular
$ u^d f_(1)(1/u)=1, quad f_(2)(0)=1. $
These identities give primitivity. Prescribe each $f_i$ to be monic irreducible of degree $d$ modulo two and identically one modulo three. Such a binary polynomial exists by finite field theory and can be found by exhaustive tests in $2^(O(d)) pp(n)$ time. Its values at zero and one are one. As $d$ is even and $gcd(u,6)=1$, both prescriptions respect the two special evaluations and the leading coefficients. Division by $H_i$ in each residue field prescribes the lower coefficients of $P_i$ modulo six. Irreducibility over the rationals follows modulo two.

Let $G_i$ be the degree $d$ reference polynomial with leading coefficient $c$ and first root $1/u$ or $0$, respectively. Its other roots are $A j/(4 d+2)$ for $1 ≤ j ≤ d-1$ in the first field and $d ≤ j ≤ 2d-2$ in the second. Round the lower coefficients of
$ (G_1-T^d+u^(-d))/(u T-1), quad G_2/T $
to the nearest permitted integers in their classes modulo six. Denote the resulting polynomials after multiplication by $H_i$ and addition of $F_i^((0))$ by $F_i$.

Find an integer $k_i$ among the integers in $((G_(i)(m))/N,(G_(i)(m))/N+M^2]$ satisfying
$ k_i N ≡ F_(i)(m) mod 6 H_(i)(m), quad p ∣ k_i ⇒ p>d^1006 quad (p " prime"). $
The prescribed class is reduced by the unit checks and the special values. It has $≫ M^(7/8)$ candidates. To see that the small-prime exclusions are possible, put $R_0=d^1006$. Ignore primes dividing the modulus. Truncating inclusion–exclusion at the largest odd order below $100 ln R_0$ gives a lower bound. The density of the full product is at least $1/R_0$ by including all integers between 2 and $R_0$. The tail is at most $sum_(j>100 ln R_0-2)(1+ln R_0)^j/(j!) = o(1/R_0)$ and the total rounding cost is $exp(O((ln d)^2))$. Exhaustion of the candidates is sufficient. There are $O(d L)=O(d^4)$ different prime divisors of $k_i$, so their reciprocal sum is $O(d^(-1002))$.

Write $(k_i N-F_(i)(m))/(6 H_(i)(m))$ in base $m$ up to place $d-2$, allowing a signed unrestricted top digit. It has size $O(1+M^2 m)$ at that place by $N ≤ m^d$ and the coefficient rounding error. Add six times the digit polynomial times $H_i$ to $F_i$ to obtain $g_i$. Thus $g_(i)(m)=k_i N$. The error from the reference on $abs(T) ≤ 3 A$ is $O(1+u M^2 m (3 A)^(d-1))=O(X M^(-95))$.

== The finite search

Enumerate the two independent pairs $(s_i,v_i)$ in
$ 0 ≤ s_i < U_i=floor(X/(6 m h_i A W)), quad 0 ≤ v_i < V_i=floor(U_i/A), $
$ f_(i)(T)=g_(i)(T)+6(T-m)H_(i)(T)(s_i+v_i T). $
This preserves the prescriptions. We have $M^98 ≤ V_i ≤ U_i ≤ M^100$ and $abs(f_(i)(A x)-G_(i)(A x))=O(X/W)$ for $abs(x) ≤ 3$. Reference roots within each field, after division by $A$, are separated by at least $1/(10 d)$. At a displacement $epsilon$ less than half that spacing the remaining factors have product at least $exp(-O(d))$, by multiplying the distances to the neighbors on both sides and using factorials. Choosing $epsilon=(exp(O(d)))/W$ with a sufficiently large absolute constant gives opposite signs at the two ends of each such interval. All roots are real and simple. Both smallest roots are to the right of their special evaluation points, by the positive value there and the even degree. For the unscaled smallest root $alpha_(i,star)$,
$ 0 < H_(i)(alpha_(i,star)) ≤ 1/(c(A/(20 d))^(d-1)), $
by taking the product over all roots. The upper bound is $o(1/u)$, so even these two roots are distinct. All scaled roots lie in $[0,1/2]$. No uniform separation of the two smallest scaled roots from one another will be used.

Mark an integer $a in [A,2 A]$ if $gcd(m-a,k_1 k_2)=1$ and both $f_(i)(a)$ are squarefree positive products of band primes, coprime to $c$ and to one another, with simple roots at $a$ modulo every contributing prime. This is decided by division through the band and modular differentiation.

= How a real span gives an exact power

Here and below the same letters for matrices and functions in different local lemmas are explicitly reintroduced. Write $alpha_i$ for the class of $T$ in $QQ[T]\/(f_i)$, and $alpha_(i j)$ for its real conjugates. For every band prime $r$ not dividing $c$ include a finite row $(i,r,z)$ for every simple root $z$ of $f_i$ modulo $r$ that is neither $m$ nor a root of $H_i$ or of the other polynomial modulo $r$. Include a constant row of ones. The exact matrix $R$ has a column for each marked point $a$ and finite entries $bold(1)_(a ≡ z mod r)$. These cover every prime factor of each marked value. Indeed $a ≡ m mod r$ would force $r ∣ k_i$ and violate the gcd restriction. At a root of $H_i$ the special evaluation is a unit.

Let $cal(L)$ have the same columns and entries $ln abs(a-alpha_(i j))$. Our right-hand sides are $b_R=(1,0,…,0)^⊤$ and $l_(i j)=ln abs(H_(i)(alpha_(i j)))$. Write $I_(j)(a)$ for a finite row, now using $j$ as a row label and $r_j$ for its prime. The two independent norm identities are
$ sum_(j " in field " i) (ln r_j) I_(j)(a) = ln c + sum_(j=1)^d ln abs(a-alpha_(i j)). $
The target satisfies both identities because $product_j abs(H_(i)(alpha_(i j)))=1/c$. This follows by evaluating $f_1$ at $1/u$ and $f_2$ at zero.

*Lemma 3 (extraction).* If the real system $R x=b_R$, $cal(L)x=l$ is consistent, a deterministic algorithm finds a positive exponent for $v(u,m)$ in $exp(O(K))$ time and space. Otherwise it may report failure. The success test at the end uses integer arithmetic.

== The unit calculation

For integers $x,e$ with $R x=e b_R$ the two elements
$ T_i=H_(i)(alpha_i)^(-e) product_a (a-alpha_i)^(x_a) $
are algebraic units. Here are the local details, including the nonmonic case. At a rational prime $r$ not dividing $c$ work in $ZZ_((r))[alpha_i]$, with denominators coprime to $r$. Both $H_(i)(alpha_i)$ are units there by the equations $u^d f_(1)((1+X)/u)$ and $f_(2)(X)$, with constant term one. If $r$ does not divide $f_(i)(a)$, the difference $f_(i)(a)-f_(i)(alpha_i)$ proves invertibility of $a-alpha_i$. Otherwise $f_(i)(a)$ is associated to $r$ by squarefreeness, so the principal ideal generated by $a-alpha_i$ equals the ideal $(r,alpha_i-z)$ with $z=a mod r$. The finite rows cancel these ideals exactly, giving both local inclusions for $T_i$ and its inverse.

For $r ∣ c$, the reciprocal of $H_(i)(alpha_i)$ is integral by reversing its equation. The reciprocal of $a-alpha_i$ is integral by $(X^d f_(i)(a-1/X))/(f_(i)(a))$, monic over the local ring. As $h_i$ is a unit there,
$ (a-alpha_i)/(H_(i)(alpha_i))=((H_(i)(a))/(H_(i)(alpha_i))-1)/h_i,
   quad (H_(i)(alpha_i))/(a-alpha_i)=(H_(i)(a))/(a-alpha_i)-h_i. $
Both expressions are integral. The constant row gives $sum_a x_a=e$, so their powers prove both required integralities. Local integrality at every prime implies global integrality by considering coefficients of the monic minimal polynomial. This proves the assertion.

== Finite precision without a real-rank oracle

Let $s$ be the number of columns. Solve the exact equations first. A nonsingular pivot minor of absolute determinant $D$ gives integer vectors $x_0,x_1,…,x_j$ with $R x_0=D b_R$ and the remaining vectors spanning the real kernel of $R$, by choosing one free coordinate at a time equal to $D$. Entries and $D$ are bounded by $Q_0=(s+1)!$. Drop the smallest-root coordinate in each field by a projection $pi_0$, and put
$ y_0=pi_(0)(cal(L)x_0-D l), quad y_j=pi_0 cal(L)x_j quad (j>0), quad h=2d-2. $
Each omitted coordinate is minus the sum of its block. Consistency means precisely that $y_0$ lies in the span of the other vectors. Every integral combination is a reduced pair of unit logarithms. A nonzero such vector has maximum norm at least $rho=1/(4d)$. Otherwise all full logarithms have magnitude below $1/4$. For each of the two units $T$, all conjugates of $T^2-1$ have absolute value below $exp(1/2)-1<1$. Its integer norm is zero, forcing $T=±1$.

For $j$ independent columns choose their largest absolute row minor of size $j$. Every other coordinate on their span is a linear combination of these coordinates with coefficients of magnitude at most one by row replacement. Their projected lattice has minimum maximum-norm spacing at least $rho/j$. Packing cubes in a fundamental domain bounds that minor from below by $(rho/j)^j ≥ delta=(rho/h)^h$. This applies to the *largest* minor. It also applies when testing membership of $y_0$.

All $y$ coordinates are bounded by $C_1=(s+1)Q_0 bit(4u A)$ for large inputs. Indeed the remaining unscaled roots are between $A/(10d)$ and $A/2$. For a basis $w_i$ of the kernel images write $y_0=sum lambda_i w_i$. A common denominator of the coefficients is at most
$ B_0=ceil((4 h C_1/rho + 4)^h+4 h! (C_1+1)^h/delta). $
For $0≤j≤B_0$ the vectors $j y_0-sum floor(j lambda_i)w_i$ lie in a cube of radius $h C_1$. Two coincide by subdivision into cubes of side $rho/2$, using the integral-combination gap. Subtraction proves the assertion. This counting argument is never run by the algorithm.

Approximate the $y$ entries to $delta/(256 B_0^3 h h!(C_1+1)^h)$. Each minor then changes by at most $delta/(256 B_0^3)$ by telescoping the products. Greedily test independence by comparing the largest approximate minor with $delta/2$, checking at most $2^h$ choices of rows per new column. For the selected basis use its largest approximate minor in Cramer's rule. The true denominator has magnitude at least $delta/2$ and the numerators are bounded by $h! C_1^h$. Thus the quotient error is below $1/(8 B_0^2)$. Continued fractions recover each rational coefficient uniquely. If the span is zero just test $y_0=0$ by the same gap. The common denominator $D'$ now gives $x=D'x_0-sum D' lambda_i x_i$, $e=D'D$, with $R x=e b_R$ and $cal(L)x=e l$. Under consistency both units equal $±1$.

The polynomials, band tests and root brackets require only $pp(n)$ bits per original datum. Bisection in the isolated brackets and the logarithm series after binary scaling give the requested precision in time polynomial in $s+d+n$. In particular the discarded almost coincident roots are never used in this numerical step. On the other brackets the derivative of the logarithm of the special value in scaled coordinates is $O(d)$, and that of the mark logarithm is bounded. An extra $ceil(log_(2)((s+1)Q_0))+O(log(n+2))$ input precision bits suffice. All log precision requirements are polynomial in $s+d+n$ by the displayed formulas. Integer linear systems can use reduced rational elimination, whose intermediate entries are ratios of minors. Since $s≤A+1$, $2^h pp(A+n)=exp(O(K))$. Cap every rational reconstruction by these bounds and reject out-of-range candidates.

Finally clear negative powers in the two identities and specialize $alpha_i$ to $m$ modulo $N$. The map is defined on $ZZ[1/c][alpha_i]$ by the monic relation $f_i/c$, and every factor used as a denominator is a unit at the image. The common product $product_a (a-m)^(x_a)$ is $±H_(i)(m)^e$ in each field evaluation. Thus $v(u,m)^(2e)≡1 mod N$. The procedure verifies this equality even for unsuccessful search boxes. This ends the proof of Lemma 3.

= The density and its second differences

We next prove that the consistency premise of Lemma 3 holds in a positive fraction of the finite box in each call. Every expectation from here through the rank proof keeps $N,u,m$ and the reference polynomials fixed. Only the four perturbations in Section 3 vary. The weights and the orthonormal basis used below will never be computed during the search.

Let $I=[1/2,1]$, $w(t)=(bold(1)_(I)(t))/t$ on the support and zero elsewhere, $dif mu=w(t)dif t$, and
$ psi(y)=sum_(j≥1) (w^(ast j)(y))/(j!) . $
The star denotes ordinary additive convolution. The sum is locally finite. Given a large $y$, define $alpha>0$ by $integral_I exp(alpha t)dif t=y$, and put
$ Lambda=integral_I exp(alpha t)dif mu, quad kappa_j=integral_I t^j exp(alpha t)dif mu. $
Thus $kappa_1=y$, $y/2≤kappa_2≤y$, $kappa_j≤y$ for $j≥1$, and $y≤Lambda≤2y$. By the defining integral $exp(alpha)∼y ln y$, $alpha=ln y+ln ln y+o(1)$ and $Lambda-y=O(y/alpha)$, the last by integrating $2(1-t)exp(alpha t)$.

*Lemma 4.* Uniformly for real $abs(z)≤3$,
$ psi(y) &= (exp(Lambda-alpha y))/(sqrt(2 pi kappa_2)) (1+O(1/y)), \
 exp(-alpha z) (psi(y-z))/(psi(y)) &= 1+ (kappa_3 z)/(2 kappa_2^2) - z^2/(2 kappa_2) + O(y^(-2)). $
In particular $ln psi(y)=-y(ln y+ln ln y-1+o(1))$.

*Proof.* Write $F(xi)=integral_I exp((alpha+i xi)t)dif mu$. At $x>1$ Fourier inversion gives
$ exp(alpha x-Lambda) psi(x)
  =1/(2 pi) integral_RR exp(-i xi x-Lambda)(exp(F(xi))-1-F(xi))dif xi . $
The two subtractions remove the zero- and one-factor terms. Integration by parts gives $F=O_(alpha)(1/(abs(xi)))$, so the remaining transform is integrable. For $abs(xi)≤1$ the exponent loses at least $kappa_2 xi^2/4$ in real part. For $abs(xi)≥1$, integration of $1-cos(xi t)$ over the last interval of length $1/alpha$ gives
$ Lambda - Re F(xi) ≫ y min(1,xi^2/alpha^2), $
since the absolute mean cosine is at most $abs((sin(v))/v)$ with $v=xi/(2 alpha)$. Above $100 alpha$ we have $abs(F)≤2 (exp(alpha))/(abs(xi))≤y/25$. The integrand is then bounded by $exp(-24y/25)abs(F)^2$. Thus in the variable $v=xi sqrt(kappa_2)$ we may keep only $abs(v)≤y^(1/20)$ and drop the two subtractions there, at total error $O(y^(-5))$.

At $x=y-z$ the real integrand in this range is $exp(-v^2/2)$ times
$ 1+(kappa_4 v^4)/(24 kappa_2^2) - 1/2 ((z v)/(sqrt(kappa_2)) - (kappa_3 v^3)/(6 kappa_2^(3/2)))^2 + O((1+abs(v)^12)/y^2). $
Indeed the real exponent after the quartic term has remainder $O(v^6/y^2)$ and the odd phase after its cubic term has remainder $O(abs(v)^5/y^(3/2))$. Expanding the exponential and cosine is uniform on the chosen range. Integration using the Gaussian moments $1,3,15$ of orders $2,4,6$ gives, after multiplication by $sqrt(2 pi kappa_2)$,
$ 1 + kappa_4/(8 kappa_2^2) - (5 kappa_3^2)/(24 kappa_2^3)
          + (kappa_3 z)/(2 kappa_2^2) - z^2/(2 kappa_2)+O(y^(-2)). $
Divide by the result at zero to prove the lemma. #h(1fr) $square$

Distinguishing one factor gives $x psi(x)=integral_(1/2)^1 psi(x-t)dif t$ for $x>1$. Differentiation for $x>2$ and Lemma 4 imply $abs((psi'(x))/(psi(x)))=O(ln x)$ for large $x$. This gives the relative precision needed on short intervals.

== A rank-one loss

Put $y=4040d$ from now on and $Y_(i)(x)=(ln(G_(i)(A x)))/b=y+O(d/b)=y+o(1)$ on $1≤x≤2$. In particular $(f_(i)(A x))/(G_(i)(A x))=1+O(exp(-90K))$. Set $H(t;Y)=(psi(Y-t))/(psi(Y))$, and
$ cal(K)(s,t;Y)=H(s+t;Y)-H(s;Y)H(t;Y) . $
At $Y=Y_(i)(x)$, with $beta=alpha(Y)$ and $alpha=alpha(y)$, $abs(beta-alpha)=o(1)$ because $(dif alpha)/(dif y)=1/kappa_2$. Lemma 4 gives
$ H(t;Y)=exp(beta t)(1+O(1/y)), quad
 cal(K)(s,t;Y)=exp(beta(s+t))(-s t/(kappa_(2)(beta))+O(y^(-2))) . $
For any finite positive measure $lambda$ on $I$ with $integral exp(alpha t)dif lambda≤3y$, define
$ Q_(Y)(g)=integral H(t;Y)g(t)^2 dif lambda(t)
  + integral integral cal(K)(s,t;Y) g(s)g(t)dif lambda(s)dif lambda(t). $
Multiple entries at the same $t$ may carry different coefficients. If $integral t exp(alpha t)g(t)dif lambda=0$, then
$ Q_(Y)(g)≥1/2 integral exp(alpha t)g(t)^2 dif lambda(t). $
Indeed the rank-one term costs the square of $integral t(exp(beta t)-exp(alpha t))g(t)dif lambda$ divided by $kappa_(2)(beta)$. Cauchy–Schwarz bounds this by $o(1)$ times the stated norm squared, and the remaining kernel error costs $O(1/y)$ times that norm squared. The linear functional $integral H(t;Y)g(t)dif lambda$ has squared norm $O(d)$ in the same metric.

= Stable real rows and the comparison matrix

For any list of $r=2d$ distinct scaled roots $rho_i in [0,1/2]$, consider the functions $F(x)=b_0+sum b_i ln(x-rho_i)$ on $[1,2]$. Their derivatives are exactly $P/D$ for $D=product_(i)(x-rho_i)$ and $deg P<r$, by partial fractions. We have
$ norm(F')_infinity ≪ r^3 norm(F)_infinity, quad
  norm(F)_infinity ≪ r^(3/2) norm(F)_2 . $
Indeed on a one-sided interval of length $1/(2r)$ at any $x$, the ratio of denominator values is at most $exp(1)$. The polynomial Markov inequality gives $abs(P'(x))≪r^3 D(x) norm(F')_infinity$, hence $norm(F'')_infinity ≪r^3 norm(F')_infinity$. Integrate on a one-sided interval of length $c_0 r^(-3)$ at a maximum of $abs(F')$ with $c_0$ sufficiently small, then do the same at a maximum of $abs(F)$.

Let $v(x)$ consist of an orthonormal basis for the reference system, starting with the constant one. Duality gives $norm(v(x))_2≪d^(3/2)$ and $norm(v'(x))_2≪d^(9/2)$. When $D$ changes to the actual denominator $D_1$ from the perturbed roots, use
$ U(x)=(D(x) D_(1)(1))/(D_(1)(x) D(1)), quad
    cal(T)F=U(x)F(x)-integral_1^x U'(t)F(t)dif t. $
This invertible map fixes constants and multiplies derivatives by $U$. The logarithmic derivative of $U$ is $O(d (exp(O(d)))/W)$, so the actual transformed basis differs from $v$ uniformly in Euclidean norm by at most $exp(-70K)$. This avoids a lower bound on the separation of the two leftmost roots. Scaling the original logarithms by changing their arguments from $a$ to $a/A$ uses just the constant row.

For each ordinary finite row $j$ in Section 4 put $t_j=(ln(r_j))/b$, $nu_j=exp(alpha t_j)/r_j$. Use the measure $lambda_i=sum_(j " in " i) (delta_(t_j))/r_j$ in field $i$. With probability $1-o(1)$,
$ sum_(j " in " i) nu_j ≤3y quad (i=1,2). $
Indeed each eligible residue gives a linear root condition with unit coefficient of $s_i$ modulo $r_j$, so the expected row count per prime per field is at most one with uniform coordinate residues. It is at most $d$ deterministically. Counts at different primes are independent under uniform residues modulo their product, while the actual box differs by $O(B^2/M^98)$ in total variation for such tests. Partial summation of Mertens' estimate for the reciprocal primes bounds the expected mass by $2y+o(y)$, with endpoint error $O((exp(alpha))/b)$. The variance is $O(d^2 exp(2alpha)(B^(-1/2)+B^2/M^98))=o(1)$ by summing the diagonal bounds and the errors at distinct primes.

Define a comparison form on the real coordinates $z$ and the finite coordinates $g=(g_1,g_2)$ by
$ cal(G)(z,g)=integral_1^2 [sum_(i=1)^2 Q_(Y_(i)(x))(g_i)
 + (z^⊤v(x)+sum_(i=1)^2 integral H(t;Y_(i)(x))g_(i)(t)dif lambda_(i)(t))^2]dif x. $
On any subset of the finite rows impose $sum_(j " in " i) t_j nu_j g_j=0$ separately for both fields. The preceding variance estimate and orthonormality give
$ cal(G)(z,g) ≫ d^(-1)(norm(z)^2+sum_j nu_j g_j^2) . $
In detail, the first two terms control the finite norm, and subtracting the two linear terms in the square controls $norm(z)^2$ at cost $O(d)$. Diagonal finite entries are $O(nu_j)$, distinct finite entries $O(nu_j nu_k)$. In the same field the two-point coefficient before integration is $(H(t_j+t_k;Y_i))/(r_j r_k)$, and across fields it is the product of the one-point coefficients. Diagonal entries include the additional one-point term. These assertions follow by expanding the square.

= The arithmetic comparison at a fixed centre

We use the following distribution estimate, proved in Section 10. Let $cal(S)$ consist of squarefree products of primes in $cal(J)$, with up to two specified primes optionally forbidden. For $M^99 ≤ Y ≤ M^103$, an interval $I subset.eq [Y,2Y]$ of length at least $Y exp(-10^5 K)$, $q≤M^2$, and a reduced class $v mod q$, one has
$ phi(q) sum_(x in I ∩ cal(S), x≡v mod q) 1
 = (integral_I psi((ln z)/b) (dif z)/b) dot (1+O_(F)(d^(-F)+E_(1)(q)+E_(2)(q))) . $
For any fixed $F>0$ the two nonnegative errors are divisor sums $E_(j)(q)=sum_(h ∣ q)e_(j)(h)$ with common weights for *all* the displayed choices. They satisfy
$ e_(1)(h)=0 " unless " 1<h≤B^(1/20), quad sum e_(1)(h) ≤ d^40, $
$ sum_(h≤d^J)e_(1)(h) ≪_(J,D) d^(-D), quad
  e_(2)(h)=0 " unless " B^(1/20)<h≤M^2, quad sum e_(2)(h) ≤ exp(10^7 K) $
for any fixed $J,D>0$. We use $F=1200$. The distinction between small and large conductors matters because divisions by very small smooth-value densities would otherwise absorb the saving.

== Weights and root conditions

For integer $a in [A,2 A]$ define
$ P_(i)(a)=(m-a)H_(i)(a), quad delta_(i a)=(phi(6 P_(i)(a)))/(6 P_(i)(a)),
quad rho_(i)(x)=(psi(Y_(i)(x)))/b . $
Here $P_(i)(a)$ is a step factor, distinct from the polynomial used only in Section 3. Temporarily impose only $gcd(m-a,k_1 k_2)=1$ and both smoothness tests $f_(i)(a) in cal(S)$, without extra excluded primes. Let
$ W_a=(delta_(1 a) delta_(2 a))/(rho_(1)(a/A) rho_(2)(a/A)) $
on these points, zero elsewhere, and let $Z_0=A^(-1) sum_a W_a$. By Lemma 4, $rho_i ≥ exp(-4300 K)$ and $W_a≤exp(8600K)$. Define
$ C_(i)(D,x)=(psi(Y_(i)(x)-(ln D)/b))/(psi(Y_(i)(x))). $
For $1≤D≤B^2$ both this ratio and its derivative in $x$ are bounded by $d^10$, by Lemma 4, its logarithmic derivative bound and $Y_i'=O(d/b)$. The ratio itself is at most $d^5$.

Use $R$ locally for a squarefree product of zero, one or two band primes not dividing $c$. For each prime specify one field and one candidate ordinary root residue. Let $z$ denote the simultaneous residue modulo $R$, and $cal(B)$ the event that the specified finite rows are present. For $R=1$ the class and event impose no condition. For each fixed pattern the event depends only on the four perturbations modulo $R$. At each prime its root condition is one linear equation with unit coefficient of $s_i$. Thus at most $R^3$ residue tuples meet the event, and its probability is at most $2/R$ for large $N$. Condition on such a residue tuple. The four variables now run independently through progressions of step $R$.

Write $D_i$ for the product of primes assigned to field $i$. For a real differentiable function $l$ with $norm(l)_infinity,norm(l')_infinity ≤d^40$, put
$ Z_l = R/A sum_(a ≡ z mod R) l(a/A) W_a, quad
 F_(l)(x)=l(x) C_(1)(D_1,x) C_(2)(D_2,x), quad c_l=integral_1^2 F_(l)(x) dif x . $
The notation $Z_0$ always means the original total mass. Both $F_l$ and its derivative are bounded by $d^60$. In expanding the square of $Z_l-c_l Z_0$ call a position from $Z_l$ bound, and one from $Z_0$ free. For free positions one may drop the classes modulo each $r∣ R$ where a polynomial vanishes or $a≡m$. The conditioned residues determine these classes, and the polynomials have degree $d$ modulo $r$. Their deletion costs $O(d (exp(8600K))/(sqrt(B)))$ in average weight, negligible even after multiplication by the other weight and test functions.

*Lemma 5 (conditional moments).* For each field assignment pattern, with a choice of eligible test function for each row specification independent of the four perturbations,
$ bb(E) sum_(R,z) (bold(1)_(cal(B)))/R abs(Z_l-c_l Z_0)^2 ≪ d^(-600). $
Here $bb(E)$ denotes the mean over the original four-dimensional box. Also
$ bb(E) Z_0=1+o(1), quad bb(E) Z_0^2=Gamma(u,m)+o(1), quad 1≤Gamma(u,m)≤C_0' $
for an absolute $C_0'$. We prove this over the next two sections.

== One and two evaluations

For a bound point put $D_(i)(a)=D_i$, for a retained free point put $D_(i)(a)=1$. Consider the reduced value $(f_(i)(a))/(D_(i)(a))$, forbidding primes in $D_(i)(a)$ in its remaining factorization. As $s_i$ changes by $R$, the step in magnitude is
$ q_(1i)=(6 R P_(i)(a))/(D_(i)(a)). $
The residue class is reduced. Primes of $6(m-a)$ are excluded by the prescriptions and the gcd test, those of $H_(i)(a)$ by the special values, and those of $R/(D_(i)(a))$ by conditioning. No prime dividing $D_(i)(a)$ divides $6 P_(i)(a)$.

For two distinct points $a,a'$ of difference $Delta=abs(a'-a)$, change coordinates in the box by the integer unimodular substitution
$ (s_i,v_i) mapsto (s_i+R(j-a k),v_i+R k). $
The first evaluation changes by $-q_(1i)j$, and the second by
$ -(6 R P_(i)(a'))/(D_(i)(a')) dot (j+(a'-a)k). $
Thus, for fixed $j$, the second step is $q_(2i)=(6 R P_(i)(a') Delta)/(D_(i)(a'))$. Even the undivided moduli $6 R P_(i)(a)$ and $6 R P_(i)(a') Delta$ are $O(B^2 M^(9/8) A^2)<M^2$. Both evaluations after division are in the distribution range with room to spare.

If a new prime divisor $p$ of $Delta$ outside $R$ makes the second class non-reduced, it divides the first original evaluation as well. Given a valid first evaluation, this requires a band prime. Either reducedness rules it out or it excludes a single residue of $j$ modulo $p$. For $p∣R$ that is new in the second step we must have $p∣D_(i)(a')$. The coefficient of $j$ in that second divided value is then a unit modulo $p$, again costing at most one class. The number of band primes in $Delta$ is bounded, so the loss in counting $j$ is $O(B^(-1/2))$ of its possible values, plus endpoint errors.

Here are the boundary details. Scale the two coordinates of the image by $X/(D_(i)(a))$ and $X/(D_(i)(a'))$. The resulting parallelogram has perimeter $O(exp(-100K))$ and area
$ ≍ (36 P_(i)(a) P_(i)(a') Delta U_i V_i)/X^2
  ≍ (exp(-200K) Delta)/A . $
For the conditioned box take half-open intervals in step counts. The area before scaling divided by $q_(1i) q_(2i)$ is exactly the number of grid points in that box, and the relative change from the original lengths after conditioning is $O(R/V_i)$. For $Delta≥ A exp(-30000K)$ tile the image by squares of side $exp(-70000K)$ in scaled coordinates. Boundary squares occupy a relative $O(exp(-39000K))$. Each side has at least $M^90$ lattice steps, and the relative length needed for the distribution estimate is met since the reference values differ from $X$ by at most factors $exp(O(d))$. In each square the first coordinate runs through a progression and the second, for each first value, through a progression with the stated second step. Their counts differ from length divided by step by at most one. These counts also bound the discarded boundary. All errors just described remain negligible after the two inverse densities in a field, together at most $exp(8600K)$. A single evaluation at fixed $v_i$ runs through a segment of length comparable to $(X/(D_(i)(a)))exp(-100K)$ and needs no tiling. The total normalized fraction of pairs omitted for short distance, including the diagonal, is $O(exp(-30000K)+B^2/A)$ even in a prescribed class. This pays for both weights.

Call a point or pair bad of type $j$ if some undivided modulus used in either field has $E_(j)(q)>d^(-1000)$. Every divided step modulus is a divisor of the corresponding undivided modulus. The weights in Section 10 are nonnegative, so $E_(j)(q')≤E_(j)(q)$ whenever $q'∣q$. For all good points the distribution estimate counts first the second coordinate conditional on the first, and then the first. Its density can be evaluated at the reference value shifted by $(ln D_(i)(a))/b$, since the logarithmic derivative costs only $O(ln d)$ and the relative perturbation is $O(exp(-90K))$. In a progression the density acquires the factor $q/(phi(q))$. The weights $delta_(i a)$ cancel the factors at $6 P_(i)(a)$. Those from $R$ cost $1+O(B^(-1/2))$. For the second evaluation each new prime in $Delta$ contributes once in each field in which it was absent in $6 R P_(i)(a')$. The resulting pair multiplier is
$ gamma(a,a')=product_(p ∣ Delta, p ∤ 6 R) (1-1/p)^(-k_(p)(a')), quad
 k_(p)(z)=bold(1)_(z ≢ m)(bold(1)_(u z ≢ 1)+bold(1)_(z ≢ 0)), $
where the product is over primes and the indicators are taken modulo $p$. Thus the single main terms are $F_(l)(a/A)$ or one. The pair main terms are their products times $gamma$, with errors bounded by $O(d^(-1000))$ times the corresponding absolute majorants. On type 1 alone use instead $O(d^160)$ times those majorants by the total mass of $e_1$ and at most four uses of the count. For type 2 use the bound $exp(17200K)$ for the product of weights.

= Averaging the errors and the common pair factor

== Exceptional moduli

Use mass $R/A$ per bound point and $1/A$ per free point, and product masses on pairs. Denote by $beta_i$ the total such mass of the bad points and pairs of type $i$ for the five tests (two single, three paired). For this upper bound retain only the congruence restrictions. We verify
$ sum_(R,z) (d^350 beta_1+exp(20000 K) beta_2)/R^2 ≪ d^(-600). $
The crucial fact is that the same weights work after specification of the four residues. A conductor $h$ divides some $6 R(m-a)H_(i)(a)Delta$, with $Delta$ omitted for a first evaluation and with $a$ denoting the point in that modulus.

Put $H=B^(1/20)$. First take $h≤H^2$ coprime to $R$. Allocate the prime powers of $h'=h/(gcd(h,6))$, splitting exponents if necessary, among $v w x=h'$ with $v∣m-a$, $w∣H_(i)(a)$, $x∣Delta$. For a single evaluation take $x=1$. The first two congruences, when consistent, fix one class modulo $lcm(v,w)$, since $u$ must be a unit modulo $w$ in the first field. Their mass is $O(1/(sqrt(v w))+R/A)$. At fixed $a$ the other point costs $O(1/x+R/A)$. Since $R/A≤B^(-38)$ and the number of ordered allocations is $tau_(3)(h')≪(h')^(1/4)$, the total cost is $O(h^(-1/4))$. Here $tau_j$ counts ordered factorizations into $j$ positive integers. The divisor bound follows by multiplying $binom(j+2,2)≤C_p p^(j/4)$, with $C_p=1$ for large primes.

If $h>H$ is coprime to $R$, either it has a divisor in $(H,H^2]$ or it has a prime divisor above $H$, by multiplying its prime factors up to the first crossing. In the latter case one of three linear factors vanishes modulo this prime, at cost $O(1/H+R/A)$. The resulting bound is $O(H^(-1/4))$. If $gcd(h,R)>1$, use the trivial bound for the points and sum first over classes and $R$. For each given band prime $p$, the sum of $1/R$ over $p∣R$ is $O(1/p)$, since the band reciprocal sum is bounded. An $h≤M^2$ has $O(d)$ band divisors that are prime. This last case, possible only above $H$, therefore costs $O(d/(sqrt(B)))$. In the preceding cases $sum_R 1/R=O(1)$.

Use $d^1000 E_i$ to dominate each badness indicator. Splitting the small conductors at $d^20000$, Section 10 gives
$ sum_h e_(1)(h) h^(-1/4) &≪ d^(-4000)+d^(40-5000), \
   sum_h e_(2)(h)(H^(-1/4)+d/(sqrt(B)))&≪exp(10^7 K-b/80). $
These inequalities prove the required bound with room to spare. No centre or fixed choice of $u$ was averaged out.

== Cancellation in the centred moment

For $p>3$ write $beta_(p)(z)=(1-1/p)^(-k_(p)(z))-1$, so $0≤beta_p≤4/p$. The expansion of $gamma$ in squarefree divisors $h$ of $Delta$ coprime to $6 R$ has terms $product_(p∣h) beta_(p)(a')$. Thus for nonzero differences $gamma≤(1+ln A)^4≤d^17$, by summing $(tau_(4)(h))/h$ through $A$. In averaging the main terms we can restore the deleted points. For a prime divisor of $k_1 k_2$ in $R$ the prescribed bound class already avoids $m$ and the free point can be handled without a class constraint. For all other primes the normalized cost per prime is at most $O(1/p+R/A)$. The combined cost is $O(d^(-1002)+d^4 R/A)$. The additional free deletions cost $O(d/(sqrt(B)))$. The short pairs have the small proportion already estimated, and restoring bad pairs is paid for by the exceptional-modulus bound.

Truncate at $h≤d^3000$. At each fixed common residue modulo $h$, a normalized sum of either test function $F_l$ or one is its integral divided by $h$, with error $O(d^60 R/A)$ by the Chinese remainder theorem and the derivative bound. Thus the product of the sums, summed over that common residue with its weight, yields the product of the integrals times
$ product_(p ∣ h) (p^(-2) sum_(z mod p) beta_(p)(z)). $
Errors including any diagonal in this truncation are at most a fixed power of $d$ times $R/A$. For larger $h$, fix one point. The other costs $O(1/h+R/A)$ and the weight is at most $(tau_(4)(h))/h$. Thus the remaining cost before test functions is
$ O(d^(-1500) zeta(3/2)^4+(R/A)(1+ln A)^4). $
The absolutely convergent Euler series has the same tail bound without the second term. Restoring missing factors at primes of $R$ costs $O(1/B)$. The common multiplier is therefore
$ Gamma(u,m)=product_(p>3) (1+p^(-2) sum_(z mod p) beta_(p)(z)), quad 1≤Gamma≤product_(p>3)(1+4/p^2)<infinity , $
with products over primes. It may depend on the fixed data.

The first moments have main terms $c_l,1$, and the three pair moments have main terms $Gamma c_l^2,Gamma c_l,Gamma$. In the conditional second moment the terms cancel exactly. The absolute test multipliers including centring cost at most $O(d^120)$, the pair multiplier at most $d^17$ and the type 1 losses at most $O(d^160)$. The resulting conditional mean square is at most
$ O(d^(-600)+d^350 beta_1 + exp(20000 K) beta_2). $
Multiplying by the probability at most $2/R$ of the row event and by the additional $1/R$ in Lemma 5 proves its bound. For $R=1$ the same arithmetic gives the two asserted moments of $Z_0$. #h(1fr) $square$

= Obtaining the real span

For the points with positive weight use first the reference vectors $v$ and the finite row indicators. The empirical Gram matrix is the sum of their outer products with weights $W_a/A$. Delete the columns failing any final marking rule. Denote the matrix after those deletions by $cal(A)$ and the discrepancy from $Z_0 cal(G)$ by $Delta$. In particular $Z_0$ is kept at its value *before* deletions. Use $nu_j=1$ on real coordinates.

*Lemma 6.* With probability $1-o(1)$ the following two bounds hold, also after replacing the real basis by the transformed actual one:
$ sum_(j " finite") abs(Delta_(j j)) ≤ d^(-15), quad
       sum'_(j,k) abs(Delta_(j k))^2/(nu_j nu_k) ≤ d^(-16). $
The prime on the sum removes only finite diagonal entries.

*Proof.* First work before the final deletions. For two distinct finite row primes use $R=r_j r_k$ in Lemma 5, and for a mixed entry use $R=r_j$ and a real basis function. For two real entries use $R=1$ and the product of the functions. The empirical entries are $Z_l/R$ and their comparisons $(Z_0 c_l)/R$. For a finite diagonal take $R=r_j$, $l=1$, up to the additional comparison term $O(Z_0 nu_j^2)$. Distinct ordinary rows at the same prime have zero empirical entry, because the classes are disjoint by the root conditions. Their comparison costs $O(Z_0 nu_j nu_k)$. In the normalized squares these exceptions cost $O(d^c Z_0^2/(sqrt(B)))$ for some fixed exponent $c$, since there are at most $2d$ rows at a prime and $nu_j≪d ln(d)/r_j$. Use $nu_j≥1/r_j$ in the other terms. The two powers of $R$ in the denominator of the squared discrepancy lose only one to the normalization. Thus Lemma 5 bounds the expectation of the primed sum plus $sum_(j " finite") abs(Delta_(j j))^2/nu_j$ by $O(d^(-590))$, including $O(d^2)$ real test pairs.

At primes dividing $c$ the polynomial is still nonzero by the special prescription. There are $O(d)$ such band primes, so deleting their columns costs at most $O(d^2 (exp(8600K))/(sqrt(B)))$ in total mass. At another band prime $r$, a root at an eligible $a$ requires $r∤6 P_(i)(a)$. The determinant of the affine map from $(s_i,v_i)$ to the value and derivative at $a$ modulo $r$ is $36 P_(i)(a)^2$. Repeated roots and shared roots thus have probability $O(1/r^2)$, using independence of the fields and the actual lengths of the box sides. The expected total mass loss is $O((exp(8600K))/(sqrt(B)))$ for these cases.

For precision about the effect on matrices, each deleted entry between different finite primes is at most $O((exp(8600K))/(r_j r_k))$ by counting one residue class modulo their product, valid since $A$ is much larger. The finite diagonal costs the same with a single prime. Each real position in a mixed or real entry introduces only a polynomial factor in $d$ instead of a prime denominator. Thus a normalized squared change is at most $exp(8600K) d^(O(1))$ times the sum of the absolute contributions to that entry. Summed over entries this latter sum is at most a polynomial in $d$ times the deleted mass, since each column uses $O(d)$ finite rows by its band factorization. The expected squared error is still $O(d^(-590))$.

With probability $1-o(1)$ the two weighted squared errors sum to at most $d^(-100)$, the mass conditions of Section 6 hold and $Z_0≤d$ by Lemma 5. Cauchy gives finite diagonal absolute error $O(d^(-50)sqrt(d))$. If $a_j$ denotes the observed finite diagonal, then $sum a_j^2/nu_j=O(d^3)$ from the comparison bound. Replacing the real basis changes a mixed entry by $O(exp(-70K)a_j)$ and real entries by at most $d^(O(1))exp(-70K)$. This proves Lemma 6. #h(1fr) $square$

== Removing exceptional rows at small cost

By Lemma 5 and Cauchy–Schwarz, $Z_0≥1/2$ with probability bounded below by an absolute positive constant. Fix a box point satisfying this and the high probability conclusions just established. Normalize empirical weights by $Z_0$, writing $cal(A)'=(cal(A))/Z_0$. Mark every finite row whose diagonal error relative to $cal(G)$ exceeds $d^(-2)nu_j$. Their total $nu$-mass $s_0$ is at most $2d^(-13)$. Grow the set $S$ one row at a time whenever the columns already incident to $S$ have normalized mass greater than $d^(-3)nu_j$ on an unmarked row $j$. For $s=sum_(j in S) nu_j$ the sum of off-diagonal entries within $S$ gives
$ d^(-3)(s-s_0) ≤ sum_(j,k in S, j ≠ k) cal(A)'_(j k)
              ≤ C_2 s^2+2 d^(-8)s . $
Each newly marked row has a previous partner in the counted columns. The upper bound follows from the comparison entries and the primed error norm. As long as $s≤d^(-4)$ this forces $s≤2s_0$. No step adds more than $o(d^(-100))$, so this range is never left.

Remove $S$ and every incident column. The total normalized column loss is at most the sum of the marked diagonals, $O(d^(-13))$. On the remaining coefficients the matrix error before column loss has norm at most $d^(-2)+2d^(-8)$ relative to the metric of Section 6. Each column has $O(d)$ finite incidences and real squared norm $O(d^3)$. By Cauchy its aggregate removal costs at most
$ O(d^(-10))norm(z)^2+O(d^(-2))sum_j nu_j g_j^2, $
using the stopping rule on each remaining finite row. This is smaller than the $1/d$ comparison gap. Thus the retained system has rank at least its row count minus two. Undo the invertible real basis change. Both exact norm equations remain independent because all real rows, including the two separate blocks of logarithms, were kept. The rank is therefore exactly the number of retained rows minus two. The target satisfies both equations. Every removed row was an ordinary finite row, where the target is zero. Retained columns vanish in these rows by construction. Extending by zero on the removed columns proves consistency for the entire known matrix. None of the row deletions is an algorithmic requirement.

There are at most $M^400$ box points per call. Enumerate them and use Lemma 3 on each until success. All preprocessing, including testing the candidates for $k_i$, costs at most $M^(2+o(1))$ time and $exp(O(K))$ space. Since $K=o(L)$ this establishes Proposition 2 subject only to the distribution estimate proved next. The calls are separate and use the same $M$.

= Distribution in intervals and reduced classes

We prove the distribution estimate used in Section 7. The main point is to charge the errors to conductors *before* the interval, the residue class and the excluded primes have been selected. In this section $L=ln M$, $b=ln B$, $K=d ln d$, and the conditions from Section 2 give, for all sufficiently large $d$,
$
   L=40 d b+o(1), quad 10^13 K ≤ b ≤ 10^18 K .
$
Write $cal(J)$ for the primes in $[sqrt(B),B]$, and $cal(J)'$ for this set with at most two deletions. Let $cal(S)$ be the set of squarefree products from $cal(J)'$. For $M^99 ≤ Y ≤ M^103$, let $I subset.eq [Y,2Y]$ have length $lambda Y$ with $lambda ≥ exp(-10^5 K)$. Either endpoint convention is allowed. Set
$
   P_I = integral_I psi((ln x)/b) (dif x)/b,
   quad z=(ln Y)/b, quad H=B^(1/20).
$
Here $psi$ is the convolution density from Section 5. Throughout the interval $3950d < (ln x)/b < 4130d$ with a margin greater than two. Lemma 4 gives
$
    (psi((ln x)/b))/b ≥ exp(-4300 K), quad P_I/Y ≥ exp(-104300 K).
$
We shall construct $e_(1)(h)$ on $1<h≤H$ and $e_(2)(h)$ on $H<h≤M^2$, extended by zero elsewhere. With $E_(i)(q)=sum_(h ∣ q)e_(i)(h)$ we need
$
  phi(q) sum_(x in I ∩ cal(S), x≡v mod q) 1
       = P_I (1+O_(F)(d^(-F)+E_(1)(q)+E_(2)(q)))                      #h(1em) "(D1)"
$
for every fixed $F>0$, all $q≤M^2$ and $gcd(v,q)=1$, with the common weight bounds of Section 7.

== Ordered products and conductor separation

Let $cal(K)$ be the integers $3500d≤k≤10000d$, and put $P_(d)(X)=sum_(k in cal(K)) X^k/(k!)$. All products of primes in the band lying in $[Y/2,3Y]$ have length in $cal(K)$, since their logarithms are between $(k b)/2$ and $k b$. For a character $chi$ modulo $q$ set
$
 T_chi = sum_(k in cal(K)) 1/(k!) sum_(p_1,...,p_k in cal(J)') 
           bold(1)_(I)(p_1 dots p_k) chi(p_1 dots p_k).
$
A product with multiplicities $m_p$ has weight $1\/(product_p (m_p !))$, at most one, and exactly one if squarefree. In a reduced class, a repeated factor $p$ must be coprime to $q$. At most $(2 Y)/(q p^2)+1$ integers in the class are divisible by $p^2$. Multiplying by $phi(q)$ and summing bounds the error by $O(Y B^(-1/2)+q B)=O(Y B^(-1/2))$. Character orthogonality therefore replaces the left side of (D1) by
$
               sum_(chi mod q) overline(chi(v)) T_chi
$
up to this error. Each character has a unique primitive inducing character, and each primitive character of conductor $h∣ q$ has one lift to this modulus. We count the trivial character at conductor one. A star on a character sum will indicate primitive characters only.

We use the following form of the multiplicative large sieve [6, Theorem 2]. For coefficients supported on an arbitrary interval of at most $U$ consecutive integers and any $Q≥1$,
$
   sum_(h≤Q) sum_(chi mod h)^ast
        abs(sum_m a_m chi(m))^2
       ≪ (U+Q^2)sum_m abs(a_m)^2.                                #h(1em) "(D2)"
$
The weight $h/(phi(h))≥1$ in the usual statement has been dropped. The interval can start anywhere. This is important in the second use of (D2).

== Large conductors

Write $cal(I)={ln(x/Y):x in I}$. Use the convention $hat(G)(t)=integral_RR G(v)exp(-i t v)dif v$. Fix a nonnegative smooth function $kappa$ supported on $[-1,1]$ of integral one, and write $kappa_(eta)(v)=eta^(-1)kappa(v/eta)$ for its rescaling. First take $eta=M^(-10)$ and
$
   G=(exp(v)bold(1)_(cal(I))(v)) ast kappa_eta, quad
   V(t)=(1+abs(t))^(-1)(1+eta abs(t))^(-2).
$
The truncated exponential has Fourier transform $O((1+abs(t))^(-1))$ by direct integration. Two integrations by parts for the smooth factor give $abs(hat(G)(t))≪V(t)$ and $integral_RR V(t)dif t≪L$. Replace the indicator at an integer $m$ by $(Y/m)G(ln(m/Y))$. The error is $O(eta)$ except within $O(Y eta)$ of either endpoint, where it is bounded. Both terms vanish outside $[Y/2,3Y]$. The error per character is $O(Y eta+1)$ by the weight bound above. This costs $O(Y M^(-8))$ even after summing over the characters modulo $q$.

Let $xi$ be the primitive character inducing $chi$, and put
$
    D_(xi)(t)=sum_(p in cal(J)) xi(p)p^(-1+i t), quad
    theta=(164d+2)B^(-1/2).
$
The sum $D'_(chi)(t)$ over $cal(J)'$ with $chi$ in place of $xi$ differs by at most $theta$, since at most $(4 L)/b≤164d$ primes in the band divide $q$. Fourier inversion gives the smoothed sum as
$
    Y/(2pi) integral_RR hat(G)(t) Y^(-i t) P_(d)(D'_(chi)(t)) dif t .
$
By Mertens' estimate for the sum of prime reciprocals, $abs(D_(xi)(t))≤2$ for large $d$. In the binomial expansion of $(D'_(chi)(t))^k$ about $D_(xi)(t)$, terms with more than $k/2$ factors of the difference cost together at most $4^k exp(-(b k)/6)≤M^(-13)$ before division by $k!$. Indeed $theta≤exp(-b/3)$ and $b≥L/(41d)$. These terms together with the smoothing error cost $O(Y M^(-1))$ after summation and integration.

For $H<h≤M^2$ define
$
  e(h)=sum_(xi mod h)^ast integral_RR V(t)
      sum_(k in cal(K)) sum_(0≤j≤k/2)
          (theta^j)/(j!) (abs(D_(xi)(t))^(k-j))/((k-j)!) dif t.
$
The total contribution of characters of conductor greater than $H$ is bounded by $O(Y(M^(-1)+sum_(h∣q, h>H)e(h)))$. These are absolute bounds. No cancellation between the phases of different character lifts is being assumed.

For a fixed $k,j$ in this sum let $a=floor((k-j)/2)$ and $a'=k-j-a$. Then $a,a'≥874d$ and
$
    abs(D_(xi)(t))^(k-j)/((k-j)!) ≤
       abs((D_(xi)(t)^a)/(a!)) abs((D_(xi)(t)^(a'))/(a'!)).
$
In $D_(xi)(t)^a\/a!$ the coefficient of $xi(m)m^(-1+i t)$ lies in $[0,1]$ by unique factorization. The support is contained in $[exp(a b/2),exp(a b)] subset.eq [M^10,M^260]$, and likewise for $a'$. Split it into $O(L)$ dyadic intervals $[Z,2Z)$ with $Z≥M^10/2$. For one such interval (D2) gives a squared norm over all primitive characters of conductor at most $M^2$ bounded by
$
                O((Z+M^4) sum_(Z≤m<2Z) m^(-2))=O(1).
$
Thus the whole norm is $O(L)$ by the triangle inequality. Cauchy–Schwarz bounds the sum of the products of the two absolute values by $O(L^2)$ uniformly in $t$. Integration, $sum_j theta^j\/(j!)≤exp(theta)$ and the number of lengths give $sum_h e(h)≪d L^3$. Consequently
$
     e_(2)(h)=exp(110000 K)e(h) quad (H<h≤M^2)
$
has total mass at most $exp(10^7 K)$. The lower bound on $P_I/Y$ makes this sufficient for the large-conductor part of (D1). Both $Y M^(-1)$ and the repeated-prime error are $O_(F)(P_I d^(-F))$ for every fixed $F$.

== A uniform prime estimate at polynomial conductors

For each integer $3950d≤j≤4130d$, let $alpha=alpha_j$ satisfy $integral_(1/2)^1 exp(alpha y)dif y=j$, and put
$
    sigma=1-alpha/b, quad
    Lambda_j=integral_(1/2)^1 exp(alpha y) (dif y)/y, quad T=B^(1/3).
$
By Section 5, $alpha=ln d+O(ln ln d)$, $exp(alpha)≪d^2$, and $j≤Lambda_j≤2j$. Define
$
   S_(xi,j)(t)=sum_(p in cal(J)) xi(p) p^(-sigma+i t), quad
   Z_(j)(t)=integral_(1/2)^1 exp((alpha+i b t)y)(dif y)/y .
$
For every fixed $J,D>0$, all primitive characters $xi$ of conductor $h≤d^J$ and $abs(t)≤T$, we have
$
               S_(xi,j)(t)=bold(1)_(h=1) Z_(j)(t)+O_(D,J)(d^(-D)).
                                                                    #h(1em) "(D3)"
$
Here and below the notation $xi$ includes the character of conductor one. We give the analytic argument because partial summation applied to an untwisted prime estimate over this full frequency range would lose a factor depending on $T$.

Write $L_xi$ for the Dirichlet function, with $L_1=zeta$, and $Lambda_("vM")$ for the von Mangoldt function. For a half-integer $sqrt(B) ≤ x ≤ B$ apply truncated Perron inversion [7] to $-(L'_(xi)(s-i t))/(L_(xi)(s-i t))$ on $Re s=1+1/b$ up to height $B^4$. The error is $O(x b^2/B^4)$. Indeed, with $c=1+1/b$, the absolute error is bounded by a constant times
$
           sum_(m≥2) (ln m) (x/m)^c /(B^4 abs(ln(x/m))).
$
Outside $(x/2,2x)$ sum the absolutely convergent series, using $x^c≤e x$. Inside use $abs(ln(x/m))≫(abs(x-m))/x$ and the harmonic sum over half-integer distances.

For large $d$ the functions in question have no zeros in $Re s≥1-2 b^(-3/4)$, $abs(Im s)≤3 B^4$. At heights at least ten, Khale [5, Theorem 1.1] gives a zero-free width bounded below by an absolute positive constant times
$
   (ln h + (ln abs(Im s))^(2/3)(ln ln abs(Im s))^(1/3))^(-1)
$
for $h≥3$. For the zeta function use [5, (1.1)]. Here $ln h=O_(J)(ln b)$ and $b^(2/3)(ln b)^(1/3)=o(b^(3/4))$. For smaller heights use the classical zero-free region with a possible real exceptional zero and Siegel's estimate [7]. With $epsilon=1/(4J+4)$ a possible zero $beta$ satisfies $1-beta≫_epsilon h^(-epsilon)≫d^(-1/4)$. This is where a threshold can be ineffective. No nonprincipal primitive character has conductor two.

Move the line to $Re s=1-b^(-3/4)$. On the three new edges the logarithmic derivative is $O(b^3)$. In detail, the local partial fraction formula [7], with the pole separated for conductor one, has error $O(ln(2h(3+abs(Im s-t))))$ and at most that order of magnitude of zeros within one unit of the shifted height. On the new edges each such zero and the possible pole are at distance at least $b^(-3/4)$. The enlarged height range above includes the unit margin. Integrating with the factor $x^s/s$ costs $O(x b^4 exp(-b^(1/4)/2))$ on the new vertical edge and $O(x b^3/B^4)$ on the horizontal edges. The pole at $1+i t$ for conductor one contributes the main term. Extending to arbitrary real endpoints by the neighboring half-integers costs $O(b)$, also allowing a unit enlargement of the initial range. We obtain
$
    sum_(m≤x) Lambda_("vM")(m)xi(m)m^(i t)
        = bold(1)_(h=1) x^(1+i t)/(1+i t)
            +O_(J)(x b^4 exp(-b^(1/4)/2)).
$
The prime powers of exponent at least two cost $O(sqrt(x)b^2)$. Partial summation against $x^(-sigma)\/ln x$ now proves (D3), since $B^(1-sigma)=exp(alpha)$ is polynomial in $d$ and the integral of the main term is $Z_(j)(t)$ by $x=B^y$. A possible endpoint prime changes the result by $O((exp(alpha))/(sqrt(B)))$.

== Smoothing on the scale of the main term

Return to the original, unsmoothed $T_chi$ for $h≤H$. Choose $j$ nearest to $z$ and use the above $alpha,sigma,Lambda_j$. For $x in I$, Lemma 4 at $j$ with displacement $j-(ln x)/b$ yields
$
    psi((ln x)/b) asymp d^(-1/2) exp(Lambda_j-alpha z), quad
    (Y^sigma lambda)/P_I ≪ b sqrt(d) exp(-Lambda_j).              #h(1em) "(D4)"
$
In the exponent we retained $z$, since $alpha abs(j-z)$ need not be bounded. Replacing $(ln x)/b$ there by $z$ costs a bounded factor because $abs(ln(x/Y))≤ln 2$ and $alpha/b=o(1)$.

Take a new smoothing width $eta=B^(-1/8)$, put $g=bold(1)_(cal(I)) ast kappa_eta$ and use $G(v)=exp(sigma v)g(v)$. The indicator replacement by $g(ln(m/Y))$ costs $O(Y eta+1)$ per character. Over even $O(H^2)$ characters this is $O_(F)(P_I d^(-F))$ since $H^2 eta=B^(-1/40)$ and $b≥10^13 K$. The same replacement in the main integral is negligible by Lemma 4 or (D4) on the slightly enlarged interval. For every $t$,
$
          abs(hat(G)(t)) ≪ lambda min(1,(eta abs(t))^(-8)).
$
Indeed $G$ is the convolution of the two factors each multiplied by the same exponential. The first has integral norm $O(lambda)$, and eight integrations by parts apply to the second after scaling.

Let $S'_(chi,j)$ be $S_(xi,j)$ after deleting the optional exclusions and the primes dividing $q$. The absolute difference is at most $epsilon_0=d^5 B^(-1/2)$ by the count of deleted primes and $exp(alpha)≪d^2$. The new smoothed sum equals
$
    Y^sigma/(2pi) integral_RR
       hat(G)(t)Y^(-i t) P_(d)(S'_(chi,j)(t)) dif t .              #h(1em) "(D5)"
$
For the principal character, replacing $S'_(chi,j)$ by $Z_j$ yields exactly the smoothed main integral. Indeed, expand the powers and use Fourier inversion in the sum of the variables $b y_i$. The exponential factors then combine to $exp(b sum_i y_i)$, as $b sigma+alpha=b$. The length sum has density $psi$ in $sum_i y_i$ on the relevant support. The change $x=exp(b sum_i y_i)$ gives $g(ln(x/Y))psi((ln x)/b)dif x/b$.

By (D3) at $t=0$ for the principal character, all relevant prime sums have absolute value at most $Lambda_j+o(1)$ for every real frequency. Also $abs(Z_(j)(t))≤Lambda_j$. Thus the tails $abs(t)>T$ in (D5), including the continuous main term, after division by $P_I$ and summation over the small conductors, cost
$
      O(b sqrt(d) H^2 eta^(-8) T^(-7))=O(exp(-b)).
$

== Integrated sieve and common weights

We still need a saving on integration over the long central range. For each of the above $j$,
$
   sum_(h≤H) sum_(xi mod h)^ast integral_(-T)^T
              abs(S_(xi,j)(t))^2 dif t ≪ exp(2 alpha_j)b^2 .     #h(1em) "(D6)"
$
To prove this, split the prime range into $O(b)$ dyadic intervals $[Z,2Z)$ with $Z≥(sqrt(B))/2$. For the coefficients $a_m=m^(-sigma)$ at primes in one such block and zero elsewhere, Plancherel bounds the corresponding integral for a single character by
$
   O(1) T^2 integral_RR
     abs(sum_(v≤ln m≤v+1/T) a_m xi(m))^2 dif v .
$
The Fourier transform of an interval of length $1/T$ has absolute value $≫1/T$ on $[-T,T]$. For fixed $v$ the nonzero terms are in an integer interval of length $O(Z/T+1)$. Apply (D2) and integrate in $v$, where each integer occurs on a set of length $1/T$. The result for one block, summed over characters, is
$
         ≪(Z+T H^2)sum_m abs(a_m)^2 ≪ exp(2 alpha_j),
$
since $T H^2=B^(13/30)=o(sqrt(B))$ and $abs(a_m)≤(exp(alpha_j))/Z$. Cauchy–Schwarz over the blocks proves (D6). Plancherel in the integral defining $Z_j$ likewise gives $integral_RR abs(Z_(j)(t))^2 dif t≪(exp(2 alpha_j))/b$.

For $1<h≤H$ define
$
  e_(1)(h)=d^4 sum_(3950d≤j≤4130d) exp(-Lambda_j)
          sum_(xi mod h)^ast integral_(-T)^T
             P_(d)(abs(S_(xi,j)(t))+epsilon_0) dif t.
$
The factor $d^4$ covers $b sqrt(d)$ in (D4). The nonnegative integrand covers every lift to every permitted $q$ and every deletion. The sum over $j$ covers every position of the original interval. For $0≤x≤Lambda_j+1$ we have $P_(d)(x)≤x^2 exp(x)$. By (D6) and $T H^2 epsilon_0^2=o(1)$,
$
      sum_h e_(1)(h) ≪ d^5 (b^2 max_j exp(2 alpha_j)+1) ≤ d^40 .
$
For $1<h≤d^J$ with any fixed $J>0$, (D3) bounds the argument of $P_d$ by $o(1)$ uniformly on this integration range. Thus the same calculation retains a factor $exp(-Lambda_j+o(1))$, proving $sum_(h≤d^J)e_(1)(h)≪_(J,D)d^(-D)$ for every fixed $D>0$.

Finally take $h=1$ and abbreviate $S=S'_(chi,j)(t)$ and $Z=Z_(j)(t)$. The minimum degree exceeds two. With $m=max(abs(S),abs(Z))$ we have $sum_(k≥3) m^(k-1)/((k-1)!)≤m^2 exp(m)$. Telescoping the powers therefore gives
$
     abs(P_(d)(S)-P_(d)(Z)) ≤ abs(S-Z)(abs(S)+abs(Z))^2 exp(Lambda_j+1).
$
The first factor is $O_(D)(d^(-D))$ for every fixed $D$ by (D3) and the deletion bound. The square integrates to a polynomial in $d$ by (D6) and the analogous continuous bound. The exponential cancels against (D4). Taking $D$ sufficiently large in terms of $F$ leaves relative error $O_(F)(d^(-F))$. Combining the principal, small nonprincipal and large-conductor estimates proves (D1), with a single pair of nonnegative weight functions independent of $q,v,Y,I$ and the optional deletions. #h(1fr) $square$


= Splitting from a multiple of all prime predecessors

*Splitting lemma.* Given an $n$-bit composite integer $N$ and a positive $s$-bit integer $V$ satisfying $p-1 ∣ V$ for every prime $p ∣ N$, a deterministic algorithm finds a proper divisor of $N$ in
$
    (s+1)exp(O(sqrt(n log(2n)))) quad "bit operations and" quad
                        O(s+n^(O(1))) quad "work bits".
$
No factorization of $V$ or restriction on the sizes or multiplicities of the primes dividing $N$ is needed.

This is the supplied-exponent problem of Cogentic [2, Theorem 1.2]. The use of a sparse family of quadratic fields for the improved exponential scale follows Brox [4]. We give the argument in the form needed here, including the cost of regenerating the search data. The fields below use two radicands at a time, and only the compatibility proof uses triples. None of the estimates requires a zero-free region.

== The modular search

All notation in this section is local. Put
$
 k=ceil(100 sqrt(n ceil(log_(2)(2n)))), quad J=2^k, quad Y=J^2,
 quad D=2 J^8, quad H=J^1000, quad T=H^1000 .
$
Deal with even integers and perfect powers first. It suffices to try integer roots of degrees from two to $n$ and check the powers. Perform trial division through $min(T,floor(sqrt(N)))$. In the remaining case $N$ has at least two distinct prime factors and every prime factor exceeds $T$.

Write $N V=2^h R$ with $R$ odd. This product is a multiple of the order of the unit group modulo each exact prime power $p^e$ dividing $N$. A test of $a$ first computes $gcd(a,N)$, returning a proper divisor if one is found and skipping a zero residue. For a unit, test the gcd with $N$ after subtracting one from each term of
$
            a^R, quad a^(2R), quad dots.c, quad a^(2^min(h,n) R)
                   mod N .                                      quad ("S1")
$
Indeed the two-adic valuation of any local order is less than $n$. The reduction kernel from $p^e$ to $p$ has odd order. Distinct local two-adic order valuations would therefore give a proper divisor. On failure each tested unit has the same two-adic order valuation at every prime factor, and the algorithm knows the order of $a^R$ from the first simultaneous one in (S1).

Fix two distinct primes dividing $N$ for the proof only. If the two predecessors have equal two-adic valuation, let $chi$ be the product of their Legendre characters. Otherwise let $chi$ be the Legendre character for the prime whose predecessor has larger valuation. The conductor $Q$ is the product of the selected primes or the single selected prime, respectively, and $T < Q ≤ N$. This is a fixed primitive quadratic character. A nonresidue has full two-primary order in the local cyclic group, whereas a square does not. Thus failure forces $chi(a)=1$ on every tested unit.

Test $-1$ and all positive integers through $H^10$. Use the first $2J+2$ odd primes up to $Y$, which exist for sufficiently large $n$ by the prime number theorem. Write $b_ell=ell^R mod N$. Choose the smallest prime $g$ on this list maximizing the order $2^t$ of $b_g$. Locally each $b_ell$ belongs to the subgroup generated by $b_g$, by cyclicity. To determine the exponent $e_ell$ simultaneously, suppose the first $u< t$ low bits give $e'$. Then
$
                 (b_ell b_g^(-e'))^(2^(t-1-u))
$
has value $±1$ on every prime power. Different signs give a proper divisor by a gcd. Otherwise the common sign gives the next bit. For $t=0$ take all exponents zero. Under failure this determines $b_ell=b_g^(e_ell)$ modulo $N$.

Make disjoint pairs of primes having the same exponent parity. At most two primes remain unmatched. For the first $J$ completed pairs let $d_i$ be the product and $2u_i$ the sum of exponents. Since $(d_i g^(-2u_i))^R≡1 mod N$, we can compute
$
      s_i=(d_i g^(-2u_i))^((R+1)/2) g^(u_i) mod N,
          quad s_i^2≡d_i mod N .
$
The $d_i$ are positive, squarefree, pairwise coprime and at most $J^4$.

For each $i< j$ test all residues $(a+b s_i s_j)/2 mod N$ with integer $|a|,|b|≤H^10$. Here and below $i< j$ means distinct indices in increasing order. The real quadratic field $K_(i j)=QQ(sqrt(d_i d_j))$ has an evaluation of its ring of integers modulo $N$ given by $sqrt(d_i d_j) mapsto s_i s_j$, since two is invertible. This induces evaluation modulo $Q$. Every nonzero algebraic integer with embeddings bounded by $H^4$ occurs in the search. Indeed it has the form $(a+b sqrt(d_i d_j))/2$ with both coefficients bounded by $2H^4$. Its nonzero norm has magnitude at most $H^8< T$, so its image is a unit. From now on assume failure of the entire search.

== Signs on ideals and compatibility for triples

Write $cal(N)$ for ideal norm and $upright(N)$ for the signed field norm. For an integral nonzero ideal $frak(a)$ of $K_(i j)$ of norm $a$ coprime to $Q$, choose $0≠alpha in frak(a)$ with both embeddings at most $H sqrt(a)$ in absolute value. Minkowski's theorem gives such a choice since the ideal lattice has covolume $a sqrt(Delta)$ for the field discriminant $Delta≤4d_i d_j≤4D$. The integer $(abs(upright(N) alpha))/a$ lies in $[1,H^2]$. It follows that the evaluation of $alpha$ is a unit modulo $Q$, so put $xi_(i j)(frak(a))=chi(alpha)$ using this evaluation.

For another choice $beta$, the element $(alpha overline(beta))/a$ is integral because $frak(a)overline(frak(a))=(a)$. Its embeddings are bounded by $H^2$. Both this element and $(upright(N)beta)/a$ have character value one by the search. Their ratio is $alpha/beta$, proving independence of the choice. Likewise the product of short elements for two ideals has embeddings bounded by $H^2$ times the square root of the product norm. Explicitly, for $alpha in frak(a)$ and $beta in frak(b)$ chosen this way, compare with $gamma$ chosen for $frak(a)frak(b)$ of norm $a b$. The element $(alpha beta overline(gamma))/(a b)$ is integral with embeddings bounded by $H^3$. The rational unit modulo $Q$ given by $(upright(N) gamma)/(a b)$ has absolute value at most $H^2$. Both have character value one, and their quotient is $(alpha beta)/gamma$. Thus $xi_(i j)$ is multiplicative. On rational principal ideals $(r)$ coprime to $Q$ it is $chi(r)$ by choosing $r$. Every prime ideal above a rational prime $r≤Y$ has norm at most $r^2$, hence its short element has embeddings at most $H r≤H^2$. All such prime ideals have positive sign.

For three distinct indices $i,j,l$ suppose an odd prime $r$ does not divide $d_i d_j d_l Q$ and the three Legendre symbols of $d_i,d_j,d_l$ at $r$ are equal. Set $x=d_i d_j$, $y=d_j d_l$. Their square classes are independent. In $F=QQ(sqrt(x),sqrt(y))$ the order with basis $1,sqrt(x),sqrt(y),sqrt(x y)$ has embedding determinant of absolute value $16 x y$. Its index in the ring of integers is supported on divisors of $2d_i d_j d_l$. The two defining quadratic polynomials split simply modulo $r$, so $r$ splits completely in $F$. The three evaluations modulo $Q$ extend to a common evaluation on the integers of $F$. On this order use $s_i s_j$ and $s_j s_l$ for the two generators and then invert the index, which is coprime to $Q$. The third root has the required value because their product divided by $d_j$ gives $s_i s_l$ modulo $Q$.

Take a prime ideal of $F$ above $r$ and the three primes $frak(p)_(u v)$ below it in the quadratic subfields. A nonzero $beta$ in the first ideal can be chosen with its four embeddings $O(D^2 r^(1/4))$, by the same determinant bound and Minkowski. Its three relative norms $beta_(u v)$ belong to the corresponding $frak(p)_(u v)$, with embeddings $O(D^4 sqrt(r))≤H sqrt(r)$ for large $n$. The product of these relative norms is $beta^2 upright(N)_(F \/ QQ)(beta)$, by multiplying the three conjugate pairs. The integer $(abs(upright(N)_(F \/ QQ)(beta)))/r$ is positive and $O(D^8)≤H$. In particular $beta$ evaluates to a unit modulo $Q$. Taking characters gives
$
 xi_(i j)(frak(p)_(i j)) xi_(j l)(frak(p)_(j l))
 xi_(i l)(frak(p)_(i l))=chi(r).                              quad ("S2")
$
For $chi(r)=1$ either prime of each split pair gives the same sign, since their product is the principal ideal $(r)$.



== A positive matrix for each ideal norm

For positive $a$ coprime to $2Q$ let $b_(i j)(a)$ for $i≠j$ be the sum of $xi_(i j)$ over integral ideals of norm $a$ in $K_(i j)$. It is multiplicative and bounded in absolute value by the divisor function $tau(a)$ by prime ideal factorization. On the diagonal put the same multiplicative function everywhere, with value $sum_(l=0)^e chi(r)^l$ at $r^e$. All entries at one are one. Write $B(a)=(b_(i j)(a))$ and let $E$ be the all-ones matrix. We claim that $B(a)$ is positive semidefinite and that $B(a)-E$ is positive semidefinite whenever all prime divisors of $a$ are at most $Y$.

Consider first $r$ coprime to $2Q product_i d_i$ and put $lambda_i=(d_i/r)$ in Legendre notation. Split primes correspond to equal signs. Let $P=(E+lambda lambda^top)/2$ be the same-sign indicator matrix.

+ If $chi(r)=1$ and $e$ is even, $B(r^e)=E+e P$. The $e+1$ ideals at a split prime all have positive sign in even degree. At an inert prime only $(r)^(e/2)$ occurs.
+ If $chi(r)=1$ and $e$ is odd, the two sign classes give separate blocks. Each block equals $(e+1) eta eta^top$ for some sign vector $eta$. Indeed (S2) gives triangle products one, so one may fix a reference vertex and use the signs of its incident pairs, with reference sign one. Blocks of size at most two satisfy the same statement directly. For $r≤Y$ every prime ideal sign is positive, giving $B(r^e)-E=((e-1)/2)E+((e+1)/2)lambda lambda^top$.
+ If $chi(r)=-1$, necessarily $r>Y$. In the split case the two prime signs are opposite, giving zero for odd $e$ and one for even $e$. In the inert case an even $e$ gives $(-1)^(e/2)$. Thus the matrix is zero, $E$, or $lambda lambda^top$.

An odd prime dividing any $d_i$ divides precisely one of them and is at most $Y$. It is ramified in every field involving $i$. There is just one ideal of norm $r^e$ in each such field and its sign is positive. In $B(r^e)-E$ the corresponding row and column are therefore zero except for the diagonal entry $e$. On the other indices the unramified argument applies. This proves the claims on prime powers, including primes dividing the radicands. Entrywise products preserve positive semidefiniteness by tensoring Gram vectors. For small primes expand each factor as $E$ plus a positive semidefinite matrix. Multiplicativity proves both claims in general. In particular
$
     sum_(1≤i,j≤J) b_(i j)(a) ≥ J^2 bold(1)_(a " is " Y"-smooth").      quad ("S3")
$

== Cancellation in a single quadratic field

Take a fixed smooth nonnegative function $W$ supported in $(1/2,3)$ and equal to one on $[1,2]$. Fix $i≠j$ and abbreviate their field by $K$, its discriminant by $Delta$, and the embedding into two real coordinates by $sigma$. The estimate we need, uniform for $Q^0.70 ≤ X ≤ Q^0.80$, is
$
 abs(sum_(gcd(a,2Q)=1) b_(i j)(a)W(a/X))
 ≪ sqrt(Q) H^50 + X ln(2X)(D^2/H+1/T).                       quad ("S4")
$
Take a smooth nonnegative function $G$ of integral one supported on a compact subset of $(-1,1)^2$. For any integral ideal $frak(a)≠0$ of norm $a$,
$
 frac(sqrt(Delta),H^2)
      sum_(0≠alpha in frak(a)) G((sigma alpha)/(H sqrt(a)))
              =1+O(D^2/H).                                   quad ("S5")
$
To see this, divide the ideal lattice by $sqrt(a)$. The new covolume is $sqrt(Delta)$ and the shortest vector has length at least one, since each nonzero element norm is divisible by $a$. A shortest vector is primitive and has length $O(Delta^(1/4))$ by Minkowski. Complete it to a basis and reduce the parallel component of the second vector modulo the first. Its transverse component has length at most $sqrt(Delta)$ by the covolume. After further division by $H$ a fundamental cell therefore has diameter $O((sqrt(Delta))/H)$. Bounded first derivatives and the bounded total area of cells touching the support give the Riemann sum estimate. Omitting zero costs $O((sqrt(Delta))/H^2)$.

Insert (S5) into the sum on the left of (S4) before taking absolute values. All terms with nonzero weight have the required short embeddings, so use $chi(alpha)$ for the ideal sign. Drop the coprimality condition with $Q$, keeping the oddness condition and the character evaluated on elements, with zero permitted. There are at most $tau(a)$ ideals of norm $a$. Thus the error from both steps is
$
                 O(X ln(2X)(D^2/H+1/T)).
$
Indeed $sum_(a≤3X) tau(a)≪X ln(2X)$ by counting divisor pairs. Each of the at most two primes $p∣Q$ exceeds $T$ and satisfies $tau(p m)≤2tau(m)$, and (S5) also bounds the unsigned inserted weights.

Now set $frak(b)=(alpha)/(frak(a))$, an integral ideal of norm $b=abs(upright(N)alpha)/a≤H^2$. Conversely an integral $frak(b)$ and $0≠alpha in frak(b)$ recover the integral $frak(a)=(alpha)/(frak(b))$. Up to the preceding error, the sum is
$
 frac(sqrt(Delta),H^2)
 sum_(cal(N)frak(b)=b≤H^2)
 sum_(0≠alpha in frak(b))^prime
 chi(alpha) W(abs(upright(N)alpha)/(b X))
 G(frac(sigma alpha,H sqrt(abs(upright(N)alpha)/b))).          quad ("S6")
$
The prime on the inner sum restricts $abs(upright(N)alpha)/b$ to odd integers. There are $O(H^2 ln(2H))$ outer ideals.

== Poisson summation with an explicit conductor margin

Write $alpha=x+y theta$ in the integral basis with $theta=sqrt(d_i d_j)$ or $(1+sqrt(d_i d_j))/2$. Then $chi(alpha)=chi(x+t y)$ for the evaluation $t$ of $theta$ modulo $Q$. For fixed $frak(b)$ membership and the parity of the norm divided by $b$ depend only on $(x,y)$ modulo $m=2b$. Indeed $b cal(O)_K$ is contained in $frak(b)$ and the norm is an integral quadratic form. Split into at most $m^2$ classes $(x,y)=h+m j$, $j in ZZ^2$. The multiplier $m≤2H^2$ is coprime to $Q$.

Let $F(j)$ be the product of the two smooth factors for one such class, extended by zero where the norm vanishes. We use the Fourier transform with phase $exp(-2pi upright(i) j dot.op xi)$. Uniformly,
$
                  abs(hat(F)(xi)) ≪ X H^30 (1+sqrt(X) |xi|)^(-6).
$
Indeed set $j=sqrt(X) u$, $z=sigma alpha/(sqrt(X))$ and $w=(abs(z_1 z_2))/b$. The rescaled function is $W(w)G(z/(H sqrt(w)))$, supported where $1/2≤w≤3$ and $|z|≪H$. Its support in $u$ lies in a disk of radius $O(H)$ because the inverse embedding matrix in the chosen basis is absolutely bounded. The derivative of the affine $z$ is $O(H^3)$, using $m≤2H^2$ and $|sigma theta|≪sqrt(D)$. The first two derivatives of $w$ on the support are $O(H^4)$ and $O(H^6)$, and higher derivatives vanish locally. The chain rule gives a bound $O_(r)(H^(4r))$ through order $r=6$, since $w$ stays bounded away from zero there. Integration by parts six times in a largest frequency coordinate, together with the trivial integral bound, gives the estimate.

The complete character sum on $j$ modulo $Q$ at frequency $(l_1,l_2)$ vanishes unless $l_2≡t l_1 mod Q$, by translation in direction $(-t,1)$. In the remaining case its magnitude is at most $Q sqrt(Q)$ by the primitive Gauss sum, after summing along that direction. Translation by $h$ and multiplication by the unit $m$ preserve the bound. Poisson summation on the residue classes modulo $Q$ bounds the contribution of the chosen class by a constant times
$
 frac(X H^30,sqrt(Q))
 sum_(l_2≡t l_1 " mod " Q) (1+sqrt(X) |l|/Q)^(-6).
$
For a nonzero frequency difference $(a_1,a_2)$ the nonzero integer $upright(N)(a_2-a_1 theta)$ is divisible by $Q$, and its magnitude is $O(D(a_1^2+a_2^2))$. Hence the points are separated by a constant times $sqrt(Q/D)$. Disk packing gives $O(1+D R^2/Q)$ points in radius $R$. Summing first through radius $Q/sqrt(X)$ and then over dyadic annuli gives $O(1+D Q/X)$ for the weighted sum. Since $X≤Q$ the class contributes $O(sqrt(Q) H^32)$. There are $O(H^4)$ classes per ideal and $O(H^2 ln(2H))$ outer ideals by summing the divisor bound. With the prefactor $(sqrt(Delta))/H^2$ in (S6) the total is $O(sqrt(Q) H^36 sqrt(D) ln(2H))$, within (S4).





== The lower bound and the cost of regeneration

Set $u=floor((3 ln Q)/(4 ln Y))$. For large $n$ we have $1≤u≤n/(2k)$. The products of $u$ distinct primes in $(Y/2,Y]$ are odd and coprime to $Q$. By the prime number theorem and unique factorization there are at least $(c Y/(u ln Y))^u$ such products for an absolute $c>0$. They lie between $(Y/2)^u$ and $Y^u$. Cover this range by at most $u+1$ dyadic intervals $[X,2X]$. Their lower endpoints may be taken between $Q^0.70$ and $Q^0.80$, since
$
 u ln Y > (3/4)ln Q-ln Y, quad
 (ln Y)/(ln Q) ≤ 2/10^6, quad
 u ln 2 ≤ frac(3 ln Q ln 2,4 ln Y).
$
One interval contains at least
$
         X/(u+1) (c/(u ln Y))^u ≥ X J^(-1/10)
$
products. For the last inequality, $u ln Y≤n$ and
$
 log_(2)(u+1)+u log_(2)((u ln Y)/c)
 ≤ O(log n)+n/(2k)(log_2 n+O(1)) < k/10
$
by our choice of $k$ for large $n$.

Multiply (S3) by $W(a/X)$ and sum over the allowed $a$. The selected products contribute with weight one and all remaining matrix sums are nonnegative. Divide by $J^2$. The diagonal costs $O((X ln(2X))/J)$ and the off-diagonal entries satisfy (S4). Hence
$
 X J^(-1/10) ≪ J^(-1)X ln(2X)+sqrt(Q) H^50
              +X ln(2X)(D^2/H+1/T).
$
All three terms are $o(X J^(-1/10))$. In particular $sqrt(Q) H^50/X ≤ Q^(-0.20)H^50≤H^(-150)$, $D^2/H=4J^(-984)$ and $ln(2X)=O(n)=J^(o(1))$. This contradicts failure.

The computations of ideals, signs on ideals, and matrices served only in the proof. To implement the modular search, form $N V$ in $O((s+1)n)$ bit operations by school multiplication. Exponentiation by its odd part takes $(s+1)n^(O(1))$ bit operations, reading the exponent bits sequentially. There are at most $n$ subsequent squarings. The bitwise exponent comparisons in the cyclic subgroups use only polynomially many operations on $O(n)$-bit numbers.

Generate the prime list in increasing order by trial division, selecting $g$ in one pass. In a second pass retain at most one unmatched prime and its computed exponent for each parity. Pair on arrival and count completions. For every $i< j$ repeat that pass, keeping only the data of the two indicated pairs. The fixed order and the tie rule regenerate precisely the same radicands. Run the coefficient tests with two counters. Each pass, the number of passes, the trial division and all coefficient loops cost at most a fixed power of $J,Y,H,T$ times $(s+1)n^(O(1))$ in total. The counters have polynomial bit length in $n$ and the only long integer storage is $O(s+n)$ bits. If the short prime list cannot be filled or the search ends without splitting, finish by ordinary trial division. The proof confines this fallback to bounded $n$ on promised inputs. This gives both asserted bounds, uniformly in the length of the supplied multiple. #h(1fr) $square$





= Conclusion and the cost of the positive moment argument

Apply the splitting lemma to $V$ from Section 2. With $s=bit(V)≤exp(O(K))$, its space is $exp(O(K))$ and its time is $exp(o(L))$, since $sqrt(n ln(2n))=o(L)$. The update procedure makes $O(d)$ calls to Proposition 2 and a possible final call giving a divisor. The loops are sequential and use no array indexed by all those box points. Their combined bit time is $M^(400+o(1))$. All unsuccessful branches have the same size limits and a reported factor is tested by division. The simultaneous bounds of Theorem 1 follow. The proof uses the classical distribution estimate with its possibly ineffective onset only to analyze the algorithm.

== A restriction on this parameter strategy

There is a simple reason that increasing the degree alone has a cost. Suppose two normalized heights satisfy $Y_i≥(alpha_i-o(1))d$ with $alpha_i>0$, and the arithmetic weights $delta_i=(phi(q_i))/q_i$ have $ln q_i≤d^(O(1))$. Since $w$ has integral $ln 2$ and supremum two, its $k$-fold convolution has supremum at most $2(ln 2)^(k-1)$ and upper support endpoint $k$. Thus $psi(y)≤4/(ceil(y)!)$ for $y≥2$. Also
$ delta_i^(-1)≤zeta(2) sum_(m∣q_i) 1/m ≤ zeta(2)(1+ln q_i). $
Every positive term of $Z_0$ therefore contributes at least $exp((alpha_1+alpha_2-o(1))K)/A$, say $z_*$, to the normalized total. The pointwise inequality $Z_0^2≥z_* Z_0$ implies
$ ln A≥(alpha_1+alpha_2-o(1))d ln d $
whenever $bb(E)Z_0>0$ and $(bb(E)Z_0^2)/(bb(E)Z_0)≤exp(o(K))$. Here the ratio is that of the second moment to the first. With our scales, $alpha_1=alpha_2=4040$ and $ln A≤(ln M)/d$, hence
$ ln N ≥ (8080-o(1))d^3 ln d . $
If one also traverses at least $M^c$ positions for some fixed $c>0$, just that traversal already requires $exp(Omega((ln N)^(2/3)(ln ln N)^(1/3)))$ steps in this regime. This is a restriction on the chosen weight normalization, scales and traversal. It gives no general lower bound for integer factorization.

== Scope of the Lean checks

The proof above is a proposed mathematical argument. The four-dimensional conditional count, the transfer to a sufficiently large real span, the uniform analytic estimates, the field arithmetic, and the final character-sum argument require separate mathematical review. No formal certification of the complexity claim is asserted.

The companion files use Lean 4.37 and its standard library. In #raw("Quotient.lean"), #raw("TwoQuotients.prescribedPower") and #raw("TwoQuotients.fromSquares") prove the modular combination in Section 3, given the two certified comparisons and an inverse certificate. In #raw("Index.lean"), #raw("ShortIndex.kernel_divides") and #raw("ShortIndex.update_bound") prove the local arithmetic and the bound $Z^(2k)<N$ after $k$ updates given the local orders and test outcomes. The theorem #raw("ShortIndex.short_multiple") proves factorial saturation given the subgroup size and the numerical product bounds. These inputs are precisely distinguished from what the programs prove.

= References

*1.* M. Agrawal, N. Kayal and N. Saxena. #link("https://annals.math.princeton.edu/wp-content/uploads/annals-v160-n2-p12.pdf")[PRIMES is in P]. _Annals of Mathematics_ 160 (2004), 781–793.

*2.* Google Research, Cogentic. #link("https://github.com/google-research/google-research/tree/4a7bc8ab0bc770e71a259b7966c500496b99010a/cogentic_research_papers/deterministic_factoring_l34")[Unconditional Deterministic Subexponential Integer Factoring and Quadratic Nonresidue Construction]. Research manuscript, 2026, especially the two-field construction and the supplied-multiple problem.

*3.* gldanoob, int-fac. #link("https://github.com/gldanoob/int-fac/blob/main/research/cogentic-deterministic-two-thirds.md")[A deterministic two-thirds schedule] and #link("https://github.com/gldanoob/int-fac/blob/main/research/cogentic-extractor-space.md")[Worst-case workspace for the deterministic order search]. Online research notes, consulted 16 December 2026.

*4.* J. Brox. #link("https://github.com/JoseBrox/Factoring_after_Google")[Factoring after Google], in particular the #link("https://github.com/JoseBrox/Factoring_after_Google/blob/main/papers/order_splitting.pdf")[supplied-order splitting manuscript]. Online research project, consulted 16 December 2026.

*5.* T. Khale. #link("https://arxiv.org/abs/2210.06457")[An explicit Vinogradov–Korobov zero-free region for Dirichlet L-functions]. _Quarterly Journal of Mathematics_ 75 (2024). Theorem 1.1 and the zeta-function region quoted in the introduction.

*6.* G. Harcos. #link("https://users.renyi.hu/~gharcos/large_sieve.pdf")[The additive and multiplicative large sieve inequality]. Theorem 2, the interval form of the multiplicative large sieve.

*7.* H. Davenport. #link("https://link.springer.com/book/10.1007/978-1-4757-5927-3")[Multiplicative Number Theory]. Third edition, revised by H. L. Montgomery, Graduate Texts in Mathematics 74, Springer. Classical zero-free regions, exceptional zeros, the local logarithmic derivative and prime number theory.
