# Research queue

This is a provisional working order, from short, checkable mathematical attempts to broader research questions. It estimates the cost of a useful first attempt, not the intrinsic difficulty or current open status. The [catalog](problems.tsv) remains the source of truth for statuses and source locators. Skip any problem already answered in that catalog.

**How I work:** Read the exact original statement, check prior results, and try a direct argument or a finite witness where appropriate. If a decisive step is out of reach and no new idea attacks it, record the precise obstruction and immediately switch questions, preferably to a different family. Revisit only when new evidence, a proof idea, or a relevant lemma changes that step. Mark a restricted result as partial, and distinguish code checks from proofs and Lean verification.

## First pass

- [Round 51](../solutions/partial/ROUND-51.md): exact rank-one switch kernel of dimension 30 for the 15-variable Dobbertin permutation and inverse, via Frobenius CRT reduction to five matrices. No non-CAPN witness; rotate away from these seeds. No numbered closure.

- [Round 50](../solutions/partial/ROUND-50.md): exact all-truth-table rank-one inverse switching kernels in dimensions 5, 7, 9 and 11; every surviving switch is EA-equivalent to the inverse. The rank lower bounds were executed locally. CAPN questions remain open; rotate away from these inverse kernels.

- [Round 49](../solutions/partial/ROUND-49.md): all-dimension exclusion of nonaffine symmetric 3-resilient tables of degree at most 15 (finite integer check plus rigorous Fourier tail); exact rank obstructions to low-rank graph complements of the 15-variable Dobbertin permutation and inverse; two stronger ortho-derivative invariants fail to separate the sparse four-term candidates. Rotate; no numbered closure.

- [Round 48](../solutions/partial/ROUND-48.md): the December 2026 revision of Cohn–de Laat–Leijenhorst excludes new codes at lengths 16 and 64 and reduces arbitrary candidates at lengths 256 and 1024 to complete real MUBs. A new derivative-support and cubic-incidence argument excludes nonquadratic completions retaining all but seven quadratic Kerdock cosets in every even dimension at least six. The original existence question is still open here.

- [Round 47](../solutions/partial/ROUND-47.md): puncture rigidity for any two coordinates of a self-complementary Kerdock-parameter code in even dimension at least six, and for any affinely independent set of fewer than half the input dimension in a Reed–Muller-coset code. Reconstructs the missing Hamming cube via restricted Hadamard spectral gaps. No unrestricted closure of CAR-13.3.15.

- [Round 46](../solutions/partial/ROUND-46.md): every self-complementary code with Kerdock parameters in even dimension at least four is uniquely determined by any single-coordinate puncture, up to the sign of the missing coordinate. The min-distance switching graph is connected. Arbitrary multi-coordinate changes remain open; no closure of CAR-13.3.15.

- [Round 45](../solutions/partial/ROUND-45.md): elementary six-variable scalar fourth-moment bounds and a necessary condition for a square map of nonlinearity at least 25: the even-weight mask hyperplane must have nonzero first support-moment rank. The rank-positive case remains; no catalog closure.

- [CAR-13.3.18](../solutions/ours/CAR-13.3.18/README.md) is now closed negatively for every dimension above three: mixed Walsh products give a character normalization modulo four, and integer coefficient valuations force dimension three.

- [Round 43](../solutions/partial/ROUND-43.md): for every admissible 12-input parent of the degree-four-extension APN binomial, any nonzero binary-linear perturbation through the relative norm to the 64-element subfield destroys APNness (all six norm Frobenius monomials simultaneously). Other sparse supports and higher dimensions remain pending for CAR-13.6.6.

- [CAR-13.3.3](../solutions/ours/CAR-13.3.3/README.md): a new project proof gives complete quadratic graph-slice rank criteria and counterexamples passing the earlier weight test. The first negative answer and the dimension-eight example remain credited to Feng, Jiang, Li, Li and Tang.

- [CAR-13.6.15](../solutions/ours/CAR-13.6.15/README.md) is closed negatively in the arbitrary-input scope: the Gold cube has no EA-inequivalent mate in any dimension at least five. The existence of such mates for other inputs is not decided by this proof.

