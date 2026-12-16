# CAR-13.3.17: A number-theoretic exclusion for hyper-bent functions

**Author of this deduction: Luis Noguera.** This is a partial answer to [Carlet's hyper-bent question](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517). It rules out an EA-inequivalent example in dimension \(2m\) whenever \(2^m-1\) is a Mersenne prime and \(m\ge3\). It also rules one out in dimension 18. In dimension 22 it identifies the only additional exponent orbit left by this argument. The unrestricted existence question is not closed.

## From power permutations to balanced subgroups

Put \(M=2^{2m}-1\). For a positive exponent \(e<M\) in the reduced field polynomial of a hyper-bent function, let \(R=M/\gcd(e,M)\). All representatives of the exponents \((M/R)a\), \(a\in(\mathbb Z/R\mathbb Z)^\times\), must have binary weight \(m\).

Indeed, [Carlet–Gaborit](https://www.sciencedirect.com/science/article/pii/S0097316505000816) show that all nonconstant exponents present in a hyper-bent polynomial have weight \(m\) (also [Carlet, Proposition 88](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=272)). Precomposition with a power permutation preserves hyper-bentness and permutes the positive reduced exponents modulo \(M\), without coefficient cancellation between distinct exponents. The units modulo \(M\) project onto the units modulo \(R\), by the Chinese remainder theorem on prime powers; their orbit of \(e\) is the set stated above. A possible exponent \(M\) itself is excluded by the same weight condition, since it has weight \(2m\).

The repeating binary expansion of \(a/R\) has a block of \(2m\) digits equal to the padded binary expansion of \((M/R)a\), taking \(1\le a<R\). Its ones count the indices \(j=0,\ldots,2m-1\) for which the positive representative of \(2^j a\bmod R\) is above \(R/2\): each digit is the integer part of twice the current fractional part. Each element of the coset \(a\langle2\rangle_R\) is visited equally often, since \(\operatorname{ord}_R(2)\mid 2m\). Thus the all-weights-\(m\) condition is exactly that \(\langle2\rangle_R\) be a balanced subgroup in the sense of [Pomerance and Ulmer](https://arxiv.org/abs/1204.6705): every coset has equally many representatives on the two sides of \(R/2\). This equivalence is an exponent test, not a sufficiency theorem for bentness.

## A prime obstruction

Let \(p\mid R\) be an odd prime with odd order of \(2\) modulo \(p\). Suppose no other prime \(\ell\mid R\) belongs modulo \(p\) to \(\langle2\rangle_p\). Then \(R\) is inadmissible.

The quotient of \((\mathbb Z/p\mathbb Z)^\times\) by \(\langle2\rangle_p\) is cyclic of even order. Choose a faithful character on that quotient and pull it back to a character \(\chi_p\) modulo \(p\). It is odd (because \(-1\) has nontrivial order two in the quotient), primitive, and has kernel precisely \(\langle2\rangle_p\). Its lift to \(R\) is odd and trivial on \(\langle2\rangle_R\). By [Pomerance–Ulmer, Theorem 2.1 and Proposition 2.4](https://arxiv.org/pdf/1204.6705), a balanced group would make the half-interval sum of this character zero. But \(R\) is odd and every prime of \(R\) outside the conductor \(p\) satisfies \(\chi_p(\ell)\ne1\); these are exactly the hypotheses ensuring the half-interval sum is nonzero. This contradicts balance.

## Mersenne-prime half-dimensions and dimension 18

Suppose \(A=2^m-1\) is prime with \(m\ge3\); then \(m\) is an odd prime. For any divisor \(R\mid (2^m-1)(2^m+1)\) containing \(A\), use \(p=A\). Its order of 2 is \(m\), and the representatives of \(\langle2\rangle_p\) are \(1,2,\ldots,2^{m-1}\) in successive powers of two. Any other prime divisor of \(R\) divides \(B=2^m+1\). This \(B\) is divisible by 3 and is greater than 3, so all its prime factors are at most \(B/3<A\). Being odd primes greater than one, none is a power of two in that representative range. The prime obstruction excludes \(R\). Therefore every allowed order divides \(B\), equivalently every exponent is a multiple of \(A\).

For dimension 18, \(A=511=7\cdot73\), \(B=513=3^3\cdot19\). If \(7\mid R\), then \(\langle2\rangle_7=\{1,2,4\}\), and \(73,3,19\) have residues \(3,3,5\), respectively. So the obstruction applies. If \(73\mid R\) and \(7\nmid R\), then \(\langle2\rangle_{73}=\{1,2,4,8,16,32,64,55,37\}\) contains neither 3 nor 19. The order is nine, and the obstruction again applies. Thus every exponent again is a multiple of \(A\).

In either case \(f\) is invariant under multiplication by the nonzero elements of \(\mathbb F_{2^m}\). After adding a constant, normalize \(f(0)=0\). The support is then a union of nonzero parts of spread rays. Its bent weight must be the smaller one, \(2^{m-1}(2^m-1)\): the larger weight is not divisible by \(2^m-1\) for \(m\ge3\). Choose an unselected ray and carry it to the distinguished unselected ray by multiplication by a nonzero field scalar. This is an invertible binary linear change, and the resulting function has the standard \(PS_{\rm ap}\) representation with a balanced function of the ray index. Thus the original is EA-equivalent to \(PS_{\rm ap}\).

## Dimension 22: one exceptional non-Dillon order

Here \(A=2047=23\cdot89\), \(B=2049=3\cdot683\), with 683 prime. If \(89\mid R\), the prime obstruction applies: \(\langle2\rangle_{89}=\{1,2,4,8,16,32,64,39,78,67,45\}\) avoids \(23,3,683\bmod89\). An order containing 23 but not 89 must be one of \(23,69,23\cdot683,3\cdot23\cdot683\).

- Order 23 is excluded by its odd order of 2.
- For \(23\cdot683\) and \(3\cdot23\cdot683\), use the product of the odd quadratic character modulo 23 and a character modulo 683 faithful on the quotient by \(\langle2\rangle_{683}\). The latter quotient has order 31, since \(2^{11}\equiv-1\pmod{683}\) and 2 has order 22. Both characters are trivial on 2 and are nontrivial at their own moduli. The product is odd and primitive modulo \(23\cdot683\). At 3 the first character is one because \(3\equiv2^8\pmod{23}\); the second is not one, since the powers of 2 modulo 683 are the eleven powers \(2^j\) for \(0\le j\le10\) and their negatives, and these do not include 3. The character criterion excludes both orders.
- At order 69, \(\langle2\rangle\) has index two and does not contain \(-1\). The only odd character trivial on it is induced from the quadratic character modulo 23. As that character equals one at 3, the half-interval sum vanishes by the same criterion. Thus this particular order does pass.

All non-Dillon exponents in dimension 22 are therefore confined to the order-69 orbit, if any occur. The remaining bentness and EA questions cannot be decided from the exponent test alone.

I credit the exact exponent-weight condition to Carlet–Gaborit, and the character criteria to Pomerance–Ulmer. The work here is the binary-expansion transfer and the resulting dimension restrictions. Nothing was inferred from a search, and no Lean certification or priority is claimed.
