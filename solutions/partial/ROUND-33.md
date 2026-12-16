# Round 33: Exact immunity and resiliency trade-offs

**Project proof: Luis Noguera.** This answers new ranges of [Carlet §13.7, item 9](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=520), not the whole two-parameter problem. Here \(n_0(k,e)\) is the smallest input dimension of a Boolean function that is at least \(k\)-resilient and has algebraic immunity at least \(e\).

\[
 \boxed{n_0(k,7)=\max(13,k+8)\quad\text{for every } k\ge0.}
\]
In addition, \(n_0(1,9)=17\) and \(n_0(1,10)=19\). The [verifier](round-33/verify-tradeoffs.js) runs with Node.js and uses exact arithmetic. These are not Lean results.

## 1. Immunity seven, with every resiliency order

The [previous small-immunity round](ROUND-20.md) proved the formula through immunity six and did not obtain the 13-variable corner at immunity seven and resiliency five. Here is a witness for that corner.

Use 32 disjoint coordinate subcubes of codimension five, listed as **leaves13** in the verifier. On each leaf choose four distinct free coordinates \(a,b,c,d\) and three constants \(s,u,v\in\mathbb F_2\), also recorded there. For the input \(x\), set \(p=(-1)^{x_a}\), \(q=(-1)^{s+x_b}\), \(r=(-1)^{u+x_c}\) and \(t=(-1)^{v+x_d}\). Define the function on the leaf by
\[
 (-1)^{f(x)}=(-1)^{\sum_i x_i}
          \left(\frac{p+q}{2}r+\frac{p-q}{2}t\right).
\]
The parenthesized value is a sign: exactly one coefficient is nonzero and equals \(p\). Its leafwise Fourier degree is at most two. Multiplying by the indicator of a leaf introduces degree at most five; summing the 32 leaf terms shows that before multiplication by the parity character the Fourier degree is at most seven. Multiplying by parity complements all frequency masks, so the Fourier coefficients of \((-1)^f\) have weight at least \(13-7=6\). Thus \(f\) is 5-resilient. The verifier checks that the subcubes really partition all inputs and that the smallest nonzero mask has weight exactly six.

There are \(\sum_{j=0}^6\binom{13}{j}=4096\) squarefree monomials of degree at most six. The two evaluation matrices, on \(f^{-1}(0)\) and \(f^{-1}(1)\), have exact binary ranks \(4096\) and \(4096\) respectively. The matrices are built directly from the displayed leaf rule, with a monomial evaluated by containment of its mask in the input mask. Full rank excludes all degree-at-most-six annihilators on either side. The general bound \(\operatorname{AI}(f)\le\lceil13/2\rceil\) gives equality, and direct Boolean Möbius inversion also gives \(\deg f=7\).

For \(k\le5\) this function is already admissible. For \(k>5\), add the parity of \(k-5\) new bits. Every nonzero Walsh frequency gains \(k-5\) in weight. Any annihilator restricts nontrivially to some fixing of the new bits, where it would annihilate either the original function or its complement, so the immunity does not decrease. The upper construction meets both standard lower bounds: \(n\ge2e-1\) by the immunity bound and \(n\ge k+e+1\) by Siegenthaler's bound and \(\operatorname{AI}(f)\le\deg f\). This proves the formula for every \(k\).

## 2. Two larger minimum dimensions at resiliency one

The [one-swap criterion](ROUND-28.md) gives the following new witnesses. Encode field elements as integers in the polynomial basis, low bit first, and let \(j,l\) be the exponent indices removed and inserted in the half interval of powers of \(X\).

| Input bits | Polynomial label | \(j\) | \(l\) | Encoded removed, inserted points | Two row coefficients | Rank of the supplied zero-Walsh masks |
|---:|---:|---:|---:|---|---|---:|
| 17 | 131081 | 56244 | 65536 | 130048, 516 | \(1,1\) | 17 |
| 19 | 524327 | 81854 | 262155 | 170882, 12404 | \(1,1\) | 19 |

The verifier checks that \(X\) generates the multiplicative group in each presentation. The two coefficients are the coefficients of the removed rows in Vandermonde interpolation of their replacements, one for each Boolean fibre. Being nonzero means both evaluation matrices stay invertible; equivalently, immunity is optimal. A full-rank basis of zero-Walsh masks, recorded as **swaps** in the verifier, becomes the coordinate set under an invertible linear change and proves 1-resiliency. These examples meet \(n\ge2e-1\) exactly.

To evaluate the row coefficients at larger sizes, group the interpolation nodes under Frobenius. Exponents of binary weight at most \((n-1)/2\) are closed under doubling modulo \(2^n-1\), as is the reverse-node list after excluding zero. The product for each orbit therefore has coefficients in \(\mathbb F_2\), which the checker also tests directly. Multiplying the resulting binary factors and advancing modular remainders by a shift and conditional XOR avoids repeatedly multiplying in the larger field. The immunity claim uses the row criterion, not an assumption that a few sampled annihilators suffice.

## Credit and status

I credit Siegenthaler and Courtois–Meier for the standard lower-bound ingredients, [Dupin, Méaux, Rossi and Standaert](https://eprint.iacr.org/2021/649) for the optimal trade-off framework, and Carlet–Feng for the consecutive-power seed. I give the 13-input leaf construction and its rank certificate, and the two explicit larger one-swap witnesses with binary polynomial verification. I make no historical priority claim. The general \(n_0(k,e)\) problem stays partial.
