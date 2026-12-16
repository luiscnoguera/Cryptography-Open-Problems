# Round 30: Scalar uniformity, weight monotonicity, and distance from quadratics

**Project proofs: Luis Noguera.** These are restricted answers to three items in [Carlet, Chapter 13](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=518). The [finite checker](round-30/check-small-cases.js) uses exact arithmetic. No Lean certification or unrestricted catalog closure is claimed.

## CAR-13.6.20: Nyberg's bound is not attained at (5,1) or (7,1)

Let \(f\) be Boolean, \(N=2^n\), and \(C(a)=\sum_x(-1)^{f(x)+f(x+a)}\). Then
\[
\delta(f)=N/2+\max_{a\ne0}|C(a)|/2 .
\]
For \(n\ge3\), counting unordered pairs gives \(C(a)\equiv 4\operatorname{wt}(f)\pmod 8\) for every \(a\ne0\): if \(d_a\) is the number of unordered pairs of ones at difference \(a\), then \(C(a)=N-4\operatorname{wt}(f)+8d_a\). In odd dimension, \(|C(a)|\le4\) forces odd weight; otherwise all these autocorrelations vanish and the Walsh squares would all equal the nonsquare \(N\). Consequently any such candidate has full Boolean degree and \(C(a)=\pm4\) at every nonzero direction. Its Walsh coefficients satisfy \(W(u)\equiv2\pmod4\), and
\[
\sum_u W(u)^2=N^2,\qquad
\sum_u W(u)^4=N\bigl(N^2+16(N-1)\bigr).
\]
The second equality follows from Fourier transforming the autocorrelation and applying Parseval.

### Five inputs: the exact optimum is 20

For \(n=5\), \(W^2\le32+4(31)=156\). The only possible magnitudes are 2, 6 and 10. The two moments and total count force their multiplicities to be 8, 22 and 2. Add a linear function to move one magnitude-10 coefficient to frequency zero, and complement to obtain a support \(S\) of size 11. The other magnitude-10 coefficient splits \(S\) between complementary hyperplanes with sizes 8 and 3.

Identify the two hyperplanes with copies of \(H=\mathbb F_2^4\), writing \(L,U\subset H\) for these parts, of sizes 8 and 3. The set \(U\) is a triple in an affine two-plane of direction \(P\). Since \(C=-12+8d_a\) and \(C(a)=\pm4\), every nonzero difference must have \(d_a=1\) or 2. For differences transverse to \(H\), the four translates of \(U\) in one coset of \(P\) are its four three-point subsets. Their intersections with \(L\) must all have size 1 or 2. Thus every coset of \(P\) contains exactly two points of \(L\). Its four cosets give four unordered pairs in the three possible nonzero \(P\)-directions; some direction gets at least two. But \(U\) itself contributes a pair in each of those three directions. This gives \(d_a\ge3\), a contradiction. Hence \(\delta\le18\) is impossible.

To attain 20, concatenate two four-variable bent quadratics on \(x,y\in\mathbb F_2^2\):
\[
f_0=x^\mathsf T y,\qquad f_1=x^\mathsf T
\begin{pmatrix}0&1\\1&1\end{pmatrix}y .
\]
Both matrices and their sum are nonsingular. Autocorrelations within the two slices vanish off the origin. For a direction exchanging the slices the autocorrelation is twice a bent quadratic sum of magnitude 4, because translating one summand does not change the polar form of \(f_0+f_1\). Hence the maximum absolute autocorrelation is 8 and the differential uniformity is 20.

### Seven inputs: 66 is impossible; a 70 witness

For \(n=7\) a hypothetical maximum absolute autocorrelation of 4 gives
\[
\sum_u (W(u)^2-100)(W(u)^2-196)=16\,384.
\]
All terms are nonnegative, because 10 and 14 are consecutive permitted magnitudes. Magnitude 6 contributes 10,240; magnitude 2 contributes 18,432; magnitude 18 contributes 28,672, and more distant outliers contribute more. Thus at most one nonzero term can occur, and it would have to equal 10,240, which cannot give the required sum. This proves \(\delta\ge68\). The explicit seven-variable table in the checker has maximum absolute autocorrelation 12, hence \(\delta=70\). The only remaining possibilities for the optimum are 68 and 70, by the autocorrelation congruence. I did not decide between them.

