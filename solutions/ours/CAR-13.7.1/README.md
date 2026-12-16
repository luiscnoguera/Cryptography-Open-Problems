# CAR-13.7.1: A rank criterion for uniform threshold realizations

**Author: Luis Noguera.**

I give a finite rank characterization valid for every $t\ge2$, and the exact number of admissible lifts in the book's fixed omitted-share model. In particular the $t=2$ test uses ranks of linear systems in unary correction coefficients, not candidates that are arbitrary functions of two shares. The rank sum may be costly; it does not produce a short list of affine equivalence classes.

Let $s=t+1$, let $F:\mathbb F_2^n\to\mathbb F_2^m$, and use $s$ input blocks and $s$ output blocks. Output block $i$ must omit input block $i$. Write $S(x)$ for the sum of the input blocks. Correctness demands $\sum_iY_i(x)=F(S(x))$; uniformity means that for each fixed unmasked output value every sharing of that value occurs with the same frequency, aggregated across its preimages. This is Carlet's model in §12.1.4; it is not a claim about simultaneous probes.

If $\deg F>t$ there is no lift: the expansion of a degree-$>t$ squarefree input monomial contains a monomial meeting every share block, which cannot occur in the sum of omitted-share polynomials. The output-fiber divisibility obstruction is included below. In the other cases perform the following construction.

## Canonical lift and all its correction parameters

Expand the ANF of $F(S(x))$. Assign each monomial to the least index it omits. This gives a correct lift $Y^0$. Each monomial $M$ with share support $J\subsetneq [s]$ may be corrected in exactly the output blocks outside $J$, and its correction coefficients across those blocks must sum to zero. Independently for each $M$, choose arbitrary correction vectors in all but one eligible block, and choose the final correction to cancel their sum. By uniqueness of ANF these independent parameters produce all correct lifts once each.

Thus the number $h$ of scalar binary parameters is
\[
 h=m\sum_{r=0}^{s-1}{s\choose r}(2^n-1)^r(s-r-1).
\]
For $t=2$, a monomial meeting two shares has no freedom because only one output block is eligible. Thus the only correction freedoms are unary terms and constants. This agrees with the structure of correction methods for three shares, while the same rule gives the exact parameter space for every $t$.

## Explicit rank test for uniformity

Form the list $\mathcal E$ of unordered distinct input pairs $\{x,x'\}$ with $F(S(x))=F(S(x'))$. Associate to each such pair the system of binary affine linear equations $Y(x)=Y(x')$ in the $h$ correction parameters. Each equation is obtained by evaluating the explicit canonical lift and monomials at these two tuples. For a sublist $J\subseteq\mathcal E$, let $r(J)$ be the rank of the combined coefficient matrix and set $N(J)=2^{h-r(J)}$ if the augmented system has the same rank, and $N(J)=0$ otherwise. Define
\[
 R_F(z)=\sum_{J\subseteq\mathcal E}N(J)(z-1)^{|J|}.
\]
For each output $w$ let $M_w=2^{n(s-1)}|F^{-1}(w)|$ and let $L=2^{m(s-1)}$. If any $M_w$ is not divisible by $L$, no uniform lift exists. Otherwise put $c=\sum_w L\binom{M_w/L}{2}$. Then the characterization is
\[
 \boxed{\ F\text{ admits the required implementation}\iff [z^c]R_F(z)>0.\ }
\]
The coefficient itself counts such implementations. This is an expression in ranks of specified matrices derived from the unmasked ANF, without an unknown lift or a uniformity oracle.

To prove it, fix a parameter choice and write $k$ for the number of pair systems it satisfies. Its contribution under the sum over sublists is $\sum_{j=0}^k\binom{k}{j}(z-1)^j=z^k$. Correctness places the fiber of $M_w$ share tuples for output $w$ inside its $L$ possible output tuples. If the fiber multiplicities are $b_y$, its contribution to $k$ is $\sum_y\binom{b_y}{2}$, bounded below by $L\binom{M_w/L}{2}$ with equality exactly when every $b_y=M_w/L$ (subtracting the two sides gives one half the sum of $(b_y-M_w/L)^2$). Consequently $k=c$ is equivalent to achieving equality on every output-sum fiber, which is just uniformity. For a square permutation the threshold is $c=0$, so the answer simplifies to ordinary affine-subspace inclusion-exclusion, $R_F(0)$.

One may recover a witness without postulating its form: fix parameters one by one, retain a branch with positive coefficient, and repeat with the affine constraints augmented by the fixed bits. For sanity checks, linear functions of full output rank admit cyclic sharewise lifts, and the triangular families of [CAR-13.7.4](../CAR-13.7.4/README.md) give a nontrivial positive class. The criterion is for deterministic lifts with no fresh randomness.

## Attribution

I credit [Carlet's fixed omitted-share model and degree bound](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=478) and [Bilgin et al.](https://doi.org/10.1007/s12095-014-0104-7) for earlier correction-term methods. My contribution is the all-orders share-support parameterization and the collision rank count, including the unequal input/output dimensions. Written proof only, not a Lean or hardware certificate.
