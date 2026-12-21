// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let sans = "Libertinus Serif"
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Effective unconditional deterministic L[1/3] integer factorization beyond the arithmetic mean: truncated Heath-Brown splitting, Xun-Zuckerman extraction, and exact RTS constant floors", keywords: ("integer factorization", "deterministic algorithms", "third-scale", "Heath-Brown", "quadratic large sieve", "averaging sampler", "preprint"), date: datetime(year: 2026,month:12,day:21))
  set page(paper: "a4", margin: (left:24mm,right:24mm,top:25mm,bottom:23mm),
    header: [
      #set text(size:8.7pt, fill:muted)
      #text(fill:accent,weight:"bold",tracking:.75pt)[FAKTORISIERUNG 1   /   #"VIII"]
      #h(1fr) #"Effective unconditional deterministic L[1/3] factorization and constant floors"
      #v(-.35em)#line(length:100%,stroke:.5pt+rgb("#97b6b1"))
    ],
    footer: [
      #line(length:100%,stroke:.45pt+rgb("#a6bbb9"))#v(-.45em)
      #set text(size:8.5pt, fill:muted)
      #link("https://github.com/arturkorb3/faktorisierung-1")[arturkorb3 (Artur Korb) · research preprint] #h(1fr) 21 December 2026  #h(10pt) #text(fill:accent, weight:"bold")[ #context counter(page).display("1 / 1",both:true)]
    ])
  set text(font:"Libertinus Serif", lang: "en", size:10.85pt, fill:ink, hyphenate:true)
  set par(justify:true, leading:.65em, spacing:.66em)
  set heading(numbering:"1.1")
  show heading.where(level:1): set text(13.8pt, weight:"bold", fill:accent)
  show heading.where(level:2): set text(11.8pt, weight:"bold", fill:ink)
  show heading.where(level:3): set text(11.05pt, weight:"bold", fill:ink)
  show heading: set block(above:1.3em, below:.7em, sticky:true)
  show link: set text(fill:accent)
  show math.equation: set text(font:"New Computer Modern Math", size:0.96em)
  show math.equation.where(block: false): set math.frac(style: "horizontal")
  show math.equation.where(block:true): set block(above: .68em, below: .68em)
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
  text(size:9pt,weight:"bold",tracking:1.25pt,fill:accent)[PREPRINT VIII   /   WORKING DRAFT  1.4]
  v(.55em)
  block(above:0pt,below:10pt,[
    #set par(justify:false,leading:.4em)
    #text(size:19.8pt,weight:"bold",hyphenate:false)[#title]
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
#let bit = math.op("bit")
#let Img = math.op("Img")
#let ord = math.op("ord")
#let det = math.op("det")
#let gcd = math.op("gcd")
#let Pr = math.op("Pr")
#let TV = math.op("TV")
#let Tr = math.op("Tr")

#paper([Effective unconditional deterministic $L_(N)[1/3]$ integer factorization beyond the arithmetic mean: truncated Heath-Brown splitting, Xun–Zuckerman extraction, and exact RTS constant floors], [
Relative to the classical effective analytic inputs of Preprint I (`hexagon:2612.04828v1`) and Preprint V v1.3 (effective band-phase suppression, without Siegel's theorem), we establish an *unconditional* and *completely effective* deterministic complete prime-factorization framework on the third scale $L_(N)[1/3, O(1)]$ — using *no* Generalized Riemann Hypothesis (GRH), *no* Siegel ineffectiveness, *no* counting-network assumptions, and *simultaneous worst-case workspace* $S(N) ≤ L_(N)[1/3, O(1)]$ on every integer $N ≥ 2$ — covering every fixed $r$-th arithmetic moment on $[2^(b-1), 2^b)$, every short interval $[X, X + X^delta]$ ($delta > 0$), rough integers and balanced RSA semiprimes $cal(R)_(eta')(b)$ ($eta' in (0, 1/2)$) up to at most $2^((1 - (1 - 3 epsilon) eta') b)$ exceptions, and adversarial worst-case batches after bit-length preprocessing (no unconditional single-input worst-case $L_(N)[1/3]$ bound is claimed; without preprocessing, single-input worst-case time remains $L_(N)[2/3, O(1)]$). Four main results organize the paper. First, *truncated factorial saturation* at $Z = exp(beta_0 H_b)$ and $Q_0(b) = exp(C V_b)$ (valid for *every* fixed rational $C > 0$, using block-uniform scales, sequential AKS prime counting in $pp(b)$ Turing-machine workspace, and exact dyadic bands $Q_j = 2^j Q_0(b)$) paired with *ideal-basis Poisson summation* (explicit kernel ideal $frak(q) = ker rho$, period lattice $Q ZZ^2$, coset character-sum factorization, trace-dual Fourier support $mu_l in overline(frak(q)) frak(b)^(-1) frak(d)_K^(-1)$, and 3-fold integration by parts uniform for all $1 ≤ X ≤ Q$) compresses the *exponent constant* of Preprint I's unconditional splitting lemma by a factor of $1.88 dot 10^6$ (at $eta = 0.005, theta = 0.01$, yielding $43.36 sqrt(C)$ in the unified $ln N$ scale). Second, we validate the concrete arithmetic box-masked potential $tilde(Psi)_(M, u, m_0)$ with explicit penalties $Q_("mass") + Q_("Gram")^("raw") + Q_("del")^("pure")$ (conditioning $Q_("Gram")^("raw")$ directly on the exact ordinary-row events $cal(B)_j^("ord")$ of Preprint I Lemma 5, proving $bb(E)[Q_("err")] = O_("eff")(d^(-498))$ and deterministic transfer to Preprint I's Lemma 6 and Lemma 3 for each rational target $v(u, m_0)$), encode the input-independent predicate family $cal(F)_b^("V")$ uniformly across *all* admissible base calls $5 ≤ t ≤ floor(M_1^(1/8))$, close the base-call preprocessing cost on the $L_(N)[1/3]$ scale via Brun's pure sieve ($J_("cand") = exp(O((ln L_b)^2))$ consecutive candidates for $k_i$), and handle small recursion children via $M_("small") = exp(C_("ch") sqrt(L_b ln L_b))$; coupling with GUV extraction yields all guarantees without evaluating $tilde(Psi)$ or normalizers on the fast path. Third, applying the explicit indexed averaging sampler of Xun and Zuckerman (CCC 2025, Theorem 1 and Lemmas 18–20) replaces GUV's unquantified constant with the explicit Radhakrishnan–Ta-Shma-matching sample upper bound $exp((2 + 2 alpha) C_2 H_b + O_(alpha)(ln L_b))$ on $r$-th moments, while pure-algebraic proofs establish exact *dual RTS constant floors* within a postulated quadratic-score extraction model ($3 c_("GNFS")(m_f^2 kappa)^(1/3)$ decoupled and $5 c_("GNFS")(m_f^2 kappa)^(1/3)$ under the coupled $B^2 W^2$ symbolic scaling). Fourth, we prove model-scoped black-box min-entropy, composition, polynomial-width ($k_("KB") approx 2.35 b > b$), and dual Vandermonde-scale ($m = 2$ vs. $m = 5$ / $m = 16$) barriers, plus a zero-loss constant-tuple meta-theorem under explicit per-trial recognition, clock-respecting success rate, and accepted-trajectory budgets. Thirty-four finite algebraic and combinatorial results across four companion modules are formally verified in Lean 4.37.0 using only the standard library. Working draft 1.4 closes all minor-revision points of the third peer review (Bach's Theorem 3 for coprime unit witnesses, dedicated `GRHSplit(M, E)` control flow in Theorem 2(b)(i), rational parameter computability, exact $|g_(i)(a)| ≤ 2^(d + 1) X$ bound in Lemma 3.2, upper bounds for $ln D'$ and $bit(V')$, and explicit predicate recognition in Theorem 4(3)). This is an unrefereed working draft; no priority claim is made.
])

= Introduction and main results

Throughout, let $b := floor(log_2 N) + 1$ be the binary length of $N in [2^(b-1), 2^b)$, and define *all* subexponential scales uniformly in natural logarithms: for an individual integer $N$ put $L := ln N$, and for a dyadic bit-length block $[2^(b-1), 2^b)$ put the block-uniform scale $L_b := (b - 1) ln 2$ (so $L_b ≤ L < L_b + ln 2$):
$
  V_N := L^(2/3)(ln L)^(1/3), quad
  H_N := L^(1/3)(ln L)^(2/3), quad
  V_b := L_b^(2/3)(ln L_b)^(1/3), quad
  H_b := L_b^(1/3)(ln L_b)^(2/3),
$
$
  L_(x)[alpha, c] := exp((c + o(1))(ln x)^alpha (ln ln x)^(1 - alpha)).
