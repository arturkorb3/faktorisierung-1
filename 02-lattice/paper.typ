// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let sans = "Libertinus Serif"
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "A sharp height threshold for robust generation of smooth relation lattices", keywords: ("integer factorization", "number theory", "preprint"), date: datetime(year: 2026,month:12,day:16))
  set page(paper: "a4", margin: (left:24mm,right:24mm,top:25mm,bottom:23mm),
    header: [
      #set text(size:8.7pt, fill:muted)
      #text(fill:accent,weight:"bold",tracking:.75pt)[FAKTORISIERUNG 1   /   #"II"]
      #h(1fr) #"Smooth relation lattices"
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
#paper([A sharp height threshold for robust generation of smooth relation lattices], [Let $B$ have logarithm asymptotic to $C sqrt(ln N ln ln N)$, and write $u=ln N \/ ln B$. We ask how large two coprime squarefree $B$-smooth integers must be for their congruences modulo $N$ to generate a prescribed part of the full integer relation lattice, even after an arbitrary fixed proportion of residue classes is discarded. If $P$ is the largest prime coordinate requested, the logarithm of the threshold is $ln(N P)+u(ln u+ln ln u-1)+o(u)$. The lower bound is unconditional. The upper bound assumes a uniform bound for Dirichlet character sums over primes and uses only two adjacent numbers of prime factors. The extra cost $ln P$ separates robust generation of the full lattice from coverage of almost all classes.])

= The question and the results

A congruence $x equiv y mod N$ between smooth integers gives an integer relation between the residues of their prime factors. Quantitative results on the number of such congruences do not by themselves determine the subgroup of relations they generate. Even full rational rank leaves a possible index obstruction. In this paper the target is equality over the integers, and an adversary may first restrict the common residue of $x$ and $y$ to an arbitrary dense set.

There are two reasons for a height cost. Enough smooth integers must be available to reach most residues. In addition, an adversary who can remove every residue containing a multiple of even one requested prime can prevent generation. We show that these two considerations determine the threshold up to an additive $o(u)$ in its logarithm. The uniformity is in the choice of a residue set at a *fixed modulus*. We make no assertion about the cost of finding an individual relation.

== Notation and analytic input

All logarithms are natural unless a base is displayed. Let the integer $N$ tend to infinity, and let $B$ be real with
$
  L=ln N, quad beta=ln B ∼ C sqrt(L ln L), quad
  u=L/beta, quad C>0 " fixed".
$
Put
$
   c=ln u+ln ln u, quad D=u(c-1), quad sigma=1/(2C^2).
$
In particular $u$ tends to infinity, $ln L=o(u)$, $u=o(beta)$, and $D/beta -> sigma$. We allow every modulus $N$. Put $G=(bb(Z) \/ N bb(Z))^times$, $M=|G|=phi(N)$, and write $[x]$ for the residue of an integer coprime to $N$. We will use
$
   N/(1+log_2 N) <= M <= N. #h(1em) "(1)"
$
Indeed, the $j$-th distinct prime divisor of $N$ is at least $j+1$, so the product for $N/M$ is bounded by the telescoping product of $(j+1)\/j$ over at most $log_2 N$ indices.

Let $cal(P)$ be the set of odd primes at most $B$ coprime to $N$. For a subset $A subset.eq cal(P)$ define
$
  pi_A : bb(Z)^A -> G, quad v |-> product_(p in A) [p]^(v_p),
  quad cal(K)_A=ker pi_A .
$
We view $bb(Z)^A$ as the coordinate subspace of $bb(Z)^cal(P)$ by extension by zero. Write $e_p$ for the unit vector at $p$ and $v(x)$ for the prime exponent vector of a positive integer supported on $cal(P)$. Write $ell(x)=sum_p v_(p)(x)$. The term _smooth_ without further qualification below means supported on $cal(P)$. Auxiliary smoothness counts may also include the primes excluded from $cal(P)$.

The only analytic input beyond the prime number theorem [4] for the upper bounds is the following estimate, with an absolute implied constant. For every integer $q>=2$, every nonprincipal Dirichlet character $chi$ modulo $q$, and every real $x>=3$, assume
$
  abs(sum_(p<=x, p " prime") chi(p)) << sqrt(x) ln^(4)(2 q x). #h(1em) "(PS)"
$
The range $x<q$ is essential. The upper bounds below retain (PS) as an explicit hypothesis. Under the Dirichlet generalized Riemann hypothesis, Lemma 5.3, equation (5.4) of Lagarias and Soundararajan [2] at frequency zero gives the required bound with von Mangoldt weights for primitive nonprincipal characters, with smaller logarithmic factors. Passing to an induced character removes prime powers over divisors of $q$ of total weight at most $O(ln q ln x)$. Removing proper prime powers costs $O(sqrt(x) ln^(2)(2x))$. Partial summation against $1\/ln x$ gives (PS). No assertion concerning more general number fields is required.

== Robust generation

For $Omega subset.eq G$ and $Y>=1$, let $Lambda(Omega,Y)$ be generated over $bb(Z)$ by all differences $v(x)-v(y)$ with
$
  x,y <= Y, quad [x]=[y] in Omega, quad gcd(x,y)=1, #h(1em) "(2)"
$
where $x,y$ are positive squarefree smooth integers. Auxiliary prime coordinates outside $A$ are permitted in (2). The requested equality is
$
         Lambda(Omega,Y) inter bb(Z)^A = cal(K)_A . #h(1em) "(3)"
$
For $0<omega<=1$ and nonempty $A$, define $Y_*(A,omega)$ as the least positive integer $Y$ for which (3) holds for every $Omega$ with $|Omega|>=omega M$, or infinity if none exists. The following threshold concerns the two heights separately via their maximum, not the product $x y$.

*Theorem 1 (robust threshold).* Let $P=max A$. For every fixed $epsilon>0$ the following statements hold uniformly in nonempty $A subset.eq cal(P)$ as $N$ tends to infinity.

+ At height $Y=N P exp(D-epsilon u)$ there exists a set $Omega$ of density at least $1-exp(-epsilon u+o(u))$ for which (3) fails. This assertion requires no character estimate.
+ Assume (PS). Fix $eta>=0$. At height
  $
         Y=N P omega^(-1) exp(D+epsilon u), #h(1em) "(4)"
  $
  equality (3) holds simultaneously for every $Omega$ of density at least $omega$, whenever $B^(-eta)<=omega<=1$. In fact it holds with the generators in (2) restricted to a pair of lengths $ell(x)=k+1$, $ell(y)=k$ for a single $k=(1+o(1))u$ fixed independently of $Omega$.

Consequently, under (PS), for every fixed $0<omega<1$,
$
          ln Y_*(A,omega)=ln(N P)+D+o(u). #h(1em) "(5)"
$
The same asymptotic holds if $ln(1/omega)=o(u)$ and $omega$ is bounded away from one. The first assertion does not treat the exceptional requirement $Omega=G$ with no deletion allowed. The extra cost $ln(1/omega)$ in (4) is an upper bound. We do not claim its optimality for very small densities.

*Corollary 2 (dense subsets and the full lattice).* Assume (PS). Let $P=B^(rho+o(1))$ for fixed $0<=rho<=1$. For any fixed $lambda>sigma+rho$ and any $0<eta<lambda-sigma-rho$, height $N B^lambda$ suffices for (3) for every set $Omega$ of density at least $B^(-eta)$. For $lambda<sigma+rho$ even a set of density $1-o(1)$ can prevent (3). Taking $A=cal(P)$ gives the threshold exponent $1+sigma$. Taking all eligible primes up to $(ln N)^16$ gives the threshold exponent $sigma$. In these last two cases the requested kernel has index $M$ in its own coordinate lattice.

The density statements follow by comparing the exponents in Theorem 1. The two examples use the prime number theorem and the deletion of at most $log_2 N$ prime divisors of $N$. The index follows from the generation argument in Section 4.

*The borderline in the leading scale.* If $beta=C sqrt(L ln L)$ exactly, then
$
    D=sigma beta+1/2 u ln ln L-(1+ln(2C))u+o(u). #h(1em) "(6)"
$
Indeed $ln u=(ln L-ln ln L)/2-ln C$ and $ln ln u=ln ln L-ln 2+o(1)$. Thus when $ln P=rho beta+O(u)$, height $N B^(sigma+rho)$ still lies below the robust threshold for any fixed density strictly between zero and one. For a general asymptotically equivalent $beta$, (5) with the actual $u$ is the appropriate comparison. At $ln Y=ln(N P)+D+o(u)$ we do not specify which side of the transition a particular sequence occupies.

*Theorem 3 (coverage without the lattice condition).* With $epsilon>0$ fixed, the proportion of units having a smooth representative at most $N exp(D-epsilon u)$ is at most $exp(-epsilon u+o(u))$, unconditionally. Under (PS) at height $N exp(D+epsilon u)$ the proportion missing a squarefree smooth representative is at most $exp(-epsilon u+o(u))$. The latter estimate holds even if a set of at most $u^2$ forbidden primes can be chosen separately at each residue, after the exceptional set has been fixed.

The counting scale is consistent with the classical Dickman–de Bruijn estimates surveyed in [1]. We give the estimates needed here directly. The height $N exp(D+O(u))$ is $N^(1+o(1))$. Mean results over moduli, such as [3], address a different range and quantifier. In the present argument two short auxiliary representations at a typical residue are compared only after a common translation to the prescribed subset of $G$.


= A large injective family below the modulus

We need many distinct products in a single length, with no concentration on any one prime. The crucial choice is to stop a sequence of weighted primes at a height barrier. Two final primes fill the remaining gap. This avoids paying for restrictions to separate short intervals at every step.

== A counting upper bound

Write $Psi(X,B)$ for the number of positive integers at most $X$ with all prime factors at most $B$, including 1. Set
$
   s=1-c/beta, quad xi=(ln u)^(-1/2), quad
   cal(I)={p in cal(P): B^(1-xi)<p<=B}.
$
In the sequel $s$ tends to one and $c xi$ tends to infinity. We claim
$
   Z=sum_(p in cal(I)) p^(-s)=(1+o(1))u,
   quad sum_(p<=B, p " prime")p^(-s)=(1+o(1))u. #h(1em) "(7)"
$
For $B^(1-xi)<x<=B$ use the prime number theorem and partial summation to replace the sum over all primes by
$
  integral_(1-xi)^1 exp(c v) (dif v)/v
       ∼ (exp(c))/c ∼ u .
$
More explicitly, writing the prime counting function as the logarithmic integral plus $o(x/(ln x))$ uniformly on this range, the two endpoint errors are $o((exp(c))/beta)=o(u)$. The integrated error is little-oh of the displayed integral. Removing divisors of $N$ costs at most $(log_2 N)B^(-s(1-xi))=o(1)$. For the range up to $sqrt(B)$, grouping primes in $(exp(j),exp(j+1)]$ and using $O((exp(j))/j)$ primes for $j>=1$ gives $O(1+exp(c/2)ln(2 beta))=o(u)$. The intermediate range costs $O((exp(c(1-xi)))/c)=o(u)$ by the same grouping and a geometric sum. These estimates prove (7).

For $s>=3/4$ the terms of degree at least two in the logarithm of the Euler product sum to $O(1)$. Rankin's elementary majorization therefore gives, uniformly in $X>=1$,
$
      Psi(X,B) <= X^s product_(p<=B, p " prime")(1-p^(-s))^(-1)
         <= X^s exp(u+o(u)).                                    #h(1em) "(8)"
$
Since $s L=L-u c$ and $(1-s)D=o(u)$, this implies
$
  Psi(N exp(D-epsilon u),B) <= N exp(-epsilon u+o(u)).             #h(1em) "(9)"
$
Division by $M$ and (1) prove the lower-height part of Theorem 3.

For the corresponding part of Theorem 1 remove from $G$ every residue represented by a smooth integer at most $Y$ divisible by $P$. Their number is bounded by $Psi(Y/P,B)$, even if repeated factors were allowed. By (9) this removes at most the claimed fraction. All generators still permitted have zero $P$-coordinate, whereas $cal(K)_A$ contains $op("ord")_(G)([P]) e_P$. This proves failure of (3) and indeed a rank obstruction.

== Stopping before the last two factors

*Lemma 4.* There is a set $cal(U)$ of distinct squarefree smooth integers in $(N/3,N)$, each having the same number $h=(1+o(1))u$ of prime factors, such that
$
  ln |cal(U)|=L-D+o(u), quad
  p> B^(1/4)/2 quad "for every prime dividing a member."          #h(1em) "(10)"
$
For each prime $p$, the fraction of $cal(U)$ divisible by $p$ is at most $B^(-1/4+o(1))$, uniformly.

*Proof.* Draw independent primes from $cal(I)$ with probabilities $p^(-s)/Z$. Stop the first time the sum of their logarithms exceeds $L-3 beta/2$. This takes at most $ceil(u/(1-xi))+1$ draws. The probability of any repeated prime up to this deterministic bound is at most
$
        O(u^2) B^(-s(1-xi))/Z=o(1).
$
The stopping length is between $u-3/2$ and $u/(1-xi)+2$. Some integer $j=(1+o(1))u$ in that range accounts for probability at least $1/(4u)$ of stopping without a repeat. Fix such a $j$ and let $cal(W)$ consist of its ordered stopping words without repeats. For a word of product $w$, set $t=ln(N/w)$. The stopping rule ensures
$
        beta/2 <= t < 3 beta/2, quad
        sum_(cal(W)) w^(-s) >= Z^j/(4u).                         #h(1em) "(11)"
$
The sum is over words with their separate occurrences of the same product.

For that word put $R=exp(t/2)$ and adjoin one eligible prime from each of
$
          (R/2,2R/3], quad (3R/4, R] .
$
The number of possible pairs is at least a constant times $(exp(t))/beta^2$, uniformly in the word, by the prime number theorem. Indeed $R>=B^(1/4)$ and removing the primes dividing $N$ costs at most $log_2 N$ choices per interval. The two primes are at most $B^(3/4)$, below all the original primes for large $N$. The product after adjoining them lies in $(3N/8,2N/3]$. It uniquely determines the unordered original primes and then the two added primes in their assigned order. Thus each completed integer arises at most $j!$ times. Taking all distinct completions and $h=j+2$, we obtain
$
 |cal(U)| &>> 1/(beta^2 j!) sum_(cal(W)) exp(t)
       >= N^s/(beta^2 j!) sum_(cal(W)) w^(-s) \
       &>= (N^s Z^j)/(4 u beta^2 j!).
$
Here $exp(t)>1$ and $s<1$. By (7), Stirling's formula and $j/u -> 1$,
$
       j ln Z-ln(j!)=j(1+ln(Z/j))+O(ln j)=u+o(u).
$
Taking logarithms gives the lower bound in (10). The upper bound follows from (8) at $X=N$. For each of the permitted primes $p$, the numerator in the divisibility fraction is at most $Psi(N/p,B)$. Dividing (8) at $X=N/p$ by (10) gives $p^(-s) exp(o(u))<=B^(-1/4+o(1))$. All other primes have fraction zero. #h(1fr) $square$

= Mixing that tolerates forbidden primes

We use the same injective family for several purposes. The different words may therefore share main primes. A joint second-moment bound for occurrence indicators is what lets us insist on disjoint words later.

For a probability distribution $mu$ on $G$, put $hat(mu)(chi)=sum_g mu(g) chi(g)$ for each complex character of $G$. Then
$
    sum_chi |hat(mu)(chi)|^2=M sum_g mu(g)^2,
    quad bb(E)_(g in G) |M mu(g)-1|^2
       = sum_(chi!=1)|hat(mu)(chi)|^2 .                           #h(1em) "(12)"
$
We use the first identity also for subprobability measures. Both are character orthogonality on a finite abelian group. Products of independent variables multiply their Fourier coefficients.

== Auxiliary prime intervals

An auxiliary factor of size parameter $Q$ is chosen uniformly from eligible primes in an interval $(a Q,b Q]$, with fixed positive constants $a<b<=1$. We only use finitely many such factors, all with
$
                 exp(c_0 u)<=Q<= B^(1/5)
$
for a fixed $c_0>0$. They can be assigned disjoint intervals even if their size parameters are arbitrarily close. Sort the parameters increasingly as $Q_1,...,Q_m$ and take $(2^(i-m-1)Q_i,2^(i-m)Q_i]$ at position $i$. They are disjoint from all prime factors in (10) for large $N$. If $m_i$ is the number of available primes and $rho_i$ the largest absolute nonprincipal character mean at this position, the prime number theorem and (PS) give
$
          m_i^(-1) <= Q_i^(-1) exp(o(u)), quad
          rho_i^2 <= Q_i^(-1) exp(o(u)).                          #h(1em) "(13)"
$
Indeed $ln ln N=o(u)$, the interval contains $asymp Q_i/(ln Q_i)$ primes, and deleting the prime divisors of $N$ does not change the order of magnitude. For a character modulo $N$ the deleted terms already vanish. No character bound on an arbitrary subset of primes is being used.

*Lemma 5 (representations with exclusions).* Let $U$ be uniform on $cal(U)$ and let $Z'$ be its product with a fixed positive number $m$ of independent auxiliary factors as in (13). Write $T=product_i Q_i$. Apart from a fraction at most
$
                         T^(-1) exp(D+o(u))                     #h(1em) "(14)"
$
of the elements $g$ of $G$, the following holds simultaneously for all sets $S$ of at most $u^2$ primes. There is a possible value of $Z'$ with residue $g$ divisible by none of the primes in $S$.

*Proof.* Write $F(g)=M Pr([Z']=g)$ and, for each prime $p$, $F_(p)(g)=M Pr([Z']=g,p divides Z')$. Put $alpha_p=bb(E)_g F_(p)(g)$. Every outcome is squarefree. Equations (10) and (13) give $max_p alpha_p=o(u^(-2))$. Because reduction of $cal(U)$ modulo $N$ is injective, its contribution to the first sum of (12) is $M/(abs(cal(U)))<=exp(D+o(u))$. Hence
$
       bb(E)_g |F(g)-1|^2 <= T^(-1) exp(D+o(u)).
$
We claim the same bound for $sum_p bb(E)_g |F_(p)(g)-alpha_p|^2$.

For a prime in the main family, restrict the law of $U$ to the event $p divides U$, retaining its original mass. The first identity of (12) gives exactly $M alpha_p/(abs(cal(U)))$ for the resulting sum of squares. Sum this over the main primes, using $sum alpha_p=h$ on that set, and multiply by the product of the bounds on $rho_i^2$. The factor $h$ is $exp(o(u))$. For a prime from the $i$-th auxiliary interval, its occurrence fixes that position with probability $1/m_i$. The sum of squared Fourier contributions for this position, summed over its primes, costs $m_i/m_i^2=1/m_i$. The main family and every other position still contribute their previous bounds. By (13) this also gives $T^(-1)exp(D+o(u))$ for each auxiliary interval. This proves the claim without a loss equal to the number of primes in the full basis.

Outside the exceptional fraction (14) we have $F(g)>=1/2$ and $sum_p|F_(p)(g)-alpha_p|^2<=u^(-4)$ by Markov's inequality, absorbing polynomial factors in $u$ into $exp(o(u))$. For every allowed set $S$, Cauchy–Schwarz gives
$
          sum_(p in S) F_(p)(g) <= u^2 max_p alpha_p+u u^(-2)=o(1).
$
This is smaller than $F(g)$. The simultaneous exclusion property follows. #h(1fr) $square$

For the upper assertion of Theorem 3 take $T=exp(D+epsilon u)$, split into a fixed number $m>5 sigma$ of equal size parameters $Q_i=T^(1/m)$, and apply Lemma 5. All outcomes have height at most $N T$. The lower assertion was proved in (9).


== Entering a prescribed set

*Lemma 6 (translation).* Let $Omega'$ have density $delta>0$ in $G$. Let $w$ be the product of a fixed positive number of independent auxiliary factors with product of size parameters $W$. For a fixed prime $a$, the fraction of $g$ admitting no $w$ with $g[w] in Omega'$ and $gcd(w,a)=1$ is at most
$
               (exp(o(u)))/(delta W)+4 Pr(a divides w).           #h(1em) "(15)"
$
The same bound without the second term holds without a forbidden prime.

*Proof.* The function $g |-> Pr(g[w] in Omega')$ has mean $delta$ and variance at most $delta(1-delta) W^(-1) exp(o(u))$. Indeed, expand the indicator in the orthogonal basis of characters. On the nonconstant part, averaging translates by $[w]$ multiplies the coefficient of each character by a scalar with squared modulus at most $W^(-1)exp(o(u))$, by (13). The proportion falling below $delta/2$ is thus at most the first term of (15). The mean over $g$ of $Pr(g[w] in Omega', a divides w)$ equals $delta Pr(a divides w)$ by translation invariance. Markov's inequality at $delta/4$ gives the other term. Outside these two exceptional sets a choice remains. #h(1fr) $square$

= From local identities to the integer kernel

== A finite continuation lemma

*Lemma 7.* Let a finite group $G$ have a set of letters $A'$ mapped into $G$ by $a |-> [a]$. Suppose every group element is represented by a positive word of length at most $n$, with $n>=1$. Let $Q$ be an abelian group, $m_a in Q$ given labels, and $f: G -> Q$ a function. Suppose that for each individual $a in A'$ the identity
$
                   f(g[a])=f(g)+m_a                             #h(1em) "(16)"
$
fails at most $b$ times as $g$ ranges over $G$. If $3n b < |G|$, there is a homomorphism $h:G -> Q$ taking $[a]$ to $m_a$ for all $a$. In particular two positive words with equal value in $G$ have equal sums of labels in $Q$.

*Proof.* Along a prescribed word of length $l$, the number of starts $g$ encountering any failed step is at most $l b$. Each prefix right-translates the original start by a fixed element. On every other start the difference of the endpoint and initial values of $f$ is the sum of the labels. Two words representing the same element and of combined length at most $3n$ thus have the same sum of labels, by using a single start good for both. Choose a representative of length at most $n$ for every element and define $h$ by its sum of labels. Compare the chosen word of a product with the concatenation of the two chosen words. Comparing also with the empty word and with a letter proves all assertions. #h(1fr) $square$

We will take $n=floor(log_2 N)+1$ and
$
           cal(S)={p in cal(P): p<=n^16}, quad A'=A union cal(S).
$
The prime number theorem, (PS), and the deletion of at most $log_2 N$ prime divisors give a nonprincipal character mean on $cal(S)$ of absolute value $O(n^(-4) ln n)<1/2$. By character inversion the pointwise error from $1/M$ in the probability of any value of an independent product of $n$ uniform letters of $cal(S)$ is less than $2^(-n)<1/M$. Every value therefore occurs. This proves the index assertion of Corollary 2 as well, since the argument works also with cutoff $L^16$ in place of $n^16$.

== Construction of the local identities

We now prove the upper assertion of Theorem 1. Fix $epsilon>0$ and $eta>=0$. Let
$
  R=exp(D+epsilon u/3), quad W=omega^(-1) exp(epsilon u/3),
       quad Y=N P omega^(-1) exp(D+epsilon u).
$
Choose fixed positive integers $r>5 sigma$ and $l>5 eta$. Make four plans, each with its own auxiliary lists. Every plan involving a main factor uses the same family $cal(U)$ from Lemma 4. In a row of the table with $j$ auxiliary factors and product parameter $T$, each has size parameter $T^(1/j)$. The upper bound on the height uses the fact that every main factor is less than $N$.

#block(breakable: false)[
#table(
  columns: (1fr, 1fr, 1.25fr, 1.1fr, 1.5fr),
  align: center,
  [Plan], [Main factor], [Auxiliary factors], [Parameter], [Height at most],
  [$X$], [yes], [$r$], [$R$], [$N R$],
  [$w$], [no], [$l$], [$W$], [$W$],
  [$Y_0$], [yes], [$r+l$], [$R W$], [$N R W$],
  [$Y_1$], [yes], [$r+l+1$], [$R W$], [$N R W$],
)
]

Since $ln R=(sigma+o(1))beta$ and $epsilon u/3<=ln W<=(eta+o(1))beta$, the parameters satisfy the conditions preceding (13). In particular $r+l>5(sigma+eta)$. We assign disjoint auxiliary intervals across all four plans. No prime used for $w$ occurs in a word from $X$. Set $k=h+r+l$. Then the words in the last two plans have lengths $k$ and $k+1$.

Let $Omega subset.eq G$ have density at least $omega$. Say a residue is good for a representation plan if it admits the exclusions of Lemma 5. The fraction not good for $X$ is at most $exp(-epsilon u/3+o(u))$. For each of $Y_0,Y_1$ this bound becomes $omega exp(-2epsilon u/3+o(u))$. Consequently the set $Omega'$ of residues in $Omega$ good for both $Y_0$ and $Y_1$ has density $delta>=omega/2$.

Let $Lambda$ now use only the length pair $(k+1,k)$ in (2), and let
$
           Q=bb(Z)^cal(P) \/ Lambda .
$
A bar denotes passage to this quotient. For each residue $g$ good for $X$, choose one representative $X_g$ from that plan and set $f(g)=overline(v(X_g))$. On all other residues set $f(g)=0$. These initial choices are made once, before considering individual letters.

Fix $a in A'$. We require the following properties of a start $g$.

+ Both $g$ and $g[a]$ are good for $X$.
+ Some choice $w_0$ satisfies $g[w_0] in Omega'$.
+ Some choice $w$ avoiding $a$ satisfies $g[a][w] in Omega'$.

By Lemmas 5 and 6, the total failure fraction for this fixed $a$ is at most
$
     exp(-epsilon u/3+o(u))+4 Pr(a divides w)=o(1/n).
$
Indeed $delta W>=(exp(epsilon u/3))/2$, and the second term is zero or at most $exp(-c_0 u+o(u))$ by (13). All estimates are uniform in $a$. No union bound over the entire alphabet is needed.

At such a start take a possibly different representative $X'_g$ avoiding $a$. We first show
$
                      overline(v(X'_g))=f(g).                  #h(1em) "(17)"
$
Both $X_g w_0$ and $X'_g w_0$ are squarefree of length $k$ over the same residue in $Omega'$. Choose there a word of plan $Y_1$ avoiding the prime factors of both products. This is possible since the total number forbidden is at most $2k<u^2$ for large $N$. The two differences against this common word are allowed generators. Subtracting them cancels the common word and $w_0$, proving (17). This step lets the initial choice of $f$ be independent of any later exclusion.

Next set
$
          x=a w X'_g, quad y=w X_(g[a]), quad z=g[a][w] .
$
Both integers are squarefree, of lengths $k+1$ and $k$, and have residue $z in Omega'$. In particular the avoidance of $a$ in $w$ and $X'_g$ is used here. Every product used has height at most $Y$, since
$
      max A' <= max(P,n^16) <= P exp(epsilon u/3)
$
for large $N$. The two words $x,y$ share $w$, so they cannot be used directly as a coprime pair. Choose a representative $y_0$ at $z$ of type $Y_0$ avoiding both supports, and a representative $y_1$ there of type $Y_1$ avoiding the supports of $x,y,y_0$. These exclusions are legal since $3(k+1)<u^2$. The pairs
$
                    (x,y_0), quad (y_1,y_0), quad (y_1,y)
$
all satisfy (2) in the required order of lengths. Taking their differences with coefficients $1,-1,1$ gives $v(x)-v(y) in Lambda$. On cancelling $v(w)$ and using (17) we obtain (16) with $m_a=overline(e_a)$.

Lemma 7 applies with $b$ the largest number of bad starts for a letter. For any vector in $cal(K)_(A')$, its positive and negative parts specify two words with the same residue. Their label sums are equal in $Q$. Hence the vector belongs to $Lambda$. Restriction to $bb(Z)^A$ gives one inclusion in (3). The other follows since every generator evaluates to the identity. This finishes the proof of Theorem 1, including the assertion on lengths. #h(1fr) $square$

= Consequences and limitations

If a subgroup of the relation lattice does not contain $cal(K)_A$, call a residue unhelpful when all its admissible differences belong to that subgroup. At the height in (4), fewer than $omega M$ residues are unhelpful. Otherwise those residues themselves would provide a forbidden choice of $Omega$. This remains true for a subgroup chosen after seeing any number of the differences. The argument does not assert that a single residue generates the kernel.

If $A$ generates $G$, computing a basis of the intersection in (3) gives its index $phi(N)$. For $N=p q$ with distinct primes, the factors are the two roots of
$
          T^2-(N+1-phi(N))T+N=0 .
$
An arbitrary full-rank set of generators of a smaller lattice gives only an index divisible by $phi(N)$. Equality over the integers in (3) is what justifies this particular extraction. For a prescribed residue, the candidate integers can be listed by testing at most $1+Y/N$ positive representatives. At height (4) this is $B^(O(1))$. Nothing in the density conclusion forces a given short deterministic list of residues to meet the helpful set, so this observation supplies no corresponding worst-case factoring bound.

= Scope of the formal verification

The accompanying file #raw("Lattice.lean") uses Lean 4.37 and its standard library. In the namespace #raw("SmoothRelations"), #raw("count_path") and #raw("telescope") implement the translated error count and the path identity in Lemma 7. The theorems #raw("continuation") and #raw("all_relations") derive the homomorphism and the equality of labels on arbitrary equal-value words. The finite sample is represented by a list, with the bound on bad edges assumed for every translate. For the application, translation of the full group permutes this list. The code assumes the local identities, the short paths and the required error budget. It does not formalize the estimates for primes, the construction of the products, or the passage from exponent vectors to the quotient lattice.

= References

*1.* A. Hildebrand and G. Tenenbaum, #link("https://doi.org/10.5802/jtnb.101")[Integers without large prime factors], _Journal de Théorie des Nombres de Bordeaux_ *5* (1993), 411–484. See §§ 1–2 for the counting problem and the Dickman function.

*2.* J. C. Lagarias and K. Soundararajan, #link("https://arxiv.org/abs/1102.4911")[Counting smooth solutions to the equation A + B = C], _Proceedings of the London Mathematical Society_ (3) *104* (2012), 770–798. See Lemma 5.3 of the linked version.

*3.* A. Pascadi, #link("https://doi.org/10.1112/S0010437X2500747X")[Smooth numbers in arithmetic progressions to large moduli], _Compositio Mathematica_ *161* (2025), 1923–1974.

*4.* NIST Digital Library of Mathematical Functions, #link("https://dlmf.nist.gov/27.2#E3")[§ 27.2, equation (27.2.3)], prime number theorem.
