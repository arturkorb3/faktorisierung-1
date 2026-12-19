// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let sans = "Libertinus Serif"
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Effective unconditional deterministic L[1/3] integer factorization beyond the arithmetic mean: truncated Heath-Brown splitting, Xun-Zuckerman extraction, and exact RTS constant floors", keywords: ("integer factorization", "deterministic algorithms", "third-scale", "Heath-Brown", "quadratic large sieve", "averaging sampler", "preprint"), date: datetime(year: 2026,month:12,day:19))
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
      #link("https://github.com/arturkorb3/faktorisierung-1")[arturkorb3 (Artur Korb) · research preprint] #h(1fr) 19 December 2026  #h(10pt) #text(fill:accent, weight:"bold")[ #context counter(page).display("1 / 1",both:true)]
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
  text(size:9pt,weight:"bold",tracking:1.25pt,fill:accent)[PREPRINT VIII   /   WORKING DRAFT  1.0]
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

#paper([Effective unconditional deterministic $L_(N)[1/3]$ integer factorization beyond the arithmetic mean: truncated Heath-Brown splitting, Xun–Zuckerman extraction, and exact RTS constant floors], [
We establish the first *unconditional* and *completely effective* deterministic complete prime-factorization framework on the third scale $L_(N)[1/3, O(1)]$ — using *no* Generalized Riemann Hypothesis (GRH), *no* Siegel ineffectiveness, and *simultaneous worst-case workspace* $S(N) ≤ L_(N)[1/3, O(1)]$ on every integer $N ≥ 2$ — covering all fixed $r$-th arithmetic moments on $[2^(b-1), 2^b)$, every short interval $[X, X + X^delta]$ ($delta > 0$), balanced rough integers and RSA semiprimes $cal(R)_(eta)(b)$ up to at most $2^((1 - (1 - 3 epsilon) eta) b)$ exceptions, and adversarial worst-case batches with zero distributional assumptions. Four main results organize the framework. First, *truncated factorial saturation* at $Z = exp(beta_0 H_N)$ and $Q_0 = exp(C V_N)$ (valid for *every* fixed $C > 0$) paired with *Minkowski-reduced ideal-basis Poisson summation*, 3-fold integration by parts, a dynamically scaled Heath-Brown band $W_("HB") = exp(min(1, 2 sqrt(C), beta_0) H_N)$, and a $2$-adic dichotomy compresses the unconditional splitting lemma of Preprint I by a factor of $1.88 dot 10^6$ to $C_("split") = 43.36 sqrt(C)$ in the unified $ln N$ scale; under Preprint V's counting-network fallback $exp(O(S_N))$ (assuming Shunia's Theorem 2.1, still without GRH), *Shunia cancellation* eliminates the splitting overhead ($C -> 0^+$). Second, coupling GUV extraction with Preprint V's effective Siegel-free box-masked potential $tilde(Psi)$ (which exists only in the proof; the fast path invokes Preprint I's Lemma 3 directly and never evaluates $tilde(Psi)$ or normalizers $delta_(i a)$) achieves all five guarantees without GRH. Third, trading min-entropy for constant entropy rate $K_b = (1 - eta_("XZ")) b$ via the averaging sampler of Xun and Zuckerman (CCC 2025) lowers the extractor seed multiplier to the Radhakrishnan–Ta-Shma-optimal $2 + 2 alpha$ on $r$-th moments, while pure-algebraic proofs establish exact *dual RTS constant floors* for any quadratic score extractor: $3 c_("GNFS")(m_f^2 kappa)^(1/3)$ even for an idealized decoupled $ell_1$-norm and $5 c_("GNFS")(m_f^2 kappa)^(1/3)$ under the actual coupled $B^2 W^2$ Gram scaling. Fourth, we prove exact black-box min-entropy, composition, polynomial-width ($k_("KB") approx 2.35 b > b$), and dual Vandermonde-truncation ($m = 2$ vs. $m = 5$ full determinant / $m = 16$ row norm) barriers, plus a zero-loss constant-tuple meta-theorem. Twenty-nine finite algebraic and combinatorial results across four companion modules are formally verified in Lean 4.37.0 using only the standard library. This is an unrefereed working draft; no priority claim is made.
])

= Introduction and main results

Throughout, let $b := floor(log_2 N) + 1$ be the binary length of $N in [2^(b-1), 2^b)$, and define *all* subexponential scales uniformly in the natural logarithm $L := ln N$ (so $L = (b - O(1)) ln 2$):
$
  V_N := L^(2/3)(ln L)^(1/3), quad
  H_N := L^(1/3)(ln L)^(2/3), quad
  S_N := L^(2/3)(ln L)^(1/6), quad
  L_(x)[alpha, c] := exp((c + o(1))(ln x)^alpha (ln ln x)^(1 - alpha)).
$
Recent developments in late 2026 have reshaped the subexponential landscape of classical integer factorization. On the *randomized* (Las Vegas) worst-case front, Cogentic [7] announced unconditional $L_(N)[1/3, 105]$ expected time and $L_(N)[1/3, 40]$ workspace, subsequently sharpened to $L_(N)[1/3, 14.1]$ unconditionally by Brox [8] (`KeyBreak` route) and to the exact heuristic General Number Field Sieve constant $c_("GNFS") := (64/9)^(1/3) approx 1.923$ [16] in Lean 4.36.0 under RH and Dirichlet-GRH by Brown (`OneNorm`) [9]. On the *deterministic* worst-case front (for every composite $N$), Preprint V [2] combined Preprint I [1] with Shunia's exact counting-network contraction [10] (building on [17–19]) and effective Siegel-zero band-phase suppression to obtain simultaneous unconditional effective bounds $T(N) ≤ exp(O(S_N))$ and $S(N) ≤ L_(N)[1/3, O(1)]$.

In the intermediate *deterministic average-case* regime, `gldanoob/int-fac` [6] applied the Guruswami–Umans–Vadhan (GUV) extractor [3] to Cogentic's two-field nonnegative score to obtain deterministic $L_(X)[1/3, O(1)]$ arithmetic-mean time on $[2^(b-1), 2^b)$ (covering all but $exp(O(V_X))$ inputs, with an $L_(N)[2/3, O(1)]$ worst-case fallback). That construction, however, leaves four fundamental gaps: (i) it relies on *Dirichlet-GRH* both for the two-field moment estimates and for final splitting; (ii) it proves *no* $L_(N)[1/3]$ worst-case workspace bound; (iii) GUV's sublinear-rate seed factor $C_("GUV")$ inflates the exponent constant; and (iv) it leaves open both the exact hierarchy of guarantees beyond the arithmetic mean and the precise information-theoretic constant floors and width walls of black-box extraction.

The present paper resolves all four gaps and completes the trilogy *Preprint I* ($L_(N)[2/3]$) $->$ *Preprint V* ($exp(O(S_N))$) $->$ *Preprint VIII* ($L_(N)[1/3]$ beyond the arithmetic mean).

== Statement of main theorems

*Theorem 1 (Truncated factorial saturation, Minkowski ideal-basis splitting, and Heath-Brown bound — no GRH, all $C > 0$).* _Fix any constant $C > 0$, any $epsilon in (0, 1/10)$, any $beta_0 > 0$, and tolerances $eta, theta > 0$ (e.g., $eta = 0.005, theta = 0.01$). Set $Q_0 := exp(C V_N)$, $m := ceil(C V_N / (ln 2))$, $Z := exp(beta_0 H_N)$, $J_0 := ceil(C V_N / (beta_0 H_N))$, and the dynamically scaled Heath-Brown prime band_
$
  gamma_C := min(1, 2 sqrt(C), beta_0) > 0, quad W_("HB") := exp(gamma_C H_N).
$
_Let `TruncSplit(M, V_0; C)` be the deterministic splitting algorithm obtained from Preprint I [1, Section 11] by: (i) replacing the global bit length $b$ in the character-sum parameters by $m$ (keeping $b$ in the $2$-adic exponentiation chain), (ii) tightening both the rational integer test bound ($1 ≤ a ≤ H^10$) and the algebraic integer search box ($(a + b s_i s_j)/2$ with $|a|, |b| ≤ H^10$) to $2 H_m^4$, (iii) setting_
$
  k_m := ceil(sqrt(((1 - theta)/(1 - eta^2)) m log_2(2 m))), quad
  alpha_Y = 1 + eta, quad alpha_D = 4 + 4 eta, \
  alpha_H = 4 + 5 eta, quad
  alpha_T = (2/(1 - 2 theta))(alpha_D + 5 alpha_H + alpha_Y + 1),
