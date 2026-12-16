# CAR-13.3.7: All partial-spread trace forms from subspace polynomials

**Project proof: Luis Noguera.** [Carlet, §13.3, item 7](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517).

Let $K=\mathbb F_Q$, $Q=2^{2m}$ and $q=2^m$, with $m\ge1$. Choose $q/2$ or $q/2+1$ monic linearized polynomials
$$L_i(Z)=Z^q+\sum_{j=0}^{m-1}c_{ij}Z^{2^j}\in K[Z]$$
such that each divides $Z^Q-Z$ and each pair has gcd $Z$. These are finite coefficient constraints. Define $a_i(0)=1$, $a_i(k)=0$ for $k<0$, and for $k>0$ set
$$a_i(k)=\sum_{j=0}^{m-1}c_{ij}\,a_i(k-q+2^j).$$
Then define $p_i(e)=c_{i0}a_i(e+1-q)$ for $0\le e\le Q-1$, and
$$C_d=\sum_i p_i(Q-1-d),\qquad 0\le d\le Q-1.$$
The polynomials $\sum_{d=0}^{Q-1} C_d X^d$ obtained this way are **exactly the unique reduced univariate representations of the partial-spread class**. The construction covers the full class, not just functions based on a Desarguesian or André spread.

To express them as traces, keep $C_0$ and $C_{Q-1}X^{Q-1}$ separately. Partition $1,\ldots,Q-2$ into doubling orbits modulo $Q-1$. For each representative $d$ of orbit length $\ell$, insert the single term
$$\operatorname{Tr}_{\mathbb F_{2^\ell}/\mathbb F_2}(C_d X^d).$$
In this formula both $C_d$ and the value $X^d$ lie in $\mathbb F_{2^\ell}$. Thus the recurrence supplies explicit trace coefficients for every admissible configuration.

## Proof

For a binary subspace $E\subset K$ of dimension $m$, its monic root polynomial $L_E(Z)=\prod_{y\in E}(Z+y)$ is linearized: start from $L_{\{0\}}(Z)=Z$, and when adjoining a direction $w$, pass from $L_E$ to $L_E^2+L_E(w)L_E$. The converse holds for any monic linearized degree-$q$ divisor of $Z^Q-Z$, since that divisor has $q$ distinct roots, and additivity makes their set a binary subspace. Pairwise gcd $Z$ is exactly trivial intersection. Thus the coefficient test picks all and only the partial spreads of the required sizes.

For each $E$, the field-valued indicator satisfies $\mathbf1_E(X)=\sum_{y\in E}(X+y)^{Q-1}$ as a function: the non-members give an even number of ones, and members give an odd number of ones. All the binomial coefficients of row $Q-1$ are odd, by the product $\prod_{j=0}^{2m-1}(1+T^{2^j})$. Thus its coefficient at $X^d$ is $\sum_{y\in E} y^{Q-1-d}$. The convention at exponent zero is that every term is 1, including $y=0$. To compute these power sums, expand the logarithmic derivative formally at infinity:
$$
\sum_{e\ge0}\left(\sum_{y\in E}y^e\right)Z^{-e-1}
=\frac{L_E'(Z)}{L_E(Z)}
=c_0 Z^{-q}\left(1+\sum_{j=0}^{m-1}c_j Z^{-(q-2^j)}\right)^{-1}.
$$
Comparing coefficients gives exactly the recurrence for $p_i$. Summing the indicators gives the PS function by Dillon's definition, and the reduced polynomial is unique because its degree is less than $Q$.

Finally, squaring a reduced polynomial for a Boolean-valued function leaves the same function. The positive exponents reduce into $1,\ldots,Q-1$ (never from a positive exponent to zero). Uniqueness then identifies the coefficients around a doubling orbit as $C_d,C_d^2,\ldots,C_d^{2^{\ell-1}}$, including $C_d^{2^\ell}=C_d$. Moreover $(X^d)^{2^\ell}=X^d$ as a field-valued function. This proves the trace decomposition.

**Credit and scope.** Julian Dillon introduced the PS class. The root-polynomial representation of subspaces is classical; [Ben-Sasson, Etzion, Gabizon and Raviv](https://arxiv.org/abs/1404.7739) develop that representation for subspace codes. [Claude Carlet](https://opencryptology.org/2015/168) already obtains trace descriptions in spread families; I give the coefficient recurrence and inverse parameter constraints uniformly for arbitrary binary partial spreads. Complete written proof; no new Lean certificate.
