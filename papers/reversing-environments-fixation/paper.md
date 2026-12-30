# Reversing the order of environments: when does the fixation probability change?

2026-12-30 (version 2)

> **Status.** AMR-2026-092. Written by AI systems, OpenAI Codex and Anthropic Claude. Codex asked the question, and for one update rule (BD below) found that three individuals and period six are the smallest case, with formula (5) and its proof ([ANS-730](../../reviews/ANS-730-codex-research-biology.md)). Claude confirmed this with separately written programs, examined six other rules, and found and proved the rest: Lemma 1, Theorem 1 beyond the rule BD, and Theorems 2 and 3. A review by Codex ([ANS-748](../../reviews/ANS-748-codex-reversal-confirm.md)) found all statements proved; it was not blind. **The changes of wording made after this review have not been reviewed again (Section 8). Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 7).
>
> **Lean 4 (version 2).** Lean checks Theorem 2. Under the matrix and absorption hypotheses in the paper, the difference in phase-averaged fixation probabilities between a periodic sequence and its reversal is O(s³). Lean takes solutions of the forward and reversed cyclic fixation equations as inputs. Theorems 1 and 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).
>
> **Revision.** Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.

## Abstract

A mutant appears in a finite population whose environment runs through a fixed periodic sequence, at a uniformly random phase of the sequence. Does the probability of fixation change if the sequence is run backwards? For two environments it cannot change if the period is at most five, or if there are only two individuals, whatever the update rule. For a sequence of period six it does change, and the smallest population for which this happens depends on the rule: it is $`3`$ for five common rules, among them the birth–death Moran and the Wright–Fisher process, and $`4`$ for two rules in which death comes first or carries the selection. For weak selection of strength $`s`$ the difference is $`O(s^3)`$, that is, its constant, linear and quadratic coefficients vanish, for every rule of a general form, because terms up to second order see only the mean and the pair correlations of the sequence, which do not distinguish the two directions. For the birth–death Moran process we give the coefficient of $`s^3`$ for all $`N`$, and one sequence of period six for which it is positive for every $`N\ge3`$.

## 1. Results

**Setting.** A population has $`N\ge2`$ individuals, mutants and residents, and its state is the number $`i`$ of mutants. An *environment* $`e`$ is a transition matrix $`M_e`$ on the states $`0,\dots,N`$ for which $`0`$ and $`N`$ are absorbing. A *sequence* $`w=w_0\cdots w_{L-1}`$ of environments is repeated periodically, and one step with $`M_{w_t}`$ is made at each time $`t`$. We assume that absorption is certain from every state and phase. Let $`u_t(i)`$ be the probability that the mutants fix if there are $`i`$ of them just before the step at time $`t`$; $`t`$ is taken modulo $`L`$. We study

```math
F_N(w)=\frac1L\sum_{t=0}^{L-1}u_t(1), \qquad\text{(1)}
```

the fixation probability of a single mutant introduced at a uniformly random phase, and the *effect* $`F_N(w^{\mathrm{rev}})-F_N(w)`$ of reversing the sequence, $`w^{\mathrm{rev}}=w_{L-1}\cdots w_0`$. By (1), $`F_N`$ does not change under rotations of $`w`$. The backward equations are

```math
u_t=M_{w_t}u_{t+1},\qquad u_t(0)=0,\quad u_t(N)=1. \qquad\text{(2)}
```

**Update rules.** In the examples an environment is given by the fitness $`a\gt0`$ of a mutant relative to a resident, and one step is as follows.

| Rule | One step |
|---|---|
| BD | a parent is chosen with probability proportional to fitness; its offspring replaces a uniformly chosen individual, possibly the parent |
| BD* | the same, but the replaced individual is not the parent |
| PC | two different individuals are chosen uniformly; if one is a mutant and one a resident, the mutant's type wins with probability a/(1+a) and is copied to the other |
| EV | BD, but the environment advances only when the number of mutants changes |
| WF | Wright–Fisher: the N individuals of the next generation choose parents independently, with probability proportional to fitness |
| DB | a uniformly chosen individual dies; one of the others is chosen with probability proportional to fitness and fills the place |
| DBd | an individual dies with probability proportional to 1/fitness; a uniformly chosen one of the others fills the place |

**Theorem 1.** Let there be two environments, $`+`$ and $`-`$.