$
_and (iv) prepending $g_0 := gcd(a^(M V_0) - 1, M)$ to every tested unit $a$ (and running the $2$-adic chain on all primes $t in (W_("HB")/2, W_("HB")]$ whenever $g_0 = 1$ occurs). Then unconditionally, completely effectively, and with no GRH:_
+ _Given $E$ with $t^E equiv 1 mod M$ for all primes $t ≤ Z$ and $bit(E) ≤ exp(c_E H_N)$, the truncated factorial multiple $V_0 := (D_0)! E$ ($D_0 = 2(2 C_0 J_0)^(J_0)$) has bit length $bit(V_0) ≤ L_(N)[1/3, max(2 C/(3 beta_0), c_E)]$ and satisfies $p - 1 ∣ V_0$ for every prime $p ∣ M$ with $p ≤ Q_0$._
+ _As $eta, theta -> 0$, $alpha_T -> 52$ ($alpha_T = 53.37$ at $eta = 0.005, theta = 0.01$, yielding $43.36 sqrt(C)$ versus Preprint I's $8.16 dot 10^7 sqrt(C)$ — a $1.88 dot 10^6$-fold reduction). Charging the full modular-exponentiation cost $bit(V_0) dot J_m^2 H_m^8$ across all tested elements, `TruncSplit(M, V_0; C)` runs in deterministic bit time_
  $
    T_("split")(M) ≤ L_(N)[1/3, max(43.36 sqrt(C), max((2 C)/(3 beta_0), c_E) + 27.79 sqrt(C))]
  $
  _and workspace $O(bit(V_0) + b) ≤ L_(N)[1/3, max(2 C/(3 beta_0), c_E)]$._
+ _For all $L ≥ L_(0)(epsilon, C)$ (effective), $W_("HB") ≤ min(H_m^4, Z)$ and $W_("HB") ≪ T_m$. If `TruncSplit(M, V_0; C)` fails on $M$, then there exists an odd squarefree conductor $Q ∣ M$ ($Q = p$ or $Q = p q$) satisfying $Q > Q_0$ and $(p / Q) = +1$ for every odd prime $p in (W_("HB")/2, W_("HB")]$._
+ _By Heath-Brown's 1995 quadratic large sieve [4, Theorem 1], the set $cal(E)_("split")(b; C)$ of $b$-bit integers $N in [2^(b-1), 2^b)$ failing `TruncSplit` at any recursion node $M ∣ N$ obeys_
  $
    |cal(E)_("split")(b; C)| scripts(≪)_(epsilon, C, "eff") 2^b exp(-(1 - 3 epsilon) C V_(2^b)), quad
    |cal(E)_("split")(b; C) ∩ cal(R)_(eta)(b)| scripts(≪)_(epsilon, C, "eff") 2^((1 - (1 - 3 epsilon) eta) b),
  $
  _where $cal(R)_(eta)(b)$ denotes $b$-bit integers with all prime factors $≥ 2^(eta b)$ (giving relative exception fraction $scripts(≪)_(epsilon, C, "eff") b^2 2^(-(1 - 3 epsilon) eta b) ≪ 2^(-(1 - 4 epsilon) eta b)$ on balanced semiprimes). Moreover, on every short interval $I = [X, X + Delta] subset.eq [2^(b-1), 2^b)$ with $Delta ≥ 2^(delta b)$ ($delta in (0, 1)$ fixed; taking $epsilon_0 := min(1/10, delta/6)$),_
  $
    (|cal(E)_("split")(b; C) ∩ I|) / Delta scripts(≪)_(delta, C, "eff") exp(-(1 - 3 epsilon_0) C V_X) + 2^(-(delta/2) b).
  $

*Theorem 2 (Unconditional effective deterministic $L_(N)[1/3]$ factorization with $L_(N)[1/3]$ space and adversarial batches).* _No Generalized Riemann Hypothesis and no Siegel theorem are assumed; all implied constants and onsets are effective._
+ *(Standalone version — classical inputs only: Preprint I [1], Preprint V Corollary 1.2 [2], Khale [11], Page/Davenport [12], Harcos [13], AKS [14], Heath-Brown [4], and GUV [3]).* _For every fixed $r ≥ 1$ and $C > (40/39)(r C_("fall") + 2)$, a uniform deterministic multitape Turing machine completely factors every $N ≥ 2$ with simultaneous worst-case workspace $S(N) ≤ L_(N)[1/3, O(1)]$ on every input, worst-case fallback time $L_(N)[2/3, O(1)]$, and fast-path time $L_(N)[1/3, O(sqrt(C) + C_("fast"))]$ on all but $≪ 2^b exp(-(39/40) C V_(2^b))$ inputs in $[2^(b-1), 2^b)$, on all but $≪ 2^((1 - 0.975 eta) b)$ rough integers in $cal(R)_(eta)(b)$, and on every short interval $[X, X + X^delta]$ ($delta > 0$), with $r$-th arithmetic moment $(|I|^(-1) sum_(N in I) T(N)^r)^(1/r) ≤ L_(X)[1/3, O(sqrt(C) + C_("fast"))]$. The fast path never evaluates the real potential $tilde(Psi)$ or the normalizers $delta_(i a)$._
+ *(Shunia-cancellation version — additionally assuming the external counting-network premise of Preprint V Theorem 1 [2], i.e., Shunia [10, Theorem 2.1] via [17–19], still with no GRH).* _Interleaving instead with Preprint V's worst-case fallback $exp(C_("Sh") S_N)$ ($S_N = o(V_N)$) lowers worst-case time on every input to $exp(O(S_N))$ while allowing arbitrarily small fixed $C > 0$ in Theorem 1 — driving both $43.36 sqrt(C) -> 0^+$ and $27.79 sqrt(C) -> 0^+$ in every fixed $r$-th moment, so the splitting stage adds zero asymptotic overhead above $c_E$._
+ *(Adversarial worst-case batch — zero distributional assumptions).* _A single deterministic preprocessing pass per bit length $b$ in time $exp(O(V_(2^b)))$ produces an $O(V_(2^b))$-bit universal master $x_b^star$ that, for *every* adversarial input $N in [2^(b-1), 2^b)$ with zero exceptions: (i) computes $E$ and $V_0$ in worst-case time and workspace $L_(N)[1/3, O(1)]$ (sufficient for complete $L_(N)[1/3, O(1)]$ factorization under Dirichlet-GRH); and (ii) running the update loop up to $Z' := exp(sqrt(L ln L)) = L_(N)[1/2, 1] ≪ M^(1/8)$ using the same universal master $x_b^star$ produces a full common multiple $V'$ ($p - 1 ∣ V'$ for all $p ∣ N$) and completes unconditional zero-exception factorization of every adversarial $N$ in worst-case time and space $L_(N)[1/2, O(1)]$._

*Theorem 3 (Xun–Zuckerman seed optimality and exact dual RTS constant floors for quadratic scores).*
+ *(Seed-optimal extraction on $r$-th moments via Xun–Zuckerman).* _For any score expansion $P(u) = sum_j c_j F_(j)(u)$ over a predicate family $|cal(F)_b| ≤ exp(C_1 V_N)$ with $sum_j |c_j| ≤ exp(C_2 H_N)$, trading sublinear min-entropy $K_b = O(V_N)$ for constant entropy rate $K_b = (1 - eta_("XZ")) b$ (choosing $eta_("XZ") > 0$ with $C_("XZ") eta_("XZ") < 1$) and applying the explicit averaging sampler of Xun and Zuckerman [5, Theorem 1] reduces GUV's unquantified sample count $exp(C_("GUV") C_2 H_N)$ to the Radhakrishnan–Ta-Shma-optimal_
  $
    t_("XZ") = exp((2 + 2 alpha) C_2 H_N + O_(alpha)(ln L)) quad (forall alpha > 0),
  $
  _covering all fixed $r$-th moments on $[2^(b-1), 2^b)$ (since the exception remainder $2^(-eta_("XZ") b + O_(r)(V_N)) -> 0$ vanishes exponentially), whereas Goldreich–Wigderson Ramanujan walks [15] blow up to $exp(Theta(V_N))$ at $Delta = Theta(V_N)$ and two-field matrix pooling is algebraically obstructed. (By contrast, short intervals $[X, X + X^delta]$ for arbitrary $delta > 0$ and the sharp RSA exception exponent in Theorem 2(a) require GUV's $exp(O(V_N))$ exception set rather than Xun–Zuckerman's $2^((1 - eta_("XZ")) b)$.)_
+ *(Exact dual RTS constant floors).* _Consider any $m_f$-field ($m_f in {1, 2}$) quadratic score with shift-height ratio $kappa ≥ 1$, factor base $B = exp(beta_0 H_N)$, mark range $A = exp(alpha_0 H_N)$, Dickman smoothness rate $gamma_("sm") = (kappa/delta_0 + delta_0 alpha_0)/(3 beta_0)$, mark supply $alpha_0 ≥ beta_0 + m_f gamma_("sm")$, and any black-box extractor respecting the RTS bound $d ≥ 2 log_2(1/epsilon) - O(1)$ [20]. For every feasible $(delta_0, beta_0, alpha_0) in RR_(>0)^3$:_
  - *(Decoupled floor).* _Even under the idealized lower bound $C_2 ≥ max(2 beta_0, 2 m_f gamma_("sm"))$ and $tilde(O)(A + B)$ per-seed cost,_
    $
      2 max(2 beta_0, 2 m_f gamma_("sm")) + alpha_0 ≥ (192 m_f^2 kappa)^(1/3) = 3 c_("GNFS") (m_f^2 kappa)^(1/3)
      = cases(5.7690 kappa^(1/3) quad & (m_f = 1), 9.1577 kappa^(1/3) quad & (m_f = 2).)
    $
  - *(Coupled Gram floor).* _In Preprint I / V's actual raw Gram score $Q_("Gram")^("raw")$, the $R$-scaling of $Z_(l; R, z) = (R/A) sum_(a ≡ z mod R) l(a/A) W_a$, the cross-term $-2 c Z_(l; R, z) Z_0 / R$, and the uncollapsed $c^2 Z_0^2 bold(1)_(cal(B)_(j k)^("raw")) / R$ term all preserve the coupled $ell_1$-norm $C_2 ≥ 2 beta_0 + 2 m_f gamma_("sm")$, which raises the hard RTS floor by an exact factor of $5/3$ to_
    $
      2(2 beta_0 + 2 m_f gamma_("sm")) + alpha_0 ≥ (8000/9 m_f^2 kappa)^(1/3) = 5 c_("GNFS") (m_f^2 kappa)^(1/3)
      = cases(9.6150 kappa^(1/3) quad & (m_f = 1), 15.2629 kappa^(1/3) quad & (m_f = 2).)
    $
  _In both cases equality holds uniquely at $beta_0 = m_f gamma_("sm")$, $alpha_0 = 2 beta_0$, and $delta_0 = sqrt(kappa / alpha_0)$. (Remark: Preprint I's current unconditional analytic schedule additionally requires $b/K ≫ 1$ and $kappa ≥ 8$ to control deletion and large-conductor errors, so its explicit constant lies strictly above these floors; the floors delimit what *any* future retuning of quadratic score extraction can possibly reach.)_

*Theorem 4 (Black-box min-entropy wall, polynomial-width wall, dual Vandermonde dichotomy, and constant-tuple meta-theorem).*
+ *(Min-entropy & composition wall).* _Every black-box $(K_b, epsilon)$-extractor $E : {0, 1}^b × {0, 1}^(d_b) -> {0, 1}^(k_b)$ obeys $K_b ≥ k_b - d_b - log_2(1/(1 - epsilon))$. Consequently, in the universal black-box extractor model on any two-field search space ($k_b = Theta(V_N)$, $d_b = O(H_N)$), no oblivious sampler can certify coverage of arbitrary dense witness sets with fewer than $exp(Omega(V_N))$ bad inputs; composing $E$ with $T = L_(N)[1/3]$ derived masters $h_(1)(N), dots.c, h_(T)(N)$ (including $N + j$ and expander walks) preserves this bound verbatim. Overcoming this wall requires abandoning universal black-box extraction and exploiting non-generic number-theoretic structure of $N$._
+ *(Polynomial-width wall & dual Vandermonde dichotomy).* _In `KeyBreak U14.1` [8] (and `OneNorm` [9]), a single random degree-$d$ polynomial $F = F_0 + 2(w hat(F) + G R_(bold(c)))$ has exact asymptotic width $k_("KB") / b = 46523/19800 + o(1) approx 2.3496 > 2$ (two independent degree-$d$ polynomials require $4.6993 b > 4 b$ bits), making direct single-input extraction from $b$ bits impossible (minimum tuple size $r ≥ 3$, two-polynomial pair $r ≥ 5$). Truncating $R_(bold(c))$ to $m = 2$ homogeneous coordinates gives $O(V_N)$-bit width and preserves the $2 V_0^2 / H = M^(-2.0152) ≪ Y_1^(-2)$ pair-decoupling error, whereas full $m × m$ Vandermonde determinants ($V_0^(m(m-1))$) exceed $H$ already at $m = 5$ and even the single-row norm scale ($V_0^(m-1)$) exceeds $H$ at $m = 16$._
+ *(Constant-tuple meta-theorem, zero constant loss).* _Let $cal(A)$ be a self-certifying (Las Vegas) $L_(N)[1/3, c_(cal(A))]$ procedure whose node witnesses have width $≤ gamma b$, constant success probability $p_0 > 0$, deterministic verification within $L_(N)[1/3, c_(cal(A))]$, and an input-independent family $cal(G)_b$ of at most $2^(beta b)$ node predicates across all $b$-bit inputs. Setting $r_0 := ceil(gamma + C_("XZ")(beta + 1/2)) + 1 = O(1)$ (accounting for $b - 1$ random bits per integer in $[2^(b-1), 2^b)$), Xun–Zuckerman derandomizes $cal(A)$ on all but a $2^(-b/2)$ fraction of $r_0$-tuples $(N_1, dots.c, N_(r_0)) in [2^(b-1), 2^b)^(r_0)$ using only $t_("XZ") = O_(alpha)(b^(1 + alpha)) = pp(b)$ samples — incurring zero additive loss in $c_(cal(A))$._

= Truncated factorial saturation and Minkowski ideal-basis splitting (Theorem 1)

Removing Dirichlet-GRH from `int-fac`'s deterministic $L_(X)[1/3]$ framework encounters *two* obstacles beyond the two-field score itself. First, Preprint I [1, Section 2] builds $V = D! E$ by trial-dividing primes up to $Z = floor(M^(1/8)) = L_(N)[2/3]$, which would destroy the $L_(N)[1/3]$ fast path. Second, even given a short common multiple $V$, Preprint I's unconditional supplied-order splitter [1, Section 11] takes time $L_(M)[1/2, O(1)]$. We solve both obstacles for *every* fixed $C > 0$ by truncating at $Q_0 := exp(C V_N)$ and scaling the Heath-Brown sub-band dynamically with $sqrt(C)$.

== Truncated factorial saturation and the $2$-adic dichotomy

Set $Z := exp(beta_0 H_N) = L_(N)[1/3, beta_0]$ ($beta_0 > 0$). Trial division up to $Z$ takes time $tilde(O)(Z) = L_(N)[1/3, beta_0]$ and $O(b)$ space. Preprint I's sequential update rule over primes $t ≤ Z$ performs at most $(ln N)/(2 ln Z) = O(L^(2/3)) = pp(L)$ updates [1, Section 2], yielding $E$ with $bit(E) ≤ exp(c_E H_N)$ and $t^E equiv 1 mod M$ for all primes $t ≤ Z$. Set
$
  J_0 := ceil((C V_N)/(beta_0 H_N)) = Theta((C/beta_0)(L/(ln L))^(1/3)), quad
  C_0 := max_(8 ≤ v ≤ Z, v = 2^i) ceil(v/t(v)) = O(H_N), \
  D_0 := 2(2 C_0 J_0)^(J_0), quad
  V_0 := (D_0)! E.
$
Because $Z^(J_0) ≥ Q_0$, every prime $p ∣ M$ with $p ≤ Q_0$ obeys $p ≤ Z^j$ for some $j ≤ J_0$, so Preprint I [1, Section 2] gives $p - 1 ∣ (D_0)! E = V_0$. Since $ln(2 C_0 J_0) = (2/3) ln L + O(ln ln L)$, we get $ln D_0 = ((2 C)/(3 beta_0) + o(1)) H_N$ and $bit(V_0) = O(D_0 ln D_0 + bit(E)) ≤ L_(N)[1/3, max(2 C/(3 beta_0), c_E)]$.

Before running the $2$-adic chain (S1) on any tested unit $a$, `TruncSplit` computes $g_0 := gcd(a^(M V_0) - 1, M)$, returning any proper divisor $1 < g_0 < M$ immediately. To analyze a complete failure of `TruncSplit` uniformly across both $g_0 = M$ and $g_0 = 1$, write $V_0 = 2^s R_0$ ($R_0$ odd) and $s_("max") := max_(p ∣ M) nu_(2)(p - 1)$:
+ *Case $s < s_("max")$ (applies regardless of whether $g_0 = 1$ or $g_0 = M$):* Pick any prime $p ∣ M$ with $nu_(2)(p - 1) = s_("max")$ and set $Q := p$. Necessarily $p > Q_0$ (for if $p ≤ Q_0$, then $p - 1 ∣ V_0$ would force $s_("max") ≤ s$, a contradiction). For every odd prime $t in (W_("HB")/2, W_("HB")] subset.eq [2, Z]$, we have $t^(V_0) equiv 1 mod p$ (as $t^E equiv 1 mod M$ and $E ∣ V_0$), so $d = ord_(p)(t)$ divides both $V_0 = 2^s R_0$ and $p - 1 = 2^(s_("max")) u$ ($u$ odd), hence $d ∣ 2^(s_("max") - 1) u = (p - 1)/2$. Thus $(t / p) = +1$ holds *automatically* for every $t in (W_("HB")/2, W_("HB")]$ with conductor $Q = p > Q_0$.
+ *Case $s ≥ s_("max")$:* Then $2^(nu_(2)(p - 1)) ∣ V_0$ for every $p ∣ M$, so the #box[$2$-adic] chain (S1) has full #box[$2$-adic] depth $≥ s_("max")$ on every unit $a$ satisfying $a^(M V_0) equiv 1 mod M$.
  - If $g_0 = M$ for every tested unit $a$, then $a^(M V_0) equiv 1 mod M$ throughout the entire search, so Preprint I, Section 11 runs verbatim and rules out every separating conductor $Q ≤ Q_0$ by Section 2.2 below, forcing $Q > Q_0$ and $(t / Q) = +1$ on $(W_("HB")/2, W_("HB")]$.
  - If $g_0 = 1$ occurs for any tested unit $a$, then $p ∤ (a^(M V_0) - 1)$ for every prime $p ∣ M$, which deterministically proves $p > Q_0$ for *every* prime $p ∣ M$. Running the #box[$2$-adic] chain (S1) on all odd primes $t in (W_("HB")/2, W_("HB")] subset.eq [2, Z]$ (where $t^(M V_0) equiv 1 mod M$ holds unconditionally) then forces identical #box[$2$-adic] order valuations across all $p ∣ M$, yielding $(t / Q) = +1$ for the separating conductor $Q in {p, p q}$ with $Q > Q_0$.

== Minkowski-reduced ideal-basis Poisson summation and exact cost

Three refinements in the analysis — together with tightening *both* the rational integer test bound ($1 ≤ a ≤ H^10$) and the algebraic search box ($|a|, |b| ≤ H^10$) to $2 H_m^4$, which still contains every required rational integer up to $max(H_m^2, O(D^2), W_("HB")) ≤ 2 H_m^4$ and every algebraic integer with embeddings $≤ H_m^4$ — compress Preprint I's § 11 exponent by $1.88 dot 10^6$:

+ *Direct Minkowski-reduced ideal basis ($4$ parity classes instead of $4 N_(frak(b))^2$).* In (S6) of [1, Section 11], each auxiliary ideal $frak(b) = (alpha)/frak(a)$ of $K = QQ(sqrt(d_i d_j))$ has norm $N_(frak(b)) ≤ H^2$ and covolume $N_(frak(b)) sqrt(Delta_K)$. Choose a Minkowski-reduced $ZZ$-basis $(omega_1, omega_2)$ of $frak(b)$ with embedding matrix $B_(frak(b))$ ($|det B_(frak(b))| = N_(frak(b)) sqrt(Delta_K)$). Enforcing oddness of $upright(N)(alpha)/N_(frak(b))$ requires only $4$ parity classes $alpha = h + 2 B_(frak(b)) j$ ($j in ZZ^2$). Changing variables to $z = sigma(alpha)/sqrt(N_(frak(b)) X) in RR^2$ cancels $N_(frak(b))$ identically from both the Jacobian and the dual lattice spacing:
  $
    hat(F)(xi) = (N_(frak(b)) X)/(4 N_(frak(b)) sqrt(Delta_K)) integral_(RR^2) W(|z_1 z_2|) G(z/(H sqrt(|z_1 z_2|))) e^(-2 pi i eta dot.op z) dif z_1 dif z_2,
    quad eta := (sqrt(N_(frak(b)) X))/2 B_(frak(b))^(-top) xi.
  $
  For frequencies $xi = l/Q$ on the Gauss-sum hyperplane mod $Q$, $B_(frak(b))^(-top) l$ lies in the fractional ideal $overline(frak(q)) frak(b)^(-1) frak(d)_K^(-1)$ of norm $Q/(N_(frak(b)) Delta_K)$, so the minimum dual lattice spacing satisfies $rho_eta ≥ (1/sqrt(2)) sqrt(X / (Q Delta_K)) > (1/2) sqrt(X / (Q Delta_K))$ (independent of $N_(frak(b))$).
+ *3-fold integration by parts in $RR^2$.* On the support $|z_1 z_2| in [1/2, 3]$ and $|z| ≪ H$, the support area is $O(ln H) ≪ H^2$ and every $z$-derivative costs $O(H)$ (independent of $N_(frak(b))$ and $D$). Since $sum_(l in ZZ^2) (1 + |l|)^(-3) < infinity$ converges in two dimensions, 3-fold integration by parts gives $|hat(F)(xi)| ≪ (X H^5 / sqrt(Delta_K))(1 + |eta|)^(-3)$. Summing over the dual lattice with $O(1 + rho_eta^(-2)) = O(1 + Q Delta_K / X) = O(Q Delta_K / X)$ (since $X ≤ Q ≤ Q Delta_K$), multiplying by $Q^(-1/2)$, the $O(H^2 ln H)$ outer ideals $frak(b)$, and the prefactor $sqrt(Delta_K)/H^2$ yields
  $
    "Poisson error" ≪ (sqrt(Delta_K))/H^2 dot (H^2 ln H) dot (X H^5)/sqrt(Delta_K) dot 1/sqrt(Q) dot (Q Delta_K)/X = sqrt(Q) dot Delta_K dot H^5 ln H ≤ 4 sqrt(Q) D H^5 ln H.
  $
+ *Tight exponent linear program (including the $+alpha_Y$ floor margin).* Choose $alpha_Y = 1 + eta$, $alpha_D = 4 alpha_Y$ ($Delta_K ≤ 4 Y^4$), and $alpha_H = alpha_D + eta$: in (S5), cell diameter $O(sqrt(D)/H) ≪ J^(-1)$ needs $alpha_H > alpha_D/2 + 1$; in (S2), Minkowski on $QQ(sqrt(x), sqrt(y))$ (determinant $16 x y ≤ 16 D^2$) yields relative norms $O(D sqrt(r)) ≤ H sqrt(r)$ ($alpha_H > alpha_D$) and rational cofactor $O(D^2) ≤ H^4$ ($alpha_H > alpha_D/2$). Choosing $u = floor((1 - theta)(ln Q)/(ln Y_m))$ gives $Y_m^u > Q^(1 - theta) Y_m^(-1)$, hence lower dyadic endpoint $X ≥ Q^(1 - theta) Y_m^(-1) dot 2^(-u)$. Taking $gamma = 1 - eta$ requires $k_m > sqrt(((1 - theta)/(1 - eta^2)) m log_2(2 m))$, and requiring $sqrt(Q) D H^5 ≪ Q^(1 - theta) Y_m^(-1) J_m^(-gamma)$ forces
  $
    alpha_T = (2/(1 - 2 theta))(alpha_D + 5 alpha_H + alpha_Y + 1) -> 52 quad (alpha_T = 53.37 " at " eta = 0.005, theta = 0.01).
  $
  Since $k_m ln 2 = (sqrt(((1 - theta)/(1 - eta^2)) (2/3) C) + o(1)) H_N$, trial division up to $T_m = J_m^(alpha_T)$ costs $L_(N)[1/3, 43.36 sqrt(C)]$ (limit $52 sqrt(2/3) sqrt(C) approx 42.46 sqrt(C)$), while the $O(J_m^2 H_m^8) = O(J_m^(34.2))$ tested elements (both rational integers $≤ 2 H_m^4$ and algebraic pairs $|a|, |b| ≤ 2 H_m^4$) with modular exponentiation by $M V_0$ cost $bit(V_0) dot J_m^2 H_m^8 = L_(N)[1/3, max(2 C/(3 beta_0), c_E) + 27.79 sqrt(C)]$ (since $34.20 dot 0.812414 = 27.7846 < 27.79$). Taking the maximum yields Theorem 1(2).

== Dyadic Heath-Brown large sieve above $Q_0$ for all $C > 0$

*Proof of Theorem 1(3)–(4).* Because $gamma_C = min(1, 2 sqrt(C), beta_0)$ satisfies $gamma_C ≤ 2 sqrt(C) < 13.08 sqrt(C) ≈ (ln H_m^4)/H_N$, $gamma_C < 43.36 sqrt(C) ≈ (ln T_m)/H_N$, and $gamma_C ≤ beta_0$, we have $W_("HB") = exp(gamma_C H_N) ≤ min(H_m^4, Z)$ and $W_("HB") ≪ T_m$ for *every* fixed $C > 0$ and all $L ≥ L_(0)(epsilon, C)$. If `TruncSplit` fails, Section 2.1–2.2 yields an odd squarefree conductor $Q ∣ M$ with $Q > Q_0 = exp(C V_N)$ and $(p / Q) = +1$ for all odd primes $p in cal(P) := PP ∩ (W_("HB")/2, W_("HB")]$.

Partition $[Q_0, 2^b)$ into dyadic intervals $(Q_j, 2 Q_j]$ ($Q_j = 2^j ≥ Q_0$), and set $k_j := floor((ln Q_j)/(gamma_C H_N)) ≥ floor((C/gamma_C)(L/(ln L))^(1/3))$. Let $cal(S)_(k_j)$ be the set of products $r = p_1 dots.c p_(k_j)$ of $k_j$ distinct primes in $cal(P)$. Every $r in cal(S)_(k_j)$ is odd, squarefree, $≤ W_("HB")^(k_j) ≤ Q_j$, coprime to $Q > T_m ≫ W_("HB")$, and obeys $(r / Q) = +1$ for every bad $Q in (Q_j, 2 Q_j]$. By the effective prime number theorem and $binom(pi_0, k_j) ≥ (pi_0/k_j)^(k_j)$,
$
  ln |cal(S)_(k_j)| ≥ ln Q_j - gamma_C H_N - O(k_j ln L) ≥ (1 - epsilon) ln Q_j
$
for all $L ≥ L_(0)(epsilon, C)$ (since $(gamma_C H_N)/(ln Q_j) ≤ (gamma_C/C)((ln L)/L)^(1/3) = o_(C)(1)$ and $(k_j ln L)/(ln Q_j) ≤ (ln L)/(gamma_C H_N) = o_(C)(1)$ uniformly across all $Q_j ≥ Q_0$). Heath-Brown's unconditional effective quadratic large sieve [4, Theorem 1] yields
$
  sum_(Q in (Q_j, 2 Q_j])^(flat) |sum_(r in cal(S)_(k_j)) (r/Q)|^2 scripts(≪)_(epsilon, "eff") Q_j^(1 + 2 epsilon) |cal(S)_(k_j)|,
$
bounding the number of bad conductors on band $j$ by $B_j scripts(≪)_(epsilon, "eff") Q_j^(1 + 2 epsilon) / abs(cal(S)_(k_j)) ≤ Q_j^(3 epsilon)$. Each bad $Q in (Q_j, 2 Q_j]$ divides at most $2^b / Q_j$ integers in $[2^(b-1), 2^b)$ (and any failing node $M ∣ N$ has $Q ∣ M ==> Q ∣ N$). Summing over $Q_j ≥ Q_0$ gives $|cal(E)_("split")(b; C)| scripts(≪)_(epsilon, C, "eff") 2^b exp(-(1 - 3 epsilon) C V_(2^b))$. On $cal(R)_(eta)(b)$ every $Q ≥ 2^(eta b)$, giving $|cal(E)_("split")(b; C) ∩ cal(R)_(eta)(b)| scripts(≪)_(epsilon, C, "eff") 2^((1 - (1 - 3 epsilon) eta) b)$ (and since balanced semiprimes in $[2^(b-1), 2^b)$ have count $≍ 2^b / b^2$, the relative fraction is $≪ b^2 2^(-(1 - 3 epsilon) eta b) ≪ 2^(-(1 - 4 epsilon) eta b)$). On a short interval $I = [X, X + Delta]$ with $Delta ≥ 2^(delta b)$ ($epsilon_0 := min(1/10, delta/6)$), bad $Q_j ≤ Delta$ contribute $≤ sum (2 Delta / Q_j) Q_j^(3 epsilon_0) ≪ Delta exp(-(1 - 3 epsilon_0) C V_X)$, while all $Q_j > Delta$ contribute at most $sum B_j ≪ 2^(3 epsilon_0 b) ≤ Delta dot 2^(-(delta/2) b)$ multiples. #h(0.6em)#h(1fr)#box[$square$]

= Unconditional effective extraction of Preprint V and adversarial batches (Theorem 2)

Recall from Preprint V [2, Theorems 2–3] the box-masked quadratic Paley–Zygmund potential on the dyadically embedded four-dimensional search box $cal(B) subset.eq Omega = {0, 1}^(K_("bits")(M))$ ($K_("bits")(M) = O(V_N)$, density $alpha_(cal(B)) in (1/16, 1]$):
$
  tilde(Psi)_(M, t)(s) := bold(1)_(s in cal(B))(s) dot (Z_(0)(s) - (Z_(0)(s))^2/16 - 1/2 - 8 Q_("err")(s)),
  quad Q_("err") = Q_("mass") + Q_("Gram")^("raw") + Q_("del")^("pure").
$
By Preprint V, Theorem 2 (effective Siegel-zero band-phase suppression) and Proposition 3.2, every admissible child modulus $M < 2^b$ and base $t ≤ Z$ obeys $bb(E)_(s in Omega)[tilde(Psi)_(M, t)(s)] > 1/80$ unconditionally and effectively (no GRH, no Siegel theorem), while pointwise $tilde(Psi)_(M, t)(s) > 0$ certifies $s in cal(B)$, $1/2 < Z_(0)(s) < 16$, and $Q_("err")(s) < 1/2$ — which deterministically implies every hypothesis of Preprint I's Lemma 6 and Lemma 3 (extracting a verified short exponent $E_t$ with $t^(E_t) equiv 1 mod M$). Since $max_(z ≥ 0)(z - z^2/16) = 4$ and $Q_("err") ≥ 0$, we have $tilde(Psi)_(M, t)(s) ≤ 7/2$ pointwise, so reverse Markov gives $Pr_(s in Omega)[tilde(Psi)_(M, t)(s) > 0] ≥ (1/80)/(7/2) = 1/280$.

*Lemma 3.1 (Bounded-slot test family and $ell_1$-bound for Preprint V).* _Fix a computable monotone upper envelope $k_b = O(V_(2^b))$ for $K_("bits")(M)$ over $M < 2^b$. Every potential $tilde(Psi)_(M, t)$ expands as $sum_(j in J_0) c_j F_(j)(u)$ with all Boolean predicates $F_j : {0, 1}^(k_b) -> {0, 1}$ belonging to a single input-independent family $cal(F)_b^("V")$ satisfying $|cal(F)_b^("V")| ≤ exp(C_1 V_(2^b))$ and $sum_(j in J_0) |c_j| ≤ exp(C_2 H_(2^b))$._

*Proof.* Every term of $tilde(Psi)_(M, t)$ is determined by a bounded constant number ($≤ 14$) of integer slots of bit length $O(V_(2^b))$: the four box bounds $(U_1, V_1, U_2, V_2)$, at most two marks $(a_1, a_2)$, the base polynomial values $g_(i)(a)$ of Preprint I Section 3 together with $(c, m)$, the smoothness cutoff $B$, and at most two prime-root congruences $(r, z)$ in $Q_("mass")$, $Q_("Gram")^("raw")$, and $Q_("del")^("pure")$. Thus $|cal(F)_b^("V")| ≤ exp(C_1 V_(2^b))$. The total number of terms is $pp(A, B, d) = exp(O(H_(2^b)))$ and each reciprocal weight is $≤ (delta_1 delta_2 psi(Y_1) psi(Y_2))^(-2) pp(B, d) = exp(O(H_(2^b)))$, giving $sum |c_j| ≤ exp(C_2 H_(2^b))$. #h(0.6em)#h(1fr)#box[$square$]

*Proof of Theorem 2.*
+ *(Standalone fast path, zero evaluation of $tilde(Psi)$ or $delta_(i a)$, and $L_(N)[1/3]$ space).* Choose $beta_0 := max(1, sqrt((2 C)/3))$ in Theorem 1 so that both trial division up to $Z = exp(beta_0 H_N)$ and the factorial exponent $(2 C)/(3 beta_0) ≤ sqrt((2 C)/3)$ scale as $O(sqrt(C))$ (yielding fast-path time $L_(N)[1/3, O(sqrt(C) + C_("fast"))]$). Apply the explicit $(K_b, epsilon_b)$-extractor of GUV [3, Theorem 1.5] with $K_b = 2 k_b = O(V_(2^b))$ and $2 epsilon_b e^(C_2 H_(2^b)) ≤ 1/160$ ($t = 2^(d_b) = exp(O(H_(2^b)))$ seeds). Outside an exception set $cal(E)_("ext")(b)$ of size $≤ 2^(K_b + 1) |cal(F)_b^("V")| = exp(O(V_(2^b)))$, keeping the original $b$-bit master $x = N$ across all $≤ 2 b$ depth-first recursion nodes guarantees $t^(-1) sum_s tilde(Psi)_(M, t)(u_s) ≥ 1/80 - 1/160 = 1/160 > 0$ for every child $M ∣ N$ and base $t ≤ Z$, hence at least one certifying seed $s^star$. *Crucially, the fast-path machine never evaluates $tilde(Psi)$, $psi(y)$, or the normalizers $delta_(i a)$:* streaming the seeds $s in {0, 1}^(d_b)$ sequentially (storing no seed list), it decodes $u_s = E_(b)(x, s)$ into a box tuple, runs Preprint I's exact Lemma 3 extraction directly in $L_(N)[1/3, O(1)]$ time and space, and checks $t^(E_t) equiv 1 mod M$ by modular powering. Combining `TruncSplit(M, V_0; C)` (Theorem 1) with AKS [14] completes factorization outside $cal(E)(b; C) = cal(E)_("ext")(b) ∪ cal(E)_("split")(b; C)$ of size $≪ 2^b exp(-(39/40) C V_(2^b))$ (and analogously on $cal(R)_(eta)(b)$ and every short interval $[X, X + X^delta]$, because $|cal(E)_("ext")(b)| = exp(O(V_(2^b))) ≪ 2^((delta/2) b)$). Interleaving step-by-step with Preprint V Corollary 1.2 [2] (worst-case time $exp(C_("fall") V_N)$, space $L_(N)[1/3, O(1)]$) enforces $S(N) ≤ L_(N)[1/3, O(1)]$ on *every* $N$ and crushes the exception contribution in the $r$-th moment whenever $(39/40) C > r C_("fall") + 2$.
+ *(Shunia cancellation).* Assuming additionally Preprint V Theorem 1 [2] (which invokes Shunia [10, Theorem 2.1] via [17–19] with no GRH), interleaving with that fallback ($exp(C_("Sh") S_N)$) lowers worst-case time on every $N$ to $exp(O(S_N))$. For *any* arbitrarily small fixed $C > 0$ and any fixed $r ≥ 1$,
  $
    exp(r C_("Sh") S_N - 0.975 C V_N) = exp(-L^(2/3)(ln L)^(1/6)(0.975 C (ln L)^(1/6) - r C_("Sh"))) -> 0
  $
  as $L -> infinity$. Choosing $C = (epsilon / 44)^2$ in Theorem 1 (valid for all $C > 0$ thanks to the dynamically scaled band $W_("HB")$) forces $43.36 sqrt(C) < epsilon$, $27.79 sqrt(C) < epsilon$, and $2 C/(3 beta_0) < epsilon$, so `TruncSplit` adds zero asymptotic exponent overhead above $c_E$.
+ *(Adversarial worst-case batch).* Shortening the GUV master length to $L_("univ") = K_b + ceil(C_1 V_(2^b) / (ln 2)) + 3 = O(V_(2^b))$ ensures that bad masters occupy strictly less than half of ${0, 1}^(L_("univ"))$. Deterministic search over $x in {0, 1}^(L_("univ"))$ and the computable superset of $cal(F)_b^("V")$ finds a universal good master $x_b^star$ in time $exp(O(V_(2^b)))$ once per bit length $b$. For *every* adversarial $N in [2^(b-1), 2^b)$: (i) running the base pass up to $Z = exp(beta_0 H_N)$ with $x_b^star$ produces $E$ and $V_0$ in worst-case time and space $L_(N)[1/3, O(1)]$ (yielding complete $L_(N)[1/3, O(1)]$ factorization under Dirichlet-GRH); and (ii) running the base pass up to $Z' := exp(sqrt(L ln L)) = L_(N)[1/2, 1] ≪ M^(1/8)$ (which lies well inside Preprint I Proposition 2's admissible base range $t ≤ floor(M^(1/8))$) uses at most $O(sqrt(L/(ln L)))$ calls to $x_b^star$ (each costing $L_(N)[1/3, O(1)]$) to produce $E'$ and $V' = D'! E'$ with $bit(V') = L_(N)[1/2, O(1)]$ and $p - 1 ∣ V'$ for *every* prime $p ∣ N$. Preprint I's full Section 11 splitting lemma on $(M, V')$ then splits *every* adversarial $N$ with zero exceptions in worst-case time and space $L_(N)[1/2, O(1)]$. #h(0.6em)#h(1fr)#box[$square$]

= Xun–Zuckerman seed optimality and exact dual RTS constant floors (Theorem 3)

== Entropy-rate trade-off: why Ramanujan walks fail and Xun–Zuckerman succeeds

To minimize the extractor seed multiplier on $r$-th moments, consider first the elementary Goldreich–Wigderson expander-walk extractor [15] on an explicit $D$-regular Ramanujan graph ($lambda ≤ 2 sqrt(D - 1)/D$) at min-entropy $K_b = b - Delta$. By $L^2$-to-$L^1$ Cauchy–Schwarz, $d_(TV)(A^t p, u) ≤ (1/2) lambda^t dot 2^(Delta/2)$, requiring seed length $d_("RW") = (2 + 4/(log_2 D - 2))(Delta/2 + log_2(1/(2 epsilon)))$. Since the union bound over $|cal(F)_b| = exp(C_1 V_N)$ forces $Delta > C_1 V_N / (ln 2) = Theta(V_N)$, the linear $Delta/2$ term blows up $2^(d_("RW")) = exp(Theta(V_N))$ back to the $2/3$ scale.

By contrast, the *near-optimal averaging sampler* of Xun and Zuckerman [5, Theorem 1] (CCC 2025) achieves logarithmic dependence on $log(1/delta)$ alongside near-optimal dependence on $1/epsilon^2$: for any $delta < epsilon$ and any constant $alpha > 0$, it uses $r_("XZ") = m + C_("XZ") log_2(1/delta)$ random bits to output $t_("XZ") = O_(alpha)(((1/epsilon^2) log(1/delta))^(1 + alpha))$ samples in ${0, 1}^m$.

*Proof of Theorem 3(a).* Choose $delta_b := 2^(-eta_("XZ") b)$ with fixed $eta_("XZ") > 0$ small enough that $C_("XZ") eta_("XZ") < 1$ (so $r_("XZ") = k_b + C_("XZ") eta_("XZ") b ≤ b - 1$ for large $b$). The number of failing inputs in $[2^(b-1), 2^b)$ is at most $2 |cal(F)_b| dot 2^((1 - eta_("XZ")) b) = 2^((1 - eta_("XZ")) b + C_1 V_N / (ln 2))$, whose contribution to any fixed $r$-th arithmetic moment is $2^(-eta_("XZ") b + O_(r)(V_N)) -> 0$ *exponentially fast in $b$*. Meanwhile, $log(1/delta_b) = eta_("XZ") b$ contributes only $O_(alpha)(ln L) = o(H_N)$ to $ln t_("XZ")$, yielding $t_("XZ") = exp((2 + 2 alpha) C_2 H_N + O_(alpha)(ln L))$ — matching the Radhakrishnan–Ta-Shma bound $2 log_2(1/epsilon)$ [20] up to $(1 + alpha)$. (Note also the *two-field matrix-pooling obstruction*: Xun–Zuckerman matrix samplers cannot average empirical Gram matrices across distinct samples $u_i ≠ u_j$ in a two-field sieve, because distinct tuples define non-isomorphic number fields whose algebraic prime ideals cannot share a factor base.) On the other hand, because Xun–Zuckerman leaves up to $2^((1 - eta_("XZ")) b + O(V_N))$ bad masters, it does not cover short intervals of length $2^(delta b)$ with $delta ≤ 1 - eta_("XZ")$ or match GUV's sharp RSA exception count; for those guarantees Theorem 2(a) uses GUV. #h(0.6em)#h(1fr)#box[$square$]

== Exact dual RTS constant floors (Theorem 3(b))

Why can *no* black-box quadratic score extractor reach $c_("GNFS") = (64/9)^(1/3) approx 1.923$ — and why does the actual coupled Gram scaling of Preprint I / V incur an additional factor of $5/3$?

First observe why $Q_("Gram")^("raw")$ retains the coupled $B^2 W^2$ $ell_1$-norm $C_2 ≥ 2 beta_0 + 2 m_f gamma_("sm")$ rather than collapsing to $max(2 beta_0, 2 m_f gamma_("sm"))$: in Preprint I [1, Section 7] and Preprint V [2, Section 4.1], the row sum is normalized by $Z_(l; R, z) = (R/A) sum_(a ≡ z mod R) l(a/A) W_a$. Expanding $(Z_(l; R, z) - c_(l; R) Z_0)^2 / R$ over distinct prime pairs $R = r_1 r_2$ ($r_1, r_2 in cal(J)$) produces: (i) in $Z_(l; R, z)^2 / R$, the factor $R^2 / R = r_1 r_2$ (rather than $1/(r_1 r_2)$), giving diagonal $a_1 = a_2$ weight $sum r_1 r_2 ≍ B^4$ and normalized mass $(B^4 / A) W^2 = exp((4 beta_0 - alpha_0 + 2 m_f gamma_("sm")) H_N)$; (ii) in the cross-term $-2 c_(l; R) Z_(l; R, z) Z_0 / R$, the $R$-factors cancel while $r_1, r_2$ remain unconstrained, leaving $|cal(J)|^2 W^2 = exp((2 beta_0 + 2 m_f gamma_("sm")) H_N)$; and (iii) in $+ c_(l; R)^2 Z_0^2 bold(1)_(cal(B)_(j k)^("raw")) / R$, no congruence binds $a$ to $z$, again giving $|cal(J)|^2 W^2 = exp((2 beta_0 + 2 m_f gamma_("sm")) H_N)$.

*Proof of Theorem 3(b) (Pure algebraic proof of both RTS floors).* Put $u := beta_0 > 0$, $v := m_f gamma_("sm") > 0$. By AM–GM, $kappa/delta_0 + delta_0 alpha_0 ≥ 2 sqrt(kappa alpha_0)$, so $u v ≥ (2/3) m_f sqrt(kappa alpha_0)$, i.e., $9 u^2 v^2 ≥ 4 m_f^2 kappa alpha_0 ≥ 4 m_f^2 kappa (u + v)$.

+ *(Decoupled floor $3 c_("GNFS")(m_f^2 kappa)^(1/3)$).* Set $B := 4 max(u, v) + u + v ≤ 4 max(u, v) + alpha_0 =: A$. Assuming by symmetry $u ≤ v$ and writing $v = u + d$ ($d ≥ 0$), we have $u + v = 2 u + d$, $B = 6 u + 5 d$, and the exact nonnegative polynomial identity
  $
    (2 u + d)(6 u + 5 d)^3 = 432 u^2 (u + d)^2 + 432 u^3 d + 1008 u^2 d^2 + 700 u d^3 + 125 d^4 ≥ 432 u^2 v^2
  $
  (whose right-hand side is manifestly $≥ 432 u^2 v^2$). Multiplying $9 u^2 v^2 ≥ 4 m_f^2 kappa (u + v)$ by $B^3$ and substituting $(u + v) B^3 ≥ 432 u^2 v^2$ yields $9 u^2 v^2 B^3 ≥ 9 u^2 v^2 dot (192 m_f^2 kappa)$, hence $A^3 ≥ B^3 ≥ 192 m_f^2 kappa = 27 (64/9) m_f^2 kappa$.
+ *(Coupled Gram floor $5 c_("GNFS")(m_f^2 kappa)^(1/3)$).* Set $s := u + v > 0$ and $A' := 4 s + alpha_0 ≥ 5 s$. By AM–GM, $4 u v ≤ s^2$, so $16 u^2 v^2 ≤ s^4$. Multiplying $4 m_f^2 kappa s ≤ 9 u^2 v^2$ by $16$ gives $64 m_f^2 kappa s ≤ 9 s^4$, hence $64 m_f^2 kappa ≤ 9 s^3$. Multiplying by $125 = 5^3$ yields
  $
    8000 m_f^2 kappa ≤ 9 (5 s)^3 ≤ 9 (4 s + alpha_0)^3,
  $
  i.e., $2(2 u + 2 v) + alpha_0 ≥ (8000/9 m_f^2 kappa)^(1/3) = 5 c_("GNFS")(m_f^2 kappa)^(1/3)$. Equality in both floors holds uniquely when $u = v$, $alpha_0 = u + v$, and AM–GM is tight. #h(0.6em)#h(1fr)#box[$square$]

*Analytic scope note.* Note that Preprint I's Lemma 3 solves an exact integer/real-logarithm linear system (costing $tilde(O)(B^3)$ bit operations rather than $FF_2$ Wiedemann $tilde(O)(B^2)$), and Preprint I's unconditional deletion and large-conductor estimates require $b / K ≫ 1$ and $kappa ≥ 8$ (so $W_a^2 / sqrt(B) -> 0$). Consequently, Theorem 3(b) should be read strictly as a *structural lower-bound theorem*: even if future analytic schedules achieved $b/K = O(1)$, minimal shift $kappa = 1$, and $tilde(O)(A + B)$ per-seed checking, black-box quadratic score extraction still could not breach $5 c_("GNFS") approx 9.62$ (1-field) / $15.26$ (2-field) with coupled Gram scaling, nor $3 c_("GNFS") approx 5.77$ / $9.16$ even if Gram scaling were completely decoupled.

= Information-theoretic barriers and constant-tuple extraction (Theorem 4)

*Proof of Theorem 4.*
+ *(Min-entropy & composition wall).* Let $S subset.eq {0, 1}^b$ be any flat source of size $2^(K_b)$. Its image $Img(S) = {E(x, s) : x in S, s in {0, 1}^(d_b)} subset.eq {0, 1}^(k_b)$ has cardinality at most $2^(K_b + d_b)$. The complement $A := {0, 1}^(k_b) without Img(S)$ satisfies $Pr[E(X, U_(d_b)) in A] = 0$ while $Pr[U_(k_b) in A] ≥ 1 - 2^(K_b + d_b - k_b)$. Thus $d_(TV) ≤ epsilon$ forces $K_b ≥ k_b - d_b - log_2(1/(1 - epsilon))$. Composing $E$ with $T = 2^t$ deterministic maps $h_1, dots.c, h_T$ yields a single function with $d_b + t$ seed bits, leaving $K_b ≥ k_b - d_b - t - O(1) = Theta(V_N)$ unchanged.
+ *(Polynomial-width wall & dual Vandermonde dichotomy).* In `KeyBreak U14.1` [8, §§ 1–2] ($kappa = 9, v = 301/100, a = 44$), $M = floor(N^(1/d))$, $(ln V_0) / (ln M) -> 301/1800$, $(ln Y_1) / (ln M) -> 301/79200$, and $(ln H) / (ln M) -> 46523/19800 approx 2.349646$. Because $bold(c) in [-H, H]^d$ has $d$ coordinates of $log_2(2 H + 1)$ bits and $d log_2 M = b$, a single degree-$d$ random polynomial requires $k_("KB") = (46523/19800 + o(1)) b > 2 b$ bits (while two independent degree-$d$ polynomials would require $4.6993 b > 4 b$ bits). By (1), single-input extraction ($K_b ≤ b$) incurs $d_(TV) ≥ 1 - 2^(-(1.349 - o(1)) b) -> 1$; extraction requires $r ≥ 3$ inputs ($r ≥ 5$ for a two-polynomial pair). Truncating $R_(bold(c))$ to $m = 2$ homogeneous coordinates $c_0 Q + c_1 r$ lowers the width to $O(V_N) ≪ b$ while every primitive pair $(r_1, Q_1) ≠ ±(r_2, Q_2)$ has $1 ≤ |Q_1 r_2 - Q_2 r_1| ≤ 2 V_0^2$, preserving `KeyBreak`'s TV boundary error $2 V_0^2 / H = M^(-2.0152) ≪ Y_1^(-2) = M^(-0.0076)$. Conversely, full $m × m$ Vandermonde determinants ($V_0^(m(m-1))$) exceed $H$ already at $m = 5$ ($12 dot 6622 = 79464 < 93046 < 132440 = 20 dot 6622$), and even the single-row norm scale ($V_0^(m-1)$) exceeds $H$ at $m = 16$ ($14 dot 6622 < 93046 < 15 dot 6622$).
+ *(Constant-tuple meta-theorem).* Set $epsilon := p_0 / 2$ (constant) and $delta := 2^(-(beta + 1/2) b)$ in Xun–Zuckerman [5, Theorem 1]. Since each integer in $[2^(b-1), 2^b)$ supplies $b - 1$ uniform bits, an $r_0$-tuple supplies $r_0 (b - 1)$ uniform bits; taking $r_0 := ceil(gamma + C_("XZ")(beta + 1/2)) + 1 = O(1)$ ensures $r_("XZ") = floor(gamma b) + C_("XZ")(beta + 1/2) b ≤ r_0 (b - 1)$ for all $b ≥ r_0 + 1$. The union bound over the input-independent family $cal(G)_b$ of $≤ 2^(beta b)$ node predicates leaves at most a $2^(beta b) dot 2^(-(beta + 1/2) b) = 2^(-b/2)$ fraction of bad $r_0$-tuples. Because $cal(A)$ is self-certifying, testing all $t_("XZ") = O_(alpha)(((4/p_0^2)(beta + 1/2) b)^(1 + alpha)) = O_(alpha)(b^(1 + alpha)) = pp(b)$ samples incurs additive constant loss $ln(t_("XZ")) / H_N = O(ln L / H_N) -> 0$. #h(0.6em)#h(1fr)#box[$square$]

*Audit boundary for `KeyBreak` and `OneNorm`.* In `KeyBreak U14.1` [8] and `OneNorm` [9], three of the four randomness sources — polynomial selection, the secret square root $z mod N$ ($b$ bits, $p_0 ≥ 1/2$), and the depth-$O(log b)$ adaptive tree (union-bounded over all $ell_i ≤ Y_0 ≤ 2^(0.06 b)$) — fit Theorem 4(3). A complete zero-loss constant-tuple transfer rests solely on auditing that the $J = 2^(m_b^2)$ parallel field slots require no cross-sample collision independence beyond Xun–Zuckerman's marginal averaging.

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
 [*1 · All $r$-th moments*],[$L_(X)[1/3, O(1)]$ on $[2^(b-1), 2^b)$ for every fixed $r ≥ 1$ (Thm. 2(a) GUV; RTS-optimal seed factor $2 + 2 alpha$ via Xun–Zuckerman in Thm. 3(a)); worst-case space $L_(N)[1/3, O(1)]$],[$C_("split") = 0$ directly; RTS floors $9.16$ / $15.26$ (2F)],
 [*2 · Short intervals*],[$L_(X)[1/3, O(1)]$ on every $[X, X + X^delta]$ ($delta > 0$) via GUV + Heath-Brown (Thm. 2(a)), exception fraction $≪ exp(-(1 - 3 epsilon_0) C V_X) + 2^(-delta b/2)$],[Shortens minimum interval length to $exp(O(V_X))$],
 [*3 · Balanced RSA*],[At most $2^((1 - 0.975 eta) b)$ exceptions in $cal(R)_(eta)(b)$ (relative fraction $≪ b^2 2^(-0.975 eta b)$) factored in $L_(N)[1/3, O(1)]$ time & space (Thm. 2(a))],[Exception count drops to $exp(O(V_X))$],
 [*4 · Adversarial batch*],[0 distributional assumptions (Thm. 2(c)): $V_0$ in $L_(N)[1/3]$; full zero-exception split in $L_(N)[1/2, O(1)]$ via $Z' = L_(N)[1/2, 1]$ after $exp(O(V_X))$ prep],[Full zero-exception split of every batch item in $L_(N)[1/3, O(1)]$],
 [*5 · Single worst-case*],[$L_(N)[2/3, O(1)]$ standalone (Preprint V Cor. 1.2) or $exp(O(S_N))$ with Shunia [10] (Preprint V Thm. 1); black-box extractors cannot breach $2/3$ (Thm. 4)],[$L_(N)[1/(3 eta)]$ only under circuit hardness $H_eta$ ($eta > 1/2$)],
)
]

= Scope of the Lean checks and numerical verification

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
 [`TruncatedSplit.lean`],[7],[`gcd` trichotomy, $g_0 = 1$ excludes $p ≤ Q_0$, $2$-adic dichotomy ($s < s_p ==> d ∣ (p-1)/2$), Minkowski LP ($alpha_T ≥ 52$, element search $< alpha_T$), $> 1.85 dot 10^6$-fold speedup, Shunia dominance, exact dyadic geometric sum],[Thm. 1, Thm. 2(b)],
 [`ScoreBounds.lean`],[6],[Pointwise bound $16 tilde(Psi) ≤ 56$ ($tilde(Psi) ≤ 7/2$), finite reverse Markov, exact $Pr[tilde(Psi) > 0] ≥ 1/280$, exact $5/3$ coupled/decoupled ratio, $3 c_("GNFS")$ & $5 c_("GNFS")$ exact cube identities],[Thm. 2, Thm. 3(b)],
 [`ConstantFloor.lean`],[8],[Nonnegative shift identity $(2 p + d)(6 p + 5 d)^3 - 432 p^2(p + d)^2 = 432 p^3 d + 1008 p^2 d^2 + 700 p d^3 + 125 d^4$, left/strict/right/global $Phi^3 ≥ 432$, AM–GM, complete decoupled RTS floor $(4 max(u, v) + alpha)^3 ≥ 192 m_f^2 kappa$, and complete coupled RTS floor $9(4(u + v) + alpha)^3 ≥ 8000 m_f^2 kappa$],[Thm. 3(b)],
 [`EntropyBarrier.lean`],[8],[Finite image-list length, black-box min-entropy bound $(Q - P) K_("out") ≤ Q S D$, composition invariance, `KeyBreak U14.1` width $> 2$ & height guard $h_* < 265$ [8], minimal tuple sizes $r ≥ 3, 5$, $2 × 2$ determinant $≤ 2 V^2$, full Vandermonde blowup ($m = 5$) & row-norm blowup ($m = 16$)],[Thm. 4],
)
]

