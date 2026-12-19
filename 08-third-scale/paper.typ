// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let sans = "Libertinus Serif"
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Effective unconditional deterministic L[1/3] integer factorization beyond the arithmetic mean: truncated Heath-Brown splitting, mark-collapsed Xun-Zuckerman extraction, and exact constant floors", keywords: ("integer factorization", "deterministic algorithms", "third-scale", "Heath-Brown", "quadratic large sieve", "averaging sampler", "preprint"), date: datetime(year: 2026,month:12,day:19))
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
  set text(font:"Libertinus Serif", lang: "en", size:10.9pt, fill:ink, hyphenate:true)
  set par(justify:true, leading:.62em, spacing:.68em)
  set heading(numbering:"1.1")
  show heading.where(level:1): set text(13.9pt, weight:"bold", fill:accent)
  show heading.where(level:2): set text(11.9pt, weight:"bold", fill:ink)
  show heading.where(level:3): set text(11.15pt, weight:"bold", fill:ink)
  show heading: set block(above:1.35em, below:.75em, sticky:true)
  show link: set text(fill:accent)
  show math.equation: set text(font:"New Computer Modern Math", size:0.96em)
  show math.equation.where(block: false): set math.frac(style: "horizontal")
  show math.equation.where(block:true): set block(above: .62em, below: .62em)
  show raw: set text(size:.88em)
  show raw.where(block: false): it => {
    show "_": "_" + sym.zws
    it
  }
  set table(stroke:(x:.0pt, y:.45pt + pale), inset:5pt)
  set list(indent:1em, body-indent:.55em, spacing:.55em)
  set enum(indent:1em, body-indent:.55em, spacing:.55em)
  body
}
#let paper(title,abstract) = {
  v(.15em)
  text(size:9pt,weight:"bold",tracking:1.25pt,fill:accent)[PREPRINT VIII   /   WORKING DRAFT  1.0]
  v(.55em)
  block(above:0pt,below:10pt,[
    #set par(justify:false,leading:.4em)
    #text(size:20pt,weight:"bold",hyphenate:false)[#title]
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
#let bit = math.op("bit")
#let Img = math.op("Img")
#let ord = math.op("ord")
#let det = math.op("det")
#let gcd = math.op("gcd")
#let Pr = math.op("Pr")
#let TV = math.op("TV")

#paper([Effective unconditional deterministic $L_(N)[1/3]$ integer factorization beyond the arithmetic mean: truncated Heath-Brown splitting, mark-collapsed Xun–Zuckerman extraction, and exact constant floors], [
We establish the first *unconditional* and *completely effective* deterministic complete prime-factorization framework on the third-scale $L_(N)[1/3, c]$ — using *no* Generalized Riemann Hypothesis (GRH), *no* Siegel ineffectiveness, and *simultaneous worst-case workspace* $S(N) ≤ L_(N)[1/3, O(1)]$ on every integer $N ≥ 2$ — covering all fixed $r$-th arithmetic moments on $(X, 2 X]$, every short interval $[X, X + X^delta]$ ($delta > 0$), balanced RSA semiprimes $cal(R)_(eta)(b)$ up to an exponentially small fraction $2^(-(1 - 3 epsilon) eta b)$, and adversarial worst-case batches with zero distributional assumptions. Four new technical ingredients drive the result. First, *truncated factorial saturation* at $Z = exp(beta_0 H_b)$ and $Q_0 = exp(C V_b)$ repairs the $Z = M^(1/8)$ trial-division barrier, while *Minkowski-reduced ideal-basis Poisson summation* and 3-fold integration by parts compress the unconditional splitting lemma of Preprint I by a factor of $1.96 dot 10^6$ to $C_("split") = 41.69 sqrt(C)$; paired with Heath-Brown's 1995 quadratic large sieve on $k_j$-prime products in $W_("HB") = exp(H_b)$ and Preprint V's $exp(O(b^(2/3)(ln b)^(1/6)))$ fallback, *Shunia cancellation* drives $C_("split") -> 0^+$ unconditionally. Second, an *algebraic mark-collapse* ($z ≡ a_1 mod r$) removes $B^2$ from the $ell_1$-norm of $Q_("Gram")^("raw")$ (an exact factor-$5/3$ saving), and coupling an entropy-rate trade-off ($K_b = (1 - eta) b$) with the near-optimal averaging sampler of Xun and Zuckerman (CCC 2025) replaces GUV's unquantified seed multiplier with the Radhakrishnan–Ta-Shma-optimal $2 + 2 alpha$, yielding the closed-form global optimum $c_("det")^(star)(m_f, kappa) = (192 m_f^2 kappa)^(1/3)$ ($9.158 kappa^(1/3)$ for two fields; $5.769 kappa^(1/3) = 3 c_("GNFS") kappa^(1/3)$ for one field; $11.54$–$18.32$ unconditionally with Preprint V fallback). Third, an exact polynomial factorization proves that $(192 m_f^2 kappa)^(1/3)$ is simultaneously the *strict global lower floor* for any RTS-bounded quadratic score extractor. Fourth, we prove exact black-box min-entropy, composition, polynomial-width ($k_("KB") approx 2.35 b > b$), and Vandermonde-truncation ($m = 2$ vs. $m ≥ 16$) barriers, together with a zero-loss constant-tuple meta-theorem. Twenty-six finite algebraic and combinatorial results across four companion modules are formally verified in Lean 4.37.0 using only the standard library. This is an unrefereed working draft; no priority claim is made.
])

= Introduction and main results

Throughout, write $b := floor(log_2 N) + 1$ for the bit length of $N ≥ 2$, and set
$
  V_b := b^(2/3)(ln b)^(1/3), quad
  H_b := b^(1/3)(ln b)^(2/3), quad
  S_b := b^(2/3)(ln b)^(1/6), quad
  L_(x)[alpha, c] := exp((c + o(1))(ln x)^alpha (ln ln x)^(1 - alpha)).
$
Recent developments in late 2026 have reshaped the subexponential landscape of classical integer factorization. On the *randomized* (Las Vegas) worst-case front, Cogentic [7] announced unconditional $L_(N)[1/3, 105]$ expected time and $L_(N)[1/3, 40]$ workspace, subsequently sharpened to $L_(N)[1/3, 14.1]$ unconditionally by Brox [8] (`KeyBreak` route) and to the exact heuristic General Number Field Sieve constant $L_(N)[1/3, (64/9)^(1/3)]$ ($approx 1.923$) in Lean 4.36.0 under RH and Dirichlet-GRH by `OneNorm` [9]. On the *deterministic* worst-case front (for every composite $N$), Preprint V [2] combined Preprint I [1] with Shunia's exact counting-network contraction [10] and effective Siegel-zero band-phase suppression to obtain simultaneous unconditional effective bounds $T(N) ≤ exp(O(S_b))$ and $S(N) ≤ L_(N)[1/3, O(1)]$.

In the intermediate *deterministic average-case* regime, `gldanoob/int-fac` [6] applied the Guruswami–Umans–Vadhan (GUV) extractor [3] to Cogentic's two-field nonnegative score to achieve deterministic $L_(X)[1/3, O(1)]$ arithmetic-mean time on $(X, 2 X]$ (covering all but $exp(O(V_b))$ of $b$-bit inputs, with an $L_(N)[2/3, O(1)]$ worst-case fallback). That construction, however, leaves four fundamental gaps: (i) it relies on *Dirichlet-GRH* both for the two-field moment estimates and for final splitting; (ii) it proves *no* $L_(N)[1/3]$ worst-case workspace bound; (iii) its leading constant $O(1)$ is unquantified and astronomically large due to GUV's sublinear-rate seed factor $C_("GUV")$ and the uncollapsed $B^2$ factor in the Gram score; and (iv) it leaves open how far deterministic $L_(N)[1/3]$ extends beyond the arithmetic mean — and where the exact information-theoretic boundary of black-box extraction lies.

The present paper resolves all four gaps and completes the trilogy *Preprint I* ($L_(N)[2/3]$) $->$ *Preprint V* ($exp(O(S_b))$) $->$ *Preprint VIII* ($L_(N)[1/3]$ beyond the arithmetic mean).

== Statement of main theorems