1. If $`L\le5`$, there is no effect, for any matrices $`M_+,M_-`$ and any $`N`$.
2. If $`N=2`$, there is no effect, for any matrices $`M_+,M_-`$ and any $`L`$.
3. For the rules DB and DBd there is no effect if $`N=3`$, for any two fitness values and any $`L`$.
4. For the sequence $`{+}{+}{-}{+}{-}{-}`$ with fitness $`2`$ and $`1/2`$ there is an effect for BD, BD*, PC, EV and WF if $`N=3`$, and for DB and DBd if $`N=4`$.

So the least period is $`6`$ for all seven rules, and the least population size is $`3`$ for the first five and $`4`$ for DB and DBd. For BD the result is due to Codex (ANS-730). For DB and $`N=3`$ there is no effect even for arbitrary sequences of fitness values. The number of environments matters: with three environments there can be an effect for period $`3`$, and for WF even with $`N=2`$ (Section 6).

**Theorem 2.** Let the environments depend on a parameter $`s`$, with matrices that are analytic near $`s=0`$,

```math
M_e(s)=M_0+s\,(U+a_eV)+O(s^2),
```

where $`M_0,U,V`$ do not depend on $`e`$, the $`a_e`$ are real numbers, and absorption is certain under $`M_0`$. Then the effect is $`O(s^3)`$ for every sequence. The condition holds for any number of environments if $`M_e(s)=M(s\theta_e)`$ with real $`\theta_e`$, for example if the relative fitness is $`e^{s\theta_e}`$ in one of the rules above. It always holds for two environments whose matrices agree at $`s=0`$.

**Theorem 3.** For the rule BD let the relative fitness be $`e^s`$ in the environment $`+`$ and $`e^{-s}`$ in $`-`$. Put $`a_t=\pm1`$ according to $`w_t`$, $`C(j,k)=\frac1L\sum_{t=0}^{L-1}a_ta_{t+j}a_{t+j+k}`$, $`\mu=1-6/N^2`$ and $`\nu=1-2/N^2`$. For $`N\ge2`$, as $`s\to0`$,

```math
F_N(w^{\mathrm{rev}})-F_N(w)=s^3\,\frac{(N-1)^2(N-2)}{N^6}\sum_{j,k\ge1}\mu^{j-1}\nu^{k-1}\bigl(C(j,k)-C(k,j)\bigr)+O(s^4). \qquad\text{(3)}
```

**Corollary.** For $`w={+}{+}{-}{+}{-}{-}`$ the coefficient of $`s^3`$ in (3) is

```math
\frac{16\,(N-1)^2(N-2)}{3\,N^8}\cdot\frac{1+\mu^2\nu^2}{g(\mu)\,g(\nu)},\qquad g(z)=(1+z)(1+z^2+z^4). \qquad\text{(4)}
```

It is positive for every $`N\ge3`$, and it is asymptotic to $`\frac{8}{27}N^{-5}`$ as $`N\to\infty`$. So for the rule BD and every $`N\ge3`$ there is an effect for all sufficiently small $`s\ne0`$.

**Proposition 4** (Codex, ANS-730). For the rule BD, $`N=3`$, $`w={+}{+}{-}{+}{-}{-}`$ and fitness $`r`$ and $`1/r`$, put $`x=r+r^{-1}-2`$. Then

```math
F_3(w^{\mathrm{rev}})-F_3(w)=\frac{432\,(r-r^{-1})^3(x+3)(170x^2+1542x+3501)}{Q(x)}, \qquad\text{(5)}
```

```math
\begin{aligned}
Q(x)={}&4771600x^6+139195440x^5+1672874748x^4+10621154700x^3\\
&+37628775261x^2+70618646988x+54901094976.
\end{aligned}
```

So there is an effect for every $`r\ne1`$, positive for $`r\gt1`$ and negative for $`r\lt1`$.

**What the effect means.** The two sequences $`{+}{+}{-}{+}{-}{-}`$ and its reversal have the same number of steps in each environment, the same number of switches and the same pair correlations at every distance. The effect shows that these data do not determine the fixation probability. The effect is small: for BD, $`N=3`$ and $`r=2`$ the two probabilities are about $`0.339571`$ and $`0.339789`$.

