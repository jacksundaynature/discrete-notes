# Referee report on NOTE14

**Overall verdict: PROVED (CORRECT), using NOTE12 and NOTE13 with the repairs recorded in ANS-564 and ANS-567.** The packet argument proves the claimed exact periods. The transfer to the Grundy sequence excludes every smaller eventual period; it does not overlook a symmetry invisible to \(G\).

All line references below are to the submitted `NOTE14.md`, except where another note is named.

| Item | Verdict |
|---|---|
| Inverse-function transformation and packet dynamics, lines 25–38 | **PROVED (CORRECT)** |
| Lemma 7, lines 40–42 | **PROVED (CORRECT)** |
| Equality rows and their gcd lower bounds, lines 46–47 | **PROVED (CORRECT)** |
| Round invariant and branches (b1)–(b3), lines 61–76 | **PROVED (CORRECT)** |
| Terminal assertions §5(1)–(3), lines 82–86 | **PROVED (CORRECT)** |
| Lemma 8 and the strict-middle-row conclusion, lines 51–55 and 88 | **PROVED (CORRECT)** |
| Transfer from \(G\) to the Grundy sequence’s least period | **PROVED (CORRECT)** under the inherited word lemmas |
| Computational claims at lines 96–97 | **NUMERICAL: reproduced** |

The scope remains that of the preceding notes. Parameters are fixed before taking \(c=Mh+r\) sufficiently large. For \(\sigma=-1\), retain NOTE13’s assumptions
\[
N\ge2,\qquad D<a,\qquad I\le N-2\ \text{or}\ 2D-y\le a.
\]
No threshold uniform in \(a\) is established or needed here.

This was not a blind review: I read the supplied arguments before completing every rederivation. The independent numerical checkers import none of the supplied mathematical programs.

## 1. Inverse dynamics and Lemma 7

**PROVED (lines 25–42).**

For a nondecreasing integer state \(u\), the set
\[
\{K:u_K\ge v\}
\]
is the upper interval beginning at \(\phi(v)\). Taking the median of three values corresponds to taking the median of their three threshold indices. Therefore
\[
\phi^{t+1}(v)
=\operatorname{med}\bigl(\phi^t(v),\phi^t(v-y)+I,\phi^t(v-y)+I+1\bigr).
\]
Writing
\[
d^t(v)=\phi^t(v)-\phi^t(v-y)-I,\qquad
b^t(v)=\min(\max(d^t(v),0),1),\qquad c^t=d^t-b^t
\]
gives
\[
\phi^{t+1}(v)=\phi^t(v)-c^t(v)
             =\phi^t(v-y)+I+b^t(v)
\]
and consequently
\[
d^{t+1}(v)=b^t(v)+c^t(v-y).
\]

A packet thus moves one step in the \(+y\) direction at each update. A positive packet decreases by one exactly when it encounters a zero cell; a negative packet decreases in absolute value exactly when it encounters a one cell. Packets never reverse sign, and a zero packet remains zero.

There is one useful convention to make explicit in Lemma 7:

> An arrival from a nonzero incoming packet counts as an arrival even when the packet is completely absorbed at that cell.

With that convention, its timing is correct. If the last arrival at \(v\) is at time \(s\), trace its label through
\[
z_i=w+iy,\qquad z_s=v.
\]
Its cell bit is its type \(\beta\) at every time \(0,\ldots,s\), including the extinction time if applicable. Repeated substitution yields
\[
\phi^{s+1}(v)
=\phi^0(w-y)+(s+1)(I+\beta)
\equiv(s+1)(I+\beta)\pmod N.
\]
After this update, no further nonzero arrival changes the cell, so \(\beta=b(v)\) and the displayed value is final.

The default \(s=0\) also works for cells receiving no later arrival, including initially zero packets. Thus the factor is indeed **\(s+1\)**.

## 2. The equality rows

**PROVED (lines 46–47).**

