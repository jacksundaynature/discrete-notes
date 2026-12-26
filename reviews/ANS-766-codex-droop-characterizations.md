# ANS-766 (excerpt): characterizations of PJR+ and EJR+ with the Droop quota

> **Editorial note.** Sections 3 and 4 of an answer by OpenAI Codex of 2026-12-26, reproduced verbatim. The task was to choose an open question and to settle it. The omitted sections concern the search for prior work and other questions. This is the source of AMR-2026-102, **not a review of it**: it was written before `paper.md`, and Codex has not seen Theorems 2 and 3. The programs named in Section 4 are not included. SHA-256 of the complete answer: `7c6be6cd3f0fa87a9dbdcbca6bd28720f13325bd98298903f5e705d42a5c7cfb`.

## 3. The settled question

### 3.1 Definitions

An election is

\[
I=(N,A,C,k),
\]

where \(N\ne\varnothing\), \(n=|N|\), \(C\) is finite, \(1\le k\le |C|\), and \(A_i\subseteq C\). A committee \(W\subseteq C\) has size \(k\).

For \(0\le s\le n\), define

\[
d(s)=
\begin{cases}
0,&s=0,\\[2mm]
\displaystyle\left\lceil\frac{(k+1)s}{n}\right\rceil-1,&s>0.
\end{cases}
\]

Thus, for \(1\le\ell\le k\),

\[
d(s)\ge\ell
\quad\Longleftrightarrow\quad
s>\frac{\ell n}{k+1}.
\tag{1}
\]

In particular, \(d\) is nondecreasing and \(d(n)=k\).

For nonempty \(S\subseteq N\), write

\[
U_W(S)=\bigcup_{i\in S}(A_i\cap W),
\qquad
t_i=|A_i\cap W|.
\]

Define two committee correspondences:

- \(W\in D_P(I)\), **Droop-PJR+**, if every nonempty \(S\) approving a common unelected candidate satisfies
  \[
  |U_W(S)|\ge d(|S|).
  \tag{2}
  \]
- \(W\in D_E(I)\), **Droop-EJR+**, if every such \(S\) satisfies
  \[
  \max_{i\in S}t_i\ge d(|S|).
  \tag{3}
  \]

These are precisely the usual strict Droop-threshold formulations by (1).

A **party-list election** partitions candidates into nonempty parties; each voter approves exactly one party. A party \(B\) with \(s_B\) supporters has capped Droop lower quota

\[
\min\{|B|,d(s_B)\}.
\]

Let \(L_D(I)\) be the committees satisfying these lower quotas.

A proportionality notion \(f\) assigns a set of committees to every election. Inclusion between notions is pointwise.

The relevant axioms are:

1. **Independence of losers:** deleting unelected candidates preserves acceptance of \(W\).
2. **Monotonicity:** adding approvals only for members of \(W\) preserves acceptance.
3. **Robustness to fully satisfied voters:** replacing any voters’ ballots \(A_i\) by subsets of \(A_i\cap W\) preserves acceptance.
4. **Independence of approval swaps:** acceptance is unchanged when every \(A_i\setminus W\) and every number \(|A_i\cap W|\) is preserved.
5. **Droop lower quota:** \(f(I)\subseteq L_D(I)\) on party-list elections.
6. **Droop lower-quota extension:** \(f(I)=L_D(I)\) on party-list elections.

A **witness function** \(w\) assigns collections of nonempty voter sets, with

\[
W\in f(I)\quad\Longleftrightarrow\quad w(I,W)=\varnothing,
\]

and preserves witnesses under local embeddings between elections having the same \(n\) and \(k\).

Here a local embedding consists of a bijection between the witness voter sets and an injection from

\[
W\cup\bigcup_{i\in S}A_i
\]

into the corresponding target candidate set. It maps \(W\) onto the target committee and preserves every approval incidence on its domain.

The witness axioms are:

- **Cohesiveness:** every witness approves some common unelected candidate.
- **Individual discontentment:** if \(S\) is a witness, replacing all its ballots by the ballot of any one member preserves \(S\) as a witness.
- **Merge-proofness:** if \(S\) is a witness, enlarging its ballots subject to
  \[
  A_i\subseteq A_i'\subseteq\bigcup_{j\in S}A_j
  \]
  preserves \(S\) as a witness.

