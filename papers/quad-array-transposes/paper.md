# The transpose of a non-trivial quad array is never a quad array

2026-12-26 (version 2). Version 2 adds a Lean 4 proof of Theorem 1, Corollary 2 and Remarks 3 and 4 (`lean/`); the statements and proofs in this text are unchanged. In Section 5 the sentence on code search was updated.

> **Status.** AMR-2026-175. Written by an AI system (Anthropic Claude), which also found the proof. A review by OpenAI Codex ([ANS-1003](../../reviews/ANS-1003-codex-review-quadarray-175.md)) of an earlier draft of version 1 found Theorem 1, Corollary 2 and Remark 3 proved, reproduced the numbers of Section 4 with its own programs, and withdrew no claim. The wording changes that it recommended (Abstract, Sections 1 and 4) and the other small edits made afterwards were not reviewed again. Theorem 1, Corollary 2 (for parameters, for arrays and for unordered arrays), Remark 3, Remark 4 and the statement that the array of Figure 1 of the source is a quad array have a Lean proof (folder [lean/](lean/README.md)). Another instance of Claude compiled the file again, and Codex found its statements faithful to this text and to the source ([ANS-1020](../../reviews/ANS-1020-codex-lean-fidelity-175.md)). The other computations of Section 4 are not formalized. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 5 says what was searched. The proof is short and elementary: it uses only the divisibility conditions on the parameters.

## Abstract

Gordeev and Öhman define quad arrays, which are triple arrays with one more intersection property, and ask whether the transpose of a quad array can also be a quad array. For non-trivial arrays the answer is no. This follows from the admissibility conditions on the parameters alone: no non-trivial parameter set is admissible for quad arrays in both orientations. The authors had checked this by computer, for non-trivial parameters, for replication numbers $`e\le10^5`$. The trivial triple arrays (Youden rectangles, Latin squares, arrays without repeated symbols) are quad arrays in both orientations.

## 1 The question

The definitions are those of Gordeev and Öhman [GÖ]. We give the numbers of the arXiv version 2 and, in brackets, those of the journal version; we compared the two texts and found the definitions and the question the same.

An $`r\times c`$ array on $`v`$ symbols is *binary* if no symbol is repeated in a row or column, and *equireplicate* if every symbol occurs the same number $`e`$ of times; then $`e=rc/v`$. An $`(r\times c,v)`$-*triple array* (Definition 2.5 [6]) is a binary equireplicate array in which any row and column have $`\lambda_{rc}`$ common symbols, any two distinct rows have $`\lambda_{rr}`$, and any two distinct columns have $`\lambda_{cc}`$. It is *non-trivial* if $`\max(r,c)\lt v\lt rc`$; the source says that it generally considers only these. A parameter set is *admissible for triple arrays* if

```math
rc\equiv0\pmod v,\qquad c(e-1)\equiv0\pmod{r-1},\qquad r(e-1)\equiv0\pmod{c-1}.
```

A *quad array* (Definition 5.8 [26]) is a triple array that satisfies, for some integer $`\lambda_{rrc}`$,

> "(RRC) any triple of two distinct rows and a column shares $`\lambda_{rrc}`$ common symbols."

Then $`\lambda_{rrc}=e(e-1)/(r-1)`$, equation (4) there. (Fix a column. Each of its $`r`$ symbols lies in $`\binom e2`$ pairs of rows, and there are $`\binom r2`$ pairs.) A parameter set is *admissible for quad arrays* "if it is admissible for triple arrays and $`\lambda_{rrc}`$ is an integer".

Question 9.6 [59] is:

> "Can the transpose of a quad array also be a quad array?"

The authors add: "One way to answer Question 9.6 in the negative is to show that there are no parameter sets that are admissible both for a quad array and the transpose of a quad array. We have checked computationally by exhaustive generation of admissible parameters that there are no parameter sets admissible for quad arrays in both orientations for $`e\le10^5`$." Here the convention of the source applies that only non-trivial arrays are considered; for trivial parameters the statement fails (Remark 3).

They prove the corresponding statement for resolvable triple arrays (Lemma 5.5 [23]), where $`e`$ divides $`c`$ in one orientation and $`r`$ in the other. For quad arrays $`e\mid rc`$ is guaranteed, but admissibility requires neither $`e\mid r`$ nor $`e\mid c`$: the parameters $`(16\times9,24)`$ are admissible for quad arrays with $`e=6`$. (The source reports that no unordered quad array with these parameters exists.)

## 2 The result

**Theorem 1.** *There are no positive integers $`r,c,e`$ with $`1\lt e\lt\min(r,c)`$, $`e\mid rc`$, $`(r-1)\mid e(e-1)`$ and $`(c-1)\mid e(e-1)`$.*

**Corollary 2.** *No non-trivial parameter set is admissible for quad arrays in both orientations. So the transpose of a non-trivial quad array is not a quad array.*

*Proof of Corollary 2.* Let $`(r\times c,v)`$ be non-trivial and $`e=rc/v`$. Since $`v\lt rc`$ we have $`e\gt1`$, and since $`v\gt\max(r,c)`$ we have $`e\lt\min(r,c)`$. The number $`e`$ is an integer, and $`e\mid rc`$ because $`rc/e=v`$. Admissibility for quad arrays gives $`(r-1)\mid e(e-1)`$. The transpose has the parameters $`(c\times r,v)`$ and the same $`e`$, so admissibility of the transpose gives $`(c-1)\mid e(e-1)`$. This contradicts Theorem 1. $`\square`$

The triple array conditions $`c(e-1)\equiv0`$ and $`r(e-1)\equiv0`$ are not used. The same argument covers unordered quad arrays (Definition 5.8), because their parameters satisfy the same conditions.

