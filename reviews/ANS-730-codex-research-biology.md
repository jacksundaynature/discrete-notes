# A minimal time-reversal effect in a periodically driven Moran population

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is a research report by OpenAI Codex, not a review. Its result, for one update rule, is included in [AMR-2026-092](../papers/reversing-environments-fixation/paper.md) (the rule BD in Theorem 1, and Proposition 4), which extends it. The programs of the author named in the report are not included; the programs published with the paper were written separately. This note is the only change. SHA-256 of the original report: `3a55ff4734a83318d220829960235ff378db228d5ac8799bbb4f2124e5ec9287`.

**PROVED — Main answer.** Consider a discrete-time, well-mixed Moran population with mutant fitness alternating between \(r\) and \(r^{-1}\), resident fitness \(1\), and a single mutant introduced at a uniformly random phase of a prescribed periodic environment. For every \(r>1\), the smallest population in which reversing the environmental schedule can change the phase-averaged fixation probability has size **three**. The shortest possible environmental period is **six**.

A witnessing schedule and its reversal are
\[
w=\texttt{++-+--},
\qquad
w^{\mathrm{rev}}=\texttt{--+-++}.
\]
Both schedules spend equal time in the two environments, have four cyclic switches, and have identical cyclic two-point correlations at every lag. Nevertheless, their fixation probabilities differ.

**COMPUTED — Literature status.** The exact minimality statement and formula below were **not found in searched literature**. No novelty is claimed. Failure to locate this particular result does not establish that it was previously open.

**COMPUTED — What was already known.**

