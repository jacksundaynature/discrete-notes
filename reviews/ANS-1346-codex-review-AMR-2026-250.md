# Independent referee report — Cyclic additive perfect codes in binary alphabet dimensions four and six, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-250](../papers/cyclic-additive-perfect-codes/paper.md) in a separate session of the same kind of system as the author. The reviewer checked the norm argument and improved bound and independently verified all three certificates. No repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `465f9c1d7270b03ab711be2142589ef4cdb2732e4205a470f5e1b8bfe2ae1b13`.

CORRECT

**PROVED — CORRECT.** The norm criterion is an equivalence for the cyclic action in the source. Theorem 1 covers every binary alphabet dimension \(2\le k\le7\) and every \(m\ge2\), using the three finite certificates below. Theorem 2 gives the stated sufficient bound, including equality at the lower endpoint. The abstract accurately describes both results. `paper.md` lines 9, 31–39, 41–59, 112–169.

**COMPUTED — CORRECT.** All three certificates passed independent finite-field calculations. The length-273 check gave each of the 4095 nonzero syndromes exactly once. For the two larger examples I verified irreducibility by polynomial gcds, computed norms by exponentiation, and found explicit shift multipliers of the required orders. All 93 nonzero norm exponents agree entry by entry with the transcript. The release checker also reproduced its transcript byte for byte. `paper.md` lines 61–110, `output/check.txt` lines 1–35.

**OPEN — CORRECT as a statement of scope.** The arguments do not decide the full question. In particular, \((2,8,3)\) escapes the stated criteria. `paper.md` lines 9, 173.

## 1. Source, definitions and quantifiers

**PROVED — CORRECT.** `paper.md` lines 13–39, 114, 124–127, 133, 169, 177–178.

