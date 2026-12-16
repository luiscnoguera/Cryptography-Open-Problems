# CAR-13.3.19: The reciprocal-support obstruction in class C+

**Partial result.** A nonlinear quadratic base cannot give a bent norm lift. In fact no balanced base with an affine Walsh support of positive dimension at one nonzero amplitude can do so. This excludes any nonquadratic member of class C+ on at most ten variables, but it does not settle existence in higher dimension.

In [Carlet, §6.1, p. 253](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=253), Dillon's criterion says that $f(z)=g(z^{q+1})$, $q=2^m$, with $g$ balanced and normalized by $g(0)=0$, is bent exactly when the permuted Walsh table $W_g(a^{-1})$ is again the Walsh table of a Boolean function on $K=\mathbb F_q$. Extend inversion by $0^{-1}=0$.

## A parity consequence of Boolean Fourier inversion

Let $A:K\to\mathbb Z$ be an integral Walsh table divided by a common power of two. For every $h\ne0$ its additive autocorrelation is zero: before division, the transform of the Walsh table is a constant times a sign function, whose square is constant. Dividing the zero sum by two pairs each $(a,a+h)$ with its opposite ordering. Modulo two this says there are an even number of unordered pairs of odd entries with difference $h$.

Let $S=\{a:A(a)\text{ odd}\}$. If $|S|$ is even, fix any binary linear functional and let $w$ count its ones on $S$. The number of unordered pairs whose difference has functional value one is exactly $w(|S|-w)$. It is even by the preceding result, so $w$ is even. All linear functionals therefore annihilate $\sum_{a\in S}a$, giving $\sum_{a\in S}a=0$.

Consequently, for a balanced base whose least Walsh valuation layer has even size, the existence of a bent norm lift forces **both** the odd-layer sum and the sum of its reciprocals to vanish. The second test is obtained by applying the same argument after Dillon's permutation. Balance means the zero frequency is absent.

## Affine supports fail the reciprocal test

Suppose the Walsh support is $S=b+U$ with $b\notin U$ and $\dim U\ge1$, and all nonzero Walsh magnitudes are one power of two. This makes $S$ exactly the odd layer after dividing by that power. Its monic root polynomial is $P(T)=L_U(T)+L_U(b)$, where $L_U(T)=\prod_{u\in U}(T-u)$ is the subspace polynomial. It is linearized, for example by inductively adjoining a one-dimensional generator. Thus $P'$ is constant and nonzero (the root polynomial is separable), and $P(0)\ne0$. The logarithmic derivative identity gives
\[
 \sum_{a\in S}a^{-1}=P'(0)/P(0)\ne0
\]
in characteristic two. This contradicts the necessary reciprocal-layer sum and is independent of the signs.

Every nonlinear balanced quadratic has such a support: its polar radical imposes affine linear equations on Walsh frequencies, and the nonzero amplitudes have common magnitude by the quadratic Gauss-sum calculation. Thus $g$ cannot have degree two. Finally, in the reduced univariate polynomial for $g$ over $\mathbb F_q$, replacing $X$ by $z^{q+1}$ takes each positive exponent $i$ to $i+2^mi$, with two nonoverlapping binary copies. Distinct exponents remain distinct and reduced. By the standard binary-weight characterization of algebraic degree, $\deg(g\circ N)=2\deg(g)$. A nonquadratic bent lift must therefore have degree at least six. The ambient bent degree bound in $2m\ge4$ variables is $m$, so no nonquadratic lift exists for $m\le5$ (dimension two has only quadratic bent functions directly).

I credit Dillon for the inversion criterion and Carlet for the question. The contribution is the reciprocal odd-layer obstruction. No Lean certificate.