A separate obstruction applies to vectorial functions near a quadratic. If a quadratic map \(Q\) has derivative rank \(r\) in some nonzero direction, and \(\delta(F)\le D\), then
\[
d_H(F,Q)\ge\max(0,2^{n-1}-2^{r-1}D).
\]
In that direction \(Q\) puts all unordered pairs into \(2^r\) derivative bins, whereas \(F\) can keep at most \(D/2\) in any bin. A changed input can move at most one pair. For example a quadratic \((6,4)\)-map has some derivative rank at most three: otherwise it would be vectorial bent, outside the output-dimension bound. Any 6-uniform map of that size is therefore at distance at least eight from every quadratic map.

## CAR-13.4.4: Additional monotonicity steps

Write \(p=t+1\). More generally than the high-strength prefix of [Round 27](ROUND-27.md), for each \(r\ge1\) the monotonicity step from \(N\) to \(N+1\) holds whenever
\[
\left\lceil p/2^{r-1}\right\rceil(2^r-1)\le N,\qquad
N+1\le 2p(1-2^{-r-1}).
\]
Use a rank-\(r\) parity check whose columns run through all nonzero \(r\)-bit vectors \(\lceil p/2^{r-1}\rceil\) times, then append zero columns. Every nonzero row-space word has weight at least \(p\). The kernel is a simple orthogonal array of strength \(t\) and size \(2^{N-r}\). At width \(N+1\) the [Bierbrauer–Friedman bound](https://doi.org/10.1137/S0895480194270950) gives density at least \(1-(N+1)/(2p)\ge 2^{-r-1}\), hence weight at least \(2^{N-r}\). Comparing proves the step. For rank two, choose counts of the three nonzero types as evenly as possible with sum \(\lceil3p/2\rceil\), whose smallest pairwise sum is \(p\), to sharpen the left endpoint to \(\lceil3p/2\rceil\). If \(p\) is a power of two, the ordinary bands for \(1\le r\le \log_2 p\) adjoin, so every \(p\le N\le2p-2\) is covered.

There is also a direct puncturing repair under a testable condition. Slice a simple strength-\(t\) array at width \(N+1\) into sets \(A,B\) on \(N\) coordinates. Each slice has strength \(t-1\). Let \(L\) annihilate all weight-\(t\) masks for which the indicator of \(B\) has nonzero Walsh coefficient. Replacing \(B\) by \(B+v\) for \(v\in L\) preserves cancellation of the Walsh coefficients of weights \(1,\ldots,t\) in the sum of the slice indicators. When \(v\notin A+B\), the translated slices are disjoint and their union is a simple array of the original size. So puncturing can be repaired whenever \((A+B)\cap L\ne L\), for instance \(|A||B|<2^N\) when \(B\) already has strength \(t\). The condition is not proved universally.

## CAR-13.6.1: A candidate in dimension six cannot be a small edit of a quadratic

Let \(f\) be six-variable Boolean and balanced, and suppose \(\max|W_f|\le12\) (the Walsh condition on every nonzero component of a six-bit permutation beating nonlinearity 24, since balanced Walsh coefficients are divisible by four). If \(Q\) is quadratic of polar rank four, then \(d_H(f,Q)\ge16\). Here is the local quotient proof.

An affine input change and, if necessary, a common output complement let us write \(Q(x,z)=q(x)+\ell(z)\) with a four-variable bent quadratic \(q\), \(W_Q(0)\) of magnitude 16 or zero. For a nonzero linear part on the radical, the Walsh support lies over its single radical mask. The **balanced conclusion below** uses the case \(\ell=0\), that is, an **unbalanced** rank-four quadratic with \(W_Q(0)=16\) after common complementation. In this case put \(k_x=\#\{z:f(x,z)\ne q(x)\}\), \(K=\sum k_x\), and write \(s_u=W_q(u)/4=\pm1\). Then
\[
r_u=s_u\sum_x k_x(-1)^{q(x)+u\cdot x}\ge2,\quad
r_u\equiv K\pmod2,\quad \sum_u r_u=4K,\quad r_0=8.
\]
Here evenness of \(K\) follows from the even weights of both functions, \(r_0=8\) from balancedness, and the sum identity from the Walsh inverse of the bent signs. Write \(r_u=2+2e_u\) with \(e_u\ge0\). Fourier inversion gives
\[
k_x=\tfrac12+\tfrac18\sum_u e_u s_u(-1)^{q(x)+u\cdot x},
\qquad 0\le k_x\le (K-6)/4 .
\]
For \(K=8\), the bound permits no positive \(k_x\); smaller \(K\) are excluded by \(\sum r_u\ge32\). For \(K=10\), all \(k_x\) are 0 or 1, and the signed sum of the \(e_u\), whose total is 4, must have absolute value 4 at every \(x\). Two distinct frequencies in its support cannot agree in sign at every \(x\). Thus \(e\) is supported on one frequency and \(r_0\) would be 2 or 10, not 8.

For \(K=12\), again all \(k_x\) are 0 or 1. Exactly ten selected points have \(q=0\) and two have \(q=1\), by the condition \(r_0=8\). So the omitted set is four points on which \(q=1\). Write its affine hull as \(x_0+L\), of dimension two or three. For \(u\in L^\perp\), all four omitted characters agree. The inequality \(r_u\ge2\) forces \(s_u(-1)^{u\cdot x_0}=1\) throughout \(L^\perp\). Summing this last identity and using the Fourier transform of the bent sign gives \(\sum_{x\in x_0+L}(-1)^{q(x)}=4\). But there are at least four ones in a space of size at most eight, giving a sum at most zero. This is a contradiction. For \(K=14\), the exact finite checker verifies that not one vector \(k_x\in\{0,1,2\}\) of sum 14 satisfies \(r_u\ge2\) and \(r_0=8\) (1,461,071 search calls). It prunes a partial vector only when adding all remaining units with the best possible sign cannot satisfy a lower bound. This proves distance at least 16 for the unbalanced rank-four quadratic case, not for an arbitrary balanced quadratic baseline.

There is a second, simpler condition applying directly to six-bit permutations. Let \(F\) be such a permutation with peak \(<16\), and put \(L(v)=\sum_x x(v\cdot F(x))\) over the binary field. For any nonzero \(v\in\ker L\), the balanced component \(f=v\cdot F\) has all Walsh coefficients divisible by eight. Indeed \(W_f(0)=0\) and \(W_f(u)-W_f(0)\equiv4u\cdot \sum_x xf(x)\pmod8\), by expanding the sign of a linear form modulo 4 inside the support sum. With peak \(<16\), Parseval then makes each such component bent. A vectorial bent map on six inputs has at most three output bits, so \(\dim\ker L\le3\), hence \(\operatorname{rank}L\ge3\). The coordinates of \(L\) are the degree-five coefficients of the balanced components, by the binary parity formula on coordinate hyperplanes. Thus a six-bit permutation exceeding nonlinearity 24 would require at least three independent degree-five coefficient vectors. The same argument applies to its inverse by transposing the Walsh table. This is not a conclusion for all square functions or even for all permutations of arbitrary degree.

## Credit and scope

These deductions use Nyberg's bound and the standard Walsh identities in Carlet's monograph, the Bierbrauer–Friedman orthogonal-array estimate, and the standard output-dimension restriction for vectorial bent functions. The 7-variable upper bound is an explicit finite witness; the quotient exclusion at edit size 14 is also computer-assisted. The other arguments are written proofs. The complete questions remain in the queue.
