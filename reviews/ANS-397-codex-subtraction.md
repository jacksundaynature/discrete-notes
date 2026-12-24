**Answer to REQ-397**

**PROVED:** For every integer \(t\ge2\),
\[
\boxed{\ell(\{3,8,11t+1\})=11t+5,\qquad
p(\{3,8,11t+1\})=11t+4.}
\]
Both quantities are minimal. The classification below treats every residue class of \(c\bmod11\), including all exceptions for \(c>8\).

The proofs use explicit words and exact finite mex certificates. The reduction from these finite certificates to infinitely many parameters is proved below. No novelty claim is made.

**Prior-art check.** The following sources were checked on 2026-12-24 JST.

- **Ho, arXiv:1202.2986v3**, revised 24 December 2014: supplies two-move words, expansion methods, and formulas for selected three-move families. Table 4 includes the additive case \(\{3,8,11\}\), with period \(54\). The inspected results do not provide an all-\(c\) classification for the fixed base \(\{3,8\}\). [Ho, *On the expansion of three-element subtraction sets*](https://arxiv.org/pdf/1202.2986)
- **Manabe, arXiv:2609.05358v3**, revised 8 December 2026: already classifies pure periodicity. Example 1 explicitly treats the base \(\{3,8\}\). Its admissible angles give the seven purely periodic residue classes appearing below; the other four have positive preperiod, apart from \(c=11\). The paper explicitly leaves general least eventual periods with positive preperiod undetermined. [Manabe, Example 1 and Theorem 54](https://arxiv.org/html/2609.05358v3)
- **Shenxing Zhang**, author’s revision of 30 July 2025: proves varying-move classifications for several bases, including \(\{a,2a\}\) and \(\{a,a+1\}\), and proposes eventual affine behavior. Remark 4 corrects some of Ho’s tables. These classifications do not cover the whole base \(\{3,8\}\). [Zhang, *On the linearity of the periods of subtraction games*](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf)
- **Zhao–Zhang–Shi, arXiv:2611.28065v2**, revised 20 December 2026: studies three fixed moves with a varying fourth move. Its bases \(\{4,5,10\}\) and \(\{3,7,10\}\) disprove the unrestricted linearity conjectures. Its finite row-certificate method is relevant, but its theorems do not classify \(\{3,8,c\}\). The revision acknowledges Pan’s independent treatment of the second family. [Zhao–Zhang–Shi, v2](https://arxiv.org/html/2611.28065v2)
- **Pan, arXiv:2611.31336v2**, revised 28 November 2026: gives further quadratic examples for three-move bases and finite-state results relating linear bounds to affine formulas. This does not settle the two-fixed-move generalization considered here. [Pan, *Quadratic periods after adjoining one move to a fixed subtraction game*](https://arxiv.org/html/2611.31336v2)

Additional exact-parameter searches and site-restricted searches of OEIS, `the-omega-institute/trureturing`, and Left to Solve pull requests found no directly usable additional classification. This was a bounded search, not an exhaustive priority determination.

**Definitions.** Write
\[
g_c(n)=\operatorname{mex}\{g_c(n-s):s\in\{3,8,c\},\ s\le n\}.
\]
Here \(p\) denotes the least positive eventual period, and \(\ell\) the least starting position admitting any period. Positions start at zero.

The main classification assumes \(c>8\). The eight smaller positive values are recorded separately below.

**PROVED — complete classification for \(c>8\).**

In each row, the threshold applies within the indicated residue class.

| \(c\bmod11\) | Threshold | Least preperiod \(\ell\) | Least eventual period \(p\) | Earlier exceptions with \(c>8\) |
|---:|---:|---:|---:|---|
| 0 | \(c\ge33\) | \(3c+21\) | \(c+3\) | \(c=11:(0,54)\); \(c=22:(87,5)\) |
| 1 | \(c\ge23\) | \(c+4\) | \(c+3\) | \(c=12:(16,5)\) |
| 2 | \(c\ge13\) | \(0\) | \(c+3\) | None |
| 3 | \(c\ge14\) | \(0\) | \(11\) | None |
| 4 | \(c\ge15\) | \(0\) | \(c+8\) | None |
| 5 | \(c\ge16\) | \(0\) | \(c+8\) | None |
| 6 | \(c\ge28\) | \(3c+21\) | \(c+3\) | \(c=17:(72,5)\) |
| 7 | \(c\ge18\) | \(c+4\) | \(c+3\) | None |
| 8 | \(c\ge19\) | \(0\) | \(11\) | None |
| 9 | \(c\ge9\) | \(0\) | \(c+8\) | None |
| 10 | \(c\ge10\) | \(0\) | \(c+8\) | None |

Exception pairs are \((\ell,p)\).

Thus the infinite classes with constant period are \(c\equiv3,8\pmod{11}\), both with period \(11\). Period \(5\) occurs exactly at \(c=12,17,22\) among \(c>8\); it does not persist along one of these residue classes.

**PROVED — explicit symbolic words.**

Concatenation is juxtaposition, \(\varepsilon\) is the empty word, and \(V^\infty\) means infinite repetition. Define
\[
B=\mathtt{00011100211},\qquad D=\mathtt{00211},
\]
and the fixed words
\[
\begin{aligned}
A&=\mathtt{32223032100311},&
C&=\mathtt{000111222330221},\\
E&=\mathtt{02213},&
F&=\mathtt{022130221},\\
H_4&=\mathtt{000111202313},&
H_5&=\mathtt{0001112223332},\\
H_7&=\mathtt{00011102213},&
H_{10}&=\mathtt{3202313}.
\end{aligned}
\]

Write \(c=11q+r\), \(0\le r<11\). The following table specifies the entire sequence as
\[
g_c=U_qV_q^\infty.
\]

| \(r\) | Parameter range | \(U_q\) | \(V_q\) |
|---:|---|---|---|
| 0 | \(q\ge2\) | \(B^qAB^{q-1}DFB^{q-1}D^2E\) | \(D^2B^{q-2}D^3\) |
| 1 | \(q\ge1\) | \(B^qE\) | \(D^2B^{q-1}D\) |
| 2 | \(q\ge1\) | \(\varepsilon\) | \(B^qD\) |
| 3 | \(q\ge1\) | \(\varepsilon\) | \(B\) |
| 4 | \(q\ge1\) | \(\varepsilon\) | \(B^qH_4\) |
| 5 | \(q\ge1\) | \(\varepsilon\) | \(B^qH_5\) |
| 6 | \(q\ge1\) | \(B^qCDB^qFB^qDE\) | \(D^2B^{q-1}D^2\) |
| 7 | \(q\ge1\) | \(B^qH_7\) | \(D^2B^q\) |
| 8 | \(q\ge1\) | \(\varepsilon\) | \(B\) |
| 9 | \(q\ge0\) | \(\varepsilon\) | \(B^{q+1}\mathtt{3}D\) |
| 10 | \(q\ge0\) | \(\varepsilon\) | \(B^{q+1}H_{10}\) |

For the remaining case \(c=11\), the sequence is \(W^\infty\), where
```text
W = 000111002113222303210001110221332220031100011122233322
```
has length \(54\).

Some displayed \(V_q\) are deliberately nonprimitive. This makes their lengths affine in \(q\) and keeps the recurrence certificates uniform. Their primitive roots explain the three period-\(5\) exceptions.

**PROVED — why finitely many mex checks prove these infinite families.**

First, the following elementary lemma controls the infinite tail.

**Lemma 1.** Let \(G=UV^\infty\), \(L=|U|\), \(P=|V|\), and let \(m=\max S\). If \(P\ge m\) and \(G\) satisfies the subtraction recurrence at every
\[
0\le n<L+2P,
\]
then it satisfies the recurrence everywhere.

*Proof.* Once \(n\ge L+m\), every predecessor belongs to the periodic tail. Therefore both the candidate value and the mex of its predecessor values are \(P\)-periodic functions of \(n\) on this range. The interval
\[
[L+m,L+m+P)
\]
is contained in the checked interval because \(m\le P\). It contains a full period of these functions, proving the recurrence throughout the remaining tail. The earlier positions were checked directly. Uniqueness of the recursively defined sequence gives \(G=g_S\). \(\square\)

For all nine nonconstant-period word templates above,
\[
P=c+3\quad\text{or}\quad P=c+8,
\]
including the templates whose primitive period shortens to \(5\).

The second lemma makes the finite checks uniform in \(q\).

**Lemma 2 — affine endpoint certificate.** Fix \(h\), fixed moves \(a,b\), and \(c=hq+r\). Suppose a candidate word \(U_qV_q^2\) is divided into finitely many segments such that:

1. each segment carries a repeated word whose length divides \(h\);
2. every segment endpoint is \(Aq+K\), with \(h\mid A\);
3. segment lengths remain nonnegative in the stated parameter range.

Form all endpoints shifted by
\[
0,\ a,\ b,\ hq+r.
\]
There is an explicitly computable \(Q\) such that, for every \(q\ge Q\), checking at most \(h\) positions per resulting interval at \(q=Q\) proves every mex identity throughout \(U_qV_q^2\).

*Proof.* Denote the shifted affine endpoints by \((A,K)\), representing \(Aq+K\). Take
\[
Q=\max\left(
q_{\min},
\max_{\substack{(A,K),(C,H)\\A<C}}
\left\lceil\frac{K-H+h}{C-A}\right\rceil
\right).
\tag{1}
\]
For \(q\ge Q\), endpoints with different slopes have their final order, and their separation is at least \(h\). Endpoints with equal slopes have fixed separation.

Between consecutive shifted endpoints, the target and each legal predecessor remain in specified segments. Move legality is constant there as well: the cuts include the shifted initial endpoint \(0+s\).

Every relevant letter depends only on position modulo \(h\). Its dependence on \(q\) disappears modulo \(h\), since all endpoint slopes are multiples of \(h\).

An interval with fixed width has the same residues relative to its left endpoint for every \(q\). An interval with growing width already contains all \(h\) residues at \(q=Q\). Consequently its first \(\min(h,\text{width})\) positions at \(Q\) represent every possible mex configuration for all \(q\ge Q\). \(\square\)

Constant strings are split into one-letter segments; \(B\)-powers remain single segments. Thus every hypothesis of Lemma 2 is explicit in the word table.

**COMPUTED — exact finite certificate data.**

Applying formula (1) gives:

| \(r\) | \(q_{\min}\) | \(Q\) | Intervals at \(Q\) | Representative mex checks |
|---:|---:|---:|---:|---:|
| 0 | 2 | 4 | 144 | 200 |
| 1 | 1 | 3 | 62 | 98 |
| 2 | 1 | 2 | 25 | 51 |
| 4 | 1 | 3 | 44 | 70 |
| 5 | 1 | 3 | 46 | 72 |
| 6 | 1 | 3 | 141 | 197 |
| 7 | 1 | 3 | 69 | 105 |
| 9 | 0 | 2 | 32 | 60 |
| 10 | 0 | 2 | 35 | 61 |

All \(914\) representative mex checks pass. The \(17\) parameter values with \(q_{\min}\le q<Q\) also pass direct recurrence checks.

For an option-value set \(T\), encode it by
\[
M(T)=\sum_{z\in T}2^z.
\]
The union of the representative signatures is exactly:

| Candidate value | Option masks encountered |
|---:|---|
| 0 | \(0,2,6,10,14\) |
| 1 | \(1,5,9,13\) |
| 2 | \(3,11\) |
| 3 | \(7\) |

Every entry has the indicated mex. These are exact finite certificates; Lemmas 1–2 supply the proof for all parameters.

For residues \(3,8\), the base sequence is \(B^\infty\). The initial segment is checked with legal moves only. Thereafter, because \(c\equiv3\) or \(8\pmod{11}\), the extra move duplicates one of the two existing predecessor values. Thus it preserves the sequence.

For \(c=11\), direct verification of \(W^2\), of length \(108\), proves the word by Lemma 1.

**PROVED — minimality of all periods.**

Any eventual period of \(UV^\infty\) induces a rotational symmetry of the circle carrying \(V\): each position on that circle occurs arbitrarily far out. It therefore suffices to prove the asserted primitive period of each \(V\).

For
\[
B=\mathtt{000111}D,
\]
the marker \(\mathtt{000}\) occurs exactly once per \(B\), and nowhere in a string of \(D\)'s. On the circle
\[
B^kD^j,\qquad k,j\ge1,
\]
the successive marker gaps are
\[
\underbrace{11,\ldots,11}_{k-1\text{ gaps}},\quad 11+5j.
\]
For \(k>1\), the unique larger gap must be fixed by any rotational symmetry; for \(k=1\), there is just one marker. Either way, the circle has no nontrivial rotational symmetry.

The relevant cyclic rotations are:

| Residue | Equivalent circular word |
|---:|---|
| 0 | \(B^{q-2}D^5\) |
| 1 | \(B^{q-1}D^3\) |
| 2 | \(B^qD\) |
| 6 | \(B^{q-1}D^4\) |
| 7 | \(B^qD^2\) |

When the exponent of \(B\) is positive, the displayed length is therefore minimal. When it is zero, the primitive word is \(D\), of length \(5\). This occurs exactly at
\[
(c,r,q)=(22,0,2),\ (12,1,1),\ (17,6,1).
\]

The other cases have short marker proofs:

- Residues \(3,8\): \(B\) is nonconstant and has prime length \(11\), so its primitive period is \(11\).
- Residue \(4\): the circular word contains exactly one \(\mathtt{313}\).
- Residue \(5\): it contains exactly one \(\mathtt{333}\).
- Residue \(9\): it contains exactly one letter \(\mathtt{3}\).
- Residue \(10\): it contains exactly one \(\mathtt{313}\).
- \(c=11\): \(W\) contains exactly one circular occurrence of \(\mathtt{30}\).

A unique circular occurrence must be fixed by every symmetry, proving that each indicated whole length is minimal.

**PROVED — minimality of all preperiods.**

For residues \(0,1,6,7\), every displayed prefix \(U_q\) ends in \(\mathtt{3}\), while \(V_q\) contains no \(\mathtt{3}\). Hence
\[
g_c(|U_q|-1)=3
\]
is the last occurrence of \(3\).

A periodic tail beginning at or before that position would force this \(3\) to recur infinitely often. This is impossible. Thus
\[
\ell=|U_q|.
\]

Taking lengths gives
\[
|U_q|=
\begin{cases}
3c+21,&r=0,6,\\
c+4,&r=1,7.
\end{cases}
\]
All other displayed sequences are periodic from position zero, so their least preperiod is zero. This proves the complete classification.

In particular, for the requested family \(q=t\), \(r=1\),
\[
g_{11t+1}
=
B^t\mathtt{02213}
\left(D^2B^{t-1}D\right)^\infty.
\]
For \(t\ge2\), the prefix length is \(11t+5\), and the primitive tail length is \(11t+4\). At \(t=1\), the tail becomes \(D^3\), explaining the sharp exception \((\ell,p)=(16,5)\).

**PROVED — a uniform mechanism, with limitations exposed by other bases.**

Lemmas 1–2 apply to any fixed base \(\{a,b\}\), with \(h=a+b\), whenever suitable word templates satisfy their hypotheses. They provide a uniform verification mechanism, rather than an assertion that such templates always exist.

The tail structure above also explains the shortened periods: a tail assembled from a growing block \(B\) and a fixed shorter block can collapse to a power of that shorter block when the exponent of \(B\) reaches zero. Marker gaps then certify minimality once \(B\) is present.

The same certificate procedure proves these additional families:

| Base | Varying move and range | Least preperiod | Least period |
|---|---|---:|---:|
| \(\{2,5\}\) | \(c=7q,\ q\ge2\) | \(c+8\) | \(c+2\) |
| \(\{2,5\}\) | \(c=7q+4,\ q\ge1\) | \(c+3\) | \(c+2\) |
| \(\{3,7\}\) | \(c=10q+2,\ q\ge1\) | \(c-3\) | \(5\) |
| \(\{2,9\}\) | \(c=11q,\ q\ge4\) | \(4c+31\) | \(c+2\) |

Their base words have least periods \(7,10,11\), respectively.

For \(\{2,5\}\), put \(J=\mathtt{0011021}\). The complete words are
\[
\begin{aligned}
g_{\{2,5,7q\}}
&=J^q\mathtt{32203103}
 \left(\mathtt{1}J^{q-1}\mathtt{02102102}\right)^\infty,
 &&q\ge2,\\
g_{\{2,5,7q+4\}}
&=J^q\mathtt{0011223}
 \left(\mathtt{021021}J^q\right)^\infty,
 &&q\ge1.
\end{aligned}
\]
The tail circles are \(J^{q-1}(\mathtt{021})^3\) and \(J^q(\mathtt{021})^2\). The marker \(\mathtt{00}\) gives the same unique-gap proof; the last prefix \(3\) proves minimality of the preperiod.

For \(\{3,7\}\), put \(K=\mathtt{0001110221}\). Then
\[
g_{\{3,7,10q+2\}}
=
K^{q-1}\mathtt{000111022}
(\mathtt{10021})^\infty.
\]
The tail has primitive period \(5\). Its preceding prefix letter is \(2\), whereas the letter five positions later is \(1\). Every eventual period is a multiple of \(5\), so the preperiod cannot be shortened.

For \(\{2,9\}\), the explicit prefix and tail appear in the checker. The prefix has length \(44q+31\), ends in \(3\), and the tail contains no \(3\). Its circular tail is
\[
\left(\mathtt{00110011021}\right)^{q-3}
\left(\mathtt{0011021}\right)^5.
\]
For \(q\ge4\), the marker \(\mathtt{00110011}\) gives a unique longer gap, proving primitive period \(11q+2\). At \(q=3\), the same template has least period \(7\) and preperiod \(163\).

The certificate sizes for these tests are:

| Family | \(Q\) | Intervals | Representative checks |
|---|---:|---:|---:|
| \(\{2,5,7q\}\) | 3 | 45 | 66 |
| \(\{2,5,7q+4\}\) | 3 | 45 | 66 |
| \(\{3,7,10q+2\}\) | 3 | 34 | 75 |
| \(\{2,9,11q\}\) | 5 | 219 | 286 |

These examples break several tempting extrapolations:

- Preperiod slopes \(1\) and \(3\) are not universal: \(\{2,9,11q\}\) has slope \(4\).
- Constant small periods need not be isolated exceptions: \(\{3,7,10q+2\}\) has period \(5\) throughout the progression.
- A threshold taken from a few initial quotients is unreliable. The additive case \(c=7\) already invalidates extending the first \(\{2,5\}\) word to \(q=1\).

**COMPUTED — broader attempted falsification.** I tested every coprime pair
\[
1\le a\le6,\qquad a<b\le16
\]
whose two-move base word has least period \(h=a+b\). There are \(42\) such pairs and \(546\) residue classes. For every residue, I computed exact invariants at
\[
c=hq+r,\qquad q=20,21,22,23,
\]
giving \(2,184\) individual games.

In this range, both invariants were affine across each four-point progression, and every period satisfied
\[
p\le h\quad\text{or}\quad p=c+a\quad\text{or}\quad p=c+b.
\]
This verifies only those individual games.

**CONJECTURED — working extrapolation only.** For a fixed two-move base with least period \(a+b\), the invariants eventually become affine on each residue class modulo \(a+b\). The stronger observed alternatives “constant period, \(c+a\), or \(c+b\)” also remain conjectural outside certified families. Neither statement follows merely from the certificate mechanism.

**COMPUTED — independent checks and small positive \(c\).**

A separate algorithm, detecting the first repeated full recurrence state, agrees with the main classification for every
\[
9\le c\le1100
\]
— all \(1,092\) games.

For completeness, treating \(\{3,8,c\}\) as a set gives:

| \(c\) | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| \(\ell\) | 0 | 0 | 0 | 0 | 0 | 0 | 11 | 0 |
| \(p\) | 11 | 5 | 11 | 12 | 11 | 11 | 5 | 11 |

These finite results are also checked below.

**Independent checker.** Save the following as `checker.py` and run `python3 checker.py`, without disabling assertions. It uses only the Python standard library. The certificate routine checks the finite representatives justified by Lemma 2; `exact` independently detects recurrence-state cycles for individual games.

```python
"""Finite mex certificates. Python 3, standard library only."""
from bisect import bisect_right

B, D = '00011100211', '00211'
def lit(w): return [(w, 0, 1)]
def rep(w, k=0, a=1): return [(w, a, k)]

# A part (w,a,k) denotes w repeated a*q+k times.
def templates(r):
    R = lambda k=0: rep(B, k)
    if r == 0:
        return (
            R()+lit('32223032100311')+R(-1)+lit(D+'022130221')
            +R(-1)+lit(D*2+'02213'),
            lit(D*2)+R(-2)+lit(D*3))
    if r == 1:
        return R()+lit('02213'), lit(D*2)+R(-1)+lit(D)
    if r == 2:
        return [], R()+lit(D)
    if r == 4:
        return [], R()+lit('000111202313')
    if r == 5:
        return [], R()+lit('0001112223332')
    if r == 6:
        return (
            R()+lit('000111222330221'+D)+R()+lit('022130221')
            +R()+lit(D+'02213'),
            lit(D*2)+R(-1)+lit(D*2))
    if r == 7:
        return R()+lit('00011102213'), lit(D*2)+R()
    if r == 9:
        return [], R(1)+lit('3'+D)
    if r == 10:
        return [], R(1)+lit('3202313')
    raise ValueError(r)

def mex(o):
    x = 0
    while x in o:
        x += 1
    return x

def direct(S, N):
    g = []
    for n in range(N):
        g.append(mex({g[n-d] for d in S if d <= n}))
    return ''.join(map(str, g))

def expand(parts, q):
    assert all(a*q+k >= 0 for w,a,k in parts)
    return ''.join(w*(a*q+k) for w,a,k in parts)

def primitive(w):
    return next(d for d in range(1, len(w)+1)
                if len(w) % d == 0
                and w == w[:d]*(len(w)//d))

# Affine coordinates: (coefficient of q, constant).
def add(x, y): return (x[0]+y[0], x[1]+y[1])
def ev(x, q): return x[0]*q+x[1]

def layout(parts):
    pos = (0, 0)
    out = []
    for w,a,k in parts:
        pieces = [(w,a,k)] if a else [(z,0,1) for z in w*k]
        for z,A,K in pieces:
            end = add(pos, (len(z)*A, len(z)*K))
            out.append((pos, end, z))
            pos = end
    return out, pos

def certify(h, a, b, r, qmin, U, V):
    segs, N = layout(U+V*2)
    for lo,hi,w in segs:
        assert h % len(w) == 0
        assert lo[0] % h == hi[0] % h == 0
        assert ev(hi,qmin) >= ev(lo,qmin)
        assert hi[0] >= lo[0]

    edges = {x for lo,hi,w in segs for x in (lo,hi)}
    cuts = {add(x,d) for x in edges
            for d in ((0,0),(0,a),(0,b),(h,r))}
    Q = qmin
    for A,K in cuts:
        for C,H in cuts:
            if A < C:
                Q = max(Q, -((-(K-H+h))//(C-A)))

    def fixed(q):
        u, v = expand(U,q), expand(V,q)
        c = h*q+r
        assert c > b and len(v) >= c
        assert direct((a,b,c), len(u)+2*len(v)) == u+v*2

    for q in range(qmin, Q):
        fixed(q)

    end = ev(N,Q)
    cuts = sorted({ev(x,Q) for x in cuts
                   if 0 <= ev(x,Q) <= end})
    starts = [ev(lo,Q) for lo,hi,w in segs]

    def get(n):
        i = bisect_right(starts,n)-1
        lo,hi,w = segs[i]
        assert ev(lo,Q) <= n < ev(hi,Q)
        return int(w[(n-ev(lo,Q)) % len(w)])

    signatures = set()
    tests = 0
    for lo,hi in zip(cuts,cuts[1:]):
        for n in range(lo, min(hi,lo+h)):
            vals = {get(n-d) for d in (a,b,h*Q+r) if d <= n}
            value = get(n)
            assert value == mex(vals)
            signatures.add((value, sum(1 << z for z in vals)))
            tests += 1
    fixed(Q)
    return Q, len(cuts)-1, tests, signatures

# Independent individual-game algorithm:
# detect the first repeated full recurrence state.
def exact(S, cap=100000):
    m = max(S)
    g = [int(z) for z in direct(S,m)]
    seen = {bytes(g): 0}
    for n in range(m,cap):
        g.append(mex({g[n-d] for d in S}))
        state = bytes(g[-m:])
        start = n+1-m
        if state in seen:
            L = seen[state]
            p = start-L
            while L and g[L-1] == g[L-1+p]:
                L -= 1
            return L,p
        seen[state] = start
    raise RuntimeError(('cap reached', S))

QMIN = {0:2, 1:1, 2:1, 4:1, 5:1, 6:1, 7:1, 9:0, 10:0}

if __name__ == '__main__':
    assert direct((3,8),30) == (B*3)[:30]
    for r in (3,8):
        for j in range(11):
            assert int(B[j]) == mex(
                {int(B[(j-d) % 11]) for d in (3,8,r)})

    W = '000111002113222303210001110221332220031100011122233322'
    assert len(W) == 54 and primitive(W) == 54
    assert direct((3,8,11),108) == W*2

    for r,qmin in QMIN.items():
        result = certify(11,3,8,r,qmin,*templates(r))
        print('3,8 residue', r, result[:3])

    for c in range(9,1101):
        q,r = divmod(c,11)
        if c == 11:
            want = (0,54)
        elif r in (3,8):
            want = (0,11)
        else:
            U,V = templates(r)
            u,v = expand(U,q), expand(V,q)
            p = primitive(v)
            assert p == (5 if c in (12,17,22) else len(v))
            assert not u or (u[-1] == '3' and '3' not in v)
            want = (len(u),p)
        assert exact((3,8,c)) == want, (c,want)
    print('All 1092 games with 9<=c<=1100 pass.')

    small = {
        1:(0,11), 2:(0,5), 3:(0,11), 4:(0,12),
        5:(0,11), 6:(0,11), 7:(11,5), 8:(0,11)}
    for c,want in small.items():
        assert exact(tuple(sorted({3,8,c}))) == want
    print('All eight small positive c also pass.')

    C = '0011021'
    extra = [
        ('2,5,r0',7,2,5,0,2,
         rep(C)+lit('32203103'),
         lit('1')+rep(C,-1)+lit('02102102')),
        ('2,5,r4',7,2,5,4,1,
         rep(C)+lit('0011223'),
         lit('021021')+rep(C)),
        ('3,7,r2',10,3,7,2,1,
         rep('0001110221',-1)+lit('000111022'),
         rep('10021',1,2))
    ]

    C = '00110011021'
    U = (
        rep(C)+lit('3223322031031')
        +rep(C,-1)+lit('001102102132230210011021')
        +rep(C,-2)+lit('001102100110210213021021')
        +rep(C,-2)+lit('0011021001102100110210213'))
    V = (
        lit('0210011021')+rep(C,-3)
        +lit('0011021001102100110210011'))
    extra.append(('2,9,r0',11,2,9,0,3,U,V))

    for name,*args in extra:
        print(name, certify(*args)[:3])
```

**Verification status.** The checker completed successfully, including every certificate and all stated individual-game checks. The broad \(2,184\)-game scan also completed without a counterexample in its stated range. No Lean verification is claimed.

**Environment limitation.** `nice` reported `setpriority: Operation not permitted`; the launched exploratory scan nevertheless completed. No retry or bypass of the priority restriction was attempted.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report was written before the text of [AMR-2026-028](../papers/subtraction-games-three-moves/paper.md). Its classification for the moves 3, 8, c is Theorem 1 of the paper, the additional families are Theorem 2, and Lemmas 1 and 2 are Lemmas 6 and 7. The conjecture at the end of the report is the subject of Theorem 3 and the open problem in Section 1. The program [`families.py`](../papers/subtraction-games-three-moves/programs/families.py) in the folder of the paper is a different program from the checker printed in the report. The report above is unchanged. SHA-256 of the original report: `8d17e25db5d903da2a40390647301dadaa81a3404bf9be749a1db7279c3cd810`.
