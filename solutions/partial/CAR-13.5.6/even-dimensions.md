# CAR-13.5.6: Exact optimum in every even dimension

**Author of this reconstruction: Luis Noguera.** For every even number \(n=2m\) of inputs, the greatest nonlinearity among Boolean functions with optimal algebraic immunity is
\[
2^{2m-1}-2^{m-1}.
\]
This is the unrestricted optimum in even dimension. The proof constructs a function attaining both bounds at once. The odd-dimensional part of the book question remains open in this catalog.

## Bent function with maximum immunity

Let \(K=\mathbb F_{2^m}\), \(q=2^m\), \(M=q-1\), and let \(\alpha\) generate \(K^\times\). Define \(f(x,y)=1\) exactly when \(y\ne0\) and \(x/y\) lies in
\[
\{\alpha^0,\alpha^1,\ldots,\alpha^{q/2-1}\}.
\]
Its support is the union of the nonzero parts of \(q/2\) lines of the Desarguesian spread in \(K^2\). The annihilators of the spread lines form another complete spread in the binary dual, because every two original lines are complementary. At a nonzero binary Fourier mask each selected line contributes \(q-1\) to the support character sum if its annihilator contains the mask, and \(-1\) otherwise. At most one selected line has the first value. Hence the sign Walsh magnitude is \(q\), also at zero since the support has size \(q(q-1)/2\). This proves bentness.

