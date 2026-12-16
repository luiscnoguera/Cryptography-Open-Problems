# CAR-13.3.20: Plateauedness from parity of orthogonal flats

**Project proof: Luis Noguera.** Source: [Carlet, §13.3, item 20](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517). The requested comparison is with the geometric description of bent functions by weighted subspace indicators.

Let $f:V=\mathbb F_2^n\to\mathbb F_2$ and $g=(-1)^f$. For each integer $\lceil n/2\rceil\le j<n$, $f$ is plateaued with amplitude $2^j$ if and only if it admits the following geometric certificate:

1. An exact integer equality $g=\sum_i m_i\mathbf1_{b_i+L_i}$, where every $L_i$ has dimension $j$.
2. Exactly $2^{2(n-j)}$ points lie in an odd number of the orthogonal flats $L_i^\perp$ whose $m_i$ is odd. Equivalently, their symmetric difference has that cardinality. Repeated flats are counted with multiplicity.

The endpoint $j=n$ consists exactly of affine functions. No other amplitude is possible.

## Proof

Condition 1 is equivalent to divisibility of $W_f$ by $2^j$, by the [affine-flat lemma](../CAR-13.2.5/README.md). For any representation in condition 1, normalized Fourier coefficients are the integers
$$
h(a)=2^{-j}W_f(a)=\sum_i m_i(-1)^{a\cdot b_i}\mathbf1_{L_i^\perp}(a).
$$
Reducing modulo 2 removes **all translates** $b_i$: the odd positions of $h$ are exactly the symmetric difference in condition 2. This set does not depend on which representation was chosen.

Parseval, with $g(x)^2=1$ for every $x$, gives $\sum_a h(a)^2=2^{2(n-j)}$. An integer contributes at least one to this sum if it is odd, and at least zero otherwise, with equality only for $0,1,-1$. Thus the odd positions exhaust the energy exactly when $h(a)\in\{0,1,-1\}$ for every $a$. This proves both directions without requiring the orthogonal flats to be disjoint.

If the Walsh spectrum has a single nonzero magnitude $\lambda$, then Parseval gives $\lambda^2|\operatorname{supp}W_f|=2^{2n}$. Since the Walsh values are integers, $\lambda=2^j$; the support bound $|\operatorname{supp}W_f|\le2^n$ gives $j\ge\lceil n/2\rceil$. At $j=n$ the support consists of one point, so Fourier inversion gives a signed character and hence an affine $f$.

For example, in dimension 4 at $j=2$, the indicator of $\{0,e_1,e_2,e_3\}$ has Walsh coefficients divisible by 4, but $W_f(0)=8$. The representation in condition 1 therefore exists, yet parity cannot account for all the energy. This demonstrates why the geometric counting condition cannot be dropped.

**Credit and scope.** Carlet and Guillot's generalized partial-spread representation for bent functions (Theorem 17) motivates the weighted-flat representation; it is not assumed to hold verbatim for arbitrary plateaued functions. [Carlet and Prouff](https://iacr.org/archive/fse2003/28870057/28870057.pdf) also gave prior derivative-based characterizations. My write-up supplies the fixed-dimension affine-flat certificate with a single parity-cardinality test for all amplitudes. It is an equivalence, not a classification of affine-equivalence orbits and not a claim of historical priority. This is a complete written proof, not a new Lean certificate.
