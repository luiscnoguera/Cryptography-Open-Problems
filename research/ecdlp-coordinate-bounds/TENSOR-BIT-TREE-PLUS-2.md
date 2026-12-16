# Refining the existential bit-tree depth to two extra queries

This research note refines the [orbit-tensor bound](TENSOR-BIT-TREE.md).
For exactly the same allowed probes, the depth is at most
ceil(log2 N)+2. The information-theoretic lower bound is ceil(log2 N).
The written proof and Lean certification scope are below. No novelty claim is made.

The related literature on [generalized binary search](https://arxiv.org/abs/0910.4397)
studies the same broad split-selection question. We did not identify there
an exact optimal additive constant for this fixed-threshold affine family.
[Standard point compression](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-186.pdf)
uses different observations and is not a depth comparison for this family.

## Four candidates split exactly

Use the notation of the original tensor proof. Let X count the 1 answers
on a candidate set of size s for a uniformly random affine probe. Then
E X = mu*s and Var X = mu*(1−mu)*s*(N−s)/(N−1), with
mu = (N±1)/(2N). At s=4, direct substitution gives

    E[(X−2)^2] = 1−3/N < 1.

If every split missed 2, this nonnegative integer square would always
be at least 1. Thus a 2+2 split exists. Sets of two or three points can
be split by choosing any pair and using a probe distinguishing that pair.
Consequently every set of at most four candidates finishes in two rounds.

## Large sizes

For a general s, the variance bound gives a probe whose larger side
s' satisfies s' ≤ alpha*s + sqrt(s)/2, where alpha=(N+1)/(2N).
Let c=1/(2 sqrt(2)). Because alpha≥1/2,

    sqrt(s') ≤ sqrt(alpha) sqrt(s) + c.

Let h=ceil(log2 N). Iterating h times (or stopping on singleton leaves)
gives sqrt(s_h) ≤ (1+1/N)^(h/2) + c/(1−sqrt(alpha)).
For N≥512, h/N ≤ 10/512: the worst starting point in a dyadic block
is its smallest integer, and h/2^(h−1) decreases for h≥10.
Thus the first term is bounded by exp(5/512)<100/99, using
exp(u)≤1/(1−u) for 0≤u<1. Also sqrt(alpha)<71/100 and c<71/200.
Therefore

    sqrt(s_h) < 100/99 + 71/58 < sqrt(5).

There are at most four candidates left, requiring at most two more probes.

## Finite check for smaller sizes

The following integer-only check verifies N=3,5,...,511, which includes
all remaining prime subgroup sizes. For every s let t be the largest
admissible integer larger-child upper bound from
alpha*s + sqrt(s)/2, capped at s−1. When s=2 or 3, pair separation
guarantees progress and permits the bound ceil(s/2); when s=4 use the
exact split proved above. For s≥5 the variance bound itself is below
s (already alpha≤3/5 for N≥5). The checks over odd composite N are
only numerical consistency checks, not claims about affine transitivity
on composite-order subgroups.

```python
for n in range(3, 512, 2):
    depth = [0] * (n + 1)
    for s in range(2, n + 1):
        t = (s + 1) // 2
        if s >= 5:
            for candidate in range(t, s):
                lhs = 2*n*candidate - (n+1)*s
                if lhs <= 0 or lhs*lhs <= n*n*s:
                    t = candidate
        depth[s] = 1 + max(depth[1:t+1])
    assert depth[n] <= (n-1).bit_length() + 2
```

The conclusion concerns the number of observations in an existential
decision tree. It neither gives an efficient selection or decoding
algorithm nor compares the computational cost with that of ECDLP.

## Lean 4 verification

The final theorem [`affine_prime_depth_plus_two_of_count`](AffineOrbit.lean)
takes a binary predicate on `ZMod N` with imbalance one and proves the
existence of an identifying adaptive bit tree of depth `Nat.clog 2 N + 2`.
The formalization proves the actual affine reindexings, the orbit correlation
tensor, the contraction and exact four-candidate split, and the depth
recurrence for all sizes. The hypothesis that the coordinate threshold
on an elliptic-curve subgroup gives a balanced predicate on the scalar
labels is justified in the [written geometric argument](TENSOR-BIT-TREE.md);
the curve-specific coordinate geometry is not formalized here.

The Lean package is separate from the root catalog:

```sh
cd research/ecdlp-coordinate-bounds
lake exe cache get
lake build
```

The build uses Lean and mathlib v4.19.0. The finite size check for N < 512
uses `native_decide` (and thus Lean's native evaluation trust); the symbolic
proof of the bound for N ≥ 512 does not use that check. There is no `sorry`
and no project axiom. No bound on computational time or space for finding
or evaluating the existential tree is claimed.
