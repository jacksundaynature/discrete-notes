# Independent referee report — Recovering caterpillars from four colours with large leaf counts, before the inverse and attribution changes

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-239](../papers/four-colour-caterpillars/paper.md) in a separate session of the same kind of system as the author. The reviewer found the two restricted reconstructions correct and independently verified the ranks and comparisons through order 32. A later literature check identified the inverse for every length. The extended statement, application of the inverse and new credits were not reviewed again. The reviewer’s own verification programs are not included. The original heading is moved above the verdict and the version reviewed is identified. Operator names use mathop with roman letters. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `04f3a9e44db7703c2566bde94ebd306e880043d04791e92fa1b89b86c7c65361`.

CORRECT

**PROVED — CORRECT.** The two reconstruction results hold with the common scales and class restrictions in `paper.md`, lines 21–38. The argument for distinct positive weights allows zero-weight gaps. The common-padding argument recovers every unordered mirror pair, and the equal-\(3\)-adic-valuation condition suffices to orient them up to reversal for every spine length.

**COMPUTED — CORRECT.** I independently obtained full column rank for every spine length \(4\le k\le64\), using a different field, score, sampling sequence and evaluation algorithm. I also independently enumerated all caterpillars of orders \(4\) through \(32\). All 87 numerical rows of the order log, including the controls, agreed with my results. The three supplied programs reproduced their saved outputs byte for byte.

**PROVED — CORRECT.** The two compositions in Remark 3.11 have equal ordinary three-colour specializations and unequal ordinary four-colour specializations for every positive integer parameter. The normalized difference of second derivatives in the stated order is \(-70/729\).

**OPEN — CORRECT.** The paper leaves the unrestricted conjecture unresolved. I found no missing case or overstatement in the opening summary. In particular, the bound \(64\) concerns the number of spine vertices under common padding, whereas \(32\) concerns the total number of vertices without any padding hypothesis.

## 1. Source, definitions and quantifiers — PROVED, CORRECT

**References:** `paper.md`, lines 9–40, 173, 206, 219–221 and 229–231.

