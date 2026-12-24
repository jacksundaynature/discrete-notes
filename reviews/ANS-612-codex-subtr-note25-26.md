**ANS-612 — Referee report on NOTE25 and NOTE26**

**Overall verdict: the stated main results are PROVED**, using the previously reviewed results of NOTE24. I found no counterexample or unresolved mathematical gap. The coordinate conversion in NOTE26 Lemma 1(e), the connection between symmetry and the gcd statement, and the role of reachability should be made explicit as below.

Line references are to `NOTE25.md` and `NOTE26.md`, respectively.

| Item | Verdict |
|---|---|
| NOTE25 Theorem 1, lines 7–8 | **CORRECT / PROVED**, under the stated normalization |
| NOTE25 Lemma 2, lines 10–11 | **CORRECT / PROVED** |
| NOTE25 Theorem 3, lines 13–14 | **CORRECT / PROVED**, including reduction by the common gcd |
| NOTE25 Lemma 4, lines 23–24 | **CORRECT / PROVED** |
| NOTE25 unrestricted uniform/mixed predictions, lines 20–21 | **CONJECTURAL**; the reported computations do not establish them generally |
| NOTE26 Lemma 1(a)–(d), lines 11–24 | **CORRECT / PROVED** for the stipulated game-generated stationary rows |
| NOTE26 Lemma 1(e), lines 18 and 25 | **CORRECT / PROVED**; explicit coordinate justification supplied below |
| NOTE26 Theorem 2, lines 27–34 | **CORRECT / PROVED**, with \(\kappa\) denoting the actual stationary type |
| NOTE26 Proposition 3, lines 36–39 | **CORRECT / PROVED** |
| Numerical coverage counts, NOTE26 lines 45–47 | **Independently reproduced** over the range specified below |

**1. Definitions and the reachability hypothesis**

Write
\[
h=a+b,\qquad g=\gcd(a,b),\qquad L=h/g.
\]
Throughout the primitive stationary case,
\[
\gcd(a,b,r)=1,\qquad Y_{t+1}=Y_t=Y
\]
eventually, and NOTE24 gives \(p=q\), where \(q\) is the least positive translation preserving \(Y\). In particular, \(q\mid h\).

The exact definition of \(\delta\) is
\[
\delta=\left|(b\bmod 2a)-a\right|
       =\min_{j\in\mathbb Z}|b-(2j+1)a|.
\]
Thus it is the distance from \(b\) to the nearest odd multiple of \(a\), including the tie case \(\delta=a\).

Reachability from \(Y_0\) is essential. NOTE24’s exact transport corollary establishes that:

- initially \(|K_0|=\delta\);
- kinks disappear only in pairs;
- surviving kinks move injectively by \(x\mapsto x+r+s(x)a\).

Consequently, a stationary row reached from the game has no adjacent kinks and its transport map
\[
\pi(x)=x+r+s(x)a
\]
permutes \(K\). These are established properties of the game-generated rows, rather than assumptions about arbitrary fixed points of a row map.

**2. NOTE25 Theorem 1: kink-free stationary rows**

**Verdict: CORRECT / PROVED** — lines 7–8.

If \(K=\varnothing\), independence and the absence of a \(00\) edge force alternation on every component of \(\Gamma\). Hence \(L\) is even. Since
\[
\gcd(a/g,L)=1,
\]
\(a/g\) is odd, and \(b/g=L-a/g\) is also odd.

Alternation gives invariance under \(2a\). As
\[
\gcd(2a,h)=2g,
\]
\(Y\) is invariant under \(2g\). Moreover,
\[
Y(x+g)=1-Y(x),
\]
because \(a\equiv g\pmod{2g}\).

Stationarity and NOTE24 Theorem 8(0) give invariance under \(a+r\), hence under \(g+r\). Therefore \(Y\) is invariant under
\[
D=\gcd(2g,g+r).
\]

Here \(\gcd(g,r)=1\). If \(g\) were even, \(r\) would be odd and \(D=1\), contradicting alternation. Thus \(g\) is odd. Now \(D\mid2\), and \(D=1\) is again impossible. Consequently,
\[
D=2,\qquad r\ \text{is odd},\qquad q=2.
\]
Both \(a\) and \(b\) are odd; since \(h\) is even, \(c\equiv r\pmod h\) is odd.

Finally, all three pair sums are even, while their common gcd divides \(2a,2b,2c\). Primitivity therefore gives
\[
\gcd(a+b,a+c,b+c)=2=p.
\]

