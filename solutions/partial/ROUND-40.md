# Round 40: Sparse extensions of the degree-four-extension APN binomial

**Project calculation: Luis Noguera.** This excludes some constructions for CAR-13.6.6, not the general question. The ledger is unchanged. The [exact verifier](round-40/check-sparse.cpp) uses only finite-field arithmetic and binary Gaussian elimination, not Lean. Compile with `g++ -O3 -std=c++20 round-40/check-sparse.cpp -o check-sparse` from this directory.

## Complete trinomial exclusion at 12 inputs, with the parent coefficients fixed

Let `alpha` be the residue of X in the field defined by X^12 + X^6 + X^4 + X + 1. For each s in {1,5,7,11}, let i = 3s mod 4 and take the parent binomial P(x) = x^e1 + w x^e2 with e1 = 1 + 2^s and e2 = 2^(3i) + 2^(3(4-i)+s), with the bit positions reduced modulo 12. The parameter w has order 585, as in [Budaghyan, Carlet and Leander, Theorem 1](https://eprint.iacr.org/2006/428). Thus its exponent relative to alpha is 7a with gcd(a,585)=1.

No trinomial of the form P(x) + c x^(2^j+2^k) with a genuinely third quadratic monomial and c nonzero is APN. This is not an exclusion for arbitrary trinomial supports or altered parent coefficients.

To see coverage, scaling the input by b and dividing the output by b^e1 scales w by b^(e2-e1). For all four s the gcd of e2-e1 with 4095 is 105. Thus the classes of 7a in this reduction are determined by a mod 15. Simultaneous input and output Frobenius conjugation multiplies this residue by two without changing the supports. The units modulo 15 have just two orbits, represented by 1 and 7. All nonzero c are checked for both representatives.

For fixed P and third monomial G, a coefficient c makes the polynomial fail APN exactly if some pair of distinct nonzero x,y has B_G(x,y) nonzero and c = B_P(x,y)/B_G(x,y), where B_F(x,y) = F(x+y)+F(x)+F(y) is the quadratic polar form. This uses the fact that B_P never vanishes on independent pairs. The checker certifies that the forbidden quotient set contains all 4095 nonzero field elements for every one of the 512 normalized supports. It does not rely on sampling directions or on testing only particular coefficients.

## A second excluded family: one trace replacement

Write U,V for the two terms of P, and let T be the trace from the 4096-element field to its 8-element subfield. Neither P(x) + c^(-1) T(c U(x)) nor P(x) + c^(-1) T(c V(x)) is APN for any c nonzero in these same 12-input parents. The trace cancels the chosen term and adds its three other conjugates, giving four terms. This is distinct from applying an output linear map to the whole binomial. The scaling and Frobenius normalizations still work here: for nonzero d, d[c^(-1)T(c z)] = (c/d)^(-1)T((c/d)dz), and trace commutes with Frobenius. The checker rejects every one of the 65,520 normalized attempts by finding a direction in which the polar matrix has rank below eleven.

These exclusions do not rule out genuine two-term additions, simultaneous trace changes, or other dimensions. [Round 37](ROUND-37.md) holds the independently checked four-term candidates and their known equivalence obstacles. The next test should distinguish a candidate from every parent class or find a construction that changes both terms; do not repeat the one-term screen.
