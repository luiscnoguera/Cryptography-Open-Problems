# CAR-13.7.7: Exact binomial threshold on a Hamming slice

**Answer developed and documented by Luis Noguera, Cryptography Open Problems.**

[Original question, §13.7 item 7 (PDF p. 520)](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=520). Let $E(n,k)$ be the least nonnegative integer $e$ with $2\binom ne>\binom nk$. This note gives an exact integer procedure for every $1\leq k\leq n$ and quantifies the gap from the standard bound $\lceil n/2\rceil$. It concerns the **threshold in the bound**, not the actual immunity of individual functions.

## Exact answer

Set $s=\min(k,n-k)$, $h=n/2-s$, and put
$$
P_d=\prod_{j=0}^{d-1}(n-s+j+1),\qquad
Q_d=\prod_{j=0}^{d-1}(s-j)\qquad(0\leq d\leq s).
$$
Start with $P_0=Q_0=1$. At each step multiply by the next displayed factors. Stop at the first $d\geq1$ with $P_d\geq2Q_d$ and return $s-d+1$. If there is no such step, return $0$.

To see exactness, $e=s$ is feasible and $\binom nk=\binom ns$. Each step away from $s$ multiplies the ratio $\binom ns/\binom n{s-d}$ by $(n-s+d)/(s-d+1)>1$. Thus the feasible gaps form exactly the initial segment where $P_d<2Q_d$. Equality at the cutoff is rejected. In particular, $E(n,k)=s$ when $3s\leq n+1$; for $s>0$, the first step shows this condition is also necessary.

## Uniform gap and central asymptotics

Write $D=s-E(n,k)$ and $L_d=\log(P_d/Q_d)$. Then $L_D<\log 2$, and $L_{D+1}\geq\log 2$ whenever $D<s$. For $a=h+j$,
$$
\log\frac{n/2+a+1}{n/2-a}=\log\frac{1+u_j}{1-u_j},
\qquad u_j=\frac{2(h+j)+1}{n+1}.
$$
The series for this logarithm gives $\log((1+u)/(1-u))\geq2u$ for $0\leq u<1$. Summing yields
$$
L_d\geq\frac{4hd+2d^2}{n+1},
\qquad
0\leq D<\sqrt{h^2+(n+1)\log(2)/2}-h.
$$
Thus, uniformly in the slice,
$$
\frac{E(n,k)}{\lceil n/2\rceil}=\frac{2s}{n}+O(n^{-1/2}).
$$

If $h=O(\sqrt n)$, the bound makes $D+1=O(\sqrt n)$ and $D<s$ for large $n$. In that range $u_j=O(n^{-1/2})$. Expanding the same logarithm to $2u_j+O(u_j^3)$ and summing $O(\sqrt n)$ terms gives
$$
L_d=\frac{2((h+d)^2-h^2)}{n+1}+O(n^{-1})
\qquad(d=D,D+1).
$$
Squeezing $\log 2$ between these consecutive expressions, whose difference is $O(n^{-1/2})$, and taking the square root gives
$$
\boxed{E(n,k)=\frac n2-\sqrt{h^2+\frac n2\log 2}+O(1).}
$$
In particular, on the middle slice the threshold is below $\lceil n/2\rceil$ by $\sqrt{n\log 2/2}+O(1)$, although their ratio tends to one.

## Away from the center

If $\sqrt n\ll h\ll n$, the uniform gap bound gives $D=O(n/h)=o(h)$. For test gaps $d=O(n/h)$ every $u_j\sim2h/n$ uniformly, so $L_d=(4h/n)d(1+o(1))$ for positive gaps in that range. Testing $d=\lfloor c n/h\rfloor$ for fixed $c$ on both sides of $\log 2/4$ proves
$$D\sim\frac{n\log 2}{4h}.$$

If $s/n\to p\in(0,1/2)$, the gap is bounded and, for each fixed $d$, $L_d\to d\log((1-p)/p)$. When $c=\log 2/\log((1-p)/p)$ is not an integer the gap is eventually $\lfloor c\rfloor$. At an integer $c$ the only eventual candidates are $c-1$ and $c$; the exact product comparison above decides between them. If $s/n\to0$, the exact first-step test gives $D=0$ eventually.

## Credit and checks

I credit [Claude Carlet, Pierrick Méaux and Yann Rotella, §3.3.2](https://opencryptology.org/2017/097) for the Hamming-slice rank argument that introduces this threshold. My project's contribution here is solving the resulting discrete cutoff and deriving the uniform and near-central asymptotics from the same consecutive-ratio calculation. The proof above is written; [the integer regression](../../../scripts/check_slice_threshold.py) is not a Lean certification. No claim of historical priority is made.
