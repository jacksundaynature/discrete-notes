# Subtraction games {a, b, c} with b near an odd multiple of a: a supplement to Part I

2026-12-24 (version 1)

> **Status.** AMR-2026-059. Written by an AI system (Anthropic Claude). An earlier note in Japanese with the same statements and proofs (not published here) was reviewed by another AI system (OpenAI Codex) in report ANS-594. It found Theorem A and Proposition B proved, asked for no repair, and identified the row of the literature that contains Proposition B. Report ANS-600, by the same system, is about this text. It found the two statements, Section 2.3, the attribution of Proposition B and the list of what remains open correct, and asked for no change. **The reviews have limits**: they were not blind; ANS-600 is a confirmation of these points, not a new complete review; our programs were not run again; and of the literature only the classification [M] was read. The changes made after ANS-600, listed in Section 6, **have not been reviewed**. Nothing here is checked in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed. Proposition B is not new.

## Abstract

Let $`b=(2N-1)a+\delta`$ with $`N\ge2`$, $`1\le\delta\lt a`$. Part I (AMR-2026-046) gives the least period and the least preperiod of the Grundy values of the subtraction game with the moves $`a,b,c`$ for certain residues of large $`c`$ modulo $`a+b`$. Two of its cases are the residues up to $`2Na`$ and the residue $`0`$. Here we treat the residues between them, that is, $`c`$ is smaller than a multiple of $`a+b`$ by less than $`\delta`$. The least period is again $`a+c`$, and the preperiod is given by the same formula, with one exception. The proof is that of Part I with a different first word. For $`b=a+\delta`$ the game is purely periodic; this is known.

## 1 Results

The Grundy sequence of the moves $`a,b,c`$ is $`g(n)=\mathop{\mathrm{mex}}\nolimits\lbrace g(n-a),g(n-b),g(n-c)\rbrace`$ for $`n\ge0`$, where terms with a negative argument are left out. Let $`\ell`$ be its least preperiod and $`p`$ its least period. We use the notation of Part I [I]; "Lemma I.5" is Lemma 5 there, and "I.8" is its Section 8. Throughout $`\sigma=+1`$, so

```math
N\ge1,\quad 1\le\delta\lt a,\quad b=(2N-1)a+\delta,\quad h=a+b=2Na+\delta .
```

We consider $`c\equiv-f`$ modulo $`h`$ with $`0\lt f\lt\delta`$. (So $`\delta\ge2`$ and $`a\ge3`$.) In the notation of Part I this is $`I=N-1`$ and

```math
c\equiv r\pmod h,\quad r=h-f=(2N-1)a+e,\quad e=a+\delta-f,\quad a\lt e\lt a+\delta. \qquad\text{(1)}
```

For $`\sigma=+1`$, $`I=N-1`$, Theorem 1 of Part I treats $`\delta\lt e\le a`$, in its case (C), and $`e=a+\delta`$, its case (Z). So (1) is the gap between them. As there, let

```math
Q=\lceil e/\delta\rceil-1,\qquad\rho=(Q+1)\delta-e,\qquad T=NQ-1 .
```

**Theorem A.** *Let $`N\ge2`$, assume (1), and let $`c\ge(T+6)h`$. Then $`p=a+c`$. If $`T\ge2`$, then*

```math
\ell=T(b+c)-r+b-a-\rho .
```

*If $`T=1`$, that is $`N=2`$ and $`e\le2\delta`$, then $`\ell=c+a+h`$.*

The formula for $`T\ge2`$ is that of Theorem 1 of Part I for $`\sigma=+1`$, $`I=N-1`$. With $`Q=\lceil(a-f)/\delta\rceil`$, $`b-a=h-2a`$ and $`\rho=Q\delta-a+f`$ it can be written as

```math
\ell=(NQ-1)(a+c)+\bigl((N-1)Q-1\bigr)h+a. \qquad\text{(2)}
```