- [Round 34](../solutions/partial/ROUND-34.md): grouped spectral-residue arguments give stronger odd-dimensional nonlinearity bounds (CAR-13.2.9/13.6.1); a shared affine-plane kernel gives a full rank-one-switch exclusion from quadratic APN seeds in dimension seven (CAR-13.6.9/13.6.12). No unrestricted catalog closure.

- [Round 33](../solutions/partial/ROUND-33.md): the 13-variable witness with immunity seven and resiliency five completes the exact minimum dimension for immunity seven at every resiliency order. New one-swap witnesses also determine the minimum at resiliency one and immunities nine and ten. No unrestricted catalog closure.

- [Round 32](../solutions/partial/ROUND-32.md): complete dimension-12 classification for CAR-13.3.17 by a cyclic divisibility and period certificate. Dimension 8 independently replayed. The general existence question remains unclosed.

- [CAR-13.3.19](../solutions/ours/CAR-13.3.19/README.md) is answered affirmatively: a signed reciprocal certificate gives a degree-six bent norm lift on 12 inputs, and the same certificate extends to all multiples of 12.

- [Round 30](../solutions/partial/ROUND-30.md): exact scalar differential uniformity 20 at (5,1) and only 68 or 70 left at (7,1) for `CAR-13.6.20`; new correlation-immunity monotonicity bands (`CAR-13.4.4`); distance and degree-rank restrictions on six-variable candidates (`CAR-13.6.1`). No unrestricted closure.

- [Round 29](../solutions/partial/ROUND-29.md): exact distance and number of nearest repairs from half-power intervals to degree at most \(n-3\); certified balanced optimal-immunity repairs in dimensions 13 and 15; exact Walsh lower bounds rule out 2-resiliency at those minimum repair distances. The unrestricted trade-off is not changed.

- [Round 28](../solutions/partial/ROUND-28.md): explicit one-swap certificates attain the minimum dimensions 13 and 15 for resiliency one and immunities seven and eight (`CAR-13.7.9`). Full share-permutation symmetry is impossible for the nonlinear inversion lift (`CAR-13.7.2`), but the general eight-share case is not decided.

- [Round 27](../solutions/partial/ROUND-27.md): twelve distinct items attempted. Exact certificates exclude second-order bent functions in dimension seven and show every APN map in dimension five is CAPN. Written bounds also exclude all quadratic bases from nonquadratic norm-lift searches, and give necessary conditions on symmetric resilient functions. No unrestricted catalog closure.

- [Round 26](../solutions/partial/ROUND-26.md): `CAR-13.3.9` has an asymptotic count for the full-spread subclass in terms of labelled full spreads, by recovering the spread from almost every colouring; the proportion among all PS functions is not settled. `CAR-13.3.17` excludes counterexamples in dimensions 50, 54, 58, 74, 82 and 94 by iterative prime elimination. The general questions remain open in this catalog.

- `CAR-13.3.17`: [balanced-subgroup proof](../solutions/partial/CAR-13.3.17-balanced-subgroups.md) excludes counterexamples for Mersenne-prime half-dimensions and in dimension 18; dimension 22 leaves only order 69 as a possible non-Dillon exponent orbit. The unrestricted problem remains pending.

- [Round 25](../solutions/partial/ROUND-25.md): ten problems, with the exact CAR-13.5.6 optimum now proved for every even dimension. The [odd-dimensional follow-up](../solutions/partial/CAR-13.5.6/odd-dimensions.md) improves the general lower bound at optimal immunity and rules out whole classes of simple extensions. The odd optimum remains pending; do not rerun the even case.

- [Round 24](../solutions/partial/ROUND-24.md): ten additional questions, including a uniform reduction of the leading hyper-nonlinearity deficit coefficient in `CAR-13.5.3`, a proof excluding nonquadratic crooked functions through dimension six, and a follow-up obstruction for semilinear inverse slices in `CAR-13.6.20`. The general endpoints remain pending.

- [Round 23](../solutions/partial/ROUND-23.md): ten distinct questions attempted. Includes an additional high-strength monotonicity step, a reciprocal-root restriction on norm lifts, and a CAPN complement criterion. Do not retry the recorded blockers without a new idea. No general closure.

