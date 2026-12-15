# Research queue

This is a provisional working order, from short, checkable mathematical attempts to broader research questions. It estimates the cost of a useful first attempt, not the intrinsic difficulty or current open status. The [catalog](problems.tsv) remains the source of truth for statuses and source locators. Skip any problem already answered in that catalog.

**How I work:** Read the exact original statement, check prior results, and try a direct argument or a finite witness where appropriate. If two distinct approaches reach the same unresolved step, record the precise obstruction and move to the next item, switching families if needed. Revisit only when new evidence, a proof idea, or a relevant lemma changes that step. Mark a restricted result as partial, and distinguish code checks from proofs and Lean verification.

## Finite witnesses and identities

Start with an exact finite construction, formula, or small algebraic equivalence.

| Order | Source ID | Problem |
|---:|---|---|
| 1 | `CAR-13.4.3` | Existence of nonaffine symmetric 3-resilient functions |
| 2 | `CAR-13.3.14` | Maximum number of affine derivatives of a nonquadratic bent function |
| 3 | `CAR-13.2.3` | Counts of balanced quadratic functions and weights in the dual of second-order Reed–Muller |
| 4 | `CAR-13.2.10` | Classify equality in the specified third- and fourth-Walsh-moment identities |
| 5 | `CAR-13.2.11` | Transforms obtained from individual bits of numerical normal-form coefficients |
| 6 | `CAR-13.3.18` | Existence above dimension three when all second derivatives in independent directions are balanced |
| 7 | `CAR-13.4.4` | Monotonicity in input dimension of minimum nonzero weight under correlation immunity |
| 8 | `CAR-13.3.20` | A geometric description of plateauedness |
| 9 | `CAR-13.7.6` | Nonquadratic bent functions affine on every intermediate Hamming slice |
| 10 | `CAR-13.6.19` | Existence of differentially 6-uniform functions in the specified dimensions |

## Structured constructions and bounds

Work within the exact parameter range; a small instance alone does not settle a general question.

| Order | Source ID | Problem |
|---:|---|---|
| 11 | `CAR-13.2.1` | Minimum numerical degree for Boolean functions that depend on every input |
| 12 | `CAR-13.2.6` | Secondary constructions using numerical normal forms |
| 13 | `CAR-13.3.5` | Smallest guaranteed dimension of an affine flat on which a bent or plateaued function is constant |
| 14 | `CAR-13.3.6` | Classification of self-dual bent functions |
| 15 | `CAR-13.3.7` | Algebraic normal forms or trace descriptions of partial-spread bent functions |
| 16 | `CAR-13.3.10` | Degree spectrum of positive partial-spread bent functions |
| 17 | `CAR-13.3.11` | Weak normality of the specified Kasami bent functions |
| 18 | `CAR-13.3.12` | Univariate descriptions of Niho bent functions from Subiaco and Adelaide o-polynomials |
| 19 | `CAR-13.3.13` | Duals of the specified first and third Niho bent constructions |
| 20 | `CAR-13.3.19` | Nonquadratic bent members of the positive class C |
| 21 | `CAR-13.4.1` | Lower bound on the number of resilient functions |
| 22 | `CAR-13.4.2` | Upper bound on the number of resilient functions |
| 23 | `CAR-13.4.5` | Exact minimum nonzero weight under correlation immunity |
| 24 | `CAR-13.4.6` | Classification of equality in the Siegenthaler bound |
| 25 | `CAR-13.5.1` | Lower count bound for functions of maximum algebraic immunity |
| 26 | `CAR-13.5.2` | Upper count bound for functions of maximum algebraic immunity |
| 27 | `CAR-13.5.3` | Hyper-nonlinearity bound for the indicator of the specified interval of field powers |
| 28 | `CAR-13.5.5` | Maximum resiliency subject to optimal algebraic immunity |
| 29 | `CAR-13.5.6` | Maximum nonlinearity subject to optimal algebraic immunity |
| 30 | `CAR-13.6.2` | Existence of nonquadratic crooked functions |
| 31 | `CAR-13.6.6` | Extending the specified APN binomials to trinomials or quadrinomials |
| 32 | `CAR-13.6.7` | Systematic alternatives to switching for secondary APN, AB and 4-uniform constructions |
| 33 | `CAR-13.6.8` | AB classes derived via CCZ equivalence from Kasami, Welch and Niho functions |
| 34 | `CAR-13.6.11` | Componentwise APN examples that are neither AB nor power permutations |
| 35 | `CAR-13.6.12` | Odd-dimensional APN functions that are not componentwise APN |
| 36 | `CAR-13.6.13` | Invariance of componentwise APN under inversion and CCZ equivalence |
| 37 | `CAR-13.6.14` | Componentwise Walsh uniformity of Kasami APN functions |
| 38 | `CAR-13.6.15` | Constructing EA-inequivalent APN functions with the same gamma function |
| 39 | `CAR-13.6.20` | Dimension pairs attaining Nyberg's bound |
| 40 | `CAR-13.6.21` | Infinite families of componentwise Walsh-uniform 4-uniform functions |
| 41 | `CAR-13.6.22` | Classify APN maps given by pairs of equal-degree bivariate homogeneous polynomials |
| 42 | `CAR-13.7.7` | Exact exponent and asymptotic comparison for the weight-restricted immunity bound |
| 43 | `CAR-13.7.9` | Minimum input dimension at specified immunity and resiliency |
| 44 | `CAR-13.7.10` | Improve the algebraic immunity upper bound for resilient functions |