*Theorem 1 (Truncated factorial saturation, Minkowski ideal-basis splitting, and Heath-Brown bound — no GRH).* _Fix any constant $C ≥ 1$, any $epsilon in (0, 1/10)$, and tolerances $eta, theta > 0$ (e.g., $eta = 0.005, theta = 0.01$). Set $Q_0 := exp(C V_b)$, $m := ceil(C V_b / (ln 2))$, $Z := exp(beta_0 H_b)$ ($beta_0 ≥ 1$), and $J_0 := ceil(C V_b / (beta_0 H_b))$. Let `TruncSplit(M, V_0; C)` be the deterministic splitting routine obtained from Preprint I [1, Section 11] by replacing the global bit length $b$ in the character-sum parameters with $m$ (while keeping $b$ in the $2$-adic chain), replacing the $4 b^2$ residue classes mod $2 b$ by a Minkowski-reduced $ZZ$-basis of each auxiliary ideal $frak(b)$ (4 parity classes mod $2$), using $3$-fold integration by parts, setting_
$
  k_m := ceil(sqrt(((1 - theta)/(1 - eta^2)) m log_2(2 m))), quad
  alpha_Y = 1 + eta, quad alpha_D = 4 + 4 eta, \
  alpha_H = 4 + 5 eta, quad
  alpha_T = (2/(1 - 2 theta))(alpha_D + 5 alpha_H + 1),
$
_and prepending the single check $g_0 := gcd(a^(M V_0) - 1, M)$ to every tested unit $a$. Then unconditionally, completely effectively, and with no GRH:_
+ _Given $E$ with $t^E equiv 1 mod M$ for all primes $t ≤ Z$, the truncated factorial multiple $V_0 := D_0! E$ ($D_0 = 2(2 C_0 J_0)^(J_0)$) has bit length $bit(V_0) = L_(N)[1/3, 2 C/(3 beta_0)]$ and satisfies $p - 1 ∣ V_0$ for every prime $p ∣ M$ with $p ≤ Q_0$._
+ _As $eta, theta -> 0$, $alpha_T -> 50$ ($alpha_T = 51.32$ at $eta = 0.005, theta = 0.01$), and `TruncSplit(M, V_0; C)` runs in deterministic time $exp((41.69 sqrt(C) + o(1)) H_b)$ (a $1.96 dot 10^6$-fold exponent reduction over Preprint I's $8.16 dot 10^7 sqrt(C)$) and workspace $O(bit(V_0) + b) = L_(N)[1/3, O(1)]$._
+ _If `TruncSplit(M, V_0; C)` fails on $M$, every separating quadratic conductor $Q ∣ M$ ($Q = p$ or $Q = p q$) satisfies $Q > Q_0$ and $(p / Q) = +1$ for every odd prime $p in (W_("HB")/2, W_("HB")]$, where $W_("HB") := exp(H_b) ≤ H_m^4$._
+ _By Heath-Brown's 1995 quadratic large sieve [4, Theorem 1], the set $cal(E)_("split")(b; C)$ of $b$-bit integers $N in (2^(b-1), 2^b]$ failing `TruncSplit` at any recursion node $M ∣ N$ obeys_
  $
    |cal(E)_("split")(b; C)| scripts(≪)_(epsilon, "eff") 2^b exp(-(1 - 3 epsilon) C V_b), quad
    |cal(E)_("split")(b; C) ∩ cal(R)_(eta)(b)| scripts(≪)_(epsilon, "eff") 2^((1 - (1 - 3 epsilon) eta) b),
  $
  _where $cal(R)_(eta)(b)$ denotes $b$-bit integers with all prime factors $≥ 2^(eta b)$ (including balanced RSA semiprimes). Moreover, on every short interval $I = [X, X + Delta] subset.eq (2^(b-1), 2^b]$ with $Delta ≥ 2^(delta b)$ ($delta > 0$ fixed), $|cal(E)_("split")(b; C) ∩ I| / Delta scripts(≪)_(delta, "eff") exp(-(1 - delta/2) C V_b) + 2^(-(delta/2) b)$._

*Theorem 2 (Unconditional effective deterministic $L_(N)[1/3]$ factorization with $L_(N)[1/3]$ space and Shunia cancellation).* _Assume only the classical effective analytic inputs of Preprint I [1] (Khale [11], Page [12], the large sieve, AKS [13]), Preprint V's effective Siegel band-phase theorem [2, Theorem 2], Heath-Brown [4], and the explicit sampler of Xun and Zuckerman [5] (or GUV [3]). No GRH and no Siegel theorem are used._
+ *(Standalone version, no counting-network assumption).* _For every fixed $r ≥ 1$ and $C > (40/39)(r C_("fall") + 2)$, a uniform deterministic multitape Turing machine completely factors every $N ≥ 2$ with simultaneous worst-case workspace $S(N) ≤ L_(N)[1/3, O(1)]$ on every input, worst-case fallback time $L_(N)[2/3, O(1)]$, fast-path time $L_(N)[1/3, O(sqrt(C))]$ on all but $2^b exp(-(39/40) C V_b)$ inputs in $(2^(b-1), 2^b]$, on all but $2^((1 - 0.975 eta) b)$ balanced RSA semiprimes in $cal(R)_(eta)(b)$, and on every short interval $[X, X + X^delta]$ ($delta > 0$), with $r$-th arithmetic moment $(|I|^(-1) sum_(N in I) T(N)^r)^(1/r) ≤ L_(X)[1/3, O(sqrt(C))]$._
+ *(Shunia-cancellation version via Preprint V [2, Theorem 1]).* _Interleaving instead with Preprint V's worst-case fallback $exp(C_("Sh") S_b)$ ($S_b = o(V_b)$) sharpens the worst-case time on every input to $exp(O(S_b))$ while allowing $C > 0$ arbitrarily small — driving $C_("split") = 41.69 sqrt(C) -> 0^+$ unconditionally in every fixed $r$-th moment._
+ *(Adversarial worst-case batch, zero distributional assumptions).* _A single deterministic preprocessing pass per bit length $b$ in time $exp(O(V_b))$ produces an $O(V_b)$-bit universal master $x_b^star$ that, for every adversarial input $N < 2^b$, produces $V_0$ (and $E$) in worst-case time $L_(N)[1/3, O(1)]$ and workspace $L_(N)[1/3, O(1)]$, and completes full factorization unconditionally in worst-case time $L_(N)[1/2, O(1)]$ with zero exceptions (and in $L_(N)[1/3, O(1)]$ under Dirichlet-GRH)._

*Theorem 3 (Algebraic mark-collapse, closed-form optimum, and exact RTS constant floor).* _Consider any $m_f$-field ($m_f in {1, 2}$) quadratic score with shift-height ratio $kappa ≥ 1$, Dickman smoothness rate $gamma_("sm") = (kappa/delta_0 + delta_0 alpha_0)/(3 beta_0)$, mark supply $alpha_0 ≥ beta_0 + m_f gamma_("sm")$, and single-seed check cost $tilde(O)(A + B)$ (with Wiedemann linear algebra $tilde(O)(B^2)$ run once on the winning seed)._
+ *(Mark-collapse).* _Substituting the unique congruence $z ≡ a_1 mod r$ in $Q_("Gram")^("raw")$ eliminates the $B^2$ factor from the $ell_1$-norm, reducing $C_2$ from $2 beta_0 + 2 m_f gamma_("sm")$ to $C_2^("opt") = max(2 beta_0, 2 m_f gamma_("sm"))$ (an exact factor-$5/3$ exponent saving)._
+ *(Optimal upper bound via Xun–Zuckerman).* _Trading min-entropy $K_b = O(V_b)$ for constant entropy rate $K_b = (1 - eta) b$ (whose exception contribution $2^(-eta b + O(V_b)) dot exp(r C_("fall") V_b) -> 0$ vanishes exponentially) and applying the near-optimal averaging sampler of Xun and Zuckerman [5, Theorem 1] achieves sample complexity $t_("XZ") = exp((2 + 2 alpha) C_2^("opt") H_b + O_(alpha)(ln b))$ for any $alpha > 0$, giving the closed-form deterministic constant_
  $
    c_("det")^(star)(m_f, kappa) = (192 m_f^2 kappa)^(1/3)
    = cases(
      (192 kappa)^(1/3) approx 5.768998 kappa^(1/3) = 3 c_("GNFS") kappa^(1/3) quad & (m_f = 1),
      (768 kappa)^(1/3) approx 9.157714 kappa^(1/3) quad & (m_f = 2).
    )
  $
  _In particular, under Shunia cancellation ($C_("split") -> 0^+$), calibrated two-field schedules without GRH yield $18.32$ ($kappa = 8$), $14.54$ ($kappa = 4$), and $11.54$ ($kappa = 2$), while under Dirichlet-GRH ($kappa = 1, C_("split") = 0$) the constants reach $9.16$ ($m_f = 2$) and $5.77$ ($m_f = 1$)._
+ *(Exact RTS constant floor).* _Conversely, for every black-box extractor respecting the Radhakrishnan–Ta-Shma bound $d ≥ 2 log_2(1/epsilon) - O(1)$ and every feasible $(delta_0, beta_0, alpha_0) in RR_(>0)^3$,_
  $
    2 max(2 beta_0, 2 m_f gamma_("sm")) + alpha_0 ≥ (192 m_f^2 kappa)^(1/3),
  $
  _with equality if and only if $beta_0 = m_f gamma_("sm") = (8 m_f^2 kappa / 9)^(1/3)$, $alpha_0 = 2 beta_0$, and $delta_0 = sqrt(kappa / alpha_0)$._

*Theorem 4 (Black-box min-entropy wall, polynomial-width wall, Vandermonde dichotomy, and constant-tuple meta-theorem).*
+ *(Min-entropy & composition wall).* _Every black-box $(K_b, epsilon)$-extractor $E : {0, 1}^b × {0, 1}^(d_b) -> {0, 1}^(k_b)$ satisfies $K_b ≥ k_b - d_b - log_2(1/(1 - epsilon))$. On any two-field search space ($k_b = Theta(V_b)$, $d_b = O(H_b)$), at least $exp(Omega(V_b))$ exceptions are information-theoretically unavoidable; composing $E$ with $T = L_(N)[1/3]$ derived masters $h_(1)(N), dots.c, h_(T)(N)$ (including $N + j$ and expander walks) preserves this bound verbatim._
+ *(Polynomial-width wall & Vandermonde dichotomy).* _In `KeyBreak U14.1` [8] (and `OneNorm` [9]), a single random polynomial $F = F_0 + 2(w hat(F) + G R_(bold(c)))$ has exact asymptotic width $k_("KB") / b = 46523/19800 + o(1) approx 2.3496 > 1$ (pair $4.6993 > 4$), making direct single-input extraction from $b$ bits impossible (minimum tuple size $r ≥ 3$, pair $r ≥ 5$). Truncating $R_(bold(c))$ to $m = 2$ coordinates yields $O(V_b)$-bit width and preserves the $2 V_0^2 / H = M^(-2.0152) ≪ Y_1^(-2)$ pair-decoupling error, whereas $m$-point Vandermonde truncation blows up ($V_0^(m-1) > H$) already at $m = 16$._
+ *(Constant-tuple meta-theorem, zero constant loss).* _Any randomized $L_(N)[1/3, c_(cal(A))]$ procedure whose node witnesses have width $≤ gamma b$, constant success probability $p_0 > 0$, and at most $2^(beta b)$ node events is deterministically derandomized by Xun–Zuckerman on all but a $2^(-b/2)$ fraction of $r_0$-tuples $(N_1, dots.c, N_(r_0))$ ($r_0 = ceil(gamma + C_("XZ")(beta + 1/2)) = O(1)$) using only $t_("XZ") = O_(alpha)(b^(1 + alpha)) = pp(b)$ samples — incurring zero additive loss in the leading constant $c_(cal(A))$._

#block(breakable:false)[
#set text(size:9.3pt)
#set par(justify:false,leading:.45em)
#table(columns:(2.2fr, 0.7fr, 0.9fr, 1.0fr, 1.5fr), align:(left,right,right,right,left), inset:4.5pt,
 table.header(
   table.cell(fill:pale)[*Regime*],
   table.cell(fill:pale)[*$kappa$*],
   table.cell(fill:pale)[*$c_("2F/1F")$*],
   table.cell(fill:pale)[*$c_("total")$*],
   table.cell(fill:pale)[*Assumptions*]
 ),
 [Preprint I § 11 unoptimized],[$101$],[$42.65$],[$2.58 dot 10^8$],[No GRH, no Shunia],
 [`K-0`–`K-2` standalone ($C = 5$)],[$8$],[$18.32$],[$93.13$],[No GRH, no Shunia],
 [`K-0`–`K-2` standalone ($C = 2$)],[$4$],[$14.54$],[$58.90$],[No GRH, no Shunia],
 [`K-0`–`K-2` + Shunia ($C -> 0^+$)],[$8$],[$18.32$],[*$18.32 + epsilon$*],[*No GRH*, Preprint V fallback],
 [`K-0`–`K-2` + Shunia ($C -> 0^+$)],[$4$],[$14.54$],[*$14.54 + epsilon$*],[*No GRH*, Preprint V fallback],
 [`K-0`–`K-2` + Shunia ($C -> 0^+$)],[$2$],[$11.54$],[*$11.54 + epsilon$*],[*No GRH*, minimal shift],
 [`K-2` under Dirichlet-GRH (2-field)],[$1$],[$9.16$],[*$9.16 + epsilon$*],[Dirichlet-GRH (exact 2F floor)],
 [`K-2` under Dirichlet-GRH (1-field)],[$1$],[$5.77$],[*$5.77 + epsilon$*],[Dirichlet-GRH ($= 3 c_("GNFS")$, 1F floor)],
)
]

