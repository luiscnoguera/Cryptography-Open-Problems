# Round 23: Ten questions, with proofs and rotation checkpoints

**Author: Luis Noguera.** I attempted ten distinct questions from [Carlet, Chapter 13](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=515). No complete solution is claimed in this round. The arguments below are mathematical, not conclusions inferred from a search. The catalog and counters are unchanged.

| Question | Result or precise blocker |
|---|---|
| 13.2.1 | Attainable essential arities at a real-degree cap have no gaps. The extremal junta sizes remain unknown in general. |
| 13.3.9 | Counting selected partial-spread families, or choices within full spreads, does not count distinct functions or determine the prevalence of full-spread realizations. |
| 13.3.10 | Every degree at least two occurs across dimensions; in each odd half-dimension at least three, degree two is impossible. This does not determine the degree spectrum at a fixed dimension. |
| 13.3.17 | Pure Dillon exponents lead to the known partial-spread constructions. With mixed exponents, checking hyper-bentness would still leave the exact EA-inequivalence requirement. |
| 13.3.19 | At most \((s-2)/2\) linear modifications of any nonaffine base with \(s\) least-valuation Walsh frequencies can produce a bent norm lift. Existence of such a base is not decided. |
| 13.4.3 | The prime case \(n=p+3\) gives four boundary equalities on the parity changes; it leaves the interior changes uncontrolled. |
| 13.4.4 | Proved the minimum weight at width \(t+3\), and monotonicity from \(t+3\) to \(t+4\) for every \(t\ge4\). The unrestricted question remains. |
| 13.6.6 | Derived the forbidden-coefficient set for a relative-norm trinomial extension. No coefficient is shown to survive in a nontrivial family. |
| 13.6.12 | Reduced the search for a non-CAPN odd APN graph to failure of a constant intersection count on a graphing complement. No failing example constructed. |
| 13.6.13 | The same count characterizes both inverse and general CCZ transfers. Its invariance across graphing complements is not proved. |

## Numerical degree: no holes among the essential arities

