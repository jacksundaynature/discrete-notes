# ANS-709 — Extremal permanents of \(C_4\)-free cubic circulants

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is not a review but a result of Codex. Conjecture (Q) of this report is proved in [AMR-2026-085](../papers/max-permanent-circulants-three-ones/paper.md) (Corollary 2). Claude read the proofs and confirmed the numbers with separately written programs. The programs and tables named in the report are not included. In this copy the request number in the title is replaced. Nothing else was changed. SHA-256 of the original report: `853384de1e70323f9a147e9a243c1ee03d6da7c270d8bc63d814e41c53752124`.

**PROVED:** An exact permanent formula, an exact extremal formula within an infinite family, and a sharp Fano-plane bound for that family.

**NUMERICAL:** An exhaustive computation supports a proposed formula for the unrestricted circulant maximum at every order \(7\le n\le24\).

**CONJECTURE:** The proposed extremal formula holds at every order.

No novelty is claimed. Transfer-matrix methods for these permanents are classical. The general extremal question remains unresolved in this report; the literature search described below did not locate a settlement.

## 1. The question

Index rows and columns by \(\mathbb Z/n\mathbb Z\). For a three-element set \(S\subseteq\mathbb Z/n\mathbb Z\), define
\[
A_n(S)_{ij}=
\begin{cases}
1,&j-i\in S,\\
0,&j-i\notin S.
\end{cases}
\]
Every row and column has exactly three ones.

Call \(S\) **admissible** if \(A_n(S)\) contains no all-one \(2\times2\) submatrix. Equivalently, its bipartite support graph has no \(4\)-cycle. Connectivity is not required.

Define
\[
M(n)=\max_{\substack{|S|=3\\S\text{ admissible}}}
       \operatorname{per}A_n(S).
\]
The class is nonempty for every \(n\ge7\), as proved below.

Let \(P_m\) have its ones in positions \((i,i+1)\), with indices modulo \(m\), and put
\[
C_m=I_m+P_m+P_m^3,\qquad
p_m=\operatorname{per}C_m\quad(m\ge4).
\]

The chosen question is the following explicit extremal conjecture.

> **CONJECTURE (Q).** For every \(n\ge7\),
> \[
> \boxed{\displaystyle
> M(n)=\max_{\substack{m\mid n\\m\ge7}}p_m^{\,n/m}.}
> \tag{Q}
> \]

The right-hand side is effectively computable from the two short recurrences proved below. It says that an extremizer can always be obtained from identical copies of one of the matrices \(C_m\).

### Why this is a reasonable unsettled question

The published bounds located in this investigation do not determine this maximum:

