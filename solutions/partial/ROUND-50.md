# Round 50 — Exact switching-kernel certificates for the inverse in odd dimensions

**Project proof and computation: Luis Noguera.** Partial result for CAR-13.6.12 and CAR-13.6.13. No numbered catalog closure; no Lean claim.

## The exact kernel theorem in dimensions 5, 7, 9 and 11

Let \(V=\mathbb F_{2^n}\), \(n\in\{5,7,9,11\}\), and let \(I(x)=x^{-1}\), with \(I(0)=0\). For every \(c\ne0\) and every Boolean function \(h\) on \(V\), the map
\[
G(x)=I(x)+c h(x)
\]
is APN if and only if
\[
h(x)=\ell(I(x))+b(x),
\qquad \ell:V\to\mathbb F_2\text{ linear},\quad \ell(c)=0,\quad b:V\to\mathbb F_2\text{ affine}.
\]
In particular every APN rank-one switch of these inverse tables is EA-equivalent to the inverse. The result covers every Boolean truth table h, not just low-degree switches.

### Linear reduction and exact rank target

The inverse is APN in odd dimension: for a nonzero direction a and a nonzero derivative value b, the solutions away from 0 and a satisfy \((x/a)^2+x/a=1/(ab)\). The exceptional derivative value \(1/a\) receives no additional solutions since \(\operatorname{Tr}(1)=1\). Thus every derivative row is injective on the unordered input pairs of difference a. The zero derivative value cannot occur because I is injective.

For an APN F, an affine two-plane P cannot have \(\sum_{x\in P}F(x)=0\). A rank-one perturbation \(F+c h\) can acquire such a plane precisely when the old sum is c and \(\sum_{x\in P}h(x)=1\). Consequently the space of allowable h is exactly the binary kernel with rows the indicators of all affine two-planes with old sum c.

For the inverse, multiplying inputs by \(c^{-1}\) and outputs by \(c^{-1}\) reduces c to 1. In a nonzero direction a, store the unordered pair \(\{x,x+a\}\) under its derivative value b. Whenever values b and \(b+1\) both occur, their two pairs are disjoint and their union is a two-plane whose output sum is 1. The process enumerates valid rows of the kernel system.

There is a known subspace of allowable switches of dimension \(2n\): the \(n+1\) affine input functions and the \(n-1\) scalar output functions annihilating c. For the inverse every nonzero component has algebraic degree \(n-1>1\): the trace representation \(\operatorname{Tr}(u x^{2^n-2})\) with \(u\ne0\) contains n distinct reduced Frobenius exponents, all of binary weight \(n-1\). Hence those input and output subspaces have zero intersection. The checker also verifies their independence directly.

All these switches preserve APN because the output transformation \(y\mapsto y+c\ell(y)\) is invertible when \(\ell(c)=0\), and adding an affine map preserves EA equivalence. So a row-rank lower bound of \(2^n-2n\) suffices to establish the exact kernel. Once the lower bound is reached, no remaining equations can reduce the known solution space.

### Executed certificate

The [standalone Python checker](round-50/check-inverse-switch.py) constructs the field by its complete primitive cycle, verifies independence of the \(2n\) known solutions, and performs exact binary elimination on the four-point rows. Each included row is verified orthogonal to the known solution basis.

| n | Exact nullity | Last direction visited (integer label) | Rows processed |
|---:|---:|---:|---:|
| 5 | 10 | 8 | 33 |
| 7 | 14 | 32 | 496 |
| 9 | 18 | 128 | 8145 |
| 11 | 22 | 512 | 131103 |

These four runs were executed with Python 3 and passed. They do not extrapolate to larger dimensions. The field-independent kernel identity is a written proof; the four exact rank lower bounds are finite computer certificates.

Since APN power permutations are CAPN and EA equivalence preserves CAPN, the entire rank-one switch space of each listed inverse seed fails to produce a non-CAPN APN example. The exact remaining obligation is to change the construction (at least two independent output directions, a different CCZ class, or a genuinely new structural theorem). The inverse single-output switch in these four dimensions is exhausted; do not enumerate further Boolean h in this space.

## Other routes screened

- CAR-13.6.6: checked the exact question in Carlet §13.6 item 6, Proposition 178 and its following discussion. Davidova–Kaleyski's [Gold-like generalization](https://nva.sikt.no/registration/0198cc437b76-f33b5c52-b909-4f81-b086-fb2d210ff7ce) generalizes differential uniformity of the t=4 binomials, not their polynomial support to genuine trinomials/quadrinomials. The Budaghyan–Helleseth–Kaleyski [quadrinomials](https://opencryptology.org/2019/994) generalize a different seed. Neither is counted as a solution to item 6.
- CAR-13.7.9 / 13.7.10: the original questions require respectively the minimum dimension at arbitrary immunity and resiliency and a sharper universal bound. The sharpness conjecture in [On the Algebraic Immunity–Resiliency trade-off](https://eprint.iacr.org/2021/649) remains the relevant bottleneck. The known finite corner witnesses do not prove an induction in the immunity parameter.
- CAR-13.3.17: the order-69 exceptional orbit in dimension 22 still needs a bentness and EA classification, not another exponent divisibility screen.

Credit: the affine-plane switching method is standard (see [Carlet's monograph, pp. 439–440](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=440)); the CAPN definition and power-permutation property are from [Carlet, 2018](https://doi.org/10.1016/j.ffa.2018.06.007). The present contribution is the exact rank certificate for the four inverse kernels. No priority claim. The catalog and its counters are unchanged.
