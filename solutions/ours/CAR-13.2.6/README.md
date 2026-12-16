# CAR-13.2.6: Secondary bent constructions with numerical coefficients

**Project proof: Luis Noguera.** [Carlet, §13.2, item 6](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=516).

The numerical normal form gives an exact rule for switching a collection of regions of a known bent function at once. It leads to a construction in every even dimension $2m\ge6$ that flips six parallel flats of dimension $m-2$ and produces a bent function of degree $m$.

## A numerical-normal-form test for a simultaneous switch

Let $f$ be bent on $\mathbb F_2^{2m}$, $E$ any subset, and $u=(1-2f)\mathbf1_E$. Set $f'=f\oplus\mathbf1_E$; its sign table is $(-1)^f-2u$. Thus $f'$ is bent exactly when every $\widehat u(a)$ is divisible by $2^m$. Necessity follows by subtracting two Walsh values in $\{\pm2^m\}$. For sufficiency, every Walsh value of $f'$ is $2^m$ times an odd integer; Parseval forces all those integers to be $\pm1$ since their average square is one.

For the signed integer table $u=\sum_I\mu_I x^I$, its numerical coefficients satisfy this condition exactly when
$$2^{\max(0,|I|-m)}\mid\mu_I\quad\text{for every }I.$$
Indeed $(-1)^{|S|}\widehat u(\mathbf1_S)=\sum_{I\supseteq S}2^{2m-|I|}\mu_I$; the upper subset-sum map and its inverse are integral. This is the NNF test and does not require computing the Walsh transform of the switched function.

## Construct a switch from a signed quotient table

Let $L$ have dimension $d$, and let the switched set consist of cosets $L+z$ for $z$ in a chosen set $S$ in a linear complement $Q$. Suppose $f$ restricts to an affine function with the same linear part $\ell$ on all those cosets; let $c_z=f(z)$. For frequencies whose restrictions to $L$ match $\ell$, $\widehat u$ equals $2^d$ times the Fourier transform on $Q$ of the table $s(z)=(-1)^{c_z}\mathbf1_S(z)$; it vanishes at the other frequencies. Therefore the switch works exactly when this smaller signed table has Fourier divisibility $2^{m-d}$. Equivalently, for its NNF coefficients $b_I$ in any coordinate basis of $Q$ the condition is $2^{\max(0,|I|-m)}\mid b_I$, because $\dim Q=2m-d$.

In the case $d=m-2$, the divisibility condition simplifies to just two checks:
$$
\sum_{z\in S}(-1)^{c_z}\equiv0\pmod4,\qquad \bigoplus_{z\in S}z=0.
$$
Indeed a character changes the signed sum by minus twice the signed sum on its negative half. Modulo two that latter sum is the parity of a linear functional on the XOR of all selected points. Testing frequency zero first proves necessity of the signed congruence; testing all linear functionals gives the XOR condition and the converse.

## An example in every even dimension from six onward

Take $f(x,y)=\sum_{i=1}^m x_i y_i$ mod two and $d=m-2$. Let $L$ be the directions in the first $d$ coordinates of $x$, with all other coordinates zero. Choose $S$ with the first $d$ coordinates of $y$ all zero and the last four coordinates $(x_{d+1},x_{d+2},y_{d+1},y_{d+2})$ labeled, from low to high bit, by
$$0,1,2,4,9,14.$$
Here $f$ is constant on the chosen cosets, its value being 1 only at label 14. The signed sum is 4, and the labels XOR to zero. Thus the switch produces a bent function $f'$.

Moreover, the four-coordinate indicator of $S$ has ANF degree exactly two. Its degree-four coefficient is zero since $|S|$ is even, and each degree-three coefficient is zero since the appropriate coordinate is zero at an even number of points of $S$, by even size and XOR zero. It cannot be affine since its weight is six. The full switch indicator is this quadratic times $\prod_{i=1}^d(1+y_i)$ on disjoint coordinates; its degree is $d+2=m$. Adding the quadratic $f$ does not cancel the highest term since $m\ge3$. Thus the construction really yields higher-degree bent functions from a quadratic input.

**Credit and scope.** Carlet and Guillot introduced the numerical normal form and its use in bentness tests. The classical affine-flat switching method is described in Carlet's §6.1.10. I give the signed quotient NNF test and its six-coset specialization for this constructive question. The switch is not claimed to be inequivalent to other known constructions. This is a written proof, not a new Lean certificate.
