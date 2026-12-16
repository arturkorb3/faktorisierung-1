// Standalone preprint style. Only fonts bundled with Typst are required.
#let ink = rgb("#172c39")
#let accent = rgb("#005951")
#let muted = rgb("#455969")
#let pale = rgb("#e3eae9")
#let sans = "Libertinus Serif"
#let layout(body) = {
  set document(author: "arturkorb3 (Artur Korb) · Project curator", title: "Rank certificates for modular relations via capped cubes and local decoding", keywords: ("integer factorization", "number theory", "preprint"), date: datetime(year: 2026,month:12,day:16))
  set page(paper: "a4", margin: (left:24mm,right:24mm,top:25mm,bottom:23mm),
    header: [
      #set text(size:8.7pt, fill:muted)
      #text(fill:accent,weight:"bold",tracking:.75pt)[FAKTORISIERUNG 1   /   #"III"]
      #h(1fr) #"Rank certificates and local decoding"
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
#paper([Rank certificates for modular relations via capped cubes and local decoding], [
  Suppose a collection of modular relations is indexed by powers of a common base. After removing small factors, each relation retains two auxiliary factors. We bound the dimension of the power information surviving elimination of all the factors. If the count for each target is capped at $K$, the error term is controlled by the total vertex capacity times $O(log(2K))$, even when the number of vertices is much larger than $K$. We give a finite formula, examples testing its sharpness, and a deterministic application to ordinary lifts of power residues. A character estimate calibrates the test for almost every common multiplier at each fixed balanced semiprime. The required lower bound at multiplier one remains open. For more than two auxiliary factors we give an elementary entropy estimate and a reduction from rational relations to binary locally decodable codes.
])

#let rk = math.op("rank")
#let ent = math.op("Ent")

#let sq = [#h(.22em)□]


= The problem and the main bound

Can a large collection of partial factorizations force an exact multiplicative relation? Consider the following special case. For a modulus $N$, fix a unit $a$ and form the residues $a^(L^j)$, for $1 ≤ j ≤ J$. For each residue inspect several positive integer representatives. Keep a representative if removing the small prime factors leaves the product of two distinct primes in a chosen auxiliary set. Join those primes by an edge of color $j$. When the number of consecutive representatives is smaller than every auxiliary prime, each color is a matching. Thus within one color no nonempty set of edges can cancel its auxiliary prime valuations. Different colors can nevertheless yield an exponent $E>0$ with $a^E equiv 1 mod N$.

We prove a sufficient condition for this to happen. The condition involves only capped counts by color and bounds on the number of incidences at a vertex in any one color. It does not prescribe which pairs of primes have to occur. Our method first removes a basis of the color columns modulo the auxiliary columns. The remaining relations impose an edge problem on a binary cube. The cap survives this reduction, which permits a bound in terms of the cap even for a very large cube.

== Matrix model

Let $cal(E)$ be a finite list of observations. Each observation $e$ carries a color $j(e) in {1,...,J}$ and a sign $sigma_e in {-1,1}$. The row of $A$ at $e$ is $sigma_e$ times the $j(e)$-th unit vector. Matrices $D,C$ have the same row index set, with integer entries. We call $D$ the auxiliary matrix and $C$ the correction matrix. All ranks are over $QQ$. Define
$
 Delta = rk[D,C,A] - rk[D,C], quad r ≥ rk C.                    quad (1)
$
Here brackets indicate horizontal concatenation. Equivalently, $Delta$ is the dimension of the space of $z^top A$ with $z^top D=z^top C=0$. This follows by subtracting the dimensions of the two left kernels. Deleting rows can only decrease this dimension, since any remaining annihilator extends by zeros.

First suppose that $D$ is the unsigned incidence matrix of a loopless multigraph. Each row has a one at the two endpoints and zero elsewhere. Let $c_v$ be a nonnegative integer bounding the degree of vertex $v$ within each color, with multiplicity. Write $M=sum_v c_v$, $E_j=|{e:j(e)=j}|$, and set
$
 S_K=sum_(j=1)^J min(E_j,K) quad (K in ZZ, K≥1).
$
For integers $t,m≥0$ put $x_+=max(x,0)$ and define
$
 2P_(t)(m) = 2(m-1)_+ + sum_(i=1)^t (m-2^i)_+.                  quad (2)
$
All logarithms with subscript 2 are binary. Other logarithms are natural.

*Theorem 1 (capped rank certificate).* For $t=ceil(log_(2)(2K))$,
$
 S_K ≤ (r+Delta)K + (P_(t)(2M))/2.                              quad (3)
$
If the graph is bipartite, the last summand can be replaced by $P_(ceil(log_2 K))(M)$. In particular the cost in (3) after removing $(r+Delta)K$ is at most $(t+2)M/2$. For $m≥2^t$ the exact value is $P_(t)(m)=(t+2)m/2-2^t$.

This estimate is finite and makes no distributional assumptions. It also applies to a selected sublist with capacities recomputed on that sublist. Section 3 gives extremal examples. Section 4 describes the deterministic arithmetic consequence and Section 5 the separate question of how often the sufficient count occurs. Sections 6 and 7 treat rows with more than two nonzero auxiliary entries.

== Context

The use of disjoint pairs to recover a coordinate is closely related to the approach of Goldreich, Karloff, Schulman and Trevisan #link("https://eccc.weizmann.ac.il/report/2001/080/")[[1]] to linear locally decodable codes. The ordinary edge bound for a subset of a cube follows by splitting a coordinate and counting the edges between the two faces. We keep track of the cap on those edges throughout the splitting argument. For odd query numbers our second method uses the general binary code bound of Janzer and Manohar #link("https://arxiv.org/pdf/2411.14276v2#page=4")[[2]]. In particular it allows our encoding of rational labels to be nonlinear.

= Elimination and the capped cube

*Lemma 2 (deletion).* At most $r+Delta$ colors can be removed, together with all their rows, so that on the remaining rows each remaining color column belongs to the column space of $D$ restricted to these rows.

*Proof.* Let $u=rk[D,A]-rk D$. Then $u ≤ r+Delta$, since $rk[D,A]≤rk[D,C,A]$ and $rk[D,C]-rk D≤r$. Choose $u$ color columns whose images are a basis modulo the column space of $D$. Every other color column is a linear combination of those columns and the columns of $D$. Deleting the rows of the selected colors makes the selected columns vanish and preserves the asserted representations. #sq

