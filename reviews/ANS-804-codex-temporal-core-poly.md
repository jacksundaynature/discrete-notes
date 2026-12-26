# ANS-804: temporal Core — counterexamples, partial results, and the remaining search problem

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is the source of Section 4.1 of version 2 of [AMR-2026-099](../papers/temporal-voting-core/paper.md). The programs of its author are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `899b7839760a3ec6e50a87c39dbaff5a890527e39eedfb51dbd3e355fc884b64`.

**Status: unresolved.** I did not obtain a polynomial-time algorithm for general temporal Core or Teh’s condition (2), nor a hardness result for finding an outcome satisfying either requirement.

The substantive results are:

- **PROVED:** Teh’s modified PAV score can have a single-round local maximum that violates even wCore. An explicit example has **1,361 voters, 80 rounds, and two candidates**.
- **PROVED:** The same rule can stop at an outcome violating condition (2). An explicit example has **1,560 voters, 31 rounds, and two candidates**.
- **PROVED:** Neither decreasing the perturbation to another fixed inverse power of the number of rounds nor imposing an inverse-polynomial PAV improvement threshold repairs these approaches.
- **PROVED:** Core and condition (2) are incomparable. Condition (2) can hold at a Pareto-efficient outcome violating Core.
- **COMPUTED:** Exact verification confirms the examples and their single-round score changes. The random searches did not expose these failures.

**No novelty is claimed.**

## 1. Definitions

Write \(V_{r,c}\) for the supporters of candidate \(c\) in round \(r\), and \(u_i=\operatorname{sat}_i(o)\).

