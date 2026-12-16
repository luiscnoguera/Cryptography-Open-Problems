# CAR-13.2.7: The explicit nine-variable case

**Partial for the catalog item, exact in nine variables.** The maximum is 242, so the answer to the stated question about exceeding 242 is no. This does not determine the optimum in every larger odd dimension.

For the upper bound see the primary October–November 2026 preprints of [Wang, Lou and Wang](https://arxiv.org/abs/2610.17871), [Hou, Sabo and Slaughter](https://arxiv.org/abs/2611.00070), and [Yi Li](https://arxiv.org/abs/2611.00890). They use different restrictions on the hypothetical Walsh spectrum. These are source results, not new proofs by this project.

I independently parsed the first 512-entry table in §3.1 of [Kavut and Diker Yücel](https://arxiv.org/abs/0808.0684) and recomputed all its Walsh entries by the exact integer butterfly $(x,y)\mapsto(x+y,x-y)$. Its maximum absolute coefficient is 28, so $2^8-28/2=242$. Thus the lower bound is witnessed explicitly, with no heuristic search needed to verify that table. Appending $2r$ independent bits through a quadratic bent summand multiplies the Walsh peak by $2^r$ and gives nonlinearity $2^{8+2r}-14\cdot2^r$ in dimension $9+2r$, because the spectrum factors. This transfer is a lower bound, not a claim of optimality in larger odd dimension, and Kavut and Diker Yücel already note this type of transfer. No Lean certificate.
