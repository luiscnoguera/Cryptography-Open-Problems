# CAR-13.3.18: No second-order bent Boolean function in more than three variables

**Project proof: Luis Noguera.** Complete negative answer to [Carlet, §13.3, item 18](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517): a Boolean function in more than three variables cannot have balanced second derivatives in every pair of linearly independent directions.

## Theorem

Let \(V=\mathbb F_2^n\), \(n\ge3\). If \(D_aD_bf\) is balanced for all independent \(a,b\in V\), then \(n=3\). Conversely, \(f(x)=x_1x_2x_3\) has the property in dimension three.

### 1. Exact divisibility of Walsh coefficients

Put \(s(x)=(-1)^{f(x)}\), \(W(v)=\sum_x s(x)(-1)^{v\cdot x}\), and
\[
 A(a,u)=\sum_x s(x)s(x+a)(-1)^{u\cdot x}.
\]
For \(a\ne0\), \(D_af\) descends to \(V/\langle a\rangle\), and all its nonzero derivatives are balanced by hypothesis. Thus the descended function is bent: by the autocorrelation identity its squared Walsh coefficients are all \(2^{n-1}\). Since its Walsh coefficients are integers, \(n\) is odd. Put \(M=2^{(n+1)/2}\). Lifting the quotient Walsh transform gives
\[
 A(a,u)=\begin{cases}
 M\epsilon_{a,u},&a\cdot u=0,\\
 0,&a\cdot u=1,
 \end{cases}
 \qquad(a\ne0),
\]
with \(\epsilon_{a,u}\in\{-1,1\}\) in the first case. Also \(A(0,u)=2^n\mathbf1_{u=0}\).

Expanding the following sum and substituting \(y=x+a\) gives
\[
 \sum_a A(a,u)(-1)^{v\cdot a}=W(v)W(v+u).
\]
In particular,
\[
 W(v)^2=2^n+M\sum_{a\ne0}\epsilon_{a,0}(-1)^{v\cdot a}.
\]
The sum on the right after division by \(M\) is odd (there are \(2^n-1\) signs and \(2^n/M\) is even). Hence every \(W(v)^2\) has exact 2-adic valuation \((n+1)/2\). A nonzero integer square has even valuation, so \(n=4k-1\) with \(k\ge1\), and \(w(v)=W(v)/2^k\) is an odd integer for every \(v\).

### 2. The mixed products force a global sign normalization

For nonzero \(u\), division by \(M=2^{2k}\) gives
\[
 w(v)w(v+u)=
 \sum_{a\in u^\perp\setminus\{0\}}\epsilon_{a,u}(-1)^{v\cdot a}.
\]
Changing \(v\) to \(v+t\) changes the right-hand side by minus twice a signed sum indexed by the \(a\in u^\perp\) with \(t\cdot a=1\). This index set is empty or has \(2^{n-2}\) elements, an even number. Therefore the product is constant modulo four as \(v\) varies.

Let \(r(v)\in\{-1,1\}\) be the unique sign congruent to \(w(v)\pmod4\). The preceding congruence implies
\[
 r(v)r(v+u)=r(0)r(u)
\]
for every \(u\ne0\), and the identity also holds for \(u=0\). Consequently \(r(v)/r(0)\) is a character of the additive group \(V\). There exists \(b\in V\) with \(r(v)=r(0)(-1)^{b\cdot v}\). Multiplying \(W\) by this character and overall sign amounts to translating the input and possibly complementing the Boolean function. Both operations preserve the hypothesis. Replacing \(f\) by that normalized function, we may assume
\[
 w(v)\equiv1\pmod4\quad\text{for every }v.
\]
Its squared spectrum is unchanged.

### 3. Integer coefficient induction

Use the unique integer multilinear representation on the binary cube,
\[
 w(v)=\sum_{I\subseteq[n]}c_I\prod_{i\in I}v_i.
\]
By subset Möbius inversion and the normalization, \(c_\varnothing\) is odd and every nonempty \(c_I\) is divisible by four. Write \(d_I\) for the coefficient of the same monomial in the multilinear representation of \(w^2\).