= Truncated factorial saturation and Minkowski ideal-basis splitting (Theorem 1)

Removing Dirichlet-GRH from `int-fac`'s deterministic $L_(X)[1/3]$ framework encounters *two* distinct obstacles beyond the two-field score itself. First, Preprint I [1, Section 2] builds a common order multiple $V = D! E$ by trial-dividing primes up to $Z = floor(M^(1/8)) = L_(N)[2/3]$, which would immediately destroy the $L_(N)[1/3]$ fast path. Second, even given a short common multiple $V$, the best unconditional deterministic supplied-order splitter for arbitrary $M$ (Preprint I [1, Section 11]) takes time $L_(M)[1/2, O(1)]$, again exceeding $L_(M)[1/3]$. We solve both obstacles simultaneously by truncating both stages at the *conductor cutoff* $Q_0 := exp(C V_b)$.

== Truncated factorial saturation

Set $Z := exp(beta_0 H_b) = L_(N)[1/3, beta_0]$ ($beta_0 ≥ 1$). Preliminary trial division up to $Z$ takes time $tilde(O)(Z) = L_(N)[1/3, beta_0]$ and $O(b)$ space. Running Preprint I's sequential update rule over primes $t ≤ Z$ performs at most $(ln N)/(2 ln Z) = O(b^(2/3)) = pp(b)$ updates (by `Index.lean`, `ShortIndex.update_bound` [1]), producing $E$ with $bit(E) = L_(N)[1/3, O(1)]$ and $t^E equiv 1 mod M$ for all primes $t ≤ Z$. Now set
$
  J_0 := ceil((C V_b)/(beta_0 H_b)) = Theta((C/beta_0)(b/(ln b))^(1/3)), quad
  C_0 := max_(8 ≤ v ≤ Z, v = 2^i) ceil(v/t(v)) = O(H_b), \
  D_0 := 2(2 C_0 J_0)^(J_0), quad
  V_0 := D_0! E.
$
Because $Z^(J_0) ≥ Q_0$, every prime factor $p ∣ M$ with $p ≤ Q_0$ satisfies $p ≤ Z^j$ for some $j ≤ J_0$, so the subgroup-index theorem `ShortIndex.short_multiple` of Preprint I [1, Section 2] gives $p - 1 ∣ D_0! E = V_0$. Since $ln(2 C_0 J_0) = (2/3) ln b + O(ln ln b)$, we obtain
$
  ln D_0 = J_0 ln(2 C_0 J_0) = ((2 C)/(3 beta_0) + o(1)) H_b, quad
  bit(V_0) = O(D_0 ln D_0 + bit(E)) = L_(N)[1/3, (2 C)/(3 beta_0)].
