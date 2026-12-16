# CAR-13.1.2: Exact period of a nonlinear feedback register

**Author: Luis Noguera.**

This answers Carlet §13.1, item 2 for every binary feedback polynomial and initial state, including noninvertible registers with an initial transient. The formula concerns finite dynamical systems. It does not give a cryptanalytic procedure or a polynomial-time bound in register width.

Let $B=\mathbb Q[x_0,\ldots,x_{n-1}]/(x_i^2-x_i)_{i=0}^{n-1}$. For a Boolean feedback ANF $f$, replace its XORs by $a+b-2ab$ and reduce in $B$ to obtain its numerical polynomial $f_{\mathbb Q}$. On the squarefree monomial basis, form the matrix $M$ whose column for $J$ is the coefficient vector of the reduced product
\[
\prod_{j\in J}g_j,\qquad
(g_0,\ldots,g_{n-1})=(x_1,\ldots,x_{n-1},f_{\mathbb Q}).
\]
Write $e$ for the coordinate vector of $x_0$ and $b_s$ for the row with entry $\prod_{j\in J}s_j$ at initial state $s$. Compute the two polynomials
\[
D(z)=\det(I-zM),\qquad N_s(z)=b_s\operatorname{adj}(I-zM)e.
\]
Cancel their gcd and write $N_s/D=P_s/Q_s$ in lowest terms, normalized by $Q_s(0)=1$. The answer is
\[
\boxed{L_s=\operatorname{lcm}\{j:\Phi_j(z)\text{ divides }Q_s(z)\}}
\]
with the empty least common multiple defined to be $1$. The first index of the periodic tail is $\max(0,1+\deg P_s-\deg Q_s)$, where the zero numerator gives index zero. For a purely periodic sequence this is its ordinary least period. Otherwise the formula gives its least eventual period and detects the failure of pure periodicity.

## Proof

Pullback by the shift sends each monomial to the indicated product, so output bit $t$ equals $b_s M^t e$. The formal geometric-series identity sums this as $N_s(z)/D(z)$. A finite deterministic state space ensures eventual periodicity. A sequence with eventual period $p$ has a generating function that is a polynomial plus a strictly proper fraction with denominator $1-z^p$. Conversely, if $Q_s$ divides $1-z^p$, divide $P_s$ by $Q_s$ to get a polynomial and a proper remainder; the proper fraction then has a numerator of degree less than $p$ over $1-z^p$. It is periodic from the start. Thus the least eventual period is the least $p$ for which $Q_s\mid 1-z^p$. Over $\mathbb Q$ these polynomials are squarefree products of $\Phi_j$ for $j\mid p$, proving the formula.

The polynomial quotient records precisely the finite correction to the unique purely periodic extension of the tail. Indeed, two purely periodic sequences agreeing eventually agree everywhere, by shifting each index by a common multiple of their periods. A nonzero quotient therefore ends exactly at the last index where the original sequence disagrees with the periodic extension. The degree formula follows from polynomial division. The output bit sequence and the state sequence have the same eventual-period data because the state at time $t$ consists of the next $n$ output bits.

For example, feedback $x_0x_1$ with initial bits $(1,0)$ produces output $1,0,0,\ldots$, and the same feedback with $(1,1)$ produces $1,1,\ldots$. Their reduced functions $1$ and $1/(1-z)$ show why one cannot use just the uncanceled determinant. With feedback $x_0$ from $(1,0)$ the reduced function is $1/(1-z^2)$, giving period two. No orbit must be supplied as input to the formula, although the squarefree substitution basis can have $2^n$ elements.

## Attribution and verification

I give the input-dependent cancellation and exact transient formula. The algebraic ingredients are classical. This is a written proof, not a Lean certificate.
