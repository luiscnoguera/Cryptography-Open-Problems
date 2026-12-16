# Round 39: A single-edit theorem for absolute autocorrelation at most four

**Project proof: Luis Noguera.** This generalizes the scalar exclusions in [Round 30](ROUND-30.md). It does not classify all pairs in CAR-13.6.20, for which the book's Nyberg range is \(n/2<m<n\).

## Scalar theorem

Let \(f\) be a Boolean function on \(n\ge4\) inputs, let \(N=2^n\), and let \(C(a)=\sum_x(-1)^{f(x)+f(x+a)}\) and \(W(u)=\sum_x(-1)^{f(x)+u\cdot x}\). Then \(|C(a)|\le4\) for all \(a\ne0\) if and only if \(n\) is even and \(f\) is either bent or exactly one bit flip away from a bent function. In the latter case the unique repair point is the binary sum of the support.

Let \(S\) be the support of \(f\). For \(a\ne0\), \(C(a)=N-4|S|+8d_a\), where \(d_a\) counts unordered pairs in \(S\) with difference \(a\). If \(|S|\) is even, all \(C(a)\) vanish off zero, so \(f\) is bent. Otherwise all \(C(a)\) off zero are \(\pm4\). Parseval and the identity \(W(u)^2=\sum_a C(a)(-1)^{u\cdot a}\) give
\[
 \mathbb E W^2=N,\qquad \mathbb E(W^2-N)^2=16(N-1),
\]
where the average is over \(u\).

Put \(s=\bigoplus_{x\in S} x\). Expanding the Walsh sum on the support gives \(W(u)\equiv W(0)+4u\cdot s\pmod8\). Because \(|S|\) is odd, translating the inputs by \(s\) (multiplying \(W(u)\) by \((-1)^{u\cdot s}\)) makes this residue constant. Indeed \(W(0)\) has residue \(2\) or \(6\) and those two residues are opposites. Complement if necessary to make the signed Walsh lattice \(2\bmod 8\). Neither operation changes the two moment identities. Write \(\mu=\mathbb E W=(-1)^{f(0)}\) for the normalized table.

For any signed integer \(c\equiv2\bmod8\), the polynomial
\[
 P_c(W)=(W-c)^2((W+c)^2-16)
\]
is nonnegative on the entire lattice because \(W+c\equiv4\bmod8\). Its expectation is
\[
 \mathbb E P_c(W)=\mathbb E (W^2-c^2)^2-16\mathbb E(W-c)^2
               =(N-c^2)^2-16(c-\mu)^2.
\]
Consequently \(|N-c^2|\ge4|c-\mu|\).

Take \(a\) to be the largest positive integer congruent to 2 modulo 4 with \(a\le\sqrt N\), and put \(b=a+4\). The signed representatives in the permitted lattice are \(c=\varepsilon a\) and \(c'=-\varepsilon b\), where \(\varepsilon=\pm1\). Since \(a^2\le N<b^2\), the two inequalities give
\[
 (a+2)^2-4-4\varepsilon\mu\le N\le(a+2)^2-4-4\varepsilon\mu.
\]
Both \(N\) and \((a+2)^2\) are multiples of 16, so \(\varepsilon\mu=-1\) and \(N=(a+2)^2\). In particular \(n\) cannot be odd.

Both quartics now have expectation zero and are nonnegative pointwise. Thus every actual Walsh coefficient is a root of both. Their intersection is exactly \(\{\varepsilon a,-\varepsilon(a+4)\}\). Since \(\mu=-\varepsilon\), flipping the normalized value at zero adds \(2\varepsilon\) to all coefficients, making them \(\pm(a+2)\) and the new table bent. The translation identifies the original repair point as \(s\). Every bent table in even dimension \(n\ge4\) has Walsh values constant modulo 8 (either 4 or 0), so the same congruence forces its support sum to be zero. This proves uniqueness. Conversely, one flip to a bent function changes each nonzero autocorrelation by exactly four in magnitude, since that point appears in two identical summands.

For odd \(n\ge5\), the maximum absolute autocorrelation is therefore at least 8: all autocorrelations are multiples of 4. The two scalar differential counts at direction \(a\) are \((N\pm C(a))/2\), so scalar differential uniformity is at least \(2^{n-1}+4\) throughout that odd range.

## Joint form and a condition on a differential row

Let \(F:\mathbb F_2^n\to\mathbb F_2^m\), \(n\ge4\), \(m\ge1\). If every nonzero scalar component has absolute autocorrelation at most four in every nonzero direction, \(F\) is vectorial bent or one point edit from vectorial bent. In particular \(n\) is even and \(m\le n/2\).

Write \(T=\bigoplus_x F(x)\). The odd-weight components are exactly those with \(v\cdot T=1\). Each even-weight nonzero component is bent, hence has support sum zero, and the support sum is linear in the component mask, namely \(\bigoplus_x x(v\cdot F(x))\). Thus all odd-weight components share the same repair point: the sum of any two of their masks gives an even-weight component or the zero function. Adding \(T\) at that point repairs precisely these components. The converse follows component by component.

In a differential row write \(L=2^{n-m}\), \(d_a(y)=|\{x:F(x+a)+F(x)=y\}|\), and \(E_a=\sum_y(d_a(y)-L)_+\). For every nonzero component its autocorrelation in direction \(a\) is the signed sum \(\sum_y (d_a(y)-L)(-1)^{v\cdot y}\), bounded by \(2E_a\) since the deviations sum to zero. Hence outside the bent range some direction has \(E_a>2\). If \(m<n\), all counts and \(L\) are even, so \(E_a\ge4\). In particular, any map attaining Nyberg's \(L+2\) in the book's range has some differential row with at least two entries equal to \(L+2\). This is a necessary condition, not a classification of the pairs.

## Attribution and verification

I credit [Carlet's book](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=458) for the problem and Nyberg context, and [Yi Li](https://arxiv.org/abs/2611.00890) for a related one-point repair argument in a different Walsh extremum problem. The step here is the pair of nonnegative quartics forcing an exact interval for \(2^n\). This is a written proof. The [finite checker](round-39/verify-four.py) exhausts all 65,536 four-variable tables and tests all 64 single-point edits of a six-variable bent quadratic. No Lean certification is claimed.