I read the relevant parts of Bingham, Celano, Commins, Orellana, Pan and Simone, *Principal specializations of the \(t\)-chromatic symmetric function*, version 1. On printed page 25, Conjecture 6.2 says “\(\mathsf{ps}_4(X_T(\mathbf{x}))\) distinguishes caterpillars.” The preceding Conjecture 6.1 uses the additional colour-count variable. The computational ranges immediately following Conjecture 6.2 are at most 25 vertices, plus five internal vertices at orders 30, 35, 40, 45 and 50. The report records these correctly. [Source, §6, p. 25](https://arxiv.org/pdf/2610.31785#page=25)

Definitions 2.1, 2.4, 2.7 and 2.9 and equation (2.1) give the following interpretation. For a composition \(\alpha\), attach \(a_i=\alpha_i-1\) leaves at the \(i\)-th vertex of a path. Both end parts are at least two, with \((1)\) separately allowed. The substitution \(x_j=q^{j-1}\) for \(1\le j\le4\), with all later variables zero, counts all proper colourings into \(\{0,1,2,3\}\), including those omitting colours. Definition 3.1 gives \(Z_T(\mathbf{x};1)=X_T(\mathbf{x})\). The report uses exactly this convention. [Source, §2](https://arxiv.org/html/2610.31785v1#S2) · [Source, §3](https://arxiv.org/html/2610.31785v1#S3)

For \(n\ge3\) every spine endpoint has a leaf and a spine neighbour if the spine has at least two vertices. A one-vertex spine then has at least two leaves. Hence the non-leaves induce the canonical path, whose only possible order ambiguity is reversal. Orders one and two have one type each. Rooting a tree gives four root choices and three choices at each subsequent vertex, so \(P_a(1)=4\cdot3^{n-1}\) determines \(n\).

The quantifiers in lines 21–38 and 221 are essential and consistent. Both words must satisfy the indicated comparison hypotheses with common scale. The proof does not infer that an arbitrary competitor has the required scale or leaf counts. The two-valued assertion in line 37 is within the common-padding hypotheses. A word using two values has only one possible absolute nonzero mirror difference. Palindromes satisfy the condition vacuously.

## 2. Leaf expansion and power separation — PROVED, CORRECT

**References:** `paper.md`, lines 44–67.

For a fixed spine colour \(j\), each attached leaf contributes \(F_j=\sum_{h\ne j}q^h\) independently. Thus
\[
P_a(q)=\sum_{c\text{ proper on the spine}}
q^{\sum_i c_i}\prod_i F_{c_i}^{a_i},
\qquad
(F_0,F_1,F_2,F_3)=(qA,B_1,B_2,A),
\]
where \(A=1+q+q^2,\ B_1=1+q^2+q^3,\ B_2=1+q+q^3\).

The three polynomials \(A,B_1,B_2\) are units at zero. A common root of the last two would be a root of \(q(q-1)\), impossible by evaluation. At a primitive cube root \(\zeta\), the last two values are \(2+\zeta^2\) and \(2+\zeta\), both nonzero. Consequently the product with exponents \(\beta\) has coprime-factor exponents
\[
(\beta_0,\ \beta_0+\beta_3,\ \beta_1,\ \beta_2)
\]
on \(q,A,B_1,B_2\), respectively. This even determines \(\beta\) without first specifying its total.

For the lemma, write \(C=\binom h2\). The Wronskian of \(h\) independent polynomials is nonzero. Indeed, a constant invertible change of basis gives distinct degrees \(e_i\). The leading determinant after factoring out leading coefficients is the determinant of the falling factorials \((e_i)_j\), \(0\le j<h\), a nonzero Vandermonde. Expansion bounds its degree above by the sum of column degrees minus \(C\) and its valuation at any point below by the sum of column valuations minus \(C\).

In a minimal dependence of \(h+1\) summands, absorb the nonzero constant multipliers into the coefficients. Every \(h\)-column determinant is now the same up to sign. Let \(N\) be the sum of the base degrees, \(H\) their maximum and \(g\) their gcd degree. For the upper bound omit a maximum-degree base. At each base root omit a base of minimum multiplicity. Summing the latter bounds over the distinct roots gives
\[
M(N-g)-bC\le \deg\mathop{\mathrm{Wr}}\nolimits
\le M(N-H)+hB-C.
\]
The omitted multiplicities sum to \(g\), even though the omitted column can vary. Pairwise nonproportionality gives \(H-g\ge1\). Hence \(M\le hB+(b-1)C\), contrary to part 1 since \(h\le s-1\). A single nonzero term is independent directly.

For part 2 take a basis of \(h\le s\) summands. With \(N\) now the sum of their base degrees, the roots consume at least \(MN-bC\) of the determinant's at most \(MN+hB-C\) degrees. Replace a column by the nonzero sum using a nonzero basis coordinate. The determinant changes by a nonzero constant. Since zero is outside the base roots, its order there is at most \(hB+(b-1)C\). The replacement column loses at most \(h-1\) orders under differentiation, so the sum has order at most
\[
hB+(b-1)\binom h2+h-1
\le sB+(b-1)\binom s2+s-1.
\]
This includes dependent summands, constant bases and \(h=1\). Both applications use strict inequalities, as required.

## 3. Distinct positive weights with gaps — PROVED, CORRECT

**References:** `paper.md`, lines 23–28 and 71–103. `programs/check.py`, lines 54–98 and 146–163.

The order is \(k+MW\). Because \(1\le k<M\), division by the common \(M\) gives the same \(k,W\) for both words. Grouping by the four colour totals of the weights gives at most \(s=\binom{W+3}{3}\) bases, at most \(1+2+3+3=9\) roots and coefficient degree at most \(3k\). Taking a difference still uses the same set of possible totals. The first lemma therefore applies with the exact bound in line 25. Evaluating the recovered coefficients at one gives the two-variable count \(Z(u,v)\) recording the weights assigned to colours 0 and 1.

For consecutive positive marks at distance \(g\ge1\), the entries of \((J-I)^g\) for equal and different prescribed endpoint colours are
\[
E_g=\frac{3^g+3(-1)^g}{4},\qquad
D_g=\frac{3^g-(-1)^g}{4}.
\]
This follows by splitting into the constant subspace and its complement. With \(S_g=E_g+D_g\), the count using only colours 2 and 3 at marks is \(Z_{00}=2\prod S_g\).

A direct way to verify all interaction factors is to start with this two-colour choice at every mark. Selecting a mark replaces two choices by one. For a marked edge with one selected end, the transition to the unselected side sums two entries \(D_g\) in place of \(S_g\). For an edge with both ends selected, the normalized factor is \(2E_g/S_g\) or \(2D_g/S_g\). These factors multiply because each remaining run has two possible initial colours and row sum \(S_g\) on each internal edge. Equivalently, deleting \(p\) selected vertices and their \(e\) incident edges leaves \(1-p+e\) runs, including zero runs when everything is selected.

Multiplying singleton factors counts a doubly selected edge twice. Its correction is therefore \(S_g/(2D_g)\) for different colours and \(S_gE_g/(2D_g^2)\) for equal colours. The first ratio equals
\[
R_g=\frac{1+(-1/3)^g}{1-(-1/3)^g}.
\]
It is never 1 and uniquely specifies \(g\). At \(g=1\), \(E_1=0\) and \(D_1=1\), so equal-colour assignments can vanish while the different-colour test and singleton divisions remain valid.

For the induction at total \(s'\), every assignment of at least three selected marks uses only smaller labels and smaller pair sums. Its count can therefore be subtracted. For known \(a<b\) with \(a+b=s'\), positive totals in both colours require at least two marks. With exactly two, the labels are forced, in their prescribed colours. This finds the missing pair correction before the singleton test at the same total. In the one-colour coefficient all assignments of two or more marks can now be removed. Distinctness leaves at most one singleton, and its count is positive. The induction recovers the whole labelled adjacency path and every edge length. The endpoints are marked, so no external subdivision is lost. For one mark the path consists of that mark alone.

**COMPUTED — CORRECT.** My path-colouring count gave
\[
\begin{array}{c|rrrr|c}
w&Z_{00}&Z_{10}&Z_{20}&Z_{12}&Z_{12}Z_{00}/(Z_{10}Z_{20})\\ \hline
(1,0,2,0,0,0,3)&410&164&160&80&5/4\\
(1,0,3,0,0,0,2)&410&164&200&80&1
\end{array}
\]
Here \(1+2=3\), so \(Z_{20}\) could only receive an additional same-label contribution by using two copies of 1, which are unavailable. In contrast, \(Z_{30}\) can receive the labels 1 and 2 together. This is precisely the ordering issue handled by the induction.

I reproduced the supplied 576 decoding tests. Independently I tabulated the full \(Z\) by retaining the last colour and both accumulated exponents, then compared tuples of coefficients against canonical words. I used all permutations of \((1,2,3,4),(1,2,3,5),(1,2,3,6),(1,2,3,4,5)\) and all gaps in \(\{1,2,3\}\). The \(11{,}664\) oriented inputs gave \(5{,}832\) distinct reversal orbits and no inter-orbit equality.

## 4. Common padding and unordered mirror pairs — PROVED, CORRECT

**References:** `paper.md`, lines 30–35 and 107–143.

The bound implies \(L\ge2\). A spine vertex of colour 0 costs at least \(L\) in leaf colours. Colours 2 and 3 cost at least two at the vertex, and at most \(\lceil k/2\rceil\) positions can have colour 1. Alternating 1 and 2 with all leaves zero achieves the lower bound \(k+\lfloor k/2\rfloor\). This is strictly increasing, including at \(k=1,2\), so equal polynomials give equal \(k\) and common residual total \(T=n-k-kL\).

In the difference of the independent-weight expansions, fix the count \(m_0=t\). The other counts sum to \(k-t\), so there are at most \(\binom{k-t+2}{2}\le r\) terms. The base \(B_1^{m_1}B_2^{m_2}A^{m_3}\) is a unit at zero and all such bases together have at most eight roots. The spine exponent contributes at most \(3k\) and the residuals at most \(3kD\). If \(t\) is the first index with \(U_t\ne0\), division by \((qA)^{Lt}\) forces \(q^L\mid U_t\), also giving an immediate contradiction if there are no later terms. Part 2 bounds the order by \(rB+7\binom r2+r-1<L\). Within a group coprimality separates the bases, and the same hypothesis exceeds the part 1 bound. Thus all coefficient differences vanish. This establishes the independent-weight identity needed for the derivatives.

For \(q=e^z\), the logarithmic derivative at zero of \(F_j(e^z)\) is \((6-j)/3=3/2-f_j/6\), where \(f=(-3,-1,1,3)\). After division by \(3^T\), the first derivative determines the weighted first moment for \(f\). Permutation differences span the zero-sum subspace, and the constant score uses \(T\). Extracting exactly one occurrence of colour zero with the other weights \(1,1,x\) gives \(\sum_i d_iP_{i-1}P_{k-i}\).

I checked the independence argument including its initial values. A terminal ordinary colour has one choice after an ordinary colour and two after the exceptional colour. A terminal exceptional colour contributes \(x\) times the ordinary-ending count. This gives \(P_0=1,\ P_1=2+x,\ P_2=2+4x\), then \(P_m=P_{m-1}+2xP_{m-2}\) for \(m\ge3\). Extending the recurrence to \(m=2\) would be invalid, and the paper avoids that step.

For \(k\ge3\) the endpoint-to-interior ratios at \(x=0,1\) are \(1/2,2/3\). Any relation therefore has zero endpoint coefficient and zero sum of interior coefficients. In the two-root expression for positive indices the amplitudes are both nonzero since at \(x=2\),
\[
P_1P_3-P_2^2=4\cdot26-10^2=4.
\]
The pure-power terms cancel, and the remaining orbit polynomials in \(t=\mu/\lambda\) have disjoint supports \(\{i-1,k-i\}\). A central orbit has coefficient 2 on its sole exponent. The ratio is nonconstant since \(\lambda+\mu=1,\ \lambda\mu=-2x\), so no nonzero constant-coefficient polynomial annihilates it. For \(k=1,2\) there is one nonzero product. This recovers all mirror sums.

The second derivative of each normalized product is the square of \(3T/2-\sum_i d_i f_{c_i}/6\) plus a sum of the \(d_i\) times the conditional leaf-colour variances. Reflection makes the latter weighted sum depend only on mirror sums. Removing it and the known lower moments gives the quadratic score form. The six rows in lines 137–143 use coordinates on the zero-sum subspace, with the fourth coordinate fixed by the first three. Their determinant is \(184320\), which I independently computed by summing all \(6!\) signed products. The factors of two in mixed terms only rescale columns. Constant shifts use the first moments and \(T\). With the colour-0 indicator and exactly one occurrence the square reduces to \(d_i^2\). The same independent products give the mirror sums of squares. For a pair with sum \(s\) and sum of squares \(u\), the two entries are
\[
\frac{s\pm\sqrt{2u-s^2}}2.
\]
The centre is counted once. This also handles repeated entries and \(D=0\).

## 5. Orientation — PROVED and COMPUTED, CORRECT

### Arithmetic criterion — PROVED, CORRECT

**References:** `paper.md`, lines 147–157.

Write \(d=s+t\) with \(s\) symmetric and \(t\) antisymmetric under reflection. Reflecting the weighted path negates the mixed term, so it sums to zero. The symmetric part and each \(t_i^2\) are known. At unit weights the conditional mean of a centred score one step later is \(-1/3\) times its present value. The covariance at distance \(g\) is therefore the variance times \((-1/3)^g\). This recovers the displayed distance statistic after removal of the diagonal.

If two orientations differ even up to global reversal, the retained and flipped sets \(I,J\) of nonzero left-half positions are both nonempty. For \(i<j\le\lfloor k/2\rfloor\), the opposite-side distance exceeds the same-side distance by \(k+1-2j\ge1\). The largest changing distance thus comes only from the minima of the two sets and their two cross-reflected pairs. Their products have the same sign. Cancelling the common square scale and multiplying by \((-3)^h\) leaves modulo 3 a difference of \(\pm4u_{\min I}u_{\min J}\), a unit. This contradicts equality. The proof covers either parity, with the middle antisymmetric entry zero. With at most one unequal pair all orientations already agree up to reversal.

**COMPUTED — CORRECT.** For every \(2\le k\le20\) I fixed the first left sign positive and evaluated all \(2^{\lfloor k/2\rfloor-1}\) unit sign choices using integer distance autocorrelations. Each length had distinct values. For the two full words
\[
(1,3,7,-7,-3,-1),\qquad (1,-3,-7,7,3,-1)
\]
the autocorrelations at distances 1 through 5 are respectively
\[
(-1,-28,-23,-6,-1),\qquad(-13,-56,5,6,-1).
\]
Both give \(485\) after multiplication of the statistic by \((-3)^5\). This confirms the limitation stated in line 157.

### Finite rank argument — PROVED reduction, COMPUTED ranks, CORRECT

**References:** `paper.md`, lines 159–169. `programs/rank.cpp`, lines 12–99. `output/rank.txt`, lines 1–63.

For \(i<j\le m\), the two same-side correlations are equal by reflection, and so are the two opposite-side correlations. The two orders of each product in the square give the coefficient \(4t_it_j(H_{ij}-H_{i,\bar j})\). All single-orbit terms use known squares. Full column rank therefore gives every cross product. A nonzero component chosen with either sign gives all other components by division. For \(k\le3\) there is no column to test.

I audited the prefix, marked transition, reversed tail and elimination in `rank.cpp`. The suffix index \(k-2-j\) represents \(k-1-j\) vertices, and the final position uses the empty suffix. Modular products use a signed 64-bit intermediate, which is necessary since \(65536^2\) exceeds 32-bit range. The sums of four reduced entries and the subtractions fit the declared types. I verified primality by trial division and reproduced all ranks and the constant-score control.

My independent `basis.cpp` used the prime \(1009\), score \((1,2,5,11)\), and powers of the matrix \(T_{ab}=[a\ne b]y_b\). In zero-based notation set \(e_r=T^r\mathbf1\). I evaluated
\[
H_{ij}=\sum_{a,b} y_a e_i(a)f_a(T^{j-i})_{ab}f_b e_{k-1-j}(b).
\]
This conditions directly on both marked colours. I generated weights by C++ `minstd_rand` seeded with \(731k\), each entry \(1+(\mathrm{gen}()\bmod1008)\), with at most \(d+4\) rows per length. I eliminated each incoming row by cross multiplication against stored pivot rows, stopping at full rank. The independent score is permitted by Section 4.

For every \(k=4,\ldots,64\) the rank was \(\binom{\lfloor k/2\rfloor}{2}\). The sum was
\[
2\sum_{m=2}^{31}\binom m2+\binom{32}2=10{,}416,
\]
with \(496\) columns at \(k=64\). The constant score gave zero at \(k=10\). A nonzero modular determinant certifies a nonzero integer determinant at lifted weights, so this proves the required independence over the rationals.

**COMPUTED — CORRECT.** I also obtained the README's restricted rank \(53/55\) for \(k=20\), weights \((1,1,b,c)\), \(0\le b,c\le20\), modulo \(65521\). For extension weights conditional on a fixed preceding colour I started at \((A,B,C)=(1,1,1)\) and iterated
\[
(A,B,C)\longmapsto(A+bB+cC,\ 2A+cC,\ 2A+bB).
\]
The marked contrast gives \(H_{ij}=2(-1)^{j-i}A_iA_{19-j}\) for \(i\le j\). I included the diagonal and eliminated in reverse column order. This confirms the restricted grid calculation. The full-rank proof uses different columns and unrestricted weights.

## 6. The parameter family — PROVED with exact finite checks, CORRECT

**References:** `paper.md`, lines 173–186. `programs/check.py`, lines 169–175. The parameter is a composition part, so each middle block has \(j-1\) leaves. [Source, Remark 3.11](https://arxiv.org/html/2610.31785v1#S3.Thmtheorem11)

For a direct exact check I formed a rooted tree with separate leaf vertices. At a vertex \(v\) define
\[
D_v(c)=q^c\prod_{u\text{ child of }v}\sum_{b\ne c}D_u(b).
\]
For a leaf this is \(q^c\). Summing over root colours counts each proper colouring exactly once. My `small.py` used integer coefficient arrays and ordinary convolution. For \(j=1,\ldots,7\) I obtained equality with three colours, inequality with two, and the stated normalized second-derivative difference with four.

For completeness the finite three-colour check sufficient for all \(j\) can be expressed by the following exact algorithm. All assignments to the row on the right use its old value.

```text
for j in 1, 2, 3:
    for alpha in [(5,j,j,4,3), (4,j,j,5,3)]:
        R = [1, 1, 1]
        for i in 1..5:
            for c in 0..2:
                S[c] = q^c * (sum(q^b for b != c))^(alpha[i]-1)
                if i > 1:
                    S[c] *= sum(R[b] for b != c)
            R = S
        record sum(R)
    subtract the two recorded polynomials
```

The three differences are zero in every degree \(0\) through \(28,32,36\), respectively. Grouping by the unordered pair of distinct colours on positions 2 and 3 gives three bases, the pair products of \(q+q^2,1+q^2,1+q\). The three factors are nonzero and distinct, hence so are their pair products. All remaining multipliers are independent of \(j\). The exponents \(0,1,2\) give a Vandermonde determinant equal up to sign to the product of the three nonzero pairwise differences of the bases. This proves equality for all \(j\ge1\).

For four colours set \(z=-1/3\). The uniform proper-colouring law on a tree has uniform root and independent uniform choices among the three permitted colours for each child. A single colour has variance \(5/4\), so a pair at distance \(g\) has covariance \(5z^g/4\). Summing over vertex pairs in distinct blocks gives \(z^{l-i}(1+za_i)(1+za_l)\). In the swap of blocks 1 and 4, the internal terms, their mutual interaction and their combined interactions with blocks 2 and 3 cancel. The remaining difference against block 5 is
\[
((1+4z)-(1+3z))(z^4-z)(1+2z)=z(z^4-z)(1+2z).
\]
The number of vertices is \(2j+12\), and the two means and total counts agree. Thus the normalized factorial-moment difference is
\[
\frac52\left(-\frac13\right)\left(\frac1{81}+\frac13\right)\frac13
=-\frac{70}{729}.
\]
This separates every positive parameter, including \(j=1\).

## 7. Exhaustive comparison — COMPUTED, CORRECT

**References:** `paper.md`, lines 190–215. `programs/orders.cpp`, lines 14–80. `programs/check.py`, lines 12–51 and 140–199. `output/orders.txt`, lines 2–88.

For \(n\ge4\) the optional cuts are precisely at \(2,\ldots,n-2\). Reversal maps a cut at \(i\) to one at \(n-i\). Thus \(\ell=n-3\) bits have \(2^{\lceil\ell/2\rceil}\) reversal-fixed strings, giving
\[
N_n=\frac{2^\ell+2^{\lceil\ell/2\rceil}}2.
\]
The supplied inward masks exchange under reversal, with a middle bit fixed if present. Weak ordering therefore includes the symmetric words once. When the two pending vertices merge their weight occurs once. A middle uncut bit adds a leaf and a middle cut requires two different colours. I verified these three cases against the formulas implemented in `orders.cpp`, including zero-length half masks at order four. Unsigned arithmetic implements reduction modulo \(2^{64}\) throughout.

My `audit.cpp` instead grew the entire composition from left to right. With \(x_c=q^c,\ F_c=\sum_{b\ne c}x_b\), I initialized \(v_c=x_cF_c\). For every optional bit I branched into
\[
v'_c=v_cF_c\quad\text{or}\quad
v'_c=x_c\sum_{b\ne c}v_b .
\]
I concluded with \(\sum_c v_cF_c\) for the obligatory final leaf. This covers the star as well. I maintained the forward and reversed integers during recursion and retained the forward integer when it was at most its reversal. I partitioned the residues into 8,192 buckets using high bits of an odd multiple, then sorted and compared the original residues in each bucket. Equal residues always land in the same bucket. I checked the orbit count separately at every order.

For \(q=7\) the \(536{,}920{,}061\) representatives over orders 4–32 had no excess record within any order. The final seven results were:

| Order | Representatives | Excess records | Minimum residue |
|---:|---:|---:|---:|
| 26 | 4,196,352 | 0 | 1,994,766,533,596 |
| 27 | 8,390,656 | 0 | 3,902,650,865,712 |
| 28 | 16,781,312 | 0 | 15,569,685,692 |
| 29 | 33,558,528 | 0 | 1,148,292,066,128 |
| 30 | 67,117,056 | 0 | 38,655,049,340 |
| 31 | 134,225,920 | 0 | 80,081,165,552 |
| 32 | 268,451,840 | 0 | 58,217,173,900 |

Equality of integer polynomials implies equality under this evaluation and reduction. Distinct residues thus prove distinct polynomials without any assumption about collision probabilities. Orders one through three each have one type, and evaluation at one separates different orders.

**COMPUTED — CORRECT.** All 87 independent data rows agreed with the supplied log, including the minima. The controls gave the following results.

- At \(q=1\) and four colours, the six order-six representatives all gave \(972=4\cdot3^5\). At \(q=2\) and three colours, order twelve gave six excess records among 272.
- For \((3,4,2,3)\) and \((4,2,3,3)\), the common three-colour coefficient list in degrees 5 through 19 was
  \[
  (3,18,72,204,438,750,1023,1128,1023,750,438,204,72,18,3).
  \]
  The four-colour degree-eight coefficients were \(378,374\). This matches the source example after setting \(t=1\). [Source, §6](https://arxiv.org/pdf/2610.31785#page=25)
- At four colours and orders 4–31, \(q=5\) gave no ties and \(q=2\) gave one excess record, at order 31. For
  \[
  \begin{aligned}
  \alpha&=(3,1,1,2,2,3,4,2,1,1,3,2,1,5),\\
  \beta&=(4,1,2,1,1,2,1,3,1,1,2,2,1,2,2,5),
  \end{aligned}
  \]
  I obtained the respective exact values at 2
  \[
  23078222008663386109131801722880,\qquad
  22734651923163506479581042278400.
  \]
  Both reduce to `0xc8007e57348f8000`. The coefficients agree through degree 11 and are \(0,4\) at degree 12. This is a genuine collision of the evaluation control.
- I compared direct vertex-colouring enumeration with my coefficient-array calculation on all 126 oriented compositions of orders 4–9. The supplied packed calculation also passed these comparisons. Its initial all-ones row gives a common factor \(h-1\) on the first update, exactly removed by the final division. The base exceeds the sum of all coefficients, which rules out carries.

## 8. Scope and reproduction — PROVED / COMPUTED, CORRECT

**References:** `paper.md`, lines 219–225 and 235. `README.md`, lines 7–17. `run_checks.sh`, lines 1–19.

The distinction between the source's third specialization with a colour-count variable and the ordinary fourth specialization is accurate. The two related problem records address the two questions of Remark 3.11. I compared their locally available statements with the remark. [Source, §§3–5](https://arxiv.org/html/2610.31785v1#S3)

I verified all nine SHA-256 entries. I compiled the two supplied C++ programs in the working folder and ran them and the supplied Python program separately. All three output files matched byte for byte. I also checked that the independently generated order rows matched the saved data after the header. The largest supplied key vector has \(268{,}451{,}840\cdot8=2{,}147{,}614{,}720\) bytes on this host. The host denied the requested priority reduction by `nice`. The commands continued serially and completed within the run limit.

## What failed

**COMPUTED — CORRECT as a limitation, §8, line 221.** The proposed shortcut of ignoring lower residual sums at a target degree fails. For a concrete example take
\[
d=(2,1,3,4,1,5),\qquad d'=(2,1,4,3,1,5).
\]
Here the smaller endpoint residual is \(a=2\), the smallest flipped residual is \(b=3\), and the equal pair has residual 1. Set \(y_1=y_2=y_3=1\). In \([y_0^2q^5]A_d\), restrict to the two zero-coloured positions having residual sum \(s<5\). I obtained the following contributions by both truncated polynomial propagation and direct enumeration of spine colours.

| \(s\) | \(d\) | \(d'\) |
|---:|---:|---:|
| 0 | 0 | 0 |
| 1 | 0 | 0 |
| 2 | 19,204 | 19,204 |
| 3 | 2,812 | 2,806 |
| 4 | 648 | 648 |

For reproduction, enumerate \(c\in\{0,1,2,3\}^6\) with adjacent entries distinct and exactly two zeros. Set \(s=\sum_{i:c_i=0}d_i\). For each retained colouring initialize \(R_0=1,\ R_1=\cdots=R_5=0\). At each \(i\) repeat \(d_i\) times the simultaneous update
\[
R'_u=\sum_{\substack{0\le h\le\min(3,u)\\h\ne c_i}}R_{u-h}
\qquad(0\le u\le5).
\]
Add \(R_5\) to row \(s\). The lower-sum contribution changes by six. This verifies the obstruction to that shortcut. The example does not give equal four-colour polynomials.

**COMPUTED — CORRECT as controls.** The restricted contrast loses two ranks, the nonunit signs tie in the one distance statistic, and the order-31 evaluation at 2 collides. None is used as a positive certificate. In my own checks I corrected an initial truncation when summing polynomial rows of different lengths and an incorrect initial state for the folded contrast recurrence. The results above use zero extension of coefficient rows and the conditional extension recurrence stated in Section 5.

## What I did not check

**OPEN.** I did not establish unrestricted Conjecture 6.2, reconstruction for arbitrary repeated positive marks, general orientation beyond length 64, or the proposed endpoint criterion. I did not test separation against competitors outside either promised class except in the exhaustive order range.

I did not rerun the source authors' separate five-internal-vertex computations at orders 35, 40, 45 or 50, audit their supplementary code or verify their full reconstruction proofs. The live pages for references [2] and [3] were inaccessible through the web tool. I checked their local problem statements and independently verified the family argument used here. I did not check their formal proof developments, reproduce the historical search in lines 223–225, or test the release wrapper on other platforms.
