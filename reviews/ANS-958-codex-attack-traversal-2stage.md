# ANS-958 (excerpt for AMR-2026-172): two-stage stateful traversals

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is an excerpt from a longer answer of OpenAI Codex, not a review: the sections with the two constructions and their proofs, which are the source of [AMR-2026-172](../papers/two-stage-stateful-traversals/paper.md). The sections on the source, the computations and the search, and the programs, are not included. In this copy every `\operatorname` is replaced by `\mathrm`; otherwise the text of the excerpt is unchanged. SHA-256 of the complete report: `f91fedd6198c7fb254393abfd5b3647e9bf122ea9913ab8ba174cb8c3a1b279d`.

## 2. PROVED — the two-stage lower bound

### 2.1 A first-letter marker

Let \(D=(Q,\{0,1\},\delta,s,\{t\})\) be a complete binary DFA. Allow \(s=t\). Adjoin a fresh state \(b\) and extend the transition function by
\[
\delta'(b,0)=\delta'(b,1)=s,\qquad
\delta'|_{Q\times\{0,1\}}=\delta.
\]
Write \(Q'=Q\sqcup\{b\}\). Adjoin one more fresh state \(i\), giving the shared state set \(S=Q'\sqcup\{i\}\). Set \(A_0=A_1=A_2=\{0,1\}\). For each input bit \(a\) and intermediate bit \(c\), define
\[
\begin{aligned}
f(i,a)&=(b,1),\\
f(u,a)&=(\delta'(u,a),0) &&(u\in Q'),\\
g(u,c)&=(b,\mathbf1[u=t]\cdot c) &&(u\in S).
\end{aligned}
\]

The second stage is a constant reset with a single exceptional output entry. The state \(i\) has no incoming first-stage transitions.

**Claim.** The complete set of uniform counterexamples is
\[
\boxed{\ \{(i,xyv):x,y\in\{0,1\},\ v\in\{0,1\}^*,\
                      \delta^*(s,v)=t\}\ .\ }
\]

**Proof.** On the empty word the schedules agree. On every nonempty word the target returns state \(b\) and an all-zero word. Indeed, an intermediate one can only come from \(i\), and then the state supplied to \(g\) is \(b\ne t\). Every other intermediate letter is zero. Every call of \(g\) resets to \(b\).

In the source, any start in \(Q'\) gives only zeros from \(f\), since \(f\) stays in \(Q'\). Thus \(g\) returns the same all-zero word and state \(b\).

From \(i\) on a word of length \(n\ge1\), the intermediate word is \(10^{n-1}\). At length one the boundary state is \(b\), so the two schedules agree. At length at least two, write the word as \(xyv\). The first call moves to \(b\), the second moves to \(s\), and the remaining calls end at \(\delta^*(s,v)\). The source traversal of \(g\) reads the initial one in precisely that state. Its first output is one exactly when \(\delta^*(s,v)=t\). All subsequent outputs are zero and the final state is \(b\). This exhausts the initial states and words. \(\square\)

Consequently, if \(d\) is the shortest distance from \(s\) to \(t\) in the DFA transition graph, the shortest uniform counterexample has length **\(d+2\)** for finite \(d\). Unreachable \(t\) gives uniform safety. The two fresh states serve different purposes. State \(i\) identifies the permitted start, and \(b\) prevents a one-letter false comparison even when \(s=t\).

For example, on \(Q=\{0,\dots,n-1\}\), take \(s=0\), \(t=n-1\) and \(\delta(j,a)=\min(j+1,n-1)\) for both bits. This already gives \(m=n+2\) and shortest length \(n+1=m-1\).

### 2.2 Explicit logspace reduction from directed reachability

For a directed graph on \(V=\{0,\ldots,n-1\}\) with specified \(s,t\), use binary DFA states \((u,j)\in V^2\). Define
\[
\begin{aligned}
\delta((u,j),0)&=(u,(j+1)\bmod n),\\
\delta((u,j),1)&=
\begin{cases}
(j,0),&(u,j)\in E,\\
(u,j),&(u,j)\notin E.
\end{cases}
\end{aligned}
\]
Use start \((s,0)\) and sole accepting state \((t,0)\).

A graph edge \(u\to v\) can be followed from \((u,0)\) by reading \(0^v1\). Conversely, the first coordinate changes only along a graph edge. Projecting a run onto that coordinate and removing stationary steps gives a graph walk, with the zero-length walk allowed. Thus DFA nonemptiness is equivalent to directed reachability.

The transducer for the reduction enumerates pairs \((u,j)\), looks up the corresponding adjacency bit, and writes the two entries of each row. It also writes the fresh rows and the reset table from §2.1. Indices, counters and the current adjacency lookup use \(O(\log n)\) work space. The target has \(n^2+2\) states and two binary tables of polynomial encoding length.