$
Recent developments in late 2026 have reshaped the subexponential landscape of classical integer factorization. On the *randomized* (Las Vegas) worst-case front, Cogentic [7] announced unconditional $L_(N)[1/3, 105]$ expected time and $L_(N)[1/3, 40]$ workspace, subsequently sharpened to $L_(N)[1/3, 14.1]$ unconditionally by Brox [8] (`KeyBreak` route) and to the exact heuristic General Number Field Sieve constant $c_("GNFS") := (64/9)^(1/3) approx 1.923$ [15] in Lean 4.36.0 under RH and Dirichlet-GRH by Brown (`OneNorm`) [9]. On the *deterministic* worst-case front (for every composite $N$), Preprint I [1] proposed an unconditional $L_(N)[2/3, O(1)]$-time, $L_(N)[1/3, O(1)]$-space framework using classical zero-free regions with a potentially ineffective Siegel onset, and Preprint V v1.3 [2] removed Siegel's theorem via effective band-phase suppression, establishing an effective smooth-window distribution estimate `(D1)` (Corollary 4.1) and the corresponding effective onset of Preprint I's time–space theorem (Corollary 4.2, conditional on Preprint I's remaining arguments) together with finite masked-moment, pairwise total-variation, and weighted-deletion lemmas (Appendix A).

In the intermediate *deterministic average-case* regime, `gldanoob/int-fac` [6] applied the Guruswami–Umans–Vadhan (GUV) extractor [3] to Cogentic's two-field nonnegative score to obtain deterministic $L_(X)[1/3, O(1)]$ arithmetic-mean time on $[2^(b-1), 2^b)$ (covering all but $exp(O(V_X))$ inputs, with an $L_(N)[2/3, O(1)]$ worst-case fallback). That construction leaves four fundamental gaps: (i) it relies on *Dirichlet-GRH* both for the two-field moment estimates and for final splitting; (ii) it proves *no* $L_(N)[1/3]$ worst-case workspace bound; (iii) GUV's sublinear-rate seed factor $C_("GUV")$ inflates the exponent constant; and (iv) it leaves open both the exact hierarchy of guarantees beyond the arithmetic mean and the precise constant floors and width walls of black-box extraction.

The present working draft (version 1.4) resolves all four gaps relative to the published Preprint I [1] and Preprint V v1.3 [2]. Notice carefully the quantifier hierarchy: we do *not* claim an unconditional $L_(N)[1/3]$ worst-case algorithm for every single integer without preprocessing (single-input worst-case time remains $L_(N)[2/3, O(1)]$, while worst-case workspace is $L_(N)[1/3, O(1)]$ on every integer); rather, for each fixed $r ≥ 1$ we obtain $L_(X)[1/3, O(1)]$ $r$-th moments on dyadic and short intervals, $L_(N)[1/3, O(1)]$ time on almost all rough integers and balanced semiprimes, and — after a single $L[2/3]$ preprocessing pass per bit length — zero-exception $L_(N)[1/2, O(1)]$ unconditional (or $L_(N)[1/3, O(1)]$ under Dirichlet-GRH) factorization of every adversarial batch item. Throughout, all fixed algorithmic parameters ($C, beta_0, eta, theta, delta, eta', alpha$) are fixed positive *rational* (hence effectively computable) constants; whenever a procedure forms an integer ceiling of a real analytic expression (such as $m, J_0, k_b, e_b, L_("univ")$), it evaluates an explicit computable rational upper approximation (via integer roots and fixed-precision rational bounds on $ln 2, ln L_b$ with relative error $O(1/b)$ absorbed into a $+1$ integer margin) in $pp(b)$ multitape-Turing-machine bit time and space.

== Statement of main theorems

*Theorem 1 (Truncated factorial saturation, ideal-basis Poisson splitting, and Heath-Brown bound — no GRH, all rational $C > 0$).* _Fix any positive rational constants $C > 0$, $epsilon in (0, 1/10)$, $beta_0 > 0$, $eta in (0, 1)$, and $theta in (0, 1/2)$ (for concrete exponents below, $eta = 0.005, theta = 0.01$). On the bit-length block $[2^(b-1), 2^b)$, set block-uniformly $Q_0(b) := exp(C V_b)$, $m := ceil(C V_b / (ln 2))$, $Z := exp(beta_0 H_b)$, $J_0 := ceil(C V_b / (beta_0 H_b))$, and the dynamically scaled Heath-Brown prime band_
$
  gamma_C := min(1, 2 sqrt(C), beta_0) > 0, quad W_("HB")(b) := exp(gamma_C H_b).
$
_Let `TruncSplit(M, V_0; C)` be the deterministic splitting algorithm for an odd composite non-prime-power $M in [2, 2^b)$ obtained from Preprint I [1, Section 11] by: (i) replacing the global bit length $b$ in the character-sum parameters by $m$ (keeping $b$ in the $2$-adic exponentiation chain), (ii) tightening both the rational integer test bound ($1 ≤ a ≤ H^10$) and the algebraic integer search box ($(a + b s_i s_j)/2$ with $|a|, |b| ≤ H^10$) to $2 H_m^4$, (iii) setting_
$
  k_m := ceil(sqrt(((1 - theta)/(1 - eta^2)) m log_2(2 m))), quad
  alpha_Y = 1 + eta, quad alpha_D = 4 + 4 eta, \
  alpha_H = 4 + 5 eta, quad
  alpha_T = (2/(1 - 2 theta))(alpha_D + 5 alpha_H + alpha_Y + 1),
$
_with $J_m = 2^(k_m)$, $Y_m = J_m^(alpha_Y)$, $D_m = 2 J_m^(alpha_D)$, $H_m = J_m^(alpha_H)$, $T_m = J_m^(alpha_T)$, and (iv) prepending $g_0 := gcd(a^(M V_0) - 1, M)$ to every tested unit $a$ (and, if $g_0 = 1$ occurs for any tested unit, running the $2$-adic chain (S1) once on all odd primes $t in (W_("HB")(b)/2, W_("HB")(b)]$ and halting immediately thereafter). Then unconditionally, completely effectively, and with no GRH on a deterministic multitape Turing machine:_
+ _Given $E ≥ 1$ with $t^E equiv 1 mod M$ for all primes $5 ≤ t ≤ Z$, no prime divisor $p ≤ Z$ of $M$, and $bit(E) ≤ exp(c_E H_b)$, computing $C_0 = max_(8 ≤ v ≤ Z, v = 2^i) ceil(v/t(v))$ by sequential deterministic primality testing via AKS [13] up to $Z$ (simultaneously checking trial divisors $p ≤ Z$) and forming the truncated factorial multiple $V_0 := (D_0)! E$ ($D_0 = 2(2 C_0 J_0)^(J_0)$) via a binary product tree yields $bit(V_0) ≤ L_(2^b)[1/3, max((2 C)/(3 beta_0), c_E)]$, takes bit time $L_(2^b)[1/3, max(beta_0, (2 C)/(3 beta_0), c_E)]$ and workspace $O(bit(V_0) + pp(b)) ≤ L_(2^b)[1/3, max((2 C)/(3 beta_0), c_E)]$, and satisfies $p - 1 ∣ V_0$ for every prime $p ∣ M$ with $p ≤ Q_0(b)$._
+ _Define $kappa_(eta, theta) := sqrt(((1 - theta)/(1 - eta^2))(2/3))$, $c_("td")(eta, theta) := alpha_T kappa_(eta, theta)$, and $c_("el")(eta, theta) := (2 + 8 alpha_H) kappa_(eta, theta)$. As $eta, theta -> 0$, $alpha_T -> 52$ and $c_("td") -> 52 sqrt(2/3) approx 42.46$; at the example choice $eta = 0.005, theta = 0.01$ we have $alpha_T = 53.37$, $c_("td") < 43.36$, and $c_("el") < 27.79$ (compressing Preprint I's § 11 exponent constant $8.16 dot 10^7 sqrt(C)$ by a factor of $1.88 dot 10^6$). Charging the full modular-exponentiation cost $(bit(V_0) + b) dot J_m^2 H_m^8 pp(b)$ across all tested elements (which also dominates the at-most-once $W_("HB")(b)$-band test upon $g_0 = 1$), `TruncSplit(M, V_0; C)` runs in deterministic bit time_
  $
    T_("split")(M) ≤ L_(2^b)[1/3, max(c_("td")(eta, theta) sqrt(C), max((2 C)/(3 beta_0), c_E) + c_("el")(eta, theta) sqrt(C))]
  $
  _and workspace $O(bit(V_0) + b^(O(1))) ≤ L_(2^b)[1/3, max((2 C)/(3 beta_0), c_E)]$._
+ _For all $b ≥ b_(0)(epsilon, C, beta_0, eta, theta)$ (effective), $W_("HB")(b) ≤ min(H_m^4, Z)$ and $W_("HB")(b) ≪ T_m$. If `TruncSplit(M, V_0; C)` fails on $M$, then there exists an odd squarefree conductor $Q ∣ M$ ($Q = p$ or $Q = p q$) satisfying $Q > Q_0(b)$ and $(p / Q) = +1$ for every odd prime $p in (W_("HB")(b)/2, W_("HB")(b)]$._
+ _By Heath-Brown's 1995 quadratic large sieve [4, Theorem 1] on the exact dyadic bands $[Q_j, 2 Q_j]$ with $Q_j := 2^j Q_0(b)$ ($j ≥ 0$), the set $cal(E)_("split")(b; C)$ of $b$-bit integers $N in [2^(b-1), 2^b)$ failing `TruncSplit` at any recursion node $M ∣ N$ obeys_
  $
    |cal(E)_("split")(b; C)| scripts(≪)_(epsilon, C, beta_0, "eff") 2^b exp(-(1 - 3 epsilon) C V_b), quad
    |cal(E)_("split")(b; C) ∩ cal(R)_(eta')(b)| scripts(≪)_(epsilon, C, beta_0, "eff") 2^((1 - (1 - 3 epsilon) eta') b),
  $
  _where $cal(R)_(eta')(b)$ ($eta' in (0, 1/2)$) denotes $b$-bit integers with all prime factors $≥ 2^(eta' b)$ (giving relative exception fraction $scripts(≪)_(epsilon, C, beta_0, "eff") b^2 2^(-(1 - 3 epsilon) eta' b) ≪ 2^(-(1 - 4 epsilon) eta' b)$ on balanced semiprimes $p q in [2^(b-1), 2^b)$ with $p < q < 2 p$). Moreover, for *every* subinterval $I' subset.eq [2^(b-1), 2^b)$ of *any* length $Delta' = |I'| ≥ 1$ and every $epsilon_0 in (0, 1/10]$, the unnormalized exception count satisfies_
  $
    |cal(E)_("split")(b; C) ∩ I'| scripts(≪)_(epsilon_0, C, beta_0, "eff") Delta' exp(-(1 - 3 epsilon_0) C V_b) + 2^(3 epsilon_0 b).
  $

*Theorem 2 (Unconditional effective deterministic $L_(N)[1/3]$ factorization beyond the arithmetic mean — no GRH, no Siegel).* _Assume the effective analytic inputs and remaining arguments of Preprint I [1] and Preprint V v1.3 [2, Corollaries 4.1–4.2 and Appendix A], together with the classical theorems of Khale [10], Page/Davenport [11], Harcos [12], AKS [13], Heath-Brown [4], and GUV [3]. Let $C_("fast") > 0$ denote the fixed effective exponent constant bounding the per-base-call work of GUV seed enumeration ($2^(d_b) = exp(O(H_b))$), base-call preprocessing (Lemma 3.3), and Preprint I Lemma 3 extraction (so every base call runs in $L_(2^b)[1/3, C_("fast")]$ bit time and workspace and outputs $bit(E_t) ≤ L_(2^b)[1/3, C_("fast")]$). No Generalized Riemann Hypothesis, no Siegel theorem, and no counting-network hypothesis are assumed; all implied constants and onsets are effective._
+ *(Fixed $r$-th moments, short intervals, rough integers, and simultaneous $L_(N)[1/3]$ worst-case space).* _For each fixed integer $r ≥ 1$ (and parameter $C = C(r) > (40/39)(r C_("fall") + 2)$, where $L_(N)[2/3, C_("fall")]$ bounds the worst-case time of Preprint V v1.3 Corollary 4.2; for short intervals $[X, X + X^delta]$ with fixed $delta in (0, 1]$, take $epsilon_0 := min(1/10, delta/6) in (0, 1/10]$ and $C > (1 - 3 epsilon_0)^(-1)(r C_("fall") + 2)$), there is a uniform deterministic multitape Turing machine $cal(M)_r$ that completely factors every $N ≥ 2$ with simultaneous worst-case workspace $S(N) ≤ L_(N)[1/3, O(1)]$ on every input, single-input worst-case fallback time $L_(N)[2/3, C_("fall")]$, and fast-path time $L_(N)[1/3, O(sqrt(C) + C_("fast"))]$ on all but $≪ 2^b exp(-(39/40) C V_b)$ inputs in $[2^(b-1), 2^b)$, on all but $≪ 2^((1 - 0.975 eta') b)$ rough integers in $cal(R)_(eta')(b)$ ($eta' in (0, 1/2)$), and across every short interval $I = [X, X + X^delta]$ ($delta in (0, 1]$), achieving $r$-th arithmetic moment $(|I|^(-1) sum_(N in I) T(N)^r)^(1/r) ≤ L_(X)[1/3, O(sqrt(C) + C_("fast"))]$ (and for any fixed $delta > 1$, using the same dyadic parameter $C = C(r)$, achieving $≤ L_(X)[1/3, O_(delta)(sqrt(C) + C_("fast"))]$). The fast path includes all base-call preprocessing (Lemma 3.3) and never evaluates $tilde(Psi)_(M, u, m_0)$, $psi$, or $delta_(i a)$._
+ *(Adversarial worst-case batch — zero distributional assumptions).* _A single deterministic preprocessing pass per bit length $b$ in time $exp(O(V_b))$ and workspace $pp(b) ≪ L_(2^b)[1/3, O(1)]$ produces an $O(V_b)$-bit universal master $x_b^star$ (certified by exact integer summation over $cal(F)_b^("V")$ against an explicit dyadic threshold $2^(-e_b)$) that, for *every* adversarial input $N in [2^(b-1), 2^b)$ with zero exceptions: (i) either returns a proper divisor of $N$ directly or computes $E$ and $V_0$ in worst-case time and workspace $L_(N)[1/3, O(1)]$; moreover, under Dirichlet-GRH, invoking the dedicated splitter `GRHSplit(M, E)` (which bypasses `TruncSplit` and $V_0$ entirely and runs the $2$-adic chain (S1) with exponent $M E$ directly over all primes $5 ≤ t ≤ floor(5 L^2) ≤ Z$) splits every odd composite non-prime-power node via Bach's unit-witness theorem [17, Theorem 3] on $G = ker(chi_6|_( (ZZ\/6 Q ZZ)^× )) subset.neq (ZZ\/6 Q ZZ)^×$, yielding complete zero-exception $L_(N)[1/3, O(1)]$ factorization; and (ii) using child cutoff $M_("small", 1/2) = exp(C_("ch", 1/2) L_b^(3/4)(ln L_b)^(1/4))$ and running the update loop up to $Z' := exp(sqrt(L_b ln L_b)) = L_(N)[1/2, 1] ≤ floor(M_1^(1/8))$ with the *same* universal master $x_b^star$ (valid by Lemma 3.2's uniform coverage of all $5 ≤ t ≤ floor(M_1^(1/8))$) produces a full common multiple $V'$ ($p - 1 ∣ V'$ for all $p ∣ M$, $bit(V') ≤ L_(2^b)[1/2, 1]$) and completes unconditional zero-exception factorization of every adversarial $N$ in worst-case time and space $L_(N)[1/2, O(1)]$._

*Theorem 3 (Xun–Zuckerman sample upper bound and exact dual RTS constant floors in a postulated quadratic-score extraction model).*
+ *(Explicitly quantified sample upper bound on $r$-th moments via Xun–Zuckerman).* _Under the hypotheses of Theorem 2(a), applying the explicit indexed averaging sampler of Xun and Zuckerman [5, Theorem 1 and Lemmas 18–20] (whose iterated composition computes each individual sample index in $pp(b)$ deterministic time and workspace) to the explicit predicate family $cal(F)_b^("V")$ of Lemma 3.2 (trading sublinear min-entropy $K_b = O(V_b)$ for constant entropy rate via $delta_b = 2^(-eta_("XZ") b)$ with rational $eta_("XZ") > 0$, $C_("XZ") eta_("XZ") < 1/2$) replaces GUV's unquantified constant $C_("GUV")$ with the explicitly quantified, Radhakrishnan–Ta-Shma-matching sample upper bound_
  $
    t_("XZ") ≤ exp((2 + 2 alpha) C_2 H_b + O_(alpha)(ln L_b)) quad (forall " rational " alpha > 0),
  $
  _generated in streaming workspace $pp(b)$ and covering every fixed $r$-th moment on $[2^(b-1), 2^b)$ (since the exception remainder $2^(-eta_("XZ") b + O_(r)(V_b)) -> 0$ vanishes exponentially), whereas Goldreich–Wigderson Ramanujan walks [14] blow up to $exp(Theta(V_b))$ at $Delta = Theta(V_b)$ and naive entrywise matrix pooling lacks a shared prime-ideal coordinate basis across distinct perturbation tuples. (By contrast, short intervals $[X, X + X^delta]$ for arbitrary rational $delta in (0, 1]$ and the sharp RSA exception exponent in Theorem 2(a) require GUV's $exp(O(V_b))$ exception set rather than Xun–Zuckerman's $2^((1 - eta_("XZ")) b)$.)_
+ *(Exact dual RTS constant floors in the postulated quadratic-score extraction model).* _Consider the parametric optimization model of an $m_f$-field ($m_f in {1, 2}$) quadratic score with shift-height ratio $kappa ≥ 1$, factor base $B = exp(beta_0 H_b)$, mark range $A = exp(alpha_0 H_b)$, Dickman smoothness rate $gamma_("sm") = (kappa/delta_0 + delta_0 alpha_0)/(3 beta_0)$, mark supply $alpha_0 ≥ beta_0 + m_f gamma_("sm")$, and postulated black-box RTS seed cost $d ≥ 2 log_2(1/epsilon) - O(1)$ [16, Theorem 1.9] with accuracy parameter $epsilon^(-1) = exp(C_2 H_b)$. For every feasible $(delta_0, beta_0, alpha_0) in RR_(>0)^3$:_
  - *(Decoupled model floor).* _Under the postulated scaling $C_2 ≥ max(2 beta_0, 2 m_f gamma_("sm"))$ and $tilde(O)(A + B)$ per-seed cost,_
    $
      2 max(2 beta_0, 2 m_f gamma_("sm")) + alpha_0 ≥ (192 m_f^2 kappa)^(1/3) = 3 c_("GNFS") (m_f^2 kappa)^(1/3)
      = cases(5.7690 kappa^(1/3) quad & (m_f = 1), 9.1577 kappa^(1/3) quad & (m_f = 2).)
    $
  - *(Coupled symbolic Gram model floor).* _Under the postulated scaling $C_2 ≥ 2 beta_0 + 2 m_f gamma_("sm")$ (matching the symbolic expansion of $Q_("Gram")^("raw")$ in Section 3.1), the model minimum increases by an exact factor of $5/3$ to_
    $
      2(2 beta_0 + 2 m_f gamma_("sm")) + alpha_0 ≥ (8000/9 m_f^2 kappa)^(1/3) = 5 c_("GNFS") (m_f^2 kappa)^(1/3)
      = cases(9.6150 kappa^(1/3) quad & (m_f = 1), 15.2629 kappa^(1/3) quad & (m_f = 2).)
    $
  _In both models equality holds uniquely at $beta_0 = m_f gamma_("sm")$, $alpha_0 = 2 beta_0$, and $delta_0 = sqrt(kappa / alpha_0)$. These are exact optimization theorems under the postulated model hypotheses; proving necessity over all equivalent potential representations or non-black-box witness selectors would require a separate minimality proof._

*Theorem 4 (Model-scoped black-box min-entropy wall, polynomial-width wall, dual Vandermonde scale thresholds, and constant-tuple meta-theorem).*
+ *(Min-entropy & composition wall).* _Every black-box $(K_b, epsilon)$-extractor $E : {0, 1}^b × {0, 1}^(d_b) -> {0, 1}^(k_b)$ obeys $K_b ≥ k_b - d_b - log_2(1/(1 - epsilon))$. Consequently, in the universal black-box extractor model on any search space of width $k_b = Theta(V_b)$ with seed length $d_b = O(H_b)$, no oblivious sampler can certify coverage of arbitrary dense witness sets with fewer than $exp(Omega(V_b))$ bad inputs; composing $E$ with $T = L_(2^b)[1/3]$ derived masters $h_(1)(N), dots.c, h_(T)(N)$ (including $N + j$ and expander walks) preserves this bound verbatim. Overcoming this wall requires abandoning universal black-box extraction and exploiting non-generic number-theoretic structure of $N$._
+ *(Polynomial-width wall & dual Vandermonde scale thresholds).* _In `KeyBreak U14.1` [8] (and `OneNorm` [9]), a single random degree-$d$ polynomial $F = F_0 + 2(w hat(F) + G R_(bold(c)))$ has exact asymptotic width $k_("KB") / b = 46523/19800 + o(1) approx 2.3496 > 2$ (two independent degree-$d$ polynomials require $4.6993 b > 4 b$ bits), making direct single-input black-box extraction from $b$ bits impossible (minimum tuple size $r ≥ 3$, two-polynomial pair $r ≥ 5$). Truncating $R_(bold(c))$ to $m = 2$ homogeneous coordinates gives $O(V_b)$-bit width and preserves the $2 V_0^2 / H = M^(-2.0152) ≪ Y_1^(-2)$ pair-decoupling error, whereas full $m × m$ Vandermonde determinant scales ($V_0^(m(m-1))$) exceed $H$ already at $m = 5$ and even single-row norm scales ($V_0^(m-1)$) exceed $H$ at $m = 16$ (ruling out direct extensions of `KeyBreak`'s lattice-determinant TV estimate at those degrees, without claiming impossibility for unrelated proof methods)._
+ *(Constant-tuple meta-theorem, zero constant loss).* _Let $cal(A)$ be a self-certifying (Las Vegas) procedure whose adaptive execution visits at most $pp(b)$ nodes, whose node witnesses have width $≤ gamma b$, whose node predicates across all $b$-bit inputs lie in an input-independent family $cal(G)_b$ of size $≤ 2^(beta b)$ (with fixed rational $gamma, beta, p_0 > 0$), and which satisfies three uniform deterministic conditions: (i) every individual witness trial — whether accepted or rejected — halts in worst-case bit time $L_(N)[1/3, c_(cal(A))]$ and *deterministically decides* whether the tested sample satisfies the current node's predicate in $cal(G)_b$; (ii) at every visited node, a uniform random witness satisfies that node's predicate (and is therefore accepted within the $L_(N)[1/3, c_(cal(A))]$ trial clock) with probability at least $p_0 > 0$; and (iii) whenever every visited node receives an accepted witness from $cal(G)_b$, the deterministic execution along that trajectory halts and certifies a factorization in worst-case bit time $L_(N)[1/3, c_(cal(A))]$. Setting $r_0 := ceil(gamma + C_("XZ")(beta + 1/2)) + 1 = O(1)$ (accounting for $b - 1$ random bits per integer in $[2^(b-1), 2^b)$), Xun–Zuckerman derandomizes $cal(A)$ on all but a $2^(-b/2)$ fraction of $r_0$-tuples $(N_1, dots.c, N_(r_0)) in [2^(b-1), 2^b)^(r_0)$ using at most $t_("XZ") = O_(alpha)(b^(1 + alpha)) = pp(b)$ samples per node — incurring zero additive loss in $c_(cal(A))$._

= Truncated factorial saturation and ideal-basis Poisson splitting (Theorem 1)

Removing Dirichlet-GRH from `int-fac`'s deterministic $L_(X)[1/3]$ framework encounters *two* obstacles beyond the two-field score itself. First, Preprint I [1, Section 2] builds $V = D! E$ by trial-dividing primes up to $Z = floor(M_1^(1/8)) = L_(N)[2/3]$ (throughout, $M ≤ N$ denotes the composite modulus being split, while $M_1 := ceil(M^(1/d_M))$ denotes Preprint I's $d_M$-th root parameter on $M$), which would destroy the $L_(N)[1/3]$ fast path. Second, even given a short common multiple $V$, Preprint I's unconditional supplied-order splitter [1, Section 11] takes time $L_(M)[1/2, O(1)]$. We solve both obstacles for *every* fixed $C > 0$ by truncating at $Q_0 := exp(C V_N)$, scaling the Heath-Brown sub-band dynamically with $sqrt(C)$, and giving a self-contained ideal-basis Poisson summation proof covering all $1 ≤ X ≤ Q$.

== Truncated factorial saturation, local order transfer, and the $2$-adic dichotomy

Work uniformly on the dyadic block $[2^(b-1), 2^b)$ with $L_b = (b - 1) ln 2$, $V_b = L_b^(2/3)(ln L_b)^(1/3)$, $H_b = L_b^(1/3)(ln L_b)^(2/3)$, $Q_0(b) = exp(C V_b)$, and $Z = exp(beta_0 H_b) = L_(2^b)[1/3, beta_0]$ ($beta_0 > 0$). Testing every integer $n in [2, Z]$ sequentially for primality via AKS [13] on a deterministic multitape Turing machine simultaneously performs trial division of $M$ by all primes $p ≤ Z$ and records the exact prime counts $t(v) = |PP ∩ [5, v]|$ at every power of two $8 ≤ v = 2^i ≤ Z$, in bit time $Z pp(ln Z) + Z pp(b) = L_(2^b)[1/3, beta_0]$ and workspace $pp(ln Z) + O(b) = pp(b)$ (with no RAM-to-TM simulation overhead). If no divisor is found, every prime $p ∣ M$ exceeds $Z$. Given $E ≥ 1$ with $t^E equiv 1 mod M$ for all primes $5 ≤ t ≤ Z$ and $bit(E) ≤ exp(c_E H_b)$, set
$
  J_0 := ceil((C V_b)/(beta_0 H_b)) = Theta((C/beta_0)(L_b/(ln L_b))^(1/3)), quad
  C_0 := max_(8 ≤ v ≤ Z, v = 2^i) ceil(v/t(v)) = O(beta_0 H_b), \
  D_0 := 2(2 C_0 J_0)^(J_0), quad
  V_0 := (D_0)! E.
$
*Proof of Theorem 1(1).* Let $p ∣ M$ be any prime with $Z < p ≤ Q_0(b)$. Since $Z^(J_0) ≥ Q_0(b) ≥ p$, the least integer $j ≥ 2$ with $p ≤ Z^j$ obeys $2 ≤ j ≤ J_0$. Put $z := (p/2)^(1/j)$; then $8 ≤ sqrt(Z/2) < z < Z$ (for large $b$). The greatest power of two $v = 2^i ≤ z$ satisfies $v > z/2$ and $t(v) ≥ v/C_0 > z/(2 C_0)$. Unordered $j$-element multisets of primes in $[5, v]$ multiply to distinct positive integers $≤ v^j ≤ p/2 < p$, hence distinct elements of the subgroup $H ≤ FF_p^×$ generated by primes $5 ≤ t ≤ Z$. Thus
$
  |H| ≥ binom(t(v) + j - 1, j) ≥ (t(v)^j)/(j!) ≥ p/(2(2 C_0)^j j!) > (p - 1)/(2(2 C_0 J_0)^(J_0)) = (p - 1)/D_0,
$
so $[FF_p^× : H] < D_0$ divides $(D_0)!$. As $E$ annihilates $H$, $V_0 = (D_0)! E$ annihilates $FF_p^×$, giving $p - 1 ∣ V_0$. By the effective prime number theorem, $2 C_0 J_0 = O(C V_b)$, so $ln(2 C_0 J_0) = (2/3) ln L_b + O(ln ln L_b + ln(2 + C))$ and $ln D_0 = ((2 C)/(3 beta_0) + o(1)) H_b$. By Stirling's bound, $bit((D_0)!) = O(D_0 ln D_0) = L_(2^b)[1/3, (2 C)/(3 beta_0)]$. Computing $(D_0)!$ via a balanced binary product tree with fast integer multiplication (depth $ceil(log_2 D_0) = O(H_b)$) and multiplying by $E$ takes bit time $tilde(O)(bit(V_0)) ≤ L_(2^b)[1/3, max((2 C)/(3 beta_0), c_E)]$ and workspace $O(bit(V_0))$. Combining with the sequential AKS prime pass for $C_0$ yields total multitape-TM bit time $L_(2^b)[1/3, max(beta_0, (2 C)/(3 beta_0), c_E)]$ and workspace $O(bit(V_0) + pp(b)) ≤ L_(2^b)[1/3, max((2 C)/(3 beta_0), c_E)]$. #h(0.6em)#h(1fr)#box[$square$]

*Lemma 2.1 (Local order transfer under $g_0 = M$).* _Let $M$ be an odd composite integer, write $M V_0 = 2^s R_0$ with $R_0$ odd, and suppose a single unit $a mod M$ satisfies $g_0 := gcd(a^(M V_0) - 1, M) = M$. Then for every exact prime power $p^e ∥ M$, writing $ord_(p)(a) = 2^k u$ ($u$ odd), we have $u ∣ R_0$ and $ord_(p^e)(a^(R_0)) = ord_(p)(a^(R_0)) = 2^k = 2^(nu_(2)(ord_(p)(a)))$, without assuming $p - 1 ∣ V_0$._

*Proof.* Since $a^(2^s R_0) equiv 1 mod p^e$, we have $2^k u ∣ 2^s R_0$. Because $u$ is odd, $gcd(u, 2^s) = 1$, forcing $u ∣ R_0$ (verified in Lean as `TruncatedSplit.odd_part_divides_R0`). Hence $(a^(R_0))^(2^k) = a^(2^k R_0) equiv 1 mod p$, while for $k ≥ 1$, $(a^(R_0))^(2^(k-1)) = a^(2^(k-1) R_0) equiv.not 1 mod p$ because $2^k ∤ 2^(k-1) R_0$ ($R_0$ odd). Thus $ord_(p)(a^(R_0)) = 2^k$. Since $ker((ZZ\/p^e ZZ)^× -> FF_p^×)$ has odd order $p^(e-1)$ and $a^(R_0)$ has $2$-power order dividing $2^s$ modulo $p^e$, we obtain $ord_(p^e)(a^(R_0)) = ord_(p)(a^(R_0)) = 2^k$. #h(0.6em)#h(1fr)#box[$square$]

Before running the $2$-adic chain (S1) of [1, Section 11] on any tested unit $a$, `TruncSplit` computes $g_0 := gcd(a^(M V_0) - 1, M)$, returning any proper divisor $1 < g_0 < M$ immediately. To analyze a complete failure of `TruncSplit` on an odd composite non-prime-power $M$ uniformly across both $g_0 = M$ and $g_0 = 1$, write $M V_0 = 2^s R_0$ ($R_0$ odd, so $s = nu_(2)(V_0)$) and $s_("max") := max_(p ∣ M) nu_(2)(p - 1)$:
+ *Case $s < s_("max")$ (applies regardless of whether $g_0 = 1$ or $g_0 = M$):* Pick any prime $p ∣ M$ with $nu_(2)(p - 1) = s_("max")$ and set $Q := p$. Necessarily $p > Q_0(b)$ (for if $p ≤ Q_0(b)$, Theorem 1(1) gives $p - 1 ∣ V_0$, forcing $s_("max") ≤ s$, a contradiction). For every odd prime $t in (W_("HB")(b)/2, W_("HB")(b)] subset.eq [5, Z]$ (for large $b$), we have $t^(V_0) equiv 1 mod p$ (as $t^E equiv 1 mod M$ and $E ∣ V_0$), so $d = ord_(p)(t)$ divides both $V_0 = 2^s R'_0$ ($R'_0$ odd) and $p - 1 = 2^(s_("max")) u$ ($u$ odd), hence $d ∣ 2^(s_("max") - 1) u = (p - 1)/2$ (verified in Lean as `TruncatedSplit.two_adic_val_below_max_divides_half`). Thus $(t / p) = +1$ holds *automatically* for every $t in (W_("HB")(b)/2, W_("HB")(b)]$ with conductor $Q = p > Q_0(b)$.
+ *Case $s ≥ s_("max")$:* Fix two distinct primes $p_1, p_2 ∣ M$. If $nu_(2)(p_1 - 1) = nu_(2)(p_2 - 1)$, put $chi(a) := (a/p_1)(a/p_2)$ (conductor $Q = p_1 p_2$); otherwise, taking $nu_(2)(p_1 - 1) > nu_(2)(p_2 - 1)$, put $chi(a) := (a/p_1)$ (conductor $Q = p_1$). Thus $chi$ is a primitive quadratic character of odd squarefree conductor $Q ∣ M$ with every prime divisor $> T_m$. For any unit $a$ satisfying $a^(M V_0) equiv 1 mod M$, Lemma 2.1 implies that failure of the $2$-adic chain (S1) forces $nu_(2)(ord_(p_1)(a)) = nu_(2)(ord_(p_2)(a))$; since $(a/p) = -1 <==> nu_(2)(ord_(p)(a)) = nu_(2)(p - 1)$ in the cyclic group $FF_p^×$, this forces $chi(a) = +1$.
  - *Subcase $g_0 = 1$ occurs for some tested unit $a$:* Then $p ∤ (a^(M V_0) - 1)$ for every prime $p ∣ M$, which by Theorem 1(1) deterministically proves $p > Q_0(b)$ for *every* prime $p ∣ M$ (verified in Lean as `TruncatedSplit.small_prime_rules_out_gcd_one`), hence $Q > Q_0(b)$. `TruncSplit` immediately runs (S1) *once* across all odd primes $t in (W_("HB")(b)/2, W_("HB")(b)] subset.eq [5, Z]$ (where $t^(M V_0) equiv 1 mod M$ holds unconditionally from $t^E equiv 1 mod M$) and halts, forcing $chi(t) = (t/Q) = +1$ on $(W_("HB")(b)/2, W_("HB")(b)]$ upon failure.
  - *Subcase $g_0 = M$ for every tested unit $a$:* Then $a^(M V_0) equiv 1 mod M$ and $chi(a) = +1$ hold for $-1$, all integers $1 ≤ a ≤ 2 H_m^4$, and all residues $(a + b s_i s_j)/2 mod M$ with $|a|, |b| ≤ 2 H_m^4$. In particular $chi(t) = +1$ already holds for all odd primes $t in (W_("HB")(b)/2, W_("HB")(b)] subset.eq [1, 2 H_m^4]$. We prove in Section 2.2 below that $Q ≤ Q_0(b)$ leads to a contradiction, forcing $Q > Q_0(b)$.

== Ideal-basis Fourier duality, 3-fold integration by parts, and exclusion of $Q ≤ Q_0(b)$

Assume we are in Subcase $s ≥ s_("max")$ with $g_0 = M$ for every tested unit, and suppose for contradiction that $T_m < Q ≤ Q_0(b) ≤ 2^m$. We give a complete, self-contained proof of the contradiction, closing every step of the modified (S1)–(S6) chain.

*Step 1 (Square roots, ideal signs, triple compatibility (S2), and (S3), (S5), (S6)).* Because $Y_m = J_m^(alpha_Y) ≪ 2 H_m^4$, each of the first $2 J_m + 2$ odd primes $ell ≤ Y_m$ is a tested unit satisfying $ell^(M V_0) equiv 1 mod M$. By Lemma 2.1, $b_ell := ell^(R_0) mod M$ has the same $2$-power order modulo every $p^e ∥ M$. Choosing $g$ to maximize this order and lifting exponents bitwise modulo $M$ (exactly as in [1, Section 11], using only $b_ell^(2^s) equiv 1 mod M$) pairs same-parity primes into $J_m$ positive, squarefree, pairwise coprime products $d_1, dots.c, d_(J_m) ≤ Y_m^2$ with square roots $s_i mod M$, $s_i^2 equiv d_i mod M$.

For any pair $i < j$, set $K = K_(i j) := QQ(sqrt(d_i d_j))$ with fundamental discriminant $Delta_K ≤ 4 d_i d_j ≤ 4 D_m$ ($D_m = 2 J_m^(4 alpha_Y) = 2 Y_m^4$) and real embeddings $sigma : K -> RR^2$. Every nonzero algebraic integer $alpha = (a + b sqrt(d_i d_j))/2 in cal(O)_K$ with $|alpha^((1))|, |alpha^((2))| ≤ H_m^4$ obeys $|a| = |alpha^((1)) + alpha^((2))| ≤ 2 H_m^4$, $|b| = |alpha^((1)) - alpha^((2))|/sqrt(d_i d_j) < 2 H_m^4$, and $|upright(N)(alpha)| ≤ H_m^8 < T_m$ (since $8 alpha_H < alpha_T$); hence $alpha$ evaluates to a tested unit modulo $M$ with $chi(alpha) = +1$. Every integral ideal $frak(a) subset.eq cal(O)_K$ of norm $a$ coprime to $Q$ has covolume $a sqrt(Delta_K) ≤ 2 a sqrt(D_m)$, so Minkowski's theorem yields $0 ≠ alpha in frak(a)$ with $|alpha^((r))| ≤ sqrt(2 a sqrt(Delta_K)) ≤ 2 D_m^(1/4) sqrt(a) ≤ H_m sqrt(a)$ (since $alpha_H > alpha_D$). Independence of choice ($alpha overline(beta)/a$ has embeddings $≤ H_m^2 ≤ H_m^4$ and rational cofactor $≤ H_m^2 ≤ 2 H_m^4$), multiplicativity ($alpha beta overline(gamma)/(a b)$ has embeddings $≤ H_m^3 ≤ H_m^4$), and positivity on prime ideals above $r ≤ Y_m$ (embeddings $≤ H_m Y_m ≤ H_m^2 ≤ H_m^4$) follow immediately. For three distinct indices $i, j, l$ and a completely split odd prime $r$ in $F = QQ(sqrt(x), sqrt(y))$ ($x = d_i d_j, y = d_j d_l ≤ D_m$), the order $ZZ[1, sqrt(x), sqrt(y), sqrt(x y)]$ has embedding determinant $16 x y ≤ 16 D_m^2$, so a prime ideal $frak(P) subset.eq cal(O)_F$ above $r$ has covolume $≤ 16 D_m^2 r$. Minkowski's convex body theorem in $RR^4$ yields $0 ≠ beta in frak(P)$ with $|sigma_(k)(beta)| ≤ 2 D_m^(1/2) r^(1/4)$ ($k = 1, dots.c, 4$), relative norms $|beta_(u v)^((r))| ≤ 4 D_m sqrt(r) ≤ H_m sqrt(r)$ (since $alpha_H = alpha_D + eta > alpha_D$), and rational cofactor $1 ≤ |upright(N)_(F \/ QQ)(beta)|/r ≤ 16 D_m^2 ≤ 2 H_m^4 < T_m$. As $beta$ evaluates to a unit mod $Q$ ($chi(beta^2) = 1$) and $chi(-1) = 1$, triple compatibility (S2) holds, hence the positive semidefinite matrix bound (S3) of [1, Section 11] holds verbatim: $sum_(1 ≤ i, j ≤ J_m) b_(i j)(a) ≥ J_m^2 bold(1)_(a " is " Y_m"-smooth")$ for all odd $a$ coprime to $Q$.

Likewise, for any integral ideal $frak(a) ≠ 0$ of norm $a$ in $K = K_(i j)$, rescaling $sigma(frak(a))$ by $1/sqrt(a)$ gives covolume $sqrt(Delta_K)$ and shortest vector length $≥ sqrt(2)$ (by AM–GM on $|upright(N)(alpha)| ≥ a$), so a reduced basis has fundamental-cell diameter $O(sqrt(Delta_K))$; dividing by $H_m$ gives the Riemann sum (S5) with error $O(sqrt(D_m)/H_m)$. Fixing $W in C_c^(infinity)((1/2, 3))$ nonnegative with $W ≡ 1$ on $[1, 2]$ and $G in C_c^(infinity)((-1, 1)^2)$ nonnegative of integral $1$, inserting (S5) into $sum_(gcd(a, 2 Q) = 1) b_(i j)(a) W(a/X)$ and setting $frak(b) = (alpha)/frak(a)$ (norm $b = |upright(N)(alpha)|/a ≤ H_m^2$) yields (S6) up to $O(X ln(2 X)(sqrt(D_m)/H_m + 1/T_m))$:
$
  sum_(gcd(a, 2 Q) = 1) b_(i j)(a) W(a/X)
  = frac(sqrt(Delta_K), H_m^2) sum_(cal(N) frak(b) = b ≤ H_m^2) sum_(0 ≠ alpha in frak(b))^prime
    chi(rho(alpha)) W(|upright(N)(alpha)|/(b X)) G((sigma(alpha))/(H_m sqrt(|upright(N)(alpha)|/b)))
    + O(X ln(2 X)(sqrt(D_m)/H_m + 1/T_m)),
$
where the prime restricts $|upright(N)(alpha)|/b$ to odd integers and there are $sum_(b ≤ H_m^2) tau(b) = O(H_m^2 ln(2 H_m))$ outer ideals $frak(b)$.

*Lemma 2.2 (Explicit ideal-basis evaluation kernel, period lattice, and trace-dual Fourier support).* _Fix $K = K_(i j)$ and an integral ideal $frak(b) subset.eq cal(O)_K$ of norm $b ≤ H_m^2$. Let $cal(O)_K = ZZ + ZZ theta$ ($theta = sqrt(d_i d_j)$ if $d_i d_j ≡ 2, 3 mod 4$; $theta = (1 + sqrt(d_i d_j))/2$ if $d_i d_j ≡ 1 mod 4$), and define the evaluation ring homomorphism $rho : cal(O)_K -> ZZ\/Q ZZ$ by $rho(x + y theta) := x + t y mod Q$ (where $t := s_i s_j mod Q$ or $2^(-1)(1 + s_i s_j) mod Q$, respectively). Let $frak(q) := ker rho$. Choose any $ZZ$-basis $(omega_1, omega_2)$ of $frak(b)$ with embedding matrix $B_(frak(b)) := [sigma(omega_1), sigma(omega_2)] in op("GL")_(2)(RR)$ ($|det B_(frak(b))| = b sqrt(Delta_K)$). Then:_
+ _$frak(q) := ker rho$ is the unique kernel ideal of the fixed evaluation homomorphism $rho$ (in general, a split prime $p$ has two distinct prime ideals $frak(p) ≠ overline(frak(p))$ with quotient $FF_p$; $rho$ selects one); it satisfies $cal(O)_K \/ frak(q) tilde.equiv ZZ\/Q ZZ$, $cal(N)(frak(q)) = Q$, $frak(q) overline(frak(q)) = Q cal(O)_K$, and $2 frak(b) + frak(q) = cal(O)_K$._
+ _The norm form $q_(frak(b))(x_1, x_2) := upright(N)(x_1 omega_1 + x_2 omega_2)/b$ has integer coefficients, so oddness of $|upright(N)(alpha)|/b$ partitions $frak(b)$ into at most $4$ parity cosets $alpha_(h)(j) = alpha_0 + 2(j_1 omega_1 + j_2 omega_2)$ ($h in {0, 1}^2$, $alpha_0 = h_1 omega_1 + h_2 omega_2$, $j in ZZ^2$)._
+ _On each odd coset $h$, the character factor $j |-> chi(rho(alpha_(h)(j)))$ is strictly periodic modulo $Q ZZ^2$, so 2D Poisson summation gives_
  $
    S(frak(b), h) := sum_(j in ZZ^2) chi(rho(alpha_(h)(j))) F_(h)(j)
    = 1/Q^2 sum_(l in ZZ^2) Sigma_(frak(b), h)(l) hat(F)_(h)(l/Q),
  $
  _where $F_(h)(v) := W(|upright(N)(sigma^(-1)(sigma(alpha_0) + 2 B_(frak(b)) v))|/(b X)) G((sigma(alpha_0) + 2 B_(frak(b)) v)/(H_m sqrt(|upright(N)(dots.c)|/b))) in C_c^(infinity)(RR^2)$ and $Sigma_(frak(b), h)(l) := sum_(r in (ZZ\/Q ZZ)^2) chi(rho(alpha_0) + 2 r_1 rho(omega_1) + 2 r_2 rho(omega_2)) e^(2 pi i (r dot.op l)/Q)$._
+ _Let $(omega_1^*, omega_2^*)$ be the trace-dual $QQ$-basis of $K$ satisfying $Tr_(K\/QQ)(omega_r^* omega_s) = delta_(r s)$, so its embedding matrix is $B_(frak(b))^* = B_(frak(b))^(-top)$, and for $l in ZZ^2$ set $mu_l := l_1 omega_1^* + l_2 omega_2^* in frak(b)^or = frak(b)^(-1) frak(d)_K^(-1)$ (so $sigma(mu_l) = B_(frak(b))^(-top) l$). Then $Sigma_(frak(b), h)(l) = 0$ unless $l ≠ 0$ and $mu_l in overline(frak(q)) frak(b)^(-1) frak(d)_K^(-1)$, in which case $|Sigma_(frak(b), h)(l)| ≤ Q sqrt(Q)$._

*Proof.* (1) Because $Q$ is odd and $(s_i s_j)^2 equiv d_i d_j mod Q$, $t$ satisfies the minimal polynomial of $theta$ mod $Q$, so $rho$ is a surjective ring homomorphism and $frak(q) = ker rho$ is uniquely determined with $cal(N)(frak(q)) = |cal(O)_K \/ frak(q)| = Q$. Every prime $p ∣ Q$ obeys $p > T_m > 4 D_m ≥ Delta_K$, so $p$ splits completely in $cal(O)_K$ as $(p) = frak(p) overline(frak(p))$ with $frak(p) ≠ overline(frak(p))$ and $frak(p) = ker(cal(O)_K -> FF_p)$; multiplying over $p ∣ Q$ gives $frak(q) overline(frak(q)) = Q cal(O)_K$. Since $2 b ≤ 2 H_m^2 < T_m < p$ for every $p ∣ Q$, we have $gcd(2 b, Q) = 1$, hence $2 frak(b) + frak(q) = cal(O)_K$.

(2) Since $upright(N)(alpha) in b ZZ$ for all $alpha in frak(b)$, $a_0 := upright(N)(omega_1)/b$, $c_0 := upright(N)(omega_2)/b$, and $b_0 := (upright(N)(omega_1 + omega_2) - upright(N)(omega_1) - upright(N)(omega_2))/b$ all lie in $ZZ$, so $q_(frak(b))(x_1, x_2) = a_0 x_1^2 + b_0 x_1 x_2 + c_0 x_2^2 in ZZ[x_1, x_2]$ depends mod $2$ only on $(x_1, x_2) mod 2$.

(3) Periodicity of $j |-> chi(rho(alpha_0) + 2 j_1 rho(omega_1) + 2 j_2 rho(omega_2))$ modulo $Q ZZ^2$ is immediate; splitting $j = r + Q n$ ($r in (ZZ\/Q ZZ)^2, n in ZZ^2$) and applying 2D Poisson summation to $n |-> F_(h)(r + Q n) in C_c^(infinity)(RR^2)$ gives the displayed formula.

(4) Define $psi : ZZ^2 -> ZZ\/Q ZZ$ by $psi(r_1, r_2) := 2 r_1 rho(omega_1) + 2 r_2 rho(omega_2) = rho(2 r_1 omega_1 + 2 r_2 omega_2)$. Because $2 frak(b) + frak(q) = cal(O)_K$, the induced homomorphism $overline(psi) : (ZZ\/Q ZZ)^2 -> ZZ\/Q ZZ$ is surjective, so its kernel $K_(overline(psi)) := ker overline(psi)$ has size $|K_(overline(psi))| = Q$ and lifts to $ker psi = {k in ZZ^2 : k_1 omega_1 + k_2 omega_2 in frak(b) ∩ frak(q) = frak(b) frak(q)}$ (using $gcd(2, Q) = 1$ and coprimality $frak(b) + frak(q) = cal(O)_K$). Pick $r_0 in (ZZ\/Q ZZ)^2$ with $overline(psi)(r_0) = 1 mod Q$; decomposing $r = u r_0 + k$ ($u in ZZ\/Q ZZ, k in K_(overline(psi))$) factors the character sum identically:
$
  Sigma_(frak(b), h)(l)
  = (sum_(u in ZZ\/Q ZZ) chi(rho(alpha_0) + u) e^(2 pi i u (r_0 dot.op l)/Q))
    dot (sum_(k in K_(overline(psi))) e^(2 pi i (k dot.op l)/Q)).
$
The second factor equals $Q$ if $k dot.op l equiv 0 mod Q$ for all $k in K_(overline(psi))$ and $0$ otherwise. Shifting $v := rho(alpha_0) + u mod Q$ turns the first factor (up to a unit phase) into the Gauss sum $sum_(v mod Q) chi(v) e^(2 pi i v (r_0 dot.op l)/Q)$ of the *primitive* character $chi mod Q$, whose modulus equals $sqrt(Q)$ if $gcd(r_0 dot.op l, Q) = 1$ and $0$ otherwise (in particular $Sigma_(frak(b), h)(0) = 0$ and $|Sigma_(frak(b), h)(l)| ≤ Q sqrt(Q)$ always). Finally, because $K$ is real quadratic, the Euclidean inner product on $RR^2$ is the field trace pairing $sigma(beta) dot.op sigma(alpha) = Tr_(K\/QQ)(beta alpha)$, so $(B_(frak(b))^*)^top B_(frak(b)) = I_2 ==> B_(frak(b))^* = B_(frak(b))^(-top)$ and for every $alpha = k_1 omega_1 + k_2 omega_2 in frak(b)$ we have identically (verified in Lean as `TruncatedSplit.trace_dual_inner_invariance`):
$
  Tr_(K\/QQ)(mu_l alpha) = sigma(mu_l) dot.op sigma(alpha) = (B_(frak(b))^(-top) l)^top (B_(frak(b)) k) = k dot.op l.
$
Therefore $k dot.op l equiv 0 mod Q$ for all $k in K_(overline(psi))$ holds if and only if $Tr_(K\/QQ)((mu_l/Q) frak(b) frak(q)) subset.eq ZZ$, i.e., $mu_l/Q in (frak(b) frak(q))^or = frak(q)^(-1) frak(b)^(-1) frak(d)_K^(-1)$, which using $Q frak(q)^(-1) = overline(frak(q))$ is equivalent to $mu_l in overline(frak(q)) frak(b)^(-1) frak(d)_K^(-1)$. #h(0.6em)#h(1fr)#box[$square$]

*Lemma 2.3 (3-fold integration by parts and uniform character-sum bound for all $1 ≤ X ≤ Q$).* _For every $i ≠ j$ and every $X in [1, Q]$,_
$
  |sum_(gcd(a, 2 Q) = 1) b_(i j)(a) W(a/X)|
  ≪ sqrt(Q) dot D_m H_m^3 ln(2 H_m) + X ln(2 X)(sqrt(D_m)/H_m + 1/T_m).
$

*Proof.* In $hat(F)_(h)(l/Q) = integral_(RR^2) F_(h)(v) e^(-2 pi i (l/Q) dot.op v) dif v$, substitute $z := (sigma(alpha_0) + 2 B_(frak(b)) v)/sqrt(b X)$, so $v = (1/2) B_(frak(b))^(-1)(sqrt(b X) z - sigma(alpha_0))$. The Jacobian determinant is $(b X)/(4 |det B_(frak(b))|) = X/(4 sqrt(Delta_K))$ ($b$ cancels identically), and the frequency transforms to
$
  eta(l) := (sqrt(b X))/(2 Q) B_(frak(b))^(-top) l = (sqrt(b X))/(2 Q) sigma(mu_l),
$
giving $|hat(F)_(h)(l/Q)| = (X/(4 sqrt(Delta_K))) |integral_(Omega_(H_m)) h(z) e^(-2 pi i eta(l) dot.op z) dif z|$, where $h(z) := W(|z_1 z_2|) G(z/(H_m sqrt(|z_1 z_2|)))$ is supported on $Omega_(H_m) := {z in RR^2 : 1/2 < |z_1 z_2| < 3, |z_1|, |z_2| ≤ sqrt(3) H_m}$ (independent of $frak(b), h, Delta_K, X$). On $Omega_(H_m)$ we have $|z_1|, |z_2| ≥ (2 sqrt(3) H_m)^(-1)$ and $|z_2| < 3/|z_1|$, whence $"Area"(Omega_(H_m)) ≤ 4 integral_((2 sqrt(3) H_m)^(-1))^(sqrt(3) H_m) (5/2) t^(-1) dif t = O(ln H_m)$. Moreover, the arguments $u_1 = z_1/(H_m sqrt(|z_1 z_2|))$, $u_2 = z_2/(H_m sqrt(|z_1 z_2|))$ obey $|u_1|, |u_2| ≤ 1$ and $|partial_(z_1)^r u_j| ≪ |z_1|^(-r)$ ($r = 1, 2, 3$), while $|partial_(z_1)^r (W(|z_1 z_2|))| ≪ |z_2|^r ≪ |z_1|^(-r)$. Hence $|partial_(z_1)^3 h(z)| ≪ |z_1|^(-3)$ on $Omega_(H_m)$, and integrating over $z_2 in [1/(2|z_1|), 3/|z_1|]$ then $|z_1| ≥ (2 sqrt(3) H_m)^(-1)$ gives $integral_(Omega_(H_m)) |partial_(z_1)^3 h(z)| dif z ≪ integral_((2 sqrt(3) H_m)^(-1))^(sqrt(3) H_m) t^(-4) dif t ≪ H_m^3$ (and symmetrically in $z_2$). Integrating by parts $3$ times in the larger coordinate of $eta(l)$ when $|eta(l)| > 1$, and using $"Area"(Omega_(H_m)) = O(ln H_m) ≪ H_m^3$ when $|eta(l)| ≤ 1$, yields uniformly
$
  |hat(F)_(h)(l/Q)| ≪ (X H_m^3)/(sqrt(Delta_K)) (1 + |eta(l)|)^(-3).
$
By Lemma 2.2(4), every nonzero difference $eta(l) - eta(l')$ between active frequencies corresponds to a nonzero element $mu = mu_(l - l')$ of the fractional ideal $frak(I) := overline(frak(q)) frak(b)^(-1) frak(d)_K^(-1)$ of norm $cal(N)(frak(I)) = Q/(b Delta_K)$. Hence $|upright(N)_(K\/QQ)(mu)| ≥ Q/(b Delta_K)$, so AM–GM gives $|sigma(mu)|^2 ≥ 2|upright(N)_(K\/QQ)(mu)| ≥ 2 Q/(b Delta_K)$, and the active lattice $Lambda_(frak(b))$ is $rho_eta$-separated with
$
  rho_eta := (sqrt(b X))/(2 Q) sqrt((2 Q)/(b Delta_K)) = sqrt(X/(2 Q Delta_K))
$
(again independent of $b$). Packing disjoint disks of radius $rho_eta/2$ around points of $Lambda_(frak(b)) ∩ B(0, R)$ gives $|Lambda_(frak(b)) ∩ B(0, R)| ≤ (1 + 2 R/rho_eta)^2$; summing over dyadic annuli $2^k - 1 ≤ |eta| < 2^(k+1) - 1$ yields
$
  sum_(eta in Lambda_(frak(b))) (1 + |eta|)^(-3)
  ≪ sum_(k ≥ 0) 2^(-3 k) (1 + 2^k / rho_eta)^2
  ≪ 1 + rho_eta^(-2) = 1 + (2 Q Delta_K)/X ≪ (Q Delta_K)/X
$
for *every* $X in [1, Q]$. Combining $Q^(-2)$, $|Sigma_(frak(b), h)(l)| ≤ Q sqrt(Q)$, $≤ 4$ parity classes, $O(H_m^2 ln(2 H_m))$ ideals $frak(b)$, and the prefactor $sqrt(Delta_K)/H_m^2$ in (S6) gives total Poisson error
$
  ≪ (sqrt(Delta_K))/H_m^2 dot (H_m^2 ln(2 H_m)) dot 4 dot (Q sqrt(Q))/Q^2 dot (X H_m^3)/sqrt(Delta_K) dot (Q Delta_K)/X
  = 4 sqrt(Q) Delta_K H_m^3 ln(2 H_m) ≤ 16 sqrt(Q) D_m H_m^3 ln(2 H_m). #h(0.6em)#h(1fr)#box[$square$]
$

*Step 2 (Contradiction for $T_m < Q ≤ 2^m$ and exact running time).* Set $u := floor((1 - theta)(ln Q)/(ln Y_m))$. Since $Q > T_m = J_m^(alpha_T)$ and $Y_m = J_m^(alpha_Y)$, we have $u ≥ 45$ and $u ln Y_m ≤ (1 - theta) ln Q ≤ (1 - theta) m ln 2$, while substituting $k_m ≥ sqrt(((1 - theta)/(1 - eta^2)) m log_2(2 m))$ into the exact bound $u ≤ ((1 - theta) m)/(alpha_Y k_m)$ yields $u ≤ (sqrt((1 - theta)(1 - eta^2))/alpha_Y) sqrt(m / log_2(2 m)) = O_(eta, theta)(k_m / log_2(2 m)) = o(k_m)$ (so $2^u = J_m^(o(1))$). Products of $u$ distinct odd primes in $(Y_m/2, Y_m]$ are odd, coprime to $Q > T_m$, lie in $[(Y_m/2)^u, Y_m^u] subset.eq [Q^(1 - theta) Y_m^(-1) 2^(-u), Q^(1 - theta)] subset.eq [1, Q]$, and number at least $binom(pi(Y_m) - pi(Y_m/2), u) ≥ (c_1 Y_m/(u ln Y_m))^u$ for an effective constant $c_1 > 0$. Covering $[(Y_m/2)^u, Y_m^u]$ by at most $u + 1$ dyadic intervals $[X, 2 X]$ produces an endpoint $X in [(1/2) Q^(1 - theta) Y_m^(-1) 2^(-u), Q^(1 - theta)] subset.eq [1, Q]$ containing at least $(X/(u + 1))(c_1/(u ln Y_m))^u$ products. Put $gamma := 1 - eta/2$. Because $k_m ≥ sqrt(((1 - theta)/(1 - eta^2)) m log_2(2 m))$ and $alpha_Y = 1 + eta$, we have
$
  log_2(u + 1) + u log_2((u ln Y_m)/c_1)
  ≤ ((1 - theta) m)/(alpha_Y k_m) (log_2(2 m) + O(1)) + O(log m)
  ≤ (1 - eta) k_m + O(k_m / log_2 m) < gamma k_m
$
for effectively large $m$, so at least $X J_m^(-gamma)$ products lie in $[X, 2 X]$. Multiplying (S3) by $W(a/X)$, summing over odd $a$ coprime to $Q$, dividing by $J_m^2$, and applying Lemma 2.3 (valid for all $X in [1, Q]$) yields
$
  X J_m^(-gamma) ≪ J_m^(-1) X ln(2 X) + sqrt(Q) D_m H_m^3 ln(2 H_m) + X ln(2 X)(sqrt(D_m)/H_m + 1/T_m).
$
Dividing by $X J_m^(-gamma)$: the diagonal term is $J_m^(-(eta/2) + o(1)) -> 0$; the Riemann and coprimality error is $J_m^(gamma - 2 alpha_Y - eta + o(1)) + J_m^(gamma - alpha_T + o(1)) -> 0$; and since $X ≥ (1/2) Q^(1 - theta) Y_m^(-1) 2^(-u)$ and $Q > T_m = J_m^(alpha_T)$, the Poisson ratio is
$
  ≪ Q^(-(1/2 - theta)) D_m H_m^3 Y_m J_m^(gamma + o(1))
  < J_m^(alpha_D + 3 alpha_H + alpha_Y + gamma - (1/2 - theta) alpha_T + o(1)).
$
With our conservative schedule $alpha_T = (2/(1 - 2 theta))(alpha_D + 5 alpha_H + alpha_Y + 1)$ (which satisfies $(1/2 - theta) alpha_T = alpha_D + 5 alpha_H + alpha_Y + 1$, preserving a full $H_m^2$ safety cushion — tightening the LP to $3 alpha_H$ would further lower $alpha_T -> 36$), the exponent is $-2 alpha_H - eta/2 + o(1) < -8 -> -infinity$, contradicting failure for all effectively large $b$.

Finally, $k_m ln 2 = (kappa_(eta, theta) sqrt(C) + o(1)) H_b$, so trial division up to $T_m = J_m^(alpha_T)$ takes $L_(2^b)[1/3, c_("td")(eta, theta) sqrt(C)]$ bit time (at $eta = 0.005, theta = 0.01$: $alpha_T = 53.37$, $c_("td") < 43.36$; limit $52 sqrt(2/3) approx 42.46$) and $O(b)$ space. Regenerating the prime list up to $Y_m$ for each pair $i < j$ and testing all $O(J_m^2 H_m^8)$ rational and algebraic units with modular exponentiation by $M V_0$ costs $(bit(V_0) + b) dot J_m^2 H_m^8 pp(b) = L_(2^b)[1/3, max((2 C)/(3 beta_0), c_E) + c_("el")(eta, theta) sqrt(C)]$ bit time ($c_("el") < 27.79$ at $eta = 0.005, theta = 0.01$) and $O(bit(V_0) + b^(O(1)))$ workspace; the at-most-once $W_("HB")(b)$-band test upon $g_0 = 1$ tests at most $W_("HB")(b) ≤ H_m^4 ≪ J_m^2 H_m^8$ primes and is strictly absorbed into this bound. This completes the proof of Theorem 1(2) and the exclusion of $Q ≤ Q_0(b)$ in Theorem 1(3). #h(0.6em)#h(1fr)#box[$square$]

== Dyadic Heath-Brown large sieve above $Q_0(b)$ for all $C > 0$

*Proof of Theorem 1(3)–(4).* Because $gamma_C = min(1, 2 sqrt(C), beta_0)$ satisfies $gamma_C ≤ 2 sqrt(C) < 4 alpha_H kappa_(eta, theta) sqrt(C) approx (ln H_m^4)/H_b$, $gamma_C < c_("td")(eta, theta) sqrt(C) approx (ln T_m)/H_b$, and $gamma_C ≤ beta_0$, we have $W_("HB")(b) = exp(gamma_C H_b) ≤ min(H_m^4, Z)$ and $W_("HB")(b) ≪ T_m$ for *every* fixed $C > 0$ and all $b ≥ b_(0)(epsilon, C, beta_0, eta, theta)$. Crucially, both $Q_0(b)$ and the prime band $cal(P)_b := PP ∩ (W_("HB")(b)/2, W_("HB")(b)]$ are identical for *every* integer $N in [2^(b-1), 2^b)$. By Sections 2.1–2.2, if `TruncSplit` fails on any recursion node $M ∣ N$, there exists an odd squarefree conductor $Q ∣ M$ (hence $Q ∣ N$) with $Q > Q_0(b)$ and $(p / Q) = +1$ for every odd prime $p in cal(P)_b$.

Cover $(Q_0(b), 2^b)$ completely with no skipped initial interval by the exact dyadic bands $[Q_j, 2 Q_j]$ where $Q_j := 2^j Q_0(b)$ for $j = 0, 1, dots.c, floor(log_2(2^b / Q_0(b)))$. Set $k_j := floor((ln Q_j)/(gamma_C H_b)) ≥ floor((C/gamma_C)(L_b/(ln L_b))^(1/3)) ≥ 1$. Let $cal(S)_(k_j)$ be the set of products $r = p_1 dots.c p_(k_j)$ of $k_j$ distinct primes in $cal(P)_b$. Every $r in cal(S)_(k_j)$ is positive, odd, squarefree, $≤ W_("HB")(b)^(k_j) ≤ Q_j$, coprime to $Q > T_m ≫ W_("HB")(b)$, and obeys $(r / Q) = +1$ for every bad $Q in [Q_j, 2 Q_j]$. By the effective prime number theorem, $pi_0 := |cal(P)_b| ≥ W_("HB")(b)/(3 ln W_("HB")(b))$ and $k_j = O((L_b/ln L_b)^(2/3)) = o(pi_0)$, so $binom(pi_0, k_j) ≥ ((pi_0 - k_j)/k_j)^(k_j)$ gives
$
  ln |cal(S)_(k_j)| ≥ k_j ln W_("HB")(b) - k_j ln(4 k_j ln W_("HB")(b)) ≥ ln Q_j - gamma_C H_b - k_j ln(4 L_b) ≥ (1 - epsilon) ln Q_j
$
for all $b ≥ b_(0)(epsilon, C, beta_0)$ uniformly across all $Q_j ≥ Q_0(b)$ (since $(gamma_C H_b)/(ln Q_j) ≤ (gamma_C/C)((ln L_b)/L_b)^(1/3) -> 0$ and $(k_j ln(4 L_b))/(ln Q_j) ≤ (ln(4 L_b))/(gamma_C H_b) -> 0$). Heath-Brown's unconditional effective quadratic large sieve [4, Theorem 1] yields
$
  sum_(Q in [Q_j, 2 Q_j])^(flat) |sum_(r in cal(S)_(k_j)) (r/Q)|^2 scripts(≪)_(epsilon, "eff") Q_j^(1 + 2 epsilon) |cal(S)_(k_j)|,
$
bounding the number of bad conductors on band $j$ by $B_j scripts(≪)_(epsilon, "eff") Q_j^(1 + 2 epsilon) / abs(cal(S)_(k_j)) ≤ Q_j^(3 epsilon)$. Each bad $Q in [Q_j, 2 Q_j]$ divides at most $2^b / Q_j$ integers in $[2^(b-1), 2^b)$. Summing over $j ≥ 0$ gives $|cal(E)_("split")(b; C)| scripts(≪)_(epsilon, C, beta_0, "eff") 2^b exp(-(1 - 3 epsilon) C V_b)$. On $cal(R)_(eta')(b)$ ($eta' in (0, 1/2)$) every prime factor (and hence every $Q$) satisfies $Q ≥ 2^(eta' b)$, giving $|cal(E)_("split")(b; C) ∩ cal(R)_(eta')(b)| scripts(≪)_(epsilon, C, beta_0, "eff") 2^((1 - (1 - 3 epsilon) eta') b)$; for balanced semiprimes $p q in [2^(b-1), 2^b)$ ($p < q < 2 p$, which satisfy $p > sqrt(2^(b-2)) = 2^(b/2 - 1)$ and hence lie in $cal(R)_(eta')(b)$ for every fixed $eta' in (0, 1/2)$ once $b$ is large, with total count $≍ 2^b / b^2$), the relative fraction is $≪ b^2 2^(-(1 - 3 epsilon) eta' b) ≪ 2^(-(1 - 4 epsilon) eta' b)$. Finally, on *any* subinterval $I' subset.eq [2^(b-1), 2^b)$ of *any* length $Delta' = |I'| ≥ 1$ and any $epsilon_0 in (0, 1/10]$, each bad $Q in [Q_j, 2 Q_j]$ has at most $Delta'/Q_j + 1$ multiples in $I'$, so summing over all $j ≥ 0$ yields the unnormalized count bound
$
  |cal(E)_("split")(b; C) ∩ I'|
  ≤ sum_(j ≥ 0) B_j (Delta'/Q_j + 1)
  scripts(≪)_(epsilon_0, C, beta_0, "eff") Delta' exp(-(1 - 3 epsilon_0) C V_b) + 2^(3 epsilon_0 b). #h(0.6em)#h(1fr)#box[$square$]
$

= Arithmetic potential validation, predicate decomposition, and extraction (Theorem 2)

To bridge Preprint V v1.3 [2, Corollaries 4.1–4.2 and Appendix A] to deterministic third-scale extraction without leaving any unproved arithmetic specialization, we first define the exact penalty $Q_("err") = Q_("mass") + Q_("Gram")^("raw") + Q_("del")^("pure")$, prove its effective expectation bound and deterministic transfer to Preprint I's Lemma 6 and Lemma 3 (Proposition 3.1), and then establish the explicit bounded-slot encoding of the input-independent predicate family $cal(F)_b^("V")$ (Lemma 3.2).

== Arithmetic validation of the box-masked potential

Fix an admissible composite child modulus $M$ with Preprint I parameters $d = d_M$, $M_1 = ceil(M^(1/d))$, $A = floor(M_1^(1/d))$, $B = floor(A^(1/40))$, $b_B = ln B$, $K = d ln d$, $y = 4040 d$, and a base call $(u, m_0) in {(t, M_1), (1, t M_1)}$ ($5 ≤ t ≤ floor(M_1^(1/8))$, $gcd(t, 6) = 1$) with fixed reference polynomials $g_1, g_2$, box $cal(B) = [0, U_1) × [0, V_1) × [0, U_2) × [0, V_2)$, and dyadic encoding $cal(B) subset.eq Omega = {0, 1}^(K_("bits")(M))$ ($alpha_(cal(B)) = |cal(B)|/|Omega| > 1/16$, since each side $U$ embeds in $ceil(log_2 U)$ bits with density $> 1/2$).

Let $cal(E)_("row")$ denote the set of all candidate finite rows $j = (i, r, z)$ with $i in {1, 2}$, $r in cal(J) = [sqrt(B), B] ∩ PP$, $r ∤ c$, $z equiv.not m_0 mod r$, and $H_(i)(z) equiv.not 0 mod r$. For each $j = (i, r, z) in cal(E)_("row")$, define the *exact ordinary-row event* of Preprint I [1, Sections 4 and 7]:
$
  cal(B)_j^("ord") := {s in cal(B) : f_(i)(z) ≡ 0 mod r, quad f'_(i)(z) equiv.not 0 mod r, quad f_(3 - i)(z) equiv.not 0 mod r},
$
so that $cal(E)_("ord")(s) = {j in cal(E)_("row") : bold(1)_(cal(B)_j^("ord"))(s) = 1}$ is *identically* the set of ordinary finite rows present at $s$. Let $nu_r := e^(alpha (ln r)/b_B)/r$ (so $nu_j = nu_(r_j) ≥ 1/r_j$), let $v_0, dots.c, v_(2 d)$ be the fixed orthonormal reference real basis of [1, Section 6] ($\|v(x)\|_2 ≪ d^(3/2)$), and let $W_(a)(s), Z_(0)(s), Z_(l; R, z)(s), c_(l; R, z)$ be the raw (pre-deletion) weights and linear sums of [1, Section 7] ($0 ≤ W_(a)(s) ≤ W_("max") := exp(8600 K)$). Define three explicit nonnegative penalties on $cal(B)$:
+ *Row-mass penalty:* Put $X_(i, r)(s) := sum_(z mod r)^ast bold(1)_(f_(i)(z) ≡ 0 mod r)(s) in [0, d]$ (summed over $z equiv.not m_0$, $H_(i)(z) equiv.not 0 mod r$), with uniform-residue model mean $m_(i, r) := |{"eligible " z mod r}|/r < 1$, and set
  $
    Q_("mass")(s) := 4/y^2 sum_(i = 1)^2 (sum_(r in cal(J), r ∤ c) nu_r (X_(i, r)(s) - m_(i, r)))^2.
  $
+ *Raw Gram discrepancy penalty (exact ordinary-row conditioning):* Summing directly over the exact ordinary-row indicators $bold(1)_(cal(B)_j^("ord"))(s)$, set
  $
    Q_("Gram")^("raw")(s) := d^100 (
      & sum_(p, q = 0)^(2 d) |Z_(v_p v_q; 1)(s) - c_(v_p v_q; 1) Z_(0)(s)|^2
      + 2 sum_(p = 0)^(2 d) sum_(j in cal(E)_("row")) (bold(1)_(cal(B)_j^("ord"))(s))/r_j |Z_(v_p; r_j, z_j)(s) - c_(v_p; r_j, z_j) Z_(0)(s)|^2 \
      & + sum_(j in cal(E)_("row")) (bold(1)_(cal(B)_j^("ord"))(s))/r_j |Z_(1; r_j, z_j)(s) - c_(1; r_j, z_j) Z_(0)(s)|^2
      + sum_(j, k in cal(E)_("row"), r_j ≠ r_k) (bold(1)_(cal(B)_j^("ord") ∩ cal(B)_k^("ord"))(s))/(r_j r_k) |Z_(1; r_j r_k, z_(j k))(s) - c_(1; r_j r_k, z_(j k)) Z_(0)(s)|^2
    ).
  $
+ *Pure-congruence deletion penalty (zero smoothness tests):* Set
  $
    Q_("del")^("pure")(s) := 2 d^100 exp(17300 K) (
      & sum_(r in cal(J), r ∣ c, i in {1, 2}) 1/r sum_(z mod r) bold(1)_(f_(i)(z) ≡ 0 mod r)(s)
      + sum_(r in cal(J), r ∤ c) 1/r sum_(z mod r)^ast bold(1)_(f_(1)(z) ≡ f_(2)(z) ≡ 0 mod r)(s) \
      & + sum_(r in cal(J), r ∤ c, i in {1, 2}) 1/r sum_(z mod r)^ast bold(1)_(f_(i)(z) ≡ f'_(i)(z) ≡ 0 mod r)(s)
    ).
  $
Put $Q_("err")(s) := Q_("mass")(s) + Q_("Gram")^("raw")(s) + Q_("del")^("pure")(s)$ and define the box-masked potential on $Omega = {0, 1}^(K_("bits")(M))$ as in Preprint V v1.3 [2, Theorem A.1]:
$
  tilde(Psi)_(M, u, m_0)(s) := bold(1)_(s in cal(B))(s) dot (Z_(0)(s) - (Z_(0)(s))^2/16 - 1/2 - 8 Q_("err")(s)).
$

*Proposition 3.1 (Effective arithmetic validation and deterministic transfer to Preprint I Lemmas 6 and 3).* _Relative to the effective analytic inputs of Preprint I [1, Sections 5–9] and Preprint V v1.3 [2, Corollary 4.1 and Appendix A], for all effectively large $d_M$ and every admissible single base call $(u, m_0) in {(t, M_1), (1, t M_1)}$ ($5 ≤ t ≤ floor(M_1^(1/8))$, $gcd(t, 6) = 1$):_
+ *(Effective expectation and density).* _$bb(E)_(cal(B))[Q_("err")] = O_("eff")(d^(-498))$, $bb(E)_(Omega)[tilde(Psi)_(M, u, m_0)] > 1/80$, and $Pr_(s in Omega)[tilde(Psi)_(M, u, m_0)(s) > 0] ≥ 1/280$._
+ *(Deterministic pointwise transfer for $v(u, m_0)$).* _Every $s in Omega$ with $tilde(Psi)_(M, u, m_0)(s) > 0$ lies in $cal(B)$ and deterministically satisfies $Z_(0)(s) > 1/2$, $sum_(j in cal(E)_("ord")(s), " field " i) nu_j ≤ 3 y$ ($i = 1, 2$), and both inequalities of Preprint I Lemma 6 (also after passing to the transformed actual real basis). Consequently, the real system $R x = b_R, cal(L) x = l$ is consistent at $s$, and Preprint I Lemma 3 deterministically returns either a proper divisor of $M$ or a certified exponent $E_(u, m_0)$ for the rational target $v(u, m_0) := (u m_0 - 1)/m_0 mod M$ satisfying $v(u, m_0)^(E_(u, m_0)) equiv 1 mod M$ and $bit(E_(u, m_0)) ≤ exp(O(K_M))$. Combining the two separate base calls $(t, M_1)$ and $(1, t M_1)$ via $E_t := E_(t, M_1) dot E_(1, t M_1)$ (using $v(t, M_1)/v(1, t M_1) equiv t mod M$) certifies $t^(E_t) equiv 1 mod M$ with $bit(E_t) ≤ exp(O(K_M))$._

*Proof.* (1) *Expectation of $Q_("mass")$:* For distinct primes $r_1 ≠ r_2 in cal(J)$, the joint law of $(s_i, v_i) mod r_1 r_2$ on $[0, U_i) × [0, V_i)$ differs in total variation from the uniform product law by at most $delta ≤ r_1 r_2 (1/U_i + 1/V_i) ≤ 2 B^2 / M_1^98$. Applying Preprint V v1.3 Lemma A.4 [2] with $X_(i, r) in [0, d]$ gives
$
  bb(E)_(cal(B))[Q_("mass")]
  ≤ 8/y^2 (d^2 sum_(r in cal(J)) nu_r^2 + 2 delta d^2 (sum_(r in cal(J)) nu_r)^2)
  ≪_("eff") d^4 B^(-1/2) + d^2 B^2 M_1^(-98) ≪_("eff") d^4 B^(-1/2).
$
*Expectation of $Q_("Gram")^("raw")$ (exact match with Preprint I Lemma 5):* Because each event $cal(B)_j^("ord")$ imposes $f_(i)(z) ≡ 0 mod r$, $f'_(i)(z) equiv.not 0 mod r$, and $f_(3 - i)(z) equiv.not 0 mod r$, it depends *solely* on $(s_1, v_1, s_2, v_2) mod r$, guarantees reduced residue classes modulo $R / D_(i)(a)$ (as $r ∤ f_(3 - i)(z)$ excludes shared roots identically), and coincides *word-for-word* with the ordinary-row presence event $cal(B)$ of Preprint I [1, Sections 4 and 7–8, Lemma 5] (no wider candidate set is introduced). Replacing the nonprincipal estimate (D3) in [1, Sections 7–8] by Preprint V v1.3 Corollary 4.1 [2] makes Preprint I's Lemma 5 uniform and completely effective (no Siegel theorem), yielding $bb(E)_(cal(B))[Z_0] = 1 + o_("eff")(1)$, $bb(E)_(cal(B))[Z_0^2] = Gamma(u, m_0) + o_("eff")(1) ≤ e + o_("eff")(1) < 3$ (by Preprint V v1.3 Lemma A.2), and $bb(E)_(cal(B))[sum_(R, z) (bold(1)_(cal(B)^("ord"))/R) |Z_l - c_l Z_0|^2] ≪_("eff") d^(-600)$ for each pattern. Summing over the $(2 d + 1)^2$ real–real pairs, $2(2 d + 1)$ mixed functions, and $O(1)$ finite patterns and multiplying by $d^100$ gives $bb(E)_(cal(B))[Q_("Gram")^("raw")] ≪_("eff") d^(-498)$.

*Expectation of $Q_("del")^("pure")$:* In the first sum, $c = (1 + o(1)) M_1^100$ and $ln M_1 = 40 d b_B + o(1)$ allow at most $8001 d$ band primes $r ∣ c$; because $u^d f_(1)(1/u) = 1$ and $f_(2)(0) = 1$, $f_i equiv.not 0 mod r$, so each $r ∣ c$ has at most $d$ roots, bounding the first sum deterministically by $O(d^2 / sqrt(B))$. In the second sum, for each $r ∤ c$ and eligible $z$, $f_(i)(z) equiv 0 mod r$ fixes $s_i mod r$ uniquely for each $v_i$ (as $6(z - m_0) H_(i)(z)$ is a unit mod $r$); independence of $(s_1, v_1)$ and $(s_2, v_2)$ on $cal(B)$ (with $U_i, V_i ≥ M_1^98 ≫ B$) gives probability $≤ (1/r + 1/U_1)(1/r + 1/U_2) ≤ 4/r^2$, so the expected second sum is $≤ sum_(r ≥ sqrt(B)) (1/r) dot r dot (4/r^2) = O(B^(-1/2))$. In the third sum, writing $P_(i)(T) := 6(T - m_0) H_(i)(T)$, the Jacobian of $(f_(i)(z), f'_(i)(z))$ with respect to $(s_i, v_i)$ modulo $r$ has determinant
$
  det mat(P_(i)(z), z P_(i)(z); P'_(i)(z), P_(i)(z) + z P'_(i)(z)) = P_(i)(z)^2 = 36 (z - m_0)^2 H_(i)(z)^2 equiv.not 0 mod r,
$
so $f_(i)(z) equiv f'_(i)(z) equiv 0 mod r$ determines a *unique* pair $(s_i, v_i) mod r$, occurring on $[0, U_i) × [0, V_i)$ with probability $≤ 4/r^2$; summing over $i, z, r$ again gives $O(B^(-1/2))$. Since $b_B ≥ 10^13 K$, multiplying by $2 d^100 exp(17300 K)$ yields $bb(E)_(cal(B))[Q_("del")^("pure")] ≪_("eff") d^102 exp(17300 K - b_B/2) ≪_("eff") d^(-1000)$. Combining all three gives $bb(E)_(cal(B))[Q_("err")] = O_("eff")(d^(-498))$. For effectively large $d$, Preprint V v1.3 Theorem A.1 [2] therefore gives $bb(E)_(Omega)[tilde(Psi)_(M, u, m_0)] > 1/80$. Since $tilde(Psi)_(M, u, m_0)(s) ≤ 4 - 1/2 = 7/2$ pointwise, reverse Markov yields $Pr[tilde(Psi)_(M, u, m_0) > 0] ≥ (1/80)/(7/2) = 1/280$ (verified in Lean as `ScoreBounds.reverse_markov_one_over_280`).

(2) Suppose $tilde(Psi)_(M, u, m_0)(s) > 0$. By Preprint V v1.3 Theorem A.1 [2], $s in cal(B)$, $1/2 < Z_(0)(s) < 16$, and each of $Q_("mass")(s), Q_("Gram")^("raw")(s), Q_("del")^("pure")(s)$ is strictly less than $7/16 < 1/2$.
- *Row mass:* By effective partial summation of Mertens' estimate, $sum_(r in cal(J), r ∤ c) nu_r m_(i, r) ≤ Lambda + O(e^alpha / b_B) ≤ (5/2) y$; since $Q_("mass")(s) < 1/2$, we get $|sum_r nu_r(X_(i, r) - m_(i, r))| < y/(2 sqrt(2)) < y/2$, hence $sum_(j in cal(E)_("ord")(s), " field " i) nu_j ≤ sum_r nu_r X_(i, r) ≤ 3 y$ for $i = 1, 2$.
- *Raw Gram discrepancy on $cal(R)_("real") ∪ cal(E)_("ord")(s)$:* Write $Delta^("raw") := cal(A)^("raw") - Z_0 cal(G)$ on $cal(R)_("real") ∪ cal(E)_("ord")(s)$ with weights $omega_(j k)$ as in [2, Lemma A.5]. Since $r_j nu_j ≥ 1$ and $Q_("Gram")^("raw")(s)$ sums directly over $j, k in cal(E)_("ord")(s)$, every squared discrepancy term with $r_j ≠ r_k$, mixed $(j, p)$, real–real $(p, q)$, or finite diagonal $(j, j)$ (up to the extra diagonal comparison term $Z_0 tau_(j j) = O(Z_0 nu_j^2)$) is dominated by $d^(-100) Q_("Gram")^("raw")(s) < d^(-100)/2$. Because $cal(E)_("ord")(s)$ excludes shared roots, distinct ordinary rows at the same prime $r$ have disjoint residue classes ($cal(A)^("raw")_(j k) = 0$) and comparison entry $O(Z_0 nu_j nu_k)$, contributing $O(Z_0^2 d^6 B^(-1/2))$ to the weighted squared norm, while the diagonal $Z_0 tau_(j j)$ terms contribute $O(Z_0^2 d^5 B^(-1))$. Using $Z_0 < 16$ and $(a + b)^2 ≤ 2 a^2 + 2 b^2$, we obtain $sum_(j, k) |Delta^("raw")_(j k)|^2 / omega_(j k) ≤ 2 d^(-100)$.
- *Deleted-column matrix $D := cal(A)^("raw") - cal(A)$:* Let $E_("del")(s) subset.eq [A, 2 A]$ be the marks with $W_(a)(s) > 0$ deleted by the final marking rules of [1, Section 3]. Every $a in E_("del")(s)$ has $gcd(m_0 - a, k_1 k_2) = 1$ (ruling out $a ≡ m_0 mod r$ for $r ∣ f_(i)(a)$ since $f_(i)(m_0) = k_i M$ and $r ∤ M$) and $r ∤ H_(i)(a)$ (since $u^d f_(1)(1/u) = 1$ and $f_(2)(0) = 1$). Hence $a$ lies in at least one congruence class $a ≡ z mod r$ counted in $Q_("del")^("pure")(s)$, each containing at most $A/r + 1 ≤ 2 A/r$ marks in $[A, 2 A]$. Every $a in E_("del")(s)$ also obeys $f_(1)(a), f_(2)(a) in cal(S)$, so at most $k = 20000 d$ coordinates of $cal(E)_("ord")(s)$ are nonzero, with disjoint residue support at the same prime, $A ≥ B^2$, $q = 2 d + 1$, and $H_0 = O(d^(3/2))$. Preprint V v1.3 Lemma A.5 [2] therefore gives deterministically
  $
    sum_(j, k) (|D_(j k)(s)|^2)/omega_(j k)
    ≤ 2 W_("max")^2 H_0^2 (q H_0 + k)^2 (|E_("del")(s)|)/A
    ≤ exp(17300 K) dot (|E_("del")(s)|)/A
    ≤ d^(-100) Q_("del")^("pure")(s) < (1/2) d^(-100).
  $
- *Combined transfer to Lemma 6 and Lemma 3:* Writing $Delta := cal(A) - Z_0 cal(G) = Delta^("raw") - D$ and applying $(a - b)^2 ≤ 2 a^2 + 2 b^2$ (verified in Lean as `ScoreBounds.weighted_triangle_norm_sq`), we get $sum_(j, k) |Delta_(j k)|^2 / omega_(j k) ≤ 2(2 d^(-100) + (1/2) d^(-100)) = 5 d^(-100) ≪ d^(-16)$. Weighted Cauchy–Schwarz on finite diagonals yields $sum_(j " finite") |Delta_(j j)| ≤ sqrt(5 d^(-100) dot 6 y) = O(d^(-49.5)) ≪ d^(-15)$. For the observed finite diagonal $a_j = cal(A)_(j j)$, we have $sum_j a_j^2 / nu_j ≤ 2 sum_j |Delta_(j j)|^2 / nu_j + 2 Z_0^2 sum_j cal(G)_(j j)^2 / nu_j = O(d)$, so passing to the transformed actual real basis (uniformly within $e^(-70 K)$ of $v$) adds $O(d^(O(1)) e^(-140 K)) ≪ d^(-100)$. Hence *every* hypothesis of Preprint I [1, Section 9] holds deterministically at $s$, proving consistency of $R x = b_R, cal(L) x = l$ and deterministic success of Preprint I Lemma 3 for the rational target $v(u, m_0) = (u m_0 - 1)/m_0 mod M$. Multiplying the certified exponents from the two separate calls $(t, M_1)$ and $(1, t M_1)$ certifies $t^(E_t) equiv 1 mod M$ by $v(t, M_1)/v(1, t M_1) equiv t mod M$. #h(0.6em)#h(1fr)#box[$square$]

== Explicit bounded-slot predicate family, third-scale base-call preprocessing, and proof of Theorem 2

To apply Preprint I and Proposition 3.1 uniformly across all depth-first recursion children $M ∣ N$, introduce the *small-child cutoff*
$
  M_("small") := exp(C_("ch") sqrt(L_b ln L_b)),
$
where $C_("ch") = C_("ch")(beta_0) > 0$ is chosen large enough that for every $M in (M_("small"), 2^b)$: (i) $d_M ≫ (L_b / ln L_b)^(1/6)$ exceeds the effective threshold of Proposition 3.1, and (ii) Preprint I's $d_M$-th root parameter $M_1 = ceil(M^(1/d_M))$ obeys $Z = exp(beta_0 H_b) ≤ floor(M_1^(1/8))$ (possible because $ln M_1 ≍ (ln M)^(2/3)(ln ln M)^(1/3) ≥ c_I C_("ch")^(2/3) 2^(-1/3) H_b$). Conversely, for every child $M ≤ M_("small")$, running Preprint V v1.3 Corollary 4.2 directly on $M$ completes deterministic zero-exception factorization in bit time
$
  L_(M)[2/3, C_("fall")] = exp((C_("fall") + o(1))(C_("ch") sqrt(L_b ln L_b))^(2/3)(ln L_b)^(1/3)) = exp(O(C_("ch")^(2/3) H_b)) = L_(2^b)[1/3, O(1)]
$
and workspace $L_(M)[1/3, O(1)] ≤ L_(2^b)[1/3, O(1)]$.

*Lemma 3.2 (Uniform bounded-slot predicate family $cal(F)_b^("V")$ for all $5 ≤ t ≤ floor(M_1^(1/8))$ and exact symbolic $ell_1$-bound).* _Fix a computable monotone upper envelope $k_b := ceil(C_("box") V_b)$ for $K_("bits")(M)$ over all $M in (M_("small"), 2^b)$, and decode any $u in {0, 1}^(k_b)$ into $(s_1, v_1, s_2, v_2)$ by reading four consecutive prefix bit-slices of lengths $ell_1, ell_2, ell_3, ell_4$ ($sum ell_r ≤ k_b$). Then *uniformly* for every $M in (M_("small"), 2^b)$ and *every* admissible Preprint I base call $(u_0, m_0) in {(t, M_1), (1, t M_1)}$ across the *entire* admissible range $5 ≤ t ≤ floor(M_1^(1/8))$ ($gcd(t, 6) = 1$, thus covering both $t ≤ Z$ and $t ≤ Z' = exp(sqrt(L_b ln L_b))$ simultaneously), the potential $tilde(Psi)_(M, u_0, m_0)$ expands as $sum_(j in J_0) c_j F_(j)(u)$ where every Boolean predicate $F_j : {0, 1}^(k_b) -> {0, 1}$ belongs to a single input-independent family $cal(F)_b^("V")$ with explicit computable constants $C_1, C_2 > 0$:_
$
  |cal(F)_b^("V")| ≤ exp(C_1 V_b), quad sum_(j in J_0) |c_j| ≤ exp(C_2 H_b).
$

*Proof.* Separate the fixed positive scalar scaling factor from the smoothness indicator: for each $a in [A, 2 A]$ with $gcd(m_0 - a, k_1 k_2) = 1$, put $w_a := (delta_(1 a) delta_(2 a))/(rho_(1)(a/A) rho_(2)(a/A)) in (0, W_("max")]$ (independent of $s$), so that $W_(a)(s) = w_a dot bold(1)_(f_(1)(a), f_(2)(a) in cal(S)_B)(s)$ (and $W_(a)(s) = 0$ if $gcd(m_0 - a, k_1 k_2) > 1$). Then every term in the symbolic expansion of $tilde(Psi)_(M, u_0, m_0) = bold(1)_(cal(B))(Z_0 - Z_0^2/16 - 1/2 - 8 Q_("mass") - 8 Q_("Gram")^("raw") - 8 Q_("del")^("pure"))$ is a real scalar $c_j$ (built only from $w_a$, $v_p(a/A)$, $c_(l; R, z)$, $nu_r$, $m_(i, r)$, $1/r$, and $d^100, exp(17300 K)$, none depending on $s$) multiplied by a Boolean indicator $F_(j)(u) = bold(1)_(s in cal(B))(u) dot Phi_("cong")(s) dot Phi_("sm")(s)$:
+ *Box geometry $bold(1)_(s in cal(B))(u)$:* Choose the four bit-slice lengths $(ell_1, ell_2, ell_3, ell_4) in [1, k_b]^4$ with $ell_1 + ell_2 + ell_3 + ell_4 ≤ k_b$ (at most $k_b^4$ choices). Conditioned on a fixed tuple $(ell_1, ell_2, ell_3, ell_4)$, each box side obeys $1 ≤ U_1 ≤ 2^(ell_1)$, $1 ≤ V_1 ≤ 2^(ell_2)$, $1 ≤ U_2 ≤ 2^(ell_3)$, $1 ≤ V_2 ≤ 2^(ell_4)$, giving at most $2^(ell_1) dot 2^(ell_2) dot 2^(ell_3) dot 2^(ell_4) ≤ 2^(k_b)$ tuples $(U_1, V_1, U_2, V_2)$ (verified in Lean as `ScoreBounds.box_geometry_pow_bound`). Summing over all slice tuples yields at most $k_b^4 dot 2^(k_b)$ box geometries.
+ *Congruence factor $Phi_("cong")(s)$:* One of five types: (Type 0) identically $1$ ($1$ choice); (Type 1) one linear root congruence $f_(i)(z) ≡ alpha_0 + alpha_1 s_i + alpha_2 v_i ≡ 0 mod r$ ($i in {1, 2}, r ≤ B_("max"), alpha_0, alpha_1, alpha_2 in ZZ\/r ZZ$: $≤ 2 B_("max")^4$ choices); (Type 2) two Type-1 congruences (in $Q_("mass")$ or shared roots in $Q_("del")^("pure")$: $≤ 4 B_("max")^8$ choices); (Type 3) one repeated-root congruence $f_(i)(z) ≡ f'_(i)(z) ≡ 0 mod r$, which by the nonzero Jacobian of Proposition 3.1 is a single residue pair $(s_i, v_i) ≡ (beta_1, beta_2) mod r$ ($≤ 2 B_("max")^3$ choices); and (Type 4) one or two exact ordinary-row indicators $bold(1)_(cal(B)_j^("ord"))(s)$ (in $Q_("Gram")^("raw")$), where each $bold(1)_(cal(B)_j^("ord"))(s) = bold(1)_(f_(i)(z) ≡ 0) dot bold(1)_(f'_(i)(z) equiv.not 0) dot bold(1)_(f_(3 - i)(z) equiv.not 0)$ is specified by $i in {1, 2}$, $r ≤ B_("max")$, and three linear triples $(alpha_0, alpha_1, alpha_2), (beta_0, beta_1, beta_2), (gamma_0, gamma_1, gamma_2) in (ZZ\/r ZZ)^3$ ($≤ 2 B_("max")^10$ choices for one row, $≤ 4 B_("max")^20$ for a pair). In total $≤ 10 B_("max")^20 = exp(O(H_b))$ choices, with the symbolic $ell_1$-norm of $Q_("Gram")^("raw")$ completely unchanged.
+ *Smoothness factor $Phi_("sm")(s)$:* Tests $f_(1)(a), f_(2)(a) in cal(S)_B$ for $0, 1,$ or $2$ marks $a in {a_1, a_2} subset.eq [1, 2 A_("max")]$, where $cal(S)_B$ is the set of squarefree positive products of primes in $[sqrt(B), B]$ ($B ≤ B_("max")$). For each $(i, a)$ (at most $4$ linear evaluations), $f_(i)(a) = C_(i, a) + L_(i, a) s_i + (a L_(i, a)) v_i$ is completely specified by the integer pair $(C_(i, a), L_(i, a)) = (g_(i)(a), 6(a - m_0) H_(i)(a))$. Across the *entire* range $5 ≤ t ≤ floor(M_1^(1/8))$ we have $m_0 ≤ M_1^(9/8)$ and $u_0 ≤ M_1^(1/8)$, hence $|C_(i, a)| = |g_(i)(a)| ≤ 2^(d + 1) X ≪ M_1^102 ≤ exp(C_("val") V_b)$ (since $|G_(i)(a)| ≤ c(2 A)^d = 2^d X$ and $2^d ≪ M_1$) and $|L_(i, a)| ≪ M_1^(9/8) dot M_1^(1/8) A^2 = M_1^(5/4) A^2 ≤ exp(C_("val") V_b)$ uniformly in $t$. Thus $Phi_("sm")$ takes at most $B_("max") (2 A_("max"))^2 (2 exp(C_("val") V_b) + 1)^8 = exp(O(V_b))$ distinct forms.

Multiplying (1)–(3) yields $|cal(F)_b^("V")| ≤ exp(C_1 V_b)$. For the *symbolic* $ell_1$-norm (summing absolute coefficients over all expanded terms, regardless of how many indicators activate simultaneously at a single $s$, with $W_("max") = exp(8600 K_(2^b))$): $-1/2$ contributes $1/2$; $Z_0$ contributes $≤ 2 W_("max")$; $-Z_0^2/16$ contributes $≤ W_("max")^2/4$; in $-8 Q_("mass")$, the linear sum $sum_(r in cal(J), r ∤ c) nu_r (sum_(z mod r)^ast bold(1)_(f_(i)(z) ≡ 0 mod r) - m_(i, r))$ has symbolic $ell_1$-norm at most $sum_(r ≤ B_("max")) nu_r (r + m_(i, r)) ≤ 2 sum_(r ≤ B_("max")) e^(alpha (ln r)/b_B) ≤ 2 e^alpha B_("max") = O(d_(2^b)^2 B_("max"))$, so squaring and multiplying by $8 dot (4/y^2) dot 2$ gives symbolic $ell_1$-norm $O(d_(2^b)^2 B_("max")^2) = exp(O(H_b))$; in $-8 Q_("Gram")^("raw")$, each $Z_(l; R, z) = (R/A) sum_(a ≡ z mod R) l(a/A) w_a bold(1)_(cal(S)_B)$ sums at most $A/R + 1 ≤ 2 A/R$ marks (so $R$ cancels in the symbolic $ell_1$-norm of $Z_(l; R, z)$, bounded by $2 \|l\|_(infinity) W_("max")$), while $sum_(R, z) 1/R ≤ 4 B_("max")^2$ and $|c_l| ≤ d_(2^b)^60$, giving symbolic $ell_1$-norm $O(d_(2^b)^220 B_("max")^2 W_("max")^2) = exp(O(H_b))$; and $-8 Q_("del")^("pure")$ contributes $O(d_(2^b)^100 B_("max") exp(17300 K_(2^b))) = exp(O(H_b))$. Summing all six gives $sum_(j in J_0) |c_j| ≤ exp(C_2 H_b)$. #h(0.6em)#h(1fr)#box[$square$]

*Lemma 3.3 (Effective third-scale base-call preprocessing via Brun's pure sieve).* _For every $M in (M_("small"), 2^b)$ and every admissible base call $(u_0, m_0) in {(t, M_1), (1, t M_1)}$ ($5 ≤ t ≤ floor(M_1^(1/8))$), the complete deterministic preparation of Preprint I [1, Section 3] — computing $(d_M, M_1, A, B, c)$, performing individual unit GCD checks $gcd(M, a)$ for each $a in {6, u_0, m_0, u_0 m_0 - 1, c}$, all band primes $p in [sqrt(B), B]$, and all $m_0 - a$ for $A ≤ a ≤ 2 A$, finding the mod-$2$ irreducible polynomial, forming $G_i$ and $F_i$, finding $k_i$ with all prime divisors $> R_0 := d_M^1006$, and constructing the reference polynomials $g_1, g_2$ — runs on a deterministic multitape Turing machine in bit time $L_(2^b)[1/3, O(1)]$ and workspace $pp(b) ≪ L_(2^b)[1/3, O(1)]$. In particular, finding $k_i$ requires only $exp(O((ln L_b)^2)) pp(b) = L_(2^b)[1/3, o(1)]$ bit time and $O(b)$ workspace, replacing Preprint I's exhaustive $M_1^(2 + o(1))$ scan._

*Proof.* Computing $(d_M, M_1, A, B, c)$ and testing $gcd(M, a)$ *individually* for each $a in {6, u_0, m_0, u_0 m_0 - 1, c}$ (each positive and $< M$ for large $M$, returning any proper divisor $1 < gcd(M, a) < M$ immediately) takes $pp(b)$ bit time and $O(b)$ space. Enumerating band primes $p in [sqrt(B), B]$ sequentially by deterministic AKS primality testing [13] and testing $gcd(M, p)$ takes $B pp(b) = L_(2^b)[1/3, O(1)]$ multitape-TM bit time and $pp(b)$ space; checking $gcd(M, m_0 - a)$ across $A ≤ a ≤ 2 A$ takes $O(A) pp(b) = L_(2^b)[1/3, O(1)]$ bit time and $O(b)$ space (since $ln A = 40 ln B = Theta(K_M) = O(H_b)$). Finding the monic irreducible degree-$d_M$ polynomial over $FF_2$ takes $2^(O(d_M)) pp(b) = exp(O(d_M)) ≪ L_(2^b)[1/3, o(1)]$ bit time and $pp(b)$ space; forming $G_i$ and $F_i$ takes $pp(b)$ bit time and space.

To find $k_i$ without scanning the full interval of length $M_1^2$, let $q_0 := 6 H_(i)(m_0) ≤ 6 M_1^(9/8)$ and let $k_(i)(j) := k_(i, 0) + j q_0$ ($j = 0, 1, dots.c$) be the arithmetic progression starting at the least integer $k_(i, 0) > G_(i)(m_0)/M$ satisfying $k_(i, 0) M equiv F_(i)(m_0) mod q_0$. Because $F_(i)(0) equiv F_(i)(1) equiv 1 mod 2$, $F_(i) equiv 1 mod 3$, $u_0^(d_M) F_(1)(1/u_0) = 1$, and $F_(2)(0) = 1$, we have $gcd(F_(i)(m_0), q_0) = 1$, hence $gcd(k_(i)(j), q_0) = 1$ automatically for every $j ≥ 0$. Put $R_0 := d_M^1006$, $cal(P)_0 := {p ≤ R_0 : p " prime", p ∤ q_0}$, $P_0 := product_(p in cal(P)_0) p$, and let $r := 2 ceil(50 ln R_0) - 1 = O(ln d_M)$ be odd. For any prefix length $J_("cand") ≥ 1$, every squarefree $s ∣ P_0$ satisfies $gcd(s, q_0) = 1$, so the count of $0 ≤ j < J_("cand")$ with $s ∣ k_(i)(j)$ is $J_("cand")/s + theta_s$ with $|theta_s| ≤ 1$. By Brun's pure sieve (inclusion–exclusion truncated at odd order $r$),
$
  |{0 ≤ j < J_("cand") : p ∤ k_(i)(j) " for all " p ≤ R_0}|
  ≥ J_("cand") sum_(s ∣ P_0, omega(s) ≤ r) (mu(s))/s - sum_(s ∣ P_0, omega(s) ≤ r) 1.
$
The full Euler product satisfies the elementary telescoping bound $product_(p in cal(P)_0)(1 - 1/p) ≥ product_(m = 2)^(R_0)(1 - 1/m) = 1/R_0$. Writing $S_1 := sum_(p ≤ R_0) 1/p ≤ 1 + ln R_0$, for effectively large $d_M$ we have $r ≥ 10 e S_1$, so the truncated tail obeys
$
  |sum_(s ∣ P_0, omega(s) > r) (mu(s))/s|
  ≤ sum_(l = r + 1)^(infinity) (S_1^l)/(l!)
  ≤ sum_(l = r + 1)^(infinity) ((e S_1)/l)^l
  ≤ sum_(l = r + 1)^(infinity) 10^(-l) < 1/(2 R_0),
$
leaving main-term density $≥ 1/(2 R_0)$. Meanwhile, the number of squarefree divisors $s ∣ P_0$ with $omega(s) ≤ r$ is at most $(1 + pi(R_0))^r ≤ R_0^r = exp(r ln R_0) = exp(O((ln d_M)^2)) = exp(O((ln L_b)^2))$. Setting $J_("cand") := 2 R_0^(r + 1) + 1 = exp(O((ln L_b)^2))$ yields count $≥ J_("cand")/(2 R_0) - R_0^r = 1/(2 R_0) > 0$, hence at least $1$ valid $k_i$ among the first $J_("cand")$ candidates (verified in Lean as `ScoreBounds.brun_sieve_guarantees_candidate`). Since $J_("cand") q_0 ≤ exp(O((ln L_b)^2)) dot 6 M_1^(9/8) ≪ M_1^2$, every tested $k_(i)(j)$ lies strictly inside Preprint I's interval $(G_(i)(m_0)/M, G_(i)(m_0)/M + M_1^2]$. Testing each $k_(i)(j)$ for prime divisors $≤ R_0 = d_M^1006 = pp(L_b)$ by trial division takes $pp(b)$ bit time and $O(b)$ space, so halting at the first valid $k_i$ finishes in $J_("cand") pp(b) = exp(O((ln L_b)^2)) pp(b) = L_(2^b)[1/3, o(1)]$ bit time and $O(b)$ space. Finally, the base-$m_0$ digit expansion constructing $g_i$ from $k_i$ takes $pp(b)$ bit time and space. #h(0.6em)#h(1fr)#box[$square$]

*Proof of Theorem 2.*
+ *(Standalone fast path, streaming $L_(N)[1/3]$ workspace, $r$-th moments, short intervals, and rough integers).* Fix $r ≥ 1$ and $C = C(r)$ as stated; set $beta_0 := max(1, (2 C / 3)^(1/2))$ in Theorem 1 so $Z = exp(beta_0 H_b)$ and $(2 C)/(3 beta_0) ≤ (2 C / 3)^(1/2)$ both scale as $O(sqrt(C))$. Identify each $N in [2^(b-1), 2^b)$ with its $(b - 1)$-bit suffix $x in {0, 1}^(b - 1)$ below the leading bit $1$, and apply the explicit $(K_b, epsilon_b)$-extractor $E_b : {0, 1}^(b - 1) × {0, 1}^(d_b) -> {0, 1}^(k_b)$ of GUV [3, Theorem 1.5] with $K_b := 2 k_b = O(V_b)$ and exact dyadic error $epsilon_b := 2^(-e_b)$ where $e_b := ceil((C_2 / ln 2) H_b) + 9$ (so $2 epsilon_b sum |c_j| ≤ 2^(-8) < 1/160$). By [3, Theorem 1.5], $d_b = log_2(b - 1) + O(log(K_b / epsilon_b)) = O(H_b)$, so $t = 2^(d_b) = exp(O(H_b)) = L_(2^b)[1/3, O(1)]$, and each single evaluation $E_(b)(x, s)$ runs in deterministic time and workspace $pp(b, d_b) = pp(b)$.

  For any fixed Boolean $F in cal(F)_b^("V")$, let $B_F^(+) := {x in {0, 1}^(b - 1) : bb(E)_(s)[F(E_(b)(x, s))] > bb(E)_(u)[F(u)] + epsilon_b}$. If $|B_F^(+)| ≥ 2^(K_b)$, then the flat source $X$ uniform on $B_F^(+)$ has min-entropy $≥ K_b$, so $d_(TV)(E_(b)(X, U_(d_b)), U_(k_b)) ≤ epsilon_b$ implies $|bb(E)[F(E_(b)(X, U_(d_b)))] - bb(E)[F(U_(k_b))]| ≤ epsilon_b$, a contradiction. Thus $|B_F^(+)| < 2^(K_b)$ and symmetrically $|B_F^(-)| < 2^(K_b)$. Union-bounding over all $F in cal(F)_b^("V")$ leaves an extractor exception set $cal(E)_("ext")(b)$ of cardinality at most $2^(K_b + 1) |cal(F)_b^("V")| = exp(O(V_b))$. For every $N in [2^(b-1), 2^b) without cal(E)_("ext")(b)$, keeping the original suffix $x$ of $N$ across all $≤ 2 b$ depth-first recursion nodes guarantees, simultaneously for every child $M in (M_("small"), 2^b)$ and *both* base calls $(u_0, m_0) in {(t, M_1), (1, t M_1)}$ ($5 ≤ t ≤ Z$),
  $
    2^(-d_b) sum_(s in {0, 1}^(d_b)) tilde(Psi)_(M, u_0, m_0)(E_(b)(x, s))
    ≥ bb(E)_(Omega)[tilde(Psi)_(M, u_0, m_0)] - epsilon_b sum_(j in J_0) |c_j|
    > 1/80 - 1/160 = 1/160 > 0,
  $
  so at least one seed $s^star in {0, 1}^(d_b)$ satisfies $tilde(Psi)_(M, u_0, m_0)(E_(b)(x, s^star)) > 0$ and succeeds deterministically by Proposition 3.1(2).

  *Fast-path execution and workspace accounting:* On each recursion node $M$ (tested for primality by AKS [13] in $pp(b)$ time and space): if $M ≤ M_("small")$, run Preprint V v1.3 Corollary 4.2 directly on $M$ (zero exceptions, time and space $L_(2^b)[1/3, O(1)]$). If $M > M_("small")$, run Preprint I's update loop over primes $5 ≤ t ≤ Z = exp(beta_0 H_b)$ (at most $O(L_b^(2/3))$ updates, using the sequential AKS pass of Theorem 1(1) simultaneously to test small divisors and compute $C_0$). For each update prime $t$, run the two separate base calls $(u_0, m_0) = (t, M_1)$ and $(1, t M_1)$: first prepare $(g_1, g_2)$ and perform all individual unit checks in $L_(2^b)[1/3, O(1)]$ bit time and $pp(b)$ workspace by *Lemma 3.3*; then stream the counter $s in {0, 1}^(d_b)$ sequentially (storing no seed list), compute $u_s = E_(b)(x, s)$ in $pp(b)$ time and space, check $u_s in cal(B)$, run Preprint I's exact Lemma 3 directly in $L_(2^b)[1/3, O(1)]$ time and space (never evaluating $tilde(Psi)$, $psi$, or $delta_(i a)$), and verify $v(u_0, m_0)^(E_(u_0, m_0)) equiv 1 mod M$; set $E_t := E_(t, M_1) E_(1, t M_1)$ and verify $t^(E_t) equiv 1 mod M$. After finishing the update loop, build $V_0 = (D_0)! E$ (Theorem 1(1)) and invoke `TruncSplit(M, V_0; C)` (Theorem 1(2)). Total fast-path workspace is $O(b^2)$ (depth-first stack) $+ L_(2^b)[1/3, O(1)]$ ($V_0$, Lemma 3, `TruncSplit`) $+ pp(b)$ (AKS, Lemma 3.3, GUV) $= L_(N)[1/3, O(1)]$. Lockstep interleaving (alternating single steps) with Preprint V v1.3 Corollary 4.2 (worst-case time $L_(N)[2/3, C_("fall")]$, worst-case workspace $L_(N)[1/3, O(1)]$) enforces $S(N) ≤ L_(N)[1/3, O(1)]$ and $T(N) ≤ L_(N)[2/3, C_("fall")]$ on *every* $N ≥ 2$, and fast-path time $L_(N)[1/3, O(sqrt(C) + C_("fast"))]$ outside $cal(E)(b; C) := cal(E)_("ext")(b) ∪ cal(E)_("split")(b; C)$.

  *Dyadic blocks, rough integers, and short intervals (including boundary fragments and $delta > 1$):* Since $|cal(E)_("ext")(b)| = exp(O(V_b))$, Theorem 1(4) gives $|cal(E)(b; C)| ≪ 2^b exp(-(39/40) C V_b)$ on $[2^(b-1), 2^b)$ (crushing $exp(r C_("fall") V_b)$ in the $r$-th moment for $(39/40) C > r C_("fall") + 2$), and $|cal(E)(b; C) ∩ cal(R)_(eta')(b)| ≪ 2^((1 - 0.975 eta') b)$ on $cal(R)_(eta')(b)$ ($eta' in (0, 1/2)$, where $2^((1 - 0.975 eta') b) > 2^(b/2) ≫ exp(O(V_b))$). For a short interval $I = [X, X + Delta]$ with $Delta = X^delta$ and fixed $delta in (0, 1]$, $I$ intersects at most *two* dyadic blocks $[2^(b-1), 2^b)$ and $[2^b, 2^(b+1))$ in fragments $I_1, I_2$ of lengths $Delta_1 + Delta_2 = Delta$ (either fragment may be arbitrarily short). Applying Theorem 1(4)'s *unnormalized* count bound to $I_1$ and $I_2$ separately and summing *before* dividing by $Delta ≥ 2^(delta(b - 1))$ gives, with $epsilon_0 := min(1/10, delta/6) in (0, 1/10]$ (so $3 epsilon_0 ≤ delta/2$),
  $
    (|cal(E)(I)|)/Delta
    ≤ 1/Delta sum_(j in {b, b + 1}) (|cal(E)_("split")(j; C) ∩ I_(j - b + 1)| + |cal(E)_("ext")(j)|)
    scripts(≪)_(delta, C, "eff") exp(-(1 - 3 epsilon_0) C V_b) + 2^(-(delta/2) b),
  $
  which crushes $exp(r C_("fall") V_(b + 1))$ in the $r$-th moment once $(1 - 3 epsilon_0) C > r C_("fall") + 2$. For any fixed $delta > 1$, put $b_("min") := floor(log_2 X) + 1$ and $b_("max") := floor(log_2(X + X^delta)) + 1$; then $I subset.eq union.big_(j = b_("min"))^(b_("max")) [2^(j - 1), 2^j)$ with $2^(b_("max")) ≤ 4 X^delta = 4 |I|$, so positivity of $T(N)^r$ and the dyadic-block $r$-th moment bound (using the *same* $C = C(r) > (40/39)(r C_("fall") + 2)$) directly yield
  $
    1/(|I|) sum_(N in I) T(N)^r
    ≤ 4/(2^(b_("max"))) sum_(j = b_("min"))^(b_("max")) 2^(j - 1) (L_(2^j)[1/3, O(sqrt(C) + C_("fast"))])^r
    ≤ 4 (L_(2^(b_("max")))[1/3, O(sqrt(C) + C_("fast"))])^r,
  $
  and taking $r$-th roots with $ln(2^(b_("max"))) = (delta + o(1)) ln X$ gives $L_(X)[1/3, O_(delta)(sqrt(C) + C_("fast"))]$.

+ *(Adversarial worst-case batch — exact dyadic integer preprocessing and zero exceptions).* Shortening the GUV input length to $L_("univ") := K_b + ceil(C_1 V_b / (ln 2)) + 3 = O(V_b)$ gives an explicit $(K_b, epsilon_b)$-extractor $E_b^("univ") : {0, 1}^(L_("univ")) × {0, 1}^(d_b^("univ")) -> {0, 1}^(k_b)$ ($d_b^("univ") = O(H_b)$) with exact dyadic error $epsilon_b = 2^(-e_b)$ ($e_b = ceil((C_2 / ln 2) H_b) + 9 ≤ k_b$ for large $b$), whose bad masters occupy at most $2^(K_b + 1) |cal(F)_b^("V")| ≤ (1/4) dot 2^(L_("univ"))$. Deterministic preprocessing enumerates $x in {0, 1}^(L_("univ"))$ and the explicit slot family $cal(F)_b^("V")$ of Lemma 3.2, and checks the *purely integer* inequality
  $
    |2^(k_b - d_b^("univ")) sum_(s in {0, 1}^(d_b^("univ"))) F(E_b^("univ")(x, s)) - sum_(u in {0, 1}^(k_b)) F(u)| ≤ 2^(k_b - e_b)
  $
  by exact sequential integer summation over $u in {0, 1}^(k_b)$ (deciding smoothness via trial division by primes $p ≤ B_("max")$ tested sequentially by AKS in $pp(b)$ space and $L_(2^b)[1/3, O(1)]$ time, and evaluating $E_b^("univ")(x, s)$ via GUV [3, Theorem 1.5] in $pp(L_("univ"), d_b^("univ")) = pp(b)$ deterministic time and workspace). Because $2^(L_("univ")), |cal(F)_b^("V")|, 2^(k_b)$ are all $exp(O(V_b))$, this certifies a universal good master $x_b^star$ in time $exp(O(V_b))$ and workspace $pp(b) ≪ L_(2^b)[1/3, O(1)]$ with zero real-number approximation.

  For *every* adversarial $N in [2^(b-1), 2^b)$:
  - *(i) Third-scale certificate and dedicated GRH splitter `GRHSplit(M, E)`:* Running the fast path (with Lemma 3.3 preprocessing) using $x_b^star$ either returns a proper divisor of $N$ directly or produces $E$ (with $t^E equiv 1 mod M$ for all primes $5 ≤ t ≤ Z$ and $bit(E) ≤ L_(2^b)[1/3, C_("fast")]$) and $V_0$ in worst-case time and space $L_(N)[1/3, O(1)]$. Under Dirichlet-GRH, we bypass `TruncSplit` and $V_0$ entirely and run the dedicated deterministic procedure `GRHSplit(M, E)` on every odd composite non-prime-power node $M > M_("small")$: write $M E = 2^s R_E$ ($R_E$ odd) and run the $2$-adic chain (S1) with exponent $M E$ sequentially across *all* primes $5 ≤ t ≤ floor(5 L^2)$ (note $5 L^2 ≤ Z$ for large $b$; no $g_0$-abort is performed since $t^(M E) equiv 1 mod M$ holds unconditionally for every prime $5 ≤ t ≤ Z$). Because $gcd(6, Q) = 1$, $G := {x in (ZZ\/6 Q ZZ)^× : chi(x) = +1}$ is a proper subgroup of index $2$ inside $(ZZ\/6 Q ZZ)^×$. By Bach's unit-witness theorem [17, Theorem 3] under Dirichlet-GRH, there exists a *unit* $x in (ZZ\/6 Q ZZ)^× without G$ with $1 ≤ x ≤ (4 + o(1))(ln(6 Q))^2 ≤ 5 L^2$ (for effectively large $b$). Since $gcd(x, 6 Q) = 1$ and $chi(x) = -1$ (nonvanishing!), at least one prime factor $t ∣ x$ satisfies $5 ≤ t ≤ floor(5 L^2)$ and $(t/Q) = -1$. If $s < s_("max")$, `TruncatedSplit.two_adic_val_below_max_divides_half` forces $(t/p) = +1$ for $Q = p$ across all primes $5 ≤ t ≤ Z$, contradicting the Bach witness; if $s ≥ s_("max")$, Lemma 2.1 applies to every tested prime $5 ≤ t ≤ floor(5 L^2)$ (as $t^(M E) equiv 1 mod M$), so failure of (S1) forces $(t/Q) = +1$ across all primes $5 ≤ t ≤ floor(5 L^2)$, again contradicting the Bach witness. Thus `GRHSplit(M, E)` deterministically splits every such $M$ with zero exceptions in bit time $O(L^2 dot bit(E) pp(b)) = L_(N)[1/3, O(1)]$ and workspace $O(bit(E) + pp(b)) = L_(N)[1/3, O(1)]$.
  - *(ii) Unconditional zero-exception half-scale split:* Setting the half-scale child cutoff $M_("small", 1/2) := exp(C_("ch", 1/2) L_b^(3/4)(ln L_b)^(1/4))$ (below which Preprint V v1.3 Corollary 4.2 runs in $L_(M)[2/3, O(1)] ≤ L_(N)[1/2, O(1)]$ time and $L_(N)[1/3, O(1)]$ space), every child $M > M_("small", 1/2)$ satisfies $Z' := exp(sqrt(L_b ln L_b)) = L_(2^b)[1/2, 1] ≤ floor(M_1^(1/8))$. By *Lemma 3.2* (which covers *all* admissible bases $5 ≤ t ≤ floor(M_1^(1/8))$ simultaneously), the *same* universal master $x_b^star$ certifies every update call up to $Z'$ ($O(sqrt(L_b / ln L_b))$ updates, each prepared in $L_(2^b)[1/3, O(1)]$ via Lemma 3.3), producing $E'$ and $V' = D'! E'$ with $J' = ceil(ln M / ln Z') ≤ ceil(sqrt(L_b / ln L_b))$, $ln D' ≤ (1 + o(1)) sqrt(L_b ln L_b)$, $bit(V') ≤ L_(2^b)[1/2, 1]$, and $p - 1 ∣ V'$ for *every* prime $p ∣ M$; Preprint I's full Section 11 splitting lemma then factors *every* adversarial $N$ with zero exceptions in worst-case time and space $L_(N)[1/2, O(1)]$. #h(0.6em)#h(1fr)#box[$square$]

= Xun–Zuckerman sample upper bound and exact dual RTS constant floors (Theorem 3)

== Entropy-rate trade-off: why Ramanujan walks fail and Xun–Zuckerman succeeds

To minimize the extractor seed multiplier on $r$-th moments, consider first the elementary Goldreich–Wigderson expander-walk extractor [14] on an explicit $D$-regular Ramanujan graph ($lambda ≤ 2 sqrt(D - 1)/D$) at min-entropy $K_b = b - Delta$. By $L^2$-to-$L^1$ Cauchy–Schwarz, $d_(TV)(A^t p, u) ≤ (1/2) lambda^t dot 2^(Delta/2)$, requiring seed length $d_("RW") = (2 + 4/(log_2 D - 2))(Delta/2 + log_2(1/(2 epsilon)))$. Since the union bound over $|cal(F)_b^("V")| = exp(C_1 V_b)$ forces $Delta > C_1 V_b / (ln 2) = Theta(V_b)$, the linear $Delta/2$ term blows up $2^(d_("RW")) = exp(Theta(V_b))$ back to the $2/3$ scale.

By contrast, the *near-optimal indexed averaging sampler* of Xun and Zuckerman [5, Theorem 1 and Lemmas 18–20] (CCC 2025) achieves logarithmic dependence on $log(1/delta)$ alongside near-optimal dependence on $1/epsilon^2$: for any $delta < epsilon$ and any constant $alpha > 0$, it uses $r_("XZ") = m + C_("XZ") log_2(1/delta)$ random bits to output $t_("XZ") = O_(alpha)(((1/epsilon^2) log(1/delta))^(1 + alpha))$ samples in ${0, 1}^m$, and its explicit iterated sampler composition [5, Lemmas 18–20] computes each individual indexed sample $i in [t_("XZ")]$ in deterministic time and workspace $pp(r_("XZ"), log(1/epsilon), log(1/delta))$.

*Proof of Theorem 3(a).* Apply Xun–Zuckerman [5, Theorem 1] to the explicit family $cal(F)_b^("V")$ of Lemma 3.2 with $m := k_b = O(V_b)$, $epsilon := 2^(-e_b)$ ($e_b = ceil((C_2 / ln 2) H_b) + 9$), and $delta_b := 2^(-eta_("XZ") b)$ for a fixed $eta_("XZ") in (0, 1/(2 C_("XZ")))$. Since $k_b = o(b)$, for all effectively large $b$ we have $r_("XZ") = k_b + C_("XZ") eta_("XZ") b ≤ b - 1$; feeding the first $r_("XZ")$ suffix bits of $N in [2^(b-1), 2^b)$ into the sampler preserves the exact uniform distribution on ${0, 1}^(r_("XZ"))$. By the union bound over $cal(F)_b^("V")$, the fraction of bad inputs in $[2^(b-1), 2^b)$ is at most $|cal(F)_b^("V")| dot delta_b ≤ 2^(-eta_("XZ") b + C_1 V_b / (ln 2))$, whose contribution to any fixed $r$-th arithmetic moment under the $L_(N)[2/3, C_("fall")]$ fallback is $2^(-eta_("XZ") b + O_(r)(V_b)) -> 0$ *exponentially fast in $b$*. Meanwhile, $log(1/delta_b) = eta_("XZ") b$ contributes only $O_(alpha)(ln L_b) = o(H_b)$ to $ln t_("XZ")$, yielding the upper bound $t_("XZ") ≤ exp((2 + 2 alpha) C_2 H_b + O_(alpha)(ln L_b))$ — matching the Radhakrishnan–Ta-Shma exponent $2 log_2(1/epsilon)$ [16, Theorem 1.9] up to $(1 + alpha)$ — while streaming each sample index $i in [t_("XZ")]$ sequentially via the explicit seeded extractor uses only $pp(r_("XZ"), e_b, eta_("XZ") b) = pp(b)$ time per sample and $pp(b)$ workspace. (Note also that naive entrywise matrix pooling via matrix samplers is inapplicable to two-field sieves as formulated here, because distinct perturbation tuples produce distinct polynomials $f_1, f_2$ whose prime-ideal coordinate bases — the roots of $f_i mod r$ — vary with the tuple, even when two polynomials happen to define isomorphic fields.) On the other hand, because Xun–Zuckerman leaves up to $2^((1 - eta_("XZ")) b + O(V_b))$ bad masters, it does not cover short intervals of length $2^(delta b)$ with $delta ≤ 1 - eta_("XZ")$ or match GUV's sharp RSA exception count; for those guarantees Theorem 2(a) uses GUV. #h(0.6em)#h(1fr)#box[$square$]

== Exact dual RTS constant floors (Theorem 3(b))

To motivate the two postulated coefficient scalings in Theorem 3(b), observe why the concrete symbolic expansion of $Q_("Gram")^("raw")$ in Section 3.1 exhibits the coupled $B^2 W^2$ norm $C_2 ≥ 2 beta_0 + 2 m_f gamma_("sm")$ rather than $max(2 beta_0, 2 m_f gamma_("sm"))$: the row sum is normalized by $Z_(l; R, z) = (R/A) sum_(a ≡ z mod R) l(a/A) W_a$. Expanding $(Z_(l; R, z) - c_(l; R) Z_0)^2 / R$ over distinct prime pairs $R = r_1 r_2$ ($r_1, r_2 in cal(J)$) produces: (i) in $Z_(l; R, z)^2 / R$, diagonal $a_1 = a_2$ mass $(B^4 / A) W^2 = exp((4 beta_0 - alpha_0 + 2 m_f gamma_("sm")) H_b)$; (ii) in the cross-term $-2 c_(l; R) Z_(l; R, z) Z_0 / R$, $|cal(J)|^2 W^2 = exp((2 beta_0 + 2 m_f gamma_("sm")) H_b)$; and (iii) in $+ c_(l; R)^2 Z_0^2 bold(1)_(cal(B)_j^("ord") ∩ cal(B)_k^("ord")) / R$, again $|cal(J)|^2 W^2 = exp((2 beta_0 + 2 m_f gamma_("sm")) H_b)$. Notice that this motivates the two postulated scalings of the model; proving that *no* algebraically equivalent representation or non-black-box witness selector could achieve a smaller effective $epsilon^(-1)$ would require a separate minimality proof.

*Proof of Theorem 3(b) (Pure algebraic proof of both RTS model floors).* Put $u := beta_0 > 0$, $v := m_f gamma_("sm") > 0$. By AM–GM, $kappa/delta_0 + delta_0 alpha_0 ≥ 2 sqrt(kappa alpha_0)$, so $u v ≥ (2/3) m_f sqrt(kappa alpha_0)$, i.e., $9 u^2 v^2 ≥ 4 m_f^2 kappa alpha_0 ≥ 4 m_f^2 kappa (u + v)$.

+ *(Decoupled model floor $3 c_("GNFS")(m_f^2 kappa)^(1/3)$).* Set $B := 4 max(u, v) + u + v ≤ 4 max(u, v) + alpha_0 =: A$. Assuming by symmetry $u ≤ v$ and writing $v = u + d$ ($d ≥ 0$), we have $u + v = 2 u + d$, $B = 6 u + 5 d$, and the exact nonnegative polynomial identity
  $
    (2 u + d)(6 u + 5 d)^3 = 432 u^2 (u + d)^2 + 432 u^3 d + 1008 u^2 d^2 + 700 u d^3 + 125 d^4 ≥ 432 u^2 v^2.
  $
  Multiplying $9 u^2 v^2 ≥ 4 m_f^2 kappa (u + v)$ by $B^3$ and substituting $(u + v) B^3 ≥ 432 u^2 v^2$ yields $9 u^2 v^2 B^3 ≥ 9 u^2 v^2 dot (192 m_f^2 kappa)$, hence $A^3 ≥ B^3 ≥ 192 m_f^2 kappa = 27 (64/9) m_f^2 kappa$.
+ *(Coupled symbolic Gram model floor $5 c_("GNFS")(m_f^2 kappa)^(1/3)$).* Set $s := u + v > 0$ and $A' := 4 s + alpha_0 ≥ 5 s$. By AM–GM, $4 u v ≤ s^2$, so $16 u^2 v^2 ≤ s^4$. Multiplying $4 m_f^2 kappa s ≤ 9 u^2 v^2$ by $16$ gives $64 m_f^2 kappa s ≤ 9 s^4$, hence $64 m_f^2 kappa ≤ 9 s^3$. Multiplying by $125 = 5^3$ yields
  $
    8000 m_f^2 kappa ≤ 9 (5 s)^3 ≤ 9 (4 s + alpha_0)^3,
  $
  i.e., $2(2 u + 2 v) + alpha_0 ≥ (8000/9 m_f^2 kappa)^(1/3) = 5 c_("GNFS")(m_f^2 kappa)^(1/3)$. Equality in both floors holds uniquely when $u = v$, $alpha_0 = u + v$, and AM–GM is tight. #h(0.6em)#h(1fr)#box[$square$]

*Model scope note.* Preprint I's Lemma 3 solves an exact integer/real-logarithm linear system (costing $tilde(O)(B^3)$ bit operations rather than $FF_2$ Wiedemann $tilde(O)(B^2)$), and Preprint I's unconditional deletion and large-conductor estimates require $b_B / K ≫ 1$ and $kappa ≥ 8$. Theorem 3(b) is therefore strictly an exact optimization theorem within the postulated RTS-constrained quadratic-score extraction model (not an unrestricted complexity lower bound over all deterministic witness-finding algorithms or all possible equivalent representations of the potential).

= Information-theoretic barriers and constant-tuple extraction (Theorem 4)

*Proof of Theorem 4.*
+ *(Min-entropy & composition wall).* Let $S subset.eq {0, 1}^b$ be any flat source of size $2^(K_b)$. Its image $Img(S) = {E(x, s) : x in S, s in {0, 1}^(d_b)} subset.eq {0, 1}^(k_b)$ has cardinality at most $2^(K_b + d_b)$. The complement $A := {0, 1}^(k_b) without Img(S)$ satisfies $Pr[E(X, U_(d_b)) in A] = 0$ while $Pr[U_(k_b) in A] ≥ 1 - 2^(K_b + d_b - k_b)$. Thus $d_(TV) ≤ epsilon$ forces $K_b ≥ k_b - d_b - log_2(1/(1 - epsilon))$. Composing $E$ with $T = 2^t$ deterministic maps $h_1, dots.c, h_T$ yields a single function with $d_b + t$ seed bits, leaving $K_b ≥ k_b - d_b - t - O(1) = Theta(V_b)$ unchanged.
+ *(Polynomial-width wall & dual Vandermonde scale thresholds).* In `KeyBreak U14.1` [8, §§ 1–2] ($kappa = 9, v = 301/100, a = 44$), $M = floor(N^(1/d))$, $(ln V_0) / (ln M) -> 301/1800$, $(ln Y_1) / (ln M) -> 301/79200$, and $(ln H) / (ln M) -> 46523/19800 approx 2.349646$. Because $bold(c) in [-H, H]^d$ has $d$ coordinates of $log_2(2 H + 1)$ bits and $d log_2 M = b$, a single degree-$d$ random polynomial requires $k_("KB") = (46523/19800 + o(1)) b > 2 b$ bits (while two independent degree-$d$ polynomials would require $4.6993 b > 4 b$ bits). By (1), single-input black-box extraction ($K_b ≤ b$) incurs $d_(TV) ≥ 1 - 2^(-(1.349 - o(1)) b) -> 1$; extraction requires $r ≥ 3$ inputs ($r ≥ 5$ for a two-polynomial pair). Truncating $R_(bold(c))$ to $m = 2$ homogeneous coordinates $c_0 Q + c_1 r$ lowers the width to $O(V_b) ≪ b$ while every primitive pair $(r_1, Q_1) ≠ ±(r_2, Q_2)$ has $1 ≤ |Q_1 r_2 - Q_2 r_1| ≤ 2 V_0^2$, preserving `KeyBreak`'s TV boundary error $2 V_0^2 / H = M^(-2.0152) ≪ Y_1^(-2) = M^(-0.0076)$. Conversely, full $m × m$ Vandermonde determinant scales ($V_0^(m(m-1))$) exceed $H$ already at $m = 5$ ($12 dot 6622 = 79464 < 93046 < 132440 = 20 dot 6622$), and even single-row norm scales ($V_0^(m-1)$) exceed $H$ at $m = 16$ ($14 dot 6622 < 93046 < 15 dot 6622$).
+ *(Constant-tuple meta-theorem).* Set $epsilon := p_0 / 2$ (constant) and $delta := 2^(-(beta + 1/2) b)$ in Xun–Zuckerman [5, Theorem 1]. Since each integer in $[2^(b-1), 2^b)$ supplies $b - 1$ uniform bits, an $r_0$-tuple supplies $r_0 (b - 1)$ uniform bits; taking $r_0 := ceil(gamma + C_("XZ")(beta + 1/2)) + 1 = O(1)$ ensures $r_("XZ") = floor(gamma b) + C_("XZ")(beta + 1/2) b ≤ r_0 (b - 1)$ for all $b ≥ r_0 + 1$. The union bound over the input-independent family $cal(G)_b$ of $≤ 2^(beta b)$ node predicates leaves at most a $2^(beta b) dot 2^(-(beta + 1/2) b) = 2^(-b/2)$ fraction of bad $r_0$-tuples. On every good $r_0$-tuple, at every visited adaptive node (at most $pp(b)$ nodes), hypothesis (ii) ensures that the node predicate in $cal(G)_b$ has uniform density $≥ p_0$, so at least one of the $t_("XZ") = O_(alpha)(((4/p_0^2)(beta + 1/2) b)^(1 + alpha)) = O_(alpha)(b^(1 + alpha)) = pp(b)$ samples satisfies it; testing those samples sequentially, hypothesis (i) ensures that every rejected or accepted trial halts within $L_(N)[1/3, c_(cal(A))]$ and *deterministically recognizes* the first sample satisfying the node predicate; by hypothesis (iii), the resulting deterministic execution halts and certifies a factorization in total worst-case bit time $pp(b) dot t_("XZ") dot L_(N)[1/3, c_(cal(A))] = L_(N)[1/3, c_(cal(A))]$, incurring zero additive loss in $c_(cal(A))$. #h(0.6em)#h(1fr)#box[$square$]

*Audit boundary for `KeyBreak` and `OneNorm`.* In `KeyBreak U14.1` [8] and `OneNorm` [9], three of the four randomness sources — polynomial selection, the secret square root $z mod N$ ($b$ bits, $p_0 ≥ 1/2$), and the depth-$O(log b)$ adaptive tree (union-bounded over all $ell_i ≤ Y_0 ≤ 2^(0.06 b)$) — fit Theorem 4(3). A complete zero-loss constant-tuple transfer rests on auditing both that the $J = 2^(m_b^2)$ parallel field slots require no cross-sample collision independence beyond marginal averaging and that both the per-trial clock and every accepted witness trajectory satisfy the uniform $L_(N)[1/3, c_(cal(A))]$ budget.

= Five-level hierarchy beyond the arithmetic mean

#block(breakable:false)[
#set text(size:9.15pt)
#set par(justify:false,leading:.44em)
#table(columns:(1.25fr, 2.4fr, 1.85fr), align:left, inset:4.4pt,
 table.header(
   table.cell(fill:pale)[*Level*],
   table.cell(fill:pale)[*Unconditional & effective (no GRH, this paper)*],
   table.cell(fill:pale)[*Additional gain under Dirichlet-GRH*]
 ),
 [*1 · Fixed $r$-th moments*],[$L_(X)[1/3, O(1)]$ on $[2^(b-1), 2^b)$ for each fixed $r ≥ 1$ ($C = C(r)$ in Thm. 2(a) GUV; sample upper bound $exp((2 + 2 alpha) C_2 H_b)$ via Xun–Zuckerman in Thm. 3(a)); worst-case space $L_(N)[1/3, O(1)]$],[$C_("split") = 0$ directly; RTS model floors $9.16$ / $15.26$ (2F)],
 [*2 · Short intervals*],[$L_(X)[1/3, O(1)]$ on every $[X, X + X^delta]$ ($delta in (0, 1]$; $O_(delta)$ for $delta > 1$) via GUV + unnormalized Heath-Brown (Thm. 2(a)), exception fraction $≪ exp(-(1 - 3 epsilon_0) C V_b) + 2^(-delta b/2)$],[Shortens minimum interval length to $exp(O(V_X))$],
 [*3 · Balanced RSA*],[At most $2^((1 - 0.975 eta') b)$ exceptions in $cal(R)_(eta')(b)$ ($eta' in (0, 1/2)$, relative fraction $≪ b^2 2^(-0.975 eta' b)$ on balanced semiprimes) factored in $L_(N)[1/3, O(1)]$ time & space (Thm. 2(a))],[Exception count drops to $exp(O(V_X))$],
 [*4 · Adversarial batch*],[0 distributional assumptions (Thm. 2(b)): $V_0$ (or factor) in $L_(N)[1/3]$; full zero-exception split in $L_(N)[1/2, O(1)]$ via $Z' = L_(2^b)[1/2, 1]$ after $exp(O(V_b))$-time, $pp(b)$-space exact dyadic integer prep],[Full zero-exception split of every batch item in $L_(N)[1/3, O(1)]$ via dedicated `GRHSplit(M, E)` & Bach [17, Thm. 3]],
 [*5 · Single worst-case*],[$L_(N)[2/3, O(1)]$ time and $L_(N)[1/3, O(1)]$ space (Preprint V v1.3 Cor. 4.2); universal black-box extractors of width $Theta(V_b)$ cannot certify $< exp(Omega(V_b))$ exceptions (Thm. 4(1))],[$L_(N)[1/(3 eta)]$ only under circuit hardness $H_eta$ ($eta > 1/2$)],
)
]

= Dependencies, proof status, and verification scope

== Analytic dependencies and proof status

To align strictly with the dependency transparency of Preprint V v1.3 [2, Section 5], the table below distinguishes self-contained proofs in this manuscript from results that import Preprint I [1] (`hexagon:2612.04828v1`) and Preprint V v1.3 [2]. No result in version 1.4 depends on GRH (outside the explicitly labeled Dirichlet-GRH remarks in Theorem 2(b)(i) and Section 6), on Siegel's theorem, or on any withdrawn claim of Preprint V draft 1.0.

#block(breakable:false)[
#set text(size:9.3pt)
#set par(justify:false,leading:.46em)
#table(columns:(1.5fr, 3.0fr), align:left, inset:4.8pt,
 table.header(
   table.cell(fill:pale)[*Result*],
   table.cell(fill:pale)[*Proof status and exact dependencies*]
 ),
 [Theorem 1 (Lemmas 2.1–2.3, § 2)],[Proved in full here from elementary algebraic number theory, Minkowski's theorem, primitive Gauss sums, Heath-Brown [4, Theorem 1], AKS [13], and the elementary positive-semidefinite matrix construction (S3) and $2$-adic chain framework of Preprint I [1, § 11]. Independent of Preprint I's distribution estimates and Preprint V.],
 [Proposition 3.1, Lemmas 3.2–3.3 (§ 3)],[Proved in full here (including exact ordinary-row conditioning $cal(B)_j^("ord")$ and third-scale base-call preprocessing via Brun's pure sieve) relative to Preprint I [1, §§ 3–9] and Preprint V v1.3 [2, Corollary 4.1 & Appendix A: Theorem A.1, Lemmas A.2, A.4, A.5].],
 [Theorem 2(a)–(b) (§ 3)],[Proved from Theorem 1, Proposition 3.1, Lemmas 3.2–3.3, GUV [3, Theorem 1.5], AKS [13], and Preprint V v1.3 Corollary 4.2 (conditional on the remaining arguments of Preprint I [1], plus Preprint I § 11 for the $L_(N)[1/2]$ batch split in Theorem 2(b)(ii), and Bach [17, Theorem 3] + `GRHSplit` solely for the GRH remark in Theorem 2(b)(i)).],
 [Theorem 3(a) (§ 4.1)],[Proved from Theorem 2(a), Proposition 3.1, Lemmas 3.2–3.3, and Xun–Zuckerman [5, Theorem 1 and Lemmas 18–20].],
 [Theorem 3(b) & Theorem 4 (§§ 4.2, 5)],[*Self-contained* algebraic and combinatorial proofs within the explicitly stated parametric RTS, black-box extractor, and per-trial/accepted-trajectory models (Theorem 4(3) invokes Xun–Zuckerman [5, Theorem 1]).],
)
]

== Scope of the Lean checks and numerical verification

The companion Lean supplement consists of four standalone modules (`TruncatedSplit.lean`, `ScoreBounds.lean`, `ConstantFloor.lean`, `EntropyBarrier.lean`) compiled with Lean 4.37.0 using *only* `import Std` (no Mathlib, no axioms beyond subsets of `propext`, `Classical.choice`, `Quot.sound`), and replayed independently by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda`.

#block(breakable:false)[
#set text(size:9.15pt)
#set par(justify:false,leading:.44em)
#table(columns:(1.4fr, .55fr, 3.35fr, .95fr), align:(left,right,left,left), inset:4.4pt,
 table.header(
   table.cell(fill:pale)[*Module*],
   table.cell(fill:pale)[*Checks*],
   table.cell(fill:pale)[*Machine-checked statements*],
   table.cell(fill:pale)[*Paper ref.*]
 ),
 [`TruncatedSplit.lean`],[9],[`gcd` trichotomy, $g_0 = 1$ excludes $p ≤ Q_0$, $2$-adic dichotomy ($s < s_p ==> d ∣ (p-1)/2$), local odd-order divisibility ($u ∣ R_0$), $2 × 2$ trace-dual inner-product invariance $(B_("adj")^top l) dot.op (B k) = (det B)(l dot.op k)$, ideal-basis LP ($alpha_T ≥ 52$, element search $< alpha_T$), $> 1.85 dot 10^6$-fold exponent-constant ratio, short-interval exponent $3 epsilon_0 ≤ delta/2$, exact dyadic geometric sum],[Thm. 1, Lem. 2.1–2.2],
 [`ScoreBounds.lean`],[9],[Pointwise bound $16 tilde(Psi) ≤ 56$ ($tilde(Psi) ≤ 7/2$), finite reverse Markov, exact $Pr[tilde(Psi) > 0] ≥ 1/280$, weighted squared-difference triangle bound $(a - b)^2 ≤ 2 a^2 + 2 b^2$, Brun pure-sieve candidate guarantee ($>= 1$ rough $k_i$), conditioned box-geometry bound $2^(l_1) dots.c 2^(l_4) ≤ 2^(k_b)$, exact $5/3$ coupled/decoupled ratio, $3 c_("GNFS")$ & $5 c_("GNFS")$ exact cube identities],[Prop. 3.1, Lem. 3.2–3.3, Thm. 3(b)],
 [`ConstantFloor.lean`],[8],[Nonnegative shift identity $(2 p + d)(6 p + 5 d)^3 - 432 p^2(p + d)^2 = 432 p^3 d + 1008 p^2 d^2 + 700 p d^3 + 125 d^4$, left/strict/right/global $Phi^3 ≥ 432$, AM–GM, complete decoupled RTS floor $(4 max(u, v) + alpha)^3 ≥ 192 m_f^2 kappa$, and complete coupled RTS floor $9(4(u + v) + alpha)^3 ≥ 8000 m_f^2 kappa$],[Thm. 3(b)],
 [`EntropyBarrier.lean`],[8],[Finite image-list length, black-box min-entropy bound $(Q - P) K_("out") ≤ Q S D$, composition invariance, `KeyBreak U14.1` width $> 2$ & height guard $h_* < 265$ [8], minimal tuple sizes $r ≥ 3, 5$, $2 × 2$ determinant $≤ 2 V^2$, full Vandermonde blowup ($m = 5$) & row-norm blowup ($m = 16$)],[Thm. 4],
)
]

*What remains outside the Lean proofs.* Heath-Brown's 1995 quadratic large sieve [4], Xun and Zuckerman's CCC 2025 averaging sampler [5], GUV [3], the continuous Fourier/Poisson and integration-by-parts bounds of Section 2.2, the imported analytic estimates of Preprints I and V v1.3 [1, 2], and Turing-machine bit-cost accounting remain outside Lean and rely on mathematical peer review.

*Reproducible numerical check (`thirdscale_check.py`).* The standalone standard-library script independently verifies: (1) truncated factorial saturation in the unified $ln N$ scale, dynamic $W_("HB") = exp(min(1, 2 sqrt(C), beta_0) H_b)$ down to $C = 10^(-4)$, the ideal-basis LP ($alpha_T = 53.37$, $1.88 dot 10^6$-fold exponent-constant ratio, strict margin $> 8$ with $H_m^3$ and $gamma = 1 - eta/2$), exact ideal-basis $|det B_(frak(b))|$, complete character sums $Sigma_(frak(b), h)(l)$, trace-dual ideal membership $Q ∣ b Delta_K upright(N)(mu_l)$ and minimum spacing $rho_eta$ across $5$ cases (both $d ≡ 1 mod 4$ and $d ≡ 2, 3 mod 4$, including composite squarefree $Q = 119, 209$), and finite Heath-Brown sums ($Q ≤ 1200, W = 50, k = 2$); (2) exact rational reverse-Markov $1/280$, repeated-root Jacobian uniqueness ($56/56$ eligible $(r, z)$ pairs for $Q_("del")^("pure")$), Brun pure-sieve density $product_(p ≤ R_0)(1 - 1/p) ≥ 1/R_0$ and short AP rough hits ($3/3$ moduli for Lemma 3.3), and both RTS floors ($3 c_("GNFS")$ and $5 c_("GNFS")$) on $998$ asymmetric points; and (3) `KeyBreak U14.1` exact rational width $46523/19800$, dual Vandermonde thresholds ($m = 5$ and $m = 16$), and $319$ primitive $2 × 2$ directions up to $V = 16$.

= References

*1.* A. Korb (project curator). #link("https://hexagonmath.org/2612.04828v1")[Deterministic integer factorization in two-thirds time and one-third space]. _Faktorisierung 1_, Preprint I (`hexagon:2612.04828v1`, 20 December 2026), 26 pp.

*2.* A. Korb (project curator). #link("https://arturkorb3.github.io/faktorisierung-1/05-log-saving/")[Effective band-phase suppression in deterministic integer factorization]. _Faktorisierung 1_, Preprint V, version 1.3 (20 December 2026), 17 pp.; Sections 2–5, Corollaries 4.1–4.2, and Appendix A (Theorem A.1, Lemmas A.2, A.4, A.5).

*3.* V. Guruswami, C. Umans and S. Vadhan. Unbalanced expanders and randomness extractors from Parvaresh–Vardy codes. _Journal of the ACM_ 56 (4), 2009, Theorem 1.5.

*4.* D. R. Heath-Brown. A mean value estimate for real character sums. _Acta Arithmetica_ 72 (1995), 235–275, Theorem 1.

*5.* Z. Xun and D. Zuckerman. #link("https://arxiv.org/abs/2411.10870")[Near-Optimal Averaging Samplers and Matrix Samplers]. _Computational Complexity Conference (CCC 2025)_, arXiv:2411.10870v2, Theorem 1 and Lemmas 18–20.

*6.* `gldanoob` (`int-fac`). #link("https://github.com/gldanoob/int-fac/blob/main/research/cogentic-universal-score-sampler.md")[Deterministic one-third mean time from short descriptions of the scalar tests]. Online research note (December 2026).

*7.* Google Research / Cogentic. #link("https://github.com/google-research/google-research/tree/master/cogentic_research_papers/integer_factorization")[Unconditional Integer Factorization in Time $L_(N)[1/3, O(1)]$]. Research manuscript (25 November 2026); mirror on #link("https://www.alphaxiv.org/abs/2611.unconditional-integer-factorization")[alphaXiv].

*8.* J. Brox. #link("https://github.com/JoseBrox/Factoring_after_Google")[Factoring after Google], in particular `docs/keybreak_u142_proof.md` (`U14.1`). Online research project (November–December 2026).

*9.* A. A. Brown (`OneNorm`). #link("https://hexagonmath.org/2612.02791v1")[Complete Integer Factorisation at the Heuristic Number Field Sieve Constant $L_(N)[1/3, (64/9)^(1/3)]$ — An extension of KeyBreak's multilevel descent with a Lean 4 formalisation]. Hexagon preprint `2612.02791v1` (16 December 2026).

*10.* T. Khale. #link("https://arxiv.org/abs/2210.06457")[An explicit Vinogradov–Korobov zero-free region for Dirichlet $L$-functions]. _Quarterly Journal of Mathematics_ 75 (2024), Theorem 1.1.

*11.* A. Page. On the number of primes in an arithmetic progression. _Proc. London Math. Soc._ (2) 39 (1935), 116–141; and H. Davenport, _Multiplicative Number Theory_, 3rd ed., revised by H. L. Montgomery, Springer (2000), Chapter 14.

*12.* G. Harcos. #link("https://users.renyi.hu/~gharcos/large_sieve.pdf")[The additive and multiplicative large sieve inequality]. Theorem 2.

*13.* M. Agrawal, N. Kayal and N. Saxena. PRIMES is in P. _Annals of Mathematics_ 160 (2004), 781–793.

*14.* O. Goldreich and A. Wigderson. Tiny families of functions with random properties: a quality-size trade-off for hashing. _Random Structures & Algorithms_ 11 (4), 1997, 315–343.

*15.* J. P. Buhler, H. W. Lenstra Jr. and C. Pomerance. Factoring integers with the number field sieve. In _The Development of the Number Field Sieve_, Lecture Notes in Mathematics 1554, Springer (1993), 50–94.

*16.* J. Radhakrishnan and A. Ta-Shma. Bounds for dispersers, extractors, and depth-two superconcentrators. _SIAM Journal on Discrete Mathematics_ 13 (1), 2000, 2–24, Theorem 1.9.

*17.* E. Bach. Explicit bounds for primality testing and related problems. _Mathematics of Computation_ 55 (191), 1990, 355–380, Theorem 3 (see also V. Shoup, _A Computational Introduction to Number Theory and Algebra_, § 10.5).
