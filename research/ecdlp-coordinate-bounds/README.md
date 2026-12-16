# Coordinate formula lower bounds for elliptic-curve scalar recovery

Research note by Luis Noguera. This is a lower bound in explicit models, not
a proof of unrestricted elliptic-curve discrete-logarithm hardness. No
novelty claim or change to the numbered problem catalog is made.

## Setup and invariant

Let E be an elliptic curve in short Weierstrass form over a field of prime
characteristic p > 3, and let P have order N with 2 ≤ N < p. Integers
0 through N−1 are identified with their images in the prime subfield.
For a rational function f on E, write d(f) for the total degree of its
polar divisor over an algebraic closure, with d(constant) = 0.

For the translation T(Q) = Q + P, put g = f ∘ T − f − 1. This function
cannot vanish identically: otherwise iterating N times would give N = 0
in the field. Translation preserves pole degree, so d(g) ≤ 2d(f).
Every nonzero rational function on the projective curve has the same total
degree of zeros and poles, hence g has at most 2d(f) distinct zeros.

For exact scalar recovery on the entire orbit, f(iP) = i, so g vanishes
on N−1 orbit points. Thus d(f) ≥ ceil((N−1)/2). In the equivalent discrete
two-index representation f((i+j)P), taking a forward difference in j gives
an all-ones matrix minus N times a permutation matrix. Its kernel consists
of constant vectors (solve N·S v = (sum v)·1 for the permutation S), so its
rank is N−1. This rank is an intrinsic statement about the orbit, not a
lower bound on a general circuit computing the scalar.

## Robust pole-degree bound

Let S be the set of orbit indices at which f is defined and returns the
correct scalar, and let s = |S|. Among the N cyclic adjacent pairs there
are at least 2s−N pairs with both indices in S, by inclusion–exclusion.
Discard the wrap pair (N−1, 0). Each remaining pair gives a distinct
zero of g. Consequently

    2s − N − 1 ≤ 2 d(f).

The inequality remains valid if f has poles at failed inputs. It gives a
linear pole-degree bound for success bounded above one half, including
when the sampled domain excludes the identity.

## Adaptive rational decision trees

An internal node tests whether a rational function is zero. Its regular
values are interpreted after reduction as a rational function; points at
its poles may follow any exceptional rule. A leaf returns a rational
function, which must be defined there to count as successful. This model
does not permit raw bit tests, lookups or arbitrary integer operations.
Tests of equality can be represented by a zero test of the difference if
any additionally undefined inputs are charged separately.

Fix a tree (or fix its random tape). Define its reference branch by taking
the zero outcome for any identically zero test and the nonzero outcome
otherwise. Let d_1,...,d_t be the pole degrees of tests on that branch,
and let d_out be the pole degree of its leaf. Each nonzero test can cause
a first deviation only at a zero or a pole, at most 2d_i points. Every
success outside the union of these exceptional sets must come from the
reference leaf. On the N−1 nonidentity inputs the success count is at most

    (N + 1)/2 + 2 sum_i d_i + d_out.

This bound is for the full adaptive tree, regardless of what it does
off the reference branch. Randomized strategies with a uniform bound on
reference-branch costs obey the same bound after averaging.

## Consequence for formula size

If the tests and the output are arithmetic formulas (trees, with no sharing)
built from the input coordinates x and y, constants and +, −, ×, ÷, their
pole degrees are at most three times their number of coordinate occurrences.
Indeed, x and y have pole orders 2 and 3 at the identity, respectively;
addition and multiplication have pole degree at most the sum of the
operands' degrees. The same holds for division by a nonzero rational
function because inversion exchanges zeros and poles of equal total degree.

If L is the total number of input-coordinate occurrences in the reference
tests and leaf, then 2 sum_i d_i + d_out ≤ 6L. Success on at least two
thirds of the nonidentity inputs therefore implies

    L ≥ max(0, (N − 7)/36).

The same statement with total formula size also follows. This interpretation
uses reduced rational-function semantics. For eager pointwise evaluation,
intermediate division by zero can create extra exceptional inputs even
when the final rational function is regular; those inputs must be charged
rather than treated as covered by the reduced model.

## Boundary of the result

The obstruction gives a formula lower bound, not a general arithmetic
circuit lower bound. A circuit can reuse a computed expression: for example,
t repeated squarings can raise pole degree by a factor of 2^t. Expanding
circuits into formulas can therefore cost exponentially more than running
them. Bit operations on coordinate representations are also outside this
model. A rank or degree obstruction alone does not bridge either gap.

The use of an orbit matrix and a rank invariant is inspired by
[Arithmetic tensor geometry](https://github.com/openai/math/blob/main/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex).
The finite-field proof here is independent of that preprint's theorems.
This file is a written proof, not a Lean certification.