In fact the exact correction charge
$
 r_* = rk[D,C]-rk D - (rk[D,A,C]-rk[D,A])
$
satisfies $0≤r_*≤rk C$ and $u=r_*+Delta$. The first inequality follows because the dimension added by $C$ can only decrease upon enlarging the initial space. Thus one may use $r_*$ in place of $r$ in (3) for the matrix to which Lemma 2 is applied. This refinement concerns observed data. In applications one must still choose the exponent spacing using an upper bound known in advance.

== A discrete convexity argument

Consider the binary words of length $s$. Assign a nonnegative integer mass $m_x$ to each word $x$, of total $m$. Multiple copies of an edge in direction $i$ are allowed between words that differ only at $i$. They consume one unit at each endpoint in that direction. An endpoint may consume its full mass again in other directions. Assume that the total number of edges in each direction is at most $K$.

*Lemma 3 (weighted cube).* For every $t ≥ 0$ with $K≤2^t$, the number of edges is at most $P_(t)(m)$, counting multiplicities.

*Proof.* The positive parts in (2) give nondecreasing first differences. Consequently, if $a≤b$,
$
 P_(t)(a+b)-P_(t)(b) ≥ P_(t)(2a)-P_(t)(a).
$
For integer $a≥0$ the terms in the doubled argument telescope to
$
 P_(t)(2a)=2P_(t)(a)+min(a,2^t).                                  quad (4)
$
At $t=0$ this is the identity $(2a-1)_+=2(a-1)_++min(a,1)$. To pass from $t$ to $t+1$, add $(a-2^t)_+ -(a-2^(t+1))_+$ to the difference between the two sides before the minimum is added. This changes $min(a,2^t)$ into $min(a,2^(t+1))$.

Split at the first coordinate and order the two faces to have total masses $a≤b$. At most $min(a,b,K)$ edges cross, and the same cap holds in both subproblems. By induction on $s$, starting with no edges in dimension zero, the edge count is at most
$
 P_(t)(a)+P_(t)(b)+min(a,b,K) ≤ P_(t)(a+b).
$
The last inequality uses (4). Summing the geometric sum of powers of two in (2), or using induction on $t$, gives $2P_(t)(m)=(t+2)m-2^(t+1)$ for $m≥2^t$. The upper bound $2P_(t)(m)≤(t+2)m$ holds for every $m$. #sq

== The map from rational labels to a cube

*Proof of Theorem 1.* Keep exactly $min(E_j,K)$ rows per color. Apply Lemma 2 on this list. Its rank gain is at most the original $Delta$, so at most $(r+Delta)K$ retained rows are lost. Write $s$ for the number of remaining colors, renumbered only for the proof. There are vectors $x_v in QQ^s$ satisfying
$
                  x_v+x_w=sigma_e e_(j(e))                     quad (5)
$
for each remaining edge with endpoints $v,w$, by reading the coefficients in the representations supplied by the lemma. For the refinement using $r_*$ of the original matrix one may instead apply the deletion to the original rows before taking the cap.

Create two copies per vertex, with labels $x_v$ and $-x_v$ and capacity $c_v$ on each. Each edge gives two edges between copies, one from $x_v$ to $-x_w$ and the other from $x_w$ to $-x_v$. In each case the label difference is a signed unit vector. Apply the floor function coordinate by coordinate and reduce the resulting integers modulo two. Adding or subtracting one changes the parity of the floor, including for negative rational inputs. Thus each edge changes exactly its own coordinate. This step avoids reducing any rational denominator modulo two.

Combine copies with equal bit words by summing their capacities. The total mass is $2M$, and each direction has at most $2K$ edges. The degree constraint in a single direction holds after combining because it held at each copy. Apply Lemma 3 and divide by two. This yields (3). For a bipartite graph negate the labels only on one side, then apply Lemma 3 without duplication. #sq

A second bound is useful when there are few active vertices. If their number is $v_0≥1$, the number of remaining edges after deletion is at most $(M log_(2)(2v_0))/2$. More precisely, the minimum of this expression and $(P_(t)(2M))/2$ can be used in (3). Indeed, between two adjacent words the multiplicity cannot exceed the smaller of their masses. Sum this minimum by considering the sets of words of mass at least $i$ for all positive integers $i$. A set of $u$ words has at most $(u log_2 u)/2$ internal edges. To see it, split into sets of sizes $a≤b$. The cross term is at most $a$. The inequality
$
    a log_2 a + b log_2 b + 2a ≤ (a+b)log_(2)(a+b)
$
follows from concavity of binary entropy on $[0,1/2]$ and its endpoint values, with $0 log_2 0=0$. Induction now gives the claim. Each layer has at most $2v_0$ words and the sum of layer sizes is $2M$. For a bipartite graph this gives $(M log_(2)(v_0))/2$.

= Sharpness and the effect of deleting colors

*Proposition 4 (signed equality).* There are signed examples with $c_v=1$, $r=Delta=0$, and arbitrarily large $K$ attaining (3).

*Proof.* Let $s≥3$ be odd. Use as vertices the $2^(s-1)$ sign vectors in $lr({-1/2,1/2})^s$ with an even number of negative coordinates. In color $j$ match each vertex to the one obtained by reversing every sign except the $j$-th. This is a fixed-point-free involution preserving the vertex set. The sum of the two vectors equals $e_j$ or $-e_j$ and supplies the edge sign. Hence (5) holds on all edges and $Delta=0$ with no correction columns. Here $M=2^(s-1)$, $K=2^(s-2)$ and $t=s-1$. There are $s K=(P_(t)(2M))/2$ edges. #sq

*Proposition 5 (positive signs).* Even with all signs positive and unit vertex capacities, there are families with $Delta=0$ for which the capped count is
$
                   r K + Omega(M log(2K)).
$
One can take arbitrarily large $K$ and $M/K$ simultaneously.

*Proof.* Take all $d$-subsets $U$ of a $(2d+1)$-element set, with $d≥1$. Join disjoint sets and color each edge by the one coordinate they omit. A vertex has exactly one neighbor of color $j$ if it omits $j$, and none otherwise. Assign to $U$ the rational vector $(1/2) bold(1)-bold(1)_U$. This gives (5) with positive signs. There are
$
 m_d=binom(2d+1,d) quad "vertices and" quad
 k_d=1/2 binom(2d,d) quad "edges per color".
