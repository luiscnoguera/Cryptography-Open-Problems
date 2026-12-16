# CAR-13.3.8: Constructing partial spreads one column at a time

**Project proof: Luis Noguera.** [Carlet, §13.3, item 8](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517).

The spread-set chart reduces constructing a PS function to extending a collection of independent column differences. The rule below generates every element of both PS classes, up to an arbitrary invertible change of input coordinates, without first listing subspaces of the ambient space. It may backtrack and need not generate each function only once.

## Chart and constructive rule

Let $U=\mathbb F_2^m$, $q=2^m$, and take $t=q/2$ or $q/2+1$. For $t\ge2$, send two chosen members of a partial spread to $E_\infty=0\times U$ and $E_0=U\times0$. Every remaining member is a graph of a map $U\to U$, since its projection onto the first coordinate is an isomorphism. Include the zero map $A_0$ in the list of $t-1$ graph maps. Two graphs meet only at zero exactly when $A_i+A_j$ is invertible. For $t\ge3$ we may fix $A_1=I$ by applying the same invertible change on the second coordinate to all the graph maps. The case $t=1$ is just a single subspace.

Start with all maps defined on the zero subspace. At stage $k$ all restrictions are defined on $U_k=\langle e_1,\ldots,e_k\rangle$ and all their pairwise differences are injective there. For the next column put $z_i=A_i(e_{k+1})$ and impose precisely
$$
z_i+z_j\notin (A_i+A_j)(U_k)\qquad(i<j).
$$
Take $z_0=0$, and in the normalized chart take $z_1=e_{k+1}$. For each other column value, every previously chosen value $z_j$ forbids one explicit size-$2^k$ affine coset $z_j+(A_i+A_j)(U_k)$ in $U$. Select any value in the residual set and backtrack on an empty choice.

The reason this is exact is that the new vectors in the domain are exactly $e_{k+1}+U_k$. A new zero of the difference occurs there if and only if the sum of new column values is in the old image. At the final step all differences are injective on $U$ and therefore invertible; conversely every valid full family traces one branch of the recursion. Given the completed list, XOR the indicators of $E_\infty$ and the graph subspaces and undo the chart map. This constructs the exact PS functions using one global column at a time. Instances exist at both sizes by taking subsets of the field-multiplication spread sets.

## A small normalized chart

For $m=3$, the minus case has graph list $(0,I,A)$ and the plus case $(0,I,A,B)$. There are 48 choices for $A$ and 576 ordered choices of $(A,B)$. A short reproducible count uses the triples of columns $(a,b,c)\in\{0,\ldots,7\}^3$. For a triple $M$ compute nonzero-input images as the seven nonempty XORs of its columns. Retain $M$ exactly when none is zero for either $M$ or $M+I$. For each retained $M$, repeat against every retained $P$, checking the same nonzero condition for $M+P$. The first count is also explained by the two irreducible binary cubics: each gives a conjugacy class in $\operatorname{GL}(3,2)$ of size $168/7=24$. The counts are for the normalized ordered chart, not for distinct truth tables or equivalence orbits.

**Credit and scope.** Julian Dillon introduced PS and the spread-set chart is standard. [Carlet, Đurasević, Jakobovic, Manzoni, Mariot and Picek](https://arxiv.org/abs/2611.26011) use spread-set encodings and exact column insertion within a search heuristic. The project proof gives the precise simultaneous-column forbidden-coset rule and both directions of the full parameterization, with an exact normalized chart count, not a claim of historical priority. Written proof; no new Lean certificate.
