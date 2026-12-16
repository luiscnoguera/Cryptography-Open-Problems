# CAR-13.7.5: Extend a uniformly shared function by nonlinear blocks

**Author: Luis Noguera.**

Carlet §13.7, item 5 calls for further secondary constructions beyond the examples described from [1094]. The following construction uses the same $t+1$ shares as the base implementation. It is stated in the book's algebraic model and requires only single-output-block non-completeness.

Let $G:U\to W$ have a correct, uniform, $t$-mask lift $\mathcal G$ whose output share $i$ omits the input share $i$, after relabeling if necessary. Here $U,W$ are binary vector spaces, not necessarily of the same dimension. Append blocks $v^{[1]},\ldots,v^{[\ell]}$, and choose arbitrary $h_j$ of degree at most $t$ in $(u,v^{[<j]})$, and invertible $A_j$ on block $j$. The map
\[
F(u,v)=\big(G(u),\, (A_jv^{[j]}+h_j(u,v^{[<j]}))_{j=1}^{\ell}\big)
\]
has a uniform lift. The old coordinates are exactly $\mathcal G$. Use the missing-index allocation of [CAR-13.7.4](../CAR-13.7.4/README.md) for $h_j$ and pass each $A_jv^{[j]}$ through a derangement of the shares.

Correctness and omission follow block by block. For every **fixed tuple** of base input shares, the output payload shares are recovered bijectively from the input payload shares by triangular inversion. Fix the unmasked input $(u,v)$; the input share fibers for $u$ and $v$ are independent and uniform. Given any tuple of base input shares, the payload output is uniform on the same payload fiber, because correctness fixes its sum and both payload fibers have equal size. The probability of each combined output tuple is consequently the base output probability times the reciprocal of that payload fiber size. The base probability is uniform by assumption. Thus the old base need not itself be a permutation, and no refresh step is needed.

For instance one may extend any uniformly shared permutation $G(u)$ by two payload blocks, with $h_1(u)$ an arbitrary cubic polynomial in the input bits and $h_2(u,v^{[1]})$ an arbitrary polynomial of degree at most three in the original and first payload blocks, at four shares. Unlike the single selector bit and special relation between selector branches in the examples cited by the book, there may be arbitrarily many new blocks and arbitrary bounded-degree cross terms in the corrections; the old base is unchanged on all branches. This supplies a class of extensions, not a lifting theorem for every selector-dependent permutation.

## Attribution and verification

I credit the secondary construction discussed in [Carlet, §12.1.4, p. 479](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=479), his reference [1094], and the published extension-by-translation antecedents he discusses on p. 480. My contribution is the explicit multi-block degree-preserving lifting rule and the conditional uniformity proof for a possibly rectangular base. This is a written argument, not a Lean or hardware certificate.