### 3.2 Theorem

**PROVED.** The following hold over all finite elections.

1. Every \(f\) satisfying independence of losers, monotonicity, robustness, and Droop lower quota satisfies
   \[
   f\subseteq D_P.
   \]
   Moreover, \(D_P\) satisfies those axioms.

2. Adding independence of approval swaps gives
   \[
   f\subseteq D_E.
   \]
   Moreover, \(D_E\) satisfies all five axioms.

3. If \(f\) is a Droop lower-quota extension with a cohesive witness function satisfying individual discontentment, then
   \[
   D_E\subseteq f.
   \]

4. If \(f\) is a Droop lower-quota extension with a cohesive, merge-proof witness function, then
   \[
   D_P\subseteq f.
   \]

Consequently:

\[
\boxed{
\begin{aligned}
f=D_E\quad\Longleftrightarrow\quad&
f\text{ is a Droop lower-quota extension,}\\
&f\text{ satisfies monotonicity and approval-swap independence,}\\
&f\text{ admits a cohesive witness function satisfying individual discontentment};
\end{aligned}}
\tag{4}
\]

\[
\boxed{
\begin{aligned}
f=D_P\quad\Longleftrightarrow\quad&
f\text{ is a Droop lower-quota extension,}\\
&f\text{ satisfies monotonicity,}\\
&f\text{ admits a cohesive, merge-proof witness function}.
\end{aligned}}
\tag{5}
\]

These give both central exact characterizations requested by the source’s Droop-extension question.

### 3.3 Proof

#### Lemma 1: party-list behavior

On every party-list election,

\[
D_P(I)=D_E(I)=L_D(I).
\tag{6}
\]

**Proof.** Suppose a party \(B\), supported by \(S_B\), receives

\[
t_B<\min\{|B|,d(|S_B|)\}
\]

seats. Some candidate of \(B\) is unelected, and all its supporters have both individual and collective representation \(t_B\). Thus \(S_B\) violates (2) and (3).

Conversely, suppose \(W\in L_D(I)\). Any group \(S\) approving a common unelected candidate belongs to the supporters of one party \(B\). Because \(B\) is not fully elected, its lower-quota requirement implies

\[
t_B\ge d(|S_B|)\ge d(|S|).
\]

Every member of \(S\), and their union of approved winners, has representation \(t_B\). Hence neither condition is violated. ∎

#### Lemma 2: canonical axiom satisfaction

\(D_P\) satisfies independence of losers, monotonicity, robustness, and Droop lower quota. \(D_E\) additionally satisfies independence of approval swaps.

**Proof.** Use the voter sets violating (2) or (3) as natural witnesses.

Deleting losers cannot create a common unelected candidate previously absent. Adding winner approvals cannot decrease collective or individual representation. After a robustness operation, a changed voter approves no unelected candidate, so any new alleged witness consists entirely of unchanged voters and was already a witness before the operation.

For \(D_E\), the witness condition depends only on unelected approvals and the individual counts \(t_i\), so approval swaps preserve it. Droop lower quota follows from Lemma 1. ∎

#### Lemma 3: refinement into Droop-PJR+

If \(f\) satisfies the four axioms in part 1, then \(f\subseteq D_P\).

**Proof.** Suppose \(W\in f(I)\) but \(W\notin D_P(I)\). Choose a nonempty group \(S\) and a common unelected candidate \(c\) witnessing the violation. Put

\[
U=U_W(S),\qquad t=|U|<d(|S|).
\]

In particular, \(t<k\).

Perform the following operations:

1. Delete every loser other than \(c\).
2. Add winner approvals so that every voter in \(S\) approves all of \(U\).
3. For each voter outside \(S\), first replace their ballot by the empty ballot and then add all candidates in \(W\setminus U\).

Each operation preserves \(W\in f\). The resulting election has parties

\[
U\cup\{c\},
\qquad
W\setminus U,
\]

supported respectively by \(S\) and its complement. The second party is nonempty because \(t<k\).

