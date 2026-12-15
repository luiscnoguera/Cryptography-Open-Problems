# CAR-13.3.14: Maximum number of affine derivatives

**Proof write-up and reconstruction: Luis Noguera, Cryptography Open Problems.**

**Answer.** For even $n\geq 6$, a nonquadratic bent Boolean function has at most $2^{n-3}$ distinct affine derivatives, and the bound is attained. The zero direction is included, as in the statement's vector-space convention. More generally, for each $3\leq d\leq n/2$, the maximum at algebraic degree exactly $d$ is $2^{n-d}$.

[Original question, §13.3 item 14 (PDF p. 517)](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517).

## Upper bound

Write $D_a f(x)=f(x+a)+f(x)$ over $\mathbb F_2$ and let $A$ consist of the directions $a$ for which $D_af$ is affine. The identity
$D_{a+b}f(x)=D_af(x)+D_bf(x+a)$ shows that $A$ is a subspace: sums and translations preserve affineness. Bent functions have balanced derivatives in every nonzero direction, so the same identity shows that equal derivatives imply equal directions. Thus their number of distinct affine derivatives is $2^{\dim A}$.

Put $k=\dim A$. Change linear coordinates to send the first $k$ coordinate directions to a basis of $A$; invertibility preserves algebraic degree and the dimension of $A$. In the unique square-free algebraic normal form, differentiating in the $i$-th coordinate deletes that variable from each monomial that contains it and kills every other monomial. The resulting monomials are distinct. Consequently no monomial of degree at least three can use any of the first $k$ coordinates, since its derivative would contain a monomial of degree at least two. A degree-$d$ monomial therefore needs $d$ of the remaining $n-k$ coordinates. This gives $2^k\leq 2^{n-d}$.

## Equality in each degree

Let $n=2m$, $3\leq d\leq m$, and use the Boolean function
$$f(x,y)=x\cdot y+\prod_{i=1}^{d} y_i,\qquad x,y\in\mathbb F_2^m.$$
It has degree $d$. In the Walsh sum at $(u,v)$, summing over $x$ cancels every term with $y\ne u$, leaving $2^m(-1)^{\prod_{i=1}^d u_i+v\cdot u}$. Hence the function is bent.

For a direction $(a,b)$, the derivative of $x\cdot y$ is affine. For the product term, the coefficient of the degree-$(d-1)$ monomial omitting $y_i$, for $i\leq d$, is $b_i$. If any of these coordinates is nonzero, the derivative is not affine because $d-1\geq2$. If all are zero, the derivative of the product vanishes. Therefore $A$ is given by the $d$ independent equations $b_1=\dots=b_d=0$ and has dimension $n-d$. In dimensions at most four every bent function has degree at most two; the set of nonquadratic examples is empty there (see Carlet, §6.1, PDF p. 232).

## Credit and verification

Carlet gives the sharp cubic lower bound and a Maiorana–McFarland example in the question itself. The coordinate normal form used in the upper bound appears in [Carlet and Villa, *On cubic-like bent Boolean functions*, §4, Eq. (5)](https://doi.org/10.1007/s10801-025-01415-5). This is a project reconstruction in the exact scope of the book with the attainment argument parameterized by degree. No priority claim.

[Lean 4 source](../../../CryptoOpenProblems/AffineDerivative.lean) checks the three mixed coefficients in the cubic construction. The dimension bound, Walsh calculation and extension to higher degrees are written proofs, not fully formalized here.
