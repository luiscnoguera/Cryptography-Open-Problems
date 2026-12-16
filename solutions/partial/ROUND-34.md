# Round 34: Reusing spectral and linear certificates

**Project deductions: Luis Noguera.** This dossier records exact theorems inside the listed questions and the mechanisms that transfer between them. No unrestricted numbered item has been added to the count. The arguments use integer Walsh identities and binary elimination, not a new Lean certification.

## Family A: Walsh divisibility and nonlinearity

The common mechanism is to apply Parseval after constraining the *residue classes* of the Walsh coefficients, rather than just bounding their absolute values. It turns the even-dimensional obstruction in [Round 15](ROUND-15.md) into a statement for its missing boundary and gives a new recursive upper-bound test in odd dimension. The graph below is implicit: each successful divisibility step supplies the hypothesis of the next step.

Write \(N=2^n\), \(W(u,v)=\sum_x(-1)^{u\cdot x+v\cdot F(x)}\) and \(M=\max_{u,\,v\ne0}|W(u,v)|\), where \(u\) is arbitrary. The nonlinearity is \(N/2-M/2\).

### A.1. Odd input dimension: a joint residue test

Let \(n\ge5\) be odd and let \(L=4\lceil\sqrt N/4\rceil\) (the integer Hou baseline for the Walsh peak). The following test only uses \(n\) and the output dimension \(m\).

* Take \(L\) as the tentative peak. Start at \(j=2\) and \(h=2^j\). If \(h\) divides \(L\) and
  \[
  2^{j-1}(L^2-N)< L^2-(L-h)^2 ,
  \tag{1}
  \]
  every coefficient is forced to be congruent to \(L\pmod{2h}\), for every nonzero output mask within the even-weight subspace.
* If \(L/h\) is even, continue to \(j+1\). If \(L/h\) is odd and the subspace has dimension greater than \(j\), reject the tentative peak. In all cases stop before \(j=n\). Failure of the test is not an existence statement.

Here is why an odd-weight component cannot attain the tentative peak in the first place. For a scalar \(f\), put \(s_f=\bigoplus_{f(x)=1}x\). For \(n\ge3\),
\[
 W_f(u)\equiv W_f(0)+4(u\cdot s_f)\pmod8 .
\]
This follows by expanding \((-1)^{u\cdot x}\) on the support of \(f\). If the weight is odd, translating by \(s_f\) cancels the \(u\)-dependent residue, and complementing if necessary makes every coefficient \(2\bmod8\). If \(|W_f|\le L\), these signed coefficients lie in an interval with opposite endpoints of magnitudes \(L-2\) and \(L-6\). For \(x\in[-a,b]\), \(x^2\le(b-a)x+ab\); the average Walsh coefficient is \((-1)^{f(0)}\). Consequently \(N=\operatorname{avg}W_f^2\le(L-2)(L-6)+4=(L-4)^2\), contrary to the choice of \(L\). Thus any \(F\) with peak at most \(L\) has all components of even weight, so its full Walsh table is divisible by 4.

Now suppose the full Walsh table of a vector map or output subsystem is divisible by \(h\). The Boolean function \(Q(u,v)=W(u,v)/h\bmod2\) has total Boolean degree at most \(j\), and at most \(j-1\) as a function of \(u\) for fixed \(v\). In the integer multilinear expansion of the character sum, the coefficient of a degree-\(d\) term is a multiple of \(2^d\). All coefficients are also multiples of \(h\), by Boolean Möbius inversion applied to the values of \(W\). After dividing by \(h\), terms of degree \(>j\) vanish modulo two. Pure-input terms of degree \(j<n\) also vanish: their coefficients before division are \(\pm2^j\,2^{n-j}\). This proves the two degree bounds.

If \(Q(\cdot,v)\) is not identically \(L/h\bmod2\), it differs from that value on at least a fraction \(2^{-(j-1)}\) of frequencies, by the minimum weight of the binary Reed–Muller code of order \(j-1\). At those frequencies \(|W|\le L-h\); the rest have \(|W|\le L\). Parseval contradicts (1). When \(L/h\) is odd, the resulting \(Q(0,v)\) is one for every nonzero \(v\) and zero at \(v=0\), as \(j<n\). This indicator has degree exactly the dimension of the output subsystem, so it cannot occur when that dimension exceeds \(j\).

Suppose the test reaches rejection at \(j\). If \(m\ge j+1\), it gives \(M\ge L+2\). If \(m\ge j+2\), it gives the stronger \(M\ge L+4\): under \(M\le L+2\), the even-weight mask space has dimension at least \(m-1\), and all its coefficients still have peak at most \(L\), because they are multiples of four. Apply the same test to a basis of that subsystem. This distinction matters because the odd-weight components could now have peak \(L+2\).

