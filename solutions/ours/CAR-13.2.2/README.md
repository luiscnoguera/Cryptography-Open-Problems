# CAR-13.2.2: Coset leaders from affine sets and binary codes

**Project proof: Luis Noguera.** [Carlet, §13.2, item 2](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=515).

Put $N=2^n$ and $n\ge2$. The supports of the coset leaders of $\operatorname{RM}(1,n)$ are exactly the following:

- At weight $s\le N/4$, all subsets of size $s$ qualify.
- At weight $s>N/4$, the affine equivalence classes of the supports are in bijection with the permutation equivalence classes of binary codes of length $s$ and dimension $n+1$ that contain the all-ones word, have minimum distance at least $s-N/4$, and have dual distance at least four. A zero dual code has no forbidden nonzero word.
- At the first weight above $N/4$, this simplifies: exactly the affinely spanning subsets qualify. More generally at $s=N/4+k$, the condition on a support is exactly that it still affinely spans after deletion of any at most $k-1$ points.

This supplies a construction from codes, not just a test on Walsh coefficients: take a generator matrix with first row all ones, remove that row, and read its remaining columns as the points of the support. If the listed code parameters are impossible at a given weight, there are no leaders at that weight.

## Proof and inverse correspondence

The distance from the indicator of $S$ to the indicator of any affine hyperplane $H$ is $s+N/2-2|S\cap H|$. This is at least $s$ exactly when $|S\cap H|\le N/4$. Complementary hyperplanes show that the cap already implies $s\le N/2$, so the distance to the constant one is also at least $s$. The distance to zero equals $s$. Thus these caps are necessary and sufficient, and give the first weight range directly.

For $s>N/4$ the support cannot lie in one affine hyperplane. Its affine evaluation code $C(S)$ has rows evaluated from $1,x_1,\ldots,x_n$, hence dimension $n+1$. For a nonconstant affine function, the evaluation weight is the number of support points outside its zero hyperplane, so the cap is equivalent to minimum distance at least $s-N/4$. The all-ones word causes no extra restriction. Every generator column is nonzero and no two agree. Thus the dual has no words of weights one or two, and the presence of the all-ones word makes every dual word even-weight. Conversely, these same properties ensure that the proposed generator-matrix construction gives $s$ distinct points of full affine span and satisfies every hyperplane cap.

Changing the basis of the code while keeping the first row fixed acts on the remaining columns by an invertible affine map; permuting code coordinates only permutes the points. Conversely an affine change of points gives exactly these row operations and coordinate permutations. This proves the stated bijection. The deletion form follows because a hyperplane containing at least $N/4+1$ support points exists precisely when one can remove at most $k-1$ points and leave a subset that does not affinely span.

In particular, the exact count at weight $N/4+1$ can be computed without Walsh spectra: count the affinely spanning subsets of that size by subtracting subsets with proper affine span, using the recurrence in [CAR-13.5.2](../CAR-13.5.2/README.md). For $n=1$ every Boolean function is affine, so only the zero function is a leader.

**Credit and scope.** Carlet states the equivalent Walsh criterion; the proof uses the standard correspondence between generator columns and binary projective codes. The project contribution is the explicit affine-orbit/code-equivalence bijection, the inverse construction, and the exact boundary-weight consequences. It does not assert a classification of binary codes with these parameters or a new covering-radius formula. Written proof, not a new Lean certificate.
