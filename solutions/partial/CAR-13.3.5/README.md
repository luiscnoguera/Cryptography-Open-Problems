# CAR-13.3.5: The guaranteed constant-flat dimension by equality components

**Author: Luis Noguera.**

This gives an exact evaluation for each prescribed plateaued amplitude, with the bent case included. The evaluation is finite and can be large; it does not provide a simple formula for how the guaranteed dimension grows with $n$.

Fix $V=\mathbb F_2^n$, $N=2^n$, and an amplitude $\lambda=2^j$ with $\lceil n/2\rceil\le j\le n$. Use an amplitude class only when it is nonempty. Write $K=(N/\lambda)^2$. Work in the group ring of $(\mathbb Z/(2\lambda))^{V}$, indexed by the Walsh frequencies. A sign table $g:V\to\{\pm1\}$ determines the residue vector of its integer Walsh spectrum. It is plateaued with amplitude $\lambda$ **exactly** when every residue is zero or $\lambda$ and exactly $K$ frequencies have residue $\lambda$. This is the residue variant of the project [parity test](../CAR-13.3.20/README.md): a frequency with residue $\lambda$ costs at least $\lambda^2$ in spectral energy, and Parseval says that the total energy is $N^2=K\lambda^2$. Equality forces all the other coefficients to vanish and the selected ones to be $\pm\lambda$.

For $r$ let $\mathcal F_r$ be the family of affine $r$-flats. For a subfamily $J\subseteq\mathcal F_r$, join all points of each of its members by equality. Let $\pi(J)$ be the resulting partition into components, with untouched points singleton. For a component $C$ put
\[
 b_C=\big(\sum_{x\in C}(-1)^{a\cdot x}\bmod 2\lambda\big)_{a\in V}.
\]
In the group ring multiply
\[
 E_J=\prod_{C\in\pi(J)}\big([b_C]+[-b_C]\big).
\]
Select the sum $e_J$ of the coefficients of the residues allowed by the test above. Then the exact count of amplitude-$\lambda$ functions with **no** constant $r$-flat is
\[
 A_r=\sum_{J\subseteq\mathcal F_r}(-1)^{|J|}\,e_J.
\]
Each factor in $E_J$ chooses one sign for the whole equality component. Walsh residues add across components. The selected coefficients therefore count exactly the tables on which all chosen flats are constant and which are plateaued at the specified amplitude. Inclusion-exclusion removes every table with any such flat. Overlapping events are compressed completely by $\pi(J)$; for implementation one can propagate signed integer weights on partitions instead of storing subfamilies that induce identical partitions.

Finally the required minimum of the largest constant-flat dimension is
\[
 \boxed{\displaystyle\sum_{r=1}^n\mathbf1_{\{A_r=0\}}.}
\]
Every table is constant on a point. If a constant flat of dimension $r$ is guaranteed, so are all smaller dimensions; if one function avoids dimension $r$, it avoids all larger dimensions too. The guaranteed positive dimensions therefore form an initial interval, proving the formula. For $\lambda=N$ the answer is $n-1$ when $n\ge1$, since the functions are affine and a nonconstant affine function is constant exactly on flats contained in one of its level hyperplanes. When $n$ is even and $\lambda=\sqrt N$, the formula is the requested bent case.

## Attribution

I credit Carlet for the question and the antecedents collected in the [project plateauedness proof](../CAR-13.3.20/README.md). The addition is the exact equality-component count and extraction of the guaranteed dimension. Written proof, not Lean-certified.

The residue criterion was compared with the definition on 197,152 pairs of truth tables and candidate amplitudes in dimensions 2–4. This check is not a large-dimension evaluation of the guarantee.
