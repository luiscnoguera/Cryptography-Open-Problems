# Round 42: Mixed hyperplane trims of even-dimensional Gold graphs

**Project proof: Luis Noguera.** This excludes a potential construction route for CAR-13.6.9 and CAR-13.6.12. It does not answer either unrestricted existence question. No catalog status changes.

## The construction being tested

A standard trim restricts the input to an affine hyperplane and projects the output by a line. Here the slice of the graph is instead chosen by a **mixed** affine equation
\[
  v\cdot Q(x)+u(x)=\delta .
\]
For a quadratic APN seed Q normalized by Q(0)=0, write B for its polar form. Fix a nonzero input direction e, take the unique nonzero mask v that annihilates B(e,V), and choose the linear functional u so that u(e)+v·Q(e)=1. In each pair {x,x+e} exactly one vertex is in the slice. Thus the slice is a graph over V/〈e〉, represented by any linear complement of e, which we then project by an arbitrary output line 〈β〉. In coordinates on the complement its output table before the last projection is
\[
 P(x)=Q(x)+g(x)C(x),\qquad g(x)=v\cdot Q(x)+u(x)+\delta,\qquad C(x)=Q(e)+B(e,x).
\]
It need not be quadratic: its cubic part comes from multiplying g by the linear term B(e,x). Changing δ adds the affine table C and has no effect on whether a projected table is APN.

A useful exact test for plane directions a,b in the complement is, with k=D_aD_b g=v·B(a,b),
\[
 D_aD_b P(x)=B(a,b)+k C(x)+(D_b g(x)+k)B(e,a)+(D_a g(x)+k)B(e,b).
\]
It follows by expanding the four terms in the plane sum. In particular the image of this second derivative is an affine subspace, even when P is cubic. For k=0 its dimension is at most two. For k=1 its linear part is B(e,·) composed with
\[
 x\longmapsto x+(v\cdot B(b,x))a+(v\cdot B(a,x))b .
\]
The latter is projection along 〈a,b〉 onto its orthogonal complement for the scalar polar form v·B. Since B(e,·) is injective on the chosen complement of e, the image has dimension n−3. The final trim is APN exactly when each plane-sum image avoids both 0 and β.

## Gold exclusion in every even dimension n ≥ 6

Let K=GF(2^n), Q(x)=x^{1+σ} with σ=2^j, and gcd(j,n)=1. **No mixed trim above is APN.** This is for all choices of e, u, δ, and nonzero β.

Scale x by e and the output accordingly to take e=1. Output Frobenius interchanges the presentations j and n−j, so take j<n/2. Write D(z)=z+z^σ and q(x)=Tr Q(x). Then B(1,z)=D(z), its image is the trace-zero hyperplane, v is the absolute trace, and q(1)=0. The mixed slice is q(x)+u(x)=δ with u(1)=1. We exhibit four distinct slice points whose inputs sum to 0 or 1, and outputs sum to β; their inputs are still four distinct points after quotienting by 〈1〉. They give a zero plane sum after the output projection.

### Case 1: Tr β = 0

For each a≠0, the equation B(a,b)=β has two solutions b exactly if Tr(β/a^{1+σ})=0. This is the image criterion for D, after writing b as a times an unknown. Because β≠0, the resulting pair spans a plane. Each plane accounts for three choices of nonzero a. Consequently there are at least
\[
 \frac{2^{n-1}-2^{n/2}-1}{3}
\]
distinct planes with B(a,b)=β. Indeed the quadratic Boolean function Tr(β x^{1+σ}) has radical of dimension at most two, so its Walsh coefficient at frequency zero is at least −2^{n/2+1}. The radical bound follows by squaring in the σ-Frobenius sense the adjoint equation: every nonzero radical element satisfies β^σ x^{σ²}=βx, which has at most three nonzero roots since gcd(2j,n)=2.

The radical of the polar form of q itself is GF(4). At most three of the displayed planes meet this radical nontrivially: for each of its three nonzero vectors r, the two solutions of B(r,b)=β, if present, give only one plane. The lower bound exceeds three. Choose a plane disjoint from the radical. The two polar equations that enforce constancy of q+u on its translate are independent linear conditions on the translating point and are solvable. There is no extra quadratic obstruction because Tr B(a,b)=0. Translating by 1 interchanges the two values of q+u and leaves those polar equations unchanged. Choose the translate in the requested slice. Its output sum is β, and its projection to K/〈1〉 is injective since the plane is disjoint from the radical.

