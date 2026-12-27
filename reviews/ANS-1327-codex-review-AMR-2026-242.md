# Independent referee report on AMR-2026-242, before the scope correction

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-242](../papers/connected-rank-pjr-selection/paper.md) in a separate session of the same kind of system as the author. The reviewer found the sufficient conditions correct and reproduced the finite checks. A later literature check verified the nine-seat obstruction. The revised account of the unrestricted question was not reviewed again. The reviewer’s own verification programs are not included. The original heading is moved above the verdict and the report and version are identified. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `90e5fb38a9290d67609cccbda5c84b61473a839a8c665088c529995be3c30e3c`.

CORRECT

**PROVED — CORRECT** (`paper.md`, lines 9–15, 73–93). The theorem holds for \(k\le 3\), for an invariant funded prefix with at most three seats left, and on both additional domains in Section 5. The proof gives a nonempty anonymous and neutral correspondence whose outcomes lie in one component of the exact rank-PJR+ graph. The component may depend on the profile.

**PROVED — CORRECT** (lines 95–109). The three-voter example refutes the prescribed deletion step. I give a second example below in which every witness after deletion includes every payer of the deleted candidate, yet neither target addition works.

**COMPUTED — CORRECT** (lines 111–132). I reproduced all seven census rows, the two threshold controls, the tight-support example, and the 96-voter graph with components of sizes \(1,1,66\). The census contains **775,208 profile entries** summed across the seven rows, with overlapping domains counted separately.

**OPEN** (lines 13, 109, 138). The proof leaves the unrestricted question and the general shortest-path assertion for two expanding approvals outcomes undecided. The four-seat condition is sufficient. The paper makes no claim that it covers all four-seat instances.

## 1. Source, definitions and rule selection

### PROVED — CORRECT — Question and conventions, lines 9–15 and 19–27