*What remains outside the Lean proofs.* Heath-Brown's 1995 quadratic large sieve [4], Xun and Zuckerman's CCC 2025 averaging sampler [5], GUV [3], the analytic estimates of Preprints I and V [1, 2], Shunia's Theorem 2.1 [10] (used only in Theorem 2(b)), and Turing-machine bit-cost accounting remain outside Lean and rely on mathematical peer review.

*Reproducible numerical check (`thirdscale_check.py`).* The standalone standard-library script independently verifies: (1) truncated factorial saturation in the unified $ln N$ scale, dynamic $W_("HB") = exp(min(1, 2 sqrt(C), beta_0) H_N)$ down to $C = 10^(-4)$, the Minkowski LP ($alpha_T = 53.37$, $1.88 dot 10^6$-fold reduction), exact fundamental-discriminant ideal-basis determinants $|det B_(frak(b))| = N_(frak(b)) sqrt(Delta_K)$ for both $d ≡ 1 mod 4$ and $d ≡ 2, 3 mod 4$, and finite Heath-Brown sums ($Q ≤ 1200, W = 50, k = 2$); (2) exact rational reverse-Markov $1/280$ and both RTS floors ($3 c_("GNFS")$ and $5 c_("GNFS")$) on $998$ asymmetric points; and (3) Shunia cancellation, `KeyBreak U14.1` exact rational width $46523/19800$, dual Vandermonde blowup ($m = 5$ and $m = 16$), and $50721$ primitive $2 × 2$ pairs up to $V = 16$.

