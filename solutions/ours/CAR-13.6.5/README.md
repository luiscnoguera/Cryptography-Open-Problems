# CAR-13.6.5: An infinite APN class with an exponential nonlinearity deficit

**Author of the deduction: Luis Noguera.**

The book asks about infinite APN families with “bad nonlinearity” without a numerical threshold. In the concrete sense of a Walsh peak **exponentially larger** than the almost-bent scale $2^{n/2}$, the answer is affirmative. This is the regime suggested by Carlet's discussion of the Dobbertin family in §11.5.4. It does not assert that normalized distance from affine approximations stays a fixed fraction below one half.

Put $n=5m$, $q=2^m$ and $F_m(x)=x^{q^4+q^3+q^2+q-1}$ over $\mathbb F_{q^5}$. Dobbertin proved this map is APN. In [Kölsch, Theorem 2.2](https://arxiv.org/html/2611.18907v1), the coefficient at $(a,b)=(1,1)$ is $(-1)^{m+1}q^2(q+1)$. For $b\ne0$ rescale the input to make $b=1$; at all remaining nonzero $a\ne1$ the theorem expresses the coefficient as $q^2$ times an elliptic-curve deviation, bounded by $2q^{5/2}$. This cannot exceed $q^2(q+1)$, by $2\sqrt q\le q+1$. The $b=0$ coefficients have magnitude at most $2q^{5/2}$ as well (Lemma 2.1). Thus the maximum absolute Walsh coefficient is exactly $q^3+q^2$ and
\[
 \operatorname{NL}(F_m)=2^{n-1}-2^{3n/5-1}-2^{2n/5-1}.
\]

In odd dimensions $n=5m$ with $m$ odd, divide the deficit from half the truth table by the deficit for an almost-bent map. The exact ratio is $(2^m+1)2^{-(m+1)/2}$, which grows on the order of $2^{n/10}$. In particular this is not merely an infinite family that misses the AB bound by a bounded multiplier. On the other hand, both distances divided by $2^n$ tend to $1/2$; the distinction is in the size of the affine bias, not a generic claim about breaking ciphers.

The APN family is Dobbertin's. The decisive spectral theorem is [Lukas Kölsch's November 2026 preprint](https://arxiv.org/abs/2611.18907), not a theorem first proved here. I give the deduction for the requested infinite-family comparison. Written proof using that external theorem; no new Lean certificate.
