# Independent referee report on AMR-2026-230, earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-230](../papers/star-length-spectrum-threshold/paper.md) in a separate session of the same kind of system as the author. The reviewer found a gap in the earlier construction. A further separate OpenAI Codex session checked the repaired passages. The full revision was not reviewed again. The reviewer’s own verification programs are not included. In this copy a heading is added, two links to local verification scripts are reduced to their link text and this note and a final newline are added. Nothing else was changed. SHA-256 of the original report: `f3fc95889840ac6a7c803e61b9b644da64a1fe87b19daba473e9d2bb8cb4a3d7`.

GAP

**PROVED — CORRECT theorem, with a repair to `paper.md:35`.** The least threshold is **25**. The proof excluding the gap and larger centre sizes works, and the 24-agent word proves sharpness. The proposed construction for \(n<m<2n\) can fail EFX. Specifying the centre’s position and changing which agents repeat repairs the proof.

**PROVED — WRONG as a general construction, `paper.md:35`.** The missing comparison is between a singleton and the **first** good of a doubled neighbour. The failure occurs even at \(n=25\) with identical rankings.

**COMPUTED — CORRECT, `paper.md:226–238`.** I reproduced the 46 directed defects, the three failing swaps, the 328 gap lengths with no surviving counts, and both control patterns. I also checked 5,726 constructed words using the repair below.

## 1. Source and statement

