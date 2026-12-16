# CAR-13.3.12: Univariate Niho representations from Subiaco and Adelaide

**Author of this reconstruction and coefficient refinement: Luis Noguera.**

Carlet §13.3, item 12 asks for the univariate representations arising from these o-polynomials. I give a canonical coefficient algorithm for representatives of every associated EA class and all Niho-exponent trace representations for each function in its given normalized chart. I do not assert that these canonical polynomials are sparse.

Put $q=2^m$, $K=\mathbb F_{q^2}$, $E=\mathbb F_q$, and $U=\{u:u^{q+1}=1\}$. Each $x\ne0$ is uniquely $\lambda u$ with $\lambda\in E^\times, u\in U$ (the orders $q-1,q+1$ are coprime). A normalized Niho function in this chart has the form
\[
f(\lambda u)=\operatorname{Tr}_{E/\mathbb F_2}(\lambda g(u)),\qquad f(0)=0.
\]
This form follows from trace duality since its restriction to each $E$-line is binary linear.

## Which chart functions occur

Use the affine hyperovals in [Abdukhalikov's §4.5](https://arxiv.org/abs/1903.04450) and [his earlier hyperoval descriptions](https://doi.org/10.1016/j.ejc.2019.01.003). In the indicated field dimensions and published parameter ranges one can start with
\[
H=\{0\}\cup\{u/g_*(u):u\in U\}.
\]
For Subiaco use $g_*(u)=1+\beta u^5+\beta^q u^{-5}$, with $\beta=1$ when $m\not\equiv2\pmod4$, and $\beta=1$ or a generator of $U$ when $m\equiv2\pmod4$. For Adelaide, $m$ is even and $g_*(u)=1+u^{(q-1)/3}+u^{-(q-1)/3}$. These are the affine charts supplied by the source; alternatively one can use its projective construction from the original o-polynomial.

Choose any nucleus $p\in H$ and translate $H\setminus\{p\}$ by $-p$. Each direction $E u$ meets the translated oval in just one point $y$. Indeed a projective line through $p$ can meet the hyperoval in at most two points, and the $q+1$ remaining points exhaust the $q+1$ directions. Set $u=y/\lambda$, $\lambda=\sqrt{y^{q+1}}\in E^\times$ and $g(u)=1/\lambda$. By Abdukhalikov's oval-to-Niho correspondence this list supplies every associated EA class; duplicate checked classes correspond to nucleus orbits in the stated classification. Use the same coefficient algorithm in any other normalized Niho chart; an affine term or a general EA coordinate change is applied to the resulting polynomial by substitution and reduction, not presumed to preserve normalization in the original chart.

## All trace coefficients and the canonical polynomial

For $j$ modulo $q+1$, put
\[
c_j=\sum_{u\in U}g(u)u^{-j}.
\]
Then $g(u)=\sum_j c_j u^j$ on $U$, by character orthogonality ($q+1=1$ in $K$), and $c_{-j}=c_j^q$. Let $1\le e_j\le q^2-1$ be the positive representative of the simultaneous congruences
\[
e_j\equiv1\pmod{q-1},\qquad e_j\equiv j\pmod{q+1}.
\]
The complete list of ordered coefficient vectors of Niho-exponent absolute trace polynomials consists of the solutions of
\[
f(X)=\operatorname{Tr}_{K/\mathbb F_2}\big(\sum_j a_jX^{e_j}\big),
\qquad a_j+a_{-j}^q=c_j\quad\text{for every }j.
\]
For each paired orbit $\{j,-j\}$ choose $a_j$ freely and take $a_{-j}=(c_j+a_j)^q$. At $j=0$ choose any element with relative trace $c_0$. This describes the entire redundancy of the representation with these exponents. To prove necessity and sufficiency, on $x=\lambda u$ the relative trace of the sum inside brackets is $\lambda\sum_j(a_j+a_{-j}^q)u^j$. Equality of Boolean functions for all $\lambda$ implies equality of the corresponding coefficients by the nondegenerate trace pairing and uniqueness of the circle expansion. The converse follows from the same computation.

One can instead output the **unique** reduced polynomial of degree at most $q^2-1$ taking the specified values in $K$. Sum $(a_jX^{e_j})^{2^r}$ over $j$ and $0\le r<2m$, then reduce by $X^{q^2}-X$. Uniqueness follows from the root bound for polynomials; thus this last answer is independent of the free trace coefficients. It is a finite coefficient formula in the hyperoval parameters, without a search over candidate functions.

## Attribution and verification

I credit Abdukhalikov for his EA classification, his charts and his earlier formulas for the univariate polynomials. My reconstruction uses the circle Fourier transform and states the complete coefficient fiber in each chart. This is a written argument, not a Lean certificate.