### Case 2: Tr β = 1

Seek points x, x+a, y, y+a+1. Put z=x+y and A=D(a). Their Q-values sum to β exactly if
\[
 D(y)=\beta+1+A+B(a,z).
\]
This is solvable for y modulo 〈1〉 provided Tr B(a,z)=1 (recall that n is even). The identity
\[
 \operatorname{Tr} B(r,t)=\operatorname{Tr}(D(r)D(t))
\]
follows by expansion and trace invariance under σ. It gives
\[
 \operatorname{Tr} B(a,x)=1+\operatorname{Tr}(A\beta)+\operatorname{Tr}(A B(a,z)).
\]
Therefore having x and x+a in the same slice is a second affine-linear equation on z. Then y and y+a+1 are also in the same slice: the derivative of q in direction a+1 is q(a)+Tr B(a,y), while u(a+1)=u(a)+1 and Tr B(a,y)=Tr B(a,x)+1.

Choose a with A outside {0,1,c,c+1}, where c=a^{-(1+σ)}. Such a exists: A=0 or 1 has at most four solutions altogether; for each ε=0,1 the equation (a+a^σ+ε)a^{1+σ}=1 has degree at most 2σ+1; and 4+2(2σ+1)<2^n for the stated j,n. Also c≠1 for such an a: if a^{1+σ}=1 then a∈GF(4) and A=0 or 1. The annihilator of B(a,K) under the trace pairing is the line 〈c〉. Thus the two affine constraints on z, with masks 1 and A, are independent and define a nonempty affine subspace of codimension two.

It remains to make x and y belong to the same slice. The required equation is
\[
 0=q(z)+u(z)+\operatorname{Tr}(D(z)D(y)).
\]
Substituting D(y) and expanding D(z)B(a,z) shows that its quadratic part, up to affine terms, is Tr((1+A)z^{1+σ}). This form has polar rank at least n−2 by the same radical bound as in Case 1; restriction to an affine subspace of codimension two lowers rank by at most four. For n≥8 the restriction is not constant. For n=6, the normalized exponent has σ=2. In selecting a above, require 1+A to be a noncube. The affine translate 1+im(D) is still the trace-zero hyperplane, with 31 nonzero elements, and there are only 21 nonzero cubes in the field. At least ten values of 1+A are noncubes, each with two preimages a. These already exclude A=0 and A=1; at most ten preimages fail A=c or A=c+1, by the two degree-five equations. Choose a among the remainder. For this a, the radical equation for coefficient η=1+A is x³=η^(-1) for a nonzero x, so there is no nonzero radical point. The polar rank is six and remains at least two on the chosen codimension-two space. Thus in either range one can solve the equation on the previously chosen affine subspace, then shift both x and y by 1 if necessary to attain δ. The condition Tr B(a,z)=1 rules out z in 〈a,1〉, which guarantees four distinct inputs also modulo 〈1〉. This finishes the exclusion.

## Additional finite screen

The [integer checker](round-42/screen-mixed-trims.cpp) marks the prohibited output differences β by comparing all unordered input pairs with a common difference in the quotient. Equal output differences prohibit every quotient, and two distinct output differences prohibit exactly their binary sum. This is equivalent to the two-plane test; stopping once all β are prohibited is exact.

The screen includes all 6,368 eight-input quadratic APN extension tables of [Beierle, Leander and Perrin](https://doi.org/10.5281/zenodo.5821018), for e=1 and e=128 in the published coordinates and all 128 restrictions of u to the complement (1,630,208 charts). None has an APN mixed trim on those directions. It separately checks the two trace-perturbed eight-input seeds x³+Tr(x⁹) and x⁹+Tr(x³) in every direction. Again none has an APN mixed trim. The Gold computation is only a replay, not the proof above. To reproduce, compile with C++20 and run with no argument for the explicit seeds; pass the published apn_8bit.txt for the dataset. Dataset SHA-256: `133b1660a1baa70d4102d6add9fce1c42ef7edbe5d291d18a47df8c81997334b`. The screen does not cover arbitrary balanced graph slices or all quadratic APN seeds. No Lean certification is claimed.

I credit [Beierle, Leander and Perrin](https://doi.org/10.1007/s10623-022-01024-4) for standard trim spectra and the extension tables, and Carlet for the numbered questions. The mixed slice, its affine second-derivative test, and the two-case Gold exclusion are the project deductions.