**PROVED — CORRECT, lines 9–29 and 244.** The first question of Problem 6.2 asks for the least threshold beyond which the formula holds at **every** order. The order counts the centre. The source uses additive positive Borda scores, sincere picks, and both directed comparisons on each edge. Removing the observer’s least-valued target good maximizes the surviving value, so the draft’s any-deletion formulation agrees with the source. The two integer tests, their disjunction, the endpoints and the source’s range \(n\ge55\) agree. The source also gives the inclusion for all \(n\ge3\), so the defective short construction has an independent cited fallback. [Version 2, §§2.1, 4.3 and Problem 6.2](https://arxiv.org/html/2612.02800v2) · [PDF, pp. 12 and 15](https://arxiv.org/pdf/2612.02800v2#page=12)

The theorem’s centre assertion concerns every universal word in the indicated range. The proof below establishes that quantifier. The release has no separate abstract containing a stronger claim.

## 2. Constructions and sharpness

### Short lengths

**PROVED — CORRECT, lines 33–35, \(0\le m\le n\).** At turn \(p\), at most \(p-1\) goods have disappeared, so the owner gets at least \(m+1-p\) and prefers this good to every subsequently taken good. With distinct agents every nonempty target becomes empty after deletion.

**PROVED — WRONG, line 35, \(m=n+j\).** The draft says “list all agents once and append the first \(j\) in reverse” and observes that “every singleton precedes the second pick of each doubled agent.” This only protects a singleton when the first target good is deleted.

Take \(n=25,\ j=1,\ m=26\), with word
\[
C,L_1,L_2,\ldots,L_{24},C.
\]
Give **every** agent the ranking \(g_1\succ g_2\succ\cdots\succ g_{26}\) with \(v(g_i)=27-i\). Sincere play allocates \(g_i\) at turn \(i\). Leaf \(L_1\) scores 25. Delete \(g_{26}\) from the centre’s bundle and \(L_1\) values the survivor at 26. The defect is \(1\). More generally, with the centre first and \(1\le j<n\), the singleton at turn \(j+1\) has defect at least \(j\) under the same chronological profile after deleting the centre’s second good.

**PROVED — CORRECT repair.** For \(0\le j<n\), use
\[
C,L_1,\ldots,L_{n-1},L_j,L_{j-1},\ldots,L_1,
\]
with an empty appended list for \(j=0\). The centre has the top good and beats any single surviving leaf good. Each leaf compares with an empty remainder after deletion. For \(j=n\), use one full permutation followed by its reverse. Each agent’s two turns sum to \(m+1\), so her chronological score floors sum to \(m+1\), enough against any singleton. This covers both endpoints.

**PROVED — CORRECT, lines 35–39, \(m=2n+d\).** In \(R\,C\,I\,C\,I\,I\,\overline R\), the two positions of each \(R\)-leaf sum to \(m+1\). The last slots of the three \(I\)-blocks are \(n,n+d+1,n+2d+1\), so the three score floors sum to \(3n+1=m+b+2\). The centre picks at \(b+1,n+1\), scoring at least \(2m-b-n=m+2d+1\). It can cover any surviving singleton, and its first two picks precede the corresponding picks of any surviving pair from an \(I\)-leaf. In reverse each leaf faces a singleton. Empty blocks at \(d=0,n-1\) cause no difficulty.

### Upper interval

**PROVED — CORRECT, lines 41–54.** Both tests are monotone in \(d\). When the first fails, the second yields \(3a\le d-1\), while rounding gives \(2a\le n-1-3d\). Thus \(s\ge2d\) and \(t\ge4a+1\). In the first case \(s\le2t+3\). In the second, \(2a\ge n-2-3d\) gives \(s+2a\le2t+1\). The words have length \(3+3s+2a+4t=3n+d\), with the stated centre turns. They agree with the two families in the source. [Proposition 4.11 and Appendix EC.5](https://arxiv.org/pdf/2612.02800v2#page=24)

For a label \(i\), its rank in its own decreasing parity block is \(\lfloor(t-i)/2\rfloor+1\). Across the two block orders it also incurs the size of the opposite block once. Adding \(i\) gives \(3j+3\) for \(t=2j+1\), and \(3j+1,3j+2\) for odd and even labels at \(t=2j\). For within-block positions \(u_1,u_2,u_3\), the last three turns sum to \(3(P+1)+3t+\sum u_i\). Subtracting \(2m+4\) gives \(2a-2t-1+\sum u_i\), at most zero since \(3(t+1)/2\le2t+1-2a\) and the right side is integral. These three goods therefore score at least \(m-1\). The first leaf pick beats either late centre good, one of which survives. Conversely the centre matches any three survivors in order.

**PROVED — CORRECT, line 56.** In the first word the outer slots of \(S_i\) sum to \(m+2\), giving score at least \(m\). Its middle pick precedes both late centre picks. The centre’s score is at least \(3m+1-2P\ge2m-3\), and its first pick removes its top good, leaving at most \((m-1)+(m-2)\) for any pair. In the second word the first two picks of each \(S\)- or \(A\)-leaf precede \(c_1,P\), respectively. The centre’s last two picks score at least \(2m+1-2P\ge m-1\). If its first score is \(V\), a surviving pair from an \(S\)-leaf is worth at most \(m+V-1\), because at most one pick precedes \(c_1\). Its own score is at least this much. A singleton is worth at most \(m\).

### The 24-agent word

**PROVED — CORRECT, lines 60–69.** At \(d=6\), \(18<20\) and \(2>1\). At seven the first test holds. Thus \(d_{24}=7\). The word is completely specified by
\[
\begin{array}{c|l}
C&1,41,42\\
A&2,33\\
S_i,\ 0\le i<15&3+i,18+i,78-i\\
T_i,\ 0\le i<7&34+i,43+i,50+j,66-i-j,\quad j=(i+3)\bmod7 .
\end{array}
\]
The four \(T\)-blocks fill \(34\!:\!40,43\!:\!49,50\!:\!56,57\!:\!63\), since the final offsets from 57 are \(6,4,2,0,5,3,1\). All remaining positions are covered once by \(C,A,S_i\).

The centre gets at least \(78+38+37=153\), covers any pair by \(77+76=153\), and matches any three \(T\)-survivors in order. For the reverse arcs use turn 33 of \(A\), the middle turn of \(S_i\), or the first turn of \(T_i\) against a surviving late centre good. The other own goods yield at least \(77\), \(77\), and \(237-159=78\), respectively. The matching pick wins by at least one, covering the possible remaining centre value 78. Thus \(78\in\sigma(K_{1,23})\), one below 79. This excludes **every** threshold at most 24.

## 3. Necessary inequalities and centre size

**PROVED — CORRECT, lines 73–75.** Label goods by actual turn. The observer must prefer each own pick to every later good. Conversely chronological rankings for the others realize any observer order satisfying these constraints, by induction on turns. A signed good at rank \(r\) contributes its sign to precisely \(m+1-r\) prefix balances. Own picks are ordered. Sorting target goods into chronological order within their occupied ranks is feasible because their sets of required own predecessors are nested. Deleting the least valuable target then deletes the last one.

In the chronological pair order, each outside good can be placed at any later cut, with all choices realized by ordering the cuts. For exactness, within each gap between own picks move all eligible target goods before neutral goods. This weakly improves the objective and maintains feasibility. A neutral good released in that gap can use the end of the target block or any later gap. Any earlier portion of the same block has weakly smaller balance, since target increments are nonnegative. Hence its maximum is the stated chronological suffix maximum. This also explains why the deleted target stays a pair turn in the exact formula. [Source, §2.3, Theorem 2.1](https://arxiv.org/html/2612.02800v2#S2.SS3)

**PROVED — CORRECT, lines 77–84, (1) and the size bound.** Lift the first \(\tau\) targets to the front of their respective own-pick gaps. The first \(b+\tau\) slots contain precisely the indicated two groups. Each target has one extra rank per preceding own turn, for a total of \(I\) extra ranks. Each own turn has one extra rank per preceding selected target, for a total of \(b\tau-I\). Later own ranks are unchanged. Comparing the selected targets with all own goods after deleting a further target yields
\[
\sum_{j>b}p_j\le(q-\tau)(m+1)+b\tau+
\binom{\tau+1}{2}-\binom{b+1}{2}-2I.
\]
The difference from the coarser bound is \((b-\tau)(b-\tau+1)/2+2I\ge0\). With \(\tau=q+D\), this gives \(D(m+1)\le(q+D)^2\). Taking \(D=1\) whenever the gap is at least two gives \(m\le q(q+2)\), including \(q=0\).

**PROVED — CORRECT, lines 86–90, (2).** After deletion there are \(q\) signs of each kind. In the order with all negatives first their balance sum is \(-q^2\). Each target-before-own inversion adds two, and the \(f\) retained targets before \(p_r\) each precede at least \(q-r+1\) own picks. Moving the \(p_r-r-f\) neutral goods before \(p_r\) to just before it earns at least one per good, since the balance there is \(f-r+1\). Neutral goods after it can go last. This also works for the deleted good, which has zero weight. Thus the defect is at least
\[
-q^2+2f(q-r+1)+p_r-r-f
\ge p_r-r^2-(q-r)^2.
\]
The coefficient of \(f\) is positive and \(f\ge r\), proving (2).

**PROVED — CORRECT, lines 94–98.** An empty bundle forces every neighbour to have at most one and every distance-two agent at most two, contradicting \(m\ge3n\). For the stated adjacent gap,
\[
D((n-2)p+2q+D+2)\le(q+D)^2
\]
gives \(D(n-2)p\le q^2-2D<q^2\). Comparing the centre with a minimum agent gives \(k\le1+24p/23\), including when the minimum is the centre. Comparing the centre with a largest leaf gives \(Q\le2k+1+k^2/(23p)\). For the last estimate, \(k<3p\) yields \(Q\le3+(48+9)p/23<3+3p\).

**PROVED — CORRECT, lines 100–109.** The suffix has \(2n+1\) slots, ensuring a triple occurrence. Both endpoints of the chosen edge are nonempty. With no suffix pick for \(j\), the proposed sum is exactly the suffix count of \(i\) minus two. With both agents picking in the suffix the walks sum to zero at the cut. A first nonfinal pick raises one walk immediately. A final \(j\)-pick first lowers \(H_{ji}\) by one, then two nonfinal \(i\)-picks raise it twice. Each eligible outside good can use the better cuts in the two separate observer profiles. At every other slot the chronological sum is at least \(-2\), since only the two final deletions can leave an uncancelled negative unit each. Thus \(0\ge3(s-Q)-2m\), giving \(m\le6n+12+9m/n\). At \(n=25\), \(6+12/n<11(1-9/n)\), and the inequality improves thereafter.

Consequently \(p\le10\), \(k\le p+1\) by integrality, and \(np>(p+1)(p+3)\) since \(p+4+3/p\le17<25\) for \(1\le p\le10\). A difference of two on any edge is impossible. Hence \(3\le k\le11\) and each leaf has \(k-1,k,k+1\) goods.

## 4. The late-position sum

**PROVED — CORRECT, lines 113–124, (3) and the cut.** Failure of the ceiling test means \(n-2-3d>2\lfloor(d-1)/3\rfloor\). Together with failure of the first test this gives (3), including the stated bounds directly at \(d=0\). Summing (1) over the leaves gives
\[
\frac{m(m+1)-\gamma(\gamma+1)}2
\le m+(m+1)(m-hn-1)+h^2(n-1).
\]
This rearranges to line 122. For \(h=2\) the quadratic product is decreasing on the given interval, and at \(10n/3\) it exceeds \(20n^2/9\). The resulting excess over \(n(n+1)\) is at least \(11n^2/9-9n+10>0\). For \(h\ge3\), write the product as \(h^2n^2-(m-hn)^2+2hn-m\). Subtracting \((hn/2)(hn/2+1)\) from the draft’s lower bound gives at least
\[
h^2n(11n/36-2-1/(2h))+2+2h^2>0.
\]
Also \(hn/2>h^2+1\) for \(3\le h\le10,\ n\ge25\). Applying (2) at \(r=h\) in the two directions gives precisely the two early-count restrictions.

**PROVED — CORRECT, lines 126–141, (4).** Through \(\gamma\) there are \(h\) centre turns and \(ha+hu+(h-1)(t+v)-z+kw\) leaf turns. This gives the claimed \(\gamma\). The count \(m-\gamma-u=3t+2v+z+1=L\) includes the final centre pick. Removing the \(u\) largest slots would leave the minimal sum, so the actual remaining sum exceeds it by \(D\). Replacing the largest of those first \(L\) slots by \(c_k\) bounds \(D\ge c_k-(\gamma+L)=e+1-L\), even when the right side is negative.

Writing \(B=L-1\), the upper bound minus the lower bound is
\[
t(2m+2+h^2)+v(m+1+h^2)-B\gamma-\frac{B(B+3)}2+e-D.
\]
With \(B=3t+2v+z\), substitution gives the \(t,v\) coefficients in (4), the mixed \(tv\) terms cancel, and the remaining terms are \(-z(\gamma+(z+3)/2)-w(3t+2v)+e-D\). The coarser bounds for \(v\) permit any shortfall counted by \(z\).

**PROVED — CORRECT, lines 145–151.** After using the delay bound and \(t\le n-1\), the two coefficient bounds at \(n=25\) are \(-7/2,-175/2\) for the \(t\)-coefficient at \(k=4,11\), and \(-41,-125\) for \(v\). Convexity bounds the intervening values, and increasing \(n\) decreases both. The \(z\)-coefficient is strictly negative. Thus \(t=v=z=0\).

If a \(k\)-leaf exists, its \(h\)-th turn precedes \(\gamma\). The centre has both \(\gamma,c_k\) after that turn, so (1) implies \(2hn+1\le kn+1+h^2\), impossible for \(3\le h\le10\) since \((h-1)25>h^2\). If all leaves have \(h\) goods, the last two turns belong to the centre. The owner of the latest \((h-1)\)-st pick has every other agent’s corresponding pick before it. A leaf owner therefore has two turns of sum at least \(2R+1\) subject to (1), forcing \((h-2)n\le1+(h-1)^2\). A centre owner has three such turns, forcing \(R\le3+(h-1)^2\). Both contradict \(R\ge(h-1)n\) and \(n\ge25,\ 3\le h\le10\), with the first contradiction using \((h-2)n>1+(h-1)^2\). This rules out every \(k\ge4\) still under consideration, at **all** \(m\ge3n\). The maximum with \(k=3\) is \(3+4(n-1)=4n-1\).

## 5. The integer gap

**PROVED — CORRECT, lines 155–164, (5).** For a four-item leaf with one early turn, \(b=1,\tau=2\) in (1) gives \(2m+6-2I\), with \(I=1\) exactly when \(c_1\) precedes its start. With none it gives \(2m+5\). A start before \(c_1\) implies \(c_1\le5\) by (2) with \(q=3,r=1\). At most four such starts fit. The bonus \(z\) may also count zero-early triples, which only weakens the bound. Subtracting \(2t-E-z\) from the right side of (4) gives (5), since \(t/2-2a-1/2=r/2\).

**PROVED — CORRECT, lines 166–176, (6).** Substituting \(e-D\le3t+2v+z\) into (5) leaves a nonnegative \(z\)-cost and gives
\[
(n-4)v\le t(d-3a+5)/2+8.
\]
For \(t\ge4\) this forces \(3a\le d+5+16/t\le d+9\), and \(a\le t\) suffices for \(t\le3\). Thus \(t\le4d/3+3\) and \(u+v+w=n-1-2a-d\ge n-7-5d/3\). Substitution of \(d\le3(n-1)/11\) yields the two displayed estimates at \(n=25\) and above. Also \(d+5\le n/2\), and \(n^2/8+8\le n(n-4)/5\) follows from \(3n^2-32n-320\ge0\). Hence \(u+w\ge n/20>1\).

For such a triple the centre has either one or zero picks before its second turn. With one, the inversion count is \(B\) and (1) gives \(\gamma+c_3\le m+5-2B\). With zero, \(B=2,\ c_1\ge3\), and \(c_1+\gamma+c_3\le m+4\) gives the same conclusion. Subtracting \(2\gamma+1\) proves (6).

**PROVED — CORRECT, lines 178–190, (7)–(8), with (7) conditional on \(a\ge2\).** If \(c_1\le2\), every two-item start is before it or at most 2 by (2). Two such starts and the centre cannot fit. For \(a\ge2\), therefore, all those starts precede \(c_1\), and a nonzero \(E\) requires fitting them and the contributing four-item starts into at most four positions. This proves (7). Keep the condition \(a\ge2\) explicit beside the display. The example itself has \(a=1,c_1=1\).

For \(J<0\), (6) forces \(B=0\). For a \(u\)-leaf lift \(c_1\) to rank 1 and \(\gamma\) to rank \(q+1\). Moving the first good within the prefix before \(p\) leaves \(p,q\) unchanged, and moving the second within the prefix before \(b'\) leaves \(b'\) unchanged. The comparison gives \(b'\le m+3-p\le m+2-c_1\). Distinctness costs at least \(u(c_1-2)\) when \(c_1\ge3\). If \(w=0\), use \(u\ge2\) and \(E\le2(c_1-1)\) to get \(E-D\le2\), also immediate for \(c_1\le2\). If \(w>0\), \(E\le2t\le3tw\). This proves (8).

**PROVED — CORRECT, lines 194–202, (9)–(10).** Substitute \(\lfloor(d-1)/3\rfloor=a+\lfloor r/3\rfloor\) in (3). The other bound on \(J_0\) uses \(n\ge3d+5\). The identity \(3t=4d-1-r\) then gives the stated positive-\(r\) bound on \(t\). In (5), both \(v,z\) have coefficients at least \(n-2\) since \(\gamma>n\). Use \(e\le J_0+2x-2w+2\) and discard nonnegative costs to get (10).

**PROVED — CORRECT, line 204.** If \(J_0\ge0\), (9) forces \(r=-b\le-1\). Thus \(d\le3a\) and \(23\le3d+2a\le11a\), so \(a\ge3,\ 3t\ge23+a\). Now \(E\le2\), \(J_0\le-1+2\lceil b/3\rceil\). The right side of (10) is at most \(-4b+3+2\lceil b/3\rceil\), negative at \(b=2\) and decreasing thereafter. At \(b=1\), \(t=4a\ge12\) gives at most \(-1\).

**PROVED — CORRECT, lines 206–210.** If \(J\ge0\), then \(x\ge1\) and \(-2x\le J_0\le-1-2\lfloor r/3\rfloor\), so \(r\le3x-1\). For \(r\le0\) the right side of (10) is at most 9. For \(r>0\), the margin at \(x=1\) is \((7n-139)/11>0\), and the margin’s slope is \((5n-38)/11>0\). Hence \(J<0\).

**PROVED — CORRECT, lines 212–216.** Now \(e\le1\) and (8) absorbs the early-start bonus, giving \((n-2)x\le tr/2+3\). From \(J_0\ge-2-2x\), (9) gives \(r\le3x+2\). For \(x\ge1,\ r\le4x\), the margin is at least \((3n-14)x/11-3>0\). Otherwise \(x=1,r=5\), and \(5t/2+3\le10(n-1)/11-2<n-2\). Thus \(x=0\).

**PROVED — CORRECT, lines 218–222.** Since \(J_0<0\) and \(J\ge-2\), \(w=0\), \(J_0\in\{-2,-1\}\), \(r\le2\). For \(a=0\) this violates (9). For \(a=1\), \(n=3d+5\) or \(3d+6\), so \(11d\le3n-3\) implies \(2d\le15\), and more precisely \(r=d-4\le2\) gives \(d\le6,\ n\le24\). Thus \(a\ge2\). The loss estimate with \(c_1\ge a+1\), \(E\le4\) and \(e\le1\) yields
\[
(a-1)u\le D\le tr/2+5.
\]
If \(t\le5\), \(u=n-1-2t+d\ge14\) contradicts \(D\le10\). For \(t\ge6\), nonnegativity implies \(r\ge-1\), hence \(d\ge3a\ge6\). Now \(n\ge3d+2a+3\) gives \(u\ge2d+2>t+5\), whereas \(D\le t+5\). This closes the gap including \(d=0\). The repaired constructions and the exception prove the theorem.

## 6. Computational audit

**COMPUTED — CORRECT, lines 226–236.** My independent ranking checker loops over deletions and treats the deleted good as neutral. Between consecutive own picks, every newly eligible retained target can be ranked immediately, since moving it ahead of neutral goods or the next own pick weakly improves the objective. The remaining choice is how many eligible neutral goods to rank before the next own pick. For each total neutral count I kept the best previous signed score, using a running maximum over smaller counts. Eligibility depends only on the next own turn, so earlier eligible neutral goods can be used first. This maximizes over feasible rankings without using the release’s prefix-walk implementation or its target-subset state.

For the unmodified word I obtained the following maxima over all 144 directed deletion choices, grouped into 46 arcs.

| Leaf | Number | Centre observing leaf | Leaf observing centre |
|---|---:|---:|---:|
| \(A\) | 1 | −76 | 0 |
| \(S_i\) | 15 | 0 | 0 |
| \(T_i\) | 7 | −5 | −1 |

Each separate swap gave exactly one positive arc.

| Swapped turns | Observer | Target | Maximum defect |
|---|---|---|---:|
| 2, 3 | \(A\) | \(C\) | 1 |
| 43, 62 | \(T_0\) | \(C\) | 18 |
| 64, 78 | \(S_{14}\) | \(C\) | 14 |

For \(n=3,25\) with the centre first, the original line-35 word failed for every \(1\le j<n\) and passed at \(j=0,n\). Using the repair, I checked every length in the two claimed intervals for \(3\le n\le55\), including zero, for **5,726 words**. All passed.

**COMPUTED — CORRECT, line 238.** My independent count checker summed the entire suffix after \(\gamma\). For the \(u\) distinct last turns it used the sum of the largest \(u\) integers at most \(m\), reduced to the largest \(u\) at most \(\min(m,m+2-c_1)\) when \(J<0\). It added the bounds for \(c_3\), the four-item leaves and the \(v\)-leaves directly. For \(25\le n\le54,\ 0\le d<d_n\), all **328** lengths had zero surviving patterns. At \(n=24,d=6\) the survivors, recording the first admissible \(c_1\), were
\[
(a,u,v,w,z,c_1)=(1,15,0,0,0,1),\quad(2,13,0,0,0,3).
\]
The first matches the explicit word. The second is a count pattern only.

**PROVED — CORRECT coverage, lines 234–238.** In `programs/rankings.py`, `worst` permits exactly the next own pick or a good preceding that pick, with unrestricted remaining goods after the final own pick. Sorting neutral goods is valid by nested eligibility. `brute` fixes other agents’ rankings chronologically, which suffices by relabelling turns. In `programs/positions.py`, `walk` includes the deleted target as a pair turn with zero increment. `candidates` ranges over all \(a\) consistent with \(t=a+d\), all splits of the triples, and every \(0\le z\le t+v\). Its preliminary delay test follows from \(e-D\le L-1\). Its later test uses \(m+4-2\gamma=J+2\), so `room < 2` is exactly \(J<0\). It conditions the stronger start restriction on \(a\ge2\). The loop includes \(d=0\) and breaks at the first positive passing test. The proof handles larger centre sizes and unbounded \(n\) analytically. No finite extrapolation is needed.

**COMPUTED — CORRECT saved outputs.** I verified all seven manifest entries with SHA-256 and ran both supplied Python programs sequentially with bytecode writing disabled. Both outputs matched the saved files byte for byte, including the four short-word comparisons in both directions.

## What failed and what I did not check

**PROVED — WRONG, line 35 only.** The unrestricted first-\(j\) reversal fails when a singleton prefers a doubled neighbour’s first good after deletion of the second. The centre-first, leaves-only repetition for \(j<n\) above repairs the inclusion. The release’s computational checks concern the exception and the gap, so they do not detect this error.

**OPEN — Scope of verification.** I did not run `sh run_checks.sh` in the read-only release because it creates a temporary directory there. I checked the hashes and program outputs separately. The web tool could read the source text but could not render the requested PDF screenshot. I cross-checked the model, problem and formula against the [v2 HTML](https://arxiv.org/html/2612.02800v2) and [version record](https://arxiv.org/abs/2612.02800v2). I did not verify the search history in line 240, the production-history statements, unrelated source results, or the companion manuscript. I did not determine whether the second control pattern is realizable, classify spectra below 25, or address the second question of Problem 6.2.
