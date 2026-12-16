# CAR-13.3.1: Quadratic completions of a cubic form

**Author: Luis Noguera.**

This answers the characterization in Carlet §13.3, item 1 in fixed ANF coordinates, rather than giving orbit representatives under affine equivalence. It includes all admissible plateaued amplitudes. In particular it produces all the degree-three bent functions without first constructing or testing their Walsh spectra.

Let $V=\mathbb F_2^n$ and choose any nonzero homogeneous squarefree cubic $P$. Write the remaining terms as a homogeneous squarefree quadratic $Q$, a linear form $L$ and a constant. Parameterize $Q$ by the alternating form $B$ with entries the quadratic coefficients. For $a\in V$ write $p_a(x)=P(x+a)+P(x)+P(a)$ and $A_a=\operatorname{polar}(p_a)$. This last matrix is determined by contracting the alternating three-tensor of $P$ with $a$. Define
\[
R_a=\ker A_a,\qquad
q_a(x)=p_a(x)+B(a,x).
\]

## All bent completions by affine cells

For each $a\ne0$, take an ordered basis $r_{a,1},\ldots,r_{a,h_a}$ of $R_a$. Choose an index $i(a)$ in that basis. Solve over $\mathbb F_2$ the linear equations
\[
 B(a,r_{a,j})=p_a(r_{a,j})\ (j<i(a)),\qquad
 B(a,r_{a,i(a)})=p_a(r_{a,i(a)})+1
\]
in the $\binom n2$ entries of $B$. Return all solutions for all choices of the indices, adding any $L$ and constant. Cells with inconsistent equations are empty. This directly generates all cubic bent functions; the cells are disjoint for fixed $P$ because the chosen index is the first nonzero radical value. In odd dimension none can be nonempty.

Indeed, translating a quadratic sum by a radical vector multiplies it by the sign of that radical value. Conversely, if the restriction to the radical vanishes, split off the radical, and take symplectic pairs $(u_j,v_j)$ for a complement. Each pair contributes the factor $2(-1)^{q_a(u_j)q_a(v_j)}$, by a four-term sum. Hence a quadratic derivative is balanced exactly when the linear restriction of $q_a$ to $R_a$ is nonzero. Bentness is the vanishing of the autocorrelation at every nonzero $a$, by additive Fourier inversion. This proves the generator and recovers Carlet's cubic derivative criterion as its local step.

## All plateaued completions, at a specified amplitude

Use the same $P$, $B$, and radical tests. For every $a$, form the signed integer $T_a$ by the following rules.
- If a basis element of $R_a$ has $q_a(r)=1$, put $T_a=0$.
- Otherwise let $2h=\operatorname{rank}A_a$. Choose any symplectic pairs as above and put
\[
 T_a=(-1)^{P(a)+Q(a)+\sum_{j=1}^h q_a(u_j)q_a(v_j)}2^{n-h}.
\]
In particular $T_0=2^n$. For amplitude $\lambda=2^r$, retain exactly those quadratic coefficient choices for which
\[
\sum_b T_b^2=\lambda^2 2^n,\qquad
\sum_{a,b}T_a T_b T_{a+b}=\lambda^2\sum_a T_a^2.
\]
Then add every linear form and constant without further tests. Equivalently, one can use the group-ring identity $T*T=\lambda^2T$. These tests use ranks, nullspaces, symplectic pairs and integer incidence sums on the derivative directions; they do not depend on unknown Walsh signs or evaluations of the candidate on every input against every frequency.

To prove the statistic test, the quadratic sum above computes the true autocorrelation of $P+Q$ at direction $a$, so its transform is $U=W_{P+Q}^2$, a nonnegative vector. Write $N=2^n$. Parseval gives $\sum U=N^2$, $\sum U^2=N\sum_a T_a^2$ and $\sum U^3=N\sum_{a,b}T_aT_bT_{a+b}$. The two equalities imply equality in $(\sum U^2)^2\le(\sum U)(\sum U^3)$, hence $U$ is constant on its support, where it equals $\lambda^2$. Conversely such a spectrum gives both equalities. A linear summand shifts the Walsh spectrum and a constant changes its sign, so both may be chosen freely.

## Attribution and verification

I credit [Carlet, Proposition 76](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=231) and [Carlet and Villa](https://doi.org/10.1007/s10801-025-01415-5) for the underlying bent derivative characterization and Carlet and Prouff for prior derivative characterizations of plateauedness. My contribution here is the explicit linear completion cells and the contraction-rank/sign description for specified amplitudes. This does not give the number of affine orbits or a fast closed formula for their counts. Verification is by written proof, not Lean.
