# From sparse structure to a hybrid elliptic-curve lower bound

Research note by Luis Noguera. Written proof. This does not change the
numbered problem catalog or prove unrestricted ECDLP hardness.

## Comparison with published approaches

- Corrigan-Gibbs, Henzinger and Wu, [The Structured Generic-Group Model](https://www.cs.utexas.edu/~dwu4/papers/SGGM.pdf),
  extend the generic group model by exposing a partial operation. For
  prime order N their lower bound scales as Ω(min(sqrt(N), 1/δ)) under
  their precise sparsity condition. Our model below instead exposes
  adaptive unary tests on curve points, with different exceptional sets.
  We use the sparse-transcript idea, not an application of their theorem.
- Fuchsbauer, Kiltz and Loss, [The Algebraic Group Model and its Applications](https://www.iacr.org/archive/crypto2018/10993298/10993298.pdf),
  constrain how adversaries justify group-valued outputs. Their reductions
  to discrete logarithm do not establish discrete logarithm hardness.
- Corrigan-Gibbs and Kogan, [The Discrete-Logarithm Problem with Preprocessing](https://people.eecs.berkeley.edu/~henrycg/pubs/eurocrypt18discrete/),
  prove a generic tradeoff between advice size and online queries. It does
  not model arbitrary tests on elliptic-curve coordinates.
- [IACR ePrint 2026/3187](https://opencryptology.org/2026/3187) claims a
  classical subexponential asymptotic bound using Boolean tensor networks.
  If its hypotheses and analysis hold, this rules out an unrestricted
  exponential-in-bit-length lower bound of the form 2^Ω(b) in the matching
  setting. A subexponential upper bound does not establish polynomial
  runtime or practical key recovery. This note does not validate that claim.

## Hybrid model and theorem

Let P generate a prime-order subgroup G of an elliptic curve, with order N.
Choose a uniformly in F_N and give a classical algorithm opaque handles to
P and aP. It can add and subtract at most q times and compare obtained
handles. No arbitrary handles can be guessed. Additionally, on an obtained
handle it can probe a known predicate on G that takes its default value
outside a specified exceptional set, potentially different on each probe.
Tests are allowed to depend on the history. The algorithm returns an
integer scalar modulo N.

For a fixed random tape, run a symbolic simulation; let e_i bound the size
of the i-th exceptional set for the probes along its symbolic path that
query a nonconstant affine handle. If a uniform budget E bounds sum_i e_i
for every tape, then the success probability is at most

    min(1, (binom(q+2,2) + E + 1)/N).

For a nonzero rational function f on the curve, the three outcomes
zero / pole / ordinary have ordinary as their default. The exceptional
set is the union of the zeros and poles in G and has size at most 2d(f),
where d(f) is total pole degree. An identically zero function has a
constant outcome. Thus E may be taken to be twice the total pole degree
of coordinate probes on that path. The theorem also allows an arbitrary
answer on each exceptional input, rather than just a bit.

## Proof

Maintain formal affine exponents u+vX over F_N, starting at 1 and X.
Use equality of affine forms for handle equality. To answer any probe on
a constant form u, evaluate the predicate at uP; this is independent of a.
On a nonconstant form use the default answer. Fixing the tape determines
the entire symbolic path and its final scalar guess independently of a.

For a first deviation due to handle equality, two distinct affine forms
on the symbolic path must evaluate to the same exponent. There are at
most binom(q+2,2) pairs and each has at most one such a. For a first
deviation due to a nonconstant coordinate probe, the point (u+va)P must
be in that probe's exceptional set. Since v is nonzero and N is prime,
the map a → (u+va)P is a bijection onto G. That probe therefore contributes
at most e_i inputs, without any factor depending on the algebraic degree
of the multiplication-by-v map. A constant-form probe cannot be a first
deviation. Outside the union of these events the path, including the
guess, agrees with the simulation; at most one input equals that guess.
Divide the count by N and average over random tapes. This counts events
against the original uniform input, not against an input distribution
conditioned on execution staying symbolic.

In particular, constant success with q=o(sqrt(N)) requires total
exceptional-set budget Ω(N). This does not apply to raw coordinates or
balanced predicates (for example a bit test with both outcomes common),
and it does not bound the cost of a probe by its pole degree. Those are
precisely the missing restrictions for an unrestricted hardness claim.
