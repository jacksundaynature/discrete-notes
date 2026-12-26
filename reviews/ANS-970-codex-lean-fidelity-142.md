# ANS-970 — Lean fidelity and final-text review of report 142

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the second fixed text of [AMR-2026-142](../papers/schur-numbers-single-green-equation/paper.md); line numbers refer to it. The changes it asks for (two comments in the Lean file, two places in the README and the sentences on review status) were made afterwards and not reviewed again. In this copy the request number in the title is replaced. Apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `d821f90ba0f9c86cd1d40196e1220ff6dd59d6b112240bd75140cb81a1ca8141`.

**Overall verdict.** The Lean statements and the proof that the mask checker yields a valid colouring are **ADEQUATE**. Two comments overstate what the checker verifies. The formal conclusions are sound. The revised earlier-work paragraph closes the gap in ANS-959. All requested text changes are **CORRECT** for the frozen snapshot, with a review-history update needed when this answer is incorporated.

I verified all 24 entries in the top-level checksum manifest and both entries in the Lean manifest. I read the Lean source without compiling it. The axiom lists and resource measurements below come from the existing run records. I independently checked the finite witnesses and the position-1 claim.

Line numbers refer to the final `paper.md`, `lean/SingleGreenAll.lean` and `lean/README.md`. Source references use the supplied v1 `main.tex` of Ahmed, Boza and Revuelta.

## A. Lean fidelity

| Item | Verdict | Lines |
|---|---|---|
| `Color`, colouring domain, repeated variables | **ADEQUATE** | Lean 13–14, 118–125, 170–175 |
| Red, blue and green conditions, bounds and coefficient | **ADEQUATE** | Lean 118–125, 170–175 |
| Theorem 1 construction and its threshold consequence | **ADEQUATE** | Lean 17–142, paper 17, 41 |
| `check`, `greenOK`, `wordCol`, `passes_of_check` | **ADEQUATE** for soundness | Lean 156–245 |
| Claims of partition and exact complement in comments | **HARMFUL DIFFERENCE** if read as specifications of the Boolean functions | Lean 154–155, 165 |
| Finite words and the negative part of Theorem 2 | **ADEQUATE** | Lean 250–371, 376–431 |
| `S k` against source Theorem 1.1 | **ADEQUATE** | Lean 373–374, source 84–92 |
| Lean README and §5 Lean paragraph | **ADEQUATE** for mathematical scope and reported checking method | Lean README 3–24, paper 79 |
| Top-level README | **ADEQUATE** in context, with a scope clarification below | README 6–9 |

### A1. Definitions and theorems — ADEQUATE, proved

The source allows empty colour classes and repeated variables (source 50–59, 67–73, 145–150). The three constructors of `Color` give exactly the labelled choices. A function \(\mathbb N\to\mathrm{Color}\) restricts to \([N]\), and any colouring of \([N]\) extends arbitrarily outside it.

In both theorem statements, the lower bounds exclude zero. The red and blue clauses separately forbid a monochromatic \(x,y,x+y\), including \(x=y\). The green clause forbids a monochromatic \(x,y,z,x+y+(k-2)z\), with all coincidences allowed. Since \(k\ge3\), the coefficient is positive and the bound on the result bounds every input by \(N\). The use of natural-number subtraction is exact throughout the claimed ranges. In particular, the formalization needs no extra upper-bound hypotheses on the inputs.

`single_equation_fails` spells out `Passes k (10*k-19)` directly. For the rotation proof, put \(m=k-2\ge48\), \(q=2m\) and \(a=2\lfloor(m+5)/12\rfloor+1\). Then \(a\) is odd and \(m\le6a<m+12\). Hence \(24a<4m+48\le5m\), giving exactly the half-open window \(1/12\le a/q<5/48\). The residue inequalities preserve the arc endpoints. Positivity gives \(mz\le10m-1\), hence \(z\le9\). The even possibilities lie outside green. For odd \(z\), \(mza\bmod 2m=m\), so the sum of two green points is translated by half a turn into \([1/6,5/6)\). This proves the required exclusion, including the endpoints.