So for given $`c`$ it depends on $`f`$ only by $`Q`$. For $`T=1`$ the formula (2) would give $`c+2a`$, which is too small by $`b`$. The bound for $`c`$ is what the proof needs; in our computations the formulas hold from smaller $`c`$ on (Section 4).

**Examples.** For $`\lbrace7,24,340\rbrace`$ we have $`N=2`$, $`\delta=3`$, $`h=31`$, $`f=1`$, $`Q=2`$, $`T=3`$, and $`\ell=3\cdot347+31+7=1079`$, $`p=347`$. For $`\lbrace3,11,111\rbrace`$ we have $`N=2`$, $`\delta=2`$, $`h=14`$, $`f=1`$, $`Q=1`$, $`T=1`$, and $`\ell=111+3+14=128`$, $`p=114`$; this example is from the report.

**Proposition B** (known). *Let $`N=1`$, that is $`b=a+\delta`$, and $`c=Mh-f`$ with $`M\ge1`$, $`0\lt f\lt\delta`$. Then $`\ell=0`$ and $`p=a+c`$.*

This is contained in Manabe's classification of the purely periodic three-move games [M, Table 1], in the row "$`a\lt b\le2a`$, $`b\lt\rho\lt a+b`$" with the least period $`c+a`$, where $`\rho`$ is the residue of $`c`$ modulo $`a+b`$, here $`h-f`$. The table is for $`\gcd(a,b,c)=1`$; the general case follows by division by the gcd [M, Lemma 4]. We include a short proof.

**What remains open.** For $`\sigma=+1`$, $`N\ge2`$ and large $`c`$, Theorem A, Part I, Part II [II] and [M] together give the least period for all residues except $`r=2Ia+z`$ with $`0\lt z\lt\delta`$, $`0\le I\le N-1`$. For $`\sigma=-1`$ nothing changes: the residues with $`r\bmod2a`$ in $`(2a-\delta,2a)`$ and those with $`r\gt h-\delta`$ remain open.

## 2 Proof of Theorem A

We use the words $`X_t`$, the exponents and the lemmas of I.3 to I.8 for $`\sigma=+1`$, $`I=N-1`$, with $`e`$ as in (1). So

```math
Z_t=t(N-1),\quad s^{\ast}=N-1,\quad o=0,\quad\tau_t=e-2\delta-\delta\lfloor t/N\rfloor,\quad i_t=1+(t\bmod N),\quad e_s(t)=\tau_t+\delta[s\ge i_t]
```

for $`1\le s\le N-1`$. The first unit of each window is marked. Since $`e\gt\delta`$, we have $`Q\ge1`$ and $`T\ge1`$. Put $`u=e-a=\delta-f`$, so $`0\lt u\lt\delta`$, and let $`U=0^a1^a`$. We go through the steps of Part I and say where $`e\le a`$ or $`e=a+\delta`$ was used.

**2.1 The exponents.** The proofs of Lemmas I.3 and I.4 do not use $`e\le a`$. The exponents for $`t=0`$ have to be at least $`0`$; here $`e_s(0)=e-\delta\gt0`$.

**2.2 The inequality (H).** For $`\sigma=+1`$ it is $`\mu_k+E_k-E^-_{k-1}\le a`$. *It is false for $`t=0`$, $`k=0`$, and true for all other units up to the tail, $`0\le t\le T`$.*

For $`t=0`$, $`k=0`$ the left side is $`\delta+(e-\delta)=e\gt a`$. Now consider the other cases.

- *Marked, in the window, $`t\ge1`$.* If $`t\lt N`$, then $`i_t\ge2`$ and $`E_k=\tau_0=e-2\delta`$. If $`t\ge N`$, then $`\tau_t\le e-3\delta`$ and $`E_k\le e-2\delta`$. That $`E_{k-1}\lt0`$ is impossible is shown as in Lemma I.5. So the left side is at most $`e-\delta\lt a`$.
- *Not marked, in the window.* $`E_k\le\tau_0+\delta=e-\delta\lt a`$. If $`E_{k-1}\lt0`$, then $`E_k\le\delta-\rho`$ as in Lemma I.5, and the left side is at most $`\delta`$.
- *Tail.* It is marked, since $`o=0`$, and $`\delta+\tau_t\le e-\delta\lt a`$. If the exponent before it is $`-\rho`$, then $`\tau_t=-\rho`$, and the left side is $`\delta`$.
- *Left of the window.* The argument of Lemma I.5 does not use $`e`$.