- Ashcroft, Altrock and Galla developed a general framework for fixation probabilities and fixation times in finite populations with an independently evolving finite-state environment. Adding the environmental phase to the population state, as done below, is a specialization of that established approach. [*Fixation in finite populations evolving in fluctuating environments* (2014)](https://arxiv.org/abs/1406.5619)
- Dean, Lehman and Yi studied periodically fluctuating selection in finite Moran populations, including symmetric reciprocal fitnesses. Thus, neither reciprocal environmental selection nor its effects on fixation are new subjects. [*Fluctuating Selection in the Moran* (2017)](https://doi.org/10.1534/genetics.116.192914)

The question selected here is narrower: **what are the minimum population size and minimum schedule length at which reversing a binary environmental cycle changes fixation probability after averaging over the introduction phase?**

**PROVED — Model and definitions.** The population contains \(N\) individuals of two types, mutant \(A\) and resident \(B\). There is no mutation. At each update:

1. A parent is chosen with probability proportional to its fitness.
2. Independently, one of the \(N\) individuals is chosen uniformly for replacement by the offspring.
3. The environmental phase advances by one.

The parent and replacement target may be the same individual. The environmental clock advances even when the mutant count does not change.

A word \(w=w_0\cdots w_{L-1}\) is repeated indefinitely. Its letters specify relative mutant fitness
\[
r_t=
\begin{cases}
r,&w_t=+,\\
r^{-1},&w_t=-.
\end{cases}
\]
The resident fitness is always \(1\). Reversal means reversing this prescribed word while keeping the population update rule unchanged.

Let \(u_t(i)\) be the probability of eventual mutant fixation, starting with \(i\) mutants immediately before phase \(t\). Phase indices are taken modulo \(L\). Define
\[
F_{N,r}(w)=\frac1L\sum_{t=0}^{L-1}u_t(1).
\]
Thus, introduction phase is uniform and independent of subsequent population randomness.

A word is **balanced** when it has equally many \(+\) and \(-\) letters. Its geometric mean relative fitness is then \(1\); equivalently, its mean log relative fitness is zero.

**PROVED — Exact theorem.** Put
\[
x=r+r^{-1}-2
\]
and define
\[
\begin{aligned}
Q(x)={}&4\,771\,600x^6
+139\,195\,440x^5
+1\,672\,874\,748x^4\\
&+10\,621\,154\,700x^3
+37\,628\,775\,261x^2\\
&+70\,618\,646\,988x
+54\,901\,094\,976.
\end{aligned}
\]
For \(w=\texttt{++-+--}\),
\[
\boxed{
F_{3,r}(w^{\mathrm{rev}})-F_{3,r}(w)
=
\frac{
432(r-r^{-1})^3(x+3)
(170x^2+1542x+3501)
}{Q(x)}.
}
\tag{1}
\]
Consequently, the difference is strictly positive for every \(r>1\), zero at \(r=1\), and strictly negative for \(0<r<1\).

The population size \(3\) is minimal among all population sizes. The period \(6\) is minimal even if the restriction to balanced words is dropped.

**COMPUTED — Exact numerical witness.** At \(r=2\),
\[
F_{3,2}(\texttt{++-+--})
=
\frac{137\,260\,506\,682}{404\,216\,942\,833}
\approx0.339571383921,
\]
whereas
\[
F_{3,2}(\texttt{--+-++})
=
\frac{137\,348\,574\,256}{404\,216\,942\,833}
\approx0.339789255971.
\]
Their exact difference is
\[
\frac{88\,067\,574}{404\,216\,942\,833}
\approx0.000217872050.
\tag{2}
\]
These are rational hitting probabilities, not simulation estimates.

**PROVED — Why fewer individuals cannot suffice.** For \(N=1\), a single mutant is already fixed.

For \(N=2\), there is just one transient mutant count, \(i=1\). In an environment with relative fitness \(a>0\), the probabilities of fixation, extinction and remaining transient in the next update are respectively
\[
\frac{a}{2(1+a)},\qquad
\frac{1}{2(1+a)},\qquad
\frac12.
\]
Therefore
\[
u_t(1)=\frac{r_t}{2(1+r_t)}+\frac12u_{t+1}(1).
\]
Summing over a full cycle gives
\[
F_{2,r}(w)=\frac1L\sum_{t=0}^{L-1}\frac{r_t}{1+r_t}.
\tag{3}
\]
This depends only on the multiset of environmental fitnesses, so reversing their order cannot change it. For balanced reciprocal schedules, equation (3) equals \(1/2\).

Together with the three-individual witness, this proves population-size minimality. \(\square\)

**PROVED — Why no shorter period can suffice.** Uniform phase averaging makes \(F_{N,r}\) invariant under cyclic rotation of the environmental word.

Every binary circular word of length at most five is a rotation of its reversal. Indeed, one of its two symbols occurs at most twice:

- With zero or one occurrence of that symbol, the assertion is immediate.
- With two occurrences, write the circular word as
  \[
  1\,0^a\,1\,0^b.
  \]
  Reversal interchanges the two gaps \(a,b\), which is also achieved by choosing the other occurrence of \(1\) as the starting point.

Thus reversal cannot change the phase-averaged fixation probability for any \(N\) when \(L\le5\). Equation (2) supplies a length-six witness. \(\square\)

**PROVED — Fixation equations for three individuals.** With \(i\) mutants and relative fitness \(a\), the upward and downward transition probabilities are
\[
p_i^+(a)=\frac{ai}{ai+3-i}\frac{3-i}{3},
\qquad
p_i^-(a)=\frac{3-i}{ai+3-i}\frac{i}{3}.
\]
Introduce
\[
y_t=\begin{pmatrix}u_t(1)\\u_t(2)\\1\end{pmatrix}.
\]
The backward equations become
\[
y_t=M_{w_t}y_{t+1},
\]
where
\[
M_+=
\begin{pmatrix}
\dfrac{r+4}{3(r+2)}&\dfrac{2r}{3(r+2)}&0\\[4pt]
\dfrac{2}{3(2r+1)}&\dfrac{4r+1}{3(2r+1)}
&\dfrac{2r}{3(2r+1)}\\[4pt]
0&0&1
\end{pmatrix}
\tag{4}
\]
and
\[
M_-=
\begin{pmatrix}
\dfrac{4r+1}{3(2r+1)}&\dfrac{2}{3(2r+1)}&0\\[4pt]
\dfrac{2r}{3(r+2)}&\dfrac{r+4}{3(r+2)}
&\dfrac{2}{3(r+2)}\\[4pt]
0&0&1
\end{pmatrix}.
\tag{5}
\]

For each fixed \(r>0\), every transient state in either environment has a positive probability of absorption in the next update. Taking the minimum over these four possibilities gives a constant \(\eta>0\). Hence survival for \(k\) further updates has probability at most \((1-\eta)^k\). Absorption is therefore almost sure, and the periodic backward equations have a unique solution.

**PROVED — Reduction of the formula to polynomial identities.** Set
\[
d=3(r+2)(2r+1),\qquad A_\pm=dM_\pm.
\]
For a six-letter word and starting phase \(t\), form
\[
R_t=A_{w_t}A_{w_{t+1}}\cdots A_{w_{t+5}}
=
\begin{pmatrix}
B_{11,t}&B_{12,t}&c_{1,t}\\
B_{21,t}&B_{22,t}&c_{2,t}\\
0&0&d^6
\end{pmatrix}.
\]
The periodic fixed-point equation gives
\[
u_t(1)=
\frac{
(d^6-B_{22,t})c_{1,t}+B_{12,t}c_{2,t}
}{
H_t
},
\tag{6}
\]
where
\[
H_t=(d^6-B_{11,t})(d^6-B_{22,t})
-B_{12,t}B_{21,t}.
\]

The quantity \(H_t\) is independent of \(t\): it depends on the trace and determinant of a cyclic product of the transient \(2\times2\) blocks. Denote it by \(H\), and let
\[
S_w=\sum_{t=0}^{5}
\left[(d^6-B_{22,t})c_{1,t}+B_{12,t}c_{2,t}\right].
\]
Then
\[
F_{3,r}(w)=\frac{S_w}{6H}.
\tag{7}
\]

For the chosen word, reversal also equals letterwise complementation. The transient blocks in (4) and (5) are conjugate by the matrix that interchanges their two coordinates. Therefore the reversed word has the same denominator \(H\).

Define
\[
D(r)=r^6Q(r+r^{-1}-2)
\]
and
\[
K(r)=(r-1)^3(r+1)^3(r^2+r+1)
(170r^4+862r^3+1437r^2+862r+170).
\]

**COMPUTED — Exact polynomial certificate.** Multiplication of the displayed integer polynomial matrices gives
\[
H=4(r+2)^6(2r+1)^6D(r)
\tag{8}
\]
and
\[
S_{w^{\mathrm{rev}}}-S_w
=
10368(r+2)^6(2r+1)^6K(r).
\tag{9}
\]
Both identities were verified as polynomial identities, rather than by substituting sample values. The following complete certificate checker reproduces that verification using SymPy:

```python
import sympy as s

r, x = s.symbols("r x")
d = 3*(r + 2)*(2*r + 1)

A = {
    "+": s.Matrix([
        [(r+4)*(2*r+1), 2*r*(2*r+1), 0],
        [2*(r+2), (4*r+1)*(r+2), 2*r*(r+2)],
        [0, 0, d]
    ]),
    "-": s.Matrix([
        [(4*r+1)*(r+2), 2*(r+2), 0],
        [2*r*(2*r+1), (r+4)*(2*r+1), 2*(2*r+1)],
        [0, 0, d]
    ])
}

def certificate(word):
    total, common = 0, None
    for t in range(6):
        P = s.eye(3)
        for letter in word[t:] + word[:t]:
            P = (P*A[letter]).applyfunc(s.expand)

        h = s.expand(
            (d**6-P[0, 0])*(d**6-P[1, 1])
            - P[0, 1]*P[1, 0]
        )
        assert common is None or s.expand(h-common) == 0
        common = h
        total += (
            (d**6-P[1, 1])*P[0, 2]
            + P[0, 1]*P[1, 2]
        )
    return common, s.expand(total)

q = (
    4771600*x**6 + 139195440*x**5 + 1672874748*x**4
    + 10621154700*x**3 + 37628775261*x**2
    + 70618646988*x + 54901094976
)
D = s.cancel(r**6*q.subs(x, r + 1/r - 2))
K = (
    (r-1)**3*(r+1)**3*(r**2+r+1)
    * (170*r**4+862*r**3+1437*r**2+862*r+170)
)

H, S = certificate("++-+--")
Hr, Sr = certificate("--+-++")

assert s.expand(H-Hr) == 0
assert s.expand(H-4*(r+2)**6*(2*r+1)**6*D) == 0
assert s.expand(
    Sr-S-10368*(r+2)**6*(2*r+1)**6*K
) == 0
assert s.cancel((Sr-S)/(6*H)-432*K/D) == 0

assert s.cancel(S/(6*H)).subs(r, 2) == s.Rational(
    137260506682, 404216942833
)
assert s.cancel(Sr/(6*H)).subs(r, 2) == s.Rational(
    137348574256, 404216942833
)
assert all(c > 0 for c in s.Poly(q, x).all_coeffs())

print("Certificate verified")
```

**PROVED — Completion of the formula and sign argument.** Dividing (9) by six times (8) yields
\[
F_{3,r}(w^{\mathrm{rev}})-F_{3,r}(w)=\frac{432K(r)}{D(r)}.
\]
Writing \(x=r+r^{-1}-2\) converts this expression into (1).

For \(r>0\), \(x\ge0\). Every coefficient of \(Q\) is positive, so its denominator is strictly positive. All numerator factors in (1), except \((r-r^{-1})^3\), are strictly positive. This proves the asserted sign for every \(r>0\), and completes the theorem. \(\square\)

**PROVED — The schedules agree on all cyclic two-point correlations.** Encode \(+\) by \(1\) and \(-\) by \(-1\), obtaining a sequence \(a_t\). Define
\[
C_k(w)=\frac1L\sum_{t=0}^{L-1}a_ta_{t+k}.
\]
Reversal changes \(C_k\) into \(C_{-k}\), and changing the summation index shows \(C_{-k}=C_k\). Thus every word and its reversal have identical cyclic autocorrelations.

For this particular pair, both schedules also have:

- three occurrences of each environment;
- four cyclic switches;
- \(+\)-run lengths \(\{1,2\}\);
- \(-\)-run lengths \(\{1,2\}\).

Equation (1) therefore shows that these environmental summaries, even together with every cyclic two-point correlation, do not determine the phase-averaged fixation probability.

**COMPUTED — Independent verification.** Two implementations were written from different descriptions of the process:

- `periodic_moran.py` uses the affine transfer matrices and exact `Fraction` arithmetic.
- `verify_individuals.py` enumerates labelled population configurations. It constructs transitions directly by considering every ordered parent/replacement pair, then solves the full phase/configuration hitting equations by exact rational Gaussian elimination. It does not import the transfer-matrix implementation.

At \(N=3,r=2\), both implementations agreed for every balanced word in the following ranges:

| Schedule length | Words checked, including rotations | Rotation classes |
|---:|---:|---:|
| 2 | 2 | 1 |
| 4 | 6 | 2 |
| 6 | 20 | 4 |
| 8 | 70 | 10 |
| **Total** | **98** | **17** |

The independent labelled-chain implementation also checked equation (1) exactly at
\[
r\in
\left\{
\tfrac13,\tfrac12,\tfrac23,1,\tfrac32,2,3,5
\right\}.
\]
At those same eight values, both orientations gave \(F_{2,r}=1/2\), as predicted by (3).

`symbolic_reversal.py` derived the factored expression. `check_certificate.py` verified identities (8)–(9), the two fractions in (2), and positivity of all seven coefficients of \(Q\). The certificate checker passed with SymPy 1.14.0.

All computational programs were run sequentially, without `nice`. The largest measured peak resident memory was **58,081,280 bytes**, below 4 GB.

**COMPUTED — Search record and access limitations.** Searches were conducted on **2026-12-26 JST**; the final verification timestamp read from the system clock was **2026-12-26 10:15:34 JST**. Targeted searches included:

```text
Moran periodic environment sequence order fixation probability switching frequency schedule
Moran process fixation "temporal correlations" periodic sequence ordering
"Moran" "time reversal" "periodic" fixation
"fixation probability" "time-reversed" environment
"Moran" "reversed" "environment" "periodic"
"Moran" "period six" environment
site:arxiv.org Moran "time reversal" environment
site:oeis.org Moran balanced binary necklaces reversal
site:github.com/the-omega-institute/trureturing "fixation"
site:github.com/lefttosolve2/open-math-agents/pull "Moran"
site:github.com/lefttosolve-bio/left-to-solve-biology/pull "Moran"
```

The repository-specific web searches returned no relevant indexed result. They were not exhaustive repository or pull-request audits. OEIS results supplied standard necklace context, including the reference to balanced binary necklaces in [A385666](https://oeis.org/A385666/internal), rather than a fixation result.

A direct PMC article opening encountered a browser challenge, and a direct opening of OEIS A003239 failed in the web tool. Neither failed access was treated as evidence of absence. An optional attempt to impose an OS address-space cap returned `ValueError` and was not retried; resident-memory measurements are reported above.

**CONJECTURED — None required.** The selected minimum-size and minimum-period question is closed in the stated event-clock model. No claim of novelty, empirical biological validation, or extension to other replacement rules is made.