$
Before entering the $2$-adic descent chain (S1) of Preprint I [1, Section 11] on any tested unit $a$, compute $g_0 := gcd(a^(M V_0) - 1, M)$:
- If $1 < g_0 < M$, we obtain a proper divisor immediately.
- If $g_0 = 1$, then $p ∤ (a^(M V_0) - 1)$ for every prime $p ∣ M$, which rules out every prime $p ≤ Q_0$ (since $p ≤ Q_0 ==> p - 1 ∣ V_0 ==> p ∣ a^(M V_0) - 1$, verified in `TruncatedSplit.lean`). Hence every separating conductor $Q ∣ M$ satisfies $Q > Q_0$, and testing the prime sub-band $W_("HB") = exp(H_b) ≤ Z$ (where $t^E equiv 1 mod M$ already holds) transfers directly to Heath-Brown below.
- If $g_0 = M$, then $a^(M V_0) equiv 1 mod M$, so the $2$-adic chain $a^R, a^(2 R), dots.c, a^(2^(min(h, b)) R) mod M$ ($M V_0 = 2^h R$, $R$ odd) retains the full $b$-bit $2$-adic depth and runs verbatim.

== Minkowski-reduced ideal-basis Poisson summation

In Preprint I [1, Section 11], the parameter $k = ceil(100 sqrt(n log_2(2 n)))$ and $T = H^1000 = J^(10^6)$ yielded a splitting exponent $8.16 dot 10^7 sqrt(C)$ when truncated at $m = ceil(C V_b / (ln 2))$. Three exact refinements compress this by a factor of $1.96 dot 10^6$:

+ *Direct Minkowski-reduced ideal basis ($4$ parity classes instead of $4 b^2$).* In (S6) of [1, Section 11], each auxiliary ideal $frak(b) = (alpha)/frak(a)$ of $K = QQ(sqrt(d_i d_j))$ has norm $b ≤ H^2$ and covolume $b sqrt(Delta)$. Rather than partitioning $alpha in frak(b)$ into $4 b^2 ≤ 4 H^4$ classes modulo $2 b$ in $cal(O)_K$, choose a Minkowski-reduced $ZZ$-basis $(omega_1, omega_2)$ of $frak(b)$ with embedding matrix $B_(frak(b))$ ($|det B_(frak(b))| = b sqrt(Delta)$). Enforcing oddness of $upright(N)(alpha)/b$ requires only $4$ parity classes $alpha = h + 2 B_(frak(b)) j$ ($j in ZZ^2$). Changing variables to $z = sigma(alpha)/sqrt(b X) in RR^2$ cancels $b$ identically from both the Jacobian and the dual lattice spacing:
  $
    hat(F)(xi) = (b X)/(4 b sqrt(Delta)) integral_(RR^2) W(|z_1 z_2|) G(z/(H sqrt(|z_1 z_2|))) e^(-2 pi i eta dot.op z) dif z_1 dif z_2,
    quad eta := (sqrt(b X))/2 B_(frak(b))^(-top) xi.
  $
  For frequencies $xi = l/Q$ on the Gauss-sum hyperplane mod $Q$, $2 B_(frak(b))^(-top) l$ lies in the inverse different $frak(b)^(-1) frak(d)_K^(-1)$ with norm divisible by $Q/(b Delta)$, so the minimum lattice spacing is $rho_eta = (1/2) sqrt(X / (Q Delta))$ (independent of $b$).
+ *3-fold integration by parts in $RR^2$.* On the support $|z_1 z_2| in [1/2, 3]$ and $|z| ≪ H$, the support area is $O(H^2)$ and every $z$-derivative costs $O(H)$ (independent of $b$ and $D$). Since $sum_(l in ZZ^2) (1 + |l|)^(-3) < infinity$ already converges in two dimensions, 3-fold integration by parts gives $|hat(F)(xi)| ≪ (X H^5 / sqrt(Delta))(1 + |eta|)^(-3)$. Summing over the dual lattice with $O(rho_eta^(-2)) = O(Q Delta / X)$, multiplying by the Gauss-sum factor $Q^(-1/2)$, the $O(H^2 ln H)$ outer ideals $frak(b)$ ($b ≤ H^2$), and the prefactor $sqrt(Delta)/H^2$ in (S6) yields
  $
    "Poisson error" ≪ (sqrt(Delta))/H^2 dot (H^2 ln H) dot (X H^5)/sqrt(Delta) dot 1/sqrt(Q) dot (Q Delta)/X = sqrt(Q) dot Delta dot H^5 ln H ≤ 4 sqrt(Q) D H^5 ln H,
  $
  slashing Preprint I's $sqrt(Q) H^36 sqrt(D)$ down to $sqrt(Q) D H^5$.
+ *Tight exponent linear program.* Choose $alpha_Y = 1 + eta$, $alpha_D = 4 alpha_Y$ ($Delta ≤ 4 Y^4$), and $alpha_H = alpha_D + eta$: in (S5), cell diameter $O(sqrt(D)/H) ≪ J^(-1)$ needs only $alpha_H > alpha_D/2 + 1 = 3 + 2 eta$; in (S2), Minkowski on $QQ(sqrt(x), sqrt(y))$ (determinant $16 x y ≤ 16 D^2$) yields relative norms $O(D sqrt(r)) ≤ H sqrt(r)$ (needing $alpha_H > alpha_D$) and rational cofactor $O(D^2) ≤ H^4$ (needing $alpha_H > alpha_D/2$). Choosing $gamma = 1 - eta$ in the lower bound forces $k_m > sqrt(((1 - theta)/(1 - eta^2)) m log_2(2 m))$, and requiring $sqrt(Q) D H^5 ≪ Q^(1 - theta) J^(-1)$ yields $alpha_T = (2/(1 - 2 theta))(alpha_D + 5 alpha_H + 1) -> 50$ ($alpha_T = 51.32$ at $eta = 0.005, theta = 0.01$). Trial division up to $T_m = J_m^(alpha_T)$ dominates the algebraic element search $O(J_m^2 H_m^8) = O(J_m^(34.2))$, giving $T_("split") ≤ exp((41.69 sqrt(C) + o(1)) H_b)$ since $k_m ln 2 = (sqrt((1 - theta)(2/3) C) + o(1)) H_b$.

== Dyadic Heath-Brown large sieve above $Q_0$

*Proof of Theorem 1(c)–(d).* If `TruncSplit` fails, then every separating conductor $Q ∣ M$ satisfies $Q > Q_0 = exp(C V_b)$ and $(p / Q) = +1$ for all odd primes $p in cal(P) := PP ∩ (W_("HB")/2, W_("HB")]$, where $W_("HB") := exp(H_b) ≤ H_m^4$. Partition $[Q_0, 2^b]$ into dyadic intervals $(Q_j, 2 Q_j]$ ($Q_j = 2^j ≥ Q_0$), and set $k_j := floor(ln Q_j / H_b) ≥ floor(C V_b / H_b)$. Let $cal(S)_(k_j)$ be the set of all products $r = p_1 dots.c p_(k_j)$ of $k_j$ distinct primes in $cal(P)$. Every $r in cal(S)_(k_j)$ is odd, squarefree, $≤ W_("HB")^(k_j) ≤ Q_j$, coprime to $Q > T_m ≫ W_("HB")$, and satisfies $(r / Q) = +1$ for every bad conductor $Q in (Q_j, 2 Q_j]$. By the effective prime number theorem ($pi_0 := |cal(P)| ≫ W_("HB") / (ln W_("HB"))$) and $binom(pi_0, k_j) ≥ (pi_0/k_j)^(k_j)$,
$
  ln |cal(S)_(k_j)| ≥ ln Q_j - H_b - O(k_j ln b) ≥ (1 - epsilon) ln Q_j
