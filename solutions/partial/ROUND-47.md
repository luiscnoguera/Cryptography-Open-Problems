# Round 47 — Multiple-coordinate puncture rigidity

**Proof: Luis Noguera.** Partial result for CAR-13.3.15. No new numbered catalog answer.

## Theorems

Let \(N=2^n\), \(n\ge6\) even, and \(d=(N-\sqrt N)/2\). Let \(C\) be a self-complementary binary code of length \(N\), size \(N^2\) and minimum distance at least \(d\).

1. If any two coordinates are punctured, every length-\(N\) code of the same size and minimum distance at least \(d\) with the same puncture is obtained from \(C\) by permuting and complementing the two missing coordinates.
2. If \(C\) is a union of cosets of \(\mathrm{RM}(1,n)\), the same statement holds for any set of \(r<n/2\) affinely independent coordinate labels in \(\mathbb F_2^n\), with \(1\le r\).

Neither conclusion assumes self-complementarity of the putative new code.

## A bipartite connectivity lemma

Let \(H\) be an \(N\)-by-\(N\) real Hadamard matrix, so \(HH^\mathsf T=NI\). Select \(s\) rows and \(s\) columns, giving a submatrix \(M\). The zero-one matrix \(A=(J+M)/2\) is a bipartite adjacency matrix. Its second singular value is at most \(\sqrt N/2\): the norm of \(M\) is at most the norm of \(H\), and \(J\) has rank one. The same applies to \((J-M)/2\).

If each vertex has degree strictly larger than \(\sqrt N/2\), the bipartite graph is connected. Otherwise two nonempty connected components, both with vertices on both sides, would give two diagonal blocks after permutation. Each block has largest singular value at least the minimum degree: testing the normalized all-ones vectors gives the number of edges divided by the square root of the product of the side sizes, which is at least that minimum degree. The second singular value of the whole adjacency matrix would therefore exceed \(\sqrt N/2\), a contradiction.

## Apply to distance-d edges in prescribed patterns

By the proof in Round 22, the code is formed by both signs of \(N/2\) orthonormal flat bases, pairwise mutually unbiased. Call these basis blocks. Fix a puncture set \(R\) of \(r\) coordinates. For each pattern \(p\in\{0,1\}^r\), let \(C_{i,p}\) be the words in block \(i\) with that pattern.

For two coordinates in an arbitrary self-complementary code, \(|C_{i,p}|=N/2\): after orienting each basis by the first coordinate, orthogonality of the two coordinate rows makes the second sign equally frequent. The sum of the normalized sign vectors of \(C_{i,p}\) is supported on the two selected coordinates, with entries \(s(-1)^{p_j}/\sqrt N\), where \(s=N/2\). Indeed, selecting the desired second sign is the half-sum of the constant selector and that sign selector, and expansion of the two coordinate vectors in the oriented orthonormal basis proves the claim.

For a union of cosets of \(\mathrm{RM}(1,n)\), each coset is exactly a basis block: its affine sign words form antipodal orthonormal lines, and distinct cosets cannot share lines. Affine independence of the selected coordinate labels makes evaluation of affine functions on them surjective. Thus every \(C_{i,p}\) has \(s=N/2^{r-1}\) words. The sum of its normalized vectors vanishes outside the affine hull of the selected labels, by character orthogonality over the kernel of the evaluation map. On the affine hull, which contains \(2^{r-1}\) points, each coordinate has magnitude \(s/\sqrt N\) in the sum, since the evaluated affine function is fixed there.

For either case, choose distinct blocks \(i,j\) and arbitrary patterns \(p,q\). Orient both bases using the first selected coordinate and adjust the overall sign on each chosen pattern to match its first bit. The matrix of scaled inner products between the chosen vectors is a submatrix of a signed Hadamard matrix. The distance-\(d\) bipartite adjacency is exactly \((J+M)/2\). Its row and column sums are at least \((s-\sqrt N)/2\): the absolute sum of the scaled inner products of a fixed vector with the other pattern class is bounded by the support size of the vector sum times \(s/\sqrt N\), i.e. \(2^{r-1}s/\sqrt N=\sqrt N\). For two arbitrary coordinates this same estimate follows from the two supported entries above.

Since \(r<n/2\), one has \(s>2\sqrt N\). The connectivity lemma therefore applies for every distinct pair of blocks and every pattern pair.

## Recover the missing coordinates

The puncture is injective on both codes, because \(d>r\). Equality of punctures pairs every old word with a unique new word. Write \(T(w)\) for the new pattern on \(R\).

If two old words at distance \(d\) have complementary patterns \(p,\bar p\), their old distance on \(R\) is \(r\). Their new distance on \(R\) must be at least \(r\), so \(T(w')=\overline{T(w)}\). The graph of these edges between all words of pattern \(p\) and all words of pattern \(\bar p\) is connected: for each pair of distinct basis blocks the induced graph is connected by the lemma, and the graph on block labels is a complete bipartite graph minus its diagonal matching. The latter is connected since \(N/2\ge3\).

It follows that \(T(w)=t(p)\) depends only on the old pattern, and \(t(\bar p)=\overline{t(p)}\).

For every pair \(p,q\), choose distinct basis blocks. Their pattern classes have positive distance-\(d\) edge degree, so some pair of words has precisely that distance. Preservation of minimum distance forces
\[
d_H(t(p),t(q))\ge d_H(p,q).
\]
This makes \(t\) an injection of the entire \(r\)-cube into itself, hence a bijection. Summing the inequality over all pairs shows equality everywhere. Finally a Hamming isometry of a binary cube consists of a translation (individual coordinate complements) followed by a coordinate permutation: after translating to fix zero, it permutes unit vectors, and distances to zero and those unit vectors recover every bit. Therefore all new words result from a single such isometry on the punctured positions. This proves both claims.

## Finite verification

The companion script reproduces quadratic Kerdock examples and checks all cross-coset distances using affine differences, all pattern class sizes, the claimed row and column degree bound, and connectivity of complementary-pattern graphs for one fixed basis paired with every other basis. It was executed locally with these results (columns: input dimension, puncture size, number of bases, pattern-pair checks, minimum degree):

- 6, 2, 32, 496, 12.
- 8, 3, 128, 8128, 24.

The general proof does not depend on this finite check. No Lean certificate or priority claim.

## Remaining obstacle

This excludes any construction that changes fewer than \(n/2\) affinely independent positions of a Reed–Muller-coset Kerdock code, and any two positions of an arbitrary self-complementary code in dimension at least six. It does not give the code requested by Carlet or rule out arbitrary codes with the parameters. At the boundary \(r=n/2\), the spectral gap argument becomes non-strict; dependent coordinate labels and unrelated codes are also outside the theorem. Do not count CAR-13.3.15 as solved.

Credit: the original question is [Carlet, chapter 13, §13.3, item 15](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=517). The orthogonal-basis reduction and earlier one-coordinate theorem are in [Round 22](ROUND-22.md) and [Round 46](ROUND-46.md); the connection between Kerdock codes and real mutually unbiased bases is classical (Kantor–Williams). The additional mechanism is the restricted Hadamard singular-value bound and recovery of the punctured Hamming cube from its distance edges.
