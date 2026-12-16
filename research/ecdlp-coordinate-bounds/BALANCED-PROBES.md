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

## Actual coordinate bits: parity and interval tests

The character probe above is not itself a coordinate bit. A different
completion argument reaches two literal bit tests: parity and the leading
bit of the representative in [0,p−1]. It also reaches any threshold test.

Let H be any subgroup of E(F_p), and T_1,...,T_k distinct rational
translations. For each j let A_j be a cyclic interval or an arithmetic
progression with nonzero step in F_p (no repeats). Set alpha_j = |A_j|/p,
and let C count points Q in H where no x(Q+T_j) has a pole and all these
coordinates belong to their respective A_j. Then, with
B = 1 + sum_{r=1}^{(p−1)/2} 1/r, we have

    |C − |H| product_j alpha_j| ≤ (4k sqrt(p) + k) B^k + k.

Here the normalized finite-field Fourier transform of the indicator of
an interval has l1 norm at most B: its constant coefficient is at most 1,
and for a nonzero frequency represented by ±r the geometric-sum bound is
at most 1/(p sin(pi r/p)) ≤ 1/(2r). Translating and multiplying the set by
a nonzero step preserve this norm, giving the progression case.

Expand the product of indicators using these transforms. On a nonzero
frequency vector, the rational function sum_j u_j x(Q+T_j) has a pole of
order two at each −T_j with u_j ≠ 0, with no cancellation because the
translations are distinct. Since p > 3, the function cannot be an
Artin–Schreier difference over the algebraic closure: any pole of
g^p−g has order divisible by p. The additive character bound on H in
[Lemma 2.2 of On the distribution of pseudorandom vectors generated by elliptic curves](https://www.sciencedirect.com/science/article/abs/pii/S1071579723001600)
is at most twice the total pole degree times sqrt(p), hence at most
4k sqrt(p). Removing any additional poles of zero-frequency terms costs
at most k. The product of Fourier l1 bounds controls the sum of the
weights, and the zero vector contributes the independent density with
an error at most k from the omitted base points. This proves the bound.

On [0,p−1], both parity classes are progressions of step 2, so the result
applies to the literal least significant bit and both outcomes. The leading
bit uses intervals. Each nonexceptional path of an adaptive strategy with
distinct translations still fixes a list of A_j and T_j to which this bound
applies. For |H| comparable to p and balanced choices, the resulting
relative error tends to zero for k ≤ c log(p)/log(log(p)) with any fixed
c < 1/2 (natural logarithms). The uniform comparator here is the product of
the individual interval or progression densities, not necessarily fair bits
when a threshold is unbalanced.

This still measures transcript probabilities, not conditional unpredictability
given the public point. In particular it does not bound arbitrary Boolean
combinations of the whole coordinate representation or arbitrary arithmetic
on the point. The geometric ingredient is the distinct location of the poles.
