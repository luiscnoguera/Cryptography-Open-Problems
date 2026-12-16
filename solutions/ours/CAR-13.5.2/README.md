# CAR-13.5.2: Upper counts from local affine spans

**Project proof: Luis Noguera.** [Carlet, §13.5, item 2](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=518).

Write d = ceil(n/2)-1. When d = 0 the exact number of maximum-immunity functions is 2^(2^n)-2. The following recurrence for d >= 1 applies to both parities and improves strictly on imposing only the global weight interval.

Write $D(k,j)=\sum_{i=0}^j\binom ki$. On a codimension-$\ell$ affine block, each color must determine degree $d-\ell$ for $0\le\ell\le d$. Otherwise a nonzero local annihilator extends in affine coordinates and, multiplied by the block's indicator of degree $\ell$, is a nonzero global annihilator of degree at most $d$. Thus the support size must be between $D(n-\ell,d-\ell)$ and $2^{n-\ell}-D(n-\ell,d-\ell)$. At depth $d-1$, each color must affinely span its block, since a proper affine span lies in the zeros of a nonzero affine polynomial.

Let $S_k(j)$ count $j$-element subsets affinely spanning the $k$-cube, and put $S_k(0)=0$. Counting nonempty sets by their unique affine span gives, for $j\ge1$,
$$S_k(j)=\binom{2^k}{j}-\sum_{i<k}2^{k-i}{k\brack i}_2 S_i(j),$$
where the bracket is a Gaussian binomial coefficient. At $k=0$, just $S_0(1)=1$ is nonzero.

Split the cube along the first $d-1$ coordinates. For each leaf put $U_{d-1}(w)=\min(S_{n-d+1}(w),S_{n-d+1}(2^{n-d+1}-w))$, an upper bound on assignments with both colors spanning. Work up from the leaves: at depth $\ell$ put $U_\ell(w)=0$ outside the local weight interval, and otherwise
$$U_\ell(w)=\sum_{j=0}^w U_{\ell+1}(j)U_{\ell+1}(w-j).$$
The upper bound is $\sum_w U_0(w)$. The child counts convolve because the blocks are disjoint, and dropping the other affine restrictions only enlarges the count. This uses a polynomial number of arithmetic operations in the truth-table length, not enumeration of all functions.

The bound is at most the sum of binomial coefficients in the global weight interval. It is strictly smaller: for $d=1$, a balanced affine hyperplane is in the global interval but rejected by the span test. For $d>1$, a globally balanced table can be monochromatic on a leaf and is rejected. This applies also in odd dimension, when the global interval contains only the balanced weight.

**Credit and scope.** This uses the standard annihilator and Reed–Muller evaluation description summarized by Carlet. The contribution is the finite weighted recurrence imposing local span constraints before counting. It is an upper bound, not an exact enumeration or a claim to beat every other bound. Written proof, not a new Lean certificate.
