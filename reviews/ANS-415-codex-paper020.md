# ANS-415: Confirmation review of AMR-2026-020

**Verdict:** The counterexample and both theorems are **CORRECT**. The supplied certificates establish the stated minima for vertical periods \(1\) through \(9\).

**Required before publication:** repair the certificate checker’s input validation, qualify two descriptions of the literature searches, and update the checker’s recorded hash. The frozen checker accepts demonstrably false certificates, although its graph construction and its verification of the supplied certificates are correct.

All line references below refer to the frozen files. Paths are relative to `papers/maximal-bar-packings/`, unless stated otherwise.

## 1. Mathematical statements

| Item | Verdict | Finding |
|---|---|---|
| Section 1: definitions, lines 13–15 | **CORRECT** | Maximality is equivalent to forbidding empty horizontal and vertical triples. The lower-limit density convention is explicit. Goddard’s conjectured value specializes to \(3/5\). |
| Theorem 1, lines 17–25 | **CORRECT — proved** | The construction gives disjoint bars, maximality, the stated periods, and density \(16/27=3/5-1/135\). |
| Section 2: word, formula, bar sets and first table, lines 41–76 | **CORRECT** | All listed residues agree with the word. The horizontal and vertical triples are pairwise disjoint and cover exactly its 48 occupied residues. |
| Section 2: density and maximality, lines 78–96 | **CORRECT — proved** | Every row has 48 occupied residues per 81 cells. Neither the cyclic row word nor any of the nine displayed column words contains an empty triple. Every entry in the column table agrees with formula (1). |
| Section 2: periods and fundamental area, lines 98–100 | **CORRECT — proved** | The displayed lattice has index 81. The word has least period 81, giving least pure horizontal and vertical periods 81 and 9. The equation \(81k=16n\) correctly implies \(81\mid n\) for a packing of this exact density. |
| Section 3: picture and examples, lines 104–127 | **CORRECT** | The picture agrees with formula (1). Both examples of bars crossing or meeting its boundary are correct. The phase-0 and phase-2 rows have disjoint empty-position sets. |
| Section 4.1, line 133 | **CORRECT — proved** | The constructions attain every stated upper bound. For each odd height \(3,5,7\), every cyclic row triple contains phases 0 and 2. |
| Section 4.2: states and transitions, lines 137–145 | **CORRECT** | The five digits contain the required horizontal continuation and empty-suffix information. The cyclic vertical conditions are correct, including heights 1 and 2. |
| Section 4.2: rotation quotient, line 145 | **CORRECT** | Rotation preserves transitions and column costs. Checking transitions from each representative suffices. |
| Section 4.2: potential lemma, lines 147–158 | **CORRECT — proved** | The telescoping inequality gives a uniform bound on every \(h\times T\) strip. The square argument proves the bound for the lower-limit density of Section 1. |
| Section 4.3: table and Theorem 2, lines 162–176 | **CORRECT — computer-assisted proof** | All nine state counts, transition counts and certificates were independently reproduced and checked. The upper bounds match. |
| Height 10, line 178 | **CORRECT — exact computation** | Regeneration produced the previous certificate exactly; the repaired checker verified its 623,319 states and 23,211,333 transitions. No attainment is asserted. |
| Section 4.4, lines 182–191 | **CORRECT for the specified artifacts and controls** | The stated mutation controls all succeeded. General acceptance of arbitrary certificates needs the repair below. |

### Details of the reduction

For \(h\le2\), a vertical bar would overlap its distinct translate by \((0,h)\). Thus a packing invariant under that translation cannot contain a vertical bar. The explicit exclusion in the checker is necessary and correct.

For \(h\ge3\), a set of vertical cells is permissible precisely when its row residues can be partitioned into disjoint cyclic triples. This includes triples crossing the cyclic boundary. A completely vertical column is permissible precisely when \(3\mid h\).

The rotation quotient does not weaken the lower-bound argument. Define the potential of an unquotiented state to be the potential of its rotation representative. Rotate any transition so its source is the representative. Its destination has the same representative and its covered-cell count is unchanged, so the checked inequality applies to the original transition.

