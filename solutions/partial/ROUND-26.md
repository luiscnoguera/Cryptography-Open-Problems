# Round 26: Recovering a spread from its Boolean function

**Proofs and deductions by Luis Noguera.** This note addresses two numbered problems from [Carlet, Chapter 13, §13.3](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517). Both results are partial relative to the original questions. These are written proofs, not Lean certifications.

## CAR-13.3.9: Counting the full-spread subclass asymptotically

Let \(V=\mathbb F_2^{2m}\), \(q=2^m\), and let \(S_m\) denote the number of full \(m\)-spreads of the fixed, labelled vector space \(V\). Count Boolean functions on \(V\), not equivalence classes. Let \(N_m\) count the functions in the full-spread subclass of Dillon's \(PS^-\cup PS^+\) construction. Then
\[
N_m=(1-o(1))\,2 S_m\binom{q+1}{q/2}.
\]
More precisely, for each fixed spread and either sign, the proportion of colourings with a second full-spread presentation is at most
\[
\min\!\left\{1,\ 2e\,{2m\brack m}_2\,2^{-(2^{\lceil m/2\rceil}+1)}\right\}.
\]
The bound is uniform in the spread: it does not assume that the starting spread is Desarguesian.

### The intersection bound

A full \(m\)-spread partitions \(V\setminus\{0\}\) into the nonzero parts of \(q+1\) pairwise disjoint \(m\)-subspaces. If an \(m\)-subspace \(W\) is not one of its members, let \(r<m\) be its largest intersection dimension with a member. The nonzero intersections partition \(W\setminus\{0\}\).

- If \(r\le\lfloor m/2\rfloor\), each intersection contains at most \(2^{\lfloor m/2\rfloor}-1\) nonzero points. Dividing \(q-1\) by this number gives a lower bound of at least \(2^{\lceil m/2\rceil}+1\) on the number of members met.
- If \(r>\lfloor m/2\rfloor\), every other intersection has dimension at most \(m-r\) because it is disjoint from an intersection of dimension \(r\) inside \(W\). Consequently at least \((q-2^r)/(2^{m-r}-1)=2^r\) other members are met. The same bound follows.

For \(m=1\) every one-dimensional subspace is already a member, so the assertion about other subspaces is vacuous.

### Colouring and reconstruction

For \(\epsilon=0,1\), colour \(k=q/2+\epsilon\) of the spread members 1 and the others 0, give nonzero vectors their member's colour, and set \(f(0)=\epsilon\). This is Dillon's construction. For completeness, any nonzero binary linear functional vanishes identically on exactly one member: the sum of its character over all nonzero vectors is \(-1\), while if it vanishes on exactly \(j\) members the same sum is \(qj-(q+1)\). The sum over the support of \(f\) is therefore \(\epsilon-k+qI\), where \(I\) records whether that unique member is coloured 1. The Walsh coefficient is then \(\pm q\), and the coefficient at zero has magnitude \(q\) by the same support count.

Choose the \(k\) members uniformly. If \(W\) meets \(h\) members off zero, the probability that all have the same colour is
\[
\frac{(k)_h}{(q+1)_h}+\frac{(q+1-k)_h}{(q+1)_h}
\le 2\left(\frac{q/2+1}{q+1}\right)^h
\le 2e\,2^{-h},
\]
where a falling factorial gives zero if the colour class is too small and \(h\le q+1\). The intersection bound and the union bound over all \(m\)-spaces now give the stated probability. Outside this exceptional event, the \(m\)-spaces monochromatic off zero are exactly the original spread members. Any full spread presenting the same \(f\) must consist entirely of such spaces, so it equals the original spread. Once the spread is known, every colour is known.

There are exactly \(2S_m\binom{q+1}{q/2}\) presentation pairs because the two binomial counts are equal and the signs have different \(f(0)\). The upper bound counts pairs and the lower bound counts only pairs in the good event, where the map to Boolean functions has singleton fibres. Since \({2m\brack m}_2\le C2^{m^2}\) for the absolute constant \(C=\prod_{i\ge1}(1-2^{-i})^{-1}\), the exceptional fraction tends to zero. No enumeration of Boolean functions is needed.

This gives an asymptotic in terms of the number of labelled spreads. It does not determine the total size of \(PS\), the proportion of that class coming from full spreads, or the number of equivalence classes. I credit Dillon for the construction; the deduction here is the recovery and counting estimate.

## CAR-13.3.17: Six further dimensions excluded

The [previous proof](CAR-13.3.17-balanced-subgroups.md), using the exponent condition of Carlet and Gaborit and the balanced-subgroup character criterion of [Pomerance and Ulmer](https://arxiv.org/pdf/1204.6705), excludes an odd prime \(p\mid R\) whenever the order of \(2\bmod p\) is odd and no other prime divisor of \(R\) belongs to \(\langle2\rangle_p\) modulo \(p\). Here \(R\) is the multiplicative order associated with a nonconstant exponent of a hyper-bent function.

We can apply this iteratively. Start with the prime factors of \((2^m-1)(2^m+1)\) as candidates. If a prime \(p\mid 2^m-1\) passes the exclusion test against the surviving list, no admissible \(R\) can contain \(p\); remove it before the next test. The invariant is that every prime factor of every admissible \(R\) remains on the list. For each row below, the listed order removes every prime of \(2^m-1\). The right column gives the factors that are never removed.

| Half-dimension \(m\) | Removal order for primes of \(2^m-1\) | Factorization of \(2^m+1\) |
|---:|---|---|
| 25 | \(31,601,1801\) | \(3\cdot11\cdot251\cdot4051\) |
| 27 | \(7,73,262657\) | \(3^4\cdot19\cdot87211\) |
| 29 | \(233,1103,2089\) | \(3\cdot59\cdot3033169\) |
| 37 | \(223,616318177\) | \(3\cdot1777\cdot25781083\) |
| 41 | \(13367,164511353\) | \(3\cdot83\cdot8831418697\) |
| 47 | \(2351,4513,13264529\) | \(3\cdot283\cdot165768537521\) |

Each row is a short arithmetic certificate: multiply the displayed factors to check the two factorizations (the middle column has multiplicity one), use trial division through the integer square root to confirm primality, and at each removal compare the other remaining primes modulo \(p\) to \(1,2,2^2,\ldots\bmod p\) up to the first return to \(1\). All six certificates were checked with exact integer arithmetic. The group order is odd since it divides the odd number \(m\).

Thus all admissible \(R\) divide \(2^m+1\) in these cases, and the [ray argument](CAR-13.3.17-balanced-subgroups.md#mersenne-prime-half-dimensions-and-dimension-18) proves that all hyper-bent functions in dimensions **50, 54, 58, 74, 82 and 94** are EA-equivalent to \(PS_{\rm ap}\). This is not a resolution of unrestricted existence or a claim of historical priority. The exceptional order in dimension 22 is not decided by this argument.
