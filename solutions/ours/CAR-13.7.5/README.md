# CAR-13.7.5: Extend a uniformly shared function by nonlinear blocks

**Author: Luis Noguera.**

Carlet §13.7, item 5 calls for further secondary constructions beyond the examples described from [1094]. The following construction uses the same $t+1$ shares as the base implementation. It is stated in the book's algebraic model and requires only single-output-block non-completeness.

Let $G:U\to W$ have a correct, uniform, $t$-mask lift $\mathcal G$ whose output share $i$ omits the input share $i$, after relabeling if necessary. Here $U,W$ are binary vector spaces, not necessarily of the same dimension. Append blocks $v^{[1]},\ldots,v^{[\ell]}$, and choose arbitrary $h_j$ of degree at most $t$ in $(u,v^{[<j]})$, and invertible $A_j$ on block $j$. The map
\[
F(u,v)=\big(G(u),\, (A_jv^{[j]}+h_j(u,v^{[<j]}))_{j=1}^{\ell}\big)
\]
has a uniform lift. The old coordinates are exactly $\mathcal G$. Use the missing-index allocation of [CAR-13.7.4](../CAR-13.7.4/README.md) for $h_j$ and pass each $A_jv^{[j]}$ through a derangement of the shares.

Correctness and omission follow block by block. For every fixed tuple of base input shares, the payload share map is bijective by triangular inversion. For a fixed unmasked output $(w,v_{\rm out})$, each base input $u$ satisfying $G(u)=w$ determines exactly one unmasked payload input $v$, again by triangular inversion. Hence under uniform input share tuples conditioned on this output, each base preimage $u$ has equal mass. For every fixed tuple of base input shares, the payload share output is uniform on the same target payload fiber: correctness fixes its sum and the triangular bijection sends the input payload fiber onto that target fiber. Consequently it is independent of the base output shares after conditioning on the unmasked output. Averaging over the base preimages, the base output sharing is uniform by the hypothesis on $\mathcal G$. This proves uniformity in the book's sense, which aggregates over all preimages of $w$; it does not assume the base share output is already uniform for each individual $u$. The base may be rectangular, and no refresh step is needed.

For instance one may extend any uniformly shared permutation $G(u)$ by two payload blocks, with $h_1(u)$ an arbitrary cubic polynomial in the input bits and $h_2(u,v^{[1]})$ an arbitrary polynomial of degree at most three in the original and first payload blocks, at four shares. Unlike the single selector bit and special relation between selector branches in the examples cited by the book, there may be arbitrarily many new blocks and arbitrary bounded-degree cross terms in the corrections; the old base is unchanged on all branches. This supplies a class of extensions, not a lifting theorem for every selector-dependent permutation.

## Attribution and verification

I credit the secondary construction discussed in [Carlet, §12.1.4, p. 479](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=479), his reference [1094], and the published extension-by-translation antecedents he discusses on p. 480. My contribution is the explicit multi-block degree-preserving lifting rule and the conditional uniformity proof for a possibly rectangular base. This is a written argument, not a Lean or hardware certificate.