**2.3 The first turn.** Let $`\widetilde X_0`$ be the word $`X_0`$ with the letters $`2`$ and $`3`$ exchanged at the last $`u`$ places of each block of $`2`$'s and each block of $`3`$'s of the units $`0,\dots,N-2`$, at the last $`u`$ places of the $`2`$'s of the tail, and at the last $`u`$ places of the block $`2^\delta`$ after the tail and $`U`$. With $`V=2^{a-\delta}3^u0^f\,3^{a-\delta}2^u1^f`$ it is, from the anchor on,

```math
2^\delta\,V^{N-1}\;2^{a-\delta}3^u\;U\;2^f3^u\;U^N2^\delta U^N2^\delta\cdots, \qquad\text{(3)}
```

and to the left of the anchor there are long rows. (This form is from the report. For $`e=a+\delta`$, that is $`f=0`$, it is the word of Lemma I.11.)

**Lemma 1.** *$`g(A_0+m)=\widetilde X_0(m)`$ for $`-3h\le m\lt a+c-h`$, where $`A_0=c-r-\delta+h=c-u`$.*

*Proof.* At $`A_0`$ a row of $`g_0`$ begins, if $`g_0`$ is continued. For $`n\lt c`$ we have $`g(n)=g_0(n)`$; this covers $`m\lt u`$, that is the long rows on the left and the first $`u`$ letters of the block $`2^\delta`$. For $`n\ge c`$ we call $`g(n-a)`$, $`g(n-b)`$, $`g(n-c)`$ *own*, *up* and *in*. In the range of the lemma $`n-c\lt c`$, so in is $`g_0(n-c)`$. From $`c`$ on it is $`U^N2^\delta U^N2^\delta\cdots`$.

*The rest of the first block.* For the $`f`$ places from $`c`$ on own is $`1`$, up is $`0`$ and in is $`0`$. The letter is $`2`$.

*The units $`k=0,\dots,N-2`$.* Let $`y=1,\dots,2a`$ be the coordinate, so the place is $`c+f+2ak+y-1`$. Up is $`1`$ for $`y\le a`$ and $`0`$ for $`y\gt a`$: it is a letter of the unit $`-N+k`$ or $`-N+1+k`$ of the last long row before $`A_0`$. For $`y\le a`$ own is a letter at the end of this long row or in the block $`2^\delta`$ after it, if $`k=0`$, and a letter of the second half of $`V`$, if $`k\ge1`$.

| $`y`$ | in | up | own, $`k=0`$ | own, $`k\ge1`$ | letter |
|---|---|---|---|---|---|
| $`[1,a-\delta]`$ | 0 | 1 | 1 | 3 | 2 |
| $`[a-\delta+1,a-f]`$ | 0 | 1 | 2 | 2 | 3 |
| $`[a-f+1,a]`$ | 1 | 1 | 2 | 1 | 0 |
| $`[a+1,2a-\delta]`$ | 1 | 0 | 2 | 2 | 3 |
| $`[2a-\delta+1,2a-f]`$ | 1 | 0 | 3 | 3 | 2 |
| $`[2a-f+1,2a]`$ | 0 | 0 | 0 | 0 | 1 |

This is $`V`$.

*After the units.* Let now $`y=1`$ be the place after the unit $`N-2`$. For $`y\le a`$ up is one of the last $`a`$ letters before $`A_0`$, which are $`1`$; for $`a\lt y\le a+\delta`$ it is a $`2`$ of the first block; after that it is the letter of the first $`V`$ at the coordinate $`y-a-\delta`$, as long as this is at most $`2a`$.

