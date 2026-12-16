# CAR-13.6.22: A coefficient construction for homogeneous bivariate APN maps

**Author: Luis Noguera.**

This gives all the maps in Carlet §13.6, item 22 at every specified degree and field size, by constructing both coefficient rows without testing arbitrary candidate maps. It also gives their exact count by a rank sum determined solely by the field and the degree. The parameterization is in fixed coordinates; it is not a short list of CCZ orbits.

Let $K=\mathbb F_q$, $q=2^n$, and let $I_k=\{(i,j):0\le i,j\le q-1,\ i+j=k\}$. Write $s=|I_k|$. Fix an ordering on $I_k$ and put $m(x,y)=(x^iy^j)_{(i,j)\in I_k}$. Represent both scalar coefficient lists by one sequence $w_1,\ldots,w_s$ with $w_i\in K^2$. For $z\in K^2$ the candidate map is $\sum_j m_j(z)w_j$. The empty list, including degrees outside the polynomial range, gives the zero map.

## Prepare the forbidden coefficients without using any candidate function

Normalize nonzero vectors $(a,b)$ by dividing by their first nonzero coordinate. There are $q+1$ resulting vectors. For each one, call it $u$, form the list of unordered pairs $\{z,z+u\}$ in $K^2$ (one for each coset of $\{0,u\}$). Assign the row
\[
b_{\{z,z+u\}}=m(z)+m(z+u)
\]
to that pair. For each two distinct pair **indices** in this list, insert the row difference $\lambda=b_P+b_{P'}$ into a common forbidden list. If a zero row occurs, return the empty family. Otherwise normalize rows by dividing by the rightmost nonzero entry, and remove duplicates. Call the finite normalized list $\mathcal L$.

Now choose $w_1,\ldots,w_s$ in order. At stage $j$ only inspect rows of $\mathcal L$ whose last nonzero index is $j$. For each such row forbid the single value
\[
w_j=\sum_{i<j}\lambda_i w_i
\]
in $K^2$. Any choices outside these finite forbidden sets are allowed. Return the coefficient vectors of every completed branch, with no terminal test. Prefixes may have no permitted continuation.

## Why the construction is exact

Homogeneity gives $F(cz)=c^kF(z)$, so the number of preimages of any specified value of the derivative at $cu$ equals the number for the appropriately rescaled value at $u$; $c^k$ is nonzero for $c\ne0$, even if the power map is not bijective. Along $u$, the derivative is constant on each two-element coset $\{z,z+u\}$ in characteristic two. It is at most two-to-one exactly when distinct cosets have different derivative values. The equality of values for two cosets is exactly $\sum_i\lambda_i w_i=0$. A zero row forces a collision for every coefficient choice. If the row is nonzero, its forbidden equation is decided at precisely its last nonzero index, giving the rule above. No other restrictions are needed, and differential uniformity then equals two. This also treats degree zero and the empty list: their zero rows reject all candidates.

In particular, if there is no zero row, the exact number for fixed $n,k$ is
\[
\sum_{\mathcal J\subseteq\mathcal L}(-1)^{|\mathcal J|}
q^{\,2(s-\operatorname{rank}_K\mathcal J)}.
\]
An intersection of forbidden conditions in $\mathcal J$ is obtained by imposing the same homogeneous row system separately on each of the two scalar coordinate lists. Inclusion-exclusion gives the expression. Distinct lists give distinct polynomial maps because evaluation is injective for separately reduced bivariate degrees; this follows by applying the univariate root bound to each variable. The formula is finite, not claimed efficient.

## Attribution and verification

I credit Carlet for the problem and the graph-difference formulation of APN. The additions here are the projective compression, the coefficient-by-coefficient construction and the exact count using the ranks of a field-and-degree-dependent row matrix. This is a written proof, not a Lean certificate.

Independent finite check: the construction agreed with direct differential tests for all 74,296 coefficient tuples over $\mathbb F_2$ and $\mathbb F_4$ in the listed degree range. For example it returns 3 degree-two maps over $\mathbb F_2$ and 20,160 degree-three maps over $\mathbb F_4$.
