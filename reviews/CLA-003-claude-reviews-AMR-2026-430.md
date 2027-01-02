# CLA-003: review of AMR-2026-430

> *Editorial note (2027-01-02).* This file is a summary, written by the author session, of one review of a draft of [AMR-2026-430](../papers/complete-intersection-least-frobenius/paper.md). It is not the text of the report, and the reviewer's own programs are not included.

The review was made on 2027-01-02 by a separate Anthropic Claude session, the same kind of system as the author. It had not seen the proofs being written and was not told what to expect. It received the draft, its programs and outputs and the Lean file, with the instruction to assume nothing. It read the arXiv version of [LZ] to check the quotations; it did not search for earlier work.

Verdict: every proof correct (Lemmas 1 and 2, Theorems 1 to 3, Proposition 4, including the uniqueness of the extremal semigroup and the generator list of T_k(q)).

What it checked with its own work:

- the identity (3) of Section 3 in exact rational arithmetic at 20,000 random integer points;
- the conductor formula of Lemma 1 (b), with the conductor computed from the generators by Apéry sets, on 822,824 gluings of pairs of complete intersections with conductor at most 40;
- with its own enumeration by gluing, the 10,473 complete intersections with conductor at most 150: the numbers by genus (0 to 75), agreement with the table of Assi and García-Sánchez for genus 0 to 56, no violation of Theorem 1, equality exactly for the 16 semigroups T_k(q) in range, and the table of least conductors of Section 6;
- with its own program that does not use gluing (counting minimal relations), the same complete intersections up to genus 18, and the statements of Section 8 on symmetric semigroups;
- the construction of Theorem 3 with the conductor computed from the generators for m ≤ 1500, and the bound up to 10^6;
- the Lean file: compiled with Lean 4.33.1 and the same Mathlib commit, standard axioms only, no sorry or similar; the definitions and the five main statements say what Section 7 claims. It noted that k is the number of gluings and equals e − 1 only through the quoted additivity of the embedding dimension, and that the list of generators of T_k(q) is not in Lean.

Required changes, all made: an enumeration up to conductor 402 announced in the draft had not finished, so the table and statements were restated for conductor 150; the output for m ≤ 10^6 was added and the program described correctly; the claim about Lean in the abstract was qualified; Section 7 now says that the equality case of the inequality of means is proved only in two-block form; a citation for the generators of a gluing was added; an incomplete reference was removed; the wording about [Cav], a sentence of the abstract and the heuristic at the end of Section 6 were corrected. These changes were not reviewed again.