- [Round 22](../solutions/partial/ROUND-22.md): replacing one or two complete orthogonal blocks in a Kerdock presentation cannot produce a new code. `CAR-13.3.15` remains pending; do not retry those replacement sizes.

- [Round 21](../solutions/partial/ROUND-21.md): no EA-inequivalent differential mates in dimension three; no rank-one differential mates for odd-dimensional quadratic APN functions; Frobenius-copy quadrinomials do not give a new class. These are obstructions, not completions of `CAR-13.6.15` or `CAR-13.6.6` in their constructive scope.

- [Round 20](../solutions/partial/ROUND-20.md): exact minimum dimension at all resiliency orders for immunity 2–6; a linear-structure obstruction to optimal immunity in some odd dimensions. Immunity seven remains pending (maximum rank 4,080/4,096 in the tested construction).

- [Round 19](../solutions/partial/ROUND-19.md): exact quadratic additivity of maximal flat dimensions, the bent dimension-eight value, and the sharp period-preserving 64-support case for `CAR-13.3.5`. The remaining 64-support route needs a nonperiodic method; rotate to another family unless such a method is available.

- [Round 18](../solutions/partial/ROUND-18.md): sharp constant-flat guarantees at Walsh support sizes 4 and 16 for `CAR-13.3.5`, and a one- and two-member replacement obstruction for `CAR-13.3.10`. The general questions remain pending.

- [Round 17](../solutions/partial/ROUND-17.md): restricted five-layer changes from parity excluded in dimensions 5–256 for `CAR-13.4.3`; a quantitative cubic rank-drop bound for `CAR-13.3.18`. CAR-13.4.3 remains open here; CAR-13.3.18 is now closed by the general spectral proof. Do not rerun these same restrictions without a new proof idea.

- [Round 16](../solutions/partial/ROUND-16.md): the existence question `CAR-13.6.19` is answered by a (6,4) witness. The arbitrary-pair classification `CAR-13.6.20` remains in the queue.

- [Round 15](../solutions/partial/ROUND-15.md): ten candidates tested, one complete answer and nine restricted results. In particular, skip inverse-function projections for `CAR-13.6.19`, and do not retry single-coset switching for `CAR-13.3.15`.