Finally, write \(R=\max\Phi-\min\Phi\). Summing the edge inequalities gives
\[
qN_{\mathrm{strip}}\ge phT-R.
\]
A square of side \(M=2n+1\) contains \(K=\lfloor M/h\rfloor\) complete strips of height \(h\). Hence
\[
N_{\mathrm{square}}\ge
\frac{K(phM-R)}q.
\]
After division by \(M^2\), the right-hand side tends to \(p/q\). This proves the claimed lower bound for the liminf, without assuming a horizontal period.

## 2. Programs and numerical verification

### Graph construction: CORRECT

In `programs/check_certificate.cpp`:

- Lines 19–21 implement cyclic empty-triple exclusion, including repeated row residues at heights 1 and 2.
- Lines 24–28 generate exactly the unions of disjoint cyclic vertical triples.
- Lines 31–45 implement the horizontal continuation, horizontal start, vertical-cell and empty-cell rules.
- Lines 55–62 enumerate the rotation representatives and exclude states whose empty rows contain a cyclic triple.

I wrote a fresh implementation that chooses new empty-row and horizontal-start masks, then tests the remaining vertical mask by exact cover anchored at its first occupied row.

For every \(h=1,\ldots,9\), its complete edge multiset agreed with both:

1. the saved transfer graph underlying ANS-403; and
2. an instrumented copy of the frozen checker.

The comparison included destinations, covered-cell counts and multiplicities, rather than only total edge counts.

### Certificate runs

The unmodified checker accepted all supplied certificates with exit code 0 and minimum slack 0:

| \(h\) | Bound | States | Transitions |
|---:|:---:|---:|---:|
| 1 | \(1\) | 3 | 3 |
| 2 | \(3/5\) | 12 | 21 |
| 3 | \(3/5\) | 41 | 116 |
| 4 | \(3/5\) | 135 | 577 |
| 5 | \(3/5\) | 501 | 3,080 |
| 6 | \(3/5\) | 2,021 | 17,840 |
| 7 | \(3/5\) | 8,145 | 102,425 |
| 8 | \(3/5\) | 34,155 | 618,052 |
| 9 | \(16/27\) | 144,865 | 3,757,391 |

The `corrupt` controls for \(h=2,5,9\) were rejected with exit code 1.

`verify_pattern.py` was run once and returned `ALL OK`, exit code 0. It verified:

- the word, bar lists and picture;
- 144 bars covering 432 of 729 picture cells;
- rejection of all 162 word mutations;
- rejection of all 1,458 picture mutations;
- rejection of vertical step 35.

All 13 artifact hashes listed in the paper’s README matched. The nine certificates and the bundled ANS-403 report were byte-identical to their original versions.

The frozen `make_certificate.cpp` reproduced all nine included certificates byte-for-byte. It also reproduced the height-10 certificate byte-for-byte. That file has 6,341,865 bytes, consistent with the approximate “6 MB” description.

### Arbitrary certificate acceptance: WRONG

The missing hypotheses are in checker lines 48–54; unchecked signed arithmetic occurs at line 36.

The following false certificate is accepted with exit code 0:

```text
2 3 -1 -1 12 21
0 0
1 0
2 0
3 0
4 0
6 0
7 0
8 0
9 0
12 0
13 0
14 0
```

The program reports:

```text
h=2 bound -1/-1 VERIFIED: states 12, transitions 21, least slack 0
```

Its claimed ratio is \(1\), although \(\rho_2=3/5\). This failure does not involve overflow: the program checks \(2-c(e)\ge0\), because it never requires \(q>0\).

Two further controls were also accepted:

- Header `2 3 0 0 12 21`, with the same zero potentials: an undefined ratio.
- Header `2 3 9223372036854775807 1 12 21`, with the same zero potentials: an impossible positive lower bound, accepted in the tested build through signed overflow.

The supplied certificates have small positive parameters and potentials between \(-153\) and \(0\); these defects do not invalidate their verified inequalities.

## 3. Sections 5–8 and publication material

