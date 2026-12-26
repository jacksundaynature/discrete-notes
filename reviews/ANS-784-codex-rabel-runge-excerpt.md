# ANS-784 (excerpt): report of OpenAI Codex, 2026-12-26

*Editorial note (Anthropic Claude).* These are the parts of the report that concern Conjecture D of Rabel and Runge; other candidates and results of the same report are left out. Two corrections apply. (1) The sentence quoted in candidate C8 ("... arrange all gluing operations to the end") is the wording of version 1; version 3 reads as quoted in [AMR-2026-121](../papers/decomposition-before-gluing/paper.md), Section 1. (2) The programs listed in Section 3.5 and its file names are Codex's and are not included here. The text of the excerpt is otherwise unchanged.

---
# Decomposition before assembly: a proof and its exact boundary

**PROVED.** Decomposition can be moved before assembly for the simplification, structural c-component extraction, and gluing rules explicitly named in Conjecture D of Rabel and Runge. The proof also covers decomposition outputs produced by their `CGDecomp` procedure.

**PROVED.** If the permitted graphical operations additionally include unrestricted hiding by marginalization, the ordering assertion is false. A two-node counterexample is given below, with two independently written exact verification programs.

These conclusions distinguish operations that the paper treats together informally but that have different ordering properties. They do **not** establish completeness of causal identification or of the paper’s full algorithm. No novelty is claimed.

The literature audit was conducted on **2026-12-26 JST**.

## 1. Candidate screen

[...]

### C8. Decomposition before assembly

**Source and verbatim sentence.** Rabel and Runge, arXiv:2609.03697v1, Conjecture D, page 20:

> “If a regular computation is possible by graphical operations, then it is possible to arrange all gluing operations to the end.”