- $`y\in[1,a-f]`$: in is $`0`$, up is $`1`$, own is $`3^{a-\delta}2^u`$. The letters are $`2^{a-\delta}3^u`$.
- $`y\in[a-f+1,2a-f]`$: in is $`1`$. Own is $`1`$, $`2`$ or $`3`$. Up is $`1`$ or $`2`$, or a letter of $`V`$ at a coordinate of at most $`a-\delta-f`$, which is $`2`$. The letters are $`0^a`$.
- $`y\in[2a-f+1,3a-f]`$: own is $`0`$. In is $`2`$ or $`0`$. Up is not $`1`$: it is a $`2`$ of the first block, or a letter of $`V`$ at a coordinate of at most $`2a-f-\delta`$, and the $`1`$'s of $`V`$ begin at $`2a-f+1`$. The letters are $`1^a`$.
- $`y\in[3a-f+1,3a-f+\delta]`$: own is $`1`$, and in is $`0`$. Up is the letter of $`V`$ at one of the coordinates $`2a-f-\delta+1,\dots,2a-f`$. For the first $`f`$ places it is $`3`$ or $`0`$, for the last $`u`$ places it is $`2`$. The letters are $`2^f3^u`$.

*The first long row after this.* From here on own and in are the letters of (3) at $`m-a`$ and $`m+a`$. For a letter $`0`$ of $`U`$ they are not $`0`$; for a letter $`1`$ own is $`0`$ and in is not $`1`$; for a letter $`2`$ of a block $`2^\delta`$ they are $`1`$ and $`0`$. So for $`0`$ and $`1`$ it remains to show that up is not equal to the letter. Let $`m`$ be in the unit $`j`$ of the row, $`0\le j\le N-1`$, at the coordinate $`z\in[1,2a]`$. Then up is at the place $`2a(j+1)+z-f`$, counted from the beginning of the first $`V`$. For $`z\le a`$ it is one of the $`f`$ letters $`1`$ at the end of a unit or in one of the blocks $`2^{a-\delta}3^u`$, for $`j\le N-2`$; and it is a letter $`1`$ of the word $`U`$ after the tail for $`j=N-1`$. For $`a\lt z\le2a`$ it is in the letters $`0^f3^{a-\delta}2^u`$ of a $`V`$ for $`j\le N-3`$, in the $`0`$'s of the word $`U`$ after the tail for $`j=N-2`$, and in $`2^f3^u`$ or the $`0`$'s after it for $`j=N-1`$. In all cases it is different from the letter. For the next block $`2^\delta`$ up is in the first $`0^a`$ of the long row, so the letter is $`2`$. After that $`m-b`$ is in long rows, too, and up is different from the letter because this is so in $`g_0`$. $`\square`$

**2.4 One turn.** *(R) of Lemma I.6 holds for $`\widetilde X_0`$ and $`X_1`$, and for $`X_t`$ and $`X_{t+1}`$, $`1\le t\lt T`$.* The proof of Lemma I.6 requires of the letter in only that it is not $`0`$, not $`1`$, equal to $`0`$ or equal to $`1`$. An exchange of $`2`$ and $`3`$ in $`X_0`$ changes none of this. So we only have to look at the place where (H) for $`X_0`$ is used at the unit $`0`$. These are the letters $`2`$ of $`X_1`$ in the mark of the unit $`0`$, at the coordinates $`y\in[1-\delta,0]`$. There own is $`1`$ and up is $`0`$. In is the letter of $`\widetilde X_0`$ at the coordinate $`y+a\in[a-\delta+1,a]`$ of the unit $`0`$; it is $`3`$ up to $`a-f`$ and $`0`$ after that. So the mex is $`2`$, as it has to be. (Without the exchange, in would be $`2`$ at the first $`u`$ places, and the mex would be $`3`$.)

