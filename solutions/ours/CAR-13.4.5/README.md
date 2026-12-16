# CAR-13.4.5: Exact minimum correlation-immune weight

**Author: Luis Noguera.**

I give an exact integer formula for $\omega_{n,t}$ at every $n$ and every order $0\le t\le n$. This is an effective formula in $n,t$ and not merely a test on an unspecified candidate support. It does not give a simple asymptotic or resolve monotonicity (item 4).

Let $N=2^n$. List the nonzero binary masks of weight at most $t$ as $a_0,\ldots,a_{m-1}$, and set
\[
B=2N+1,\quad A=2^{N+1},\quad Z=A^{N+1},\quad
e_x=\sum_{i=0}^{m-1}(-1)^{a_i\cdot x}B^i,\quad
D=N\sum_{i=0}^{m-1}B^i.
\]
Use the nonnegative integer powers in the product
\[
P=Z^{D+\sum_{e_x<0}e_x}
\prod_{e_x<0}(Z^{-e_x}+A)
\prod_{e_x\ge0}(1+AZ^{e_x}),
\qquad
T=\left\lfloor P/Z^D\right\rfloor\bmod Z.
\]
Then the explicit answer is
\[
\boxed{\displaystyle
\omega_{n,t}=\left\lfloor\frac{\nu_2(T-1)}{N+1}\right\rfloor.}
\]
In particular the formula uses only fixed powers, a product, integer division and a 2-adic valuation. The whole space always qualifies, so $T-1>0$.

## Proof

The product expands as $\sum_{S\subseteq V} A^{|S|} Z^{D+\sum_{x\in S}e_x}$. Every exponent is nonnegative since $D$ dominates the sum of absolute values. At any fixed exponent of $Z$, the coefficient is a sum of powers of $A$ with each multiplicity at most $2^N<A$. Its value is less than $A^{N+1}=Z$, so these coefficients can be read as base-$Z$ digits without carries.

The selected digit at position $D$ keeps just the subsets with $\sum_{x\in S}e_x=0$. This integer equality holds exactly when $\sum_{x\in S}(-1)^{a_i\cdot x}=0$ for each $i$: each signed coefficient is between $-N$ and $N$, so reading the equality modulo $B$ forces the lowest coefficient to vanish, and division gives the induction. Vanishing of all those sums is precisely the usual correlation-immunity criterion. For a nonzero mask the sign-Walsh coefficient of the support indicator is minus twice the corresponding sum, since the whole-space character sum is zero.

Thus $T=\sum_j c_j A^j$, where $c_j$ counts the admissible supports of size $j$, and $c_0=1$. If $j_*$ is the first positive size with $c_{j_*}\ne0$, then $T-1=A^{j_*}(c_{j_*}+A L)$ with $0<c_{j_*}<A$. The 2-adic valuation of the factor in parentheses is at most $N$, which gives the claimed formula.

## A smaller evaluation for fixed order

The gigantic powers need not actually be constructed. Process the $N$ points in any order. Dynamic-programming states consist of cardinality and the $m$ signed margins, with each margin between $-N$ and $N$. At point $x$ copy each old state for exclusion and add it to the state with cardinality increased by one and margin vector increased by its character signs for inclusion. Start with one count at zero. The row of zero margins at the end gives **all** admissible weights. There are at most $(N+1)(2N+1)^m$ states per stage and each count needs at most $N+1$ bits. For fixed $t$ the resulting bound is $2^{O_t(n^{t+1})}$ bit operations, subexponential in truth-table length $N$, without enumerating all $2^N$ supports. The method need not be practical at high order.

For $t=0$ it gives weight $1$. For $t=1$ a pair of complementary points attains weight $2$, whereas no single point can make all one-bit margins zero. For $t=n$, vanishing of all nonzero characters forces a constant indicator, so the minimum nonzero weight is $N$. These boundary values agree with the formula.

## Attribution and verification

I credit [Carlet, §13.4, item 5](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=518) for the question and the standard Walsh characterization. The contribution is the carry-free integer formula and the explicit margin-state evaluation. Written proof, not a Lean certificate.

Independent finite check: the margin computation agreed with exhaustive support enumeration at all 14 orders and dimensions $1\le n\le4$.