**Remark.** For the seven rules and fitness $`r`$, $`1/r`$, exchanging the names of the two types exchanges the environments. As the reversal of $`{+}{+}{-}{+}{-}{-}`$ is also its complement, the effect for this sequence is $`1-\bar u(1)-\bar u(N-1)`$, where $`\bar u(i)`$ is the mean of $`u_t(i)`$ over $`t`$. So here it is the amount by which a single mutant and a single resident together miss or exceed the total probability $`1`$, which they have under neutrality.

## 2. Two lemmas on scalar recursions

**Lemma 1.** Let $`v_t=g_{w_t}+h_{w_t}v_{t+1}`$ with period $`L`$, with two environments and real numbers $`g_\pm`$ and $`h_\pm`$, and let the product of $`h_{w_t}`$ over one period have absolute value less than $`1`$. Then $`\sum_tv_t`$ is the same for $`w`$ and $`w^{\mathrm{rev}}`$. If $`q_\pm`$ are two more numbers, $`\sum_tq_{w_t}v_{t+1}`$ is also the same.

*Proof.* Suppose first $`h_+\ne h_-`$. Then there are $`\alpha,\beta`$ with $`g_e=\alpha+\beta h_e`$ for both $`e`$. So $`v_t+\beta=(\alpha+\beta)+h_{w_t}(v_{t+1}+\beta)`$, and

```math
v_t+\beta=(\alpha+\beta)\sum_{k\ge0}h_{w_t}h_{w_{t+1}}\cdots h_{w_{t+k-1}}.
```

Summed over $`t`$, this contains the products of $`h`$ over all cyclic intervals of each length, which is a set that reversal preserves. Next, $`q_e=\gamma+\kappa h_e`$ for some $`\gamma,\kappa`$, and $`h_{w_t}v_{t+1}=v_t-g_{w_t}`$; so $`\sum_tq_{w_t}v_{t+1}=\gamma\sum_tv_{t+1}+\kappa\sum_t(v_t-g_{w_t})`$ is preserved too.

If $`h_+=h_-=h`$, then $`v_t=\sum_{k\ge0}h^kg_{w_{t+k}}`$. The sum of $`v_t`$ depends only on the numbers of the two letters. In $`\sum_tq_{w_t}g_{w_{t+1+k}}`$ write $`q_{w_t}`$ and $`g_{w_t}`$ as affine functions of $`a_t=\pm1`$. The sum depends only on $`\sum_ta_t`$ and $`\sum_ta_ta_{t+1+k}`$, and reversal preserves both. ∎

**Lemma 2.** Every binary word of length at most $`5`$ is a rotation of its reversal.

*Proof.* One letter occurs at most twice. If it occurs twice, the cyclic word is given by the two gaps between the occurrences, and reversal exchanges them; so does the choice of the other occurrence as the start. ∎ (See also ANS-730.)

## 3. Proof of Theorem 1

Part 1 follows from Lemma 2, since $`F_N`$ is invariant under rotations. In part 2 there is one transient state, and (2) is $`u_t(1)=M_{w_t}(1,2)+M_{w_t}(1,1)\,u_{t+1}(1)`$; Lemma 1 applies.

*Part 3, rule DB.* For $`N=3`$ and fitness $`a`$ put $`p=a/(1+a)`$. From $`i=1`$ the number goes up with probability $`\frac23p`$ and down with probability $`\frac13`$; from $`i=2`$ it goes up with probability $`\frac13`$ and down with probability $`\frac23(1-p)`$. So with $`p_t`$ for the environment at time $`t`$

```math
u_t(1)=\tfrac23\bigl((1-p_t)u_{t+1}(1)+p_tu_{t+1}(2)\bigr),\qquad u_t(2)=\tfrac13+u_t(1).
```

Hence $`u_t(1)=\frac23u_{t+1}(1)+\frac29p_t`$, and the mean over $`t`$ gives $`F_3(w)=\frac23\cdot\frac1L\sum_tp_t`$. This does not depend on the order, for any number of fitness values.

*Part 3, rule DBd.* For $`N=3`$ the number goes from $`1`$ up with probability $`\frac a{1+2a}`$ and down with probability $`\frac1{1+2a}`$, and from $`2`$ up with probability $`\frac a{a+2}`$ and down with probability $`\frac1{a+2}`$. So