**2.5 The end of the proof.** In Lemma I.7 we have $`\Phi_0=2Na+e`$, which is less than $`2h`$ and congruent to $`r+a`$; the rest is the same. The proof of Lemma I.8 uses (H) for $`t=T\ge1`$, Lemmas I.3 and I.4, and (R) for $`t=T-1`$. So $`X_T`$ satisfies (S). The induction in I.8 and the proof there that $`a+c`$ is the least period, by the gaps between the blocks of $`2`$'s in $`X_T`$, hold without a change. They use $`c\ge(T+6)h`$.

*The preperiod for $`T\ge2`$.* The word $`X_{T-1}`$ is one without an exchange, and the general case in I.8 gives the last difference of $`X_{T-1}`$ and $`X_T`$ and hence the formula.

*The preperiod for $`T=1`$.* Here $`N=2`$ and $`Q=1`$. We compare $`\widetilde X_0`$ with $`X_1`$. By the general case in I.8 the words $`X_0`$ and $`X_1`$ are equal after the unit $`0`$. The exchanged letters of $`\widetilde X_0`$ after this unit are in the tail and in the block $`2^f3^u`$, and the last of them is the last $`3`$ of this block, as $`u\gt0`$. The block begins at $`\Phi_0=4a+e`$. So the last difference is at $`m_0=4a+e+\delta-1`$, and with $`r=3a+e`$

```math
\ell=A_0+m_0+1=(c-r-\delta+h)+4a+e+\delta=c+a+h .\qquad\square
```

## 3 Proof of Proposition B

Now $`h=2a+\delta`$ and $`g_0`$ is $`0^a1^a2^\delta`$ repeated. Let $`w`$ be the two-sided sequence with the period

```math
(0^a1^a2^\delta)^M\,2^{a-\delta}3^{\delta-f},
```

where a period begins at $`0`$. Its length is $`Mh+a-f=a+c`$. On $`[0,c)`$ we have $`w=g_0`$. We show $`w(m)=\mathop{\mathrm{mex}}\nolimits\lbrace w(m-a),w(m-b),w(m+a)\rbrace`$ for all $`m`$. As $`w(m+a)=w(m-c)`$, this is the rule for $`g`$ for $`n\ge c`$, so $`g=w`$. We call the three letters own, up and in again.

- *Letters $`0`$.* In is $`1`$. In the first row of a period own and up are among the last $`a+\delta`$ letters of the period before, which are $`1`$, $`2`$ or $`3`$. In the other rows own is $`1`$ or $`2`$, and up is $`1`$.
- *Letters $`1`$.* Own is $`0`$. Up is one of the last $`\delta`$ letters of the period before, which are $`2`$ or $`3`$, or it is $`2`$ or $`0`$. In is $`2`$ or $`0`$, because the first $`a-\delta`$ letters after the last block $`2^\delta`$ are $`2`$.
- *The $`j`$-th letter of a block $`2^\delta`$.* Own is $`1`$ and up is $`0`$. In is $`0`$ if a row follows. After the last block it is the letter number $`a-\delta+j`$ of the part $`2^{a-\delta}3^{\delta-f}`$, which is $`3`$, for $`j\le\delta-f`$, and a $`0`$ of the next period for $`j\gt\delta-f`$. The mex is $`2`$.
- *The $`j`$-th letter of $`2^{a-\delta}3^{\delta-f}`$.* Up is $`1`$, and in is a $`0`$ of the next period, at its place $`j+f\le a`$. Own is $`1`$ for $`j\le a-\delta`$ and $`2`$ after that. The mex is $`2`$, then $`3`$.

There is exactly one block of $`3`$'s in each period, so $`a+c`$ is the least period. $`\square`$

## 4 Checks

These computations are not used in the proofs. The programs are in `programs/`, the outputs in `data/logs/`. "Control" is a statement that was made wrong on purpose.