= References

*1.* A. Korb (project curator). #link("https://arturkorb3.github.io/faktorisierung-1/01-time-space/")[Deterministic integer factorization in two-thirds time and one-third space]. _Faktorisierung 1_, Preprint I, version 1.0 (16 December 2026).

*2.* A. Korb (project curator). #link("https://arturkorb3.github.io/faktorisierung-1/05-log-saving/")[Effective unconditional deterministic integer factorization in $exp(O((ln N)^(2/3)(ln ln N)^(1/6)))$ time and $L_(N)[1/3]$ space]. _Faktorisierung 1_, Preprint V, version 1.0 (December 2026).

*3.* V. Guruswami, C. Umans and S. Vadhan. Unbalanced expanders and randomness extractors from Parvaresh–Vardy codes. _Journal of the ACM_ 56 (4), 2009, Theorem 1.5.

*4.* D. R. Heath-Brown. A mean value estimate for real character sums. _Acta Arithmetica_ 72 (1995), 235–275, Theorem 1.

*5.* Z. Xun and D. Zuckerman. #link("https://arxiv.org/abs/2411.10870")[Near-Optimal Averaging Samplers and Matrix Samplers]. _Computational Complexity Conference (CCC 2025)_, arXiv:2411.10870v2, Theorem 1.

