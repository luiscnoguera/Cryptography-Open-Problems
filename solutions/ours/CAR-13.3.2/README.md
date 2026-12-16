# CAR-13.3.2: Lower counts from overlapping coordinate charts

**Project proof: Luis Noguera.** [Carlet, §13.3, item 2](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=516).

Write $n=r+s$ with $r\ge s\ge0$ and use $(a)_b$ for the falling factorial. For amplitude $2^r$ the standard single-chart count is $A=(2^r)_{2^s}2^{2^s}$. For $s>0$, for every $1\le d\le s$ the total number is at least $2A-B_d$ where
$$B_d=(2^{r-d})_{2^{s-d}}\bigl(|\operatorname{GL}(d,2)|\,2^{2d+1}\bigr)^{2^{s-d}}.$$
The bent case $r=s=m$, with $d=m$, gives $2(2^m)!\,2^{2^m}-|\operatorname{GL}(m,2)|\,2^{2m+1}$, strictly above the single-chart Maiorana–McFarland count for $m\ge2$. The endpoint $s=0$ consists exactly of the $2^{n+1}$ affine functions. These cover every possible amplitude, since an integral nonzero magnitude has square dividing $2^{2n}$ by Parseval and the Walsh support has at most $2^n$ entries.

## Count the intersections exactly

Choose $r$ active coordinates and write the rest as $y$. The chart consists of $f(x,y)=x\cdot\phi(y)+g(y)$ with $\phi:\mathbb F_2^s\to\mathbb F_2^r$ injective and $g$ arbitrary. In the Walsh sum over $x$, each frequency selects at most one $y$, giving amplitude $2^r$. The restrictions to fixed $y$ recover both $\phi$ and $g$, giving the exact count $A$.

Take two charts with active sets differing in $d$ coordinates. Write $u$ for the shared $r-d$ coordinates, $a,b$ for their separate $d$-coordinate parts, and $z$ for the remaining $s-d$ coordinates. Being separately affine in $(u,a)$ and $(u,b)$ forces the expansion
$$f(u,a,b,z)=u\cdot P_z+a^\top M_z b+a\cdot\alpha_z+b\cdot\beta_z+\gamma_z.$$
This follows by comparing ANF supports at fixed $z$: terms involving $u$ use no other variable from the three displayed blocks; remaining terms can use at most one $a$ and at most one $b$.

The first slope map is $(b,z)\mapsto(P_z,M_zb+\alpha_z)$. Injectivity is equivalent to every $M_z$ being invertible and the $P_z$ being distinct, since for each $z$ all second-coordinate values occur. The second slope map has exactly the same conditions, with $M_z^\top$. The choices of $P_z$, invertible $M_z$, and the two linear terms and constant give exactly $B_d$. For $r=s=m\ge2$, a nonlinear $g$ shows that the intersection of disjoint charts is strictly smaller than a chart.

Taking all coordinate charts also gives the finite Bonferroni bound
$$
\binom nr A-\frac12\binom nr\sum_{d=1}^s\binom rd\binom sd B_d.
$$
Indeed each active set has exactly the displayed number of neighbors of overlap type $d$, and counting neighbors counts each unordered pair twice. Use the maximum of this bound and the two-chart bounds.

**Credit and scope.** This uses the Maiorana–McFarland construction and its injection-based plateaued form, with the standard single-chart count from Carlet's book. The project contribution is the exact intersection formula and hence nonasymptotic lower bounds at all amplitudes. Nothing here claims exact enumeration or that the bounds beat every prior result. Written proof, not a new Lean certificate.
