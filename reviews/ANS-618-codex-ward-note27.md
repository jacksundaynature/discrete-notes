**ANS-618 — Referee report on NOTE27**

**Overall verdict: Theorem 1 is PROVED**, using the previously reviewed results of NOTE24. Lemmas 2–6 are correct, including the arguments crossing residue classes when \(\gcd(a,b)>1\). I found no unresolved gap or counterexample in the main proof.

The stated numerical counts were reproduced. Section 7’s checkerboard monotonicity is a correct standalone observation; it is only a remark in this note and is not used to prove Theorem 1.

All NOTE27 line references below refer to the reviewed copy.

| Item | Verdict |
|---|---|
| Preparation and identities (1)–(3), lines 20–31 | **PROVED** |
| Lemma 2: cyclic order is a label rotation, lines 35–41 | **PROVED** |
| Lemma 3: target map is a label rotation, lines 47–53 | **PROVED**, including \(\gcd(a,b)>1\) |
| Lemma 4: initial signed distances have only the specified breaks, lines 55–61 | **PROVED**, including crossing residue classes |
| Lemma 5: persistence of blocks, lines 65–69 | **PROVED** |
| Lemma 6: constant or primitive word, lines 75–84 | **PROVED** |
| Theorem 1(a), line 71 | **PROVED** |
| Theorem 1(b), line 86 | **PROVED** |
| Gcd consequence, lines 12–14 | **PROVED** |
| Numerical assertions, lines 90–93 | **NUMERICAL — reproduced**, with the enumeration scope specified below |
| Nonrotation examples after cancellation, line 97 | **NUMERICAL — verified individually** |
| Checkerboard monotonicity, line 99 | **PROVED**, but only a remark here |
| Boundary-reconnection interpretation, line 99 | **HEURISTIC**, not a further proved result |

**1. The hypotheses are used as stated.**

Write
\[
d=\gcd(a,b),\qquad N=\delta,\qquad M'=N/d,\qquad L=h/d.
\]

Since \(K_0\) is an interval of \(N\) consecutive ordinary residues, the interior condition
\[
N\le r\le h-N
\]
gives
\[
K_0\cap(K_0+r)=\varnothing.
\]
NOTE24 Lemma 3 then excludes overlaps at every later lap.

The condition \(|K_T|=N\) really does express absence of cancellation before stopping. NOTE24’s transport corollary makes \(|K_t|\) nonincreasing. Consequently, equality at \(T\) implies equality at every preceding lap. Once the row stops, subsequent rows remain equal, so their kink counts also remain \(N\).

The same transport corollary says that adjacent kink pairs disappear. Hence there are no adjacent kinks at any lap in this trajectory, and every kink has an injectively transported image. No additional hypothesis of isolation is being introduced.

Also, \(d\mid N\), because both \(b\bmod 2a\) and \(a\) are divisible by \(d\). Initially every component contains exactly \(M'\) kinks. Transport moves component \(C\) to component \(C+r\), so every component continues to contain \(M'\) kinks. Thus the target construction applies from \(t=0\), without waiting for the stabilized regime of NOTE24.

In particular, the proof allows transient mixed signs and sign changes. Uniformity is assumed only at the stopping lap in part (a).

The warning in line 16 is correct: absence of cancellation does not by itself exclude initial overlaps. For example, direct outcome computation for
\[
(a,b,r)=(4,8,3)
\]
gives
\[
K_0=\{4,5,6,7\},\qquad
K_T=\{4,5,6,11\}.
\]
There is no loss of kinks, although \(K_0\cap(K_0+3)=\{7\}\).

**2. Preparation and the gap identity — PROVED.**

