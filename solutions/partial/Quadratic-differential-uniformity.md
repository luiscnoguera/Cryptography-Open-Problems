# Exact minimum differential uniformity for quadratic maps

**Project note: Luis Noguera.** Partial results for [Carlet §13.6, items 19 and 20](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=519). The book questions do **not** assume quadratic functions.

For a quadratic map $\mathbb F_2^n\to\mathbb F_2^m$, $1\le m\le n$, the least possible differential uniformity is $2^{n-m}$ when $n$ is even and $m\le n/2$, and $2^{n-m+1}$ otherwise.

For every nonzero shift, the derivative is affine. Its nonempty fibers have size $2^{n-r}$, where $r$ is the rank of its linear part. The lower value $2^{n-m}$ is possible only if every such derivative is onto. In that case every nonzero Boolean component is bent: its autocorrelation vanishes at all nonzero shifts, so its Walsh squares all equal $2^n$. In odd dimension this contradicts integrality of Walsh coefficients. In even dimension, let $M_y$ count inputs having output $y$. Fourier inversion on the output gives
$$
M_y=2^{n-m}+2^{n/2-m}\sum_{v\ne0}(-1)^{v\cdot y}\epsilon_v,
$$
where $\epsilon_v=W_F(0,v)/2^{n/2}\in\{1,-1\}$. The sum is odd, and if $m>n/2$ the right side is not an integer. Therefore, outside the first range some derivative has rank at most $m-1$ and the maximum fiber size is at least $2^{n-m+1}$.

For $n=2r$ and $m\le r$, use multiplication on $\mathbb F_{2^r}\times\mathbb F_{2^r}$ and project its output linearly onto $m$ coordinates. The derivative in direction $(a,b)\ne(0,0)$ has linear part $(x,y)\mapsto bx+ay$, which is onto before projection. In the other range project the Gold map $x\mapsto x^3$ from $\mathbb F_{2^n}$ onto $m$ output coordinates. Its derivatives have fibers of size at most two, and projection merges at most $2^{n-m}$ of them. This attains the lower bound.

Consequently the optimum at $(n,n-2)$ for $n>5$ is **eight among quadratic maps**. In the range $n/2<m<n$, quadratic maps attain Nyberg's $2^{n-m}+2$ bound precisely on $m=n-1$. A map answering item 19 affirmatively would need at least one non-affine derivative. This does not settle either question without the quadratic hypothesis.

**Credit.** I use the standard derivative characterization and dimension restriction for vectorial bent functions, and the Gold projection method discussed by Carlet in §11.6.3. The project note assembles the exact restricted minimum for all input and output dimensions. No Lean certification is claimed.
