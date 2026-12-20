// Standalone Typst source; standard bundled fonts, no package imports.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Effective band-phase suppression in deterministic integer factorization", keywords: ("integer factorization", "exceptional zeros", "finite moment certificates", "convolution density", "time–space analysis"), date: datetime(year: 2026,month:12,day:20))
  set page(paper: "a4", margin: (left:24mm,right:24mm,top:25mm,bottom:23mm),
    header: [
      #set text(size:8.7pt, fill:muted)
      #text(fill:accent,weight:"bold",tracking:.75pt)[FAKTORISIERUNG 1 / V]
      #h(1fr) Effective band-phase suppression
      #v(-.35em)#line(length:100%,stroke:.5pt+rgb("#97b6b1"))
    ],
    footer: [
      #line(length:100%,stroke:.45pt+rgb("#a6bbb9"))#v(-.45em)
      #set text(size:8.5pt, fill:muted)
      #link("https://github.com/arturkorb3/faktorisierung-1")[Artur Korb · research preprint] #h(1fr) 20 December 2026 #h(9pt) #text(fill:accent,weight:"bold")[#context counter(page).display("1 / 1",both:true)]
    ])
  set text(font:"Libertinus Serif", lang:"en",size:11.1pt,fill:ink,hyphenate:true)
  set par(justify:true,leading:.66em,spacing:.72em)
  set heading(numbering:"1.1")
  show heading.where(level:1): set text(13.9pt,weight:"bold",fill:accent)
  show heading.where(level:2): set text(11.9pt,weight:"bold",fill:ink)
  show heading.where(level:3): set text(11.15pt,weight:"bold",fill:ink)
  show heading: set block(above:1.3em,below:.65em,sticky:true)
  show link: set text(fill:accent)
  show math.equation: set text(font:"New Computer Modern Math",size:.96em)
  show math.equation.where(block:true): set block(above:.7em,below:.7em)
  set table(stroke:(x:0pt,y:.45pt+pale),inset:5pt)
  set list(indent:1em,body-indent:.55em,spacing:.5em)
  set enum(indent:1em,body-indent:.55em,spacing:.5em)
  body
}
#show: layout
#let pp = math.op("poly")
#let Re = math.op("Re")
#let Im = math.op("Im")
#let Var = math.op("Var")
#let ord = math.op("ord")
#let bit = math.op("bits")
#let rank = math.op("rank")

#text(size:9pt,weight:"bold",tracking:1.1pt,fill:accent)[PREPRINT V / WORKING DRAFT 1.3]
#v(.45em)
#block(above:0pt,below:10pt)[
  #set par(justify:false,leading:.4em)
  #text(size:20.9pt,weight:"bold",hyphenate:false)[Effective band-phase suppression in deterministic integer factorization]
]
#text(size:10pt,fill:muted)[Project curator: #link("https://github.com/arturkorb3")[arturkorb3 (Artur Korb)] · AI-assisted mathematics · Not peer reviewed]
#v(.7em)
#block(fill:rgb("#f1f6f5"),stroke:(left:1.6pt+accent),inset:(x:11pt,y:9pt),width:100%)[
  #set text(size:10.65pt)
  #set par(leading:.55em)
  #text(weight:"bold",fill:accent)[Abstract.] We prove an effective approximation for twisted prime sums on the band $[sqrt(B),B]$ at polynomial conductors, allowing a possible real exceptional zero. Its negative contribution is separated from the principal main term by a uniform phase-loss inequality. Truncation estimates for the exponential series, combined with an integrated multiplicative large sieve, give common conductor weights of polynomial total mass whose mass on every fixed polynomial conductor range decreases faster than any power of the degree parameter. Relative to the effective density, smoothing and large-conductor estimates in Preprint I [1], these bounds establish an effective form of its smooth-window distribution estimate, without a lower bound from Siegel's theorem on the distance of an exceptional real zero from one. The corresponding effectivity of the time–space theorem of [1] is a corollary conditional on its remaining arguments. Supplementary results concern finite masked quadratic moment certificates, absolute approximation of a convolution density, and specified mathematical resource models. The estimates are effective in the sense of computable constants and thresholds, not explicit numerical values for the thresholds.
]

= Introduction

A real zero of a Dirichlet $L$-function very close to one can obstruct effective estimates for the distribution of primes. One approach is to exclude such a zero using a lower bound on its distance from one; another is to retain its contribution explicitly and exploit the sign of its residue. For exponential polynomials of weighted twisted prime sums, the second approach permits a useful estimate: over a continuous logarithmic band no single real frequency can align a negatively signed exponential integral with the positive real axis without a quantitative loss.

This paper establishes that loss and its consequences. Section 2 proves the phase inequality, the stability of a truncated exponential polynomial, and an abstract integrated estimate. Theorems 3.1 and 3.3 apply these results to prime-band sums and to common conductor weights, respectively. Section 4 proves the transfer to the distribution estimate (D1) of Preprint I [1] from individually specified effective analytic inputs. The consequent effectivity of the factorization result of [1] is stated relative to its remaining arguments.

Let $N>=2$, $L=ln N$ and $L_N[alpha,c]=exp((c+o(1))L^alpha(ln L)^(1-alpha))$ as $N$ tends to infinity. For the finite and numerical aspects of arithmetic estimates, Appendix A develops a masked quadratic moment criterion that needs only a bounded second moment, not a variance tending to zero. Appendix B proves uniform complex block bounds and absolute finite-precision Taylor estimates for a convolution density. Appendices C and D give results in precisely defined resource and structural models. These supplementary statements do not require the analytic conclusions of Sections 2–4.

== Effectivity and scope

Throughout, an effective bound $O_(J,D)(f(d))$ means that one can in principle compute a constant and a sufficient lower threshold for $d$ from the fixed parameters (and the constants in the cited effective inputs). It does not mean that a numerical threshold is tabulated here, or that its value is small. We use explicit elementary constants where indicated, while leaving the classical analytic constants in effective asymptotic form. No numerical onset estimate for the complete algorithm of [1] is asserted.

The central analytic estimates are proved from classical effective zero-free regions and large-sieve theory; the distribution and complexity corollaries have the additional dependencies stated in Section 4. A finite-moment assertion is not a proof of an arithmetic application without its moment hypotheses, and an inequality in an abstract cost model is not a lower bound for all factorization algorithms.

= Phase suppression on a continuous band

We begin with a uniform inequality on a continuous band and estimates for a truncated exponential series. Proposition 2.3 gives the resulting integrated attenuation for abstract complex sums; Section 3 verifies its hypotheses for twisted prime sums.

== Uniform band-phase inequality

*Lemma 2.1 (band-phase loss).* For real $alpha >= 14$, $delta >= 0$ and $theta in RR$, define
$
  Lambda(alpha) = integral_(1/2)^1 e^(alpha y) (dif y)/y,
  quad Z(a,theta) = integral_(1/2)^1 e^((a+i theta)y) (dif y)/y .
$
Then
$
  Lambda(alpha) + op("Re") Z(alpha-delta,theta)
  >= (Lambda(alpha))/(5 alpha^2).
$

*Proof.* Write $Delta$ for the left-hand side. On $[1/2,1]$,
$
  e^(alpha y)+e^((alpha-delta)y)cos(theta y)
  &= e^(alpha y)-e^((alpha-delta)y) \
  &quad + e^((alpha-delta)y)(1+cos(theta y)) .
$
Both terms on the right are nonnegative. If $delta >= alpha^(-2)$, then
$
  1-e^(-delta y) >= 1-e^(-1/(2 alpha^2)) >= 1/(4 alpha^2).
$
Here $1-e^(-x)>=x/2$ for $0<=x<=1$, by integration of $e^(-t)>=1-t$. Thus $Delta>=Lambda(alpha)/(4 alpha^2)$.

Suppose now that $delta < alpha^(-2)$. The inequality $e^(-1/196)>=1-1/196>99/100$ and $1/y>=1$ give
$
 Delta >= 99/100 integral_(1/2)^1 e^(alpha y)(1+cos(theta y)) dif y .
$
Also $Lambda(alpha)<2e^alpha/alpha$. If $abs(theta)<=pi/2$, the cosine is nonnegative on the band. This gives $Delta >= (99/200)Lambda(alpha)$.

For $abs(theta)>pi/2>3/2$, direct integration of the cosine gives
$
 integral_(1/2)^1 e^(alpha y)(1+cos(theta y)) dif y
 >= e^alpha/alpha
 (1-e^(-alpha/2)-(1+e^(-alpha/2))/sqrt(1+theta^2/alpha^2)).
