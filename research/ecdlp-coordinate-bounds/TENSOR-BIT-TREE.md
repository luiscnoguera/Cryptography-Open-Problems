# A correlation tensor gives a near-minimal existential bit tree

Research note by Luis Noguera. Written proof. This is information-theoretic
separation, not an efficient ECDLP algorithm or a computational lower
bound. No numbered catalog entry is closed.

## Statement

Let H be a prime-order subgroup of an elliptic curve over an odd field,
with order N > 2. Choose one fixed threshold predicate b of the x-coordinate,
assigning a fixed value at the identity. The threshold can be chosen so
that b marks either (N−1)/2 or (N+1)/2 points. There exists a single finite
binary decision tree that determines every scalar a from Q=aP using
only observations b([m]Q+T), where m is nonzero modulo N and T is in H.
Its worst-case depth is at most

    ceil(log2 N) + 10.

Every binary decision tree separating N possibilities has depth at least
ceil(log2 N), since a depth-d tree has at most 2^d leaves. This result
does not bound the cost of finding or storing the existential tree,
or provide a succinct decoder.

## Arithmetic correlation tensor

Write X for the point set H and mu for the fraction marked by b. The
affine permutations alpha:Q↦[m]Q+T act sharply transitively on ordered
pairs of distinct elements of X: the two images uniquely determine m
and T over F_N. For each alpha take the vector v_alpha in Q^X with
entries b(alpha(Q))−mu. The averaged order-two tensor is

    E_alpha [v_alpha tensor v_alpha]
      = mu(1−mu) N/(N−1) (I − J/N),

where J is the all-ones matrix. The diagonal entries are the variance
mu(1−mu); pairwise transitivity makes all off-diagonal entries equal,
and row sums are zero because every v_alpha is centered. Thus the tensor
is a scalar projector of rank N−1, independent of the chosen labeling of H.

Contract it with 1_S tensor 1_S for any candidate set S of s points.
If X_alpha is the number of marked points after applying alpha to S,
the result is

    E X_alpha = mu s,
    Var X_alpha = mu(1−mu) s(N−s)/(N−1) ≤ s/4.

In particular, some affine test splits S so that neither child is larger
than s/2 + sqrt(s)/2 + s/(2N), provided |mu−1/2| ≤ 1/(2N).

## A tree with one bit per level

For an odd-order subgroup every nonidentity x-fiber consists of a pair
Q,−Q. The prefix sizes of the sorted distinct x-coordinates run through
all even integers from 0 to N−1. Give the identity bit 0. One of the
integers (N−1)/2 and (N+1)/2 is even; choose that prefix size as the
threshold. Then the balance hypothesis holds exactly.

At each node choose an affine test supplied by the variance inequality,
or stop if the candidate set is a singleton. For the larger child,

    s_next ≤ s/2 + sqrt(s)/2 + 1/2
           ≤ (sqrt(s)/sqrt(2) + 1/sqrt(2))².

Starting at s=N, after ceil(log2 N) levels every surviving set has
square root at most 1 + 1/(sqrt(2)−1) = 2 + sqrt(2), and hence has
integer size at most 11. Any two distinct survivors can be separated
by an affine test: map the ordered pair to one point of bit 0 and one
of bit 1 using sharp pairwise transitivity. Repeating on nonsingletons
needs at most s−1 ≤ 10 additional tests on any path. This proves the
depth bound.

## Connection and scope

This finite orbit tensor is an exact rational projector, rather than an
estimate from the number-field comparison theorem in
[Arithmetic tensor geometry](https://github.com/openai/math/blob/main/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex).
The reusable step is to average the tensor over arithmetic symmetries,
then contract with the current subset to obtain a guaranteed splitting
test without constructing it. The tree may depend on large candidate sets;
a small depth is not a small arithmetic or Boolean circuit for recovering
the scalar. No claim about intrinsic hardness follows from the rank.
