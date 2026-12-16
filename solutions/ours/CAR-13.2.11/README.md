# CAR-13.2.11: Bit slices of the numerical normal form

**Project proof: Luis Noguera.** [Carlet, §13.2, item 11](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=516).

Let $f=\bigoplus_I a_I x^I=\sum_I\lambda_I x^I$ in its binary algebraic normal form (ANF) and its integer numerical normal form (NNF), respectively. The transforms in the question are $T_j f=\bigoplus_I\operatorname{bit}_j(\lambda_I)x^I$. For negative coefficients, take the canonical residue modulo $2^{j+1}$ before extracting the bit. This convention agrees with the ordinary binary digits for nonnegative coefficients.

## Exact sparse rule for every bit

Let $\mathcal M=\{I:a_I=1\}$, including the empty monomial if present. Let $U_r(I)$ count the $r$-element subfamilies of $\mathcal M$ whose union is $I$. Then
$$
\lambda_I\equiv\sum_{r=1}^{j+1}(-2)^{r-1}U_r(I)\pmod{2^{j+1}}.
$$
Indeed, $1-2f=\prod_{A\in\mathcal M}(1-2x^A)$ as functions on the Boolean cube. Expand and use $x^Ax^B=x^{A\cup B}$. This gives the entire transform from unions of at most $j+1$ distinct active monomials. In particular $T_0f=f$, and if $d=\deg f$, then $\deg T_jf\le\min(n,(j+1)d)$ whenever the output is nonzero. For any fixed $j$ the number of subfamilies considered is at most $\sum_{r=1}^{j+1}\binom{|\mathcal M|}r$.

At $j=1$, there is no cross-union carry to track: $\operatorname{bit}_1(\lambda_I)=U_2(I)\bmod2$. If $s_f(x)$ is the integer number of active ANF monomials at $x$, then $T_1f(x)=\binom{s_f(x)}2\bmod2$. For binary addition,
$$
T_1(f\oplus g)=T_1f\oplus T_1g\oplus fg
 \oplus\bigoplus_{I\in\mathcal M_f\cap\mathcal M_g}x^I .
$$
To see this, $s_{f\oplus g}=s_f+s_g-2c$ for $c$ the number of shared active monomials. The second bit of the sum includes the product of the two low bits, and subtracting $2c$ toggles it exactly when $c$ is odd. In particular the maps need not be linear, and $T_1$ can send affine functions to quadratic ones. For $j\ge n$ the transforms stabilize: each $\lambda_I$ with $I\ne\varnothing$ has absolute value at most $2^{|I|-1}$ by alternating Möbius inversion, so its high bits are its sign; $\lambda_\varnothing$ is 0 or 1.

## All affine inputs

Write $f=c\oplus\bigoplus_{i\in S}x_i$, $s=|S|$, and $w=|\{i\in S:x_i=1\}|$. For $j\ge1$ define
$$
b_{j,c}(w)=\binom w{j+1}+
 \sum_{\substack{1\le r\le j\\c+r-1\text{ odd}}}\binom wr\pmod2.
$$
Then $T_jf(x)=b_{j,c}(w)$. In fact for every nonempty $I\subseteq S$, $\lambda_I=(-1)^c(-2)^{|I|-1}$; all other nonconstant coefficients vanish. A positive power of two contributes only its own bit, whereas a negative power of two contributes every bit from that position upward.

This determines the full Walsh spectrum, including multiplicities. At frequencies supported in $S$ of weight $h$, the value is
$$
2^{n-s}\sum_{w=0}^s(-1)^{b_{j,c}(w)}
 \sum_{\ell=0}^w(-1)^\ell\binom h\ell\binom{s-h}{w-\ell}.
$$
There are $\binom sh$ such frequencies; those with a nonzero coordinate outside $S$ have zero Walsh value. The inner sum counts inputs of each intersection size with the frequency support. The zero-frequency value determines balance, and the maximum absolute value determines nonlinearity. In particular $T_1f$ has quadratic part $\sum_{i<k,\ i,k\in S}x_ix_k$. Its polar form on the active $s$ coordinates is the all-ones matrix plus identity, with rank $s$ for even $s$ and $s-1$ for odd $s$.

## Bent inputs: a degree bound and nonpreservation

Let $n=2m\ge4$ and $f$ be bent. For $I\ne[n]$ the NNF coefficient $\lambda_I$ is divisible by $2^{\max(0,|I|-m)}$, while $\lambda_{[n]}=\pm2^{m-1}$. For completeness, $\widehat f(a)\equiv 2^{m-1}\pmod{2^m}$ at every frequency, using $W_f(a)=2^n\mathbf1_{a=0}-2\widehat f(a)$. If $a$ has support $S$, expand the transform of each monomial to obtain
$$(-1)^{|S|}\widehat f(a)=\sum_{I\supseteq S}2^{n-|I|}\lambda_I.$$
The left side is constant modulo $2^m$ as $S$ varies. Upper Möbius inversion gives the stated lower divisibility for all proper $I$. At $S=[n]$ the formula directly gives the signed top coefficient.

Hence $\deg T_jf\le m+j$ for $0\le j\le m-2$ when nonzero, and $T_{m-1}f$ has degree exactly $n$. Bentness is not generally preserved: for the six-variable bent quadratic $q=x_1x_2\oplus x_3x_4\oplus x_5x_6$, $T_1q$ is 1 precisely when two or three of the three disjoint products are 1. Its weight is $3\cdot3+1=10$, not either bent weight 28 or 36.

**Credit and scope.** The NNF and its original divisibility framework are due to Claude Carlet and Philippe Guillot. The integer product expansion is the standard lift of a parity expression. I use it to give an all-bit union rule, a first-bit addition law, the affine spectral formula and the stated restrictions and counterexample for bent inputs. The question asks for properties and examples, not for a classification of every possible output spectrum on bent inputs. Complete written study of these requested parts; no new Lean certificate.
