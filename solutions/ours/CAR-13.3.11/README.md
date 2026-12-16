# CAR-13.3.11: A subfield flat contradicts the literal universal claim

**Author of this deduction: Luis Noguera.**

The answer to the statement as printed is **no**. The problem does not exclude $n$ divisible by four. The book itself notes normal examples in that case in §6.1.21; the argument below exhibits the flat directly. This does not settle the narrower version with $n\equiv2\pmod4$.

Let $n\equiv0\pmod4$, $3\nmid n$, $n\ge16$, and let $k$ satisfy $1<k<n/2$ and $\gcd(k,n)=1$. Write $K=\mathbb F_{2^n}$ and $E=\mathbb F_{2^{n/2}}$. If $a\in\mathbb F_4\setminus\mathbb F_2$, then $a$ has order three. As $n$ is even and not a multiple of three, $3\mid2^n-1$ but $9\nmid2^n-1$: modulo nine the order of two is six. Thus $a$ is not a cube. By the Dillon–Dobbertin Kasami bentness theorem, $f(x)=\operatorname{Tr}_{K/\mathbb F_2}(a x^{2^{2k}-2^k+1})$ is bent.

Because $n/2$ is even, $a\in E$. For every $x\in E$, the product inside the trace belongs to $E$, and its relative trace from $K$ to $E$ is zero. Hence $f$ is identically zero on the $n/2$-dimensional subfield flat $E$. This is normality, not merely weak normality. In particular $n=16,k=3$ satisfies all the printed hypotheses and disproves the universal statement. The same $k=3$ works in every $n\ge16$ divisible by four and not by three.

I credit [Dillon and Dobbertin](https://doi.org/10.1016/j.ffa.2003.09.003) for bentness and [Carlet's discussion on p. 279](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=279) for the antecedent. The [printed catalog question](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517) is answered with its literal quantifiers. Written proof only, not a Lean certificate.
