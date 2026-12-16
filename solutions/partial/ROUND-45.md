# Round 45: Six-variable spectral rigidity via two slices

**Project deductions: Luis Noguera.** Restricted result for CAR-13.6.1 (square vectorial Boolean functions exceeding the usual even-dimensional nonlinearity threshold). No catalog closure or Lean certification. The paper of [Yuan, Zhang and Wu](https://opencryptology.org/2026/1807) is the relevant recent antecedent for six-variable nonlinearity and the scalar fourth-moment bounds; the argument below reconstructs the bounds by a small geometric argument and derives a necessary moment-rank condition for a hypothetical square map. No priority claim.

## Statement

Let \(F:\mathbb F_2^6\to\mathbb F_2^6\). Write \(f_v=v\cdot F\), let \(E=\{v:\operatorname{wt}(f_v)\equiv0\bmod2\}\), and let
\[
 L(v)=\sum_{x\in\mathbb F_2^6}x f_v(x)\quad\text{over }\mathbb F_2.
\]
If the vectorial Walsh peak is at most 14 (equivalently nonlinearity at least 25), then:

1. \(E\) has dimension exactly five, i.e. at least one component has odd weight;
2. \(L|_E\ne0\).

Thus neither an all-even map, nor a map whose even components all have vanishing first support moment, can beat nonlinearity 24 in dimension six. The rank-positive case remains open in this note; the unrestricted existence question in all even dimensions is not answered.

## Scalar estimates

Put \(e(f)=2^{-12}\sum_u W_f(u)^4-64\). For an even-weight six-variable table with Walsh peak at most 12, we prove \(e(f)\le60\). For an odd-weight table with peak at most 14, translate the support sum to zero and complement if necessary so \(W_f\equiv2\bmod8\). Writing \(\mu=(-1)^{f(0)}\) in that normalization, we prove
\[
 e(f)\le \begin{cases}303/4,&\mu=1,\\327/4,&\mu=-1.\end{cases}
\]

The basic congruence is \(W_f(u)\equiv W_f(0)+4u\cdot s_f\bmod8\), where \(s_f=\sum_{x:f(x)=1}x\) in the binary field. This follows by expanding each character modulo four in the support sum. For odd weight translation by \(s_f\) sends the support sum to zero; complementing can then make the constant residue 2. Complementation and translation do not change the fourth moment.

We also use the following integer-coefficient observation for tables on \(n=5,6\) variables. If \(W_g\) has constant residue \(c\bmod8\), then \(R=(W_g-c)/8\bmod2\) is a Boolean quadratic (degree at most two) in the frequency. Indeed the integer multilinear coefficients of \(W_g(u)\) at degree \(j\) are \((-2)^j\) times a sum of signs on a coordinate codimension-\(j\) cube. Terms of degree at least four vanish modulo 16, as do degree-three terms because \(n>3\) and the corresponding sum is even. The coefficients of \(W_g-c\) are divisible by eight by Boolean Möbius inversion on its values. Quadratic weight spectra in five and six variables are respectively \(\{0,8,12,16,20,24,32\}\) and \(\{0,16,24,28,32,36,40,48,64\}\). These follow by putting the alternating polar form into symplectic pairs and separating its radical. In either dimension a nonzero quadratic of minimum weight \(2^{n-2}\) is the indicator of an affine codimension-two flat.

### Even scalar case: exclude the two remaining high-energy slice patterns

If \(s_f=0\), every coefficient is \(0\bmod8\) or every coefficient is \(4\bmod8\). In the first case the peak restriction and Parseval give bentness and energy zero. In the second case there are exactly 24 magnitudes 12 and 40 magnitudes 4, and \(e(f)=60\).

If \(s_f\ne0\), take a coordinate direction along which the support moment is 1, and split the table by that input coordinate. Each five-variable slice has odd weight. Write its Walsh tables as \(A,B\), so \(W_f(u_1,u')=A(u')+(-1)^{u_1}B(u')\). The peak condition is precisely \(|A|+|B|\le12\). Each is \(2\bmod4\), so the only possible magnitudes are 2,6,10. Normalize each slice separately by translation and complement; this does not change the locations of its absolute magnitudes. Its signed values now lie in \(\{2,-6,10\}\). If \(a,b,c\) count magnitudes 10,6,2, Parseval and the inverse value at zero give \(3a+b=28\), \(c=4+2a\), and \(a-5=\pm1\). Consequently the only triples are \((4,16,12)\) and \((6,10,16)\).

Let \(q\) count the frequencies where one slice has magnitude 10, \(p\) those where both have magnitude 6, \(r\) those with magnitudes 6 and 2. Magnitude 10 must be paired with 2. The number \(t\) of full-table coefficients of magnitude 12 is \(p+q\); the number of magnitude 8 is \(q+r\), and of magnitude 4 is \(32-t\). Parseval gives \(2t+q+r=56\), and \(e(f)=3t-6\).

If \(q=12\), then \(t\le22\). If \(q=10\), the two slice counts of magnitude 6 differ by six, so \(r\ge6\), giving \(t\le20\). It remains to rule out \(t=23,24\) when \(q=8\).

Both slices then have \((a,b,c)=(4,16,12)\). For either normalized slice, its mean is \(-1\). Flipping at zero adds 2 to the Walsh table. The resulting table \(W_g\) is \(4,-4,12\) on the respective magnitude-2, magnitude-6, magnitude-10 positions. Let \(B_i,T_i\) be its magnitude-6 and magnitude-10 positions in the original slice, and \(R_i=B_i\cup T_i\). The indicator of \(R_i\) is \((W_g-4)/8\bmod2\), hence quadratic of weight 20 on five variables. Since all 10 positions must be paired with 2, \(R_1\cap R_2=B_1\cap B_2\), of size \(p=t-8\). Their quadratic symmetric difference has weight \(56-2t\), which cannot be 10. This excludes \(t=23\).

For \(t=24\), \(B_1=B_2\), and \(S=R_1\triangle R_2=T_1\cup T_2\) is an affine three-flat (weight eight). For each \(i\), the quadratic indicator of \(R_i\) has polar rank four (weight 20), with radical spanned by a nonzero vector \(h_i\). Its derivative along \(h_i\) is zero, since a constant-one derivative would make it balanced. It follows that \(\sum_{u\in R_i}(-1)^{u\cdot x}=0\) whenever \(h_i\cdot x=1\).

The repaired Walsh table is \(4-8\mathbf1_{R_i}+16\mathbf1_{T_i}\). Invert at such an \(x\) to obtain \(\sum_{u\in T_i}(-1)^{u\cdot x}=\pm2\). As \(|T_i|=4\), this forces \(x\cdot\sum_{u\in T_i}u=1\) on the whole hyperplane \(h_i\cdot x=1\). Thus the binary sum of \(T_i\) equals \(h_i\). Since \(T_1,T_2\) partition the affine three-flat \(S\), whose binary sum is zero, \(h_1=h_2=h\ne0\). Both \(R_i\), and therefore \(S\) and \(T_i=R_i\cap S\), are invariant under translation by \(h\). A four-point invariant set consists of two \(h\)-pairs and has binary sum zero, a contradiction. This rules out the last pattern, proving the even scalar bound.

### Odd scalar case: the repaired quadratic residue

Normalize as above. The possible signed values are \(-14,-6,2,10\), with counts \(a,b,c,d\). Parseval, inversion at zero and total count give
\[
(b,c,d)=\begin{cases}
(36-3a,3a,28-a),&\mu=1,\\
(48-3a,3a-8,24-a),&\mu=-1.
\end{cases}
\]
The energy is \(63/4+6a\) or \(39/4+6a\), respectively.

Flip at zero, giving \(W_g=W_f-2\mu\). For \(\mu=1\), its values are \(-16,-8,0,8\) and \(R=W_g/8\bmod2\) has weight \(64-4a\). Quadratic weights and nonnegative counts leave \(a\le10\) or \(a=12\). In the exceptional case \(W_g=8\mathbf1_R-16\mathbf1_T\) where \(R\) is an affine four-flat and \(|T|=12\). Outside the two-dimensional orthogonal complement of the direction of \(R\) (60 frequencies in the inverse transform), inversion forces \(|\widehat{\mathbf1_T}|=4\). Its zero-frequency value is 12. This contradicts Parseval, since \(60\cdot16+12^2>64\cdot12\).

For \(\mu=-1\), the repaired values are \(-12,-4,4,12\). Now \(R=(W_g-4)/8\bmod2\) has weight \(72-4a\), leaving \(a\le12\) or \(a=14\). In the exception \(W_g=4+8\mathbf1_R-16\mathbf1_T\), with \(R\) again an affine four-flat and \(|T|=20\) (the negative positions). Invert outside its direction's orthogonal complement as before: \(60\cdot16+20^2>64\cdot20\), again contradicting Parseval. The two energy bounds follow. No scalar truth-table classification is required for these deductions.

## Nested codes and moment rank

For a square six-input map with peak at most 14, let \(C\) be the binary code generated by its six components and \(\mathrm{RM}(1,6)\). Every nonzero component is non-affine by the peak condition, so the dimension is 13. For a mask subspace \(H\) of dimension \(m\), write \(C_H\) for the corresponding subcode generated together with the affine functions; its dimension is \(m+7\). The fourth dual weight multiplicity satisfies
\[
 B_4(C_H^\perp)=\frac{1}{12}\frac{32}{2^m}
 \left(4032+\sum_{v\in H\setminus\{0\}}e(f_v)-126\cdot2^m\right).
\]
This follows directly from the MacWilliams identity and
\(24K_4(w)=z^4-376z^2+3\cdot64\cdot62\), \(z=64-2w\), summing over all affine additions and using Parseval. In particular \(e(f_0)=4032\).

If all components have even weight, their Walsh magnitudes are multiples of four, so their peak is at most 12. Then the formula for \(H=\mathbb F_2^6\) would give \(B_4(C^\perp)\le(63\cdot60-4032)/24<0\), impossible. Hence \(E\) is a hyperplane. Define \(q_E=B_4(C_E^\perp)\), \(q_C=B_4(C^\perp)\). They are nonnegative integers and
\[
 q_E=\frac{\sum_{v\in E\setminus0}e(f_v)}{12},
 \qquad q_E-2q_C=\frac{4032-\sum_{v\notin E}e(f_v)}{12}.
\]

Suppose \(L|_E=0\). All odd masks have a common support moment by linearity. Translate the vectorial table by that point and flip its value at zero by the output vector \(\sum_x F(x)\) in the binary field, obtaining \(G\). Every component of \(G\) has even weight and moment zero: translation cancels the odd moments, and the flip changes exactly the odd components' parity, without changing moments. The even components are not edited (translation does not change their Walsh magnitude).

Define \(Q(v)=\operatorname{wt}(v\cdot G)/2\bmod2\). It is a Boolean quadratic in the output mask, since for even weight \(w\), \(w/2\equiv\binom w2\bmod2\), and this binomial coefficient is a sum of pairwise products of component evaluations. Also \(Q(0)=0\). For \(v\in E\setminus0\), the zero-moment scalar case gives energy exactly \(60Q(v)\). A quadratic on five bits with value zero at zero has weight at most 24, hence \(q_E\le120\).

On the odd coset, the scalar normalization after the common translation needs only a possible complement. Complementing the repaired even-weight component leaves \(Q(v)\) unchanged. The repaired residue is zero modulo eight when \(\mu=1\), and four when \(\mu=-1\); these are precisely \(Q(v)=0,1\). If \(M\) is the number of odd masks with \(Q(v)=1\), the odd scalar estimate gives
\[
 q_E-2q_C\ge \frac{4032-(303/4)(32-M)-(327/4)M}{12}=134-M/2.
\]
If \(Q\) on the odd coset is not identically one, its quadratic weight is at most 24, so the right side is at least 122, larger than \(q_E\). If it is identically one, its quadratic polar form restricted to the direction \(E\) vanishes. Then \(Q|_E\) is linear and has weight at most 16. Thus \(q_E\le80\), whereas the right side is 118. Both cases contradict \(q_C\ge0\). This proves the claimed necessary rank condition.

## Reproduction and scope

[check.py](round-45/check.py) was executed successfully. It independently enumerates all 65,536 five-variable and 4,194,304 six-variable quadratic Boolean tables for the weight spectra, tests the integer count cases, checks the fourth Krawtchouk identity at every possible weight, and checks the local translation-pair obstruction on a three-flat. It does not enumerate all six-variable scalar or vectorial tables; the unrestricted scalar bounds above are written proofs.

The next six-variable step must address positive rank of the moment map on the even-mask hyperplane, rather than rechecking zero-moment cases. Other pending directions examined this round (symmetric 3-resiliency, CAPN invariance, Kerdock-like codes and general immunity/resiliency sharpness) were not resolved. No numbered problem is moved to solved.
