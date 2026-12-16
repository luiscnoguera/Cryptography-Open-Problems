# CAR-13.5.4: An explicit linear-size family with three proven guarantees

**Author of this construction and analysis: Luis Noguera.**

Here “as fast” means linear gate count in a bounded-fan-in Boolean circuit, with logarithmic depth. This is an explicit sufficient answer to Carlet §13.5, item 4 under that natural asymptotic interpretation. It does not compare hardware constants or claim optimal scores.

Choose $s\ge1$ and $r\ge1$ and put $m=2s+1$, $n=m+2r$. Let $M_m$ be majority on $m$ bits, and set
\[
 F(x,y,z)=M_m(x)+\sum_{i=1}^r y_i z_i,\qquad y,z\in\mathbb F_2^r .
\]
Then $F$ is balanced and
\[
 \operatorname{AI}(F)\ge s+1,\qquad
 \operatorname{FAI}(F)\ge s+2,\qquad
 \operatorname{NL}(F)\ge 2^{n-1}(1-2^{-r}).
\]
For instance $s=r$ gives linear immunity bounds (at least $(n+3)/4$ and $(n+7)/4$) and normalized maximum Walsh bias at most $2^{-(n-1)/4}$. The ratio between the immunity constant and the bias exponent is tunable by choosing $s,r$.

First, for each $y,z$, the restriction to $x$ is either majority or its complement, so it is balanced. No nonzero degree-$\le s$ polynomial vanishes on all points of weight at most $s$: their evaluations recover every coefficient by Boolean Möbius inversion. Complementing all $m$ inputs gives the same assertion on weights at least $s+1$. Thus majority has immunity at least $s+1$, and the standard general upper bound gives equality. A nonzero annihilator of $F$ or $1+F$ restricts nontrivially at some $y,z$; restriction does not increase degree. This proves the bound on $\operatorname{AI}(F)$.

Using the conventional fast algebraic immunity $\min(2\operatorname{AI}(F),\min_{0<\deg g<\operatorname{AI}(F)}(\deg g+\deg(gF)))$, the product $gF$ in the inner minimum is nonzero and annihilates $1+F$. Its degree is at least $\operatorname{AI}(F)$, so every term is at least $\operatorname{AI}(F)+1$. The same lower bound holds if one includes nonzero products with $1+F$. This gives the asserted fast immunity without a conjecture.

The Walsh spectrum of a sum on disjoint variable blocks is the product of the Walsh spectra. The inner-product block is quadratic bent with all Walsh magnitudes $2^r$, by factoring it into $r$ two-bit sums. The other block has magnitude at most $2^m$. Thus the normalized maximum Walsh bias is at most $2^{-r}$ and the nonlinearity follows. This is much closer to half the truth-table length asymptotically than the known standalone hidden-weight-bit nonlinearity.

A population count uses linear total work with carry-save adders: repeated simultaneous 3-to-2 reductions bring the weighted bits down to two $O(\log m)$-bit rows; then add and compare to the threshold. Each compressor removes a bit of the global bit count and has constant size. The classical carry-save schedule has $O(\log m)$ depth, and an ordinary ripple addition on the final short rows has that same depth bound. The quadratic block uses $r$ ANDs and a linear-size XOR tree. A hidden-weight-bit circuit likewise uses a population count followed by a linear-size multiplexer tree. Both have linear gate count and logarithmic depth; both need all input bits and therefore linear gate count within this circuit model.

## Attribution and scope

I credit [Carlet, §10.1.6](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=366) for majority and the efficiency question, and [Carlet and Sarkar](https://doi.org/10.1016/j.dam.2025.05.004) for existing constructions pursuing these trade-offs. The ingredients are classical; the claim is the displayed simultaneous asymptotic guarantees, not priority, suitability for a deployed system, or new Lean certification.
