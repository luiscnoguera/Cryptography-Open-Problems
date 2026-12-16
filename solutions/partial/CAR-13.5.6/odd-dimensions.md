# CAR-13.5.6: Odd-dimensional transfer and construction obstructions

**Author of this reconstruction: Luis Noguera.** This follows the [exact even-dimensional result](even-dimensions.md). I obtain an unconditional improvement to the previous odd-dimensional lower bound and identify why several natural ways to append variables cannot settle the odd case. Arbitrary odd-dimensional optima are not determined here.

## Improved lower bound at optimal immunity

Let \(n=2m+1\), \(q=2^n\), \(L=q/2\), and let \(\alpha\) generate \(\mathbb F_q^\times\). Take \(f\) to be the indicator of \(\{\alpha,\ldots,\alpha^L\}\). This is the Carlet–Feng family. Its optimal immunity has a short interpolation proof that does not require the even-dimensional carry count.

A polynomial of Boolean degree at most \(m\), in reduced field-power form, has at most \(L\) allowed exponents of binary weight at most \(m\): complementation pairs them with exponents of weight at least \(m+1\). The degree characterization follows by expanding each power as a product of Frobenius powers and comparing dimensions. Evaluation on \(L\) consecutive powers of \(\alpha\) is injective on the allowed terms: the resulting matrix is Vandermonde on the distinct values \(\alpha^i\), up to column scalings. This rules out any nonzero annihilator of the one set of degree at most \(m\). On the zero set evaluation at zero removes the constant term, and the other \(L-1\) zero points are again consecutive powers. This rules out a low-degree annihilator of the zero set too. Thus \(\mathrm{AI}(f)=m+1\).

The [completed Fourier estimate](../CAR-13.5.3-completed-tail.md) applies to this support. Ordinary nonlinearity is at least hyper-nonlinearity, so
\[
 \max_{\mathrm{AI}(g)=m+1}\mathrm{NL}(g)
 \ \ge\ \frac q2-\frac{\sqrt q}{2\pi}\log q-O(\sqrt q).
\]
The improvement is in the leading constant of the certified deficit bound, not a proof that the family is optimal. I credit [Carlet and Feng, ASIACRYPT 2008](https://doi.org/10.1007/978-3-540-89255-7_26) for the construction and its optimal immunity.

## When adding one quadratic pair preserves immunity rather than raising it

Let \(f\) have \(2m+1\) inputs and optimal immunity \(d=m+1\). For \(F(x,u,v)=f(x)+uv\), the maximum Walsh magnitude doubles. But
\[
 \mathrm{AI}(F)=d
 \quad\Longleftrightarrow\quad
 \exists\,0\ne p,\quad\deg p\le d-2,\quad \deg(fp)\le d .
\]
Otherwise \(\mathrm{AI}(F)=d+1\). The degree condition is an exact obstruction to a transfer that preserves optimal immunity.

Specializing a nonzero annihilator to a slice where it stays nonzero shows \(\mathrm{AI}(F)\ge d\). Write a possible degree-at-most-\(d\) polynomial vanishing on \(F=c\) as \(h_0+uh_1+vh_2+uvp\). The slices \((0,0),(1,0),(0,1)\) show that \(h_0,h_0+h_1,h_0+h_2\) all vanish on \(f=c\). Therefore \(h_1,h_2\) vanish there and are zero because their degrees are below \(d\). At the last slice \(h_0+p\) vanishes on \(f=c+1\). Thus \(h_0=(f+c)p\) pointwise, and any nonzero witness has \(p\ne0\). This gives the two stated degree conditions. Conversely \(p(F+c)\) gives a nonzero annihilator of degree at most \(d\). The unconditional upper bound in dimension \(2m+3\) is \(d+1\), proving the alternative. See [direct-sum immunity results](https://eprint.iacr.org/2021/665) for the broader setting; the argument here is the exact test for one quadratic pair.

For example [Dalai, Gupta and Maitra, §4.1](https://yunes.informatique.univ-paris-diderot.fr/raw/bfca/books/BFCA06.pdf#page=132) report a nonzero linear multiplier \(p\) with \(\deg(fp)=4\) for each of twelve seven-variable rotation-symmetric witnesses they studied with immunity four and nonlinearity 56. The criterion proves that adding a quadratic pair to any of those witnesses leaves immunity at four, not the required five in dimension nine. It does not exclude other nine-variable constructions.

## Optimal immunity forces many nonaffine slices

Let \(m\ge4\), split the \(2m+1\) variables as \(x\in\mathbb F_2^m,\ y\in\mathbb F_2^{m+1}\), and suppose \(F\) has optimal immunity \(m+1\). Then at least
\[
2^{m+1}-m(m+2)-3
\]
of the \(y\)-slices must be nonaffine in \(x\). In particular, no entirely affine-slice Maiorana–McFarland construction on this split reaches optimal immunity in dimension at least nine.

At most two slices can be constant: otherwise two have the same constant value, and the indicator of their two-point affine line in \(y\) has degree \(m\), is nonzero, and vanishes on the opposite level. Let \(T\) consist of the affine slices \(F(x,y)=x\cdot\pi(y)+g(y)\) with \(\pi(y)\ne0\). Fix either level \(c\), choose a scalar \(u(y)\) supported on \(T\), and put \(A_j=u\pi_j,\ B=u(g+c)\) there and zero elsewhere. The polynomial \(H(x,y)=x\cdot A(y)+B(y)\) vanishes on \(F=c\). Force degree at most \(m\) by requiring \(\deg A_j\le m-1\) and \(\deg B\le m\). In \(m+1\) variables the former imposes at most \(m+2\) homogeneous linear conditions per component (degrees \(m\) and \(m+1\)), the latter at most one. If \(|T|>m(m+2)+1\), a nonzero \(u\) satisfies the entire system. Then \(H\ne0\), since a nonzero value of \(u\) occurs at a nonzero slope. Counting the constant slices gives the bound.

A separate obstruction applies to concatenating two \(2m\)-variable bent functions along one selector bit. If their one sets are nested (or their zero sets are nested), the larger set has at most \(2^{2m-1}+2^{m-1}\) points. There are \(2^{2m-1}+\binom{2m}{m}/2\) monomials of degree at most \(m\), more than this bound when \(m\ge2\), because \(\binom{2m}{m}>2^m\) (the selections picking one from each of \(m\) pairs already number \(2^m\), and there are others). Hence a nonzero degree-at-most-\(m\) polynomial vanishes on the union. Independent of the selector it annihilates the combined function on that level. This rules out merely adding one whole spread ray on the other slice.

These are written mathematical arguments, not numerical exclusions or Lean certificates. The odd optimum remains unknown in general; already in dimension nine the unrestricted balanced nonlinearity problem is a separate gap.
