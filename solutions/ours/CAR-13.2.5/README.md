# CAR-13.2.5: Walsh divisibility from affine flats

**Project proof: Luis Noguera.** Source: [Carlet, §13.2, item 5](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=516).

Let $V=\mathbb F_2^n$. For $3\le k\le n-2$, the complete class consists of the Boolean functions whose ordinary integer-valued table is an integer linear combination of indicators of affine $k-1$-flats, with equality over the integers, not merely modulo 2. Equivalently, in the unique integer expansion
$$
f(x)=\sum_{I\subseteq[n]}c_I\mathbf1_{E_I}(x),\qquad E_I=\{x:x_i=0\text{ for }i\in I\},
$$
each $c_I$ is divisible by $2^{\max(0,k-1-n+|I|)}$. The second description is a finite, unique coefficient test with no Walsh-spectrum calculation needed.

## A fixed-dimension flat lemma

For any integer table $u:V\to\mathbb Z$ and $0\le j<n$, the following are equivalent:

1. All the unnormalized Fourier coefficients $\widehat u(a)=\sum_x u(x)(-1)^{a\cdot x}$ are divisible by $2^j$.
2. The table $u$ is an integer linear combination of indicators of affine $j$-flats.

Indeed, $\widehat{\mathbf1_{b+L}}(a)=2^{\dim L}(-1)^{a\cdot b}\mathbf1_{L^\perp}(a)$, by cancellation of each nontrivial character of $L$. This proves sufficiency. For necessity, the indicators of the coordinate flats $E_I$ form an integer basis: evaluated on the vector with zero set $Z$ they give the subset-sum map $c\mapsto(\sum_{I\subseteq Z}c_I)_Z$, whose inverse is integral by Möbius inversion. If $u=\sum_I c_I\mathbf1_{E_I}$, then
$$
\widehat u(\mathbf1_S)=\sum_{I\supseteq S}2^{n-|I|}c_I.
$$
The upper subset-sum map is also integrally invertible. Thus (1) forces every $2^{n-|I|}c_I$ to be divisible by $2^j$, and the same condition suffices.

It remains to realize the generators $2^{\max(0,j-d)}\mathbf1_E$ in (2), where $d=\dim E$. If $d\ge j$, partition $E$ into cosets of a $j$-subspace. If $d<j$, embed $E$ in a $j+1$-subspace $T$. The $j$-subspaces $H\subset T$ containing $E$ are the hyperplanes of $T/E$. A point of $E$ lies in $2^{j+1-d}-1$ of them, and a point in $T\setminus E$ lies in $2^{j-d}-1$. Consequently
$$
2^{j-d}\mathbf1_E
=\sum_{H\supseteq E,\ H\subset T,\ \dim H=j}\mathbf1_H
 -(2^{j-d}-1)\mathbf1_T.
$$
Partition $T$ into two affine $j$-flats to finish the proof. The condition $j<n$ is used to find $T$.

## Apply the lemma to the book question

The Walsh transform of a Boolean function is the Fourier transform of $1-2f$. Therefore $W_f(a)=2^n\mathbf1_{\{0\}}(a)-2\widehat f(a)$. In the stated range of $k$, all $W_f(a)$ are divisible by $2^k$ exactly when all $\widehat f(a)$ are divisible by $2^{k-1}$. Apply the lemma with $j=k-1$.

**Credit and scope.** Carlet and Guillot's numerical normal form and geometric characterization of bent functions (Chapter 2 and Theorem 17), together with the flat identity in Lemma 8, are the antecedents. My write-up gives the exact fixed-dimension affine-flat representation for this question and reuses it for [plateaued functions](../CAR-13.3.20/README.md). Möbius inversion and character orthogonality are standard. This is a written proof, not a new Lean certificate or a claim of priority.
