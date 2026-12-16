# Round 15: Ten exact problem checks

I am Luis Noguera. I distinguish complete answers from restricted results and credit the source of each method below. The problem numbers refer to [Claude Carlet's chapter 13](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=515). No result in this round is claimed to have been newly certified in Lean.

| Item | Outcome |
|---|---|
| 13.7.6 | [Complete negative answer in every dimension](../ours/CAR-13.7.6/README.md). |
| 13.6.19 | Excluded all linear codimension-two projections of the inverse, not just quadratic maps. |
| 13.6.20 | Excluded inverse projections from attaining Nyberg's bound in a range of output dimensions. |
| 13.6.15 | No EA-inequivalent mate to the Gold cube with the same gamma function in dimensions 3–9. |
| 13.6.2 | Restricted exclusion with the Gold cube's prescribed affine derivative image sets. |
| 13.3.15 | No replacement through a single coset in a Kerdock code containing the first-order Reed–Muller code. |
| 13.3.18 | No symmetric example in any dimension above three. |
| 13.2.9 | A Walsh divisibility bound for part of the requested even-dimensional range; neither full range settled. |
| 13.4.4 | Monotonicity at the first three consecutive dimensions for each fixed strength; not the general conjecture. |
| 13.5.3 | Explicit uniform bound via a short Gauss-sum transfer; not a proof of closeness to the observed deficit. |

## 13.6.19 and 13.6.20: A whole output coset survives inversion

Let \(I(0)=0,\ I(x)=1/x\) over \(\mathbb F_{2^n}\) and let \(P\) be a surjective linear output map of kernel dimension \(r<n\). Take a coset \(C\) of \(\ker P\) avoiding zero. For \(a\ne0\), the equation \(D_a I(x)=b\) with \(b\in C\) and \(x\notin\{0,a\}\) reduces to
\[
(x/a)^2+x/a=1/(ab).
\]
The trace criterion for this quadratic gives two roots exactly when \(\mathrm{Tr}(a^{-1}b^{-1})=0\). If \(2^r<n\), the at most \(2^r\) homogeneous linear conditions \(\mathrm{Tr}(u/b)=0\) for \(b\in C\) admit \(u\ne0\). For \(a=1/u\), each of the \(2^r\) different \(b\)'s contributes two distinct points in one fiber of the projected derivative. Exceptional inputs \(x=0,a\) can only increase the count. Thus
\[
\delta(P\circ I)\ge 2^{r+1}.
\]
If \(n\) is odd, Nyberg's inverse has at most two preimages for any nonzero-direction derivative value (at \(b=1/a\) only the exceptional inputs contribute), so equality holds for odd \(n\). In particular \(r=2,\ n>5\) rules out a 6-uniform inverse projection for either parity. For \(r\ge2\) and \(2^r<n\) the lower bound is strictly greater than the requested Nyberg value \(2^r+2\) when that bound applies. This says nothing about arbitrary nonquadratic functions. I credit [Nyberg's inverse derivative calculation](https://doi.org/10.1007/3-540-48285-7_6) and use simultaneous trace orthogonality to put a full coset in one row.

## 13.6.15 and 13.6.2: Prescribed derivative hyperplanes for the Gold cube

For \(F(x)=x^3\), the affine derivative image for \(a\ne0\) is \(H_a=\{b:\mathrm{Tr}(a^{-3}b)=\mathrm{Tr}(1)\}\): scale by \(a\) and use that the image of \(y^2+y\) is the trace-zero hyperplane. Any \(G\) with the same \(\gamma\) has \(G=F+C\) where \(C\) is in the binary kernel of
\[
\mathrm{Tr}(a^{-3}(C(x)+C(x+a)))=0,\quad a\ne0.
\]
Conversely a kernel vector only gives containment in \(H_a\); equality requires injectivity on the pairs \(\{x,x+a\}\). This is the nonlinear condition that cannot be skipped.

For \(n=3,4,5,6,7,8,9\) the exact kernel dimensions were \(6,11,10,13,14,17,18\); the affine subspace dimensions were \(6,10,10,12,14,16,18\) respectively. In the even dimensions here there is just one nonaffine coset modulo affine solutions. A representative of each fails injectivity at \(a=1\), on the pairs \(\{0,1\},\{2,3\}\). Adding an affine kernel solution translates each row by a constant and cannot remove that collision. Thus for the cube in these seven dimensions, equal gamma implies that the difference is affine. The result also rules out nonquadratic crooked functions with exactly these particular affine image sets, not crooked functions with other sets or even the same normals but arbitrary offsets. I use [Gorodilova's differential-equivalence framework](https://eprint.iacr.org/2017/907) and the exact binary check linked below, which tests arbitrary tables, not just quadratic mates. The broader crooked problem is discussed by [Carlet and Thornburgh](https://arxiv.org/abs/2608.23888).

[Reproduce the ranks and collision checks with Node.js.](check-gold-gamma.js)

## 13.3.15: A single Kerdock coset cannot be replaced

Let \(q=2^n\), \(n\) even. A code formed by \(q/2\) cosets of \(\mathrm{RM}(1,n)\) via functions with pairwise bent differences gives \(q/2\) mutually unbiased bases of \(\mathbb R^q\): normalize the sign vectors of distinct linear translates of each representative. Include the standard coordinate basis to obtain \(q/2+1\) real mutually unbiased bases. This is the standard [Kerdock code setting in §6.1.22](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=280).

For an orthonormal basis \(B\), write \(D_B\) for the traceless symmetric matrices diagonal in that basis. Its dimension is \(q-1\); it is spanned by \(bb^\mathsf T-I/q\) for \(b\in B\). For unbiased bases these subspaces are orthogonal under the trace inner product. The \(q/2+1\) subspaces span the whole traceless symmetric space, since \((q/2+1)(q-1)=q(q+1)/2-1\). If the coordinate basis and all but one coset basis are retained, a replacement must occupy the identical orthogonal complement \(D_B\). This determines the basis lines: each rank-one orthogonal projector in \(D_B+\mathbb R I\) is a coordinate projector in \(B\). Hence the replacement is unchanged up to signs and permutation, which gives the identical coset. This eliminates one-coset switching while holding the rest fixed; it does not classify different Kerdock-parameter codes.

## 13.3.18: The symmetric subclass is impossible above dimension three

For a symmetric Boolean function and \(a=e_i+e_j\) with \(i\ne j\), \(D_a f=0\) on \(x_i+x_j=1\), since adding \(a\) is there a transposition. This hyperplane descends to an affine flat of dimension \(n-2\) in the quotient by \(\langle a\rangle\). The second-order condition makes the descended derivative bent: its derivative in every nonzero quotient direction is balanced. A bent function on \(d\) variables cannot be affine on a flat of dimension above \(d/2\); after subtracting an extension of the affine restriction, the sum of Walsh coefficients over the orthogonal space with the appropriate signs forces \(2^{\dim(\mathrm{flat})}\le 2^{d/2}\). With \(d=n-1\) the inequality fails for \(n>3\). I use the second-order bent derivative reduction from [Carlet et al.](https://doi.org/10.3934/amc.2017061). No exclusion for arbitrary nonsymmetric functions follows.

## 13.2.9: A universal even-dimensional divisibility increment

Let \(n\ge4\) be even, \(r=n/2\), and \(F:\mathbb F_2^n\to\mathbb F_2^m\). The parity of the Hamming weight of \(v\cdot F\) is \(v\cdot\sum_xF(x)\). In its kernel \(D\), every Walsh coefficient is divisible by four, since adding an affine form does not change Hamming-weight parity. If \(m\ge r+2\), then \(\dim D\ge r+1\), so its component system cannot be vectorial bent by the classical \(m\le n/2\) bound for perfect nonlinear binary maps. Some component in \(D\) therefore has a coefficient of magnitude strictly bigger than \(2^r\) by Parseval, hence at least \(2^r+4\). This proves \(\mathrm{NL}(F)\le 2^{n-1}-2^{r-1}-2\). The same conclusion holds when \(m=r+1\) if \(\sum_xF(x)=0\). This is an increment over the bare real-valued covering-radius bound under those conditions, not a claimed improvement over every published bound. It does not treat odd \(n\) or the boundary with nonzero total. See [Xu, Carlet, Mesnager and Wu](https://ieeexplore.ieee.org/document/8031071) for previous refinements.

## 13.4.4: The first monotonicity steps

For a binary simple orthogonal array of strength \(t\), a nonempty support has size a positive multiple of \(2^t\). At widths \(t,t+1\), the minimum is \(2^t\): take the full cube or the even-parity code, respectively. An array of index one with \(t+2\) columns and \(t\ge2\) is impossible. The first \(t\) columns identify rows with the binary \(t\)-cube. Each additional column must toggle whenever any one input bit is toggled, by projection onto that column and the other \(t-1\) original columns. Both additional columns are therefore parity plus constants and have a fixed sum, violating strength two. The same obstruction applies at any larger width. At width \(t+2\) the even-parity code achieves \(2^{t+1}\), so the next step to width \(t+3\) cannot decrease the minimum. This does not solve larger widths. The cases \(t=2,3\) in all widths are already handled by [Carlet, Kiss and Nagy](https://doi.org/10.1007/s10623-022-01105-4).

## 13.5.3: Uniform half-interval bound, with a remaining quantitative gap

Write \(q=2^n,\ L=q/2,\ N=q-1\) and \(S=\{\alpha,\ldots,\alpha^L\}\). Composition with \(x\mapsto x^j\), \(\gcd(j,N)=1\), simply replaces \(\alpha\) by another primitive element in the description of the preimage. For a nonzero additive character, the Fourier expansion of the interval in multiplicative characters bounds the absolute incomplete sum by
\[
\frac LN+\frac{\sqrt q}{N}\sum_{k=1}^{N-1}
  \left|\frac{\sin(\pi k L/N)}{\sin(\pi k/N)}\right|.
\]
The trivial multiplicative character contributes \(L/N\); all the others have Gauss-sum magnitude \(\sqrt q\), independent of the primitive element. The additive-character term at zero frequency in the Walsh transform vanishes since the indicator is balanced, and every other magnitude is twice the absolute incomplete sum. For \(n\ge8\), [Wang and Stănică, Theorem 3.3](https://faculty.nps.edu/pstanica/research/2018DCC_Wang-St%C4%83nic%C4%832018_ATrigonometricSumSharpEstimate.pdf), bounds the sine sum (length \(L\) or \(L-1\) gives the same absolute numerators). Even discarding their negative additive correction, this gives
\[
\mathrm{HNL}(1_S)> L-\frac LN-
\frac{\sqrt q}{\pi}\left(n\ln2+\gamma+\ln\frac8\pi\right).
\]
I credit their Gauss-sum and trigonometric estimate; the transfer is uniform over all exponents in the hyper-nonlinearity definition. The remaining issue in the question is whether the certified deficit can be brought closer to the observed one. Taking absolute values term by term discards the Gauss-sum phases and does not settle that issue.
