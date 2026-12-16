# CAR-13.2.10: A plane-incidence classification of the Walsh moment equality

**Project proof: Luis Noguera.** [Carlet, §13.2, item 10](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=516).

Let $V=\mathbb F_2^n$ and $N=2^n$. An affine plane means a two-dimensional affine subspace. For a scalar Boolean function, call a plane odd if the XOR of its four values is 1. Write $A$ for the number of odd planes, and $B$ for the number of odd planes through the origin. Then the full scalar class in the question is characterized by the integer test
$$4 A=N B.$$
In particular, if the moment equality holds, its sign is forced to be $(-1)^{f(0)}$. This is a condition on just one distinguished vertex: it has the same odd-plane incidence as the average vertex. It does not require constant incidence at every vertex.

For a vectorial function $F:V\to\mathbb F_2^m$, color each affine plane by the XOR of its four output vectors. Let $A_z$ count all planes of color $z$ and $B_z$ count those of color $z$ through the origin. Allowing the sign in the question to depend on the component, the entire vectorial class is characterized by
$$4A_z=N B_z\qquad\text{for every output color }z.$$
The sign at component $v$ is necessarily $(-1)^{v\cdot F(0)}$. If a single common sign is required for every $v$ including zero, it must be plus and one adds the condition $F(0)=0$.

## Scalar proof

Put $s(x)=(-1)^{f(x)}$ and let $b_x$ be the number of odd planes through $x$. The signed second-derivative sum is
$$
C(x)=\sum_{a,b\in V}s(x)s(x+a)s(x+b)s(x+a+b)=N^2-12b_x.
$$
Every odd plane is represented by six ordered independent direction pairs at each of its vertices. Each contributes a loss of two relative to the all-positive sum. Dependent pairs contribute $+1$. Orthogonality, applied to the cubic and quartic powers of $W_f$, gives
$$\sum_u W_f(u)^3=Ns(0)C(0),\qquad \sum_u W_f(u)^4=N\sum_x C(x).$$
Indeed, the cubic expansion selects triples with sum zero, and the quartic selects quadruples with sum zero; the parametrizations are $(0,a,b,a+b)$ with the extra factor $s(0)$ in $C(0)$, and $(x,x+a,x+b,x+a+b)$ in the quartic case.

The question asks whether the mean of $C(x)$ equals $C(0)$ or $-C(0)$. The second option would imply $\sum_x b_x+N b_0=N^3/6$, impossible because $N$ is a power of two. Thus only the first is possible, and it is equivalent to $\sum_x b_x=N b_0$. Every odd plane has four vertices, giving $4A=NB$. This derivation includes dimensions below two, where the plane sets are empty.

## Vectorial proof

For component $v\cdot F$, the scalar criterion says $\sum_{z:v\cdot z=1}(4A_z-NB_z)=0$. The total $\sum_z(4A_z-NB_z)$ vanishes by counting all plane/vertex incidences; translating planes shows that every vertex has the same number of all planes through it. Therefore all output-character sums of $z\mapsto4A_z-NB_z$ vanish, and Fourier inversion on the output space gives $4A_z=NB_z$ for each $z$. The converse follows by summing over the odd colors for each component.

## The criterion is weaker than plateauedness

For one exact five-variable example, label inputs by their binary integers and take the support
$$\{0,1,2,3,4,7,8,11,12,14,17,18,20,21,25,28,29,30\}.$$
It has 608 odd planes, of which 76 contain zero. Its third and fourth Walsh moment sums are $-3584$ and $114688=32\cdot3584$; its nonzero magnitudes include 4, 8, 12 and 16. These finite values follow from the ordinary Walsh sums on the listed support, so the example is not plateaued.

**Credit and scope.** Carlet and Emmanuel Prouff used signed second derivatives to characterize plateaued functions; Carlet's book lists the all-translates moment identity. The project derivation solves the single-point, either-sign equality by an incidence criterion, rules out the opposite relative sign by divisibility, and combines the vectorial conditions into a single color-distribution test. Written proof; no new Lean certificate.
