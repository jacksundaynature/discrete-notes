# Referee report on AMR-2026-135, frozen v1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-135](../papers/z4z8-additive-hadamard-codes/paper.md), which it calls version 1; the line numbers refer to it. Afterwards the quantifier of the main statement, the quotations, the section on prior work and the remark on equivalence were changed; this was not reviewed again. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `73267edc10bc22ed0f21842603fad34678a87875c92867d37e4bb5bf2d8ba377`.

**Verdict — CORRECT for Theorems 1 and 2.** The example answers the stated existence question. The character argument proves both directions of the type classification and forces the two alphabet sizes. The minimum binary length is 16. Two passages need substantive revision before circulation.

- **WRONG as written, line 9.** The numerical conditions characterize *realizable types*. They do not make every subgroup of that type Hadamard. Both one-entry controls in line 78 are counterexamples.
- **GAP resolved, line 68.** Krotov’s equivalence permits coordinatewise multiplication by units. The universal permutation-equivalence and binary-equivalence assertions in the subsequent papers are **WRONG** under their stated definitions. The rank-6 and rank-7 examples are valid. Moreover, the mixed example in Theorem 1 is permutation equivalent to a pure \(\mathbb Z_8\) Gray image of rank 7. An explicit permutation is given below.

**Prior work matters for the presentation.** The existence direction and the coordinate counts follow immediately by deleting a quotient simplex code from the mixed-alphabet simplex construction of Shi, Wu and Krotov. The converse needs an argument. I found no earlier explicit resolution of the stated mixed-alphabet question in the material searched. The citation and DataCite coverage was incomplete. I make no novelty claim.

Line numbers below refer to `paper.md`, SHA-256 `f34f2bd8c72fabd089a22e7a249dfef7a03c2faee3504767a911382bcd426c80`. I verified all 14 entries of the frozen checksum manifest. Source line numbers refer to the arXiv TeX versions identified below. **PROVED** denotes an argument given here. **COMPUTED** denotes a finite check with its range specified.

## 1. The question and the definitions

### Source text

