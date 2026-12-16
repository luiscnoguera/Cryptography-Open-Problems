# CAR-13.3.3: A balanced slice obstructs bent-sum decomposition

**Author: Luis Noguera.**

No. I give a family of counterexamples in every even dimension \(2m\ge10\). These are not the witnesses in [Feng, Jiang, Li, Li and Tang](https://arxiv.org/abs/2610.32239v1), who first gave a negative answer and obtained the smallest possible dimension, eight. The distinction here is that the support passes their global weight divisibility test on **every** affine subspace containing it. The obstruction comes from the small Fourier supports of two functions on a graph.

## A four-frequency lemma

Let \(p:\mathbb F_2^d\to\mathbb F_2\), \(d\ge2\), have Walsh spectrum contained in \(\{0,\pm 2^{d-1}\}\). Parseval makes its Walsh support a set \(T\) of exactly four frequencies. The square of \((-1)^p\) is constant, so at any nonzero \(v\) the convolution of the Walsh coefficients with themselves is zero. If \(a,b\in T\) are distinct and \(v=a+b\), the ordered pairs \((a,b),(b,a)\) contribute a nonzero sum. A pair with the same sum cannot share either endpoint, so the other two frequencies must sum to \(v\). Consequently \(T\) is an affine two-plane.

Add a linear form to \(p\) to shift that plane to a two-dimensional linear space. Its sign function is then invariant under the orthogonal complement of this space by Fourier inversion. It follows that, up to the added linear form, \(p\) is a function of two linear coordinates. In particular its algebraic degree is at most two, and its polar form
\[
 B_p(x,y)=p(x+y)+p(x)+p(y)+p(0)
\]
is bilinear of rank at most two. The assertion about the rank follows by factoring through the two-dimensional quotient. Adding an affine form does not affect this polar form.

## Counterexample

Write \(x=(u,t,z)\), with \(u\in\mathbb F_2^{m-2}\), \(t\in\mathbb F_2\), and \(z\in\mathbb F_2^{m+1}\). Define
\[
 q(z)=z_1z_2+z_3z_4+z_5z_6,\qquad
 h(x)=\left(\prod_{j=1}^{m-2}u_j\right)(t+q(z)).
\]
This has degree \(m\), since the three top-degree monomials are distinct. Its support is the graph \(u=\mathbf1,\ t=1+q(z)\).

Suppose \(h=f+g\) for bent \(f,g\) on \(\mathbb F_2^{2m}\). The signed disagreement
\[
 \phi(x)=\tfrac12\big((-1)^{f(x)}-(-1)^{g(x)}\big)
\]
is zero off the graph, and equals \((-1)^{f(x)}\) on it. Its Fourier transform takes only the values \(0,\pm2^m\), by subtraction of the two flat Walsh spectra. Define \(p(z)=f(\mathbf1,1+q(z),z)\) and use frequency \((0,b,\beta)\), with \(b\in\mathbb F_2\). Direct summation over the graph gives
\[
 \widehat\phi(0,b,\beta)=(-1)^b W_{p+bq}(\beta).
\]
The four-frequency lemma, with \(d=m+1\), applies to \(p\) and to \(p+q\). Their two polar forms have ranks at most two. Because \(B_q=B_p+B_{p+q}\), rank subadditivity implies \(\operatorname{rank}B_q\le4\). But the displayed \(q\) has three independent nondegenerate two-dimensional blocks, so its polar form has rank six. This contradiction proves the claim.

## Exact criterion within this graph family

In fact, for \(m\ge2\) and any quadratic \(q\) on the \(z\)-space, the same graph-supported function is a sum of two bent functions **if and only if** \(\operatorname{rank} B_q\le4\). Necessity is the same two-spectrum argument above. For sufficiency, absorb any affine terms of \(q\) into \(t\) by an invertible affine change and put its quadratic part in symplectic normal form. For rank at most four, choose two \(z\)-coordinates \(a,b\) such that all the product terms are between one of \(a,b\) and a remaining coordinate; for ranks two or zero add unused coordinates as needed. Split the inputs into two \(m\)-bit blocks \(s=(u,a,b)\) and \(w=(t,\text{remaining }z)\).

For each \(s\), the target function is \(V(s)\cdot w\), with \(V=0\) off the four \(s\)-values with \(u=\mathbf1\). On these four, \(V(s)\) is the \(t\) coordinate vector plus zero, one or two independently varying coordinate vectors. We construct a permutation \(P\) of the \(m\)-bit vectors such that \(P+V\) is also a permutation. If there are two varying vectors, the four values of \(V\) are distinct nonzero with zero sum. Order the four inputs arbitrarily and set the corresponding \(P\)-values to the successive partial sums starting from zero; the four partial sums before return to zero are distinct, because no nonempty proper subset of the four vectors sums to zero. Then \(P+V\) cycles those four values. With one varying vector, order the increments as \(v_0,v_1,v_0,v_1\); the partial sums \(0,v_0,v_0+v_1,v_1\) are again distinct. With no varying vectors, take two disjoint pairs of output positions differing by the fixed nonzero vector, and interchange the positions of each pair. In each case extend \(P\) arbitrarily to a bijection on the unused positions; \(P+V\) equals it there.

Now \(P(s)\cdot w\) and \((P(s)+V(s))\cdot w\) are both bent: summing their Walsh transforms over \(w\) leaves precisely the unique \(s\) whose coefficient vector equals the \(w\)-frequency. Each surviving term has magnitude \(2^m\). Their sum is the desired graph indicator.

## Why the weight test does not detect this example

The graph has \(2^{m+1}\) points. Its affine hull is the entire flat \(u=\mathbf1\), of codimension \(m-2\): in the free \((t,z)\) coordinates any affine linear equation vanishing on the graph would either constrain all \(z\) by a nontrivial affine equation or make \(q\) affine. Both are impossible. Every containing flat thus has codimension \(k\le m-2\); \(2^{k+1}\) divides \(2^{m+1}\) in every case. The counterexample cannot be deduced just by the global weight divisibility criterion.

## Credits and verification

I credit Natalia Tokareva for the conjecture, Claude Carlet for the catalogued question, and Yansong Feng, Hao Jiang, Guancheng Li, Tianyi Li and Lili Tang for their earlier counterexample and the signed-disagreement proof framework. Their [preprint](https://arxiv.org/abs/2610.32239v1) remains the reference for the first negative answer and the dimension-eight example. The project contribution here is the graph-spectrum reduction to two rank-two forms, an exact rank criterion for quadratic graph supports, and a different family of counterexamples satisfying the prior global weight test. The proof is written; no Lean certificate is claimed.

[Finite replay](verify-rank-constructions.js): 32,704 exact Walsh checks of the constructive direction in dimensions 4 through 12.
