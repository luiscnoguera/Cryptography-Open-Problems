# CAR-13.4.1: A finite lower bound by matching Walsh profiles

**Project proof: Luis Noguera.** [Carlet, §13.4, item 1](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=518).

Let $R(n,t)$ count Boolean functions whose Walsh coefficients vanish at every frequency of weight at most $t$, including zero. For $0\le t<n$, define $L(n,0)=\binom{2^n}{2^{n-1}}$ and
$$
L(n,t)=\left\lceil\frac{L(n-1,t-1)^2}
 {(2^{n-1}+1)^{\binom{n-1}t}}\right\rceil,\qquad 1\le t<n.
$$
Then $R(n,t)\ge L(n,t)$. This is a finite bound throughout the domain, and for any fixed $t$ it gives
$$\log_2 R(n,t)\ \ge\ 2^n-O_t(n^{t+1}).$$
A nonrecursive bound is obtained by dropping the ceilings, or one can retain the exact base count and use integer arithmetic throughout. Independently, the affine functions with linear part of weight greater than $t$ give the lower bound $2\sum_{i>t}\binom ni$; take the maximum of the two bounds when useful.

## Proof: cancel the last layer across two halves

Take $(t-1)$-resilient functions $g,h$ on $n-1$ variables. Define $F(x,0)=g(x)$ and $F(x,1)=1-h(x)$. Its Walsh transform is
$$W_F(a,b)=W_g(a)-(-1)^bW_h(a).$$
For $|a|\le t-1$ both summands are zero. For $|a|=t$, only $b=0$ matters; the condition is just $W_g(a)=W_h(a)$. Thus $F$ is $t$-resilient exactly when the complete weight-$t$ Walsh profiles of $g$ and $h$ agree. Each ordered pair gives a distinct $F$.

Each profile coordinate is an even integer between $-2^{n-1}$ and $2^{n-1}$ and hence has at most $2^{n-1}+1$ values. If the profile classes have sizes $N_i$, the number of ordered pairs that match is $\sum_iN_i^2\ge R(n-1,t-1)^2/(2^{n-1}+1)^{\binom{n-1}t}$ by Cauchy–Schwarz. Take ceilings to get the recurrence. For $t=0$ the condition is simply balance and the binomial formula is exact.

The central binomial coefficient is at least $2^{2^n}/(2^n+1)$. Writing $D(n,t)=2^n-\log_2 L(n,t)$ gives
$$D(n,t)\le 2D(n-1,t-1)+\binom{n-1}t\log_2(2^{n-1}+1).$$
Unrolling at fixed $t$ gives the stated error. In particular the bound has the full leading exponent for fixed positive $t$, unlike the specific Maiorana–McFarland subfamily counted in Carlet's §7.1.10: its base-two logarithm is bounded by $2^{n-r}(r+1)\le(3/4)2^n$ for the possible splitting dimensions $r\ge t+1\ge2$. This comparison is with that construction, not with the sharper known asymptotic counts.

**Credit and scope.** I use the standard Walsh calculation for concatenation. Carlet gives the comparison count, and [Canfield, Gao, Greenhill, McKay and Robinson](https://arxiv.org/abs/0909.3321) give sharper asymptotic enumeration in its applicable regime, building on Denisov. My argument gives a simple finite lower bound by matching just the next Walsh layer, not an exact count or a new asymptotic expansion. Written proof; no new Lean certificate.
