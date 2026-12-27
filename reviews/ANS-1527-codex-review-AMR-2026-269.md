# Independent referee report — Monotone transitions and strategic convexity in the one-step reselect game, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-269](../papers/reselect-monotone-transitions/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed the adjacent-position comparison and independently reproduced the exact state calculations. No repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `812494bf846790ab6c68cc77f6fee997a1f8cd82354cbc72e273bf248efdc439`.

CORRECT

**PROVED — CORRECT.** The theorem in `paper.md:13–15` answers the first future-work question in §6.3 for every \(N\ge2\), \(1\le I<N\). Along a fixed path, both the last negative index in the reduced tree and the first acceptance time are nondecreasing in \(x\), with the tie conventions stated in the paper. The adjacent-position proof works for every cut, including \(I=N-1\). The stronger assertion about optimal continuation divided by strike mass also holds wherever the denominator is positive.

**COMPUTED — CORRECT.** My independent enumeration matched all three masses in all 2,632 released test states. I reproduced the 17 positive-mass ties, 464 states with distinct continuation payoffs, and all 235,300 positive coefficients in 11,440 comparisons. The release script passed in a writable copy.

**OPEN — Scope.** The second question on p. 34 about the optimal win probability is outside the theorem. I found no mathematical gap requiring repair. Two conventions concerning the source’s prefix tree and endpoint deserve explicit attention below.

## 1. Source, question and quantifiers

