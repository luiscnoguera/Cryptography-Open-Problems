# CAR-13.6.7: Secondary constructions by tilting the input projection

**Project proof: Luis Noguera.** [Carlet, §13.6, item 7](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=519).

For a vectorial table $F:V\to W$ and a linear map $A:W\to V$, let $\phi(x)=x+A F(x)$. The exact admissibility test is
$$ a\notin A(\{F(x+a)+F(x):x\in V\})\quad\text{for each }0\ne a\in\operatorname{im}A.$$
Under this condition $H=F\circ\phi^{-1}$ is a secondary construction preserving differential uniformity and, in the square odd-dimensional case, almost bentness. Only directions in the image of the tilt need testing. This changes the input projection, rather than adding a Boolean multiple of one fixed output vector.

Indeed, a collision of $\phi$ at $x,x+a$ is exactly the forbidden equation. The finite map is then bijective. The invertible graph shear $(x,y)\mapsto(x+Ay,y)$ sends the graph of $F$ to the graph of $H$. Counting graph difference representations proves preservation of differential uniformity; permuting graph character frequencies proves preservation of the extended Walsh spectrum and hence of the AB property. Nonzero vertical differences remain absent for both graphs.

## Explicit cubic examples

Over $\mathbb F_{2^n}$ set $F(x)=x^{2^k+1}+x$ and $g(x)=\operatorname{Tr}(F(x))$. Since $F(x+1)+F(x)=x^{2^k}+x$, one has $g(x+1)=g(x)$. Therefore $\phi(x)=x+g(x)$ is an involution and
$$H(x)=F(x)+g(x)(x^{2^k}+x).$$
For $k=1$ and odd $n\ge5$, the seed is APN and AB; for $k=2$ and even $n\ge6$, it is exactly four-uniform. The differential assertion follows by substituting $x=az$ in the derivative: the linear part is a nonzero scalar times $z^{2^k}+z$, whose kernel has size $2^{\gcd(k,n)}$. The first case uses classical Gold almost bentness.

In both ranges $H$ has degree exactly three. The polar form of $g$ has radical given by $a^{2^k}=a^{2^{n-k}}$, so its rank is $n-\gcd(n,2k)\ge4$. Choose a nonzero scalar component $l$ of $x^{2^k}+x$. In a basis with $l=x_1$, the quadratic part of $g$ on $x_1=0$ is nonzero: otherwise the polar form would vanish on that hyperplane and have rank at most two. Hence $lg$ has a cubic term, which the quadratic seed cannot cancel. In particular the construction is not just an EA change of quadratic coordinates.

## A rank-two tilt of the unmodified Gold seed

For odd $n$ divisible by three, take $b\in\mathbb F_8^\times\setminus\{1\}$ and put
$$F(x)=x^3,\quad A(y)=b\operatorname{Tr}(y)+\operatorname{Tr}(b^{-3}y).$$
Its image is $\langle1,b\rangle$ of dimension two: the functionals are independent and so are $1,b$. The derivative image in direction $a$ satisfies $\operatorname{Tr}(a^{-3}D_aF)=1$. Because $(1+b)^{-3}=1+b^{-3}$ (multiply through and use $1+b+\cdots+b^6=0$), the three directions $1,b,1+b$ correspond to the two trace masks and their sum. If $A(D_aF)=a$, the corresponding trace mask has value zero in each of the three cases. This contradicts its required value one. The rank-two family therefore also transfers AB by the exact test.

**Credit and scope.** The baseline is Gold and the graph invariance is due to Carlet, Charpin and Zinoviev. [Budaghyan and Carlet](https://doi.org/10.1007/s10623-010-9466-9) and [Jeong, Koo and Kwon](https://doi.org/10.1016/j.ffa.2025.102574) give related graph and linear-structure constructions. The project proof isolates the exact small-image criterion and gives the explicit examples and rank test above. No claim of historical priority or of new CCZ classes is made. Written proof, not a new Lean certificate.
