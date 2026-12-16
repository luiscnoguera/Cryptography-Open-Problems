# CAR-13.6.19: A differentially 6-uniform (6,4)-function

**Answer to the existence question: yes, already for \(n=6\).** This also proves that Nyberg's lower bound is tight for the pair \((6,4)\), a specific new entry for the classification problem CAR-13.6.20. This is not an all-\(n\) construction.

**Construction and verification: Luis Noguera.** I credit Claude Carlet for the question and the earlier projection approach, Kaisa Nyberg for the lower bound, the authors of the APN classification and Philippe Langevin's group for making the source tables available, and Picek, Knezevic, Jakobovic and Carlet for the earlier computational study. I am not claiming publication priority without a broader literature audit.

## An explicit witness

Take the hexadecimal lookup table below. Position \(x\), numbered from zero, is the six-bit input; the single digit at that position is the four-bit output. Products and differences in the verification are over \(\mathbb F_2\), so differences of encoded vectors are XOR.

```text
024d0e050adc42a7
037f87047c33e92e
0fd9301916843822
c29c756ff9490a89
```


For \(\delta_H(a,b)=\#\{x:H(x)\oplus H(x\oplus a)=b\}\), the complete distribution over the \(63\cdot16\) entries with \(a\ne0\) is:

| Count in an entry | Number of entries |
|---:|---:|
| 2 | 288 |
| 4 | 432 |
| 6 | 288 |

For example, at \(a=4,\ b=0\) the six solutions are \(0,4,35,39,59,63\). The following fully specifies the finite calculation proving the upper bound, not just spot-checking the lower bound:

```text
hist = [0,0,0,0,0,0,0]
for a = 1,...,63:
    count = [0,...,0]  (16 zeros)
    for x = 0,...,63:
        count[H[x] XOR H[x XOR a]] += 1
    for b = 0,...,15:
        require 2 <= count[b] <= 6 and count[b] is even
        hist[count[b]] += 1
require hist == [0,0,288,0,432,0,288]
```


[Reproduce the direct check and the independent graph check](check.js). The table is published as a finite mathematical witness, not a recommendation to use it in a cipher.

## How I found it: delete two coordinates only after changing the graph description

Let \(G\subset\mathbb F_2^{12}\) be the graph of a square APN map with six input bits. Its unordered pair sums from distinct points are all different. Write \(D\) for that set of \(2016\) differences. Choose subspaces \(K\subset V\) of dimensions 2 and 6 such that \(V\cap D=\varnothing\). In \(\mathbb F_2^{12}/K\) the image of \(G\) can be written as a graph because it contains exactly one point above each coset of \(V/K\). Each nonzero-input differential entry of that graph is twice the number of points of \(D\) in the corresponding affine coset of \(K\): each point counts one unordered pair. Consequently the differential uniformity is at most 6 exactly when no affine coset of \(K\) lies entirely in \(D\). The kernel check is independent of the eventual choice of input coordinates.

Use the third graph in the [archived 14-class table](https://langevin.univ-tln.fr/project/apn-6/apns/quad/32/ccz-6-6.txt), encoding \((x,F(x))\) as \(64x+F(x)\). I found \(K=\langle224,2107\rangle\) and \(V=\langle224,2107,1,6,8,16\rangle\). Append \(2,32,64,256,512,1024\) to get the full ordered basis. In that basis discard the two coordinates of \(K\), use the next four as output and the last six as input. This gives exactly the lookup table above. The graph check verifies the basis, distinct pair sums, \(V\cap D=\varnothing\), and the maximum of three pair sums in a \(K\)-coset; it reconstructs the direct witness bit for bit.

The general idea of projecting a square APN function is present in [Carlet and Alsalami's work](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=459). The project contribution here is the choice of nested subspaces after allowing a change of both input and output coordinates, plus the explicit witness. The [2018 search by Picek, Knezevic, Jakobovic and Carlet](https://research.tudelft.nl/en/publications/a-search-for-differentially-6-uniform-n-n-2-functions/) reported no \((6,4)\) example from its methods. The problem is stated in [Carlet, §13.6, item 19](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=519).

## Lean 4 verification

[The Lean certificate](../../../CryptoOpenProblems/SixUniformWitness.lean) verifies the table range, all 63 nonzero rows (1,008 entries), and that the value 6 is attained. It uses kernel `decide`, not native evaluation. [GitHub Actions run 49700364575](https://github.com/luiscnoguera/Cryptography-Open-Problems/actions/runs/49700364575) compiled the exact module at commit `7d4cbdc105bf80f92cef906c912eb03cc68dc733`; the printed representative row and attainment checks depend only on Lean's standard `propext`, not on `sorryAx`. The separate graph construction above is written and checked by the reference script, not formalized here.

Related: [an explicit 8→8 permutation with the prescribed 6→4 restriction](../../../research/eight-bit-extension/README.md). This is a separate extension, not a second answer to the catalog item.