Under [Definition 6.1 of Phillips–Elkind–Teh–Wąs](https://arxiv.org/html/2505.22513v1), a Core violation consists of nonempty \(S\subseteq N\) and \(T\subseteq[\ell]\) such that, putting
\[
k=\left\lfloor\frac{|T||S|}{n}\right\rfloor,
\]
**every** \(k\)-element subset \(R\subseteq T\) admits choices \(x_R\) satisfying
\[
\operatorname{sat}_i(x_R)\ge u_i+1\qquad(i\in S).
\]
For wCore, take \(T=[\ell]\).

Define
\[
h_r(S)=\max_c|S\cap V_{r,c}|,\qquad
H(S)=\sum_r h_r(S).
\]
[Teh’s condition (2)](https://arxiv.org/html/2609.35826) requires
\[
\max_{i\in S}u_i\ge \left\lfloor\frac{H(S)}n\right\rfloor
\qquad(\varnothing\ne S\subseteq N).
\tag{C2}
\]
Equivalently, for
\[
U_\beta=\{i:u_i<\beta\},
\]
it requires \(H(U_\beta)<n\beta\) for every \(\beta\in[\ell]\).

The score examined below is Teh’s
\[
\Phi(o)=\sum_i H_{u_i},\qquad
\Psi(o)=\Phi(o)-\delta\min_i u_i,\qquad
\delta=\frac1{4\ell^3}.
\]
His algorithm accepts a single-round improvement exceeding
\(\varepsilon=1/(8\ell^4)\). Its established guarantee is FJR+; polynomial computation of (C2) is left open in Section 5.3. The counterexamples below do not contradict that guarantee.

## 2. Initial checks of simpler rules

### 2.1 Roundwise approval maximization fails

**PROVED.** Take three voters and three identical rounds, with
\[
V_a=\{1,2\},\qquad V_b=\{3\}.
\]
Approval maximization chooses \(a\) throughout, giving \((3,3,0)\).

For \(S=\{3\}\), \(T=[3]\), the quota is one round. Every singleton \(R\) permits choosing \(b\), so the outcome violates Core. There is no approval-score tie.

It also violates (C2): \(U_1=\{3\}\) and \(H(U_1)=3=n\).

### 2.2 Equal shares fails, already with static approvals

The following is the published profile from Example 4.4 and Proposition B.5 of [Brill–Gölz–Peters–Schmidt-Kraepelin–Wilker](https://dominik-peters.de/publications/party-approval-journal.pdf), repeated in all sixteen rounds:

| Number of voters | Approved candidates |
|---:|---|
| 4 | \(p_0,p_1\) |
| 3 | \(p_1,p_2\) |
| 1 | \(p_2\) |
| 4 | \(p_0,p_3\) |
| 3 | \(p_3,p_4\) |
| 1 | \(p_4\) |

**COMPUTED:** With unit candidate costs and initial voter budgets one, exact MES returns seat counts
\[
(8,0,4,0,4).
\]

**PROVED blocking certificate:** The fourteen voters approving two candidates have satisfactions \(8,4,8,4\), by ballot type. On any fourteen rounds, choosing four copies of \(p_0\), five of \(p_1\), and five of \(p_3\) gives them \(9,5,9,5\). Thus MES violates temporal Core.

The same specified deviation did **not** block the sequential Phragmén or sequential PAV outputs computed on this profile. That is only a check of this deviation, not a general guarantee.

## 3. A construction for controlling tiny PAV improvements

This construction supplies the principal counterexample and two asymptotic obstructions.

Use candidates \(a,b\), an even number \(\ell\ge24\) of rounds indexed modulo \(\ell\), and
\[
D=0,\qquad P=\ell/2-1,\qquad Q=\ell/2.
\]

For a voter, let \(A\) and \(B\) be the rounds approving \(a\) and \(b\), respectively. All ballots constructed below have
\[
A\cap B=\varnothing,\qquad |B|=|A|+1.
\tag{1}
\]

### 3.1 Distinguished voter and base class

Add one voter with
\[
A=\{D\},\qquad B=\{P,Q\}.
\]

Add \(\ell\) base voters, indexed by \(j\), initially with
\[
A_j=\{j,j+1,j+2,j+3\},\qquad
B_j=\{j+4,\ldots,j+8\}.
\]
Exactly four base voters approve \(a\) in \(D\). Move that approval to \(P\) for two of them and to \(Q\) for the other two.

These edits preserve (1). The destination rounds were unapproved by those voters.

### 3.2 Signed classes

For each integer \(u\ge5\) with a nonzero signed integer coefficient \(\kappa_u\), add \(|\kappa_u|\) copies of each cyclic ballot
\[
A_j=\{j,\ldots,j+u-1\},\qquad
B_j=\{j+u,\ldots,j+2u\}.
\]

Make these edits to \(A\), leaving \(B\) unchanged:

- If \(\kappa_u>0\), move the approval at \(P\) to \(D\) in every copy of the ballot starting at \(P-u+1\); do the corresponding move from \(Q\) in the ballot starting at \(Q-u+1\).
- If \(\kappa_u<0\), move the approval at \(D\) to \(P\) in every copy of the ballot starting at \(1-u\); move it to \(Q\) in every copy starting at \(2-u\).

The edits are valid provided
\[
u\le\ell/2-2\quad(\kappa_u>0),\qquad
u\le\ell/2-3\quad(\kappa_u<0).
\tag{2}
\]
They preserve each voter’s satisfaction under the all-\(a\) outcome and preserve (1).

The number of voters is
\[
n=1+\ell\left(1+\sum_u|\kappa_u|\right).
\tag{3}
\]

### 3.3 Score calculation

**PROVED.** Put
\[
z=\sum_u\frac{\kappa_u}{u}.
\]
At the all-\(a\) outcome, the PAV changes from switching one round to \(b\) are
\[
\Delta_D\Phi=-2z,\qquad
\Delta_P\Phi=\Delta_Q\Phi=z,\qquad
\Delta_r\Phi=0\quad(r\notin\{D,P,Q\}).
\tag{4}
\]

To see this, before the signed edits each cyclic class contributes equal removal loss and addition gain in every round:
\[
\frac{u|\kappa_u|}{u}
=
\frac{(u+1)|\kappa_u|}{u+1}
=
|\kappa_u|.
\]
Its edits change current \(a\)-support counts by \(2\kappa_u\) in \(D\) and by \(-\kappa_u\) in \(P,Q\), giving (4). The base edits exactly cancel the distinguished voter’s unperturbed changes.

The minimum satisfaction is initially one. Its changes are
\[
\Delta_D\min u=-1,\qquad
\Delta_P\min u=\Delta_Q\min u=1,
\]
and zero elsewhere. All other voters initially have satisfaction at least four.

Consequently,
\[
\Delta_D\Psi=\delta-2z,\qquad
\Delta_P\Psi=\Delta_Q\Psi=z-\delta,
\tag{5}
\]
with zero change elsewhere.

Finally, by (1), switching **all** rounds to \(b\) increases **every voter’s satisfaction by one**. Therefore the all-\(a\) outcome violates wCore, witnessed by \(S=N,T=[\ell]\).

## 4. Teh’s modified local search can violate Core

**PROVED.** Instantiate the construction with
\[
\ell=80,\qquad
(\kappa_{34},\kappa_{35},\kappa_{36},\kappa_{37},\kappa_{38})
=(1,-4,6,-4,1).
\]
Conditions (2) hold, and (3) gives \(n=1361\).

Here
\[
z=
\frac1{34}-\frac4{35}+\frac6{36}-\frac4{37}+\frac1{38}
=\frac1{2509710},
\]
whereas
\[
\delta=\frac1{2048000}.
\]
Thus
\[
z<\delta<2z.
\]

The complete neighborhood is:

| Round | \(\Delta\Phi\) | Change in minimum | \(\Delta\Psi\) |
|---|---:|---:|---:|
| \(D=0\) | \(-2z\) | \(-1\) | \(\delta-2z<0\) |
| \(P=39,Q=40\) | \(z\) | \(+1\) | \(z-\delta<0\) |
| Other 77 rounds | \(0\) | \(0\) | \(0\) |

There is **no positive single-round improvement of \(\Psi\)**. Nevertheless, all-\(b\) strictly improves every voter. Hence:

> A single-round local maximum of Teh’s modified score need not provide Core or wCore. This remains false even when arbitrarily small positive improvements are accepted.

With \(a\) first in the candidate order, initialization at all-\(a\) returns this outcome immediately.

**COMPUTED.** The satisfaction distribution is
\[
1^1,\quad4^{80},\quad34^{80},\quad35^{320},
\quad36^{480},\quad37^{320},\quad38^{80}.
\]
Direct recomputation of the full harmonic score confirmed all eighty changes. Their nonzero modified-score changes are
\[
\Delta_D\Psi=-\frac{158629}{513988608000},\qquad
\Delta_P\Psi=\Delta_Q\Psi
=-\frac{46171}{513988608000}.
\]
The outcome passes the exact FJR+ and (C2) threshold checks.

It also defeats ordinary \(\varepsilon\)-lsPAV with \(\varepsilon=1/(2\ell^2)\), since its only positive PAV improvements equal \(z<1/12800\).

## 5. Two general obstructions to the potential approach

### 5.1 An inverse-polynomial PAV threshold cannot suffice

**PROVED.** For integers \(a\ge1,h\ge0\),
\[
\sum_{j=0}^{h}\frac{(-1)^j\binom hj}{a+j}
=
\frac{h!}{a(a+1)\cdots(a+h)}.
\tag{6}
\]
Expand \((1-x)^h\) in
\(\int_0^1x^{a-1}(1-x)^h\,dx\).

In the construction above, choose, for sufficiently large even \(\ell\),
\[
a=\lfloor\ell/3\rfloor,\qquad
h=\lceil\log_2\ell\rceil,\qquad
\kappa_{a+j}=(-1)^j\binom hj.
\]
Then
\[
n=1+\ell(1+2^h)=\Theta(\ell^2),
\]
and the only positive PAV improvements are
\[
z=\frac{h!}{a(a+1)\cdots(a+h)}.
\]
Since
\[
z\le \frac1a\left(\frac ha\right)^h,
\]
\(z\) is smaller than every fixed inverse polynomial in the explicit input size, for sufficiently large \(\ell\).

Yet the all-\(a\) outcome violates wCore.

Thus there is no universal inverse-polynomial lower bound on an available positive single-round PAV improvement at a Core-violating outcome. Merely adding PAV-neutral moves that lower the minimum does not repair this example: its minimum-lowering move has negative PAV change.

This proves failure of the stopping criterion, **not** a superpolynomial lower bound on all algorithms or on all exact-PAV improvement paths.

### 5.2 Making the minimum perturbation smaller does not repair it

**PROVED.** Fix \(C>0\) and an integer \(p\ge1\), and use
\[
\delta(\ell)=C\ell^{-p}.
\]
For sufficiently large even \(\ell\), take \(h=p\), \(a=\lfloor\ell/3\rfloor\), and let \(z_0\) be the right side of (6). Then \(z_0=\Theta(\ell^{-p-1})\).

Set
\[
c=\left\lfloor\frac{\delta}{2z_0}\right\rfloor+1,\qquad
\kappa_{a+j}=c(-1)^j\binom pj.
\]
For sufficiently large \(\ell\),
\[
\delta/2<z=cz_0<\delta.
\]
Equations (4)–(5) again give a local maximum of \(\Phi-\delta\min u\) violating wCore. Moreover, \(c=O(\ell)\), so the construction has \(O(\ell^2)\) voters for fixed \(p,C\).

Therefore **no fixed inverse-power choice of this minimum-satisfaction perturbation provides a general Core guarantee through single-round local optimality**.

This does not exclude other perturbations, other neighborhoods, or other algorithms.

## 6. A modified-score stopping point that violates condition (2)

The preceding example passes (C2). The following different construction defeats that target.

### 6.1 Election

Use \(\ell=31\), candidates \(a,b\), four special rounds \(0,1,2,3\), and twenty-seven ordinary rounds.

There are \(104\) voters \(U\), partitioned into four groups of \(26\). A voter in group \(g\) approves:

- \(a\) only in special round \(g\);
- \(b\) in every round except \(g\).

Add these five classes of outside voters. They never approve \(b\).

| Current satisfaction \(u\) | Number \(B\) | \(a\)-supporters in each special round | \(a\)-supporters in each ordinary round |
|---:|---:|---:|---:|
| 24 | 112 | 51 | 92 |
| 25 | 560 | 17 | 516 |
| 26 | 224 | 214 | 184 |
| 27 | 448 | 0 | 448 |
| 28 | 112 | 55 | 108 |

These counts define actual ballots as follows. Within a class of \(B\) voters, traverse its voter indices cyclically. For each successive round, give \(a\)-approval to the next indicated number of voters. Every column count is at most \(B\), and its sum over all rounds is \(Bu\); consequently each voter approves \(a\) in exactly \(u\) rounds.

The total electorate is \(n=1560\).

### 6.2 Local maximality and failure of (C2)

**PROVED.** At all-\(a\), voters in \(U\) have satisfaction one. Put
\[
z=\frac1{24}-\frac4{25}+\frac6{26}-\frac4{27}+\frac1{28}
=\frac1{491400}.
\]
Direct summation gives
\[
\Delta\Phi=
\begin{cases}
-27z,&\text{special round},\\
4z,&\text{ordinary round}.
\end{cases}
\]
The minimum changes by \(-1\) and \(+1\), respectively. Since
\[
4z<\delta=\frac1{119164}<27z,
\]
every single-round change strictly decreases \(\Psi\):
\[
\Delta\Psi=
\begin{cases}
-\dfrac{25241}{542196200},&\text{special},\\[4pt]
-\dfrac{1843}{7319648700},&\text{ordinary}.
\end{cases}
\]

However, \(U_2=U\), and
\[
h_r(U)=
\begin{cases}
78,&\text{special},\\
104,&\text{ordinary}.
\end{cases}
\]
Therefore
\[
H(U_2)=4\cdot78+27\cdot104=3120=2n,
\]
violating (C2).

**COMPUTED.** Exact score recomputation confirms all thirty-one changes. The outcome passes FJR+; its equality case has a proper group and unequal positive agreement counts.

### 6.3 This outcome nevertheless provides Core

**PROVED.** An outside voter already attains her maximum possible satisfaction: she approves only \(a\), which is selected everywhere. A blocking coalition must therefore lie in \(U\).

For \(S\subseteq U\), its quota is at most
\[
\left\lfloor31\cdot104/1560\right\rfloor=2.
\]
Quota zero or one cannot strictly improve voters currently at satisfaction one.

If the quota is two, then
\[
|S|\ge\left\lceil3120/31\right\rceil=101,\qquad |T|\ge30.
\]
Such \(T\) contains a special round. Choose a two-round \(R\subseteq T\) containing one. In that special round, neither candidate is approved by all of \(S\): their support within \(U\) is only \(26\) or \(78\). Thus some coalition member cannot receive two approvals on \(R\).

This excludes every Core violation.

## 7. Condition (2) does not imply Core, even with Pareto efficiency

**PROVED.** Consider four voters and six rounds:

| Rounds | Supporters of \(a\) | Supporters of \(b\) |
|---|---|---|
| 1 | \(\{1,3,4\}\) | \(\{2\}\) |
| 2, 3 | \(\{2,3,4\}\) | \(\{1,2\}\) |
| 4, 5, 6 | \(\{3,4\}\) | \(\{1,2\}\) |

All-\(a\) gives
\[
u=(1,2,6,6).
\]

It satisfies (C2):

- \(U_1=\varnothing\).
- \(U_2=\{1\}\), with \(H(U_2)=6<8\).
- For \(3\le\beta\le6\), \(U_\beta=\{1,2\}\), with \(H(U_\beta)=11<4\beta\).

It is Pareto efficient, because preserving voter 3’s satisfaction six forces choosing \(a\) in every round.

Nevertheless, \(S=\{1,2\}\), \(T=[6]\) blocks it. The quota is three. On **every** three-round subset, choosing \(b\) gives voter 2 three approvals and voter 1 at least two, strictly exceeding their current satisfactions.

Together with Section 6.3, this establishes incomparability:
\[
\mathrm{Core}\not\Rightarrow\mathrm{(C2)},\qquad
\mathrm{(C2)}\not\Rightarrow\mathrm{Core}.
\]

It also rules out obtaining Core merely by computing (C2), or FJR+, and then taking a Pareto improvement.

## 8. Algorithmic and complexity partial results

### 8.1 A polynomial-bit local-search formulation

**PROVED, using the supplied sufficient-local-optimality theorem.** Let
\[
L=\operatorname{lcm}(1,\ldots,\ell),\qquad
F(o)=(\ell+1)L\Phi(o)+\ell-\min_i u_i.
\]
This is a nonnegative integer with polynomially many bits.

Its improvement order is exactly lexicographic improvement of
\((\Phi,-\min u)\): distinct PAV scores differ by at least \(1/L\), while the secondary term ranges over only \(\ell+1\) integers.

A single-round local optimum of \(F\) therefore satisfies the sufficient conditions in the supplied draft, Sections 2–4, and Teh’s Proposition 5.4. It provides Core and satisfies (C2).

Initialization, evaluation, and scanning the \(\ell(|C|-1)\) neighbors are polynomial-time operations. Consequently, both requested search tasks admit a polynomial-time search reduction to a **PLS local-search problem**.

This gives an upper-bound formulation, not a polynomial convergence bound or PLS-hardness.

### 8.2 Polynomial time for fixed numbers of voters

**PROVED.** Dynamic programming over attainable satisfaction vectors suffices.

After each round, retain every attainable vector in \(\{0,\ldots,\ell\}^n\), with a predecessor. At the end, maximize \((\Phi,-\min u)\) and reconstruct an outcome.

A straightforward bound is
\[
O\!\left(\ell |C|\,n(\ell+1)^n\right)
\]
arithmetic operations. Thus both targets are computable in polynomial time for fixed \(n\). This is not polynomial when \(n\) varies.

### 8.3 A useful case for approximate local PAV

**PROVED.** Suppose every single-round PAV improvement is at most
\(\eta<1/\ell\), and some voter has satisfaction zero. Then the outcome provides Core.

Indeed, write
\[
q_r=\sum_{i:o_r\in a_{i,r}}\frac1{u_i}.
\]
The zero-satisfaction voter gives \(\sum_rq_r\le n-1\). For a supposed blocking pair with \(s=|S|,t=|T|,k=\lfloor ts/n\rfloor\ge1\), the usual replacement calculation and averaging imply
\[
s\le\frac{k}{t}(n-1)+k\eta
\le\frac{s}{n}(n-1)+\frac{\ell s}{n}\eta<s,
\]
a contradiction.

Thus an outcome returned by ordinary \(\varepsilon\)-lsPAV with \(\varepsilon=1/(2\ell^2)\) is already Core whenever it leaves some voter unsatisfied. The counterexamples above deliberately have positive minimum satisfaction.

### 8.4 A violation-driven oracle can itself be hard

**PROVED.** Finding a strict improvement for a **specified coalition on a specified set of rounds** is NP-complete.

Reduce SAT: rounds are variables; candidates \(a,b\) represent their truth values. Each clause is a voter, approving the choices satisfying one of its literals. Add a candidate \(d\) approved by nobody, and take all-\(d\) as the current outcome.

On the full set of rounds, giving every clause-voter satisfaction at least one is exactly finding a satisfying assignment. Choices of \(d\) can be completed arbitrarily without losing already satisfied clauses.

The obvious fractional round-choice LP also has an integrality gap. For the four clauses
\[
x\lor y,\quad x\lor\neg y,\quad
\neg x\lor y,\quad\neg x\lor\neg y,
\]
half of each truth value in each round gives every voter fractional satisfaction one, but no integral assignment does.

These are obstructions to a proposed oracle or LP formulation. **They are not hardness results for finding a Core outcome.**

### 8.5 What remains unsupported

- Bounding consecutive PAV-neutral minimum-lowering moves by \(\ell\) is valid, but does not bound the number of intervening positive PAV moves.
- A perturbation with polynomial encoding length need not have polynomially many values or a useful minimum improvement.
- Unconstrained committee algorithms on candidate-round pairs do not enforce one choice per round.
- Static approvals are a genuinely easier domain: polynomial-time Core computation is already known there. The same literature proves Core verification coNP-complete, illustrating why verification hardness does not establish search hardness. See [Theorems 5.2–5.3 of Brill et al.](https://dominik-peters.de/publications/party-approval-journal.pdf).
- The [Kraiczy–Elkind local-PAV lower bound](https://arxiv.org/abs/2408.02300) concerns a specified replacement policy. It does not establish hardness of either requested search task.

## 9. Exact computations and reproducibility

All programs and result files were left in the designated working folder. No answer document was written.

| Program | Purpose |
|---|---|
| `exact_search.py` | Independent Core checker, literal cross-checker, and small rule search |
| `extended_search.py` | Replay of the larger seeded search, with a 210-second cutoff |
| `static_rules.py` | Exact MES, sequential Phragmén, and sequential PAV calculations |
| `perturbation_trap.py` | Construct and certify the 1,361-voter Core counterexample |
| `condition2_trap.py` | Construct and certify the 1,560-voter (C2) counterexample |
| `general_template.py` | Check additional members of the cyclic family |
| `verify_artifacts.py` | Recompute full harmonic scores and threshold conditions directly |

### COMPUTED search ranges

1. **Seed 804: 1,200 elections**, with \(2\le n\le6\), \(2\le\ell\le5\), and \(2\le|C|\le3\). Five rules were examined. The two Core checkers agreed on 106 outcome checks. Approval maximization failed; no sampled Core failure was found for the other four rules.

2. **Seed 80401: 17,881 elections**, with \(3\le n\le12\), \(3\le\ell\le10\), and \(2\le|C|\le4\). Sequential PAV and modified local PAV were checked for (C2) throughout. There were **8,792 Core outcome checks** on the subrange \(n\le8,\ell\le7,|C|\le3\). No failures were found. The run lasted approximately 210.005 seconds.

3. The explicit examples were checked with exact rational arithmetic. Fresh verification checked all 111 single-round changes, the relevant threshold conditions, three small controls, and 660 instances of identity (6). Peak resident memory for that verification was **23,314,432 bytes**.

4. Additional cyclic-family instances were checked at
\[
(\ell,n)=(32,161),(40,361),(64,1089),(64,4161).
\]

The large Core counterexample was certified by its explicit universal witness \(S=N,R=T=[\ell]\); its verification did not enumerate coalitions. The Core claim for the condition-(2) counterexample rests on the complete argument in Section 6.3.

The short certificate checks can be reproduced with:

```sh
python3 perturbation_trap.py
python3 condition2_trap.py
python3 general_template.py
python3 static_rules.py
python3 verify_artifacts.py
```

The small random search is `python3 exact_search.py`; the longer replay is `python3 extended_search.py`.

## 10. Literature scope and final assessment

The literature checks were conducted on **2026-12-26 JST**. I read the supplied draft, the relevant arXiv definitions and Teh’s computation and integer-boundary arguments, the cited apportionment results, and the local-PAV lower-bound statement. Web searches included “temporal voting core polynomial,” “sequential PAV core counterexample,” and “approval-based apportionment equal shares core.”

This was not a comprehensive citation, GitHub, OEIS, or Left to Solve audit. No novelty is asserted, and no conjecture of tractability or hardness is made.

The general search problem remains unresolved here. The proved negative results exclude ordinary inverse-polynomial-threshold single-round PAV and the scalar perturbation \(\Phi-\delta\min u\) as general solutions. A successful algorithm needs an additional mechanism; a hardness proof must constrain **every valid output**, rather than only a particular local-search rule.