$
The number of edges is $(m_(d)(d+1))/2$. For any $K≥1$ choose the largest $d$ with $k_d≤K$. Consecutive $k_d$ have ratio less than four, $m_d< 4k_d$, and $d+1$ is at least a constant times $log(2K)$, since $K< k_(d+1)≤2^(2d+1)$.

For $M≥8K$ reserve $2K$ vertices. On the other vertices use $floor((M-2K)/m_d)$ disjoint copies of this graph with disjoint sets of colors, and pad with isolated vertices. The used copies have at least $(M-2K)/2$ vertices in total. For $r$ fresh colors put one perfect matching of each color on the reserved vertices, allowing edges of different colors to coincide. Take their color columns as the $r$ correction columns. Embed the labels of each old copy in the full coordinate space and give the reserved vertices label zero. Every old color column lies in the span of $D$, every new one in that of $C$, and $Delta=0$. #sq

These examples concern rational incidence data. A graph arising from arithmetic lifts has additional constraints. The examples establish a limit on the general combinatorial estimate, without asserting a lower bound for integer factorization.

== Selecting a cap from the observations

Let $E_((1)) ≥ dots.h ≥ E_((J))$ be the sorted counts. For every integer $h≥0$,
$
 max_(0≤K≤max_j E_j) (S_K-h K)=sum_(j>h) E_((j)),           quad (6)
$
where the maximum is over integers and $S_0=0$. In fact each of the first $h$ counts contributes at most $K$ and each remaining count contributes at most its own value. Equality holds for $h< J$ at $K=E_((h+1))$ and otherwise at zero.

In the full graph, the deletion in Lemma 2 leaves at most $(M log_(2)(2v_0))/2$ edges. Thus (6) also shows that $sum_(j>r+d) E_((j))>(M log_(2)(2v_0))/2$ forces $Delta>d$ for integers $r,d≥0$. The capped potential gives another sufficient condition by directly testing (3) at each $K$. Its upper bound depends on $K$, so one should retain that dependence when optimizing the count.

= From rational rank to a deterministic order certificate

Write $G=(ZZ\/N ZZ)^times$, where $N≥3$. All bases used in the next lemma are known units modulo $N$. A failed unit test with a proper gcd already factors $N$. Matrices $D,C,A$ have the same meaning as in (1), allowing general auxiliary rows. Concatenate the columns of $D,C$ in a matrix $T$.

*Lemma 6 (exponent extraction).* Let the observations satisfy
$
              g a^(sigma_e L^(j(e))) equiv
                     product_i b_i^(T_(e i)) mod N             quad (7)
$
with $j(e)≥1$. Here $g$ is common to all rows. Assume that the constant column belongs to the rational column span of $T$, that $rk T≤R$, and that its rows have $ell^1$ norm at most $H_0≥2$. Fix the integer $L$ before forming the observations, with
$
                         L>2(R+1)H_0^(R+1).                   quad (8)
$
Then $Delta>0$ suffices to compute an explicit integer $E>0$ with $a^E equiv 1 mod N$. The computation is deterministic and polynomial in the matrix dimensions, $J$, the input bit lengths, and $log L$.

*Proof.* Let $s=rk T$. Choose $s$ independent rows and $s$ columns forming a nonsingular submatrix on those rows. Express each remaining row in terms of these rows, and clear the denominator by the determinant of that submatrix. The resulting integer dependencies span the left kernel over $QQ$, as each has a different nonpivot position with a nonzero coefficient. At least one such dependency $z$ satisfies $z^top A≠0$. Every nonzero coefficient is a signed determinant of order $s$ and hence at most $H_0^s$ in absolute value by the row norm bound. This includes the convention of determinant one in order zero.

The constant column implies $sum_e z_e=0$. Put $h=z^top A$, so that $|h_j|< L$ by (8). Raising (7) to the powers $z_e$ and multiplying cancels both the auxiliary factors and $g$. If $j_0$ is the smallest position with nonzero $h_(j_0)$, then $sum_j h_j L^j$ divided by $L^(j_0)$ is nonzero modulo $L$. Consequently
$
                        E=abs(sum_j h_j L^j)>0
$
annihilates $a$. The exponent has $O((J+1)log L+log(2J))$ bits. To find the pivot matrix one may perform exact elimination, reducing fractions at each step. After eliminating any nonsingular pivot block, a remaining entry is the determinant of the block bordered by its row and column divided by the pivot determinant, by the block determinant identity. Thus the rational sizes remain polynomial by the same determinant estimate. Computing the dependencies by determinants, forming $E$ and verifying the modular equality all take polynomial bit time. #sq

For graph incidences, $D bold(1)=2 bold(1)$, so the common multiplier cancels automatically. For a general auxiliary representation include an extra column of ones in $C$ with base one if needed. The numerical size of $L^J$ can be very large even when its bit length is manageable. Changing $L$ changes the arithmetic data. Lemma 6 does not preserve the number of successes under such a change.

== A test with ordinary lifts

Let $B≥2$ be an integer. A positive integer is $B$-smooth if every prime divisor is at most $B$, including the empty product one. Let $cal(P)$ be a given set of $v≥2$ distinct primes greater than $B$, all coprime to $N$. Write $r=pi(B)$ for the number of primes at most $B$. Fix a positive integer $U$ and define
$
 w_j=[g a^(L^j)]_N, quad x_(j,l)=w_j+l N,
 quad 0≤l< U, quad 1≤j≤J,                                  quad (9)
$
where the representative is the least positive one. Use $R=v+r$, $H_0=2+ceil(log_(2)(U N+1))$ in (8), for instance taking the smallest admissible integer $L$.

Strip the largest $B$-smooth factor from each $x_(j,l)$. Count one success if the remainder is a product of two distinct primes in $cal(P)$. Let $E_j$ count these successes for $j$. For any such row the exponents of the small factor give $C$, and the two auxiliary primes give the endpoints in $D$. This is an instance of (7) with positive signs.

*Theorem 7 (lift criterion).* In the preceding construction put
$
            M=sum_(p in cal(P)) ceil(U/p), quad
            t=ceil(log_(2)(2K)).
