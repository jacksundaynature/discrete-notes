# Referee report on *Trees with prescribed integer Laplacian spectral radius and maximum degree*, an earlier draft

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of version 1 of [AMR-2026-297](../papers/integer-laplacian-trees/paper.md) in a separate session of the same kind of system as the author. The reviewer independently reproduced the finite results and found a parity error for even radii and a gap in a strip estimate. Another OpenAI Codex session verified the parity and strip repairs and independently reproduced the finite ranges. It found three further errors and supplied corrections to the interval covering, the threshold at 22,801 and the factor two in the second product of (5). The final corrections and publication edits were not reviewed again. The reviewer’s own verification programs are not included. A heading is added above the verdict. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `0b96d99387ac731599424652c5e5c378929fe9fec2cfd7d3c8e0328b04621fbc`.

GAP

**PROVED — The theorem follows after a short repair.** The answer is affirmative for every pair in the question. The proof as written fails for even \(a\) at `paper.md:140`. For those \(a\), the construction already supplies both parities of \(V\), so the ordinary rounding argument applies. For odd \(a\), the one-parity argument works as written. A second, smaller gap at lines 229–233 needs a sharper lower bound already implicit in the preceding estimates.

**COMPUTED — All finite ranges passed.** I independently obtained all 52 small pairs, all 7,476 nonstar targets for \(18\le a\le350\), the required interval for all 1,073 bridge inputs, and valid block parameters for all 21,377 inputs from 1,424 through 22,800. I also ran all six release programs individually. Each exited successfully and matched its supplied output.

## 1. Source, statement and branch criterion

