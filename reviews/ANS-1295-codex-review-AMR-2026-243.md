# Independent referee report on *Dual pre-canonical bases and Catalan functions for partitions of length at most twice the index*, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-243](../papers/catalan-functions-length-bound/paper.md) in a separate session of the same kind of system as the author. The reviewer found the length bound and boundary formula correct and independently checked the pairings and controls. No repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The original heading is moved above the verdict and the version reviewed is identified. Operator names use mathop with roman letters. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `1797a4671cfbf249b0769ff8de32501683576c7fb4b018edae108ef4233547c9`.

CORRECT

**PROVED — CORRECT.** For every \(2\le k\le n\) and every partition \(\mu\) with at most \(n\) parts and \(\ell(\mu)\le 2k\), the proposed Catalan function is \(D^{(k)}_\mu\). The proof works for every test partition \(\lambda\), including those with more than \(2k\) positive parts. The boundary formula for the smaller ideal is also correct, including its sign, the condition \(\mu_n>0\), and the case \(k=2\). I found no mathematical gap in `paper.md`, lines 19–125.

**COMPUTED — CORRECT.** I independently checked 38,123 ordered pairings for the prescribed ideal across the union of the two programs’ ranges, with zero discrepancies. I separately checked the within-block and crossing contributions for 3,784 ordered pairs, finding exactly 11 nonzero crossing pairings. Both released programs reproduced their saved outputs byte for byte. The negative controls and the counterexample to the proposed extension to arbitrary ideals agree with the paper.

**OPEN.** The argument leaves the general case \(k\ge3\), \(\ell(\mu)>2k\) unresolved. The finite tests include examples in this range. I found no counterexample to the prescribed ideal.

## 1. PROVED — CORRECT. Source, quantifiers and definitions

