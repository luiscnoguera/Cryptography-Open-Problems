# Higher-order differential rigidity, exact Gowers endpoints and Boolean phase states

**Project deductions: Luis Noguera.** Supplement to [CAR-13.3.18](README.md). No additional numbered catalog item is counted. The results below are deductions or independent elementary proofs; priority is not asserted. All statements concern isolated mathematical functions and ideal states.

## 1. Complete classification of higher-order perfect balance

Let \(2\le k\le n\) and \(f:\mathbb F_2^n\to\mathbb F_2\). For a \(k\)-space \(U\), let \(D_U f(x)=\sum_{u\in U}f(x+u)\) over \(\mathbb F_2\), constant on each coset. Every such derivative is balanced if and only if \(n=k+1\) and \(\deg f=n\).

If \(k=n\), the derivative is constant. Otherwise fix a \((k-2)\)-space \(T\) (the zero space when \(k=2\)). The derivative \(D_T f\) on \(V/T\) has every independent second derivative balanced because summing over the resulting two-plane in the quotient is precisely summing \(f\) over the corresponding \(k\)-space. The main theorem forces \(\dim V/T=3\), so \(n=k+1\). In this case each \(U\) has two cosets, whose parities differ precisely when the weight of \(f\) is odd. By Boolean Möbius inversion that is equivalent to full degree. This also proves sufficiency and counts exactly \(2^{2^n-1}\) functions at the admissible dimension.

For \(F:V\to\mathbb F_2^m\) with \(m\ge1\), uniformity of every \(D_U F\) is equivalent to balance of every nonzero scalar component of every derivative by finite Fourier inversion. Section 1 then forces \(n=k+1\), and its quotient has only two elements, so \(m=1\). In particular no \(m\ge2\) admits perfect higher-order uniformity in all directions.

## 2. Exact minimum number of defective subspaces at codimension two

Let \(n=k+2\), \(k\ge2\), \(p=\operatorname{wt}(f)\bmod2\), and \(s=\sum_{x:f(x)=1}x\) in \(V\). In \(V/U\) the support of the induced derivative \(g=D_U f\) has parity \(p\) and vector sum \(\pi_U(s)\); this follows by summing the coset parities and multiplying them by the coset labels. The quotient contains four points. If \(p=1\), its weight is 1 or 3, so no derivative is balanced. If \(p=0\), its weight is 0, 2 or 4; the vector sum is nonzero exactly in the weight-2 case, because the sum of all four vectors is zero and the sum of two distinct vectors is nonzero. Thus \(D_U f\) is balanced exactly when \(p=0\) and \(s\notin U\).

If \(p=0\) and \(s\ne0\), the number of defective \(k\)-spaces is the number containing the fixed line \(\langle s\rangle\):
\[
B_k(f)={k+1\brack k-1}_2=\frac{(2^{k+1}-1)(2^k-1)}3.
\]
The total is \({k+2\brack 2}_2\); all other cases have every derivative defective. This is the minimum, and its fraction is \((2^k-1)/(2^{k+2}-1)\). Existence follows, for example, by taking a support of two distinct points. The degree-\(n-1\) coefficient omitting coordinate \(i\) is \(p+s_i\), by summing the table on \(x_i=0\). The top coefficient is \(p\). Consequently the minimizers are exactly the degree-\(n-1\) functions.

**Two-output endpoint.** Still at \(n=k+2\), for \(m=2\), define the component moment map \(L:v\mapsto\sum_x (v\cdot F(x))x\), linear from the two-dimensional mask space to \(V\). If any component has odd weight or \(L\) is not injective, there are no uniform derivatives. Otherwise uniformity occurs precisely at the complements \(U\) to the two-space \(L(\mathbb F_2^2)\), by the scalar criterion for all three nonzero masks. Such complements number \(2^{2k}\), since after choosing one complement, every other is the graph of one linear map from it to the two-space. This maximum is attained by the two monomials of degree \(n-1\) omitting distinct coordinates: their moment vectors are the distinct omitted coordinate vectors. Thus the exact maximum fraction is
\[
\frac{3\,2^{2k}}{(2^{k+2}-1)(2^{k+1}-1)},
\]
which tends to \(3/8\). For \(m>2\) no uniform derivative is possible at this codimension, simply by cardinality.

## 3. Gowers norms: a strict bound and two exact endpoints

For \(\phi=(-1)^f\), define \(\beta_U=\mathbb E_x(-1)^{D_U f(x)}\). Set
\[
P_{n,k}=\prod_{i=0}^{k-1}(1-2^{i-n}).
\]
The usual Gowers definition, averaging first over the last direction, yields
\[
\|\phi\|_{U^{k+1}}^{2^{k+1}}=1-P_{n,k}+P_{n,k}\mathbb E_{\dim U=k}\beta_U^2.
\]
Indeed the first \(k\) independent random directions have probability \(P_{n,k}\), and their span is a uniform \(k\)-space. A dependent tuple has zero Boolean derivative (the vertices repeat with even multiplicity), hence squared bias one. For the independent case the average over the last direction and base point is the squared bias, by the change of variable from the last direction to the second base point.

