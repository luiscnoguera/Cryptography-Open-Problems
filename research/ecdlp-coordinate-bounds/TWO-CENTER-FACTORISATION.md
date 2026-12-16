# Two distinct x-centers: exact scope of the reflection barrier

This note concerns a relaxation of the coordinate-bit model. It does not give an attack, an efficient construction of the predicates from coordinates, or a counterexample for fixed canonical coordinate bits.

## 1. Complete factorization in the relaxed model

Let H=<P> have odd prime order N. Give x(O) a separate symbol. For every nonzero m modulo N and center c, the fibers of a -> x([m](a-c)P) are exactly the orbits of R_c:a -> 2c-a. This follows from the fibers of x being {Q,-Q}, with the singleton at infinity.

**Theorem.** For distinct c,d and every target sign h:Z/N -> {+1,-1}, there are two signs f and g constant on the respective R_c and R_d orbits such that f(a)g(a)=h(a) for every a. They are unique up to changing both signs simultaneously. Therefore the same is true when f and g are arbitrary Boolean functions of the two x coordinates, for any two nonzero multipliers.

Proof. Put the R_c orbits on the left and the R_d orbits on the right of a bipartite graph, and for each a add an edge between its pair of orbits. There are N edges and N+1 vertices. It is connected because any composition of the two reflections stays within a connected component, and their product is translation by 2(c-d), nonzero and generating Z/N. The graph is a tree. Choose a sign at any root and propagate across each edge, requiring the product of its endpoint signs to equal h(a). There is no cycle to cause conflicting requirements and the initial sign is the only freedom.

The requirement of prime order is used only for connectivity. For odd composite N, reflections act on the cosets modulo g=gcd(N,c-d), pairing them apart from one fixed coset. The graph then has (g+1)/2 components and cycle rank (g-1)/2, so arbitrary edge labels need not factor.

## 2. Even marginal balance and marginal parity-correlation are insufficient

Choose centers 0 and 1 and let h(a)=(-1)^a for the canonical integer representative a. Put r=(N-1)/2. One factorization on these two orbit sets is described on the *abstract scalar labels* by
~~~text
f(0)=1
f(2j)=(-1)^(j-1), 1<=j<=r
f(2j+1)=(-1)^(j+r-1), 0<=j<r
g(a)=(-1)^a f(a).
~~~
The even and odd subsequences give f(-a)=f(a) and g(2-a)=g(a) modulo N. For example the equivalent recurrence f(a+2)=h(-a)h(a+2) f(a) uses the canonical representatives at the wraparound; the displayed endpoints satisfy it. The sums on the even and odd subsequences of f are 1+(r mod 2) and (r mod 2), respectively. Therefore E f=(1+2(r mod 2))/N and E g=1/N. Also E(hf)=E g and E(hg)=E f. Both factors are nearly balanced, and each separately has parity correlation at most 3/N, but the product has parity correlation 1 exactly.

This is a rigorous obstruction to proving a two-query bound from fiber cardinality, negation symmetry and marginal balance or marginal correlation alone. The two predicates are arbitrary tables on the coordinate image. Nothing here gives a canonical coordinate bit with this behavior and nothing gives a short circuit evaluating the tables from actual coordinates.

## 3. The canonical-bit gap is real, even for two different centers

For the same multiplier in both queries, let A and B be their sign functions on the field coordinate, and use normalized additive Fourier coefficients on F_p. Two distinct translated x-functions have distinct double poles. Expand A and B in additive characters and h in the characters of the prime-order subgroup. Each nonconstant field phase is a linear combination of the two translated x-functions and has total pole order at most four. The Kohel--Shparlinski bound gives O(sqrt(p)) uniformly for each twisted term. The Fourier norm of h is O(1+log N). The constant field phase contributes at most 1/N after normalization; the at most two values involving O may be removed at a normalized cost at most 2/N by giving the field functions any fixed sign at those points for this estimate. Thus
~~~text
|E h(a) A(x([m](a-c)P)) B(x([m](a-d)P))|
 <= O( (sqrt(p)/N)(1+log N) ||Ahat||_1 ||Bhat||_1 + 1/N ).
~~~
Accordingly, for N comparable with p, any such relaxed perfect factorization forces the product of the field Fourier norms to be Omega(sqrt(N)/(1+log N)), no matter how the tables are extended by signs outside the coordinate images. A canonical coordinate bit has Fourier norm at most O(log^2 p), by expanding the periodic square wave and then restricting its harmonics to the canonical field representatives. The arbitrary-predicate counterexample is therefore not an obstruction to the known same-scale theorem for actual bits. The unresolved case needs a bound involving the structure of literal coordinate bits and *joint* dependence at unrelated scales.

The exact companion verifier checks connectivity and parity factorization for 5,068 pairs of centers at small prime orders, every Boolean target for a further 3,032 small cases, and the displayed mean identities at 500 odd orders. The infinite statement uses the tree proof, not extrapolation. Reference: D. Kohel and I. Shparlinski, https://www.i2m.univ-amu.fr/perso/david.kohel/pub/character.pdf . No general ECDLP hardness conclusion and no claim of an efficient predicate or attack.