The first party has \(t+1\) candidates and Droop entitlement at least \(t+1\). Its capped lower quota is therefore \(t+1\), but \(W\) elects only \(t\) of its candidates. This contradicts Droop lower quota. ∎

#### Lemma 4: approval swaps strengthen the refinement to Droop-EJR+

If \(f\subseteq D_P\) and \(f\) satisfies independence of approval swaps, then \(f\subseteq D_E\).

**Proof.** Suppose \(W\in f(I)\) but a group \(S\), approving a common loser \(c\), violates (3). Thus

\[
r:=\max_{i\in S}|A_i\cap W|<d(|S|).
\]

Fix an ordering of \(W\). For every \(i\in S\), replace \(A_i\cap W\) by the prefix of this ordering of the same cardinality. Preserve all unelected approvals and all other voters.

Approval-swap independence preserves acceptance of \(W\). The modified group still approves \(c\), but its collectively approved winners now form a prefix of length \(r\). Consequently it violates (2), contradicting \(f\subseteq D_P\). ∎

Lemmas 2–4 prove parts 1 and 2.

#### Lemma 5: consequences of local witnesses

Every witness-based notion satisfies independence of losers. If its witness function is cohesive, it also satisfies robustness.

**Proof.** If deleting a loser made an accepted committee unacceptable, a witness in the reduced election would locally embed by the identity into the original election. It would therefore already have been a witness there.

For robustness, suppose a witness appeared after changing some ballots to subsets of their previously approved winners. Cohesiveness supplies a common unelected candidate. No changed voter can belong to this witness, so all witness ballots are unchanged. Again the identity local embedding transfers the witness to the original election, a contradiction. ∎

#### Lemma 6: a party-list completion

Let \(S\ne\varnothing\), and suppose every voter in \(S\) has the same nonempty ballot \(B\). If

\[
|W\cap B|\ge d(|S|),
\tag{7}
\]

there is a party-list election locally preserving \((S,W)\) in which \(W\) satisfies Droop lower quota.

**Proof.** Restrict the candidate set to \(W\cup B\).

If \(W\setminus B\ne\varnothing\), let every voter outside \(S\) approve \(W\setminus B\). The two parties are \(B\) and \(W\setminus B\). Condition (7) meets the first party’s capped quota. The second party is fully elected.

If \(W\subseteq B\), let every voter approve \(B\). This is a one-party election, and \(W\) elects \(k=d(n)\) candidates from that party.

In either case, ballots within \(S\) and the committee remain unchanged. Thus the identity supplies the required local embedding. ∎

#### Lemma 7: coarsening of Droop-EJR+

Under the hypotheses of part 3, \(D_E\subseteq f\).

**Proof.** Suppose \(W\in D_E(I)\) but \(W\notin f(I)\). Choose a witness \(S\in w(I,W)\). Cohesiveness supplies a common loser.

Let \(d=d(|S|)\). If \(d>0\), condition (3) supplies \(i\in S\) with

\[
|A_i\cap W|\ge d.
\]

If \(d=0\), choose any \(i\in S\); the same inequality holds.

By individual discontentment, \(S\) remains a witness after all voters in \(S\) adopt ballot \(A_i\). Apply Lemma 6 with \(B=A_i\). Locality transfers the witness to a party-list election in which \(W\) satisfies Droop lower quota.

The lower-quota extension property accepts \(W\) in that election, while the transferred witness rejects it. Contradiction. ∎

#### Lemma 8: coarsening of Droop-PJR+

Under the hypotheses of part 4, \(D_P\subseteq f\).

**Proof.** Suppose \(W\in D_P(I)\setminus f(I)\), and choose a witness \(S\). Let

\[
B=\bigcup_{i\in S}A_i.
\]

Cohesiveness gives a common loser, so condition (2) yields

\[
|W\cap B|\ge d(|S|).
\]

Merge-proofness preserves \(S\) as a witness when all its members adopt \(B\). Lemma 6 then gives a party-list completion satisfying Droop lower quota. Locality preserves the witness, contradicting the extension property exactly as in Lemma 7. ∎

#### Completing the exact characterizations