**`paper.md`, lines 9–19, 35–47, 144.** I compared the statement with §1.2, equations (1.1), (1.2), (1.5), (1.8), (1.9), Conjecture A, Table 1 and the statement of Theorem B in the cited version. The source pads partitions to rank \(n\), uses the bilinear Hall pairing, applies every shift before straightening, and includes the extra root starting at \(i\) exactly when \(2\le i\le n-k+1\) and \(\mu_{i-1}=\mu_i\). The signs and directions of the two products agree. The source gives \(k=2\) in Theorem B, notes \(k=n\), and lists degree six as its rank-ten bound. [Arias, Plaza and Sagurie, version 1, pp. 2–4](https://arxiv.org/pdf/2612.10005v1#page=2)

For clarity, in this report \(A=\{(i,j):j-i\ge k\}\) with \(1\le i<j\le n\), \(\theta=e_1-e_n\), and \(\rho=(n-1,\ldots,0)\). Write \(N_\lambda=N^{(k)}_\lambda\) and \(F_\mu=H_{\Psi_k(\mu),\mu}\).

The extension to integer raising labels used in §5 is justified. If the starting shifted vector is \(v=\gamma+\rho\) and \(S=\sum_i v_i\), a surviving vector has all entries nonnegative and total \(S\). If \(S<0\) there are no survivors. Otherwise the sum of multiplicities crossing cut \(h\) is at most \(S-\sum_{i\le h}v_i\), since the final prefix sum is at most \(S\). Each edge crosses at least one cut. This proves finiteness even for the intermediate labels in §5. The formal series in §3 also make sense degree by degree in \(q\).

Every shift preserves total degree. In each degree the Schur transition matrix of \(N\) specializes to the identity at \(q=0\), so it is invertible over \(\mathbb Q(q)\). Consequently the full family of pairings against \(N_\lambda\) determines the proposed dual element uniquely. The length hypothesis concerns only \(\mu\). Both consequences in line 19 follow from \(\ell(\mu)\le n\) and \(\ell(\mu)\le|\mu|\).

## 2. PROVED — CORRECT. Two-block coefficient lemma and matching rule

**`paper.md`, lines 51–76.** I checked both first-moved-index cases, including identity permutations in either block, truncated rows and blocks of size one.

Let \(R_a=\{b\in[1,r]:b\ge a-h\}\). For a permutation pair \((\sigma,\tau)\), the numerator in row \(u\) has column set \(R_u\), and the denominator has column set \(\tau R_{\sigma^{-1}(u)}\). After cancellation, only numerator edges can increase a top exponent, each by at most one. Only numerator edges can decrease a bottom exponent, each by at most one.

Let \(i,p\) be the first moved indices of \(\sigma,\tau\), with infinity for an identity, and exclude the identity pair.

* If \(i\le p+h\), the permutation \(\tau\) preserves \(R_i\) as a set because every column below \(i-h\) is fixed. Set \(a=\sigma^{-1}(i)>i\) and \(j=\sigma(i)>i\). Then \(\tau R_a\subseteq R_i\), and
  \[
  |R_i\setminus\tau R_a|=|R_i|-|R_a|\le a-i.
  \]
  This remains true for empty rows and for \(i-h=0\). In row \(j\), \(R_j\subseteq R_i=\tau R_i\), so there is no uncancelled numerator edge. For the original top list \(U\), integrality and strict decrease give \(U_i-U_a\ge a-i\). The resulting entries satisfy \(X_i\le U_a+a-i\le U_i\le X_j\), contrary to strict decrease.
* If \(i>p+h\), the rows through \(p+h\) are fixed. Put \(b=\tau^{-1}(p)>p\), \(l=\tau(p)>p\), and \(T_c=\{u\in[1,s]:u\le c+h\}\). At \(p\), \(T_p=\sigma T_p\subseteq\sigma T_b\). At \(l\), \(\sigma T_p=T_p\subseteq T_l\). Thus \(Y_p\le V_b<V_p\le Y_l\), again impossible.

The identity pair leaves exactly \(z^M\). This proves the lemma with no factorial multiplier.

For the matching interpretation let \(u(S)\) be the sum of the top-minus-bottom roots in a subset \(S\), and \(u(T)\) the analogous sum for a multiset \(T\). The coefficient condition is
\[
L-u(S)=w(M+u(T)),\qquad w\in S_s\times S_r.
\]
Its weight is \((-q)^{|S|}q^{|T|}\mathop{\mathrm{sgn}}\nolimits(w)\). Repeated entries within a block cancel in pairs under a transposition. For distinct entries the matching permutation has the product of the two sorting signs. The nonnegativity and separation needed for Schur straightening are supplied in §4.

**COMPUTED — CORRECT.** I also expanded the alternated denominator series before multiplying by the numerator, retaining degrees \(0\) through \(4\). For \(1\le r\le s\le3\), \(h=0,1\), and every strictly decreasing input block drawn from \(\{-2,-1,0,1,2\}\), I checked every strictly decreasing output in the resulting support. All 850 inputs gave just \(z^M\) on these targets. This test includes negative exponents and equal values across blocks.

## 3. PROVED — CORRECT. Smaller ideal and the boundary exchange

**`paper.md`, lines 21–31 and 80–90.** Put \(r=n-k\) for \(k<n\le2k\). The edges run from top \(i\) to bottom \(p\) precisely for \(i\le p\). A lowered top entry for \(i\le r\) is at least
\[
\lambda_i+n-i-(r-i+1)=\lambda_i+k-1.
\]
For \(i>r\) it is unchanged and at least \(\lambda_k+r\). A lowered bottom entry is at most \(\lambda_{k+p}+r-p+p\le\lambda_{k+1}+r\). All lowered entries are nonnegative. Raising starts with strict separation and can only increase it. Hence a block-preserving match has nonnegative entries and no cross-block ties. The lemma gives \(\delta_{\lambda,\mu}\). When \(r<k\), even the largest possible lowered bottom entry cannot strictly exceed the smallest possible lowered top entry. A tie dies under straightening.

For \(r=k\), a strict inversion across the blocks forces \(\lambda_k=\lambda_{k+1}=t\) and uses the consecutive integers
\[
C=t+k-1,\qquad B=t+k.
\]
The lower and upper bounds force every other surviving top entry to exceed \(B\) and every other surviving bottom entry to be below \(C\). Indeed a second \(C\) or \(B\) would be a repetition. There is exactly one cross-block inversion.

A matching raised vector has top minimum \(B\) and bottom maximum \(C\). Its initial bounds imply
\[
\mu_k+k\le B,\qquad \mu_{k+1}+k-1\ge C.
\]
Thus \(\mu_k=\mu_{k+1}=t\). Strict decrease of the initial shifted lists and the directions of motion force the raised entries at \(k,k+1\) to stay fixed. On the lowering side, position \(k\) starts at \(B\) and has just \((k,n)\) available. Without that edge it duplicates \(B\). Position \(k+1\) starts at \(C\) and needs \((1,k+1)\) to avoid duplicating \(C\). This proves both forced choices, including their locations.

Deleting the two central positions leaves \(B_1\) on \(k-1\) rows and columns. The forced subset contributes \((-q)^2\), and exchanging the adjacent central values contributes \(-1\). The remaining target is \(\lambda-\theta+\rho\) with the central entries deleted. The remaining raised top entries are strictly above \(B\) and the remaining raised bottom entries strictly below \(C\). Thus a reduced match cannot reintroduce either deleted value in the wrong place. Conversely every reduced match extends by the two forced edges and the central exchange.

The only possible failures of strict decrease in the reduced target are ties created by the two unit changes. When \(k-1\ge2\), the first two rows of \(B_1\) are identical, and the last two columns are identical. The numerator is invariant under each corresponding swap, while the alternated expression changes sign. A coefficient fixed by either swap is zero. When \(k=2\), both reduced blocks are singletons and this issue is absent.

The lemma now requires equality of the reduced lists. Restoring the known central entries gives \(\lambda=\mu+\theta\), which requires \(\mu_n>0\). Conversely the latter condition makes \(\mu+\theta\) a partition, and equality of the middle parts gives exactly the required reduced match. Consequently
\[
\boxed{\displaystyle
\langle N_\lambda,H_{A,\mu}\rangle
=\delta_{\lambda,\mu}
-q^2\,\mathbf 1_{\{\mu_k=\mu_{k+1},\,\mu_n>0\}}
\,\delta_{\lambda,\mu+\theta}\quad(n=2k).
}
\]
Here the second term is interpreted as zero when the indicator vanishes. This proves the column example at every stated \(k\), and also at \(k=2\).

## 4. PROVED — CORRECT. Removal of extra roots and induction

**`paper.md`, lines 94–115.** For \(E=(i,i+k-1)\), removing one distinguished copy from every positive multiplicity of \(E\) gives the series identity in lines 94–98. The remaining copies are unrestricted, so the ideal on its right is \(J\).

When processing \(i\le k\), earlier extra roots have already been removed. Row \(i-1\) begins at \(i+k-1\) in \(A\), and the extra root makes row \(i\) begin there too. No base edge ends at or before \(k\), and the earliest possible extra edge ends at \(k+1\). Thus neither row position receives an incoming edge. In the shifted label on the right,
\[
\mu_{i-1}+\rho_{i-1}=\mu_i+1+\rho_i.
\]
Swapping the two rows pairs equal-weight terms of opposite sign. Fixed terms have a repeated shifted entry. This eliminates all extras below rank \(2k\).

At rank \(2k\), assume the middle equality and put \(J=A\cup\{(k+1,n)\}\). After taking out one copy of \((k+1,n)\), the shifted middle entries agree. Among terms avoiding \((1,k+1)\), interchanging the multiplicities of \((k,n)\) and \((k+1,n)\) reverses the straightening sign, with ties zero. All remaining terms permit removal of one copy of \((1,k+1)\). The net shift of the two removed copies is \(\theta\). Therefore
\[
F_\mu=H_{J,\mu}=H_{A,\mu}+q^2 H_{J,\mu+\theta}.
\]
If \(\mu_n=0\), the last shifted entry starts at \(-1\) in the last summand and can only decrease. If \(\mu_n>0\), the new label is a partition with the same middle equality and last part one smaller. The earlier row cancellations applied to this new label give \(H_{J,\mu+\theta}=F_{\mu+\theta}\), even if the equalities near either end have changed. This justifies the induction with the ideal depending on the label. Its correction cancels precisely the defect of §3 of this report. Without the middle equality, the smaller ideal suffices. For \(n=k\) both root sets are empty.

## 5. PROVED — CORRECT. Stability and scope

**`paper.md`, lines 19, 119–125, 142, 148.** If \(\mu_m=0\), every raising term touching \(m\) has negative final entry. In a survivor the last shifted entry is zero and every other shifted entry is positive. Deleting the last entry and subtracting one from all the others preserves sorting signs, ties and Schur indices with their final zero removed. Restricting the root set to endpoints below \(m\) gives precisely the smaller-rank root set.

For lowering at \(i<m\), put \(a=m-i\ge1\). The shifted lower bound is
\[
\lambda_i+a-\max(0,a-k+1)=\lambda_i+\min(a,k-1)>0.
\]
Only the final position can supply the zero needed for a Schur index of length below \(m\). Its value is \(\lambda_m\) plus the number of selected edges into \(m\). Thus a positive \(\lambda_m\) gives zero pairing, as required, and a zero \(\lambda_m\) allows exactly the smaller-rank pairing. Repeating this argument accounts for every \(\lambda\), including a positive part encountered at an intermediate deletion. It proves the claimed theorem.

For \(n\ge2k+1\), the two edges \((1,k+1)\) and \((k+1,2k+1)\) already belong to \(A\). Their common position explains the obstruction to this two-block proof. The stated scope is accurate.

## 6. COMPUTED — CORRECT. Programs, ranges and examples

**`paper.md`, lines 129–134.** I wrote independent integer-polynomial calculations from the definitions. My completed lowering calculation processed rows in decreasing order. After row \(i\), all still unprocessed rows treat the suffix beginning at \(i+k\) symmetrically. Alternating that suffix is valid because its permutations commute with the remaining product and act by sign under final straightening. For raising I expanded individual geometric factors in descending order of the donor position, merging equal vectors and degrees. Once a donor is finished, it cannot change again, so repetitions with already finished positions can be discarded. I also enumerated subsets and multisets directly for the separate crossing test, determining exchanges by comparing the original top set with the largest \(k\) final values.

| Range | Ordered pairs | Discrepancies for \(\Psi_k(\mu)\) | Discrepancies for \(A\) against the identity |
|---|---:|---:|---:|
| \(n=10,\ d=7,\ 3\le k\le9\) | 1,575 | 0 | 2 |
| \(n=10,\ d=8,\ k=3,4\) | 968 | 0 | 5 |
| \(2\le k\le5,\ n=2k-1,2k,\ d\in\{2k,2k+2,\min(4k,12)\}\), deduplicated | 34,507 | 0 | 26 |
| Additional odd degrees \(n=2k,\ 2\le k\le4,\ d=2k+1\) | 1,073 | 0 | 3 |
| **Total** | **38,123** | **0** | **36** |

All smaller-ideal results for \(n\le2k\) agreed with the predicted formula. Across these 34 parameter triples I compared every Schur coefficient against the release’s expansion function. The nonzero coefficient counts were 2,136 for \(N\), 1,978 for \(H_A\) and 2,212 for \(F\).

**`programs/pair.py`, lines 6–16, 18–66, 69–75, 82–135 — CORRECT.** The partition recursion enforces the size, length and decreasing order. At lines 28–31 every remaining column contains the entire chosen prefix, making its product invariant under prefix permutations. Lines 45–47 discard only repetitions among finished raising positions. At column \(i\), all larger columns have already supplied their transfers into \(i\), so a larger outgoing total than the current shifted entry is impossible in a survivor. Lines 93–104 test the full ordered matrix, with the boundary condition evaluated on the padded label. The two rank-ten counts follow from \(7\cdot15^2\) and \(2\cdot22^2\).

**`programs/cross.py`, lines 5–12, 15–35, 38–68 — CORRECT.** The column-height multiset determines each partition uniquely. Each raising copy removes one unit from the bottom shifted sum, initially \(\sum_{i>k}\mu_i+\binom{k}{2}\). A surviving bottom block needs at least \(\binom{k}{2}\), proving the enumeration cap. The program tracks the crossing flag before sorting, applies the sign of every exchange, and compares the whole sparse result, including unexpected entries. My independent enumeration gave the following totals.

| \(k\) | Degrees | Ordered pairs | Nonzero crossing pairings |
|---:|---|---:|---:|
| 2 | 4, 5, 6 | 142 | 3 |
| 3 | 6, 7, 8 | 717 | 4 |
| 4 | 8, 9, 10 | 2,925 | 4 |
| **Total** | | **3,784** | **11** |

Every within-block matrix was the identity. Every nonzero crossing entry was \(-q^2\) at the predicted pair.

**Additional checks — COMPUTED.** I checked every ordered pair at the following \((n,k,d)\), totaling 53,903 pairs. The prescribed ideal gave zero discrepancies.

\[
(7,3,9),\ (9,4,11),\ (11,5,11),\ (11,5,12),\ (8,3,8),\
(6,3,18),\ (4,2,12),\ (3,3,0),\ (5,5,5).
\]

These include the empty partition, \(k=n\), repeated boundary corrections, trailing zeros, and positive lengths exceeding \(2k\).

### COMPUTED — CORRECT. Negative controls and counterexample

**`paper.md`, line 136, `programs/pair.py`, lines 105–108, 122–134, `programs/cross.py`, lines 52–60.** Below, \(s_\nu\) denotes a Schur polynomial, trailing zeros are suppressed, and each displayed Schur support is complete for the indicated expansion.

At \(n=4,\ k=2,\ \lambda=(2,1,1),\ \mu=(1^4)\), the expansions are
\[
\begin{aligned}
N_\lambda&=s_{211}-(q+q^2)s_{1111},\\
H_{A,\mu}&=s_{1111}+qs_{211}+q^2s_{22},\\
F_\mu&=s_{1111}+(q+q^2)s_{211}+q^2s_{22}+q^3s_{31}.
\end{aligned}
\]
The smaller pairing is \(q-(q+q^2)=-q^2\), and the corrected pairing is zero. For the entire column family the proved formula applies because the middle parts equal one and the last part is positive. Both release programs test the column for \(2\le k\le4\), and `pair.py` also tests \(k=5\).

At \(n=10,\ k=3,\ d=7\), the two exceptions have the following expansions. For \(\lambda=(3,1^4)\), \(\mu=(2,1^5)\),
\[
\begin{aligned}
N_\lambda={}&s_{31111}-(q+q^2)s_{211111}
 +(q^2+q^3+q^4)s_{1111111},\\
H_{A,\mu}={}&s_{211111}+q(s_{22111}+s_{31111})
 +q^2(s_{2221}+s_{3211})+q^3s_{322},\\
F_\mu={}&H_{A,\mu}+q^2s_{31111}
 +q^3(s_{3211}+s_{4111})+q^4s_{421}.
\end{aligned}
\]
The smaller pairing is \(q-(q+q^2)=-q^2\). The extra \(q^2s_{31111}\) restores zero.

For \(\lambda=(2,2,1^3)\), \(\mu=(1^7)\),
\[
\begin{aligned}
N_\lambda={}&s_{22111}-qs_{211111}-q^4s_{1111111},\\
H_{A,\mu}={}&s_{1111111}+(q+q^2)s_{211111}
 +(q^2+q^3)s_{22111}\\
 &+(q^3+q^4)s_{2221}+q^3s_{31111}+q^4s_{3211}+q^5s_{322},\\
F_\mu={}&H_{A,\mu}+q^4s_{22111}+q^5s_{3211}+q^6s_{331}.
\end{aligned}
\]
The smaller pairing is \((q^2+q^3)-q(q+q^2)-q^4=-q^4\). The extra \(q^4s_{22111}\) restores zero. Here \(\ell(\mu)=7>6\). The saved expansions in `output/pair.txt` cover these two rank-ten examples. The boundary column tests are recorded as discrepancies and crossing counts.

**`paper.md`, line 138, `programs/pair.py`, lines 116–120 — CORRECT.** For the irregular ideal the roots are \((1,3),(1,4),(1,5),(2,4),(2,5)\). The equalities of \(\mu=(4,2,1,1,1)\) occur at \(i=4,5\), where the preceding and current thresholds are already six. With \(\lambda=(5,2,2,0,0)\), I obtain
\[
\begin{aligned}
N_\lambda={}&s_{522}-(q+q^2)s_{4221}-q^2s_{51111}
 +(q^2+q^3)s_{32211}\\
 &+q^3s_{3222}+q^3s_{42111}-q^4s_{22221},\\
H_{A,\mu}={}&s_{42111}+q(s_{4311}+s_{5211})+q^2s_{531}.
\end{aligned}
\]
The only shared index is \((4,2,1,1,1)\). Its coefficients give \(q^3\), whereas \(\lambda\ne\mu\). This refutes the specified threshold rule for arbitrary ideals.

### COMPUTED — CORRECT. Reproduction

I verified all seven entries of `SHA256SUMS`. I ran `programs/pair.py` and `programs/cross.py` separately with bytecode generation disabled and compared each complete output with its saved counterpart. Both comparisons were byte-identical. The independent checks are in `audit.py`, `finish.py`, `blocks.py`, `extra.py` and `lemma.py` in the assigned working folder.

## What failed

**COMPUTED.** Two initial independent runs reached their CPU limit after completing the rank-ten degree-seven cases. Discarding repeated entries among finished raising positions and caching the alternating suffix expansions allowed the full calculation to finish. My first separate crossing test applied lowering signs to the raising shifts and failed its separation assertion. I corrected the transfer direction and reran all nine crossing cases. The reported totals come from completed runs.

**PROVED.** The smaller ideal fails in the boundary column family. The irregular-ideal calculation also gives an explicit failure of the proposed extension. Both failures are predicted negative controls in the manuscript.

## What I did not check

I did not independently reproduce the entirety of Table 1 in the source, audit its proof of Theorem B or its tableau and crystal results, or verify the manuscript’s account of literature searches. I did not run the release wrapper in place because it creates a temporary directory inside the read-only release. I verified its manifest and reproduced its two program outputs separately. I did not formally mechanize the proof or settle the remaining general case \(k\ge3,\ \ell(\mu)>2k\).
