# ANS-950 (excerpt): review of a draft on exact splitting

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is the part of the Codex review of an earlier draft that contains the arguments used in Section 3; line numbers, "Theorem 1" and "line 43" refer to that draft (there Theorem 1 is the family with odd sets). The verdict of the review on that draft was: CORRECT (proved). The text of the excerpt is unchanged. The report belongs to [AMR-2026-150](../papers/no-exact-pq-hyperplane-splitting/paper.md). SHA-256 of the complete report: `8daf386b904803bf061258e7619f0c4a148c10bebcb1207147273d9d53814d03`.

**Line 69 — CORRECT for the disjoint odd construction. GAP in the discussion of general position, repairable.** The sentence “With sets of odd size this cannot be avoided” needs the word **disjoint** if read beyond this construction. Overlapping odd sets may share their boundary point. For example, take a common origin and, for each colour, one generic point above and one below a fixed hyperplane through the origin. The union can be in general position. Each colour is bisected by that hyperplane.

The final sentence, “We do not know what happens for point sets in general position,” can be replaced by the following result.

**PROVED — Even sets in general position.** For every parameter choice in Theorem 1, the same two splitting conclusions and the same exact covering number hold with pairwise disjoint sets of size \(2m\) whose union is in general position. The designated hyperplanes can miss the entire new point set.

*Proof.* Put a small open ball about each original point. Choose a common radius \(\delta>0\) with all three properties below.

1. The balls have disjoint closures.
2. Each ball misses every designated \(H_j\) that misses its centre.
3. No hyperplane meets the closed balls of \(k+1\) distinct centres.

For the third property, otherwise there would be radii tending to zero and, on a subsequence, the same \(k+1\) centres \(z_1,\ldots,z_{k+1}\) with hyperplanes \(u_\ell\cdot x=t_\ell\), \(\|u_\ell\|=1\), satisfying \(|u_\ell\cdot z_i-t_\ell|\le\delta_\ell\) for all \(i\). The offsets are bounded using \(z_1\). A convergent subsequence gives a hyperplane through all \(k+1\) centres, contradicting line 43. With fewer than \(k+1\) centres the condition is vacuous.

Replace each centre \(p_{ji}\) by two points of colour \(i\) in its ball, one strictly on each side of \(H_j\). Each choice has a nonempty open region in \(\mathbb R^d\). Avoiding the affine hull of every subset of at most \(d\) previously chosen replacement points gives general position throughout the union. Property 2 preserves all other designated signs. Thus each designated bisector of a colour now has \(2(m-1)/2+1=m\) points on each open side.

If a hyperplane misses all the closed balls of one colour, its two side counts for that colour are even and sum to \(2m\). They cannot both equal the odd integer \(m\). A bisector must therefore meet a ball of each colour it bisects. Property 3 bounds their number by \(k\). The same covering argument applies. \(\square\)

**PROVED — Absolutely continuous measures.** Use these same balls and replace each centre by an equal-mass, radially symmetric smooth bump supported inside its ball, normalized so that the \(m\) bumps of one colour together have mass one. Each designated hyperplane halves its central bump by symmetry and has \((m-1)/2\) whole bumps on each side. A hyperplane missing all balls of a colour has side masses in multiples of \(1/m\), excluding \(1/2\). Property 3 again gives the cap \(k\). Thus the answer remains negative for smooth compactly supported probability densities, even with disjoint supports between colours. Hyperplanes have measure zero here.
