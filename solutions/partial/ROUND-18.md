# Round 18: Constant flats at two amplitudes and a partial-spread restriction

**Author: Luis Noguera.** The results below answer restricted cases of [Carlet's Chapter 13](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517). Neither question is marked fully answered.

## CAR-13.3.5: Exact guarantees when the Walsh support has size 4 or 16

For plateaued \(f:\mathbb F_2^n\to\mathbb F_2\) with \(s\) nonzero Walsh coefficients, let \(M_s(n)\) be the minimum, over such functions, of their largest constant affine-flat dimension. I obtain:
 
| \(s\) | Smallest possible \(n\), and its guarantee | Guarantee in all larger \(n\) |
|---|---|---|
| 4 | \(M_4(2)=1\) | \(M_4(n)=n-2\) for \(n\ge3\) |
| 16 | \(M_{16}(4)=2\) | \(M_{16}(n)=n-3\) for \(n\ge5\) |

The corresponding unnormalized Walsh amplitudes are \(2^{n-1}\) and \(2^{n-2}\). The size-4 case is proved without enumeration. The size-16 case uses an exact finite check plus a reduction valid for arbitrary \(n\).

### Reduction to an affine flat before making it constant

Translate the Walsh support by one of its elements, which replaces \(f\) by \(f+\ell\) for a linear form \(\ell\). If the translated support spans a \(d\)-dimensional space, the Walsh expansion makes \(f+\ell\) constant on the cosets of its annihilator. Thus \(f+\ell\) factors through a \(d\)-dimensional quotient, with the same **normalized** Walsh coefficients on its support. Affineness on a quotient flat lifts to affineness on its inverse image and survives adding \(\ell\) back. An affine restriction becomes constant on a subflat of codimension at most one.

If \(s=4\), the support is an affine plane. In fact the square of the sign function is one, so for each nonzero difference the signed convolution must vanish. A difference between two of the four distinct frequencies cannot be represented by just that unordered pair. The other pair is disjoint and has the same difference, so the four frequencies sum to zero. On the resulting two-dimensional quotient every function is affine on a line, which pulls back to an affine \((n-1)\)-flat. This gives a constant \((n-2)\)-flat. For \(n=2\), any Boolean function is constant on some two-point line.

For \(s=16\), [Tarannikov](https://doi.org/10.4213/dm65) proves that the affine support rank is \(4,5,\) or \(6\). On the quotient, pad with unused coordinates to get a six-variable function with Walsh amplitude 16. I check below that it is affine on a four-dimensional flat. Projecting that flat to the \(d\)-dimensional quotient loses at most \(6-d\) dimensions and preserves affineness because the padded function factors through the projection. Pulling the resulting flat back to the original space gives an affine flat of dimension at least \(n-2\), hence a constant flat of dimension at least \(n-3\). In \(n=4\) the function is bent and is a nondegenerate quadratic plus an affine term, so its maximum constant-flat dimension is exactly two.

### Finite verification in six variables

Every six-variable function with amplitude 16 has degree at most three. Its sign is a sum of Walsh characters with coefficients in \(\{0,\pm 1/4\}\). On every affine four-flat, summing the sign kills each nonconstant character and contributes a multiple of four for the others. The restriction therefore has even Hamming weight. This is precisely the vanishing of all fourth derivatives in independent directions, which implies the degree bound.

I use the six representatives of cubics modulo degree two in six variables: zero and the first five nonzero representatives in the [appendix of Carlet, Feukoua and Sălăgean](https://doi.org/10.1007/s10623-025-01702-z). I add all \(2^{15}\) homogeneous quadratic choices to each. Affine terms can be dropped because they permute the Walsh frequencies and leave the existence of an affine restriction unchanged. For each table I check the Walsh coefficients as integers, then test the cosets of each four-dimensional linear subspace for affineness, determining the affine candidate from its value at a base point and the four basis steps.

The [reproducible checker](round-18/check-sparse-affine-flats.js) processed all 196,608 tables and found 21,540 amplitude-16 candidates in the six representative slices. Every candidate had an affine four-flat. These are counts in the slices, not counts of equivalence classes or all six-variable functions. This finite check is not a Lean certificate.

### Matching examples

For \(r=1,2\), set \(q(x)=\sum_{i=1}^r x_{2i-1}x_{2i}\). On \(\mathbb F_2^{2r}\) it is bent and has largest constant-flat dimension \(r\). For \(n>2r\), take \(f(x)=q(x_1,\ldots,x_{2r})+x_{2r+1}\). Its support has size \(4^r\). If \(f\) is constant on an affine flat, its directional projection to the first \(2r\) coordinates is totally isotropic for the polar form of \(q\), so has dimension at most \(r\). The kernel of this projection on the flat lies in \(\{x_{2r+1}=0\}\) as a directional subspace and thus has dimension at most \(n-2r-1\). This gives the matching upper bound \(n-r-1\), attained by setting \(x_2=x_4=\cdots=x_{2r}=x_{2r+1}=0\). The general bent question and the amplitudes with larger spectral support remain pending.

## CAR-13.3.10: One or two replacements cannot keep the highest-degree part

Fix \(m\ge3\). Suppose two positive partial spreads in \(\mathbb F_2^{2m}\) have the same size and differ by replacing one or two members. If the replacements genuinely change the family, their two Boolean indicators have different degree-\(m\) parts. In particular, two distinct presentations whose functions both have degree below \(m\) cannot differ by such a replacement.

For an \(m\)-space \(L\), its indicator is the product of \(1+\ell_i\) for a basis of \(L^\perp\). Its degree-\(m\) part identifies with the decomposable \(m\)-vector \(\bigwedge_i\ell_i\) in the exterior algebra of the dual space. Terms involving repeated variables have smaller degree in the Boolean ring, so the top part agrees with the exterior product. The indicators of the family add over \(\mathbb F_2\), including at zero since \(2^{m-1}+1\) is odd. Cancel the common members. For one member, its exterior vector determines the annihilator, hence the original member.

For two members, their annihilators \(A,B\) are complementary, because the original members are complementary. For nonzero exterior generators \(\alpha\) on \(A\) and \(\beta\) on \(B\), the contraction \(\iota_v(\alpha+\beta)\) is zero or decomposable exactly when \(v\) annihilates at least one of \(A,B\). Indeed each nonzero summand is a decomposable \((m-1)\)-vector; if both are nonzero they have disjoint supporting subspaces of dimension \(m-1\). Their sum is not decomposable: the span of its one-form iterated contractions to vectors contains both supports, since one can extract each side using \(m-2\ge1\) covectors vanishing on the other side. A nonzero decomposable \((m-1)\)-vector instead has supporting dimension \(m-1\). The locus of zero or decomposable contractions therefore recovers the union of the annihilators of \(A\) and \(B\) in the original vector space. The maximal linear subspaces of that union are exactly its two components. This recovers the unordered pair of original members.

I credit Dillon's partial-spread construction; see [Kantor's account](https://pages.uoregon.edu/kantor/PAPERS/Bent%2BspreadsFinal.pdf) and the [existing incidence criterion](CAR-13.3.10/README.md). This excludes small replacement moves preserving the top part but does not determine the full degree spectrum.