The normalization is necessary: before dividing by \(\gcd(a,b,c)=e\), the conclusion is \(p=2e\), with all three *reduced* moves odd.

**3. NOTE25 Lemma 2 and Theorem 3**

**Lemma 2: CORRECT / PROVED** — lines 10–11.

Translation by \(q\) preserves \(K\), and all its orbits in \(\mathbb Z/h\mathbb Z\) have size \(h/q\). Thus
\[
h/q\mid N.
\]
The transport corollary gives
\[
N\le\delta,\qquad N\equiv\delta\pmod2.
\]

**Theorem 3: CORRECT / PROVED** — lines 13–14.

Let \(\lambda(h)\) be the least prime factor of \(h\). In a stationary row with \(K\ne\varnothing\),
\[
h/q\mid N,\qquad 1\le N\le\delta<\lambda(h).
\]
Since \(h/q\) is a divisor of \(h\), it must equal \(1\). Therefore \(q=h=p\). The selected pair sums include \(h=p\), and all selected sums are multiples of \(p\), so their gcd is exactly \(p\).

The kink-free stationary case follows from Theorem 1. The nonstationary cases follow from NOTE24 Theorem 10.

The reduction by a common divisor is also valid. For \(e=\gcd(a,b,c)>1\), put \(a'=a/e\), \(b'=b/e\). Then
\[
\delta(a',b')=\delta(a,b)/e,\qquad
\lambda((a+b)/e)\ge\lambda(a+b).
\]
The hypothesis is preserved. Dilation multiplies the period and all pair sums by \(e\), preserving the asserted gcd equality.

Both advertised special cases follow: if \(h\) is prime, \(\delta\le a<h\); and if \(\delta\le1\), then \(\delta<\lambda(h)\).

**4. NOTE25 Lemma 4**

**Verdict: CORRECT / PROVED** — lines 23–24.

For uniform sign \(s\), stationary transport gives
\[
K+(r+sa)=K.
\]
Every component contains a kink, and the kink configuration reconstructs \(Y\) uniquely by alternation between consecutive kinks. Hence this translation also preserves \(Y\), giving
\[
q\mid e_s,\qquad e_s=\gcd(h,r+sa).
\]

Under the lemma’s transitivity hypothesis, all maximal consecutive-residue blocks are translates of one block by multiples of \(e_s\). Its projection modulo \(e_s\) is a nonempty proper interval. The interval is proper because a block of length at least \(e_s\), together with \(e_s\)-invariance, would fill the circle.

A nonempty proper interval in \(\mathbb Z/e_s\mathbb Z\) has trivial translation stabilizer. Since \(q\) preserves its projection, \(e_s\mid q\). Together with \(q\mid e_s\), this proves \(q=e_s\).

The gcd conclusion then follows because \(h\) and the corresponding pair sum have gcd \(e_s=q\).

This proves the conditional lemma. It does not establish its transitivity hypothesis for every game-generated uniform stationary row.

**5. NOTE26 Lemma 1(a)–(d)**

**Verdict: CORRECT / PROVED** — lines 11–24.

Part (a) follows from the initial count and pair cancellation:
\[
1\le N\le\delta,\qquad N\equiv\delta\pmod2.
\]

For part (b), let \(n_C=|K\cap C|\). The stationary transport permutation maps kinks in \(C\) bijectively to kinks in \(C+r\), so
\[
n_C=n_{C+r}.
\]
Since \(\gcd(g,r)=1\), translation by \(r\) cycles through all \(g\) components. Their kink counts are equal, proving \(g\mid N\). Each component consequently contains \(N/g>0\) kinks.

For part (c), summing the permutation identity modulo \(h\) gives
\[
0\equiv\sum_{x\in K}(\pi(x)-x)
 =Nr+(N_+-N_-)a\pmod h.
\]

For part (d), translation by \(q'\) preserves \(Y\), \(K\), and the sign function. It therefore preserves \(K_+\) and \(K_-\) separately. Its orbits all have size \(h/q'\), proving
\[
h/q'\mid N_+,\qquad h/q'\mid N_-.
\]

None of these arguments assumes the unproved uniform/mixed predictions of NOTE25.

**6. NOTE26 Lemma 1(e): fundamental arcs**

**Verdict: CORRECT / PROVED** — lines 18 and 25.

The sentence in line 25 concerning an “\(\ell/g\)-step rotation” needs the following coordinate explanation.

