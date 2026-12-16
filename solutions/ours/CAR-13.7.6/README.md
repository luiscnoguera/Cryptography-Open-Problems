# CAR-13.7.6: Bent functions affine on every Hamming slice are quadratic

**Answer:** There are no nonquadratic examples, in any dimension. I use the middle slice to split a bent function into two bent functions in two fewer variables. The split preserves the hypothesis on all slices.

**Project proof by Luis Noguera.** This answers [Carlet's §13.7, item 6](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=520). I credit Claude Carlet for the question, the earlier quadratic classification in Proposition 193, and the degree-layer representation in §12.2. I use standard Walsh duality and the classical degree bound for bent functions. I do not claim historical priority.

## 1. The middle slice determines the dual on the even hyperplane

Write \(n=2m\), \(\pi(x)=\sum_i x_i\), \(E=\ker\pi\), \({\bf1}=(1,\ldots,1)\) and \(Q(x)=\sum_{i<j}x_ix_j\). There are no bent functions in odd dimension. Subtract an affine extension of the restriction to the middle slice, so that \(f(x)=0\) whenever \(|x|=m\). This does not change the hypothesis or the degree above one.

For each perfect pairing \(M\) of the \(2m\) coordinates, let \(U_M\) be spanned by the weight-two vectors for its pairs and let \(x_M\) have exactly one 1 per pair. Then \(U_M^\perp=U_M\), and \(x_M+U_M\) is entirely in the middle slice. Define \(f^*\) by \(W_f(a)=2^m(-1)^{f^*(a)}\). Character orthogonality gives
\[
\sum_{a\in U_M}(-1)^{f^*(a)+a\cdot x_M}
=\sum_{x\in x_M+U_M}(-1)^{f(x)}=2^m.
\]
Thus every term on the left is \(+1\). Every \(a\in E\) belongs to some \(U_M\): pair the 1-coordinates together and the 0-coordinates together. For such a pairing \(a\cdot x_M=|a|/2\bmod 2=Q(a)\). Hence \(f^*|_E=Q|_E\).

## 2. Two smaller bent functions with the same slice property

For \(x\) of parity \(p\), Walsh inversion gives
\[
(-1)^{f(x)}+(-1)^{f(x+{\bf1})}
=2^{1-m}\sum_{a\in E}(-1)^{Q(a)+a\cdot x}.
\]
The polar form of \(Q|_E\) is the dot product on \(E\), with radical \(\langle{\bf1}\rangle\). Translating \(a\) by \({\bf1}\) negates the sum if \(p\ne m\bmod 2\), because \(Q({\bf1})=m\bmod 2\). If \(p=m\bmod 2\), the exponent descends to \(E/\langle{\bf1}\rangle\) with nondegenerate polar form. Its sign sum has magnitude \(2^{m-1}\) on the quotient, by squaring the sum and using character orthogonality, hence \(2^m\) on \(E\). Thus
\[
f(x+{\bf1})=f(x)+p+m\pmod2.
\]

Use linear coordinates \(x=(z,p+\pi(z),0)+t{\bf1}\), with \(z\in\mathbb F_2^{n-2}\). Set \(g_p(z)=f(z,p+\pi(z),0)\). Then \(f(x)=g_p(z)+t(p+m)\). Its Walsh transform in the new coordinates at \((u,v,w)\) equals \(2(-1)^{vp}W_{g_p}(u)\) for \(p=w+m\bmod 2\). Consequently each \(g_p\) is bent. On a fixed weight slice of \(z\) the extra coordinate \(p+\pi(z)\) is fixed, so \(g_p\) is affine on each of its slices; endpoints are automatic. This step requires no compatibility assumption between the affine extensions for different weights.

## 3. Induction and elimination of the cubic term

The cases \(n=2,4\) have degree at most two (trivial for \(n=2\), the standard bent-degree bound for \(n=4\)). For \(n\ge6\) use induction on \(n/2\). The two \(g_p\) are quadratic, so their concatenation in the coordinates above has degree at most three. It also follows that both restrictions of \(f\) to the affine parity hyperplanes have degree at most two.

Here is the needed low-degree consequence of the slice hypothesis. Let \(\sigma_j\) be the \(j\)-th elementary symmetric Boolean polynomial. For fixed size \(j\), the ANF coefficient at a support \(S\) of that size is \(c_j+\sum_{i\in S}b_{j,i}\) for suitable constants and bits. Indeed, sum \(f(1_T)\) over \(T\subseteq S\), group by size, and use its affine formula on that size: the number of contributions to each \(i\in S\) is independent of \(i\). Applying this at sizes 2 and 3, and using \(\sigma_3=\pi Q\), gives
\[
f=(c\pi+\ell+d)Q+\pi h+A
\]
with \(c,d\in\mathbb F_2\), \(\ell,h\) linear and \(A\) affine. In detail, the cubic part of \(\ell Q\) has the required summed coefficients on triples; any quadratic terms introduced by it still have the summed-coefficient form and are absorbed by \(dQ+\pi h+A\).

If \(\ell|_E\ne0\), use \(\ell|_E\) as the first coordinate on \(E\). The quadratic \(Q|_{\ker(\ell|_E)}\) has nonzero quadratic part: restricting a bilinear form of rank \(n-2\) to a hyperplane loses at most two in rank, and \(n\ge6\). Thus \((\ell Q)|_E\) has a cubic term, a contradiction. So \(\ell=e\pi\) for some \(e\in\mathbb F_2\). If \(c+e=1\), the coefficient of \(Q\) vanishes on one parity class and the whole restriction there is affine. Its \(g_p\) would then be affine and bent in \(n-2\ge4\) variables, impossible. Therefore \(c=e\), leaving degree at most two.

The proof closes the all-dimension question; the earlier degree-three/four restriction is no longer needed. As an independent low-degree check, exact Walsh transforms were evaluated for all \(4\cdot 2^n\) reduced cubic forms \((c\pi+\ell+d)Q\) at each of \(n=4,6,8,10\), 5,440 cases in all. The omitted \(\pi h+A\) is not part of this check; the proof above handles it. [The exact check is reproducible](check-reduced-cubics.js). No new Lean certification is claimed.
