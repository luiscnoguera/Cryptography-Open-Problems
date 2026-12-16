# Round 46: One-coordinate puncture rigidity at the Kerdock parameters

**Project proof: Luis Noguera.** A restricted obstruction for CAR-13.3.15, not an answer to the entire existence question. The exact source asks for a binary code with Kerdock parameters not equivalent to a subcode of the second-order Reed–Muller code ([Carlet, §13.3, item 15](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517)). The following covers arbitrary modifications of one coordinate, even if the modified code is not assumed self-complementary. No status or count changes.

## Theorem

Let \(N=2^n\), where \(n\ge4\) is even, and let \(C\) be a self-complementary binary code of length \(N\), size \(N^2\), and minimum distance at least \(d=(N-\sqrt N)/2\). Fix any coordinate \(c\). If a code \(C'\) of the same size and minimum distance at least \(d\) has exactly the same puncture at \(c\) as \(C\), then \(C'\) is either \(C\) or its global complement in coordinate \(c\). In particular, changing that coordinate on any proper nonempty selection of words cannot preserve the parameters.

By the self-complementary reduction in [Round 22](ROUND-22.md), the normalized sign vectors of \(C\) are the two signs of all the vectors in \(N/2\) orthonormal bases that are pairwise mutually unbiased and flat in the coordinate basis. For each basis select its vector signs so that the coordinate \(c\) is \(+1/\sqrt N\). Denote these normalized basis vectors by \(b_{i,r}\), \(0\le r<N\), where \(i\) is the basis index. Then
\[
\sum_r b_{i,r}=\sqrt N\,e_c.
\]
Indeed, the coefficient of \(e_c\) in each basis vector is \(1/\sqrt N\), and expanding \(e_c\) in that orthonormal basis proves the identity.

For distinct bases \(i,j\), define the real Hadamard matrix \(H_{ij}(r,s)=\sqrt N\langle b_{i,r},b_{j,s}\rangle\). It has entries \(\pm1\), mutually orthogonal rows and columns, and every row and column sum is \(\sqrt N\) by the previous identity. Thus every row and column has exactly \(d\) negative entries. Two distinct rows have Hamming distance \(N/2\); their negative-entry sets intersect in exactly
\[
d-\frac N4=\frac N4-\frac{\sqrt N}{2}>0.
\]
Therefore the bipartite graph of negative entries of each \(H_{ij}\) is connected: any two row vertices share a column neighbor, and every column has a neighbor.

Now form a graph on all binary words of \(C\). Join two words precisely when they are at distance \(d\) and differ in coordinate \(c\). Within basis blocks there are no such edges. Between a positive word \(b_{i,r}\) and a negative word \(-b_{j,s}\) from distinct bases, there is an edge exactly when \(H_{ij}(r,s)=-1\). Consequently for each ordered pair \(i\ne j\), the graph restricted to the positive block \(i\) and negative block \(j\) is connected by the preceding calculation. Contracting these blocks gives the complete bipartite graph on \(N/2\) positive and \(N/2\) negative block labels with the diagonal matching deleted. It is connected for \(N/2\ge3\): any two positive labels have a common negative neighbor, and every negative label has a neighbor. Hence the original word graph is connected.

Puncturing is injective on either code since its minimum distance is greater than one. Equality of punctures therefore pairs each word of \(C\) with a unique word of \(C'\), differing only possibly at coordinate \(c\). Along any edge of the word graph the two endpoints must either both flip or both remain unchanged. Otherwise the old difference at \(c\) disappears, decreasing their distance from \(d\) to \(d-1\). Connectedness forces the same flip choice on every word. This proves the theorem.

This eliminates a different construction route from Rounds 15 and 22: arbitrary individual-word switches of one coordinate rather than replacing entire mutually unbiased bases. It also proves uniqueness, up to the missing coordinate's sign, of an extension of any puncture of a self-complementary code at these parameters. It says nothing about changing two or more coordinates together, or codes not obtainable by such a one-coordinate change.

## Independent finite check

The companion [Python script](round-46/check.py) generates quadratic Kerdock examples in dimensions 4 and 6 via the odd-dimensional trace-pair construction. It checks all cross-coset distances by enumerating affine differences, verifies the row and column degrees and row intersections for one pair of bases at every coordinate, and directly constructs the word graph at coordinate zero.

Actual output:
```
n=4: 256 codewords, d=6, 5376 graph edges, one component, 16 local coordinate checks
n=6: 4096 codewords, d=28, 1777664 graph edges, one component, 64 local coordinate checks
```

The all-dimensional statement is a written proof; these are independent finite regression tests, not a Lean certificate. I credit the classical Kerdock construction and the Kantor–Williams real mutually unbiased basis framework cited in Round 22. No historical priority claim.

## Rotation checkpoints

- CAR-13.4.3: the classical reduction to four overlapping balanced symmetric restrictions does not settle the unbounded binomial-sign system; the known classifications of small dimensions do not prove the general claim.
- CAR-13.6.12 / 13.6.13: a counterexample must lie outside the AB and inverse CCZ classes. The inverse-class exclusion follows from Kölsch's [inverse CCZ rigidity theorem](https://arxiv.org/abs/2008.08398) and the CAPN power-permutation fourth moment. This does not establish invariance for arbitrary APN classes.
- CAR-13.3.15: the next route must change multiple coordinates or leave the known self-complementary punctures altogether.
