# Referee report on *More zero-weight edges can eliminate draws in weighted tree games*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-383](../papers/zero-weight-draws/paper.md), version 1, in a separate session of the same kind of system as the author of the verified draft. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-383. OpenAI Codex then extended the argument to every target and wrote the proof, programs and text. Anthropic Claude commissioned the work. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer reproduced the degree-25 inequalities, the degree-seven example and the binary certificates. No proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `02870a2c2c2ce10fbba971857bffb9a19f6c27463e14721c11babff6b8c57c6d`.

CORRECT

**PROVED — CORRECT.** The first conjecture on p. 17 of [Karmakar, Podder, Roy and Sadhukhan, arXiv:2406.00831v2](https://arxiv.org/pdf/2406.00831) is false. The example in `paper.md`, lines 9–21, works for every integer \(\kappa\ge2\) and every interior capital pair, with one fixed offspring law and one fixed pair of strictly positive weight distributions. Both signed masses decrease strictly.

**PROVED — CORRECT.** Theorems 1–3 hold with the stated quantifiers. In the binary example, the endpoint has exactly the three zero-draw states listed in Theorem 2. I additionally obtain \(d_{11}(p)>0\). Theorem 3 explains the mechanism near criticality, but its displayed sufficient bound does not certify the particular rational point of Theorem 2. Section 4 supplies the required independent proof.

**COMPUTED — CORRECT.** Independent exact arithmetic reproduced the scalar tests, the binary inequalities in all four states, the eight mixed-state bounds and all four control failures. Both supplied programs reproduced their saved outputs byte for byte. All seven SHA-256 entries matched.

## 1. Source, rules and quantifiers

**PROVED — CORRECT, lines 9–31, 234–235.** I compared the paper with [source [1], §§3.1–3.2, 4, 5 and 6.1–6.3](https://arxiv.org/pdf/2406.00831). The PDF identifies itself as v2, 15 January 2025. The question on pp. 16–17 fixes the offspring law, indexes the probability by the same pair of capitals on both sides, and allows
\[
p_0>\rho_0,\qquad 0\le p_1\le\rho_1,\qquad
0\le p_{-1}\le\rho_{-1}.
\]
The preceding simulations use target three. The conjecture gives the full interior capital range. Both examples cover target three, even under a reading confined to that target.

The source uses the unconditioned tree, reveals all weights, and adds the weight to the mover's capital. Its prose on moving to a leaf could appear ambiguous when that move also bankrupts the mover. The boundary values before Lemma 1 and equations (6.4)–(6.8) resolve this. The next player wins with probability one at opponent capital zero, even at a leaf. At opponent capital \(\kappa\) the next player loses immediately. Thus the paper uses the source's recurrence convention. An interior player at a leaf loses.

In the order \((0,+1,-1)\), the main example changes the masses from \((.4,.001,.599)\) to \((.9996,.0002,.0002)\). The offspring probabilities remain \(\chi(0)=.1,\ \chi(25)=.9\). The binary comparison holds \(p_1=.135\) fixed and transfers the entire negative mass \(.01\) to zero. Both comparisons satisfy the source's hypothesis on the change of law.

## 2. Outcome recursion and draw certificates

**PROVED — CORRECT, lines 35–51.** Let \(L\) denote loss probability and \(U\) the complement of win probability for the mover. Extend both matrices at second capital \(0,\kappa\) by \(1,0\), respectively. For a move of weight \(s\), the new ordered capitals are \((j,i+s)\). Conditional on the child count, the child subtrees with their incoming weights are independent. All children must give the opponent a win for the mover to lose, and no child may give the opponent a loss for the mover to have no winning move. Averaging the corresponding products gives
\[
g(X)_{ij}=G\left(\sum_s p_s(1-X_{j,i+s})\right),\qquad
L=g(U),\quad U=g(L).
\]
The empty product is one. The terminal values apply at every iteration.

Start with interior \(L_0=0,\ U_0=J\) and update by \((g(U_n),g(L_n))\). The certified losses and wins increase with the allowed decision depth. On any realized locally finite tree, a winning strategy with unbounded play lengths would give a finitely branching tree of plays of unbounded height. König's lemma would supply an infinite play against the strategy, a contradiction. Thus every forced outcome enters at finite depth. At a position in neither forced class, there is no move to an opponent loss and some move avoids an opponent win. Such a move preserves the draw class. This gives \(d=U-L\) and justifies the interpretation independently of duration preferences.

The even iterates are \(h^n(0),h^n(J)\) for \(h=g^2\). Continuity of the pgf on the closed unit interval and monotonicity of \(h\) give the extremal fixed points and both comparison tests. Strict increase of \(G\) gives
\[
d_{ij}>0\iff \sum_s p_s d_{j,i+s}>0,
\]
with zero terminal differences. Two legal steps with weights \(s,t\) lead to \((i+s,j+t)\). When all masses are positive, choosing one weight zero permits every unit step in the interior grid. The one-state case needs no propagation. These derivations also avoid relying on the matrix indexing conventions in [1] at \(\kappa=2\).

## 3. Theorem 1 and the scalar comparison

### Uniform positive and zero bounds

**PROVED — CORRECT, lines 53–95.** At \((1,1)\) the argument is \(1-rX_{11}-sX_{12}\), including \(X_{12}=0\) for target two. If \(L_{11}\le a,\ U_{11}\ge b\) at one iteration, the next loss is at most \(G(1-rb)\) and the next non-win probability is at least \(G(1-s-ra)\). The initial pair satisfies the bounds. With \(a=3/20,\ b=7/25\), the exact comparisons are
\[
18\cdot111^{25}<125^{25},\qquad 5\cdot939^{25}>1000^{25}.
\]
Consequently \(d_{11}\ge13/100\), and propagation gives positivity everywhere.

For an output entry of \(h\), put \(u=A_{ji}(X)\) and \(v=A_{ij}(g(X))\). The outer zero move uses precisely \(g(X)_{ji}\). Each inner argument has absolute derivative row sum at most one, and terminal entries have derivative zero. Hence
\[
\|\nabla h_{ij}\|_1
\le G'(v)\big[p_0G'(u)+\delta d\pi\big]
\le(d\pi)^2\big[(uv)^{d-1}+\delta\big].
\]
Here \(d\) denotes the nonzero offspring count. The signed moves contribute at most \(\delta\) to \(v\), so \(v\le\pi+\delta-\pi u^d\). For \(T=\pi+\delta\), the maximum of \(u(T-\pi u^d)\) on \(u\ge0\) is
\[
\frac{dT}{d+1}\left(\frac{T}{(d+1)\pi}\right)^{1/d}.
\]
Raising this to \(d-1\) and multiplying by \((d\pi)^2\) gives the first term of \(K\) in line 78. Maximizing over the larger domain is valid even if the maximizer exceeds one.

For \(\delta=1/2500\), the additive term is \(81/400\). The remaining comparison is exactly lines 92–94, with positive right-hand budget \(319/400\). It passes by integer powers. Integrating the derivative along the segment joining the two fixed points gives \(\|U-L\|_\infty\le K\|U-L\|_\infty\), so \(U=L\). Neither bound depends on the matrix dimension.

### Family and boundary cases

**PROVED — CORRECT, lines 97–107.** For \(r=1/[d(1-\pi)]<1\), \(F(x)=G(1-rx)\) crosses the diagonal exactly once in \((0,1)\). Set \(z=1-rx_*\), \(B=1-r(1-\pi)\). Then
\[
z+r\pi z^d=B,\qquad -F'(x_*)=d(B-z)/z.
\]
The slope magnitude exceeds one precisely when \(z<dB/(d+1)\). Substitution into the increasing polynomial on the left gives \(r\pi B^{d-1}>C_d\). With \(B=(d-1)/d\), this is exactly the lower bound on \(\pi\). The slope gives \(F(x_*+t)<x_*-t\) and \(F(x_*-t)>x_*+t\) for sufficiently small positive \(t\). Both strict inequalities survive a sufficiently small positive \(s<1-r\). Since \(K(0)<1\), choose \(\delta>0\) small enough for contraction and for \(\delta/2<\min(s,1-r-s)\). This explicitly ensures both strict reductions and \(p_0>r\), uniformly in \(\kappa\).

For the lower endpoint \(\pi_*\), the comparison with \(1-1/d\) reduces to \((d+1)^{d-1}<(d-1)^d\). The differences \((d-1)^d-(d+1)^{d-1}\) for \(d=2,\ldots,8\) are
\[
-2,\ -8,\ -44,\ -272,\ -1182,\ 17792,\ 981832.
\]
For \(d\ge9\), \((1+2/(d-1))^{d-1}<e^2<8\le d-1\). The derivative of \(r\pi_*(1-r(1-\pi_*))^{d-1}\) has the sign of \(1-dr(1-\pi_*)\). Its strict interior maximum equals \(C_d\), so the value at \(1\) is \(\pi_*^d<C_d\). This proves nonemptiness for every stated degree.

**PROVED — CORRECT, lines 109–111.** For target two, \(F(x)=G(1-p_1-rx)\) and \(B=\pi(1-p_1)+(1-\pi)p_{-1}\), agreeing with [Theorem 4.4(iv) of [1]](https://arxiv.org/pdf/2406.00831). For \(r>0\), \(u=1-p_1-rx\) is injective and \(B-r\pi u^d\) is the next argument. The same maximization bounds \((F^2)'\) by \((r\pi B^{d-1}/C_d)^{(d+1)/d}\). At equality the derivative can be one at only one point. Integration on any nontrivial interval therefore proves strict decrease of \(F^2(x)-x\). Above threshold the fixed point of \(F\) has slope magnitude greater than one, yielding the strict bracket. At \(r=0\) the map is constant.

For the degree-seven example the excesses over \(C_7\), multiplied by \(10^6\) and floored, are \(196,-387\), respectively. For degrees two through six put \(M(r)=r\pi(1-(1-\pi)r)^{d-1}\). If its maximum is interior, the degree comparison forces the maximum to be at most \(C_d\). Otherwise \(M\) is nondecreasing on \([0,1]\). In this latter case, for \(r>0\) the actual expression is
\[
M(r)\left(1-\frac{p_1}{1-(1-\pi)r}\right)^{d-1}.
\]
For clarity, monotonicity of \(M\) alone would not suffice. If the starting expression exceeds \(C_d\), then \(M(1)=\pi^d>C_d\), and one must still exclude a decrease at fixed positive \(p_1\). Here is the direct check. Write \(A=1-p_1\). The maximum of \(r\pi(A-(1-\pi)r)^{d-1}\) occurs at \(A/[d(1-\pi)]\) on the unconstrained positive range. If this is below one, then \(A<d(1-\pi)\) and the maximum is
\[
\frac{\pi A^d(d-1)^{d-1}}{d^d(1-\pi)}
\le \frac{(d-1)^d}{d^d}
\quad\text{when }\pi\le 1-1/d
\]
using \(A\le1\) and \(\pi/(1-\pi)\le d-1\). For \(\pi>1-1/d\), use \(A<d(1-\pi)\) to bound the maximum by \(\pi[(d-1)(1-\pi)]^{d-1}\), decreasing in \(\pi\) on this range and at most \((d-1)^d/d^d\). Both bounds are at most \(C_d\). Otherwise the expression increases up to \(r=1\), and reducing \(p_1\) can only increase it further. This fills in the maximization implicit in line 111.

## 4. Theorem 2

**PROVED and COMPUTED — CORRECT, lines 115–136.** I used a separate integer count. For a fixed six-edge assignment and a fixed root state, give each grandchild \(N=10^5\) equally likely labels. A first move reaching zero contributes \(N^2\) losing continuations and one reaching three contributes zero. For an interior move reaching capital \(a\), let \(w_e\) be \(0,N\), or the input numerator at \((a,j+e)\) according as the reply bankrupts the opponent, wins immediately, or continues. The number of label pairs permitting an opponent win is
\[
N^2-(N-w_{e_1})(N-w_{e_2}).
\]
Multiply the two child counts and the six edge masses, then sum over the \(729\) assignments. This integrates the four frontier bits exactly. It uses the game rules directly and gives denominator \(200^6N^4\).

For \(X,Y\) in lines 126–127, the resulting floors at scale \(10^8\), in row order, are
\[
\begin{aligned}
X-h(X)&:\quad(7825,437,448,8),\\
h(Y)-Y&:\quad(8049,347,163,19).
\end{aligned}
\]
All are strictly positive. The lower bounds on \(10^5d\) are \((4000,19,10,10)\). I also obtained the four one-step numerators in line 133 directly by conditioning on the root weights.

**PROVED and COMPUTED — CORRECT, lines 138–152.** At \(q=173/200\), the upper state has \(F(x)=q^2(1-x)^2\). Writing \(w=q(1-x)\) bounds \((F^2)'=4q^3w(1-w^2)\) by \(8q^3/(3\sqrt3)<1\), since \(4q^2=29929/10000<3\). The signs of \(F(x)-x\) at \(.33,.34\) are given by \(2351281/400000000\) and \(-1407319/100000000\), respectively. Hence its common value \(c\) lies strictly between them.

The one-step update at \((2,1)\) is \(q^2(1-X_{12})^2\). Substituting at \((1,2)\) gives \(T_c(x)=(1-(1-q)c-q^3(1-x)^2)^2\). Its inner expression is positive, so it increases with \(x\) and decreases with \(c\). Starting at zero with \(c=.34\) and flooring after each step to thousandths gives
\[
94,\ 178,\ 267,\ 367,\ 482,\ 609,\ 731,\ 823
\]
in thousandths. Every solution in the cube is therefore above \(4/5\). On that interval \(0\le T_c'\le4q^3/5<1\), proving uniqueness and then equality in the transposed state.

**PROVED — Additional boundary check, lines 121 and 138–152.** The omitted state \((1,1)\) actually retains draws at \(p\). Write \(y=L_{12}=U_{12}\). Exact substitution gives \(T_{.33}(.91)<.91\), with slack
\[
\.91-T_{.33}(.91)=
\frac{45475775980532164071}{6400000000000000000000}.
\]
Thus \(y<.91\) by the preceding derivative bound. Put \(C=1-(1-q)y\). Then \(qC>3034939/4000000>3/4\). The scalar update at \((1,1)\) is \(f(x)=(C-qx)^2\). The two roots \(u<v\) with sum \(1/q\) and product \((1-qC)/q^2\) are real, distinct and positive, since the discriminant is \((4qC-3)/q^2\) and \(qC<1\). They satisfy \(u^2=C-qv,\ v^2=C-qu\), so both are below one and \(f\) exchanges \(u^2,v^2\). Keeping the three solved entries fixed gives two fixed points of \(h\). Hence \(d_{11}(p)>0\). The precise three-state wording in Theorem 2 matters.

## 5. Theorem 3 and its examples

**PROVED — CORRECT, lines 156–188.** At the endpoint both capitals at \(m=\kappa-1\) stay there on zero moves, and a positive move wins. This is the target-two game, including leaves. From \(a=m-1\), a positive move takes the mover to \(m\). If every reply uses a zero edge and leaves a positive edge available, the original mover wins within three moves. No replies also suffices. With \(r=q-\epsilon,\ s=1-q\), the probability of this event for at least one first move is
\[
B=1-G(1-sG(r(1-G(q)))).
\]
For \(0<r\le q<1\) this is positive, since \(G(q)<1\), \(G(t)>0\) for \(t>0\), and \(G\) is strictly increasing.

If draws vanish everywhere, then \(X=L=U=g(X)\), and \(1-X_{am}\ge B\). For \(u=A_{aa}(X)\), the zero and positive terms give \(u+rG(u)\ge r+sB\), including \(a=1\) where the negative term is zero. The function \(t+rG(t)\) is continuous and strictly increasing with endpoint values \(rG(0)<r+sB<1+r\). Its inverse gives a continuous lower bound \(v\le u\). At \((q_*,0)\), \(v>z(q_*)\), and \(G''>0\) on \((0,1)\) because some offspring count at least two has positive mass. Thus \(rG'(v)>1\) throughout a neighborhood independent of \(\kappa\). Also \(0<v\le u\le1-rG(u)<1\).

Increasing \(X_{aa}\) alone by \(t>0\) decreases the inner argument at \(aa\) by \(rt\). All other inner outputs weakly decrease. The outer zero term alone yields
\[
h(X+tE_{aa})_{aa}\ge G(u+r[G(u)-G(u-rt)])
=X_{aa}+r^2G'(u)^2t+o(t).
\]
This exceeds \(X_{aa}+t\) for sufficiently small \(t\). Other entries weakly increase after the two steps, contradicting greatest fixed point \(U=X\). Only \(t\) may need a state-dependent choice. The neighborhood for \(q,\epsilon\) came from \(v\), independently of the target. The proof differentiates strictly inside the unit interval, so it covers infinite mean.

**PROVED — CORRECT, lines 192–214.** Substituting \(p_1=1-q,\ p_{-1}=0\) in [source [1], Theorem 4.4(i)–(iii)](https://arxiv.org/pdf/2406.00831) gives the three displayed tests. For a direct check, write \(A=1-\pi+\pi q\) in the binomial case and \(D_0=1-(1-\pi)q\) in the negative-binomial case. The critical equations respectively give
\[
1-\pi+\pi z=\frac{dA}{d+1},\qquad
z=q-\lambda^{-1},\qquad
1-(1-\pi)z=\frac{kD_0}{k-1}.
\]
Substitution gives \(qG'(z)=1\) and \(qG(z)=q-z\) in all three cases. The indicated bases are positive, \(z<1\) and \(G(z)<1\), hence \(z>0\). The three left sides increase from zero and exceed their thresholds at one under the stated restrictions. The equation \(z=q(1-G(z))\) gives strict increase of \(z\) with \(q>0\), and hence of \(qG'(z)\).

For \(D(t)=q(1-G(t))\), a distinct exchanged pair would straddle its unique fixed point \(z\). The three forms of \(R=(-D')^{-1/2}\) have positive second derivative on \((0,1)\). Differentiating \(R(t)R(D(t))\) twice cancels the cross terms because \(2R'D'+RD''=0\). The remaining terms are positive, as in lines 210–212. For \(q<1\), \(D\) takes interior points to interior points. Rolle's theorem on the two intervals between the three fixed points of \(D^2\) gives two points where \(1/\sqrt{(D^2)'}=1\). Strict convexity gives \(1/(qG'(z))<1\), excluding such a pair at and below criticality. At \(q=0\) the update is constant. This proves the required endpoint hypothesis, including equality.

## 6. Programs, controls and scope

**COMPUTED — CORRECT, lines 216–220.** I wrote and ran `independent.py` in the assigned working folder. I checked `certificates.py` lines 5–90 and `trees.py` lines 11–63, then ran both sequentially with assertions enabled. Their outputs matched the saved files exactly. The independent count matched every saved integer margin for both matrices, both laws and all four states. For the boundary control, zero-mass assignments contribute zero and can be skipped. The four rejections have specific causes.

| Control | Exact failure |
|---|---|
| \(s=1/100\) | \(G(1-s-ra)<b\) |
| \(\delta=1/500\) | The additive contraction term alone is \(81/80\) |
| Binary endpoint | The lower margin at \(12\) and upper margins at \(21,22\) are negative |
| \(q=867/1000\) | \(4q^2>3\) |

**PROVED — CORRECT, lines 21, 163–179 and 222.** Theorem 3 gives a neighborhood result. At the specific binary point of Theorem 2, \(G(t)=t^2\) and \(r=171/200\), its test \(rG'(v)>1\) would require \(r+sB>3/(4r)\). Exact substitution gives \(r+sB<50/57=3/(4r)\). Thus the general proof explains the phenomenon qualitatively. The rational matrix proof establishes that particular example. For target two and \(p_1=0\), deleting negative edges preserves outcomes because each deleted move loses immediately, and a vertex with only such moves is losing. The stochastic-order discussion cited in line 222 appears on p. 3 of [Holroyd and Martin, *Galton–Watson games*](https://arxiv.org/pdf/1904.04150).

## What failed and what I did not check

**COMPUTED.** An attempted auxiliary upper bound \(y\le.85\) for the binary mixed state failed the proposed test, since \(T_{.33}(.85)>.85\). The bound \(.91\) above passes. The four release controls failed their intended sufficient conditions. I found no erroneous theorem or missing case in the submitted mathematical argument.

**OPEN — Scope of this review.** I did not settle the strictly interior deterministic regular-tree question at targets at least three or the second conjecture on p. 17. I did not reproduce the search history in lines 224–230, the unavailable exploratory scans, or the source simulations. I checked the source passages used in the arguments and did not audit the rest of either source. I verified the hashes and ran the programs directly, without executing the shell wrapper that creates a temporary directory in the read-only release.