$
For each positive integer $K$ one has
$
 Delta ≥ (S_K - (P_(t)(2M))/2)/K -r.                            quad (10)
$
A positive right side produces the order certificate of Lemma 6. This implication holds for the prescribed value $g=1$.

*Proof.* For fixed $j,p$ with $p in cal(P)$, divisibility by $p$ selects one residue class of $l$ modulo $p$ since $p$ does not divide $N$. Thus the capacity $ceil(U/p)$ is valid. Each $x_(j,l)$ is less than $U N$, so the stated bound on the row norm holds. Apply Theorem 1 and then Lemma 6. #sq

In particular, when $U< min cal(P)$ the edges of each color form a matching. If $v=O(r)$, then for any fixed $epsilon>0$ a sufficiently large *constant* $K$ makes $S_K>(1+epsilon) r K$ sufficient by (10), since $(P_(t)(2v))/(2K)=O((v log(2K))/K)$. A bound depending only on the total number of vertices in the logarithm would not give this conclusion at fixed cap. The elementary bound $Delta≥|{j:E_j>0}|-v-r$ is a separate alternative when there are very few auxiliary vertices.

When $ln B=Theta(sqrt(ln N ln ln N))$ and $U,J,v$ and the largest auxiliary prime are bounded by fixed powers of $B$, the entire test takes $B^(O(1))$ bit operations. Indeed one can enumerate the primes and perform all smoothness and auxiliary membership checks by trial division. The exponent spacing in (8) can be met with polynomially many bits in $B$. Modular powering, elimination, and the final check have the stated cost. Testing more than one $K$ on the same observations does not require changing the powers.




= Calibration of the lift criterion

The distinction between averaging over a multiplier and solving the problem for a prescribed multiplier is important. We first keep $N$ fixed. In this section $N=p_1 p_2$ with primes $3 < p_1 < p_2 < 2p_1$, $n=floor(log_2 N)+1$, and $G=(ZZ\/N ZZ)^times$. We use the explicit analytic hypothesis
$
 abs(sum_(p ≤ x, p " prime") chi(p)) ≪ sqrt(x) ln^(4)(2N x)
       quad (x≥3, chi ≠ 1) .                                quad (11)
$
It is uniform over the nonprincipal Dirichlet characters modulo $N$, including induced characters. Only the estimates in this section require (11).

For example, (11) follows under Dirichlet GRH by the primitive character estimate at frequency zero in Lagarias and Soundararajan #link("https://arxiv.org/pdf/1102.4911#page=21")[[3, Lemma 5.3, (5.4)]]. For clarity, the primitive weighted estimate for $sum_(m≤x) Lambda(m)chi(m)$ is $O(sqrt(x) ln(x) ln(2N x))$. Here $Lambda$ denotes the von Mangoldt function. Upon induction to the modulus $N$, the missing prime powers at each prime dividing $N$ cost at most $ln x$. There are at most $log_2 N$ such primes. Removing powers with exponent at least two costs $O(sqrt(x) ln^(2)(2x))$ even by counting bases and exponents trivially. Partial summation against $1/(ln x)$ gives (11). In particular there is no requirement that $x≥N$.

*Theorem 8 (a fixed modulus).* Fix a constant $c≥1$ and put $gamma=1/(2c^2)$. Choose fixed parameters
$
       gamma< tau< 1, quad 0< zeta< lambda< tau-gamma, quad
       alpha=1+zeta .
$
Take $B$ as specified below, with $ln B ∼ c sqrt(ln N ln ln N)$. Use
$
 U=floor(B^tau), quad J=B, quad K=floor(B^lambda), quad
 cal(P)=lr({p " prime" : B^alpha < p ≤ 2B^alpha}).
$
For each fixed $epsilon>0$ the condition
$
                      S_K>(1+epsilon) pi(B) K                quad (12)
$
suffices for a deterministic order certificate for every sufficiently large admissible modulus at the given $g$, including $g=1$. Under (11), for arbitrary target units preassigned independently of $g$, the counts in (9) with these target units in place of $a^(L^j)$ satisfy
$
 bb(E)_(g in G) [1-S_K/(J K)] ≤ B^(gamma-tau+o(1)).           quad (13)
$
Consequently, for targets $a^(L^j)$ chosen as in Theorem 7, all but a proportion $B^(gamma-tau+o(1))$ of multipliers give $Delta≥J/2-o(J)$.

*Proof.* The prime number theorem #link("https://dlmf.nist.gov/27.2#E3")[[4]] gives $v=B^(alpha+o(1))$ and $pi(B) ∼ B/(ln B)$. We have $M=v$ and $(P_(t)(2v))/(2K)≤B^(1+zeta-lambda+o(1))=o(pi(B))$. Equation (10) gives the first assertion.

Set $b_0=ceil(c sqrt(n ceil(log_2 n)))$ and
$
 h=floor((n-1)/b_0)-ceil(2alpha-tau), quad
 b=floor((n-6+h(h-1)/2)/(h+2alpha-tau)), quad B=2^b .
$
All parameters can be taken rational when an effective schedule is required, using integer rounding of comparable accuracy for $b_0$. For large $n$, $h>0$, $b ∼ b_0$, and $h=o(b)$. Let $V$ range over products of one prime from each of the disjoint intervals $(2^(b-i-1),2^(b-i)]$, $0≤i< h$. The sum of the binary upper exponents lies between $n-6-(2alpha-tau)b-(h+2alpha-tau)$ and $n-6-(2alpha-tau)b$. Hence $4B^(2alpha)V< U N$ even with rounding, and $V< N$. Each choice of primes gives a different integer. By the prime number theorem on these dyadic intervals, each prime choice costs $ln ln B + O(1)$ in the logarithm relative to the upper endpoint. Since $h ln ln B ∼ gamma ln B$, the number of such products is
$
                        D=N B^(tau-2alpha-gamma+o(1)).
$
All of the primes used here are smaller than the prime factors of $N$ for sufficiently large $n$.