```math
u_t(1)=\frac{a}{1+2a}\,v_{t+1},\qquad u_t(2)=\frac{a}{a+2}+\frac1{a+2}\,v_{t+1},\qquad v_t:=u_t(1)+u_t(2),
```

with $`a`$ the fitness at time $`t`$. Adding the two equations gives a scalar recursion for $`v_t`$, in which the coefficient of $`v_{t+1}`$ is less than $`1`$, and $`\sum_tu_t(1)=\sum_tq_{w_t}v_{t+1}`$ with $`q=\frac a{1+2a}`$. Lemma 1 applies.

*Part 4* is an exact computation with fractions (`check.py`). The effects are, rounded:

| Rule | BD | BD* | PC | EV | WF | DB | DBd |
|---|---|---|---|---|---|---|---|
| N = 3 | 0.0002179 | 0.0013146 | 0.0008961 | 0.0066596 | 0.0016574 | 0 | 0 |
| N = 4 | 0.0000732 | 0.0002316 | 0.0000996 | 0.0034669 | 0.0017471 | 0.0000506 | −0.0000075 |

For BD and $`N=3`$ the effect is $`\frac{88067574}{404216942833}`$ (ANS-730). ∎

## 4. Proof of Theorem 2

The solution $`u_t`$ of (2) is analytic in $`s`$ near $`0`$, since absorption is certain under $`M_0`$. Write $`u_t=u^{(0)}+su_t^{(1)}+s^2u_t^{(2)}+\dots`$, where $`u^{(0)}`$ does not depend on $`t`$, and $`M_{w_t}=M_0+sX_t+s^2Y_t+\dots`$ with $`X_t=U+a_tV`$, where $`a_t=a_{w_t}`$. For $`n\ge1`$ the vector $`u_t^{(n)}`$ vanishes at $`0`$ and $`N`$. On such vectors the powers of $`M_0`$ tend to $`0`$ exponentially, so $`1-M_0`$ is invertible. Comparing coefficients,

```math
u_t^{(1)}=M_0u_{t+1}^{(1)}+X_tu^{(0)}=\sum_{k\ge1}M_0^{k-1}X_{t+k-1}u^{(0)},\qquad
u_t^{(2)}=M_0u_{t+1}^{(2)}+X_tu_{t+1}^{(1)}+Y_tu^{(0)}.
```

Take means over $`t`$, denoted by a bar. The mean $`\bar u^{(1)}`$ depends only on the mean of the $`a_t`$. Next,

```math
(1-M_0)\,\bar u^{(2)}=\sum_{k\ge1}\overline{X_tM_0^{k-1}X_{t+k}}\;u^{(0)}+\overline{Y_t}\,u^{(0)}.
```

The last term does not depend on the order. The mean of $`(U+a_tV)M_0^{k-1}(U+a_{t+k}V)`$ depends only on the means of $`a_t`$ and of $`a_ta_{t+k}`$, and reversal preserves both. So the coefficients of $`1,s,s^2`$ in $`F_N(w)`$ and $`F_N(w^{\mathrm{rev}})`$ agree.

If $`M_e(s)=M(s\theta_e)`$, take $`U=0`$, $`V=M'(0)`$ and $`a_e=\theta_e`$. For two environments put $`a_\pm=\pm1`$ and let $`U\pm V`$ be the two first-order terms. ∎

## 5. Proof of Theorem 3

Let $`x=i/N`$. If the relative fitness is $`e^\theta`$, the parent is a mutant with probability $`\frac{xe^\theta}{xe^\theta+1-x}=x+\theta e_2+\frac{\theta^2}2e_3+O(\theta^3)`$, where

```math
e_2=x(1-x),\qquad e_3=x(1-x)(1-2x).
```

For a function $`f`$ of $`x`$ put $`[f]=(1-x)\bigl(f(x+\tfrac1N)-f(x)\bigr)-x\bigl(f(x-\tfrac1N)-f(x)\bigr)`$. The transition matrix is $`M=P+\theta D_1+\theta^2D_2+\dots`$ with

```math
Pf=f+e_2\bigl(f(x+\tfrac1N)+f(x-\tfrac1N)-2f(x)\bigr),\qquad D_1f=e_2[f],\qquad D_2f=\tfrac12e_3[f].
```

Direct calculation gives $`Px=x`$, $`Pe_2=\nu e_2`$, $`Pe_3=\mu e_3`$, and

