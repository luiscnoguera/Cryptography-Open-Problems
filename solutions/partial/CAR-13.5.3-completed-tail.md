# CAR-13.5.3: A smaller leading term for the hyper-nonlinearity deficit

**Author: Luis Noguera.** For \(q=2^n\) and every primitive \(\alpha\in\mathbb F_q\), let \(f\) be the indicator of \(\{\alpha,\ldots,\alpha^{q/2}\}\). I prove the uniform asymptotic bound
\[
 \operatorname{HNL}(f)\ \ge\ q/2-\frac{\sqrt q}{2\pi}\log q-O(\sqrt q).
\]
All logarithms are natural. The leading coefficient in the deficit bound is half that of the earlier absolute-value estimate cited in [Round 15](ROUND-15.md). The proof does not assert that the remaining logarithm is necessary, nor establish closeness to the numerical values through dimension 26 asked about in [Carlet's item 13.5.3](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=518). I leave the item pending on that interpretation.

## Fourier formula and the second completion

Put \(M=q-1\), \(L=q/2=(M+1)/2\), \(\zeta=e^{2\pi i/M}\), and let \(\psi(x)=(-1)^{\operatorname{Tr}(x)}\). Define
\[
 G_j=\sum_{x\ne0}\psi(x)\chi(x)^j,\qquad \chi(\alpha)=\zeta,\qquad
 K_j=\sum_{r=1}^L\zeta^{-jr}.
\]
For \(\beta\ne0\), the interval sum \(S_\beta=\sum_{r=1}^L\psi(\beta\alpha^r)\) equals
\[
 S_\beta=M^{-1}\sum_{j\bmod M}K_jG_j\chi(\beta)^{-j}.
\]
One has \(G_0=-1\) and \(|G_j|=\sqrt q\) for \(j\ne0\), by the ordinary Gauss-sum identity. The key extra input is the exact Fourier transform of the entire Gauss-sum sequence, not a bound on individual phases:
\[
 \sum_{j\bmod M}G_j\zeta^{jt}=M\psi(\alpha^{-t}).
\]
This follows directly by expanding \(G_j\) and applying root-of-unity orthogonality. Thus for any complex coefficient sequence \(h\), using \(\widehat h(t)=M^{-1}\sum_j h_j\zeta^{-jt}\), one has
\[
 \left|\sum_j G_j h_j\zeta^{ju}\right|
 \le M\sum_t|\widehat h(t)|
 \qquad (u\in\mathbb Z).
\]
The bound applies uniformly to every multiplicative phase \(\chi(\beta)^{-j}\).

## The low modes

Use a smooth even cutoff \(\eta\) on the real line, equal to one on \([-1,1]\), zero off \([-2,2]\), with \(0\le\eta\le1\). Put \(X=\sqrt q\) and \(\rho(t)=(M/\pi)|\sin(\pi t/M)|\), which is comparable to distance to the closest multiple of \(M\). Split the \(j\ne0\) sum at the factor \(\eta(\rho(j)/X)\). Its support lies within a constant times \(X\) of zero modulo \(M\). For low frequencies \(j>0\), the exact formula gives
\[
 |K_j|/M=
 \begin{cases}
 [2M\sin(\pi j/(2M))]^{-1},&j\ \text{odd},\\
 [2M\cos(\pi j/(2M))]^{-1},&j\ \text{even}.
 \end{cases}
\]
Indeed \(L=(M+1)/2\), and the two cases follow from \(|K_j|=|\sin(\pi jL/M)/\sin(\pi j/M)|\). The negative frequencies have the same magnitudes. Summing \(1/(\pi j)+O(j/M^2)\) over the positive odd indices and \(O(1/M)\) over the even indices, then doubling, shows that the low contribution is at most
\[
 \sqrt q\bigl(\pi^{-1}\log X+O(1)\bigr).
\]

## The completed tail costs only \(O(\sqrt q)\)

For \(j\ne0\), use
\[
 K_j/M=\frac{\zeta^{-j}-\zeta^{-(L+1)j}}{M(1-\zeta^{-j})}.
\]
The smooth tail coefficient after removing these two phases is
\[
 h_j=\frac{1-\eta(\rho(j)/X)}{M(1-\zeta^{-j})},\qquad h_0=0.
\]
I show that \(\sum_t|\widehat h(t)|=O(1/X)\). Telescope the numerator into dyadic shells \(\eta(\rho(j)/(2R))-\eta(\rho(j)/R)\) for \(R=X,2X,\ldots\), stopping once the cutoff is identically one. For the shell \(h_R\), the support has size \(O(R)\). On its support the periodic smooth function defining it has size \(O(R^{-1})\) and second derivative \(O(R^{-3})\). These bounds follow by differentiating the cutoff and the denominator: \(\rho\asymp R\), \(|\rho'|\le1\), \(|\rho''|\ll M^{-1}\) away from the removable zero neighborhood, and \(|1-e^{-2\pi i t/M}|\asymp R/M\). The cutoff is constant near the zero neighborhood, so the absolute value in \(\rho\) causes no differentiation issue there. The comparable bounds hold for the support of the second differences after enlarging the shell by two positions.

Thus \(\sum_j|h_R(j)|=O(1)\) and \(\sum_j|\Delta^2 h_R(j)|=O(R^{-2})\). Periodic summation by parts twice gives
\[
 |\widehat h_R(t)|\ll
 \min\left(M^{-1},\frac{M}{R^2\,|t|_M^2}\right)\quad(t\ne0),
 \qquad |\widehat h_R(0)|\ll M^{-1},
\]
where \(|t|_M\) is distance to the nearest multiple of \(M\). Splitting the sum at \(|t|_M=M/R\) gives \(O(R^{-1})\) per shell. The geometric sum is \(O(X^{-1})\), as claimed. Completing each of the two phase-shifted tail sums now bounds the original tail by \(O(M/X)=O(\sqrt q)\).

The \(j=0\) term is bounded by one. Combining low and tail, \(\sup_{\beta\ne0}|S_\beta|\le\sqrt q\log q/(2\pi)+O(\sqrt q)\). At nonzero masks the Walsh coefficient of \(f\) is \(-2S_\beta\), and the zero mask gives zero by balance. Finally, composing \(f\) with any power permutation of the field just replaces \(\alpha\) by another primitive element (use the inverse exponent to describe the preimage support). The entire proof is uniform in that element, yielding the hyper-nonlinearity bound.

## Attribution and scope

I credit the half-interval family to Carlet and Feng, the direct trigonometric bound to [Wang and Stănică](https://faculty.nps.edu/pstanica/research/2018DCC_Wang-St%C4%83nic%C4%832018_ATrigonometricSumSharpEstimate.pdf), and the Gauss phase approach to [Rodier](https://boolean.w.uib.no/files/2020/09/rodier.pdf). The argument here keeps the absolute-value estimate only on the low modes and Fourier-completes the smoothed tail. This is an analytic proof, without simulations or Lean certification; no priority claim is made.