Split $cal(P)$ at $3B^alpha/2$ and choose independently one prime $p$ and $q$ from its two halves, and one $V$ as above, all uniformly. The resulting integers $p q V$ are distinct, are less than $U N$, and number $Q=N B^(tau-gamma+o(1))$. They need not be distinct modulo $N$. Put $m=|G|$ and $F(x)=m Pr([p q V]_N=x)$ for $x in G$. In the character expansion of $F$, each of the two auxiliary prime factors has nonprincipal coefficient of magnitude at most $B^(-alpha/2+o(1))$ by (11) and partial interval subtraction. For the main block, orthogonality gives $sum_chi abs(bb(E) chi(V))^2=m/D$ because its residues are distinct. Independence gives multiplication of coefficients. Parseval therefore yields
$
             bb(E)_G F=1, quad
             bb(E)_G abs(F-1)^2 ≤ (m/D) B^(-2alpha+o(1))
                         = B^(gamma-tau+o(1)).
$
For all but this proportion of $x$ up to a constant factor, there are at least $Q/(2m)>K$ such representatives of $x$. Each is detected by the lift procedure. Every fixed target multiplied by uniform $g$ is uniform. Averaging the capped shortfall over the targets proves (13), without any independence across targets. Markov's inequality at one half and (10) finish the proof. #sq

== From several certificates to a factor

*Corollary 9.* Under (11), for all sufficiently large $N$ in Theorem 8 it suffices to obtain verified order certificates for $n^14$ distinct prime bases up to $n^16$. Consequently there is a deterministic $B^(O(1))$ procedure supplied with $g$ that splits $N$ outside the exceptional proportion in (13). A sufficient condition for the same conclusion at $g=1$ is (12) for at least that many bases there.

*Proof.* For the common start assertion, take a union bound over the primes up to $n^16$. The polynomial factor is $B^(o(1))$. By the prime number theorem there are more than $n^14$ such primes. For the threshold assertion, let $H$ be the subgroup of $G$ generated by the successful bases and $I=[G:H]$. Its indicator is the average of the $I$ characters trivial on $H$, by orthogonality on the quotient. Applying (11) gives
$
          n^14 ≤ (pi(n^16))/I + O(n^12),
          quad "so" quad I≤2n^2.
$
Let $E$ be the least common multiple of the verified exponents times $ceil(2n^2)!$. The least common multiple annihilates $H$ and the factorial annihilates $G\/H$, so $E$ annihilates $G$.

Write $E=2^u w$ with $w$ odd. If the two prime predecessors have different two-adic valuations, a quadratic nonresidue on the side with larger valuation has differing two-adic order valuations on the two sides. If the valuations are equal, opposite Legendre symbols suffice. The relevant character, a local Legendre symbol or their product, takes the value $-1$ on a prime up to $n^16$ by (11) and the prime number theorem. Testing all such bases $b$ by $gcd(b^(2^i w)-1,N)$, $0≤i≤u$, thus finds a proper factor. All exponents have polynomially many bits in $B$. #sq

For example $c=1$, $tau=3/4$, $zeta=1/16$, $lambda=1/8$ are admissible. There are $B^(7/4+o(1))$ candidate integers per base, before the cost of the matrix computation. The estimate (13) leaves room for $g=1$ to be exceptional. No lower bound at that specified multiplier is deduced from the mean.



= More than two auxiliary factors

Suppose now that each row of $D$ has at most $q$ nonzero entries, with $q≥2$ fixed. Split a column into separate columns for the different absolute values of its nonzero entries and put just their signs in those columns. The span can only increase because the original column is their linear combination. Denote the resulting matrix by $tilde(D)$. If a representation already uses $q$ slots with repetitions, one may instead index symbols by both slot and value. The original columns are sums of the corresponding slot columns.

We assume each color has at least one row and all auxiliary supports are nonempty. Empty color columns are simply omitted, retaining the original exponent positions in (7). For each color $j$ choose a probability distribution $mu_j$ on its rows. Let $m$ count the active symbols, meaning columns of $tilde(D)$ that occur on a row of positive probability. Rows of zero probability may first be removed. For a symbol $v$ define
$
 alpha_v = max_j sum_(e: j(e)=j, v in e) mu_(j)(e),
       quad W=sum_v alpha_v,                                quad (14)
$
where $v in e$ means that the row uses that symbol. Then $1≤W≤m$. In particular, if every color admits a matching of at least $K$ disjoint supports, uniform sampling of $K$ of them gives $W≤m/K$.

By the argument of Lemma 2, at most $r+Delta$ colors need to be removed to obtain representations by $tilde(D)$. Indeed adjoining more auxiliary columns can only reduce the dimension contributed by the color columns. If there are $s$ remaining colors, there are rational vectors $x_v in QQ^s$ satisfying
$
          sum_(v in e) epsilon_(e v) x_v=sigma_e e_(j(e)),
          quad epsilon_(e v) in lr({-1,1}).                    quad (15)
$
Here and below the color distributions of the retained colors are unchanged, and the original $alpha_v$ remain upper bounds. The choice of $r_*$ in Section 2 is also valid if computed on the original data. One may first delete the basis colors for $D$, then split columns and discard zero-weight observations.

== Reduction to binary local decoding

A binary $(q,delta,epsilon)$ locally decodable code encodes $s$ message bits into $M_0$ bits. For every message and every requested index it recovers that bit with probability at least $1/2+epsilon$, even if an arbitrary set of at most $delta M_0$ encoded bits has been changed. The randomized decoder can read at most $q$ positions. This is #link("https://arxiv.org/pdf/2411.14276v2#page=14")[[2, Definition 3.3]], using signs for bits.

*Theorem 10 (odd upper bound $q$).* For any fixed odd $q≥3$, allowing all row sizes from one to $q$,
$
          J-r-Delta ≪_q m^(1-2/q) W^(2+2/q) log(2m).             quad (16)
$
The sole external code bound used is #link("https://arxiv.org/pdf/2411.14276v2#page=4")[[2, Theorem 1]]. It states for odd $q≥3$ and general binary codes as just defined that
$
 s ≪_q M_0^(1-2/q) epsilon^(-6-2/q) delta^(-2-2/q) log(2M_0).
$

*Proof.* Suppose $s>0$. For a message $b in lr({-1,1})^s$ set
$
    z_(v)(b)=exp((pi upright(i))/2 ⟨ x_v,b ⟩).
$
Here $upright(i)^2=-1$. By (15) the product of the $z_(v)(b)^(epsilon_(e v))$ over a row equals $upright(i) sigma_e b_(j(e))$. Negative exponents can be implemented by conjugation.