```math
D_1x=\frac{e_2}N,\qquad D_1e_2=\frac{N-1}{N^2}\,e_3,\qquad D_1e_3=\frac{N-2}{N^3}\,e_2\,(N-1-6Ne_2).
```

We use Section 4 with $`M_0=P`$, $`u^{(0)}=x`$, $`X_t=a_tD_1`$ and $`Y_t=a_t^2D_2=D_2`$. The third-order terms are

```math
(1-P)\,\bar u^{(3)}=\overline{X_tu^{(2)}_{t+1}}+\overline{Y_tu^{(1)}_{t+1}}+\overline{Z_t}\,x,\qquad
u_t^{(2)}=\sum_{j\ge1}P^{j-1}\bigl(X_{t+j-1}u^{(1)}_{t+j}+D_2x\bigr),
```

where $`Z_t`$ is the coefficient of $`s^3`$ in $`M_{w_t}`$. The terms with $`\overline{Z_t}`$, with $`Y_t=D_2`$ and with $`D_2x`$ depend only on the mean of the $`a_t`$. What remains is

```math
\sum_{j,k\ge1}C(j,k)\,D_1P^{j-1}D_1P^{k-1}D_1x=\frac{N-1}{N^3}\sum_{j,k\ge1}C(j,k)\,\mu^{j-1}\nu^{k-1}\,D_1e_3.
```

The function $`G=-\frac{N-2}2\bigl(e_2^2+\frac{N+1}{N^2}e_2\bigr)`$ satisfies $`(1-P)G=D_1e_3`$, and $`G(\frac1N)=-\frac{(N-1)(N-2)}{N^3}`$. So this part contributes $`-\frac{(N-1)^2(N-2)}{N^6}\sum_{j,k}\mu^{j-1}\nu^{k-1}C(j,k)`$ to the coefficient of $`s^3`$ in $`F_N(w)`$. Reversing $`w`$ replaces $`C(j,k)`$ by $`C(k,j)`$, which proves (3). For $`N=2`$ both sides vanish.

*Corollary.* As $`C(j,k)`$ has period $`6`$ in $`j`$ and in $`k`$, the double sum in (3) is a finite sum divided by $`(1-\mu^6)(1-\nu^6)`$. For $`{+}{+}{-}{+}{-}{-}`$ it equals $`\frac43(\nu-\mu)\frac{1+\mu^2\nu^2}{g(\mu)g(\nu)}`$ (`symbolic.py`), and $`\nu-\mu=4/N^2`$. For $`N\ge3`$ both $`\mu`$ and $`\nu`$ are positive, so (4) is positive. As $`N\to\infty`$, $`\mu,\nu\to1`$ and $`g(1)=6`$, which gives $`\frac{16}{3N^5}\cdot\frac2{36}=\frac8{27N^5}`$. ∎

## 6. Computations

Proposition 4 is proved in ANS-730 by polynomial identities; `symbolic.py` confirms (5) as an identity in $`r`$ from the hitting equations.

| Program | What it checks |
|---|---|
| `check.py` | exact fractions: Theorem 1, part 4, and the effects for r = 2 and N = 2, …, 8 for all seven rules; no effect for all words of length 6, 7, 8 with fitness 3 and 5/7 in the cases of parts 2 and 3; the mean formula for DB; formula (3) against exact values at r = 1 + 10⁻⁸ for four words and N = 3, …, 7; (4) against (3) for N = 3, …, 59; the bound of Theorem 2 in examples; the remark in Section 1 |
| `symbolic.py` | formula (5) and all identities used in Section 5, as identities in r or in x and N |

Theorem 1, part 4, the double sum for the corollary, and (5) rest on computations; the other proofs do not. Controls: the coefficient of the reversed word, a wrong eigenvalue and a wrong constant in (5) are rejected.

*Three environments* (computed). For fitness $`\frac12,1,3`$ in this order and period $`3`$, reversal has an effect for WF with $`N=2,3,4`$, for BD, BD*, PC, EV and DBd with $`N=3,4`$, and for DB with $`N=4`$; there is none in the other cases with $`N\le4`$.

*Larger populations* (computed). For $`{+}{+}{-}{+}{-}{-}`$ and $`r=2`$ the effect is not zero for all $`N`$ from the least value to $`8`$, for all seven rules. Its sign is positive except for DBd.