For (4), Lemma 7 gives \(D_E\subseteq f\). Lemma 5 supplies independence of losers and robustness. Part 2 therefore gives \(f\subseteq D_E\).

For (5), Lemma 8 gives \(D_P\subseteq f\). Lemma 5 supplies independence of losers and robustness, and part 1 gives \(f\subseteq D_P\).

Conversely, the canonical notions satisfy the required ordinary axioms by Lemma 2 and the extension property by Lemma 1. Their natural witness functions are local: local embeddings preserve the common loser, group size, and relevant representation counts.

For \(D_E\), copying any witness member’s ballot preserves the common loser and the deficient individual count. Hence its natural witness function satisfies individual discontentment.

For \(D_P\), merging approvals within a witness preserves its union of approved winners and retains its common loser. Hence its natural witness function is merge-proof.

This proves both equivalences. ∎

### 3.4 Nonemptiness

For completeness, the characterized notions are satisfiable.

**PROVED:** Every global PAV maximizer belongs to \(D_E\), and therefore to \(D_P\).

**Proof.** Write

\[
H_0=0,\qquad H_t=\sum_{j=1}^t\frac1j,
\qquad
\Phi(W)=\sum_{i\in N}H_{|A_i\cap W|}.
\]

Choose a size-\(k\) committee \(W\) maximizing \(\Phi\). For a loser \(c\), let

\[
g=\Phi(W\cup\{c\})-\Phi(W)
=\sum_{i:\,c\in A_i}\frac1{|A_i\cap W|+1}.
\]

In \(W\cup\{c\}\), let \(L_a\) be the PAV-score loss from deleting \(a\). Optimality of \(W\) gives \(L_a\ge g\) for every \(a\in W\), while \(L_c=g\).

Each voter approving at least one member of \(W\cup\{c\}\) contributes exactly one to the sum of deletion losses. Hence

\[
(k+1)g
\le \sum_{a\in W\cup\{c\}}L_a
\le n.
\tag{8}
\]

If \(W\) violated Droop-EJR+, some group \(S\) approving \(c\) and some \(\ell\in[k]\) would satisfy

\[
|S|>\frac{\ell n}{k+1},
\qquad
|A_i\cap W|\le\ell-1\quad(i\in S).
\]

Then

\[
g\ge\frac{|S|}{\ell}>\frac n{k+1},
\]

contradicting (8). ∎

## 4. Computational verification

**COMPUTED:** All constructions used above were tested before writing the proof on every labeled approval profile and every nonempty committee in the range

\[
1\le n,m\le4,\qquad nm\le12.
\]

Empty approval ballots were included.

Two separately written exact implementations were used:

- `droop_check.py`: bitmask representations and integer quota comparisons.
- `droop_pav_check.py`: sets, explicit \(\ell\)-threshold tests, and rational arithmetic; it imports no code from the first checker.

They agreed on:

| Quantity | Count |
|---|---:|
| Approval profiles | 9,418 |
| Profile–committee pairs | 99,330 |
| Droop-PJR+ accepted pairs | 83,500 |
| Droop-EJR+ accepted pairs | 80,344 |

The first implementation also checked:

| Construction or operation | Cases |
|---|---:|
| PJR refinement party-list construction | 23,274 |
| EJR nested-prefix construction | 27,678 |
| EJR coarsening party-list construction | 250,752 |
| PJR coarsening party-list construction | 271,284 |
| Elementary monotonicity, robustness and swap operations | 2,053,074 |
| Loser deletions | 165,104 |
| Natural EJR witness cloning | 60,748 |
| Natural PJR witness merging | 21,732 |
| Party-list equivalence | 6,095 |

The independent implementation checked **44,724 PAV-maximizing committees** and **64,827 exact add-one/delete-one certificates**. All reported checks had **zero failures**.

These finite checks support the constructions; the universal result follows from the proof.

Reproduction commands, run serially in the working folder:

```sh
python3 droop_check.py
python3 droop_pav_check.py
```

Results are in `droop_check_results.json` and `droop_pav_check_results.json`. `artifact_sha256.json` records hashes of nine core artifacts; the final integrity check matched all nine. The recorded peak resident memory of every computation was below 80 MB.