The weight estimate used below is the Tu–Deng bound: if \(1\le t<M\), there are at most \(q/2\) ordered pairs \(0\le i,j<M\) such that \(i+j\equiv t\bmod M\) and \(\mathrm{wt}(i)+\mathrm{wt}(j)<m\). A proof was given in [Cusick's 2026 preprint](https://arxiv.org/abs/2608.14821), not a theorem taken on faith from an abstract: the required carry and positivity proof is reconstructed below. I credit Tu and Deng for the bound and construction; their 2011 paper is listed in [Cusick's references](https://arxiv.org/html/2608.14821#bib).

Let \(h\) be a polynomial function of Boolean algebraic degree below \(m\) that vanishes on one level of \(f\). Over \(K^2\) it has a unique reduced expression \(\sum h_{ij}x^iy^j\) supported where \(\mathrm{wt}(i)+\mathrm{wt}(j)<m\). Indeed the field powers with those binary weights have the indicated degrees by products of Frobenius maps; they are independent as reduced polynomial functions and their count equals the dimension of the degree-filtered polynomial space in \(2m\) binary variables, over \(K\). In particular neither exponent is \(M\).

Set \(x=zy\) with \(y\ne0\). Group the terms by \(t=i+j\bmod M\); this gives \(\sum_{t=0}^{M-1}y^t H_t(z)\), where \(H_t(z)=\sum_{i+j\equiv t}h_{ij}z^i\). On each allowed zero ray this polynomial in \(y\) vanishes at all \(M\) nonzero elements, so every \(H_t(z)\) is zero at that slope. For \(t=0\), the only admissible pair is \((0,0)\): a nonzero pair summing to \(M\) has complementary binary digits and total weight \(m\). For \(t\ne0\) the Tu–Deng bound permits at most \(q/2\) terms in \(H_t\).

If \(h\) vanishes on \(f=1\), the \(q/2\) consecutive powers of \(\alpha\) suffice to kill a polynomial with at most \(q/2\) allowed terms. For distinct exponents \(i\), evaluation on consecutive powers is a Vandermonde matrix on the distinct elements \(\alpha^i\), with nonzero column scalings if the interval starts later than exponent zero. If \(h\) vanishes on \(f=0\), zero is an allowed slope, so \(H_t(0)=0\). For \(t\ne0\) this eliminates the allowed \(i=0\) term and leaves at most \(q/2-1\) terms; the unselected nonzero slopes are a consecutive interval of exactly that length. For \(t=0\) the value at zero already suffices. This also handles \(m=1\) directly since only \(t=0\) occurs. Both levels therefore have no nonzero annihilator of degree below \(m\). The standard upper bounds \(\mathrm{AI}\le m\) and \(\mathrm{NL}\le 2^{2m-1}-2^{m-1}\) give the assertion.

## Independent check of the weight-count proof

This section reconstructs the essential argument of [Thomas W. Cusick](https://arxiv.org/html/2608.14821). It is not a priority claim by the project and is not Lean-certified.

For \(1\le t<2^m-1\), put \(W\) equal to the bits of \(t\) in increasing order of significance, let \(r\) count its ones and \(z=m-r\) its zeros. Write \(u,v\) for polynomial variables and use
\[
 C_0=\begin{pmatrix}1&0\\u&v\end{pmatrix},\qquad
 C_1=\begin{pmatrix}u&v\\0&1\end{pmatrix}.
\]
For a word let \(N\) be the ordered product, and let \(A,B\) sum the first and second columns of the prefix products, respectively, taking the first column before each letter 1 and the second before each letter 0. If \(p,q'\) are the two columns of \(N\), telescoping the prefixes gives
\[
 I-N=[A\ B]\begin{pmatrix}1-u&-v\\-u&1-v\end{pmatrix}.
\]
Thus, writing \(s=u+v-1\), one has \(\operatorname{tr}N-\det N=1+sH\) with \(H=\det(A,B)\).

Set \((H,a,b,c,d,e)=(\det(A,B),\det(A,p),\det(A,q'),\det(p,B),\det(q',B),\det N)\). Appending a one sends \((A,B,p,q')\) to \((A+p,B,up,vp+q')\); appending a zero sends it to \((A,B+q',p+uq',vq')\). Expanding their determinants gives the two updates
\[
(H+c,ua,b+va+e,uc,d+vc,ue),\quad
(H+b,a+ub,vb,c+e+ud,vd,ve).
\]
They start from \((0,0,0,0,0,1)\), so all six polynomials have nonnegative coefficients. For the following positivity argument put \(\rho=(u-1,v)\). The two column identities from the telescoped matrix give
\[
\rho p-(u-1)\det N=s\det(p,B),\quad
\rho q'-v\det N=s\det(q',B).
\]
For instance, inserting \(p\) in the determinants of the two identities \(e_0-p=(1-u)A-uB\), \(e_1-q'=-vA+(1-v)B\), then combining them with coefficients \(v\) and \(u-1\), gives the first equality; the second is its reflected version.

Let \(D=(u-1)\partial_u+v\partial_v\), so \(Ds=s\). On the cyclic product, differentiating a letter replaces it by \(e_0\rho\) for a one, or \(e_1\rho\) for a zero. Cycling each summand of the trace puts the remaining letters into one linear product. The derivative of the determinant subtracts \((u-1)\) or \(v\) times the determinant of that remaining product, respectively. The two column identities above make every resulting summand \(s\) times a nonnegative determinant \(c\) or \(d\). Therefore \(H+DH\) has nonnegative coefficients. If \(H=\sum h_{ij}u^iv^j\), its coefficient at \(u^{i-1}v^j\) gives \(i h_{ij}\le(i+j)h_{i-1,j}\). In particular \(2h_{i-1,i}\ge h_{ii}\).

Now substitute \(u=x/2,\ v=x^{-1}/2\). Each matrix \(2C_\epsilon\) enumerates input and sum bits for one cyclic carry step: in position \(i\), \(n_i+\epsilon_i+c_i=y_i+2c_{i+1}\), weighted by \(x^{y_i-n_i}\). Thus the trace enumerates cyclic \(m\)-bit addition modulo \(M\), divided by \(2^m\). Every input \(0\le N_0\le M\) has one output in the canonical residue range, and the only extra output is \(M\) when \(N_0+t=M\); closure of the carry recurrence follows by taking its initial carry 0 or 1 according to \(N_0+t\le M\) or \(>M\), with both at equality. The extra term has positive exponent \(r\). Mapping \(i\mapsto M-i\) shows that the required pair count is exactly \(2^m\) times the negative Laurent mass of the trace: \(\mathrm{wt}(i)=m-\mathrm{wt}(M-i)\).

For \(Q_W=\operatorname{tr}N-u^rv^z=1+sH\), the mass of nonnegative Laurent exponents is
\[
\frac12+\sum_{\ell\ge1}2^{-2\ell-1}(2h_{\ell-1,\ell}-h_{\ell,\ell})\ \ge\ \frac12.
\]
This follows by tracking the three shifts of each monomial in \(sH\); only exponents 0 and \(-1\) in \(H\) contribute, and \(h_{00}=1\) because the nonconstant word gives zero trace at \(u=v=0\). The total mass of \(Q_W\) is one at \(u=v=1/2\). If \(r\ge z\), restoring the determinant adds no negative mass.

If \(r<z\), write the cyclic word as runs \(1^{a_i}0^{b_i}\). The highest \(u\)-degree of the trace is \(r\), and its coefficient there is \(\prod_i(1+v+\cdots+v^{b_i})\). To see this, in a state transition \(c\to c'\) at a bit \(\epsilon\), the degree in \(u\) is at most \(\epsilon(1-c)+c-c'\). Equality at total degree \(r\) requires entering every one-bit with state zero and using a term attaining each local bound. Within each one-run there can only be a transition to state one at its last bit, and then the zero-run can return to state zero at any of its \(b_i\) positions, supplying weights \(v,\ldots,v^{b_i}\). Staying in state zero supplies weight one. Accordingly \(\deg_u H\le r-1\) and \(h_{r-1,r}\ge1\) since \(r<\sum b_i=z\), even after subtracting the determinant. The \(\ell=r\) term adds at least \(2^{-2r}\) to the nonnegative mass of \(Q_W\), more than \(2^{-m}\), the possible negative mass from restoring the determinant. Thus the negative mass of the trace is at most \(1/2\) in both cases. This proves the required weight-count bound in all dimensions.

**Verification scope.** The formula in every even input dimension follows from these written arguments, not numerical enumeration. The question asks for an optimum in every input dimension, so the entry is not marked complete.
