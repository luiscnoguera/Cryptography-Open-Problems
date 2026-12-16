# Exceptional slopes even when the centers are chosen after the slope

This is a defensive, classical query-model result. It does not construct a scalar-recovery algorithm, bound every multiplier, or establish full-coordinate ECDLP hardness.

## Result

Let E/F_p have a subgroup H=<P> of prime order N comparable to p. The scalar a is uniform modulo N. The first multiplier is fixed and nonzero. Write m for the ratio of the second multiplier to the first. Both centers may be chosen arbitrarily as functions of m. The first coordinate-bit position and type are fixed; the second can be chosen arbitrarily, among canonical x or y bits and with either sign. Assign any fixed sign at O. For every fixed delta>0, the proportion of m for which the product of the two bits has absolute correlation at least delta with canonical scalar parity is at most
~~~text
O_delta(p^(-1/4) (1+log p)^2)              in general,
O_delta(p^(-1/2) (1+log p)^4)              on ordinary j=0 with rational cubic automorphism.
~~~
This is uniform in how the centers are chosen; it leaves a small set of exceptional ratios. Allowing the first bit position and coordinate type also to vary costs at most O(log p) by a union bound. This is a statement about a product of two queried bits, not about all circuits with full coordinates.

## 1. Fix the target mode rather than averaging the centers

For a fixed nonzero character chi_l(a)=exp(2 pi i l a/N), translate and rescale the scalar so the first center is 0 and first multiplier is 1. Translation multiplies this character by a constant of modulus one; rescaling sends l to another fixed nonzero mode (since the first multiplier is fixed). The normalized first bit times the character is now a single fixed vector u of L2 norm at most one on H. The second bit can have any offset, depending on m, and any canonical coordinate-bit predicate. For it write v_m=G_m(coord([m]Q+T_m))-mu_m with mu_m the mean of its sign predicate over F_p. The missing term is mu_m times the correlation of the first bit with a nonzero subgroup character, uniformly O(log^2(p)/sqrt(p)) by the one-coordinate character estimate. Subtracting the field mean makes the zero additive Fourier coefficient vanish.

For canonical parity, its Fourier coefficients on Z/N have magnitudes 1/(N|cos(pi l/N)|), since N is odd. Outside the K nearest indices to N/2 their squared mass is O(1/K); the sum of magnitudes in that window is O(log(K+1)). Taking K=O(delta^-2) with a sufficiently large absolute constant, Cauchy--Schwarz shows that parity correlation at least delta forces correlation at least a positive delta-dependent constant with one of those finitely many modes. The same list works for every m and every choice of centers; the reduction permits a union bound depending only on delta. One may therefore prove the fixed-mode assertion at a threshold epsilon depending on delta.

## 2. Almost orthogonality inside sets of scales

Let J={1,...,L} as residues modulo N, with L<p,N. For every common scaling t!=0, choose arbitrary offsets and predicates on the vectors v_(tj). After changing variable Q to [t]Q, these are centered canonical bits at [j]Q+T_j. Distinct positive j,k give different cardinalities j^2,k^2 of geometric pole fibers, independently of the offsets. Since zero field Fourier terms vanish, every phase from a pair of distinct vectors retains a pole, even for mixed x/y bits. Kohel--Shparlinski and the Fourier l1 norm O(log^2 p) of a canonical bit give
~~~text
|<v_(tj),v_(tk)>| <= O(L^2 (1+log p)^4 / sqrt(p)), j != k.
~~~
At most two undefined point inputs alter the normalized scalar product by O(1/N).

For ordinary j=0, instead take J to be the scalar actions of nonzero Eisenstein endomorphisms of norm at most D, one per unit class. There are Theta(D) actions once 4D<N: equality of scalar actions would give a nonzero difference of degree at most 4D annihilating H, impossible. Take D<p, so the isogenies are separable. Two maps not related by an automorphism have distinct kernels. Their translated pole fibers cannot be equal because each is a coset of its kernel. A nonzero pair of Fourier frequencies therefore retains a pole, even if the norm degrees happen to agree. The off-diagonal bound is O(D (1+log p)^4/sqrt(p)). This argument is unchanged if some slopes use x and others y.

## 3. Count the exceptional ratios without a union bound over centers

Let B be the set of ratios for which *there exists* a choice of second offset and bit with correlation at least epsilon with u after centering (changing epsilon by an absolute factor absorbs the missing mean term). For each b in B fix one such witness. Inside any tJ, let s be the number of witnesses. Choose phases to make each inner product with u positive. Cauchy--Schwarz then bounds s^2 epsilon^2 by the norm squared of the sum of the s selected vectors, which is at most 4s+e s(s-1) if e bounds the off-diagonal correlations. With e<=epsilon^2/2 this forces s<=8/epsilon^2. Summing |B intersect tJ| over all nonzero t counts each element of B exactly |J| times, giving
~~~text
|B|/(N-1) <= 8/(epsilon^2 |J|).
~~~
In the integer case choose L a sufficiently small constant times epsilon p^(1/4)/(1+log p)^2. In the CM case choose D a sufficiently small constant times epsilon^2 sqrt(p)/(1+log p)^4. This gives the stated bounds after absorbing epsilon's dependence on delta. It involves no enumeration or union bound over offsets. The count does not exclude the worst slope, and does not cover freely choosing both the first multiplier and the target mode as functions of the slope.

## 4. What is still missing

The preceding fixed-center multiplicative-spectrum result allowed arbitrary scales after fixing the centers. Here the exceptional set of ratios can be taken **uniformly over both centers**, with a stronger exponent, for fixed first multiplier and target parity. A deterministic algorithm may still choose a ratio in that set. Nothing here justifies replacing that algorithm with a random ratio. Extending beyond a bounded number of coordinate-bit tests and to arbitrary computation remains a separate problem.

Sources: David Kohel and Igor Shparlinski, https://www.i2m.univ-amu.fr/perso/david.kohel/pub/character.pdf for the character-sum and interval Fourier estimates; Gallant, Lambert and Vanstone, https://www.iacr.org/archive/crypto2001/21390189.pdf for the Eisenstein endomorphism context. The proof above uses the elementary Gram bound and double counting rather than an affine growth theorem. No priority claim and no Lean verification.
