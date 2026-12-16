# CAR-13.4.2: An upper bound by packing Walsh information sets

**Project proof: Luis Noguera.** [Carlet, §13.4, item 2](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=518).

Let $0\le t<n$, $N=2^n$, $r=\sum_{j=0}^t\binom nj$, and set
$$ b=\left\lceil \frac{N}{\sum_{j=0}^{\min(2t,n)}\binom nj}\right\rceil,\qquad
I_b=\int_0^1|\cos(2\pi z)|^b\,dz.$$
Then the number of $t$-resilient functions satisfies
$$R(n,t)\le 2^N I_b^r.$$
For even $b=2j$ the scalar factor is $\binom{2j}{j}/4^j$; for odd $b$ it is equally explicit by the elementary cosine integral recurrence $I_b=(b-1)I_{b-2}/b$, starting from $I_0=1$ and $I_1=2/\pi$. One can replace $b$ by the size of any explicitly found packing of disjoint Hamming balls of radius $t$. This bounds all orders with no need to enumerate Boolean functions.

## Proof: disjoint bases give an anti-concentration factor

Encode a function by independent uniform signs $\epsilon_x$ and write $v_x=\big((-1)^{a\cdot x}\big)_{|a|\le t}\in\mathbb Z^r$. Resiliency is $\sum_x\epsilon_x v_x=0$. Discrete Fourier inversion bounds the probability of this condition by
$$
\int_{[0,1)^r}\prod_x |\cos(2\pi \langle v_x,\theta\rangle)|\,d\theta.
$$
The columns $v_x$ on the radius-$t$ Hamming ball about zero are an invertible square matrix over the reals. Indeed, the characters of weight at most $t$ span the real multilinear monomials of degree at most $t$ by $(1-2x_i)$ expansion; the matrix of monomials evaluated at zero-one vectors of weight at most $t$ is the subset-incidence matrix, triangular with ones on the diagonal. Translating a ball multiplies each Walsh row by a sign, so every radius-$t$ ball is another basis.

A maximal set of centers separated by more than $2t$ gives disjoint radius-$t$ balls and radius-$2t$ balls that cover the cube. Thus at least $b$ disjoint bases exist. Discard all the cosine factors outside any $b$ of these bases (they are at most one), group one product $G_i$ per basis, and apply Hölder with exponent $b$. The integer nonsingular matrix on each basis acts as a surjective homomorphism of tori and preserves normalized Haar measure under pushforward. Therefore
$$\int_{[0,1)^r}G_i(\theta)^b\,d\theta=I_b^r,$$
and the product of the Hölder factors is $I_b^r$. Multiplication by $2^N$ proves the bound. This reasoning works also at $b=1$.

For fixed $t$, $b$ grows as $2^{n-O_t(\log n)}$ and $I_b=O(b^{-1/2})$. The last estimate follows by bounding $\cos u\le e^{-u^2/2}$ on $[0,\pi/2]$ after integrating $(\log\cos u)'=-\tan u\le-u$. Hence
$$2^n-\log_2 R(n,t)\ge \tfrac12\,r n-O_t(r\log n).$$
This gives the leading loss in the fixed-order regime without a local limit theorem, though sharper asymptotic enumeration is known. At $t=0$, all singleton bases can be used, and the formula returns the exact balanced-function count.

**Credit and scope.** This uses standard Fourier inversion, Hölder, Walsh characters and the greedy Hamming packing argument. Denisov and [Canfield, Gao, Greenhill, McKay and Robinson](https://arxiv.org/abs/0909.3321) give the asymptotic benchmark; Carlet's chapter lists other finite bounds. My bound comes from packing integral Walsh bases and applies nonasymptotically. No claim is made that it beats all existing bounds at every parameter. Written proof; no new Lean certificate.
