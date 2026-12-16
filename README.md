# Cryptography Open Problems

My research catalog for mathematical cryptography and its connections with algebra, coding theory and computational complexity. I record complete proofs separately from partial progress and give credit when an answer or method comes from the literature.

<!-- catalog-counts -->
| Catalog status | Count |
|---|---:|
| Total in scope | 83 |
| ✅ Literature-only answers (peer-reviewed) | 1 |
| ✅ Project solutions | 48 |
| 🔁 Partial or model-specific | 17 |
| ⬜ To review or work on | 17 |
<!-- /catalog-counts -->

**✅ Done** (source or project proof identified) · **⬜ Pending** (not necessarily still open) · **🔁 Partial** (scope or assumptions remain to be checked).

The starting corpus is [Claude Carlet's Chapter 13](https://doi.org/10.1017/9781108606806.015) (using the [author's numbered draft](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf)) and the [Simons Institute's 2015 list](https://simons.berkeley.edu/open-problems-cryptography-summer-2015). Each numbered source item counts once, even when it has several clauses. Of 86 numbered source items, three are outside this mathematical research scope. See the [full ledger](catalog/problems.tsv) and [scope notes](catalog/README.md).

## Where to start

The [research queue](catalog/RESEARCH-QUEUE.md) starts with short, checkable attempts and works up to broader questions. If two distinct approaches hit the same obstacle, I record it and move on.

## Tensor query bound for prime-order subgroups

For a prime-order elliptic-curve subgroup of size N, an adaptive tree using
affine coordinate-bit tests can distinguish every scalar in at most
**⌈log₂ N⌉ + 2 queries**. See the [proof and Lean scope](research/ecdlp-coordinate-bounds/TENSOR-BIT-TREE-PLUS-2.md)
and the [Lean theorem](research/ecdlp-coordinate-bounds/AffineOrbit.lean).
Lean checks the balanced affine-query model over the prime field; the
identification with the elliptic-curve threshold is explained in the written
proof. This is a query bound, not an efficient decoder or a new catalog closure.

## Problem catalog

The source IDs point to the original numbering. These are short descriptions; read the source before using an entry as a formal statement.

### Cryptographic functions

1. ✅ **Period formulas for nonlinear feedback shift registers.** `CAR-13.1.2` · [Project proof](solutions/ours/CAR-13.1.2/README.md)

### Boolean and vectorial functions, Reed–Muller codes

2. 🔁 **Minimum numerical degree for Boolean functions that depend on every input.** `CAR-13.2.1` · [Partial result](solutions/partial/CAR-13.2.1/README.md)
3. ✅ **Coset leaders of the first-order Reed–Muller code.** `CAR-13.2.2` · [Project proof](solutions/ours/CAR-13.2.2/README.md)
4. ✅ **Counts of balanced quadratic functions and weights in the dual of second-order Reed–Muller.** `CAR-13.2.3` · [Project proof](solutions/ours/CAR-13.2.3/README.md)
5. ✅ **Possible weights and weight distribution of third-order Reed–Muller.** `CAR-13.2.4` · [Project proof](solutions/ours/CAR-13.2.4/README.md)
6. ✅ **Classification by divisibility of the Walsh spectrum.** `CAR-13.2.5` · [Project proof](solutions/ours/CAR-13.2.5/README.md)
7. ✅ **Secondary constructions using numerical normal forms.** `CAR-13.2.6` · [Project proof](solutions/ours/CAR-13.2.6/README.md)
8. 🔁 **Optimal nonlinearity in odd dimension, including nine variables.** `CAR-13.2.7` · [Partial result](solutions/partial/CAR-13.2.7/README.md)
9. 🔁 **Optimal nonlinearity for balanced functions and Dobbertin's conjecture.** `CAR-13.2.8` · [Partial result](solutions/partial/CAR-13.2.8/README.md)
10. 🔁 **Better nonlinearity bounds for vectorial functions in the two specified dimension ranges.** `CAR-13.2.9` · [Partial result](solutions/partial/ROUND-15.md)
11. ✅ **Classify equality in the specified third- and fourth-Walsh-moment identities.** `CAR-13.2.10` · [Project proof](solutions/ours/CAR-13.2.10/README.md)
12. ✅ **Transforms obtained from individual bits of numerical normal-form coefficients.** `CAR-13.2.11` · [Project proof](solutions/ours/CAR-13.2.11/README.md)

### Bent and plateaued functions

13. ✅ **Classify cubic bent functions and extend the classification to plateaued functions.** `CAR-13.3.1` · [Project proof](solutions/ours/CAR-13.3.1/README.md)
14. ✅ **Lower bounds on counts of bent and plateaued functions.** `CAR-13.3.2` · [Project proof](solutions/ours/CAR-13.3.2/README.md)
15. ✅ **Can every Boolean function of degree at most half the even input dimension be expressed as a sum of two bent functions?** `CAR-13.3.3` · [Project proof](solutions/ours/CAR-13.3.3/README.md) · [Earlier negative answer](https://arxiv.org/abs/2610.32239v1)
16. ✅ **Upper bounds on counts of bent and plateaued functions.** `CAR-13.3.4` · [Project proof](solutions/ours/CAR-13.3.4/README.md)
17. 🔁 **Smallest guaranteed dimension of an affine flat on which a bent or plateaued function is constant.** `CAR-13.3.5` · [Partial result](solutions/partial/CAR-13.3.5/README.md)
18. ✅ **Classification of self-dual bent functions.** `CAR-13.3.6` · [Project proof](solutions/ours/CAR-13.3.6/README.md)
19. ✅ **Algebraic normal forms or trace descriptions of partial-spread bent functions.** `CAR-13.3.7` · [Project proof](solutions/ours/CAR-13.3.7/README.md)
20. ✅ **Constructive description of the partial-spread class.** `CAR-13.3.8` · [Project proof](solutions/ours/CAR-13.3.8/README.md)
21. ⬜ **Size of the partial-spread class and prevalence of its full-spread subclass.** `CAR-13.3.9`
22. 🔁 **Degree spectrum of positive partial-spread bent functions.** `CAR-13.3.10` · [Partial result](solutions/partial/CAR-13.3.10/README.md)
23. ✅ **Weak normality of the specified Kasami bent functions.** `CAR-13.3.11` · [Project proof](solutions/ours/CAR-13.3.11/README.md)
24. ✅ **Univariate descriptions of Niho bent functions from Subiaco and Adelaide o-polynomials.** `CAR-13.3.12` · [Project proof](solutions/ours/CAR-13.3.12/README.md)
25. ✅ **Duals of the specified first and third Niho bent constructions.** `CAR-13.3.13` · [Project proof](solutions/ours/CAR-13.3.13/README.md)
26. ✅ **Maximum number of affine derivatives of a nonquadratic bent function.** `CAR-13.3.14` · [Project proof](solutions/ours/CAR-13.3.14/README.md)
27. 🔁 **Codes with Kerdock parameters outside the specified Reed–Muller equivalence class.** `CAR-13.3.15` · [Partial result](solutions/partial/ROUND-15.md)
28. ✅ **General constructions of bent vectorial functions.** `CAR-13.3.16` · [Project proof](solutions/ours/CAR-13.3.16/README.md)
29. ⬜ **Hyper-bent functions outside the specified partial-spread EA class in more than four variables.** `CAR-13.3.17`
30. ✅ **Existence above dimension three when all second derivatives in independent directions are balanced.** `CAR-13.3.18` · [Project proof](solutions/ours/CAR-13.3.18/README.md)
31. ✅ **Nonquadratic bent functions in class C+.** `CAR-13.3.19` · [Project proof](solutions/ours/CAR-13.3.19/README.md)
32. ✅ **A geometric description of plateauedness.** `CAR-13.3.20` · [Project proof](solutions/ours/CAR-13.3.20/README.md)

### Correlation immunity and resiliency

33. ✅ **Lower bound on the number of resilient functions.** `CAR-13.4.1` · [Project proof](solutions/ours/CAR-13.4.1/README.md)
34. ✅ **Upper bound on the number of resilient functions.** `CAR-13.4.2` · [Project proof](solutions/ours/CAR-13.4.2/README.md)
35. ⬜ **Existence of nonaffine symmetric 3-resilient functions.** `CAR-13.4.3`
36. 🔁 **Monotonicity in input dimension of minimum nonzero weight under correlation immunity.** `CAR-13.4.4` · [Partial result](solutions/partial/ROUND-15.md)
37. ✅ **Exact minimum nonzero weight under correlation immunity.** `CAR-13.4.5` · [Project proof](solutions/ours/CAR-13.4.5/README.md)
38. ✅ **Classification of equality in the Siegenthaler bound.** `CAR-13.4.6` · [Project proof](solutions/ours/CAR-13.4.6/README.md)

### Algebraic immunity

39. ✅ **Lower count bound for functions of maximum algebraic immunity.** `CAR-13.5.1` · [Project proof](solutions/ours/CAR-13.5.1/README.md)
40. ✅ **Upper count bound for functions of maximum algebraic immunity.** `CAR-13.5.2` · [Project proof](solutions/ours/CAR-13.5.2/README.md)
41. 🔁 **Hyper-nonlinearity bound for the indicator of the specified interval of field powers.** `CAR-13.5.3` · [Partial result](solutions/partial/ROUND-15.md)
42. ✅ **Efficient functions with good algebraic immunity, fast algebraic immunity and nonlinearity.** `CAR-13.5.4` · [Project proof](solutions/ours/CAR-13.5.4/README.md)
43. 🔁 **Maximum resiliency subject to optimal algebraic immunity.** `CAR-13.5.5` · [Partial result](solutions/partial/CAR-13.5.5/README.md)
44. 🔁 **Maximum nonlinearity subject to optimal algebraic immunity.** `CAR-13.5.6` · [Partial result](solutions/partial/CAR-13.5.6/README.md)

### Finite fields, APN and other vectorial functions

45. ⬜ **Can a square vectorial function in even dimension exceed the specified nonlinearity threshold?.** `CAR-13.6.1`
46. 🔁 **Existence of nonquadratic crooked functions.** `CAR-13.6.2` · [Partial result](solutions/partial/ROUND-15.md)
47. ✅ **New CCZ classes of APN functions from algebraic normal forms.** `CAR-13.6.3` · [Project proof](solutions/ours/CAR-13.6.3/README.md)
48. ⬜ **New APN power exponents or proof of completeness.** `CAR-13.6.4`
49. ✅ **Infinite families combining APN with low nonlinearity.** `CAR-13.6.5` · [Project proof](solutions/ours/CAR-13.6.5/README.md)
50. ⬜ **Extending the specified APN binomials to trinomials or quadrinomials.** `CAR-13.6.6`
51. ✅ **Systematic alternatives to switching for secondary APN, AB and 4-uniform constructions.** `CAR-13.6.7` · [Project proof](solutions/ours/CAR-13.6.7/README.md)
52. ✅ **AB classes derived via CCZ equivalence from Kasami, Welch and Niho functions.** `CAR-13.6.8` · [Project proof](solutions/ours/CAR-13.6.8/README.md)
53. ⬜ **AB examples outside the CCZ classes of both power and quadratic functions.** `CAR-13.6.9`
54. ⬜ **Infinite APN and AB families outside the CCZ classes of both power and quadratic functions.** `CAR-13.6.10`
55. ✅ **Componentwise APN examples that are neither AB nor power permutations.** `CAR-13.6.11` · [Project proof](solutions/ours/CAR-13.6.11/README.md)
56. ⬜ **Odd-dimensional APN functions that are not componentwise APN.** `CAR-13.6.12`
57. ⬜ **Invariance of componentwise APN under inversion and CCZ equivalence.** `CAR-13.6.13`
58. ✅ **Componentwise Walsh uniformity of Kasami APN functions.** `CAR-13.6.14` · [Project proof](solutions/ours/CAR-13.6.14/README.md)
59. ✅ **Constructing EA-inequivalent APN functions with the same gamma function.** `CAR-13.6.15` · [No universal construction](solutions/ours/CAR-13.6.15/README.md)
60. ⬜ **APN permutations in even dimension at least eight.** `CAR-13.6.16`
61. ✅ **Constructions connecting APN or AB functions with perfect nonlinear functions.** `CAR-13.6.17` · [Project proof](solutions/ours/CAR-13.6.17/README.md)
62. 🔁 **Classification of APN functions, extended Walsh spectra or nonlinearities.** `CAR-13.6.18` · [Partial result](solutions/partial/CAR-13.6.18/README.md)
63. ✅ **Existence of differentially 6-uniform functions in the specified dimensions.** `CAR-13.6.19` · [Explicit (6,4) witness](solutions/ours/CAR-13.6.19/README.md) · [Further restriction](solutions/partial/ROUND-15.md)
64. 🔁 **Dimension pairs attaining Nyberg's bound.** `CAR-13.6.20` · [Quadratic case](solutions/partial/Quadratic-differential-uniformity.md) · [Further restriction](solutions/partial/ROUND-15.md) · [Tightness at (6,4)](solutions/ours/CAR-13.6.19/README.md)
65. ✅ **Infinite families of componentwise Walsh-uniform 4-uniform functions.** `CAR-13.6.21` · [Project proof](solutions/ours/CAR-13.6.21/README.md)
66. ✅ **Classify APN maps given by pairs of equal-degree bivariate homogeneous polynomials.** `CAR-13.6.22` · [Project proof](solutions/ours/CAR-13.6.22/README.md)

### Masked implementations, weight slices and additive combinatorics

67. ✅ **Classify functions admitting uniform higher-order threshold implementations.** `CAR-13.7.1` · [Project proof](solutions/ours/CAR-13.7.1/README.md)
68. ⬜ **Uniform order n−1 threshold implementation of finite-field inversion.** `CAR-13.7.2`
69. ✅ **Uniform threshold implementations of the specified order for AB functions.** `CAR-13.7.3` · [Project proof](solutions/ours/CAR-13.7.3/README.md)
70. ✅ **General primary constructions of uniform threshold implementations.** `CAR-13.7.4` · [Project proof](solutions/ours/CAR-13.7.4/README.md)
71. ✅ **Broader secondary constructions of uniform threshold implementations.** `CAR-13.7.5` · [Project proof](solutions/ours/CAR-13.7.5/README.md)
72. ✅ **Nonquadratic bent functions affine on every intermediate Hamming slice.** `CAR-13.7.6` · [Project proof](solutions/ours/CAR-13.7.6/README.md)
73. ✅ **Exact exponent and asymptotic comparison for the weight-restricted immunity bound.** `CAR-13.7.7` · [Project proof](solutions/ours/CAR-13.7.7/README.md)
74. 🔁 **Minimum input dimension at specified immunity and resiliency.** `CAR-13.7.9` · [Partial result](solutions/partial/CAR-13.7.9/README.md)
75. ⬜ **Improve the algebraic immunity upper bound for resilient functions.** `CAR-13.7.10`
76. ✅ **A Hamming-distance version of inverse Gowers theory in characteristic two.** `CAR-13.7.11` · [Project proof](solutions/ours/CAR-13.7.11/README.md)

### Public-key foundations, lattices and zero knowledge

77. ⬜ **Derive one-way permutations from worst-case lattice hardness.** `SIM15-01`
78. ✅ **Noninteractive zero-knowledge proofs for NP from plain LWE.** `SIM15-02` · [Published answer](https://eprint.iacr.org/2019/158)
79. ⬜ **Indistinguishability obfuscation from LWE alone.** `SIM15-03`
80. ⬜ **Do statistical and perfect zero-knowledge classes coincide?.** `SIM15-08`

### Computational complexity and memory hardness

81. 🔁 **Interactive proofs for deterministic time-space computations with the specified resource bounds.** `SIM15-04` · [Partial result](solutions/partial/SIM15-04/README.md)
82. 🔁 **Near-quadratic parallel amortized space-time lower bound for scrypt.** `SIM15-06` · [Model-specific answer](https://iacr.org/archive/eurocrypt2017/10210233/10210233.pdf)

### Algebraic cryptography and multilinear maps

83. ⬜ **A uniquely encoded noiseless trilinear map with plausibly hard discrete logarithms.** `SIM15-07`

### Elliptic curves and isogenies

The first intake source for this area is [Gerhard Frey's *Isogenies in Theory and Praxis*](https://link.springer.com/chapter/10.1007/978-3-319-10683-0_3). No items from it enter the count until their exact statements and current status have been reviewed.

## Solutions

- [Known answers in the literature](solutions/literature/README.md)
- [Project solutions](solutions/ours/README.md)
- [Authorship and credits](CREDITS.md)

## Lean 4

Install [Elan](https://lean-lang.org/install/manual/), then run `lake build` at the repository root. The pinned toolchain is in `lean-toolchain`. Run `python3 scripts/check_catalog.py` to verify that the README and ledger agree. The initial Lean module checks a general fact about information loss under a map; it is not counted as a solution to a catalog entry.