For example, the test rejects \(L=92\) at \(n=13,j=2\). The resulting nonlinearity upper bounds are 4049 for \(m=3\), and 4048 for \(4\le m<13\), versus the Hou baseline 4050. It also improves that baseline at \(n=17,29,35,37,39,41\) for sufficiently many outputs; the [integer checker](round-34/check-bounds.js) lists the exact parameters. The test is not always strict, and no optimality at those parameters is asserted. Credits: [Xiang-dong Hou's covering-radius bound](https://doi.org/10.1109/18.568714), and the usual Walsh divisibility and Reed–Muller minimum-weight identities. The added step tests the **joint** residue's degree in output masks after enforcing it across input frequencies.

### A.2. Even input dimension: the missing boundary, by a single-point repair

For even \(n=2s\ge6\) and \(m>s\),
\[
 \operatorname{NL}(F)\le 2^{n-1}-2^{s-1}-2 .
\]
This bound was already obtained by [Yuan, Hu, Zhang, Zhang and Wu](https://opencryptology.org/2026/1687); the following is a short reconstruction in the same residue framework, not a claim of an improved even-dimensional bound.

Suppose \(M\le q+2\), \(q=2^s\). Every even-weight output component is bent: its coefficients are multiples of four, so peak at most \(q\), and Parseval gives equality in every magnitude. Therefore the only unaccounted case is \(m=s+1\) with nonzero weight-parity functional, since the dimension of the bent component subsystem is at least \(m-1\) and is at most \(s\) by Nyberg's theorem.

For every odd-weight component \(f\), translate by \(s_f\) and complement as needed so all coefficients satisfy \(W_f(u)\equiv 2\pmod8\). Because \(q\equiv0\pmod8\), one has \(|W_f(u)-2|\le q\). Yet
\[
 \operatorname{avg}_u(W_f(u)-2)^2
  =q^2+4-4(-1)^{f(0)}\ge q^2 .
\]
Thus equality holds, \(f(0)=0\) in this normalization, and flipping the value at zero subtracts two from every coefficient and makes \(f\) bent. In the original coordinates the repair point was \(s_f\). The even-weight bent components have \(s_f=0\) by the same mod-8 congruence, since their Walsh values are \(\pm q\). So all odd-weight components share the same repair point: the sum of any two belongs to the even-weight bent subsystem, and \(s_f\) is linear in \(f\). Add the output vector \(\bigoplus_x F(x)\) at that one point of \(F\). It flips precisely the odd-weight components and leaves all others alone. This would make \(F\) vectorial bent with \(m>s\), impossible. Since the Walsh magnitudes are even, \(M\ge q+4\).

These bounds bear on CAR-13.2.9 and the square-map question CAR-13.6.1. They do not answer whether a square map can beat the larger threshold in CAR-13.6.1.

## Family B: Rank-one switches, componentwise APN, and CCZ classes

**Exact dimension-seven result.** For every quadratic APN map \(F:\mathbb F_2^7\to\mathbb F_2^7\), every APN map \(F+c h\) with constant \(c\ne0\) and arbitrary Boolean \(h\) is quadratic. Thus one-direction switching from a quadratic seed cannot supply an example for CAR-13.6.9 or CAR-13.6.12 in that dimension. This is a complete exclusion of the specified construction, not of unrestricted APN maps.

The common mechanism is reduction to a kernel on affine planes, much like recovering the necessary incidence data in the topology catalog. Let \(B(a,b)=D_aD_bF(0)\) be the alternating vector polar form. For independent \(a,b\), the value \(B(a,b)\) is constant across all translates of their plane. Since \(F\) is APN, \(B(a,b)\ne0\). Its switched version is \(B(a,b)+c D_aD_bh(x)\). Therefore the switched map is APN **if and only if** \(D_aD_bh(x)=0\) on all translates of all planes for which \(B(a,b)=c\). No other affine plane can acquire a zero sum. These are ordinary binary linear equations in the 128 values of \(h\).

Affine \(h\) satisfies the equations, so subtract its affine part and impose \(h(0)=h(e_i)=0\). A normalized kernel has dimension 6 in 61,694 pairs of representative and output direction, and dimension 7 in the other 282 pairs. **Every basis vector of every normalized kernel is quadratic**, as checked by its full Boolean Möbius transform. Since the quadratics form a linear space, this certifies the statement for all kernel elements, not only for randomly sampled switches. The construction is invariant under extended-affine changes of the seed: the output vector changes linearly, \(h\) is composed with the input affine map, and the degree bound is preserved.

The [checker](round-34/verify-switches.cpp) uses the [488 classified quadratic representatives](https://doi.org/10.5281/zenodo.22010376), with file name **QAPN-7-7**, MD5 **56076503fa14e143df0151db3b378737**. Build with `g++ -O3 -std=c++20 verify-switches.cpp -o verify-switches`, then run `./verify-switches QAPN-7-7`. It validates the quadratic and APN properties of each input representative; coverage of equivalence classes is taken from the published classification. Credit: Kalgin and Idrisova for the dimension-seven classification and Beierle, Langevin, Leander, Polujan and Rasoolzadeh for the normalized data release. The contribution here is the switching kernel and the exhaustive test on its bases.