Put $K_0=16q$. Approximate each real and imaginary component of $z_v$ by the nearest mean of $K_0$ signs, with ties resolved deterministically. This gives a block of $2 K_0$ bits and an approximation $tilde(z)_v$ with error at most $(sqrt(2))/K_0$. An ordered representation of the signs in each half, with positive signs first, is sufficient. The difference between products before and after rounding, with conjugation as needed, is at most
$
                    (1+(sqrt(2))/K_0)^q-1 < 1/2 .
$
Store $b'_v=ceil(m alpha_v/W)$ copies of the block for symbol $v$. The total length $M_0=2 K_0 sum_v b'_v$ is at most $4 K_0 m$.

For the requested color $j$ draw a row from $mu_j$. For each of its $l$ symbols read a uniformly random bit of a uniformly random copy, independently across the row. For a bit from the real half use its sign. For a bit from the imaginary half multiply its sign by $upright(i) epsilon_(e v)$. The expected value of the product is the product of the rounded complex numbers with the required conjugations, divided by $2^l$. Output $sigma_e$ times the imaginary part of the sampled product, using a fresh fair sign when this is zero. Its correlation with the correct message bit is at least $2^(-l-1)$, so the clean advantage is at least $2^(-q-2)$. In particular distinct messages have distinct encodings. This argument uses exact real numbers only to define a finite code.

