# Round 21: Two proof-based exclusions for APN constructions

**Author: Luis Noguera.** Neither proof settles its entire question. No finite search, Lean result, or counter change is claimed.

## CAR-13.6.15: No rank-one differential mate for an odd-dimensional quadratic APN function

Let \(F:V\to V\), \(V=\mathbb F_2^n\), be quadratic and APN, with \(n\) odd. Fix a nonzero output vector \(c\). If \(G(x)=F(x)+c\,h(x)\) for an arbitrary Boolean function \(h\) and \(F,G\) have the same differential image indicator \(\gamma\), then \(h\) is constant. In particular, no change confined to one output direction yields a nontrivial differential mate. No quadratic assumption on \(G\) or \(h\) is needed.

For \(a\ne0\), the linear part \(B_F(a,\cdot)\) of \(D_aF\) has kernel \(\langle a\rangle\): \(0,a\) are in the kernel and APN bounds every nonempty derivative fiber by two. Thus its image is a hyperplane. Let \(\lambda_a\) be the unique nonzero linear functional vanishing on it.

The map \(a\mapsto\lambda_a\) is bijective in odd dimension. For a nonzero functional \(\lambda\), the polar form of the quadratic \(\lambda\circ F\) is alternating; its rank is even, so in odd dimension it has a nonzero radical vector \(a\). For that \(a\), \(\lambda\) annihilates \(B_F(a,V)\), hence equals \(\lambda_a\). Surjectivity gives bijectivity.

For every \(a\) with \(\lambda_a(c)=1\), equality of the derivative image sets gives \(\lambda_a(D_aG(x))=\lambda_a(D_aF(x))\) for all \(x\): the common image is a single affine hyperplane with constant \(\lambda_a\). But \(D_aG=D_aF+cD_ah\), so \(D_ah=0\) in each such direction. There are \(2^{n-1}\) such directions, none equal to zero. They span \(V\), since a proper subspace containing them would also contain zero and would have at least \(2^{n-1}+1\) points. The period directions of \(h\) form a linear subspace, hence \(h\) is constant.

I credit [Gorodilova](https://opencryptology.org/2017/907) for the differential-equivalence framework and the odd-dimensional ortho-derivative bijection. The argument here uses that bijection to exclude all rank-one perturbations, including nonquadratic ones. The question asks about arbitrary output changes, which this does not exclude.

### The universal quantifier cannot be literal, already in dimension three

In fact every APN function \(F:\mathbb F_2^3\to\mathbb F_2^3\) has only affine modifications among its differential mates. First, every such function is quadratic. For a nonzero output mask \(v\), write \(f=v\cdot F\). Each autocorrelation \(\sum_x(-1)^{f(x)+f(x+a)}\) for \(a\ne0\) is in \(\{-8,-4,0,4,8\}\). If \(f\) has odd weight, the number of unordered pairs \(\{x,x+a\}\) on which its values differ is odd, hence the autocorrelations at all seven nonzero directions are \(\pm4\). But this imposes no contradiction on a single component alone. Instead sum the squares over *all* components and directions using APN: for each nonzero \(a\), exactly four values occur twice, so \(\sum_v\Delta_{v\cdot F}(a)^2=8\cdot16=128\), and the zero output mask contributes 64. Since the parity of component weight is a linear functional of \(v\), if it is nontrivial there are four odd-weight masks. These four consume all \(64\) units of the remaining squared sum for every nonzero \(a\). Thus each of the three nonzero even-weight masks has autocorrelation zero at every nonzero \(a\), which would make its component bent on three variables, impossible. Therefore every component has even weight and degree at most two.

If \(G\) is a differential mate, all its nonzero derivative multiplicities are also 0 or 2: the image contains four points and each multiplicity is even, summing to eight. Hence \(G\) too is quadratic. In dimension three the linearization of the alternating polar form gives an isomorphism \(B_F:\Lambda^2 V\to V\): every nonzero bivector is decomposable, and \(B_F(a\wedge b)\ne0\) when \(a,b\) are independent by APN. Likewise for \(B_G\). Equality of affine derivative images gives equality of their directional images \(B_F(a\wedge V)=B_G(a\wedge V)\) for each nonzero \(a\). Thus \(B_F^{-1}B_G\) fixes each of the seven planes \(a\wedge V\), which are all the planes of \(\Lambda^2 V\). It fixes all lines by intersection, and over \(\mathbb F_2\) it is the identity. Therefore \(G-F\) is affine. This answers negatively the interpretation that such a construction must work for *every* APN function including dimension three. It does not answer the constructive question of which larger-dimensional families admit nontrivial mates.

## CAR-13.6.6: Why a Frobenius-copy quadrinomial does not give a new class

Let \(n\ge3\), let \(F:\mathbb F_2^n\to\mathbb F_2^n\) be APN and \(L\) a linear map on its output. Then \(L\circ F\) is APN **if and only if \(L\) is invertible**. One direction is immediate. For the other, if \(L\) is singular, embed its image into an output space of dimension \(n-1\). Every nonzero derivative of the resulting APN map \(P\) would then have exactly two preimages per value, since \(2^n\) inputs are distributed over \(2^{n-1}\) values, each at most twice. It follows that each nonzero Boolean component \(\lambda\circ P\) is bent: every nonzero derivative is balanced.

For completeness these \(n-1\) bent components cannot exist. If \(n\) is odd, bent Walsh magnitudes \(2^{n/2}\) are not integers. If \(n\) is even, inversion at a fixed output \(b\) gives
\[
\#P^{-1}(b)=2+\frac{1}{2^{n/2-1}}\sum_{\lambda\ne0}\epsilon_\lambda(-1)^{\lambda(b)},
\qquad \epsilon_\lambda=2^{-n/2}W_{\lambda\circ P}(0)\in\{-1,1\}.
\]
The sum of \(2^{n-1}-1\) signs is odd, so this is not an integer for \(n\ge4\). This is the usual vectorial bent dimension obstruction applied to singular output composition.

For the \(t=4\) binomial of [Proposition 178](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=438), write \(n=4k\), \(Q=2^{2k}\), and consider \(F(x)+cF(x)^Q\). For nonzero \(c\) and \(k>1\) it is a four-term polynomial: the two exponent-position pairs \(\{0,s\},\{3k,k+s\}\) and their translates by \(2k\) are all distinct modulo \(4k\), because \(s\not\equiv0\bmod k\) distinguishes the two positions of each pair. But the polynomial is APN precisely when \(c^{Q+1}\ne1\). Indeed \(y+cy^Q\) has a nonzero root exactly when \(y^{Q-1}=c^{-1}\) has one, and the image of that power map is the subgroup of order \(Q+1\). Thus the APN four-term polynomials obtained this way are merely the original binomial followed by an invertible output map. Independently chosen new coefficients or exponent pairs are not classified by this argument, and the construction is not recorded as a solution to Carlet's question.