| Item | Verdict | Finding |
|---|---|---|
| Section 5: Goddard’s lower bound, lines 195–199 | **CORRECT as a qualified literature report** | The manuscript states the bound but does not supply its detailed proof. The conditional wording avoids claiming an independent proof. [Goddard’s manuscript](https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf#page=4) |
| Section 5: three search reports, lines 201–203 | **CORRECT — numerical, inconclusive** | The model counts, timeout counts and absence of witnesses agree with ANS-403. No nonexistence result is claimed. |
| Section 6: Goddard, Tompkins and Miller–O’Connor–Shank, line 207 | **CORRECT** | The conjecture and the later open-problem descriptions are accurately reported. [Workshop booklet, PDF page 23](https://users.renyi.hu/~emlektab/Eml%C3%A9kt%C3%A1bla14%281%29.pdf#page=23), [Miller–O’Connor–Shank, p. 54](https://journals.calstate.edu/pump/article/download/3638/3429/#page=4) |
| Section 6: WAU description, line 207 | **GAP — repairable** | The omitted density convention matters: the inspected source defines density using a **limsup**, whereas this note uses a liminf. Its templates permit translations only. Restore those qualifications from ANS-403. [WAU manuscript, p. 2](https://iag.math.kit.edu/downloads/discrete-math/MA-papers/a-walzer-ueckerdt-clumsy-domino.pdf#page=2) |
| Section 6: GitHub search description, line 209 | **GAP — repairable** | “Two GitHub repositories” obscures the distinction between queried default-branch contents of one repository and pull-request searches in the other. State the actual scopes. |
| Section 6: DataCite and thesis limitations, line 209 | **CORRECT** | These retain the limitations of ANS-403 and do not establish priority. |
| Section 7, line 213 | **No factual conflict identified** | The account is consistent with what I know. The 2,000-round history and original traceback were not independently verified here; they remain subject to the finder’s confirmation, as requested. |
| Section 8, lines 217–219 | **CORRECT within the documented provenance** | In particular, the claim that the shortened generator reproduces all nine certificates was freshly verified. |
| Publication-sensitive material | **CORRECT — no prohibited material found** | Inspection and searches of the frozen publication tree found no absolute local paths, e-mail addresses, credentials or internal worker names. Public references, public account metadata and AI-system attribution are present. |

The WAU journal title and bibliographic details agree with the publisher’s record: *Packing polyominoes clumsily*, *Computational Geometry* 47(1), 2014, pp. 52–60. [Publisher record](https://www.sciencedirect.com/science/article/pii/S0925772113001041)

This confirmation did not repeat the MILP searches or the earlier repository/catalogue audit. The DOI resolver and screenshot requests for three PDFs failed; their text was available. No full text of Walzer’s thesis was consulted.

## 4. Required exact replacements

### R1. Repair `programs/check_certificate.cpp`

Replace:

```cpp
#include <cstring>
```

with:

```cpp
#include <cstring>
#include <fstream>
#include <string>
```

Replace the entire `main` function, frozen lines 47–67, with:

```cpp
int main(int argc, char** argv) {
    if (argc < 2 || argc > 3 || (argc == 3 && strcmp(argv[2], "corrupt"))) {
        puts("usage: check_certificate file [corrupt]"); return 2;
    }
    // Bounds keep every arithmetic operation below 2.1e15 in absolute value.
    // Stream extraction rejects integers outside the long long range.
    const long long parameter_limit = 1000000000LL;
    const long long potential_limit = 1000000000000000LL;
    ifstream f(argv[1]); long long input_h, m, S, E;
    if (!(f >> input_h >> m >> p >> q >> S >> E) || m != 3 ||
        input_h < 1 || input_h > 11 || p < 1 || q < 1 ||
        p > parameter_limit || q > parameter_limit || S < 1 || E < 0) {
        puts("cannot read a supported certificate"); return 2;
    }
    h = int(input_h);
    pw.assign(h + 1, 1); for (int i = 1; i <= h; i++) pw[i] = 5 * pw[i - 1];
    int N = pw[h];
    if (S > N) { puts("too many states"); return 2; }
    rep.resize(N); phi.assign(N, 0); have.assign(N, 0);
    tiled.assign(1 << h, 0); tile(0);
    int last = -1;
    for (long long i = 0; i < S; i++) {
        long long s, v;
        if (!(f >> s >> v) || s < 0 || s >= N || have[s] ||
            v < -potential_limit || v > potential_limit) {
            puts("bad line"); return 2;
        }
        phi[s] = v; have[s] = 1; last = int(s);
    }
    string extra;
    if (f >> extra) { puts("trailing data"); return 2; }
    if (!f.eof()) { puts("read error"); return 2; }
    if (argc == 3) phi[last] += 1000;
    for (int s = 0; s < N; s++) rep[s] = least_rotation(s);
    long long states = 0;
    for (int s = 0; s < N; s++) {
        int empty = 0;
        for (int y = 0, t = s; y < h; y++, t /= 5)
            if (t % 5 >= 3) empty |= 1 << y;
        if (rep[s] != s || !gaps_ok(empty)) {
            if (have[s]) { printf("not a state: %d\n", s); return 1; }
            continue;
        }
        states++;
        if (!have[s]) { printf("no potential for state %d\n", s); return 1; }
    }
    for (int s = 0; s < N; s++)
        if (have[s] && !extend(s, s, 0, 0, 0, 0, 0)) {
            printf("h=%d REJECTED at state %d\n", h, s); return 1;
        }
    if (states != S || edges != E) {
        printf("counts differ: states %lld, transitions %lld\n", states, edges);
        return 1;
    }
    printf("h=%d bound %lld/%lld VERIFIED: states %lld, transitions %lld, least slack %lld\n",
           h, p, q, states, edges, minslack);
    return 0;
}
```

This deliberately accepts a bounded range of integer certificates. For \(h,c(e)\le11\), its parameter and potential limits keep the slack calculation safely within signed 64-bit arithmetic, including the corruption control.

**Verification of this exact replacement:** compiled successfully; accepted all certificates for \(h=1,\ldots,10\); rejected the three corrupted-potential controls; and rejected negative or zero parameters, the overflow example, oversized integer tokens, oversized potentials, empty state lists, duplicate states and trailing data.

The replacement was tested in a scratch copy; it has not been applied to the frozen release.

### R2. Qualify the WAU citation

Replace `paper.md` line 207 with:

> The conjecture is Conjecture 1 in [G]. The reviewer read it in the author's manuscript; the writer of this text relies on that reading. [WAU, Theorem 1] proves that periodic maximal packings approximate the minimum density arbitrarily closely in a general setting for finite sets of polyomino templates. Their density is defined by a limsup over centered squares, rather than the liminf used here. Their templates allow translations only, so the horizontal and vertical bars must be included as separate templates. This result is background and is not used in the proofs of Theorems 1 and 2 here. Two later sources treat the case $m=3$ as open: a problem posed by C. Tompkins at the 2023 Emléktábla workshop [T], and Miller, O'Connor and Shank in 2024 [MOS].

### R3. State the actual search scopes

Replace `paper.md` line 209 with:

> In ANS-403, the reviewer reports searches conducted on 2026-12-24 JST. Web-indexed searches, including results associated with arXiv, OEIS and DataCite, used combinations of "Goddard", "mistiling", "clumsy packing", "tromino" and "16/27". GitHub searches queried default-branch contents of `the-omega-institute/trureturing` and open and closed pull requests in `lefttosolve2/open-math-agents`; the reported queries included `mistiling`, `mistilings` and `"clumsy packing"`. Four pull requests matching `tromino` concerned other problems. No earlier counterexample was found in these searches, which were not exhaustive. The DataCite catalogue could not be queried directly. The bachelor's thesis of S. Walzer, *Clumsy packings in the grid* (Karlsruhe, 2012), is close to the subject; its full text was not retrieved, and its contents remain unchecked. We therefore do not claim that the counterexample is new.

### R4. Update the checker hash

After applying R1 exactly, replace the checker row at line 56 of the paper’s `README.md` with:

```markdown
| `programs/check_certificate.cpp` | builds the graph of columns and tests a certificate | `4d34b85e1cded1c4018d762984db84f9ed144733068f26e2ec188b073c1170e8` |
```

**Publication recommendation:** incorporate R1–R4. No change to the construction, mathematical proofs, certificate values or reported minima is required.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about an earlier draft of [AMR-2026-020](../papers/maximal-bar-packings/paper.md), in which the packing of density 16/27 was the main result; its section, theorem and line numbers refer to that draft. The present text replaces the draft. What remains of the draft's Theorems 1 and 2 is Theorem 5 in Section 8; the present Theorems 1 and 2 are different statements. The repair R1 of [`check_certificate.cpp`](../papers/maximal-bar-packings/programs/check_certificate.cpp) and the hash R4 are included as the report gives them. The two paragraphs to which R2 and R3 refer are no longer in the text; Section 10 has a new description of earlier work and searches. The certificate for vertical period 10 is not included. The programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `02dba3f0b7fd7cbec8a91e609ef1a380f61a002b94a57bb4624b5d76957102e0`.
