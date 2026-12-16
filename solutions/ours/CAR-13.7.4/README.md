# CAR-13.7.4: Direct uniform lifts of triangular permutations

**Author: Luis Noguera.**

Here “$t$ masks” has the meaning of Carlet §12.1.4 and §13.7: $s=t+1$ input and output shares, with output block $i$ omitting input block $i$. This is the book's single-output-block non-completeness criterion, not the claim that $t$ simultaneous probes are secure. I give a generic primary construction at the degree lower bound on the number of shares for this class.

Fix ordered variable blocks $x^{[1]},\ldots,x^{[\ell]}$. Choose any vector polynomials $h_j$ of degree at most $t$ in blocks earlier than $j$, and any invertible linear $A_j$ on block $j$. Define
\[
F^{[j]}(x)=A_jx^{[j]}+h_j(x^{[1]},\ldots,x^{[j-1]}).
\]
This is a permutation by triangular inversion. Let $x_i^{[j]}$ be input share $i$ in block $j$, so $x^{[j]}=\sum_i x_i^{[j]}$.

## Share-level construction

Expand each $h_j$ after substituting the sums of its input shares. Every resulting monomial uses at most $t$ share indices, so there is an index it does not use. Assign each expanded monomial to one missing index, using any deterministic rule, obtaining functions $h_{j,i}$ with sum $h_j(\sum_i x_i^{[<j]})$ and each $h_{j,i}$ omitting input share $i$. Constants can be assigned to any index. Fix a derangement $\sigma$ of the $s$ share indices and set
\[
Y_i^{[j]}=A_j x_{\sigma(i)}^{[j]}+h_{j,i}(x^{[<j]}_1,\ldots,x^{[<j]}_s).
\]
Each $Y_i$ omits index $i$, and summing gives exactly $F$. To invert the entire share map, recover all input shares of the first block by applying $A_1^{-1}$ and undoing $\sigma$; continue one block at a time, subtracting the known correction before undoing the linear map. Thus the share map is a permutation. Correctness sends each input sum fiber into the required output sum fiber. Both fibers have the same cardinality and the share map is injective, so the restriction is bijective and the output sharing is uniform, even conditional on the input sum.

There is no need to compose already shared nonlinear stages: every correction is evaluated on the original input shares. In particular, successive unmasked triangular blocks may depend nonlinearly on all earlier inputs while each output share still misses its intended complete input share. The assumption bounds the degree of the displayed $h_j$, not the typically larger degree of the inverse.

## Attribution and scope

I credit the threshold-implementation framework to Nikova, Rechberger and Rijmen, the ANF allocation and degree lower bound to [Carlet's discussion, §§12.1.4 and 13.7](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=478), and earlier triangular extensions discussed by Carlet. I also credit [Piccione et al.](https://doi.org/10.1109/TIT.2023.3287534) for their broader universal $t+2$-share result for bijective S-boxes of degree at most $t$. This construction concerns the algebraic uniformity condition; it makes no hardware security claim. Written proof only, not Lean-certified.

An exhaustive arithmetic check on 4,608 share inputs for the three-bit triangular map with a quadratic correction at three and four shares agreed with correctness and bijectivity.
