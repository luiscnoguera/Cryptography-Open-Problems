# CAR-13.3.6: A coefficient characterization of all self-dual bent functions

**Project proof: Luis Noguera.** [Carlet, §13.3, item 6](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517).

Fix the ordinary binary dot product and let $n=2m\ge4$. Write the Boolean function both as $\bigoplus_I a_I x^I$ and as its exact integer polynomial $\sum_I\lambda_I x^I$. Use $I^c=[n]\setminus I$. The following coefficient test characterizes all self-dual bent functions in these coordinates, not just quadratic ones.

1. Start with arbitrary binary ANF coefficients of degree at most $m$, with $a_I=a_{I^c}$ for $|I|=m$.
2. For $m<|I|<2m$, set $s=|I|-m$. Keep the function precisely when each such coefficient satisfies
$$
\lambda_I\equiv2^s\left(\bigoplus_{J\supseteq I^c} a_J\ \oplus\ \mathbf1_{|I|=2m-1}\right)\pmod{2^{s+1}}.
$$
3. For the full coefficient require
$$\lambda_{[n]}\equiv-2^{m-1}+2^m f(\mathbf1)\pmod{2^{m+1}}.$$

This is an enumerative parameterization in the original coordinates: choose the low-degree bits and one bit per complementary top-degree pair, then apply only the listed high integer-coefficient tests. In particular, when using a single term from each complementary pair one does not need to guess any remaining top-degree bits or compute a dual. The coefficients are recovered from the ANF by the [integer union formula](../CAR-13.2.11/README.md) or ordinary integer Möbius inversion. This is not a classification of the resulting functions up to equivalence.

## Proof

Put $q=2^m$. The normalized Walsh values must be $1-2f(u)$. In fact the weaker-looking congruence
$$W_f(u)\equiv q(1-2f(u))\pmod{4q}$$
is equivalent to self-dual bentness. It forces every Walsh value to be an odd multiple of $q$; Parseval forces every magnitude to be $q$; and the residue modulo $4q$ distinguishes the two signs.

Let $\widehat f$ denote the Fourier transform of the $0,1$ table, rather than the sign table. Since $W_f(u)=2^n\mathbf1_{u=0}-2\widehat f(u)$ and $n\ge4$, the last congruence becomes $\widehat f(u)\equiv -q/2+qf(u)\pmod{2q}$. Here $2^{n-1}$ is a multiple of $2q$. For $u=\mathbf1_S$, expansion of the transform of each monomial gives
$$(-1)^{|S|}\widehat f(\mathbf1_S)=\sum_{I\supseteq S}2^{n-|I|}\lambda_I.$$
After multiplying the target by $(-1)^{|S|}$, its residue is $-q/2+q(f(\mathbf1_S)+|S|)$ modulo $2q$. Apply upper Möbius inversion. The constant term of the target cancels at every proper $I$. For proper $I$, the resulting target for $2^{n-|I|}\lambda_I$ is $q$ times the parity of
$$\sum_{S\supseteq I}\big(f(\mathbf1_S)+|S|\big).$$
The ANF monomial with index $J$ contributes to this parity exactly if $I\cup J=[n]$, i.e., $J\supseteq I^c$. The parity of the $|S|$ sum is one precisely when $|I|=n-1$. At $I=[n]$ inversion gives the full-coefficient test, since $n$ is even.

Bentness gives the classical degree bound $m$ (Rothaus). With this bound, for $|I|<m$ the inverted congruences hold automatically: the left is a multiple of $2q$, $|I^c|>m$, and the cardinality term vanishes. For $|I|=m$ they reduce exactly to complementary top-bit pairing. For the larger proper sets, dividing out $2^{n-|I|}$ gives step 2. Thus every self-dual bent function passes the test and, conversely, every function retained by the test satisfies the Walsh congruence and is self-dual bent. In dimension two the class is $x_1x_2\oplus c$: the dual swaps the two linear coefficients, and if both are 1 it changes the constant. Odd dimensions admit no Boolean bent functions.

**Credit and scope.** I use Rothaus's degree bound, Carlet and Guillot's numerical normal form, and the standard Walsh-sign definition of self-duality. [Carlet, Danielsen, Parker and Solé](https://www.inderscience.com/info/inarticle.php?artid=32864) gave the eigenspace/Rayleigh characterization and classifications in small dimensions. This proof supplies a finite coefficient characterization in every dimension, including the complement-pair rule and explicit high-coefficient tests. It does not claim an orbit classification or priority. Written proof; no new Lean certificate.