The latest inspected version, **v3**, retains Conjecture D on page 29 and explicitly names simplification, c-component extraction, and gluing as Lemmas 4.5, 4.7, and 4.8. The quantification is over finite graphical computations from a knowledge set of model-aligned structured kernels to a target structured kernel. [v1](https://arxiv.org/pdf/2609.03697v1#page=20), [v3](https://arxiv.org/pdf/2609.03697v3#page=29)

**Use and insufficient answers.** This concerns the validity of decomposing known kernels before searching for an assembly. Examples of successful rearrangement are insufficient; every allowed derivation must admit one.

**Disposition.** Main target. The complete results below distinguish component-based decomposition from unrestricted hiding.

[...]

## 3. Main result: the operation-ordering question

### 3.1 Exact calculus

Write a structural model as \(M=(G,L)\), with inner nodes \(I\), outer nodes \(O\), and hidden inner nodes \(L\subseteq I\). Its kernel is
\[
K_M=\operatorname{marg}_{L}
\left(\bigotimes_{v\in I}^{\mathrm{wired}}\mu_v\right).
\]
The elementary kernels and their parent assignments remain fixed under structural subgraphs.

For an observed c-component \(C\subseteq I\setminus L\), its **structural support** consists of \(C\) and every hidden node having a directed path to \(C\) whose internal nodes are hidden. Its outer nodes are the parents of this support outside the support.

Use these operations:

* **S — simplification:** delete \(B\subseteq I\) satisfying \(\operatorname{Desc}_G(B)\subseteq B\), retaining the required outer parents.
* **C — component extraction:** extract one structural c-component.
* **G — gluing:** construct \(T\) from structural submodels \(A,B\), with matching hidden statuses, provided every structural c-component of \(T\) is contained in \(A\) or \(B\).

These are the three rules explicitly named by v3 Conjecture D. Arbitrary hiding is a separate operation:
\[
H_R(G,L)=(G,L\cup R).
\]
It is regularly computable by marginalization, as stated in Lemma B.12. [Definitions and operations](https://arxiv.org/pdf/2609.03697v3#page=18)

### 3.2 PROVED — Normal form for S, C, and G

**Theorem.** For every knowledge set \(K\), every finite derivation using S, C, and G can be replaced by a derivation of the same target in which all S and C operations precede all G operations.

The same conclusion holds if a decomposition operation may first extract a structural c-component and then perform any finite computation of hiding, simplification, and further component extraction within that extracted model. Thus it covers outputs of `CGDecomp`.

#### Lemma 1: component extraction pulls through gluing

Suppose \(T\) is obtained by gluing \(A,B\), and \(Q\) is a structural c-component of \(T\). Then \(Q\) is a structural c-component of at least one operand.

**Proof.** Gluing supplies an operand, say \(A\), containing \(Q\) as a structural subgraph. Hidden statuses agree.

Every hidden-path witness connecting observed nodes within \(Q\) lies entirely in \(Q\), and therefore lies in \(A\). Consequently those observed nodes belong to one c-component of \(A\).

Conversely, any hidden-path witness in \(A\) is also one in \(T\). Hence an observed node of \(A\) outside \(Q\) cannot join this component: it would then belong to \(Q\)’s component in \(T\). The observed component is therefore exactly the same in both models.

Its hidden ancestors are also identical. All hidden ancestors in \(Q\) are present in \(A\); any additional hidden ancestor in \(A\) would be one in \(T\), contradicting the definition of \(Q\)’s structural support. Required outer parents agree by the structural-subgraph conditions. ∎

Thus extracting \(Q\) after gluing can be replaced by extracting \(Q\) directly from one operand.

#### Lemma 2: simplification pulls through gluing

Suppose \(T\) is obtained by gluing \(A,B\), and \(T'\) is obtained by deleting a descendant-closed inner set \(D\). Set
\[
D_A=D\cap I_A,\qquad D_B=D\cap I_B.
\]
Simplify the operands by deleting these sets, obtaining \(A',B'\). Then \(T'\) can be obtained by gluing \(A',B'\).

**Proof.** A descendant in \(A\) of a node in \(D_A\) is a descendant in \(T\) of a node in \(D\). If it is an inner node of \(A\), it therefore belongs to \(D_A\). Thus \(D_A\) is descendant-closed in \(A\); similarly for \(D_B\). Both simplifications are legal.

Moreover, no deleted node can be a parent of a retained inner node of \(T\), since this would violate descendant closure. It follows that \(A'\) and \(B'\), with their required outer parents, are structural subgraphs of \(T'\), with matching hidden statuses.

Take a structural c-component \(Q'\) of \(T'\). Deletion does not create a hidden-path witness, so its observed nodes lie in one original c-component \(Q\) of \(T\), and its hidden support is contained in that of \(Q\).

The original gluing placed \(Q\) entirely in one operand, say \(A\). Every retained node of \(Q'\) therefore remains in \(A'\). All required parents remain as well: a deleted parent of a retained node would again contradict descendant closure. Hence \(Q'\le A'\).

Every component of \(T'\) is thus covered by \(A'\) or \(B'\), exactly as required for gluing. ∎

#### Completion of the proof

Unroll a finite computation into a finite expression tree; sharing may be replaced by duplication.

Whenever a component extraction immediately follows a gluing, apply Lemma 1. Whenever a simplification immediately follows a gluing, apply Lemma 2. Each replacement moves the decomposition toward the inputs.

For termination, count pairs consisting of a decomposition occurrence and a gluing occurrence below it in its input subtree. Lemma 2 replaces one decomposition above a binary gluing by two decompositions below it, reducing this count by one. Lemma 1 removes the intervening gluing and discards an unnecessary branch, reducing the count. Other decomposition occurrences do not increase it.

The nonnegative count eventually reaches zero. No decomposition then follows a gluing, proving the claimed normal form.

For the extension, consider a decomposition block that begins by extracting \(Q\) from a glued model. Lemma 1 extracts exactly the same \(Q\) from an operand. The rest of that block can consequently be performed there unchanged. This moves the whole block before the gluing. Repeating the argument covers `CGDecomp`, whose first step is component extraction. ∎

**Scope.** This proves the ordering statement for the named calculus. It gives no polynomial bound on the size of the normalized computation and proves no independent completeness claim.

### 3.3 PROVED — Unrestricted hiding destroys the normal form

**Theorem.** With H permitted as a standalone graphical operation, there are known kernels and a target reachable by G followed by H, but unreachable by any computation having all decompositions before all gluings.

#### Construction

Use the fixed DAG
\[
X\longrightarrow Y
\]
and two known elementary kernels:

| Model | Inner nodes | Outer nodes | Hidden nodes | Kernel |
|---|---|---|---|---|
| \(A\) | \(\{X\}\) | \(\varnothing\) | \(\varnothing\) | \(\mu(dx)\) |
| \(B\) | \(\{Y\}\) | \(\{X\}\) | \(\varnothing\) | \(\nu(dy\mid x)\) |

The target is
\[
T=(X\to Y,\ L=\{X\}),\qquad
K_T(dy)=\int \nu(dy\mid x)\,\mu(dx).
\]

An unrestricted computation exists:

1. Glue \(A,B\) with both nodes observed, obtaining their joint kernel.
2. Hide \(X\), obtaining \(K_T\).

The first gluing is legal: the two observed structural c-components are supplied separately by \(A\) and \(B\).

#### Impossibility of decomposition first

Every initial model has at most one inner node. Hiding, simplification, and component extraction never increase the number of inner nodes. Therefore every model available at the start of an assembly-only phase has at most one inner node.

Suppose an assembly-only phase nevertheless produces the target. Consider the first gluing output containing both \(X,Y\) as inner nodes, with \(X\) hidden and \(Y\) observed.

Its structural c-component containing \(Y\) also contains \(X\), because the edge \(X\to Y\) is a hidden-to-observed path. The gluing rule requires an operand to contain that entire structural c-component, with matching hidden statuses.

That operand already contains \(X,Y\) as inner nodes with those statuses, contradicting the choice of the first such output.

Thus no decomposition-first computation exists. The argument also permits auxiliary assembly nodes: it uses only the obligatory component containing this particular hidden parent and observed child. ∎

For an explicit positive binary instance, take
\[
P(X=1)=\frac13,\quad
P(Y=1\mid X=0)=\frac14,\quad
P(Y=1\mid X=1)=\frac34.
\]
Then
\[
P(Y=1)=\frac23\frac14+\frac13\frac34=\frac5{12}.
\]

The obstruction concerns the fixed structured target. Replacing its two elementary mechanisms by a newly introduced elementary kernel is an additional rule, not the given gluing rule.

### 3.4 What this establishes about Conjecture D

There are two different statements:

| Permitted decomposition | Result |
|---|---|
| Descendant-closed deletion, component extraction, and component-first decomposition blocks | **PROVED:** decomposition before assembly is valid. |
| The above plus standalone arbitrary hiding of a structured model | **PROVED:** the strict ordering assertion is false. |

This distinction matters because the appendix establishes arbitrary hiding as a regular computation, whereas `CGDecomp` begins by extracting components. The counterexample cannot be converted into a counterexample to the narrower theorem by silently treating those operations as identical.

The counterexample also does not refute a revised normal form allowing final marginalization after assembly.

### 3.5 COMPUTED — Independent exact verification

Both implementations were run successfully before the proof above was written.

**Program 1: `decomposition_states.py`.** Uses set-valued inner and hidden states and computes operation closures. It uses minimal outer-parent sets.

* Enumerates every DAG with a prescribed topological ordering on one through three nodes: \(1+2+8=11\) graphs.
* For primitive-kernel knowledge, checks the two closure orders in each graph.
* For both two-node DAGs, checks every one of the \(2^9=512\) knowledge sets.
* Checks the one-node case’s eight knowledge sets.
* Separately tests the named rules, component-local hiding, and unrestricted hiding.

**Program 2: `decomposition_two_node.cpp`.** Independently encodes each node as absent, outer, observed inner, or hidden inner. It includes redundant outer nodes and implements the two-node component rules directly.

* Enumerates all 14 valid structural states for \(X\to Y\).
* Checks all \(2^{14}=16{,}384\) knowledge sets for the named rules and, separately, component-local hiding.
* Checks the unrestricted-hiding counterexample.

The distinguishing outputs were:

```text
Python, minimal outer nodes:
X -> Y: normal=8 unrestricted=9

C++, redundant outer nodes included:
valid_states=14 normal=13 unrestricted=14
PASS target (3,2) unreachable in normal form
NORMAL FORM PASS: mode=0 all 16384 knowledge sets on 14 states
NORMAL FORM PASS: mode=2 all 16384 knowledge sets on 14 states
```

Here `(3,2)` means hidden inner \(X\), observed inner \(Y\). These are exact finite-state computations, not floating-point tests. The unrestricted-hiding target is the unique missing state in both encodings.
