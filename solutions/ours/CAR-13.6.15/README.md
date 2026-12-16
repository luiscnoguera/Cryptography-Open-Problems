# CAR-13.6.15: A Gold cube has no EA-inequivalent differential mate

**Author: Luis Noguera.**

The proposed construction for an arbitrary APN input cannot exist. For every \(n\ge5\), take \(Q(x)=x^3\) on \(K=\mathbb F_{2^n}\). Every map \(G\) with \(\gamma_G=\gamma_Q\) differs from \(Q\) by an affine map. This is not a small-dimension exception. It answers the arbitrary-input construction request in [Carlet §13.6, item 15](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=519) negatively. It does not assert that other APN maps never have EA-inequivalent differential mates.

## 1. Reduce equal derivative images to a polynomial identity

For every \(a\ne0\), the image of \(Q(x+a)+Q(x)\) is
\[
\{b:\operatorname{Tr}(a^{-3}b)=\operatorname{Tr}(1)\}.
\]
Indeed \(x=ay\) changes the derivative to \(a^3(1+y+y^2)\), and \(y\mapsto y+y^2\) has kernel \(\{0,1\}\) and image the trace-zero hyperplane. In particular \(Q\) is APN. Put \(H=G+Q\). Equality of the derivative images implies
\[
\operatorname{Tr}\!\left(a^{-3}\big(H(ay+a)+H(ay)\big)\right)=0
\quad(a\in K^\times,\ y\in K).
\]
Let \(M=2^n-1\). Write \(H(X)=\sum_{d=0}^{M} c_d X^d\) in its unique reduced representation. The constant term drops out. For \(d>0\), write \(P_d(Y)=(Y+1)^d+Y^d\). Expand the absolute trace and reduce each exponent of \(a\) modulo \(M\). For each \(e\in\{0,\ldots,M-1\}\), the coefficient of \(a^e\) must vanish identically in \(y\), since the \(M\) exponent functions in \(a\) are independent on \(K^\times\). Explicitly the coefficient is
\[
\sum_{j=0}^{n-1} c_{d_j}^{\,2^j} P_{s_j}(Y),\qquad
d_j\equiv 3+2^{-j}e\pmod M,\qquad
s_j\equiv e+3\cdot2^j\pmod M,
\]
where positive exponent representatives lie in \(\{1,\ldots,M\}\), also for residue zero. This convention preserves evaluation at zero in the identity \(P_{d_j}^{2^j}=P_{s_j}\) as functions. Each \(P_{s_j}\) has degree less than \(M\), so the coefficient identity holds as a polynomial.

## 2. Only adjacent rotations can share a maximal face

For any fixed \(e\), let \(S_j\subseteq\mathbb Z/n\mathbb Z\) be the binary support of \(s_j\). The \(S_j\) are distinct: the binary cyclic rotations of the word for \(3\), a run of two ones, are distinct when \(n\ge5\). The polynomial \(P_{s_j}\) has one monomial for every proper subset of \(S_j\), with coefficient \(1\), by expanding \(\prod_{i\in S_j}(Y^{2^i}+1)\) and cancelling its top monomial.

Suppose distinct \(S_j,S_k\) have equal size and share all but one position. Then, for distinct bit positions \(u,v\),
\[
s_k-s_j\equiv 2^u-2^v\equiv3(2^k-2^j)\pmod M.
\]
The nonzero residues \(2^u-2^v\) are precisely binary words with a single nonempty proper cyclic run of ones, starting at \(v\) and ending just before \(u\). The run uniquely determines \(u,v\). Multiplication by \(2\) rotates the word, so put \(j=0\) and \(d=k-j\bmod n\). For \(d=2\), \(3(2^d-1)=9\) has two separate cyclic runs because \(n\ge5\). For \(3\le d\le n-2\), the representative has ones at \(d+1\), at \(2,\ldots,d-1\), and at \(0\); the middle run is separated from the others by zeros at \(d\) and \(1\). It follows that the sharing can occur only at \(k=j\pm1\). In particular if \(k=j+1\), the position removed from \(S_j\) is \(j\) and the one added is \(j+2\), since \(3\cdot2^j=2^{j+2}-2^j\) modulo \(M\).

## 3. Cancel faces to recover \(H\)

Fix an identity with at least one term present before summation, and let \(r\) be the largest \(|S_j|\) among its terms with nonzero coefficients. Every \((r-1)\)-face of a maximal support must appear in another maximal support, otherwise its monomial occurs just once. Smaller supports cannot contribute a proper subset of size \(r-1\). Two distinct size-\(r\) supports can share at most one such face. Since any \(S_j\) has at most two possible neighbours, \(r\le2\).

If \(r=2\) and one pair is present, it must share its two singleton faces with its two neighbours, so both neighbours are also present and have size two. Continuing around the cycle gives all \(n\) pairs. From the previous step \(S_j\) contains \(j\) (removed on the forward step), and \(j+1\) (added on the preceding step). Thus \(S_j=\{j,j+1\}\) and \(e=0\). In this identity \(d_j=3\) for every \(j\); cancellation at each singleton gives \(c_3^{2^j}=c_3^{2^{j-1}}\), hence \(c_3\in\mathbb F_2\).

Multiplication of a positive reduced exponent by \(2^j\) modulo \(M\) preserves its binary weight, including the all-ones exponent \(M\). Every coefficient of \(H\) occurs in the identity indexed by \(e=d-3\bmod M\), at \(j=0\). The preceding argument therefore implies \(H=L+\epsilon Q\), where \(L\) is affine over \(\mathbb F_2\) and \(\epsilon\in\{0,1\}\). If \(\epsilon=1\), \(G=L\) is affine, whose derivative image is a singleton rather than a hyperplane of size \(2^{n-1}\). Thus \(\epsilon=0\). Adding an affine map preserves EA equivalence, giving the required obstruction in every \(n\ge5\).

## Credit and verification

I credit Claude Carlet for the question and Anastasiya Gorodilova for her [differential equivalence framework and the Gold affine-stabilizer analysis](https://eprint.iacr.org/2017/907). The proof above rules out nonlinear differential mates for the cube by cancelling maximal binary-support faces. It is a proof in every stated dimension, not an extrapolation of the earlier finite rank tests. The [small independent check](verify-adjacency.js) reproduces the binary-run lemma on 4,580 ordered pairs in dimensions 5–24. No Lean certificate or priority claim is made.