**CORRECT — PROVED. `paper.md:9–17, 249`.** I read the local v4 PDF, including the definitions on printed pages 1–3, Theorems 1.1 and 1.5 on pages 3–4, the square-case argument in §4 and the question on page 16. The paper accurately reproduces the question. Both parameters are positive integers, \(\alpha\ge4\), the lower inequality is strict, and the tree must have **exactly** the prescribed maximum degree. The source defines \(\mu\) using \(D-A\). For \(\alpha=k^2\), the least permitted integer degree is \((k-1)^2+2\), as in Theorem 1.5. [Dong and Zhang, v4, §5, printed p. 16](https://arxiv.org/pdf/2604.09972v4#page=16)

**CORRECT — PROVED. Lines 19–25.** Put \(a=\alpha\), \(B=a-1\), \(d=a-r\), \(t=\lfloor\sqrt{4a-1}\rfloor-2\), \(S=B-t\). The strict inequality is equivalent to \((d+2)^2\le4a-1\), giving precisely \(1\le d\le t\). Expanding \((t+2)^2<4a\) gives \(t^2<4S\). Each nonroot degree is at most \(S+1=a-t\le r\). For \(d=1\), label the center of the \(B\)-leaf star by \(B\) and its leaves by 1. The root and leaf equations both hold.

**CORRECT — PROVED. Lines 29–37.** A nonroot vertex of label \(p\) with \(s\) children has degree \(s+1\). Its signless Laplacian equation gives
\[
P=(a-1-s)p-\sum_i c_i.
\]
The root equation is \(\sum_i c_i=dp\). For positive labels, conjugation by their diagonal matrix gives a nonnegative matrix with constant row sum \(a\), proving that \(a\) is its spectral radius. The bipartition sign change carries \(D+A\) to \(D-A\). Each attachment uses disjoint finite copies, so the construction yields a finite simple tree.

Dividing the equation by \(p\) gives the stated recursion with \(q_i=p/c_i\). The allowance \(s\le S\) corresponds to \(\mathscr L_{S+1}(a)\subseteq\mathscr L_r(a)\). This also explains why the stronger restriction below the root is sufficient.

**CORRECT — PROVED. Lines 39–45.** At \(a=6,r=4\), the values are
\[
\begin{aligned}
q_L&=5,&q_X&=3-2/5=13/5,&q_Y&=2-3/5=7/5,\\
q_W&=3-10/7=11/7,&q_U&=2-15/13=11/13,\\
q_V&=3-7/11-13/11=13/11.
\end{aligned}
\]
Taking \(X,X,X,V\) under the root gives \(3(5/13)+11/13=2\). There are four root children, and no other vertex has more than three children.

## 2. Small search and rounding

**CORRECT — PROVED and COMPUTED. Lines 47–53, `small.py:5–47`, `rational.py:6–32`.** Division by a common factor and multiplication by a positive scalar preserve all branch equations. In the localization of the integers at denominators coprime to \(a\), the leaf reciprocal is \(1/B\equiv-1\pmod a\). If the child reciprocals have this property, then
\[
P/p=B-s-\sum_i c_i/p\equiv B\equiv-1\pmod a.
\]
This is a unit modulo \(a\), so its reciprocal has the same residue and its reduced denominator is coprime to \(a\). Scaling therefore gives \(c+p\equiv0\pmod a\) even when \(p\) is a nonunit.

For my independent search I stored reduced fractions \(c/p\). At each common parent \(p\) I used summands \((c+p)/a\). A sum with index \(e\) represents the actual child sum \(ae-sp\). The root test is \(e=p\), and the new parent is \(Bp-ae\). I retained every positive parent within the stated bounds and used the new fractions only in the next round. The 52 pairs gave these last rounds, in order from \(a=4\) to \(17\).

```text
1 2 4 4 4 3 7 4 4 9 6 5 4 10
```

The release’s two searches agree. The bound on the parent label is a sufficient search restriction. No completeness claim for the set of all available fractions is needed.

**CORRECT — PROVED. Lines 57–91.** For a current/child ratio \(x\), equal real child labels give parent/current ratio \(F_j(x)=j-(B-j)/x\). Reverse a finite sequence reaching \(r/d\), taking \(r\) equal real children at the root. At its lower end set the stopping child label to \(a(z+9/2)-1\). All ratios used are at least one, so all labels toward the root are at least this large.

With current residue \(\epsilon=\pm1\bmod a\), the required child sum has residue \((j+1)\epsilon=-(B-j)\epsilon\bmod a\). At the root \(d\epsilon=-r\epsilon\bmod a\). Thus division with remainder distributes the sum on the prescribed grid, within strictly less than one grid spacing of the new average.

In units of \(a\), the root error is at most \(1/2\), the first child errors are below \(1+d/(2r)\le3/2\), and each nonroot split gives a bound \(1+(ju+v)/(B-j)\). Here \(t\le a/2\) follows from \((a/2+2)^2-4a=(a-4)^2/4\ge0\). For \(t\ge8\), \(B>t^2/4+t\ge3t\). At \(t=6,7\) the minimum \(B\) in this range is 17, 20, respectively. These give \(J\le2(B-J)\) and \(B-J\ge6\), so the first nonroot bound is below 5. Later splits preserve 5 because \(9j+5\le4B\). The reversed order of the caps is correct.

The stopping indices are integers strictly within 5 of \(z+9/2\), hence precisely confined to \(z,\ldots,z+9\). All rounded labels stay positive, and the stopping parent satisfies
\[
|V-zx|\le5+\tfrac92x+(1+x)/a\le14t+6.
\]
This also covers direct attachment at the root.

## 3. Interval construction and finite checks

**CORRECT — PROVED. Lines 95–107.** Applying the nonroot equation to \(B-i\) leaves gives \(iB-(B-i)=a(i-1)+1\). The next application gives
\[
w[a(i-1)+1]-(B-w)B=a(iw-a+2)-1.
\]
Swapping \(i,w\) leaves this parent unchanged. At a label \(aX-1\), the next parent is \(a(jX-\sum b_\nu)-B\), yielding \(aY+1\). The next two sign changes give \(Z=hY+1-\sum X_\nu\) and \(V=j'Z-1-\sum Y_\nu\). All copies at a given split have the same parent label. Trimming by \(M\) makes the entire required integer window available in the selected parity. Intersection over ten indices and two parities has the required universal quantifiers.

**CORRECT — PROVED. Lines 111–122, `intervals.py:5–128`.** If the normalized summands start at zero and have consecutive gaps at most \(g\), a consecutive run of length at least \(g\) has translates that meet or are adjacent on the integer grid. Their union extends to the former right endpoint plus the maximum summand. Induction accounts for every remaining copy. The mask operation at length \(k\) tests two adjacent runs of length \(k\), giving a run of length \(2k\). Lines 25–28 of the program test the entire intervening span before using separated starts together. The parity restriction is a sufficient subset, and the offsets are restored once per summand.

For a scaled interval \([l,u]\) the map on its endpoints is \(jz-(B-j)z^2/x\). It is increasing. Taking the ceiling on the left and floor on the right gives the paper’s formula. The program merges only overlapping closed intervals. Its `last` list is tested and discarded at each depth, so no image using \(j>H\) is fed back.

**CORRECT — COMPUTED. Lines 109–122, `intervals.py:34–66, 81–96, 100–143`.** I independently enumerated the first-layer choices by setting \(\delta=w-i\) and solving
\[
Y+1+B(i-1)=j(X+i-1)-\delta u,\qquad 0\le u\le B-j.
\]
I used decreasing \(j\), clipped the range of \(u\) directly, and searched binary strings for runs of the actual maximum gap. For final-map testing I solved the two inward-rounded endpoint inequalities for the integer \(j\). In detail, with \(P=\lceil rz/d\rceil,\ Q=\lfloor rz/d\rfloor\), the allowed range is
\[
\left\lceil\frac{Pu+Bz^2}{z(u+z)}\right\rceil
\le j\le
\left\lfloor\frac{Ql+Bz^2}{z(l+z)}\right\rfloor.
\]
I intersected this with \([t,J]\) and propagated only through \(H\).

All 333 values passed, covering 7,476 nonstar targets. My stronger run test needed at most 57 maps, last attained at \(a=343\), with two inputs already covered at depth zero. The release program reproduced its stated maximum of 58 at \(343\), with no depth-zero inputs. Its run length is rounded up to a power of two, which can discard available runs. At \(a=18\), \(H=7,J=11\), and the repeated-error coefficient at 11 would be \(12/6=2\).

**CORRECT — PROVED. Lines 124–132.** For \(t\ge35\), \(S\le t^2/4+t/2+5/4\), so \(t-S/t>1\). The first image of (4) overlaps (4). The decrease while \(1\le x\le t\) is at least \((S-t^2/4)/t>0\), giving finite coverage down to 1 after clipping. Also
\[
F_J(1)=2J-B\le t,\qquad
2t\left(F_J(t)-\frac{a-2}{2}\right)\ge t^2+t-1-B\ge0.
\]
Thus the final map covers the remaining targets through \(d=2\). The star handles \(d=1\).

**CORRECT — PROVED and COMPUTED. Line 134, `bridge.py:6–85`.** With \(i\) terms from the second run and \(n-i\) from the first, the lower endpoint is \(np+i(q-2k-p)\) and the width is \(2kn\). All starts have the same parity. The displayed condition guarantees overlap for every \(n\ge B-2t-1\). The extra term is chosen according to the parity needed after subtracting the sum from \(j'Z-1\). The code skips the opposite choice when absent.

I independently grouped the available \(Y\)’s by parity into maximal runs of step 2 and tested all ordered pairs of runs using their shorter length. For every \(351\le a\le1423\) all twenty rows covered (4) after trimming. The release program also passed all 1,073 inputs. The cap follows from \(4B>t^2+4t\ge9t+5\).

## 4. The parity error and its repair

**CORRECT — PROVED. Line 138.** For \(a\ge1424\), \(t\ge73\). Write \(b=t-S/(2t)\). A target below \(b\) requires at least one \(F_t\) in the coverage argument. For \(t<y\le(a-2)/2\), the inverse under \(F_J\) is at least 1 since \(F_J(1)\le t\), and
\[
\frac{B-J}{J-y}\le\frac{S+1}{t}<b.
\]
The last inequality amounts to \(3S+2<2t^2\), which follows from \(S\le t^2/4+t/2+5/4\). Whenever a nonroot split occurs, the split immediately above the stopping children can therefore use \(j=t\).

**WRONG — PROVED counterexample. Line 140.** The sentence “The same compatibility holds because \(a(a+1)\) is divisible by \(2a\)” is false for every even \(a\). In fact \(a(a+1)\equiv a\pmod{2a}\) then.

Take \(a=1424,\ d=3,\ r=1421\). Here \(t=73\), and \(r/d>2t\), so the stopping parents cannot be the root. The root and its first children are on the proposed alternating grid. With root residue \(1425\) and child residue \(-1425\) modulo 2848, the equation requires
\[
3\cdot1425\equiv1427\pmod{2848},
\qquad
1421(-1425)\equiv3\pmod{2848}.
\]
These disagree. Reversing both signs preserves the disagreement. Rounding on the prescribed grid cannot satisfy even the first split in this example.

**CORRECT for odd \(a\) — PROVED. Line 140.** For odd \(a\), \(2a\mid a(a+1)\), so the alternating residues are compatible at the root and at each nonroot split. The grid spacing gives root error at most 1, first child error below 3, and first subsequent error below
\[
2+\frac{3J+1}{B-J}\le8+\frac16<10.
\]
Later splits preserve 10 since \(9j+5\le4B\). Upon returning to the ordinary grid at the final split, the child error is below \(1+10(t+1)/S<5\) for \(t\ge73\), or below \(1+d/r\le2\) for the root split. The stopping parent residue makes \(V\) odd, and \(10+9x/2+(1+x)/a\le M\).

**GAP — PROVED repair of lines 136–140 and 203–213.** Restrict the one-parity lemma to odd \(a\). For even \(a\), line 203 gives child parity \(Z-1\), since \(B\) and \(f\) are odd. Consequently
\[
V\equiv j'Z-1-(B-j')(Z-1)\equiv j'+Z\pmod2.
\]
For each fixed \(Z\) and **each** required parity \(b_0\), take \(j'\equiv b_0-Z\bmod2\) in \([t,2t]\). The first index is at most \(t+1\), the last is at least \(2t-1\), and the gap is 2. Lines 205–213 use only these three properties. They certify (4) separately for both parities, allowing the ordinary proof in lines 63–91 and 126–132. This fixes all even inputs without changing any numerical test.

## 5. Two-block construction

**CORRECT — PROVED. Lines 143–173.** For \(i=m-b,w=m+1+b\), the index is \(X-b(b+1)\). The smallest and largest first-layer values result from using only \(w-1\) and only \(i-1\), respectively. They are \(L_j-jb(b+1)-sb\) and \(L_j+s-jb(b+1)+sb\). The latter is at least \(L_j+s\) because \(s\ge3j\) and \(b\le2\). The progression spacing is \(2b+1\). The bounds on \(m\) keep all three factor pairs admissible.

Write \(N_f=z-1+nX\). For a block member \(Y\), one has \(fY\le N_f-3f\) and \(fY\ge N_f-6n+12\). Hence \(3f\le R\le6n-3\) for the ten indices. The strip inequalities put \(Y\) between \(L_j\) and \(L_j+s\). For even \(R\), write \(R/2=3q+b\) with \(0\le b\le2\). At \(q=n-1\) one has \(b\le1\), and for \(q\le n-2\) one has \(q+b\le n\). Taking \(q\) reductions of 6 and \(b\) reductions of 2 works. The two special classes modulo 3 and 5 together with the parity of \(R\) specify a class modulo 30. Since both \(f\)’s are odd, their required \(Y\) parities coincide.

**CORRECT — PROVED. Lines 175–183.** The shorter real interval has length \((2n-9)/f-3\ge27\), so it contains at least three successive terms in the prescribed class modulo 6. Their two-term sums increase by 6 through five values, exhausting the classes modulo 5. The \(X-2\) class is \(j(X+m-1)-1-B(m+1)\pmod3\). The coefficient \(X+m-1=(m+1)^2-a\) and the difference of the two \(j\)’s are both nonzero modulo 3. The congruence \(R=0\bmod3\) is the same in both blocks, since \(f\) is a unit modulo 3 and the two \(f\)’s agree there. Thus one block has distinct classes.

In that block choose a term in the \(X-6\) class modulo 5 satisfying \(R=0\bmod6\). The first product inequality of (5) forces both block widths above 58, so 30 consecutive integers are available. Taking zero, one or two copies of this term among two positions, filling the others with a fixed step-6 term, gives three distinct residues modulo 3. The other two positions adjust modulo 5 without changing the residue modulo 3. All four terms have the same parity. Their sums therefore realize every even residue modulo 30 within the stated bounds.

**CORRECT — PROVED. Lines 185–203.** For \(q=B-j'-4\), fixed multiplicities of the two step-30 progressions give every term of a step-30 progression \([u,v]\) in its class. For any desired sum of matching parity in \([u+4Q,v+4P]\), choose the reserved sum in the needed class modulo 30 first. Subtraction lands between \(u\) and \(v\) in the required class. The width is at least \(q(\min(C-A,E-D)-58)-4W\), which is at least \(E-A\) by (5). Moving one term to the upper block shifts the lower endpoint by at most \(E-A\). The resulting common coverage includes \([q(A+29)+4E,q(E-29)+4A]\) in the specified parity. For odd \(a\), \(X\) is odd and \(B\) even, giving child parity \(Z\) and odd \(V\). The even case is as computed above.

**CORRECT with the parity repair — PROVED. Lines 205–213.** Denote the endpoints in line 208 by \(L(i),U(i)\). They are increasing. Direct subtraction gives
\[
L(i+2)-U(i)=
2z+9i+18+2(E-29)+4(E-A)+2M-q(E-A-58).
\]
Since \(i\le2t\) and \(q\ge N\), (5) makes this nonpositive. Using \(q=S-5\) at \(t+1\) gives \(L(t+1)\le z(t-S/(2t))\). At \(2t-1\), \(q\le S-1\) gives \(U(2t-1)\ge tz\). Thus either selected progression of indices covers (4) whenever it supplies the desired parity. The last sentence should invoke ordinary rounding for even \(a\).

## 6. Parameter verification

**CORRECT — COMPUTED. Line 217, `bands.py:5–52`.** I checked the strip endpoints and integer blocks independently, comparing the trimmed intervals directly at their extreme indices and testing the inequalities of (5). For the gap between successive intervals I used the fact that \(L(i+2)-U(i)\) increases with \(i\). All 21,377 inputs passed. The first successful \(k\) was 6 in 20,783 cases and 12 in 594 cases.

For example, at \(a=1424\) I obtained
\[
(t,m,h,k,j_0,\ell)=(73,75,73,6,73,77),\quad z=10922766,
\]
\[
[A,C]=[210942,211040],\qquad [D,E]=[228630,228737].
\]
Here \(B=1423,\ S=1350,\ M=1028,\ N=1273,\ W=107\). The first product is \(1273(98-58)=50920\), exceeding \(17695+428=18123\). At this same input the grid obstruction in line 140 occurs, illustrating why passing the parameter test alone does not justify that rounding step.

**CORRECT — PROVED. Lines 219–227.** For \(t\ge300\), \(m+1\) covers three residues, so some square differs from \(a\bmod3\). The next unit modulo 6 is at distance at most 4. Substituting the extremal \(m\)’s and the bounds on \(a\) gives the displayed bounds on \(B,S,X,f\). In particular \(2B-9\ge32(t+10)\), \(4(t+4)\le B\), and \(m+3\le B\). The formula \(L_t=tX-1-Sm\) gives
\[
.494t^3<L_t<.53t^3
\]
since \(.75-.252(1.014)-1/300^3>.494\) and \(.778-.25=.528\).

**GAP — PROVED repair. Lines 229–233.** The justification “since \(6L_t/t^3\in[2.94,3.18]\), \(4h(X+m)/t^3\in[3,3.18]\) and \(6X/t^3<.016\)” permits a lower estimate of only \(-.24\) for the signed expression divided by \(t^3\). The asserted absolute bound needs the negative side checked as well. Use the sharpened \(L_t\) bound above and \(6X/t^3\ge4.5/t\), or simply use \(L_t>.494t^3\) and the following tighter bound:
\[
4h(X+m)/t^3
\le4(1+4/300)(.778+1.014/300)<3.17.
\]
Then the signed expression is greater than \(2.964-3.17=-.206\) and less than \(3.18-3+.016=.196\). This proves the required strict bound.

**CORRECT — PROVED. Lines 233–241.** Each strip has width exceeding \(.24t^3\), leaving more than \(.03t^3>9\) after the displacement. The lower endpoint for \(j=t\) is at least \((.49-.256\cdot.778)t^4>.29t^4\). Both lower endpoints are at most
\[
(t+10)(.53t^3+4(.778t^2+1.014t))+1<.55t^4.
\]
Before flooring, the block tops are \((z-1+BX)/f-X\), giving the stated difference \(G\). For its lower bound use \(BX\ge1\) and \(6/((1+4/300)(1+10/300))>5.7\). For the upper bound use \(6(.55+.256\cdot.778)<3.4\).

Flooring and ceiling lose less than two units in total. The lower width bound is at least \(6(.25t^2+t)/(t+10)-11-12/t>1.3t\). The upper bound is at most \(1.536t\). Hence \(D-C\ge5.7(.29)t^2-1-1.6t>0\). The gap of the tops plus the lower block width gives \(5.7z/t^2-1\le E-A\le4t^2\). The numerator defining \(A\) is \(z+11+(B-f)(X-6)\ge z\). For \(E\), the estimate \((z+BX)/t\le.56t^3\) follows using \(t\ge300\). This proves the required ordering.

**CORRECT — PROVED. Line 243.** Here \(N=B-2t-4\ge.246t^2\). After division by \(t^2\), the first product lower bound is \(.246(1.3t-58)>4+6.4/t\). The second product divided by \(z\) is at least \(1.4022-.246(59)/(.29t^2)>1.39\). Its required right side divided by \(z\) is at most
\[
1+\frac{16t^2+18t+1.12t^3+2M+2}{.29t^4}<1.02.
\]
Also \(E-29\ge z/(t+4)-33\ge.98z/t\), so the penultimate left factor \((S-5)(E-29)\) is at least \(.24tz\). The required comparison follows from \(.24t>.126t+1.01\). Finally,
\[
.252t^2(.56t^3+29)+2.24t^3+14t+6<.15t^5
<.29(t-1)t^4.
\]
These bounds hold at \(t=300\) and continue to hold by dividing by the leading power of \(t\) in each comparison. The uniform range joins the finite range at \(a=22801\).

## 7. Controls and scope

**CORRECT — COMPUTED. Lines 245–247, `controls.py:9–85`.** The example and its three mutations gave the stated results. For the uniform branches, \(s=B-B/d\) gives \(B-s-s/B=(a-d)/d\), and \(d^2\le B\) ensures \(s\le r-1\). Thus \(r\) copies give reciprocal sum \(d\). The control search through 17 passed. The direct sum comparison checked 11,252 returned progressions over subsets of \(\{1,\ldots,10\}\) of sizes 2 through 6, counts 1 through 8 and both parity choices. The wrong-parity, invalid-block, empty-seed and incomplete-propagation controls all passed. I verified all 15 entries in the supplied checksum manifest.

**CORRECT after repair — PROVED and COMPUTED. Lines 15–17, 247 and 255.** The ranges meet without omissions. The star, small search, finite interval propagation, bridge and two-block argument cover every admissible integer pair once the parity split and the strip estimate are corrected. The root attains \(r\), and the degree bound below it is sufficient throughout.

## What failed and what I did not check

**WRONG — PROVED.** The even-\(a\) congruence at line 140 fails at the root for \((a,r)=(1424,1421)\). The two-parity repair above removes the need for that congruence. **GAP — PROVED repair.** The three coarse estimates at line 233 leave one side of the claimed absolute bound unjustified. The sharpened estimates above close it.

**OPEN — Review limits.** I did not establish the standalone odd-only rounding lemma for arbitrary even \(a\) under only its stated odd-row hypothesis. The construction supplies the stronger two-row hypothesis in that case. I did not expand the large trees, formally verify the programs, or check the historical search account at line 251. I read the relevant sections of the local v4 PDF. The web tool could not retrieve that version directly, so I did not independently authenticate the local copy against a fresh download.
