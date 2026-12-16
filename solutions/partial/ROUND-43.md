# Round 43: Arbitrary linear perturbations through the relative norm

**Project proof and finite certificate: Luis Noguera.** Partial result for CAR-13.6.6, not an unrestricted solution. No catalog-count change. This goes beyond Round 40's one-extra-monomial exclusion: it excludes arbitrary linear combinations of all six distinct norm Frobenius monomials simultaneously, with unrestricted coefficients.

## Statement

Use the 12-input parent family of [Round 40](ROUND-40.md), credited to [Budaghyan, Carlet and Leander](https://eprint.iacr.org/2006/428). Put \(K=\mathbb F_{4096}\), \(L=\mathbb F_{64}\), \(q=8\), and let \(P(x)=x^{r+1}+w x^{p+h}\), where \(r=2^s\), \(s\in\{1,5,7,11\}\), \(j=3s\bmod4\), \(p=2^{3j}\), \(h=2^{(3(4-j)+s)\bmod12}\), with the admissible parent coefficients as in Round 40. Write \(N(x)=x^{65}\in L\).

For **every** binary-linear map \(H:L\to K\), the quadratic map \(P+H\circ N\) is APN if and only if \(H=0\). Thus in dimension 12 no nonzero perturbation formed from any subset of the six norm exponents \(65\cdot2^i\), \(0\le i<6\), works. This includes genuine two-term additions to the parent, unlike the earlier trinomial screen.

## Reduction to a finite incidence certificate

Let \(B_F(a,b)=F(a+b)+F(a)+F(b)\) for these quadratic maps with zero constant. A quadratic map is APN precisely when \(B_F(a,b)\ne0\) for all independent binary pairs \(a,b\). For \(a\ne0\) write \(b=at\), \(t\notin\{0,1\}\). Then
\[
 B_P(a,at)=a^{r+1}(t+t^r)+w a^{p+h}(t^p+t^h),
 \qquad B_N(a,at)=a^{65}(t+t^{64}).
\]
The second value is in \(L\), because the norm takes values in \(L\). Linearity gives \(B_{P+H\circ N}=B_P+H(B_N)\).

The finite certificate verifies the following stronger assertion for each parent: for every \(z\in L^\times\), the set of \(B_P(a,at)\) with \(B_N(a,at)=z\) contains **all** \(K^\times\). Hence if \(H\ne0\), take a \(z\) with \(H(z)\ne0\). Some independent pair has \(B_N=z\) and \(B_P=H(z)\), making the modified polar form vanish in characteristic two. Conversely \(H=0\) is the APN parent.

## Coverage and reproduction

Use \(K=\mathbb F_2[X]/(X^{12}+X^6+X^4+X+1)\). The checker first verifies that successive powers of the residue \(\alpha=X\) exhaust all 4095 nonzero labels before returning to 1, certifying the field representation. The parent exponent difference has gcd 105 with 4095 for all four values of \(s\). Scaling the input by \(u\in K^\times\) and the output by \(u^{-(r+1)}\) changes \(w\) by \(u^{p+h-r-1}\). The norm perturbation remains of the same form, with linear map \(z\mapsto u^{-(r+1)}H(u^{65}z)\). This is nonzero exactly when \(H\) is nonzero. Therefore it suffices to test \(w=\alpha^e\) for the eight residues \(e=7,14,28,49,56,77,91,98\); these include all admissible exponents modulo 105. We intentionally do not need the additional Frobenius reduction from Round 40.

For each of 32 representatives, the checker marks a \(63\)-by-\(4096\) Boolean incidence table indexed by norm-polar and parent-polar values. It loops over powers of \(\alpha\) for \(a\) and all 4032 values of \(t\) outside \(L\); it stops only once all \(63\cdot4095\) required nonzero entries have been seen. Omitting \(t\in L\) is valid since those have \(B_N=0\). Every marked entry is an explicit independent-pair witness. All 32 tables reached full coverage (the last required entry appeared by the first 2310 choices of \(a\), inclusive). No random samples or floating point arithmetic are used.

Run [check-norm.py](round-43/check-norm.py) with Python 3 and NumPy. The field tables, XORs and exponent residues use integer arithmetic only.

## Exact remaining obligation

A genuine sparse extension using exponents outside the relative-norm orbit, or a construction in other dimensions, is not decided by this result. The finite coverage certificate gives no uniform theorem for larger \(k\). The separate four-term witnesses in Round 37 still need either a uniform APN proof or the appropriate equivalence separation. Do not re-enumerate single norm coefficients or their pairs in dimension 12: the entire six-coefficient linear space is excluded here. The general linear-map reduction is written proof; the coverage claim is a finite exhaustive witness certificate, not a Lean result. No claim of priority or complete catalog answer.
