# CAR-13.6.21: CWU maps from a one-dimensional quotient

**Project proof: Luis Noguera.** [Carlet, §13.6, item 21](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=519).

For every $n\ge3$, take $G(x)=x^3$ on $K=\mathbb F_{2^n}$. Choose $t\notin\{0,1\}$ and let $P:K\to\mathbb F_2^{n-1}$ be a surjective linear map with kernel $\langle t^2+t\rangle$. The maps $F=P\circ G$ form an infinite family that is both componentwise Walsh uniform (CWU) and differentially exactly 4-uniform.

## One derivative calculation gives both properties

For $a\ne0$, the linear part of $D_a G$ is $L_a(x)=a x^2+a^2 x$, whose kernel is $\{0,a\}$. Its image is a hyperplane. Each fiber of $D_aG$ has at most two elements, and each fiber of $P$ has two elements, so $D_aF$ has fibers of size at most four. At $a=1$, $t^2+t\in\operatorname{im}L_1$; the two derivative values $1$ and $1+t^2+t$ merge under $P$ and each has two preimages. Thus the maximum is four.

For an output covector $v$ let $C_v(a)=\sum_x(-1)^{v\cdot D_aF(x)}$ be the autocorrelation of the Boolean component $v\cdot F$. If $a\ne0$, it vanishes unless $P^*v$ annihilates $\operatorname{im}L_a$, since otherwise the nontrivial linear part of the component derivative cancels. That hyperplane has a one-dimensional annihilator and $P^*$ is injective. Hence at most one nonzero $v$ can give $C_v(a)\ne0$.

Now let $v,w$ be distinct nonzero covectors and $N=2^n$. Squaring a Walsh sum and grouping pairs by input difference yields $W_F(u,v)^2=\sum_a(-1)^{u\cdot a}C_v(a)$. Applying orthogonality to the two input-frequency variables gives
$$
\sum_{u,z}W_F(u,v)^2 W_F(z,w)^2 W_F(u+z,v+w)^2
=N^2\sum_a C_v(a)C_w(a)C_{v+w}(a).
$$
All terms for $a\ne0$ vanish. At zero all three autocorrelations are $N$, so the sum is $N^5$, exactly the CWU criterion in Definition 83.

**Credit and scope.** I use the classical Gold monomial and the projection construction discussed by Carlet in §11.6.3. [Claude Carlet](https://doi.org/10.1016/j.ffa.2018.06.007) gives the CWU criterion and shows that crooked functions, including quadratic APN maps, satisfy it. I give a direct proof for the projected family, with the same derivative rank verifying both exact four-uniformity and CWU. This is a written reconstruction, not a claim of historical priority or a new Lean certificate.
