# Fixed centers: multiplicative spectrum of a canonical coordinate bit

This is a mean-square result over the relative multiplier, for every deterministic pair of centers. It is not a uniform bound on the worst multiplier, a key-recovery procedure, or a full-coordinate hardness theorem.

## Statement and normalization

Let E/F_p have a subgroup H=<P> of odd prime order N comparable to p. A point at infinity can be assigned an arbitrary bounded response. Let F:F_p -> {+1,-1} be the sign of a canonical bit of x or y, mu its uniform field mean, and set
~~~text
v(a)=F(coord(aP+T))-mu,     a in F_N^*
~~~
for a fixed arbitrary T in H. The normalized additive Fourier l1 norm of F is O(log^2 p): expand the square wave in its power-of-two period and each resulting exponential on the interval of canonical representatives in the p-point Fourier basis. The same argument bounds the centered variant. All multiplicative Fourier coefficients of v (including its mean) satisfy
~~~text
sup_chi | E_{a!=0} v(a) conjugate(chi(a)) |
  <= O(p^(-1/12) (1+log p)^(2/3)).
~~~
For ordinary j=0 with the cubic automorphism defined over F_p the stronger bound is O(p^(-1/8)(1+log p)).

## Proof by short multiplicative averaging

Write S_chi for the coefficient. On the finite multiplicative group a change of variable gives
~~~text
S_chi = E_a conjugate(chi(a)) ( 1/|J| sum_{j in J} conjugate(chi(j))*v(ja) ),
~~~
where J is any subset of nonzero scalar residues. Cauchy--Schwarz bounds |S_chi|^2 by the second moment of the average in parentheses.

First take J={1,...,L} with L<p and L<N. The diagonal costs O(1/L). For distinct positive j,k up to L, the two rational functions x([j]Q+T), x([k]Q+T) (or the analogous y-functions) have distinct numbers j^2,k^2 of geometric poles, since both maps are separable. Any nonzero linear combination has a pole, of order two for x or three for y. On expanding the centered bits in additive Fourier series the zero-frequency pair is absent, and Kohel--Shparlinski bounds each phase by O(L^2 sqrt(p)) on H. Removing a=0 and accounting for any undefined values on H does not affect this estimate, since each integer multiplier acts bijectively on H. Thus
~~~text
|S_chi|^2 <= O(1/L + L^2 (1+log p)^4 sqrt(p)/N).
~~~
Take L comparable to p^(1/6)/(1+log p)^(4/3).

For the CM improvement, take representatives modulo units among the nonzero Eisenstein endomorphisms of norm at most D. There are Theta(D) such representatives by planar lattice counting. They have distinct nonzero scalar actions on H once 4D<N: if two actions coincided, their nonzero difference would annihilate H despite degree at most 4D; if one acted as zero its degree would be at least N. All maps are separable in the range used. Distinct maps in this set have distinct kernels; equality of kernels would give an automorphism of the quotient E relating them, hence a unit. Their geometric fibers over -T therefore cannot be equal, since any nonempty fiber is a translate of the kernel. A nonzero Fourier phase again retains a pole of order two or three. The off-diagonal now costs O(D (1+log p)^4 sqrt(p)/N), while the diagonal costs O(1/D). Take D comparable to p^(1/4)/(1+log p)^2. The optimized bounds hold uniformly in the fixed T and in the character chi.

## Consequence for two bits with arbitrary fixed centers

Fix both centers, the first multiplier and both bit positions. Write a=d+b with d the second center, so that the second bit at relative multiplier m is g(mb), with g the uncentered coordinate-bit sign. Let u(b) be the product of parity h(d+b) and the first bit. On F_N^*, multiplicative Parseval gives
~~~text
E_{m!=0} | E_{b!=0} u(b) (g(mb)-mu_g) |^2
 <= ||u||_2^2 sup_chi | vhat(chi) |^2 .
~~~
This deduction in fact works for any bounded fixed u. For the parity application the missing field mean contributes mu_g E u, negligible by the known single-query additive bound (expand canonical parity and the first bit; the scalar multiplier is absorbed by reindexing). Restoring b=0 costs O(1/N). Accordingly the mean square of the mixed parity correlation over m is O(p^(-1/6)(1+log p)^(4/3)), or O(p^(-1/4)(1+log p)^2) in the CM case. By Markov's inequality the same bounds divided by delta^2 upper-bound the fraction of multipliers with absolute correlation greater than delta. Centers are fully deterministic; this assertion is uniform in their values but a worst-case multiplier can still fall in its exceptional set. It does not cover choosing the centers as functions of the multiplier.

## Checks and provenance

The companion exact toy script verifies the multiplicative Parseval expansion as an integer sum-of-squares identity at three centers on four tiny prime-order groups. The asymptotic estimate is the written proof, not numerical extrapolation. The character-sum ingredient is David Kohel and Igor Shparlinski, https://www.i2m.univ-amu.fr/perso/david.kohel/pub/character.pdf . For related sums at two multiples, see Shparlinski, *Some Special Character Sums Over Elliptic Curves*, https://www.smm.org.mx/boletin_anterior/v15/n1.pdf . The Eisenstein endomorphism context is due to Gallant, Lambert and Vanstone, https://www.iacr.org/archive/crypto2001/21390189.pdf . The application of short multiplicative averaging and the two-center consequence are presented without a priority claim. No Lean verification.