Let
\[
g_0=\gcd(y,D),\qquad m=D/g_0.
\]
On any cycle of \(v\mapsto v+y\), the final fixed-point equation \(c=0\) gives
\[
\sum_{\text{cycle}}b(v)=\frac{Ny-ID}{g_0}.
\]

If \(Ny=ID\), every summand is zero. Lemma 7 therefore gives
\[
\phi(v)\equiv0\pmod g,\qquad g=\gcd(N,I).
\]
If \(Ny=(I+1)D\), every summand is one, and instead
\[
\phi(v)\equiv0\pmod g,\qquad g=\gcd(N,I+1).
\]

The implication concerning jumps is valid: \(u_K>u_{K-1}\) precisely when \(K=\phi(v)\) for some integer level \(v\). Hence every jump column belongs to \(g\mathbb Z\).

Now suppose the least Grundy period is \(p=h/n\). The transfer argument below gives
\[
u_{K+N/n}=u_K+D/n.
\]
This translation preserves the nonempty jump set. Since every jump column is divisible by \(g\),
\[
g\mid N/n,\qquad n\mid N/g,
\]
and therefore
\[
p\ge \frac{hg}{N}.
\]

For the lower equality,
\[
b+c\equiv 2aI+\sigma y=\frac{hI}{N}\pmod h.
\]
Moreover \(Ny=ID\) implies \(N/g\mid D\), so \(h'=hg/N\) is integral. Thus
\[
h=(N/g)h',\qquad hI/N=(I/g)h',
\]
and the two coefficients are coprime. Consequently
\[
\gcd(h,b+c)=h'.
\]
The already established gcd divisibility gives the opposite inequality, proving
\[
p=\gcd(h,b+c)=\frac{h\gcd(N,I)}N.
\]

Replacing \(I\) by \(I+1\) proves the upper equality:
\[
p=\gcd(h,a+c)=\frac{h\gcd(N,I+1)}N.
\]

This includes \(I=0,y=0\) at the lower boundary and \(I=N-1,y=D\) at the upper boundary.

## 3. The rounds, especially (b1)–(b3)

**PROVED (lines 61–76).**

The initial state \(S(N-I-1,I,1,1;y,D)\) is correct. The labeling in (iv) ensures that when \(y'\le D'/2\), every present J-packet has an O-packet immediately ahead and immediately behind.

While all present packets remain nonzero, invariant (iii) propagates through each update, including the update at which a packet first becomes zero. Thus:

- every J-packet loses one per step;
- exactly the O-packets with a J-packet next ahead lose one per step;
- other O-packets retain magnitude \(Q\).

This justifies the first \(\min(P,Q)\) steps.

Suppose \(P>Q\). At time \(\tau+Q\), remove the O-packets immediately behind J-packets. For such a removed packet \(O_1\), write \(X\) for its surviving predecessor and \(Z\) for the J-packet ahead. At this instant, the gap from \(X\) to \(Z\) has length \(o+j\), with bits
\[
0^o1^j.
\]

After another \(k\) steps, \(0\le k\le o\), its interior has the form
\[
0^{o-k}1^{j+k},
\]
provided the relevant J-packets have not already vanished. Therefore a J-packet behind this gap loses one at every additional step, while a surviving O-packet passes through the initial zeros without loss. This supplies the detailed justification for the lag \(o\).

The three branches follow.

**(b1), \(Q<P<Q+o\) — PROVED.** All J-packets reach zero after exactly \(P-Q\) additional steps, hence at the common time
\[
t_1=\tau+P.
\]
The partially traversed gaps introduce only internal \(01\)-changes. They introduce no internal \(10\)-change.

**(b2), \(P\ge Q+o,\ y'=D'/2\) — PROVED.** The types alternate, so every present O-packet has a J-packet next ahead. All O-packets vanish at \(\tau+Q\). Stopping with type O at that earlier time is valid.

**(b3), \(P\ge Q+o,\ y'<D'/2\) — PROVED.** At \(\tau+Q+o\),

- every J-packet has residual \(P-Q-o\);
- every surviving O-packet has residual \(-Q\);
- each merged gap ending at a J-packet has length \(j+o\) and consists entirely of ones;
- the other gaps remain unchanged.

The removed labels are exactly
\[
[D'-y'+1,D'].
\]
The induced next-present-packet permutation is addition by \(y'\) modulo \(D'-y'\). Hence the new state is exactly
\[
S(P-Q-o,Q,j+o,o;y',D'-y').
\]

In particular, **equality \(P=Q+o\)** is handled: the resulting state has \(P=0\), and the next stop test applies immediately.

The majority-J round follows by exchanging types, bits and signs. Its stated parameters and time increment are correct. Every nonterminal round strictly decreases \(D'\) while retaining \(0<y'<D'\), so the procedure terminates.

Crucially, these are common parameters for all cycles. The argument produces one common extinction time, not separate times chosen independently on different cycles.

## 4. The terminal argument and Lemma 8

**PROVED (lines 82–88).**

Consider a stop of type J.

**§5(1).** No positive packet remains at \(t_1\), and every J-packet still present in the bookkeeping was nonzero before \(t_1\). Removed labels remain zero forever. A retained J-label cannot have vanished in an earlier round, because the procedure would already have stopped when its common residual became zero.

**§5(2).** At a state satisfying (iii), any \(10\)-change occurs at a present J-packet. This remains true at a stop during the first phase of a round. During branch (b1), the only new internal change in a merged gap is the \(01\)-change between its remaining zeros and ones. Thus every \(10\)-cell at \(t_1\) is still the position of a present J-label.

**§5(3).** After \(t_1\), every nonzero packet is negative. A final one cell \(v\) therefore receives no later nonzero arrival and remains one throughout this interval.

If \(v+y\) were also one at \(t_1\), making it finally zero would require a negative arrival there at some time \(i+1>t_1\). That packet was nonzero at \(v\) at time \(i\ge t_1\), forcing \(b^i(v)=0\), a contradiction.

Thus every final \(10\)-cell was already a \(10\)-cell at \(t_1\). By §5(1)–(2), its last nonzero incoming arrival was precisely the retained J-packet’s arrival at \(t_1\), with the initial-cell convention when \(t_1=0\). Lemma 7 gives
\[
\phi(v)\equiv(t_1+1)(I+1)\pmod N
\]
for **all** final \(10\)-cells.

The type-O proof gives
\[
\phi(v)\equiv(t_1+1)I\pmod N
\]
for all final \(01\)-cells. This proves Lemma 8 with its stated “or.”

## 5. Transfer to the least Grundy period

**PROVED. There is no additional smaller-period gap.**

The essential point is that the zero runs recover the indexed state translation.

For \(\sigma=+1\), the final word is
\[
2^{u_K-u_{K-1}}0^a1^a.
\]
Its maximal zero runs start at
\[
z_K=2aK+u_K.
\]

For \(\sigma=-1\), NOTE13’s final word has maximal zero runs starting at
\[
z_K=2aK-u_K
\]
and having lengths
\[
a-(u_{K+1}-u_K)\ge a-D>0.
\]
The intervening one runs are also nonempty. Thus the zero runs are recognizable from the Grundy sequence in both signs.

Any eventual period \(p\) maps consecutive maximal zero runs to consecutive maximal zero runs. It therefore induces one fixed index translation \(K\mapsto K+j\), giving
\[
u_{K+j}=u_K+s,\qquad p=2aj+\sigma s.
\]

The inherited word lemmas establish that \(h\) is a period of the **full Grundy word**, including the distinction between \(2\) and \(3\). Hence its least period divides \(h\); write \(h=np\). Applying the induced translation \(n\) times and comparing with the shift by \(h\) gives
\[
nj=N,\qquad ns=D.
\]
Consequently
\[
n\mid\gcd(N,D),\qquad
u_{K+N/n}=u_K+D/n.
\]
This proves exactly the necessary implication imported at lines 17–19.

For the strict middle row, the cycle sum of \(b\) lies strictly between zero and the cycle length, so both transition types exist. Inverting the displayed state translation gives
\[
\phi(v+D/n)=\phi(v)+N/n.
\]
It also makes \(b\) invariant under \(v\mapsto v+D/n\). This shift therefore preserves each transition type.

Choose the type whose inverse values are constant modulo \(N\), as supplied by Lemma 8. Comparing a cell with its translate forces
\[
N/n\equiv0\pmod N,
\]
so \(n=1\). Therefore
\[
p=h=a+b.
\]

For the equality rows, the same translation gives the jump-set lower bound proved in §2 above.

Thus a shorter period of the Grundy sequence cannot escape detection by the state argument. The zero runs alone provide the required implication.

## 6. Numerical verification

These are finite checks, separate from the proofs above.

All **eight** entries in `SHA256SUMS` matched. The NOTE12 and NOTE13 hashes also matched those cited by NOTE14.

Both supplied verification programs exited successfully and reproduced their submitted logs **byte for byte**:

| Program | Reproduced coverage |
|---|---|
| `rounds.py` | 5,536 middle-row sets; 12,862 round-state checks; 1,920 equality sets; 138,096 Lemma 7 cell checks |
| `exact.py` | 12,921 directly computed games, both signs; every least period matched the stated formula |

The independent checks gave:

| Check | Range and result |
|---|---|
| Median-map dynamics, inverse update, Lemma 7 and Lemma 8 | \(N\le14,\ D\le36\), all \(I,y\) in case (H): **10,374 sets**, 81,946 states and 247,206 Lemma 7 cell checks; no failure |
| Final physical words constructed from the computed \(u\) | \(a=D+1\), both signs within scope: **19,113 words**; every primitive period matched the formula |
| Direct mex computation | \(a\le9,\ N\le6\), all admissible \(D,I,y\), both signs, \(M=3N+11,3N+13\): **4,590 games**; no failure |

The independent direct check covered 1,722 middle-row games, including 356 with \(\gcd(N,D)>1\), and 2,868 equality-row games. It certified indefinite periodicity by checking an entire recurrence-memory window, then determined the primitive period of a full period word. The longest generated sequence contained **134,694 values**.

The independent sources and results are retained in the designated working folder as:

- `independent_map.py` and `independent_map_results.json`;
- `independent_mex.c` and `independent_mex_results.txt`;
- `replay_rounds.txt` and `replay_exact.txt`.

All computations were sequential and used small working sets below the requested 3 GB ceiling. No Lean process was used. No independent literature search or novelty claim is made.

**Final determination:** Theorem 3 is proved within its inherited scope. Its exact-period conclusions require no remaining conjecture about rotation symmetry.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note in English (`NOTE14.md`, not included), written before the text of [AMR-2026-048](../papers/subtraction-games-near-odd-multiple-odd-band/paper.md); its line numbers refer to that note. NOTE12 and NOTE13 are the notes reviewed in ANS-564 and ANS-567, also not included. The numbers of the statements changed: Theorem 3 of the note is part of Theorem 1 of the paper, namely the three rows of the case (H) (it is not Theorem 3 of the paper), Lemmas 7 and 8 of the note are Lemmas 9 and 10 of the paper, and Sections 1 to 5 of the note are Section 9. The convention on arrivals that the report proposes for Lemma 7 is in the text of Lemma 9, and the description of the bits after a packet has been removed is in Section 9.3, with credit (Section 15). The programs written for the review are not included. The name of an internal folder was removed in one place, and the word “frozen” was replaced by “submitted”; nothing else was changed. SHA-256 of the original report: `f836633f64cbaf0c9d82315cda3e607f11ce9e45c90b4a08ee5c77cacd81c9c9`.