I read the locally available text of Dong and Peters, including Section 2, Section 4 Example 2, the expanding approvals definition in Section 5, Corollary 5.3 and the question immediately following it. The question at line 11 agrees with the source. A rule may return a nonempty **set** of committees. Connectivity allows intermediate committees anywhere in the comparison axiom’s graph. Section 4 gives a disconnected three-seat example, and Corollary 5.3 gives the factor \(3/2\) for EAR. The date in the arXiv version stamp is 8 December 2026. [Dong and Peters, *All’s Fair that Ends Fair? Reconfiguring Proportional Committees with Ordinal Preferences*, v1](https://arxiv.org/pdf/2612.13647v1)

For a voter group \(S\) and rank \(r\), write \(I_r(S)\) and \(U_r(S)\) for the intersection and union of its top-\(r\) sets. If \(I_r(S)\setminus X\ne\varnothing\), the largest integer demand supported by \(S\) is \(\lfloor k|S|/n\rfloor\). Hence failure is equivalent to

\[
\frac{k|S|}{n}\ge 1+|X\cap U_r(S)|.
\]

The demand on the right is at most \(k\) whenever the inequality holds. This also deals with exact equality. Adding candidates shrinks the common missing set and weakly increases representation, so passage persists.

Each candidate symmetry of the ballot multiset lifts to a simultaneous permutation of voters and candidates by matching ballot copies. It preserves all violations and swaps. An anonymous and neutral rule must therefore have an invariant outcome set. If connected in rank-PJR+, that nonempty set lies in a unique component, which every symmetry must preserve. Conversely, the full membership of any invariant component is a valid outcome set. Minimizing the sorted ballot list identifies a common representative of each relabeling class. Two minimizing labelings differ there by a symmetry, so pulling the same invariant component back gives identical outcomes. Sorting ballots removes dependence on voter labels. The stated domains are closed under relabeling because the prefix, payments and any witnessing graph transport along the relabeling.

## 2. Funding and completion

### PROVED — CORRECT — Lines 31–41

Let \(p_i(x)\) be voter \(i\)'s payment to \(x\in X\). For \(s\ge r\), every payment by \(S\) goes to a member of \(X\cap U_s(S)\), and each such member receives at most one. For \(D\) disjoint from \(X\), a violation of \(X\cup D\) therefore gives

\[
\rho(S)=\mu(S)-\sum_{i\in S,x\in X}p_i(x)
\ge 1+|D\cap U_s(S)|.
\]

Equality in the bound on spending means that **each visible member of \(X\) has received one entirely from \(S\)**. This matters in Lemma 2.

If \(|X|<k\), all voters at rank \(m\) witness failure, since \(k\ge |X|+1\) and an outsider exists. At the earliest failure a common missing candidate has at least one residual unit of support. Any affordable outsider can be bought at that rank, as every earlier rank already passes. Previous payments remain valid by nesting of prefixes. At size \(k\) full funding leaves zero, excluding any further failure.

For partial payments, with \(j\ge0\) seats left and unpaid cost \(\delta<1\), the remaining total is \(j+\delta\). At every earliest failure the same argument supplies a full unit. Purchases occur at nondecreasing ranks. After \(j\) purchases less than one remains, so failure is impossible. If passage occurs sooner, monotonicity permits arbitrary filling. This includes \(j=0\) and arbitrarily small positive payment on the last seat. The budget conversion from the source multiplies the initial unit and the price \(n/k\) by \(k/n\), giving \(k/n\) and one.

## 3. The two-seat lemmas

### PROVED — CORRECT — Lemma 1, lines 45–51

For each affordable \(c\), full funding and completion give a nonempty family. Its members share \(k-1\) candidates and form a clique.

Write \(C,D\) for the two supports, ignoring zero balances. If \(\rho(C\cup D)>1\), spending first from \(C\setminus D\) leaves positive support for \(d\). Indeed, if that difference has mass at least one, all of \(D\)'s money remains. Otherwise the amount left on \(D\) is \(\rho(C\cup D)-1>0\). Partial completion gives the common vertex \(X+c+d\).

If the union has mass at most one, affordability forces \(C=D\) and mass exactly one. Both purchases exhaust the same voters. At the earlier of the two next failures, choose a missing common name on a failing side. It can be fully paid there and on the other side if absent, because the balances are identical and both prefixes passed all earlier ranks. The resulting committees agree or differ by one swap. If the name is already present on the other side, the first completion contains both \(c,d\) and belongs to both cliques. This covers a tie of failure ranks as well.

### PROVED — CORRECT — Lemma 2, lines 53–71

Take the funding rank \(r\), the first failure \(t\) of \(X\), and the positive-balance supporters \(B\) of \(b\) at \(r\). Paying any positive amount up to one to \(b\) gives existence by partial completion. All fair completions containing \(X+b\) form a clique. If \(b\) is affordable at \(t\), or an affordable \(c\) at \(t\) has support \(C\) with \(\rho(B\cup C)>1\), the preceding spending argument gives the link.

In the remaining case \(\rho(C)=1\), \(\varnothing\ne B\subseteq C\), and the positive-balance voters outside \(C\) form a set \(P\) of mass one. Suppose \(X+b+c\) fails at \(q\) via \(S\). Necessarily \(q\ge t\). If \(S\) sees \(c\) in its union, it needs at least two residual units, so includes all positive-balance voters and sees \(b\) as well. That would require three units. Thus \(S\) avoids \(c\), excludes \(C\), contains all of \(P\) and avoids \(b\). Its residual mass is exactly one. Consequently every member of \(X\) visible to \(S\) at \(q\) was paid entirely by \(S\).

Let \(u\) be the first failure of \(X+b\). Monotonicity gives \(t\le u\le q\). Suppose \(L\) violates \(X+c\) at \(t\le v<u\).

* If \(L\) sees \(c\), it needs both units and contains \(P\). No voter in \(P\) sees \(b\) at \(v\), since \(P\subseteq S\) and \(v\le q\). Hence \(b\) cannot be the common missing name. Replacing \(c\) by \(b\) weakly decreases the winner count and preserves a common missing name.
* If \(L\) avoids \(c\), it excludes \(C\) and contains all of \(P\). Every voter of \(L\setminus S\) has spent their entire mass. Their payments can go only to winners visible to \(L\) at \(v\) and invisible to \(S\) at \(q\), by the preceding equality. Each costs one, so
  \[
  \mu(L\setminus S)
  \le |X\cap(U_v(L)\setminus U_v(L\cap S))|.
  \]
  The restriction \(L\cap S\) contains \(P\), keeps the common missing name, and loses at least as many visible winners as the mass discarded. It sees neither \(b\) nor \(c\), so it violates \(X+b\).

Both cases contradict \(v<u\). Thus \(X+c\) passes below \(u\).

Choose a missing common name \(d\) of a witness for \(X+b\) at \(u\). That witness must have positive mass in \(P\). Otherwise it would need all of \(C\), see \(b\) through \(B\), and require two units from one. If \(d=c\), a voter of \(P\) in the witness would see \(c\) by \(q\), impossible. Pay \(c\) from \(C\) and a positive amount to \(d\) from \(P\) voters seeing it. On the other side the witness either avoids \(b\) and has one unit outside \(B\), or sees \(b\) and has at least two units, leaving at least one outside \(B\) because \(\rho(B)\le1\). Fund \(d\) there and pay \(b\) positively from \(B\). The two fair completions \(X+c+d\) and \(X+b+d\) are adjacent. This proves the claimed component membership, including the equality case.

## 4. Main theorem and further domains

### PROVED — CORRECT — Lines 73–85 and the scope at lines 1, 13–15, 144

With zero or one place left, completion gives a nonempty clique. With two, Lemma 1 gives an invariant connected family because the first failure and the affordable set are equivariant.

With three, proportional charging for \(a\) multiplies each supporter’s balance by \(1-1/\rho(A)\), where \(A\) is its support. The resulting branches commute with symmetries. Fix one orbit of affordable first choices. For distinct \(a,b\) of union mass greater than one, the supporters of \(b\) retain positive mass after \(a\), and conversely. Lemma 2 on each side links the same nonempty clique containing \(X+a+b\) to both branches.

At union mass one the payments coincide. Orbit equivalence gives the same first failure rank \(t\) after either purchase. If an affordable \(d\) after \(a\) differs from \(b\), it is available after \(b\) with the same payments. The one-seat argument of Lemma 1 gives equal or adjacent completions. If \(d=b\), a symmetry sending \(a\) to \(b\) need not interchange \(a,b\). What suffices is that the **common residual vector** is invariant under this symmetry, since it sends the vector after \(a\) to the identical vector after \(b\). Hence the supports of \(a,b\) at \(t\) have equal residual mass. Both branches admit a completion containing the pair.

A singleton orbit needs no pair comparison. In every case the orbit’s union is nonempty, invariant and contained in one component of the graph restricted to completions of \(X\). Its containing full component is invariant by uniqueness. The empty prefix proves the \(k\le3\) assertion, including \(k=m\) when applicable. The title and opening statement correctly limit the general result to the stated hypotheses.

### PROVED — CORRECT — Transitive ballots, line 89

At a purchase rank with \(j\ge4\) places left, invariance and transitivity give each voter \(j/n\) remaining. Every voter sees the same \(h\ge1\) names of the selected orbit of size \(d\). Total support counted with multiplicity is \(jh\), distributed equally among the \(d\) names. Charging the fraction \(d/(jh)\) per supported name therefore raises one per name and spends \(d/j\le1\) of each balance. The orbit is disjoint from the invariant prefix. Earlier passage persists, and uniform balances and invariance persist. Each iteration reduces \(j\) by \(d\ge1\) without overshooting. This includes \(d=j=4\).

### PROVED — CORRECT — Four places, lines 91–93

For an edge, each feasible triple payment restricted to the two endpoints leaves at least one unit on the third candidate’s supporters. All the other restrictions leave nonnegative balances there. The average therefore leaves strictly positive support for every incident third name, even if no one funding leaves a full unit for all of them simultaneously. Earlier ranks pass by inclusion. Lemma 2 identifies the endpoint branch’s component with the component of every such triple’s completions. Each triple has a completion by full funding.

Two incident edges share that nonempty family, and any two edges in a connected graph with an edge are linked by an incidence chain. For multiple edges, all incident triples together give a nonempty invariant family inside one component. For one edge, connectedness makes its two endpoints the entire orbit. Averaging over profile symmetries gives invariant balances, so the two-place theorem applies. Neither case requires a globally equivariant choice of the individual triple fundings.

## 5. Exchange and controls

### PROVED — CORRECT — Prescribed deletion, lines 97–109

For `01234`, `02134`, `04132`, pay one third per voter for each of \(0,1,3\). After \(0\) the rank-two additional names are distinct and each has only \(2/3\). At rank three all see \(1\). After its purchase the largest outsider support is \(2/3\), and at rank four all see \(3\). Thus the run is permitted.

For \(024\), everyone sees \(0\) immediately. At rank two no pair has a common missing name. At rank three the individual winner sets are \(02,02,04\), so every pair sees at least two and all three together see three. These bounds persist. At rank three, \(023\) fails on all voters and \(034\) on the first two, with common missing \(1\) in both cases. The third voter paid for \(1\) and lies outside the latter witness. Candidate \(3\) is still invisible at that rank.

The target \(024\) can itself be obtained by charging the first voter one for \(0\), then buying \(2,4\) from the second and third voters at rank two. A shortest fair path is \(013,012,024\). The example rules out prescribing this deletion even with that target, while allowing a shortest path.

### PROVED — CORRECT — Common-payer observation, line 109

I tested the stronger reading of “Even a common set of payers would not by itself force a replacement” with this separate example. Take \(n=k=3\) and orders

```text
0156324
0213456
0461325
```

Fund \(0\) at rank one with half from each of voters 2 and 3, \(1\) at rank two entirely from voter 1, and \(3\) at rank five with the remaining halves. At ranks two through four after buying \(1\), the two remaining payers have no common outsider. At rank five both see \(3\). Thus \(013\) is an EAR outcome and fair by full funding.

For \(024\), the second names \(1,2,4\) are distinct. At ranks three and four each pair sees at least two target winners and all voters together see three. These bounds persist. For \(03\), every singleton already sees \(0\). The pair excluding voter 1 has no common outsider through rank three and sees both \(0,3\) from rank four onward. Thus **every** witness for \(03\) includes the sole payer of \(1\). Nevertheless \(034\) fails on voters 1 and 2 at rank three, and \(023\) fails on voters 1 and 3 at rank four. Both pairs have common missing \(1\) and see only winner \(0\).

### COMPUTED — CORRECT — Census, lines 113–126 and `programs/runs.py` lines 16–132

I wrote `referee.py` independently. For each rank and qualifying voter subset I computed the union and intersection, then removed all committees with a common outsider and too few represented names. I grew components by single replacements. For a first purchase with \(h\) supporters I used residual balances \(kh-n\mathbf1_{\text{supporter}}\) in units of \(1/(nh)\). I determined the next rank from the first violation of the singleton prefix, including the purchase rank itself. Affordability alone can occur earlier.

| \(m\) | \(n\) | \(k\) | Domain | Profiles | Disconnected | Max union | Max fair |
|---:|---:|---:|---|---:|---:|---:|---:|
| 4 | 4 | 2 | all | 17,550 | 0 | 6 | 6 |
| 5 | 3 | 3 | all | 295,240 | 0 | 6 | 6 |
| 6 | 2 | 3 | all | 259,560 | 0 | 10 | 10 |
| 4 | 4 | 2 | paired | 78 | 0 | 6 | 6 |
| 5 | 6 | 3 | paired | 37,820 | 0 | 6 | 6 |
| 6 | 4 | 3 | paired | 64,980 | 0 | 16 | 18 |
| 6 | 4 | 4 | paired | 64,980 | 0 | 6 | 6 |

All rows agree with the saved output. The multiset counts are \(\binom{m!+n-1}{n}\) and \(\binom{m!/2+n/2-1}{n/2}\), respectively. No strict order is fixed by the indicated nonidentity permutation, even when its first name is fixed.

For three seats I also checked connectivity within each branch and intersection with that branch for every positively supported second name at the first purchase rank. The four three-seat rows gave \(1{,}117{,}440,\ 432{,}000,\ 175{,}136,\ 465{,}192\) positive-support tests respectively. **None** of these rows encountered two distinct affordable first choices of union mass exactly one. The two-seat rows encountered 96 and 24 such unordered pairs. Thus the three-seat equality case rests on the proof at lines 81–83. The four-seat row supplies no general four-seat inference.

### COMPUTED — CORRECT — Disconnected control, lines 128–132 and `programs/controls.py` lines 10–62

I generated \(4(15+9)=96\) ballots as specified. For each rank I retained the largest coalition size for each attainable pair of union and intersection. Starting from the empty group, for each distinct prefix of multiplicity \(z\), either skip it or add all \(z\) voters, taking union and intersection with that prefix. Positive multiplicities of the same prefix give identical sets, so the largest size suffices. Empty intersections and full unions cannot produce a committee violation, even after further additions. I tested all \(\binom{12}{3}=220\) committees.

The 68 passing committees were exactly:

* \(abc,def\).
* One name from each of \(abcdef,upq,vrs\), giving \(54\).
* Both \(u,v\) and any third name, giving \(10\).
* One name from each of \(uv,pq,rs\), giving \(8\).

The last family overlaps the 54-family by zero, but the displayed counts sum to 74. The reason is that the 54-family and the ten committees containing \(u,v\) overlap in the six committees \(xuv\) for \(x\in abcdef\). Thus the union has \(2+54+10+8-6=68\) members.

For isolation, if \(a_i,b_j\) are absent, for either auxiliary triple \(L\) there are 30 voters starting with \(L\) and two more with top-three set \(\{a_i,b_j,L_1\}\). They have mass one. If no member of \(L\) wins, they see zero winners and have common missing \(L_1\). A neighbor of \(abc\) has room for at most one auxiliary, so fails for at least one \(L\). The swap of the main triples gives the same result for \(def\).

The 54-family is connected by changing one coordinate at a time. Every committee containing \(u,v\) can change its third name to a main name if needed. Every committee of the last family can replace its \(u\) or \(v\) by a main name. This accounts for the connected 66 and the two isolated vertices. The stated swap preserves the ballot multiset, exchanges the singletons and fixes the large component setwise.

The released subset test is equivalent to the definition. A witness seeing \(j\) winners supplies the subset of those winners. Conversely, all supporters counted for an outsider and a chosen \(j\)-subset together see at most \(j\) winners and have that outsider in common. Equality at \((j+1)n/k\) suffices.

### PROVED and COMPUTED — CORRECT — Small controls, line 132 and `programs/controls.py` lines 65–104

The exchange profile has exactly the four fair committees \(012,013,014,024\). The unanimous four copies of \(012\) reject \(02\) at rank two by demand two. On \(012,102\) with two seats, the second voter alone rejects \(02\) at rank one by demand one.

For the six-voter example the completed orders are

```text
afgbcde
agfbcde
bcadefg
cbadefg
dfgabce
egdabcf
```

After the first two voters fund \(a\), each of the last four has \(1/2\). At rank one these four have distinct first names. At rank two voters 3 and 4 both see \(b,c\), giving the first violation of \(a\) and exactly one unit for \(c\), including the sole initial positive supporter of \(b\). At rank three voters 5 and 6 see no member of \(abc\) and share \(d,g\). For either \(abd\) or \(acd\), the first two voters see \(a\) at rank one, the middle two see the selected middle name by rank two, and the last two see \(d\) by rank three. At rank two the only voters seeing no winner are 5 and 6, whose top pairs are disjoint. At rank three each of the three pairs sees its own distinct winner, so any group of size at least four sees at least two and the full group sees three. These bounds persist. Independent enumeration confirmed all three verdicts.

## What failed and what I did not check

**PROVED — CORRECT** (lines 105–109). The failed inference is the proposed charge of all group spending to winners visible at the violation rank plus the deleted winner. The invisible later purchase in Section 6 invalidates it. I found no mathematical gap requiring repair in the stated theorem.

**COMPUTED — CORRECT** (release manifest and saved outputs). All seven listed SHA-256 hashes matched. My first census implementation prematurely stopped searching for a first choice after an empty rank and omitted paired orders beginning with a fixed candidate. I corrected both errors and reran all seven rows. I also replaced an early affordability shortcut with the singleton’s actual first failure. The table above uses the final run.

**OPEN — Scope and unchecked items** (lines 5, 109, 136–138). I read the local text extraction of arXiv v1 and checked the relevant definitions, question, examples and result statements. I did not verify all proofs in the source, audit the search history in Section 8, or check publication metadata beyond the cited version. I inspected the released programs and runner and independently recomputed the reported results. I did not execute the release runner, which creates temporary files in the read-only release folder. I did not perform formal verification, exhaust larger profiles or arbitrary symmetry groups, or resolve the unrestricted and shortest-path questions.