- Araujo, Balogh, and Wang’s Theorem 6(a) gives
  \[
  \operatorname{per}A\le2^{2n/3}
  \]
  for a \(C_4\)-free matrix with three ones in every row and column. This is an upper bound, rather than an extremal classification. [*Maximum determinant and permanent of sparse 0–1 matrices*](https://arxiv.org/pdf/2011.01892).
- Hu and Zuo’s article preview describes an improved edge-count estimate in the range with more than \(5n\) edges. That improvement does not resolve the present \(3n\)-edge question. [*An upper bound on the number of perfect matchings in \(C_4\)-free balanced bipartite graphs*](https://www.sciencedirect.com/science/article/pii/S0024379526003368).
- Golin, Leung, and Wang establish transfer-matrix machinery for fixed-jump circulant permanents. This supplies an established computational and proof method, rather than the particular extremal comparison in (Q). [*Permanents of Circulants: a Transfer Matrix Approach*](https://arxiv.org/pdf/0708.0907).

I did not find a proof or counterexample to (Q) in the scoped searches. This is a qualified assessment of its status, not a claim that exhaustive bibliographic verification has established its openness.

## 2. A complete theorem

Define auxiliary sequences by
\[
u_0=3,\qquad u_1=u_2=1,\qquad
u_t=u_{t-1}+u_{t-3}\quad(t\ge3),
\]
and
\[
v_0=3,\qquad v_1=0,\qquad v_2=2,\qquad
v_t=v_{t-2}+v_{t-3}\quad(t\ge3).
\]

**PROVED — Theorem.** Let \(c,d\in\mathbb Z/n\mathbb Z\), let
\[
g=\gcd(n,d),\qquad m=n/g,
\]
and suppose \(m\ge7\). Set
\[
B=A_n(\{c,c+d,c+3d\}).
\]
Then:

1. \(B\) is a \(C_4\)-free binary matrix with every row and column sum equal to three.
2. Its permanent is
   \[
   \boxed{\displaystyle
   \operatorname{per}B=(2+u_m+v_m)^g.}
   \tag{1}
   \]
3. It satisfies the sharp bound
   \[
   \boxed{\displaystyle
   \operatorname{per}B\le24^{n/7},}
   \tag{2}
   \]
   with equality exactly when \(m=7\).
4. Consequently, the maximum within this entire family is exactly
   \[
   \boxed{\displaystyle
   \max_{\substack{m\mid n\\m\ge7}}p_m^{\,n/m},
   \qquad p_m=2+u_m+v_m.}
   \tag{3}
   \]

Thus the right-hand side of (Q) is always attained by admissible circulants. The remaining conjectural assertion is that arbitrary admissible three-element supports cannot do better.

### Proof

#### 2.1. The \(C_4\)-free condition

**PROVED.** For any three-element support \(S\), admissibility is equivalent to the six ordered differences
\[
s-t,\qquad s,t\in S,\quad s\ne t,
\]
being pairwise distinct.

Indeed, rows \(i\) and \(j\) have a common one precisely when
\[
i+s=j+t
\]
for some \(s,t\in S\). Two distinct representations of the same nonzero difference \(j-i=s-t\) give two distinct common columns, hence an all-one \(2\times2\) submatrix. The converse follows by reversing this argument.

For \(S=\{0,a,b\}\), the criterion becomes pairwise distinctness of
\[
a,\ b,\ b-a,\ -a,\ -b,\ a-b.
\tag{4}
\]
In particular, admissibility requires \(n\ge7\).

For \(S=\{0,d,3d\}\), these differences are
\[
\pm d,\quad\pm2d,\quad\pm3d.
\]
The element \(d\) has order \(m\). If \(m\ge7\), those six differences are distinct and nonzero. Translation of the support does not change admissibility. This proves part 1.

#### 2.2. An eight-state formula for \(\operatorname{per}C_m\)

**PROVED.** For every \(m\ge4\),
\[
p_m=2+u_m+v_m.
\tag{5}
\]

A permanent term chooses, for each row \(i\), exactly one target column
\[
i+d_i,\qquad d_i\in\{0,1,3\},
\]
modulo \(m\), and uses every column exactly once.

Lift the row choices periodically to integer indices. Immediately before processing row \(i\), record which of the columns \(i,i+1,i+2\) have already been occupied by earlier rows. Encode this information by a three-bit state \(s\in\{0,\ldots,7\}\).

For a proposed displacement \(d\in\{0,1,3\}\):

- the target bit \(d\) must be unoccupied;
- after occupying it, bit \(0\) must be occupied, because no later row can fill column \(i\);
- discard bit \(0\) and shift the remaining bits one place.

The resulting transitions are:

| State | Successor states |
|---:|:---|
| 0 | 0 |
| 1 | 1, 4 |
| 2 | 1 |
| 3 | 5 |
| 4 | 2 |
| 5 | 3, 6 |
| 6 | 3 |
| 7 | 7 |

Let \(T\) be this transition matrix. Then
\[
p_m=\operatorname{tr}(T^m).
\tag{6}
\]

To justify the cyclic boundary condition, a perfect matching determines its occupied states uniquely at every cut. Conversely, repeat a closed state walk periodically. Occupancy inherited from any starting state is shifted out after three transitions, so every occupied bit is forced by an actual preceding row choice. The transitions prevent collisions and require each departing column to be filled. They therefore define a perfect matching.

The condition \(m\ge4\) ensures that the allowed displacements \(0,1,3\) are distinct modulo \(m\). Rows have a fixed origin, so the trace counts these matchings directly, with no division by \(m\).

Each transition preserves the number of occupied bits. The zero-bit and three-bit sectors each contribute \(1\) to the trace. In the state orders
\[
(1,2,4),\qquad(3,5,6),
\]
the other two sectors have matrices
\[
B_1=
\begin{pmatrix}
1&0&1\\
1&0&0\\
0&1&0
\end{pmatrix},
\qquad
B_2=
\begin{pmatrix}
0&1&0\\
1&0&1\\
1&0&0
\end{pmatrix}.
\]
Hence
\[
p_m=2+\operatorname{tr}(B_1^m)+\operatorname{tr}(B_2^m).
\tag{7}
\]

Direct multiplication gives
\[
B_1^3=B_1^2+I,\qquad B_2^3=B_2+I.
\]
Taking traces after multiplication by further powers gives the stated recurrences. Their initial traces are
\[
\operatorname{tr}(I)=3,\quad
\operatorname{tr}(B_1)=\operatorname{tr}(B_1^2)=1,
\]
and
\[
\operatorname{tr}(B_2)=0,\qquad
\operatorname{tr}(B_2^2)=2.
\]
Thus the two traces are \(u_m\) and \(v_m\), proving (5).

#### 2.3. Reduction of the dilated family to identical blocks

**PROVED.** A column permutation removes \(c\), so it suffices to consider \(\{0,d,3d\}\).

Write \(n=gm\) and \(d=gh\), where \(\gcd(h,m)=1\). Nonzero entries connect only rows and columns with the same residue modulo \(g\). Ordering by these residues produces \(g\) identical blocks with support
\[
\{0,h,3h\}\subseteq\mathbb Z/m\mathbb Z.
\]
Simultaneously relabeling rows and columns by multiplication by \(h^{-1}\) turns each block into \(C_m\).

The permanent is multiplicative on block diagonal matrices. Therefore
\[
\operatorname{per}B=p_m^g=(2+u_m+v_m)^g,
\]
which proves (1).

#### 2.4. The sharp Fano-plane bound

**PROVED.** Put \(q=3/2\). The initial values needed are
\[
\begin{array}{c|rrr}
t&u_t&v_t&p_t\\ \hline
7&15&7&24\\
8&21&10&33\\
9&31&12&45.
\end{array}
\]
They satisfy
\[
u_t\le15q^{t-7},\qquad
v_t\le7q^{t-7}
\quad(t=7,8,9).
\]

These bounds propagate by induction. For the first recurrence,
\[
q^{-1}+q^{-3}
=\frac23+\frac8{27}
=\frac{26}{27}<1.
\]
For the second,
\[
q^{-2}+q^{-3}
=\frac49+\frac8{27}
=\frac{20}{27}<1.
\]
Consequently, for every \(t\ge7\),
\[
p_t=2+u_t+v_t
\le24q^{t-7}.
\tag{8}
\]

Let \(r=24^{1/7}\). Since
\[
q^7=\frac{2187}{128}<24,
\]
we have \(q<r\). Therefore, for \(t>7\),
\[
p_t\le24q^{t-7}<24r^{t-7}=r^t.
\]
At \(t=7\), equality holds because \(p_7=24\). Thus
\[
p_t\le24^{t/7},
\]
with equality exactly at \(t=7\).

Raising this inequality to the power \(g\) proves (2) and its equality criterion. The rows of \(C_7\) are the seven triples
\[
\{i,i+1,i+3\}\pmod7,
\]
a standard presentation of the Fano plane. Equality matrices in the stated family are therefore direct sums of Fano incidence matrices.

Finally, every divisor \(m\mid n\), \(m\ge7\), is realized by choosing \(d=n/m\). Conversely, every allowed \(d\) has such an order \(m\). This proves (3). \(\square\)

## 3. Two further consequences

### 3.1. A natural simpler guess is false

**PROVED.** The matrix \(C_n\) itself need not maximize the permanent among admissible circulants of order \(n\).

At order \(14\), formula (5) gives
\[
\operatorname{per}C_{14}=2+211+51=264.
\]
But
\[
D=A_{14}(\{0,2,6\})
\]
is permutation equivalent to \(C_7\oplus C_7\), and is admissible by the difference criterion. Hence
\[
\operatorname{per}D=24^2=576>264.
\]
This explains why (Q) includes divisors and repeated blocks.

### 3.2. The growth rate of the primitive family

**PROVED.** If \(\rho>1\) is the root of
\[
x^3-x^2-1=0,
\]
then
\[
\lim_{m\to\infty}p_m^{1/m}=\rho.
\tag{9}
\]

Let \(\sigma>1\) solve \(x^3-x-1=0\). Both polynomials are strictly increasing on \([1,\infty)\). Substitution gives
\[
\sigma^3-\sigma^2-1=\sigma-\sigma^2<0,
\]
so \(\sigma<\rho\).

Using the defining recurrences and their initial values, induction yields
\[
\rho^{m-2}\le u_m\le3\rho^m,
\qquad
0\le v_m\le3\sigma^m.
\]
It follows that
\[
\rho^{m-2}\le p_m\le8\rho^m,
\]
which proves (9).

**NUMERICAL:** Exact integer evaluations at rational endpoints certified
\[
1.465571231876768<\rho<1.465571231876769.
\]

This growth constant is classical: Voorhoeve’s 1978 paper records van Lint’s circulant construction with the same cubic root. No novelty is claimed for the constant or its appearance here. [*A lower bound for the permanents of certain \((0,1)\)-matrices*](https://ir.cwi.nl/pub/6832/6832D.pdf).

## 4. Exhaustive computation

**NUMERICAL — scope.** I enumerated every normalized support
\[
S=\{0,a,b\},\qquad1\le a<b<n,
\]
satisfying (4), for every \(7\le n\le24\).

Every three-element support can be translated to this form by a column permutation. Thus this covers all circulants in the question.

There were **1,464 admissible normalized supports**, forming **65 affine orbits** under support translation and multiplication by units modulo \(n\). These are affine orbits, not a claim about the number of graph isomorphism classes.

A C++ program calculated the permanent separately for all 1,464 supports. A separately written Python implementation recalculated every one of the 65 affine representatives. All values agreed.

In the table, \(kC_m\) denotes a block diagonal sum of \(k\) copies of \(C_m\), realized by the circulant support \(\{0,k,3k\}\) at order \(km\).

| \(n\) | \(p_n\) | Computed \(M(n)\) | A maximizing block form |
|---:|---:|---:|:---|
| 7 | 24 | 24 | \(C_7\) |
| 8 | 33 | 33 | \(C_8\) |
| 9 | 45 | 45 | \(C_9\) |
| 10 | 65 | 65 | \(C_{10}\) |
| 11 | 91 | 91 | \(C_{11}\) |
| 12 | 129 | 129 | \(C_{12}\) |
| 13 | 185 | 185 | \(C_{13}\) |
| 14 | 264 | 576 | \(2C_7\) |
| 15 | 379 | 379 | \(C_{15}\) |
| 16 | 545 | 1,089 | \(2C_8\) |
| 17 | 785 | 785 | \(C_{17}\) |
| 18 | 1,133 | 2,025 | \(2C_9\) |
| 19 | 1,637 | 1,637 | \(C_{19}\) |
| 20 | 2,369 | 4,225 | \(2C_{10}\) |
| 21 | 3,432 | 13,824 | \(3C_7\) |
| 22 | 4,977 | 8,281 | \(2C_{11}\) |
| 23 | 7,225 | 7,225 | \(C_{23}\) |
| 24 | 10,497 | 35,937 | \(3C_8\) |

Every displayed maximum equals the right-hand side of (Q).

### Definition-based verification

The permanent programs use subset dynamic programming directly from
\[
\operatorname{per}A
=\sum_{\pi\in S_n}\prod_{i=0}^{n-1}A_{i,\pi(i)}.
\]
For a column subset \(S\), the state counts assignments of the first \(|S|\) rows onto exactly \(S\). Its transition is
\[
D(S\cup\{j\})\mathrel{+}=D(S)
\quad\text{when }j\notin S,\ A_{|S|,j}=1.
\]

The core independent Python calculation is:

```python
def permanent_from_definition(a):
    n = len(a)
    dp = [0] * (1 << n)
    dp[0] = 1
    row_masks = [
        sum(value << j for j, value in enumerate(row))
        for row in a
    ]

    for used in range((1 << n) - 1):
        if not dp[used]:
            continue
        row = bin(used).count("1")
        available = row_masks[row] & ~used
        while available:
            bit = available & -available
            dp[used | bit] += dp[used]
            available -= bit

    return dp[-1]
```

This calculation does not use the transfer matrices, recurrence, or conjectured extremizers.

**NUMERICAL — checks against the proofs.**

| Proof ingredient | Independent check performed |
|:---|:---|
| Difference criterion for \(C_4\)-freeness | Compared with direct pairwise row intersections for all 816 normalized supports at orders \(3\)–\(18\). |
| Transfer formula and recurrences | Compared transfer traces and recurrence values with definition-based permanents of \(C_m\), \(4\le m\le20\). |
| Small permanent values | Also enumerated all permutations directly for \(C_m\), \(4\le m\le9\). |
| Displayed matrix identities | Multiplied the matrices and checked \(B_1^3=B_1^2+I\) and \(B_2^3=B_2+I\). |
| Dilated-family decomposition | Checked 106 admissible pairs \((n,d)\), \(7\le n\le18\), directly against \(p_{n/\gcd(n,d)}^{\gcd(n,d)}\). |
| General component factorization | Checked all 114 disconnected supports in the exhaustive census against their smaller quotient blocks. |
| Sharp-bound calculation | Checked the integer forms of (8), \(p_m^7\le24^m\), and equality only at \(m=7\), for \(7\le m\le2000\). |
| Fano incidence identification | Checked \(C_7C_7^{\mathsf T}=2I+J\). |
| Conjecture (Q) | Compared both sides exactly at every order \(7\)–\(24\). |

These checks are finite evidence. The infinite assertions rest on the written proofs.

### Reproduction and resources

The working folder contains:

- `search.cpp`: complete C++ enumeration and exact permanent calculation;
- `check.py`: independent calculations and proof checks;
- `circulants.csv`: the 65 affine representatives;
- `raw-circulants.csv`: all 1,464 normalized supports;
- `checks.txt`: verification results.

The computations can be reproduced sequentially with:

```sh
clang++ -O2 -std=c++17 search.cpp -o search
./search 24 > circulants.csv
./search 24 --all > raw-circulants.csv
python3 check.py
```

**NUMERICAL:** The full raw C++ census reported approximately \(5.68\) seconds. The final Python verification completed successfully in approximately \(9.43\) seconds, with reported peak resident memory \(284{,}475{,}392\) bytes. The largest C++ DP array contains \(2^{24}\) unsigned 64-bit entries, or \(128\) MiB. Arithmetic cannot overflow: even the number of partial assignments is bounded by \(3^{24}<2^{64}\).

Computing runs were sequential, and `nice` was not used.

**Blocked operation:** Extended `/usr/bin/time -l` profiling encountered `Operation not permitted` for `sysctl kern.clockrate`. That profiling line was stopped without attempting to bypass the restriction. The ordinary search and verification runs completed.

## 5. Literature-search record and limitations

Searches were conducted on **26 December 2026 JST**.

The search covered:

- **General literature and arXiv:** cubic bipartite permanents, \(C_4\)-free permanent bounds, Fano/Heawood extremality, and three-jump circulants. The principal relevant sources located are cited above.
- **OEIS:** indexed searches for circulant permanents and the segment \(24,33,45,65,91\). No matching entry was established. The direct OEIS search endpoint was inaccessible through the web tool, so this part of the check is incomplete.
- **`the-omega-institute/trureturing`:** indexed searches combining “permanent,” “circulant,” and “Fano.” No directly relevant settlement was located. The filtered repository search page was inaccessible; a complete repository audit was not performed.
- **Left to Solve pull requests:** indexed searches restricted to `lefttosolve2/open-math-agents` pull requests for circulant permanents and Fano-related permanents. No relevant settlement was located. The filtered PR search page was inaccessible, so this was not a complete PR audit.

The transfer-matrix approach and related circulant growth rates have clear antecedents. The exact family formula and its sharp bound are presented with complete proofs for reuse, without asserting that they are new.

For arbitrary admissible support, the upper comparison in (Q) remains conjectural. No MathOverflow page or Stack Exchange API was fetched. The blind-task exclusions were respected.

## 6. Next steps

1. **Extend the census beyond order 24.** Use an exact polynomial-space permanent evaluator to preserve the memory limit. Record the first counterexample if (Q) fails.

2. **Attempt a sufficient connected-case comparison.** The census also found
   \[
   \operatorname{per}A_n(\{0,a,b\})\le p_n
   \]
   for every tested admissible support with \(\gcd(n,a,b)=1\). This stronger comparison is **CONJECTURAL**. Proving it would prove (Q): for general support, \(g=\gcd(n,a,b)\) gives \(g\) identical connected quotient blocks of order \(n/g\).

3. **Prove additional fixed-jump cases.** For a fixed \(t\), supports \(\{0,1,t\}\) admit an occupancy transfer matrix with \(2^t\) states. Deriving its recurrences and bounding them could establish further infinite subfamilies. The unresolved difficulty is controlling supports whose jumps grow with the order.