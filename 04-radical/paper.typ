// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let sans = "Libertinus Serif"
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "One-sided radical covers for deterministic factor extraction", keywords: ("integer factorization", "number theory", "preprint"), date: datetime(year: 2026,month:12,day:16))
  set page(paper: "a4", margin: (left:24mm,right:24mm,top:25mm,bottom:23mm),
    header: [
      #set text(size:8.7pt, fill:muted)
      #text(fill:accent,weight:"bold",tracking:.75pt)[FAKTORISIERUNG 1   /   #"IV"]
      #h(1fr) #"One-sided radical covers"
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
#paper([One-sided radical covers for deterministic factor extraction], [
Let $N=s t$ be a product of distinct odd primes. Suppose a list of positive integers covers every prime divisor of the exponent of a specified group over one unknown prime field. The entries may overlap arbitrarily. We give deterministic reductions for Jacobians of fixed-genus odd-degree hyperelliptic curves, for the multiplicative group and for the quadratic norm-one group. The curve result assumes an effective Chebotarev bound for an explicit family of fields. The other two cases use a Dirichlet prime-sum estimate. For $n$ input bits in $N$, total list length $S$ and maximum entry length $W$, the cost is $S (n+W+log(2S))^(O_g (1))$ bit operations. The central observation is that every point tested on the covered side selects its annihilator from the same small set of list positions. This permits auxiliary degrees independent of the total length. Under the Dirichlet estimate we also give an adaptive curve test. It takes polynomial time if some covering sublist has only $O(log(n+S))$ distinct odd prime factors. The construction of a covering list is a separate problem.
])

#let rad = math.op("rad")
#let bits = math.op("bits")
#let Fr = math.op("Fr")
#let disc = math.op("disc")
#let Res = math.op("Res")
#let tag(x) = h(1.05em) + text(size:9pt, fill:muted)[(#x)]

= The input and the guarantee

For a finite abelian group $H$ its exponent is the least positive integer $h$ such that $[h]P=0$ for every $P in H$. We write $[a]P$ for multiplication by $a$, using additive notation even when the group operation is multiplication. Put $rad(h)=product_(r ∣ h, r " prime") r$, with $rad(1)=1$.

The public input consists of $N=s t$, a list $V_1,...,V_m$ of positive integers with $m>=1$, and a choice of one of the following tests. The letters $s,t$ denote distinct unknown odd primes. The designation of $s$ as the covered prime is only for the proof.

- *Curve test.* Fix an integer $g>=1$, let $d=2g+1$, and supply the coefficients modulo $N$ of a polynomial $f$ of degree at most $d$. At $s$ we require degree $d$ and squarefree reduction. The group is the group of rational points of the Jacobian of the smooth projective curve with affine equation $y^2=f(x)$, or of its quadratic twist, over $bb(F)_s$. The favorable twist is unspecified.
- *Multiplicative test.* The group is $bb(F)_s^times$, of exponent $s-1$.
- *Norm-one test.* The group is the kernel of the norm from $bb(F)_(s^2)^times$ to $bb(F)_s^times$, of exponent $s+1$. The last two assertions follow from cyclicity of finite field multiplicative groups.

The cover condition, for the exponent $h_s$ of the indicated group, is
$
  rad(h_s) ∣ product_(i=1)^m V_i . #tag(1)
$
No factorization of a list entry is supplied. The group order, a point, the exponent and even the covered side are unknown. Write $n=bits(N)$, $S=1+sum_(i=1)^m bits(V_i)$ and $W=max_i bits(V_i)$, with $bits(x)=1+floor(log_2 x)$ for positive integers. A sequential encoding of the list with delimiters has length $O(S)$. Other logarithms are natural.

*Theorem 1.* Under hypothesis C below, the curve test finds a proper divisor of $N$ whenever the corresponding cover condition holds. Under hypothesis D the same is true of either of the other tests for all sufficiently large $n$. In each case the test is deterministic, and its bit cost, including unsuccessful runs, is
$
             S (n+W+log(2S))^(O_g (1)).                         #tag(2)
$
For the last two tests take $g=1$ in the cost formula. A test may report failure outside its guarantee. Every divisor returned is verified by integer division. No balance restriction on $s,t$ is necessary. A finite initial range in the assertion under D may also be handled by trial division if a threshold has been fixed.

The bound is particularly useful when there are many short entries. For example, if $W$ and $log S$ are polynomial in $n$, the overhead beyond reading the list is a polynomial factor in $n$. If a single entry contains nearly the whole input, (2) makes only a polynomial guarantee in its length. The theorem gives no bound on the cost of obtaining the curve or the list. In particular it does not supply a general factoring exponent.

The group choices have classical precedents in #link("https://doi.org/10.1017/S0305004100049252")[Pollard's predecessor method], #link("https://doi.org/10.1090/S0025-5718-1982-0658227-7")[Williams's successor method] and #link("https://doi.org/10.2307/1971363")[Lenstra's elliptic curve method]. Here a supplied list may annihilate points on both prime sides. A single gcd with the result of the full multiplication can then return $N$. The proof uses a family of extension degrees and a common bound for the scalars selected on many successive tests. We make no priority claim for the component methods.

== Analytic hypotheses

*C.* For the nontrivial Galois extensions $K$ of $bb(Q)$ specified in Section 4, every specified conjugacy class contains the Frobenius of an unramified rational prime at most
$
          (4 ln abs(Delta_K)+2.5 [K:bb(Q)]+5)^2,               #tag(3)
$
where $Delta_K$ is the field discriminant. We use only the quadratic fields and the two-radical Kummer fields constructed there. This is the rational-base case of the conditional bound of #link("https://doi.org/10.1090/S0025-5718-96-00763-6")[Bach and Sorenson, Theorem 5.1], under their extended Riemann hypothesis.

*D.* For every primitive Dirichlet character $chi$ of conductor $q>=1$ and every real $X>=2$, assume the uniform estimate
$
 abs(sum_(j<=X) Lambda(j) chi(j) - bold(1)_(q=1) X)
     <= C_0 sqrt(X) log(2X) log(2q X),                         #tag(4)
$
with an absolute constant $C_0$ and the von Mangoldt function $Lambda$. A sufficient input is the Dirichlet GRH, by #link("https://arxiv.org/pdf/1102.4911#page=21")[Lagarias and Soundararajan, Lemma 5.3, equations (5.4) and (5.5)] at frequency zero. We state both results as implications so the exact analytic requirements are explicit. The curve argument does not infer (3) from (4).

