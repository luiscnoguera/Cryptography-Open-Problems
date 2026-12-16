# Round 17: Symmetric resiliency and cubic second derivatives

**Author: Luis Noguera.** Neither result below closes the general question. No status or counter changes.

## CAR-13.4.3: Small changes to parity cannot give a new 3-resilient function

Let \(f\) be symmetric and let \(S\subseteq\{0,\ldots,n\}\) be the weights at which it differs from parity. Assume \(n\ge5\). The Walsh conditions through order three are equivalent to
\[
\sum_{k\in S}(-1)^k\binom nk k^j=0,\qquad 0\le j\le3.
\]
Indeed, the Walsh coefficient at a mask of order \(j\), multiplied by \(\binom nj\), is the sum of the sign values at weight \(k\), counted with \(\binom nk K_j(k)\), where \(K_j(k)\) is the Krawtchouk polynomial \(\sum_i(-1)^i\binom ki\binom{n-k}{j-i}\). The first four \(K_j\) span all real polynomials of degree at most three. Parity itself contributes zero at these orders, and flipping a layer gives the displayed signed contribution up to the common factor \(-2\).

If the signs \((-1)^k\) along the increasing sequence of changed weights have fewer than four sign changes, choose a polynomial with one simple root strictly between consecutive weights for each sign change. Its degree is at most three and its sign can be chosen to agree with every \((-1)^k\) on \(S\). The weighted sum against this polynomial is strictly positive for nonempty \(S\), a contradiction. In particular, \(|S|\ge5\). This also applies to the distance in layers from the complement of parity.

If exactly five layers change, they must alternate in parity. Hence one side of the moment equality has three layers and the other has two. The [checker](round-17/check-near-parity.js) indexes the same-parity pairs by their first two integer moments and verifies the remaining two moments against the opposite-parity triples. It uses exact integer arithmetic; no numerical inequalities or thresholds are used. This searches all five-layer changes without enumerating arbitrary truth tables. The checker found no witness in dimensions 5 through 256 after 44,387,007 exact triple checks. Independent brute-force cross-checks cover 4 through 14 and include \(n=4\), where flipping all five layers gives the complementary parity function; the exclusion for new changes starts at \(n=5\).

There is also an unconditional restriction on a five-layer candidate: its changed weights cannot be five consecutive integers, in any \(n\ge5\). On nodes \(a,\ldots,a+4\), the nullspace of the four moment equations is one-dimensional. The finite-difference stencil \(\{(-1)^j\binom4j\}_{j=0}^4\) spans that nullspace. Consequently \(\binom n{a+j}\) must be proportional to \(\binom4j\). The first two adjacent ratios would give \((n-a)/(a+1)=4\) and \((n-a-1)/(a+2)=3/2\), which imply \(a=0\) and \(n=4\).

This is a restricted exclusion, not a claim of a new general search range for the conjecture. I credit Carlet for the exact problem in [Chapter 13](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=518) and [Canteaut and Videau](https://www.rocq.inria.fr/secret/Anne.Canteaut/Publications/Canteaut_Videau05.pdf) for the earlier general searches through 128 variables.

## CAR-13.3.18: How many directions must fail for a cubic?

For odd \(n\ge5\), every Boolean polynomial \(f\) of algebraic degree at most three has at least
\[
2^{(n+3)/2}-1
\]
nonzero directions \(a\) for which some \(b\notin\langle a\rangle\) makes \(D_aD_bf\) constant. The same number is a lower bound on the number of two-dimensional subspaces giving a constant second derivative.

Let \(T\) be the alternating trilinear form given by the third derivative of the cubic part. For formal variables \(X=(X_1,\ldots,X_n)^t\), let \(A(X)_{ij}=T(X,e_i,e_j)\). This is alternating and \(A(X)X=0\). Write \(n=2r+1\). For each \(i\), let \(P_i(X)\) be the Pfaffian of the matrix obtained by deleting coordinate \(i\), a homogeneous polynomial of degree \(r\). In characteristic two it is the sum of products over perfect matchings on the remaining indices. The vector \(P\) satisfies \(A(X)P(X)=0\): in row \(i\), each summand uses one entry connecting \(i\) to the deleted vertex \(j\) and another connecting \(i\) to a vertex \(k\) in the matching. Interchanging \(j\) and \(k\) gives its partner with the same product, so all summands cancel.

If \(P\) is identically zero, rank \(n-1\) never occurs. To see the rank criterion over any field here, rank \(n-1\) means that the radical is a line; choosing a coordinate where its generator is nonzero gives a complementary coordinate hyperplane on which the form is nonsingular. Thus some even principal minor is nonsingular. Conversely, any such minor gives rank at least \(n-1\); its determinant is the square of its Pfaffian.

Otherwise the kernel over the fraction field of \(\mathbb F_2[X]\) has dimension one, so \(P_i X_j=P_j X_i\) for all \(i,j\). Distinct variables are relatively prime, hence \(P_i=X_i Q\) for a single polynomial \(Q\) of degree \(r-1\). Taking \(Q=0\) also covers the zero-vector case. For a nonzero binary \(a\), the equality \(Q(a)=0\) is now exactly the rank-drop criterion. The Boolean function \(1+Q\) has degree at most \(r-1\) and is nonzero, since \(r-1\ge1\) and \(Q(0)=0\). Its weight is at least \(2^{n-r+1}\). For the standard degree/weight bound, split a multilinear polynomial along its last variable: if the two slices differ then their difference has degree at most one less and its support is contained in the union counted by the two slice weights; if they agree, double the surviving slice's weight. Induction proves the bound (with the trivial bound 1 when the degree cap reaches the dimension). Removing \(a=0\) gives the claimed result.

At each such \(a\), the polar form of \(D_af\) has radical of dimension at least three, containing \(a\). It therefore has at least six vectors \(b\) outside \(\langle a\rangle\). For each such vector, differentiating the quadratic \(D_af\) in direction \(b\) yields a constant. Every two-plane accounts for exactly six ordered basis pairs, and the second derivative depends only on the plane because it sums over its four translates. This proves the bound for planes.

[Carlet and Feukoua](https://doi.org/10.3934/amc.2017061) already establish cubic nonexistence above dimension three. The contribution here is the quantitative rank-drop bound, with an independent [matrix-rank check](round-17/check-cubic-directions.js) of every alternating three-form in dimension five (1,024 forms) and 128 sampled forms in dimension seven. The smallest bad-direction counts observed were 15 and 63, respectively. This argument does not rule out quartic or higher-degree candidates.

## CAR-13.4.4: Rotation checkpoint

Deleting a column preserves strength but may identify two rows, so this alone does not establish monotonicity for *simple* orthogonal arrays. [Carlet, Kiss and Nagy](https://doi.org/10.1007/s10623-022-01105-4) prove monotonicity at strengths two and three and give partial results at strengths four and five using simplicity conditions. No new all-strength conclusion follows here; I did not rerun the earlier strength-two and strength-three checks.
