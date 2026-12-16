# CAR-13.2.8: The specified eight- and ten-variable cases

**Partial for the catalog item.** The two named finite cases have negative answers in the available proofs: the maxima reported are 116 and 492, not 118 and 494. The general Dobbertin recurrence remains a separate problem.

For the upper bounds see [Lou, Xu and Wang](https://arxiv.org/abs/2610.17897) in dimension eight and [Xu and Wang](https://opencryptology.org/2026/2797) in dimension ten. I treat the exact upper bounds as external preprint claims and do not claim to have formally checked their proofs.

A direct attaining construction explains both numbers. For a balanced $g$ in $m$ variables, let
\[
 f(x,y)= x\cdot y + \mathbf1_{\{0\}}(y)g(x),\qquad
 x,y\in\mathbb F_2^m .
\]
On the replaced row $y=0$, the signs change from all ones to those of $g$. The exact Walsh transform is
\[
 W_f(a,b)=2^m(-1)^{a\cdot b} -2^m\mathbf1_{\{0\}}(a)+W_g(a).
\]
Since $g$ is balanced, each coefficient with $a=0$ vanishes, including $(0,0)$. For each $a\ne0$ vary $b$ to choose either sign of $2^m$, so the peak is exactly $2^m+\max_a|W_g(a)|$. This is the standard Dobbertin-type row replacement, here evaluated explicitly at the following small seeds:

* $m=4$: use $g=x_1x_2+x_3$ (the fourth variable is free). Its peak is $2\cdot2\cdot2=8$ by factorization.
* $m=5$: use $g=x_1x_2+x_3x_4+x_5$. Its peak is $2\cdot2\cdot2=8$.

The resulting peaks are 24 and 40, yielding 116 and 492. I give the direct lower-bound calculations and credit Dobbertin for the construction, and the cited authors for the upper bounds. No Lean certificate.