= Selecting a common set of positions

Set
$
 E=(2g+2)n, quad D=E W, quad A_i=V_i^E, quad
 A(I)=product_(i in I) A_i .                                  #tag(5)
$
Here $D$ denotes a numerical bound, distinct from hypothesis D. For all three cases $h_s<2^E$. In the curve case this will follow from the elementary representation bound of Section 5. Thus (1) implies $h_s ∣ A({1,...,m})$. We will never form the latter integer as a single multiplication input.

*Lemma 2 (selection).* Let $H$ be a finite abelian group of exponent $h<2^E$ satisfying (1) with $h_s=h$. There is a set $J_*$ of at most $E$ list positions such that the following algorithm on any $P in H$ selects $J subset.eq J_*$ and $[A(J)]P=0$. The same annihilation conclusion holds for any other point in any abelian group on which the initial test succeeds. Containment in $J_*$ is asserted only on the covered side.

First check that the full product kills $P$. On failure reject that component. A call on an interval $I$ and a point $P$ has the precondition $[A(I)]P=0$.

+ If $P=0$ return the empty list. If $I={i}$ and $P!=0$, return $[i]$.
+ Split $I$ into consecutive halves $L,R$ differing in size by at most one. Recurse on $L$ with $[A(R)]P$, obtaining $J_L$.
+ Recurse on $R$ with $[A(J_L)]P$, using the original point of this call. Return the concatenation of $J_L$ and $J_R$.

*Proof.* The first child meets its precondition by commutativity of scalar actions. Its conclusion gives $[A(J_L)A(R)]P=0$, the second precondition. The second conclusion is exactly $[A(J_L) A(J_R)]P=0$. This proves annihilation by induction.

For a prime $r ∣ h$, define $j(r)=max\{i:r ∣ V_i\}$. The set of these last positions is $J_*$. The cover makes the definition possible, and there are at most $log_2 h<E$ different primes when $h>1$. If $h=1$ the set is empty. Immediately before a leaf $i$ is tested, the point has been multiplied by every $A_j$ with $j>i$, possibly also by other scalars. At each left descent the whole right half has already acted. At each right descent the only new factors come from the left. This proves the assertion along every path to a visited leaf.

At a selected leaf the point is nonzero and killed by $V_i^E$. Take a prime $r$ in its order. It divides $V_i$. For a point of order $b$, multiplication by $c$ leaves order $b/(gcd(b,c))$, since $b$ divides $k c$ exactly when $b/(gcd(b,c))$ divides $k$. Had $r$ divided a later entry, its powered action would have removed the entire $r$-part of the order, since the original order divides $h<2^E$. Hence $i=j(r)$. This proves the claim. #h(1fr) $square$

Define the unknown integer
$
              C=product_(i in J_*) V_i, quad log_2 C<=D.        #tag(6)
$
The proof uses the same $C$ for all points of the same covered group, even in unrelated runs. For example, with $h=30$ and entries $(6,10,9,25)$ the last positions of $2,3,5$ are $2,3,4$. A point of order 30 selects only positions 2 and 3. Position 2 also kills the 5-part, illustrating why equality with $J_*$ is unnecessary.

== Cost of selection

To apply $A(I)$, scan the entries of $I$ and apply the scalar $V_i$ successively $E$ times per entry by binary doubling and addition. Perform the same scan with selection flags when a sublist is wanted. At a fixed depth the intervals are disjoint. The initial check and all calls on a computation path use $O(E S(1+log m))$ scalar bits. The total refers to all the nodes of the balanced selection tree on one algebra component.

In particular no random access to a list of length $S$ is needed. A multitape machine can keep boundaries, lengths and flags on the list tape. Starting at the boundary of an interval, it scans to the midpoint and to the right endpoint, returns to the left child, and after that child scans its marked entries for the right call. Repositioning the head at the required endpoints costs a constant number of interval traversals per node. Binary counters and copying the current entry incur at most a polynomial in $W+log(2S)$. The point at entry is saved on a stack of depth $O(1+log m)$.

= Computation without either prime field

Write $R_N=bb(Z)\/N bb(Z)$. We use finite free commutative $R_N$-algebras given by bases and multiplication tables, whose reductions at both primes are products of finite fields. A geometric component on one side means an evaluation in an algebraic closure of that prime field. None is given to the algorithm.

*Lemma 3 (transfer).* Consider a finite field calculation using additions, multiplications, unit divisions and zero tests in such an algebra. Zero tests may control any further calculation. Assume that after the last adjoining of roots the algebra has rank at most $b$ and that only decompositions are performed subsequently. Either elimination returns a proper factor of $N$, or each realized terminal branch on the $s$-side has a geometric component on the $t$-side with the same sequence of answers to the zero tests. For a sequence of point tests on the same initial algebra this may be required simultaneously for the whole sequence by retaining the refinements.

*Proof.* Run linear algebra over $R_N$ by testing each candidate pivot with a gcd against $N$. A nonzero nonunit gives a factor. Otherwise a pivot is a unit or is zero on both sides, so the resulting ranks and basis operations specialize correctly to both fields. For a tested element $z$, calculate the kernel and image of its multiplication matrix. In a product of fields these are complementary ideals, one the zero locus of $z$, the other the locus on which $z$ is a unit. The concatenation of the two bases is invertible on both reductions, hence invertible over $R_N$. The two projections of the old identity supply the new identities. Restrict multiplication and all saved data, including the recursion stack, to these ideals. Compute inverses only in the unit part by solving a linear system.

A nonzero free summand has positive rank on both sides. Retain the zero and unit branches separately whenever both exist. By induction the resulting summands encode every previous test. Thus a surviving component at one prime has a partner at the other with the same entire history. The sum of ranks is unchanged by each split. After the last extension there can be at most $b$ nonempty leaves, so replaying the parent computations on the children, if necessary, costs at most a polynomial factor in $b$. #h(1fr) $square$

Adjoining a root of a monic polynomial means taking the quotient by that polynomial. We use it only after checking separability on the relevant components. It multiplies the free rank by the degree and preserves the product-of-fields property on reduction. A square root is only adjoined to a unit in odd characteristic. Whenever adjoining and splitting are interleaved, the number of extension steps on any path below is bounded in terms of $g$. Their degree products bound total rank at every stage, including the sum over sibling branches. One may discard unsuitable components, provided some covered witness survives on the $s$-side. This last assertion will be checked separately for each construction.