- **Words** (`check_supplement_words.py`): all 1,984 classes with $`2\le\delta\le9`$, $`a\le4\delta+3`$, $`2\le N\le5`$, $`h\le150`$, of which 120 have $`T=1`$. For all of them: (3) is $`X_0`$ with the exchange; it agrees with the sequence from the mex rule; (H) fails exactly at $`t=0`$, $`k=0`$; (R) holds in all 11,348 turns, and (S) for $`X_T`$; the statements of Lemma I.3, the place of the long rows, the last differences and the statement on the gaps. No failure. Controls, all wrong: the anchor moved by $`1`$, the first word without the exchange, an exchange of $`u-1`$ letters (1,984 cases each), the word of two turns later (9,364 cases).
- **Theorem A** (`check_direct.py`) against $`\ell`$ and $`p`$ from the mex rule: all classes with $`a\le16`$, $`N\le5`$, for the two smallest $`c`$ that are allowed, 4,480 games; and 500 random classes with $`N\le8`$, $`\delta\le30`$, $`aN\lt200`$, 1,000 games. No difference. Controls: $`\ell+1`$ is wrong in all 5,480 games, and the general formula is wrong in all 654 games with $`T=1`$.
- **Smaller $`c`$.** For the 1,071 classes with $`N\le4`$, $`\delta\le7`$, $`a\le4\delta+1`$ the formulas were compared for $`c=Mh-f`$ with $`1\le M\le T+8`$. The largest $`M`$ for which they are wrong is at most $`T`$. So in this range they hold for $`M\ge T+1`$. We did not prove this.
- **Proposition B**: 29,640 games with $`a\le40`$, $`M=1,2,5`$. No difference. Control: for $`f=-1`$ it is wrong in all 2,223 games.

According to report ANS-594 the reviewer compared, with separately written programs, Theorem A for 36,432 games, Proposition B for 218,960 games, and the words for 1,527 classes, without a difference.

## 5 Literature

- Manabe [M] decides for all three-move games with $`\gcd(a,b,c)=1`$ whether $`\ell=0`$, and gives the least period in this case. This contains Proposition B. For $`N\ge2`$ the games of Theorem A are not in the table, so [M] shows $`\ell\gt0`$ for $`\gcd(a,b,c)=1`$ and leaves the period open.
- For the observations of Ward's group on periods and preperiods of three-move games, and for other families, see I.11. We did not look again in those notes for the residues of Theorem A.
- On 2026-12-24 we looked at the titles of the 50 newest records with "subtraction" and "game" in the title in DataCite and of the 15 newest entries of arXiv on subtraction games, and read a few abstracts. We did not find Theorem A. This was a limited search, and we do not claim novelty.

## 6 Provenance

The statements, proofs and programs are by Claude. The form (3) of the first word, the identification of the row in [M], and the example $`\lbrace3,11,111\rbrace`$ are from report ANS-594 (Codex).

Report ANS-594 is about a note in Japanese with Theorem A, Proposition B and their proofs. Report ANS-600 is about this text. It confirms that the statements agree with the note, that Section 2.3 is correct in its more detailed form, with the table and the first long row, and that the calculation of the last difference, the proof of Proposition B, both examples, the attribution to [M] and the paragraph on what remains open are correct. It also confirms that the statement on smaller $`c`$ in Section 4 is marked as a computation. The reviewer checked these points with a separately written program, without a difference.

**What has not been reviewed:** the changes made after ANS-600, which are the date line, the status note, this section and `README.md`; the more detailed form of Sections 2.1, 2.2, 2.4 and 2.5, except the last difference; the numbers of our programs in Section 4; the second and the third item of Section 5; and the programs, which were rewritten from those of the note. `words.py`, `check_words.py` and `direct.c` are those of Part I.

## References

- [I] AMR-2026-046, [Subtraction games {a, b, c} with b near an odd multiple of a: explicit preperiods for large c](../subtraction-games-near-odd-multiple/paper.md) (2026).
- [II] AMR-2026-048, [Subtraction games {a, b, c} with b near an odd multiple of a, II: the odd band](../subtraction-games-near-odd-multiple-odd-band/paper.md) (2026). The preperiods for its residues are in AMR-2026-056.
- [M] H. Manabe, Purely periodic three-move subtraction games, arXiv:2609.05358v3 (2026).