The formal conclusion is the colouring assertion. Restriction to shorter intervals gives \(U_k\ge10k-18\), and \(10k-19\ge9k-4\ge S_k\) follows from the source formula for \(k\ge50\). The file has no definition of \(U_k\) or theorem identifying the full Schur threshold. The report’s “proves Theorem 1” is adequate shorthand for the construction and its immediate paper consequence. For literal precision, use “proves the colouring assertion of Theorem 1.”

### A2. Mask checker — ADEQUATE, proved

For a mask \(C\), write \([C]\) for the set of its set-bit indices. The shifts operate on unbounded natural numbers. If \(y\in[C]\), then \(y+x\in[C\ll x]\). Thus \((C\ll x)\mathbin{\&}D=0\) excludes \(y+x\in[D]\). This is `no_common` at lines 177–180.

The fold at line 157 inserts \(G\ll x\) for every \(x\in[G]\cap[0,N]\). Bitwise OR preserves all previously inserted bits. Consequently every required pair sum \(y+x\) occurs in the accumulator, including doubles (182–202). The final check for \(z\in[G]\cap[0,N]\) excludes any such sum shifted by \((k-2)z\) from \(G\). The two analogous single shifts handle red and blue.

The potentially delicate point is coverage. `wordCol` gives priority to red, then blue, then green. On \([N]\), `greenOK` ensures that a point receiving green has its green bit set. Thus the actual three classes are subsets of the respective masks. Every violation in the colouring would also be a violation in the masks. Lines 211–245 prove precisely these implications, using \(3\le k\) to establish \(z\le(k-2)z\le N\). Testing index zero and inspecting bits above \(N\) can impose extra restrictions on a certificate without admitting a false witness.

**Documentation counterexample, lines 154–155 and 165.** The comments say “The three masks partition” and “`G` must be exactly” the complement. Take \(k=3,\ N=1,\ R=B=G=2\). All three masks contain position 1. Both `check 1 1 2 2 2` and `greenOK 1 2 2 2` return true. `wordCol` assigns red to 1. Also, `check` alone accepts three empty masks for every \(N\). The two comments therefore describe stronger properties than the predicates enforce. The soundness theorem uses only coverage and containment.

Suggested replacements for the comments:

- **Lines 154–155.** “Check the red and blue sum exclusions and the green \(x+y+mz=t\) exclusion on the supplied masks. Coverage is checked separately by `greenOK`.”
- **Line 165.** “Every position from 1 through \(N\) must occur in at least one mask. `wordCol` resolves overlaps by priority.”

### A3. Finite cases, formula and assembly

**ADEQUATE — numerical verification.** I decoded the three decimal masks in every `word_k` declaration at lines 250–371. For \(6\le k\le9\) and \(13\le k\le49\), all **41** triples were disjoint and covered exactly bits \(1,\ldots,S_k\). Their **10,421** letters matched `output/words.txt` position by position. I independently tested the ordinary integer sums \(x+y\) against each red and blue set and \(x+y+(k-2)z\) against each green set, allowing repetitions. There were zero violations. The all-green negative control at lines 247–248 also has the direct witness \(1+1+10\cdot1=12\le30\).

**ADEQUATE — proved.** Source Theorem 1.1, lines 84–92, gives \(9k-5\) for \(k\equiv1\pmod5\) and \(9k-4\) otherwise, for every \(k\ge2\). Lean lines 373–374 agree exactly on that domain. `Passes.mono` restricts a witness to a shorter interval. Lines 382–431 cover precisely \(6,\ldots,49\) with 10, 11 and 12 excluded by hypotheses, then restrict the rotation witness for every \(k\ge50\). Thus `single_equation_fails_all` gives the required witness on the numerical interval \([S_k]\). Identifying that length with the full threshold uses source Theorem 1.1. The formalization covers the entire negative threshold direction of Theorem 2.

### A4. README and §5 — ADEQUATE

`lean/README.md` lines 3–22 and `paper.md` line 79 accurately identify the two results, the finite certificates, the definition of `S`, and the scope of the remaining computations. The only import is `Mathlib.Tactic`. The finite certificates use `by decide` for both Boolean obligations. The file has no `sorry`, `native_decide` or added axiom. The two `#print axioms` commands at lines 435–436 correspond to the existing output listing only `propext`, `Classical.choice` and `Quot.sound` for each theorem. The source alongside that output is byte-identical to the frozen file. The recorded toolchain and Mathlib metadata support v4.33.1, and the recorded run supports the README’s approximate resource description. I did not independently measure compilation.

