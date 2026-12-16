# CAR-13.3.13: Duals of the first and third Niho binomials

**Project proof: Luis Noguera.** [Carlet, §13.3, item 13](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517); the two constructions are on [printed p. 247](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=247).

Let $q=2^m$, $K=\mathbb F_{q^2}$, $b\in K^\times$, and $c=(b^{q+1})^{q/2}\in\mathbb F_q$. The book's binomials have the form
$$f_d(x)=\operatorname{Tr}_{q/2}(b^{q+1}x^{q+1})+\operatorname{Tr}_{q^2/2}(b x^d)$$
with the traces taken to $\mathbb F_2$ (the trace subscripts here specify the source and target fields). In family 1, $d=3(q-1)+1$. For family 3, $m$ is even, $d\equiv1\pmod{q-1}$ and $6d\equiv q-1+6\pmod{q^2-1}$. Use the book's bentness hypotheses on the two families. We use trace pairing $\operatorname{Tr}_{q^2/2}(u x)$ for the dual frequency $u$.

## Explicit fixed-size dual formula

At each $u\in K$, use the following polynomial:
$$
\begin{aligned}
P_{1,u}(T)&=b^qT^{10}+uT^6+cT^5+u^qT^4+b,\\
P_{3,u}(T)&=uT^6+bT^5+cT^3+b^qT+u^q.
\end{aligned}
$$
For the appropriate $P=P_{i,u}$, let $D_P$ be the matrix of multiplication by $T$ on $K[T]/(P)$ in the basis $1,T,\ldots,T^{\deg P-1}$ (divide $P$ by its leading coefficient for the usual companion matrix). Both duals are given by
$$
\boxed{f_d^*(u)=\big(\det(D_P^{\,q+1}-I)\big)^{q^2-1}.}
$$
This element of $K$ is always 0 or 1. For evaluation there are at most ten rows in family 1 and six in family 3, independent of $m$; a repeated-squaring computation and a determinant suffice. Equivalently, compute the remainder of $T^{q+1}-1$ modulo $P$ by $m$ modular squarings and one multiplication by $T$. The dual is 1 exactly when that remainder and $P$ are coprime. There is no scan of the unit circle and no Walsh sum in this formula. It does not assert a sparse trace-monomial normal form for the dual.

## Proof in trace coordinates

Let $U=\{\mu\in K:\mu^{q+1}=1\}$. The field is a union of the $q+1$ lines $\mu\mathbb F_q$ with the origin shared. For $x=\mu t$, $t\in\mathbb F_q$, the norm term reduces to $\operatorname{Tr}_{q/2}(ct)$, because the absolute trace is invariant under squaring and $c^2=b^{q+1}$. The Niho congruence $d\equiv1\pmod{q-1}$ makes the second term linear in $t$. Adding the frequency gives the linear coefficient
$$c+b\mu^d+b^q\mu^{-d}+u\mu+u^q\mu^{-1}.$$
Each line contributes $q$ if this coefficient is zero and 0 otherwise. Subtract $q$ to correct for the extra copies of the origin. Thus $W_{f_d}(u)=q(N_u-1)$, where $N_u$ counts the matching lines. By the bentness of the given binomials, $N_u$ is either 0 or 2; the dual is 1 exactly when $N_u=0$.

For family 1, $d\equiv-5\pmod{q+1}$. Multiplying the coefficient by $\mu^5$ gives $P_{1,u}(\mu)$. For family 3, $m$ is even, so cubing is a bijection of $U$. Substitute $\mu=\nu^3$; then $3d\equiv2\pmod{q+1}$ by the relation defining $d$ and invertibility of 2 modulo $q+1$. Multiply the coefficient by $\nu^3$ to get $P_{3,u}(\nu)$.

In both cases the matching directions are exactly the common roots of $P$ and $T^{q+1}-1$. The latter polynomial splits over $K$. Multiplication by $T^{q+1}-1$ on $K[T]/(P)$ is invertible precisely when the two polynomials are coprime, by Bézout's identity. Its matrix is $D_P^{q+1}-I$. Raising its determinant to $q^2-1$ tests nonzeroness. This gives 1 precisely when $N_u=0$, as required. The formula also covers $u=0$: family 3 then simply has degree five because $b\ne0$.

**Credit and scope.** The two primal binomials and their bentness are due to [Dobbertin, Leander, Canteaut, Carlet, Felke and Gaborit](https://www.rocq.inria.fr/secret/Anne.Canteaut/Publications/Dobbertin_et_al06.pdf). Carlet's spread-line trace count and [Kanat Abdukhalikov's line-oval description of Niho duals](https://arxiv.org/abs/1609.03138) are antecedents. My contribution is to specialize the dual calculation to both exact binomials and replace enumerating the directions by a matrix of bounded order. Complete written derivation; no new Lean certificate.
