# Two-bit execution round: full-center toy audit, marginal barrier, and mixed x/y case

This is defensive lower-bound research. The finite audit concerns tiny toy curves and evaluates only mathematical correlations and prediction bounds. It does not address deployments, full-coordinate algorithms, or scalable secret recovery.

## 1. Exact audit over both centers

For a fixed toy prime-order curve, consider two x least significant bits with arbitrary nonzero multiplicative ratio and distinct reflection centers. Normalize the first multiplier to 1 for this toy audit: the original scalar whose canonical parity is measured is in this fixed normalization, and the first center still varies freely. Fix a relative multiplier m and shift s!=0, use index j=a-c, and form the sequences f(j), g(mj+s), and their product. To evaluate any first center c, note that the canonical parity h(j+c) equals (-1)^c h(j) before the wrap j=N-c, and its negative after that wrap because N is odd. Thus the three exact sums for a center are obtained from three alternating prefix sums; the identity is checked against direct summation on sample cases.

For all first centers c, all nonzero m and all nonzero s, the verifier computes the maximum absolute mixed correlation and the best correct-count possible for a Boolean function of the two outcomes of the fixed pair. The latter uses the four signed cell counts, obtained by expanding each cell indicator (1+u f)(1+v g)/4, u,v in {+1,-1}. These maxima are for nonadaptive pairs and are not lower bounds on cryptographic hardness. The scan also keeps one overall normalization of the scalar parity; it does not claim coverage of all independent first multipliers on these toy groups.

The exact normal form for fixed first multiplier 1 was checked on 13 prime-order toy curves, with 273,569,608 triples (first center, relative multiplier, second offset) and 52 direct-vs-prefix checks. In the largest group (N=523), the largest absolute mixed correlation was 131/523 and the optimal decoder for the strongest fixed pair got 332/523 correct. The complete table is in TWO-BIT-TOY-DATA.json, with exact numerators and denominators. The maxima are not asserted to decrease monotonically or represent any asymptotic rate.

## 2. Separate high-order marginals cannot force two-bit cancellation

In the two-center relaxed model of TWO-CENTER-FACTORISATION.md, the bipartite orbit graph is not merely a tree; every reflection orbit has size at most two, so the graph is a path. With N=2r+1 edges it has r+1 vertices on each side and a perfect matching of r+1 alternating edges.

Fix any target edge signs, e.g. scalar parity. Give the left vertices independent fair signs. At each right vertex set its sign to the product of the sign on the left vertex matched to it and the target edge sign. Thus **each side, considered separately, has the full law of independent fair signs on all distinct reflection orbits**. Every matching edge is correct. Contracting the matching leaves a path on r+1 vertices, and the agreements on the leftover r edges are independent fair bits: the products of independent vertex signs along a tree's edges are jointly uniform, since every edge labeling has exactly two vertex preimages. The number of correct edge products is consequently
~~~text
r+1 + Binomial(r,1/2).
~~~
It has average success 3/4+1/(4N) and concentrates near that value. Thus improving separate one-scale equidistribution to any order (even knowing the entire marginal law of either side) cannot by itself eliminate a constant advantage in this relaxation. The obstruction is their coupling. These tables need not be canonical coordinate bits and no efficient evaluation is claimed.

## 3. Uniform 3/4 ceiling also for mixed x/y least significant bits

Assume N comparable to p, odd prime subgroup order, and distinct centers on every branch. Either query may return the least significant bit of x or y; the second multiplier, center and choice of coordinate may be adaptive. Tests use canonical integer representatives, and no full-coordinate input is given in this model. Then any parity predictor based on these two queries has success at most
~~~text
3/4 + O(log^5(p)/sqrt(p)).
~~~
This is pointwise in the choices, not a scale or shift average.

Proof: on the nonidentity points of H, the sign of the x least bit is even under negation. The sign of the y least bit is odd, since y is nonzero on an odd-order subgroup away from infinity and the canonical residues of y and -y add to the odd p. Treat the at most finitely many identity exceptions separately. Let f,g be the two bits with centers c,d, and write sigma_f,sigma_g in {+1,-1} for their reflection signs (x even, y odd). Pair a with R_d(a). Then
~~~text
g(R_d a)=sigma_g g(a)
f(R_d a)=sigma_f f(a+2(c-d))
~~~
off the exceptional inputs. The product correlation with canonical parity h is bounded by the mean of the absolute value of
~~~text
[ h(a)f(a) + sigma_f sigma_g h(R_d a) f(a+2(c-d)) ]/2 .
~~~
The two copies of f have a common multiplier and distinct translated poles, of order two for x or three for y. Weighted by h(a)h(R_d a), which is piecewise constant on integer intervals, their product has negligible mean by Kohel--Shparlinski and the Fourier expansion from TWO-REAL-BITS-POINTWISE-GAP.md: the constant field phase contributes O(1/p^2) because the least bit has field mean 1/p, and the other phases have bounded geometric degree. For two signs the absolute value of their half-sum is (1+their product)/2. Hence the displayed mean is at most 1/2+O(log^5(p)/sqrt(p)), uniformly, regardless of the second multiplier. Single-query correlation is negligible by the same character-sum bound. The two-branch expansion from the earlier note proves the adaptive ceiling.

We have capped perfect prediction for a larger class but still have not shown vanishing advantage. Section 2 proves why better one-scale marginal estimates alone will not yield that final step. The needed ingredient is a genuinely cross-scale algebraic relation or a pointwise estimate for its joint trace.

Credit for the underlying subgroup character estimate: D. Kohel and I. Shparlinski, https://www.i2m.univ-amu.fr/perso/david.kohel/pub/character.pdf. The graph coupling, all-center prefix audit and mixed-coordinate reflection extension are recorded here without a priority claim. No Lean verification or full-coordinate ECDLP lower bound.