$
The polynomial identity
$
 (alpha^2-1)^2(4alpha^2+9)-4alpha^6
 =alpha^4-14alpha^2+9>0
$
for $alpha>=14$ implies $1/sqrt(1+theta^2/alpha^2)<1-alpha^(-2)$. Furthermore $alpha^2e^(-alpha/2)$ decreases for $alpha>=4$ and $e^7>sum_(j=0)^8 7^j/(j!)=4605383/5760>4 dot 14^2$. Therefore $4alpha^2e^(-alpha/2)<1$, and the preceding bracket is at least
$
  1/alpha^2-2e^(-alpha/2)+e^(-alpha/2)/alpha^2
  >= 1/(2alpha^2).
$
It follows that $Delta>99 Lambda(alpha)/(400alpha^2)>Lambda(alpha)/(5alpha^2)$, proving the lemma. #h(1fr) $square$

The sign in this statement is essential: it is an estimate on the real part of a *negative* band integral. It requires no lower bound for $delta$ other than nonnegativity.

== Truncated exponential estimates

Let $d>=100$ be an integer and $j$ an integer satisfying $3950d<=j<=4130d$. The solution $alpha_j>0$ of $integral_(1/2)^1 e^(alpha_j y)dif y=j$ exists and is unique by strict monotonicity and continuity of the integral. Set $Lambda_j=Lambda(alpha_j)$ and put
$
 P_d(z)=sum_(3500d<=k<=10000d) z^k/(k!).
$
Then $j<=Lambda_j<=2j$. Also $alpha_j>14$ (the defining integral at 14 is less than $e^14/14<3^14/14<395000$). Uniformly for these $j$, the equation $e^(alpha_j)(1-e^(-alpha_j/2))=j alpha_j$ yields $alpha_j=ln d+O(ln ln d)$, with effective constants. Indeed the factor in parentheses is bounded above and below by positive constants, so $alpha_j=ln j+ln alpha_j+O(1)$; for large $j$, this first gives $alpha_j=O(ln j)$ and then the stated estimate.

*Lemma 2.2 (truncation and stability).* Suppose $z,w in CC$, $abs(z),abs(w)<=Lambda_j+1$ and $abs(w-z)<=epsilon$, where $epsilon>=0$. Then
$
 abs(P_d(z)) &<= abs(z)^2 e^(abs(z)), \
 abs(P_d(w)-P_d(z))
 &<= 2e epsilon (abs(z)^2+epsilon^2)e^(Lambda_j), \
 abs(P_d(z)) &<= e^(op("Re") z)+2e^(Lambda_j-25d).
$

*Proof.* The first inequality follows by bounding $k!$ below by $(k-2)!$. For the second, put $M=max(abs(z),abs(w))$. The identity for the difference of two powers gives $abs(w^k-z^k)<=k epsilon M^(k-1)$. Since $k>=3$, summing after division by $k!$ gives $epsilon M^2 e^M$. Use $M<=Lambda_j+1$ and $M^2<=(abs(z)+epsilon)^2<=2(abs(z)^2+epsilon^2)$.

For the third inequality let $r=Lambda_j+1$, $K_("-")=3500d$, $K_("+")=10000d$, and define $g(x)=1-x+x ln x$ for $x>0$. Direct integration of $g'(x)=ln x$ gives
$
 g(x)>=cases(
   (1-x)^2/2 & "if " 0<x<=1,
   (x-1)^2/(2x) & "if " x>=1.
 )
$
For the first case use $-ln u>=1-u$ for $u<=1$; for the second use $ln u>=(u-1)/x$ when $1<=u<=x$. A geometric tilt of the exponential series gives
$
 sum_(k<K_("-")) r^k/(k!) <= exp(r-r g(K_("-")/r)),
 quad
 sum_(k>K_("+")) r^k/(k!) <= exp(r-r g(K_("+")/r)).
$
To see this explicitly, for the lower sum choose $lambda=K_("-")/r<1$, use $lambda^k>=lambda^(K_("-"))$ and sum the exponential series at $lambda r$; for the upper sum take $lambda=K_("+")/r>1$ and use $lambda^k>=lambda^(K_("+"))$.

Since $3950d<=r<=8261d$, the lower tilt saves at least
$
 (r-K_("-"))^2/(2r)>=(450^2/7900)d>25.6d ,
$
where $(r-K_("-"))^2/r$ increases for $r>=K_("-")$. The upper tilt saves at least
$
 (K_("+")-r)^2/(2K_("+"))>=(1739^2/20000)d>151d .
$
As $d>=100$, both tails are bounded by $e^(Lambda_j-25d)$. Subtract them from the exponential series $e^z$ and use the triangle inequality. #h(1fr) $square$

== Abstract integrated attenuation

*Proposition 2.3 (integrated attenuation).* Let $I_d$ be a finite index set. For each $ell in I_d$, associate an integer $j_ell in [3950d,4130d]$, a bounded interval $T_ell subset RR$, and a measurable function $S_ell:T_ell -> CC$. Suppose that the following hold for all sufficiently large $d$:

- $abs(S_ell(t))<=Lambda_(j_ell)+1$.
- Either $abs(S_ell(t))<=1$ throughout its interval, or there are $delta_ell>=0$ and a real measurable function $theta_ell(t)$ with $abs(S_ell(t)+Z(alpha_(j_ell)-delta_ell,theta_ell(t)))<=1$ throughout that interval.
- For a fixed $A_0$, the total square integral satisfies $sum_(ell in I_d) integral_(T_ell) abs(S_ell(t))^2 dif t <=d^(A_0)$.

Then for every fixed $D>0$,
$
 sum_(ell in I_d) e^(-Lambda_(j_ell))
   integral_(T_ell) abs(P_d(S_ell(t))) dif t
   = O_D(d^(-D)).
$
On replacing each $S_ell$ by a measurable $S'_ell$ with uniform absolute difference at most $epsilon>=0$ and $abs(S'_ell)<=Lambda_(j_ell)+1$, the same conclusion follows if $epsilon$ and $epsilon^3 sum_ell abs(T_ell)$ both decay superpolynomially in $d$. Here $abs(T_ell)$ denotes interval length. All the implications are effective whenever the hypotheses and their thresholds are effective.

*Proof.* In the first alternative the quadratic prefactor gives
$
 e^(-Lambda_j)abs(P_d(S))<=e^(1-Lambda_j)abs(S)^2.
$
In the second, Lemma 2.1 gives $op("Re")S<=Lambda_j-Lambda_j/(5alpha_j^2)+1$. The upper bound from truncation, together with $Lambda_j>=3950d$ and $d/alpha_j^2 -> infinity$, shows that for all large $d$,
$
 e^(-Lambda_j)abs(P_d(S))<=2e^(-700d/alpha_j^2).
$
For $abs(S)>1$, multiply this bound on the right by $abs(S)^2$; for $abs(S)<=1$, apply the first, quadratic estimate instead. Thus either alternative gives an integrand bounded by $2e^(-700d/alpha_max^2)abs(S)^2$, where $alpha_max=max_(3950d<=j<=4130d)alpha_j$. The square-integral hypothesis then implies the result since $alpha_max=O(ln d)$ and $d/ln^3 d -> infinity$.

The perturbation inequality contributes at most $2e epsilon d^(A_0)+2e epsilon^3 sum_ell abs(T_ell)$ to the total normalized integral; both terms decay faster than every power of $d$ under the extra hypotheses. #h(1fr) $square$

= Effective prime-band estimates and conductor weights

== Approximation at polynomial conductors

We specialize the analytic estimates of Section 2 to the parameter regime of Section 10 of [1]. The exceptional term will be retained in the approximation. We use the effective classical zero-free region with its possible simple real exceptional zero, the effective Vinogradov–Korobov regions for Dirichlet functions and the zeta function [2, (3.3) and (1.1)], and the classical local logarithmic-derivative and truncated Perron estimates [3]. No lower bound for the distance of an exceptional real zero from one is needed.

Let $d>=100$ be an integer, $K=d ln d$, $10^13 K<=b<=10^18 K$, $B=e^b$, $T=B^(1/3)$ and $H=B^(1/20)$. Let $cal(J)$ denote the primes in $[sqrt(B),B]$. For $3950d<=j<=4130d$ use the previously defined $alpha_j,Lambda_j$ and set $sigma_j=1-alpha_j/b$. For a primitive Dirichlet character $xi$ of conductor $h$ (including conductor one) let
$
  S_(xi,j)(t)=sum_(p in cal(J)) xi(p) p^(-sigma_j+i t),
  quad Z_j(t)=Z(alpha_j,b t).