When selection is run on a point rational over the covered prime field, let $J$ be the selected indices on its branch. The partner point $Q$ is killed by $A(J)$ by the first part of Lemma 2. Because $J subset.eq J_*$ on the covered side, the conclusion on the other side is
$
                             [C^E]Q=0.                          #tag(7)
$
This implication uses the recorded leaf decisions. A successful test of the full product alone would give a potentially much larger annihilator.

= Auxiliary periods for the curve test

== Excluding primes from orbit lengths

*Lemma 4.* Suppose $F$ is a Frobenius endomorphism or a positive power of it on a $g$-dimensional abelian variety over a finite field. Every prime dividing the $F$-orbit length of a geometric point killed by $C^E$ divides
$
      product_(r ∣ C, r " prime") B_g (r), quad
      B_g (r)=r product_(i=1)^(2g) (r^i-1).                      #tag(8)
$
This product is at most $2^(b_g D)$ with $b_g=1+g(2g+1)$.

*Proof.* The degree of multiplication by $r$ is $r^(2g)$, also in characteristic $r$ (#link("https://www.jmilne.org/math/xnotes/AVs.pdf#page=13")[Milne, Abelian Varieties, Theorem 8.2]). Thus the geometric $r$-torsion has at most $r^(2g)$ elements, regardless of inseparability. The $r$-primary part $U$ of the finite group of geometric points killed by $C^E$ has dimension at most $2g$ modulo $r U$, since $|U\/r U|=|U[r]|$. Frobenius permutes geometric points and acts invertibly on this quotient. The kernel of reduction of automorphisms is an $r$-group. For an automorphism $1+T$ with $T U subset.eq r^j U$, $j>=1$, the binomial formula gives $((1+T)^r-1) U subset.eq r^(j+1)U$. Iteration eventually gives the identity. Counting independent columns in a vector space of dimension $e<=2g$ gives the general linear group order $r^(e(e-1)/2) product_(i=1)^e (r^i-1)$. This proves the prime-divisor assertion by primary decomposition. Finally $B_g (r)<=r^(b_g)$, so (6) proves the bound. #h(1fr) $square$

For $e>=1$ put
$
        F_g (e)=2^e (e+g+1)^2+binom(e,2)+e g .
$
Starting above $max(2,d,F_g (d))$, enumerate successive primes $lambda$ until their product exceeds $2^(b_g D)$. By (8) at least one of them is absent from every orbit length considered in Lemma 4. The #link("https://dlmf.nist.gov/27.2#E3")[prime number theorem] implies $sum_(r<=x, r " prime") ln r ∼ x$ by partial summation, so the last prime is $O_g (D+1)$. The stopping rule uses just the product and requires no hidden analytic threshold. The unknown integer $C$ enters neither this loop nor the construction of any algebra.

== A prime with different power residues

For each trial $lambda$ put $U_lambda=(100 lambda^3 (n+lambda))^2$. Before the field constructions, test divisibility of $N$ up to the largest such bound, $(4n+10)^2$, and the constants in Section 5 controlling the small shifts. A search up to a bound greater than $sqrt(N)$ stops at $floor(sqrt(N))$, which suffices to find a factor. It therefore suffices to consider $s,t$ larger than every such bound.

*Lemma 5.* Under C there is a prime $u<=U_lambda$ with
$
 u equiv 1 mod lambda, quad
 s mod u in H_u, quad t mod u in.not H_u, quad
 H_u=(bb(F)_u^times)^lambda.                                  #tag(9)
$
There is a positive integer $w_0<=(4n+10)^2$ which is a quadratic nonresidue at $s$.

*Proof.* Put $K_0=bb(Q)(zeta_lambda)$ for a primitive root of unity and $K=K_0 (s^(1/lambda),t^(1/lambda))$. The cyclotomic discriminant has absolute value $lambda^(lambda-2)$, from the polynomial $(X^lambda-1)/(X-1)$ and the cyclotomic integer basis. The primes $s,t$ are unramified in $K_0$. Eisenstein at a prime over $s$ gives the first radical degree $lambda$. Its relative discriminant divides the ideal generated by $lambda^lambda s^(lambda-1)$, by the power basis discriminant. In particular $t$ remains unramified. The second radical has degree $lambda$ by the same argument over $t$. The tower formula for discriminants gives, with $b=[K:bb(Q)]=(lambda-1)lambda^2$,
$
                     ln abs(Delta_K)<=b(3 ln lambda+ln N).
$
Indeed the first tower factor contributes at most $b ln lambda$, and the two radical steps contribute at most $b(ln lambda+ln s)$ and $b(ln lambda+ln t)$. The discriminant facts used here are standard, see #link("https://math.mit.edu/classes/18.785/2019fa/LectureNotes12.pdf")[Sutherland, Lecture 12].

The field $K$ is Galois over the rationals. Its group over $K_0$ injects into a product of two cyclic groups of order $lambda$ by the two rotations of radicals, and has order $lambda^2$. Take the class of an automorphism fixing the first radical and rotating the second by $zeta_lambda$. Every conjugate fixes the roots of unity and every root of $X^lambda-s$, and fixes no root of $X^lambda-t$. The primes $s,t,lambda$ ramify, by the two Eisenstein steps and the cyclotomic subfield. At the unramified prime supplied by (3), the reductions of the roots of each of these polynomials remain distinct. The Frobenius permutation gives (9). Substitution into (3) gives the displayed $U_lambda$ since $ln N<=n$ and $ln lambda<=lambda$.

Apply (3) also to $bb(Q)(sqrt((-1)^((s-1)/2)s))$, whose absolute discriminant is $s$, with the nonidentity automorphism. Quadratic reciprocity gives a prime nonresidue modulo $s$, including the supplementary law if the auxiliary prime is two. The upper bound follows from $(4 ln s+10)^2<=(4n+10)^2$. #h(1fr) $square$

*Lemma 6 (period).* For every prime $u equiv 1 mod lambda$ in the search range construct
$
  cal(B)=R_N [Z]\/(Phi_u (Z)), quad
  Phi_u (Z)=1+Z+...+Z^(u-1), quad xi=sum_(j in H_u) Z^j,         #tag(10)
$
using representatives in $1,...,u-1$. For a prime from Lemma 5 every geometric value of $xi$ at $s$ belongs to $bb(F)_s$. Every geometric value at $t$ has degree $lambda$ over $bb(F)_t$.

*Proof.* At a primitive $u$-th root, Frobenius moves the exponent set by multiplication by the residue of the characteristic. At $s$ the set is fixed. At $t$ the $lambda$ cosets are cycled transitively. If a value were rational, all coset sums at that root would coincide and therefore coincide at every primitive root, since raising the root to a unit power permutes the cosets. The difference of two of the formal sums would vanish at all primitive roots. It has degree at most $u-1$, zero constant coefficient and is nonzero. This contradicts divisibility by $Phi_u$. Since the orbit length divides the prime $lambda$, the assertion follows. #h(1fr) $square$

The machine tries all the primes in (10). It never tests which one satisfies (9).



= The curve test

== Standard arithmetic and preliminary choices

On the smooth projective model of an odd-degree equation in characteristic different from two there is one rational point at infinity. Write $iota(P)=[P-infinity]$ for the degree-zero class. We use the usual identification of rational points of the Jacobian with degree-zero classes over the field, and of its geometric points with the corresponding classes over the algebraic closure. In particular a Frobenius-fixed class is rational. The Jacobian has dimension $g$. See #link("https://www.jmilne.org/math/xnotes/JVs.pdf")[Milne, Jacobian Varieties, Sections 1–3].

We recall the field operations needed for the computation. A reduced class has a unique Mumford pair $(U,V)$ with $U$ monic, $deg V<deg U<=g$, $U ∣ f-V^2$. The group identity is $(1,0)$. A single affine point $(x,y)$ gives $(X-x,y)$. Cantor composition takes a monic gcd
$
    H= gcd(U_1,U_2,V_1+V_2)=b_1 U_1+b_2 U_2+b_3 (V_1+V_2),
$
and uses
$
 U=frac(U_1 U_2,H^2), quad
 V=frac(b_1 U_1 V_2 + b_2 U_2 V_1 + b_3 (V_1 V_2+f),H) mod U .
$
While $deg U>g$, take the monic associate of $(f-V^2)/U$ for the new $U$ and reduce $-V$ modulo this new $U$. The degree decreases since $max(d-deg U,deg U-2)<deg U$ in this range. These are the standard field algorithms of #link("https://doi.org/10.1090/S0025-5718-1987-0866101-0")[Cantor], also given in #link("https://www.math.auckland.ac.nz/~sgal018/crypto-book/ch10.pdf")[Galbraith, Chapter 10, Sections 10.3–10.4]. They use polynomial division, extended gcd and coefficient operations on degrees bounded in terms of $g$. At local degree drops we apply Lemma 3 even to the choice of a leading coefficient. Counting the possible pairs gives at most $sum_(j=0)^g s^(2j)<2^E$ rational classes, as used in (5).

Check the leading coefficient and the discriminant of the input polynomial by gcd with $N$. A proper gcd ends the algorithm. A zero reduction on both sides invalidates the model. For the twist try every multiplier $w$ from 1 to $(4n+10)^2$, including 1 for the original form. Lemma 5 ensures that the list includes a suitable twist when needed. For a leading coefficient $a$ of the resulting equation, the change $X=a x$, $Y=a^g y$ makes the new polynomial $a^(2g) f(X/a)$ monic. This is an isomorphism where $a$ is invertible. We reuse $f$ for the monic polynomial. In the proof fix a successful twist once for all choices of $lambda$.

== A rational class from a single orbit of roots

The variables in the next lemma describe values at the covered side. Their construction by arithmetic over $R_N$ is given below. Let $rho_1,...,rho_d$ denote the distinct roots of $f$ over an algebraic closure of $bb(F)_s$. Write $x_0$ for any rational evaluation of the period (10) at $s$ for a prime satisfying (9).

*Lemma 7 (orbit selection).* There are a nonsquare $omega in bb(F)_s^times$ and an integer $k$ from short explicit lists such that, for $Y=x_0+k$, all $Y-rho_i-omega rho_j$ are nonzero and the $d^2$ sums $rho_i+omega rho_j$ are distinct. With these choices at least one of the two rules
$
       z_1 (Y,r)=(Y-r)/omega, quad z_2 (Y,r)=Y-omega r            #tag(11)
$
gives, at some root $rho$, an affine point $P$ of the curve over $bb(F)_s (rho)$. Its ordinate is nonzero.

*Proof.* Take a nonsquare $w_0$ as in Lemma 5. Try $omega=w_0 l^2$ for $1<=l<=1+binom(d^2,2)$. These are distinct nonsquares if $s>2(1+binom(d^2,2))$. For two different ordered pairs of indices, equality of the corresponding sums excludes at most one $omega$. Thus one of these choices works. Try $1<=k<=d^2+1$ to avoid the $d^2$ forbidden values of $Y$. Include both fixed size bounds in the preliminary trial division. Write
$
    R(T)=Res_X (f(X),omega^d f((T-X)/omega))
          =product_(i,j) (T-rho_i-omega rho_j).
$
Monicity gives
$
      product_(i=1)^d f(z_1 (Y,rho_i))f(z_2 (Y,rho_i))
                   =omega^(-d^2) R(Y)^2 .                       #tag(12)
$
This product is a nonsquare in $bb(F)_s$, since $d$ is odd. Group the factors separately for each rule and each Frobenius orbit of roots. An orbit of length $e$ contributes the field norm of $f(z_nu (Y,rho))$ from $bb(F)_(s^e)$ to $bb(F)_s$. The norm preserves quadratic character, because raising it to $(s-1)/2$ raises the original element to $(s^e-1)/2$. There are twice as many norms as root orbits. If all the norms were nonsquares their product would be a square. Thus some orbit and rule give a square already in the field of that root. #h(1fr) $square$

For the point and orbit just found, the following sum is fixed by Frobenius.
$
               Q_s=sum_(j=0)^(e-1) iota(Fr_s^j P)               #tag(13)
$
Here $1<=e<=d$. It is immaterial if $Q_s$ is zero. The same choice of rule applies to every conjugate in this sum. The distinction between the two rules matters because disjointness of root sets will be required only within a rule.

== A uniform bound on the abscissa parameter

*Lemma 8 (fibers).* Work over an algebraically closed field $K$ of odd characteristic with the smooth odd-degree model above. Let $z_1 (T),...,z_e (T)$ be affine linear functions with nonzero slopes such that the polynomials $f(z_i (T))$ have pairwise disjoint root sets. For any fixed Jacobian point $Q$ there are at most $F_g (e)$ values of $T$ for which the radicands are nonzero and there are choices of signs satisfying
$
       sum_(i=1)^e iota((z_i (T),y_i))=Q, quad y_i^2=f(z_i (T)).
                                                                    #tag(14)
$
The bound counts parameter values allowing any choice of signs.

*Proof.* Represent $-Q$ by $D_0-r infinity$ with $D_0$ affine effective and $r<=g$, using a reduced representative. Remove the parameters where any two abscissae coincide or an abscissa meets the support of $D_0$. There are at most $binom(e,2)+e r$ of them. Two of the affine functions cannot be identical, by the hypothesis on root sets.

Put $M=e+r$. Consider the space of functions with only permitted pole at infinity, of order at most $M$, that vanish along $D_0$ with its multiplicities. At a remaining parameter, (14) holds exactly when this space contains a nonzero function vanishing at all the indicated points. Indeed the proposed zeros have total degree $M$ and must account for the entire pole divisor, giving precisely the required principal divisor. Conversely that divisor supplies a function.

Before imposing $D_0$, the space has a basis consisting of $x^j$ with $2j<=M$ and $x^j y$ with $2j+d<=M$, $j>=0$. Regular functions on the smooth affine curve belong to its coordinate ring and reduce to the form $A(x)+B(x)y$. The pole orders of $x,y$ are $2,d$, respectively, by the degree-two map to the line and the equation. The displayed monomials have distinct pole orders. Take a fixed basis after imposing $D_0$. If this space is zero there is nothing more to prove.

Over $K(T)$ adjoin roots $Y_i^2=f(z_i (T))$. These radicands are independent in square classes, since each has a simple zero at which all the others are units. All sign changes act independently. For completeness, in a tower of quadratic extensions by independent square classes, a base-field element becoming a square at a step must already have been a square or the radicand times a square at the preceding step. This follows by expanding $(a+b sqrt(c))^2$ and using $2a b=0$. Induction gives degree $2^e$ and the claimed automorphisms.

The evaluation matrix of the fixed basis at the $e$ formal points has full column rank. Otherwise, over the function field there would be a nonzero function vanishing as just described, hence a generic identity (14). Flip precisely one sign and subtract. Since the hyperelliptic conjugate represents the negative class, twice the class of this one varying point would be zero. The geometric two-torsion is finite and defined over the algebraically closed constant field. The Abel map on individual points is injective, as linear equivalence of two distinct points would give a degree-one map to the line on a curve of positive genus. A nonconstant abscissa cannot have such a constant class.

Choose a nonzero minor using all columns, of size at most $e$. Give weight one to $T$ and $d/2$ to each $Y_i$. Its entries have weight at most $M/2$. Multiply this determinant by all its sign conjugates, counting the original once in the product of $2^e$ factors. The product is nonzero and invariant. Reduction of $Y_i^2$ to $f(z_i (T))$ does not increase weight. Independence of the square classes shows that the invariant lies in $K[T]$. Its degree is at most $(2^e e M)/2$. Each admissible parameter giving any solution of (14) zeros this polynomial, since the rank drops for that choice of signs. Adding back the removed parameters gives at most $(2^e e(e+g))/2+binom(e,2)+e g<=F_g (e)$. #h(1fr) $square$

== The actual search and the contradiction

In the period algebra (10) run through the listed twist multipliers and all candidates for $w_0,l,k$ in Lemma 7. We do not test for a quadratic nonresidue on the unknown side. Check invertibility of $omega$, of $disc R$ and of $R(xi+k)$ by Lemma 3, keeping the parts where they are units. In particular $disc R$ tests distinctness of the entire array of sums *before* specializing the varying abscissae. The resultant and its discriminant have bounded degrees for fixed $g$ and may be computed by their determinant formulas.

For each $e=1,...,d$ adjoin an ordered list of $e$ different roots of $f$ in the universal algebra. Successively adjoin a root of the current monic polynomial, then divide out its monic linear factor. The squarefree test ensures that each remaining polynomial has distinct roots in all geometric components. These steps realize every ordered list of distinct roots without determining any Frobenius orbit. Run both rules (11) in separate trials, using one rule throughout each ordered list. At $Y=xi+k$ adjoin the $e$ ordinates by their quadratic equations, after checking the radicands are units. These root adjunctions have combined rank at most $d! 2^d$ over the period algebra. Sum the resulting classes by Cantor arithmetic and apply the selection test with the list $V_i$. Every necessary branching test is made as in Lemma 3. This finishes the description of the algorithm.

On a favorable component at $s$ one of the ordered lists consists of the orbit from Lemma 7. The corresponding conjugate ordinates occur among the simultaneous geometric evaluations. This component realizes (13). If no factor is found, the same history survives at $t$, and (7) holds there for some class $Q_t$.

Set $F=Fr_t^(2 d!)$. All roots of $f$ at $t$ lie in $bb(F)_(t^(d!))$, since every irreducible factor has degree at most $d$. Thus $F$ fixes the coefficients of the affine rules and the chosen roots. The period still has orbit length $lambda$ under $F$, since $lambda>d$ is an odd prime. The abscissae lie in $bb(F)_(t^(d! lambda))$ and the ordinates in its extension of degree at most two, giving $F^lambda Q_t=Q_t$.

If $F Q_t=Q_t$, the $lambda$ distinct conjugates of $xi+k$ under $F$ would all give the same class $Q_t$ in (14) with the same affine functions. For rule one their radicands have root sets given by distinct rows of the array $rho_i+omega rho_j$, and for rule two by distinct columns. These are disjoint by the discriminant test transferred to the partner. Lemma 8 forbids this, since $lambda>F_g (d)>=F_g (e)$. Thus $Q_t$ has orbit length exactly $lambda$. For the prime missing in (8) this contradicts (7), finishing the correctness proof of the curve test.


= The two cyclic groups under hypothesis D

For $s-1$ and $s+1$ we can use counting in a finite field in place of the orbit obstruction for torsion. This argument needs multiple successful tests on the *same* component. We retain all refinements across these tests. Take $g=1$ in (5), set $k=E D+2$, and let $L$ be the least power of two greater than $4(k+1)$.

== Producing a period of degree a power of two

Put
$
       H=n+ceil(log_2 (2L))+1, quad X=L^2 H^8 .
$
As before, trial division handles the case of either factor at most $max(X,n^10,k+1,L)$. In the remaining case consider prime candidates $u$ in $(X/2,X]$ with $u equiv 1 mod L$. For each of the four pairs of prescribed signs for the Legendre symbols $lr((frac(s,u)))$ and $lr((frac(t,u)))$, the sum of $ln u$ over matching primes is
$
      X/(8 phi(L))+O(sqrt(X) log(2X) log(2L s t X)).             #tag(15)
$

To see (15), quadratic reciprocity changes the sign tests to characters of $u$ modulo $s,t$, since $4 ∣ L$. Expand the congruence by the characters modulo $L$ and the signs by the two factors $(1+epsilon chi)/2$. The sum of the absolute coefficients is one. By the Chinese remainder theorem the principal character occurs only when all three characters are principal, and has coefficient $1/(4 phi(L))$. Hypothesis D applies after passage to the primitive inducing characters. The omitted prime powers at primes dividing $L s t$ cost $O(log(2L s t) log(2X))$, and discarding all higher prime powers costs $O(sqrt(X) log^2 (2X))$ by direct counting. Subtraction of the two interval endpoints proves (15).

The ratio of the error to the main term is $O(H^(-2))$ because $sqrt(X)=L H^4$ and both logarithms are $O(H)$. Thus each sign pattern occurs for sufficiently large $n$, uniformly in the list. The corresponding calculation for a single nonprincipal quadratic character modulo $s$ on primes up to $n^10$ supplies a quadratic nonresidue there. We try all positive $w<=n^10$ in the norm-one test.

For the proof take distinct primes $u_1,u_2$ with patterns $(-,+)$ and $(-,-)$, respectively. For each $i=1,2$ choose a primitive root modulo $u_i$ and write $e_i$ for the discrete logarithm reduced modulo $L$. These auxiliary tables can be obtained by exhaustive enumeration in time polynomial in $X$. The algorithm tries every pair of distinct candidate primes and every $c$ modulo $L$. One of these choices has
$
     c=e_1 (s)e_2 (s)^(-1) mod L, quad ell=e_1-c e_2 .
$
Indeed the two logarithms of $s$ are odd. This $ell$ maps the unit group modulo $m_0=u_1 u_2$ onto $bb(Z)\/L bb(Z)$, sends $s$ to zero and sends $t$ to an odd residue. In the free algebra modulo the cyclotomic polynomial $Phi_(m_0) (Z)$ use the period $xi=sum_(a in ker ell) Z^a$, with exponents the standard nonnegative representatives. Its evaluations are rational at $s$.

At $t$ the Frobenius action permutes the $L$ cosets of the kernel in one cycle. If a geometric period had smaller degree, two coset sums would agree at one primitive root. Applying all Frobenius powers gives the same equality shifted by all cosets. Raising the root to any unit power effects one such shift. The difference of the two formal sums would therefore vanish at every primitive root.

For a primitive $m_0$-th root $zeta$, the matrix with entries $zeta^(a b)$ for $a,b$ ranging over the units modulo $m_0$ is invertible in this characteristic. For a single prime modulus the polynomial argument of Lemma 6 proves this, since a polynomial supported on nonzero exponents has zero constant coefficient. For the product of the two primes, use the two orthogonal Chinese remainder idempotents $e'_1,e'_2$. Then $zeta^(e'_i)$ is primitive of order $u_i$ and $a b$ decomposes as $a_1 b_1 e'_1+a_2 b_2 e'_2$. This gives the tensor product of the two invertible matrices up to ordering. The alleged difference of coset sums would give a nonzero kernel vector. Thus every period value at $t$ has degree $L$.

== Counting products without forming them

In the multiplicative test use $j+xi$ for $1<=j<=k+1$, skipping a zero value on any component. In the norm-one test adjoin $alpha^2=w$ once and use instead
$
                          (j+xi+alpha)/(j+xi-alpha).            #tag(16)
$
Test both numerator and denominator for zero and skip inadmissible components for this particular index. At a fixed favorable evaluation at $s$, at least $k$ of the multiplicative candidates are nonzero. When $w$ is a nonsquare there, all the quotients in (16) exist, and Frobenius sends each one to its inverse. They belong to the group of order $s+1$.

Apply the initial annihilation check and the selector to each valid candidate. Record all decisions, retaining the current algebra components for the next index. A failure at one index need only be recorded. Under (1), at the favorable evaluation there are at least $k$ successful indices. Without a factor, Lemma 3 transfers their simultaneous history to one evaluation at $t$. All corresponding values at that evaluation are killed by the same $C^E$.

Take any $k$ of those indices. In the first case their $2^k$ subset products are distinct, since a collision would be an equality at $xi$ of two products of the polynomials $Z+j$ of degrees at most $k<L$. Such an equality would be a polynomial identity, impossible for different subsets because $k+1<t$.

In the second case $alpha in bb(F)_(t^2)$ and $xi$ has degree $L/2>2k$ over that field. Cross multiplication in a collision of two subset products gives a polynomial identity of degree at most $2k$. If $R(Z)$ is the quotient of the two corresponding products of $Z+j$, this identity reads $R(Z+alpha)=R(Z-alpha)$. A nonconstant reduced quotient of these polynomials has a finite zero or pole. Its orbit under translation by $2alpha!=0$ consists of $t$ distinct zeros or of $t$ distinct poles. The numerator and denominator each have degree at most $k<t$, a contradiction. Consequently $R$ is constant and the subsets are equal. This reasoning allows coincidences between shifted numerator and denominator factors in (16).

In either case $2^k$ distinct field elements would solve $X^(C^E)=1$. This contradicts $C^E<=2^(E D)<2^k$. Only the $k+1$ individual candidates are evaluated by the machine. No exponential list of subset products occurs in the computation.

= A second curve bound using only hypothesis D

This section gives a different trade-off. It also recovers the case of one short, unfactored covering integer. We replace hypothesis C by D, retain the fixed-genus curve setup of Section 1 and obtain a bound sensitive to the odd prime divisors of an unknown covering sublist.

For a positive integer $P$, write $w(P)$ for the number of its distinct odd prime factors and $b(P)$ for the sum of their binary logarithms. Both functions vanish at powers of two.

*Theorem 9 (adaptive cover).* Under D there is a deterministic algorithm with the following guarantee for sufficiently large $n$. If a sublist with product $P$ satisfies (1) for the curve test, it finds a factor in
$               (n+S)^(O_g (1)) 2^(O_g (min{sqrt(b(P)),w(P)})) $
bit operations. The same run satisfies this bound for *every* such sublist. Neither the sublist nor either parameter is supplied. Without any cover we can stop within $(n+S)^(O_g (1)) 2^(O_g (sqrt(S)))$ operations.

In particular, one unfactored covering integer of $O(n)$ bits gives cost $2^(O_g (sqrt(n))) n^(O_g (1))$. A covering sublist with $w(P)=O(log(n+S))$ gives polynomial time in $n+S$, with no further restriction on the multiplicities. This assertion requires no factorization of the supplied list. No step provides a method for obtaining it.

== Reducing the unknown sublist

Drop ones and refine the list into pairwise coprime blocks. When two entries share a divisor $b>1$ equal to their gcd, replace them by $b$ and their two quotients, discarding ones. Every old entry is still a product of the new blocks, with repetitions allowed. The binary logarithm of their total product drops by at least one per refinement, so the cost is polynomial in $S$. Keep one dummy entry one if necessary. The product $C$ of the blocks sharing any prime with $h_s$ divides the original covering subproduct. Indeed any such prime occurs in only one final block, so the full block must occur in the expression for a covering entry. Thus $w(C)≤w(P)$ and $b(C)≤b(P)$. Lemma 2 now yields (7) for this *same* $C$ in all successful transfers with the fixed curve and twist. This is the reason that different trials below need not use one enormous tensor product of period algebras.

== A bound on the number of different orbit lengths

Let $F$ be a fixed positive power of Frobenius on the partner Jacobian. Put $b_0=ceil(log_(2)(2g))$. Suppose for distinct odd indices $k≥b_0+2$ there are points $Q_k$ killed by $C^E$ satisfying
$
          F^(2^(k+1)) Q_k=Q_k, quad
          [4](F^(2^(k-1))Q_k-Q_k)≠0.                          #tag(17)
$
We claim that the set $I$ of these indices satisfies both bounds
$ sum_(k in I) k ≤ 2g b(C), quad abs(I) ≤ 2g w(C).                    #tag(18) $

First consider the subgroup generated by the orbit of the two-primary part of a point with $F^(2^a)=1$ on that subgroup $U$, for $a≥b_0+2$. The action on $U\/2U$ is unipotent, in dimension at most $2g$. Thus $F^(2^(b_0))$ acts trivially there. Squaring once more shows that $T=F^(2^(a-1))-1$ sends $U$ into $4U$. Indeed, if an endomorphism $R$ maps $U$ to $2U$, then $2R+R^2$ maps it to $4U$. Now $T^2=-2T$, giving $2T U subset.eq 4T U$, hence $2T U=0$ by finiteness. Apply this first with $a=k+1$, then on the doubled point with $a=k$. The two-primary part cannot witness the inequality in (17).

An odd prime $r∣C$ must therefore witness it. The orbit of the corresponding primary component has length $2^a$ with $a=k$ or $k+1$. On its orbit-generated subgroup this is the exact order of $F$. Its action on the subgroup killed by $r$ retains this order. In fact, a power acting trivially there and having two-power order acts trivially on every successive $r$-power layer. If it fixes the preceding layer, its difference on the next layer is a fixed element of the preceding layer, killed also by a power of two. This difference is zero. On the subgroup killed by $r$ the action is semisimple, since the polynomial $X^(2^a)-1$ is separable. Some eigenvalue has order exactly $2^a$.

The irreducible factor of this eigenvalue in the action on the full geometric $r$-torsion has degree $f$ with $2^a ∣ r^f-1$, giving $k≤a<f log_2 r$. All its roots have the same order. Since the indices $k$ have the same parity, one factor can witness at most one of them. The sum of the degrees is at most $2g$ per prime by Lemma 4, including $r=t$. Summing the degrees gives the first inequality of (18). Counting the contributing factors without degree weights gives the second.

== Constructing incompatible lengths

Put $F=Fr_t^(d!)$, $b_1$ equal to the exponent of two in $d!$. Choose a fixed odd $k_0≥b_0+2$ with $2^(k_0)>4^(2g) F_(g)(2d)$. Try $k=k_0+2j$ in order starting at $j=0$. Stop at the first split, or report failure after a completed stage if the sum of the indices tried exceeds $2g S$. For each index use the construction of Section 6 with $L=2^(k+b_1)$. The proof there needs only that $L$ be a power of two divisible by four to obtain the auxiliary primes, the homomorphism $ell$, and an orbit of length $L$. In place of the ordinary period take
$
       xi=sum_(ell(a)=0) Z^a - sum_(ell(a)=L/2) Z^a
$
in the same algebra with exponents running through units. At $s$ it is rational. At $t$ the two sums differ by the invertible character matrix argument of Section 6. More explicitly, equality at one primitive root would propagate to all translates by Frobenius, hence to all unit powers of the root. The two coefficient lists could then not differ. The half-turn negates the period, proving exact degree $L$. Under $F$ the length is $2^k$ and $F^(2^(k-1))xi=-xi$.

Use the twist list and nonsquare search up to $n^10$ justified under D in Section 6. Fix the favorable twist for the proof, and use both rules of Lemma 7. Write $c_(i j)=rho_i+omega rho_j$ and take $Y=xi+h$. In addition to the discriminant and nonvanishing tests in Section 5 require $R(h+T)$ and $R(h-T)$ to have no common root, by a resultant test. The additional exclusions are $2h=c_(i j)+c_(u v)$, at most $d^4$ values. Thus trying the first $d^4+d^2+1$ positive shifts suffices at the covered side. At the start of each stage perform trial division through the larger of the fixed thresholds for these tests and $max(X,n^10,L,k+1)$ with $X$ computed from this stage’s $L$ as in Section 6.

If there is no split, transfer a successful point for this stage as in Section 5 to obtain $Q_k$ killed by $C^E$. The coefficients and roots used in the rule are fixed by $F$. Since each ordinate involves just a square root once the abscissae are given, $F^(2^(k+1))Q_k=Q_k$. If the inequality in (17) failed, the difference between the two point sums at parameters $xi$ and $-xi$ would belong to geometric four-torsion. Write the negative summands using hyperelliptic conjugation. This gives a sum as in (14) with $2e≤2d$ affine abscissae. Their radicands have pairwise disjoint zero sets by the discriminant and additional resultant tests. There are at most $4^(2g)$ possible four-torsion values. Lemma 8, valid for any number of affine functions, gives at most $4^(2g) F_(g)(2d)$ possible parameters across these values. The equations for the abscissae are fixed under $F$, and the set of four-torsion values is stable under it. All $2^k$ distinct conjugates of $xi$ must therefore be among these parameters, contradicting the choice of $k_0$.

Every completed stage without a split therefore produces (17) with the same $F$, partner curve and bound $C$. If there are $j$ such consecutive stages starting at $k_0$, the sum of their indices is $j(k_0+j-1)≥j^2$. By (18) we have $j^2≤2g b(P)$ and $j≤2g w(P)$. Since $b(P)≤S$, the failure cutoff cannot be reached with a cover. Even including the successful stage, the largest $L$ is $2^(O_g (1+min{sqrt(b(P)),w(P)}))$. The cutoff gives the unconditional cost bound for runs without a cover. The work per stage is polynomial in $L,n,S$ by the explicit algebra construction and scalar tests, with constants depending on $g$. This proves Theorem 9. #h(1fr) $square$


= Bit costs and scope of Theorem 1

We give the accounting for a deterministic multitape bit model. Operations with residues modulo $N$ and the required gcds use polynomially many bit operations in $n$. An algebra of rank $b$ with dense multiplication tables uses polynomial space and time per elementary operation in $b,n$, including restrictions to summands, linear solves and tests for units. Polynomial division and extended gcd of the bounded degrees needed for fixed $g$ use polynomially many such operations, including all case distinctions. No step requires a discrete logarithm in either hidden prime field.

For the curve test the largest $lambda$ is $O_g (E W+1)$, hence all bounds on $u$ are polynomial in $n+W$ for fixed $g$. Enumeration by trial division, explicit period construction and the loops over $w,w_0,l,k$ are polynomial within the same bound. The rank before adjoining points is at most $u-1$. The root and ordinate adjunctions cost a further factor at most $d! 2^d$. For the cyclic tests $k,L,X$ are polynomial in $n+W$. Enumerating pairs of primes, computing their logarithm tables, and testing all $c$ and all $w$ also have polynomial cost. The cyclotomic polynomial for a product of two primes can be obtained by exact monic division of $Z^(m_0)-1$ by the factors for its proper divisors. Its algebra rank is at most $X^2$, and a quadratic adjunction at most doubles this.

In both constructions, the number of initial algebra computations and the sum of their possible branch counts are bounded by $(n+W)^(O_g (1))$. Once scalar testing begins, no branch in a given computation requires another field extension. Each evaluation on an unsplit path costs $O(E S(1+log m))$ scalar bits per point as in Section 2, multiplied by a polynomial in $n,W,log(2S)$ for arithmetic and bookkeeping. Replicating saved data and rewinding tapes at every actual split costs at most an additional polynomial factor in the initial ranks and the same parameters. Even recopying the entire marked list at every genuine split is allowed by this bound. This proves (2). The bound controls every run independently of successful coverage.

A version using only the full product could replace $C$ by $product_i V_i$ and $D$ by $S$. That would yield polynomial time in $n+S$. The purpose of the common set in Lemma 2 is to replace $S$ in all auxiliary degree bounds by $E W$, without assuming pairwise coprimality or factoring any list entry. The construction permits very large constants depending on the genus and is not a claim about practical performance.

= Scope of the Lean proof

The companion file `Radical.lean` uses Lean 4.37 and `Std`. The theorem `Radical.radical_selection` verifies the abstract recursion in Lemma 2, including annihilation, containment in a single list of last occurrences and the cardinality bound for distinct positions. It assumes commuting actions and the marker law that a marker is live after an action exactly when it was live before and the item misses it. Here the markers are the prime divisors of $h_s$ and a marker is live when it divides the point order. The deduction of that law from scalar multiplication, the algebraic transfer, the analytic hypotheses, the geometry and the bit bounds are mathematical arguments in this paper outside the formal proof.

The second file `Orbit.lean` checks both inequalities in (18), writing the logarithmic inequality in exponential form. Given the degree budgets, the divisibilities $2^a ∣ r^f-1$ and a witness of exponent $k$ or $k+1$ at each stage, `Orbit.orbit_budget` proves the bounds without assuming distinct witnesses. Here the dimension parameter in the code is $2g$. The theorems `Orbit.adaptive_budget` and `Orbit.cutoff` give the quadratic and linear constraints on a prefix of unsuccessful stages and the stopping rule given the public product bound. Producing the witnesses from Frobenius orbits, including the two-primary argument, remains outside this formalization.

#pagebreak(weak:true)
= References

- E. Bach and J. Sorenson. #link("https://doi.org/10.1090/S0025-5718-96-00763-6")[Explicit bounds for primes in residue classes]. _Mathematics of Computation_ 65 (1996), 1717–1735. #link("https://www.researchgate.net/profile/Jonathan-Sorenson-2/publication/220576951_Explicit_bounds_for_primes_in_residue_classes/links/55100ea70cf2ac2905afbceb/Explicit-bounds-for-primes-in-residue-classes.pdf#page=13")[Theorem 5.1, p. 1729].
- D. G. Cantor. #link("https://doi.org/10.1090/S0025-5718-1987-0866101-0")[Computing in the Jacobian of a hyperelliptic curve]. _Mathematics of Computation_ 48 (1987), 95–101.
- S. D. Galbraith. #link("https://www.math.auckland.ac.nz/~sgal018/crypto-book/ch10.pdf")[Mathematics of Public Key Cryptography, Chapter 10], especially Theorem 10.3.14, the reduction step (10.11), and Section 10.4 on the divisor class group.
- J. C. Lagarias and K. Soundararajan. #link("https://arxiv.org/abs/1102.4911")[Counting smooth solutions to the equation A+B=C]. Lemma 5.3, equations (5.4) and (5.5).
- H. W. Lenstra, Jr. #link("https://doi.org/10.2307/1971363")[Factoring integers with elliptic curves]. _Annals of Mathematics_ 126 (1987), 649–673.
- J. S. Milne. #link("https://www.jmilne.org/math/xnotes/AVs.pdf")[Abelian Varieties], Theorem 8.2, and #link("https://www.jmilne.org/math/xnotes/JVs.pdf")[Jacobian Varieties], Sections 1–3.
- F. W. J. Olver et al., eds. #link("https://dlmf.nist.gov/27.2#E3")[NIST Digital Library of Mathematical Functions, (27.2.3)], prime number theorem.
- J. M. Pollard. #link("https://doi.org/10.1017/S0305004100049252")[Theorems on factorization and primality testing]. _Proceedings of the Cambridge Philosophical Society_ 76 (1974), 521–528.
- A. V. Sutherland. #link("https://math.mit.edu/classes/18.785/2019fa/LectureNotes12.pdf")[18.785 Number Theory I, Lecture 12], MIT, 2019. Discriminants, differents and towers.
- H. C. Williams. #link("https://doi.org/10.1090/S0025-5718-1982-0658227-7")[A $p+1$ method of factoring]. _Mathematics of Computation_ 39 (1982), 225–234.
