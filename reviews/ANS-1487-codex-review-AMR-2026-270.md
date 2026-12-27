# Independent referee report — Stationary bias on stuck subsets in a family of binary automata, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-270](../papers/stationary-bias-stuck-subsets/paper.md) in a separate session of the same kind of system as the author. The first review accepted the distinct-exit argument. A gap was found after that review and repaired before publication. Another separate OpenAI Codex session checked the repaired passages, the counting bound and the three-cycle control. The full revision was not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `fd1db6308768daead1d1110610a62d897f1d4e0928ff10ea39376e0d060d77ef`.

CORRECT

## Results

| Claim in `paper.md` | Verdict | Status | Finding |
|---|---|---|---|
| Summary, source question and definitions, lines 9–22 | CORRECT | PROVED | The cutoff, strict sign, normalization and binary scope agree with the source. The classification concerns the fixed subset and the specified family. |
| Core and weights, lines 26–48 | CORRECT | PROVED | The core weights and bias formula hold for every strongly connected table in the family. |
| Inverse steps and propagation, lines 50–72 | CORRECT | PROVED | The exit is unique, has no internal \(b\)-predecessor, and the stated propagation rules follow. |
| Coincident entry and exit, lines 74–78 | CORRECT | PROVED | The contradiction works at the boundary \(z=4\), including the step at depth nine. |
| Distinct entry and exit, lines 80–105 | CORRECT | PROVED | Line 84 admits a stronger bound that eliminates the entire exceptional branch. In fact distinct entry and exit are impossible for every \(z\ge2\) under the hypotheses. |
| Four word certificates, lines 96–105 | CORRECT | COMPUTED | All four lengths and exact preimages agree. |
| Finite classification, lines 107–121 | CORRECT | COMPUTED | I reproduced all four count columns for \(1\le z\le5\), including the synchronization column. |
| Theorem 1, lines 40–46 | CORRECT | PROVED | The finite and infinite ranges cover every \(z\ge1\). I also give a direct proof of the small cases below. |
| Theorem 2, lines 125–159 | CORRECT | PROVED | The reset construction, primitive weights, first extension length and ten-state boundary example all hold, including the two-cycle. |
| Mutation census and exact arithmetic, lines 163–176 | CORRECT | COMPUTED | All counts and the identity of the second zero agree. The arithmetic bounds are sufficient. |
| Controls and saved outputs, line 178 and release files | CORRECT | COMPUTED | Both source controls, the cyclic examples, the four words and all three output comparisons passed. |
| General binary question and separate eight-state question, lines 11 and 180 | CORRECT | OPEN | The report leaves both questions outside the scope of its conclusion. |

The main editorial suggestion is to strengthen line 84. The set there already contains three distinct states \(5,8,h\). Its size bound gives \(g(x)+|E_x|\le1\). This removes the need for the case \(g=2\) and all four final certificates in the proof.

## 1. Source and scope — CORRECT, PROVED