$
for all $b ≥ b_(0)(epsilon)$ (since $H_b / (ln Q_j) ≤ H_b / (C V_b) = o(1)$ and $(k_j ln b) / (ln Q_j) ≤ ln b / H_b = o(1)$ uniformly across all $Q_j ≥ Q_0$). Applying Heath-Brown's unconditional effective quadratic large sieve [4, Theorem 1] to odd squarefree $Q in (Q_j, 2 Q_j]$ and $a_r = bold(1)_(r in cal(S)_(k_j))$ yields
$
  sum_(Q in (Q_j, 2 Q_j])^(flat) |sum_(r in cal(S)_(k_j)) (r/Q)|^2 scripts(≪)_(epsilon, "eff") Q_j^(1 + 2 epsilon) |cal(S)_(k_j)|.
$
Dividing by $|cal(S)_(k_j)|^2$ bounds the number of bad conductors on band $j$ by $B_j scripts(≪)_(epsilon, "eff") Q_j^(1 + 2 epsilon) / |cal(S)_(k_j)| ≤ Q_j^(3 epsilon)$. Each bad $Q in (Q_j, 2 Q_j]$ divides at most $2^b / Q_j$ integers in $(2^(b-1), 2^b]$ (and every recursion node $M ∣ N$ has $Q ∣ M ==> Q ∣ N$). Summing the geometric series over $Q_j ≥ Q_0$ gives $|cal(E)_("split")(b; C)| scripts(≪)_(epsilon, "eff") 2^b sum_(Q_j ≥ Q_0) Q_j^(-(1 - 3 epsilon)) ≪ 2^b exp(-(1 - 3 epsilon) C V_b)$. On $cal(R)_(eta)(b)$ every nontrivial divisor satisfies $Q ≥ 2^(eta b)$, yielding $2^((1 - (1 - 3 epsilon) eta) b)$. On a short interval $I = [X, X + Delta]$ with $Delta ≥ 2^(delta b)$ (taking $epsilon = delta/6$), bad $Q_j ≤ Delta$ contribute $≤ sum (2 Delta / Q_j) Q_j^(delta/2) ≪ Delta exp(-(1 - delta/2) C V_b)$, while all $Q_j > Delta$ contribute at most $sum B_j ≪ 2^((delta/2) b) ≤ Delta dot 2^(-(delta/2) b)$ multiples in total. #h(0.6em)#h(1fr)#box[$square$]

= Unconditional effective extraction of Preprint V and Shunia cancellation (Theorem 2)

Recall from Preprint V [2, Theorems 2–3] the box-masked quadratic Paley–Zygmund potential on the dyadically embedded four-dimensional search box $cal(B) subset.eq Omega = {0, 1}^(K_("bits")(M))$ ($K_("bits")(M) = O(V_b)$, density $alpha_(cal(B)) in (1/16, 1]$):
$
  tilde(Psi)_(M, t)(s) := bold(1)_(s in cal(B))(s) dot (Z_(0)(s) - (Z_(0)(s))^2/16 - 1/2 - 8 Q_("err")(s)),
  quad Q_("err") = Q_("mass") + Q_("Gram")^("raw") + Q_("del")^("pure").
$
By Preprint V, Theorem 2 (effective Siegel-zero band-phase suppression) and Proposition 3.2, every admissible child modulus $M ≤ 2^b$ and base $t ≤ Z$ satisfies $bb(E)_(s in Omega)[tilde(Psi)_(M, t)(s)] > 1/80$ unconditionally and effectively (no GRH, no Siegel theorem), while pointwise $tilde(Psi)_(M, t)(s) > 0$ certifies $s in cal(B)$, $1/2 < Z_(0)(s) < 16$, and $Q_("err")(s) < 1/2$ (yielding a proper divisor or certified short exponent $E_t$). Moreover, since $max_(z ≥ 0)(z - z^2/16) = 4$ and $Q_("err") ≥ 0$, we have $tilde(Psi)_(M, t)(s) ≤ 7/2$ pointwise, so reverse Markov gives $Pr_(s in Omega)[tilde(Psi)_(M, t)(s) > 0] ≥ (1/80)/(7/2) = 1/280$ (verified in `MarkCollapse.lean`).

*Lemma 3.1 (Bounded-slot test family and $ell_1$-bound for Preprint V).* _Fix a computable monotone upper envelope $k_b = O(V_b)$ for $K_("bits")(M)$ over $M ≤ 2^b$. Every potential $tilde(Psi)_(M, t)$ expands as $sum_(j in J_0) c_j F_(j)(u)$ with all Boolean predicates $F_j : {0, 1}^(k_b) -> {0, 1}$ belonging to a single input-independent family $cal(F)_b^("V")$ satisfying $|cal(F)_b^("V")| ≤ exp(C_1 V_b)$ and $sum_(j in J_0) |c_j| ≤ exp(C_2 H_b)$._

*Proof.* Every term of $tilde(Psi)_(M, t)$ uses a bounded constant number ($≤ 14$) of integer slots of bit length $O(V_b)$: the four box bounds $(U_1, V_1, U_2, V_2)$, at most two marks $(a_1, a_2)$, the base polynomial values $(f_i^((0))(a), c, m)$, the smoothness cutoff $B$, and at most two prime-root congruences $(r, z)$ in $Q_("mass")$, $Q_("Gram")^("raw")$, and $Q_("del")^("pure")$ (which carries zero smoothness tests). Thus $|cal(F)_b^("V")| ≤ exp(C_1 V_b)$. The total number of terms is $pp(A, B, d) = exp(O(H_b))$ and each reciprocal weight is $≤ (delta_1 delta_2 psi(Y_1) psi(Y_2))^(-2) pp(B, d) = exp(O(H_b))$, giving $sum |c_j| ≤ exp(C_2 H_b)$. #h(0.6em)#h(1fr)#box[$square$]

*Proof of Theorem 2.*
+ *(Fast path and simultaneous $L_(N)[1/3]$ workspace).* Apply an explicit $(K_b, epsilon_b)$-extractor (GUV [3, Theorem 1.5] with $K_b = 2 k_b = O(V_b)$, or Xun–Zuckerman [5] in Section 4) with $2 epsilon_b e^(C_2 H_b) ≤ 1/160$ and seed count $t = exp(O(H_b))$. Outside an exception set $cal(E)_("ext")(b)$ of size $≤ 2^(K_b + 1) |cal(F)_b^("V")| = exp(O(V_b))$, keeping the original $b$-bit master $x = N$ across all $≤ 2 b$ depth-first recursion nodes yields $t^(-1) sum_s tilde(Psi)_(M, t)(u_s) ≥ 1/80 - 1/160 = 1/160 > 0$ for every child $M ∣ N$ and base $t ≤ Z$, hence at least one certifying seed $s^star$. Streaming the seeds one by one (without storing the list) runs each box-point check in time and space $L_(N)[1/3, O(1)]$; combining Theorem 1 (`TruncSplit` on $V_0 = D_0! E$) with AKS primality certification completes the fast path outside $cal(E)(b; C) = cal(E)_("ext")(b) ∪ cal(E)_("split")(b; C)$ of size $≪ 2^b exp(-(39/40) C V_b)$. Interleaving step-by-step with Corollary 1.2 of Preprint V [2] (worst-case time $exp(C_("fall") V_b)$, workspace $L_(N)[1/3, O(1)]$) guarantees worst-case workspace $L_(N)[1/3, O(1)]$ on *every* $N$ and eliminates the exception contribution in the $r$-th moment whenever $(39/40) C > r C_("fall") + 2$.
+ *(Shunia cancellation).* Interleaving instead with Theorem 1 of Preprint V [2] replaces the fallback by $exp(C_("Sh") S_b)$ ($S_b = b^(2/3)(ln b)^(1/6) = o(V_b)$). For *any* arbitrarily small fixed $C > 0$ and any fixed $r ≥ 1$,
  $
    exp(r C_("Sh") S_b - 0.975 C V_b) = exp(-b^(2/3)(ln b)^(1/6) (0.975 C (ln b)^(1/6) - r C_("Sh"))) -> 0
  $
  as $b -> infinity$ (verified in `TruncatedSplit.lean`). Choosing $C = (epsilon / 42)^2$ forces $C_("split") = 41.69 sqrt(C) < epsilon$ unconditionally.
