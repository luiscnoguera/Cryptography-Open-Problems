# Round 29: How many points must change to lower the degree?

**Deductions by Luis Noguera.** This continues the one-exchange construction in [Round 28](ROUND-28.md) for [Carlet §13.7.9](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=520). It gives an exact Hamming-distance theorem in every dimension and proves a barrier to increasing resilience by small repairs. It is not a determination of the unrestricted immunity–resilience trade-off.

Let \(K=\mathbb F_{2^n}\), \(n\ge3\), let \(\alpha\) be primitive, and let \(S=\{\alpha^j:0\le j<2^{n-1}\}\). Denote its indicator by \(f\) and write \(\mathrm{RM}(r,n)\) for the Boolean functions of degree at most \(r\). Then
\[
\boxed{d_H(f,\mathrm{RM}(n-2,n))=2,\qquad
d_H(f,\mathrm{RM}(n-3,n))=2\lceil n/2\rceil.}
\]
The same equalities hold for every translated interval of exponents with the same length, and after any multiplicative power permutation of the input. The target functions in the displayed minima need not be balanced or have large immunity.

## 1. Moment obstruction for arbitrary order

Fix \(1\le t\le n-2\) and write \(d=\lfloor t/2\rfloor\). Let \(E\) consist of the positive exponents of binary weight at most \(d\). When \(t\) is odd also include the exponents of weight \(d+1\) containing a fixed bit. Its size is
\[
r_t=\sum_{j=1}^{\lfloor t/2\rfloor}\binom nj
 +\mathbf1_{t\ {\rm odd}}\binom{n-1}{\lfloor t/2\rfloor}.
\]
Every \(e+e'\), \(e,e'\in E\), has binary weight at most \(t\). The only nontrivial case is two exponents of weight \(d+1\), where their shared bit forces at least one carry and reduces the weight by at least one. Thus \(0<e+e'<2(2^n-1)\) is not divisible by \(2^n-1\): that interval contains just one positive multiple, which has binary weight \(n>t\).

For an exponent \(k\) not divisible by \(2^n-1\), set \(\beta=\alpha^{2^{n-1}}\). Because \(\beta^2=\alpha\), the power sum over the seed is
\[
S_k=\sum_{x\in S}x^k
=\frac{1+\beta^k}{1+\alpha^k}=\frac1{1+\beta^k}.
\]
Consequently \(C=(S_{e+e'})_{e,e'\in E}\) has rank \(r_t\) over \(K\). Here is a short proof of this Cauchy-matrix fact: set \(b_e=\beta^e\). The \(b_e\) are distinct, nonzero, and no \(b_e b_{e'}\) is one. A linear relation between the columns means the rational function \(\sum_e c_e/(1+b_e Z)\) vanishes at all \(r_t\) points \(b_{e'}\). Its common numerator has degree at most \(r_t-1\), so is zero identically. Evaluate that numerator at \(b_e^{-1}\) to see that every \(c_e=0\).

Now let \(g\) have degree at most \(n-t-1\) and write \(\Delta=\{x:f(x)\ne g(x)\}\). For each \(k=e+e'\) in the matrix, \(x^k\), as a field-valued Boolean polynomial, has degree at most \(t\) by the binomial weight bound and linearity of Frobenius. Thus \(\sum_{x\in K}g(x)x^k=0\): summing each squarefree monomial of degree below \(n\) gives zero in characteristic two. Hence
\[
C=\sum_{x\in\Delta}(x^e)_{e\in E}(x^{e'})_{e'\in E}^{\mathsf T}.
\]
Each changed point contributes rank at most one. Also both functions have even weight, so the number of changes is even. This proves
\[
\boxed{d_H(f,\mathrm{RM}(n-t-1,n))\ge 2\lceil r_t/2\rceil.}
\]
By Siegenthaler's degree bound this also applies to \(t\)-resilient functions for \(t\le n-2\), in every input affine coordinate system, since degree is invariant under affine changes of the input. For \(t=2\) it rules out repairing the seed by one exchange, without enumerating exchanges. For \(t=5\) and \(n=13\) the lower bound is **158 changed points**, or at least 79 exchanges if balancedness is preserved. It does not rule out a construction far from the seed.

## 2. Sharpness for the first two degree drops

Write \(x\) in any fixed binary basis as a column vector. The first moment of the seed is the nonzero vector representing \(1/(1+\beta)\). Change any two points whose difference is this vector. Their changes cancel the first moment, and the even number of changes preserves weight parity. These are exactly the conditions for degree at most \(n-2\), by the monomial description of the dual Reed–Muller code, or by expanding each top-degree ANF coefficient as a sum over a coordinate subspace. The lower bound with \(t=1\) is 2. One can choose an actual exchange: invariance of \(S\) under translation by its nonzero first moment would partition it into \(|S|/2\) pairs of that difference, whose sum is zero because \(|S|/2\) is even.

For the second drop let \(M=\sum_{x\in S}x x^{\mathsf T}\) in binary coordinates. It is invertible: the field matrix from §1 with \(E=\{1,2,\ldots,2^{n-1}\}\) (successive powers of two) is obtained from \(M\) by congruence with the Moore matrix of the chosen binary basis. The Moore matrix is invertible because a nonzero linearized polynomial of degree at most \(2^{n-1}\) cannot vanish on a binary basis and hence on all \(2^n\) points. Moreover \(M\) is nonalternating, as its diagonal is the nonzero first-moment vector.

An invertible nonalternating symmetric matrix over \(\mathbb F_2\) has an orthonormal basis for its bilinear form. Inductively split off vectors of self-pairing 1. If the remaining space becomes alternating, split off a hyperbolic pair \(v,w\) and combine it with an existing norm-one vector \(u\). The vectors \(u+v,u+w,u+v+w\) are orthonormal and span the same space. Continue through the alternating complement. For the resulting basis \(u_i\), set \(x_i=M u_i\); then \(\sum_{i=1}^n x_i x_i^{\mathsf T}=M\). The \(x_i\) are independent and nonzero. Change all \(n\) points \(x_i\), and also zero if \(n\) is odd. The new function has even weight and zero moment matrix, which cancels every moment of degrees one and two. By binary Reed–Muller duality, its degree is at most \(n-3\). This attains the lower bound for \(t=2\).

Multiplying the interval by a nonzero scalar rescales each row and column of the field moment matrix and is also a binary linear input change. A power permutation takes a half interval to a half interval for another primitive generator. The theorem therefore applies in both cases.

[Exact checks](round-29/check-degree-distance.js) construct the repairs in 13 field presentations between dimensions 3 and 17 and recompute the resulting algebraic degree by a Möbius transform. The equalities themselves follow from the written proof, not the finite checks.

### Counting every closest repair for the second drop

Put \(s=2\lceil n/2\rceil=2m\). The number of nearest words in \(\mathrm{RM}(n-3,n)\) is exactly
\[
\boxed{\frac{2^{2m-1+(m-1)^2}}{(2m)!}\prod_{i=1}^{m-1}(2^{2i}-1).}
\]
For even \(n\), order the \(s=n\) changed points as the columns of \(X\). The moment condition is \(XX^{\mathsf T}=M\), so \(X\) is invertible. Fix one solution \(X_0\) from the construction; every other solution is \(X_0Q\) with \(QQ^{\mathsf T}=I_s\). Conversely all these matrices give valid repairs.

For odd \(n\), put the vectors \((1,x)\) of the \(s=n+1\) changed points into the columns of \(X\) instead. The new Gram equation is \(XX^{\mathsf T}=\sum_{x\in S}(1,x)(1,x)^{\mathsf T}\). The attaining repair from the previous section is zero together with an ordinary basis, hence its matrix \(X_0\) is invertible, and all other solutions are again \(X_0Q\). Conversely \(Q\) fixes the all-ones vector, since for the standard binary dot product \(v^{\mathsf T}v=\mathbf{1}^{\mathsf T}v\); hence \(X_0Q\) has top row all one and describes a valid ordered set of distinct points. In both parities, passing from ordered columns to a set divides the count by \(s!\).

To count \(O(2m,2)\), choose the first norm-one vector in \(2^{2m-1}\) ways. Its orthogonal complement is nonalternating: the characteristic vector of the standard form is the all-ones vector of norm zero, so it cannot be that chosen vector. The complement has odd dimension \(2m-1\). Its orthogonal group fixes its norm-one characteristic vector, with orthogonal complement an alternating nondegenerate space of dimension \(2m-2\). Hence its order is \(|\mathrm{Sp}(2m-2,2)|=2^{(m-1)^2}\prod_{i=1}^{m-1}(2^{2i}-1)\), by counting symplectic bases. This proves the formula. Direct enumeration of the corresponding Reed–Muller codes for \(n=3,4,5\) gave \(2,2,32\) closest words, respectively, in agreement. The count does not impose balancedness, resilience, or immunity.

## 3. A closest repair that also retains optimal immunity

In dimension 13, use \(X^{13}+X^4+X^3+X+1\) and the same encoding as [Round 28](ROUND-28.md). An exact minimum-cost repair of size 14 is
\[
\{3872,1909,7631,1795,4226,7971,7037,4284,3065,5987,5721,11,7217,4902\}.
\]
This repair is balanced, has degree 10, and has optimal algebraic immunity 7: I computed both binary degree-six evaluation ranks directly, obtaining \(4096,4096\). The target degree is necessary for 2-resiliency, not sufficient. In fact the Walsh analysis below checks whether these necessary conditions leave room for 2-resiliency at this distance from the original seed.

In dimension 15 a minimum repair of size 16 is
\[
\{30293,22768,31916,16643,24147,9752,11765,23719,12415,7777,10488,13659,7178,32357,19393,32512\}.
\]
The repaired function is balanced, has degree 12, and has optimal immunity 8. The [finite-field verifier](round-29/check-optimal-immunity-repairs.js) checks both the 13- and 15-variable examples by batch row replacement. Specifically, express the new evaluation rows as combinations of the original Vandermonde rows as in Round 28. Replacing \(j\) rows preserves rank iff the \(j\times j\) minor of these row coefficients in the removed positions is nonsingular. This reduces the immunity verification to binary matrices of sizes 7 and 8 once the coefficients have been recovered.

## 4. Why those distances still do not reach 2-resiliency

If a table \(g\) is at Hamming distance at most \(H\) from \(f\), then \(|W_f(u)-W_g(u)|\le2H\) for every mask \(u\). If some invertible affine change of input coordinates makes \(g\) 2-resilient, there is a basis \(b_1,\ldots,b_n\) in the original coordinates such that \(W_g(b_i)=W_g(b_i+b_j)=0\) for \(i\ne j\); translations of the input change only signs. So form a graph on nonzero masks \(u\) with \(|W_f(u)|\le2H\), joining \(u\) and \(v\) when \(|W_f(u+v)|\le2H\). An independent-in-the-linear-algebra-sense clique of \(n\) vertices is necessary.

[The exact verifier](round-29/check-resilience-distance.js) excludes such a clique for the specific 13-variable field seed with \(H=14\) and the 15-variable field seed with \(H=32\). It computes Walsh coefficients as integers. At each branch, a greedy proper colouring gives an upper bound on the size of a clique in the current induced graph; it tries every remaining eligible next vertex, retaining only linearly independent extensions. The search limits were not reached (85,587 and 2,986 calls respectively). Since both the seed and any resilient target are balanced, their distance is even. Thus reaching 2-resiliency even after a change of input coordinates requires **at least 16 changes at 13 variables and at least 34 at 15 variables for these particular seeds**. These bounds do not exclude 2-resilient functions of optimal immunity in these dimensions if constructed farther away or from another seed.

## Attribution

I credit Carlet and Feng for the half-interval construction, Siegenthaler for the degree restriction on resilient functions, and [Méaux, *Extended Resilience and Walsh-Support Constructions*](https://orbilu.uni.lu/handle/10993/68891) for related work on local Walsh-support modifications. The argument here uses a full-rank finite-field moment matrix to certify a minimum number of modifications, with an attaining construction for the first two degree drops. I make no claim of priority.