*6.* `gldanoob` (`int-fac`). #link("https://github.com/gldanoob/int-fac/blob/main/research/cogentic-universal-score-sampler.md")[Deterministic one-third mean time from short descriptions of the scalar tests]. Online research note (December 2026).

*7.* Google Research / Cogentic. #link("https://github.com/google-research/google-research/tree/master/cogentic_research_papers/integer_factorization")[Unconditional Integer Factorization in Time $L_(N)[1/3, O(1)]$]. Research manuscript (25 November 2026); mirror on #link("https://www.alphaxiv.org/abs/2611.unconditional-integer-factorization")[alphaXiv].

*8.* J. Brox. #link("https://github.com/JoseBrox/Factoring_after_Google")[Factoring after Google], in particular `docs/keybreak_u142_proof.md` (`U14.1`). Online research project (November–December 2026).

*9.* A. A. Brown (`OneNorm`). #link("https://hexagonmath.org/2612.02791v1")[Complete Integer Factorisation at the Heuristic Number Field Sieve Constant $L_(N)[1/3, (64/9)^(1/3)]$ — An extension of KeyBreak's multilevel descent with a Lean 4 formalisation]. Hexagon preprint `2612.02791v1` (16 December 2026).

*10.* J. M. Shunia. #link("https://hexagonmath.org/2612.03218v1")[A logarithmic saving in deterministic integer factorization]. Hexagon preprint `2612.03218v1` (17 December 2026), 10 pp.