Each bit has query probability at most
$
       alpha_v/(2 K_0 b'_v) ≤ W/(2 K_0 m) ≤ 2W/M_0.
$
By a union bound the success probability falls by at most $2W delta$ under $delta M_0$ corruptions. Take $delta=2^(-q-4)/W$ and $epsilon=2^(-q-3)$. This gives the claimed code even for worst-case corruption. The strict slack in the rounding and corruption bounds also permits sufficiently close dyadic approximations to the finitely many sampling probabilities, including for real weights. All random choices are part of the existential code argument. The algorithm for (7) only uses rational elimination. The displayed external bound now implies (16), since $s≥J-r-Delta$. #sq

== An elementary alternative

*Theorem 11 (all $q≥2$).* Let $d=ceil(q/2)$ and $k=ceil(m/(q W))$. For $0< p≤1/2$ write
$
 h_(2)(p)=-p log_2 p-(1-p)log_(2)(1-p), quad
 b(p)=2(p/2)^(d)(1-p)^(q-d).
$
Then
$
 J-r-Delta ≤ (2m(h_(2)(p)+p))/(1-(1-b(p))^k)
     quad "and" quad J-r-Delta ≪_q m^(1-1/d) W^(1/d) log(2m).  quad (17)
$
When disjoint supports of size at most $q$ are already available in groups of $K$ per color, one can use $K$ in place of $k$ and $m$ in place of $2m$ in the first bound.

*Proof.* Replicate the vectors of (15) using the $b'_v$ of Theorem 10, with at most $2m$ vectors in total. Every choice of copies of a row still gives (15). For any color, sample a row and a uniform copy for each symbol. Each copy is used with probability at most $W/m$. A maximal collection of disjoint rows for this color meets every possible sampled row. If it has size $t$, then $1≤t q W/m$, so $t≥k$. In the stated special case no replication is needed.

Assign each copy an independent random scalar $Y_v$ taking values $-1,0,1$ with respective probabilities $p/2,1-p,p/2$. For the random vector $Z=sum_v Y_v x_v$ the entropy in bits is at most $2m(h_(2)(p)+p)$ by independence and the fact that a function cannot increase entropy.

Fix a color $j$ and one of its disjoint rows. Partition the $l$ symbols of this row into groups of sizes $ceil(l/2)$ and $floor(l/2)$. Compare the assignment using $-epsilon_(e v)$ on the first group and zeros on the second with the assignment using zeros on the first and $epsilon_(e v)$ on the second. The change in $Z$ is exactly $sigma_e e_j$. Each assignment has probability at least $(b(p))/2$ since $p/2≤1-p$ and $l≤q$. Thus the row law is a mixture containing a fair choice between these assignments with weight $b(p)$.

Use the mixture independently on the disjoint rows of this color. With probability at least $1-(1-b(p))^k$ some fair choice is active. Reveal everything except the fair bit of the first such row, revealing all data if there is none. When it is active all coordinates except $j$ are determined and that coordinate still has one bit of entropy. Conditioning on the revealed data cannot increase conditional entropy. Thus
$
        ent(Z_j | Z_(-j)) ≥ 1-(1-b(p))^k,
$
where $Z_(-j)$ denotes the other coordinates. Each color uses its own mixture representation of the same law. By the chain rule, $sum_j ent(Z_j | Z_(-j))≤ent(Z)$. For these finite distributions the chain rule follows by factoring a joint probability into conditional probabilities, and monotonicity under conditioning follows from concavity of $-x log_2 x$. This proves the first inequality.

For $p=min(1/2,k^(-1/d))$ the product $k b(p)$ is bounded below by a positive constant depending only on $q$. Using $h_(2)(p)+p=O(p log(2/p))$ and $k≥m/(q W)$ proves the second inequality. #sq

The two estimates have different sensitivity to the load. At $q=3$, for instance, (16) gives $m^(1/3)W^(8/3)$ and (17) gives $m^(1/2)W^(1/2)$, up to logarithms and absolute constants.






= An application with rational multipliers

The following calculation supplies nonuniform capacities directly from arithmetic. In this section $q$ is a fixed number of auxiliary factors. Keep the notation $N,a,g,L,J$ of (7). Fix an integer $t≥1$ and let $B$ have the scale used in Section 4. In each of $2t$ disjoint fixed relative subintervals of $(B/4,B/2]$ choose a numerator prime. In each of $t$ disjoint fixed relative subintervals of $(B/2,B]$ choose a denominator prime. All widths are positive constants times $B$. The resulting fractions $z/d$ are reduced and distinct. Put
$
 Z=B^(2t), quad D_0=B^t, quad H=Z D_0=B^(3t), quad
 T= #text[the number of fractions] = B^(3t+o(1)),
$
where the last estimate follows from the prime number theorem. We have $z≤Z$, $d≤D_0$. For each color form the least positive representative
$
         x=[w_j z/d]_N, quad w_j=[g a^(L^j)]_N .
$
Write $x=s y$ with $s$ its largest $B$-smooth divisor. Keep the observation if $y$ admits a factorization into $q$ positive integers at most $H$, allowing factors one. Choose a single such factorization. Different slots use different columns, even for the same integer. Thus $m≤q H$ symbols suffice. The small correction records the exponents in $s d/z$. Every observation satisfies (7). Since each auxiliary row sums to $q$, the common multiplier cancels. We can use $R=q H+pi(B)$ and $H_0=q+n+3t$ in (8). For $J=B^(O(1))$ all work, including trial division, enumeration of the $H^q$ choices per observation and exact elimination, takes $B^(O(1))$ bit operations.

== Counting primitive directions

For one color keep at most one successful observation per ray of $(z,d x)$ in the positive quadrant. Let $E'_j$ count successful rays of color $j$ and $E'=sum_j E'_j$. The second coordinate need not be less than $N$.

*Lemma 12.* At most $2+2H/b$ retained observations of a given color have $b divides x$, for every positive integer $b$.

*Proof.* For any fixed residue $w$, a rectangle $0 < u≤U$, $0 < v≤V$ contains at most $2+2 U V/N$ distinct rays with an integer point satisfying $v equiv w u mod N$. The determinant of points on two distinct rays is a nonzero multiple of $N$. After dividing the coordinates by $U,V$, respectively, the slopes in the lower triangle have spacing at least $N/(U V)$, since their denominators are at most one. Use reciprocal slopes in the upper triangle. Each set of slopes lies in $[0,1]$.

Whenever $b$ occurs it is a unit modulo $N$. Replace $(z,d x)$ by $(z,d x/b)$ for the relevant points. The resulting points lie on distinct rays and obey the same kind of congruence with residue $w_j/b$. Apply the rectangle bound with $U=Z$, $V=D_0 N/b$. #sq

In particular the sum of the per-color maxima of the degrees of the symbols is at most
$
           q sum_(b=1)^(H)(2+2H/b) ≤ 2q H(2+ln H).               quad (18)
$
For $q=2$ the two slots make the graph bipartite, so (3) and its bipartite refinement directly bound $E'$ by $(r+Delta)T + O(H log^(2)(2H))$ when $r=pi(B)$.

== Many factors and uneven color sizes

*Theorem 13.* Fix $q≥3$, write $d_0=ceil(q/2)$ and take $J=ceil(B^eta)$ for fixed $eta>0$. Suppose
$
                      E' ≥ J T B^(-theta-o(1))                quad (19)
$
for a fixed $theta≥0$. Then $Delta≥B^(eta-theta-o(1))$ if
$
             eta>max(1,3t(1-1/d_0))+theta.
$
For odd $q≥3$ an alternative sufficient condition is
$
             eta>max(1+theta,3t(1-2/q)+(2+2/q)theta).
$
For $q=2$ the sufficient condition is $eta>1+theta$ by (18).

*Proof.* Let $J_b$ count colors with $E'_j≥b T$, for $0 < b≤1$. Use uniform row weights on each such color. Equation (18) gives $W≤2q H(2+ln H)/(b T)$. The gain on a sublist is bounded by the original gain. By (17), and alternatively (16) when $q$ is odd, we get
$
 J_b ≤ r+Delta+C b^(-p), quad C=B^(3t alpha+o(1)),
$
where $(alpha,p)=(1-1/d_0,1/d_0)$ or $(1-2/q,2+2/q)$ respectively. The factor hidden in the exponent is independent of $b$. Only finitely many step intervals occur in $J_b$. Integrating from zero to one gives $E'/T$. If $p< 1$ the last term integrates to $C/(1-p)$. For $p>1$ integrate $min(J,C b^(-p))$, obtaining at most $p J^(1-1/p) C^(1/p)/(p-1)$ by splitting at $(C/J)^(1/p)$ when $C< J$, and using the trivial bound otherwise. In both cases the stated strict inequalities make the error and $r$ smaller in order than the lower bound in (19) after division by $T$. #sq

== Before merging rays

*Proposition 14.* Let $E$ count successful observations before the ray restriction. For any fixed $q≥2$, if $0≤theta< 1$ and $E≥J T B^(-theta-o(1))$, then (19) holds. For $q=2$ the following further range is valid:
$
    0≤theta< t, quad eta>theta+max(1,floor(theta))
    quad ==> quad Delta≥B^(eta-theta-o(1))
$
under the same lower bound on $E$.

*Proof.* Write $c=gcd(z,d x)=gcd(z,x)$. The primitive point on the ray is $(z/c,d x/c)$. The integer $c$ is a product of $l$ numerator primes for some $0≤l≤2t$. For a fixed color, ray and $c$, the denominator $d$ divides the primitive second coordinate, since $d$ is coprime to $c$. The latter coordinate is at most $D_0 N$ and therefore has at most $log_(2)(D_0 N)$ distinct prime divisors. There are at most $(log_(2)(D_0 N))^t=B^(o(1))$ possibilities for $d$. These choices determine $z,d,x$ and their list positions.

For fixed $c$ the primitive point still satisfies the original congruence because $c$ is a unit. The rectangle bound gives at most $2+2H/c^2$ rays. Consequently the number of observations per color with $l≥j$ for a fixed positive integer $j$ is at most
$
 B^(o(1)) sum_((B/4)^j ≤c≤ Z)(2+2H/c^2)
      ≤ B^(2t+o(1))+B^(3t-j+o(1)).
$
For $theta< 1$ take $j=1$. The excluded count is negligible and for $c=1$ the multiplicity just proved is $B^(o(1))$. This gives the first assertion.

For the further range take $j=floor(theta)+1$. The excluded count is again negligible, since $theta< t$. Some single level $l≤floor(theta)$ contributes at least $B^(eta+3t-theta-o(1))$ observations. At that level there are at most $B^l$ choices of $c$ and thus at least $B^(eta+3t-theta-l-o(1))$ successful rays across the colors. For each color all primitive points at this level lie in the same rectangle with both sides divided by $(B/4)^l$. Thus each color contributes at most $B^(3t-2l+o(1))$ rays. Apply Theorem 1 to this sublist with this latter bound as cap and use (18) for its total capacity. We obtain
$
 B^(eta+3t-theta-l-o(1)) ≤ (r+Delta) B^(3t-2l+o(1))+B^(3t+o(1)).
$
The assumptions imply $eta>theta+l$ and $eta>1+theta-l$. Subtraction and division yield even $Delta≥B^(eta-theta+l-o(1))$ on the selected level, hence the claim. #sq

All these implications are valid for a fixed multiplier, including one. They require a lower bound on actual factorizations of the residual part of $x$. Divisibility by a few auxiliary factors alone is insufficient.

= A finite certificate with no repeated pair

The following small example illustrates (3) and (7). It is independent of the asymptotic parameter choices. Put $N=1147$, $a=2$, $g=1$, and $L=2+22 dot 100^11$. Label the indices $0,...,7$ by the primes
$ (p_0,...,p_7)=(5,7,11,13,17,19,23,29). $
In color $j=1,...,7$ pair each index $u$ with its bitwise exclusive-or $v$ with $j$, recording the edge once, with $u< v$. Each color is a perfect matching. The 28 unordered pairs are distinct. For each pair choose the first $(b,c)$ in $[-48,48]^2$ in lexicographic order of $(|b|+|c|,b,c)$ satisfying
$
           2^(L^j) 2^b 3^c ≡ p_u p_v mod 1147 .
$
All 28 searches succeed. A short way to check existence is to compute the set of residues $2^b 3^c$ by two loops on these intervals. It has 1080 elements, the full unit group. In (7) the correction columns are $-b$ and $-c$. Taking $H_0=100$, $R=10$ meets (8). With $K=4$ and $M=8$ one has $(P_(3)(16))/2=16$. Thus $28≤4(2+Delta)+16$ forces $Delta≥1$. Within a single color the rows of the incidence matrix are independent, since their supports are disjoint.

For a direct verification the following table gives the nonzero weights of one dependence. The search for other pairs can be omitted when checking the dependence itself.

#align(center)[
#table(columns: 6, align: center, inset: (x: 10pt, y: 2.3pt),
  [$j$], [$u$], [$v$], [$b$], [$c$], [weight],
  [1], [0], [1], [1], [6], [1],
  [1], [2], [3], [3], [4], [1],
  [1], [4], [5], [2], [−25], [5],
  [1], [6], [7], [6], [−6], [5],
  [2], [0], [2], [3], [−5], [−9],
  [2], [1], [3], [−35], [3], [−9],
  [2], [4], [6], [2], [−20], [−5],
  [2], [5], [7], [−6], [1], [−5],
  [3], [0], [3], [−28], [1], [8],
  [3], [1], [2], [−16], [3], [8],
)
]