The following quotations reproduce the wording and mathematics of [Bhunia, arXiv:2610.00142v2](https://arxiv.org/abs/2610.00142). I expanded TeX macros, rendered the mathematics and joined source lines. The reference numbers in the quotations belong to that paper.

**Open statement, §7, p. 44, lines 2693–2696**

> In the same direction, the existence of \(\mathbb Z_4\mathbb Z_8\)-additive Hadamard codes, that is, the case \(\alpha_1=0\), \(\alpha_2\not=0\), \(\alpha_3\not=0\), is still open, whereas the case \(\alpha_1\not=0\), \(\alpha_2=0\), \(\alpha_3\not=0\) cannot occur [32].

**Additive code and empty coordinate blocks, §1, lines 90–97**

> Similarly, a nonempty subset of \(\mathbb Z_{2^s}^n\) is a \(\mathbb Z_{2^s}\)-additive code if it is a subgroup of the additive group of \(\mathbb Z_{2^s}^n\). A \(\mathbb Z_2\mathbb Z_4\mathbb Z_8\)-additive code is a subgroup of \(\mathbb Z_2^{\alpha_1}\times\mathbb Z_4^{\alpha_2}\times\mathbb Z_8^{\alpha_3}\). Note that a \(\mathbb Z_2\mathbb Z_4\mathbb Z_8\)-additive code is a linear code over \(\mathbb Z_2\) when \(\alpha_2=\alpha_3=0\), a \(\mathbb Z_4\)-additive or \(\mathbb Z_8\)-additive code when \(\alpha_1=\alpha_3=0\) or \(\alpha_1=\alpha_2=0\), respectively, and a \(\mathbb Z_2\mathbb Z_4\)-additive code when \(\alpha_3=0\).

**Carlet map, §1, equation (1), lines 125–138**

> \[
> \phi_s(u)=(u_{s-1},u_{s-1},\dots,u_{s-1})+(u_0,\dots,u_{s-2})Y_{s-1},
> \]
> where \(u\in\mathbb Z_{2^s}\); \([u_0,u_1,\dots,u_{s-1}]_2\) is the binary expansion of \(u\), that is, \(u=\sum_{i=0}^{s-1}u_i2^i\) with \(u_i\in\{0,1\}\); and \(Y_{s-1}\) is a matrix of size \((s-1)\times2^{s-1}\) whose columns are all the vectors of \(\mathbb Z_2^{s-1}\), ordered in ascending order by reading them as binary expansions of the elements of \(\mathbb Z_{2^{s-1}}\). Note that \(\phi_1\) is the identity map and that \(\phi_2\) is the Gray map \(\phi\) given above. We define \(\Phi_s:\mathbb Z_{2^s}^n\rightarrow\mathbb Z_2^{n2^{s-1}}\) as the component-wise extended map of \(\phi_s\), and a Gray map \(\Phi\) from \(\mathbb Z_2^{\alpha_1}\times\mathbb Z_4^{\alpha_2}\times\mathbb Z_8^{\alpha_3}\) to \(\mathbb Z_2^N\), where \(N=\alpha_1+2\alpha_2+4\alpha_3\), by
> \[
> \Phi(\mathbf u_1\mid\mathbf u_2\mid\mathbf u_3)=(\mathbf u_1,\Phi_2(\mathbf u_2),\Phi_3(\mathbf u_3)),
> \]
> for any \(\mathbf u_i\in\mathbb Z_{2^i}^{\alpha_i}\), where \(1\leq i\leq3\).

Thus for \(u=u_0+2u_1+4u_2\), in the source’s column order,

\[
\phi_3(u)=(u_2,\ u_2+u_0,\ u_2+u_1,\ u_2+u_0+u_1)
\]

over \(\mathbb F_2\). In order \(u=0,\ldots,7\) the blocks are `0000 0101 0011 0110 1111 1010 1100 1001`.

**Type, §1, lines 146–153**

> Similarly, if \(\mathcal C\subseteq\mathbb Z_2^{\alpha_1}\times\mathbb Z_4^{\alpha_2}\times\mathbb Z_8^{\alpha_3}\) is a \(\mathbb Z_2\mathbb Z_4\mathbb Z_8\)-additive code, we say that its Gray map image \(C=\Phi(\mathcal C)\) is a \(\mathbb Z_2\mathbb Z_4\mathbb Z_8\)-linear code of length \(\alpha_1+2\alpha_2+4\alpha_3\). Since \(\mathcal C\) can be seen as a subgroup of \(\mathbb Z_8^{\alpha_1+\alpha_2+\alpha_3}\), it is isomorphic to \(\mathbb Z_8^{t_1}\times\mathbb Z_4^{t_2}\times\mathbb Z_2^{t_3}\), and we say that \(\mathcal C\), or equivalently \(C=\Phi(\mathcal C)\), is of type \((\alpha_1,\alpha_2,\alpha_3;t_1,t_2,t_3)\).

**Hadamard condition, §1, lines 163–164 and 206–209**

> A binary code of length \(N\), \(2N\) codewords and minimum distance \(N/2\) is called a Hadamard code.

> Similarly, the \(\mathbb Z_2\mathbb Z_4\mathbb Z_8\)-additive codes such that after the Gray map \(\Phi\) give Hadamard codes are called \(\mathbb Z_2\mathbb Z_4\mathbb Z_8\)-additive Hadamard codes and the corresponding images are called \(\mathbb Z_2\mathbb Z_4\mathbb Z_8\)-linear Hadamard codes.

### Scope and corrections

**CORRECT — PROVED, lines 13, 17, 19, 22.** The question explicitly asks for an empty binary block and two nonempty higher-alphabet blocks. The forbidden case in the other half of the sentence has the *quaternary* block empty. The example has \((\alpha_1,\alpha_2,\alpha_3)=(0,4,2)\). Each of its coordinate projections is onto. Its abstract group has \(t_3=0\), a separate parameter from \(\alpha_1\).

The subgroup definition permits an identically zero projection, a projection of lower order, zero entries in a generator, and zero entries in a word. There is no extra definition requiring full order in every column. **The Hadamard condition forces full projection order**, as proved at lines 54–56. This distinction matters for the necessity proof.

The recursive family in [1] has all three blocks nonempty and \(t_3\ge1\), by lines 224–229 and 517–534. The paper explicitly limits its mixed-family classification at lines 2677–2684. No theorem there excludes this example. The restriction on the comparison family of pure codes is a separate issue discussed in §4 below. [Bhunia, §7](https://arxiv.org/pdf/2610.00142#page=44)

**WRONG as a claim of verbatim transcription, lines 13, 15, 18, 20.** Line 13 gives the right sentence from [1], but [2], §5, lines 2016–2019, has the citation **[31]** in place of **[32]**. Line 18 quotes a paraphrase of the component-wise extension. Line 20 omits the intervening qualification about the Gray image. Use the text above or explicitly label those passages as paraphrases. [Bhunia, earlier profile paper, p. 31](https://arxiv.org/pdf/2609.09969#page=31)

**Important contrary statement omitted at lines 86–88.** The TeX of [3], line 210 of arXiv:2301.09404, says “there are no \(\mathbb Z_2\mathbb Z_4\mathbb Z_8\)-linear Hadamard codes neither with only \(\alpha_1=0\) nor with only \(\alpha_2=0\)”. The first exclusion is **WRONG** by Theorem 1. This is a background assertion citing Krotov and Shi–Wu–Krotov. Their results do not justify that exclusion. The later [5], lines 2611–2614, [2] and [1] explicitly call it open. Cite both the earlier assertion and the later open formulation. [Construction paper](https://arxiv.org/abs/2301.09404) · [Rank and classification paper](https://arxiv.org/abs/2609.06244)

## 2. Proof audit

### Theorem 1

| Report lines | Verdict | Independent check |
|---|---|---|
| 24, 34 | **CORRECT — PROVED** | The rows have orders 8 and 4. Recover \(y\) from coordinate 1 and \(x\) from coordinate 5 minus \(2y\) modulo 8. Thus the parameter homomorphism is injective, its image has size 32 and the type is \((0,4,2;1,1,0)\). Write “\((x,y)\mapsto g\) is injective” at line 34. |
| 32 | **CORRECT — PROVED** | Different lower digit vectors give a nonconstant affine difference, balanced by pairing arguments differing in a position with coefficient 1. Equal lower digits give identical or complementary blocks. This proves both the weight formula and the difference-distance formula without assuming additivity of the Gray map. |
| 36 | **CORRECT — PROVED** | Odd \(x\) permutes the four residues modulo 4. Their total weight is 4. Each of the two odd octary symbols has weight 2. |
| 37 | **CORRECT — PROVED** | For \(x=2z\) with \(z\) odd, the two repeated quaternary pairs contribute 4. The octary difference is \(4z=4\bmod 8\), so the octary blocks are complementary and contribute 4. |
| 38 | **CORRECT — PROVED** | For \(x=4z\), odd \(y\) gives \(4+4=8\). For \(y=2v\) the weight is \(8v+8((z+v)\bmod2)\). In order \((z,v)=00,01,10,11\) this gives \(0,16,8,8\). |
| 40, 42 | **CORRECT — PROVED** | The unique word of weight 16 corresponds to \((0,2)\). Each other nonzero difference has weight 8. Every difference occurs in 32 ordered pairs, giving \(32,960,32\) pairs at distances \(0,8,16\). |

**WRONG as literally quantified, line 9.** The phrase “a subgroup of abstract type … is a Hadamard code of this kind if and only if” makes the displayed conditions sufficient for an individual embedding. Replacing \(3x+2y\) by \(2x+2y\) still allows recovery of \(x,y\) from coordinates 1 and 5. At \((x,y)=(4,0)\) the weight drops to 4. Even requiring onto projections is insufficient, as the quaternary control below shows. Replace this sentence with the existential wording of lines 26–27.

### Theorem 2

**CORRECT — PROVED, lines 26–28.** For prescribed \(G\) and positive block sizes there exists such an embedding precisely when \(a,b\ge1\) and the sizes have the stated values. The following checks include the converse and the uniqueness implicit in the proof.

**Lines 46–52, Step 1 — CORRECT.** For \(m=4,8\) the odd-power sum is

\[
\zeta_m^u\sum_{j=0}^{m/2-1}(\zeta_m^{2u})^j.
\]

It vanishes unless \(m/2\mid u\), and takes the values \(m/2,-m/2\) at \(0,m/2\). Thus it is \(m/2-2w_m(u)\). Summing over coordinates gives \(S(0)=N\), nonnegative integral character multiplicities, and \(\sum b_\chi=N\). No assumption about projections is needed here. The equivalence with the binary minimum-distance condition uses the difference-distance identity and injectivity.

**Line 54, Step 2 — CORRECT.** With \(T=-\sum_{g\ne0}S(g)\), the trivial multiplicity is an integer in \([0,1/2]\), so it vanishes and \(T=N\). Inverting at any character gives

\[
|2N b_\chi-N|\le T=N.
\]

Therefore each \(b_\chi\) is 0 or 1. Equality in the triangle inequality forces \(\chi(g)=1\) everywhere on the negative support for \(b_\chi=0\), and \(\chi(g)=-1\) there for \(b_\chi=1\). Characters separate points, so the support is a singleton \(h\). It is nonempty since \(T>0\). Every character annihilates \(2h\), and \(h\ne0\), hence \(h\) is an involution. Fourier inversion gives

\[
S=N(\delta_0-\delta_h),\qquad b_\chi=\frac{1-\chi(h)}2.
\]

In particular \(\Phi(h)=\mathbf1\), and the minimum is attained at every \(g\notin\{0,h\}\). Here \(N>1\).

**Lines 56–58, Step 3 necessity — CORRECT.** If \(\psi=\chi_{i,1}\) has order smaller than \(m_i\), then \(1\) and \(1+m_i/2\) are distinct allowed odd exponents with equal powers. This contradicts multiplicity one. Thus every projection is surjective, including when the original definition admitted lower-order and zero projections. Odd powers give exactly the generators of the cyclic subgroup, and repeated subgroups would repeat characters. The generator sets, rather than the entire cyclic subgroups, partition the negative half.

**Line 60, Step 3 sufficiency — CORRECT.** Evaluation at a nonzero involution \(h\) is a surjective map \(\widehat G\to\{\pm1\}\). If no character of order at most two is negative there, the negative half consists of entire generator sets of order 4 and 8. Choosing one generator per set gives a coordinate homomorphism by taking its discrete exponent in the corresponding roots of unity. Orthogonality gives

\[
\sum_{\chi(h)=-1}\chi(g)
=\frac12\sum_{\chi\in\widehat G}\bigl(\chi(g)-\chi(g+h)\bigr)
=\frac{|G|}{2}(\delta_0(g)-\delta_h(g)).
\]

The total binary length is \(|G|/2\). Every nonzero message has positive weight, proving injectivity. A character negative on \(h\) must have order at least 4, so \(|G|\ge4\) and there is a message outside \(\{0,h\}\) giving distance \(N/2\). This supplies the one implicit minimum-attainment check.

**Line 62, Step 4 — CORRECT, with one endpoint correction.** Characters of order dividing \(2^j\) are the dual of \(G/2^jG\), so their common kernel is \(2^jG\). Absence of binary coordinates forces \(h\in2G\). An involution in \(2G\) has the form \((4u,2v,0)\), **with \((u,v)\ne0\)**. The sentence “its elements of order 2 are those in \(4\mathbb Z_8^a\times2\mathbb Z_4^b\)” includes zero as written. Insert “nonzero” or say “order dividing 2.”

If \(h\in4G\), every negative character has order 8, so \(\alpha_2=0\). Otherwise \(h\in2G\setminus4G\), which requires and permits \(b\ge1\). Of the \(L=4^{a+b}2^c\) characters annihilating \(4G\), exactly half are negative on \(h\). All those negative characters have order 4. The other \((|G|-L)/2\) negative characters have order 8. Dividing by the respective generator counts gives

\[
\alpha_2=\frac L4=2^{2a+2b+c-2},\qquad
\alpha_3=\frac{|G|-L}{8}=2^{2a+2b+c-3}(2^a-1).
\]

The latter is positive precisely for \(a\ge1\). Conversely choose \(h\) equal to \(2\) in a single \(\mathbb Z_4\) factor and zero elsewhere. Step 3 constructs the required subgroup. The binary length is \(N=|G|/2=2^{3a+2b+c-1}\), attaining 16 exactly at \((1,1,0)\). In the example the forms \(y+jx\) for \(0\le j<4\) and \(x+2y,3x+2y\) all send \(h=(0,2)\) to their alphabet half. Their kernels are distinct within each alphabet, so they realize the required six generator sets.

### What is unique

**CORRECT — PROVED, lines 28, 54–62, 66–67, 72**, with the following distinctions.

- For an actual subgroup the antipode is unique. On an abstract group its label depends on the parametrization. The alphabet sizes are forced.
- For fixed labelled \(G,h\), the cyclic subgroups are forced. The coordinate maps are unique up to order and independent unit multipliers. Different parametrizations can produce the same image subgroup.
- All allowed mixed involutions are conjugate under \(\operatorname{Aut}(G)\). Change basis in \(\mathbb Z_4^b\) to put \(2v\) in the first factor. A shear adding \(2y_1u\) to the octary part removes \(4u\). Thus there is one class per realizable abstract type under additive monomial equivalence. Binary equivalence is finer.
- The minimum gives a unique **type**, with two binary equivalence classes for that mixed type. After fixing \(h=(0,2)\), quaternary units merely permute Gray positions. Each octary coordinate leaves two choices modulo \(\{1,5\}\). Simultaneously replacing \(x\) by \(-x\) reverses the four quaternary indices and changes both octary signs, interchanging the two unit classes in each coordinate. This pairs the four choices. The different ranks below separate the two pairs.

**GAP in wording, line 66.** The phrase “the unit 3 changes it” should refer to a fixed permutation implementing the symbol map, or say “can change the binary equivalence class.” It does not always change the code’s class. The rank-5 example at line 68 already cautions against that interpretation. Also reverse “four (resp. two)” to “two (resp. four)” if listing \(m=4,8\) in that order.

## 3. Independent computations

**COMPUTED.** I wrote `direct.py`, `audit.py`, `groups.py`, `further.py` and `units_audit.py` in the assigned working folder. The following is the complete short check of the example, the two controls and the four pure codes. It uses the Gray digits and all ordered pairs. Rank is obtained by enumerating the binary span, and the kernel by testing every candidate translation.

```python
from itertools import product
from collections import Counter

def gray(m,z):
    t=m//2
    return [(z//t)%2 ^ (bin(z&i).count("1")%2) for i in range(t)]

def check(M,A,B):
    U={tuple((x*a+y*b)%m for a,b,m in zip(A,B,M))
       for x,y in product(range(8),range(4))}
    C={int(''.join(str(v) for z,m in zip(w,M) for v in gray(m,z)),2) for w in U}
    assert len(U)==len(C)==32
    span={0}
    for x in C:
        span |= {x^y for y in span}
    K={x for x in C if all(x^y in C for y in C)}
    return (sorted(Counter(bin(x^y).count('1') for x in C for y in C).items()),
            len(span).bit_length()-1,len(K).bit_length()-1)

for A in [(0,1,2,3,1,3),(0,1,2,3,1,2),(0,1,2,2,1,3)]:
    print(check((4,4,4,4,8,8),A,(1,1,1,1,2,2)))
for U in [(1,1,1,1),(1,3,1,1),(1,3,3,1),(1,3,1,3)]:
    print(check((8,)*4,U,tuple(2*i*u%8 for i,u in enumerate(U))))
```

| First row or change | Ordered distances with multiplicities | Rank | Kernel dimension |
|---|---|---:|---:|
| Theorem 1 | \(0:32,\ 8:960,\ 16:32\) | 7 | 2 |
| Last octary entry \(3\to2\) | \(0:32,\ 4:32,\ 6:256,\ 8:384,\ 10:256,\ 12:32,\ 16:32\) | 6 | 3 |
| Last quaternary entry \(3\to2\) | \(0:32,\ 6:64,\ 7:256,\ 8:320,\ 9:256,\ 10:64,\ 16:32\) | 7 | 2 |

I also checked the 1,024 additive sums in the example and the single-symbol distance identity for every ordered pair for \(1\le s\le6\). Both checks passed.

### Small groups

**COMPUTED, lines 78–82 — CORRECT within the ranges below.** My first search generated every homomorphism to \(\mathbb Z_4,\mathbb Z_8\) by allowing every generator image killed by the corresponding group-factor order. I identified maps of the same alphabet with the same entire weight vector on \(G\), retained zero and lower-order maps, allowed repetitions and tested the minimum directly. For \(G=\mathbb Z_8\times\mathbb Z_4\) the numbers of multisets tested were 70,070, 75,075 and 30,800 for \((6,1),(4,2),(2,3)\). Exactly two passed, both of type \((4,2)\), with labelled antipodes \((0,2),(4,2)\). No positive mixed solution occurred for \(\mathbb Z_4^2,\mathbb Z_8\times\mathbb Z_2,\mathbb Z_4\times\mathbb Z_2^2,\mathbb Z_8\times\mathbb Z_2^2,\mathbb Z_4^2\times\mathbb Z_2\).

For a second search I used a binary orthogonality test independent of the character proof. The justification is **PROVED**. Replace bits by signs in the \(2N\times N\) array and put \(P=AA^\top\). The off-diagonal entries lie in \([-N,0]\), and \(\sum P_{ij}\ge0\). Thus

\[
4N^3\le \operatorname{tr}(P^2)
 \le 2N^3-N\sum_{i\ne j}P_{ij}\le4N^3.
\]

The first bound follows from rank at most \(N\) and trace \(2N^2\). Equality forces balanced, mutually orthogonal columns and one opposite row for each row. The opposite of the zero word has order two because its symbols are all alphabet halves. I enumerated homomorphisms, rejected unbalanced or internally nonorthogonal blocks, then searched compatible blocks of total width \(N\) sending the selected involution to all ones. A repeated block is impossible by orthogonality. The final check used actual row weights. This reproduces all 11 groups of line 80. Counts identify coordinates up to units and position, with \(G\) labelled.

| Cyclic factor orders | Solutions by coordinate counts, from binary upwards |
|---|---|
| \(2,2\) | \(3(2)\) |
| \(4,2\) | \(2(2,1),\ 1(0,2)\) |
| \(4,4\) | \(3(0,4)\) |
| \(8,2\) | \(2(2,1,1),\ 1(0,0,2)\) |
| \(8,4\) | \(2(0,4,2),\ 1(0,0,4)\) |
| \(16,2\) | \(2(2,1,1,1),\ 1(0,0,0,2)\) |
| \(4,2,2\) | \(6(4,2),\ 1(0,4)\) |
| \(8,2,2\) | \(6(4,2,2),\ 1(0,0,4)\) |
| \(16,4\) | \(2(0,4,2,2),\ 1(0,0,0,4)\) |
| \(8,8\) | \(3(0,0,8)\) |
| \(4,4,2\) | \(4(4,6),\ 3(0,8)\) |

Every nonzero involution occurred exactly once in each unrestricted search. With only moduli 4 and 8, the additional groups \((8,4,2),(8,4,4),(8,8,4),(8,4,2,2)\) gave respectively \(2,6,4,2\) genuinely mixed solutions, of sizes \((8,4),(16,8),(16,24),(16,8)\).

I independently reconstructed the 32 group-height cases on 16 groups in `theorem.out` by enumerating surjective homomorphisms with prescribed antipode, checking all weights and coordinate counts. I also reproduced all ten rank/kernel histograms of `units.out`, covering 66,376 choices of octary unit classes. For these checks the frozen outputs supplied the test parameters and expected results. The calculations used my own implementation. The exhaustive search of line 80 uses one representative per cyclic subgroup plus a zero binary column. Its coverage of arbitrary lower-order representations can be explained by observing that a coordinate with image of order \(d<m\) has the weight function of \(m/d\) copies of the induced order-\(d\) coordinate, with the zero map treated separately.

## 4. The pure \(\mathbb Z_8\) discrepancy

### Which equivalence is valid?

**PROVED — CORRECT for additive monomial equivalence, WRONG for universal binary equivalence.** In §VI, before Theorem 6-3, Krotov defines equivalence of the ring codes by \(\mathcal C_2=\bar z\circ\pi\mathcal C_1\) with independent odd units in \(\bar z\). The proof explicitly normalizes a word of units by multiplying by its componentwise inverses. This preserves homogeneous distance. Krotov’s theorem is consistent with all the examples. [Krotov, *On \(\mathbb Z_{2^k}\)-Dual Binary Codes*, §VI, pp. 8–9](https://arxiv.org/pdf/math/0509325#page=8)

Every odd multiplier preserves the three symbol-weight cases, hence all distances **within the Gray image**. A fixed permutation of the ambient binary coordinates is a stronger requirement. Write \(u=A+2B+4C\) in bits. Multiplication by 5 replaces \(C\) by \(C+A\), inducing the Gray index shift \((i,j)\mapsto(i+1,j)\). Multiplication by 3 gives

\[
(A,B,C)\longmapsto (A,B+A,C+B+AB).
\]

The quadratic term cannot result from permuting the four affine evaluations. Equivalently \(\phi_3(1)+\phi_3(2)=\phi_3(3)\), but \(\phi_3(3)+\phi_3(6)=\phi_3(5)\ne\phi_3(1)\). Multiplication by 7 fails by composition with 5. An ambient binary Hamming isometry fixing zero is a permutation. Thus the distinction is between a distance-preserving bijection on the Gray blocks and its extension to the ambient Hamming cube.

**COMPUTED, lines 66–68, 81–82.** The units inducing one fixed block permutation for all symbols were \(\{1,3\},\{1,5\},\{1,9\}\) modulo \(4,8,16\), respectively. For the pure code generated by \(U\) and \((2jU_j)_{j=0}^3\bmod8\), all four examples have 32 words, length 16 and ordered distribution \(0:32,8:960,16:32\).

| \(U\) | Second row | \((r,k)\) |
|---|---|---|
| \((1,1,1,1)\) | \((0,2,4,6)\) | \((5,5)\) |
| \((1,3,1,1)\) | \((0,6,4,6)\) | \((6,3)\) |
| \((1,3,3,1)\) | \((0,6,4,6)\) | \((7,2)\) |
| \((1,3,1,3)\) | \((0,6,4,2)\) | \((5,5)\) |

Among all \(4^4=256\) choices of odd \(U_j\), the counts were \(64,128,64\) for \((5,5),(6,3),(7,2)\), respectively. For the mixed code, multiplying its last two columns by \((1,1),(1,3),(3,1),(3,3)\) gives \((7,2),(6,3),(6,3),(7,2)\), respectively.

### A proof of the rank obstruction and the overlap with pure codes

**PROVED.** Write \(x=A+2B+4C,\ y=D+2E\) and use independent binary parameters \(A,B,D,C,F\) with \(F=C+E+BD\). For \(j=0,1,2,3\), the digits of \(x+2jy\bmod8\), from low to high, are

\[
(A,B,C),\quad(A,B+D,F),\quad(A,B,C+D),\quad(A,B+D,F+D).
\]

The Gray columns of a symbol span its three digit functions. For the standard array the full span has basis \(A,B,C,D,F\). A twist by 3 at \(j=1\) adds \(A(B+D)\) modulo this span. A further twist at \(j=2\) adds \(AB\). The five original parameters remain recoverable by linear forms from the lower digits and the untwisted blocks \(j=0,3\). The respective ranks are \(5,6,7\) by independence of distinct square-free monomials.

For the kernel, the binary word is an injective linear encoding of the five parameters together with the indicated quadratic functions. A translation by a codeword with parameter increment \(v\) stabilizes the code exactly when every quadratic \(q\) satisfies \(q(z+v)+q(z)+q(v)=0\) for all \(z\). The first quadratic requires \(v_A=0,\ v_B=v_D\). Adding the second forces \(v_B=v_D=0\). The dimensions are therefore \(5,3,2\).

There is also a direct equivalence that settles part of line 72. Use the pure rows \((1,1,3,3),(0,2,4,2)\), with octary blocks in order \(j=0,1,2,3\). Read its binary coordinates in the following one-based order:

\[
(1,3,12,10,\ 2,4,11,9,\ 5,6,7,8,\ 16,15,14,13).
\]

This gives exactly Theorem 1. To verify it, for mixed messages \(x=A+2B+4C,\ y=D+2E\) use pure messages \(x'=A+2D+4E,\ y'=B+2C\). This swaps the bit pairs \((B,C)\) and \((D,E)\), a bijection. The blocks \(j=0,2\) interleave to give the four quaternary Gray pairs, \(j=1\) gives \(\phi_3(x+2y)\), and \(j=3\) in reverse order gives \(\phi_3(3x+2y)\). These identities follow by substitution in the digit formulas above. **COMPUTED** as well for all 32 messages. Replacing the last pure multiplier 3 by 1 and the last four indices by \(15,16,13,14\) gives the mixed rank-6 choice with last octary column multiplied by 3.

### Consequences for the cited statements

- **[1], lines 762–768 — WRONG in the universal sentence.** Every displayed canonical additive code contains the all-one ring word. The example \(U=(1,3,1,1)\) lacks it. The first coordinate would force \(x=1\), the third forces \(y\) even and the second requires \(y=1\bmod4\). No additive coordinate permutation can repair this. The scope of the recursively constructed mixed family is separately specified in §7. [Bhunia, p. 10](https://arxiv.org/pdf/2610.00142#page=10)
- **[6], lines 56–68 and 80 — WRONG for the universal reduction.** The paper defines a subgroup and Carlet image, then asserts permutation equivalence for every such Hadamard code. Its rank formulas for the canonical matrices are a distinct claim. At binary length 16 the canonical octary possibilities satisfy \(3a_1+2a_2+a_3=5,\ a_1\ge1\). They are \((1,1,0)\) and \((1,0,2)\). The first has the five-function span above. In the second, the symbols \(x+4(iy+jz)\) involve only the three digits of \(x\) and two independent binary parameters, giving rank 5. Neither has rank 6 or 7. [Wang and Shi, p. 2](https://arxiv.org/pdf/2610.34730#page=2)
- **[7], lines 206–210, 2073–2077 and 2335–2338 — WRONG for the universal binary equivalence.** The introduction also expressly restricts subsequent terminology to the constructed \(H_p^{t_1,\ldots,t_s}\). The count for those matrices and the extension to every subgroup Gray image are different claims. The latter fails even if translations are allowed. For codes containing zero, if \(D=v+\pi C\) and \(0\in D\), then \(v\in\pi C\) and \(v\in D\), giving \(\langle D\rangle=\pi\langle C\rangle\). Kernel dimension also survives translation and permutation. [Bhunia, pp. 3 and 29](https://arxiv.org/pdf/2610.18409)
- **[4], lines 1074–1098 — CORRECT as a table comparison, incomplete as a list of all subgroup images.** The length-16 column includes \((4,6;2,1)\) with \((6,3)\), only \((5,5)\) in the pure octary rows, and no \((7,2)\). Thus line 67’s exclusion from the displayed table is justified. Extending it to all pure octary images would be false by the permutation above. [Linearity and classification, arXiv version](https://arxiv.org/abs/2401.14799)

**Recommended replacement for line 68.** Krotov’s additive equivalence allows independent odd coordinate multipliers. These preserve homogeneous distances, but their action on Carlet images need not extend to binary Hamming-space equivalence. In particular, the three monomially equivalent octary codes displayed here have binary ranks \(5,6,7\). Consequently unconditional reductions to canonical codes by binary equivalence require correction. The canonical family and the broader family of all subgroup Gray images must be distinguished.

## 5. Prior work and dependence on known results

### An immediate construction from a cited result

**PROVED.** There is a short derivation from [Shi, Wu and Krotov, Theorem IV.1 and Corollaries IV.2 and IV.4](https://arxiv.org/pdf/1809.00008#page=5), reference [7] of the source paper. It should be discussed before publication.

For a finite abelian 2-group \(A\), take one coordinate for each nontrivial cyclic subgroup of \(\widehat A\), with modulus the order of that subgroup and a generator as coordinate character. This is the full-order, pairwise non-collinear check-column construction in Theorem IV.1, viewed as a generator matrix for the dual. The mixed simplex code of Corollary IV.4 has binary length \(|A|-1\) and weight \(|A|/2\) at every nonzero message.

Apply this construction to \(G\) and \(G/\langle h\rangle\), where \(h\) is a nonzero involution. Pull the quotient characters back to \(G\) and choose the same generators for the common cyclic groups. Delete exactly those coordinates from the simplex code of \(G\). The surviving length is

\[
(|G|-1)-(|G|/2-1)=|G|/2.
\]

At \(h\) the deleted weight is zero. At any \(g\notin\{0,h\}\) it is \(|G|/4\). The surviving weights are therefore \(N\) and \(N/2\), respectively. In particular the map is injective. Choosing \(h=2\) in a \(\mathbb Z_4\) factor removes all binary columns. Subtraction of the two simplex column counts gives exactly the two formulas of Theorem 2.

Thus **existence, the example up to generator choices, and the parameters of this construction are immediate consequences of the mixed simplex theorem by quotient deletion**. The assertion that *every* Hadamard embedding arises this way needs the converse. Lines 48–58 supply it, including the treatment of deficient projections. Krotov’s single-alphabet theorem alone does not establish this mixed converse. The direct two-row weight proof remains useful.

### Search record and limits

**SEARCHED on 2026-12-26 JST.** I checked source text, later references and searchable records as follows.

- **Papers and citations.** The same question appears in [2609.06244](https://arxiv.org/abs/2609.06244), closing lines 2611–2614, and [2609.09969](https://arxiv.org/abs/2609.09969), lines 2016–2019. I examined the construction and classification papers [2301.09404](https://arxiv.org/abs/2301.09404) and [2401.14799](https://arxiv.org/abs/2401.14799). I found direct references to [1] in the two later papers by the source’s sole author, [2610.18409](https://arxiv.org/abs/2610.18409) and [2610.28306](https://arxiv.org/abs/2610.28306), and in [2610.34730](https://arxiv.org/abs/2610.34730). The first treats the canonical prime-power family, the second concerns odd primes, and the third calculates canonical ranks. None of the passages located settles the zero-binary-block question. I also checked the later December paper on propelinear codes for its scope and references. It studies systematic encoding and permutation decoding over a single prime-power alphabet. [Armario and Bailera](https://arxiv.org/abs/2612.39094)
- **Citation coverage.** I searched the source identifier, the title, “kernel-block rank profiles,” the author surname, and Hadamard-code terms, and checked references in the later papers directly. OpenAlex, Semantic Scholar and OpenCitations did not yield a usable fresh citation list. The three citing papers above are positive identifications, with incomplete index coverage.
- **DataCite.** Direct requests failed at DNS resolution in the shell, and the web tool could not retrieve the requested API queries. I searched cached DataCite responses, including the exact `Z4Z8-additive`, `Z4Z8 additive Hadamard codes existence`, `kernel-block rank`, and description terms `Z_4 AND Z_8 AND Hadamard`. I scanned 208 readable response files with 2,299 distinct DOI records, including 550 matching the requested He name in the searched metadata. I intersected those name matches with `Hadamard`, `additive code`, `Gray map`, `mixed alphabet`, `Z4Z8` and separately `Bhunia`, the sole source-author surname. The Hadamard hits concerned other topics. I also searched the web for the name with the subject and surname. The cache is a partial sample. The requested live author intersections remain unverified.
- **GitHub.** I searched indexed default-branch code for `2610.00142`, `2610_00142`, `Z4Z8`, `Z4Z8-additive`, `additive Hadamard`, `Hadamard codes` and kernel-block wording. I also searched issues and pull requests by identifier and topic, including separate Open Math Agents PR and Unsolved Science issue checks. The Swarm phrase hit was a catalogue entry for the later classification paper. The formal-paper results inspected concerned other Hadamard problems. I found no matching solution in the returned material. [TrureTuring](https://github.com/the-omega-institute/trureturing) · [Open Math Agents](https://github.com/lefttosolve2/open-math-agents/pulls) · [Kiwi Math](https://github.com/aadrianvv/kiwi-math-slopdrop) · [Open Math Swarm](https://github.com/AccelerateHumanity/open-math-swarm) · [Unsolved Science issues](https://github.com/Okidoki9903/unsolved-science/issues) · [Formal Papers 2025](https://github.com/google-deepmind/formal-papers-2025) · [Formal Papers 2026](https://github.com/google-deepmind/formal-papers-2026)
- **Other searches.** I checked arXiv search results for additive Hadamard codes and kernel-block terminology, web results for mixed alphabets, quaternary/octary codes, unit multipliers, canonical equivalence, homogeneous weights and mixed simplex codes, and OEIS-indexed results for additive Hadamard classification. The relevant OEIS lead concerns the count of inequivalent single-alphabet codes. I could reach its search listing only. [OEIS A332557](https://oeis.org/A332557)

**GAP, lines 86–94.** Add the mixed simplex result, the contrary sentence in [3], and the distinction between monomial and binary equivalence. Retain a bounded account of the searches. Theorem 2 determines the realizable types and the coordinate structure. Classification of arbitrary binary images at all lengths remains a separate question.

## 6. Disposition

**Theorems 1 and 2 are CORRECT.** The proof is complete after the minor wording changes at lines 34 and 62. Revise the abstract’s quantifier, correct the quotations, and replace the unresolved literature remark with the explicit equivalence analysis. The strongest practical consequence for the report is that the length-16 example answers the additive existence question while its binary image also admits a pure octary realization. The rank-7 calculation excludes the examples listed in the cited table and leaves that pure realization fully consistent with the source’s subgroup definition.
