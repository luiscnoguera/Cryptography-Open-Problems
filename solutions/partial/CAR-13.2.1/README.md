# CAR-13.2.1: Calculate the least numerical degree and all attaining functions

**Author: Luis Noguera.**

This note supplies an exact finite-arithmetic method in terms of input-ball coefficients for every $n$, not a simple expression for the extremal number of relevant variables of degree $d$. The catalog keeps the extremal determination partial. This coefficient evaluation does not prove any conjectured closed sequence for these extremal numbers.

For integer $0\le d\le n$, put $\mathcal B_{n,d}=\{J\subseteq[n]:|J|\le d\}$. For $|T|>d$ and $J\in\mathcal B_{n,d}$ define the integers
\[
 v_J(T)=
 \begin{cases}
 (-1)^{d-|J|}\binom{|T|-|J|-1}{d-|J|}&J\subseteq T,\\
 0&\text{otherwise.}
 \end{cases}
\]
Using one Laurent variable $X_T$ per $|T|>d$, let $v_J$ denote this exponent vector. Form the explicit integer
\[
 H(n,d)=[X^0]\left(
  \prod_{J\in \mathcal B_{n,d}}(1+X^{v_J})
  \prod_{|T|>d}(1+X_T^{-1})\right).
\]
Use $H(r,d)=2^{2^r}$ if $d\ge r$, and define
\[
 E(n,d)=\sum_{j=0}^n(-1)^j\binom nj H(n-j,d).
\]
Then for $n\ge1$, taking $D=\min(n,1+\lceil\log_2 n\rceil)$, the exact answer is
\[
 d_n=\sum_{d=0}^{D-1}\mathbf1_{\{E(n,d)=0\}}.
\]
The number attaining it and depending on all variables is $E(n,d_n)$.

## Proof and all minimizers

Choose a Boolean seed $b_J$ for each $J$ in the ball. There is precisely one real polynomial of degree at most $d$ with these evaluations: its squarefree monomial coefficient at $I\in\mathcal B_{n,d}$ is $\sum_{J\subseteq I}(-1)^{|I|-|J|}b_J$. At a higher input $T$, regroup this polynomial by $b_J$ and use $\sum_{i=0}^{k}(-1)^i\binom{M}{i}=(-1)^k\binom{M-1}{k}$. This gives the value $\sum_J v_J(T)b_J$. Booleanity at all omitted inputs is precisely the existence of one vector of bits equal to these values, which is equivalent to the corresponding zero monomial in the product defining $H$. The output bits outside the ball are unique, so nothing is overcounted.

Functions independent of any specified $j$ coordinates correspond to functions in $n-j$ coordinates of the same degree cap. Inclusion-exclusion gives $E(n,d)$. The support of $E(n,d)>0$ as $d$ increases is an upper interval. It is nonempty by $D$: take a full binary decision tree with $n$ internal vertices, height at most $\lceil\log_2(n+1)\rceil$, and distinct coordinate labels on internal vertices. Compute its routing value with leaves labeled by output bits. A complete level tree with last-level vertices added from left to right has such a height. Label the children of each bottom internal vertex differently, and label any remaining leaves arbitrarily. Every subtree containing an internal vertex is then nonconstant; for an internal vertex with at least one such child, the two child functions depend on disjoint sets of remaining coordinates and are not identical. Thus every vertex coordinate is relevant. Each path indicator has degree at most the height, proving the bound. The displayed sum now counts exactly the failed caps below the minimum.

To construct **every** minimizer, take the seed subsets contributing to the coefficient at $d_n$. For each coordinate $i$, retain the seed only if there is a $J\subseteq[n]\setminus\{i\}$ of size at most $d_n-1$ with $b_J\ne b_{J\cup\{i\}}$. This is equivalent to relevance: the real difference polynomial in coordinate $i$ has degree at most $d_n-1$ and is identically zero iff its low-weight evaluations vanish. Then use the explicit evaluation formula to fill the other inputs. This constructs the full labeled family without testing candidate high-weight truth values as separate unknowns.

Direct evaluation by enumerating seeds up to $D$ takes at most $2^{\sum_{i\le D}\binom ni}$ candidates per cap, instead of $2^{2^n}$ unrestricted tables. The result remains finite and exponential, and does not supply a practical large-$n$ formula for the extremal junta number.

## Attribution

I credit [Carlet](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=515) for numerical normal forms and the question. Sharp junta bounds and their remaining structural gap belong to the distinct literature, including [Chiarelli–Hatami–Saks](https://arxiv.org/abs/1801.08564) and [Wellens](https://arxiv.org/abs/2005.00566). The addition here is the exact coefficient evaluation and the seed description. Written proof, not a Lean certificate.

Finite check: the ball-seed counts agree with unrestricted enumeration at every degree cap in dimensions 2–4.