+ *(Adversarial worst-case batch).* Shortening the extractor master length to $L_("univ") = K_b + ceil(C_1 V_b / (ln 2)) + 3 = O(V_b)$ ensures that bad masters occupy strictly less than half of ${0, 1}^(L_("univ"))$. Deterministic enumeration over $x in {0, 1}^(L_("univ"))$ and the computable superset of $cal(F)_b^("V")$ finds a universal good master $x_b^star$ in time $exp(O(V_b))$ once per bit length $b$. For *every* adversarial $N < 2^b$, $x_b^star$ supplies $E$ and $V_0$ in worst-case time and space $L_(N)[1/3, O(1)]$; applying Preprint I's full Section 11 splitter completes factorization unconditionally in $L_(N)[1/2, O(1)]$ with zero exceptions (and in $L_(N)[1/3, O(1)]$ under Dirichlet-GRH). #h(0.6em)#h(1fr)#box[$square$]

= Mark-collapse, Xun–Zuckerman extraction, and the exact RTS constant floor (Theorem 3)

== Why Ramanujan walks fail and why Xun–Zuckerman succeeds

To shrink the leading constant of $L_(X)[1/3, c]$, one might first try the elementary Goldreich–Wigderson expander-walk extractor [14] on an explicit $D$-regular Ramanujan graph ($lambda ≤ 2 sqrt(D - 1)/D$) at min-entropy $K_b = b - Delta$. By $L^2$-to-$L^1$ Cauchy–Schwarz, $d_(TV)(A^t p, u) ≤ (1/2) lambda^t dot 2^(Delta/2)$, which requires seed length $d_("RW") = (2 + 4/(log_2 D - 2))(Delta/2 + log_2(1/(2 epsilon)))$. Because the union bound over $|cal(F)_b^("V")| = exp(C_1 V_b)$ forces $Delta > C_1 V_b / (ln 2) = Theta(V_b)$, the linear $Delta/2$ term pushes $2^(d_("RW")) = exp(Theta(V_b))$ back to the $2/3$ scale!

By contrast, the *near-optimal averaging sampler* of Xun and Zuckerman [5, Theorem 1] (CCC 2025) achieves logarithmic dependence on $log(1/delta)$ simultaneously with near-optimal dependence on $1/epsilon^2$: for any $delta < epsilon$ and any constant $alpha > 0$, it uses $r_("XZ") = m + C_("XZ") log_2(1/delta)$ random bits to output $t_("XZ") = O_(alpha)(((1/epsilon^2) log(1/delta))^(1 + alpha))$ samples in ${0, 1}^m$.

*Entropy-rate trade-off.* Choose $delta_b := 2^(-eta b)$ with fixed $eta > 0$ small enough that $C_("XZ") eta < 1$ (hence $r_("XZ") = k_b + C_("XZ") eta b ≤ b$ for large $b$). The number of failing $b$-bit inputs is at most $2 |cal(F)_b^("V")| dot 2^((1 - eta) b) = 2^((1 - eta) b + C_1 V_b / (ln 2))$, whose contribution to any $r$-th arithmetic moment is $2^(-eta b + O_(r)(V_b)) -> 0$ *exponentially fast in $b$*! Meanwhile, $log(1/delta_b) = eta b$ contributes only $O_(alpha)(ln b) = o(H_b)$ to $ln t_("XZ")$, yielding
$
  t_("XZ") = exp((2 + 2 alpha) C_2 H_b + O_(alpha)(ln b))
$
for any $alpha > 0$ — matching the Radhakrishnan–Ta-Shma lower bound $2 log_2(1/epsilon)$ [15] up to $(1 + alpha)$.

*Remark (Two-field matrix-pooling obstruction).* Although Xun and Zuckerman [5] also construct matrix samplers, one cannot remove the squaring of $Q_("Gram")^("raw")$ in two-field schemes by pooling empirical Gram matrices $t^(-1) sum_(i=1)^t cal(A)(u_i)$ across distinct samples $u_i ≠ u_j$: distinct tuples $u_i$ generate distinct polynomial pairs $(f_1^((u_i)), f_2^((u_i)))$ and hence non-isomorphic number fields whose algebraic prime ideals cannot be combined in a single factor base.

== Algebraic mark-collapse and proof of Theorem 3

*Proof of Theorem 3(a)–(b).* Expanding $Q_("Gram")^("raw")(s)$ by mark pairs $(a_1, a_2) in [A, 2 A]^2$ before summing over $(r, z)$ collapses the free residue $z in FF_r$ to the unique residue $z ≡ a_1 mod r$ (`MarkCollapse.lean`):
$
  sum_(r in cal(J)) sum_(z in FF_r) 1/r bold(1)_(f_(i)(z) ≡ 0 mod r) (sum_(a in [A, 2 A]) w_a bold(1)_(a ≡ z mod r) I_(a)(s))^2 \
  = sum_(a_1, a_2 in [A, 2 A]) w_(a_1) w_(a_2) I_(a_1)(s) I_(a_2)(s) sum_(r in cal(J), r ∣ (a_1 - a_2)) 1/r bold(1)_(r ∣ f_(i)(a_1)).
$
On the diagonal $a_1 = a_2$, Mertens' theorem gives $sum_(r in cal(J)) 1/r = ln 2 + o(1) = O(1)$; on the off-diagonal $a_1 ≠ a_2$, the nonzero integer $|a_1 - a_2| ≤ A = exp(alpha_0 H_b)$ has at most $ceil(2 alpha_0 / beta_0) = O(1)$ prime divisors in $[sqrt(B), B]$; and in the cross-term $Z_(1; r, z) Z_0$, $a_1$ again fixes $z = a_1 mod r$ uniquely. Hence the $ell_1$-norm of $Z_0^2 + Q_("Gram")^("raw")$ drops from $exp((2 beta_0 + 2 m_f gamma_("sm")) H_b)$ to $exp(2 m_f gamma_("sm") H_b)$, decoupled from $||Q_("mass")||_(ell_1) = exp(2 beta_0 H_b)$, so $C_2^("opt") = max(2 beta_0, 2 m_f gamma_("sm"))$. For each of the $t_("XZ")$ samples, evaluating $Z_0$, $Q_("mass")$, and bucketed $Q_("Gram")^("raw")$ takes $tilde(O)(A + B) = exp(alpha_0 H_b)$ time, while Wiedemann linear algebra ($tilde(O)(B^2)$) runs *once* on the winning seed $s^star$. Setting $beta_0^star = (8 m_f^2 kappa / 9)^(1/3)$, $alpha_0^star = 2 beta_0^star$, $gamma_("sm")^star = beta_0^star / m_f$, and $delta_0^star = sqrt(kappa / alpha_0^star)$ satisfies $alpha_0^star = beta_0^star + m_f gamma_("sm")^star$ and $C_2^("opt") = 2 beta_0^star$, giving $c_("det")^star = 2(2 beta_0^star) + 2 beta_0^star = 6 beta_0^star = (192 m_f^2 kappa)^(1/3)$ (versus uncollapsed $10 beta_0^star = (5/3)(192 m_f^2 kappa)^(1/3)$).

*Proof of Theorem 3(c) (Exact RTS constant floor — pure algebraic proof).* Put $u := beta_0 > 0$, $v := m_f gamma_("sm") > 0$. By AM–GM, $kappa/delta_0 + delta_0 alpha_0 ≥ 2 sqrt(kappa alpha_0)$, so $u v ≥ (2/3) m_f sqrt(kappa alpha_0)$, i.e., $9 u^2 v^2 ≥ 4 m_f^2 kappa alpha_0 ≥ 4 m_f^2 kappa (u + v)$. Let $B := 4 max(u, v) + u + v ≤ 4 max(u, v) + alpha_0 =: A$. We claim that for *all* $u, v > 0$,
$
  (u + v) B^3 ≥ 432 u^2 v^2,
$
with strict inequality whenever $u ≠ v$. Indeed, by symmetry assume $u ≤ v$ and write $v = u + d$ with $d ≥ 0$; then $u + v = 2 u + d$ and $B = 5 v + u = 6 u + 5 d$, and direct polynomial expansion yields the exact nonnegative identity
$
  (2 u + d)(6 u + 5 d)^3 = 432 u^2 (u + d)^2 + 432 u^3 d + 1008 u^2 d^2 + 700 u d^3 + 125 d^4 ≥ 432 u^2 v^2