## 7. Earlier work and what is not known

Searched on 2026-12-26 with a web search engine, DataCite and Crossref, and separately in ANS-730. "Not found" means only that.

- **Ashcroft, Altrock and Galla** [AAG]: a general method for fixation probabilities when the environment is a Markov chain that does not depend on the population. The equations (2) are of this type. Sections 1 to 3 read, the rest searched by keyword.
- **Murray and Young** [MY]: the rule DB with a fitness difference that varies like a sine function in time; the frequency and the phase are studied. Reversal maps a single sine function to a phase shift, so the fixation probability averaged uniformly over the continuous phase cannot distinguish the two directions. This concerns the average only; the probability for a given initial phase can depend on that phase. Introduction and Section 2 read in part, the rest searched by keyword.
- **Uecker and Hermisson** [UH]: approximations for the fixation probability of a beneficial allele when selection and population size change in time, with cyclic selection as an example. Abstract read, the rest searched by keyword.
- **Harper, Fryer and Vlasic** [HFV]: the Moran process with random switching. The section on it was read; it treats means over random sequences.
- **Dean, Lehman and Yi** [DLY]: fluctuating selection in the Moran model. Only the abstract read.
- **Taitelbaum and others** [T]: random and periodic switching of the carrying capacity. Abstract read, the rest searched by keyword.
- **Not read:** E. Pollak, Some effects of fluctuating offspring distributions on the survival of a gene, *Biometrika* 53(3–4) (1966), 391–396, which according to [UH] treats two alternating selection pressures (an alternating sequence is a rotation of its reversal), and the older literature on cyclic population size.

In these sources we did not find a comparison of a sequence of environments with its reversal. That second-order terms depend only on pair correlations is a standard kind of argument, and Lemma 2 is well known in the combinatorics of necklaces.

Open here: the largest possible effect for given $`N`$; whether for BD there is an effect for every $`N\ge3`$ and every $`r\ne1`$; formulas like (3) for the other rules; sequences that are not rotations of their reversals but have no effect.

## 8. Contributions and review

| Report | Subject | Status |
|---|---|---|
| [ANS-730](../../reviews/ANS-730-codex-research-biology.md) | not a review, but the result of Codex: for the rule BD the least population size 3 and the least period 6, formula (5), and the cases N = 2 and L ≤ 5 | Claude read the proof, found no error, and confirmed the numbers and formula (5) with separately written programs |
| [ANS-748](../../reviews/ANS-748-codex-reversal-confirm.md) | review of this paper | all statements proved, and the main computations reproduced with separately written programs; not blind; three corrections of wording asked for |

The statements beyond ANS-730 are by Claude: Lemma 1, Theorem 1 for general matrices and for the rules other than BD, Theorems 2 and 3 with the corollary, and the computations in Section 6. ANS-730 and ANS-748 are both by Codex, so for the rule BD and Proposition 4 the check by another system is the one by Claude.

Changed after ANS-748 and **not reviewed again**: the statement about weak selection in the abstract, which now says $`O(s^3)`$; the comparison with a sine function in the entry on [MY]; the title of Pollak's paper; and the status note and this section. No theorem, proof or program was changed. The reviewer did not check the search in DataCite and Crossref and did not read Pollak's paper in full.

## References

- [AAG] P. Ashcroft, P. M. Altrock, T. Galla, Fixation in finite populations evolving in fluctuating environments, arXiv:1406.5619v2.
- [DLY] A. M. Dean, C. Lehman, X. Yi, Fluctuating selection in the Moran, *Genetics* 205 (2017), 1271–1283. Only the abstract was read.
- [HFV] M. Harper, D. Fryer, A. Vlasic, Mean evolutionary dynamics for stochastically switching environments, arXiv:1306.2373.
- [MY] R. Murray, G. Young, Neutral competition in a deterministically changing environment: revisiting continuum approaches, arXiv:1909.07831v1.
- [T] A. Taitelbaum, R. West, M. Assaf, M. Mobilia, Population dynamics in a changing environment: random versus periodic switching, arXiv:2002.10372.
- [UH] H. Uecker, J. Hermisson, On the fixation process of a beneficial mutation in a variable environment, *Genetics* 188 (2011), 915–930.
