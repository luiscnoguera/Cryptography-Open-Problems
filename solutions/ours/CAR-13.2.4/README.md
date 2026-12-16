# CAR-13.2.4: The weight enumerator of RM(3,n) by a two-coordinate split

**Author: Luis Noguera.**

This is an exact evaluation formula for every dimension, including the possible weights and the number of balanced functions of degree exactly three. Its advantage over listing all cubic words is a smaller exponential factor; it is not a simple description of the weight spectrum by intervals.

Put $m=n-2$, and write $x$ for the $m$ common variables and $u,v$ for two selectors. Dimensions $n<2$ are immediate from the full binary space. Let $\mathcal P$ and $\mathcal Q$ be the vector spaces of homogeneous squarefree cubic and quadratic polynomials on the common variables, respectively. For $P\in\mathcal P$, $Q\in\mathcal Q$, define the polynomial-valued table
\[
 A_P(Q;z)=\sum_{\ell\in RM(1,m)} z^{\mathrm{wt}(P+Q+\ell)}.
\]
The proposed enumerator is
\[
 W_{3,n}(z)=
 \frac1{|\mathcal Q|}
 \sum_{P\in\mathcal P}\ \sum_{\chi\in\widehat{\mathcal Q}}
 \left(\sum_{Q\in\mathcal Q}\chi(Q) A_P(Q;z)\right)^4.
\]

The possible weights are the indices of its nonzero coefficients. The coefficient at $2^{n-1}$ counts balanced codewords of degree at most three; subtract the balanced count of $RM(2,n)$ to get degree **exactly** three. Explicitly the quadratic subtraction is $\sum_B 2(2^n-2^{\mathrm{rank}B})$, over every alternating bilinear form $B$ on the $n$ variables: the two constant choices are unrestricted, and balance occurs for all but $2^{\mathrm{rank}B}$ linear shifts of the fixed homogeneous quadratic. This also includes the balanced affine functions.

## Proof of the fourth moment

The four restrictions at $(u,v)=(0,0),(1,0),(0,1),(1,1)$ share the same cubic part $P$. Their quadratic parts are $Q$, $Q+Q_1$, $Q+Q_2$, $Q+Q_1+Q_2$, because multiplying a quadratic by $uv$ would give degree four. In contrast, their four affine parts are entirely independent: coefficients of arbitrary affine functions can multiply $1,u,v,uv$. Conversely these constraints suffice to give a unique polynomial of degree at most three. Therefore the total enumerator for fixed $P$ is the sum of the fourfold products of $A_P$ over all ordered quadruples of quadratic forms with sum zero. The orthogonality identity for characters on the additive group of quadratics yields the formula.

For evaluation, one ordinary Walsh transform of $(-1)^{P+Q}$ supplies all affine-coset weights $(2^m\pm W_{P+Q}(a))/2$. A second transform, over the quadratic coefficient group with polynomial entries, computes the inner sums. Thus there are $2^{\binom m3+\binom m2}=2^{\binom{n-1}3}$ inner scalar Walsh transforms in the straightforward implementation. Polynomial arithmetic and transform overhead are $2^{O(n)}$ times a polynomial in $n$, so total bit complexity is at most $2^{\binom{n-1}3+O(n)}$ with exact integers and naive polynomial multiplication. This improves on the direct exponent $1+n+\binom n2+\binom n3$ for enumerating words and does not require cubic orbit representatives in any dimension. It need not outperform specialized orbit-based methods in small dimensions.

## Attribution

I credit the earlier split methods and affine-coset calculations, including those reviewed in [*The Weight Distribution of the Third-Order Reed–Muller Code of Length 2048*](https://arxiv.org/abs/2607.02365). The deduction here is the two-selector constraint and its fourth-moment evaluation. Written proof, not Lean-certified.

Finite check: direct word enumeration and the two-coordinate transform agree coefficient by coefficient for dimensions 2, 3 and 4. The balanced totals including lower-degree words are 6, 70, 12,870 respectively.