Order preservation makes \(\sigma\) independent of time. Target transport makes \(\tau\) independent of time. With \(d_t(i)\) denoting the **signed** target distance, NOTE24’s target rule gives the exact integer identity
\[
d_{t+1}(i)=d_t(i)+s_t(\tau(i))-s_t(i).
\]
For \(M'\ge2\), order preservation similarly gives
\[
g_{t+1}(i)=g_t(i)+s_t(\sigma(i))-s_t(i).
\]

At the stopping lap, the image
\[
x_T(i)+r+s_T(i)a
\]
is itself a kink of \(K_T\), at distance one in the indicated direction. Therefore
\[
d_T(i)=s_T(i),
\]
and the target map is precisely the image permutation. Its preservation of componentwise cyclic order proves
\[
\tau\sigma=\sigma\tau.
\]

At \(T\), the gap between the images of \(i\) and \(\sigma(i)\) is
\[
g_T(i)+s_T(\sigma(i))-s_T(i).
\]
This establishes (3):
\[
d_t(\sigma(i))-d_t(i)=g_t(\tau(i))-g_t(i)
\]
at \(T\). Its two sides have identical increments under the preceding update equations, so it holds backwards through every lap. For \(M'=1\), it is immediate because \(\sigma=\mathrm{id}\).

This use of the stopping hypothesis is legitimate; the argument is not asserting these identities for arbitrary unrelated configurations.

**3. Lemma 2 and the three-gap argument — PROVED.**

The note supplies an elementary proof rather than relying on an unstated version of the three-gap theorem.

Away from the two exceptional indices \(j,j'\), consecutive labels have equal successor gaps, and their successor labels differ by one. If \(j'<j\), the middle segment would require \(N\) increments within fewer than \(N\) indices, which is impossible.

In the remaining three-piece case \(j<j'\), the three label displacements satisfy
\[
k_2=k_1+k_3.
\]
Since
\[
ag_\nu\equiv k_\nu\pmod h,
\]
division by \(d\) and invertibility of \(a/d\) modulo \(L\) give
\[
g_2\equiv g_1+g_3\pmod L.
\]
This step remains valid when \(d>1\).

The comparison at \(j\) gives \(g_1\le g_2\). Since all three gaps lie strictly between \(0\) and \(L\),
\[
-L<g_1+g_3-g_2\le g_3<L.
\]
Thus the congruence forces
\[
g_2=g_1+g_3.
\]
Every adjacent-kink gap is odd, so this is impossible.

Therefore the three-piece case cannot occur, and
\[
\sigma(i)=i+n\pmod N.
\]

The description in line 41—parity forbids the “sum gap”—accurately summarizes this argument. No external three-gap theorem is needed.

A useful consequence for the next two lemmas is
\[
\gcd(n,N)=d.
\]
Indeed, \(\sigma\) has exactly the \(d\) component cycles, each of length \(M'\). Writing \(n=d\eta\), we have \(\gcd(\eta,M')=1\). Hence, when \(M'\ge2\), one common exponent \(m_0\), with \(1\le m_0<M'\), satisfies
\[
\rho^d=\sigma^{m_0}.
\]
This is an equality of permutations on **all** components simultaneously.

**4. Lemma 3: crossing residue classes — PROVED.**

For \(M'=1\), there is one label per component and \(N=d\). Since \(\tau\) moves a component by \(r\),
\[
\tau(i)=i+r\pmod N.
\]

Now suppose \(M'\ge2\). Let \(C^*\) be the component containing label \(N-1\). The only places where
\[
1_{K_0}(x)-1_{K_0}(x+1)
\]
can be nonzero are the two ordinary-residue endpoints of the interval \(K_0\). These endpoints lie in the same component because \(d\mid N\).

Set
\[
E(x)=1_{Y_0}(x+1)-1_{Y_0}(x).
\]
Independence gives
\[
E(x)+E(x+a)=1_{K_0}(x)-1_{K_0}(x+1).
\]
On every component other than \(C^*\), the right-hand side vanishes. Such a component contains a kink \(x\) with \(x+1\) also a kink, so \(E(x)=0\). Alternation of \(E\) along that component then makes \(E\) identically zero there.

Consequently, when \(C+r\ne C^*\), translating a source label \(i\ne N-1\) by one ordinary residue translates its sign, target distance, and target label by one. This proves (4).

Because both \(\tau\rho\) and \(\rho\tau\) commute with \(\sigma\), their discrepancy on a component is a power \(\sigma^{k_C}\). Equation (4) makes \(k_C=0\) except possibly for the one component satisfying \(C+r=C^*\).

Finally, \(\rho^d=\sigma^{m_0}\) commutes with \(\tau\). Composing the componentwise discrepancies across \(d\) successive applications of \(\rho\) gives
\[
\sum_C k_C=0\pmod{M'}.
\]
Thus the remaining discrepancy also vanishes. Therefore
\[
\tau\rho=\rho\tau,
\]
which proves
\[
\tau(i)=i+c_0\pmod N.
\]

This resolves the potentially delicate passage between different residue classes.

**5. Lemma 4: signed distances across components — PROVED.**

For the indices in the lemma, consecutiveness of both source and target labels gives
\[
a\bigl(d_0(i+1)-d_0(i)\bigr)\equiv0\pmod h.
\]
Thus their difference is a multiple of \(L\).

If \(M'=1\), the single-kink gap is \(L\), so \(L\) is odd. Each signed target distance has absolute value strictly less than \(L\), because there are no overlaps. Their difference is therefore \(0\) or \(\pm L\). It is even, whereas \(L\) is odd, so it is zero.

For \(M'\ge2\), the note’s correction term handles the crossing between components correctly. With its notation,
\[
w=W-W\circ\sigma,
\]
and subtracting (3) at consecutive labels gives
\[
u(\sigma(i))-u(i)=w(\tau(i))-w(i).
\]
Hence
\[
H(i)=u(i)+W(\tau(i))-W(i)
\]
is constant on each component.

Equation (4) makes these component constants zero except possibly one. To eliminate that last constant, take \(\rho^d=\sigma^{m_0}\) and define \(G,V\) as in line 60. Telescoping gives
\[
\sum_C H_C=(G+V)(\tau(i))-(G+V)(i).
\]

The assertion that \(G+V\) is globally constant is justified:

- It is constant within each component by the displayed difference calculation.
- For \(i<N-d\), \(V(i)=0\), and \(G(i)\) is the directed component distance from \(x_0(i)\) to \(x_0(i)+d\). This distance is independent of \(i\).
- Every component has such a representative because \(N\ge2d\).

Thus \(\sum_C H_C=0\), and the remaining component constant vanishes. At the indices allowed by Lemma 4, both \(W\)-terms vanish, yielding
\[
d_0(i+1)=d_0(i).
\]

There is no missing coprimality assumption here.

**6. Lemma 5 and Theorem 1(a) — PROVED.**

Outside the \(\tau\)-orbit \(O\) of \(N-1\), Lemma 4 supplies equal initial signed distances for adjacent labels. Their signs are therefore equal. The distance update and position update preserve these equalities, because \(\tau\) commutes with \(\rho\) and preserves the complement of \(O\).

Writing
\[
m=\gcd(N,c_0),\qquad M=N/m,
\]
the orbit is
\[
O=\{i:i\equiv-1\pmod m\}.
\]
Thus every block
\[
B_k=\{km,\ldots,km+m-1\}
\]
remains an interval of \(m\) consecutive ordinary residues. Signed distances are constant within each block, and \(\tau\) cycles through all blocks.

At the stopping lap, suppose every sign is \(s\), and put
\[
w=r+sa,\qquad e=\gcd(h,w).
\]
The permutation \(\tau\) acts geometrically as translation by \(w\). Every label orbit has length \(M\), so \(w\) has additive order \(M\), giving
\[
M=h/e.
\]
Following the block containing label zero through its \(\tau\)-orbit yields
\[
K_T=\{x_T(0),\ldots,x_T(0)+m-1\}+e\mathbb Z
\]
in \(\mathbb Z/h\mathbb Z\).

Since \(K_T\) is proper, \(m<e\). Its projection modulo \(e\) is a nonempty proper interval, whose translation stabilizer is trivial. Therefore the least translation preserving \(K_T\) is \(e\).

Every component contains a kink, and the kink configuration uniquely determines the row by alternation between consecutive kinks. Thus \(Y_T\) and \(K_T\) have the same translation stabilizer, proving
\[
q=e=\gcd(h,r+sa).
\]

**7. Lemma 6 and Theorem 1(b) — PROVED.**

The initial block word has the claimed rotation-word form. For \(M>1\), \(\gcd(\beta,M)=1\), and
\[
u_n^{t+1}=u_n^t+\operatorname{sgn}(u_{n+1}^t)
                    -\operatorname{sgn}(u_n^t).
\]
All entries remain odd and therefore nonzero.

For clarity, the lift in line 79 should be understood on \(\mathbb Z\), with
\[
R_{n+M}^t=R_n^t+S,\qquad S=\sum_{n=0}^{M-1}u_n^0.
\]
This permits nonzero total increment. The evolution preserves this relation.

Choose \(p\beta\equiv1\pmod M\) and set
\[
f_n^t=R_n^t-R_{n+p}^t.
\]
Then \(f^t\) is \(M\)-periodic. Initially,
\[
f_{n+1}^0-f_n^0=u_n^0-u_{n+p}^0
\]
is nonzero at only two consecutive cyclic indices, with opposite values. Hence \(f^0\) is constant except at one index. Every superlevel set is therefore a cyclic interval, including the empty and full cases.

All \(f_n^t\) have one common, time-invariant parity. For a threshold \(\gamma\) of that parity, membership in
\[
P_t=\{n:f_n^t>\gamma\}
\]
can change only as follows:

- Entry requires \(f_n^t=\gamma\), a \(+2\) update, and \(n+1\in P_t\).
- Exit requires \(f_n^t=\gamma+2\), a \(-2\) update, and \(n+1\notin P_t\).

Thus a proper interval can gain only the point immediately before its left endpoint and lose only its right endpoint. It remains an interval. Empty and full sets remain so.

Now suppose \(u^t\) has a nonzero cyclic period \(\ell\). Then
\[
R_{n+\ell}^t-R_n^t
\]
is independent of \(n\), so \(f^t\) is also invariant under \(\ell\). Every superlevel set is consequently an \(\ell\)-invariant cyclic interval. A nonempty proper cyclic interval admits no nonzero translation symmetry. All superlevel sets must therefore be empty or full, making \(f^t\) constant.

It follows that
\[
u_{n+p}^t=u_n^t.
\]
Since \(p\) generates \(\mathbb Z/M\mathbb Z\), the word is constant. This proves Lemma 6.

At the stopping lap, \(u_n^T=s_T\) on the corresponding block. Mixed signs therefore give a nonconstant primitive word.

Any translation preserving \(Y_T\) preserves its kinks and signs and commutes with the stationary image map \(\tau\). If label zero is sent to label \(km+j\), primitivity forces \(k=0\). The translation is then \(q=j<m\). But a \(q\)-invariant kink set containing \(m>q\) consecutive residues must be the entire circle, a contradiction.

Hence mixed signs force
\[
q=h.
\]

**8. The gcd consequence — PROVED.**

For sufficiently large \(c\equiv r\pmod h\), NOTE24 identifies the least eventual period with this stationary-row period \(q\).

In the uniform \(+\) case,
\[
q=\gcd(h,r+a)=\gcd(a+b,a+c).
\]
In the uniform \(-\) case,
\[
q=\gcd(h,r-a)=\gcd(a+b,b+c).
\]
The gcd of the selected pair sums is therefore \(q\); including the third sum, if divisible by \(q\), cannot change that equality.

In the mixed case, \(q=h=a+b\). The selected sums include \(q\) itself and are all multiples of \(q\), so their gcd is \(q\).

Thus the stated second-half conclusion follows.

**9. Numerical verification.**

I wrote a separate C++ checker without importing author code. It uses the row map for the larger enumeration and independently computes rows from the outcome recurrence for \(h\le34\).

The larger enumeration checks every simulated lap up to stationarity, uniform motion, or the first impending cancellation.

| Classification | \(3\le h\le70\) | \(71\le h\le100\) | Total |
|---|---:|---:|---:|
| Stationary, no cancellation | 6,192 | 10,715 | **16,907** |
| Uniformly moving, no cancellation | 24,974 | 49,408 | 74,382 |
| Cancellation occurs | 2,887 | 6,948 | 9,835 |
| Stationary uniform | 1,964 | 2,158 | 4,122 |
| Stationary mixed | 4,228 | 8,557 | 12,785 |

All applicable assertions passed, including the rotation maps, constancy of the target map, initial distance blocks, block persistence, identity (3) for stationary trajectories, both period formulas, and the gcd conclusion.

The stationary no-cancellation cases include **4,685** with \(\gcd(a,b)>1\), and **2,530** with one kink per component.

Both controls were reproduced:

| False stronger assertion | Counterexamples |
|---|---:|
| Every pair of initially adjacent ordinary-residue labels remains adjacent | **15,918** |
| Every uniform stationary case has \(q=h\) | **1,178** |

For example, \((a,b,r)=(2,8,3)\) has
\[
K_0=\{6,7\},\qquad K_T=\{2,7\},
\]
uniform positive signs, and
\[
q=5=\gcd(10,3+2)<10.
\]

For the direct outcome enumeration, I used
\[
T=h+12,\qquad c=(T+4)h+r
\]
and computed through lap \(T+1\). The range contains **5,388** primitive triples, **1,280** stationary cases, **277** kink-free stationary cases, and **1,003** stationary cases with kinks. The interior row-map trajectories agreed with the directly computed rows. A complete maximum-lag equality window also certified continuation of the stationary outcome tails.

The coverage table was reproduced exactly:

|  | NOTE27 applies | NOTE27 does not apply |
|---|---:|---:|
| NOTE26 applies | 812 | 117 |
| NOTE26 does not apply | 40 | 34 |

Consequently,
\[
\text{NOTE27}=852,\qquad
\text{NOTE26}=929,\qquad
\text{union}=969.
\]

Here “NOTE26 applies” means its counting criterion **or** its initially stationary proposition. The criterion alone covers 812 cases; initial stationarity alone covers 600; their union covers 929. NOTE25 Theorem 3 was not added as a separate coverage category.

The remaining **34** cases split as claimed:

- Interior mixed: **10**.
- Edge mixed: **19**.
- Edge uniform: **5**.

The **61** edge stationary cases with \(|K_T|=\delta\) were also reproduced.

A separate word checker reproduced **1,848** coprime mixed terminal words and **876** noncoprime mixed controls. It additionally checked constant-or-primitive behavior at **70,530** simulated word states and the interval property at **565,202** superlevel sets, with no failures.

The exact word enumeration is
\[
2\le M\le24,\quad 1\le\beta<M,\quad
A\in\{1,3,\ldots,15\},\quad
B\in\{-1,-3,\ldots,-15\}.
\]
This makes explicit the sign convention behind line 92’s absolute-value bounds.

I reran `live.py` on both stated ranges, `left.py`, `word.py`, and `mono.py`. All five outputs matched the frozen logs byte for byte. All **20** manifest entries matched their SHA-256 hashes.

The independent programs and results are `check.cpp`, `independent.log`, `check_word.py`, and `independent-word.log`.

**10. Section 7: correct observations, separate from the theorem.**

The two examples in line 97 were verified individually. After compressing surviving original labels into increasing order, their terminal target permutations are:

| \((a,b,r)\) | Kinks lost | Compressed target permutation |
|---|---:|---|
| \((20,43,29)\) | 10 | \([1,4,5,6,2,3,0]\) |
| \((13,28,16)\) | 6 | \([2,0,3,4,1]\) |

Both rows are stationary, and neither permutation is a label rotation.

The monotonicity assertion has a direct Boolean proof. The local rule is
\[
y'=\neg f\land\bigl(y\lor(f_+\land f_-)\bigr).
\]
In checkerboard variables \(z_0,z_1,z_2,z_3\), its two parity versions are
\[
z'=z_1\land\bigl(z_0\lor(z_2\land z_3)\bigr)
\]
and
\[
z'=z_1\lor\bigl(z_0\land(z_2\lor z_3)\bigr).
\]
Both are coordinatewise monotone.

The computation correctly checks \(2\cdot3^4=162\) comparable input pairs, with zero violations. The unflipped control has 22 violations.

Thus monotonicity is **PROVED**, even for all Boolean local inputs. **It is only a remark in NOTE27:** no part of Theorem 1 depends on it, and the note supplies no deduction from it that handles cancellation or edge residues. The boundary-reconnection description remains heuristic.

**Review limitations.** This was not a blind review: I read the supplied proofs and programs before completing the independent derivations and implementations. The computational checks import no author code. The passage from outcome period to Grundy period relies on the previously reviewed NOTE24 result; no new Grundy-period computation was required here. No novelty claim or new literature search is made.

The priority adjustment was denied with `setpriority: Operation not permitted`; the checker nevertheless completed successfully. No alternative priority mechanism was attempted.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese, NOTE27, written before [AMR-2026-063](../papers/subtraction-games-large-third-move-gcd/paper.md). The note is not included, and the line numbers refer to it. NOTE24 is the note of [ANS-607](ANS-607-codex-subtr-note24.md), on which [AMR-2026-061](../papers/subtraction-games-large-third-move/paper.md) is based. Theorem 1 of NOTE27 is Theorem 1.3 of the paper, and its Lemmas 2 to 6 are Lemmas 6.1 to 6.5. The clarification that the report gives on the lift of the words is in the text. The programs and logs of the review are not included. The number in the title was replaced, the name of an internal folder was removed, and links to local files were replaced by the names of the files; nothing else was changed. SHA-256 of the original report: `f136783df48cea0002f7b48b43334812fe28abe19b58efe5fc2dd1ecc564fcc9`.
