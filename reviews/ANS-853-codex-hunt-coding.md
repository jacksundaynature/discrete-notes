# ANS-853 (excerpt): additive Hadamard codes over Z4 and Z8

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is an excerpt from a research report by OpenAI Codex, not a review. Only its Section 3 is reproduced, without changes; it is the source of [AMR-2026-135](../papers/z4z8-additive-hadamard-codes/paper.md). "C1" in the title is the number of the question in the report. The omitted sections contain other candidate questions, the search for earlier work, results on other questions and a description of programs. SHA-256 of the complete report: `3af793e55d84ef773ced7a480660920cc81fe7736bf22ea4ec891eeddbcb65ff`.

## 3. PROVED — Existence and all possible types for C1

### The length-16 example

Use the generator matrix
\[
\begin{pmatrix}
0&1&2&3&\mid&1&3\\
1&1&1&1&\mid&2&2
\end{pmatrix}.
\]
The rows have orders 8 and 4. The first and fifth coordinates recover \(y\) and \(x\), so this subgroup has order 32.

For \(m=4,8\) write \(w_m\) for the weight of the binary Gray image of one symbol. From [the source’s equation (1) and definitions on p. 2](https://arxiv.org/pdf/2609.09969v1#page=2),
\[
w_m(u)=
\begin{cases}
0&u=0,\\
m/2&u=m/2,\\
m/4&\text{otherwise}.
\end{cases}
\]
Indeed the image is the truth table of an affine binary function with the high bit as constant term and the lower bits as linear coefficients. Two images have distance \(w_m(u-v)\). Their lower bits coincide precisely when the difference is zero or \(m/2\), and otherwise the difference of the affine functions is balanced.

If \(x\) is odd, the first four entries run through \(\mathbb Z_4\), giving total weight 4. Both octary entries are odd, giving another 4.

If \(x=2z\) with \(z\) odd, the quaternary entries are \(y,y+2,y,y+2\) modulo 4, of total weight 4. The octary entries differ by 4, also of total weight 4.

If \(x=4z\), with \(z=0,1\), the four quaternary entries are all \(y\), and the two octary entries both equal \(4z+2y\bmod 8\). Odd \(y\) gives total weight 8. For even \(y=2v\), the weight is \(8v+8((z+v)\bmod 2)\) with \(v=0,1\). Thus only \((0,0)\) has weight zero and only \((0,2)\) has weight 16. All other words have weight 8.

By additivity and the distance formula, every pair of distinct Gray images has distance 8 or 16. This proves existence with type
\[
(\alpha_1,\alpha_2,\alpha_3;t_1,t_2,t_3)=(0,4,2;1,1,0).
\]

### The general parameter theorem

Let \(G=\mathbb Z_8^a\times\mathbb Z_4^b\times\mathbb Z_2^c\). A code of the required kind with additive group \(G\) exists **if and only if**
\[
a,b\ge1,\quad c\ge0,\qquad
\boxed{\quad
\alpha_2=2^{2a+2b+c-2},\qquad
\alpha_3=2^{2a+2b+c-3}(2^a-1).
\quad}
\]
Its binary length is \(N=2^{3a+2b+c-1}\). In particular \(N\ge16\).

**Proof of necessity.** Identify the code with its abstract additive group \(G\). Each coordinate is a homomorphism \(\phi:G\to\mathbb Z_m\), \(m=4\) or \(8\). Define
\[
S(g)=N-2\,\mathrm{wt}(\Phi(g)).
\]
Since there are \(2N\) words with minimum distance \(N/2\), \(S(0)=N\) and \(S(g)\le0\) elsewhere.

For any single coordinate the contribution to \(S(g)\) is
\[
\sum_{\substack{1\le u<m\\u\ {\rm odd}}}
  \exp(2\pi i u\phi(g)/m).
\]
Summing the geometric progression gives \(m/2,-m/2,0\) at \(0,m/2,\) and the other symbols respectively. Consequently \(S\) is a sum of exactly \(N\) characters counted with nonnegative integer multiplicities \(b_\chi\).

The sum of \(S\) over \(G\) is \(|G|b_1\), where \(1\) denotes the trivial character. It is at most \(N<|G|\), so \(b_1=0\) and \(\sum_{g\ne0}(-S(g))=N\). Fourier inversion gives
\[
b_\chi=\frac{N-\sum_{g\ne0}(-S(g))\overline{\chi(g)}}{2N}.
\]
The triangle inequality gives \(b_\chi\le1\). For any \(g\ne0\) with \(S(g)<0\), equality \(b_\chi=1\) requires \(\chi(g)=-1\), and equality \(b_\chi=0\) requires \(\chi(g)=1\). Thus every character takes the same values on every such \(g\). Characters separate points, so there is exactly one such element \(h\), and \(2h=0\). We have proved
\[
S=N(\mathbf1_{\{0\}}-\mathbf1_{\{h\}}),\qquad
b_\chi=\frac{1-\chi(h)}2.
\]

A coordinate with proper image in \(\mathbb Z_m\) would repeat a character in its odd-multiple sum, since the character order would divide \(m/2\). This contradicts \(b_\chi\le1\). Each coordinate is therefore surjective and contributes precisely the generators of a cyclic character subgroup of order \(m\).

There are no order-two characters taking value \(-1\) on \(h\), because both coordinate sizes are at least four. Hence \(h\in2G\), as is seen by testing the parity characters on the factors. A quaternary coordinate exists, so \(h\notin4G\). In the displayed decomposition, an involution in \(2G\setminus4G\) has a nonzero component in \(2\mathbb Z_4^b\). Therefore \(b\ge1\), and an octary coordinate forces \(a\ge1\).

There are \(L=4^a4^b2^c\) characters of order dividing four. Exactly half take value \(-1\) on \(h\), by multiplication by one such character. They all have order four. Each quaternary coordinate accounts for two of them. The remaining \((|G|-L)/2\) characters taking value \(-1\) have order eight, with four per octary coordinate. Thus
\[
\alpha_2=L/4,\qquad \alpha_3=(|G|-L)/8,
\]
as claimed.

**Proof of sufficiency.** Choose \(h\) equal to 2 in one quaternary factor and zero elsewhere. Partition the characters with \(\chi(h)=-1\) by the cyclic subgroup they generate. All have order four or eight. For each class pick one representative, write it as \(\chi(g)=\exp(2\pi i\phi(g)/m)\) with \(m=\operatorname{ord}\chi\), and use \(\phi\) as one coordinate. This is an additive map. The same geometric sum gives
\[
S(g)=\sum_{\chi(h)=-1}\chi(g)
=\tfrac12\sum_\chi\bigl(\chi(g)-\chi(g+h)\bigr)
=N(\mathbf1_{\{0\}}(g)-\mathbf1_{\{h\}}(g)).
\]
The weight is positive for every nonzero input, giving injectivity. The distance formula gives the Hadamard parameters. This proves the theorem. \(\square\)
