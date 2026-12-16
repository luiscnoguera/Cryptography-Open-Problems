# Adaptive coordinate-bit transcripts with biased translations

Research note by Luis Noguera. This generalizes
[RANDOM-SHIFT-BOUNDS.md](RANDOM-SHIFT-BOUNDS.md) from a single uniformly
random translation to a sequence with adaptively chosen, possibly
nonuniform translation distributions. Written proof, not Lean.

## A one-step bound in terms of the posterior

Let H be a cyclic group of order N. Let g:H→{0,1} be any probe whose
nontrivial normalized Fourier coefficients have modulus at most eta.
For the coordinate bits in the companion note, eta is
O(sqrt(p) log²(p)/N), uniformly in the bit position. Let pi denote an
arbitrary posterior probability mass function for the secret Q. Let
m be invertible modulo N and T be independent of Q conditional on the
current history, with distribution nu. Define

    r(t) = Pr_{Q ~ pi}(g([m]Q+t)=1),   r0 = average_H g,
    V(pi) = N sum_q pi(q)^2 − 1,       D = N max_t nu(t).

The normalized squared l2 norm over uniform t of r(t)−r0 is at most
eta² V(pi). Indeed, the pushforward of N*pi−1 through [m] has the same
squared l2 norm V(pi); correlation with g then bounds each nontrivial
Fourier mode by eta times the corresponding mode of the centered density.
This is Parseval and the finite-group convolution identity. In particular,

    TV( (T,g([m]Q+T)), (T,Bernoulli(r0)) )
      = sum_t nu(t) |r(t)−r0| ≤ eta sqrt(D V(pi)),

where the benchmark bit is drawn independently of the benchmark T.
The inequality follows from Cauchy–Schwarz under nu and the fact that
nu's density relative to uniform is at most D. The delay or size of a
scalar multiplication is irrelevant to this bound; only invertibility
of m is used.

Two useful companion bounds follow by Fourier expansion. Write
A(pi) = sum_{chi ≠ 1} |E_pi conjugate(chi(Q))|, and use the same
definition for A(nu). If the shift is deterministic, or simply chosen
with any bias, the joint TV expression above is at most eta A(pi).
If the shift is *not observed* and only the marginal of the bit is
compared, the bias is at most

    eta min( A(pi), A(nu), sqrt(V(pi) V(nu)) ).

The marginal bound is not a replacement for the joint bound: for
uniform nu the marginal is exactly r0 even if the observed shift
strongly changes the conditional bit.

## Accumulation over a fully adaptive path

Start with Q uniform on H. At each round the policy can use the entire
past to choose a probe, an invertible multiplier, and a fresh distribution
nu for a translation. Every probe has the same Fourier bound eta, and
every translation distribution has density at most D relative to uniform.
Fresh random coins are independent of Q given the history. Count one output
bit per round. The transcript may include shifts, probes, and the policy's
random coins. In the ideal experiment the same policy acts on the generated
history, and each real probe result is replaced by a fresh Bernoulli bit
having the full-group mean of the chosen probe.

For k rounds the transcript laws have total variation distance at most

    min(1, eta sqrt(D) sum_{j=0}^{k−1} sqrt(min(2^j,N)−1)).

Proof: fix all policy random tapes used through round j. As Q varies,
the deterministic policy generates at most 2^j histories. Even if it
selects different shifts on different histories, each history corresponds
to a cell S of a partition of H. Given the tape and a realized history,
the posterior is uniform on S. With mu=|S|/N this gives
V=1/mu−1. Averaging over the cells, E(1/mu) equals the number of
nonempty cells, at most min(2^j,N). Averaging again over the tapes and
using concavity of the square root bounds E sqrt(V) by
sqrt(min(2^j,N)−1). We can include past tapes in the transcript for the
bound and drop them later; fresh seeds in the next step are integrated
before taking the conditional TV bound. If a fresh seed itself is revealed
with that step, the conditional distance is the same average over seeds,
because the seed affects the bit only through the tested shift (choices
of probe and multiplier can be fixed before the shift is sampled).

Apply the one-step bound at each real history. The distance between the
two next-round laws is at most the expected conditional distance over
real histories plus the distance already accumulated: insert the
intermediate distribution obtained by applying the ideal transition to
the real prefix, and use contraction of total variation under a common
transition. Summing proves the claim.

When N is comparable to p and D is polylogarithmic in p, the bound tends
to zero for k ≤ (1−epsilon) log₂(p) for every fixed epsilon > 0. Multipliers,
probe choices, and the bias of the next shift may depend on past bits.

## Exact boundary

This is a guarantee about transcript laws. It does not say that a transcript
is independent of Q: the first round has the exact benchmark law even
though the bit is deterministic given Q and the observed shift. The
argument does not cover shift distributions concentrated on arbitrary
adversarial points with a useful bound, nor does it cover an algorithm
given all the raw coordinates initially. The supremum over such algorithms
is not bounded by this theorem.