It follows for \(2\le k<n\) that the combinatorial lower bound \(1-P_{n,k}\) is attained if and only if \(n=k+1\), by Section 1, with precisely the full-degree functions attaining it. For \(n=k+2\), a quotient of four points gives squared bias \(1/4\) if \(p=1\); if \(p=0\), squared bias is one when \(s\in U\) and zero otherwise. Thus the minimum mean squared bias is \((2^k-1)/(2^{k+2}-1)<1/4\). Exactly the degree-\(n-1\) functions minimize, and
\[
\min_f\|\phi\|_{U^{k+1}}^{2^{k+1}}
 =1-\prod_{i=1}^{k}(1-2^{i-n}).
\]
The minimum for \(n\ge k+3\) remains a separate extremal problem. This is not a statement about computational pseudorandomness of arbitrary circuits.

## 4. Quantum consequence: unattainable fourth-moment equality

Put \(N=2^n\), and consider only real equal-amplitude phase states
\[
|\psi_f\rangle=N^{-1/2}\sum_x(-1)^{f(x)}|x\rangle.
\]
For a Hermitian Pauli operator indexed by \(a,u\in V\), its expectation has absolute value \(|A(a,u)|/N\), where \(A(a,u)=\sum_x(-1)^{f(x)+f(x+a)+u\cdot x}\). For \(a\cdot u=1\) the sum vanishes by pairing \(x\) and \(x+a\). For \(a=0\) only the identity contributes. For any other \(a\), Parseval gives \(\sum_{u\in a^\perp}|A(a,u)/N|^2=1\). Cauchy–Schwarz on these \(N/2\) values gives their fourth-power sum at least \(2/N\), with equality exactly when all the magnitudes are equal. Hence
\[
\sum_{P}|\langle\psi_f|P|\psi_f\rangle|^4\ge 3-2/N.
\]
For \(n\ge3\), equality is equivalent to every \(D_a f\) descending to a bent function, which by the main theorem holds only in dimension three. Thus for every \(n\ge4\), the inequality is strict. With the second stabilizer Rényi entropy convention of [Leone, Oliviero and Hamma](https://doi.org/10.1103/PhysRevLett.128.050402),
\[
M_2(\psi_f)=-\log_2\left(N^{-1}\sum_P|\langle P\rangle|^4\right)
<n-\log_2(3-2/N).
\]
Moreover the Walsh fourth-moment identity applied to each first derivative gives \(N^{-1}\sum_P|\langle P\rangle|^4=\|\phi\|_{U^3}^8\). The exact \(n=4,k=2\) endpoint from Section 3 therefore gives maximum \(M_2=\log_2(32/11)\) among these phase states, attained exactly at degree three. The bound does not concern arbitrary real or complex quantum states, establish computational speedups, or require a hardware experiment.

## 5. A finite defect in every larger dimension

For a Boolean function \(g\) on an even number \(d\ge2\) of variables, let \(C(t)\) be its unnormalized autocorrelation, and \(S=\{t\ne0:C(t)\ne0\}\). If \(S\ne\varnothing\), it cannot be contained in an affine hyperplane not containing zero. Otherwise choose \(z\) with \(z\cdot t=1\) for every \(t\in S\); Walsh inversion gives \(W(v)^2+W(v+z)^2=2^{d+1}\). The only integer square pairs summing to \(2^{d+1}\) for even \(d\) have both squares \(2^d\): repeatedly divide the two integers by two (squares modulo four), reducing to a sum of two squares equal to two. This would make \(g\) bent, a contradiction. Therefore any nonempty \(S\) has at least three elements, since a set of one or two distinct nonzero vectors lies in a hyperplane of the specified type.

Apply this to the descended \(D_a f\) when \(n\ge5\) is odd. Every direction contained in a defective two-plane belongs to at least three such planes; each of those gives two other distinct nonzero directions, also defective. By the main theorem there is a defective plane, so there are at least seven defective directions and at least seven defective planes (count the three incidences per plane). For even \(n\ge4\), every nonzero direction is defective because the quotient has odd dimension and cannot admit a bent function; consequently at least \(\lceil(2^n-1)/3\rceil\) two-planes are defective. These bounds transfer to higher orders by applying them to \(D_T f\) for each \((k-2)\)-space \(T\) and double-counting contained pairs. More precisely for \(q=n-k+2\ge4\),
\[
 B_k(f)\ge \left\lceil b(q)\frac{{n\brack k-2}_2}{{k\brack 2}_2}\right\rceil,\qquad
 b(q)=\begin{cases}\lceil(2^q-1)/3\rceil&q\text{ even},\\7&q\text{ odd}.\end{cases}
\]
These bounds need not be optimal. At codimension two use the stronger exact result of Section 2.

## Credits, checks and open objectives

The original question and previous spectral restrictions are due to [Carlet and Feukoua](https://doi.org/10.3934/amc.2017061); higher-order derivative notation is standard. For Gowers norms and Boolean testing see [Gowers norm in the testing of Boolean functions](https://dspace.mit.edu/entities/publication/0d5d5b24-b809-45ce-9dd8-02eb6d5ec0d6). The Pauli entropy is from Leone, Oliviero and Hamma. A recent [manuscript on Gowers uniformity and stabilizer magic](https://airr.science/papers/ARR-2026-25DQCPAZNR9Z4B58/) also discusses the Boolean four-variable minimum and the Pauli connection; no priority claim is made for those facts. The results here are written deductions; no Lean certificate is claimed. [check-extensions.py](check-extensions.py) verifies the endpoint formulas exhaustively at dimensions 3 and 4, and on 100 deterministic sampled tables per endpoint in dimensions 5 and 6. The proof, not the sample, establishes all dimensions. The next open targets in this framework are the exact minimum \(B_k(f)\) and Gowers moment for codimension at least three, and sharper quantum fourth-moment bounds for Boolean phases.