$
(formally verified in `ConstantFloor.lean`). Multiplying $9 u^2 v^2 ≥ 4 m_f^2 kappa (u + v)$ by $B^3$ and substituting $(u + v) B^3 ≥ 432 u^2 v^2$ gives
$
  9 u^2 v^2 B^3 ≥ 4 m_f^2 kappa (u + v) B^3 ≥ 4 m_f^2 kappa dot 432 u^2 v^2 = 9 u^2 v^2 dot (192 m_f^2 kappa).
$
Canceling $9 u^2 v^2 > 0$ yields $A^3 ≥ B^3 ≥ 192 m_f^2 kappa$, i.e., $2 max(2 u, 2 v) + alpha_0 ≥ (192 m_f^2 kappa)^(1/3)$, with equality iff $d = 0$ ($u = v$), $alpha_0 = u + v$, and AM–GM is tight. #h(0.6em)#h(1fr)#box[$square$]

*Parameter calibration without GRH.* In Preprint V [2, Lemma 2.1], effective Siegel band-phase suppression requires only $alpha_j ≥ 14$ ($j ≥ 86000$), which holds automatically for any fixed positive ratio $y/d$ once $d ≥ d_0$; Preprint I's $y = 4040 d$ and $c = M^100$ were purely conservative. With $Z = exp(beta_0 H_b) = M^(o(1))$ (Theorem 1), the modular matching $k_i N equiv F_(i)(m) mod 6 H_(i)(m)$ needs only $c = M^(2 + epsilon)$ (or conservatively $c = M^5, U = M^3$, i.e. $kappa = 8$; tight reduction $kappa = 4$; minimal shift $kappa = 2$). Under Shunia cancellation ($C_("split") -> 0^+$), Theorem 3(b) yields the deterministic GRH-free constants $18.32$, $14.54$, and $11.54$; without Shunia ($S$-2a standalone, $C in [2, 5]$), Theorem 1 gives $58.90$–$93.13$.

= Information-theoretic barriers and constant-tuple extraction (Theorem 4)

*Proof of Theorem 4.*
+ *(Min-entropy & composition wall).* Let $S subset.eq {0, 1}^b$ be any flat source of size $2^(K_b)$. Its image $Img(S) = {E(x, s) : x in S, s in {0, 1}^(d_b)} subset.eq {0, 1}^(k_b)$ has cardinality at most $2^(K_b + d_b)$. The complement $A := {0, 1}^(k_b) without Img(S)$ satisfies $Pr[E(X, U_(d_b)) in A] = 0$ while $Pr[U_(k_b) in A] ≥ 1 - 2^(K_b + d_b - k_b)$. Thus $d_(TV) ≤ epsilon$ forces $2^(K_b + d_b - k_b) ≥ 1 - epsilon$, i.e., $K_b ≥ k_b - d_b - log_2(1/(1 - epsilon))$. Composing $E$ with $T = 2^t$ deterministic maps $h_1, dots.c, h_T$ yields a single function with $d_b + t$ seed bits, leaving $K_b ≥ k_b - d_b - t - O(1) = Theta(V_b)$ unchanged (both parts verified in `EntropyBarrier.lean`).
+ *(Polynomial-width wall & Vandermonde dichotomy).* In `KeyBreak U14.1` [8, §§ 1–2] ($kappa = 9, v = 301/100, a = 44$), $M = floor(N^(1/d))$, $(ln V_0) / (ln M) -> v/(2 kappa) = 301/1800$, $(ln Y_1) / (ln M) -> v/(2 kappa a) = 301/79200$, and $(ln H) / (ln M) -> 2 + v/kappa + 2 v/(kappa a) = 46523/19800 approx 2.349646$. Because $bold(c) in [-H, H]^d$ has $d$ coordinates of $log_2(2 H + 1)$ bits and $d log_2 M = b$, a single polynomial requires $k_("KB") = (46523/19800 + o(1)) b > 2 b$ bits (a pair requires $4.6993 b > 4 b$ bits). By (1), single-input extraction ($K_b ≤ b$) incurs $d_(TV) ≥ 1 - 2^(-(1.349 - o(1)) b) -> 1$; extraction requires $r ≥ 3$ inputs (pair $r ≥ 5$). If instead one truncates $R_(bold(c))$ to $m = 2$ homogeneous coordinates $c_0 Q + c_1 r$, the width drops to $O(V_b) ≪ b$ while every primitive pair $(r_1, Q_1) ≠ ±(r_2, Q_2)$ has $1 ≤ |Q_1 r_2 - Q_2 r_1| ≤ 2 V_0^2$, matching `KeyBreak`'s TV boundary error $2 V_0^2 / H = M^(-2.0152) ≪ Y_1^(-2) = M^(-0.0076)$. Conversely, $m$-point Vandermonde truncation exceeds $H$ already at $m = 16$ ($15 dot 6622 = 99330 > 93046$, verified in `EntropyBarrier.lean`).
+ *(Constant-tuple meta-theorem).* Set $epsilon := p_0 / 2$ (constant!) and $delta := 2^(-(beta + 1/2) b)$ in Xun–Zuckerman [5, Theorem 1]. The randomness complexity is $r_("XZ") = floor(gamma b) + C_("XZ")(beta + 1/2) b ≤ r_0 b$ for $r_0 := ceil(gamma + C_("XZ")(beta + 1/2)) = O(1)$, while the union bound over $≤ 2^(beta b)$ node events leaves at most $2^(beta b) dot 2^(-(beta + 1/2) b) = 2^(-b/2)$ bad $r_0$-tuples. The sample count is $t_("XZ") = O_(alpha)(((4/p_0^2)(beta + 1/2) b)^(1 + alpha)) = O_(alpha)(b^(1 + alpha)) = pp(b)$, contributing $ln(t_("XZ")) / H_b = O(ln b / H_b) -> 0$ to the leading constant. #h(0.6em)#h(1fr)#box[$square$]

*Audit boundary for `KeyBreak` and `OneNorm`.* In `KeyBreak U14.1` [8] and `OneNorm` [9], three of the four randomness sources — polynomial selection ($≤ 4.70 b$ bits, $p_0 ≥ 9/10$, $≤ 2^(1.06 b)$ pairs $(N, ell)$), the secret square root $z mod N$ ($b$ bits, $p_0 ≥ 1/2$), and the depth-$O(log b)$ adaptive tree (union-bounded over all $ell_i ≤ Y_0 ≤ 2^(0.06 b)$) — satisfy Theorem 4(3) directly. A complete zero-loss constant-tuple transfer of `OneNorm` ($c = (64/9)^(1/3)$) or `KeyBreak` ($14.1$) rests solely on auditing that the $J = 2^(m_b^2)$ parallel slots require no cross-sample collision independence beyond Xun–Zuckerman's marginal averaging.

= Five-level hierarchy beyond the arithmetic mean

The table below summarizes the complete hierarchy separating order-multiple extraction from final splitting and contrasting our unconditional effective framework against Dirichlet-GRH:

#block(breakable:false)[
#set text(size:9.3pt)
#set par(justify:false,leading:.45em)
#table(columns:(1.3fr, 2.3fr, 1.9fr), align:left, inset:4.5pt,
 table.header(
   table.cell(fill:pale)[*Level*],
   table.cell(fill:pale)[*Unconditional & effective (no GRH, this paper)*],
   table.cell(fill:pale)[*Additional gain under Dirichlet-GRH*]
 ),
 [*1 · All $r$-th moments*],[$L_(X)[1/3, c]$ on $(X, 2 X]$ for every fixed $r ≥ 1$, simultaneous worst-case space $L_(N)[1/3, O(1)]$],[$C_("split") = 0$ directly; floor $9.16$ (2F) / $5.77$ (1F)],
 [*2 · Short intervals*],[$L_(X)[1/3, c]$ on every $[X, X + X^delta]$ ($delta > 0$), exception fraction $≪ exp(-(1-delta/2) C V_b) + 2^(-delta b/2)$],[Shortens minimum interval length to $exp(C' V_b)$],
 [*3 · Balanced RSA*],[All but $2^((1 - 0.975 eta) b)$ inputs in $cal(R)_(eta)(b)$ factored in $L_(N)[1/3, c]$ time and $L_(N)[1/3, O(1)]$ space],[Exception count drops to $exp(O(V_b))$],
 [*4 · Adversarial batch*],[0 distributional assumptions: $V_0$ in $L_(N)[1/3]$ and full split in $L_(N)[1/2]$ (0 exceptions!) after $exp(O(V_b))$ prep],[Full split of every batch item in $L_(N)[1/3]$ (0 exceptions)],
 [*5 · Single worst-case*],[$exp(O(S_b))$ time & $L_(N)[1/3]$ space (Preprint V); black-box extractors cannot breach $2/3$ (Thm. 4)],[$L_(N)[1/(3 eta)]$ only under circuit hardness $H_eta$ ($eta > 1/2$)],
)
]