**Remark 3 (trivial arrays).** *A trivial triple array with $`r,c\ge2`$ is a quad array, and so is its transpose.* If $`v=rc`$, no symbol is repeated and two distinct rows and a column, or two distinct columns and a row, have no common symbol. If $`v=c`$, every row contains all symbols, so $`|R_i\cap R_s\cap C_j|=|C_j|=r`$ and $`|C_j\cap C_t\cap R_i|=|C_j\cap C_t|=\lambda_{cc}`$. The case $`v=r`$ is the transpose of this. So a triple array with $`r,c\ge2`$ is a quad array in both orientations if and only if it is trivial, and the restriction to non-trivial arrays in Corollary 2 is necessary.

## 3 Proof of Theorem 1

Suppose that $`r,c,e`$ satisfy the conditions. Let $`e_1=\gcd(e,r)`$ and $`e=e_1e_2`$.

*Step 1: $`e_2\mid c`$.* Write $`r=e_1r'`$; then $`\gcd(e_2,r')=1`$. From $`e_1e_2\mid e_1r'c`$ we get $`e_2\mid r'c`$, hence $`e_2\mid c`$.

*Step 2.* Since $`e_1\mid r`$, the numbers $`r-1`$ and $`e_1`$ are coprime, so $`(r-1)\mid e_1e_2(e-1)`$ gives $`(r-1)\mid e_2(e-1)`$. In the same way $`e_2\mid c`$ gives $`(c-1)\mid e_1(e-1)`$. Write

```math
(r-1)X=e_2(e-1),\qquad (c-1)Y=e_1(e-1).
```

*Step 3: $`e_2\gt e_1`$.* As $`e\gt1`$, $`X`$ is positive; as $`r-1\gt e-1`$, $`X\lt e_2`$. Modulo $`e_1`$ we have $`r\equiv e\equiv0`$, so the first equation gives $`X\equiv e_2\pmod{e_1}`$. So $`e_2-X`$ is a positive multiple of $`e_1`$, and $`e_2\gt e_2-X\ge e_1`$.

*Step 4: $`e_1\gt e_2`$.* As $`c-1\gt e-1`$, we have $`0\lt Y\lt e_1`$. Modulo $`e_2`$ we have $`c\equiv e\equiv0`$, so $`Y\equiv e_1\pmod{e_2}`$, and as before $`e_1\gt e_2`$.

Steps 3 and 4 contradict each other. $`\square`$

**Remark 4.** The condition $`e\mid rc`$ cannot be dropped: $`(r,c,e)=(7,4,3)`$ satisfies all the others. Theorem 1 says nothing about Question 9.7 [60] of the source, whether every quad array is resolvable.

## 4 Computation

The proofs do not use a computer. `run_checks.sh` (a few seconds; output in `data/logs/run_checks.log`) does the following.

- `programs/check.py` tests the admissibility conditions exactly as defined in the source for all $`2\le r,c\le400`$. Of the non-trivial parameter sets, $`275`$ are admissible for quad arrays and none is admissible in both orientations. As a control, all $`162{,}336`$ trivial parameter sets in this range are admissible in both orientations.
- `programs/params.cpp` counts, up to interchange of $`r`$ and $`c`$ and including $`r=c`$, all pairs $`r,c\gt e`$ with $`(r-1)\mid e(e-1)`$ and $`(c-1)\mid e(e-1)`$ for $`2\le e\le10^5`$: there are $`241{,}897{,}673`$, and none has $`e\mid rc`$. This agrees with the computation reported in the source.
- `check.py` also counts the intersections in four arrays. The $`(4\times9,12)`$-triple array of Figure 1 of the source has $`\lambda_{rrc}=2`$, while two columns and a row share $`0`$ or $`1`$ symbols, so its transpose is not a quad array. A $`(3\times7,7)`$ Youden rectangle, a Latin square of order $`5`$ and a $`3\times4`$ array with $`12`$ different symbols are quad arrays in both orientations.

## 5 Related work and search

Searches on 2026-12-26:

- the arXiv listing of "triple array(s)" and "quad array(s)";
- DataCite, by the words of the question and by the authors' names;
- Crossref, for the journal version of [GÖ];
- Semantic Scholar: one paper citing [GÖ], namely [BB], and one citing [BB], on near triple arrays (arXiv:2609.23584); its text does not mention quad arrays;
- one web search;
- issues and pull requests, for "triple array" and the arXiv number, in aadrianvv/kiwi-math-slopdrop, the-omega-institute/trureturing, lefttosolve2/open-math-agents, AccelerateHumanity/open-math-swarm, Okidoki9903/unsolved-science, google-deepmind/formal-papers-2025 and -2026, blakestone-x/math and aomussi/ai-math-open-problems.

We found no answer to Question 9.6. Other questions of [GÖ] have been taken up: Bagchi and Bagchi [BB] prove Conjecture 9.1 [54] for odd prime powers, and a figshare record [Ha] gives a $`(13\times40,130)`$-triple array for Problem 9.3 [56]; neither is used here. OpenAlex refused our requests because of its rate limit, and a code search over all of GitHub for the arXiv number 2512.08681 (2026-12-26) had no hits. The search was limited, and we do not claim that the result is new.

## References

- [GÖ] A. Gordeev, L.-D. Öhman, *Resolvable triple arrays*, arXiv:2512.08681v2 (2026); Electron. J. Combin. 33(2) (2026), #P2.35, doi:10.37236/14977.
- [BB] S. Bagchi, B. Bagchi, *Triple arrays from ovals in finite projective planes*, arXiv:2607.20275v3 (2026).
- [Ha] M. Hannachi, *An explicit cyclic construction of a (13 × 40, 130) triple array: a solution to Problem 56*, figshare (2026), doi:10.6084/m9.figshare.35394901.
