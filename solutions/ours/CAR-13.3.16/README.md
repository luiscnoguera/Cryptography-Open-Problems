# CAR-13.3.16: Vectorial bent functions by replacing a subfield block

**Project proof: Luis Noguera.** [Carlet, §13.3, item 16](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517).

Let $k=\mathbb F_{2^r}\subset K=\mathbb F_{2^m}$, so $r\mid m$, and write $\tau:K\to k$ for the relative trace. Given any map $B:k^2\to k$, define
$$
F_B(x,y)=
\begin{cases}
B(\tau(x),y),& y\in k,\\
\tau(xy),& y\notin k.
\end{cases}
$$
Then $F_B$ is vectorial bent if and only if $B$ is vectorial bent. This gives a reusable construction with $2m$ input bits and $r$ output bits. For $r=2$ there is an explicit six-coset choice below that attains algebraic degree $m$ for every even $m\ge4$.

## Proof of the replacement rule

For any nontrivial output character $\chi:k\to\{1,-1\}$, the component sign $\chi(\tau(xy))$ of the baseline has Walsh amplitude $2^m$: summing first over $x$ selects just one $y$, by nondegeneracy of the field trace pairing. Thus the baseline is vectorial bent. For any Boolean sign table on $2m$ variables, being congruent componentwise in the Walsh spectrum to this baseline modulo $2^{m+1}$ is equivalent to bentness: necessity follows since all $\pm2^m$ are congruent; sufficiency follows since all normalized values are odd and their mean square is one.

On $y\in k$, the baseline equals $\tau(x)y$ by $k$-linearity. For each output character the global sign difference is consequently supported there and comes from the smaller signed table
$$D(z,t)=\chi(B(z,t))-\chi(zt),\qquad (z,t)\in k^2.$$
The relative trace is onto: it is a $k$-linear map and its defining nonzero polynomial has degree less than $|K|$, hence does not vanish on all of $K$. Its fibers have size $2^{m-r}$. A frequency on $x$ which is nontrivial on $\ker\tau$ contributes zero to the correction. Otherwise it descends to a character on $k$; the frequency on $y$ restricts to a character on $k$. Thus the candidate values for the correction are exactly $2^{m-r}$ times the small Walsh differences $\widehat D(\alpha,\beta)$, with all $\alpha,\beta$ realized. The global congruence test is therefore the small congruence test modulo $2^{r+1}$ relative to multiplication on $k^2$. That holds for each nontrivial output character exactly when $B$ is vectorial bent, again by Parseval.

## A six-coset choice with two output bits

Put $k=\mathbb F_4=\mathbb F_2[\omega]/(\omega^2+\omega+1)$. Label $(z,t)\in k^2$ by four bits using the basis $1,\omega$ in each coordinate, with the two $z$ bits first (least significant). Let $S$ consist of labels $0,1,2,4,9,14$ and put
$$B(z,t)=zt+c\mathbf1_S(z,t),\qquad c=1+\omega.$$
Only labels 9 and 14 have nonzero product, namely $\omega$ and 1 respectively, so their sum is $c$. The labels of $S$ XOR to zero. For a character $\chi$ with $\chi(c)=1$ nothing changes. For $\chi(c)=-1$, an odd number of the products on $S$ have character value $-1$, since the product of their character values is $\chi(c)=-1$. As $|S|=6$, the signed sum is divisible by four. Applying any input character changes this sum by twice a signed half-space sum, which is even since the labels XOR to zero. So the signed support's Fourier transform is divisible by four; the sign difference is divisible by eight in Fourier coordinates. The small congruence test holds, proving $B$ vectorial bent.

The switch indicator $\mathbf1_S$ has degree exactly two: even weight kills the degree-four coefficient, the XOR condition kills each degree-three coefficient, and the weight six excludes an affine function. Use linear coordinates that split $y\in k$ from $m-2$ complementary coordinates and split the two trace coordinates of $x$ from $\ker\tau$. The large switch indicator is then the degree-two table on four coordinates times the indicator that all the $m-2$ complementary $y$ coordinates vanish. Its degree is exactly $m$. In the two components for which $\chi(c)=-1$ the degree-$m$ term survives adding the quadratic baseline for $m\ge4$.

**Credit and scope.** The starting point is the standard trace-of-product vectorial bent family and the classical bent-switching congruence; the six-element set adapts the scalar construction in [CAR-13.2.6](../CAR-13.2.6/README.md). My contribution is the relative-trace replacement criterion in both directions and its explicit high-degree two-output example. No claim of EA/CCZ inequivalence to known families or historical priority is made. Complete written proof; no new Lean certificate.
