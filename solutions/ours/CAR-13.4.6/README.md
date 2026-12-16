# CAR-13.4.6: Constructing all equality cases from low-weight data

**Project proof: Luis Noguera.** [Carlet, §13.4, item 6](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=518).

A finite recipe for all equality cases uses only a low-weight seed, a unique integer or rational interpolation, and explicit tests on the seed. In the balanced case even the tests stay within a Hamming ball of twice the target degree. The recipe also characterizes every Boolean function whose numerical degree equals its algebraic degree, as asked in the equivalent formulation.

## Boolean interpolation and equal degrees

For any target degree $d$, choose arbitrary bits $b_S$ for $|S|\le d$. Set
$$
P(x)=\sum_{|I|\le d}\lambda_I x^I,\qquad
\lambda_I=\sum_{S\subseteq I}(-1)^{|I|-|S|}b_S.
$$
Keep the seed when $P(\mathbf1_S)\in\{0,1\}$ for $d<|S|\le\min(2d,n)$ and some coefficient $\lambda_I$ at $|I|=d$ is odd. Then $P$ is Boolean and both degrees are $d$. Conversely every function with both degrees $d$ arises this way. The first test suffices because the multilinear reduction of $P^2-P$ has degree at most $2d$; its values are zero throughout that Hamming ball, whose evaluations determine every polynomial of that degree by triangular subset inversion. This avoids checking Booleanity outside the ball. The coefficient test is exactly the top-degree criterion modulo two. The identically zero function can be treated separately under the convention for its degree.

## Balanced and unbalanced equality cases

Let $n$ be fixed, $0\le t\le n-2$, and $d=n-t-1$. Write $\pi(x)=\bigoplus_i x_i$, $\chi(x)=(-1)^{\pi(x)}$, and target weight $w$. Choose bits $b_S$ for $|S|\le d$, set $c=w/2^n-1/2$, and form the unique real multilinear polynomial $P$ of degree at most $d$ interpolating $b_S-c(-1)^{|S|}$ on this ball. Explicitly it is the subset-inversion formula above with those corrected seed values. Define $g=P+c\chi$ and retain the seed precisely when this is Boolean everywhere. Then output $f=g\oplus\pi$.

The output set is exactly the $t$-correlation-immune functions of weight $w$. To prove this, XOR with $\pi$ shifts Walsh frequencies by $\mathbf1$. The forbidden nonzero frequencies of weight at most $t$ become precisely the weights $d+1,\ldots,n-1$. The coefficient of $\chi$ in the real character expansion of the $0,1$-table $g$ is $\sum_x g(x)\chi(x)/2^n=(w-2^{n-1})/2^n=c$. The characters of weights at most $d$ span precisely the real polynomials of degree at most $d$. This proves both directions and the weight assertion, without having to test the output for correlation immunity.

Apply the following filters to obtain equality in Proposition 117:

- If $2^{t+1}\nmid w$, every retained output reaches the bound $n-t$. Indeed each assignment of $t$ fixed inputs has the same restricted weight $w/2^t$ by correlation immunity. On the face with the fixed inputs zero, the top ANF coefficient is the parity of that weight. It is odd and has degree $n-t$.
- If $2^{t+1}\mid w$, the bound to be attained is $d$. For $d\ge2$, require an odd degree-$d$ integer coefficient of $g$, obtained by adding $c(-2)^d$ to that coefficient of $P$. XOR with parity does not change degree-$d$ coefficients. If $d=1$, retain the nonconstant outputs, since the known bound is then one.
- In the balanced case $c=0$, the Booleanity check reduces to the $2d$-ball test above. For $d\ge2$ this gives the especially simple description of all nonaffine resilient equality cases by equal numerical and algebraic degree of the parity-shifted table.

For $t=n-1$, only constants and parity or complemented parity are correlation immune, by Walsh support. The resilient ones are parity and its complement, which have degree one. At $t=n$ only constants remain. If one wants exact order rather than at least order $t$, reject an output with no nonzero Walsh coefficient at weight $t+1$; this distinction does not affect the recipe for equality in the bound stated at a given $t$.

**Credit and scope.** The bound is Siegenthaler's, and the parity-shift numerical-normal-form criterion already appears in Carlet's Proposition 118. The project contribution is an all-cases seed recipe and the bounded-radius Booleanity check, with a separate filter for the stronger divisibility branch of the bound. This is a constructive parameterization, not an orbit classification. Written proof, not a new Lean certificate.
