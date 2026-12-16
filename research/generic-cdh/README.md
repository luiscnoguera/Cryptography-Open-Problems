# Generic computational Diffie–Hellman

Project note by Luis Noguera. This is a reconstruction of the classical
generic-group lower bound of [Victor Shoup (EUROCRYPT 1997)](https://www.shoup.net/papers/dlbounds1.pdf),
not a novelty claim or a proof of security of a concrete curve. This research
note does not change the problem catalog.

## Claim

Let a cyclic group have prime order p and generator P. Choose a and b
independently and uniformly in F_p. Give a classical algorithm random injective
labels for P, aP, and bP, and allow at most q addition/subtraction oracle calls
on already obtained labels. Require its answer to be a previously obtained label.
Write m = q + 3. Then its probability of returning the label of abP is at most

    min(1, binom(m, 2)/p + (2p - 1)/p²).

Thus a fixed positive success probability as p grows requires Ω(√p) group
operations in this model.

## Proof

Fix the algorithm's random tape. First run a symbolic simulation, sampling
fresh labels uniformly without replacement for distinct coefficient triples.
The three initial triples represent 1, a and b. A group operation adds or
subtracts triples. Repeated triples reuse the same label. The entire simulated
trace, including adaptively chosen operations and the final output triple, is
independent of (a,b). If m > p, the stated bound is already trivial, so the
symbolic simulation can be taken to have enough available labels.

Couple the true run to the symbolic one by using the same fresh label whenever
a newly encountered triple evaluates to a group element not yet seen. Under a
uniform random encoding, labels exposed this way are fresh and uniform without
replacement; if the runs separate, finish the true encoding by lazy sampling.
They can first separate only when different triples have equal evaluations.
This includes collisions among the public inputs. In that event mark the sampled
pair (a,b) exceptional; otherwise all observed labels and the chosen output
agree with the simulation.

For each pair of distinct triples, equality is a nonzero affine equation in
a and b, with at most p solutions. There are at most binom(m,2) candidate pairs.
For the chosen output triple (c,u,v), being correct means
ab = c + ua + vb. Each a other than v gives exactly one possible b, while a = v
can give at most p. This contributes at most 2p - 1 more inputs.
The union bound counts all pairs on which the true run can succeed. Divide by
p², then average over the symbolic labels and the algorithm's random tape.

The structural point is the distinction between the linear span of 1, a, b
and the mixed term ab. Counting coincidences is essential: equality of
evaluations can reveal information even when equality of formal expressions
does not. No claim about algorithms that inspect actual curve coordinates,
arbitrary-label queries, quantum queries, or deployed protocol security
follows from this certificate.

## Lean scope

`GenericCDH.lean` proves expression normalization, the affine collision bound,
the mixed-term bound, and the finite union bound for each fixed symbolic trace.
`AdaptiveCDH.lean` formalizes decision trees whose tests compare obtainable
affine expressions. It proves three additional steps:

- Evaluation and symbolic execution choose the same output unless an unequal
  pair tested on the symbolic path has equal evaluations.
- Counting those exceptional inputs together with the symbolic output's wins
  bounds the success count of the full adaptive tree. The inputs are never
  conditioned on the absence of a collision.
- The uniform bound also holds for the aggregate success count when a finite
  strategy seed and a field-input pair are sampled independently and uniformly.
  Dividing by the number of seeds times p² gives the probability bound when the
  seed set is nonempty. The bound is parameterized by the number of distinct
  pairs tested on the symbolic path. For the group-query bound in the written
  proof, comparisons can be oriented consistently and cached, giving at most
  binom(q + 3, 2) such pairs.

`LabelSampling.lean` proves the local deferred-sampling symmetry: swapping
two unused labels bijects the sets of encoding permutations for the two
candidate answers, while preserving all previous assignments. This supplies
the equal-fiber step in the lazy-sampling argument. The full coupling of the
two runs, including their marginal distributions, and the query-budget
translation remain written arguments. The tree theorem does not assume that
arbitrary real coordinates can be modeled by these equality tests. The general
finite-field counting lemmas specialize to the prime field.

With Lean and mathlib pinned to v4.19.0, from this directory run:

    lake exe cache get
    lake build

The main theorems print their axiom dependencies. No added axioms or
`sorry` are used. The standalone package leaves the root build unchanged.
