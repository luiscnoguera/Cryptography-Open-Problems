# CAR-13.3.19: A nonquadratic bent function in class C+

**Project proof: Luis Noguera.** The answer to [Carlet, §13.3, item 19](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517) is **yes**. The explicit example below has 12 input variables and algebraic degree 6. The same certificate gives an example in every dimension divisible by 12.

## The certificate over 64 elements

Let \(K=\mathbb F_2[t]/(t^6+t+1)\). Use the integers \(0,\ldots,63\) as polynomial-basis labels, so addition is bitwise XOR. Let \(s(a)\) be \(+1\) on the first set, \(-1\) on the second, and zero elsewhere:
\[
 P=\{2,11,12,28,33,36,46,55,56,60\},\qquad
 M=\{5,18,20,26,43,51\}.
\]
Both sets are closed under field inversion. The reciprocal pairs in \(P\) are \((2,33),(11,28),(12,46),(36,56),(55,60)\); those in \(M\) are \((5,43),(18,51),(20,26)\). In particular \(s(0)=0\) and \(s(a^{-1})=s(a)\).

There is a second exact identity: \(\sum_a s(a)s(a+d)=0\) for every \(d\ne0\). For reproducibility, the unordered equal-sign and opposite-sign pair counts are each 2 at \(d=14,15,22,23,24,25\), each 0 at \(d=1,2,3,12,13,20,21,26,27\), and each 1 at the other nonzero labels. This is a finite certificate using the two displayed sets and XOR alone.

Write \(\chi(u)=(-1)^{\operatorname{Tr}_{K/\mathbb F_2}(u)}\). Define the Boolean function \(g\) by
\[
 (-1)^{g(x)}=\frac14\sum_{a\in K}s(a)\chi(ax).
\]
Indeed, squaring the sum gives 16: the diagonal contributes 16 and all nonzero-difference contributions vanish by the previous identity. Hence the right side is a sign. The base is balanced by character orthogonality and \(s(0)=0\); it satisfies \(g(0)=0\) because \(|P|-|M|=4\). Its absolute-trace Walsh transform is \(16s\), which is unchanged by field inversion.

## The bent function and its degree

Set \(L=\mathbb F_{64^2}\) and \(f(z)=g(N_{L/K}(z))=g(z^{65})\). This is the norm form defining Dillon's class \(C^+\), with the normalization and balance of \(g\) verified above. Dillon's criterion ([Carlet, p. 253](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=253)) already gives bentness, since the reciprocal permutation leaves the Walsh transform unchanged. Here is a direct verification of the criterion in this case.

For \(b\in L\) the Walsh character is \(\chi(\operatorname{Tr}_{L/K}(bz))\). For \(a\in K^*\), translate \(z\) by \(b^{64}/a\) in the character sum for \(aN(z)+\operatorname{Tr}_{L/K}(bz)\). The norm cross term cancels the linear term, leaving the phase \(\chi(N(b)/a)\). The zero-frequency sum for \(\chi(aN(z))\) is \(1+65\sum_{u\in K^*}\chi(au)=-64\), because each nonzero norm value has 65 preimages. Thus
\[
 W_f(b)=-16\sum_{a\ne0}s(a)\chi(N(b)/a)
        =-64\,(-1)^{g(N(b))}.
\]
The second equality substitutes \(a^{-1}\) and uses the reciprocal pairs. The absolute value is 64 at every frequency.

For the degree calculation, Boolean Möbius inversion on the 64 base values gives these nonzero ANF coefficient labels (each label is the bit mask of a monomial):
\[
 1,3,4,5,6,8,10,18,22,24,26,28,32,34,37,40,41,42,48,49,56 .
\]
The largest mask weight is 3 (e.g. 22), so \(\deg g=3\). In the reduced univariate field representation, \(x^i\mapsto z^{65i}\) takes two disjoint six-bit copies of the exponent and causes no exponent collisions or reductions for \(0\le i\le63\). By the binary-weight characterization of algebraic degree, \(\deg f=2\deg g=6\). The verifier also computes the degree directly on all 4096 Boolean values, without using the univariate degree argument.

## The same certificate in larger dimensions

For any \(r\ge1\) put \(K'=\mathbb F_{2^{6r}}\), containing \(K\), and \(g'=g\circ\operatorname{Tr}_{K'/K}\). The relative trace is a surjective binary-linear map; it is nonzero since its defining polynomial has degree less than \(|K'|\). Consequently \(g'\) is balanced, vanishes at zero and still has degree 3 (restrict to any linear section for the lower bound). By transitivity of trace, the same sign formula for \(g'\) uses the same two sets of frequencies, now inside \(K'\). Their inverses remain in the same sets. The norm argument works over \(K'\) with the norm from its quadratic extension: the Walsh magnitude is \(2^{6r}\), and the degree is again 6. This gives nonquadratic \(C^+\) members in every dimension \(12r\).

## Reproduction and credit

Run **node verify.js** from this directory. The [verifier](verify.js) independently checks the field and reciprocal pairs, the signed difference identity, normalization, all 4096 Walsh magnitudes, and degree 6. The preceding [partial obstruction](../../partial/CAR-13.3.19/README.md) remains available; it explains why a quadratic base or fewer than 12 inputs cannot produce a nonquadratic example. No Lean certification is claimed.

I credit **John F. Dillon** for class \(C^+\) and the reciprocal-Walsh criterion, and **Claude Carlet** for the question and the exposition of Dillon's criterion. My contribution is the explicit signed reciprocal certificate, its nonquadratic norm lift, and its extension by relative trace. I make no claim of historical priority.