I compared the question with §4, Question 1, p. 19, the alphabet and shift with §2, p. 2, and perfection with §3, p. 11. The source asks for an \(\mathbb F_q\)-linear subspace of \((\mathbb F_q^k)^n\), invariant under the right cyclic shift of the \(n\) blocks, with a unique decomposition of every word into a codeword and an error in at most one block. The length is \(n=(q^{km}-1)/(q^k-1)\), \(q\) is a prime power, \(k,m\ge2\), and the hypothesis is \(\gcd(m,q-1)=1\). The manuscript has the correct quantifiers and metric. Question 1 imposes no additional condition on the scalar dual. The cited Theorem 3.4, Lemmas 3.5–3.6, Corollary 3.7 and check matrix (3.8) agree with the uses made of them. [Li and Yuan, §§2–4](https://arxiv.org/pdf/2611.13044v1#page=19)

## 2. Norm criterion and cyclicity

**PROVED — CORRECT.** `paper.md` lines 43–59.

Put \(Q=q^k\), \(K=\mathbb F_Q\), \(E=\mathbb F_{Q^m}\) and \(n=1+Q+\cdots+Q^{m-1}\). The map \(N(x)=x^n\) on \(E^\times\) has image of order \(Q-1\) and kernel of order \(n\) by cyclicity. Its image is \(K^\times\).

Suppose \(N\) bijects a \(k\)-dimensional \(\mathbb F_q\)-space \(A\) onto \(K\). Choose a linear isomorphism \(L:\mathbb F_q^k\to A\) and a generator \(\beta\) of the kernel. Set
\[
H(x)=\sum_{i=0}^{n-1}\beta^iL(x_i).
\]
The right shift multiplies \(H\) by \(\beta\), including the wraparound because \(\beta^n=1\). Each \(y\ne0\) determines a unique \(a\in A\) with \(N(a)=N(y)\) and a unique \(0\le i<n\) with \(y/a=\beta^i\). Thus the syndrome determines exactly one error of weight at most one, with zero corresponding to zero. Subtracting that error gives the unique codeword. Surjectivity gives dimension \(kn-km\).

Conversely, in the quotient \(W\) by a cyclic perfect code, the errors of weight at most one give exactly \(1+n(Q-1)=q^{km}\) distinct cosets exhausting \(W\). Consequently each block injects into \(W\), and its image \(A_i\) meets every other block image only at zero. The induced shift \(T\) satisfies \(T^n=1\) and cycles the \(A_i\). If \(T^j\) fixes a nonzero vector, uniqueness of its block forces \(n\mid j\).

Choose a minimal nonzero \(T\)-invariant subspace \(U\). For \(0\ne v\in U\), the map \(f\mapsto f(T)v\) from \(\mathbb F_q[X]\) is onto \(U\) by minimality. Its kernel is maximal because \(U\) is simple as a module. Thus \(U\) identifies with a field of size \(q^d\), \(d=\dim U\), and \(X\) acts by a multiplier of exact order \(n\) by the fixed-vector argument. Hence
\[
n\mid q^{\gcd(d,km)}-1.
\]
A proper divisor of \(km\) is at most \(km/2\), whereas \(n>q^{k(m-1)}\ge q^{km/2}\), including \(m=2\). Therefore \(d=km\). The field model covers all of \(W\), and the multiplier generates the unique subgroup of order \(n\), namely the norm kernel. The translates of \(A_0^\times=A_0\setminus\{0\}\) partition \(E^\times\), so \(A_0^\times\) contains exactly one representative of each kernel coset. Adding zero proves the equivalence.

Finally \(N(\lambda a)=\lambda^mN(a)\) for \(\lambda\in\mathbb F_q^\times\). Injectivity for fixed \(a\ne0\) forces the \(m\)-power map to have trivial kernel on this cyclic group, giving the claimed gcd condition.

## 3. Finite certificates

### Length 273

**COMPUTED — CORRECT.** `paper.md` lines 63–82, `programs/check.py` lines 10–60, `output/check.txt` lines 1–6.

I used binary polynomial multiplication and reduction modulo \(t^{12}+t^6+t^4+t+1\), followed by binary exponentiation. For exponents \(4095,1365,819,585,315,15,273\), I obtained respectively
\[
1,\ 70,\ 3214,\ 937,\ 2693,\ 664,\ 1971.
\]
Since \(4095=3^2\cdot5\cdot7\cdot13\), these tests give order 4095. Every nonzero residue is then a power of a unit, proving the field assertion. The element \(\beta=t^{15}\) has order 273 and \(g=t^{273}\) has order 15.

With low bits first, my masks and logarithms of \(a^{273}\) to base \(g\) were

```text
1 2  3 116 117 118 119 300 301 302 303 344 345 346 347
0 1 14   6  12  10   4   5   2   7   3   9   8  11  13
```

The 15 distinct nonzero sums prove independence, and the second row proves norm bijectivity. I separately counted \(\beta^i a\) for every \(0\le i<273\) and every one of these 15 inputs. Each nonzero residue occurred once, and zero occurred zero times.

The complete code is the binary kernel of
\[
\sum_{i=0}^{272}(t^{15})^i
\bigl(x_{i,0}+t x_{i,1}+
(t^6+t^5+t^4+t^2)x_{i,2}+
(t^8+t^5+t^3+t^2)x_{i,3}\bigr)=0
\]
in this quotient. The last two coefficients encode 116 and 300. The syndrome rank is 12, giving \(1092-12=1080\) binary dimensions.

### Extension degrees 9 and 21

**COMPUTED — CORRECT.** `paper.md` lines 84–102, `programs/check.py` lines 73–147, 198–200, `output/check.txt` lines 8–18.

I used the following complete inputs, with coefficients in ascending order and bit \(j\) representing \(u^j\).

| \(k,m\) | Base modulus \(D\) | Coefficients of \(h\) |
|---|---|---|
| \(4,9\) | \(u^4+u+1\) | `2,14,1,12,3,12,13,13,12,1` |
| \(6,21\) | \(u^6+u+1\) | `2,4,38,20,39,3,34,31,34,46,53,31,18,9,7,25,12,40,28,23,44,1` |

In each base ring I obtained every nonzero encoding among \(u^0,\ldots,u^{Q-2}\). For the tower I used polynomial multiplication followed by long division, with no multiplication determinants for the norm calculation. In both cases \(X^{Q^m}\equiv X\bmod h\). My Euclidean gcds, before monic normalization, were

| \(k,m\) | Prime \(p\mid m\) | \(\gcd(h,X^{Q^{m/p}}-X)\) in the base-field encoding |
|---|---|---|
| \(4,9\) | 3 | 2 |
| \(6,21\) | 3, 7 | 25, 1 respectively |

All are units. Indeed \(X^{Q^m}-X\) has simple roots and its irreducible factors have degrees dividing \(m\). Every proper divisor of \(m\) divides \(m/p\) for some prime \(p\mid m\). The gcds exclude every smaller factor degree, proving irreducibility since \(\deg h=m\).

For each of the \(2^k\) masks \(a\) I computed
\[
v_a=\sum_{j=0}^{k-1}((a\mathbin{\mathrm{div}}2^j)\bmod2)\theta^j,\qquad
y_a=v_a^{(Q^m-1)/(Q-1)}\pmod h .
\]
The zero mask gave zero. The nonzero masks in increasing order gave the following exponents to base \(u\).

```text
(4,9)
0 1 4 2 8 5 10 3 14 9 7 6 13 11 12

(6,21)
0 1 8 2 16 9 45 3 53 17 13 10 41 46 24 4
32 54 36 18 27 14 49 11 30 42 61 47 21 25 51 5
59 33 23 55 34 37 29 19 39 28 38 15 6 50 56 12
58 31 40 43 44 62 20 48 57 22 7 26 60 52 35
```

Each list is a permutation of \(0,\ldots,Q-2\). Direct powering of \(h'(\theta)\) by the same norm exponent gave 15 and 24 respectively.

I also evaluated the multiplier prescription at line 93. In base-\(Q\) encoding \(\sum_j a_jQ^j\) for \(\sum_j a_j\theta^j\), my results were

| \(k,m\) | First \(z\) | \(\beta=z^{Q-1}\) |
|---|---:|---:|
| \(4,9\) | 17 | `46059709831` |
| \(6,21\) | 64 | `26026851732991943370000382107830011212` |

For each I checked \(\beta^n=1\) and \(\beta^{n/p}\ne1\) for every distinct prime divisor of \(n\). The factorizations used were
\[
\begin{aligned}
n_{4,9}&=3^2\cdot7\cdot13\cdot19\cdot37\cdot73\cdot109,\\
n_{6,21}&=3\cdot7\cdot19\cdot43\cdot73\cdot127\cdot337\cdot5419
\cdot92737\cdot649657\cdot77158673929.
\end{aligned}
\]
I factored by trial division and checked the products. For \(1\le z<Q\) the proposed multiplier is 1. In the first case \(z=16\) also failed the order test. These values specify both codes completely by taking \(L(b)=\sum_{j<k} b_j\theta^j\) in the equation \(H(x)=0\) of §2.

**PROVED — CORRECT.** `paper.md` lines 93–102, `programs/check.py` lines 94–147. The release's alternative tests are sufficient. In the quotient, \(\det M_{h'}\ne0\) makes multiplication by \(h'\) onto, giving an inverse to \(h'\) and hence \(\gcd(h,h')=1\). The Chinese remainder decomposition then has one field per distinct factor. The \(Q\)-Frobenius fixes exactly \(K\) in each, so the nullity of Frobenius minus identity counts the factors. The ranks 8 and 20 give one factor each. After splitting, multiplication by \(v\) has diagonal entries the conjugate evaluations, whose product is its norm.

The checker produces \(X^{iQ}-X^i\) in column \(i\) by shifting \(Q\) times between columns. Its elimination uses the inverse of the pivot even when the logarithm is zero, and row swaps have sign 1 in characteristic two. In full rank the product of pivots is the determinant. A skipped pivot implies singularity for these square matrices. The derivative vector has the correct odd-index coefficients. Thus the transcript tests the maps used in the proof.

### Controls and symmetry

**COMPUTED — CORRECT.** `paper.md` lines 104–110, `programs/check.py` lines 46–70, 82–92, 148–154, 180–195, `output/check.txt` lines 5–7, 12, 14, 18, 25–34.

- With \(\beta^3\) the order is \(273/3=91\). I counted 1365 distinct nonzero syndromes. Each original norm class now contributes 91.
- Replacing the last basis vector by the first gave 8 and 32 norm images including zero. The resulting spaces have dimensions \(k-1\), and the original restricted norms are injective.
- For \(X^9\) over \(\mathbb F_{16}\), the derivative gcd is \(X^8\) and the fixed-space test gives rank 8. For \(X^9+1\) the derivative gcd is 1 and the rank is 4. I computed these ranks by expanding the maps into binary columns and dividing the binary ranks by four. The rejection stages agree with the transcript.
- On \(K\) the norm is \(x^m\), with image size \(1+(Q-1)/\gcd(m,Q-1)\), giving 6, 6 and 4. I obtained these sizes directly.
- For each of all 4096 values of \(z\), I formed the binary span of \(1,z,z^2,z^3\) and raised every distinct member to 273. The maximum image size including zero was 14, attained 180 times. The released test counts nonzero image classes, so its success condition is equivalent even for dependent lists.
- For degree 21 I computed coefficient \(i\) of the translate as \(\sum_{j\ge i}\binom ji h_j^8\) in characteristic two. All 22 entries matched \(h\). If \(R_h\) denotes its root set, the identity gives \(R_h+1=R_h^8\). For binary \(f\), multiplying \(f(\alpha+1)\) over \(\alpha\in R_h\) therefore gives \(\prod_{\alpha\in R_h} f(\alpha)^8=N(f(\theta))^8\).

## 4. All extension degrees in Theorem 1

**PROVED — CORRECT.** `paper.md` lines 114–122.

For \(m=su\) and \(x\in\mathbb F_{Q^s}\), the \(m\) conjugates repeat the \(s\) conjugates \(u\) times. Thus \(N_m(x)=N_s(x)^u\), and \(\gcd(u,Q-1)=1\) preserves bijectivity including zero.

Write \(k=ep\) with \(p\) prime, \(r=2^e\), and assume \(\gcd(m,r-1)=1\). Take in \(s\) the full powers of primes of \(m\) dividing \(Q-1=r^p-1\). The complementary factor \(u\) is coprime to \(Q-1\). For \(s=1\) use \(K\) and lift. Otherwise each prime \(\ell\mid s\) is odd and the order of \(r\bmod\ell\) divides \(p\) and exceeds one, hence equals \(p\). This makes \(s\) coprime to every \(r^j-1\) for \(1\le j<p\).

For \(\ell\mid s\) and \(a\equiv1\bmod\ell\), a power prime to \(\ell\) preserves \(v_\ell(a-1)\) by the geometric sum. In \((1+(a-1))^\ell-1\) the first term has valuation \(1+v_\ell(a-1)\) and all others have strictly larger valuation since \(\ell\) is odd. Consequently
\[
v_\ell(Q^i-1)=v_\ell(Q-1)+v_\ell(i).
\]
It follows that \(s(Q-1)\mid Q^i-1\) exactly when \(s\mid i\). An element \(w\) of order \(s(Q-1)\) exists in \(\mathbb F_{Q^s}\), has degree \(s\) over \(K\), and \(c=w^s\) has order \(Q-1\). Hence \(X^s-c\) is its minimal polynomial and \(\mathbb F_r(w)\) contains \(K=\mathbb F_r(c)\). In particular evaluation at \(w\) is injective on polynomials of degree below \(p\), even if \(s<p\).

For \(f=b\prod_i(X-\alpha_i)\ne0\) in this polynomial space, multiply over the conjugates of \(w\) to get
\[
N_s(f(w))=b^s\prod_i(c-\alpha_i^s).
\]
Each nonzero root has order dividing \(r^j-1\) for some \(j<p\). A positive inverse of \(s\) modulo the lcm of those group sizes reverses the powering on all roots and leading coefficients. Zero roots are fixed, multiplicities are preserved, and Frobenius stability keeps the transformed coefficients in \(\mathbb F_r\). This gives a permutation including constants and the zero polynomial. Evaluation at \(c\) is bijective by its degree \(p\). Restricting scalars gives binary dimension \(ep\), and lifting finishes the argument. This agrees with the source's prime-dimension construction. [Li and Yuan, Lemma 3.5 and Theorem 3.4](https://arxiv.org/pdf/2611.13044v1#page=14)

**PROVED and COMPUTED — CORRECT.** `paper.md` lines 124–129, `programs/check.py` lines 157–171, `output/check.txt` lines 19–22.

I enumerated every monic binary polynomial of degrees 1 through 7, testing all monic divisors through half its degree. The counts were \(2,1,2,3,6,9,18\).

- For \(k=2,3,5,7\), take \(e=1\). The gcd condition is automatic.
- For \(k=4\), \(S=5\) gives the old cutoff 12. For \(2\le m<12\), \(e=2\) leaves exactly \(3,6,9\). The degree-three space lifts to 6 since \(\gcd(2,15)=1\). The two degree-four-alphabet certificates cover 3 and 9.
- For \(k=6\), \(S=14\) gives cutoff 30. The two choices \(e=2,3\) leave multiples of both 3 and 7. In \(2\le m<30\) this gives exactly 21.

At and above the cutoffs Theorem 2 suffices since \(C\ge1\). This covers every integer in Theorem 1.

## 5. General bound in Theorem 2

**PROVED — CORRECT.** `paper.md` lines 131–149.

Let \(\mathcal P\) be the monic irreducibles of degrees \(1,\ldots,k-1\), \(B=\sum_P\deg P\), \(G=K^\times/\mathbb F_q^\times\), \(R=|G|=(Q-1)/(q-1)\), and \(Z=Q^m\). Choose \(c\) of degree \(k\) over \(\mathbb F_q\). If \([P(c)]=[P'(c)]\), then \(P-aP'\) vanishes at \(c\) for some \(a\in\mathbb F_q^\times\). Its degree is below \(k\), so it is zero, and monicity forces \(a=1\). Thus the degree-preserving permutations give exactly \(C\) distinct targets in \(G^S\).

At an eligible \(\theta\) no nonzero polynomial of degree below \(k\) vanishes, by factorization. For a hit, the norm class of each evaluated monic polynomial equals the class at \(c\) of the polynomial obtained by permuting its irreducible factors, including multiplicities. This substitution has an inverse and preserves degree and the empty product. Evaluation at \(c\) identifies the polynomial space with \(K\), and each nonzero scalar orbit has one monic representative. Thus the monic inputs give every class once. For scalar multiples the norm multiplies by \(a^m\), which permutes \(\mathbb F_q^\times\) under the stated gcd hypothesis. Zero completes the bijection.

**PROVED — CORRECT.** `paper.md` lines 151–159.

Write \(M=R^S\). For the indicator \(F\) of the targets, normalized orthogonality gives \(\widehat F(1)=C/M\) and \(\sum_\chi|\widehat F(\chi)|^2=C/M\). There are \(M\) characters. Cauchy–Schwarz therefore gives \(\sum_\chi|\widehat F(\chi)|\le\sqrt C\). This accounts for the square root in the gain from counting the targets together.

For a nonprincipal tuple, restrict to its nontrivial coordinates of total degree \(b\). The map \(E^\times\to G\) is onto, so every supported character lifts to a nontrivial one. Distinct irreducibles remain coprime over \(E\) by Bézout, and finite-field separability makes each squarefree there. Each has a simple root over the algebraic closure and hence cannot be a power of the corresponding character order. These are the hypotheses of Wan's estimate with base field of size \(Z\), including when a support polynomial splits. The complete sum is bounded by \((b-1)\sqrt Z\). Supported roots already contribute zero. Removing all other excluded points costs at most \(B-b\), so the restricted sum is bounded by \((B-1)\sqrt Z\), also for \(b=1\). I read the statement directly in the published paper. [Wan, Corollary 2.3, p. 1199, equation (2.8)](https://citeseerx.ist.psu.edu/document?doi=b23cd03892ae60a1ba26d17488423f9b2e05812c&repid=rep1&type=pdf#page=5)

There are at least \(Z-B\) eligible elements. The principal term and the absolute error bound give at least
\[
(Z-B)\frac{C}{R^S}-(B-1)\sqrt Z\sqrt C
\]
hits. This is strictly positive precisely when the sufficient inequality at lines 143–145 holds for this lower bound.

**PROVED — CORRECT.** `paper.md` lines 161–167.

The degree count gives \(B\le\sum_{j=1}^{k-1}q^j=(Q-q)/(q-1)\le Q-2\). For \(m\ge2\), \(Z\ge Q^2\), so \(B/Z<1/Q\). Even at equality in \(m\ge2S+2-\log_Q C\) we have \(\sqrt{ZC}\ge Q^{S+1}\), whence
\[
(1-B/Z)\sqrt{ZC}>(Q-1)Q^S>(B-1)R^S .
\]
The last step uses \(R\le Q\) and \(B\ge q\ge2\). This proves strict positivity without rounding the logarithm or assuming \(m>2\).

**COMPUTED — CORRECT.** `paper.md` line 169, `programs/check.py` lines 172–177, `output/check.txt` lines 23–24.

For \(q=2,k=8\) my direct counts give
\[
S=41,\qquad B=232,\qquad C=2!\,1!\,2!\,3!\,6!\,9!\,18!
=40146509439381484339200000 .
\]
The exact adjacent powers are \(256^{10}=1208925819614629174706176\) and \(256^{11}=309485009821345068724781056\). The real cutoff lies strictly between 73 and 74. I also tested the squared inequality \((Z-232)^2C>231^2Z\,255^{82}\) at \(m=3,73,74\), obtaining false, false, true. At 75 the old cutoff is 84, \(8\) is composite, and the only prime divisor of \(8\) is \(2\), giving \(\gcd(75,2^4-1)=15\). The comparison with the two cited source criteria is accurate. [Li and Yuan, Theorem 3.4 and Corollary 3.7](https://arxiv.org/pdf/2611.13044v1#page=17)

## 6. Reproduction and scope

**COMPUTED — CORRECT.** `README.md` lines 6–16, `run_checks.sh` lines 1–9, `SHA256SUMS` lines 1–5, `output/check.txt` lines 1–35.

I verified all five SHA-256 entries independently, copied the release into the working folder, and ran `./repro/run_checks.sh` there because line 5 creates a temporary file beside the script. It returned exit status zero and `ALL CHECKS PASSED`. I compared the copied files with the read-only originals byte for byte. My separate program `independent.py` used direct polynomial arithmetic, Frobenius congruences, Euclidean gcds, norm powers and direct syndrome counts. It completed with exit status zero after the correction described below.

**OPEN — CORRECT as scoped.** `paper.md` line 173. For \((2,8,3)\) the scalar-restriction gcd is 3, the large-degree inequality fails, and the three certificates have other parameters. The length-273 enumeration excludes only the specified power lists in that field. It supplies no obstruction for arbitrary spaces in dimension eight.

## What failed

The negative controls failed in the stated ways. I found no missing case, false mathematical claim, or gap in the finite coverage of either theorem.

My first optional multiplier calculation omitted the factor \(2^{2m}+1\) when factoring \(2^{4m}-1\). The factor-removal check stopped that run. I restored the factor and reran the whole independent program, including the product and order checks. The DOI resolver was inaccessible through the web tool, so I checked Wan's Corollary 2.3 in a copy of the published article.

## What I did not check

I did not reconstruct the original certificate searches, inspect their logs, classify all working subspaces, or enumerate all codewords or errors of the two long codes. I used Wan's published character-sum estimate without independently proving it. I did not audit the search history in `paper.md` line 175, the authorship and review-history metadata, or portability across every stated Python and shell version.
