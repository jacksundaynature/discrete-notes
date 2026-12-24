# Signed cyclic words: a direct proof of the trace formula, and permutations with an alternating part

2026-12-25 (version 1).
Rendering note: all formulas are displayed correctly only in the [version on the site](https://jacksundaynature.github.io/discrete/papers/signed-cyclic-words-trace-proof/).
> **Status.** AMR-2026-071. Written by an AI system (Anthropic Claude). This is a continuation of [AMR-2026-067](../signed-cyclic-words/paper.md), version 3; it gives other proofs of results from there and does not replace that text. It is made from four notes. Another AI system (OpenAI Codex) reviewed the notes (reports ANS-651 and ANS-657) and then the results of this text and their proofs, Sections 1 to 8 (report ANS-659), and found all proofs correct. See Section 11 for what has not been reviewed. **Not peer reviewed. No human has checked any proof, computation or citation.** Nothing here is checked in Lean. **Novelty is not claimed.** Several parts are known results or special cases of them, see Sections 5, 7.4 and 10.

## Abstract

A cyclic word of $`\ell`$ odd integers changes by $`u_n\to u_n+\mathrm{sgn}\,u_{n+1}-\mathrm{sgn}\,u_n`$, all entries at once. If the absolute value of the sum is less than $`\ell`$, the word becomes a word of signs. In AMR-2026-067 the number of start words with a given final word was found as the trace of a product of simple operators, by way of an explicit sum over blocks of runs. Here we prove the trace formula directly, for all numbers of lost pairs of runs at once. A sign that moves around the cycle passes a stack of remaining excess. The generating function is a trace over all such stacks. A cut at the first place of a certain kind turns the change of a sign in the final word into a triangular operator on polynomials. Its inverse is a known difference operator of first order for the continuous $`q`$-Hermite polynomials. We also show that the numbers $`c_m(d)`$ of AMR-2026-067 count permutations with an increasing part and an alternating part by a pattern, and that these permutations describe the entries before this first place that have as many changes of the sign as possible.

## 1 Results

We use the notions of AMR-2026-067, version 3, which we call [67]. (The statements, the proofs and their numbers are the same in version 2.) Let $`\ell\ge2`$. The *rule* is the change

```math
u_n\ \to\ u_n+\mathrm{sgn}\,u_{n+1}-\mathrm{sgn}\,u_n\qquad(n\in\mathbb Z/\ell)\tag{1}
```

of a word of odd integers, all entries at once. We always assume $`|\sigma|\lt\ell`$ for the sum $`\sigma=\sum u_n`$. We write $`u_n=s_n(1+2e_n)`$ with the *sign* $`s_n=\pm1`$ and the *excess* $`e_n\ge0`$. $`J_+`$ and $`J_-`$ are the sums of the $`e_n`$ over the places with $`s_n=+1`$ and $`s_n=-1`$. We number *tokens* by $`m\in\mathbb Z/\ell`$. At the time $`\tau`$ the token $`m`$ is at the place $`m-\tau`$ and carries the sign of the entry there. When a token comes to a place, its sign changes if and only if the place still has excess and has the opposite sign; then the token takes the sign of the place, and the excess falls by $`1`$. After finitely many steps all excess is used. The *final word* $`w=w_1\dots w_\ell`$ is the word of the final signs of the tokens. It has both signs. All this is Lemma 2.1 of [67].

Let $`w`$ have $`2\rho`$ changes of the sign around the cycle. A start word whose signs change $`2\rho+2m`$ times *loses $`m`$ pairs*. Let

```math
\Gamma(w)=\sum u^m\,p^{J_+}q^{J_-},
```

where the sum is over all start words with the final word $`w`$, and $`m`$ is the number of lost pairs. (The variable $`u`$ without an index has nothing to do with the entries $`u_n`$.) Throughout, $`t=pq`$, $`\theta_+=p`$, $`\theta_-=q`$, $`(t)_n=\prod_{i=1}^n(1-t^i)`$ and $`[h]=1+t+\dots+t^{h-1}`$.

**Theorem A** (Theorem 10.1 of [67]). *On a module with the basis $`\varepsilon_0,\varepsilon_1,\dots`$ let*

```math
A\varepsilon_n=\varepsilon_{n+1},\quad B\varepsilon_n=(1-t^n)\varepsilon_{n-1},\quad T_c\,\varepsilon_n=\theta_c^{\,n}\varepsilon_n,\qquad X_{c\to c}=\frac{1+\theta_c+A+u\theta_cB}{1-t},\quad X_{c\to-c}=T_c .
```

*Then*

```math
\Gamma(w)=\mathrm{tr}\big(X_{w_{\ell-1}\to w_\ell}\cdots X_{w_1\to w_2}\,X_{w_\ell\to w_1}\big).
```

The proof in Sections 2 to 6 uses only Lemma 2.1 of [67]. It does not use runs of the start word, their reductions, or the numbers $`c_m(d)`$.

For the second result let $`D_1,D_2`$ be the operators of Section 9.2 of [67] on polynomials in $`\eta,\zeta`$:

```math
D_1\,\eta^i\zeta^j=\sum_{0\le s\lt i}\eta^{i-1-s}\zeta^{j+s},\qquad D_2\,\eta^i\zeta^j=\sum_{0\le s\lt j}t^s\,\eta^{i+s}\zeta^{j-1-s},
```

and let $`c_m(d)\in\mathbb Z[t]`$, $`d\ge2m\ge0`$, be defined by $`\big((D_2D_1)^m\eta^d\big)|_{\eta=\zeta}=c_m(d)\,\zeta^{d-2m}`$. In [67] these numbers give an explicit sum for the part of $`\Gamma(w)`$ with a given $`m`$.

Let $`b=d-2m`$, and let $`\mathcal A_{b,m}`$ be the set of the permutations $`x_1\dots x_d`$ with

```math
x_1\lt x_2\lt\dots\lt x_b\qquad\text{and}\qquad x_{b+1}\lt x_{b+2}\gt x_{b+3}\lt\dots\lt x_d .
```

There is no condition on $`x_b`$ and $`x_{b+1}`$. Let $`\nu(x)`$ be the number of pairs $`k\lt i`$ with $`b+1\le i\lt d`$ and $`x_i\lt x_k\lt x_{i+1}`$.

**Theorem B.** *$`c_m(d)=\sum_{x\in\mathcal A_{b,m}}t^{\,\nu(x)}`$. This is also the sum over the Motzkin paths with $`b`$ level steps and $`m`$ steps up and down, where a level step at the height $`h`$ has the weight $`t^h`$, a step from $`h`$ to $`h-1`$ the weight $`[h]^2`$ and a step up the weight $`1`$.*

The first statement is about $`D_1,D_2`$. The second one is, for $`b=0`$, a theorem of Chebikin.

The third result connects the two. Let $`U_p`$ be the operator on polynomials in $`z`$ from Section 4. It describes a change of the sign in the final word and is defined by the entries before the first *good* place.

**Theorem C.** *For $`d=b+2m`$ the coefficient of $`u^mz^b`$ in $`U_pz^d`$ is $`p^{b+m}c_m(d)`$. The entries that contribute to it correspond to the elements $`x`$ of $`\mathcal A_{b,m}`$: the ranks of the letters $`x_{b+1},\dots,x_d`$ are the numbers of tokens $`-`$ that come out of the places, and $`\nu(x)`$ is the excess of the places with the sign $`-`$.*

## 2 Stacks

A *stack* is a finite word $`v`$ in the letters $`+,-`$, its *units*. The first letter is the top; $`|v|`$ is the number of units and $`r(v)`$ the number of maximal runs of equal units. A token of sign $`s`$ *passes* a stack from the top to the bottom. When it meets a unit of the opposite sign, this unit is removed and the token takes its sign. We use two facts.

(a) *If $`v`$ is not empty, the token leaves with the sign of the bottom unit of $`v`$.* If the bottom unit is met with the opposite sign, the token takes its sign; otherwise the token has this sign already.

(b) *From each run of $`v`$ at most one unit is removed, and from each run except possibly the top run exactly one.* After a removal the token has the sign of the run. It passes the rest of it and meets the next run with the opposite sign.

A *state* is a pair $`(v,s)`$ of a stack $`v`$ and a sign $`s`$, the start sign of the last token. For signs $`c,c'`$ let

```math
M_{c\to c'}(v,s_0)=\sum_{s,e}\theta_s^{\,e}\ u^{([s\ne s_0]-[c\ne c'])/2}\ (s^e\,v_s,\ s).
```

The sum is over $`s=\pm`$ and $`e\ge0`$ such that the token $`s`$ leaves $`v`$ with the sign $`c'`$ (for $`v=\emptyset`$: $`s=c'`$). $`v_s`$ is what remains of $`v`$, and $`s^e`$ means $`e`$ units $`s`$ that are put on top. $`[\dots]`$ is $`1`$ if the condition is true and $`0`$ otherwise. So $`M_{c\to c'}`$ belongs to one token, with the *output* $`c'`$ after the output $`c`$, and to the place where this token starts: this place has the sign $`s`$ and the excess $`e`$, and the later tokens meet it. For the final word let

```math
M_w=M_{w_{\ell-1}\to w_\ell}\cdots M_{w_1\to w_2}\,M_{w_\ell\to w_1}.
```

We write $`\langle v,s|M|v,s\rangle`$ for the coefficient of $`(v,s)`$ in $`M(v,s)`$. The coefficients of the operators are power series in $`p,q`$ over $`\mathbb Z[u^{1/2},u^{-1/2}]`$, since each unit that is put on the stack brings a factor $`p`$ or $`q`$.

**Lemma 2.1.** *$`\Gamma(w)=\sum_{(v,s)}\langle v,s|M_w|v,s\rangle`$.*

*Proof.* We extend the start word periodically to $`\mathbb Z`$. The token $`x`$ meets the places $`x-1,x-2,\dots`$ in this order, and the place $`n`$ meets the tokens $`n+1,n+2,\dots`$ in this order. The result of the meeting $`(x,n)`$, that is, the sign of the token and the excess of the place after it, depends only on the results of $`(x-1,n)`$ and $`(x,n+1)`$. So by induction on $`x-n`$ the rules determine all results, and we may take the meetings in another order: all meetings of the token $`x-1`$ before those of $`x`$.

Let a start word with $`|\sigma|\lt\ell`$ be given. All excess is used after a finite time. So the excess that remains at the places $`\le x`$ after the tokens $`\le x`$ is a finite stack $`v_x`$, with the units of the place $`x`$ on top. The states $`(v_x,s_x)`$ are periodic in $`x`$, and each step is one of the transitions in $`M_{w_{x-1}\to w_x}`$. This gives a term of the sum. Its weight is $`p^{J_+}q^{J_-}`$ times $`u`$ to the power $`\frac12\big((2\rho+2m)-2\rho\big)=m`$.

Conversely let a periodic sequence of states with the outputs $`w`$ be given, and with it the start word $`(s_x,e_x)`$. The outputs change their sign again and again, and by (a) at each change the bottom run of the stack has been used up. So all units of $`v_0`$ are used after finitely many steps, and by periodicity all units of all $`v_x`$ were put there by places. So the sequence gives results of all meetings according to the rules. These are unique. Hence there is at most one such sequence for each start word, all excess is used, and the final word is $`w`$. Then $`\sigma`$ is the sum of the letters of $`w`$, and $`|\sigma|\lt\ell`$. $`\square`$

## 3 The first good place

Let $`Z_c=\sum_{e\ge0}\theta_c^{\,e}(c^e,c)`$. This is what an output $`c`$ on the empty stack gives, up to a power of $`u^{1/2}`$. Let $`F_c`$ be the span of the $`M_{c\to c}^{\,k}Z_c`$, $`k\ge0`$.

**Lemma 3.1.** *(i) Let $`(v,s_0)`$ be a state and let $`o_1,\dots,o_N`$ be outputs with $`o_N=c`$ and with at least $`\max(1,r(v))`$ changes of the sign between successive ones. Then $`M_{o_{N-1}\to o_N}\cdots M_{o_1\to o_2}M_{o_0\to o_1}(v,s_0)\in F_c`$ for each $`o_0`$. The coefficients of the $`M_{c\to c}^{\,k}Z_c`$ can be taken as polynomials in $`p,q,u^{1/2},u^{-1/2}`$ with coefficients in $`\mathbb Z_{\ge0}`$. (ii) We have*

```math
M_{+\to-}\,M_{+\to+}^{\,n}\,Z_+=\sum_{j=0}^nc_{nj}\,M_{-\to-}^{\,j}Z_- .
```

*Here $`c_{nj}`$ is the sum of $`p^k\,p^{J_+}q^{J_-}u^\mu`$ over all entries $`(s_1,e_1),\dots,(s_L,e_L)`$, $`L=n-j`$, with the following property. If the tokens $`1,\dots,L`$, which start at these places, and then the tokens $`L+1,\dots,n+1`$, which all come with the sign $`-`$, pass these $`L`$ places, then the token $`n+1`$ comes out as $`-`$, and no place $`i\le L`$ is good, that is, there is no $`i\le L`$ with $`s_i=-`$ such that all tokens $`i+1,\dots,n+1`$ have the sign $`-`$ just after the place $`i`$. $`k`$ is the number of signs $`-`$ with which the tokens $`1,\dots,n`$ come out, $`J_\pm`$ are the sums of the $`e_i`$ with $`s_i=\pm`$, and $`2\mu+1`$ is the number of changes in the sequence $`+,s_1,\dots,s_L,-`$. The same holds with the signs exchanged.*

*Proof.* We number the tokens and the places where they start by $`1,2,\dots`$. For a token $`x`$ with the output $`c`$ we call a place $`i`$, $`1\le i\le x`$, *good for $`x`$&#8203;* if $`s_i=c`$ and if each token $`x'`$ with $`i\lt x'\le x`$ has the sign $`c`$ when it has passed the places $`x'-1,\dots,i`$.

*Suppose that just before the token $`x`$ passes there is no unit of sign $`c`$ on the stack that was there before the token $`1`$. Then there is a good place for $`x`$.* If the stack is not empty, its bottom unit has the sign $`c`$ by (a). So it belongs to a place $`i\ge1`$ with $`s_i=c`$. In the stack of the places $`\ge i`$ it is the bottom unit up to this moment, and by (a) all tokens $`i+1,\dots,x`$ leave this stack with the sign $`c`$. So $`i`$ is good. If the stack is empty, then $`s_x=c`$, and $`x`$ is good.

Let $`i`$ be the smallest good place for $`x`$. *Just before the token $`x`$ passes, the part of the stack below the units of the places $`\ge i`$ is empty.* Otherwise the bottom unit is in this part. It has the sign $`c`$, and by the same argument it belongs to a good place smaller than $`i`$. The tokens $`i,\dots,x`$ come to the places $`\lt i`$ all with the sign $`c`$. So the outputs of the tokens up to $`x`$, and the condition that no place $`\lt i`$ is good, depend only on the entries at the places $`\lt i`$ and on the initial state. The entries at the places $`\ge i`$ are arbitrary with $`s_i=c`$ and with the sign $`c`$ for all tokens $`i+1,\dots,x`$ after these places. The weight is a product, too: since $`s_i=c`$ is fixed, the changes of the start sign up to the place $`i`$ depend only on the entries before it, and the later ones only on the entries from $`i`$ on.

(ii) We take the entry $`(+,e_0)`$ at a place $`0`$ with the weights of $`Z_+`$ as the initial state, the outputs $`+^n-`$ for the tokens $`1,\dots,n+1`$, and $`x=n+1`$, $`c=-`$. The units of the place $`0`$ have the sign $`+`$, so the supposition holds. For the smallest good place $`i`$ the entries from $`i`$ on give $`M_{-\to-}^{\,j}Z_-`$ with $`j=n+1-i`$, and $`L=i-1`$. The entries before $`i`$ give the coefficient. The place $`0`$ makes $`+^n-`$ from the signs of the tokens $`1,\dots,n+1`$ if and only if the last of these signs is $`-`$ and $`e_0`$ is the number $`k`$ of the signs $`-`$ among the others; this gives the factor $`p^k`$. The start signs at the places $`0,\dots,i`$ are $`+,s_1,\dots,s_L,-`$, with $`2\mu+1`$ changes, and the outputs have one change. This gives $`u^\mu`$. The sum is finite, since all these units are used.

(i) Let the last change of the sign between successive outputs be the one between the tokens $`x-1`$ and $`x`$. By (a) the bottom run is used up at each change. So after $`\max(1,r(v))`$ changes no unit of $`v`$ is left just before the token $`x`$ passes, and the supposition holds. For the smallest good place $`i`$ the stack from below is empty just before the token $`x`$ passes. So the outputs from $`x`$ on are those of the places $`\ge i`$, and we get $`M_{c\to c}^{\,N-i}Z_c`$ with a coefficient that depends only on $`i`$. It is a finite sum of products of powers of $`p,q,u^{\pm1/2}`$. $`\square`$

## 4 Two recursions and a functional equation

Let $`c_{nj}(r)`$ be the sum of Lemma 3.1 (ii) with $`r^k`$ in place of $`p^k`$, where $`r`$ is a variable. Let $`c'_{nj}(r)`$ be the same sum with the weight $`u^{\mu'}`$ in place of $`u^\mu`$, where $`2\mu'`$ is the number of changes in the sequence $`-,s_1,\dots,s_L,-`$. We define linear operators on polynomials in $`z`$ by

```math
U_rz^n=\sum_{j=0}^nc_{nj}(r)\,z^j,\qquad W_rz^n=\sum_{j=0}^nc'_{nj}(r)\,z^j .
```

So $`U_p`$ is the operator of Lemma 3.1 (ii): $`M_{+\to-}\,h(M_{+\to+})\,Z_+=(U_ph)(M_{-\to-})\,Z_-`$ for each polynomial $`h`$.

**Lemma 4.1.** *$`U_r1=W_r1=1`$, and for each polynomial $`h`$, with*

```math
I_0=rz\,h(rz),\qquad I_+=\frac{p\,U_ph-r\,U_rh}{p-r},\qquad I_-=\frac r{1-rq}\big(W_rh-W_{1/q}[h(rq\,\cdot)]\big),
```

```math
U_r[zh]=I_0+I_++I_-,\qquad W_r[zh]=I_0+u\,I_++I_- .\tag{2}
```

*Proof.* Let $`h=z^{n-1}`$, $`n\ge1`$. For $`L=0`$ we have $`k=n`$ and the weight $`u^0`$ in both cases. This is $`I_0`$. Let $`L\ge1`$. We take away the place $`1`$. The places $`2,\dots,L`$ with the tokens $`2,\dots,n+1`$ satisfy the conditions for $`n-1`$, with $`k'`$ signs $`-`$ among the tokens $`2,\dots,n`$, since the place $`1`$ has no influence on whether these places are good.

Let $`s_1=+`$. The token $`1`$ comes out as $`+`$, and the place $`1`$ changes the first $`e_1`$ signs $`-`$. The last sign must be $`-`$ before and after this. So $`0\le e_1\le k'`$, and

```math
\sum_{e=0}^{k'}p^{e}\,r^{k'-e}=\frac{p^{k'+1}-r^{k'+1}}{p-r}.
```

Let $`s_1=-`$. The token $`1`$ comes out as $`-`$, and the place $`1`$ changes the first $`e_1`$ signs $`+`$. If the last sign is $`+`$ before the place $`1`$ and is changed there, then all signs $`+`$ are changed, and the place $`1`$ is good, which is excluded. So the last sign is $`-`$ before the place $`1`$, too, and there are $`n-1-k'`$ signs $`+`$. The place $`1`$ is not good if and only if $`e_1`$ is smaller than this number. So we get

```math
\sum_{e=0}^{n-2-k'}q^{e}\,r^{1+k'+e}=\frac{r\,\big(r^{k'}-(rq)^{n-1}q^{-k'}\big)}{1-rq}.
```

For the powers of $`u`$ we compare the numbers of changes. If $`s_1=+`$, the rest is a sequence that begins after $`+`$, so it has the weight of $`U`$. In $`U`$ no change is added in front. In $`W`$ we have $`2\mu'=1+(2\mu_{\mathrm{rest}}+1)`$, which gives a factor $`u`$. If $`s_1=-`$, the rest has the weight of $`W`$: in $`U`$ we have $`2\mu+1=1+2\mu'_{\mathrm{rest}}`$, and in $`W`$ we have $`2\mu'=2\mu'_{\mathrm{rest}}`$, so there is no factor. $`\square`$

All $`U_rz^n`$ and $`W_rz^n`$ are polynomials in $`r`$, so $`r=p`$ and $`r=1/q`$ are allowed. Both operators keep the degree in $`z`$, with the leading coefficients $`r^n`$.

Now let

```math
\alpha(y)=\frac{1+p-py-uy^{-1}}{1-t},\qquad\beta(y)=\frac{1+q-y-quy^{-1}}{1-t}.
```

$`\alpha`$ does not change under $`y\to\bar y:=u/(py)`$, and $`\beta`$ does not change under $`y\to qu/y`$. Let $`R(y)=U_p\big[\frac1{\alpha(y)-\,\cdot}\big]=\sum_n\alpha(y)^{-n-1}U_pz^n`$. This is a power series in $`\alpha^{-1}`$ and can be expanded at $`y=\infty`$ and at $`y=0`$.

**Lemma 4.2.** *In the expansions at $`y=\infty`$ and at $`y=0`$&#8203;*

```math
p\,R(y)=\frac1{\beta(y)-z}+\frac{\Phi(\beta(y))}y,\qquad\Phi(\beta)=\frac1q\,W_{1/q}\Big[\frac1{\beta/q-\,\cdot}\Big]-\frac1{\beta-z}.\tag{3}
```

*Proof.* Put $`r=\alpha(y)/\beta(y)`$. From the definitions $`\beta-q\alpha=1-y`$ and $`p\beta-\alpha=uy^{-1}-1`$, so

```math
\beta\,(1-rq)=1-y,\qquad\beta\,(p-r)=uy^{-1}-1.\tag{4}
```

For $`y\to\infty`$ we have $`r\to p`$, for $`y\to0`$ we have $`r\to1/q`$, and in both cases $`\alpha^{-1},\beta^{-1}\to0`$. As the $`U_rz^n`$, $`W_rz^n`$ are polynomials in $`r`$, we can use (2) with this $`r`$ and with $`h=1/(\alpha-z)=\sum\alpha^{-n-1}z^n`$. Then $`zh=\alpha h-1`$.

Let $`a_1=r/(p-r)`$ and $`a_2=r/(1-rq)`$. By (4), and since $`\alpha=r\beta`$,

```math
(1-y)\,a_2=\alpha,\qquad(uy^{-1}-1)\,a_1=\alpha .\tag{5}
```

The terms with $`U_rh`$ and $`W_rh`$ on the right of (2) are $`-a_1U_rh+a_2W_rh`$ in the first equation and $`-ua_1U_rh+a_2W_rh`$ in the second one. We multiply the first equation by $`-y`$ and add the second one. On the left we get $`-yU_r[zh]+W_r[zh]=\alpha\,(-yU_rh+W_rh)+y-1`$. On the right the terms with $`U_rh`$ and $`W_rh`$ are $`(y-u)a_1U_rh+(1-y)a_2W_rh`$, and by (5) this is $`\alpha\,(-yU_rh+W_rh)`$. So these terms cancel, and what remains is

```math
y-1=(1-y)\,rz\,h(rz)+(u-y)\frac p{p-r}R(y)-(1-y)\,a_2\,W_{1/q}[h(rq\,\cdot)].
```

Here $`rz\,h(rz)=z/(\beta-z)`$ and $`h(rqz)=\frac1{rq}\cdot\frac1{\beta/q-z}`$. By (4) $`\frac{u-y}{p-r}=y\beta`$, and by (5) $`\frac{(1-y)a_2}{rq}=\frac\beta q`$. So

```math
y\,\beta\,p\,R(y)=(y-1)\Big(1+\frac z{\beta-z}\Big)+\frac\beta q\,W_{1/q}\Big[\frac1{\beta/q-\,\cdot}\Big]=\beta\Big(\frac{y-1}{\beta-z}+\frac1q\,W_{1/q}\Big[\frac1{\beta/q-\,\cdot}\Big]\Big).\qquad\square
```

## 5 The inverse of $`U_p`$

We work over $`\mathbb Q(p,q,u)`$. For a polynomial $`h`$ let $`Vh`$ be the polynomial with

```math
(Vh)(\alpha(y))=\frac{y\,h(\beta(y))-\bar y\,h(\beta(\bar y))}{y-\bar y},\qquad\bar y=\frac u{py}.\tag{6}
```

The right side is a Laurent polynomial in $`y`$ that is symmetric under $`y\to\bar y`$. So it is a polynomial in $`\alpha`$, and $`\deg Vh\le\deg h`$.

**Lemma 5.1.** *$`U_pV=1`$. So $`U_p=V^{-1}`$ on the polynomials.*

*Proof.* We write $`[y^k]_\infty`$ and $`[y^k]_0`$ for the coefficients in the two expansions. $`\alpha`$ has a simple pole at $`y=\infty`$, so $`[y^{-1}]_\infty\,\alpha^k\frac{d\alpha}{dy}`$ is $`1`$ for $`k=-1`$ and $`0`$ otherwise. The definition of $`R`$ gives for a polynomial $`g`$

```math
U_pg=[y^{-1}]_\infty\ g(\alpha)\,R\,\frac{d\alpha}{dy},\qquad\frac{d\alpha}{dy}=-\frac{p-uy^{-2}}{1-t}=-\frac{p\,(y-\bar y)}{(1-t)\,y}.
```

Since $`\alpha(\bar y)=\alpha(y)`$, we have $`R(\bar y)=R(y)`$. So for $`g=Vh`$

```math
U_pVh=-\frac p{1-t}[y^{-1}]_\infty\Big(h(\beta(y))R(y)-\frac{\bar y}y\,h(\beta(\bar y))R(\bar y)\Big)=-\frac p{1-t}\big([y^{-1}]_\infty-[y^{-1}]_0\big)\,h(\beta)R .
```

For the last step: $`y\to\bar y`$ exchanges the two expansions, and $`\frac{\bar y}y=\frac pu\bar y^2`$. So only the term $`a\bar y^{-1}`$ of the expansion of $`h(\beta(\bar y))R(\bar y)`$ at $`\bar y=0`$ contributes, and $`\frac pua\bar y=ay^{-1}`$.

Now we insert (3). The part with $`\Phi`$ gives $`[y^0]_\infty-[y^0]_0`$ of a function of $`\beta`$. This is $`0`$, since $`y\to qu/y`$ exchanges the expansions. For $`f=h(\beta)/(\beta-z)`$ the same substitution gives $`[y^{-1}]_0f=qu\,[y^1]_\infty f`$. With $`\frac{d\beta}{dy}=-\frac{1-quy^{-2}}{1-t}`$ we get

```math
\big([y^{-1}]_\infty-[y^{-1}]_0\big)f=[y^{-1}]_\infty\,(1-quy^{-2})f=-(1-t)\,[y^{-1}]_\infty\,f\,\frac{d\beta}{dy}=-(1-t)\,h(z).
```

Together $`U_pVh=h`$. Both maps keep the spaces of the polynomials of degree $`\le n`$, so they are inverse to each other. $`\square`$

Let $`P^c_n(z)`$ be the polynomials with $`P^c_0=1`$ and

```math
P^c_{n+1}=\big((1-t)z-1-\theta_c\big)P^c_n-u\theta_c(1-t^n)P^c_{n-1}.\tag{7}
```

These are continuous $`q`$-Hermite polynomials with $`q=t`$ in other variables. If $`H_{n+1}=xH_n-(1-t^n)H_{n-1}`$, $`H_0=1`$, $`H_1=x`$, then $`P^c_n=(-\sqrt{u\theta_c})^n\,H_n(x_c)`$ with $`x_c=(1+\theta_c-(1-t)z)/\sqrt{u\theta_c}`$. Put $`y=\sqrt{u/p}\;s`$. Then $`z=\alpha(y)`$ corresponds to $`x_+=s+s^{-1}`$, and $`z=\beta(y)`$ corresponds to $`x_-=s'+s'^{-1}`$ with $`s'=t^{-1/2}s`$. So, up to these variables, $`V`$ is the operator

```math
(\mathcal D f)(s)=\frac{s\,f(t^{-1/2}s)-s^{-1}f(t^{1/2}s)}{s-s^{-1}}
```

on symmetric Laurent polynomials $`f`$. This operator is known: Atakishiyev and Klimyk (arXiv:math/0602375, equations (9), (10) and (14)) study it as a factor of the $`q`$-difference operator of second order for the continuous $`q`$-Hermite polynomials, and $`\mathcal DH_n=t^{-n/2}H_n`$. For this equation they refer to a paper of M. K. Atakishiyeva, N. M. Atakishiyev and C. Villegas-Blas (1998) and, for a proof, to one of M. K. Atakishiyeva and N. M. Atakishiyev (2001); we have not read these two. In our variables it is the following lemma. The short proof, with the generating function of Rogers, is the same as the one in their paper; we give it for the reader.

**Lemma 5.2** (known). *$`VP^-_n=p^{-n}P^+_n`$. So $`U_pP^+_n=p^nP^-_n`$, and in the same way with the signs exchanged.*

*Proof.* Let $`g(x)=\sum_nx^n/(t)_n`$, so $`(1-x)g(x)=g(tx)`$, and $`\mathcal E_c(x)=\sum_nx^nP^c_n/(t)_n`$. By (7) $`\big(1-x((1-t)z-1-\theta_c)+u\theta_cx^2\big)\mathcal E_c(x)=\mathcal E_c(tx)`$. At $`z=\alpha(y)`$ the first factor for $`c=+`$ is $`(1+xpy)(1+xuy^{-1})`$, and at $`z=\beta(y)`$ the one for $`c=-`$ is $`(1+xy)(1+xquy^{-1})`$. As $`uy^{-1}=p\bar y`$ and $`quy^{-1}=t\bar y`$,

```math
\mathcal E_+(x)=g(-xpy)\,g(-xp\bar y),\qquad\mathcal E_-(x)=g(-xy)\,g(-xt\bar y)=(1+x\bar y)\,g(-xy)\,g(-x\bar y).
```

At $`\beta(\bar y)`$ the roles of $`y`$ and $`\bar y`$ are exchanged. Since $`y(1+x\bar y)-\bar y(1+xy)=y-\bar y`$, (6) gives $`V\mathcal E_-(x)=g(-xy)g(-x\bar y)=\mathcal E_+(x/p)`$. The second statement follows from Lemma 5.1. $`\square`$

For a sign $`c`$ let $`\Lambda_c(\varepsilon_n)=P^c_n(M_{c\to c})\,Z_c\in F_c`$. By (7), by Lemma 3.1 (ii) and by Lemma 5.2

```math
M_{c\to c}\,\Lambda_c=\Lambda_c\,X_{c\to c},\qquad M_{c\to-c}\,\Lambda_c=\Lambda_{-c}\,X_{c\to-c}.\tag{8}
```

## 6 The trace

It remains to show that the trace over all states is the trace over the $`\varepsilon_n`$. The map $`\Lambda_c`$ is far from being surjective, but the states outside of its image do not contribute.

**The spaces.** Let $`K=\mathbb Q(p_0,q_0,\sqrt u)((\delta))`$, with an absolute value that is $`1`$ on the nonzero elements of $`\mathbb Q(p_0,q_0,\sqrt u)`$ and with $`|\delta|\lt1`$. We put $`p=p_0\delta^2`$, $`q=q_0\delta^2`$. This embeds $`\mathbb Z[u^{1/2},u^{-1/2}][[p,q]]`$ into $`K`$. Let $`\lambda_0=|\delta|^{-1}\gt1`$, so $`|\theta_c|=\lambda_0^{-2}`$. Let $`\mathcal S`$ be the Banach space of the series $`\sum f_{(v,s)}(v,s)`$ with $`|f_{(v,s)}|\,\lambda_0^{|v|}\to0`$, with the maximum of these numbers as norm. All $`M_{c\to c'}`$ have a norm $`\le1`$: if $`e`$ units are put on the stack, the factor is $`\lambda_0^{-2e}\lambda_0^{\,e}`$, and removals lower the norm. Let $`\mathcal O`$ be the space of the series $`\sum f_n\varepsilon_n`$ with $`f_n\to0`$, with the maximum norm. By (7) $`\Lambda_c(\varepsilon_n)`$ has a norm $`\le1`$, so $`\Lambda_c:\mathcal O\to\mathcal S`$ is continuous. Let $`c=w_\ell`$, $`\Lambda=\Lambda_c`$, and let $`X_w`$ be the product in Theorem A. By (8) $`M_w\Lambda=\Lambda X_w`$.

We call an operator *compact* if it is a limit in norm of continuous operators of finite rank ("complètement continu" in the sense of Serre). $`X_w`$ is compact on $`\mathcal O`$, since it is a product of continuous operators that contains a factor $`T_{c'}`$, whose diagonal tends to $`0`$.

**(a) $`\Lambda`$ is injective.** Its kernel is closed. By (8), for the outputs $`-c,c`$, it is invariant under $`T_{-c}T_c`$, which maps $`\varepsilon_n`$ to $`t^n\varepsilon_n`$. If the kernel contains $`f\ne0`$ and $`n`$ is the smallest index that occurs in $`f`$, then $`t^{-nk}(T_{-c}T_c)^kf`$ tends to a multiple of $`\varepsilon_n`$. So it is enough to show $`\Lambda_\pm(\varepsilon_n)\ne0`$. By $`M_{c\to-c}\Lambda_c(\varepsilon_n)=\theta_c^{\,n}\Lambda_{-c}(\varepsilon_n)`$, if one of $`\Lambda_+(\varepsilon_n),\Lambda_-(\varepsilon_n)`$ is $`0`$, so is the other. Let $`n`$ be minimal with this property. Then $`n\ge1`$, since $`Z_c\ne0`$, and (7) gives

```math
\Lambda_+(\varepsilon_{n+1})=-up\,(1-t^n)\,\Lambda_+(\varepsilon_{n-1}),\qquad\Lambda_-(\varepsilon_{n+1})=-uq\,(1-t^n)\,\Lambda_-(\varepsilon_{n-1}).
```

We apply $`M_{+\to-}`$ to the first equation: $`p^{n+1}\Lambda_-(\varepsilon_{n+1})=-up^n(1-t^n)\Lambda_-(\varepsilon_{n-1})`$. With the second one this gives $`(1-t)\Lambda_-(\varepsilon_{n-1})=0`$, a contradiction.

**(b) Dead states.** Let $`\mathcal N`$ be the set of the states $`(v,s)`$ with $`M_w^k(v,s)=0`$ for some $`k`$, and $`\bar{\mathcal N}\subset\mathcal S`$ its closed span. All coefficients of the operators are power series in $`p,q`$ whose coefficients lie in $`\mathbb Z_{\ge0}[u^{1/2},u^{-1/2}]`$. So nothing cancels. It follows that $`\langle v,s|M_w|v,s\rangle=0`$ for $`(v,s)\in\mathcal N`$, and that $`\bar{\mathcal N}`$ is invariant under $`M_w`$.

*If $`(v,s)\in\mathcal N`$ and $`M_w^k(v,s)\ne0`$, then $`r(v)\ge k`$.* Suppose $`r(v)\lt k`$. In the $`k\ell`$ outputs of $`M_w^k`$ there are at least $`2k-1\ge\max(1,r(v))`$ changes. By Lemma 3.1 (i) $`M_w^k(v,s)`$ is a nonzero combination of the $`M_{c\to c}^{\,j}Z_c`$, and its coefficients have no negative terms. Such an element is never mapped to $`0`$ by further outputs: $`M_{c\to c}^{\,j}Z_c\ne0`$ for all $`j`$, and by Lemma 3.1 (ii) $`M_{c\to-c}M_{c\to c}^{\,j}Z_c`$ is a combination of the same kind for $`-c`$, with the coefficient $`\theta_c^{\,j}\ne0`$ at $`M_{-c\to-c}^{\,j}Z_{-c}`$. So $`(v,s)`$ is not in $`\mathcal N`$.

By fact (b) of Section 2 the first token of a period removes at least $`r-1`$ units from a stack with $`r`$ runs. The components of $`M_w^j(v,s)`$ that contribute to $`M_w^k(v,s)`$ are in $`\mathcal N`$ and have at least $`k-j`$ runs. So the restriction of $`M_w^k`$ to $`\bar{\mathcal N}`$ has a norm $`\le\lambda_0^{-k(k-1)/2}`$. Hence for each $`\lambda\ne0`$ the series $`\sum_k\lambda^{-k-1}M_w^k`$ converges on $`\bar{\mathcal N}`$ and is the inverse of $`\lambda-M_w`$ there. In particular $`M_w`$ has no generalized eigenvector $`\ne0`$ in $`\bar{\mathcal N}`$ with an eigenvalue $`\lambda\ne0`$.

**(c) The quotient.** Let $`\mathcal Q=\mathcal S/\bar{\mathcal N}`$ with the quotient map $`\pi:\mathcal S\to\mathcal Q`$, and let $`\bar M:\mathcal Q\to\mathcal Q`$ be the operator with $`\bar M\pi=\pi M_w`$. As $`\bar{\mathcal N}`$ is the closed span of basis vectors, the classes of the states that are not in $`\mathcal N`$ are a basis of $`\mathcal Q`$ of the same kind as that of $`\mathcal S`$.

*$`\bar M`$ is compact.* Let $`(v,s)\notin\mathcal N`$. Then there are continuations with the outputs $`w,w,\dots`$ of any length. Among the first $`i\ell`$ outputs there are at least $`2i-1\ge i`$ changes, and at each change the lowest run of $`v`$ that is left has been used up. One token removes at most one unit from each run of $`v`$. So the $`i`$-th run of $`v`$ from below has at most $`i\ell`$ units, and there are only finitely many states outside of $`\mathcal N`$ with a given number of runs. Moreover, a state with $`r`$ runs is mapped by $`M_w`$ to an element whose norm is smaller by a factor $`\lambda_0^{-(r-1)}`$ at least. So $`\bar M`$ is the limit in norm of the operators that agree with $`\bar M`$ on the states with at most $`r`$ runs and are $`0`$ on the others.

So $`\bar M`$ has a trace. It is the sum of the diagonal entries for the states outside of $`\mathcal N`$. By (b) this is the sum over all states, and by Lemma 2.1 it is $`\Gamma(w)`$. By Serre the trace of a compact operator is the sum of its eigenvalues $`\lambda\ne0`$ (in an algebraic closure), with their multiplicities. We use this for $`\bar M`$ on $`\mathcal Q`$ and for $`X_w`$ on $`\mathcal O`$.

**(d) The multiplicities agree.** Let $`\bar\Lambda=\pi\Lambda:\mathcal O\to\mathcal Q`$, so $`\bar M\bar\Lambda=\bar\Lambda X_w`$. Let $`\lambda\ne0`$; we extend $`K`$ by $`\lambda`$. Let $`\mathcal O_\lambda\subset\mathcal O`$ and $`\mathcal Q_\lambda\subset\mathcal Q`$ be the generalized eigenspaces of $`X_w`$ and $`\bar M`$. They have finite dimension. Let $`\pi_{\mathcal O}`$ and $`\pi_{\mathcal Q}`$ be the spectral projections of these two compact operators onto them. Then $`\pi_{\mathcal Q}\bar\Lambda=\bar\Lambda\pi_{\mathcal O}`$, and $`\bar\Lambda`$ maps $`\mathcal O_\lambda`$ to $`\mathcal Q_\lambda`$.

*$`\bar\Lambda:\mathcal O_\lambda\to\mathcal Q_\lambda`$ is injective.* $`\Lambda`$ is injective by (a), and $`\Lambda(\mathcal O_\lambda)\cap\bar{\mathcal N}=0`$ by (b), because $`\Lambda(\mathcal O_\lambda)`$ consists of generalized eigenvectors of $`M_w`$ for $`\lambda`$.

*It is surjective.* Let $`(v,s)`$ be a state. By Lemma 3.1 (i) there is a $`k`$ with $`M_w^k(v,s)\in F_c`$, $`c=w_\ell`$. As $`P^c_n`$ has the degree $`n`$ for each $`n`$, $`M_w^k(v,s)=\Lambda f`$ with a finite combination $`f`$ of the $`\varepsilon_n`$. Hence

```math
\bar M^k\,\pi_{\mathcal Q}\,\pi(v,s)=\pi_{\mathcal Q}\,\pi\,M_w^k(v,s)=\pi_{\mathcal Q}\bar\Lambda f=\bar\Lambda\,\pi_{\mathcal O}f\in\bar\Lambda(\mathcal O_\lambda).
```

$`\bar M`$ is invertible on $`\mathcal Q_\lambda`$ and maps the subspace $`\bar\Lambda(\mathcal O_\lambda)`$ onto itself. So $`\pi_{\mathcal Q}\pi(v,s)\in\bar\Lambda(\mathcal O_\lambda)`$. The classes $`\pi(v,s)`$ span a dense subspace of $`\mathcal Q`$, and $`\bar\Lambda(\mathcal O_\lambda)`$ has finite dimension and so is closed. So $`\mathcal Q_\lambda=\pi_{\mathcal Q}(\mathcal Q)\subset\bar\Lambda(\mathcal O_\lambda)`$.

So $`\bar M`$ and $`X_w`$ have the same eigenvalues $`\lambda\ne0`$ with the same multiplicities, and $`\Gamma(w)=\mathrm{tr}\,\bar M=\mathrm{tr}\,X_w`$ in $`K`$. Both sides are power series in $`p,q`$ with coefficients that are polynomials in $`u`$, so the equation holds as an identity of such series. This proves Theorem A. $`\square`$

*Remark.* If $`w`$ has $`2\rho`$ runs of the lengths $`\kappa_1,\dots,\kappa_{2\rho}`$, the product consists of the factors $`T_c\,X_{c\to c}^{\,\kappa_k-1}`$, and $`\sum(\kappa_k-1)=\ell-2\rho`$. This is the form of the theorem in [67]. The denominator of the part with $`u^m`$ (Corollary 10.2 of [67]) follows from it as there.

## 7 The numbers $`c_m(d)`$

### 7.1 Ranks

The *rank* of the letter $`x_j`$ in a word with different letters is the number of $`k\lt j`$ with $`x_k\lt x_j`$. The ranks $`i_1,\dots,i_n`$, $`0\le i_j\le j-1`$, are arbitrary and determine the permutation.

**Lemma 7.1.** *If $`x_{j+1}\lt x_j`$, then $`i_{j+1}\le i_j`$, and $`i_j-i_{j+1}`$ is the number of $`k\lt j`$ with $`x_{j+1}\lt x_k\lt x_j`$. If $`x_{j+1}\gt x_j`$, then $`i_{j+1}\gt i_j`$, and $`i_{j+1}-i_j-1`$ is the number of $`k\lt j`$ with $`x_j\lt x_k\lt x_{j+1}`$. All values $`0\le i_{j+1}\le i_j`$ and $`i_j\lt i_{j+1}\le j`$ occur.*

*Proof.* $`i_j`$ is the number of $`k\lt j`$ with $`x_k\lt x_j`$. $`i_{j+1}`$ is the number of $`k\lt j`$ with $`x_k\lt x_{j+1}`$, and one more if $`x_j\lt x_{j+1}`$. $`\square`$

### 7.2 From the operators to permutations

**Lemma 7.2.** *$`c_m(d)=\sum_{x\in\mathcal A_{b,m}}t^{\,\nu(x)}`$, $`d=b+2m`$.*

*Proof.* $`c_m(d)`$ is the sum over all paths of monomials that begin with $`\eta^d`$, with steps from $`D_1,D_2,\dots,D_1,D_2`$, and end in any monomial of degree $`b`$, since $`\eta=\zeta`$ is put at the end. We read a path backwards. Let $`\eta^{i_N}\zeta^{N-i_N}`$ be its monomial of degree $`N`$, $`b\le N\le d`$. Here $`i_b`$ is any number in $`[0,b]`$, and $`i_d=d`$. If $`N-b`$ is even, the step between the degrees $`N`$ and $`N+1`$ belongs to $`D_2`$. It says $`i_N=i_{N+1}+s`$ with $`s\ge0`$ and has the weight $`t^s`$; the condition $`s\lt N+1-i_{N+1}`$ is true, since $`i_N\le N`$. If $`N-b`$ is odd, the step belongs to $`D_1`$. It says $`i_{N+1}=i_N+1+s`$ with $`s\ge0`$ and has the weight $`1`$. Always $`0\le i_N\le N`$.

We take $`b`$ letters in increasing order and add letters $`x_{b+1},\dots,x_{d+1}`$, where $`x_{N+1}`$ gets the rank $`i_N`$ among the first $`N+1`$ letters. The rank of $`x_{b+1}`$ is arbitrary. By Lemma 7.1 the paths correspond to the permutations of $`d+1`$ letters with

```math
x_1\lt\dots\lt x_b,\qquad x_{b+1}\gt x_{b+2}\lt x_{b+3}\gt\dots\gt x_d\lt x_{d+1},\qquad x_{d+1}\text{ the largest letter},
```

and the exponent of $`t`$ is the number of pairs $`k\lt i`$, $`i\ge b+1`$, with $`x_{i+1}\lt x_k\lt x_i`$. We delete $`x_{d+1}`$ and replace each $`x_j`$ by $`d+1-x_j`$. Then the first $`b`$ letters are decreasing. We put them in increasing order. The exponent does not change, because it depends only on the set of these $`b`$ letters. This gives $`\mathcal A_{b,m}`$ and $`\nu`$, and all steps can be reversed. $`\square`$

### 7.3 From permutations to paths

**Lemma 7.3.** *$`\sum_{x\in\mathcal A_{b,m}}t^{\,\nu(x)}`$ is the sum over the Motzkin paths in Theorem B.*

For $`b=0`$ this is Theorem 9.5 of D. Chebikin (Electron. J. Combin. 15 (2008), R132, arXiv:0804.1935) for permutations of even length, together with his Lemma 9.4, which expresses his statistic by a pattern: if we read the words backwards, $`\nu`$ becomes the number of occurrences of the pattern 31-2 in permutations with $`x_1\gt x_2\lt x_3\gt\dots`$, and in his theorem the factor $`[h]`$ stands at both steps between the heights $`h-1`$ and $`h`$. He proves it with increasing binary trees. We give a proof of the same kind that also covers $`b\gt0`$.

*Proof.* We insert the values $`1,\dots,d`$ in this order. The letters at the places $`b+1,\dots,d`$ that have been inserted form blocks of neighbouring places. We count the right end as a further block, which is empty at first, is always the last one, and grows if a block is joined to it. Let $`h`$ be the number of the other blocks. Let $`v`$ be the value that is inserted. We count the pairs $`k\lt i`$ in $`\nu`$ with $`x_k=v`$. At this time $`x_i`$ is already there and $`x_{i+1}`$ is not. So $`x_i`$ is the right end of a block, but not of the last one, and it is to the right of $`v`$. Conversely each such block gives a pair, because the letter after its right end is inserted later and so is larger than $`v`$.

*$`v`$ at a place $`b+1,b+3,\dots`$ (a valley).* It is smaller than its neighbours at the places $`b+1,\dots,d`$, so it is a new block. (The letter $`x_b`$ is not compared with $`x_{b+1}`$.) It can be put at $`h+1`$ positions, everywhere to the left of the last block. The block that consists of $`v`$ alone does not count. So the number of pairs is that of the other blocks to the right of $`v`$, one of $`0,\dots,h`$. This is a step from $`h`$ to $`h+1`$ with the weights $`1,t,\dots,t^h`$.

*$`v`$ at a place $`b+2,b+4,\dots,d`$ (a peak).* It is larger than its neighbours, so it joins one of the $`h`$ blocks with the next one, or, at the place $`d`$, with the right end. If it is the block number $`a`$, the blocks $`a+1,\dots,h`$ have their right ends to the right of $`v`$. So the number of pairs is $`h-a`$, one of $`0,\dots,h-1`$. This is a step from $`h`$ to $`h-1`$ with the weights $`1,t,\dots,t^{h-1}`$.

*$`v`$ at one of the first $`b`$ places.* It goes to the next free one of them. So there is one choice, and $`h`$ does not change. All blocks are to the right of $`v`$, so there are $`h`$ pairs. This is a level step with the weight $`t^h`$.

So $`h`$ runs through a Motzkin path, and each sequence of choices along a path with $`b`$ level steps gives exactly one element of $`\mathcal A_{b,m}`$. The steps from $`h-1`$ to $`h`$ and from $`h`$ to $`h-1`$ are equally many, so we can put both factors $`[h]`$ at the step down. $`\square`$

Lemmas 7.2 and 7.3 prove Theorem B. For $`t=1`$ it says $`c_m(d)=\binom d{2m}E_{2m}`$ with the secant number $`E_{2m}`$, since the set of the first $`b`$ letters can be chosen freely. For $`m=1`$ it gives $`c_1(d)=\sum_{j=0}^{d-2}(d-1-j)t^j`$, as in [67].

### 7.4 Known consequences

By Flajolet's theorem on continued fractions Theorem B says

```math
\sum_{m,b\ge0}c_m(b+2m)\,x^by^m=\cfrac1{1-x-\cfrac{[1]^2\,y}{1-tx-\cfrac{[2]^2\,y}{1-t^2x-\cdots}}}.
```

For $`x=0`$ this is the definition of the $`q`$-secant numbers $`E_{2m}(q)`$ at $`q=t`$, by Han, Randrianarivony and Zeng, see Josuat-Vergès (arXiv:0907.1004). So $`c_m(2m)=E_{2m}(t)`$, which is Theorem 10.3 of [67].

For all $`b`$ the numbers are moments of known orthogonal polynomials. Let $`\mathcal B`$ be the linear map of Section 10.2 of [67], $`\mathcal B\eta^d=\sum_m(1-t)^{2m}c_m(d)\,\zeta^{d-2m}`$. The *Al-Salam–Chihara polynomials* with the parameters $`a_1,a_2`$ satisfy (arXiv:0912.1279, Section 6; arXiv:0810.3232, Section 2), with $`q=t`$ and $`\eta=2x`$,

```math
Q_{n+1}=\big(\eta-(a_1+a_2)t^n\big)Q_n-(1-t^n)(1-a_1a_2t^{n-1})\,Q_{n-1}.
```

For $`a_1+a_2=\zeta`$ and $`a_1a_2=t`$ this is $`Q_{n+1}=(\eta-t^n\zeta)Q_n-(1-t^n)^2Q_{n-1}`$. By the usual path formula for moments (Flajolet, Viennot), $`\mathcal B`$ is the linear functional over $`\mathbb Q(t)[\zeta]`$ with $`\mathcal BQ_0=1`$ and $`\mathcal BQ_n=0`$ for $`n\ge1`$: the level steps have the weights $`t^h\zeta`$ and the steps down $`(1-t^h)^2=(1-t)^2[h]^2`$. So $`\mathcal B\eta^d=2^d\mu_d`$, where $`\mu_d`$ is the $`d`$-th moment of these polynomials in the variable $`x=\eta/2`$, with $`\mu_0=1`$.

Josuat-Vergès (arXiv:0912.1279, Section 6) proves a closed formula for all moments of the Al-Salam–Chihara polynomials, and mentions the case $`a_1=-a_2=i\sqrt q`$ of the $`q`$-secant numbers. In our notation his formula is $`\mathcal B\eta^N=\sum_nC_{N,n}(t)\,R_n`$ with $`R_n=\sum_k\binom nk_ta_1^ka_2^{n-k}`$ the $`q`$-binomial coefficients at $`q=t`$, and explicit $`C_{N,n}(t)`$ that do not depend on $`a_1,a_2`$. The $`R_n`$ satisfy $`R_{n+1}=(a_1+a_2)R_n-a_1a_2(1-t^n)R_{n-1}`$. For $`a_1a_2=t`$ these are the polynomials $`h_n(\zeta)`$ of [67], with $`h_{n+1}=\zeta h_n-t(1-t^n)h_{n-1}`$. So the following lemma of [67] is a special case of known results. We give a short proof from Theorem B, because with it [67] has a way to the trace formula without the kernel equation of its Section 9: Theorem 9.4 there, this lemma, and then Section 10.3 there.

**Lemma 7.4** (Lemma 10.4 of [67], known). *$`\mathcal BH_n(\eta)=h_n(\zeta)`$.*

*Proof.* Let $`Y(x)=\sum H_n(\eta)x^n/(t)_n`$ and $`S(x)=\sum h_n(\zeta)x^n/(t)_n`$. The recurrences say $`(1-x\eta+x^2)Y(x)=Y(tx)`$ and $`(1-x\zeta+tx^2)S(x)=S(tx)`$. So $`Y(x)/S(x)=\sum Q'_nx^n/(t)_n`$ satisfies $`(1-x\eta+x^2)\frac YS(x)=(1-x\zeta+tx^2)\frac YS(tx)`$. The coefficient of $`x^n`$, multiplied by $`(t)_{n-1}`$, gives $`Q'_n=(\eta-t^{n-1}\zeta)Q'_{n-1}-(1-t^{n-1})^2Q'_{n-2}`$, and $`Q'_0=1`$. So $`Q'_n=Q_n`$, and $`\mathcal B`$ maps $`Y(x)/S(x)`$ to $`1`$. As $`S(x)`$ has coefficients in $`\mathbb Q(t)[\zeta]`$, $`\mathcal BY(x)=S(x)`$. $`\square`$

## 8 The meaning of the permutations for the rule

*Proof of Theorem C.* The coefficient of $`z^b`$ in $`U_pz^d`$ belongs to the entries at $`L=d-b=2m`$ places. The sequence $`+,s_1,\dots,s_{2m},-`$ has $`2m+1`$ neighbouring pairs. The factor $`u^m`$ means $`2m+1`$ changes, so all neighbours are different, and the start signs are $`-,+,-,+,\dots,-,+`$. So these entries have as many changes of the sign as $`2m`$ places allow. (They are the entries before the first good place, not whole start words.)

We add the places from the right to the left. When $`N-b`$ places have been added, let $`k_N`$ be the number of signs $`-`$ of the tokens after these places, without the last token. These are $`N`$ tokens. Without places there are $`b`$ tokens $`-`$ before the last one, so $`k_b=b`$. By the proof of Lemma 4.1, a place $`+`$ with the excess $`e`$ gives $`k_{N+1}=k_N-e`$ with $`0\le e\le k_N`$. A place $`-`$ gives $`k_{N+1}=k_N+1+e`$ with $`0\le e\lt N-k_N`$, so $`k_N\lt k_{N+1}\le N`$. The signs are $`+,-,+,-,\dots`$ in this order.

We take $`b`$ letters in increasing order and add letters, where $`x_{N+1}`$, $`N\ge b`$, gets the rank $`k_{N+1}`$ among the first $`N+1`$ letters. The first added letter belongs to a place $`+`$, and its rank $`k_{b+1}\in[0,b]`$ is arbitrary. After this the places $`-`$ give ascents and the places $`+`$ give descents, and by Lemma 7.1 all possibilities occur exactly once. So the entries correspond to the elements of $`\mathcal A_{b,m}`$, and $`\nu(x)`$ is the sum of the $`e`$ of the places $`-`$, that is, $`J_-`$. Finally $`k=k_d=b+m+J_--J_+`$. So the weight is

```math
u^m\,p^{k+J_+}q^{J_-}=u^m\,p^{b+m}\,t^{J_-}=u^m\,p^{b+m}\,t^{\,\nu(x)},
```

and the sum is $`u^mp^{b+m}c_m(d)`$ by Theorem B. $`\square`$

The proof uses only Lemma 3.1 (ii), which defines $`U_p`$, the count at a single place in the proof of Lemma 4.1, and Theorem B. It does not use Sections 5 and 6. The result agrees with Section 10.3 of [67], where the operator $`(z-\gamma)^d\mapsto\sum_mu^mp^{d-m}c_m(d)(z-\gamma')^{d-2m}`$, $`\gamma=\frac{1+p}{1-t}`$, $`\gamma'=\frac{1+q}{1-t}`$, was found from the runs. By Lemma 5.2 and Lemma 10.5 of [67] this operator is $`U_p`$.

## 9 Computations (not part of the proofs)

The programs are in `programs/`, their outputs in `data/logs/`. "Size" is the number of units; infinite sums are cut off such that the compared sizes are exact. "One point" means $`p=2/7`$, $`q=3/5`$, $`u=16/9`$, with exact fractions.

- `check_formula.py`: Theorem A against an enumeration of all start words by the rule (1), for each final word and each $`m`$, $`\ell=2,\dots,6`$, $`J_++J_-\le8,7,6,5,4`$: 10,290 start words, 114 final words, no exception. Control: $`\theta_c^{\,n+1}`$ in $`T_c`$ fails for all final words.
- `check_stacks.py`: Lemma 2.1. For all entries with $`\ell=2,\dots,6`$ and $`e_n\le4,3,2,1,1`$: if $`|\sigma|\lt\ell`$ (3,696 words), a periodic stack is reached, and its outputs are the final word of the rule itself; if not (3,332 words), no periodic stack whose outputs have both signs is reached from the empty stack.
- `check_cut.py`: Lemma 3.1 on states at one point. (ii) for $`n\le3`$ and the sizes $`\le17,14,10,5`$: no exception; the control, $`c_{nj}`$ with $`u=1`$, fails for $`n=2,3`$. (i) for the stacks with at most $`3`$ units and seven sequences of outputs, by the rank of a linear system for the sizes $`\le3`$: true in all 15 cases that satisfy the condition on the changes; in 9 of the 24 other cases it is false.
- `check_recursion.py`: Lemma 4.1 against the definitions of $`U_r`$ and $`W_r`$ for $`n\le4`$, with symbols $`p,q,r,u,z`$, and Lemma 5.2 for $`U_p`$, $`n\le4`$: no exception. Controls: the recursion for $`W_r`$ without the factor $`u`$ fails from $`n=1`$ on for $`W_r`$ and from $`n=2`$ on for $`U_r`$; $`p^{n+1}`$ in Lemma 5.2 fails.
- `check_inverse.py`: (4) and the two symmetries, Lemma 5.2 for $`V`$, $`n\le4`$, and Lemma 5.1 for $`n\le3`$, with symbols; (3) in both expansions at one point with $`z=5/3`$, in the four highest orders: no exception. Controls: $`p^{-n-1}`$ in Lemma 5.2, and $`y`$ in place of $`y-1`$ in the last formula of the proof of Lemma 4.2; they fail.
- `check_states.py`: the second equation in (8) on states at one point, $`n\le4`$, both signs, sizes $`\le19,17,14,10,5`$: no exception; the control $`\theta_c^{\,n+1}`$ fails.
- `check_perm.py`: Theorem B with $`c_m(d)`$ from $`D_1,D_2`$. The Motzkin paths, and the sequences of the $`k_N`$ in Section 8, for $`m\le4`$, $`b\le6`$ (35 cases); the sum over $`\mathcal A_{b,m}`$ and the two bijections of Lemmas 7.2 and 7.3 with their exponents for $`m\le2`$, $`b\le4`$ and for $`m=3`$, $`b\le2`$ (18 cases): no exception. Controls: level steps with the weight $`1`$ fail in all 24 cases with $`m,b\ge1`$; $`\nu`$ without the first $`b`$ letters fails in all 6 cases with $`m\ge2`$, $`b\ge1`$ that were tried.
- `check_rule.py`: Theorem C from the definition of $`c_{nj}`$: all entries at the $`2m`$ places with $`2m+1`$ changes and $`e_i\le d+1`$, for $`m=1`$, $`b\le4`$ and $`m=2`$, $`b\le2`$: the weights, the bijection and the statistic, no exception. Control: $`p^b`$ in place of $`p^{b+m}`$ fails.
- `check_known.py`: the agreements with known formulas in Sections 5, 7.4 and 10: $`\mathcal DH_n=t^{-n/2}H_n`$ for $`n\le7`$ and the variables of the $`P^c_n`$ for $`n\le5`$; the orthogonality of the $`Q_n`$ for $`n\le4`$; Lemma 7.4, $`R_n=h_n`$ and the moment formula of arXiv:0912.1279 for $`n,N\le9`$; the matrices in Section 10. No exception; the controls fail, for the moment formula from $`N=2`$ on.

Section 6 is not tested by a program. The final formula is, by `check_formula.py` and by the enumeration in Section 12 of [67].

## 10 Relation to known results

We searched on 2026-12-25, 05:55 and 06:07 to 06:12 JST, by web search, arXiv and DataCite. The sources of the papers marked (r) were read in the relevant part.

- *The operator $`V`$&#8203;* is the operator of Atakishiyev and Klimyk (r), see Section 5. What is proved here is that its inverse is the operator $`U_p`$, which is defined by the entries before the first good place.
- *Theorem B for $`b=0`$, second part,* is a theorem of Chebikin (r); see also Josuat-Vergès (r), arXiv:0907.1004, with another proof. The moments in Section 7.4 and Lemma 7.4 are special cases of the results on Al-Salam–Chihara polynomials in Josuat-Vergès (r), arXiv:0912.1279. Kasraoui, Stanton and Zeng (r) treat a similar family with other weights of the level steps. For $`b\gt0`$ we did not find the permutations $`\mathcal A_{b,m}`$ in the parts that we read.
- *Exclusion processes.* For $`u=1`$, with $`D=1+B`$ and $`E=1+A`$, we have $`DE-tED=(1-t)(D+E)`$, $`(1-t)X_{c\to c}=E+\theta_cD`$ and $`T_+T_-\varepsilon_n=t^n\varepsilon_n`$. These are the matrices for the exclusion process with two types of particles on a ring in Prolhac, Evans and Mallick (r). There the diagonal matrix stands at one place for each particle of the second type; here it is split into $`T_+`$ and $`T_-`$ at different places. In the queues of Martin (r), which explain the same matrices, a state is a number of customers, while our stacks are words in two letters. We do not know an equivalence of the models.
- We found neither the trace over stacks of Section 2 nor the operator $`U_p`$ of Section 4 in this form. The searches were short, so this says little.

## 11 Provenance

The statements, proofs and programs are by Claude. The text is made from four notes: a proof of Theorem A for $`u=1`$ (note 1), its extension to all $`u`$ (note 2), the case $`b=0`$ of Theorems B and C (note 3) and the general case (note 4). The reviews are by Codex. They are not blind reviews: the reviewer had the proofs.

| Report | Subject | Verdict | Here |
|---|---|---|---|
| [ANS-651](../../reviews/ANS-651-codex-note40.md) | note 1, first version | the theorem and its six lemmas proved; three points of wording and precision | Sections 2 to 6 for $`u=1`$ |
| [ANS-657](../../reviews/ANS-657-codex-signed-words-5.md) | note 1, second version; notes 2, 3 and 4 | the three changes adequate; all statements of the notes that were in the request proved; no correction needed; one word in a heading | Sections 2 to 8 |
| [ANS-659](../../reviews/ANS-659-codex-traceproof-paper.md) | this text: the statements of Section 1, Sections 2 to 4 and 6, Lemma 5.1, Section 7, Section 8, and the comparisons with known results in Sections 5 and 7.4 | all proved, the comparisons and attributions correct; no correction needed; three proposals of wording | Sections 1 to 8 |

The three points of ANS-651 are: the polynomials $`P^c_n`$ are not eigenvectors of one operator on one space; an argument on infinite sums in a remark that is not used here; and the spaces of the projections in Section 6 (d). They are corrected. ANS-657 points out that Theorem C needs only Lemma 3.1 (ii) and the count at a single place.

The proposals of ANS-659 are followed: in the proof of Lemma 7.3 a valley is compared only with its neighbours at the places $`b+1,\dots,d`$; Theorem C names the letters whose ranks are meant; and the factor $`2^d`$ in Section 7.4 is written as an equation. Following two remarks of the report, Lemma 9.4 of Chebikin is mentioned, and the abstract and Section 8 say that Theorem C is about the entries before the first good place. After the report the title, the status, the abstract, these places, the references to AMR-2026-067 and this section were changed. The other statements and proofs are unchanged.

**Independent computations of the reviewer.** According to the reports, separately written programs gave no exception for the formula at $`u=1`$ for 8,584 start words and 114 final words (ANS-651), and for Theorem A with $`u`$ for 33,280 start words of the lengths $`2`$ to $`7`$ and all 240 final words (ANS-657) and again, with another program, for 8,796 start words and all 240 final words (ANS-659), with small $`J_\pm`$. There was also no exception for Lemma 4.1 for $`n\le5`$, for the Motzkin paths in 54 cases and for the permutations in 25 cases (ANS-657), nor for Theorem C in 13 cases with 145 entries (ANS-659).

**What has not been reviewed:** the changes after ANS-659 that are listed above; the programs in their present form and Section 9, whose computations the reviewer did not run again (the programs are made from those of the notes, except `check_formula.py`, `check_cut.py`, `check_rule.py` and `check_known.py`, which were written for this text or changed substantially); the third and fourth points of Section 10 and the record of the searches. Section 6 is tested by no program; the reviewer checked it by reading the proof.

## References

- AMR-2026-067, *Cyclic words of odd integers under a sign-driven rule: stopping time and numbers of start words*, version 3 (2026), [paper](../signed-cyclic-words/paper.md).
- M. N. Atakishiyev, A. U. Klimyk, *On factorization of q-difference equation for continuous q-Hermite polynomials*, arXiv:math/0602375.
- D. Chebikin, *Variations on descents and inversions in permutations*, Electron. J. Combin. 15 (2008), R132, arXiv:0804.1935.
- M. Josuat-Vergès, *A q-enumeration of alternating permutations*, arXiv:0907.1004.
- M. Josuat-Vergès, *Combinatorics of the three-parameter PASEP partition function*, arXiv:0912.1279.
- A. Kasraoui, D. Stanton, J. Zeng, *The combinatorics of Al-Salam–Chihara q-Laguerre polynomials*, arXiv:0810.3232.
- J. B. Martin, *Stationary distributions of the multi-type ASEP*, arXiv:1810.10650.
- S. Prolhac, M. R. Evans, K. Mallick, *Matrix product solution of the multispecies partially asymmetric exclusion process*, arXiv:0812.3293.
- J.-P. Serre, *Endomorphismes complètement continus des espaces de Banach p-adiques*, Publ. Math. IHÉS 12 (1962), 69–85.