Two editorial refinements would make the package easier to read:

- In the top-level README, line 8, spell out “for every \(k\ge6\) except \(10,11,12\)” so the exception set is visible there. Line 6’s “repeats everything” now needs the qualifier “repeats the computations in §§3–5.” The Lean command is separate.
- `lean/README.md` line 24 describes the review status before this review. Update it together with the status statements below.

## B. Changes after ANS-959

I compared the first and final fixed texts. The earlier-work paragraph moved from **line 81 to line 83** when the Lean paragraph was inserted. Line 81 is now the §6 heading.

| Change | Verdict | Basis |
|---|---|---|
| Earlier work, §6, line 83 | **CORRECT** | Source lines 126–139 give both purposes, \(j\in\{1,3\}\), \(j\le k-1\), and omission of zero coefficients. Lines 145–171 restrict the minimum to partitions with at most three parts. Lines 1584–1587 ask about the remaining \(k\ge6\). The revised paragraph restores all three qualifications and limits the search claim. |
| Title, line 1 | **CORRECT** | \(3\le k\le5\) agrees with the domain of Theorem 2 at line 19 and removes the ambiguity at \(k=2\). “Works” refers to the threshold, as the abstract explains. |
| Position 1, §4, line 50 | **CORRECT** | Independent exhaustive checks below give zero passing words with 1 green in all six cases. The red/blue interchange consequently gives exactly two labelled words per retained representative. |
| Three summand variables, §1, line 21 | **CORRECT** | Source lines 159–171 and 1535–1541 give the stated minima under this restriction. The right-hand side is excluded from the count of summand variables. |
| Status, line 5 | **CORRECT** for the pre-review snapshot | ANS-959 supports the verdict and correction. Section 7 records that review. The corrected earlier-work paragraph itself is in §6. The Lean scope agrees with §5, subject to the distinction between the construction and its threshold consequence. The review-status sentence now needs updating. |
| §5, lines 71–79 | **CORRECT** | The new Lean paragraph accurately describes the proved range, kernel checks, formula and omissions, as detailed in A. The computational controls at lines 73–77 were already in the first text. |
| §7, lines 85–87 | **CORRECT** as a history of ANS-959 | The prior report records the six nonexistence cases, six counts, surplus, 41 words, scope gap, title and symmetry recommendations, and incomplete search. I verified the included report against the original after accounting for the editorial note and final newline. The sentence about subsequent review now needs updating. |

**Numerical check of §4.** I fixed position 1 green and searched all remaining labelled possibilities. For each colour I formed the sets of distinct positions used by each forbidden equation, including equations with repeated summands. Whenever all but one position of such a set had the specified colour, I excluded that colour at the last position. A completed monochromatic set or an empty domain closes the branch. I forced singleton domains and branched over every remaining colour at the first undecided position. Each exclusion follows from an actual forbidden equation, and the branches exhaust the surviving assignments.

| \(k\) | \(S_k-1\) | Passing colourings with 1 green |
|---:|---:|---:|
| 3 | 22 | 0 |
| 4 | 31 | 0 |
| 5 | 40 | 0 |
| 10 | 85 | 0 |
| 11 | 93 | 0 |
| 12 | 103 | 0 |

Every product in the second method is nonempty and consists entirely of passing words with 1 nonred (`programs/cubes.py` lines 31–57 and `programs/sat.py` lines 11–26). A green option at position 1 would produce a word excluded by the table. Thus every product fixes 1 blue. The sentence at line 50 supplies the missing justification for doubling.

**Review-history update.** At `paper.md` lines 5 and 87, `lean/README.md` line 24 and the editorial note in the bundled ANS-959, date the earlier statements about review coverage or replace them with the following sentence.

> A second AI review (ANS-970) checked the revised passages and the fidelity of the Lean statements by reading the source without recompiling it. It confirmed the mathematical statements and identified two comments that overstate the mask checks.

The scope gap in ANS-959 is closed. The mask comments require a documentation correction. No change to either theorem or to the checker proof is needed.
