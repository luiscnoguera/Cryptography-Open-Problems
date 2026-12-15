# CAR-13.2.3: Balanced quadratic counts and the dual weight distribution

**Proof write-up and reconstruction: Luis Noguera, Cryptography Open Problems.**

[Original question, §13.2 item 3 (PDF p. 515)](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=515).

Let $N=2^n$. For $0\leq r\leq \lfloor n/2\rfloor$ put
$$
M_{n,r}=\binom{n}{2r}_{\!2}
\frac{\prod_{i=0}^{2r-1}(2^{2r}-2^i)}
     {2^{r^2}\prod_{i=1}^r(2^{2i}-1)},
$$
where the Gaussian binomial counts subspaces of dimension $2r$ in $\mathbb F_2^n$, and empty products are one. Then the number of balanced functions of **degree exactly two** is
$$
\sum_{r=1}^{\lfloor n/2\rfloor} M_{n,r}\,2(2^n-2^{2r}).
$$
For degree at most two, include the $r=0$ term, which counts the balanced affine functions.

## Proof and the three rank contributions

Every quadratic function has a unique form $q+\ell+c$, with $q$ homogeneous square-free quadratic, $\ell$ linear and $c$ constant. The polar form of $q$ is alternating, and its off-diagonal entries recover the coefficients of $q$. An alternating form of rank $2r$ is determined by its radical and a nondegenerate alternating form on the quotient. The radical can be chosen in $\binom{n}{2r}_2$ ways. The quotient forms form a single orbit under change of basis; their stabilizer is the symplectic group of order $2^{r^2}\prod_{i=1}^{r}(2^{2i}-1)$. Indeed, in dimension $2i$ a symplectic basis begins with a nonzero vector and a partner pairing to one, giving $(2^{2i}-1)2^{2i-1}$ choices, then continues in their orthogonal complement. This proves the formula for $M_{n,r}$.

On the radical $R$, the restriction $q|_R$ is linear. The function is balanced if $\ell|_R\ne q|_R$, since translating by a vector in $R$ where they disagree switches the two Boolean values. If they agree, $q+\ell$ descends to the quotient with nondegenerate polar form. In symplectic coordinates its sign sum is a product of $r$ two-variable sign sums of absolute value two; hence after lifting it has absolute value $2^{n-r}$. There are exactly $2^{2r}$ choices of $\ell$ extending $q|_R$. Changing $c$ exchanges the two nonbalanced weights. Thus each fixed homogeneous $q$ of rank $2r$ contributes:
- $2(2^n-2^{2r})$ words of weight $N/2$;
- $2^{2r}$ words at each of the weights $N/2-2^{n-r-1}$ and $N/2+2^{n-r-1}$.

## The whole dual distribution

For length $N$ let $K_j(w)=[z^j](1+z)^{N-w}(1-z)^w$. For $n\geq3$, the number of words of weight $j$ in $RM(n-3,n)=RM(2,n)^\perp$ is
$$
\frac{\displaystyle\sum_{r=0}^{\lfloor n/2\rfloor}M_{n,r}
\left[
2(2^n-2^{2r})K_j(N/2)+
2^{2r}\bigl(K_j(N/2-2^{n-r-1})+K_j(N/2+2^{n-r-1})\bigr)
\right]}{2^{1+n+\binom n2}}.
$$
For $n<3$ the order-two code is the full space of truth tables and its dual is the zero code. To obtain the formula, average $(-1)^{x\cdot c}$ over order-two codewords $c$; the average is the indicator of $x$ lying in the dual. Summing over all $x$ of weight $j$ yields the displayed coefficient transform, followed by the three rank contributions above.

## Credit and verification

The quadratic rank classification is standard; see Carlet, §5.2. The balanced count has a published rank-counting antecedent in [Cusick and Borissov (2010)](https://doi.org/10.1016/j.disc.2010.08.009). The dual formula applies the classical MacWilliams transform, derived here directly from orthogonality. This is a written project reconstruction of both book clauses, not a priority claim. [An exact enumeration regression](../../../scripts/check_first_round.py) checks small dimensions and is not a formal proof or a Lean audit.
