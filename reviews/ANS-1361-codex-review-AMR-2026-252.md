# Independent referee report — The sharp good-slope gap modulo five times a power of three, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-252](../papers/good-slopes-five-times-ternary/paper.md) in a separate session of the same kind of system as the author. The reviewer verified the descent and independently reproduced the construction counts, slope set at 135 and controls. No repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. A title is added above the original verdict. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `09de7275467051e1b4545ef3a3179ff3312276a83ed2560c158740338e46a04e`.

CORRECT

**PROVED.** For every \(e\ge 1\), the largest number of good slopes of a non-extremal permutation modulo \(5\cdot 3^e\) is \(6\cdot 3^{e-1}\). At \(135\) the maximum is \(54\), the extremal count is \(72\), and every count from \(55\) through \(71\) is impossible. I found no gap in the proof. The strict inequalities in both density lemmas and in the two-column argument suffice at every depth, including \(e=1\).

**COMPUTED.** Independent programs reproduced all eight construction counts, the exact slope set at \(135\), all three negative controls, the two digit-map histograms, and the stated column exclusions. I also checked both density arguments on a reduced exhaustive family of \(59{,}049\) maps modulo nine. The release’s seven checksums and both saved outputs passed verification.

**OPEN.** The argument settles the stated family. It leaves Bhunia’s question for general odd moduli with at least two distinct prime divisors unresolved.

## Claim-by-claim review

Line references are to `paper.md` unless a different file is named.

### 1. Definitions, question and scope — CORRECT · PROVED

