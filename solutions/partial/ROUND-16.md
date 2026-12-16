# Round 16: Quotient witnesses and reduced Walsh constraints

The [positive answer to CAR-13.6.19](../ours/CAR-13.6.19/README.md) uses a 2-dimensional quotient of a published APN graph, with the input coordinates chosen only afterwards. For CAR-13.6.20 the new entry is exactly \((n,m)=(6,4)\); the arbitrary-pair classification remains open.

## The same quotient screen in seven variables

I tested five APN graphs over \(\mathbb F_{128}\) represented by exponent sets \(\{34,18,5\}\), \(\{20,6,3\}\), \(\{66,34,20,17,3\}\), \(\{3,5,6,12,33,34\}\) and \(\{3,9,18,66\}\) using \(x^7+x+1\) for the binary field coordinates. I credit [Calderini's Table 2](https://eprint.iacr.org/2019/369.pdf#page=13) and [Yu et al., Table 1](https://doi.org/10.1016/j.ffa.2020.101733) for the seed families. I checked distinct unordered pair sums before applying the screen. For each graph, all 5,720,715 two-dimensional subspaces avoiding its difference set were tested; each had a complete affine translate in that difference set. Thus no CCZ rearrangement of **these five graphs** can yield a 6-uniform (7,5) function by the same output projection. This does not exclude the other APN graphs or other constructions.

## CAR-13.6.15 and 13.6.2: all Gold exponents through dimension 15

For \(F(x)=x^d\), \(d=1+2^r\) with \(\gcd(r,n)=1\), the prescribed affine derivative hyperplane condition for \(F+C\) is \(\mathrm{Tr}(a^{-d}(C(x+a)+C(x)))=0\). Write \(C=\sum_i c_iX^i\) in the reduced univariate basis and set \(x=ay\). For each residue \(k\) modulo \(N=2^n-1\), take the coefficient of \(a^k\) after expanding the trace. It is
\[
\sum_{j=0}^{n-1}c_{i_j}^{\,2^j}\big((y+1)^{e_j}+y^{e_j}\big),
\qquad e_j=[k+(2^j d)]_{1:N},\qquad i_j=[2^{-j}e_j]_{1:N}.
\]
Here \([\,]_{1:N}\) uses \(N\), not zero, for a positive exponent divisible by \(N\); the constant term in \(C\) cancels. A polynomial in \(a\) of degree below \(N\) vanishing at all nonzero \(a\) has all these coefficients zero. The polynomial in \(y\) has degree below \(2^n\), so it too vanishes coefficientwise. Each column is the indicator of the proper binary submasks of \(e_j\). This yields at most \(n\) columns per residue. It is enough to test one residue in each doubling orbit: applying field squaring to the coefficient as a function of \(y\) gives the next residue relation. As the rows are binary, their kernel has the same pivot structure over the field; a coordinate zero on the binary kernel is zero on every field-valued solution, even before imposing Frobenius compatibility of repeated \(i_j\).

Across 35 Gold cases (18,283 residue systems), covering every \(3\le n\le15\) and every Gold exponent up to \(r\leftrightarrow n-r\), the exact column check forces all positive nonlinear exponents of \(C\), other than possibly \(d\), to vanish. The reflection \(r\leftrightarrow n-r\) is an output Frobenius power. In the residue \(k=0\) only \(i_j=d\) is involved; the coefficients of the singleton submasks force \(c_d^{2^j}\) constant as \(j\) runs along the cycle of step \(r\). Hence \(c_d\in\mathbb F_2\), and the constant coefficient forces \(n c_d=0\) in \(\mathbb F_2\). If \(c_d=1\), \(F+C\) is affine and cannot be APN in these dimensions. Therefore all actual equal-gamma mates of these Gold maps differ by affine terms. The result does not cover arbitrary APN functions or arbitrary crooked derivative normals. I credit [Gorodilova's differential-equivalence framework](https://eprint.iacr.org/2017/907); the contribution is reduction to small binary coefficient systems instead of whole truth-table systems.

## CAR-13.3.19: a finite family of norm lifts excluded

Consider a field of dimension \(m\) and a Boolean base function on \(\mathbb F_2^{m-2}\times\mathbb F_2^2\) of the form \(g(x,y)=x\cdot\phi(y)+h(y)\), where \(\phi\) takes four distinct nonzero values. In the additive frequency space its support consists of four distinct cosets of a binary two-dimensional subspace \(W\), none containing zero. On each coset the signs of the coefficients give one of the four characters of \(W\), each used once, multiplied by one of four independent signs. This describes every such splitting of the frequency space: changing a coset representative only changes a constant sign. Conversely for the exclusion it is enough to allow all \(4!\) character assignments and \(2^3\) sign choices modulo global negation, whether or not a particular coordinate realization was specified.

I used [Dillon's criterion as presented by Carlet](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=253): the inverse-frequency Walsh values must still be the Walsh transform of a Boolean function. First screen the reciprocal support by requiring its vector sum to be zero and an even number of unordered pairs at every nonzero difference. These conditions follow by reducing the Walsh autocorrelation modulo two, as in the [previous odd-layer argument](CAR-13.3.19/README.md). Then test the remaining sign arrangements by exact Fourier inversion. The target absolute character sum is \(4\), because the Walsh magnitude is \(2^{m-2}\). Results:

| Base dimension | Planes | Supports passing reciprocal sum | Also passing pair parity | Sign patterns with a Boolean inverse |
|---:|---:|---:|---:|---:|
| 6 | 651 | 13,545 | 63 | 0 of 12,096 |
| 7 | 2,667 | 653,415 | 0 | 0 |

Thus these particular injective two-selector norm bases give no witness in ambient dimensions 12 and 14. General cubic bases and larger dimensions are not excluded. This is a finite mathematical check, not a Lean result.
