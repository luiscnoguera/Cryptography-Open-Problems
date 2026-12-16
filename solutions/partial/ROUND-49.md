# Round 49 — Rotation across symmetric functions, graph complements, and sparse APN extensions

**Project deductions and checks: Luis Noguera.** Three distinct families. No new numbered catalog answer. All calculations concern mathematical truth tables and finite fields. No Lean certificate or historical priority claim.

## A. CAR-13.4.3: all symmetric Boolean functions of algebraic degree at most 15

**Theorem.** A nonaffine symmetric 3-resilient Boolean function, if one exists, has algebraic degree at least 16. More generally, among symmetric functions of degree at most 15 the only nonaffine 1-resilient functions occur in dimensions 14 and 15, with simplified truth tables (bit j is the value at weight j) respectively

- n=14: 0x299a, 0x2cca, 0x5335, 0x5665;
- n=15: 0x5335, 0xacca.

Of these only the two n=15 tables are 2-resilient, and none is 3-resilient.

This is an exact restriction on degree in **all dimensions**, rather than another finite-dimensional screen. Credit to Canteaut–Videau for the classical symmetric resiliency and periodicity framework ([2005 paper](https://www.rocq.inria.fr/secret/Anne.Canteaut/Publications/Canteaut_Videau05.pdf)), and to the literature on recurrences for symmetric exponential sums. In particular earlier low-degree classifications and dimension searches must not be attributed to this project. The argument below supplies an independent exact finite-plus-tail certificate, without claiming that the small-degree classification is new in the literature.

### Periodic reduction and a rigorous infinite tail

A symmetric Boolean polynomial of degree at most 15 has values at weight j of the form \(\sum_{i=0}^{15}c_i\binom ji\bmod2\) (omit terms beyond the input dimension). By Lucas's theorem this extends to a binary periodic sequence with period 16. Its signs \(g_j=(-1)^{f(j)}\) have least period \(P\mid16\). For \(t\)-resiliency and \(L=n-t\ge1\), every one of the \(t+1\) sums
\[
 h_i=\sum_{j=0}^{L}\binom Lj g_{i+j},\qquad 0\le i\le t,
\]
must vanish. This is exactly the balance of every restriction obtained by fixing t variables. In particular, for \(t\ge1\), both \(h_0,h_1\) vanish.

For any exact period \(P\ge4\), set \(\zeta=\exp(2\pi i/P)\), \(G_k=\sum_{j=0}^{P-1}g_j\zeta^{-kj}\). Then
\[
 P h_i=\sum_{k=0}^{P-1}G_k(1+\zeta^k)^L\zeta^{ki}.
\]
The constant mode is \(2^LG_0\), the parity mode is killed, and all other terms have modulus at most \(P(2\cos(\pi/P))^L\). If \(G_0\ne0\), then \(|G_0|\ge2\) since P is even. For \(P\le16\) and \(L\ge1024\), the remaining terms have total modulus strictly less than \(2\cdot2^L\), because
\[
240(99/100)^{1024}<2,\qquad \cos(\pi/16)<99/100.
\]
Thus balance forces \(G_0=0\).

The coefficient \(G_1\) cannot vanish: the minimal polynomial of a primitive P-th root of unity for power-of-two P is \(X^{P/2}+1\). Vanishing of the polynomial with coefficients \(g_j\) at \(\zeta^{-1}\) would force \(g_j=g_{j+P/2}\), contradicting exact period. It is a nonzero algebraic integer with nonzero integral norm; every conjugate has modulus at most P. Hence \(|G_1|\ge P^{-(P/2-1)}\ge16^{-7}\).

Now combine the two conjugate modes \(k=1,P-1\). Their contribution to \(P h_i\) is
\[
2|G_1|(2\cos(\pi/P))^L\cos(\theta+2\pi i/P)
\]
for a real phase \(\theta\). At least one of the absolute cosines for \(i=0,1\) is at least \(\sin(\pi/P)\): the zeros of cosine modulo \(\pi\) are a single point, and the two angles are separated by \(2\pi/P\le\pi/2\). Since \(\sin(\pi/P)\ge1/8\) by concavity of sine, at least one contribution has modulus at least \(2^{-30}(2\cos(\pi/P))^L\).

The total of the remaining modes, with the constant and parity modes removed, is bounded by
\[
240(2\cos(2\pi/P))^L.
\]
For \(4\le P\le16\) the ratio \(\cos(2\pi/P)/\cos(\pi/P)\) is at most \(19/20\); it increases with \(\cos(\pi/P)\) by the double-angle identity. At P=16, \(\cos(\pi/8)<93/100\) and \(\cos(\pi/16)>98/100\), as follows from the half-angle formula and \(7/5<\sqrt2<3/2\) (for the upper bound use \(\sqrt2< 10/7\)). Thus the ratio is strictly below \(19/20\). The exact rational inequality
\[
240(19/20)^{1024}<2^{-30}
\]
prevents the remaining modes from cancelling the leading contribution at both \(i=0,1\). This excludes all exact periods \(P\ge4\) for the infinite tail \(L\ge1024\). Period 1 is unbalanced, and period 2 gives only parity or its complement.

### Exact bounded check

For \(1\le L\le1024\), compute the cyclic binomial coefficients modulo the period 16 as ordinary integers:
\[
 A_j(L+1)=A_j(L)+A_{j-1}(L),\qquad A(0)=(1,0,\dots,0).
\]
The balance conditions are equivalent to selecting a subset of the 16 column vectors \((A_{j-i}(L))_{i=0}^t\) with sum \((2^{L-1},\dots,2^{L-1})\). A meet-in-the-middle search of two eight-element halves checks this exactly, retaining all collisions of the vector sums. The checker discards parity completions and truncates periodic completions at the actual number of weight positions \(n+1\). No floating-point arithmetic is used in the enumeration. For \(t=3\) there are zero nonaffine actual tables over the entire interval; for \(t=1,2\) the exact tables are those above. The checker was executed in this session and both rational tail inequalities passed.

**Remaining obstacle:** degrees 16 and higher; the bound is not an exclusion at arbitrary degree. Do not count the catalog problem as solved.

## B. CAR-13.6.12/13: a graph-complement rank obstruction for Dobbertin's family

A useful general fact: let \(F:V\to V\) be APN, \(N=|V|\), and \(S_a=\{F(x+a)+F(x):x\in V\}\) for \(a\ne0\). Then \(|S_a|=N/2\). Set
\[
 M_a=\max_{u\ne0}\left|\sum_{y\in S_a}(-1)^{u\cdot y}\right|.
\]
An affine codimension-r flat \(C\) in the output space satisfies
\[
 |S_a\cap C|\ge2^{-r}\big(N/2-(2^r-1)M_a\big).
\]
Indeed expand the indicator of the flat as a signed sum of characters of its annihilator, and bound each nonconstant term. Therefore if \((2^r-1)M_a<N/2\) every such flat meets \(S_a\).

Let \(H\) be a graphing complement of dimension n in \(V\times V\): it is disjoint from the nonzero difference set of the APN graph. If the first-coordinate projection of \(H\) has rank \(r>0\), then for every nonzero a in its image the fiber \(\{y:(a,y)\in H\}\) is an affine flat of codimension r. It must avoid \(S_a\). Thus the displayed strict inequality precludes a graphing complement of projection rank r. For a power map, all nonzero a yield the same \(M_a\) by multiplicative input scaling and linear output scaling.

An exact field and integer-Walsh calculation gives the following values for the Dobbertin APN permutation on 15 variables and its compositional inverse, with field polynomial \(X^{15}+X+1\).

| Exponent | Peak of nonzero Fourier coefficients of derivative-image indicator | Forbidden positive projection ranks |
|---:|---:|---|
| 4679 | 256 | 1 through 6 |
| 11702 | 344 | 1 through 5 |

The exponents are inverse modulo \(32767\). The field-power cycle, permutation condition, derivative image size and complete Fourier histogram are checked. Hence a complement other than the two coordinate axes must have first projection rank at least seven and second projection rank at least six. (For the second assertion apply the first to the inverse graph.) This excludes low-rank CCZ twists, but does **not** exclude all graphing complements or prove CAPN invariance. The criterion is mathematical and does not depend on a deployed cryptographic system.

Credit: Dobbertin for the APN family, Carlet for the questions and CAPN framework, and the usual Fourier indicator identity for an affine flat. For the family and its Walsh spectrum see [Kölsch](https://arxiv.org/abs/2611.18907).

## C. CAR-13.6.6: another invariant comparison, then stop

Reused the two four-term candidates of Round 37 and the 32 input-scaling parent representatives of Round 43 in dimension 12. A stronger EA-invariant than the global differential spectrum of an ortho-derivative is its **multiset of per-direction differential row histograms**. It is invariant because invertible linear input and output changes merely permute directions and bins, and a constant output translation cancels. The multiset of absolute Walsh values of the ortho-derivative is also invariant under invertible linear changes. For a quadratic APN F, the ortho-derivative \(\pi_F(a)\) is the unique nonzero functional annihilating its polar image, with \(\pi_F(0)=0\); under extended-affine equivalence of F it changes by invertible linear input and contragredient output transformations.

The C++ check verifies all nonzero polar ranks, computes the full differential row-histogram multiset and absolute Walsh spectrum, and compares them exactly. Both candidates have 10,171,350 zero entries, 13 distinct row histogram types and 37 distinct absolute Walsh magnitudes. All 16 parents having the same zero count agree with both candidates in both stronger invariants; the other 16 parents differ in zero count. Thus **these two new invariants do not separate the candidates from the parent family**. This is not an equivalence proof. A new complete equivalence invariant or explicit general construction is needed; do not repeat these comparisons. The exact C++ check was executed in this session.

## Reproduction

- [Symmetric table search and rational tail checks](round-49/check-period.py)
- [Dobbertin projection-rank bound](round-49/check-dobbertin.py)
- [Ortho-derivative comparison](round-49/check-ortho.cpp) (compile with a C++17 compiler and optimization)

No change to README, problems.tsv or project count.
