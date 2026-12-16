# Round 32: Hyper-bent functions on twelve variables

**Project proof: Luis Noguera.** In dimension 12, every binary hyper-bent function is, up to complement, the indicator of a union of exactly 32 rays of the Desarguesian spread over \(\mathbb F_{64}\). In particular, none answers [Carlet §13.3, item 17](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517) in the affirmative. This settles dimension 12, not the unrestricted numbered question. The exact-integer [verifier](round-32/verify-hyperbent.js) also reproduces the known dimension-eight conclusion. There is no Lean certificate.

## 1. Reduce the 4095 nonzero inputs to two cyclic sign vectors

Use Carlet–Gaborit's exponent condition ([paper](https://www.sciencedirect.com/science/article/pii/S0097316505000816); [Carlet's Proposition 88](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=272)). Each nonconstant exponent in the reduced polynomial of a hyper-bent function has binary weight \(n/2\). Because that is true after every invertible power substitution, an exponent of multiplicative order \(d=(2^n-1)/\gcd(e,2^n-1)\) can occur only if every exponent \((2^n-1)a/d\), for \(1\le a<d\) and \(\gcd(a,d)=1\), has this weight. Units modulo \(2^n-1\) map onto units modulo \(d\).

For \(n=12\), the surviving orders are exactly \(3,5,9,13,65\); the verifier checks the small divisor test directly. Orders 3 and 9 depend only on the exponent of the \(\mathbb F_{64}^*\) factor modulo 9, and the others only on the factor of order 65. Take a primitive \(\alpha\) in \(\mathbb F_{4096}\). Write a nonzero input uniquely as \(x=\alpha^{65j+63u}\) with \(j\bmod 63\) and \(u\bmod65\). Combining the two groups of terms gives
\[
 (-1)^{f(x)}=g_{j\bmod9}\,h_u,\quad g_j,h_u\in\{\pm1\}.
\]
To see the factors can be taken as real signs without assumptions on the polynomial coefficients, fix one coordinate in each group and subtract those two reference values in characteristic two: \(f(j,u)+f(j,0)+f(0,u)+f(0,0)=0\) in this cyclic indexing. Normalize \(f(0)=0\) at the actual zero field element by complement. Then \(W_f(0)=1+7GH\) where \(G=\sum_j g_j\) and \(H=\sum_u h_u\). With \(W_f(0)=\pm64\), the only possibility is \(GH=9\).

## 2. Walsh divisibility forces a short period

Modulo 4095, the two unit residues \(z\bmod9\) and \(w\bmod65\) can be selected independently, since \(4095=7\cdot9\cdot65\). For frequencies \(\alpha^{65i+63t}\), the Walsh value of the corresponding power substitution is
\[
 1+\sum_{u=0}^{64}h_{wu}\, A_i(u+t),\qquad
 A_i(s)=\sum_{j=0}^{8}g_{zj}\sum_{k=0}^{6}
                (-1)^{\operatorname{Tr}(\alpha^{65(i+j+9k)+63s})}.
\]
All these Walsh values are divisible by 64. We only need \(0\le i<9\), not the full range of frequencies. Write \(h_u=1-2b_u\) with \(b_u\in\{0,1\}\). The part obtained from the constant 1 is independent of \(t\), so the cyclic correlation of \(b\) with \(A_i\) is constant modulo 32 after reindexing by \(w\).

Take \(v=\min_s v_2(A_i(s)-A_i(0))\), ignoring the all-zero case and rows with \(v\ge5\). Subtracting \(A_i(0)\) changes a correlation only by a constant. After dividing differences by \(2^v\), the correlation is therefore constant modulo 2. Put \(p_i(s)=(A_i(s)-A_i(0))/2^v\bmod2\) and \(B(X)=\sum_u b_uX^u\). In the ring \(\mathbb F_2[X]/(X^{65}+1)\), the constancy for every \(w\) is precisely the implication
\[
 B(X^{-1})(1+X)\sum_s p_i(s)X^{ws}=0 .
\]
Here multiplication by \(1+X\) tests constancy of the coefficient sequence around the whole cycle. Take the gcd \(Q\) of these annihilators, over the permitted \(i,z,w\), with \(X^{65}+1\). Bézout gives \(B(X^{-1})Q(X)=0\) in the same ring.

There are just 210 nonconstant \(g\) left after requiring that \(G\) divide 9 and identifying \(g\) with \(-g\) (compensated by negating \(h\)). The verifier uses only field multiplication, binary polynomial Euclidean division and integer arithmetic. These are the full gcd counts:

| \(Q\) | Candidate signs \(g\) | Required divisor of \(H\) |
|---|---:|---:|
| \(1+X\) | 153 | 65 |
| \(1+X^5\) | 54 | 13 |
| \(1+X^{13}\) | 3 | 5 |

Indeed \(Q=1+X^d\) gives period \(d\) for \(b\), hence for \(h\) (reversal does not affect periodicity). Consequently \(65/d\) divides \(H\). None of \(65,13,5\) divides 9, contradicting \(GH=9\). Thus \(g\) is constant.

## 3. Exact classification

Absorb the constant into \(h\). The function is then constant on each nonzero \(\mathbb F_{64}\)-ray and the zero Walsh equation says that \(h\) has 32 negative signs. Conversely, for any choice of the 32 rays, the full sum on each ray is 64 or 0 by additive-character orthogonality. At each nonzero frequency exactly one ray has full sum 64, since the trace pairing over the half field has a one-dimensional kernel. On nonzero points of each ray the sum is thus 63 or \(-1\), giving \(W_f(b)=\pm64\) at all frequencies. Every invertible power permutes the rays and preserves their sizes, so bentness holds after every power substitution.

There are exactly \(2\binom{65}{32}=7{,}219{,}428{,}434{,}016{,}265{,}740\) Boolean tables, including both values at zero. This counts tables, not equivalence classes. Choosing an unselected ray as the distinguished ray gives the usual \(PS_{\rm ap}\) form.

## 4. Independent dimension-eight replay

The allowed orders are \(3,5,17\). The nonzero signs factor on the cyclic coordinates of those lengths. The zero-frequency test forces the product of the three sums to be 15 or \(-17\). Fix the last sign of each of the first two factors positive (moving any overall sign to the 17-factor) and take one cyclic rotation representative of that factor. This last normalization is multiplication by a field element of order 17, so it preserves both bentness and hyper-bentness. Of the 21,692 candidates with a nonconstant 3- or 5-factor remaining after the zero-frequency test, only 12 are bent. Each fails under the invertible seventh power. This reproduces Carlet–Gaborit's small-dimension result and does not count as a second new closure.

I credit Claude Carlet and Philippe Gaborit for the weight restriction, the known small-dimension enumeration, and the connection with the partial spread class. The deduction here uses Walsh divisibility, cyclic correlation and a polynomial gcd certificate to exclude every mixed case in dimension 12. No priority claim is made.