We have proved
\[
(G,s,t)\in\mathrm{STCON}
\iff (f,g)\in\mathrm{UniformUnsafety}_2,
\]
and the same map sends directed nonreachability to uniform safety. Directed reachability is NL-complete, and NL is closed under complement, so both decision problems are NL-hard. These are the standard complexity results used in the source’s Theorem 3.5. [Dong–Li, §3.3 and references 12 and 15](https://arxiv.org/pdf/2612.02336#page=9) · [Immerman–Szelepcsényi theorem](https://www.cs.tau.ac.il/~safra/Complexity/NLcoNL.pdf)

The passage from reachability to a complete binary DFA is elementary. The further step needed here is to make every undesignated start harmless while retaining two stages. The marker construction accomplishes this even though both schedules always agree on their final state.

### 2.3 Membership and conclusion

Membership follows immediately from Theorem 3.5. For completeness, a two-stage nondeterministic search guesses a start \(s\) and a boundary \(b\). Its vertex is \((b,u,v,h,d)\), initially \((b,s,b,s,0)\). On a guessed letter \(a\), compute
\[
(u',y)=f(u,a),\quad (v',c)=g(v,y),\quad
(k,z)=f(h,a),\quad (h',e)=g(k,z).
\]
Replace the last four registers by \(u',v',h',d\lor[c\ne e]\). Accept when
\[
u=b\quad\text{and}\quad(d=1\ \lor\ v\ne h).
\]

For any word the first register simulation of \(f\) determines exactly one consistent guessed boundary, namely its actual final state. For that guess, the second simulation is the true source traversal of \(g\), and \(h\) follows the fused execution. Thus acceptance is equivalent to a counterexample. The graph has at most \(2m^4\) vertices. A shortest accepting path has no repeated vertex, so a logarithmic counter suffices. Scanning the explicit tables also takes logarithmic space. This proves membership of unsafety in NL, and complementation gives membership of safety.

**Conclusion.** Uniform safety and uniform unsafety for two stages are NL-complete. For the binary restriction the lower bound already holds with a constant state update in the second stage, one exceptional output entry, and output-only observation. The result gives membership in L exactly if \(\mathrm L=\mathrm{NL}\).

## 3. PROVED — quadratic shortest counterexamples

The linear family from §2 can be strengthened by making one traversal check a congruence before the other traversal can check a second congruence. The following construction uses binary letters throughout.

Let \(p,q\ge1\). Use distinct states
\[
S=\{i,t,d\}\sqcup\{P_0,\ldots,P_{p-1}\}
                 \sqcup\{Q_0,\ldots,Q_{q-1}\}.
\]
Subscripts on the \(P\) and \(Q\) cycles are taken modulo \(p\) and \(q\), respectively. Every unspecified entry of either table is \((d,0)\).

| State | \(f(\cdot,0)\) | \(f(\cdot,1)\) |
|---|---|---|
| \(i\) | \((P_0,1)\) | \((P_0,1)\) |
| \(P_j,\ j<p-1\) | \((P_{j+1},0)\) | \((d,0)\) |
| \(P_{p-1}\) | \((P_0,0)\) | \((t,1)\) |

| State | \(g(\cdot,0)\) | \(g(\cdot,1)\) |
|---|---|---|
| \(t\) | \((d,0)\) | \((Q_0,0)\) |
| \(Q_j\) | \((Q_{j+1},0)\) | \((d,\mathbf1[j=q-1])\) |

**Claim.** A counterexample occurs precisely from \(i\) on a word
\[
x0^k1,\qquad x\in\{0,1\},\quad k\ge0,\quad
p\mid k+1,\quad q\mid k+1.
\]

**Proof.** In the fused schedule the state supplied by \(f\) to \(g\) is never a \(Q\)-state. Thus all fused outputs are zero. The only fused step ending outside \(d\) is a successful \(P_{p-1}\) transition on input one, which takes the fused execution to \(Q_0\). From \(Q_0\) the next call of \(f\) goes to \(d\), and \(d\) stays there. Hence every fused execution of length at least two ends in \(d\).

The schedules agree on lengths zero and one for every pair of stages. Consider length at least two. The source boundary lies in \(\{d,t\}\cup\{P_j\}\). From any boundary other than \(t\), \(g\) immediately goes to \(d\) and emits only zeros. A boundary of \(t\) requires the successful input one to be the last letter, since the next \(f\)-step from \(t\) goes irreversibly to \(d\).

If the initial state is a \(P\)-state and the boundary is \(t\), the intermediate word begins with zero, since the final successful one occurs at position at least two. Therefore \(g\) leaves \(t\) for \(d\) on the first letter. Starts in \(d,t\) or any \(Q\)-state take \(f\) to \(d\) immediately. This accounts for every start except \(i\).

From \(i\), ending in \(t\) requires exactly \(x0^k1\) with \(k\equiv p-1\pmod p\). The intermediate word is \(10^k1\). From boundary \(t\), its first one starts \(g\) at \(Q_0\), its zeros advance to \(Q_{k\bmod q}\), and the final one emits \(\mathbf1[k\equiv q-1\pmod q]\) and ends in \(d\). Thus the final states agree and the claimed conditions characterize all discrepancies. \(\square\)

It follows that
\[
\ell_{\min}=1+\mathrm{lcm}(p,q).
\]
Taking \(p=k,\ q=k+1\) gives \(m=2k+4\) and
\[
\ell_{\min}=k(k+1)+1=\frac{(m-4)(m-2)}4+1.
\]
For any larger state count one can pad with states whose two table rows always return \((d,0)\), with no transitions into those states. Such starts agree on every word. Choosing \(k=\lfloor(m-4)/2\rfloor\) gives the quadratic lower bound for all sufficiently large \(m\).

For comparison, Theorem 3.3 gives \(2m^2-1\) as an upper bound. One way to see the quadratic order directly is to fix a consistent boundary of a counterexample and use two machines with controls \((u,v)\) and \((u,h)\). Both enforce \(u=b\) at the end, with the first emitting the source letters and the second the fused letters. Verify the claimed output letter on each input-output pair and use a terminal symbol to verify the final state and boundary. Sharing the accepting terminal and rejecting sink gives at most \(2m^2+2\) DFA states. Distinct right languages are distinguished within \(2m^2\) symbols by partition refinement, and the terminal symbol costs one. This is the source’s graph-DFA argument specialized to two stages. [Lemma 3.2 and Theorem 3.3, pages 7–8](https://arxiv.org/pdf/2612.02336#page=8)

The lower and upper bounds together give **\(\Theta(m^2)\)**. For example, \(p=3,q=4\) gives ten states and shortest length 13. This rules out constant and logarithmic universal bounds.