At a fixed real-degree cap, an \(n\)-essential-variable Boolean function can be reduced to exactly \(n-1\) essential variables, without raising degree, for every \(n\ge2\). Apply the [Boolean arity-gap classification of Couceiro, Lehtonen and Waldhauser](https://arxiv.org/abs/1105.3464). In gap one, identifying two variables does what is required. The gap-two forms, up to permutation and inessential variables, are parity plus a constant, \(x_1x_2+x_1+c\), and the two triangle quadratics \(\sigma_2+c\) and \(\sigma_2+x_1+x_2+c\), with notation for these forms over \(\mathbb F_2\). Fix one parity coordinate, set \(x_1=1\) in the two-variable exception, or set \(x_3=0\) in the two triangle exceptions. The specialized functions retain exactly one fewer essential coordinate. Substitution or identification does not raise real degree, since it acts on a real multilinear representation and reduction of powers on the Boolean cube can only lower degree. Therefore if \(J(d)\) is the maximum essential arity of a Boolean function of real degree at most \(d\), the least real degree for \(n\) essential variables is the least \(d\) with \(J(d)\ge n\). This is a structural bridge, complementary to the existing coefficient evaluation in [13.2.1](CAR-13.2.1/README.md); it does not give the unknown extremal junta sizes.

## Minimum CI weight at nearby widths

Let \(f\) be the indicator of a strength-\(t\) simple binary orthogonal array, or equivalently a \(t\)-correlation-immune Boolean function. Let \(\rho\in(0,1)\) be its density. On the cube, \(q=\chi_{[n]}(f-\rho)\) has Fourier degree at most \(d=n-t-1\). Since \(f^2=f\),
\[
q^2=\rho(1-\rho)+(1-2\rho)\chi_{[n]}q.
\]
The left side has Fourier degree at most \(2d\), while the nonconstant summand on the right has frequencies of weight at least \(n-d\). If \(n>3d\), their supports are disjoint and \(\rho=1/2\). For \(n=t+3\) and \(t\ge4\), this gives minimum weight \(2^{t+2}\), attained by parity. The all-one array is heavier.

At \(n=t+4\) use the [Bierbrauer–Friedman bound](https://doi.org/10.1137/S0895480194270950). For the ordinary cube adjacency \(A\), the spectrum of \(f-\rho\) gives \(\langle f,Af\rangle\le n\rho^2+[n-2(t+1)]\rho(1-\rho)\), using the normalized inner product. The left side is nonnegative, hence \(\rho\ge1-n/[2(t+1)]\). This is at least \(1/4\) for \(t\ge5\), giving weight at least \(2^{t+2}\). For \(t=4\), the bound gives weight at least \(256/5\), rounding up to 64 because strength four forces divisibility by 16. Thus the step \(t+3\to t+4\) is monotone for every \(t\ge4\). The balance argument reconstructs the high-strength bound of Fon-Der-Flaass, as discussed by [Carlet, Kiss and Nagy](https://doi.org/10.1007/s10623-022-01105-4).

For 13.4.3 in dimension \(n=p+3\), where \(p>3\) is prime, write \(s_i\) for the indicator of changing the parity value at weight \(i\). In the four moment equations from [Round 17](ROUND-17.md), Lucas's rule leaves only the indices \(0,\ldots,3\) and \(p,\ldots,p+3\) modulo \(p\). Their binomial multipliers agree in pairs and the signs are opposite. The four columns of the Vandermonde matrix on \(0,1,2,3\) are independent modulo \(p\), so \(s_i=s_{p+i}\) for \(0\le i\le3\). The \(p-4\) interior indicators are invisible to these modular equations.

## Positive spread degree

For a PS+ function in dimension \(2m\), every selected \(m\)-space is in its support. If the function is quadratic, subtract its value at zero, and use two selected spaces as complementary axes. The resulting polynomial is \(B(x,y)\) for a nondegenerate pairing \(B\). A third selected space is the graph of an invertible map \(T\); \(B(x,Tx)=0\) for all \(x\) makes its matrix alternating. That is impossible for odd \(m\ge3\), since alternating matrices of odd size are singular.

Conversely, across dimensions every \(m\ge2\) occurs as a degree: choose \(2^{m-1}+1\) rays of a Desarguesian spread. The restriction of their union indicator to an unselected ray is the indicator of zero, of degree \(m\). The ambient degree is at most \(m\), since the union indicator is the binary sum of the selected subspace indicators, each of degree \(m\). For \(m=1\) the possible two-ray positive support has size three and is quadratic. Bent functions are not affine in positive dimension. This gives the degree set over all dimensions, but not the fixed-dimension spectrum. I credit the spread construction to [Dillon; see Kantor's account](https://pages.uoregon.edu/kantor/PAPERS/Bent%2BspreadsFinal.pdf).

## Reciprocal-root bound for norm lifts

Work over \(K=\mathbb F_{2^m}\), and write \(S\) for the positions of least 2-adic valuation among the nonzero Walsh coefficients of a nonaffine Boolean base \(g\). Put \(s=|S|\). If that least valuation is \(v\), nonaffinity gives \(v<m\); after scaling the Walsh table by \(2^{-v}\), Parseval says the squared sum is \(2^{2(m-v)}\). Reducing modulo four gives \(s\equiv0\bmod4\).

If \(g+\operatorname{Tr}(tx)\) admits a bent norm lift in the positive class (normalize the constant if needed), it is balanced and its least-valuation layer is \(S+t\), avoiding zero. The [reciprocal-layer argument](CAR-13.3.19/README.md) implies
\[
\sum_{u\in S}(t+u)^{-1}=0.
\]
For \(P(X)=\prod_{u\in S}(X+u)\), the left side is \(P'(t)/P(t)\). The numerator is nonzero because \(P\) is separable. In characteristic two \(P'\) is a square over the perfect field \(K\), of degree at most \(s-2\) because \(s\) is even. It therefore has at most \((s-2)/2\) distinct roots. This proves the bound simultaneously for all linear changes of a fixed nonaffine base; it does not assert that any root is sufficient. I credit Dillon's Walsh inversion criterion as given in [Carlet, Section 6.1](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=253).

## CAPN and a graph complement

Let \(A\) be the indicator of an APN graph in a binary group of order \(q^2\), \(q=2^n\). Let \(D\) be the set of unordered sums of pairs of distinct graph points. APN ensures all such pairs give distinct sums, so
\[
 A*A=q\,\delta_0+2\,1_D .
\]
In coordinates adapted to a graphing complement \(H\) of dimension \(n\), one has \(H\cap D=\varnothing\). Conversely this disjointness implies that projection onto the quotient by \(H\) is one-to-one on the graph and hence onto. For \(h\in H\setminus\{0\}\),
\[
 (A*A*A*A)(h)=4|D\cap(D+h)|.
\]
Taking the Fourier transform along \(H\), the transform of the restriction of \(A^{*4}\) is \(q^{-1}\sum_u W_F(u,v)^4\). The value at \(v=0\) is \(q^3\); at \(v\ne0\), CAPN in [Carlet's fourth-moment definition, p. 423](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=423) means that it is \(2q^2\). Inversion gives \(q(q-2)\) at every nonzero \(h\in H\); the value at zero is already fixed by APN, namely \(q^2+4|D|=3q^2-2q\). Thus the test is exactly
\[
\forall h\in H\setminus\{0\},\quad |D\cap(D+h)|=q(q-2)/4.
\]
The two graphing complements swapped by taking the inverse can now be compared without comparing coordinate-dependent Walsh columns. The missing step is to establish invariance across complements or find a graph and two complements giving different outcomes. An odd APN graph failing the test on one complement would also answer 13.6.12.

## The nontrivial norm term in the binomial problem

For the \(t=4\) binomial \(F\) of [Proposition 178](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=438), on \(K=\mathbb F_{2^{4k}}\), put \(Q=2^{2k}\), and consider \(F(x)+\lambda x^{Q+1}\). In the normalized polar equation with nonzero direction \(a\) and \(x=at\), the new term contributes \(\lambda a^{Q+1}(t^Q+t)\). For \(t\in\mathbb F_Q\setminus\{0,1\}\) this vanishes and the existing binomial's APN property excludes a collision. For \(t\notin\mathbb F_Q\) the only coefficient that produces a collision is
\[
 \lambda=\frac{B_F(a,at)}{a^{Q+1}(t^Q+t)}.
\]
Thus APN is equivalent to avoiding the union of these forbidden values for every \(a\ne0\) and \(t\notin\mathbb F_Q\). Unlike an invertible output re-encoding, this term genuinely changes the candidate polar equation. Neither a surviving nonzero coefficient in a family nor impossibility for arbitrary new terms follows from the reduction.