*11.* T. Khale. #link("https://arxiv.org/abs/2210.06457")[An explicit Vinogradov–Korobov zero-free region for Dirichlet $L$-functions]. _Quarterly Journal of Mathematics_ 75 (2024), Theorem 1.1.

*12.* A. Page. On the number of primes in an arithmetic progression. _Proc. London Math. Soc._ (2) 39 (1935), 116–141; and H. Davenport, _Multiplicative Number Theory_, 3rd ed., revised by H. L. Montgomery, Springer (2000), Chapter 14.

*13.* G. Harcos. #link("https://users.renyi.hu/~gharcos/large_sieve.pdf")[The additive and multiplicative large sieve inequality]. Theorem 2.

*14.* M. Agrawal, N. Kayal and N. Saxena. PRIMES is in P. _Annals of Mathematics_ 160 (2004), 781–793.

*15.* O. Goldreich and A. Wigderson. Tiny families of functions with random properties: a quality-size trade-off for hashing. _Random Structures & Algorithms_ 11 (4), 1997, 315–343.

*16.* J. P. Buhler, H. W. Lenstra Jr. and C. Pomerance. Factoring integers with the number field sieve. In _The Development of the Number Field Sieve_, Lecture Notes in Mathematics 1554, Springer (1993), 50–94.

*17.* OpenAI. #link("https://github.com/openai/math/blob/7ef5c0cc5ca4b0e072b7a050fca09ab24bc6fa3a/preprints/The-Exponential-Time-Hypothesis-is-False-October-25-2026/paper.pdf")[The exponential time hypothesis is false]. Preprint, revised 25 October 2026, Appendix D.

*18.* S. Liu, B. Zhang and K. Ren. #link("https://opencryptology.org/2026/3020")[A deterministic subexponential-time algorithm for the discrete logarithm problem]. Cryptology ePrint Archive, Report 2026/3020 (November 2026), Lemma 5.2.

*19.* Akshima, R. Bacho, Y.-H. Huang, E. Kiltz, A. Nishaburi, S. Nooripoor, N. Tittelbach and E. Wiedijk. #link("https://opencryptology.org/2026/3187")[A subexponential time algorithm for elliptic curve discrete logarithm]. Cryptology ePrint Archive, Report 2026/3187 (December 2026), Theorem 3.

*20.* J. Radhakrishnan and A. Ta-Shma. Bounds for dispersers, extractors, and depth-two superconcentrators. _SIAM Journal on Discrete Mathematics_ 13 (1), 2000, 2–24, Theorem 1.5.
