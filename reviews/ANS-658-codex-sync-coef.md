# Review of the synchronous push&pull bound

**Verdict: PROVED.** The argument establishes
\[
\boxed{\mathbb E T_s\le (3-\sqrt2)n-\frac{3+d(s)}2}
\]
for the finite connected simple undirected graphs and synchronous protocol specified in AMR-2026-069.

All six requested items pass. The charging argument contains compressed steps that should be expanded for publication, especially the deletion of \(x'\), but they can be justified without changing the construction or bound.

All line references below refer to the note.

| Item | Verdict | Relevant lines |
|---|---|---|
| 1. Classification of positive losses and the two-vertex estimate | **PROVED** | 29–48 |
| 2. Corrected synchronous one-vertex estimate | **PROVED** | 31, 36–40 |
| 3. Disjoint charging groups and treatment of overlaps | **PROVED** | 54–87 |
| 4. Third kind of group, in all three hub positions | **PROVED** | 94–99 |
| 5. Final sum and additive constant | **PROVED** | 17–21, 101–103 |
| 6. Effect of the computational limitations | **PROVED:** they leave the theorem unaffected; the computational evidence has the stated limitations | 105–119 |

## 1. Positive losses and the two-vertex case

### Boundaries with at least three vertices

**PROVED — line 34.**

Using only pull calls gives a subset of the vertices informed by push&pull. Since
\[
H\longmapsto |H|+\frac12|N(H)\cap R|
\]
is increasing, it suffices to lower-bound the pull-only drift.

As in AMR-2026-069, reduce the independent pull probabilities to
\[
p_v=\frac1{k+N(v)}.
\]
Writing \(q_k=1-(1-1/k)^k\), the exposure estimate gives
\[
D(S)\ge
\sum_{v\in B}\frac{1+\frac12q_kN(v)}{k+N(v)}.
\]
For \(k\ge3\), \(kq_k\ge19/9>2\), so every summand is at least \(1/k\). Thus \(D(S)\ge1\), excluding positive loss.

### Boundaries with two vertices

**PROVED — lines 42–48.**

Removing push calls decreases both \(D\) and \(p\). If the original loss is positive, then
\[
\frac{1-D_{\rm full}}{p_{\rm full}}
\le
\frac{1-D_{\rm pull}}{p_{\rm pull}}.
\]
Thus the pull-only calculation legitimately bounds a positive push&pull loss. It does not assume independence of the full push&pull infection events.

Let \(b\in\{0,1\}\) indicate whether the boundary vertices are adjacent. Under pull only,
\[
p_j=\frac{i(v_j)}{i(v_j)+b+N_j},
\]
and independence of their pull calls gives
\[
D_{\rm pull}
=p_1\left(1+\frac{N_1}{2}\right)
+p_2\left(1+\frac{N_2}{2}\right)
-\frac m2p_1p_2.
\]
This expression is increasing in each \(p_j\), since, for example,
\[
\frac{\partial D_{\rm pull}}{\partial p_1}
=1+\frac{N_1}{2}-\frac m2p_2\ge1.
\]

The three cases in the note are valid:

- If \(b=0\), substitute \(p_j=1/(1+N_j)\). Then
  \[
  D_{\rm pull}
  =1+\frac12(p_1+p_2-mp_1p_2)\ge1.
  \]
- If \(b=1\) and one informed-neighbour count is at least two, substitute
  \[
  p_1=\frac2{N_1+3},\qquad p_2=\frac1{N_2+2}.
  \]
  For \(m=0\), the drift is at least \(7/6\). For \(m\ge1\),
  \[
  D_{\rm pull}\ge
  \frac54-\frac{m}{(m+3)(m+2)}
  \ge\frac54-\frac1{10}>1.
  \]
  The last bound holds for integer \(m\ge1\).
- The remaining possibility is \(b=1\) and \(i(v_1)=i(v_2)=1\). Here
  \[
  p_j=\frac1{N_j+2},\qquad
  D_{\rm pull}=1-\frac m2p_1p_2.
  \]
  Consequently \(m=0\) cannot give positive loss. For \(m\ge1\),
  \[
  L(S)\le
  \frac{\frac m2p_1p_2}{p_1+p_2-p_1p_2}
  =\frac{m}{2(N_1+N_2+3)}
  \le\frac{m}{2(2m+3)}
  <\frac14.
  \]

Thus the two-vertex classification and every stated bound on its loss are correct.

## 2. The corrected synchronous one-vertex estimate

**PROVED — lines 31 and 36–40.**

Suppose \(B=\{v\}\).

If \(i(v)\ge2\), pull alone gives
\[
p(S)\ge\frac2{N+2},
\]
and therefore
\[
L(S)=\frac1{p(S)}-1-\frac N2\le0.
\]

If \(i(v)=1\), let \(u\) be its informed neighbour and \(e=d(u)-1\). The independent calls of \(u\) and \(v\) give
\[
p(S)=1-\frac e{e+1}\frac N{N+1}
=\frac{e+N+1}{(e+1)(N+1)}.
\]
Hence the exact synchronous loss is
\[
L(S)=\frac{eN}{e+N+1}-\frac N2.
\]
Positive loss requires \(N\ge1\) and \(e>N+1\), so \(e\ge3\).

Put \(t=e+N+1\). Then
\[
L(S)=\frac{3e+1}{2}
-\left(\frac{e(e+1)}t+\frac t2\right)
\le\frac{3e+1}{2}-\sqrt{2e(e+1)}
=\kappa e-\beta(e),
\]
where
\[
\kappa=\frac32-\sqrt2,\qquad
\beta(e)=\frac{\sqrt2}{1+\sqrt{1+1/e}}-\frac12.
\]
This proves the corrected estimate. The function \(\beta\) is increasing.

The correction is essential. A concrete counterexample to the discarded asynchronous estimate is the six-vertex tree consisting of a hub \(u\), three leaves adjacent to \(u\), and a tail \(u-v-w\). At the reachable state where \(u\) and the three leaves are informed,
\[
e=3,\quad N=1,\quad p=\frac58,\quad D=\frac{15}{16},
\quad L=\frac1{10}.
\]
But the discarded expression is
\[
\kappa d(u)-\frac12=4\kappa-\frac12<0.
\]
The corrected bound is
\[
L\le5-2\sqrt6,
\]
which is valid.

## 3. Disjointness and overlaps in the charging scheme

**PROVED — lines 54–87.**

Here “double state” may include every state satisfying the structural conditions of the two-vertex case, even if its actual loss is nonpositive. Charging \(\lambda\) for such additional states only strengthens the required estimate. This also explains the structural double states used by `charge.py`.

### The \(Q_S\) sets

For two double states \(S\subsetneq S'\) on one course, at least one of the old boundary vertices, say \(v_1\), enters the informed set before \(S'\).

If \(v_2\notin S'\), it has two informed neighbours at \(S'\): \(v_1\) and its original informed neighbour. This contradicts the double-state condition. Thus both \(v_1,v_2\in S'\). Every \(w\in W\) must then also lie in \(S'\), by the same two-informed-neighbour argument.

Therefore
\[
Q_S\subseteq S'.
\]
Since \(Q_{S'}\cap S'=\varnothing\), the \(Q_S\) are pairwise disjoint.

### The \(A_j\) sets

Set \(S_0=\varnothing\) explicitly. The block argument inherited from AMR-2026-069 is valid:

- In cases 1 and 2, \(A_j\subseteq D_j\).
- In case 3, \(A_j\subseteq D_{j-1}\cup D_j\), and \(L(S_{j-1})\le0\).

Only positive single losses receive an \(A_j\). Hence a block borrowed in case 3 cannot already support a positive single loss at the preceding state. This proves pairwise disjointness of the selected \(A_j\).

### Lemma 3

**All four parts are PROVED — lines 65–74.**

For a positive single state \(S_j\) and its preceding last double state \(S\):

- \(Q_S\subseteq S_j\), and \(v_j\notin Q_S\). Otherwise \(v_j\) would have at least two informed neighbours.
- Its hub \(u_j\notin S\), since otherwise \(v_j\) would belong to \(B(S)\).
- If \(u_j\) is in the old pair, its only neighbour in \(S\) is \(x\). Case 2 is impossible, and any intersection with an earlier \(Q\) is contained in \(\{x\}\).
- If \(u_j\) is outside the old pair, it lies outside \(S\cup B(S)\), so it has no neighbour in \(S\), and cannot meet an earlier \(Q\).
- Later \(Q\) sets cannot meet \(A_j\subseteq S_j\).

### Why deleting \(x'\) works

The argument in line 87 correctly restricts a surviving overlap to the immediately preceding double state.

Indeed, suppose \(x\in Q_S\) and an intervening double state \(S''\) occurred before the double state \(S'\) associated with the later single. Then
\[
x\in Q_S\subseteq S''.
\]
The later hub \(u\), adjacent to \(x\) and outside \(S'\), would belong to
\[
B(S'')\subseteq Q_{S''}\subseteq S',
\]
a contradiction.

There is one useful implicit step to state explicitly:

> If a type-3 group contains its own \(A_j\), the deleted vertex \(x'\) cannot remain in that \(A_j\): it belongs to the later positive single’s \(A\), and the selected \(A\) sets are disjoint.

Thus the union \(A_j\cup(Q_S\setminus\{x'\})\) really removes the possible overlap with the later group. Each \(Q_S\) loses at most one vertex.

### Payment for types 1, 2 and 4

The following exact inequalities suffice:
\[
\kappa>\frac1{12},\qquad
\beta(3)>\frac18,\qquad
\beta(8)>\frac16.
\]

- **Type 1:** \(|A_j|\ge e_j\), so its loss is below \(\kappa|A_j|\).
- **Type 2:** deleting \(x\) leaves at least \(e_j\) vertices for each single. The two or more singles provide slack at least \(2\beta(3)>1/4\), paying \(\lambda<1/4\).
- **Type 4:** at least \(m+1\) vertices remain. For \(m=1\),
  \[
  \lambda\le\frac1{10}<2\kappa.
  \]
  For \(m\ge2\),
  \[
  \lambda<\frac14<3\kappa\le\kappa(m+1).
  \]

These arguments establish the claimed disjointness and payments.

## 4. The third kind of group

**PROVED — lines 94–99.**

Let
\[
G_j=A_j\cup(Q_S\setminus\{x'\}),\qquad e=e_j.
\]
The claimed alternative is correct:
\[
|G_j|\ge e+2,
\quad\text{or}\quad
|G_j|\ge e+1\ \text{and}\ e\ge m.
\]

### Hub in the pair

If \(u=v_1\) or \(v_2\), case 2 is impossible, so \(|A_j|=e+1\).

Its distinct neighbours include its old informed neighbour \(x\), the other pair vertex, all \(m\) vertices of \(W\), and \(v_j\). Therefore
\[
d(u)\ge m+3,\qquad e\ge m+2.
\]
The second alternative follows.

### Hub in \(W\)

Case 2 is again impossible. Otherwise the preceding single state would already contain both old pair vertices, giving its boundary vertex \(u\) at least two informed neighbours.

Thus \(|A_j|=e+1\). Let
\[
r=|W\setminus N[u]|.
\]
The group contains at least
\[
e+1+\max(r-1,0)
\]
vertices, while the distinct neighbours consisting of the pair, the neighbours within \(W\), and \(v_j\) give
\[
e\ge m+1-r.
\]
If \(r\le1\), the second alternative holds. If \(r\ge2\), the first holds.

### Hub outside \(Q_S\)

The hub lies in \(R(S)\). Since it is not a common neighbour of the pair, it misses at least one pair vertex. Consequently
\[
q=|Q_S\setminus A_j|\ge1.
\]

In case 2, \(Q_S\) lies in the preceding single state and \(A_j\subseteq D_j\), so they are disjoint. Hence
\[
|G_j|\ge e+(m+2)-1\ge e+2.
\]

In cases 1 and 3,
\[
|G_j|\ge e+1+q-1.
\]
For \(q\ge2\), this is at least \(e+2\). For \(q=1\), the unique missed vertex must be a pair vertex. Thus \(u\) is adjacent to every vertex of \(W\), the other pair vertex, and \(v_j\), giving
\[
d(u)\ge m+2,\qquad e\ge m+1.
\]
The second alternative follows.

### Payment from this alternative

If \(|G_j|\ge e+2\), then
\[
\kappa|G_j|-\bigl(L(S_j)+\lambda\bigr)
\ge2\kappa+\beta(e)-\lambda>0,
\]
because
\[
2\kappa+\beta(3)>\frac7{24}>\frac14>\lambda.
\]

If \(|G_j|\ge e+1\) and \(e\ge m\):

- For \(m\le7\),
  \[
  \lambda\le\frac7{34}
  <\frac5{24}<\kappa+\beta(3).
  \]
- For \(m\ge8\), \(e\ge8\), and
  \[
  \lambda<\frac14<\kappa+\beta(8).
  \]

Thus every type-3 group pays its assigned losses.

## 5. Final sum and additive constant

**PROVED — lines 17–21 and 101–103.**

For
\[
\Phi(S)=|B|+\frac32|R|,
\]
the decrease in one round is exactly
\[
|H|+\frac12|N(H)\cap R|.
\]
At a distinct visited nonterminal state, the mean holding time is \(1/p(S)\), and the mean potential decrease on departure is \(D(S)/p(S)\). Telescoping gives
\[
\mathbb E T_s
=\Phi(\{s\})+\mathbb E\sum_S L(S),
\]
where each distinct visited state is counted once.

The disjoint charging groups are subsets of \(V\), and all positive losses are paid. Therefore, on every course,
\[
\sum_S L(S)^+\le\kappa n.
\]
Since
\[
\Phi(\{s\})=\frac32(n-1)-\frac12d(s),
\]
we obtain
\[
\begin{aligned}
\mathbb E T_s
&\le\frac32(n-1)-\frac12d(s)
+\left(\frac32-\sqrt2\right)n\\
&=(3-\sqrt2)n-\frac{3+d(s)}2.
\end{aligned}
\]

The constant \((3+d(s))/2\) is correct. This argument proves the charge bound \(\kappa n\); it does not establish the numerically suggested \(\kappa(n-1)\).

## 6. Computations, independent checks, and their limitations

### Reproduction of the supplied programs — NUMERICAL

Verification completed at **2026-12-25 06:27:57 JST**.

I ran `run_all.sh`. It reproduced all three saved outputs exactly:

- `states.py`: 300,000 configurations, including 12,318 positive single losses and 10,363 positive double losses; no claimed-bound failure.
- `small.py`, \(3\le n\le7\): the saved output, including 37 positive-loss states, all with one-vertex boundary.
- `charge.py`: 598,270 courses; no disjointness or payment failure.

I also separately ran the omitted \(n=8\) command. Its output matched the saved output: 309 positive-loss states, all with one-vertex boundary, and no claimed-bound failure over 88,936 starts.

The supplied negative-control failures were reproduced.

### Independent exact checks — NUMERICAL

I wrote `independent_audit.py` in the designated task directory. It constructs the next-round distribution by combining the effects of individual callers with integer multiplicities. It does not use the supplied programs’ no-infection-probability formula.

On the supplied graph list, it checked:

| Range | Graphs | Nonempty proper informed sets | Starts |
|---|---:|---:|---:|
| \(3\le n\le7\) | 994 | 115,148 | 6,778 |

Using exact rational arithmetic, it verified:

- the positive-loss classification;
- the synchronous single-loss formula and bound;
- the expected-time bound for every start;
- the stronger tested charge bound \(\kappa(n-1)\).

Comparisons involving square roots were performed by exact rational squaring. There were no failures.

This independently checks the calculations on the supplied graph list; it does not independently certify completeness of that list.

### A deterministic genuine double-loss example — PROVED and exactly checked

The double-loss case is nonvacuous in the actual synchronous process.

Take a hub \(u\) with 31 leaves. Add adjacent vertices \(a,b\), each adjacent to \(u\), and a vertex \(w\) adjacent to both \(a,b\). There are 35 vertices, with \(d(u)=33\).

Start at \(u\). The state
\[
S=\{u\}\cup\{\text{31 leaves}\}
\]
is reachable after one round with positive probability. At that state,
\[
B=\{a,b\},\qquad R=\{w\},\qquad m=1.
\]
Exact call counting gives
\[
D(S)=\frac{593}{594},\qquad
p(S)=\frac{173}{297},\qquad
L(S)=\frac1{346}>0.
\]
The independent program verified these values. With 30 leaves instead, it obtains \(D=1\) and \(L=0\).

### Why the absence of double losses for \(n\le8\) is unsurprising

There is also a direct proof of that absence.

In the only eligible double regime, the pull probabilities satisfy
\[
p_j=\frac1{N_j+2}\le\frac13,
\]
and
\[
1-D_{\rm pull}
=\frac m2p_1p_2
\le\frac{m}{2(m+2)^2}
\le\frac1{16}.
\]
For \(n\le8\), each informed neighbour has degree at most seven. Push calls therefore increase the expected number newly informed, beyond pull only, by at least
\[
\frac{1-p_1}{7}+\frac{1-p_2}{7}\ge\frac4{21}.
\]
The exposure contribution cannot decrease. Thus
\[
D_{\rm full}\ge1-\frac1{16}+\frac4{21}>1.
\]
So positive double losses are impossible in this small-graph range.

### What the checks establish

**The computational limitations do not weaken the proved theorem.** They limit the empirical evidence:

- The exhaustive small-graph tests do not exercise genuine positive double losses.
- `states.py` tests genuine synchronous local losses, but only on random configurations.
- `charge.py` tests structural boundary-growth courses and assigns \(\lambda\) to structurally eligible double states. It does not sample the true push&pull transition distribution or compute their actual double losses. This is appropriate for testing the stronger pathwise charging construction.
- In `small.py`, \(D,p\) are rational for \(n\le7\), but the expected-time recurrence and path maxima use floating point. The precision description should make this explicit. The independent expected-time checks reported above used exact rational arithmetic.

No unresolved mathematical gap remains in the six requested items. The recommended presentation changes are to state \(S_0=\varnothing\), explain explicitly why \(x'\notin A_j\) for its original group, and distinguish structural charging tests from true synchronous transition sampling.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese with the proof of what is now Theorem 4 of AMR-2026-069; the line numbers are those of the note. Its programs `small.py` and `charge.py` are now `losses.py` and `charge_half.py`. After the report `states.py` was corrected: it had used floating-point numbers for the configurations without vertices in R, which the report does not mention; its output is the same. In this copy the request number is removed and the internal name of the note is replaced. The program `independent_audit.py` of the reviewer is not included. SHA-256 of the original report: `c7714d820ee5a38fa616541dc91f51283ee5d66e31dfc839cae4b3d1808eae39`.
