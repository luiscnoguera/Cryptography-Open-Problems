# CAR-13.6.17: Two-output PN completions and APN reconstruction

**Author: Luis Noguera.**

I give constructions in both directions for all odd-dimensional quadratic APN maps. A common added bit suffices to complete any prescribed **pair** of independent components into a perfect nonlinear map. Conversely compatible restrictions of these small PN maps reconstruct a quadratic APN map. This does not assert a correspondence with every nonlinear APN map or new CCZ classes.

Let $V,W$ be $n$-dimensional binary spaces with $n$ odd and $n\ge3$, and let $F:V\to W$ be quadratic. For $v\in W^*$ let $q_v=v\circ F$ and $R_v$ be the radical of its alternating polar form.

## The radical criterion

For each nonzero $a$, the linear part $x\mapsto B_F(a,x)$ of $D_aF$ kills $a$. Its image is a hyperplane if and only if exactly one nonzero $v$ kills that image, which is equivalent to $a$ being in precisely one $R_v$. This is the APN condition: each derivative fiber has size two whenever nonempty. If $F$ is APN, double counting the nonzero $a$ in the radicals gives $\sum_{v\ne0}(|R_v|-1)=2^n-1$. Each radical in odd dimension has dimension at least one, so every $R_v$ is a line and their nonzero generators $r_v$ are distinct. Conversely, if every $R_v$ is a line, every nonzero $a$ is in at least one of them since $B_F(a,\cdot)$ kills $a$. The same count makes that inclusion unique, so $F$ is APN.

## From APN to perfect nonlinear

Given $v\ne0$ and a linear form $\ell$ on $V$, the quadratic $q_v(x)+t\ell(x)$ on $V\times\mathbb F_2$ is bent if and only if $\ell(r_v)=1$. Indeed if this value is zero, $(r_v,0)$ remains radical. If it is one, testing a radical vector against $(r_v,0)$ forces its $t$ coordinate to be zero; testing against $(y,0)$ for all $y$ and then against $(0,1)$ forces its $V$ coordinate to be zero.

For independent $v,w$, choose $\ell_1,\ell_2$ by solving the three simultaneous linear requirements
\[
\ell_1(r_v)=1,\quad \ell_2(r_w)=1,\quad
(\ell_1+\ell_2)(r_{v+w})=1.
\]
The rows $(r_v,0),(0,r_w),(r_{v+w},r_{v+w})$ are independent, since the radical generators are distinct and nonzero. Thus
\[
H(x,t)=\big(q_v(x)+t\ell_1(x),\ q_w(x)+t\ell_2(x)\big)
\]
is PN: all three nonzero components are bent. This gives an explicit linear solver for a vectorial PN extension, not just the existence of separate bent completions.

For a specified higher-dimensional component space $D\le W^*$, the identical construction succeeds with one common bit exactly when the equations $\ell_v(r_v)=1$ for $0\ne v\in D$ are consistent, with $\ell_v$ required to be linear in $v$. Equivalently no odd-sized subset of the tensors $v\otimes r_v$ sums to zero. This is not automatic on triples. For the Gold cube over $\mathbb F_{2^n}$ with odd $n$ divisible by three, $r_v=v^{-1/3}$ under the trace pairing: the derivative image in direction $a$ has normal $a^{-3}$. On the copy $D=\mathbb F_8$ this inverse-cube map is $v\mapsto v^2$, since $-3^{-1}=2\bmod7$. On $D$ the tensor expression is therefore quadratic in the binary coordinates, so the sum of its values on the three-dimensional space is zero. Its seven nonzero inputs give an odd dependency. Hence no common-bit PN completion exists on that prescribed three-output block.

## From perfect nonlinear blocks to APN

For each two-dimensional $D\le W^*$ start with a quadratic PN map $H_D:V\times\mathbb F_2\to D^*$. Impose the concrete compatibility condition that for each $v$ occurring in multiple blocks the scalar restrictions $H_D(x,0)(v)$ agree. For any $x$ these agreed values define a linear function of $v$: any two independent labels lie together in a block, where additivity is automatic. Thus they define a unique $F(x)\in W$. It is quadratic, since each basis component is quadratic.

Every nonzero component is the restriction to a hyperplane of a nondegenerate quadratic polar form on $V\times\mathbb F_2$. The polar radical of that restriction has dimension one: the orthogonal complement of a hyperplane under a nondegenerate alternating form is a line, contained in the hyperplane by alternation. The radical criterion now proves APN. The forward construction supplies such a compatible family for any quadratic APN map on the original odd-dimensional space, so the process recovers precisely this class.

## Attribution and scope

I credit [Carlet's catalog question, §13.6, item 17](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=519) and the known component-radical, ortho-derivative and quadratic-form results, as reviewed in [Bénéteau et al.](https://arxiv.org/abs/2510.12008) and [Carlet and Thornburgh](https://arxiv.org/abs/2608.23888). My contribution is the simultaneous pair completion, the reconstruction from compatible two-output blocks, and the explicit obstruction for a prescribed three-output block. This is a written proof, not a Lean certificate.

Independent finite check: solved the correction equations and verified the resulting three polar forms for every component pair of the Gold cube in dimensions three and five (21 and 465 pairs, respectively).
