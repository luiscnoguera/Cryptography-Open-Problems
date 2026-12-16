# CAR-13.6.8: Three almost-bent families from inverse exponents

**Project proof: Luis Noguera.** [Carlet, §13.6, item 8](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=519).

For each of Kasami, Welch, and Niho, the formulas below give an infinite family $H(x)=x^e+x$ that is almost bent and CCZ-equivalent to the indicated seed $x^d$, but EA-inequivalent to that seed. The representatives are nonmonomials; they are EA-equivalent to the inverse power map, so they are not claimed to be EA-inequivalent to all powers.

The common mechanism is inversion with a degree test. If $de\equiv1\pmod{2^n-1}$, exchanging graph coordinates sends $x^d$ to $x^e$, and the graph shear $(x,y)\mapsto(x,y+x)$ adds the identity. CCZ equivalence preserves the almost-bent property. Equivalently, inversion of a permutation exchanges input and output Walsh frequencies, and adding the identity shifts input frequencies in each component. The algebraic degree of a field monomial with exponent in $1,\ldots,2^n-2$ is the binary weight of the exponent. Indeed, powers of binary weight at most $j$ are products of at most $j$ Frobenius-linear factors. They are linearly independent as reduced univariate polynomials, and their number (including the constant) equals the dimension of the multilinear degree-$j$ function space over the field. Thus they are a basis of that space. Adding $x$ does not alter a degree greater than one, and different algebraic degrees greater than one preclude EA equivalence.

### Kasami

Take $n=12k+1$, $k\ge1$, and $d=13=2^4-2^2+1$ (Kasami index two). Let $M=2^n-1$ and $e=(12M+1)/13$. Since $2^{12}\equiv1\pmod{13}$, $e$ is integral and is the inverse exponent. From $e_{n+12}=2^{12}e_n+3465$ and $e_1=1$, the binary weight is $1+6k>3=\operatorname{wt}_2(d)$: the appended twelve-bit block $3465$ has six ones.

### Welch

Take $t=8k$, $n=2t+1$, $k\ge1$, and put $X=2^t$, $M=2X^2-1$, $d=X+3$. Define $e=(13M+6-2X)/17$. Here $X\equiv1\pmod{17}$, so $e$ is integral, and $d(6-2X)=17-M$ implies $de\equiv1\pmod M$. Its lowest $t$ bits are the residue of $-7/17$ modulo $X$, namely $(7/17)(X-1)=105\sum_{j=0}^{k-1}256^j$. It has $4k$ ones already in these bits, exceeding $\operatorname{wt}_2(d)=3$.

### Niho (even parameter)

Take even $s\ge4$, $n=4s+1$, and put $X=2^s$, $M=2X^4-1$, $d=X^2+X-1$, the Niho exponent with even parameter $2s$. Let $C=4X^3+2X^2+2X$ and $e=(M+C)/3$. The identity $dC=M(2X+3)+3$ and $M\equiv1,\ C\equiv2\pmod3$ show that $e$ is an integral inverse exponent. With $L=(X-1)/3$ its base-$X$ digits are $2L+2,0,2L+1,L$ from high to low. These digits have binary weights $s/2,0,s/2+1,s/2$, so $\operatorname{wt}_2(e)=3s/2+1>s+1=\operatorname{wt}_2(d)$.

Each parameter choice is in the range of the corresponding classical almost-bent seed, and each displayed $e$ is strictly between 1 and $M$. This proves the three transfers and the stated degree distinctions.

**Credit and scope.** The seed results are the classical Kasami, Welch and Niho almost-bent families in odd dimension; see [Carlet's survey](https://www.jstage.jst.go.jp/article/transfun/E91.A/12/E91.A_12_3665/_article/-char/en). Graph equivalence and the inverse construction are from Carlet, Charpin and Zinoviev. The project contribution is the three explicit parameter sequences and degree computations separating each representative from its source up to EA. Written proof, not a new Lean certificate.
