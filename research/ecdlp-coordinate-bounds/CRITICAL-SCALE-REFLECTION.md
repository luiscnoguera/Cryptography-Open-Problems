# ECDLP executable round: critical degrees and reflection

Scope: classical defensive hardness research, not a solver. This round does not prove a superpolynomial lower bound with full coordinates. All finite tests are synthetic and do not target deployments.

## 1. Explicit infinite ordinary prime-order input family, without a prime-order CM conjecture

Let p<N be consecutive odd primes with N-p<sqrt(p), ignoring finitely many small values. There are infinitely many such pairs. Otherwise, in a dyadic interval [X,2X] all sufficiently large consecutive gaps there would be at least sqrt(X); summing the resulting O(sqrt(X)) upper bounds over the intervals gives pi(X)=O(sqrt(X)), contradicting even Chebyshev's lower bound. Let t=p+1-N. Then |t|<2 sqrt(p) and p does not divide t. Waterhouse's ordinary trace classification gives a curve over F_p of order N. Define the curve to be the lexicographically first nonsingular short Weierstrass model having this order, and P to be its first nonidentity point; the odd prime order makes P a generator. The definition is effective by finite enumeration, not a claim of efficient parameter generation. These curves are ordinary, non-anomalous, N is comparable to p, and N tends to infinity.

For each member fix the input as (p,E,N,P,Q) with Q=aP and a uniform in Z/N. The target is a lower bound on classical time at fixed success (for example 2/3) when all coordinates are available. This step fixes the distribution but gives no hardness. In particular do not assert an infinite j=0 prime-order family with N comparable to p from this argument. The CM lemmas below are statements about individual qualifying inputs.

## 2. The degree barrier for simultaneous Eisenstein normalization

Assume an ordinary j=0 curve over F_p with its cubic automorphism defined over F_p, and a unique subgroup H of prime order N. The geometric endomorphism ring is O=Z[omega] since it is an imaginary quadratic order containing the maximal Eisenstein order; the cubic automorphism makes all of O defined over F_p. The action on H is a surjective ring map O -> F_N sending omega to lambda. Write ||alpha||^2=N_{O/Z}(alpha)=deg(alpha).

For a tuple of k nonzero multipliers, normalize it to (1,r_2,...,r_k). Its height is the minimum of max_i deg(alpha_i) among endomorphisms whose scalar actions satisfy alpha_i|_H = r_i (alpha_1|_H), with alpha_1 nonzero on H. Fix k.

**Upper bound.** Every tuple has height O_k(N^{1-1/k}). Map a box of side M+1 in Z^{2k} to the k-1 residues alpha_i-r_i alpha_1. Take (M+1)^{2k}>N^{k-1}, with M=O_k(N^{(k-1)/(2k)}). A collision gives a nonzero difference vector, with each norm at most 3M^2. For sufficiently large N this is less than N. If alpha_1 acted as zero, all alpha_i would as well, impossible because a nonzero endomorphism annihilating H has geometric degree at least N, even if inseparable.

**Counting obstruction.** There are O(D+1) Eisenstein lattice points of norm at most D. At most O_k((D+1)^k) ratio tuples therefore have height at most D. For each fixed positive eta smaller than 1-1/k, all but O_k(N^{-k eta}) of tuples require height greater than N^{1-1/k-eta}. This conclusion is a counting obstruction to the normalization, not a lower bound on time and not on the value of the exponential sum.

Consequently the method's actual threshold is sqrt(N) for two multipliers and N^{2/3} for three. When N is comparable to p, applying a linear-in-conductor square-root character-sum estimate after normalization does not by itself settle almost all triples and already sits at a critical scale for pairs.

**Changing the source elliptic curve does not improve this height.** Suppose maps from another elliptic curve C/F_p produce the several target points after fixed translations, parametrized by a rational subgroup of order N in C. Subtract translations to obtain homomorphisms C -> E. The nonzero Hom_{F_p}(C,E) is a finitely generated torsion-free rank-one O-module (compose rationally with the inverse of one isogeny). Since O is a PID, it is O psi for one F_p-isogeny psi. Factor that same psi out of all the maps. Its action on the source subgroup is nonzero because the given maps are nonzero there, so its image is H. The remaining maps are the endomorphisms alpha_i on E, and deg(alpha_i) <= deg(alpha_i psi). Thus another genus-one source cannot lower the simultaneous degree threshold within this model. A rational parameter curve does not give a nonconstant morphism to E, by Luroth's theorem. This argument does not rule out parametrizations of higher genus or non-geometric cancellation methods.

## 3. A different route: exact parity bound with an aligned center

Fix c in Z/N, and consider any transcript built from arbitrary tests of x([m](Q-[c]P)), with any adaptive nonzero multipliers m and randomness independent of the secret. Assign a fixed answer at the identity. This model does not provide y, the full input point, or other symmetry-breaking data. The transcript laws for a and 2c-a coincide: the points queried at every stage differ by negation, and x is unchanged. This uses no degree bound, no restriction on multiplier size, and no bound on the depth.

Let k be the representative of 2c between 0 and N-1 and set s_c=k+1 if k is even, s_c=N-1-k otherwise. Exactly s_c of the elements have the same integer parity as their reflected partner: the sum of their representatives is k for a<=k and k+N otherwise. Uniform a gives the following bound on every parity predictor:
~~~text
success <= 1/2 + s_c/(2N).
~~~
The bound is sharp information-theoretically if the transcript separates reflection orbits, as the full x coordinate of a single nonzero multiplier does. In particular c=0 gives success at most (N+1)/(2N), or exactly 1/2 as an upper bound when a=0 is excluded; by contrast c=(N-1)/2 makes this symmetry bound entirely vacuous. This illustrates why arbitrary translations cannot be discarded as harmless.

More generally let V_a be the law of any transcript for input a, and TV denote total variation. Pairing a and 2c-a gives
~~~text
advantage <= [s_c + sum_{a with opposite parity to its reflected partner}
                   TV(V_a,V_{2c-a})] / (2N).
~~~
Indeed, for an output bounded by one in absolute value, the two terms add at most two on a same-parity pair and their difference is bounded by twice the total variation on an opposite-parity pair. This isolates exactly what a proposed extension must control once y or unmatched translations are allowed.

## 4. Audit and reproducibility

The finite companion checks three abstract Eisenstein reductions and all 2,600 reflection centers for odd N from 3 through 101. These are arithmetic verification of scope and examples, not verification of the asymptotic propositions or an attack simulation. The full-coordinate case and unrestricted mixed cancellation in the critical scale remain open.

Sources: W. C. Waterhouse, *Abelian varieties over finite fields*, Theorem 4.1, https://www.numdam.org/item/ASENS_1969_4_2_4_521_0/ ; R. Gallant, R. Lambert and S. Vanstone for the endomorphism context, https://www.iacr.org/archive/crypto2001/21390189.pdf ; D. Kohel and I. Shparlinski for the character-sum bound used to compare the critical scales, https://www.i2m.univ-amu.fr/perso/david.kohel/pub/character.pdf . The height counting, change-of-source audit and exact transcript bound are the deductions in this note, with no priority claim.