From the squared spectrum identity and \((-1)^{v_i}=1-2v_i\), for nonempty \(I\) we have
\[
 d_I=(-2)^{|I|}\sum_{a:\,a_i=1\ (i\in I)}\epsilon_{a,0}.
\]
For proper nonempty \(I\), the signed sum has an even number \(2^{n-|I|}\) of terms, so \(2^{|I|+1}\mid d_I\). For \(I=[n]\) there is exactly one term, so \(d_{[n]}=\pm2^n\).

On the other hand, multiplying the multilinear polynomial by itself, reducing \(v_i^2=v_i\), and grouping the ordered pairs of subsets by their union yields
\[
 d_I=c_I\left(2\sum_{J\subsetneq I}c_J+c_I\right)
 +2\sum_{\substack{\{J,K\}:\ J,K\subsetneq I\\J\cup K=I}}c_Jc_K .
\]
The second sum is over unordered pairs of distinct proper subsets. Both subsets are nonempty because their union is \(I\). The bracket in the first term has exact valuation one: the proper-subset sum is odd, and \(c_I\) is divisible by four.

Induct on \(|I|\) for proper nonempty \(I\). If each proper nonempty \(J\subsetneq I\) has \(2^{|J|}\mid c_J\), every summand in the second term is divisible by \(2^{1+|J|+|K|}\), hence by \(2^{1+|I|}\). For a singleton that sum is empty. The divisibility of \(d_I\) then forces \(2^{|I|}\mid c_I\). This proves the claim for all proper subsets.

Apply the same product identity at \(I=[n]\). The second term is divisible by \(2^{n+1}\), whereas \(d_{[n]}=\pm2^n\). The first bracket still has valuation one. It follows that
\[
 \nu_2(c_{[n]})=n-1.
\]

### 4. Inverse Walsh transform gives the contradiction

Let \(\mathbf1=(1,\ldots,1)\). Möbius inversion and Walsh inversion for the normalized Boolean function give
\[
 c_{[n]}=(-1)^n\sum_v w(v)(-1)^{v\cdot\mathbf1}
 =(-1)^{n+f(\mathbf1)}2^{n-k}.
\]
Thus its valuation is also \(n-k\). Equating the two exact valuations gives \(k=1\), and therefore \(n=3\). This excludes every dimension above three, not merely a bounded degree class.

In dimension three the indicator of one point, for instance \(x_1x_2x_3\), works: for each independent pair the second derivative is the indicator of the unique coset of their two-dimensional span containing the point, hence has weight four.

## Attribution and verification

I credit Claude Carlet and Serge Feukoua, [Three basic questions on Boolean functions](https://doi.org/10.3934/amc.2017061), for the prior second-order bent problem, derivative restrictions, and spectral antecedents. The quotient-bent reduction and Walsh-square restrictions also appear in the project's [previous partial work](../../partial/CAR-13.3.18/README.md). The proof here adds the mixed-product modulo-four character normalization and the top integer-coefficient valuation contradiction. This is a complete written proof, not a priority claim.

The companion [exact checker](check.py) exhausts all 256 three-variable Boolean tables, confirms the 128 satisfying tables, and checks the normalization and coefficient identities on them. That finite check illustrates the boundary; it is not used for the dimension bound.

The [Lean 4 formalization](../../../CryptoOpenProblems/SecondOrderBent.lean) proves `no_second_order_bent_above_three` for arbitrary dimensions and verifies the cubic witness in `second_order_bent_three`. The general proof checks the [Walsh identities and normalization](../../../CryptoOpenProblems/SecondOrderBentWalsh.lean), the [coefficient identities](../../../CryptoOpenProblems/SecondOrderBentCoefficients.lean), and the [2-adic valuation argument](../../../CryptoOpenProblems/SecondOrderBentCore.lean). It does not assume the spectral reduction or use truth-table enumeration to exclude higher dimensions. Run `lake build` from the repository root; the build prints the axioms of both public theorems.

## Further consequences

[Higher-order rigidity, exact Gowers endpoints, and quantum phase-state bounds](EXTENSIONS.md). These are supplementary results and do not increment the numbered catalog.