$

*Theorem 3.1 (effective prime-band alternatives).* _For each fixed $J,D>0$, uniformly for $h<=d^J$, all indicated $j$ and $abs(t)<=T$, the following alternatives hold, with effective error constants and thresholds:_

- _For conductor one, $S_(1,j)(t)=Z_j(t)+O_(J,D)(d^(-D))$._
- _For each nonprincipal primitive character there is either the approximation $S_(xi,j)(t)=O_(J,D)(d^(-D))$ throughout the frequency range, or there is a simple real zero $beta$ of its Dirichlet function, and throughout that range_
$
  S_(xi,j)(t)=-Z(alpha_j-(1-beta)b,b t)+O_(J,D)(d^(-D)).
$
_The choice of alternative depends on the character and the scale, not on $t$ or $j$._

*Proof.* Write $w=b^(-3/4)$ and $U=B^4$. For sufficiently large $d$, the effective zero-free regions exclude nonreal zeros in the rectangle with real part at least $1-2w$ and absolute imaginary part at most $3U$. In fact, above height ten the reciprocal of the zero-free width is bounded by a constant times $ln(2h)+(ln(3U))^(2/3)(ln ln(3U))^(1/3)=o(b^(3/4))$, uniformly for $h<=d^J$. At lower heights the classical effective width is of order $1/ln(12h)$, again larger than $2w$ for effectively large $d$. It allows only a possible simple real zero of a real primitive character. For the zeta function the corresponding region has no zero. These statements require only per-character uniqueness of the possible exception, not uniqueness across the whole family of conductors. There is no primitive nonprincipal character of conductor two.

For $sqrt(B)<=x<=B$ a half-integer initially, apply truncated Perron inversion on the segment with real part $c=1+1/b$ and heights $-U$ and $U$ to the series $-L'_xi(s-i t)/L_xi(s-i t)$. Its coefficients are $Lambda_("vM")(m)xi(m)m^(i t)$, where $Lambda_("vM")$ is the von Mangoldt function. The error is bounded by a constant times
$
  1/U sum_(m>=2) (ln m)(x/m)^c / abs(ln(x/m))
  =O(x b^2/U).
$
For $m$ outside $(x/2,2x)$ this follows from absolute convergence and $x^c<=e x$; the series $sum_(m>=2)(ln m)m^(-c)$ is $O(b^2)$ by integral comparison. Inside the interval, the logarithm in the denominator has absolute value bounded below by a constant times $abs(x-m)/x$. The distances from a half-integer are at least $1/2$, and their reciprocal sum is $O(b)$. These estimates prove uniformity of the truncation error in $t$.

If no exceptional zero lies to the right of $1-3w/2$, shift the contour to real part $1-w$. Otherwise shift it to real part $1-7w/4$, crossing just the exceptional zero (translated to imaginary part $t$). In the first case any exceptional zero is at least $w/2$ from the new vertical line; in the second the exceptional zero is at least $w/4$ to its right and every other zero in the rectangle is at least $w/4$ to its left. The pole of the principal function is crossed and handled separately. On both horizontal segments, the translated exceptional zero or pole is far in imaginary part because $abs(t)<=T=o(U)$. All other locally relevant zeros are separated horizontally by at least $w/4$. The local logarithmic-derivative formula and local zero count at shifted heights of size at most $U+T+1$ now give an effective bound $O_J(b/w)=O_J(b^(7/4))=O_J(b^3)$ on the three new edges. Here the local zero count and the regular term in that formula are $O(ln(2h(3+U+T)))=O_J(b)$; the pole term for the principal function satisfies the same bound on these edges. The zero-free rectangle includes the unit margin for the local formula.

Integration of $x^s/s$ on the new vertical edge costs $O_J(x b^4 exp(-b^(1/4)/2))$, since $ln x>=b/2$ and the integral of $1/abs(s)$ up to height $U$ is $O(b)$. The two horizontal integrals cost $O_J(x b^3/U)$. A principal pole contributes $+x^(1+i t)/(1+i t)$, whereas the simple exceptional zero contributes $-x^(beta+i t)/(beta+i t)$: the signs are opposite for the negative logarithmic derivative. Thus, writing $A_xi(x,t)=sum_(m<=x)Lambda_("vM")(m)xi(m)m^(i t)$, we have
$
  A_xi(x,t)=R_xi(x,t)+O_J(x b^4 exp(-b^(1/4)/2)),
$
where $R_xi$ is the positive pole term, zero, or the negative zero term according to the three cases above. Allowing an arbitrary real endpoint changes the summatory function by $O(b)$ upon passage to a neighboring half-integer (with an immaterial unit enlargement of the initial interval). The derivative in $x$ of either residue expression has modulus at most one, so the change in that expression is also bounded. These errors are absorbed for the present range of $x$.

Prime powers of exponent at least two contribute $O(sqrt(x)b^2)$, which is absorbed in the error. Partial summation with the *real* weight $f(x)=x^(-sigma_j)/ln x$ gives the prime-band sum. No derivative in this step acts on the oscillatory twist. For example $f(x)R'_xi(x,t)$ in the exceptional case is $-x^(beta-1-sigma_j+i t)/ln x$, with the residue denominator canceled by differentiation. Substitution $x=B^y$ transforms the integral of that term into $-Z(alpha_j-(1-beta)b,b t)$. The principal term gives $Z_j(t)$, and the zero case has no main integral. Uniformly $sigma_j$ lies in $(0,1)$ for large $d$. The boundary contributions from the error and the integral of $x abs(f'(x))$ are bounded using $x^(1-sigma_j)<=e^(alpha_j)$ and $integral_(sqrt(B))^B dif x/(x ln x)=ln 2$. Even allowing an extra factor of $b$, the resulting error is $O_J(e^(alpha_j)b^5 exp(-b^(1/4)/2))$. Inclusion or exclusion of an endpoint prime changes the result by at most $O(e^(alpha_j) B^(-1/2))$. Since $e^(alpha_j)=O(d^2)$, both bounds are effectively smaller than any fixed negative power of $d$. #h(1fr) $square$

*Consequence for all conductors.* At $t=0$ the conductor-one approximation gives $S_(1,j)(0)<=Lambda_j+1$ for effectively large $d$. The triangle inequality therefore gives the same bound on $abs(S_(xi,j)(t))$ for every conductor and every real $t$, and also after removal of any subset of the primes. No uniform nonprincipal approximation at large conductors is required for this norm bound.

== An effective integrated estimate and common weights

We use the classical multiplicative large sieve [4]: for coefficients $a_m$ supported in an interval of at most $V$ integers, the sum of $abs(sum_m a_m xi(m))^2$ over primitive characters of conductor at most $Q$ is $O((V+Q^2)sum_m abs(a_m)^2)$, with an absolute effective constant. In particular it applies to intervals not starting at one.

*Lemma 3.2 (integrated square bound).* _For each indicated $j$,_
$
  sum_(h<=H) sum_(xi mod h)^ast integral_(-T)^T abs(S_(xi,j)(t))^2 dif t
     = O(e^(2alpha_j)b^2),
  quad integral_RR abs(Z_j(t))^2 dif t=O(e^(2alpha_j)/b).
$

*Proof.* Partition the band into $O(b)$ dyadic intervals $[X,2X)$, with $X>=sqrt(B)/2$. For one interval use $a_m=m^(-sigma_j)$ at its primes and zero elsewhere. Define $F_xi(v)=sum_(v<=ln m<=v+1/T) a_m xi(m)$. Its Fourier transform is the corresponding exponential sum (up to the sign of the Fourier variable) multiplied by the transform of an interval of length $1/T$. This multiplier has modulus at least $c/T$ for $abs(t)<=T$, for an absolute $c>0$. Plancherel bounds the integral on this frequency range by a constant times $T^2 integral_RR abs(F_xi(v))^2 dif v$. For any fixed $v$ only an integer interval of length $O(X/T+1)$ can occur. Apply the large sieve there and integrate in $v$, noting that each integer occurs for a set of $v$ of length $1/T$. The result, summed over characters, is at most
$
  O((X+T H^2)sum_m abs(a_m)^2)=O(e^(2alpha_j)),