## Open-ended families and classification

Prefer a specific lemma or a rigorous counterexample over a broad search.

| Order | Source ID | Problem |
|---:|---|---|
| 45 | `CAR-13.1.2` | Period formulas for nonlinear feedback shift registers |
| 46 | `CAR-13.2.2` | Coset leaders of the first-order Reed–Muller code |
| 47 | `CAR-13.2.4` | Possible weights and weight distribution of third-order Reed–Muller |
| 48 | `CAR-13.2.5` | Classification by divisibility of the Walsh spectrum |
| 49 | `CAR-13.2.7` | Optimal nonlinearity in odd dimension, including nine variables |
| 50 | `CAR-13.2.8` | Optimal nonlinearity for balanced functions and Dobbertin's conjecture |
| 51 | `CAR-13.2.9` | Better nonlinearity bounds for vectorial functions in the two specified dimension ranges |
| 52 | `CAR-13.3.1` | Classify cubic bent functions and extend the classification to plateaued functions |
| 53 | `CAR-13.3.2` | Lower bounds on counts of bent and plateaued functions |
| 54 | `CAR-13.3.4` | Upper bounds on counts of bent and plateaued functions |
| 55 | `CAR-13.3.8` | Constructive description of the partial-spread class |
| 56 | `CAR-13.3.9` | Size of the partial-spread class and prevalence of its full-spread subclass |
| 57 | `CAR-13.3.15` | Codes with Kerdock parameters outside the specified Reed–Muller equivalence class |
| 58 | `CAR-13.3.16` | General constructions of bent vectorial functions |
| 59 | `CAR-13.3.17` | Hyper-bent functions outside the specified partial-spread EA class in more than four variables |
| 60 | `CAR-13.6.1` | Can a square vectorial function in even dimension exceed the specified nonlinearity threshold? |
| 61 | `CAR-13.6.3` | New CCZ classes of APN functions from algebraic normal forms |
| 62 | `CAR-13.6.4` | New APN power exponents or proof of completeness |
| 63 | `CAR-13.6.5` | Infinite families combining APN with low nonlinearity |
| 64 | `CAR-13.6.9` | AB examples outside the CCZ classes of both power and quadratic functions |
| 65 | `CAR-13.6.10` | Infinite APN and AB families outside the CCZ classes of both power and quadratic functions |
| 66 | `CAR-13.6.16` | APN permutations in even dimension at least eight |
| 67 | `CAR-13.6.17` | Constructions connecting APN or AB functions with perfect nonlinear functions |
| 68 | `CAR-13.6.18` | Classification of APN functions, extended Walsh spectra or nonlinearities |
| 69 | `CAR-13.7.11` | A Hamming-distance version of inverse Gowers theory in characteristic two |

## Later: implementations and foundations

Review exact models, assumptions, and known barriers before attempting general results; no testing of deployed systems.

| Order | Source ID | Problem |
|---:|---|---|
| 70 | `CAR-13.5.4` | Efficient functions with good algebraic immunity, fast algebraic immunity and nonlinearity |
| 71 | `CAR-13.7.1` | Classify functions admitting uniform higher-order threshold implementations |
| 72 | `CAR-13.7.2` | Uniform order n−1 threshold implementation of finite-field inversion |
| 73 | `CAR-13.7.3` | Uniform threshold implementations of the specified order for AB functions |
| 74 | `CAR-13.7.4` | General primary constructions of uniform threshold implementations |
| 75 | `CAR-13.7.5` | Broader secondary constructions of uniform threshold implementations |
| 76 | `SIM15-06` | Near-quadratic parallel amortized space-time lower bound for scrypt |
| 77 | `SIM15-04` | Interactive proofs for deterministic time-space computations with the specified resource bounds |
| 78 | `SIM15-08` | Do statistical and perfect zero-knowledge classes coincide? |
| 79 | `SIM15-01` | Derive one-way permutations from worst-case lattice hardness |
| 80 | `SIM15-03` | Indistinguishability obfuscation from LWE alone |
| 81 | `SIM15-07` | A uniquely encoded noiseless trilinear map with plausibly hard discrete logarithms |

## Already answered at queue creation

Not part of the active queue. See the literature index for credit and scope.

| Order | Source ID | Problem |
|---:|---|---|
| — | `CAR-13.3.3` | Can every Boolean function of degree at most half the even input dimension be expressed as a sum of two bent functions? |
| — | `SIM15-02` | Noninteractive zero-knowledge proofs for NP from plain LWE |
