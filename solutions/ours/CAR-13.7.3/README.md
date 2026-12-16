# CAR-13.7.3: A negative answer from the three-bit cube

**Author of this deduction: Luis Noguera.**

The assertion in Carlet §13.7, item 3 is false. With $n=3$, the requested $(n+1)/2$ masks mean precisely three shares, by the convention in §12.1.4. This is the question in the single-output-block non-completeness model.

Let $F(x)=x^3$ on $K=\mathbb F_8$. Cubing permutes $K^\times$ because $\gcd(3,7)=1$. All its nonzero components are linearly equivalent to $f(x)=\operatorname{Tr}(x^3)$: scale the input by the cube root of the component coefficient. The polar form of $f$ is
\[
B(a,x)=\operatorname{Tr}(a^2x+ax^2)=\operatorname{Tr}((a^2+a^4)x).
\]
Its kernel is exactly $\mathbb F_2$, since $a^2=a^4$ iff $a=0$ or $a=1$. Its rank is therefore two, and every nonzero Walsh coefficient of $f$ has magnitude $2^{3-2/2}=4$. This follows, for example, by summing first on the radical and then on one symplectic pair. Thus $F$ is AB.

By [Bilgin et al., *Threshold implementations of small S-boxes*](https://doi.org/10.1007/s12095-014-0104-7), the three-bit inversion has minimum four shares for a uniform TI; see also [Piccione et al.](https://doi.org/10.1109/TIT.2023.3287534), who explicitly identify it with the cube class. In fact the inverse on $K$ is $x^6=(x^3)^2$ with zero mapped to zero. Output squaring is a linear bijection, so applying it sharewise preserves correctness, omission and uniformity in both directions. The four-share lower bound therefore also holds for $F$. The requested three shares do not exist.

The same example excludes a universal positive answer in the dimension parameter to §13.7, item 2, but does not answer that item's separate eight-bit case.

## Attribution and verification

I supply the direct AB verification and the transfer to the exact quantifiers and convention of the book. I credit Bilgin et al. for the computational lower bound and Piccione et al. for the published comparison. I did not rerun that exhaustive lower-bound computation or formalize this deduction in Lean.
