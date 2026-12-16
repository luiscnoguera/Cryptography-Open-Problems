# CAR-13.6.14: Componentwise Walsh uniformity of Kasami monomials

**Author of this deduction: Luis Noguera.**

## Result

Every Kasami APN monomial in Carlet, §13.6, item 14, is componentwise Walsh uniform (CWU), in odd **and** even dimension. The even-dimensional case requires care: the monomial is not a permutation, so the usual transfer stated for power permutations does not apply as written.

Write $K=\mathbb F_{2^n}$, $Q=|K|$, $\psi(x)=(-1)^{\operatorname{Tr}(x)}$, and $d=2^{2k}-2^k+1$ with $\gcd(n,k)=1$. Assume $n\ge2$; at $n=1$ there are no distinct nonzero component pairs. Put
\[
\Delta=\{F(t+1)+F(t)+1:t\in K\},\qquad
S(v)=\sum_{x\in\Delta}\psi(vx).
\]
The APN property implies $|\Delta|=Q/2$. For distinct nonzero $u,v$, the main theorem of [Nagy, McNeil and Vajda](https://arxiv.org/html/2610.07905v1) counts exactly $Q^2/8$ triples $(x,y,z)\in\Delta^3$ with $ux+vy+(u+v)z=0$. Character orthogonality, separating the zero frequency, gives
\[
\sum_{\lambda\ne0} S(u\lambda)S(v\lambda)S((u+v)\lambda)=0.
\]

## Pass from all slopes to the actual power-map slopes

Let $H=(K^\times)^d$. With $b=2^k$, the identity $(b+1)(b^2-b+1)=b^3+1$ shows that $\gcd(d,Q-1)$ divides $\gcd(2^{3k}+1,2^n-1)$. Any common divisor has $2^{6k}\equiv1$ and $2^n\equiv1$ modulo it. As $2$ is invertible, it divides $2^{\gcd(6k,n)}-1$. For odd $n$, the gcd exponent divides 3 and $b^3+1$ is not divisible by 7, so the gcd is 1. For even $n$, $k$ is odd, the gcd exponent divides 6, and the only possible prime divisors are 3 and 7. Again 7 is excluded, and $b\pmod9\in\{2,5,8\}$ gives $d\equiv3\pmod9$. Thus the gcd is exactly 3. Consequently $H=K^\times$ for odd $n$, and $H$ is the cube subgroup for even $n$.

In even dimension [Nagy, McNeil and Vajda, Lemma 7.8](https://arxiv.org/html/2610.07905v1) prove that $S$ is zero off the cube subgroup (equivalently, average their Theorem 6.3 over the three cubic twists of each character). The reduced $k$ is already odd when $n$ is even. If $u,v,u+v$ are not all in one coset of $H$, the product of the three $S$ values vanishes for every nonzero $\lambda$. If all are in one coset, only its inverse coset can contribute to the all-slopes sum. If that coset is $H$, its sum vanishes by the displayed identity. Otherwise the sum over $H$ vanishes termwise. For both parities we therefore obtain
\[
\sum_{\lambda\in H} S(u\lambda)S(v\lambda)S((u+v)\lambda)=0.
\]

## Translate to the mixed Walsh moment

Let $C_u(a)=\sum_x \psi(u(F(x+a)+F(x)))$. For $a\ne0$, scaling by $a$ and counting each derivative value twice gives $C_u(a)=2\psi(u a^d)S(ua^d)$; the three phases cancel in the product for $u,v,u+v$. The $d$-power map has constant multiplicity on $H$, so the nonzero-direction sum of the three autocorrelations is zero. At $a=0$ each autocorrelation is $Q$. The additive Fourier transform of $C_u$ is $W_F(\cdot,u)^2$. Expanding the three transforms and summing the two frequency variables forces all three directions to agree, hence
\[
Q^{-2}\sum_{r,s}W_F(r,u)^2W_F(s,v)^2W_F(r+s,u+v)^2
=\sum_a C_u(a)C_v(a)C_{u+v}(a)=Q^3.
\]
This is precisely [Carlet's CWU condition](https://doi.org/10.1016/j.ffa.2018.06.007).

## Attribution and verification

I supply the explicit transfer for the nonpermutation case. The difficult cyclic-additive theorem and the cube-support lemma are due to Nagy, McNeil and Vajda; I do not claim priority for them. Their source reports formalization, but I did not run or verify their Lean build. This repository's note is a written deduction, not a Lean certificate.

Independent arithmetic check: 27 admissible parameter pairs in dimensions 2–9; 13,575 component pairs gave zero nonzero-direction correction, and 786 noncube frequencies vanished. The proof is not restricted to these dimensions.