I read the v1 source, including §2, §7.3, Proposition 9 and its verification in Appendix C. Section 2 uses a strict increase in preimage cardinality and defines stuckness by \(\mathrm{minext}(S)>n-1\). Section 7.3 uses the positive left eigenvector of the sum of the letter matrices, normalized to coprime integers. Summing its centered coordinates over \(S\) gives exactly \(B_e(S)=ne(S)-|S|e(Q)\). Proposition 8 treats larger alphabets. The paragraph introducing Proposition 9 explicitly discusses two letters at equal weight. The quotation and the binary reading in lines 9–22 are accurate. [Michele Miccinesi, *Certificates for short extending words in a finite automaton*, v1, §§2 and 7.3, p. 17 and Appendix C](https://arxiv.org/pdf/2609.21603v1#page=17)

In Proposition 9(i), removing states \(4,2,6\) leaves precisely the six rows of lines 28–35, with \(3b=4\). On the removed states \(a\) exchanges \(4,2\) and fixes \(6\), while \(4b=5,\ 2b=6,\ 6b=2\). The subset is exactly \(\{0,1,3,8\}\). The claimed identification fixes the core and both letter labels.

The quantifiers in line 9 are justified. The uniqueness assertion is within the displayed family for this particular \(S\). The strict-positive family first extends at nine, so at \(n=10\) it already extends by the deadline. For larger sizes nine is even earlier relative to the deadline.

## 2. Theorem 1 — CORRECT, PROVED

### Core weights and inverse steps, lines 48–72

Normalize temporarily by \(e_3=1\). Balance at \(3,1,7\) gives \(e_1=2,\ e_7=4,\ e_5=8\). At \(8,0\) it gives
\[
2e_8=e_0,\qquad 2e_0=e_3+e_8+e_0+e_1.
\]
Thus \(e_8=3,\ e_0=6\), and \(e(S)=12\) while the core weighs \(24\). Hence
\[
(6+z)12-4(24+e(Z))=4(3z-6-e(Z)).
\]
The sign is negative for \(z\le2\), including \(z=2\) because \(e(Z)>0\).

Use the paper's \(A,D\) for the two preimage operators, and put
\[
U=\{0,1,7\},\quad V=\{3,5,8\},\quad P=\{5,8\},\quad
f=\alpha^{-1},\quad G(x)=\beta^{-1}(x),\quad g(x)=|G(x)|.
\]
Write \(E_x=\{3\}\) for \(x=c\) and \(E_x=\varnothing\) otherwise. A plus sign adds a single state. Under stuckness every set reached through depth \(N=z+5\) has size at most four.

Let \(H=\beta^{-1}(5)\). A path out of \(Z\) requires \(H\ne\varnothing\). The steps \(D,A,D,A,A\) from \(S\) give
\[
U,\quad V,\quad P\cup H,\quad \{0,7\}\cup f(H),\quad V\cup f^2(H).
\]
Thus \(|H|=1\), say \(H=\{h\}\). Now
\[
D(P+h)=P\cup\{h\}\cup G(h)\cup E_h.
\]
If \(h=c\), size at depth four forces \(g(h)=0\). Otherwise applying \(A^2\) gives size \(4+g(h)\) at depth six, within budget even for \(z=1\). Consequently \(g(h)=0\) and \(\sum_Zg=z-1\).

Every state of \(Z\) can reach \(h\) within \(Z\) by following a path until its first exit. Reversing such paths proves reachability from \(h\) in the graph with edges \(x\to f(x)\) and \(x\to u\) for \(u\in G(x)\).

The two types \(U+x,V+x\) switch under \(A\), with new state \(f(x)\). Their \(D\)-images are
\[
U\cup G(x)\cup E_x,\qquad
P\cup\{h\}\cup G(x)\cup E_x.
\]
Both have size \(3+g(x)+|E_x|\), since \(h\) exits and cannot be an internal predecessor. With one step available this gives \(g(x)+|E_x|\le1\). With three steps available at type \(V\), either \(x=c\) already forces \(g(x)=0\), or \(D,A,A\) gives size \(4+g(x)\). Thus where three steps remain, any actual reverse \(b\)-edge must start at type \(U\) and produces type \(U\) at its endpoint. These arguments prove all the propagation rules.

### A shorter distance argument for both cases, lines 76 and 82–96

The following bound handles the last layer even when a type is lost. For a shortest path to a new vertex \(x\), a last \(A\) step preserves a type. A last reverse \(b\)-edge from \(U\) also preserves a type, since its existence forces the predecessor to have \(g=1\) and empty \(E\) by the one-step test. From \(V\) the exceptional result is \(P+h+x\). Here \(x\ne h\), as \(\beta(h)=5\). Directly,
\[
D(P+h+x)=P\cup\{h\}\cup G(x)\cup E_h\cup E_x.
\]
There is no contribution from \(G(h)\). All the displayed parts are disjoint because \(x\ne h\) and \(h\notin G(x)\). With one step left after reaching \(P+h+x\) we therefore have
\[
\boxed{g(x)+|E_h|+|E_x|\le1.}
\]

**Coincident entry and exit.** If \(h=c\), \(V+c\) occurs at depth four. A shortest path from \(c\) has length at most \(z-1\). At distance \(d\) the remaining budget is \(z+1-d\). Propagation is guaranteed through distance \(z-2\), and the last edge to distance \(z-1\), if needed, leaves one step. The boxed bound or the ordinary one-step test gives \(g(x)\le1\) everywhere. The sum forces \(g(x)=1\) for every \(x\ne c\).

For \(z\ge4\), set \(p=f(c)\). Reachability and \(g(c)=0\) force \(p\ne c\). At depths five and six we have \(U+p,V+f(p)\). There are at least three steps left at depth six, so \(f(p)=c\). Write \(G(p)=\{y\}\). Then \(y\ne c\) because \(c\) exits, and \(y\ne p\) because otherwise \(\{c,p\}\) is closed in the reverse graph. From \(U+p\), applying \(D,A\) gives \(V+f(y)\) at depth seven. Since \(f(y)\ne c\), write \(G(f(y))=\{t\}\). Now \(t\ne c\), and the next two \(D\) steps give \(P+c+t\) and \(V\cup\{c\}\cup G(t)\), of final size five. The last depth is nine, allowed at \(z=4\). This verifies line 78.

**Distinct entry and exit.** Suppose \(h\ne c\), so \(z\ge2\). Set \(p=f(h)\ne h\) by reverse reachability. From \(P+h\) at depth three, three \(A\) steps give successively \(\{0,7,p\}, V+f(p), U+p\). Every vertex other than \(h\) is reachable from \(p\) with \(h\) removed, since a simple path from \(h\) must begin with \(p\). Distances are at most \(z-2\). The budget at distance \(d\) is \(z-1-d\).

For \(z\ge3\) types propagate through distance \(z-3\). At distance \(z-2\) either a type is present with one step left or the boxed bound applies. Thus every vertex other than \(h\) satisfies
\[
g(x)+|E_x|\le1.
\]
For \(z=2\) the only such vertex is \(p\), already reached at depth six with one step left, so the same statement holds. In particular \(g(c)=0\). With \(g(h)=0\) this yields \(\sum_Zg\le z-2\), contradicting \(z-1\).

Line 84's “so \(g(x)\le2\)” is true but weaker than its own displayed set implies. The argument above excludes all distinct-entry cases without a case split. It also accounts for the shortest end budgets \(z=2,3\), which the report instead covers computationally.

### Direct small cases, lines 40–46 and 107–121

The coincident-entry argument through the sum formula works for \(z=2,3\) as well. For \(z=1\) the unique strongly connected choice has \(\alpha(c)=c,\ \beta(c)=5\). For \(z=2\) reachability forces the transposition of \(c,p\), and \(\beta(p)=p\). For \(z=3\), put \(p=f(c)\) and denote the remaining state by \(y\). The permutation \(f\) either exchanges \(c,p\) or cycles \(c,p,y\). Since \(g(p)=g(y)=1\), \(\beta\) permutes \(\{p,y\}\).

If \(f(p)=c\), the identity on \(\{p,y\}\) under \(\beta\) prevents reverse reachability of \(y\). Thus \(\beta\) must exchange \(p,y\). If \(f(p)=y\), we reach \(V+y\) at depth six. With \(G(y)=\{t\}\), where \(t\in\{p,y\}\), two \(D\) steps give \(P+c+t\) and \(V\cup\{c\}\cup G(t)\) of size five at depth eight. This excludes the three-cycle.

For completeness, the small surviving tables have the following direct checks.

- **\(z=1\).** The paths from \(0\) through the core to \(c\), and from \(c\) through \(5\) back to \(0\), give strong connectivity. The word `bbabababb` resets to \(5\). The successive new inverse sets through depth six are
  \[
  \{S\},\ \{U\},\ \{V\},\ \{P+c\},\
  \big\{\{0,7,c\},V+c\big\},\
  \big\{\{0,1,3\},U+c\big\},\
  \big\{\{1,3,8\},U+3\big\}.
  \]
  Each row follows by taking both preimages of the preceding row and discarding earlier sets. All sizes are at most four. The primitive weights in core order followed by \(c\) are \((6,2,1,8,4,3,1)\), giving bias \(-16\).
- **\(z=2\).** The two blocks \(U+p,V+c\) partition \(Q\). Letter \(a\) exchanges the blocks and \(b\) preserves them, so no reset exists. Since \(A(S)=S\) and \(D(S)=U\), every inverse set after the first \(D\) is contained in one of these size-four blocks. Strong connectivity follows from the core path to \(c\), the exchange \(c,p\) and the exit at \(c\). The weights are \((6,2,1,8,4,3,1,1)\), giving bias \(-8\).
- **\(z=3\).** The surviving table is the \(m=2\) instance proved below. Its bias is zero, it resets, and its first extension has length nine.

This proves the classification independently of the finite count totals.

## 3. Exceptional branch — CORRECT, COMPUTED

I also checked the branch on its own terms. Under the weaker bound, attaining \(g=2\) requires a path of length \(z-2\) in a graph of \(z-1\) vertices. Its prefixes give distinct distances and exhaust all vertices. An arrival one step early leaves two steps at the endpoint and at least three at every preceding vertex, excluding \(g=2\). This validates the early-arrival test in line 88.

The remaining layer restrictions in lines 90–96 follow from bijectivity of \(f\), the need for an edge to the next layer, and the fact that no edge may skip forward over a layer. In particular, after \(f(h)=p,\ f(p)=h,\ f(y)=c\), the only possible preimages under \(f\) of \(h,c\) are \(p,y\). This verifies the third-zero contradiction for \(z\ge8\). At \(z=6\), the type at depth ten has one step left. At \(z=7\), a \(U\)-type at \(k\) at depth ten would transmit a type over the last edge with one step left, so the last loss must be from \(V+k\).

For a direct certificate check I used the ordered variable states \(h,p,y,c,j,k,t\), with
\[
f=(p,h,c,j,k,u,v),\qquad
\beta=(5,y,p,s_1,s_2,t,k)
\]
in image-list notation. Here \((u,v)=(t,y)\) or \((y,t)\), and \((s_1,s_2)=(j,t)\) or \((t,j)\). I inverted \(f\) to form \(a\), retained the core of lines 28–35, and computed the following exact sets.

| \(f(k)\) | \(G(j)\) | Word | Length | \(Sw^{-1}\) |
|---|---|---|---:|---|
| \(t\) | \(\{c\}\) | `baaaababab` | 10 | \(\{0,1,7,j,k\}\) |
| \(t\) | \(\{j\}\) | `baaaababab` | 10 | \(\{0,1,7,c,k\}\) |
| \(y\) | \(\{c\}\) | `bbaaabbbabab` | 12 | \(\{5,8,h,j,k\}\) |
| \(y\) | \(\{j\}\) | `bbabaababab` | 11 | \(\{5,8,h,c,k\}\) |

These agree with lines 100–103. The third word uses exactly the available twelve steps. All four tables violate stuckness, as also follows from the stronger count.

## 4. Finite classification — CORRECT, COMPUTED

I wrote `independent.cpp` from the transition definitions. In core order \(0,1,3,5,7,8\) followed by \(Z\) with \(c\) first, the two core target lists are \((5,2,0,4,3,0)\) and \((0,0,6,3,1,3)\) in zero-based indices. I permuted the last \(z\) indices and decoded every length-\(z\) base-\((z+1)\) string for the second map, with digit zero representing core index three. This counts each labeled table once.

For connectivity I computed transitive closure of the full directed adjacency relation. For stuckness I evaluated every binary word through length \(n-1\) unless an earlier extension rejected the table. Starting with one unit at each state, I moved each state's entire count to its letter target. Induction gives exactly the number of original states at each destination. Summing over core indices \(0,1,2,5\) therefore tests the specified preimage, including multiplicity. For synchronization I searched forward images of the full state set until finding a singleton or exhausting the reachable subsets.

| \(z\) | All | Strong | Strong and stuck | Also synchronizing |
|---:|---:|---:|---:|---:|
| 1 | 2 | 1 | 1 | 1 |
| 2 | 18 | 6 | 1 | 0 |
| 3 | 384 | 112 | 2 | 2 |
| 4 | 15,000 | 4,212 | 0 | 0 |
| 5 | 933,120 | 262,368 | 0 | 0 |

All entries agree with lines 111–117. In particular, \(933120=5!\,6^5\). The two \(z=3\) survivors have variable image lists \((7,6,8)\) and \((8,7,6)\) under \(a\), both with \((3,8,7)\) under \(b\) in compressed indices. Swapping indices seven and eight conjugates one to the other and preserves \(S\).

The release's forward-tuple search and inverse-subset search both use valid earliest-occurrence pruning. An earlier identical object permits the same continuations with at least as much budget. The pair test in line 121 is valid because the least closed set starting from the diagonal consists precisely of pairs mergeable by finite words. Merging any distinct pair in a current image strictly decreases its size. This proves sufficiency, and a reset word gives necessity.

## 5. Theorem 2 — CORRECT, PROVED

### Connectivity, weights and reset, lines 125–133

Write \(m=z-1\ge2\). From \(0\), `abababa` visits \(8,5,7,1,3,c,p\), and powers of \(b\) traverse the cycle. States \(8,3,1\) reach \(0\) directly, \(5\) reaches \(7\), and \(7\) reaches \(1\). From the cycle one can reach \(p\), then \(c\) by \(a\), then \(5\) by \(b\).

Give all of \(Z\) weight one. Incoming weights at \(c\) are from \(p,3\), at \(p\) from \(c,p_{m-1}\), and at each other cycle state from itself and its predecessor. At \(5\) the incoming weights are \(4+8+3+1=16\). The other core equations are those derived above. The vector is primitive and
\[
B_e(S)=12(6+z)-4(24+z)=8(z-3).
\]

After \(b^m\) the image is \(\{0,5\}\) together with the cycle, since every core state and \(c\) reach \(0\) or \(5\) in at most two \(b\)-steps. The block \(ab^{m+1}\) exchanges \(0,5\), sends \(p\) to \(5\) and rotates each other cycle state by one. Every initial cycle state therefore disappears into the pair within \(m\) blocks. On the pair the successive images under `ababaaab` are
\[
\{8,7\},\{5,1\},\{7,3\},\{1,c\},
\{3,p\},\{0,c\},\{8,p\},\{5,p_1\}.
\]
Since \(m\ge2\), \(a\) fixes \(p_1\) and sends \(5\) to \(7\). The next \(2m-1\) copies of \(b\) send \(7\) to \(0\) and \(p_1\) to \(p\). Finally \(ab\) sends both \(0,p\) to \(5\). This verifies the proposed reset for all stated sizes.

### First extension, lines 135–155

With \(y_i=p_{-i\bmod m}\), the inverse cycle predecessor sends \(y_i\) to \(y_{i+1}\). The entry \(c\) has no internal \(b\)-predecessor. Write \(W=P+c,\ X=V+c,\ L=\{0,7,p\}\), \(H=\{0,1,y_1\}\), \(J=\{3,8,y_1\}\). The following transitions suffice to reconstruct the depth calculation.

| Set | \(A\) | \(D\) |
|---|---|---|
| \(S\) | \(S\) | \(U\) |
| \(U\) | \(V\) | \(U\) |
| \(V\) | \(U\) | \(W\) |
| \(W\) | \(L\) | \(X\) |
| \(X\) | \(U+p\) | \(X\) |
| \(L\) | \(X\) | \(H\) |
| \(H\) | \(J\) | \(U+y_2\) |
| \(J\) | \(H\) | \(\{y_2\}\) |
| \(U+y_i\) | \(V+f(y_i)\) | \(U+y_{i+1}\) |
| \(V+y_i\) | \(U+f(y_i)\) | \(W+y_{i+1}\) |

Here \(y_1\ne p\) even for \(m=2\). For \(V+c\) use the row for \(X\). A cycle singleton has singleton preimages under both letters, and the only additional singleton needed from \(c\) under \(D\) is \(\{3\}\).

Discarding earlier sets gives the candidates in lines 139–147. In particular at depth seven the nonsingletons are among \(V+y_1,V+f(y_2),U+y_3\). Applying \(A\) to the middle one returns \(U+y_2\) by \(f^2=1\). Its \(D\)-image is \(X\) if \(f(y_2)=c\), and otherwise \(W+r(f(y_2))\). All candidates through depth eight have size at most four. Congruences among the \(y_i\) can duplicate candidates and cannot enlarge any set.

Reading `bbababbab` backwards for preimages gives
\[
S,\ U,\ V,\ W,\ X,\ U+p,\ U+y_1,\ V+y_1,\ W+y_2,\ X+y_3.
\]
Since \(y_3\) is on the cycle and \(X=\{3,5,8,c\}\), the last size is five even when \(y_3=p\). Hence \(\mathrm{minext}(S)=9\).

For the ten-state example in line 157 the complete data in its compressed order are
\[
\begin{aligned}
a&=[5,2,0,4,3,0,7,6,8,9],\\
b&=[0,0,6,3,1,3,3,8,9,7],\\
S&=\{0,1,2,5\},\\
e&=(6,2,1,8,4,3,1,1,1,1).
\end{aligned}
\]
The indicated word has preimage \(\{0,1,2,5,7\}\) in this order. The bias is \(120-112=8\), and \(9=n-1\) fails the strict stuckness inequality.

## 6. Mutation census and arithmetic — CORRECT, COMPUTED

I held \(S=\{0,1,3,8\}\) fixed and used the source numbering. My recursion counted the current table at each depth \(0,1,2,3\), then chose any later position and each target different from its original value. Every changed table has a unique increasing list of changed positions. Thus the totals must be \(\binom{18}{r}8^r\).

For survivors I solved the transposed balance equations with \(e_0=1\) modulo \(1{,}000{,}000{,}007\), tried common denominators to recover positive integer coordinates, and accepted only after checking every balance equation over the integers. Every survivor returned a certificate. Strong connectivity makes a positive balanced vector unique up to scale, so the exact check suffices for the sign independently of the reconstruction method.

| \(r\) | Tested | Strong, synchronizing and stuck | Negative | Zero | Positive |
|---:|---:|---:|---:|---:|---:|
| 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 144 | 16 | 16 | 0 | 0 |
| 2 | 9,792 | 127 | 127 | 0 | 0 |
| 3 | 417,792 | 1,105 | 1,104 | 1 | 0 |

The second zero has
\[
a'=[8,3,2,0,6,7,4,5,0],\qquad
b'=[0,0,6,4,5,5,2,1,5].
\]
Conjugation by \((1\ 3)\) preserves \(S\), fixes \(b\) under conjugation and changes precisely positions \(2,4,6\) in \(a\). This confirms line 176.

**CORRECT — PROVED, arithmetic in line 176.** For \(T=2I-M\), the signed cofactors down column zero form row zero of \(\mathop{\mathrm{adj}}\nolimits(T)\). Since \(T\mathbf1=0\), the determinant vanishes and this row annihilates \(T\) on the left. Positivity and balance are checked directly. For the elimination bound, the diagonal is \(2-\ell\) with \(\ell\) self-loops, and the absolute off-diagonal sum is also \(2-\ell\). Thus the squared row norm is at most \(2(2-\ell)^2\le8\). Restricting columns cannot increase this norm. Hadamard's bound on a minor of order \(s\le10\) is \(8^{s/2}\). In the active elimination block, the bordered-minor identity expresses each updated minor times the preceding pivot as the difference of the two products used by the code. Row pivoting permutes the rows of the minors and the previous pivot stays nonzero. The numerator is bounded by \(2\cdot8^{10}=2{,}147{,}483{,}648\), safely within signed 64-bit range. Sums, balance checks and the final linear combination also fit by the same minor bound and \(n\le11\).

## 7. Source controls and release — CORRECT, COMPUTED

My second program, `certificates.py`, accumulated a multiplicity for every inverse subset at each exact depth. It started with multiplicity one at \(S\) and added each multiplicity to both letter preimages. Each length-\(d+1\) word has a unique first letter and suffix of length \(d\), proving that this counts all words, including those with identical preimages. I also checked reachability from each state, integer balance, gcd, the extension words and the reset words.

| Source | Subset | Primitive weights in source order | First length | Extending words at that length | Bias |
|---|---|---|---:|---:|---:|
| Proposition 9(i) | \(\{0,1,3,8\}\) | \((6,2,1,1,1,8,1,4,3)\) | 9 | 1 | 0 |
| Proposition 9(ii) | \(\{4,6,7,9\}\) | \((1,2,2,1,2,2,1,2,1,1)\) | 10 | 3 | 0 |

For (i) the arrays are those of lines 165–167. The word `bbababbab` gives \(\{3,4,5,6,8\}\), and `bbabaaababaaabababb` resets to \(5\). For (ii) the arrays are
\[
a=[8,5,2,3,4,1,7,7,0,4],\qquad
b=[0,1,6,4,2,9,3,5,7,8].
\]
The word `ababababab` gives \(\{4,6,7,8,9\}\), and `abbbababbbabababbbababa` resets to \(7\). Both examples have maximum preimage size four at every earlier depth, including depth zero. These checks agree with the source's Appendix C.

For every \(3\le z\le33\) I independently obtained first length nine, maximum size five at that length, one extending word for \(z=3\) and two for every tested \(z\ge4\). I verified the proposed reset, strong connectivity and primitive weights with bias \(8(z-3)\) throughout that range. This covers the full range of `output/words.txt`. The identity and three-cycle preserve image size, and two constant-zero maps cannot reach a nonzero state from zero, confirming the negative controls.

I ran `run_checks.sh` on a working-folder copy of the release. All nine manifest entries passed, and the freshly produced `census.txt`, `words.txt` and `family.txt` matched the saved files exactly. The script exited successfully.

## What failed

**PROVED — No counterexample or missing case found.** The attempted exceptional case \(g(x)=2\) fails one step sooner than the report uses. In line 84 the three fixed states in \(P\cup\{h\}\) leave room for at most one further state. The weaker inequality in the report is valid, and the additional branch is redundant. The direct proof above also removes the need for enumeration to establish the qualitative classification.

## What I did not check

- I did not reproduce the source's population censuses, its broader results on other alphabets or its claims for arbitrary letter weightings. I checked both Proposition 9 examples at equal weights.
- I did not independently audit the historical search record in line 180. The live arXiv PDF and problem-listing requests were unavailable through the web tool. I read the local arXiv v1 PDF and its extracted text.
- I did not enumerate arbitrary binary automata or other subsets outside the stated family and mutation ranges. The general strict-positive binary question and the separate eight-state question remain **OPEN** in this review.
