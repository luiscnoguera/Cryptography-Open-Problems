# CAR-13.5.1: Lower counts for maximum algebraic immunity

**Project proof: Luis Noguera.** [Carlet, §13.5, item 1](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=518).

Let $M_n$ count Boolean functions of algebraic immunity $\lceil n/2\rceil$. Then
$$
M_{2r+1}\ge4^{\binom{2r}{r}},\qquad
M_{2r}\ge14^{\binom{2r-2}{r-1}}5^{\binom{2r-2}{r-2}+\binom{2r-2}{r}}\quad(r\ge1).
$$
Binomial coefficients outside their usual range are zero. In dimension one $M_1=2$.

Call a set determining for degree $j$ if the only Boolean polynomial of degree at most $j$ vanishing throughout it is zero. For $j<0$ every set qualifies. A function has immunity at least $d+1$ precisely when its two color classes both determine degree $d$.

Split the variables as $x\in\mathbb F_2^p$, $z\in\mathbb F_2^k$. For each $x$, choose a support fiber $A_x$ determining for degree $d-|x|$, with complement determining for $d-p+|x|$. These choices can be independent. Indeed, expand a polynomial vanishing on the support as $g(x,z)=\sum_I x^I g_I(z)$ with $\deg g_I\le d-|I|$. At $x=\mathbf1_I$ all terms indexed by proper subsets of $I$ have already vanished by induction. Thus $g_I$ vanishes on $A_{\mathbf1_I}$ and is zero. For a polynomial vanishing on the complement use the same proof after substituting $x\mapsto\mathbf1+x$, which preserves degree and exchanges $|x|$ and $p-|x|$.

Take $k=2$. A set determines degree zero when nonempty, degree one when it has at least three points (any three affinely span the binary plane), and degree two when it is the full plane. For $n=2r+1$, use $p=2r-1,d=r$. At weight $r-1$ the two degree thresholds are 1 and 0, so the support fiber must have three points. At weight $r$ it must have one. Both give four choices per fiber; the other fibers are forced. The two layer multiplicities sum to $\binom{2r}{r}$.

For $n=2r$, use $p=2r-2,d=r-1$. At weight $r-1$ both thresholds are zero, allowing the 14 nonempty proper subsets. At weight $r-2$ or $r$, one color must have three or four points and the other is unrestricted, giving five choices. Other fibers are forced. Different choices give different supports. The standard upper bound $\lceil n/2\rceil$ for immunity shows all the counted functions have the claimed maximum.

**Credit and scope.** The determining-set interpretation and majority-function approach are classical; the book credits the general immunity upper bound to Courtois and Meier. [Li, Yang and Kan](https://doi.org/10.1587/transfun.E93.A.640) give prior even-dimensional counting constructions. This project proof uses triangular elimination with independent two-coordinate fibers. No claim is made that these bounds dominate every published bound. Written proof, not a new Lean certificate.