- `CAR-13.4.3`: rotation checkpoint. For symmetric sign values by input weight, fixing three coordinates leaves four binomial-weighted balance equations, indexed by the number of ones fixed. Their only affine solutions for $n>3$ are parity and its complement; excluding all other sign vectors for every $n$ remains unresolved here. [Canteaut and Videau, Proposition 10](https://www.rocq.inria.fr/secret/Anne.Canteaut/Publications/Canteaut_Videau05.pdf#page=6) already treats dimensions through 128, so a smaller enumeration is not progress.

- The fixed-dimension affine-flat lemma closes the Walsh divisibility problem and yields a parity certificate for plateauedness. The single-point moment condition CAR-13.2.10 is now answered by a plane-incidence criterion, not by the stronger all-translates criterion.
- For `CAR-13.6.20`, [the quadratic minimum is exact](../solutions/partial/Quadratic-differential-uniformity.md), and the new nonquadratic (6,4) witness attains Nyberg's bound. Other pairs still need classification.

## Finite witnesses and identities

Start with an exact finite construction, formula, or small algebraic equivalence.

| Order | Source ID | Problem |
|---:|---|---|
| 1 | `CAR-13.4.3` | Existence of nonaffine symmetric 3-resilient functions |
| 3 | `CAR-13.4.4` | Monotonicity in input dimension of minimum nonzero weight under correlation immunity |

## Structured constructions and bounds

Work within the exact parameter range; a small instance alone does not settle a general question.

| Order | Source ID | Problem |
|---:|---|---|
| 4 | `CAR-13.2.1` | Minimum numerical degree for Boolean functions that depend on every input |
| 5 | `CAR-13.3.5` | Smallest guaranteed dimension of an affine flat on which a bent or plateaued function is constant |
| 6 | `CAR-13.3.10` | Degree spectrum of positive partial-spread bent functions |
| 8 | `CAR-13.5.3` | Hyper-nonlinearity bound for the indicator of the specified interval of field powers |
| 9 | `CAR-13.5.5` | Maximum resiliency subject to optimal algebraic immunity |
| 10 | `CAR-13.5.6` | Maximum nonlinearity subject to optimal algebraic immunity |
| 11 | `CAR-13.6.2` | Existence of nonquadratic crooked functions |
| 12 | `CAR-13.6.6` | Extending the specified APN binomials to trinomials or quadrinomials |
| 13 | `CAR-13.6.12` | Odd-dimensional APN functions that are not componentwise APN |
| 14 | `CAR-13.6.13` | Invariance of componentwise APN under inversion and CCZ equivalence |
| — | `CAR-13.6.15` | Answered negatively for the requested arbitrary-input construction |
| 16 | `CAR-13.6.20` | Dimension pairs attaining Nyberg's bound |
| 17 | `CAR-13.7.9` | Minimum input dimension at specified immunity and resiliency |
| 18 | `CAR-13.7.10` | Improve the algebraic immunity upper bound for resilient functions |

## Open-ended families and classification

Prefer a specific lemma or a rigorous counterexample over a broad search.

| Order | Source ID | Problem |
|---:|---|---|
| 19 | `CAR-13.2.7` | Optimal nonlinearity in odd dimension, including nine variables |
| 20 | `CAR-13.2.8` | Optimal nonlinearity for balanced functions and Dobbertin's conjecture |
| 21 | `CAR-13.2.9` | Better nonlinearity bounds for vectorial functions in the two specified dimension ranges |
| 22 | `CAR-13.3.9` | Size of the partial-spread class and prevalence of its full-spread subclass |
| 23 | `CAR-13.3.15` | Codes with Kerdock parameters outside the specified Reed–Muller equivalence class |
| 24 | `CAR-13.3.17` | Hyper-bent functions outside the specified partial-spread EA class in more than four variables |
| 25 | `CAR-13.6.1` | Can a square vectorial function in even dimension exceed the specified nonlinearity threshold? |
| 26 | `CAR-13.6.4` | New APN power exponents or proof of completeness |
| 27 | `CAR-13.6.9` | AB examples outside the CCZ classes of both power and quadratic functions |
| 28 | `CAR-13.6.10` | Infinite APN and AB families outside the CCZ classes of both power and quadratic functions |
| 29 | `CAR-13.6.16` | APN permutations in even dimension at least eight |
| 30 | `CAR-13.6.18` | Classification of APN functions, extended Walsh spectra or nonlinearities |

## Later: implementations and foundations

Review exact models, assumptions, and known barriers before attempting general results; no testing of deployed systems.

| Order | Source ID | Problem |
|---:|---|---|
| 31 | `CAR-13.7.2` | Uniform order n−1 threshold implementation of finite-field inversion |
| 32 | `SIM15-06` | Near-quadratic parallel amortized space-time lower bound for scrypt |
| 33 | `SIM15-04` | Interactive proofs for deterministic time-space computations with the specified resource bounds |
| 34 | `SIM15-08` | Do statistical and perfect zero-knowledge classes coincide? |
| 35 | `SIM15-01` | Derive one-way permutations from worst-case lattice hardness |
| 36 | `SIM15-03` | Indistinguishability obfuscation from LWE alone |
| 37 | `SIM15-07` | A uniquely encoded noiseless trilinear map with plausibly hard discrete logarithms |

## Already answered

- `CAR-13.3.18`: [complete negative answer above dimension three](../solutions/ours/CAR-13.3.18/README.md).

Not part of the active queue. See the [project proofs](../solutions/ours/README.md) and [literature index](../solutions/literature/README.md) for credit and scope.

| Order | Source ID | Problem |
|---:|---|---|
| — | `CAR-13.3.19` | Nonquadratic bent members of class C+ |
| — | `CAR-13.3.3` | Can every Boolean function of degree at most half the even input dimension be expressed as a sum of two bent functions? |
| — | `SIM15-02` | Noninteractive zero-knowledge proofs for NP from plain LWE |
| — | `CAR-13.3.14` | Maximum number of affine derivatives of a nonquadratic bent function |
| — | `CAR-13.2.3` | Counts of balanced quadratic functions and weights in the dual of second-order Reed–Muller |
| — | `CAR-13.7.7` | Exact exponent and asymptotic comparison for the weight-restricted immunity bound |
| — | `CAR-13.2.5` | Classification by divisibility of the Walsh spectrum |
| — | `CAR-13.3.20` | A geometric description of plateauedness |
| — | `CAR-13.6.11` | Componentwise APN examples that are neither AB nor power permutations |
| — | `CAR-13.6.21` | Infinite families of componentwise Walsh-uniform 4-uniform functions |
| — | `CAR-13.2.6` | Secondary constructions using numerical normal forms |
| — | `CAR-13.2.11` | Transforms obtained from individual bits of numerical normal-form coefficients |
| — | `CAR-13.3.13` | Duals of the specified first and third Niho bent constructions |
| — | `CAR-13.3.16` | General constructions of bent vectorial functions |
| — | `CAR-13.3.7` | Algebraic normal forms or trace descriptions of partial-spread bent functions |
| — | `CAR-13.4.1` | Lower bound on the number of resilient functions |
| — | `CAR-13.4.2` | Upper bound on the number of resilient functions |
| — | `CAR-13.2.10` | Classify equality in the specified third- and fourth-Walsh-moment identities |
| — | `CAR-13.3.6` | Classification of self-dual bent functions |
| — | `CAR-13.3.8` | Constructive description of the partial-spread class |
| — | `CAR-13.3.2` | Lower bounds on counts of bent and plateaued functions |
| — | `CAR-13.5.1` | Lower count bound for functions of maximum algebraic immunity |
| — | `CAR-13.5.2` | Upper count bound for functions of maximum algebraic immunity |
| — | `CAR-13.2.2` | Coset leaders of the first-order Reed–Muller code |
| — | `CAR-13.4.6` | Classification of equality in the Siegenthaler bound |
| — | `CAR-13.6.8` | AB classes derived via CCZ equivalence from Kasami, Welch and Niho functions |
| — | `CAR-13.3.4` | Upper bounds on counts of bent and plateaued functions |
| — | `CAR-13.6.3` | New CCZ classes of APN functions from algebraic normal forms |
| — | `CAR-13.6.7` | Systematic alternatives to switching for secondary APN, AB and 4-uniform constructions |
| — | `CAR-13.3.12` | Univariate descriptions of Niho bent functions from Subiaco and Adelaide o-polynomials |
| — | `CAR-13.6.14` | Componentwise Walsh uniformity of Kasami APN functions |
| — | `CAR-13.1.2` | Period formulas for nonlinear feedback shift registers |
| — | `CAR-13.3.1` | Classify cubic bent functions and extend the classification to plateaued functions |
| — | `CAR-13.7.4` | General primary constructions of uniform threshold implementations |
| — | `CAR-13.7.5` | Broader secondary constructions of uniform threshold implementations |
| — | `CAR-13.4.5` | Exact minimum nonzero weight under correlation immunity |
| — | `CAR-13.6.22` | Classify APN maps given by pairs of equal-degree bivariate homogeneous polynomials |
| — | `CAR-13.7.11` | A Hamming-distance version of inverse Gowers theory in characteristic two |
| — | `CAR-13.7.3` | Uniform threshold implementations of the specified order for AB functions |
| — | `CAR-13.3.11` | Weak normality of the specified Kasami bent functions |
| — | `CAR-13.2.4` | Possible weights and weight distribution of third-order Reed–Muller |
| — | `CAR-13.5.4` | Efficient functions with good algebraic immunity, fast algebraic immunity and nonlinearity |
| — | `CAR-13.7.1` | Classify functions admitting uniform higher-order threshold implementations |
| — | `CAR-13.6.5` | Infinite families combining APN with low nonlinearity |
| — | `CAR-13.6.17` | Constructions connecting APN or AB functions with perfect nonlinear functions |
| — | `CAR-13.7.6` | Nonquadratic bent functions affine on every intermediate Hamming slice |
| — | `CAR-13.6.19` | An explicit 6-uniform (6,4) function answers the existence question |
