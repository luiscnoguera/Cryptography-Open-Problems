# Round 28: A one-swap immunity certificate and two restrictions on uniform lifts

Project deductions by Luis Noguera. These are partial results for [Carlet §13.7](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=520). The finite certificates below pass exact arithmetic checks, not Lean.

## CAR-13.7.9: Two explicit minimum-dimension witnesses

There are 1-resilient Boolean functions of algebraic immunity 7 and 8 on 13 and 15 variables respectively. The upper bound \(\lceil n/2\rceil\) on algebraic immunity gives
\[
n_0(1,7)=13,\qquad n_0(1,8)=15 .
\]
This does not answer the full two-parameter question. In particular, the more demanding corner at immunity 7 and resiliency 5 is not settled here.

The seed is a half interval of consecutive powers of a primitive element \(\alpha\) in \(\mathbb F_{2^n}\), as in the Carlet–Feng construction: its support consists of \(\alpha^0,\ldots,\alpha^{2^{n-1}-1}\). Remove one point \(x\) from the support and insert one point \(y\) from the complement. Integer encodings use the coefficients in the polynomial basis, low bit first. The field generator is the residue of \(X\).

| \(n\) | Field polynomial | Removed power | Inserted power | Encoded \(x,y\) | Two row coefficients |
|---:|---|---:|---:|---|---|
| 13 | \(X^{13}+X^4+X^3+X+1\) | 1787 | 4097 | 6621, 2811 | \(1,1\) |
| 15 | \(X^{15}+X+1\) | 6711 | 16485 | 8430, 24558 | \(1,1\) |

### Why two coefficients certify immunity

Set \(q=2^n\), \(m=q/2\), and \(D=(n-1)/2\). The degree-at-most-\(D\) Boolean polynomials have dimension \(m\). After extending scalars to the finite field, use the basis \(X^e\) with \(e\) running over the \(m\) exponents of binary weight at most \(D\), including 0. Each of these polynomials has Boolean-coordinate degree at most \(D\) because Frobenius powers are linear; distinct reduced exponents are independent. Thus evaluating this basis has the same rank as evaluating Boolean squarefree monomials. Full rank on both fibres excludes every annihilator of degree at most \(D\).

The consecutive nonzero seed rows have a Vandermonde matrix: the column indexed by \(e\) consists of powers of the distinct node \(\alpha^e\). For replacing row \(j_0\) by the row at \(\alpha^j\), compute the remainder of \(Z^j\) modulo \(\prod_e(Z-\alpha^e)\). The coefficient of \(Z^{j_0}\) is the coefficient of the row being replaced in the linear expression for the new row. The new matrix has full rank iff that coefficient is nonzero.

For the complement fibre use the row at zero first to remove the constant-term column. Order the remaining rows by decreasing power index, starting at \(q-2\). After scaling columns, this is a Vandermonde matrix on \(\alpha^{-e}\) with \(e\ne0\). Apply exactly the same coefficient test in these reverse indices. This proves the swap criterion. The displayed coefficients are computed by ordinary modular polynomial arithmetic in the [reproducible verifier](round-28/check-one-swap.js). For the 13-variable witness I also checked both degree-six evaluation matrices directly over \(\mathbb F_2\), each of rank 4096.

### Why the witnesses are 1-resilient

The new tables are balanced because each change was an exchange. Their nonzero zero-Walsh masks contain the following bases, in binary coordinate encoding:

- 13 variables: 1, 3, 28, 84, 111, 121, 169, 187, 256, 534, 1024, 2048, 4156.
- 15 variables: 6707, 6885, 7072, 8960, 9021, 9030, 13771, 14144, 16414, 18043, 20894, 23809, 26633, 28288, 31091.

If \(B\) is the binary matrix whose rows are this basis, take \(z\mapsto f(B^{-1}z)\). The coordinate Walsh coefficients are precisely those of \(f\) at the listed masks, all zero. The degree bound for annihilators is invariant under this linear substitution. The verifier checks the zero masks and their independence directly, rather than merely checking the weight of the truth tables.

Adding the parity of \(k-1\) new variables preserves the immunity lower bound by restriction to a fixing of the new bits, and raises resiliency to at least \(k\). In these two cases it gives \(n_0(k,e)\le 2e+k-2\) for \(k\ge1\). This is only an upper bound for \(k>1\).

Credit: Carlet and Feng for the consecutive-power seed, and the authors of [*On the Algebraic Immunity–Resiliency Trade-off*](https://eprint.iacr.org/2021/649) for the wider problem and its bounds. The contribution here is the explicit one-pair modification and its row-replacement certificate; no priority claim is made for existence at these parameters.

## CAR-13.7.2: What symmetry can and cannot do for direct inversion

Use the book's terminology: \(s\) shares, output share \(i\) omits input share \(i\), and the sum of the outputs is \(F(\sum_i x_i)\). For an \(n\)-bit inversion this item asks for \(s=n\), in particular eight shares at \(n=8\). [Piccione et al.](https://opencryptology.org/2022/1141/versions/20221019T235208Z.pdf) give a universal construction with \(t+2\) shares for degree \(t\), hence nine for eight-bit inversion. That is not the eight-share result. They also point to the earlier exact four-share minimum for three-bit inversion. Neither result resolves the eight-share case.

### Full permutation symmetry is too strong

In the following statement “symmetric” means equivariance under applying the same permutation to the input and output share labels. For odd \(s\ge3\), no such correct lift of even a nonconstant function exists. Indeed evaluate on \((x,0,\ldots,0)\). The output that omits \(x\) is independent of \(x\), and all \(s-1\) other outputs are equal by symmetry. These equal terms cancel, so \(F(x)\) is constant.

For even \(s\ge4\), a symmetric correct lift forces \(F\) to be linear. First \(F(0)=0\), because all outputs agree on the all-zero input. If a nonlinear monomial appears in an output coordinate of \(F\), substitute sums of the shares and allocate its variables among exactly two share labels, both used. The resulting monomial has nonzero coefficient, with no other unmasked monomial contributing to it. The permutations fixing those two share labels pointwise act transitively on the other \(s-2\) labels. Hence the coefficient in the eligible output shares is the same, while the two ineligible shares have coefficient zero. The \(s-2\) equal coefficients cancel, contradicting correctness. Conversely for even \(s\) a linear permutation \(A\) has the symmetric uniform lift \(Y_i=A\sum_{j\ne i} x_j\); recover all inputs from the output sum and individual outputs. Thus there is no fully share-symmetric solution for eight-bit inversion. This is a restriction on a proposed construction, not an impossibility theorem for eight shares.

### Field-scaling equivariance reduces the uniformity test

This is a different, weaker symmetry. For a nonconstant power permutation \(F(z)=z^d\) of \(\mathbb F_q\) with \(\gcd(d,q-1)=1\) and \(q>2\), suppose a correct lift satisfies \(Y(a x)=a^dY(x)\) for \(a\ne0\), with scalar multiplication simultaneous on all its input shares. Uniformity need then be checked only on the sum-1 and sum-0 fibres. All nonzero sum fibres are identified with the first by scaling, and correctness identifies the matching output fibres. On the sum-0 fibre the origin maps to itself; each nonzero orbit is a projective point, and the restriction on a nonzero orbit is bijective onto its image orbit because \(a\mapsto a^d\) permutes \(\mathbb F_q^*\). So on that fibre it is enough to rule out other points mapping to zero and to prove injectivity on the projective points of the sum-zero hyperplane. The first test is still nontrivial, and this criterion does not assert existence in the minimal-share model.