The weights sum to zero at each vertex and annihilate the two correction columns. The color sums give $E=12L-28L^2+16L^3$, with $2^E≡1 mod N$. The odd part $w$ of $E$ satisfies $gcd(2^w-1,N)=31$.

== A reproducible ordinary-lift example

Here is a separate example using exactly the representatives of Section 4, with no search over multipliers. Use $N=2,407,453$, $a=2$, $g=1$, $B=U=137$, all primes in $(137,1395]$ as auxiliary primes, $J=160$ and $K=8$. Take $L$ to be the smallest positive power of $N$ satisfying (8), using $R=r+v$ and $H_0$ as in Section 4. In increasing order of the lift index, keep the first $K$ successes per color, or all if fewer occur. Repetitions of a pair in different colors are allowed here.

The resulting values are $r=33$, $v=M=188$, $S_K=973$ and $t=4$. All 160 colors are active. The elementary count gives only $160-188-33<0$. The uncapped edge estimate also fails to certify a positive gain, since $33 dot 8+(188 log_(2)(376))/2>973$. But $2P_(4)(376)=2224$ and hence
$ Delta ≥ ceil((973-556)/8-33)=20. $
An integer dependence in the indicated row order gives a verified exponent of 32,603 bits. Successive doubling from its odd part gives a proper divisor 1487 by a gcd. The particular dependence can change with the elimination order.

For comparison we also used all 1,134 products of primes $p<q<2p$ of product bit length 18. Take $B=47$, $U=63$, auxiliary primes in $(63,251]$, $K=2$ and the same prescriptions for $a,g,L$. Stop at the first repetition of a target, which directly supplies an exponent. The last three columns count sufficient tests on the remaining inputs and may overlap.

#align(center)[#table(columns:6,align:center,
  [$J$],[Repeat],[Distinct],[Uncapped],[Capped],[Active count],
  [100],[756],[378],[0],[318],[378],
  [180],[861],[273],[273],[273],[273],
)]
The active count suffices in every remaining small case. The larger example above therefore serves a different purpose, isolating the gain from the cap. The accompanying #raw("lift_check.py") reproduces both calculations using standard Python. It verifies an exponent for repetitions and capped successes. The table counts tests, not successful splits, and gives no asymptotic frequency estimate.

= Scope of the Lean check

The file #raw("Cube.lean") uses Lean 4.37.0 and imports only #raw("Std"). It represents the full binary cube recursively, with an edge load at the endpoint whose selected bit is zero. It checks the doubled potential, its convexity and merging rule, the two size formulas, and Lemma 3 for arbitrary nonnegative integer vertex capacities. It also checks the rational floor-parity rules for differences and sums of labels and the final numerical inequality given the deletion and double-cover counts. The axiom reports for these statements list only #raw("propext"), #raw("Classical.choice") and #raw("Quot.sound"). The rank argument, construction of the aggregate edge table from observations, arithmetic applications and code bounds are outside this formalization.

= References

#link("https://eccc.weizmann.ac.il/report/2001/080/")[[1] O. Goldreich, H. Karloff, L. J. Schulman and L. Trevisan.] _Lower Bounds for Linear Locally Decodable Codes and Private Information Retrieval._ ECCC TR01-080, revision 3, 2002.

#link("https://arxiv.org/abs/2411.14276v2")[[2] O. Janzer and P. Manohar.] _A $k^(q/(q-2))$ Lower Bound for Odd Query Locally Decodable Codes from Bipartite Kikuchi Graphs._ arXiv:2411.14276v2, 2025. Theorem 1 and Definition 3.3.

#link("https://arxiv.org/abs/1102.4911")[[3] J. C. Lagarias and K. Soundararajan.] _Counting smooth solutions to the equation A + B = C._ arXiv:1102.4911, Lemma 5.3.

#link("https://dlmf.nist.gov/27.2#E3")[[4] NIST Digital Library of Mathematical Functions.] §27.2, equation 27.2.3, the prime number theorem.