Put
\[
A=a/g,\qquad
\ell=\operatorname{lcm}(q',g),\qquad
d=\ell/g,\qquad
M=h/\ell.
\]
Then \(L=dM\) and \(\gcd(A,L)=1\).

Within a component, use the coordinate \(j\mapsto x+ja\). Translation by \(da\) is translation by \(A\ell\). Because \(\gcd(A,M)=1\), translations by \(A\ell\) and by \(\ell\) generate the same subgroup. Thus invariance under \(\ell\) implies invariance under a shift of exactly \(d\) positions in the component coordinate.

There are therefore exactly
\[
m=\frac{N/g}{M}
  =\frac{N}{g}\frac{\ell}{h}
\]
kinks in every half-open arc of \(d\) consecutive component positions. This is a positive integer.

Start such an arc at a kink. Its endpoint, \(d\) positions later, is another kink. The \(m\) successive kink gaps between these endpoints are all odd by NOTE24 Lemma 6(a). Their sum is \(d\), so
\[
m\equiv d=\ell/g\pmod2.
\]

This proves the stated formula and parity condition. The distinction between ordinary residue coordinates and component coordinates causes no counterexample.

**7. From symmetry to the gcd statement**

**Verdict: CORRECT / PROVED** — NOTE26 lines 3–5 and 32.

Here is an explicit justification of the equivalences used in the note.

For every stationary kink \(x\), exactly one of \(x+r\) and \(x+r+a\) belongs to \(Y\).

If \(q\mid a+c\), then \(r+a\equiv0\pmod q\). Consequently,
\[
Y(x+r+a)=Y(x)=0,
\]
so every kink has sign \(+\).

If \(q\mid b+c\), then \(r-a\equiv0\pmod q\). Consequently,
\[
Y(x+r)=Y(x+a)=0,
\]
so every kink has sign \(-\).

It follows that:

- In the mixed case, neither \(a+c\) nor \(b+c\) is divisible by \(q\). The only selected pair sum is \(h\), so the gcd statement is equivalent to \(q=h\).
- In the uniform \(+\) case, \(q\mid e_+=\gcd(h,r+a)\), while \(b+c\) cannot be divisible by \(q\). The gcd of the selected sums is therefore \(e_+\).
- In the uniform \(-\) case, the corresponding gcd is \(e_-=\gcd(h,r-a)\).

Thus, for a nonempty kink set, the second half is exactly equivalent to the uniform/mixed identities stated in NOTE26.

**8. NOTE26 Theorem 2**

**Verdict: CORRECT / PROVED** — lines 27–34.

Suppose the actual stationary row has nonempty \(K\).

If it is uniform of sign \(s\), then \(q\mid e_s\). If \(q\ne e_s\), its actual data
\[
(N,N_+,q'=q)
\]
satisfy every condition in the candidate search.

If it is mixed and \(q\ne h\), its actual data likewise supply a forbidden candidate.

Therefore absence of candidates excludes every failure of the desired symmetry identity. Section 7 then gives the gcd conclusion. The kink-free and nonstationary cases are already covered.

The quantifier concerning \(\kappa\) matters: it denotes the actual eventual stationary type. Alternatively, excluding candidates for all three types proves the result without determining that type. The type is independent of sufficiently large representatives \(c\equiv r\pmod h\), by NOTE24’s row-independence result.

The statement that NOTE25 Theorem 3 is a special case is correct: conditions (a) and (d) alone imply
\[
h/q'\mid N\le\delta.
\]
Every proper divisor \(q'<h\) has \(h/q'\ge\lambda(h)\), contradicting \(\delta<\lambda(h)\).

**9. NOTE26 Proposition 3**

**Verdict: CORRECT / PROVED** — lines 36–39.

If \(Y_1=Y_0\), NOTE24’s stationarity principle makes all subsequent rows equal to \(Y_0\). For \(\delta\ge1\), \(K_0\) is a nonempty proper consecutive-residue interval. Such an interval has trivial translation stabilizer, so any translation preserving \(Y_0\), and hence \(K_0\), is zero modulo \(h\). Thus
\[
q=h.
\]
The gcd conclusion follows immediately.

For \(r=a\), the residue is interior because
\[
\delta\le a\le h-\delta.
\]
Hence the inner-row map applies. Independence gives \(Y_0\cap(Y_0+a)=\varnothing\), so every old point survives. Any proposed added point \(x\) must satisfy
\[
x+a\in Y_0+a,
\]
which implies \(x\in Y_0\). Thus no new point is added and \(Y_1=Y_0\).

For \(r=b\equiv-a\pmod h\), the corresponding necessary condition is
\[
x-a\in Y_0-a,
\]
again implying \(x\in Y_0\). This proves the second case.

**10. Arbitrary stationary rows and the limits of the criterion**

The supplied example is correct:
\[
a=1,\quad b=5,\quad r=1,\quad Y=\{0,3\}.
\]
It is fixed by the inner-row map and has
\[
K=\{1,4\},\quad q=3,\quad N_-=2,\quad e_-=6.
\]
Here \(\delta=0\), so Lemma 1(a) fails. It cannot arise from \(Y_0\), whose kink set is empty.

The necessary conditions are also not sufficient to characterize reachable rows. For example,
\[
a=3,\quad b=7,\quad r=3,\quad Y=\{0,1,5,6\}
\]
is an independent fixed row with
\[
K=\{4,9\},\quad \delta=2,\quad N=N_-=2,\quad q=5,\quad e_-=10.
\]
It satisfies all conditions (a)–(e), including \(m=1\equiv5\pmod2\), yet has the extra symmetry \(q<e_-\).

For these parameters, the actual initial row is
\[
Y_0=\{0,1,2,6\}.
\]
Proposition 3 makes it stationary immediately, with \(q=10\). Thus the extra-symmetry row is unreachable. It supplies a legitimate arithmetic candidate, explaining why the sufficient counting criterion does not cover this parameter triple.

**11. Independent numerical verification**

I wrote `check.cpp` from the outcome recurrence and mex definition before inspecting the supplied checking programs. It imports no author code.

The range was
\[
1\le a<b,\quad h=a+b\le34,\quad 0\le r<h,
\]
with
\[
T=h+12,\qquad c=(T+4)h+r.
\]
Sequences were computed through lap \(T+2\).

| Check | Independent result |
|---|---:|
| All parameter triples computed | 6,392 |
| Primitive triples | 5,388 |
| Primitive stationary cases | 1,280 |
| Kink-free stationary cases satisfying Theorem 1 | 277 |
| Stationary cases with nonempty \(K\) satisfying Lemma 1 | 1,003 |
| Invariant divisors \(q'\) checked for conditions (d)–(e) | 1,167 |
| Nonempty stationary cases covered by NOTE25 Theorem 3 | 341 |
| Cases covered by NOTE26 Theorem 2 | 812: 380 uniform, 432 mixed |
| Cases remaining after Theorem 2 | 191 |
| Remaining cases with \(r=a\) or \(r=b\) | 96 |
| Remaining other cases | 95: 90 mixed, 5 uniform |
| Nonempty stationary cases with \(Y_1=Y_0\) | 600; all had \(q=h\) |

For every one of the 1,280 primitive stationary cases, the program checked the gcd conclusion and certified infinite outcome and Grundy tails using equality across a complete maximum-lag window. It also verified that the least Grundy period was \(q\).

The supplied program’s “\(Y_1=Y_0\Rightarrow q=h\), 1,003 cases” counts implications, including cases with false antecedent. It does not assert that all 1,003 rows were stationary initially.

A separate `targeted check` verified the explicit fixed rows above and compared the supplied `crit.py` candidate function with an independent enumeration in **16,164 type-specific tests**, with no discrepancies. All **12** NOTE25 and **15** NOTE26 manifest entries matched their recorded hashes.

Results are in `independent34.log` and `targeted.log`. The requested priority adjustment was denied by the environment; the executable nevertheless completed successfully. I did not retry the denied adjustment.

I did not independently rerun the \(h\le70\) experiments or the exact supplied 2,796-game NOTE25 run. Those broader numerical assertions remain reported computations. No novelty claim or new literature search is made in this review.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about two working notes in Japanese, NOTE25 and NOTE26, written before [AMR-2026-061](../papers/subtraction-games-large-third-move/paper.md). The notes are not included, and the line numbers refer to them. NOTE24 is the note of [ANS-607](ANS-607-codex-subtr-note24.md). Theorems 1 and 3 of NOTE25 are Theorem 6.3 and Theorem C of the paper; Lemma 1, Theorem 2 and Proposition 3 of NOTE26 are Lemma 6.4, Theorem 6.5 and Proposition 6.6. Lemma 4 of NOTE25 is not in the paper. The programs and logs of the review are not included. The number in the title was replaced, the names of internal folders were removed or replaced by the names of the notes, and links to local files were replaced by the names of the files; nothing else was changed. SHA-256 of the original report: `8042bb83d4149dd76ad01394f0c84c4ce9e96689298019bb9b9e457fd8517b3d`.