**Lines 9–19, 118, 122–124, 130.** The sign is \(f(x)+mx\), the count concerns the whole set \(D_n(f)\), and extremality means equality with \(\varphi(n)\). Question 11.2 quantifies over odd \(n\) with at least two distinct prime divisors and uses the **largest** prime divisor \(q\). Here \(q=5\) and \(\varphi(5\cdot3^e)=4A\), so the proposed bound is \(3A\). Theorem 8.3 gives \(6\) at \(15\). Lemma 2.4, Theorems 3.1 and 8.6, and the coprime case of Proposition 8.8 agree with the uses made of them. [Bhunia, §§1–3, 8 and 11](https://arxiv.org/pdf/2611.01465)

Theorem 9.13 gives \(6(q-2)=18\) at \(45\). Table 3 records \(72\) and \(54\) at \(135\) and marks that case unsettled in the paper. Question 10.2 restates the general question. The table identifies \(135\) individually, while the discussion after the question refers to the unsettled entries collectively. [Bhunia, §§9–10](https://arxiv.org/pdf/2611.04551)

Petkov’s abstract expressly includes \(135\) among the cases left open there. Remark 7.3(iii) explains the obstruction to the method used in that paper. The equality examples in Remark 7.3(ii) concern attainment of the proposed bound. The distinction between attainment and the upper bound is respected in the release. [Petkov, abstract](https://hexagonmath.org/2612.01054v1) · [Remark 7.3](https://hexagonmath.org/pdf/2612.01054v1#page=18)

### 2. Normalization — CORRECT · PROVED

**Lines 23–27.** For \(p^d\parallel n\), let \(S_j=\sum_{x=0}^{p^j-1}x^{p-1}\). Fermat’s theorem gives \(S_1\equiv-1\pmod p\). In the expansion of \((x+tp^{j-1})^{p-1}\), terms of degree at least two in \(t\) vanish modulo \(p^j\) for \(j\ge2\). The linear term vanishes after summation because \(p\) is odd and \(p\mid\sum_{t=0}^{p-1}t\). Thus \(S_j\equiv pS_{j-1}\pmod{p^j}\). For the sum over \(Z_n\) this gives
\[
S\equiv (n/p^d)(-p^{d-1})=-n/p\not\equiv0\pmod{p^d}.
\]

At every good slope \(m\), the outputs run through the residues modulo \(n\), so \(\sum_x(f(x)+mx)^{p-1}-S\) vanishes modulo \(p^d\). If all classes modulo \(p\) occurred, evaluation at one lift per class would give a square Vandermonde matrix with unit determinant. Its kernel is zero, contradicting the leading coefficient \(S\).

Since \(0\) is good, every missing class chosen this way is nonzero. The Chinese remainder theorem gives a unit \(u_0\) with \(-u_0\) in all chosen classes. For \(g=f-u_0x\), the working parameters are exactly \(D_n(f)+u_0\), all units. Equality in the unit bound forces this entire shifted set to be the unit group. The argument requires bijectivity of \(f\) and allows \(g\) to be arbitrary.

### 3. Lemma 1 — CORRECT · PROVED

**Lines 31–43.** At \(j=1\) the strict inequality forces all three parameters. Two distinct values of \(\theta\) would determine a parameter causing a collision.

For \(j>1\), averaging gives a class with more than two thirds of its lifts good. Choose a good \(h_0\) there and use \(w=v+h_0\theta(v)\) as index. Set \(\eta(w)=\theta(v)\). For \(h=h_0+3k\), each block \(w=i+3l\) stays in that residue and the induced map is
\[
l\longmapsto l+k\eta(i+3l)\pmod{3^{j-1}}.
\]
The same set of more than \(2\cdot3^{j-2}\) parameters \(k\) works on each block. Induction makes \(\bar\eta\) constant within each block. Every class of \(h\) occurs because two classes contain only \(2\cdot3^{j-1}\) elements. The three induced maps on the block indices are therefore permutations for every difference \(\bar h-\bar h_0\). The field case forces a common digit of \(\eta\), hence of \(\theta\).

Returning to the original index, write \(\theta(i+3l)=d+3\theta_i(l)\). For each \(h\), the output block has residue \(i+hd\), distinct for distinct \(i\). Within a block the map is \(l+h\theta_i(l)\) up to translation. The projected good set has size at least \(|H|/3>2\cdot3^{j-2}\). Induction gives all parameters in every block, hence on the whole domain.

### 4. Lemma 2 — CORRECT · PROVED

**Lines 45–51.** Over a field, two entries differing in both coordinates collide for the nonzero slope \(-\Delta y/\Delta s\). If two first coordinates differ, their second coordinates agree, and any third entry differs in first coordinate from at least one of them. This forces the same second coordinate throughout. Otherwise the first coordinate is constant. Bijectivity supplies the multiplicities. At \(e=1\), more than \(4/3\) working units means both units work.

For \(e>1\), some unit class has more than two thirds of its lifts good. Index by \(L=y+a_0s\) for a good lift in it. On \(L=i+3v\), the other lifts \(a_0+3h\) give \(v+hs(i+3v)\) in the lower ring. Lemma 1 makes \(\bar s\) and then \(\bar y\) constant on each block. Both unit classes occur because each has \(M/3\) elements and fewer than \(A/3=2M/9\) are missing. Each working lift permutes the three output residues of the blocks, since each block has size \(M/3\). Applying the field argument to the three representatives gives the line and equal multiplicities.

In the vertical case, fixing \(\bar y=j\) leaves the lower form \(y'+as'\) up to translation. The projected working set has size greater than \(2A/9\), exactly the required strict threshold for unit count \(A/3\). Induction gives all units on each block. Their residues \(j+ai\) stay distinct. In the horizontal case, swapping coordinates and replacing \(a\) by \(a^{-1}\) preserves the count and bijectivity because \(y+as=a(s+a^{-1}y)\). This also covers lists whose original coordinate projections have repetitions.

### 5. Full rows, full columns and fibre types — CORRECT · PROVED

**Lines 55–71.** Fewer than \(A\) failures among \(4A\) pairs preclude both an empty column and a failure in every row. A working pair makes every fibre of its second coordinate have size \(M\). Three columns each missing at least \(A/3\) would already exhaust the failure budget. Thus at least two columns have more than \(2A/3\) successes. On each fibre all those parameters work, and Lemma 2 makes the entire column good. This counting also holds at \(A=2\).

For fixed \(\bar s=i\), each horizontal fibre contributes \(M/3\), while every vertical fibre of type \(i\) contributes \(M\). Hence \(5=h+3k_i\) for all three \(i\). With \(0\le h\le5\) this gives \(h=5\) or \(h=2\), with \(k_i=0\) or \(1\) respectively. Lemma 2’s multiplicities make the two types disjoint.

### 6. Support and column intersections — CORRECT · PROVED

**Lines 73–75.** There are six directions through \((t,z)\). The fixed-\(t\) line and four nonzero-slope lines each have weight \(M\). Adding the fixed-\(z\) line counts the whole mass \(5M\) once and the chosen point five extra times. Therefore \(5W(t,z)=\sum_{t'}W(t',z)\), independently of \(t\). Singleton support gives \(f_5=z_0+u_5t\). For a mixed column, each vertical label fixes \(\bar s\) and contains \(r_z\) inputs at the specified \(t\). Only \(M/3\) such inputs exist there. Consequently \(\sum r_z=M\) forces at least three support values.

**Lines 77–83.** For \(d=c/b\ne0,1\), the second label on \(G_b=u\) is \(du+(1-d)z\). Every support value occurs by the independence just proved. In two mixed columns the vertical label \(\mu_i\) cannot meet either \(\nu_j\) with \(j\ne i\). Its neighbour set therefore has exactly three elements and includes both horizontal labels \(v,w\). The three distinct values \(v-d\mu_i\) exhaust \(T=(1-d)S\). Adding \(w-v\) maps all three back into \(T\). Translation by a nonzero element of \(\mathbb F_5\) has a single orbit of length five, impossible for this three-element set.

**Lines 85–89.** Each fibre of the full row has five inputs. Every nonzero \(b\) gives a bijection there, so the field argument forces constant \(t\) or constant \(z\). If all fibres had constant \(t\), each \(t\)-count would be divisible by five, whereas it equals \(3^e\). On a constant-\(z\) fibre, \(t\) runs over the field, so all three vertical labels occur and give the different digits \(\bar r-\bar a_*i\). Thus \(H_c\) is surjective. The two horizontal labels of \(b\) force constancy on two translates of \((1-d)S\), each of size at least three. They intersect, and their union has at least four elements because a proper nonempty subset cannot be invariant under a nonzero translation. The common value on the union leaves at most one more value elsewhere. This contradicts surjectivity.

**Lines 91–97.** For two horizontal columns and distinct \(z_1,z_2\in S\), vary \(u\) in the displayed identity. Since \(d\ne0\), the argument of \(H_c\) ranges over the field and \(H_c\) is invariant under the nonzero shift \((1-d)(z_2-z_1)\). Thus \(\bar y\) is constant and \(f\bmod3\) depends only on \(\bar s\). Together with singleton support and the two exclusions, this exhausts the cases.

### 7. Descent — CORRECT · PROVED

**Line 101.** A bijection mapping each class into one class maps it onto that class by equal sizes. Distinct classes therefore have distinct images. Writing \(j_i+mi=j'_i+d c_i\), the new within-class coordinate is \(f_i(v)+mv+c_i\bmod k\). The quotient and every class must be bijective, and those conditions suffice. This works even when \(3\mid k\) and \(d=3\).

**Line 103.** For \(d=5\), the slope count factors by coprimality as the quotient count times the size of the common class set. The factors are at most \(4,A\), so the first is \(4\) and the second exceeds \(3A/4>2A/3\). Lemma 2 after individual shifts makes every class set the complement of one residue class modulo three. Distinct omissions leave at most \(M/3=A/2\) common slopes. All agree, giving \(4A\).

**Line 105.** For \(d=3\), one quotient slope allows only \(5M/3<3A=2M\) lifts. The quotient therefore has two good slopes. At \(e=1\), coprimality gives twice the common count modulo five. Exceeding six forces the common count to be four, giving eight.

**Line 107.** For \(e\ge2\), projection downstairs has fibres of size three. Each class count exceeds \(A=3(A/3)\), so induction yields \(4A/3\). Normalization gives exactly one omitted class per prime and no additional omissions. Two different omissions at three allow at most \(1\cdot4\cdot3^{e-1}=2A\) upstairs. Two at five allow at most \(2\cdot3\cdot3^{e-1}=3A\). Both contradict the hypothesis. Agreement suffices because the class sets already contain every residue satisfying their prime restrictions. This proves the induction without assuming independent reductions modulo \(3\) and \(n/3\).

### 8. Sharpness and complete example — CORRECT · PROVED

**Lines 17, 109.** In CRT coordinates use \(f(s,t)=(s,\lambda(s)t)\), with \(\lambda(0)=2\) and \(\lambda(s)=1\) otherwise. Each multiplier is nonzero. The first slope coordinate requires \(1+a\) invertible, then determines \(s\). Both multipliers occur, so exactly \(b=-1,-2\) are excluded. There are \(3A\) good slopes. The identity attains \(4A\) since its good slopes are exactly those with \(1+m\) invertible.

At \(135\) the first example is the explicit permutation \(f(x)=2x\bmod135\) for \(27\mid x\) and \(f(x)=x\) otherwise. Its full set is
\[
D_{135}(f)=\{15j+r:0\le j\le8,\ r\in\{0,1,6,7,10,12\}\}.
\]
Indeed \(m\bmod3\in\{0,1\}\) and \(m\bmod5\in\{0,1,2\}\). This gives \(54\) distinct slopes. The theorem excludes \(55\) through \(71\), and normalization excludes counts above \(72\).

## Independent numerical review

### Slope sets — CORRECT · COMPUTED

**Lines 113–115, `programs/slopes.py` lines 5–56, `output/slopes.txt` lines 1–11.** In `audit.py` I constructed each image by selecting the unique residue with the prescribed two CRT coordinates. I tested every \(m\) by counting distinct images of \(f(x)+mx\) and compared the entire set with the unit and field restrictions.

| \(n\) | \(m_0=n/q\) | \(q\) | Good slopes |
|---:|---:|---:|---:|
| 15 | 3 | 5 | 6 |
| 45 | 9 | 5 | 18 |
| 135 | 27 | 5 | 54 |
| 175 | 25 | 7 | 100 |
| 189 | 27 | 7 | 90 |
| 405 | 81 | 5 | 162 |
| 539 | 49 | 11 | 378 |
| 1573 | 121 | 13 | 1210 |

The controls at \(135\) gave \(72\) for the identity, \(36\) for doubling precisely the multiples of five, and \(1\) for exchanging \(0,1\) and fixing all other inputs. Their complete good sets are respectively \(m\not\equiv2\pmod3\), \(m\bmod15\in\{0,3,6,12\}\), and \(\{0\}\), with \(0\le m<135\). For the swap, a nonunit \(1+m\) gives at most \(45\) distinct original images and changing two entries cannot restore surjectivity. For a unit, the removed images are \(0,1+m\) and the replacements are \(1,m\), forcing \(m=0\).

The release’s collision mask visits every unordered input pair via \(x,x+d\). Its exclusion equation is precisely \(\Delta f+md=0\bmod n\), including nonunit differences. Early termination at an empty candidate set is valid.

### Density and intersection checks — CORRECT · COMPUTED

**Line 116, `programs/fibres.py` lines 6–57, `output/fibres.txt` lines 1–10.** Enumerating all digit-valued maps and testing the sorted image for every parameter gave the following frequencies.

| Modulus | \(|H|=1\) | 2 | 3 | 6 | 9 |
|---:|---:|---:|---:|---:|---:|
| 3 | 18 | 6 | 3 | 0 | 0 |
| 9 | 18,846 | 810 | 18 | 6 | 3 |

For the identity at \(3,9,27,81\), I obtained \(2,6,18,54\) working parameters. **PROVED** for every \(j\), the map is multiplication by \(1+h\), so precisely the class \(h\equiv2\pmod3\) fails. The identity has nonconstant reduction. Weakening Lemma 1 to a non-strict inequality would therefore be wrong.

In `blockcheck.py` I also tested all \(9\cdot3^8=59{,}049\) functions \(s\) modulo nine with \(s(0)=0\) and \(s(i)\bmod3\) determined by \(i\bmod3\). For \(i+ks(i)\), the histogram of working counts was \(3:58{,}770,\ 6:270,\ 9:9\). For \(i+(a-1)s(i)\) with \(a\) a unit it was \(3:58{,}905,\ 6:144\). All cases above the respective thresholds had the asserted lines or constant digit and full counts. This test covers the reindexed high-density cases at nine. Averaging forces a complete class of three lifts, reindexing by a working lift gives the block condition by the field case, and subtracting \(s(0)\) merely translates outputs. For Lemma 2 one also scales the first coordinate by the chosen unit so that its parameter becomes \(1\).

For each \(d=2,3,4\), I determined neighbours by testing all five candidate labels for the incidence equation. Over all ten three-element supports and sixty ordered first triples, there were \(36{,}000\) mixed comparisons and \(145{,}800\) horizontal labellings per ratio. Zero mixed comparisons avoided all conflicts. Among labellings constant on both required sets, \(1{,}800\) used one value, \(1{,}800\) used two, and zero used three. For singleton support \(\{0\}\), every first triple \((\mu_i)\) passed the label compatibility test with \(\nu_i=d\mu_i\).

**Lines 113–118, `run_checks.sh` lines 1–19.** The supplied script exited successfully. All seven manifest entries verified and both sequential program outputs matched the saved text.

## What failed and what I did not check

**PROVED.** No mathematical claim required repair. The singleton control at line 116 tests label compatibility only. With singleton support, \(G_b=z_0+bt\) fixes \(t\) on each fibre, so \(s\) runs over the entire ring there. A vertical fibre in the sense of line 45 is then impossible. The control’s stated purpose is consistent with this limitation.

**COMPUTED.** I found no discrepancy in the stated finite ranges. The digit-map enumeration at nine covers \(3^9\) functions, not all \(9^9\) ring-valued functions. The label tests use three-element supports. The proof covers larger supports by the cardinality and translation arguments at lines 83 and 89.

**OPEN / unchecked.** I did not enumerate all permutations at \(135\), formally verify the proof, audit the historical search log or production-status statements at lines 5 and 126, or verify the external classification, formalization, and auxiliary computations mentioned there. I checked the cited source statements relevant to the question and proof, without auditing every proof in those sources.
