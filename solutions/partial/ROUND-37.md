# Gold hyperplane recovery and sparse extensions

The cyclic-face argument for [CAR-13.6.15](../ours/CAR-13.6.15/README.md) extends from the cube to every Gold APN monomial. I also checked whether the sparse extensions observed in a family related to CAR-13.6.6 are just changes of coordinates. These notes do not add a catalog closure.

## All Gold exponents, including the half-turn case

Let \(n\ge5\), \(1\le k<n\), \(\gcd(k,n)=1\), and \(Q(x)=x^{1+2^k}\). If for every \(a\ne0\) the image of \(D_aG\) is contained in a hyperplane with the same underlying linear hyperplane as \(D_aQ\), then \(G\) is affine or \(Q\) plus an affine map. In particular, if the images are equal or if \(G\) is APN with these normals, \(G\) is EA-equivalent to \(Q\).

In fact \(D_aQ(ay)=a^{1+2^k}(1+y+y^{2^k})\), and \(y+y^{2^k}\) has trace-zero image because its kernel is \(\mathbb F_2\). With \(H=G+Q\), the trace \(\operatorname{Tr}(a^{-1-2^k}D_aH(ay))\) is independent of \(y\). Subtract its value at \(y=0\). In the coefficient calculation for CAR-13.6.15 replace \(3\) by \(1+2^k\) and \(P_s\) by \(P_s+1\) (this changes no positive-degree coefficient). Supports now have exponents \(s_j=e+(1+2^k)2^j\bmod(2^n-1)\).

To check when \(s_{j+d}-s_j\) can be a difference of two bit powers, test \((1+2^k)(2^d-1)\) for a single cyclic run. Replacing \(k\) by \(n-k\) multiplies the residue by a bit rotation; replacing \(d\) by \(n-d\) gives a rotation of its negative. These operations preserve the single-run property, so assume \(k,d\le n/2\). Coprimality gives \(k+d<n\). If \(d=k\), the residue is \(2^{2k}-1\). If \(d<k\), its two runs occupy positions \(0,\ldots,d-1\) and \(k,\ldots,k+d-1\); both gaps are nonempty. If \(d>k\), its lower \(d\) bits are all ones except position \(k\), and its only other one is at \(k+d\). This has one cyclic run only if \(d=k+1\) (so the run above position \(k\) in the lower block is empty) and \(k+d=n-1\) (so the high bit joins to bit zero along the cycle). Undoing the reductions, the only possibilities are \(d=\pm k\) and, exceptionally, \(n=2h,\ k=h\pm1,\ d=h\).

In the exceptional case we may replace \(k=h+1\) by \(h-1\): the two Gold monomials differ by an output Frobenius permutation and the corresponding hyperplane condition is carried along by that permutation. For \(k=h-1\) the exceptional half-turn replaces bit \(j-1\) by bit \(j+k\), since \((1+2^k)(2^h-1)=2^k-2^{n-1}\bmod(2^n-1)\). In contrast, adjacency to \(S_{j-k}\) requires \(S_j\) to contain bit \(j+k\). Thus a support cannot have both exceptional and backward neighbours. It still has at most two possible neighbours. The maximal-face proof of CAR-13.6.15 still gives size at most two for all active supports. An active size-two support requires two neighbours, so must have its forward neighbour \(S_{j+k}\) active. Iterating reaches every index by coprimality. In this cycle each support receives bit \(j+k\) and gives up bit \(j\), so it is exactly \(\{j,j+k\}\). Thus \(e=0\); singleton cancellation makes all conjugates of the coefficient of \(X^{1+2^k}\) equal, forcing that coefficient to be binary. All other exponents have weight at most one. This proves the assertion, including arbitrary hyperplane offsets.

This excludes nonquadratic crooked maps with Gold normals only; it does not assume that a general crooked map has such normals. Credit: [Gorodilova's Gold affine-stabilizer analysis](https://eprint.iacr.org/2017/907) and [Carlet–Thornburgh's work on crooked maps and ortho-derivatives](https://arxiv.org/abs/2608.23888v2).

## A four-term candidate with no new equivalence class

Over \(K=\mathbb F_2[X]/(X^{12}+X^6+X^4+X+1)\), use integer bit encoding of coefficients. With \(Q_0(x)=x^3+128x^{528}\), the candidate \(G_0=Q_0+532x^{513}+3577x^{18}\) is exactly
\[
 G_0(x)=B(Q_0(A(x))),\qquad A(x)=x+997x^{16},\quad B(x)=2037x+856x^{256}.
\]
The identity and bijectivity of both linear maps were independently checked on all \(4096\) field points. The similarly found coefficient pairs in this support lie in the same orbit under input scaling and compensating output scaling: take \(\lambda^{525}=1\), so the additions scale by \(\lambda^{510}\) and \(\lambda^{15}\), inverse factors that range over \(\mathbb F_8^\times\). Thus this pattern's candidate does not furnish an inequivalent extension. Credit: [Budaghyan, Carlet and Leander](https://eprint.iacr.org/2006/428) for the parent family, and [Bracken, Byrne, Markin and McGuire](https://arxiv.org/abs/0804.4799) for the motivating four-term pattern in the degree-three extension case.

[Reproduction script](round-37/verify-gold-and-extension.js): 2,724 Gold exponent checks and 4,096 finite-field identities. The general hyperplane statement is proved above, not inferred from these checks.

## Follow-up finite screens

I checked 50,307,075 coefficient pairs modulo input-scaling representatives, across all pairs of extra quadratic monomials whose exponents are congruent to 3 modulo 15, keeping the coefficients of $x^3$ and $x^{528}$ fixed at 1 and 128. Every final witness passed the binary polar-rank test in all 4,095 nonzero directions. Beyond the two large output-Frobenius-copy patterns, there were five representatives. Two useful examples are

- $Q_0+1154x^{33}+1170x^{258}$;
- $Q_0+1415x^{48}+4075x^{768}$.

Their ortho-derivatives have 10,171,350 zero entries in the nonzero-direction difference table, whereas the original $Q_0$ has 10,241,910. This invariant separates them from that **seed**, not from the entire family: the alternate parent $x^3+\alpha^{49}x^{528}$ has the same full ortho-derivative differential spectrum as both candidates, where $\alpha$ is the residue class of $X$. [Verify the two signatures](round-37/verify-four-term-signatures.js). Neither the all-dimension extension nor inequivalence to every parent has been established. The coefficient screen is linked as [source](round-37/screen-four-terms.js). I use the usual EA invariance of the ortho-derivative spectrum and [Yoshiara's theorem](https://doi.org/10.1007/s10801-011-0309-1) that CCZ and EA equivalence coincide for quadratic APN maps.

For the CAPN and AB questions, a separate screen tested 3,096,387 normalized nonlinear two-term isotopic shifts on seven inputs, for Frobenius exponents 1, 2, and 3. Every APN result had a pair (Walsh peak, quadratic evaluation rank) already attained by an APN power map: $(16,71)$, $(16,78)$, $(16,85)$, or $(20,72)$. This comparison does not establish equivalence, and does not decide CAPNness. The normalization is input scaling in the prime-order multiplicative group; the computation is [reproducible here](round-37/screen-isotopic.js). I credit the [generalized isotopic shift framework](https://doi.org/10.1007/s10623-020-00803-1).
