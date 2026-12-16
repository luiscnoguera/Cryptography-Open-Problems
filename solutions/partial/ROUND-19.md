# Round 19: Constant-flat additivity and two exact cases

**Author: Luis Noguera.** These are restricted answers to [CAR-13.3.5](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517). The general question remains pending.

## Adding a nondegenerate quadratic shifts both flat dimensions exactly

Write \(c(f)\) for the largest dimension of an affine flat on which \(f\) is constant, and \(w(f)\) for the corresponding largest dimension on which \(f\) is affine. For an arbitrary Boolean function \(f\) and a nondegenerate quadratic \(q\) in \(2r\) variables, I obtain
\[
c(f\oplus q)=c(f)+r,\qquad w(f\oplus q)=w(f)+r,
\]
where \((f\oplus q)(x,y)=f(x)+q(y)\) on disjoint variables. The underlying argument is symplectic reduction. The classic [Canteaut–Daum–Dobbertin–Leander normality transfer](https://www.rocq.inria.fr/secret/Anne.Canteaut/Publications/Canteaut_et_al06.pdf) already shows preservation of nonnormality and non-weak-normality for bent functions; I state the dimension identities for arbitrary \(f\), without a novelty claim.

First, on any affine space of dimension \(p\), a quadratic of polar rank \(2s\) has a constant flat of dimension at least \(p-s-1\). To see this, take a linear maximal isotropic subspace for the polar form, of dimension \(p-s\). The restriction of the quadratic to its translate is affine, and at most one further linear equation makes it constant. If the quadratic is constant on every coset of its polar radical, the bound improves to \(p-s\): after factoring out the radical, pick a Lagrangian direction. On its translates the linear parts vary over all linear forms on that direction by nondegeneracy, so one translate is constant. This last argument also gives \(c(q)=w(q)=r\), with the opposite bound given by isotropy.

The product of constant flats yields \(c(f\oplus q)\ge c(f)+r\). For the reverse, let \(S\) be a constant flat for \(f\oplus q\), let \(P\) be its affine projection onto the \(x\)-space and let \(L\) be the kernel of its directional projection, regarded as a subspace of the \(y\)-space. Fix \((x_0,y_0)\in S\) and put \(\ell=\dim L\). Constancy along \(L\) implies that \(L\) is isotropic and that every \(y-y_0\) for \((x,y)\in S\) lies in \(L^\perp\). Indeed, subtract the equations \(q(y+l)=q(y)\) and \(q(y_0+l)=q(y_0)\) to get \(B(y-y_0,l)=0\).

The quadratic \(q(y_0+z)+q(y_0)\) on \(L^\perp\) is invariant under \(L\) and descends to a nondegenerate quadratic on \(L^\perp/L\), of dimension \(2(r-\ell)\). The class of \(y-y_0\) there is an affine function of \(x\in P\); constancy on \(S\) says that \(f|_P\) agrees, up to a constant, with the pullback of this quotient quadratic. If the pullback rank is at most \(2(r-\ell)-2\), the first quadratic bound above gives \(c(f)\ge\dim P-(r-\ell)\). If the rank is \(2(r-\ell)\), the map onto the quotient is surjective, its kernel is exactly the polar radical of the pullback, and the improved bound gives the same inequality. This includes a zero-dimensional quotient. Since \(\dim S=\dim P+\ell\), this proves \(c(f\oplus q)\le c(f)+r\).

Finally \(w(f)\) is the maximum of \(c(f+h)\) over ambient affine forms \(h\): an affine restriction can be made constant by extending its affine description. Any affine form on the product splits into one on each factor. Adding the second summand to \(q\) preserves polar nondegeneracy, so the constant-flat identity gives the identity for \(w\) as well.

The [checker](round-19/check-bent-8-and-lifts.js) independently tests both identities for every Boolean table in zero through three variables with the two-variable quadratic. This is a regression check, not the proof or a Lean certificate.

## Exact minimum for bent functions in dimension eight

The minimum largest constant-flat dimension is **three**. [Gillot, Langevin and Polujan](https://arxiv.org/abs/2504.21779) prove that every bent function in eight variables is affine on some four-flat. It is therefore constant on at least a three-flat. [Polujan et al., Example 2.2](https://boolean.w.uib.no/files/2023/08/BFA2023_paper_10.pdf) supply a bent function with no constant four-flat.

I reconstructed that published counterexample directly from its eight partial-spread components. The same checker verifies all 256 Walsh magnitudes, then tests all 3,212,592 affine four-flats: there are 348 affine restrictions but no constant ones. Exactly 21,668 affine three-flats are constant. By the additivity identity, appending a quadratic on \(2r\) variables to this specific example produces functions with largest constant-flat dimension exactly \(3+r\); this is an upper bound for the unrestricted minimum in those larger dimensions, not an equality claim for the unrestricted minimum.

## Exact guarantee for the 64-support class with a spectral period

Let the normalized Walsh coefficients of \(f\) lie in \(\{0,\pm 1/8\}\), with support \(S\) of size 64. Suppose \(S+a=S\) for some \(a\ne0\). Then, for \(n\ge7\), the minimum largest constant-flat dimension in this subclass is **\(n-4\)**.

Restrict the input to either hyperplane \(\langle a,x\rangle=b\). The normalized coefficients on that hyperplane combine the original coefficients in frequency pairs \(\{u,u+a\}\), up to a character sign from choosing the origin. Because both entries of each nonempty pair are present, the new coefficients have magnitudes zero or \(1/4\). Parseval forces exactly 16 nonzero coefficients. The [sharp 16-support result](ROUND-18.md) therefore gives a constant flat of dimension \((n-1)-3=n-4\) in either hyperplane.

The example \(x_1x_2+x_3x_4+x_5x_6+x_7\) with unused extra coordinates has support an affine six-space, hence has nonzero spectral periods. Its largest constant-flat dimension is \(n-4\): the linear term on the last \(n-6\) coordinates has largest constant flat of dimension \(n-7\), and the rank-six quadratic adds three by the identity above. This proves sharpness in the periodic subclass. It does not cover 64-point supports with no nonzero translation period, nor larger arbitrary supports.
