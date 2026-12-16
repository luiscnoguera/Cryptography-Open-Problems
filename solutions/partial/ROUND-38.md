# Round 38: Two-slice obstruction and two-component switches

No numbered problem changes status in this round.

## CAR-13.3.18: complementary derivative spectra of two slices

Write a Boolean function on \(2m+1\) variables as \(f(y,0)=b(y)\) and \(f(y,1)=c(y)\). A Boolean function is second-order bent in the sense of the question if and only if its derivative in each nonzero direction descends to a bent function on the quotient by that direction. This follows from the usual balanced-derivative characterization of bentness. I credit [Carlet et al.](https://doi.org/10.3934/amc.2017061) for this starting point.

For the directions \((s,1)\), choose the cross-section with last coordinate zero. The descended derivative there is \(b(y)+c(y+s)\). The test for all these directions is precisely that this function is bent for every \(s\).

For a nonzero direction \(a\) in the \(y\)-space, let \(b_a,c_a\) be the derivatives of \(b,c\) descended to the \((2m-1)\)-dimensional quotient by \(a\). On the two last-coordinate slices, the descended derivative of \(f\) in direction \((a,0)\) is the concatenation of \(b_a,c_a\). Its Walsh coefficients are
\[
W_{b_a}(v)+W_{c_a}(v),\qquad W_{b_a}(v)-W_{c_a}(v).
\]
Both have absolute value \(2^m\) if and only if exactly one of \(W_{b_a}(v),W_{c_a}(v)\) is nonzero and has magnitude \(2^m\). In fact the cross-slice tests already force the two Walsh supports to be disjoint: a derivative in direction \(a\) of \(b+c(\cdot+s)\) is balanced precisely when the correlation between \((-1)^{D_a b}\) and the \(s\)-translate of \((-1)^{D_a c}\) vanishes. Fourier transforming over \(s\) makes the two Walsh amplitudes multiply to zero at every frequency. If both quotient derivatives are semi-bent, each support occupies half the quotient by Parseval, so the supports are complementary. These give equivalent explicit conditions on the two slices.

There is a useful whole-family exclusion. If \(m>2\) and either slice is affine on each coset of a fixed \(m\)-dimensional subspace \(U\), take \(a\ne0\) in \(U\). Its derivative factors through the \(m\)-dimensional quotient by \(U\). On the quotient by \(a\) its Walsh support therefore has size at most \(2^m\). But a semi-bent function on \(2m-1\) variables requires \(2^{2m-2}>2^m\) nonzero coefficients. No second-order bent function can have such a slice, in particular a Maiorana–McFarland slice, in any affine hyperplane. This does not settle unrestricted existence.

## CAR-13.6.9, 13.6.12 and 13.6.13: fixing one output bit linearizes the second

For a quadratic APN map \(Q\) and independent nonzero vectors \(c,d\), consider \(Q+c h+d g\) with scalar Boolean functions \(h,g\). Let \(P\) be an affine two-plane and write \(\partial_P r=\sum_{x\in P}r(x)\). If \(\partial_PQ\) is outside \(\langle c,d\rangle\), that plane creates no restriction. Otherwise write \(\partial_P Q=i c+j d\) with \((i,j)\ne(0,0)\). Once \(h\) is fixed, the only constraint is
\[
 \partial_P h=i\ \Longrightarrow\ \partial_P g=1+j.
\]
This is an affine-linear system for the unknown truth table \(g\). There is no condition if \(\partial_P h\ne i\). Satisfying all of these conditions is equivalent to the APN property by the no-zero-sum two-plane characterization. The reduction is exact for any fixed \(h\); it does not assert feasibility.

On seven variables, an exact seeded screen tried 23,076 instances of this system using the three Gold powers and \(x^3+\operatorname{Tr}(x^9)\). It used cubic affine-flat indicators for \(h\), sometimes plus a quadratic component of \(Q\). All sampled systems were inconsistent. The [verifier](round-38/screen-rank-two.js) recomputes the plane sums and the eliminated systems over \(\mathbb F_2\). This is neither an exhaustive classification of rank-two switches nor a nonexistence proof for APN maps outside the sampled family. The experiment uses isolated field tables only.

## Source scope checks

The [Eurocrypt 2017 scrypt theorem](https://iacr.org/archive/eurocrypt2017/10210233/10210233.pdf) proves the quadratic cumulative-memory bound for the random-oracle ROMix model. It is not an unconditional lower bound for the fixed RFC implementation in an unrestricted machine model. The recent [Chen–Hong–Kalai–Xi result](https://arxiv.org/abs/2606.21799) for doubly efficient interactive proofs has a quasipolynomial runtime regime, and the separate [one-way-function-based construction](https://eccc.weizmann.ac.il/report/2026/111/) is an argument, not an information-theoretic proof. Neither changes the status of the general time-space statement.
