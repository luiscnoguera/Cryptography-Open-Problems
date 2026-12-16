# CAR-13.7.6: Weight-slice affinity excludes cubic and quartic bent functions

**Partial result.** In every dimension, a bent function affine on every intermediate weight slice cannot have degree three or four. In particular there is no nonquadratic example in at most eight variables, by the usual bent degree bound in dimensions at least four. Degrees five and higher are not excluded.

Write $\sigma_j$ for the elementary symmetric binary polynomial of degree $j$ and $\pi=\sigma_1$. On a point of weight $w$, $\sigma_j$ is $\binom wj\bmod2$. For a function affine on each slice, its ANF coefficients indexed by size-$j$ subsets $S$ are affine in the incidence vector of $S$. To see this, sum the affine slice formula $a_k+\sum_{i\in T} b_{k,i}$ over $T\subseteq S$ of each size $k$: the constant contributes $\binom jk a_k$, and the coefficient indexed by $i\in S$ contributes $\binom{j-1}{k-1}b_{k,i}$. This is the Boolean Möbius formula, including the singleton extreme slices. By matching highest homogeneous terms and subtracting the matching slice-affine polynomial, every such function of degree at most four can be written
\[
 f=c\,\sigma_4+\ell_4\sigma_3+\ell_3\sigma_2+d\,\sigma_2+\pi\ell_2+\ell_1+e
\]
with binary constants and linear forms $\ell_i$. The highest part of $\ell_j\sigma_{j-1}$ has the required sum of coefficients for each size-$j$ subset; the other terms produced are of lower degree. Also $\sigma_3=\pi\sigma_2$.

## The case without the symmetric quartic

A bent function in even dimension $n\ge6$ cannot be affine on an affine flat of dimension $n-2>n/2$. Indeed the signed sum of its restriction after removal of an affine phase would equal the size of the flat, whereas averaging the ambient Walsh coefficients over its annihilator bounds this sum by $2^{n/2}$.

Suppose $c=0$. On $\pi=0$, modulo an affine function, $f=(\ell_3+d)\sigma_2$. If $\ell_3$ varies on this hyperplane, the coefficient vanishes on an affine codimension-two flat, impossible. Otherwise $\ell_3$ is a multiple of $\pi$, and $d=1$ is necessary to avoid the same obstruction. On $\pi=1$, the analogous argument forces $\ell_4+\ell_3$ to be a multiple of $\pi$, hence so is $\ell_4$. Then $\ell_4\sigma_3$ has degree at most three. The remaining cubic coefficient $\ell_3$ cannot be $\pi$, because with $d=1$ it would make the function affine on $\pi=1$ after absorbing any cubic contribution from $\ell_4\sigma_3$ into $\ell_3\sigma_2$. More explicitly, once $\ell_4=\varepsilon\pi$, replace $\ell_3$ by $\ell_3+\varepsilon\pi$ using $\pi\sigma_3=\sigma_3$, and repeat the odd-hyperplane test. Thus the function is quadratic.

## The symmetric quartic case

Suppose $c=1$. On the even-weight hyperplane, remove an affine summand; the resulting restriction is
\[
 Q(x)=\sigma_4(x)+(\ell(x)+d)\sigma_2(x).
\]
Any Walsh coefficient of the restriction of an ambient bent function to this hyperplane has magnitude at most $2^{n/2}$: it is half the sum of two full-space coefficients, each of that magnitude. Removing an affine summand only permutes or negates coefficients.

Let $\zeta=e^{i\pi/4}$, $\alpha=|1+\zeta|$, $\beta=|1-\zeta|$, $\rho=\beta/\alpha=\sqrt2-1$, and $\theta=n\pi/8$. Identify a linear form with its coefficient vector. For $j=\mathrm{wt}(u)$, set
\[
 P_j=\frac{(1+\zeta)^{n-j}(1-\zeta)^j+(1-\zeta)^{n-j}(1+\zeta)^j}{2}
 = e^{i(\theta-j\pi/2)}\frac{\alpha^n}{2}
     \big(\rho^j+(-1)^{n/2+j}\rho^{n-j}\big).
\]
The first expression sums $(-1)^{u\cdot x}\zeta^{\mathrm{wt}(x)}$ over even weights. On the four even residues modulo eight the signs of $Q$ are $1,(-1)^{\ell(x)+d},-1,-(-1)^{\ell(x)+d}$ respectively. Hence the Walsh coefficient is
\[
 \Re P_{\mathrm{wt}(u)}+(-1)^d\Im P_{\mathrm{wt}(u+\ell)}.
\]
Modulo parity, take $w=\mathrm{wt}(\ell)\le n/2$. The following estimates use $0.41<\rho<0.42$ and $\alpha/\sqrt2>1.3$.

* If $\cos\theta\ne0$ and $w>0$, take $u=0$. When $w$ is odd, the imaginary contribution uses a phase of magnitude $|\cos\theta|$; when $w$ is even, its phase magnitude is at most 1 and $w\ge2$. In the odd case a lower bound for the normalized magnitude in units of $\alpha^n/2$ is $(1-\rho^n-\rho-\rho^{n/2})/\sqrt2>0.38$. In the even case it is $(1-\rho^n)/\sqrt2-\rho^2-\rho^{n/2}>0.49$. For $n\ge8$, even the smaller bound times $1.3^n/2$ exceeds 1.
* If $\cos\theta\ne0$ and $w=0$, the coefficient at $u=0$ is $T_0(\cos\theta+(-1)^d\sin\theta)$ with $T_j=\alpha^n(\rho^j+(-1)^{n/2+j}\rho^{n-j})/2$. The phase factor either has magnitude at least 1 or is zero. In the latter case take a unit vector $u$; the shifted phase factor has magnitude $\sqrt2$, and $\sqrt2|T_1|>2^{n/2}$ for $n\ge8$.
* If $\cos\theta=0$, then $n\equiv4\bmod8$ and $n\ge12$ for a possible quartic bent function. Take a unit vector outside the support of $\ell$, so the two weights are $1,w+1$. If $w$ is even, the imaginary contribution is zero, and $|T_1|>2^{n/2}$. If $w$ is odd, it is bounded above in units of $\alpha^n/2$ by $\rho^2+\rho^{n/2-1}$, while the real contribution has magnitude at least $\rho-\rho^{n-1}$ in those units; the difference exceeds $0.21$. Multiplying by $1.3^{12}/2$ already exceeds 1.

In all cases there is a Walsh coefficient too large for an ambient bent function, a contradiction. The estimate was also checked with exact binomial sums for every possible $w,d$ at all even $n$ from 8 through 48. The estimates, not the finite range, prove the exclusion.

I credit Carlet and the prior weight-slice literature for the question and the quadratic classification. The contribution here is the low-degree ANF compression and the exclusion of the next two algebraic degrees. This is a written proof, not a Lean certificate.