**PROVED — CORRECT, `paper.md:9–19, 87, 97, 101, 129`.** I read the relevant sections of the [source PDF, identified on its first page as arXiv:2607.27033v1](https://arxiv.org/pdf/2607.27033), and checked the [arXiv record](https://arxiv.org/abs/2607.27033). The quotation in line 11 matches the first future-work bullet on [p. 34](https://arxiv.org/pdf/2607.27033#page=34). The authors, title and submission date agree. The PDF itself bears the following day’s date.

The column heights of §2 and the parameter specialization of §3.1 give independent uniforms on \([0,1]\) through \(I\) and on \([x,1]\) thereafter, up to null endpoints. The player sees the relative-order prefix and wins by selecting the overall maximum. By Definition 2.3, a bottom-to-top maximum has all smaller entries to its left. The minimum rank after the cut has this property, and every preceding post-cut entry has that smaller entry to its right. Thus the draft’s \(j\) is exactly Definition 3.1 applied to the flattened prefix. At \(I+1\) a record necessarily has \(j=I+1\). Before or at \(I\) the statistic is undefined. These conventions also agree with Lemma 6.4 and Example 6.5. [Source, §§2–3](https://arxiv.org/pdf/2607.27033#page=3), [§6.1](https://arxiv.org/pdf/2607.27033#page=29)

Definition 4.17 numbers nodes on a path. The proof of Theorem 4.3 uses records and all complete permutations as nodes. The last negative index is consequently one less than the first positive **node index**. The **interview time** is the length of that first positive prefix. Line 97 correctly distinguishes them and supplies the natural boundary value zero if the root is already positive. For instance, with \(N=2,x=0\), stopping and continuing at the root each win with probability \(1/2\). There is no last negative prefix in this case. [Source, Theorem 4.3](https://arxiv.org/pdf/2607.27033#page=13), [Definition 4.17](https://arxiv.org/pdf/2607.27033#page=17)

The \(k\)-convexity conclusion uses the winnable-prefix convention of §6.1 and the auxiliary mass extension for intermediate cells. This matters because Definition 4.20 uses the phrase “all prefixes” while the actual strike at a nonrecord is zero. For example, take \(N=5,I=1,x=0\). The record \(123\) and its nonrecord child \(1243\) both have \(j=2\). At \(123\), the next-record ratio is \(1/3+1/4=7/12<1\). At \(1243\), the actual strike is zero and the next-record win mass is \(1/120>0\), from \(12435\). A literal implication over every interview using actual strikes would therefore fail. Lines 21 and 87 already distinguish the auxiliary mass and reduced tree. I would add “on winnable prefixes” directly after “\(k\)-convexity” in line 13 to make that qualification visible in the theorem. [Source, Definition 4.20](https://arxiv.org/pdf/2607.27033#page=18), [Definition 6.1 and its following paragraph](https://arxiv.org/pdf/2607.27033#page=29)

## 2. Probability law and payoff formulas

**PROVED — CORRECT, `paper.md:21–40, 95`.** Fix a relative-order prefix \(p\) of length \(k\). Include its probability in each mass. Let \(A\) count the overall maximum occurring by \(k\), \(T\) a win by taking the next record, and \(C\) a win by optimal continuation after rejecting. At a record, \(A\) is the actual strike. At other prefixes it is an auxiliary mass.

For \(x<1\), write \(z=x/(1-x)\). Given exactly \(h\) early draws below \(x\), their slots are uniformly chosen and their order is uniform. The other \(N-h\) scores are exchangeable continuous draws above \(x\). Every compatible permutation consequently has unconditional contribution
\[
\binom Ih x^h(1-x)^{I-h}
\frac{1}{\binom Ih h!(N-h)!}
=\frac{\binom Nh}{N!}x^h(1-x)^{I-h}.
\]
Compatibility means that all ranks through \(h\) lie in the early slots. For a full order this says \(h<J\), giving precisely Theorem 3.3.

For \(k>I\), compatibility with \(p\) is \(h<j\). The low placement and order are fixed and the seen high order has probability \(1/(k-h)!\). Among \(N-h\) high draws, the maximum is in the seen group with probability \((k-h)/(N-h)\). For a win by taking the next record at \(s>k\), the top must be at \(s\) and the best high draw preceding it must be among the \(k-h\) seen highs. The probability is
\[
\frac{1}{N-h}\frac{k-h}{s-1-h}.
\]
Prescribing the order within the seen group leaves these probabilities unchanged by exchangeability of its labels. With \(L_m(r)=\sum_{v=0}^{m-1}(r+v)^{-1}\), this proves
\[
\frac{(k-1)!}{(1-x)^I}(A,T)
=\sum_{h=0}^{j-1}\frac{\binom{k-1}{h}z^h}{N-h}
\bigl(1,L_{N-k}(k-h)\bigr).
\]

At \(k=I\) the same argument applies through \(h=I-1\). If \(h=I\), the first late candidate is the next record and wins with probability \(1/(N-I)\). The prescribed early order has probability \(1/I!\). The extra scaled pair is therefore \((0,z^I/[I(N-I)])\).

For \(k<I\), exchangeability of the early positions makes the respective child masses equal across insertion ranks. Exactly the \(k\) nonrecord children preserve the event that the maximum has already occurred. The record child supplies its strike to \(T_k\). Thus
\[
A_k=k A_{k+1},\qquad T_k=k T_{k+1}+A_{k+1}.
\]
Scaling and iterating gives line 37. The \(h=0\) contribution is positive throughout \(x<1\), including \(x=0\).

Finally, multiplying the post-cut coefficient by \(N!/(k-1)!\) gives
\[
\frac{N!}{(k-1)!}\frac{\binom{k-1}h}{N-h}
=\binom Nh\frac{(N-h-1)!}{(k-h-1)!}.
\]
The cut formula, early recursion and all-low term give the corresponding pre-cut coefficients. This verifies the normalization in line 95 against [Theorems 5.1–5.2](https://arxiv.org/pdf/2607.27033#page=19) and [Theorem 6.3](https://arxiv.org/pdf/2607.27033#page=29). The source’s parameter restriction concerns its optimality argument. The mass calculation here works for every cut.

## 3. Adjacent-position inequality

**PROVED — CORRECT, `paper.md:44–72`.** I checked the change of measure, the support shift and both strict inequalities. For \(z=0\), the two means differ by \(1/(m+k-1)>0\). For \(z>0\), set \(Q\propto P/d\) and \(\mu=E_Qd\). The left side of line 47 becomes \(E_Q[(d+1)f]/(\mu+1)\), and the right side becomes \((E_Q[df]+1)/\mu\). Their comparison is equivalent to
\[
\mu E_Qf-E_Q[df]<\mu+1.
\]

Let \(U\) have masses proportional to \((r+1)Q(r)\), and \(V\) be the law of \(r+1\) under \(Q\). At \(r+1\) the unnormalized ratio is
\[
\frac{(r+2)Q(r+1)}{Q(r)}
=\frac{k-r}{z}\frac{(r+2)(m+r-1)}{r(m+r+1)}
=\frac{k-r}{z}\left(1+\frac{2(m-1)}{r(m+r+1)}\right).
\]
The factors are nonnegative and nonincreasing. Only \(U\) charges \(b\), and only \(V\) charges \(k+1\). Hence the normalized differences \(U-V\) change sign from positive to negative at most once. Their sum is zero, so their scalar product with nonincreasing \(f\) is nonnegative, by subtracting a constant between the values at the sign change. This includes \(b=k\), when the two supports are disjoint singletons. Consequently
\[
\begin{aligned}
\mu E_Q f-E_Q[df]
&=E_Q[r+1]E_Q f-E_Q[(r+1)f]\\
&\le E_Q[r+1]E_Q[f(r)-f(r+1)]\\
&<E_Q[r+1]\le\mu+1 .
\end{aligned}
\]
Indeed \(f(r)-f(r+1)=1/r-1/(r+m-1)<1\) even for \(r=1\), and \(m\ge1\). At \(m=1\), \(f=0\). This proves the lemma including the last comparison before the terminal row.

**PROVED — CORRECT, `paper.md:74–81, 85`.** Put \(m=N-k\), \(r=k-h\), and \(H=j-1\) after the cut or \(k-1\) at the cut. Omitting the nonnegative all-low addition gives the old lower bound \(E_P L_m(r)\). In Pascal’s split the part \(g=h\) has exactly the old weights and loses \(1/r\) in each summand. The part \(g=h+1\) has relative multiplier
\[
z\frac{N-h}{N-h-1}=z(1+1/d)
\]
and value \(L_{m-1}(r)\). At the cut all old indices contribute. Afterward \(h=H\) is omitted, removing a maximal value of that summand. The lemma bounds even the untruncated second mean strictly below the old lower bound. The first part always has positive mass, so the comparison remains strict if the second is empty or \(z=0\). For \(k<I\) the drop is \(1/k\).

At fixed \(k>I\), increasing \(j\) adds higher \(h\) with weakly larger harmonic sums. A new insertion of rank \(u\) gives column \(\min(j,u)\), or \(u\) at the crossing. Thus every child has smaller auxiliary \(F=T/A\). The comparison through a nonrecord at \(I+1\) is valid because the proof uses the location of the seen maximum anywhere in the prefix. This supplies the missing intermediate rows if two records are far apart. It proves the required sign implication and the strict ratio version of [§5.3, (5.1)](https://arxiv.org/pdf/2607.27033#page=24).

## 4. Optimality, monotonicity and ties

**PROVED — CORRECT, `paper.md:85–97`.** Continuing optimally can implement the next-record rule, so \(C\ge T\). If \(F>1\) at a record, \(C>A\). If \(F\le1\), every descendant record has \(F<1\). Starting from the leaves, at each such record taking it wins more mass than rejecting and taking the next record. By induction that rejection payoff already equals optimal continuation, since every intervening nonrecord has zero strike. Thus \(C=T\) at the original node. This proves the sign comparison including equality. A nonterminal nonrecord has positive continuation when \(x<1\) because the uniform component admits a completion with the last candidate best. The compulsory last interview handles terminal nonrecords. On the reduced tree the signs have a unique boundary with the zero-index convention above.

For any ordered values \(u_h\), positive coefficients \(b_h\) and \(z_2>z_1\ge0\), the numerator of the difference of the two weighted means after clearing denominators is
\[
\sum_{a<b} b_a b_b(u_b-u_a)
   (z_1^az_2^b-z_1^bz_2^a).
\]
It is nonnegative for nondecreasing \(u_h\). For \(k<N\) after the cut and \(j\ge2\), the \(a=0,b=1\) term is strictly positive. At and before the cut, \(z^I/a_I\) is strictly increasing because for \(z>0\) its reciprocal is a positive sum of strictly decreasing negative powers, and the original ratio vanishes at zero. The pre-cut harmonic addition is independent of \(x\). The signs of the coefficients of \(a-t\) follow directly from \(1-u_h\), with the extra negative coefficient at degree \(I\) before and at the cut.

It follows that both \(\{F\le1\}\) and \(\{F<1\}\) shrink as \(x\) increases. First hits of either family along the same ordered path can only move later, with a compulsory terminal stop. Restricting to a fixed column gives the same conclusion since feasible cells are independent of \(x<1\). The source’s first question uses the weak interpretation of increasing here. Strict increase would already fail on any interval of constant decisions.

**PROVED — CORRECT, `paper.md:101–103`.** At \(x=1\) interpret the late order by the limiting distribution, equivalently by rescaling the late draws to independent uniforms before taking the limit. Every early stop loses and waiting for the last interview gives positive conditional success. On supported late histories \(j=I+1\) and the ratio is \(L_{N-k}(k-I)\), the largest summand in the cell. Unsupported histories can use the indicated left limits since the decision sets are nested. The uniform cut and the compulsory singleton case follow immediately.

For \(N=5,I=2\), \(F_2(0)=1/2+1/3+1/4=13/12\). At \((3,3)\) the three coefficients of \(a-t\) are \(1/12,1/12,-1/6\), giving \((1+2z)(1-z)/12\). At \(4\) the largest summand is \(1/2\). On the increasing path, acceptance on equality gives time \(3\) for \(x\le1/2\) and \(4\) thereafter. Rejection on equality gives \(3\) for \(x<1/2\) and \(4\) thereafter.

## 5. Stronger continuation comparison

**PROVED — CORRECT, `paper.md:105–113`.** For a nonrecord child the old maximum remains best so far. Such children partition the event counted by the parent’s \(A\) according to the next rank, provided the maximum is global. The record child allows a choice between its strike and continuation. Dividing optimal continuation by \(A\) therefore gives line 108.

Conditional on the component \(h\) of the parent’s \(A\), each permitted nonrecord insertion rank \(h+1,\ldots,k\) has weight \(1/(k-h)\). This follows either from uniform insertion among high scores below the global maximum or from the binomial identity at line 111. The record child has the same component ratio, with the additional all-low term at the cut. Its column equals \(j\) after the cut and \(I+1\) at the cut.

Starting with \(R=0\) at the leaves, the nonrecord contribution conditional on \(h\) is the average of increasing child values over a suffix of ranks, with the child column capped by \(j\) after the cut. Raising \(h\) removes a smallest value. Raising \(j\) weakly raises each value and adds a largest possible \(h\) to the mixing law. Raising \(x\) weakly raises the child values and shifts the average toward higher \(h\) by the displayed comparison in §4. The record multiplier is an average of the increasing function \(1/(k-h)\) plus the increasing cut term when applicable. Its factor \(\max(1,R_*)\) is positive and nondecreasing. Before the cut the child masses are equal by exchangeability, giving the stated recursion. This closes the induction for \(x<1\). At supported late endpoint states the same recursion follows by continuity. At early endpoint states \(A=0\), so there is no finite quotient assertion there.

## 6. Programs and examples

**COMPUTED — CORRECT, `paper.md:117`, `programs/tree.py:10–100`, `programs/odds.py:7–52`.** I ran `run_checks.sh:1–12` on a copy in my working folder. All six digests and both output comparisons passed. My separate `audit.py` used time-ordered rank permutations, explicit subsets of early low slots, and insertion codes. For each compatible set of \(h\) slots the scaled mass was \(\binom Nh a^h(b-a)^{I-h}\) at \(x=a/b\). If the maximum occurred at \(s\) and the preceding record at \(r\), with \(r=0\) if absent, taking the next record won exactly for \(r\le k<s\). I accumulated these events directly, then maximized over stopping and continuing at every child.

For \(2\le N\le8\), all \(0\le I<N\), and \(x=0,1/5,2/5,3/7,1/2,3/5,4/5,1\), I processed 3,339,384 nonempty prefixes with multiplicity, including 436,640 records. The 2,632 grouped rows matched `tree.py` exactly in \(A,T,C\). I obtained 17 positive-mass ties and 464 rows with \(C\ne T\). The signs agreed and \(C/A\) never decreased where defined. The release’s formula check covers \(A,T\) in those rows. Its integer divisions in `odds.py:16–18` are exact since \(N-h\) and each harmonic denominator are distinct factors of \(N!\), with the harmonic denominators at most \(N-h-1\) in the late sum and below \(I\le N-h\) potentially requiring care in the early sum. More precisely, in the early sum **equality with \(N-h\) can occur**. In that case the binomial factor supplies the extra divisor as explained below.

**PROVED — CORRECT, `programs/odds.py:16–18`, with a divisibility detail.** For an early denominator \(r\le I-1\) equal to \(N-h\), one needs \(N-h\mid\binom{I-1}{h}N!/(N-h)\). A direct argument covering all early denominators avoids any assumption about that binomial factor. Put \(d=N-h\). The coefficient \(\binom{I-1}{h}N!/d\) is divisible by \((I-1)!\), since its quotient by \((I-1)!\) is
\[
\binom Nh\frac{(N-h-1)!}{(I-h-1)!},
\qquad 0\le h<I.
\]
Thus every early division is exact, including \(r=d\). For the late sum, \(r<d\) suffices. The cut term is exact by the factorial identity in source Theorem 5.2.

**COMPUTED — CORRECT, `paper.md:119`, `programs/odds.py:55–72`.** My `products.py` counted completions for \(h\) low ranks already placed. At \(k=N\) set \(B=1,D=0\). For \(k>h\), descending in \(k\), use
\[
B_k=(k-h)B_{k+1},\qquad
D_k=B_{k+1}+(k-h)D_{k+1}.
\]
There are \(k-h\) possible high nonrecord insertions and one new record. For \(h=k=I\) the pair is \((0,(N-k-1)!)\), since the next interview must be best to win. Weighting by \(\binom Nh\) and convolving by total degree reproduced 11,440 pairs and 235,300 strictly positive coefficients for \(2\le N\le40,\ 1\le k<N,\ 1\le j\le k+1\). The last cap is the crossing comparison. The others depend only on the cap and cover fixed post-cut columns, including the auxiliary cells. The earlier rows follow analytically from the \(1/k\) drop.

**COMPUTED — CORRECT, `paper.md:117–121`, `programs/tree.py:93–98`, `programs/odds.py:75–91`.** With scale \(N!b^I\), the independent values were

| \(N,I,k,j\) | \(x\) | \(A\) | \(T\) | \(C\) |
|---|---:|---:|---:|---:|
| \(5,0,1,1\) | \(0\) | 24 | 50 | 52 |
| \(5,2,3,3\) | \(2/5\) | 368 | 333 | 333 |
| \(5,2,3,3\) | \(3/7\) | 732 | 682 | 682 |
| \(5,2,3,3\) | \(1/2\) | 62 | 62 | 62 |
| \(5,2,3,3\) | \(3/5\) | 408 | 448 | 448 |
| \(5,3,3,\text{undefined}\) | \(3/7\) | 2,928 | 2,998 | 2,998 |

Reversing \(3/5\) to \(2/5\) changes the gap from \(-40\) to \(35\). Dropping the all-low contribution removes \(5!\,3^3/(3!\,2)=270\) from continuation and changes \(-70\) to \(200\). For \(N=16,I=6,j=7\), weighting full orders by \(1+224\,\mathbf1_{\{J=7\}}\) counts all completions once and completions with the lowest six ranks already in the early slots another 224 times. My completion recurrence gave \(3,872,016\) at \(k=8\) and \(-409,212\) at \(k=9\), agreeing with [Remark 5.16](https://arxiv.org/pdf/2607.27033#page=28). The artificial law lies outside the theorem.

## What failed and what I did not check

**PROVED — CORRECT, `paper.md:87, 97, 101, 123, 134`.** The attempted extension to all nonrecord interviews using actual strike payoffs fails by the \(123,1243\) example above. The attempted substitutions in the failure controls also fail as intended. None contradicts the stated result. The opening and closing claims agree.

**OPEN — Unchecked material.** The direct version-suffixed PDF URL was inaccessible through the web tool. I used the unversioned PDF bearing the v1 identifier and compared the relevant definitions, formulas, question and examples. I did not audit the source’s full coefficient-pairing proof, asymptotic estimates, bibliography, or the historical search log in `paper.md:125, 130`. I did not test other Python versions or platforms, enumerate orders above \(N=8\), expand coefficients above \(N=40\), or formally verify the proof.
