# CAR-13.7.11: An inverse theorem in ordinary Hamming distance

**Author of the distance formulation and deduction: Luis Noguera.**

This answers Carlet §13.7, item 11. The comparison family is a family of actual Boolean functions, not complex-valued functions equipped with a surrogate distance.

For $d\ge1$, let $\mathcal C_d(V)$ consist of the Boolean cuts
\[
b_{P,\theta}(x)=\mathbf1_{\{\cos(2\pi P(x)-\theta)<0\}},
\]
where all $(d+1)$-fold additive derivatives of $P:V=\mathbb F_2^n\to\mathbb R/\mathbb Z$ vanish. The complement is also allowed; equivalently one can restrict $\theta$ to avoid ties on the finite image. A function of degree at most $d$ in this sense takes at most $2^d$ values modulo a constant: the difference operator in direction $h$ satisfies $D_h^2=-2D_h$, so $D_h^{d+1}=(-2)^dD_h=0$. Apply this to each difference from $P(0)$.

Let $\operatorname{dist}(f,\mathcal C_d)$ be the minimum normalized Hamming distance to this family. For every $\delta>0$ there is $\varepsilon(d,\delta)>0$, independent of the number of variables, such that
\[
\begin{aligned}
\|(-1)^f\|_{U^{d+1}}\ge\delta
&\quad\Longrightarrow\quad
\operatorname{dist}(f,\mathcal C_d)\le \tfrac12-\varepsilon(d,\delta),\\
\operatorname{dist}(f,\mathcal C_d)\le \tfrac12-\varepsilon
&\quad\Longrightarrow\quad
\|(-1)^f\|_{U^{d+1}}\ge 2^{1-d/2}\varepsilon .
\end{aligned}
\]
Here the $U^{d+1}$ norm uses normalized averages. The construction replaces a comparison class that fails in low characteristic rather than claiming that the original classical-degree Hamming statement is true.

## Inverse direction

By the [Tao–Ziegler inverse theorem](https://arxiv.org/abs/1101.1469), for $g=(-1)^f$ there is a $P$ as above such that $|\mathbb E_x g(x)e^{2\pi iP(x)}|\ge\eta(d,\delta)>0$ (conjugating the phase changes nothing). The elementary identity
\[
e^{i\phi}=\frac{\pi}{2}\,\mathbb E_{\theta\in[0,2\pi)}
e^{i\theta}\operatorname{sgn}\cos(\phi-\theta)
\]
follows by shifting $\theta$ by $\phi$: the imaginary part averages to zero and the real average is $\mathbb E|\cos\theta|=2/\pi$. Therefore some tie-free Boolean cut has sign correlation of magnitude at least $2\eta/\pi$. Choose its complement if necessary. For two Boolean functions their sign correlation is $1-2$ times their normalized Hamming distance. Take $\varepsilon=\eta/\pi$.

## Converse direction

Write $P-P(0)=r(x)/M$ with $M=2^d$ and $r:V\to\mathbb Z/M\mathbb Z$. The sign of a cut is a $\{\pm1\}$-valued function of this residue. Its normalized discrete Fourier coefficients $c_j$ satisfy $\sum_j|c_j|^2=1$ and $\sum_j|c_j|\le\sqrt M$. Each Fourier term is a constant times the phase of $jP$, still of additive degree at most $d$. Multiplying by the conjugate of such a phase preserves the $U^{d+1}$ norm because the phase product on every $(d+1)$-cube is one. The mean of a function is bounded in magnitude by its normalized Gowers norm by repeated Cauchy–Schwarz. Consequently each phase correlation is bounded by $\|g\|_{U^{d+1}}$. Applying the triangle inequality to the Fourier expansion gives
\[
2\varepsilon\le |\mathbb E_x g(x)(-1)^{b_{P,\theta}(x)}|
\le \sqrt M\,\|g\|_{U^{d+1}}.
\]
This proves the asserted ordinary Hamming-distance formulation.

## Attribution and verification

The structural inverse theorem is Tao and Ziegler's. My deduction uses half-circle rounding and the finite dyadic range to give an equivalence in terms of a Boolean comparison family. This is a written proof, not Lean-certified.
