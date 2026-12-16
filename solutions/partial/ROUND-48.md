# Round 48 — Spectral obstruction to nonquadratic Kerdock completions

**Written project proof: Luis Noguera.** Partial result for CAR-13.3.15. No catalog closure, no Lean certificate, no priority assertion.

## Verified literature boundary

[Cohn, de Laat and Leijenhorst, arXiv:2403.16874v2, revised December 4, 2026](https://arxiv.org/abs/2403.16874v2), Theorems 5.1–5.3, establish uniqueness up to equivalence of the binary codes with parameters (16,256,6) (using the earlier Nordstrom–Robinson uniqueness) and (64,4096,28). Their exact three-point semidefinite bounds prove optimality at lengths 64, 256 and 1024. Section 5 explicitly distinguishes the unresolved uniqueness at length 256 from the known inequivalent generalized Kerdock codes at length 1024. The latter are not by themselves examples outside RM(2,n).

For lengths 256 and 1024 their results also force an arbitrary binary code at the Kerdock parameters to be self-complementary. Indeed, embed its sign vectors on the unit sphere and adjoin the positive and negative coordinate vectors. The resulting code attains the three-point bound with maximum inner product at most \(1/\sqrt N\). By the equality analysis in Section 3, its off-diagonal inner products belong to \(\{-1,-1/\sqrt N,0,1/\sqrt N\}\). Any absent antipode could then be added without increasing the maximum inner product, contradicting the bound. Removing the coordinate vectors leaves an antipodal sign code, and Round 22 applies. This is a deduction from the published results, not an independent SDP certificate.

Consequently the first unresolved nonquadratic candidate has length at least 256, and at lengths 256 and 1024 the question can be restricted to complete real mutually unbiased basis configurations without an extra self-complementarity assumption.

## New theorem: replacing seven entire cosets cannot give nonquadratic words

Let \(V=\mathbb F_2^n\), \(n\ge6\) even, \(N=2^n\). Let \(q_1,\ldots,q_{N/2}\) be quadratic representatives of a Kerdock code, so \(q_i+q_j\) is bent for all distinct \(i,j\). Write \(B_i\) for the linear map representing the alternating polar form of \(q_i\), via a fixed binary dot product.

For any Boolean function \(f\), let
\[
 b(f)=\#\{i:f+q_i\text{ is not bent}\}.
\]
If \(\deg f=d\ge3\), then \(b(f)\ge 2^{d-1}\). Moreover, if \(d=3\), then
\[
 b(f)\ge \min\left(16,\left\lceil\frac{1+\sqrt{1+6N}}2\right\rceil\right).
\]
In particular every nonquadratic function has \(b(f)\ge8\) for \(n\ge6\). For a cubic at \(n\ge8\) the bound is \(b(f)\ge16\).

Thus an arbitrary code of the Kerdock size and distance retaining all but at most seven complete cosets of a quadratic Kerdock code necessarily lies inside the original RM(2,n). A nonquadratic completion cannot be obtained by replacing those seven cosets, even by a set that is not a union of cosets or is not self-complementary.

### Proof: exact derivative support reduction

For \(a\ne0\), the values \(B_i a\) lie in \(a^\perp\). They are all distinct since \(B_i+B_j\) is nonsingular, so they exhaust \(a^\perp\), which has \(N/2\) elements.

Write \(W_{D_a f}\) for the Walsh spectrum of the derivative. Its support lies in \(a^\perp\) because the derivative is invariant under translation by \(a\). The derivative of \(q_i\) is the linear form \(x\mapsto B_i a\cdot x\) plus a constant. Hence the zero-frequency Walsh value of \(D_a(f+q_i)\) is, up to sign, \(W_{D_a f}(B_i a)\). Bentness of \(f+q_i\) implies that this vanishes for every nonzero \(a\). It follows that
\[
 \operatorname{supp}W_{D_a f}\subseteq\{B_i a:f+q_i\text{ not bent}\},\qquad
 |\operatorname{supp}W_{D_a f}|\le b(f).
\]

If a Boolean function has algebraic degree \(e\ge2\), restricting to the variables of a highest-degree monomial and setting the remaining coordinates to zero gives a table on \(e\) variables with odd weight. All its Walsh coefficients are \(2\bmod4\), hence nonzero. Restriction of a sign function to a coordinate subcube merges Fourier frequencies and cannot increase Fourier support size. Thus the original function has at least \(2^e\) nonzero coefficients. For \(f\) of degree \(d\), differentiating in a coordinate of a degree-\(d\) monomial gives a derivative of degree \(d-1\). The support bound proves \(b(f)\ge2^{d-1}\).

### Proof: cubic rigidity and incidence counting

Assume \(f\) has degree three and \(b(f)<16\). Let \(T\) be its alternating trilinear third derivative. The polar form of \(D_a f\) is \(T(a,\cdot,\cdot)\). A quadratic with polar rank \(r\) has Walsh support of size \(2^r\) (sum first over the radical, then use the nondegenerate quotient). Therefore every contraction of \(T\) has rank zero or two.

Such a nonzero \(T\) must be a volume form on a three-dimensional quotient. To prove this, choose \(e_1,e_2,e_3\) with \(T(e_1,e_2,e_3)=1\). Let \(E=\langle e_1,e_2,e_3\rangle\), and let \(L\) be the common kernel of the three linear functionals \(T(e_i,e_j,\cdot)\), \(i<j\). Their restrictions to \(E\) are independent, so \(V=E\oplus L\). All terms involving two elements of \(E\) and one of \(L\) vanish. For each \(i\), the contraction \(T(e_i,\cdot,\cdot)\) already has rank two on \(E\), is block diagonal on \(E\oplus L\), and has total rank at most two. Hence its restriction to \(L\times L\) is zero. By trilinearity \(T\) splits as the volume form on \(E\) and a trilinear form on \(L\). If the latter were nonzero, choose \(l\in L\) with nonzero contraction; \(T(e_1+l,\cdot,\cdot)\) would have rank at least four. Thus the latter form vanishes.

Let \(S=L^\perp\), a fixed three-dimensional space of frequencies. For exactly \(7N/8\) directions \(a\) (the ones outside \(L\)), \(D_a f\) has polar rank two. Its four nonzero Walsh frequencies form an affine plane parallel to the image of its polar map, contained in a coset of \(S\). This follows from the radical condition on the Walsh support and rank two.

For every such \(a\), there are four distinct bad indices \(i\) whose \(B_i a\) are those four frequencies. Their six unordered pairs satisfy \((B_i+B_j)a\in S\setminus\{0\}\). Conversely, for any fixed pair of distinct indices, nonsingularity of \(B_i+B_j\) permits exactly seven nonzero directions satisfying that containment. Counting incidences gives
\[
 6(7N/8)\le7\binom{b(f)}2.
\]
Thus \(b(f)(b(f)-1)\ge3N/2\), proving the stated cubic bound, including the alternative \(b(f)\ge16\).

Finally, if a new code retains the full coset \(q_i+\mathrm{RM}(1,n)\) and \(f\) is outside that coset, its distance from every word in that coset is at least \(d_K=(N-\sqrt N)/2\). Equivalently every Walsh coefficient of \(f+q_i\) has magnitude at most \(\sqrt N\). Parseval forces equality, hence bentness. Any nonquadratic \(f\) is outside every original quadratic coset, so if all but seven cosets are retained it has \(b(f)\le7\), contradicting the bound. This proves the claimed arbitrary-completion restriction.

## Exact outstanding step

Neither this theorem nor the recent SDP bounds exclude all nonquadratic configurations at length 256. A decisive result would construct a complete real MUB whose associated binary code is not equivalent to a subcode of RM(2,8), for example by demonstrating that its binary affine span has dimension greater than 37, or prove that every such configuration in every admissible dimension has quadratic coordinates. The affine-span bound is only a sufficient certificate for inequivalence, not a necessary condition.

No finite checker was executed for this round; the added results are written proofs. The code catalog stays unchanged. Future searches must leave the small-coset replacement regime rather than repeat it.
