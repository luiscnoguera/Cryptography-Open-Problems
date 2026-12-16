# Joint distribution of a family of balanced coordinate probes

Research note by Luis Noguera. This applies to explicit quadratic-character
probes, not arbitrary bits of elliptic-curve coordinates or unrestricted
ECDLP. It is a written proof; no novelty or Lean certification is claimed.
For the standard character-sum context, see
[Fouque and Tibouchi, Section 4](https://www.normalesup.org/~tibouchi/papers/welldistributed.pdf#page=8).

## Exact parity criterion

Let E be in Weierstrass form over F_p, with p > 3, and suppose that
E(F_p) itself is cyclic of odd prime order N. Fix R ≠ O. For T in E(F_p),
define f_T(Q) = x(Q+T) − x(R). Away from its zeros and poles, probe T
returns the quadratic character χ(f_T(Q)), a sign. At zeros and poles,
record a separate exceptional outcome.

The divisor of f_T is (R−T) + (−R−T) − 2(−T). The two zeros are simple
and distinct, since 2R ≠ O; the pole is double. The odd part of the divisor
can therefore be represented by an edge from −R−T to R−T. As T runs over
the group these edges constitute a single N-cycle: each advances by 2R,
which generates the group. Every nonempty proper selection of edges has a
vertex of odd degree. Thus every corresponding product of f_T has an odd
valuation, and is not a square even over the algebraic closure.

The complete selection is genuinely different. Its divisor is zero:
every rational point occurs twice as a zero and with total multiplicity
two as a pole. Hence the full product is a nonzero constant. The formal
quadratic characters of the full product are therefore constant wherever
all factors are individually regular and nonzero. This is an identity of
rational functions; for the complete selection there may be no rational
point where all individual probes are defined, so this is not a claim of
an observable full-length parity on that domain.

## Quantitative joint distribution

Choose k distinct translates, with 1 ≤ k < N. For each sign string
b in {−1,1}^k, let M_b count rational Q at which the k probes are all
nonexceptional and return b. Then

    | M_b − N/2^k | ≤ (k + 4) sqrt(p) + 3k.

To see this, let U be the common nonexceptional set, removing at most
3k rational points. For a nonempty subset I of j probes, normalize the
quadratic cover of E given by z² = product_{i in I} f_i. The odd-valuation
criterion above makes it geometrically connected. There are at most 2j
geometric ramification points, so Riemann–Hurwitz gives genus at most
1+j. Over U the excess of rational points in each fiber over 1 is the
quadratic character of the product. Outside U that excess has absolute
value at most 1. Hasse–Weil on both curves gives

    |sum_{Q in U} χ(product_{i in I} f_i(Q))| ≤ (4 + 2j) sqrt(p) + 3k.

Expand the sign-pattern indicator as the product of
(1 + b_i χ(f_i(Q)))/2. The empty subset contributes |U|/2^k. In the
nonempty terms, the average j over all 2^k subsets is k/2. Summing
the displayed bounds and adding the empty-subset error gives the claim.

This also applies to each fixed nonexceptional root-to-leaf transcript of a
deterministic adaptive strategy using distinct translates along that path:
fixing the transcript fixes the sequence of translates to which the bound
applies. For N comparable to p, the error is small relative to N/2^k
when, for example, k ≤ (1/2 − ε) log₂ p for fixed ε > 0 and large p.
This is a statement about the distribution of sign transcripts. It does
not show that such tests reveal zero information about the scalar,
and it does not extend to arbitrary coordinate bits or longer computations.
