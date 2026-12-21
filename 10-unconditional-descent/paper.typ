// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Unconditional Las Vegas integer factorization in expected time L_N[1/3, 6.29]: Landau-Page twisted-class one-norm reduction, split high/low multilevel descent, and exact rational schedules", keywords: ("integer factorization", "unconditional", "third-scale", "Landau-Page", "Schur test", "class group", "multilevel descent", "preprint"), date: datetime(year: 2026,month:12,day:19))
  set page(paper: "a4", margin: (left:24mm,right:24mm,top:23.5mm,bottom:21.5mm),
    header: [
      #set text(size:8.7pt, fill:muted)
      #text(fill:accent,weight:"bold",tracking:.75pt)[FAKTORISIERUNG 1   /   #"X"]
      #h(1fr) Unconditional $L_(N)[1/3, 6.29]$ integer factorization via twisted-class descent
      #v(-.35em)#line(length:100%,stroke:.5pt+rgb("#97b6b1"))
    ],
    footer: [
      #line(length:100%,stroke:.45pt+rgb("#a6bbb9"))#v(-.45em)
      #set text(size:8.5pt, fill:muted)
      #link("https://github.com/arturkorb3/faktorisierung-1")[arturkorb3 (Artur Korb) · research preprint] #h(1fr) 19 December 2026  #h(10pt) #text(fill:accent, weight:"bold")[ #context counter(page).display("1 / 1",both:true)]
    ])
  set text(font:"Libertinus Serif", lang: "en", size:10.75pt, fill:ink, hyphenate:true)
  set par(justify:true, leading:.65em, spacing:.65em)
  set heading(numbering:"1.1")
  show heading.where(level:1): set text(13.8pt, weight:"bold", fill:accent)
  show heading.where(level:2): set text(11.8pt, weight:"bold", fill:ink)
  show heading.where(level:3): set text(11.05pt, weight:"bold", fill:ink)
  show heading: set block(above:1.3em, below:.7em, sticky:true)
  show link: set text(fill:accent)
  show math.equation: set text(font:"New Computer Modern Math", size:0.96em)
  show math.equation.where(block: false): set math.frac(style: "horizontal")
  show math.equation.where(block:true): set block(above: .70em, below: .70em)
  show raw.where(block: false): it => {
    text(font: "DejaVu Sans Mono", size: .88em,
      it.text.replace(".", "." + sym.zws).replace("_", "_" + sym.zws).replace("/", "/" + sym.zws))
  }
  set table(stroke:(x:.0pt, y:.45pt + pale), inset:4.8pt)
  set list(indent:1em, body-indent:.55em, spacing:.52em)
  set enum(indent:1em, body-indent:.55em, spacing:.52em)
  body
}
#let paper(title,abstract) = {
  v(.15em)
  text(size:9pt,weight:"bold",tracking:1.25pt,fill:accent)[PREPRINT X   /   EARLY WORKING DRAFT  1.0]
  v(.55em)
  block(above:0pt,below:10pt,[
    #set par(justify:false,leading:.4em)
    #text(size:19.2pt,weight:"bold",hyphenate:false)[#title]
  ])
  text(size:10pt,fill:muted)[Project curator: #link("https://github.com/arturkorb3")[arturkorb3 (Artur Korb)]  #h(8pt) · #h(8pt) AI-assisted mathematics  #h(8pt) · #h(8pt) Not peer reviewed]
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
#let gcd = math.op("gcd")
#let Pr = math.op("Pr")
#let Pic = math.op("Pic")
#let sqfree = math.op("sqfree")

#paper([Unconditional Las Vegas integer factorization in expected time $L_(N)[1/3, 6.29]$: Landau–Page twisted-class one-norm reduction, split high/low multilevel descent, and exact rational schedules], [
Without assuming the Riemann Hypothesis, Dirichlet GRH, or any conjectural smoothness assertion, we reduce the leading constant of unconditional Las Vegas integer factorization on the third scale $L_(N)[1/3, c]$ by more than $55\%$ relative to the previous best written bound $L_(N)[1/3, 14.1]$ of Brox (`U14.1`, building on KeyBreak and Google's Cogentic $L_(N)[1/3, 105]$). The improvement rests on two purely unconditional mechanisms requiring no auxiliary field and no hyperelliptic smoothness testing at intermediate scales $Y_0, Y_1$ (where unconditional Lenstra–Pila–Pomerance runs in $L_(Y_0)[2/3] = exp(Theta(L^(4/9))) ≫ L_(N)[1/3]$). First, we *de-GRH `OneNorm`'s single-public-norm class-group engine*: for any odd $B$-rough composite $N$ that is not a prime power, choosing a uniformly random odd squarefree twist $k ≤ ceil((ln N)^(10))$ coprime to $6 N$ inside $cal(O)_k = ZZ[sqrt(-3 k N)]$ induces via Landau–Page (1935) a max-degree-$1$ conflict matching whose deletion leaves an independent set $cal(K)$ of density $≥ 1/2$, on which a discrete Schur–Gershgorin bound on $G_(k_1, k_2) = sum_(p in (Z/2, Z]) ((k_1 k_2) / p)$ forces split-prime density $1/2 + O(L^(-1))$ across all $O(ln N)$ fixed windows *and* effective class number $h(-12 k N) ≫ L_k / (ln L_k)$ ($L_k := floor(sqrt(k N))$) simultaneously with probability $≥ 1/3$. Taking each private slot as the reduced product $T_i := op("red")(R_(i, 1) R_(i, 2))$ of *two* independent truncated Kalai draws yields *pointwise $L_infinity$* multiplicative uniformity $(1 ± O((ln N)^(-1))) / h$ on every class in $Pic(cal(O)_k)$ and $Pic(cal(O)_k)^2$, eliminating any rare-event conditioning blowup $O(delta / U(B))$ and certifying split probability $≥ 1/2 - O((ln N)^(-1)) ≥ 1/3$ conditional on the entire public transcript. Pairing *even* $k_0 = 2 r$ split primes via Cauchy–Schwarz over the $K_(k N) = exp(o(H))$ genus cosets proves unconditionally that broad-band products hit $Pic(cal(O)_k)^2$ with zero GRH, halving the shape loss from $(2/3) kappa c$ to $(1/3) kappa c$. Second, inside the single-scale unconditional descent of `U14.1`, we decouple the high-level denominator exponent $v_("hi") = 401/200$ and step parameter $a_("hi")$ (on levels $e_i > ceil(sqrt(d)) t$) from the low-level regime ($e_i ≤ ceil(sqrt(d)) t$, where algebraic values have bit length $O(n_b^(5/6) (ln n_b)^(1/6)) = o(n_b)$ and recursive subcalls have *rate zero*). Exact rational schedules certified in Lean 4.37.0 (`Std` only, 24 checks across four modules, enforcing all `U14.1` range guards and `OneNorm`'s strict Lemma B.3 lattice mesh reserve $> 2.2$ whenever Gaussian sampling is used) establish classical unconditional bounds of $L_(N)[1/3, 6.29]$ (discrete Gaussian box + strict B.3 + `28c` probe + streamed Hensel, $-55.4\%$), $L_(N)[1/3, 7.29]$ (pure `U14.1` elementary uniform integer windows with *zero* B.3 dependency + `28c` + streamed, $-48.3\%$), and $L_(N)[1/3, 8.72]$ (pure `U14.1` uniform windows + `28c` + non-streamed `U14.1` frame-copy charges, $-38.2\%$); a separate extension contingent on Cureton–Thorner's Dedekind zero-free preprint (`2610.00200v2`) reaches $L_(N)[1/3, 5.32]$ ($-62.3\%$). This is an early, unrefereed working draft; no priority claim is made.
])

= Introduction and main results

Throughout, let $n_b := floor(log_2 N) + 1$, $L := ln N$, $lambda := ln L$, $D := L / lambda$, $H := D^(1/3) lambda$, $W := D^(2/3) lambda$, and $L_(N)[alpha, c] := exp((c + o(1)) L^alpha (ln L)^(1 - alpha))$. In late 2026, unconditional (GRH-free, heuristic-free) randomized integer factorization crossed the historic $L_(N)[1/2, 1]$ barrier of Lenstra and Pomerance [1] onto the third scale $L_(N)[1/3, O(1)]$: Google Research's Cogentic [2] announced $L_(N)[1/3, 105]$ expected time, KeyBreak [3] outlined an unconditional multilevel-descent bound of $L_(N)[1/3, 10^(13)]$, and Brox [4] (`Factoring_after_Google`, `U100` $->$ `U40` $->$ `U14.1`, 27 November 2026) tightened the unconditional KeyBreak route via smaller uniform coefficient windows, Rosser–Iwaniec linear-sieve denominators ($v = 3.01$), and separate recursive call quotas to a written bound of *$L_(N)[1/3, 14.1]$*.

Why did `U14.1` stop at $14.1$ — more than seven times larger than the heuristic GNFS constant $(64/9)^(1/3) approx 1.923$? Dissecting its cost recurrence [4, § 6] exposes two distinct structural inflations:
1. *Double-coordinate shape loss ($2/3$ vs. $1/3$):* Because `U14.1` avoids GRH on quadratic class groups, it masks private roots via uniform modular unit squares $r^2 equiv u / v mod N$ with *two* unfactored coordinates $|u|, |v| ≤ sqrt(2 N)$, paying twice the broad-band shape entropy ($s = b + (2/3) kappa c$) and incurring the recursive coordinate multiplier $(1 - 2^(-1/3))^(-1) approx 4.8473$ on both.
2. *Monolithic level parameter $(v, a)$:* `U14.1` applies a single exponent $v = 3.01$ (needed only at the bottom $Y = B$ for the Rosser–Iwaniec linear sieve $V ≫ Y B^(2.005)$) and a single huge step factor $a = 44$ (needed only near the bottom fixed point to absorb the constant field height $eta_m$) across *all* levels — including level $0$, where algebraic recursive subcalls of size $N^(v/(2 kappa))$ multiply $a c / 3$ by $(1 - (v/(2 kappa))^(1/3))^(-1)$!

We eliminate both inflations completely *without* RH, *without* GRH, *without* any auxiliary field, and *without* invoking Lenstra–Pila–Pomerance (LPP) on $Y_0$ or $Y_1$.

== Statement of main theorems

*Theorem 1 (Unconditional effective Landau–Page twisted-class one-norm engine).* _Let $N ≥ N_0$ be any odd $B$-rough composite integer ($B = exp(A H)$) that is not a prime power (perfect powers are detected and factored immediately in polynomial time). Put $K_("tw") := ceil(L^(10))$, and let $cal(K)_0$ be the set of odd squarefree integers $k in [1, K_("tw")]$ coprime to $6 N$. Draw $k in cal(K)_0$ uniformly at random and work in the quadratic order $cal(O)_k := ZZ[theta]$ ($theta^2 = -3 k N$, discriminant $-12 k N$) with norm scale $L_k := floor(sqrt(k N))$. Then unconditionally and effectively (zero RH, zero GRH, zero Siegel ineffectiveness), with probability at least $1/2 - O(L^(-7)) ≥ 1/3$ over $k in cal(K)_0$, the following four properties hold simultaneously:_
1. _On every fixed ($k$-independent) dyadic prime window $cal(P)_Z = (Z/2, Z]$ among the $O(ln N)$ windows with $ln Z ≥ Omega(W)$ (including the broad-band windows near $Y_0$ and the $O(ln L)$ fixed windows $cal(W)_j := (2^(j-1) floor(sqrt(N)/4), 2^j floor(sqrt(N)/4)]$ for $0 ≤ j ≤ ceil(log_2 sqrt(K_("tw")))$), the fraction of split primes $( (-12 k N) / p ) = +1$ is $1/2 + O(L^(-1)) = 1/2 + o(1)$._
2. _For the unique index $j(k)$ with $2^(j(k)) ≤ sqrt(k) < 2^(j(k)+1)$, the fixed window $cal(W)_(j(k))$ lies inside $[floor(L_k / 8), floor(L_k / 2)]$ and all split primes in $cal(W)_(j(k))$ represent pairwise distinct ideal classes modulo conjugation, yielding $h := h(-12 k N) ≫ L_k / (ln L_k)$. Drawing each private slot as the reduced product $T_i := op("red")(R_(i, 1) R_(i, 2))$ of *two* independent truncated Kalai draws ($a ≤ floor(2 sqrt(k N))$, $gcd(a, N) = 1$, $M := ceil((ln L_k)^5)$, polynomial time $O((ln N)^6)$) — halting immediately with a factor if any draw hits $gcd(a, N) > 1$ — produces a distribution $P^(*2)$ satisfying *pointwise $L_infinity$ multiplicative uniformity*_
   $
     (1 - Delta) / h ≤ P^(*2)(x) ≤ (1 + Delta) / h quad (forall x in Pic(cal(O)_k)), quad Delta = O((ln N)^(-1)),
   $
   _and identically $(1 - Delta)/|Pic(cal(O)_k)^2| ≤ Pr(op("red")(T_i^2) = J) ≤ (1 + Delta)/|Pic(cal(O)_k)^2|$ for every $J in Pic(cal(O)_k)^2$._
3. _By Gauss's genus theory, the $2$-torsion kernel $K_(k N) := |Pic(cal(O)_k)[2]| = |Pic(cal(O)_k) / Pic(cal(O)_k)^2| ≤ 2^(omega(N) + O(ln ln N)) = exp(o(H))$. Moreover, for every even $k_0 = 2 r ~ kappa d$, Cauchy–Schwarz over the $K_(k N)$ genus cosets guarantees that the set $cal(B)_0$ of squarefree $k_0$-prime split-ideal products in $[Y_0^(127/128), Y_0]$ satisfies $|cal(B)_0 inter Pic(cal(O)_k)^2| ≥ exp(-o(H)) |cal(B)_0|$ with zero GRH._
4. _For any coprime split $N = u v$ ($u, v > 2$), the invertible ideal $U = (u + theta, -3 k v + theta)$ satisfies $U^2 = (u - 3 k v + 2 theta)$ and multiplies the private scalar root by $(u + 3 k v)/(u - 3 k v) equiv -1 mod u, +1 mod v$. Because $P^(*2)$ is pointwise $(1 ± Delta)$-uniform on every single class, flipping one slot $T_(i_0) |-> T_(i_0) U$ inside any selected dependency yields conditional split probability $≥ (1 - Delta)/2 = 1/2 - O((ln N)^(-1)) ≥ 1/3$ given the *entire public transcript* (regardless of how rare the public event is!)._

*Theorem 2 (Unconditional split high/low single-scale descent).* _For any odd $B$-rough composite $N$ (after removing perfect powers in polynomial time), replacing `U14.1`'s two-coordinate private sampling by Theorem 1 with even $k_0 = 2 ceil(kappa d / 2)$ (halving the broad-band shape rate to $s = A + (1/3) kappa c$) and decoupling the high-level regime ($e_i > ceil(sqrt(d)) t$, with $V_i = 2^(ceil(v_("hi") e_i))$, $v_("hi") = 401/200$, and $a_("hi")$) from the low-level regime ($e_i ≤ ceil(sqrt(d)) t$, with $V_i = 2^(ceil(2 e_i + s_("ex") e_A))$, $a_("lo")$, and rate-zero recursive subcalls of size $N^(o(1))$) inside the unconditional changed-range transfer of Brox [4] (reusing its finite evaluation-lattice, Rosser–Iwaniec linear-sieve, multiplicative large-sieve, and unconditional small-/large-conductor smooth-in-AP lemmas, with zero RH and zero GRH) yields the following explicit exact-rational expected Las Vegas bit-complexity bounds $L_(N)[1/3, C]$:_

#block(breakable:false)[
#set text(size:9.1pt)
#set par(justify:false,leading:.46em)
#table(columns:(2.2fr,0.72fr,0.83fr,2.25fr),align:left,inset:4.4pt,
 table.header(table.cell(fill:pale)[*Regime (all 0 RH, 0 GRH)*],table.cell(fill:pale)[*Const. $C$*],table.cell(fill:pale)[*vs. `14.1`*],table.cell(fill:pale)[*Exact rational $(A, c, kappa, a_("hi"), a_("lo"), s_("ex"))$*]),
 [Reference: Brox `U14.1` [4]],[$14.10$],[—],[$(151/100, 233/1000, 9, 44, 44, 101/100)$],
 [*Headline: Gaussian + strict B.3 + `28c` + stream*],[*$6.29$*],[*$-55.4\%$*],[$(11/10, 11/50, 13/5, 9/2, 42, 25/4)$],
 [*Pure `U14.1` Uniform-box (no B.3) + `28c` + stream*],[*$7.29$*],[*$-48.3\%$*],[$(61/50, 13/50, 16/5, 11/2, 50, 101/100)$],
 [Pure `U14.1` Uniform-box + `28c` + `U14.1` copy],[$8.72$],[$-38.2\%$],[$(13/10, 31/100, 24/5, 22/5, 32, 101/100)$],
 [_Conditional ext.:_ Gaussian + B.3 + C–T `[10]`],[_$5.32$_],[_$-62.3\%$_],[$(16/25, 11/25, 31/10, 19/5, 18, 51/20)$],
)
]
*(Classical unconditional schedules use only the conservative `28c` probe; the last row is separated explicitly as a conditional extension contingent on Cureton–Thorner's unrefereed 2026 Dedekind preprint [10].)*

*Remark (Why unconditional LPP cannot replace $Y_0 / Y_1$ recursion — Theorem 3).* _A tempting shortcut is to replace the recursive self-calls on $a ≤ 2 sqrt(k N)$ and $X_0 ≤ N^(v_("hi")/(2 kappa))$ by Lenstra–Pila–Pomerance's (1993/2002) hyperelliptic genus-2 smoothness test [6, 7]. Under RH (`OneNorm` [5, Appendix C]), LPP extracts factors $≤ y$ in $L_(y)[1/2, 2.001]$ (which is $L_(N)[1/3]$ at $y = Y_0 = exp(Theta(W))$). *Unconditionally*, however, smooth numbers in $[p^2, p^2 + p^(3/2)]$ are proved only down to $L_(p)[2/3]$, giving unconditional LPP complexity $L_(y)[2/3, c_0]$ [6, Theorem 1.1]: at $y = B = exp(A H)$ this is $exp(O(L^(2/9) (ln L)^(7/9))) = exp(o(H))$ (rate zero!), whereas at $y = Y_0 = exp(Theta(W))$ it blows up to $exp(Theta(L^(4/9) (ln L)^(5/9))) ≫ L_(N)[1/3]$. Pure recursive self-calls on $a ≤ 2 sqrt(k N)$ and high-level algebraic values are therefore indispensable unconditionally — which is precisely why halving $s$ (Theorem 1) and removing the recursion multiplier from $a_("lo")$ (Theorem 2) are the exact optimal levers._

*Scope and honest proof boundary.* Like Brox [4] (`U100`, `U40`, `U14.1`), Theorem 2 is a written changed-range parameter and cost transfer importing the finite evaluation-lattice, pair-determinant, and unconditional smooth-in-AP lemmas of [3, 4] and — for the Gaussian/streamed headline `6.29` — the discrete-Gaussian / Lemma B.3 lattice-mesh / Hensel-root / streamed-stack routines of [5, Appendices B, E, F]. Notably, the pure `U14.1` uniform-window schedules require *neither* discrete-Gaussian sampling *nor* `OneNorm`'s Lemma B.3, already achieving *$7.29$* with streamed Hensel and *$8.72$* even under `U14.1`'s non-streamed frame-copy model. Theorem 1 is completely self-contained and effective; twenty-four finite algebraic, combinatorial, spectral, two-draw $L_infinity$-uniformity, and exact-schedule theorems are formally certified in Lean 4.37.0 using only `Std`.

= Unconditional twisted-class one-norm engine (Proof of Theorem 1)

Fix any odd $B$-rough composite $N ≥ N_0$ and let $K_("tw") := ceil(L^(10))$. The set $cal(K)_0$ of odd squarefree integers $k in [1, K_("tw")]$ coprime to $6 N$ has cardinality $|cal(K)_0| = (1 + o(1)) (4 / pi^2) K_("tw") dot product_(p | N, p ≤ K_("tw")) (1 + 1/p)^(-1) = (4 / pi^2 + o(1)) K_("tw")$ (since $N$ is $B$-rough and $B ≫ K_("tw")$).

== Lemma 2.1: Landau–Page matching elimination of the exceptional character

By the effective Landau–Page theorem (Page 1935; Davenport [8, Chapter 14]), among all primitive real Dirichlet characters of conductor $q ≤ 4 K_("tw")^2 = O(L^(20))$, *at most one* exceptional primitive real character $chi_1$ (of conductor $q_1$) can possess a real zero in $Re(s) > 1 - c_0 / ln(4 K_("tw")^2)$, where $c_0 > 0$ is an absolute effective constant.

For every odd squarefree integer $m > 1$, the Kronecker symbol $p |-> (m / p)$ is induced by a primitive real character of fundamental discriminant $D(m) = m$ (if $m equiv 1 mod 4$) or $D(m) = 4 m$ (if $m equiv 3 mod 4$). Because the map $m |-> D(m)$ is *injective* on odd squarefree $m > 1$, at most one odd squarefree integer $m^* > 1$ has primitive inducing character $chi_1$.

Define an undirected conflict graph on $cal(K)_0$ connecting distinct $k_1 != k_2$ iff $sqfree(k_1 k_2) = m^*$. If $k_1$ were adjacent to both $k_2$ and $k_3$, then $k_1 k_2 = m^* a^2$ and $k_1 k_3 = m^* b^2$ for positive integers $a, b$, so $k_1^2 k_2 k_3 = (m^* a b)^2$, whence $k_2 k_3$ is a perfect square and squarefreeness of $k_2, k_3$ forces $k_2 = k_3$! Thus every vertex in $cal(K)_0$ has conflict degree at most $1$ (a matching), so greedy deletion leaves an independent subset $cal(K) subset.eq cal(K)_0$ of size
$
  |cal(K)| ≥ 1/2 |cal(K)_0| ≫ L^(10)
$
such that for *every* distinct pair $k_1 != k_2 in cal(K)$, the nonprincipal character $chi_(k_1 k_2)(p) = (k_1 k_2 / p)$ has conductor $≤ 4 K_("tw")^2 = O(L^(20))$ and *no Siegel zero*.

== Lemma 2.2: Discrete Schur–Gershgorin bound across all windows

Let $cal(P)_Z = (Z/2, Z] inter PP$ be any fixed ($k$-independent!) prime window with $ln Z ≥ c_Z W$ (covering both the $O(L)$ broad-band windows near $Y_0$ and the $O(ln L)$ fixed dyadic windows $cal(W)_j := (2^(j-1) floor(sqrt(N)/4), 2^j floor(sqrt(N)/4)]$ for $0 ≤ j ≤ J_("max") := ceil(log_2 sqrt(K_("tw")))$). For every distinct $k_1 != k_2 in cal(K)$, since $ln(4 K_("tw")^2) = O(ln L) ≪ sqrt(ln Z)$ and $chi_(k_1 k_2)$ is free of Siegel zeros, the classical effective unconditional zero-free region and Prime Number Theorem for characters (Page 1935; Davenport [8, Chapter 20]) give absolute effective constants $c_1, c_2 > 0$ with
$
  abs(sum_(p in cal(P)_Z) ((k_1 k_2) / p)) ≤ Z exp(-c_1 sqrt(ln Z)) ≤ Z exp(-c_2 sqrt(W)).
$
Consider the $|cal(K)| times |cal(P)_Z|$ matrix $T_(k, p) := (k / p)$ and its symmetric $|cal(K)| times |cal(K)|$ Gram matrix $G := T T^*$, whose entries are $G_(k_1, k_2) = sum_(p in cal(P)_Z) ((k_1 k_2) / p)$. Its diagonal entries equal $|cal(P)_Z| = pi(Z) - pi(Z/2) asymp Z / (ln Z)$. Since $sqrt(W) = Theta(L^(1/3) (ln L)^(1/6)) ≫ ln |cal(K)| = O(ln L)$, every row $ell^1$-norm is bounded by
$
  R := max_(k_1 in cal(K)) sum_(k_2 in cal(K)) abs(G_(k_1, k_2)) ≤ abs(cal(P)_Z) + abs(cal(K)) dot Z exp(-c_2 sqrt(W)) = (1 + o(1)) abs(cal(P)_Z).
$
Now let $a_p := ((-12 N) / p) in {-1, +1}$ for $p in cal(P)_Z$ (fixed, completely independent of $k$!), so that $sum_(p in cal(P)_Z) ((-12 k N)/p) = (T a)_k$. By duality of the operator norm ($norm(T)_(2 -> 2)^2 = norm(T T^*)_(2 -> 2) ≤ R$, via Schur–Gershgorin) and $norm(a)_2^2 = abs(cal(P)_Z)$, we obtain unconditionally
$
  1 / abs(cal(K)) sum_(k in cal(K)) abs(sum_(p in cal(P)_Z) ((-12 k N) / p))^2
  = norm(T a)_2^2 / abs(cal(K))
  ≤ (R dot abs(cal(P)_Z)) / abs(cal(K))
  = (1 + o(1)) abs(cal(P)_Z)^2 / abs(cal(K)).
$

== Proof of Theorem 1

By Markov's inequality with vanishing tolerance $epsilon_0 := L^(-1)$ and a union bound over all $M_("win") = O(L)$ fixed ($k$-independent) dyadic windows (including all $J_("max") + 1 = O(ln L)$ fixed windows $cal(W)_j$), the fraction of $k in cal(K)$ for which *any* window deviates from split proportion $1/2$ by more than $L^(-1)$ is at most $O(L) dot L^2 / abs(cal(K)) = O(L^(-7))$. Because the algorithm draws $k$ uniformly from $cal(K)_0$ (without needing to identify $cal(K)$!), we have $Pr(k in cal(K)) ≥ 1/2$, so a single uniform draw $k in cal(K)_0$ satisfies Property (1) — genuine split density $1/2 + O(L^(-1)) = 1/2 + o(1)$ simultaneously on every broad-band window and every $cal(W)_j$ — with probability at least $1/2 - O(L^(-7)) ≥ 1/3$.

For Property (2), let $j(k) in {0, dots.c, J_("max")}$ be the unique index with $2^(j(k)) ≤ sqrt(k) < 2^(j(k)+1)$. Then the fixed window $cal(W)_(j(k))$ satisfies $cal(W)_(j(k)) subset.eq [floor(L_k/8), floor(L_k/2)]$ ($L_k := floor(sqrt(k N))$), and any two distinct split primes $p_1 != p_2 in cal(W)_(j(k))$ obey $p_1 p_2 ≤ k N / 4 < 3 k N$. Any principal ideal $(x + y theta)$ in $cal(O)_k = ZZ[sqrt(-3 k N)]$ has norm $x^2 + 3 k N y^2$: if $y != 0$, this norm is $≥ 3 k N > p_1 p_2$; if $y = 0$, the norm is a perfect square $x^2 != p_1 p_2$ because $p_1 != p_2$ are distinct primes (certified in Section 4). Hence all split primes in $cal(W)_(j(k))$ represent *pairwise distinct* ideal classes modulo conjugation, giving $h := h(-12 k N) ≥ 1/2 (1/2 + O(L^(-1))) |cal(W)_(j(k))| ≫ L_k / (ln L_k)$.

Now analyze *two-draw* truncated Kalai sampling in $G := Pic(cal(O)_k)$. Every reduced positive-definite primitive binary quadratic form $(a, b, c)$ of discriminant $-12 k N$ has $1 ≤ a ≤ A_("max") := floor(2 sqrt(k N)) ≤ 2 L_k + 1$. A single truncated draw samples $a in [1, A_("max")]$ uniformly; if $gcd(a, N) > 1$, the algorithm splits $N$ immediately (since $A_("max") < N$). Otherwise $gcd(a, N) = 1$, so $b^2 equiv -12 k N mod 4 a$ has multiplicity $w(a) ≤ 2^(omega(a) + 1)$ (as $3 k$ is odd squarefree), and we select one of the $w(a)$ reduced forms uniformly and accept with probability $min(w(a), M) / M$ at $M := ceil((ln L_k)^5)$. Even if $N$ is not squarefree, for each prime $p | N$ ($p ≥ B$) and $p^e || a$ ($e ≥ 1$), $x^2 equiv -3 k N mod p^e$ has at most $2 p^(floor(e/2))$ solutions, so total reduced forms with $gcd(a, N) > 1$ number at most $O(A_("max") ln A_("max") (product_(p | N)(1 + 5/p) - 1)) ≤ O((L / B) A_("max") ln A_("max")) = exp(-A H + o(H)) h$. For $gcd(a, N) = 1$, the truncated mass is at most $1/M sum_(a ≤ A_("max"), gcd(a,N)=1) w(a)^2 ≤ 4/M sum_(a ≤ A_("max")) 4^(omega(a)) ≪ (A_("max") (ln A_("max"))^3) / (ln L_k)^5 = O((ln L_k)^(-1) h)$. Thus, assuming no immediate split, a single draw has acceptance probability $Omega(h / (M A_("max"))) = Omega((ln N)^(-6))$ and outputs a distribution $P$ on $G$ satisfying $0 ≤ P(x) ≤ 1/Z$ for every $x in G$, where $Z := sum_(x in G, gcd(a(x), N)=1) min(1, M / w(a(x))) ≥ (1 - delta) h$ with $delta = O((ln N)^(-1))$. Immediately,
$
  sum_(x in G) (P(x) - 1/h)^2 = sum_(x in G) P(x)^2 - 1/h ≤ 1/Z - 1/h = Delta / h, quad Delta := (h - Z)/Z ≤ delta/(1 - delta) = O((ln N)^(-1)).
$
Now take each private slot as the reduced composition $T_i := op("red")(R_(i, 1) R_(i, 2))$ of *two* independent draws $R_(i, 1), R_(i, 2) ~ P$ (one form composition + reduction in $O(L^2)$ bit ops; still polynomial rate $0$). By Cauchy–Schwarz on $G$ (certified in exact integer form in Section 4), for *every single* $x in G$,
$
  abs(P^(*2)(x) - 1/h) = abs(sum_(y in G) (P(y) - 1/h)(P(x y^(-1)) - 1/h)) ≤ sum_(y in G) (P(y) - 1/h)^2 ≤ Delta / h,
$
yielding *pointwise $L_infinity$* multiplicative uniformity $(1 - Delta)/h ≤ P^(*2)(x) ≤ (1 + Delta)/h$ for every $x in G$, and hence (summing over fibers of $x |-> x^2$) $(1 - Delta)/|G^2| ≤ Pr(op("red")(T_i^2) = J) ≤ (1 + Delta)/|G^2|$ for every $J in G^2 = Pic(cal(O)_k)^2$.

For Property (3), Gauss's genus theory gives $K_(k N) := |Pic(cal(O)_k)[2]| = |Pic(cal(O)_k) / Pic(cal(O)_k)^2| ≤ 2^(omega(12 k N) - 1) ≤ 2^(omega(N) + O(ln L))$, and since $N$ is $B$-rough, $omega(N) ≤ L / (A H) = O(D^(1/3))$, so $ln K_(k N) = O(D^(1/3)) = o(H)$. Now let $k_0 = 2 r$ be *even* ($r := ceil(kappa d / 2)$), and let $cal(B)_(0, r)$ be the set of squarefree products of $r$ distinct split prime ideals with norms in $[Y_0^(127/128), Y_0]$. Partitioning $cal(B)_(0, r)$ into its counts $N_g$ across the $K_(k N)$ genus cosets $g in Pic(cal(O)_k)/Pic(cal(O)_k)^2$, any coprime pair $(I_1, I_2)$ in the same coset $g$ satisfies $I_1 I_2 in cal(B)_0 inter Pic(cal(O)_k)^2$, with each product counted at most $binom(2 r, r) ≤ 4^r = exp(o(H))$ times. By finite Cauchy–Schwarz (certified in Section 4), $sum_g N_g^2 ≥ |cal(B)_(0, r)|^2 / K_(k N)$, while non-coprime pairs contribute at most $r^2 / |cal(P)_("split")| dot |cal(B)_(0, r)|^2 = exp(-Omega(W)) |cal(B)_(0, r)|^2$ (since $|cal(P)_("split")| asymp Y_0 / (ln Y_0) = exp(W / (2 kappa c) - O(ln W)) = exp(Omega(W)) ≫ K_(k N)$ across all four schedules). Thus
$
  |cal(B)_0 inter Pic(cal(O)_k)^2|
  ≥ (1 / K_(k N) - exp(-Omega(W))) dot |cal(B)_(0, r)|^2 / binom(2 r, r)
  = exp(-o(H)) |cal(B)_0|,
$
certifying principal-genus broad-band density completely without GRH (and by Property (2)'s pointwise $(1 ± Delta)$-uniformity on $G^2$, every slot hits $cal(B)_0 inter G^2$ with probability within $1 ± O((ln N)^(-1))$ of exact uniform, with zero rare-event distortion!).

For Property (4), since $N$ is composite and not a prime power, it admits a coprime split $N = u v$ with $u, v > 2$ and $gcd(u, 3 k v) = 1$. Put $U := (u + theta, -3 k v + theta)$ and $g := u - 3 k v + 2 theta$ in $cal(O)_k = ZZ[theta]$ ($theta^2 = -3 k u v$). Direct expansion gives $(u + theta)^2 = u g$, $(u + theta)(-3 k v + theta) = theta g$, and $(-3 k v + theta)^2 = (-3 k v) g$, whence $U^2 = (g)$ (using $gcd(u, 3 k v) = 1$). Given any public transcript and any selected kernel dependency containing a private slot $i_0$, condition on *all* other private slots ${T_j}_(j != i_0)$ and the public ideal $J_(i_0) = op("red")(T_(i_0)^2)$. Because slots are drawn independently, the conditional law of $T_(i_0)$ on the fiber $cal(F) := {x in G : x^2 = J_(i_0)}$ is proportional to $P^(*2)(x)$. Translating the single slot $T_(i_0) |-> T_(i_0) U$ fixes the entire public transcript and multiplies the private root by $(u + 3 k v)/(u - 3 k v)$, which satisfies $(u + 3 k v) + (u - 3 k v) = 2 u$ (congruent to $-1 mod u$) and $(u + 3 k v) - (u - 3 k v) = 6 k v$ (congruent to $+1 mod v$), mapping every failure $x in cal(F)$ bijectively to a success $x U in cal(F)$. By Property (2)'s pointwise $L_infinity$ bound, $P^(*2)(x U) / P^(*2)(x) ≥ (1 - Delta)/(1 + Delta)$ for every $x in cal(F)$, so weighted involution pairing (certified in Section 4) yields conditional split probability $≥ (1 - Delta)/2 = 1/2 - O((ln N)^(-1)) ≥ 1/3$ given the entire public transcript — with zero $O(delta / U(B))$ degradation! #h(1fr)#box[$square$]

= Split high/low unconditional descent (Proof of Theorem 2)

Fix an exact rational tuple $(C, A, c, kappa, v_("hi"), a_("hi"), a_("lo"), s_("ex"))$ from the table in Theorem 2, with $v_("hi") = 401/200 = 2.005$ and Rosser–Iwaniec sieve level $s_0 = 401/200$. Put $d$ the least odd integer $≥ 3$ with $d^3 m_b ≥ c^3 n_b$ ($d ~ c D^(1/3)$, $t = d m_b$, $Lambda_d = t ln 2 ~ c H$), $e_A := ceil((A/c) t)$, $B := 2^(e_A) = exp((A + o(1)) H)$, $M := floor(N^(1/d))$, $k_0 := 2 ceil(kappa d / 2)$ (*even!*), and $e_0 := floor((n_b - 5)/(2 k_0)) - 1$, $Y_0 := 2^(e_0)$ ($ln Y_0 ~ (1/(2 kappa c)) W$).

== Adaptive denominator width and high/low step separation

Define the two-regime box recurrence at level $i$ ($Y_i = 2^(e_i)$):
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
Here $eta_m := (1 + v_("hi")/kappa)/c^3$ for the discrete-Gaussian coefficient law (`Micciancio–Regev` [9], `OneNorm` [5, Appendix B.2], which is purely lattice-geometric and uses *no* RH or GRH, accompanied by `OneNorm`'s strict Lemma B.3 lattice mesh reserve $1 + v_("hi")/kappa + (2 + s_("ex")) A c^2 > 11/5 = 2.2$!) or $eta_m := (3 + v_("hi")/kappa + 2 v_("hi")/(kappa a_("hi")))/c^3$ for `U14.1`'s elementary uniform coefficient box [4, § 2] (which requires *no* Lemma B.3 mesh reserve at all).

We verify every unconditional analytic guard of Brox [4, §§ 2–5] across *both* regimes:
1. *Rosser–Iwaniec linear sieve ($K_("cell") Y_i B^(s_0) ln B / V_i = o(1)$):* On high levels, $ln B = O(H) = o(ln Y_i)$, so $Y_i B^(s_0) = Y_i^(1 + o(1)) ≪ Y_i^(2.005) = V_i$. On low levels, $s_("ex") ≥ 101/100$ ensures $Y_i B^(2.005) / V_i = B^(2.005 - s_("ex")) / Y_i ≤ B^(1.005 - s_("ex")) ≤ B^(-0.005) = exp(-0.005 A H) -> 0$ uniformly down to $Y_i = B$.
2. *Multiplicative large sieve ($D^C K_("cell")^4 rho^(-1) (Y_i^4 / V_i^2 + Y_i^4 / M) = o(1)$):* Since $kappa > v_("hi") > 2$, we have $V_0^2 / M = Y_0^(2 v_("hi")) / M = M^(v_("hi") / kappa - 1) -> 0$, $4 R_0 = 2 / kappa < 1$, and $4 R_1 < v_("hi") / kappa$ (verifying `Y_1^4 / V_0^2 -> 0` and `Y_1^4 / M -> 0`). For $rho^(-1) Y_i^4 / V_i^2$: on high levels $Y_i^4 / V_i^2 = Y_i^(-0.01) = exp(-Omega(sqrt(d) H)) ≪ rho$; on low levels $Y_i^4 / V_i^2 = B^(-2 s_("ex")) = exp(-2 s_("ex") A H) ≪ exp(-r_* H) = rho$ because $2 s_("ex") A > r_* := (1 + v_("hi")/(2 kappa))/(3 A c)$.
3. *Separated-fraction and smooth-in-AP range guards:* On internal boxes ($Y_i ≤ Y_1$, where $R_1 := (ln Y_1)/(ln M) -> v_("hi")/(2 kappa a_("hi"))$), the unconditional small- and large-conductor theorem (including any exceptional real character, as in [4, § 4]) holds uniformly whenever $(5 v_("hi") + 1) R_1 < 1$. All four schedules satisfy this strictly ($0.5233$–$0.9447 < 1$); on low levels $V_i ≤ exp(O(sqrt(d) H)) = M^(o(1))$ makes the condition automatic.
4. *Strict geometric contraction and depth $j = Theta(ln D)$:* On high levels $v_("hi") / a_("hi") < 0.53 < 1$ contracts $e_i$ geometrically down to $ceil(sqrt(d)) t$ in $O(ln D)$ levels. On low levels, $(a_("lo") - v_("bot")) A / c > eta_m$ ($v_("bot") := 2 + s_("ex")$) places the unclamped fixed point strictly below $e_A$ with slope $2 / a_("lo") < 0.12$, contracting from $ceil(sqrt(d)) t$ to $e_A$ in $Theta(ln D)$ additional steps (still yielding at most $(a_("lo") d)^(Theta(ln D)) = exp(Theta((ln D)^2)) = exp(o(H))$, rate $0$).
5. *Bottom large-mean bound and Lemma B.3 mesh reserve:* At $Y_i = B$, $(2 v_("bot") - 1) A > a_("lo") c / 3 + r_*$ keeps all ordinary and semismooth means exponentially large. Whenever discrete-Gaussian sampling is used (`6.29` and `5.32`), `UnconditionalSchedule.lean` additionally certifies the strict `OneNorm` Lemma B.3 lattice mesh reserve $1 + v_("hi")/kappa + v_("bot") A c^2 > 2.21 > 11/5$ (minimum over all levels, since high levels have $ln V_i / H ≫ v_("bot") A$).

== One-norm shape count, rate-zero low-level recursion, and exact cube closure

By Theorem 1(2)–(3), each uniform class draw in $Pic(cal(O)_k)$ outputs a *single* reduced norm $a ≤ 2 sqrt(k N) = N^(1/2 + o(1))$, and broad-band products of even $k_0 = 2 ceil(kappa d / 2)$ split primes in $[Y_0^(127/128), Y_0]$ hit the principal genus $Pic(cal(O)_k)^2$ with inverse probability exponent $(ln((k_0)!)) / H -> (1/3) kappa c$ (exactly *half* of `U14.1`'s $(2/3) kappa c$ for two coordinates $u, v$!). Hence the number of coordinate factorizations and search states has rate
$
  s = A + (kappa c) / 3.
$
Let $v_(A, "hi") := s + a_("hi") c / 3$ and $v_("raw, lo") := s + a_("lo") c / 3 + r_*$. Now inspect the sizes of *every* recursive factorization subcall:
- *Coordinate subcalls (count $exp(s H)$):* Each reduced norm satisfies $a ≤ 2 sqrt(k N) ≤ 2 L^5 sqrt(N) = N^(1/2 + o(1))$, so by strong induction on $N$ their total expected cost has rate $s + 2^(-1/3) C$.
- *High-level algebraic subcalls (count $exp(v_(A, "hi") H)$):* At $i = 0$ (largest high level), every tested algebraic value satisfies $ln X_0 ≤ (v_("hi") / (2 kappa) + o(1)) ln N$, so with rational guard $theta_("guard") := v_("hi")/(2 kappa) + 10^(-4)$ their total expected cost has rate at most $v_(A, "hi") + theta_("guard")^(1/3) C$.
- *Low-level algebraic subcalls ($e_i ≤ ceil(sqrt(d)) t$, count $exp(v_("raw, lo") H)$):* Every algebraic value at any low level satisfies
  $
    ln X_i ≤ (eta_m d t + 2 d e_i + d s_("ex") e_A) ln 2 = O(d^(3/2) H) = O(L^(5/6) (ln L)^(1/6)) = o(L).
  $
  By strong induction on $N$, factoring any integer of bit length $O(n_b^(5/6) (ln n_b)^(1/6))$ recursively takes expected bit time $L_(X_i)[1/3, C] = exp(O(n_b^(5/18) (ln n_b)^(13/18))) = exp(o(H))$ (*rate zero!*). Therefore low-level algebraic subcalls incur *zero* recursive multiplier and contribute only their direct call-count rate $v_("raw, lo")$!
- *Direct linear algebra, probes, and square root:* Using `OneNorm`'s streamed stack sorting and Hensel binary lifting [5, Appendices E–F] (100% deterministic, zero RH/GRH), linear algebra and square-root extraction cost rate $2 A$ (with zero archive-copy blowup on raw proposals); alternatively, retaining `U14.1`'s non-streamed frame-copy charges (`3 A` and `v_("raw, lo") + 2 A`) gives the self-contained `$8.72$` schedule. Retaining `KeyBreak`'s conservative character-probe cap gives rate $28 c$ (or $c/3$ in the separate conditional extension assuming Cureton–Thorner [10]).

For all three classical unconditional schedules (`6.29`, `7.29`, `8.72`) and the Cureton–Thorner extension (`5.32`), exact integer arithmetic (certified in Section 4) verifies the two strict cube margins
$
  (1 - s / C)^3 > 1/2, quad
  (1 - v_(A, "hi") / C)^3 > theta_("guard"),
$
together with $max("probe", "la", v_("raw, hi"), "copy"_("lo")) < C$. Strong induction on $N$ and the geometric epoch-success bound (with unconditional epoch success probability $≥ 1/3 dot 1/3 dot Omega(1)$ from Theorem 1) close the expected bit complexity at $L_(N)[1/3, C]$. #h(1fr)#box[$square$]

= Scope of the Lean 4.37.0 verification and finite checks

Four standalone `Std`-only Lean 4.37.0 modules (`TwistedMatching.lean`, `SchurSpectral.lean`, `PrivateSwitch.lean`, `UnconditionalSchedule.lean`) certify 24 core theorems without Mathlib and without axioms beyond subsets of `propext`, `Classical.choice`, and `Quot.sound`, verified across all five independent proof-term checkers (`leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, `nanoda_bin`).

#block(breakable:false)[
#set text(size:8.9pt)
#set par(justify:false,leading:.40em)
#table(columns:(1.45fr,0.50fr,2.85fr,1.30fr),align:left,inset:3.6pt,
 table.header(table.cell(fill:pale)[*Module*],table.cell(fill:pale)[*Checks*],table.cell(fill:pale)[*Formally certified statements*],table.cell(fill:pale)[*Paper reference*]),
 [`TwistedMatching.lean`],[4],[Coprime square factorization (`coprime_mul_eq_sq_left`), squarefree product uniqueness (`squarefree_mul_eq_sq_imp_eq`), Landau–Page conflict degree $≤ 1$ (`landau_page_conflict_degree_le_one`), and greedy independent set of size $≥ abs(V)/2$ (`matching_independent_set_ge_half`)],[Theorem 1, Lemma 2.1],
 [`SchurSpectral.lean`],[7],[Integer AM–GM (`two_mul_abs_mul_le_sq_add_sq`), double-sum swap (`sumNat_swap`), Schur–Gershgorin symmetric Gram bound (`schur_gershgorin_quadratic_bound`), finite Markov (`markov_count_le_sum`), principal-genus Cauchy–Schwarz (`principal_genus_pairing_lower`), capped $L^2$ deviation (`two_draw_l2_cap_bound`), and two-draw pointwise $L_infinity$ convolution (`two_draw_convolution_linf_step`)],[Theorem 1(2)–(3), Lemma 2.2],
 [`PrivateSwitch.lean`],[8],[Exact $ZZ[sqrt(-3 k u v)]$ ideal identities $U^2 = (g)$ (`ideal_gen1_sq`, `ideal_gen1_gen2`, `ideal_gen2_sq`), sign flip/preservation mod $u, v$ (`private_switch_flip_mod_u`, `private_switch_keep_mod_v`), unweighted & weighted $(1 - Delta)/2$ pairing (`half_success_from_pairing`, `weighted_half_success_from_pairing`), and distinct split-prime ideal classes (`distinct_split_prime_classes`)],[Theorem 1(2),(4), Section 2.3],
 [`UnconditionalSchedule.lean`],[5],[Exact rational verification of all 20 inequalities (including `4 R_0 < 1`, `4 R_1 < v_("hi")/kappa`, strict `OneNorm` B.3 mesh $> 11/5$ on Gaussian schedules, and cube margins) for `6.29` (`headline_629_verified`), `7.29` (`uniform_729_verified`), `8.72` (`uniform_copy_872_verified`), `5.32` (`extension_ct_532_verified`), and comparison with `14.1` (`all_four_cut_brox_141_sharply`)],[Theorem 2, Section 3],
)]

*What remains outside Lean.* Page's effective zero-free region and prime-sum error bound [8], the imported unconditional smooth-in-AP, linear-sieve, and pair-determinant concentration lemmas of Brox [4] (`U100`/`U40`/`U14.1`), and the end-to-end Turing-machine transition model remain outside Lean and rely on mathematical peer review. The standalone script `unconditional_check.py` independently verifies all four exact rational schedules (`6.29`, `7.29`, `8.72`, `5.32`) plus concrete finite instances of the matching graph, Schur–Gershgorin character sum, and twisted private switch.

= References

*1.* H. W. Lenstra, Jr. and C. Pomerance. _A rigorous time bound for factoring integers_. J. Amer. Math. Soc. 5 (1992), 483–516.

*2.* Cogentic / Google Research. _Unconditional integer factorization in time $L_(N)[1/3, O(1)]$_. Manuscript (November 2026).

*3.* The KeyBreak Cryptanalysis Agent. _Provable integer factorization via multilevel descent: approaching heuristic bounds_. Preprint (26 November 2026), 144 pp.

*4.* J. Brox. #link("https://github.com/JoseBrox/Factoring_after_Google")[Factoring after Google: U100, U40, and optimized U14.1 written proofs]. Research repository (27 November 2026), `docs/keybreak_u142_proof.md`.

*5.* A. A. Brown. #link("https://hexagonmath.org/2612.02791v1")[Complete integer factorisation at the heuristic number field sieve constant $L_(N)[1/3, (64/9)^(1/3)]$]. Hexagon preprint `2612.02791v1` (16 December 2026), 75 pp.

*6.* H. W. Lenstra, Jr., J. Pila, and C. Pomerance. _A hyperelliptic smoothness test, I_. Phil. Trans. Royal Soc. London A 345 (1993), 397–408.

*7.* H. W. Lenstra, Jr., J. Pila, and C. Pomerance. _A hyperelliptic smoothness test, II_. Proc. London Math. Soc. 84 (2002), 105–146.

*8.* H. Davenport. _Multiplicative number theory_. 3rd ed., revised by H. L. Montgomery, GTM 74, Springer (2000), Chapters 14 and 20 (Page's 1935 effective zero-free region).

*9.* D. Micciancio and O. Regev. _Worst-case to average-case reductions based on Gaussian measures_. SIAM J. Comput. 37 (2007), 267–302.

*10.* D. Cureton and J. Thorner. #link("https://hexagonmath.org/pdf/2610.00200v2")[A quasi-Riemann hypothesis for Dedekind zeta functions]. Hexagon preprint `2610.00200v2` (2026).