$
using $T H^2=B^(13/30)=o(sqrt(B))$ and $abs(a_m)<=e^(alpha_j)/X$ on this interval. Cauchy–Schwarz across the $O(b)$ intervals proves the first assertion. The second follows from Plancherel directly in the band integral, where the frequency is rescaled by $b$ and $1/y<=2$. #h(1fr) $square$

*Theorem 3.3 (effective phase-preserving conductor weights).* _Put $epsilon_0=d^5 B^(-1/2)$ and define for $1<h<=H$_
$
  e_1^("eff")(h)=d^4 sum_(3950d<=j<=4130d) sum_(xi mod h)^ast
    integral_(-T)^T (e^(-Lambda_j)abs(P_d(S_(xi,j)(t)))
      +2e epsilon_0(abs(S_(xi,j)(t))^2+epsilon_0^2)) dif t.
$
_Extend the weight by zero elsewhere. For effectively large $d$,_
$
  sum_h e_1^("eff")(h)<=d^40,
  quad sum_(1<h<=d^J)e_1^("eff")(h)=O_(J,D)(d^(-D))
$
_for every fixed $J,D>0$, effectively. In addition the integrand, without the common multiplier $d^4$, dominates $e^(-Lambda_j)abs(P_d(S'))$ for every sum $S'$ obtained by deleting primes from $S_(xi,j)(t)$ with total change at most $epsilon_0$._

*Proof.* The norm bound just proved and Lemma 2.2 give the pointwise domination. The first, quadratic estimate for $P_d$ bounds the first summand by $e abs(S_(xi,j)(t))^2$. Apply Lemma 3.2, use $epsilon_0<=1$, and count $O(H^2)$ primitive characters in total. The weight mass is bounded by
$
  O(d^5(e^(2alpha_max)b^2+epsilon_0^3 T H^2))<=d^40
$
for effectively large $d$. Here $epsilon_0^3 T H^2=d^15 B^(-16/15)$. For the small conductors $h<=d^J$, Theorem 3.1 supplies exactly the hypotheses of Proposition 2.3 on the entire interval $[-T,T]$: in the regular case the uniform modulus is at most one, and in the exceptional case the approximation error is at most one. Sum over the $O(d)$ values of $j$ and use the square-integral bound and $alpha_max=O(ln d)$. The first summand of the weight decreases faster than any power of $d$ on these conductors; the perturbation summand does so too by the explicit estimates above and $epsilon_0=d^5 B^(-1/2)$. This proves both inequalities. Neither the construction of the weight nor its proof calls for locating an exceptional zero. #h(1fr) $square$

= Transfer to a smooth-window distribution estimate

== Effective analytic inputs

Section 10 of [1] uses Siegel's theorem in the estimate (D3). Theorems 3.1 and 3.3 permit a proof of the distribution estimate (D1) without that step. We import the following components of [1], with effective constants independent of the nonprincipal form of (D3):

- the density lower bound and local density comparison (D4) from its Lemma 4;
- the ordered-product comparison, Fourier smoothing formula (D5), smoothing and endpoint comparisons, and principal continuous main-integral identity;
- the large-conductor estimate with the effective weights $e_2(h)$ of [1], and their bound $sum_h e_2(h)<=exp(10^7 K)$.

These are the analytical dependencies of Corollary 4.1. In particular, neither (D1) nor the nonprincipal estimate (D3) is imported. The integrated estimate (D6) is Lemma 3.2. The density $psi$ is defined by the convolution series in Appendix B, with kernel $w(x)=1/x$ on $[1/2,1]$ and zero elsewhere.

== Distribution theorem and effectivity consequence

*Corollary 4.1 (effective distribution estimate relative to [1]).* _Let $M,Y,I,q,v$ have the ranges of (D1) in [1]. Thus $M^99<=Y<=M^103$, the interval $I subset.eq [Y,2Y]$ has length $lambda Y$ with $lambda>=exp(-10^5K)$, $q<=M^2$, and $gcd(v,q)=1$. Let $cal(S)$ be the set of squarefree products of primes in the band with up to two prescribed exclusions. Define $P_I=integral_I psi((ln x)/b) dif x/b$, $E_1^("eff")(q)=sum_(h ∣ q)e_1^("eff")(h)$ and $E_2(q)=sum_(h ∣ q)e_2(h)$. Under the listed effective inputs, the distribution estimate_
$
 phi(q) abs({x in I ∩ cal(S): x ≡ v mod q})
  = P_I (1+O_F(d^(-F)+E_1^("eff")(q)+E_2(q)))
$
_holds for every fixed $F>0$ with effective constants, and the common nonnegative weights satisfy all the mass bounds of Sections 7 and 10 of [1]._ 

*Proof.* Choose the integer $j$ nearest to $(ln Y)/b$ as in (D4), and use $sigma=sigma_j$. The imported density comparison gives $Y^sigma lambda/P_I=O(b sqrt(d)e^(-Lambda_j))$. For the smoothing width $eta=B^(-1/8)$, the Fourier factor in (D5) is bounded by $O(lambda min(1,(eta abs(t))^(-8)))$. These are the only normalizations needed in the central frequency interval. 

An induced character modulo $q$ differs from its primitive character of conductor $h$ at band primes dividing $q$ and the optional exclusions. The number of these primes is at most $4 ln M/b+2=O(d)$ because of the admissible range of $(ln Y)/b$ in (D4). Each deleted summand has modulus at most $e^(alpha_j) B^(-1/2)$. For effectively large $d$ the total change is therefore at most $epsilon_0$. This verifies the structural hypothesis on deletions in Theorem 3.3 for every permitted lift. Since $b sqrt(d)=o(d^4)$, the normalized central contribution for each nonprincipal small conductor is bounded by a constant times $e_1^("eff")(h)$: apply the pointwise domination and sum over its primitive characters. Each primitive character has at most one lift to the fixed modulus $q$, and the sum over all $j$ in the definition makes this weight common to every choice of interval. Summing over the relevant divisors $h$ of $q$ gives $O(E_1^("eff")(q))$.

For the principal character Theorem 3.1 and the deletion bound give $abs(S'-Z_j)<=delta_d=O_A(d^(-A))+epsilon_0$ for arbitrary fixed $A>0$. One must not integrate a constant $delta_d^3$ over an interval of exponential length. Instead telescoping each power in the polynomial gives directly
$
  e^(-Lambda_j)abs(P_d(S')-P_d(Z_j))
  <= e delta_d (abs(S')+abs(Z_j))^2.
$
The square integral on the right, with the factor $delta_d$ omitted, is polynomial in $d$: use Lemma 3.2 for the conductor-one sum and the continuous integral, together with $integral_(-T)^T abs(S'-S_(1,j))^2 dif t<=2T epsilon_0^2$. This latter term is exponentially small. After multiplication by the normalizing $O(b sqrt(d))$, taking $A$ sufficiently large in terms of $F$ makes the principal central error $O_F(d^(-F))$.

On the complementary frequency range, the absolute norm bound gives $abs(P_d(S'))<=e^(Lambda_j+1)$ and $abs(P_d(Z_j))<=e^(Lambda_j)$. Each normalized integral there is bounded using the Fourier decay. Summing over at most $O(H^2)$ small-conductor characters (and the continuous main term) costs
$
  O(b sqrt(d) H^2 eta^(-8) T^(-7))
   =O(b sqrt(d) B^(-37/30)),
$
which is effectively negligible compared with every negative power of $d$. The smoothing and endpoint errors are effective by the imported comparisons; the exponential density margin and $H^2 eta=B^(-1/40)$ suffice for the small-conductor smoothing. The smoothed principal continuous term is the smoothed main integral by the imported identity. Restoring the original interval and squarefree convention and adding the imported large-conductor estimate now proves the formula. The two weighted mass bounds for $e_1^("eff")$ follow from Theorem 3.3; the $e_2$ bound is unchanged. #h(1fr) $square$

*Corollary 4.2 (conditional effectivity of the time–space theorem of [1]).* _Assume the inputs of Corollary 4.1 and the correctness and effectiveness of the remaining proofs of [1], independent of the nonprincipal estimate (D3). Then the conclusions $T(N)<=L_N[2/3,O(1)]$ and $S(N)<=L_N[1/3,O(1)]$ of [1] hold with effective onset._

*Proof.* Corollary 4.1 supplies the effective distribution estimate (D1) and the required common weight bounds. The stated remaining results of [1] may then be applied with their effective constants and thresholds. No assumption on the distance of a real exceptional zero from one, beyond the classical sign and location properties used in Theorem 3.1, occurs in this implication. #h(1fr) $square$

= Dependencies and proof status

The analytic results use classical effective zero-free regions, the local logarithmic-derivative and Perron estimates, and the multiplicative large sieve [2–4]. The effective density and smoothing inputs and the large-conductor contribution from [1] are required in Corollary 4.1; the remaining theorems of [1] are additionally required in Corollary 4.2. No independent verification of the full algorithm of [1] is asserted. The finite and approximation results in the appendices have their own stated hypotheses; verifying a particular arithmetic matrix or numerical coefficient oracle requires additional estimates. In particular, the absolute scalar Taylor approximation does not by itself control numerical conditioning of an orthonormal basis or quadrature of composed functions.

#block(breakable:false)[
#set text(size:10pt)
#set par(justify:false,leading:.50em)
#table(columns:(1.55fr,2.4fr),align:left,inset:6pt,
 table.header([*Result*],[*Proof and dependencies*]),
 [Lemmas 2.1–2.2; Proposition 2.3],[Elementary and finite estimates; explicit hypotheses in Proposition 2.3.],
 [Theorem 3.1; Lemma 3.2; Theorem 3.3],[Proved from the cited classical effective analytic results.],
 [Corollary 4.1],[Effective distribution estimate, relative to the listed analytic inputs of [1].],
 [Corollary 4.2],[Requires in addition the correctness and effectiveness of the remaining arguments of [1].],
 [Appendix A],[Proved finite statements under the given moment, counting or occupancy hypotheses. Arithmetic specialization is conditional.],
 [Appendix B],[Proved scalar absolute-error bounds, not a full coefficient oracle.],
 [Appendices C–D],[Model-specific inequalities, not unrestricted complexity lower bounds.],
)
]

The mathematical proofs are given in the text. No Lean kernel verification or independently audited formal supplement is claimed for this manuscript. No numerical values for the effective asymptotic onset thresholds in Sections 3–4 are supplied. Citations to [1] refer to Hexagon preprint `2612.04828v1` (20 December 2026). A complete independent specialist review of these analytical arguments and the imported results remains necessary. No priority claim is made.

#set heading(numbering: none)

= Appendix A. A masked finite-moment certificate

The following results concern finite probability spaces and weighted matrices. Their arithmetic specialization requires independently established moment and matrix hypotheses.

== A.1 Pointwise certificate and mean bound

*Theorem A.1 (masked quadratic potential).* _Let $Omega = {0, 1}^ell$ have the uniform probability measure, and let $cal(B) subset.eq Omega$ have density $alpha_(cal(B)) > 1/16$. On $cal(B)$ let $Z, Q >= 0$, and suppose for nonnegative $eta_1, eta_2, eta_3$ that_
$
  bb(E)_(cal(B))[Z] >= 1 - eta_1, quad
  bb(E)_(cal(B))[Z^2] <= 4 + eta_2, quad
  bb(E)_(cal(B))[Q] <= eta_3.
$
_Define $tilde(Psi)$ on $Omega$ by_
$
  tilde(Psi)(s) = cases(
    Z(s) - Z(s)^2/16 - 1/2 - 8 Q(s) & "if" s in cal(B),
    0 & "otherwise".
  )
$
_If $eta_1 + eta_2/16 + 8 eta_3 <= 1/20$, then $bb(E)_Omega[tilde(Psi)] > 1/80$. Moreover, $tilde(Psi)(s)>0$ implies_
$
  s in cal(B), quad 1/2 < Z(s) < 16, quad Q(s) < 7/16.
$

*Proof.* The mask gives the exact equality of the global mean with the box mean multiplied by $alpha_(cal(B))$. Consequently
$
  bb(E)_Omega[tilde(Psi)]
    &>= alpha_(cal(B))(1/4 - eta_1 - eta_2/16 - 8 eta_3) \
    &>= alpha_(cal(B))/5 > 1/80.
$
Positive potential is impossible outside $cal(B)$. Inside the box, positivity first implies $Z > 1/2$ by discarding the two nonpositive terms $-Z^2/16$ and $-8Q$. It also implies $Z - Z^2/16 > 0$, so $Z<16$. Finally
$
  Z - Z^2/16 = 4 - (Z - 8)^2/16 <= 4.
$
It follows that $8 Q < 4 - 1/2$, which proves $Q < 7/16$. #h(1fr) $square$

The density hypothesis holds for any four-dimensional integer box of the following form: for each positive integer side length $U$, its binary encoding uses $ceil(log_2 U)$ bits, and the density of $[0,U)$ among the encoded integers exceeds $1/2$. This includes $U=1$, for which the density is one. Four independent coordinates give density greater than $1/16$.

*The role of the mask.* Write $mu = bb(E)_(cal(B))[Z - Z^2/16 - 1/2 - 8Q]$. If $Z$ and $Q$ are both extended by zero off the box but the constant term is not masked, the resulting mean is
$
  alpha_(cal(B)) mu - (1-alpha_(cal(B)))/2.
$
For $mu > -1/2$ it is negative exactly when $alpha_(cal(B)) < 1/(1+2mu)$. For example, $Z=1$, $Q=0$ and $alpha_(cal(B))=5/8$ give the strictly positive unmasked mean $11/128$. Masking all terms avoids a potentially negative contribution outside the box.

== A.2 An elementary product bound

The following elementary product bound is useful in applications.

*Lemma A.2 (product bound).* For every integer $M>=5$,
$
  product_(m=5)^M (1+4/m^2)
   <= exp(4 sum_(m=5)^M 1/m^2)
   <= exp(4 integral_4^M x^(-2) dif x) < e < 3.
$
*Proof.* The first inequality uses $1+t<=e^t$ and the second uses monotonicity of $x^(-2)$. In the infinite limit the product is at most $e<3$. Thus the product over primes greater than three is also less than three. #h(1fr) $square$

This estimate alone does not establish that the second moment in an arithmetic application is bounded by the prime product.

== A.3 Specialization to the moments stated in Preprint I

In the notation of Lemma 5 and the Euler-product comparison in Sections 7–9 of [1], the imported arithmetic moment statements are $bb(E)Z_0=1+o(1)$ and $bb(E)Z_0^2=Gamma(u,m)+o(1)$, where $1<=Gamma(u,m)<=product_(p>3)(1+4/p^2)$ and the mean is taken on its finite box. The product lemma above bounds the latter by $e<3$. These moment conclusions do not require variance concentration. If these imported estimates are uniform and effective under Corollary 4.1 and the remaining hypotheses of [1], then for every nonnegative penalty $Q$ whose actual box mean has an effective bound $o(1)$, the masked potential theorem applies with $Z=Z_0$ for effectively large sizes. In particular its mean on the dyadic box is larger than $1/80$, so there exists a point with positive potential and the stated pointwise bounds. This is a relative finite-moment implication. It does not establish a bound for the mean of an independently constructed penalty, or the resources required to evaluate it.

== A.4 Conditional averages with fixed coefficient perturbations

*Proposition A.3 (stability of greedy conditional averaging).* _Let $F: Omega -> RR$ have a finite representation $F = sum_(j=1)^m c_j I_j$, where $I_j: Omega -> {0,1}$. Fix dyadic values $hat(c)_j$ with $abs(hat(c)_j - c_j)<=epsilon$. For every binary prefix $pi$ of length $k$, suppose the counts_
$
  C_j(pi)=abs({s in Omega: s " extends " pi, I_j(s)=1})
$
_are given exactly. Put_
$
  S(pi)=2^(k-ell) sum_(j=1)^m hat(c)_j C_j(pi).
$
_A leaf $s_star$ obtained by recursively choosing a child with the larger value of $S$ satisfies_
$
  F(s_star) >= bb(E)_Omega[F] - 2m epsilon.
$

*Proof.* Define $hat(F)=sum_(j=1)^m hat(c)_j I_j$. For every point $s$, $abs(hat(F)(s)-F(s))<=m epsilon$, by the triangle inequality and $abs(I_j(s))<=1$. The number of completions of a prefix of length $k$ is $2^(ell-k)$. Thus $S(pi)$ is exactly the conditional mean of $hat(F)$ on that prefix. In particular, whenever $k<ell$,
$
  2 S(pi)=S(pi 0)+S(pi 1),
$
so the larger child has value at least $S(pi)$. By induction along the chosen path, $hat(F)(s_star)=S(s_star)>=S(emptyset)=bb(E)[hat(F)]$. The uniform perturbation estimate bounds the difference between $hat(F)$ and $F$ at the leaf and at the initial mean, giving the conclusion. #h(1fr) $square$

In the masked theorem, if $F=tilde(Psi)$ and $m epsilon<=1/320$, the proposition guarantees $F(s_star)>1/160$. The error does not have a factor proportional to the number of bits, because the same perturbed coefficients define all the prefix averages. This is a finite conditional statement: obtaining the counts, representing the required indicators, and certifying the coefficient error budget are separate problems, for which the proposition claims no complexity guarantee.

== A.5 Centering under an approximate product law

*Lemma A.4 (second moment under pairwise total-variation control).* _Let $cal(R)$ be a finite index set. For each $r in cal(R)$ let $nu_r>=0$ and let $X_r$ take values in $[0,d]$. For every $r$ fix a model law on $[0,d]$ of mean $m_r$; assume that, for distinct $r,s$, the actual joint law of $(X_r,X_s)$ has total-variation distance at most $delta$ from the product of their two model laws. Then_
$
  bb(E)[(sum_r nu_r(X_r-m_r))^2]
    <= d^2 sum_r nu_r^2 + 2 delta d^2 (sum_r nu_r)^2.
$

*Proof.* Each centered variable has absolute value at most $d$. For distinct indices the test function $(x-m_r)(y-m_s)$ is bounded in absolute value by $d^2$ and has mean zero under the product law, by independence and the model centering. With the convention that total variation is half the $ell^1$ distance, its actual mean has absolute value at most $2delta d^2$. Expanding the square and bounding the diagonal terms by $d^2 sum_r nu_r^2$ gives the result. #h(1fr) $square$

This lemma requires pairwise approximation to the indicated product laws, not equality of the actual finite-box mean and a model mean. The quantities $m_r$ are model expectations. If both expressions on its right tend effectively to zero in an application, then the centered weighted second moment tends effectively to zero as well. Any arithmetic application must separately establish the stated distribution hypotheses.

== A.6 A weighted deletion estimate

The normalization of a squared error cannot be justified merely by a bound on the number of nonzero coordinates per column. The following finite lemma makes an additional occupancy assumption explicit.

*Lemma A.5 (weighted deletion with residue-class occupancy).* _Take a contiguous interval of $A$ integer marks, and choose a set $E$ of its deleted marks. For each mark $a$ let $w_a in [0,W]$ and let $u_a$ be a vector with $q$ designated real coordinates of absolute value at most $H_0$, and finitely many designated finite coordinates taking values in ${0,1}$, at most $k$ of which can be nonzero. Each finite coordinate $j$ is supported on one residue class modulo a prime $r_j<=B$. Assume $A>=B^2$ and that distinct finite coordinates of the same prime have disjoint support. Associate to every finite coordinate $j$ a positive weight $nu_j>=1/r_j$._

_Put $D = A^(-1) sum_(a in E) w_a u_a u_a^⊤$. Define $omega_(j j)=nu_j$ for finite diagonal entries. For distinct finite coordinates define $omega_(j k)=nu_j nu_k$; for a mixed entry use the weight $nu_j$ of its finite coordinate, and for a real–real entry use $omega_(j k)=1$. Then_
$
  sum_(j,k) (abs(D_(j k))^2)/(omega_(j k))
  <= 2 W^2 max(1,H_0^2)(q H_0 + k)^2 abs(E)/A.
$

*Proof.* For any residue class modulo an integer $R<=B^2$, at most $A/R+1 <= 2A/R$ of the marks belong to the class. In the case of two distinct primes, the Chinese remainder theorem identifies their simultaneous incidence with one residue class modulo their product (or a subset of that class). Distinct finite coordinates at the same prime contribute zero by disjointness. For the other cases use $R=1$ for real–real entries, the single prime for a finite diagonal or mixed entry, and the product of the two primes for distinct-prime finite entries. The entrywise bounds following from these occupancy counts are
$
  abs(D_(j k))/omega_(j k) <= 2W max(1,H_0^2).
$
For example, for two distinct primes $abs(D_(j k))<=2W/(r_j r_k)$ while $omega_(j k)>=1/(r_j r_k)$. A mixed entry has numerator bounded by $2 W H_0/r_j$ and denominator at least $1/r_j$; a finite diagonal has the bound $2W/r_j$ before normalization. Absolute summation over all entries gives
$
  sum_(j,k) abs(D_(j k))
    &<= 1/A sum_(a in E) w_a (sum_j abs(u_(a j)))^2 \
    &<= W(q H_0+k)^2 abs(E)/A.
$
Multiplying this inequality by the uniform upper bound for $abs(D_(j k))/omega_(j k)$ proves the claimed quadratic estimate. #h(1fr) $square$

For matrices with positive entry weights $omega_(j k)$, the weighted squared norm $sum_(j,k) abs(D_(j k))^2/omega_(j k)$ is the Euclidean squared norm of the array after dividing each entry by $sqrt(omega_(j k))$. Consequently an additional comparison error can be combined with a deletion error by the usual triangle inequality. If finite diagonal errors have a bound $sum_j abs(Delta_(j j))^2/nu_j <= E_0$ and the total finite weight has bound $sum_j nu_j<=M_0$, weighted Cauchy–Schwarz gives $sum_j abs(Delta_(j j)) <= sqrt(E_0 M_0)$.

The matrix lemma provides a conditional normalization argument. Its application requires verification of the occupancy hypotheses for the actual matrix; no resource bound for an arithmetic procedure is inferred from this lemma.

= Appendix B. A half-interval Taylor theorem for a convolution density

This section concerns an isolated real and complex analytic approximation problem. Its conclusions do not include a complexity bound for any family of quadrature integrals or any complete number-theoretic coefficient oracle.

== B.1 Convolution identity and analytic blocks

Let $w(x)=1/x$ on $[1/2,1]$ and $w(x)=0$ outside that interval. Put
$
  psi(x)=sum_(j≥1) w^(ast j)(x)/j!.
$
Here $ast$ denotes additive convolution on $RR$. The sum is locally finite since the $j$-fold convolution is supported in $[j/2,j]$. Values assigned to $w$ at its two endpoints are immaterial to convolution integrals. Multiplication by $x$ is the sum of the $j$ integration variables, so symmetry gives $x w^(ast j)(x)=j ((x w) ast w^(ast(j-1)))(x)$ for $j≥2$, where $(x w)(t)=t w(t)$. Consequently
$
  x psi(x)=x w(x)+integral_(1/2)^1 psi(x-t) dif t .
$
Thus $psi=0$ on $x<1/2$, and $psi(x)=1/x$ on $1/2<x<1$. For $x>1$ the integral term is continuous, since it is an integral of a locally integrable function over a moving interval. In particular $psi(1^+)=0$, whereas $psi(1^-)=1$. There is also a jump at $1/2$. Point values at these breakpoints will always be specified by one-sided limits.

For an integer $k≥0$, let $m_k=(2k+1)/4$, and write $F_k(u)=psi(m_k+u)$ on the open real block $|u|<1/4$. The two initial functions are $F_0=0$ and $F_1(u)=(3/4+u)^(-1)$. For $k≥2$ the delay identity gives on the open block
$
  (m_k+u) F_k'(u)+F_k(u)=F_(k-1)(u)-F_(k-2)(u).
$
Indeed $x>1$ there and differentiating the integral with moving endpoints is valid inside the block, where the shifted arguments do not cross a breakpoint. Put $L_2=0$ and $L_k=F_(k-1)(1/4)$ for $k≥3$, using the continuous extensions from the blocks. Integration yields
$
  F_k(u) = ((m_k-1/4)L_k + integral_(-1/4)^u (F_(k-1)(v)-F_(k-2)(v)) dif v)/(m_k+u).
$
Inductively this formula defines a holomorphic continuation of each block to the disk $|u|<3/4$: both preceding functions are holomorphic there, the integral is path-independent, and $m_k+u$ does not vanish in the disk. Its restriction to the real block has the correct boundary value and solves the stated first-order equation. No claim is made that the analytic continuations of different blocks agree across their boundaries.

*Lemma B.1 (uniform block norm).* _If $M_k=sup_(|u|≤2/3)|F_k(u)|$, then $M_k≤16 dot 2^k$ for every $k≥0$._

*Proof.* The straight segment from $-1/4$ to any $|u|≤2/3$ has length at most $11/12$ and lies in the disk. Hence, for $k≥2$,
$
  M_k ≤ ((m_k+2/3)M_(k-1)+(11/12)M_(k-2))/(m_k-2/3).
$
For $k=2$ this formula is an upper bound because $L_2=0$; for larger $k$ use $|L_k|≤M_(k-1)$. Now $M_0=0$, $M_1≤12$, and successive substitution gives
$
  M_2 < 40, quad M_3 < 100, quad M_4 < 210,
$
so the claimed bound holds through $k=4$. For larger $k$, substituting the inductive bounds reduces the assertion to
$
  (m_k+2/3)/2 + 11/48 ≤ m_k-2/3,
$
which holds once $m_k≥59/24$, in particular for $k≥5$. #h(1fr) $square$

== B.2 Taylor coefficients and a uniform truncation bound

Write $F_k(u)=sum_(r≥0) a_(k,r)u^r$. Cauchy's estimate on the disk of radius $2/3$ and the block lemma give the explicit bounds
$
  |a_(k,r)|≤16 dot 2^k (3/2)^r,
  quad |sum_(r≥R)a_(k,r)u^r|≤128/5 dot 2^k (3/8)^R
$
for $|u|≤1/4$. Thus the asserted coefficient growth follows from a bound on the function, not merely from the distance to its possible singularities.

For $k≥2$, coefficient comparison in the differential equation gives
$
  m_k(r+1)a_(k,r+1)+(r+1)a_(k,r)
   = a_(k-1,r)-a_(k-2,r).
$
For numerical stability on the real block, let $t_(k,r)=4^(-r)a_(k,r)$, $q_k=1/(4m_k)≤1/5$, and define $d_(k,0)=0$ and
$
  d_(k,r+1)=q_k ((t_(k-1,r)-t_(k-2,r))/(r+1)-d_(k,r)).
$
Then $t_(k,r)=(-q_k)^r t_(k,0)+d_(k,r)$, and the boundary value at $u=-1/4$ determines the coefficient
$
  t_(k,0)=(1-q_k)(L_k-sum_(r≥1)(-1)^r d_(k,r)).
$
The geometric sum used here is $sum_(r≥0) q_k^r=1/(1-q_k)$, so there is no small divisor. All infinite sums converge absolutely. The basis blocks have $t_(0,r)=0$ and $t_(1,r)=(4/3)(-1/3)^r$.

== B.3 A finite-precision error theorem

*Theorem B.2 (absolute Taylor approximation).* _Let $R≥1$ and $p≥1$ be integers, and set $eta=2^(-p)$ and $theta=3/8$. Store the first $R$ scaled coefficients of each block as dyadic rationals, using the recurrence above with the boundary and inhomogeneous sums truncated at $R$. Each displayed recurrence or scalar multiplication followed by rounding may be evaluated with exact rational arithmetic on its current finite operands and rounded once with absolute error at most $eta$. Then there is an absolute effective constant $C$ such that the resulting polynomials $hat(F)_k(u)=sum_(0≤r<R)hat(t)_(k,r)(4u)^r$ satisfy_
$
  sup_(|u|≤1/4, u in RR) |hat(F)_k(u)-F_k(u)| ≤ C 4^k (theta^R+R eta).
$
_The constants and bounds are independent of $k,R,p$. Only the last two completed blocks and the current arrays are needed. The isolated coefficient calculation through block $k$ has bit time and workspace polynomial in $k,R,p$; the displayed inequality is for the polynomial with the stored coefficients, not for uncharged evaluation on unspecified real inputs._

*Proof.* Round each exact initial coefficient to within $eta$. For $k≥2$ approximate $L_k$ by zero if $k=2$, and otherwise by the exactly summed stored coefficients of block $k-1$. Define the error
$
  E_k=sum_(0≤r<R)|hat(t)_(k,r)-t_(k,r)|,
$
and let $D_k$ be the analogous accumulated error of the first $R$ inhomogeneous coefficients $d_(k,r)$. Addition of dyadics with common denominator is exact. Summing the absolute error inequalities for the inhomogeneous recurrence yields
$
  D_k ≤ q_k/(1-q_k)(E_(k-1)+E_(k-2))+R eta/(1-q_k).
$
Let $A_k$ be the absolute error in the truncated boundary value. The coefficient estimate gives $A_k≤E_(k-1)+C_1 2^k theta^R$ (with $A_2=0$). Moreover $d_(k,r)=t_(k,r)-(-q_k)^r t_(k,0)$ and $|t_(k,r)|≤16 dot 2^k theta^r$, so the omitted exact inhomogeneous tail is bounded by $C_2 2^k theta^R$. The formula for the new constant coefficient therefore gives
$
  |hat(t)_(k,0)-t_(k,0)| ≤ (1-q_k)(A_k+D_k+C_2 2^k theta^R)+eta.
$
After calculating this constant, calculate the remaining scaled coefficients directly from
$
  t_(k,r+1)=q_k((t_(k-1,r)-t_(k-2,r))/(r+1)-t_(k,r)),
$
rounding once per step. The same summed error inequality now implies
$
  E_k ≤ (|hat(t)_(k,0)-t_(k,0)|+q_k(E_(k-1)+E_(k-2))+R eta)/(1-q_k).
$
Substituting the preceding bounds and using $q_k/(1-q_k)≤1/4$ gives, for an absolute constant $C_3$,
$
  E_k ≤ 3/2 E_(k-1)+1/2 E_(k-2)+C_3(2^k theta^R+R eta).
$
The initial estimates are $E_0=0$, $E_1≤R eta$. Induction, using $3/(2 dot 4)+1/(2 dot 4^2)<1$, gives $E_k≤C_4 4^k(theta^R+R eta)$ for an absolute effective $C_4$. Since $|4u|≤1$, the polynomial error from the first $R$ coefficients is at most $E_k$, and adding the exact Taylor tail proves the assertion. The recurrences perform only $O(k R)$ scalar operations after initialization. The displayed norm and error estimates bound the sizes of all calculated dyadic numerators by a polynomial number of bits in $k,R,p$; each intermediate rational division at block $k$ has additional denominators of bit length $O(log(2+k+R))$. The initial coefficients use integers of $O(R)$ bits. Hence straightforward integer arithmetic gives the stated polynomial resource bounds. #h(1fr) $square$

== B.4 Limits of the approximation result

The error estimate is absolute. A relative estimate on a set of arguments requires a uniform positive lower bound there for the corresponding real block values; in particular, no global relative estimate can hold near $1^+$, where $psi$ tends to zero. The result also does not give a quadrature rate for composed functions involving $psi$, or control of a numerically obtained orthonormal basis. Those steps require, respectively, uniform complex-domain norm and denominator bounds for the actual integrands, and quantitative lower eigenvalue or equivalent stability estimates for the actual Gram matrices. Bounds on the positions of real breakpoints alone cannot supply either guarantee. No complete coefficient-evaluation or polynomial-space search theorem is inferred from this local approximation result.

= Appendix C. A shared-cutoff resource model

The following statements concern an exhaustive prime scan and an explicit resident integer certificate. They apply only to models with the stated costs. Put $L=ln N$, and let $L$ tend to infinity.

== C.1 A lower bound for an exhaustive scan

*Proposition C.1 (prime-scan cost).* Let $d=Theta((L/ln L)^(1/3))$, $M=ceil(N^(1/d))$ and $Z=floor(M^(1/8))$. A mandatory exhaustive prime-divisibility scan through $Z$, on inputs without prime factors at most $Z$, requires, on an infinite family of input sizes, at least
$
  exp(Omega(L^(2/3)(ln L)^(1/3))).
$

*Proof.* By Bertrand's postulate, infinitely many inputs have the form $N=p q$ with distinct primes $p<q<2p$ and $p$ tending to infinity. They satisfy $ln p=L/2+O(1)$ and $ln Z=L/(8d)+o(1)$; hence both prime factors exceed $Z$ for sufficiently large $p$. The prescribed scan must examine all $pi(Z)$ primes up to $Z$. Since each examination costs at least one operation, the prime number theorem gives the asserted lower bound along this infinite family from $ln pi(Z)=(1+o(1))ln Z$. #h(1fr) $square$

== C.2 Trade-off with an explicit resident certificate

*Proposition C.2 (shared-cutoff trade-off).* Consider a family with a common cutoff $U>=8$. Suppose worst-case time $T$ dominates an execution of a complete prime scan through $U$, and worst-case workspace $S$ dominates an execution in which the full positive integer certificate
$
  V=D! E, quad E>=1, quad D=2(2 C J)^J,
  quad C>=1, quad J=ceil(L/ln U)
$
is resident in counted work storage. Here $C,D,J,E$ are positive integers. Worst-case quantities may refer to different inputs at the same size, with logarithmic input sizes comparable asymptotically. If $ln T=o(L)$ then
$
  (ln T)(ln S)=Omega(L ln(L/ln T)).
$
Consequently a workspace bound $ln S=O(L^(1/3)(ln L)^(2/3))$ in this model implies $ln T=Omega(L^(2/3)(ln L)^(1/3))$.

*Proof.* Write $x=ln T$, $y=ln S$ and $z=ln U$. The scan and the prime number theorem imply $x>=c z$ for a fixed positive constant $c$ (also for bounded $U>=8$, by adjusting $c$). From $D!>=2^(D-1)$, the binary length of $V$ is at least $D$, so $y>=ln D>=J ln J$. If $x=o(L)$, also $z=o(L)$; since $J>=L/z$, monotonicity of $t ln t$ for $t>=1$ gives
$
  x y>=c L ln(L/z)=Omega(L ln(L/x)).
$
For the consequence, set $R=L^(2/3)(ln L)^(1/3)$. On sizes with $x>=R$ the assertion holds directly. On sizes with $x<R$, we have $ln(L/x)>=ln(L/R)>= (1/4)ln L$ for large $L$, and the product bound with $y=O(L^(1/3)(ln L)^(2/3))$ yields $x=Omega(R)$. If $x$ is not sublinear over the entire family, the same product-bound argument applies along the subsequence $x<R$, on which $x=o(L)$. #h(1fr) $square$

These inequalities concern full enumeration and the cost of a resident integer representation. They give no lower bound for a different outer procedure or for symbolic representations of certificates.

= Appendix D. Elementary bounds in abstract models

The following results concern a sequence, an additive weighted tree cost, and a specified real-valued formula. No identification of these models with all arithmetic networks or their running times is claimed.

== D.1 A convergent series and its boundary

*Proposition D.1 (series).* For $a >= 0$ and positive integer $h$, set
$
  G_h(a) = sum_(j=1)^h (a^2-1)/(a^(2j)-1),
$
with the continuous extension $1/j$ for each summand at $a=1$. Then: for $a>1$ the series converges as $h$ tends to infinity; for $a=1$ it equals the harmonic sum; and for $0 <= a < 1$ it is $(1-a^2)h + O_a(1)$. At $a=2$ one has the explicit uniform bound $G_h(2) < 19/15$.

*Proof.* At $a=1$ the limit follows from $a^(2j)-1 = (a^2-1) sum_(i=0)^(j-1) a^(2i)$. For $a>1$, each term is at most $a^(-2(j-1))$, by the same identity. For $0 <= a<1$, use
$
  (a^2-1)/(a^(2j)-1)
    = (1-a^2) + (1-a^2) a^(2j)/(1-a^(2j)).
$
The series of the second terms converges (it vanishes for $a=0$, and otherwise is geometrically majorized). For $a=2$ and $j>=2$, the summand $3/(4^j-1)$ is at most $(16/5)4^(-j)$. Consequently
$
  G_h(2) <= 1 + 16/5 sum_(j=2)^h 4^(-j)
  = 19/15 - 4/(15 dot 4^(h-1)) < 19/15.
$
The comparison with the geometric sum is valid also for $h=1$, with an empty sum. #h(1fr) $square$

This proposition does not establish a bound for an arbitrary-depth contraction: such a conclusion would additionally require a theorem identifying the actual recursive costs with the series.

== D.2 A weighted binary-tree inequality

*Proposition D.2 (weighted depth).* Let a finite binary tree have leaves of depths $ell_1, dots.c, ell_m$ and positive weights $d_1, dots.c, d_m$. Put $W = sum_j d_j$ and $Delta = max_j d_j$. Then
$
  sum_j d_j ell_j >= W log_2(W/Delta).
$

*Proof.* Write $p_j=d_j/W$. Kraft's inequality gives $C = sum_j 2^(-ell_j) <= 1$ (with equality for a full binary tree). Put $q_j=2^(-ell_j)/C$. The relative entropy inequality for the probability vectors $p$ and $q$ yields
$
  sum_j p_j ell_j >= -sum_j p_j log_2 p_j - log_2 C
      >= log_2(W/Delta),
$
since $p_j <= Delta/W$. Multiply by $W$. #h(1fr) $square$

In the additive padded-tree model in which each edge is charged the total leaf weight below it, the cost equals $sum_j d_j ell_j$ by double counting each leaf's path to the root. The proposition is therefore a lower bound on that precisely defined cost. Applying it to physical wires requires a separate representation hypothesis; an unrestricted multiplication network need not have this cost model.

== D.3 Exact asymptotics of a fixed abstract cost formula

*Proposition D.3 (real-valued optimization).* Fix $c_1>0$, $kappa in [0,1]$, and $lambda>0$. For positive real parameters $r_b,r_g,u$ subject to $u r_g <= c_1 lambda$, let
$
  rho = min(r_b, r_g/2, lambda/10), quad
  F_kappa = (1 + r_b^kappa / sqrt(u)) / sqrt(rho).
$
Then as $lambda$ tends to infinity, the infimum of $F_kappa$ in this abstract real-valued domain equals
$
  Theta_(kappa,c_1)(lambda^(-1/(2(2 kappa + 1)))).
$
For $kappa=1$ one has, for every admissible triple, the exact inequality $8 c_1 lambda F_1^6 >= 729$.

*Proof.* From $r_b>=rho$ and $u<=c_1 lambda/(2rho)$, put $a=sqrt(2/(c_1 lambda))$ to obtain
$
  F_kappa >= g_kappa(rho), quad
  g_kappa(t)=t^(-1/2)+a t^kappa, quad 0<t<=lambda/10.
$
For $kappa>0$ the derivative vanishes only at $t_*=(1/(2 kappa a))^(2/(2 kappa+1))$. The derivative is negative below that value and positive above it, and $t_*=o(lambda)$, so the minimum is attained there for sufficiently large $lambda$. Its value is $(1+1/(2 kappa))t_*^(-1/2)$. For $kappa=0$ the function is decreasing and its minimum on the permitted interval is at $t=lambda/10$, with value $Theta(lambda^(-1/2))$. For each permitted $t$ the lower formula is an equality at the real triple $r_b=t, r_g=2t, u=c_1 lambda/(2t)$. This establishes the infimum in the stated real domain. Finally, when $kappa=1$ put $A=rho^(-1/2)/2$ and $B=a rho$. The identity
$
  (2A+B)^3-27A^2B=(A-B)^2(8A+B) >= 0
$
yields $F_1^3 >= 27a/4$. Squaring and using $a^2=2/(c_1 lambda)$ proves the claimed exact inequality. #h(1fr) $square$

The algebraic exponent $1/3-1/(2(2 kappa+1))$ has its zero at $kappa=1/4$. This is an exact property of the specified formula only. The model fixes its cost equation rather than inferring that equation from an upper bound on wires. Neither the exponent nor its zero is an algorithmic lower bound or an optimality statement about factorization.

= References

*1.* A. Korb (project curator). #link("https://hexagonmath.org/2612.04828v1")[Deterministic integer factorization in two-thirds time and one-third space]. Hexagon preprint `2612.04828v1` (20 December 2026), 26 pp.; Sections 5 and 7–10, Lemmas 4–5 and equations (D1)–(D6).

*2.* T. Khale. #link("https://arxiv.org/abs/2210.06457v1")[An explicit Vinogradov–Korobov zero-free region for Dirichlet $L$-functions]. _Quarterly Journal of Mathematics_ 75 (2024). In particular arXiv:2210.06457v1, equations (1.1) and (3.3).

*3.* H. Davenport. _Multiplicative Number Theory_. Third edition, revised by H. L. Montgomery, Graduate Texts in Mathematics 74, Springer, Chapter 14 (classical effective zero-free region), and the standard logarithmic-derivative and Perron formulas. #link("https://link.springer.com/book/10.1007/978-1-4757-5927-3")[Bibliographic record].

*4.* G. Harcos. #link("https://users.renyi.hu/~gharcos/large_sieve.pdf")[The additive and multiplicative large sieve inequality]. Theorem 2.