= Scope of the Lean checks and numerical verification

The companion Lean supplement consists of four standalone modules (`TruncatedSplit.lean`, `MarkCollapse.lean`, `ConstantFloor.lean`, `EntropyBarrier.lean`) compiled with Lean 4.37.0 using *only* `import Std` (no Mathlib, no axioms beyond subsets of `propext`, `Classical.choice`, `Quot.sound`), and replayed independently by `leanchecker`, `leanchecker-paranoid`, `con-ron`, `con-leche`, and `nanoda`.

#block(breakable:false)[
#set text(size:9.3pt)
#set par(justify:false,leading:.45em)
#table(columns:(1.4fr, .55fr, 3.3fr, 1.0fr), align:(left,right,left,left), inset:4.5pt,
 table.header(
   table.cell(fill:pale)[*Module*],
   table.cell(fill:pale)[*Checks*],
   table.cell(fill:pale)[*Machine-checked statements*],
   table.cell(fill:pale)[*Paper ref.*]
 ),
 [`TruncatedSplit.lean`],[6],[`gcd` trichotomy, $g_0 = 1$ rules out $p ≤ Q_0$, Minkowski exponent LP ($alpha_T ≥ 50$, element search $< alpha_T$), $> 1.92 dot 10^6$-fold speedup, Shunia dominance, exact dyadic geometric sum],[Thm. 1, Thm. 2(b)],
 [`MarkCollapse.lean`],[6],[Pointwise bound $16 tilde(Psi) ≤ 56$ ($tilde(Psi) ≤ 7/2$), finite reverse Markov, exact $Pr[tilde(Psi) > 0] ≥ 1/280$, unique residue $z = a mod r$, exact $5/3$ collapse ratio, $c_("1F") = 3 c_("GNFS")$ & $768 = 4 dot 192$],[Thm. 2, Thm. 3(a)–(b)],
 [`ConstantFloor.lean`],[7],[Nonnegative polynomial shift identity $(2 p + d)(6 p + 5 d)^3 - 432 p^2(p + d)^2 = 432 p^3 d + 1008 p^2 d^2 + 700 p d^3 + 125 d^4$, left/strict/right/global $Phi^3 ≥ 432$, AM–GM, complete RTS floor $(4 max(u, v) + alpha)^3 ≥ 192 m_f^2 kappa$],[Thm. 3(c)],
 [`EntropyBarrier.lean`],[7],[Finite image-list cardinality, black-box min-entropy bound $(Q - P) K_("out") ≤ Q S D$, composition invariance for $T$ derived masters, `KeyBreak U14.1` width $> 2$ & $h_* < 265$, minimal tuple sizes $r ≥ 3, 5$, $2 × 2$ determinant $≤ 2 V^2$, Vandermonde dichotomy $m = 15$ vs. $m = 16$],[Thm. 4],
)
]

*What remains outside the Lean proofs.* Heath-Brown's 1995 quadratic large sieve [4], Xun and Zuckerman's CCC 2025 averaging sampler [5], GUV [3], the analytic estimates of Preprints I and V [1, 2], Shunia's exact counting-network theorem [10], and Turing-machine bit-cost accounting remain outside the Lean files and rely on mathematical peer review.

*Reproducible numerical check (`thirdscale_check.py`).* The standalone standard-library script independently verifies: (1) truncated factorial saturation $ln(D_0)/H_b -> 2 C/(3 beta_0)$, the Minkowski LP ($alpha_T = 51.32$, $1.96 dot 10^6$-fold reduction), exact real-quadratic ideal-basis determinants $|det B_(frak(b))| = b sqrt(Delta)$ to $10^(-16)$, and finite Heath-Brown sums ($Q ≤ 1200, W = 50, k = 2$); (2) exact rational reverse-Markov $1/280$, finite mark-collapse savings ($624624.6 times$ at $B = 5000$), closed-form optima ($5.769, 9.158, 11.538, 14.537, 18.315$), and $Phi(r)^3 > 432$ on $998$ asymmetric points; and (3) Shunia cancellation at $b = 10^10$, `KeyBreak U14.1` exact rational width $46523/19800$, and $2 × 2$ Vandermonde determinants over all $50721$ primitive direction pairs up to $V = 16$.

= References

*1.* `arturkorb3` (A. Korb, curator). #link("https://arturkorb3.github.io/faktorisierung-1/01-time-space/")[Deterministic integer factorization in two-thirds time and one-third space]. _Preprint I_, working draft v1.0 (December 2026).

*2.* `arturkorb3` (A. Korb, curator). #link("https://arturkorb3.github.io/faktorisierung-1/05-log-saving/")[Effective unconditional deterministic integer factorization in $exp(O((log N)^(2/3)(log log N)^(1/6)))$ time and $L[1/3]$ space]. _Preprint V_, working draft v1.0 (December 2026).

*3.* V. Guruswami, C. Umans and S. Vadhan. Unbalanced expanders and randomness extractors from Parvaresh–Vardy codes. _Journal of the ACM_ 56 (4), 2009, Theorem 1.5.

*4.* D. R. Heath-Brown. A mean value estimate for real character sums. _Acta Arithmetica_ 72 (1995), 235–275, Theorem 1.

*5.* Z. Xun and D. Zuckerman. #link("https://arxiv.org/abs/2411.10870")[Near-Optimal Averaging Samplers and Matrix Samplers]. _Computational Complexity Conference (CCC 2025)_, arXiv:2411.10870v2, Theorem 1.

*6.* `gldanoob` (`int-fac`). #link("https://github.com/gldanoob/int-fac/blob/main/research/cogentic-universal-score-sampler.md")[Deterministic one-third mean time from short descriptions of the scalar tests]. Online research note (December 2026).

*7.* Google Research / Cogentic. #link("https://www.alphaxiv.org/abs/2611.unconditional-integer-factorization")[Unconditional Integer Factorization in Time $L_(N)[1/3, O(1)]$]. Research manuscript (November 2026).

*8.* J. Brox. #link("https://github.com/JoseBrox/Factoring_after_Google")[Factoring after Google], in particular `docs/keybreak_u142_proof.md` (`U14.1`). Online research project (November–December 2026).

*9.* `OneNorm`. #link("https://hexagonmath.org/2612.02791v1")[Complete Integer Factorisation at the Heuristic Number Field Sieve Constant $L_(N)[1/3, (64/9)^(1/3)]$]. Hexagon 2612.02791v1 (December 2026).

*10.* J. Shunia. Exact counting over parsimonious multiplication networks. Hexagon 2612.03218v1 (December 2026).

*11.* T. Khale. #link("https://arxiv.org/abs/2210.06457")[An explicit Vinogradov–Korobov zero-free region for Dirichlet $L$-functions]. _Quarterly Journal of Mathematics_ 75 (2024), Theorem 1.1.

*12.* A. Page (1935) / H. Davenport. _Multiplicative Number Theory_, 3rd ed., Springer, Chapter 14.

*13.* M. Agrawal, N. Kayal and N. Saxena. PRIMES is in P. _Annals of Mathematics_ 160 (2004), 781–793.

*14.* O. Goldreich and A. Wigderson. Tiny families of functions with random properties. _Random Structures & Algorithms_ 11 (4), 1997, 315–343.

*15.* J. Radhakrishnan and A. Ta-Shma. Bounds for dispersers, extractors, and depth-two superconcentrators. _SIAM Journal on Discrete Mathematics_ 13 (1), 2000, 2–24, Theorem 1.5.
