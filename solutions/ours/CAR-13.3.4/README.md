# CAR-13.3.4: Upper counts via coefficient constraints and Walsh supports

**Project proof: Luis Noguera.** [Carlet, §13.3, item 4](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=516).

Let the amplitude be $2^r$, with $\lceil n/2\rceil\le r\le n$. Let $D=n-r+1$, except that for bent functions in even dimension $n=2r$ use $D=r$. A finite upper bound is
$$
2^{\sum_{j=0}^D\binom nj}(3/4)^b,\qquad
b=\left\lceil\frac{\binom n{D+2}}{\binom{D+2}{D}\binom{n-D}2}\right\rceil
$$
when $D\ge2$ and $D+2\le n$. Else take $b=0$. In particular this improves the pure algebraic-degree count for bent functions in all even dimensions at least four. This is not a comparison claiming superiority to the stronger known bent counting bounds.

A second independent upper bound, useful toward the large-amplitude end, is
$$
\binom{2^n}{K}\frac{2^K}{\sum_{i=0}^{\lfloor(2^{n-r}-1)/2\rfloor}\binom Ki},
\qquad K=2^{2(n-r)}.
$$
Use the smaller of the bounds. At $r=n$ the count is exactly $2^{n+1}$, and at $r=n-1$ (when in range) it is exactly $8\cdot2^{n-2}{n\brack 2}_2$.

## A private pair of ANF bits yields a uniform saving

Write $\lambda_I$ for the numerical coefficient of $x^I$. If every Walsh coefficient of the sign table is divisible by $2^r$, the ordinary Fourier transform of the Boolean table is divisible by $2^{r-1}$. The upper subset-sum inversion gives $2^{\max(0,|I|-n+r-1)}\mid\lambda_I$. Thus the binary degree is at most $D=n-r+1$ and for $|I|=D+2$ the second bit of $\lambda_I$ must be zero. For the bent case, all Fourier values of the Boolean table are congruent to $2^{r-1}$ modulo $2^r$ when $n=2r\ge4$. Inverting the upper subset-sum identity gives $2^{\max(0,|I|-r)}\mid\lambda_I$ at proper $I$ and $\lambda_{[n]}=\pm 2^{r-1}$. Thus the degree is at most $r$; the second-bit requirement at size $D+2$ is also zero, except in dimension four where that set is full and the bit must be one.

Choose $b$ sets $S$ of size $D+2$ with pairwise intersections smaller than $D$. Greedy packing suffices: selecting a set rules out at most $\binom{D+2}{D}\binom{n-D}{2}$ sets, since each conflict contains a $D$-subset of the selected set. For each chosen $S$, take two $D$-subsets $I,J\subset S$ whose union is $S$. Each of their binary ANF variables is private to this set of constraints: neither $I$ nor $J$ lies inside any other selected $S$.

The second bit of $\lambda_S$ is the parity of unordered pairs of distinct active ANF monomials with union $S$, by expanding the integer parity product modulo four. Fix all ANF variables not in the private pairs. The condition on each selected $S$ is now $uv+\alpha u+\beta v+\gamma=\epsilon$ in its two private bits, with the $uv$ coefficient one. At most three of the four choices are possible, and the pairs are independent of one another after the fixing. This gives the factor $(3/4)^b$.

## Packing on a fixed Walsh support

Parseval fixes the support size at $K$. With the support fixed, encode each normalized nonzero Walsh value by a sign. Distinct functions $f,g$ of this amplitude on this same support differ at some Walsh frequency by $2^{r+1}$ in magnitude; hence their truth-table Hamming distance is at least $2^r$. Parseval for the difference of the two sign tables shows that their Walsh sign words have distance $2^{n-2r}d_H(f,g)\ge2^{n-r}$. Disjoint Hamming balls in the sign cube of length $K$ yield the second bound after multiplying by the number of possible supports.

When $r=n-1$, the support has four points, and inversion expresses the sign table as half the sum of four signed characters. This takes only the values $\pm1$ exactly when the product of those four signed characters is constantly $-1$. The four distinct frequencies thus XOR to zero, so they are precisely an affine plane, and there are eight choices of signs with product $-1$. When $r=n$, the support is a singleton and inversion gives the affine functions.

**Credit and scope.** Claude Carlet and Philippe Guillot developed the numerical coefficient characterization behind the divisibility step. The private-pair packing uses that characterization and the integer parity expansion; the second bound uses standard coding-theoretic sphere packing. The project contribution is the finite pair of upper bounds and the exact four-point endpoint. Written proof, not a new Lean certificate.
