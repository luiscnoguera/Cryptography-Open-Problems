# CAR-13.6.3: An ANF reconstruction of ten-bit APN examples

**Project reconstruction: Luis Noguera.** [Carlet, §13.6, item 3](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=518).

The APN constructions and the comparison to then-known families are due to [Chenmiao Shi, Jie Peng and Lijing Zheng (2025), Theorem 1 and Tables 1–2](https://doi.org/10.1587/transfun.2025EAL2001). I give an exact reconstruction in binary ANF and check APN and the differential spectra of the ortho-derivatives independently. The claim of inequivalence to older infinite families uses their published comparison, not a new exhaustive search over all APN maps.

Use $\mathbb F_{32}=\mathbb F_2[T]/(T^5+T^2+1)$ and $X=\mathbb F_{32}^2$. The modulus has no linear factor and its remainder modulo the unique irreducible quadratic $T^2+T+1$ is one, so it is irreducible. For $k=2,3,4$, let $q=2^k$, $S_k(v)=\sum_{i=0}^{k-1}v^{2^i}$. The published examples can be represented by
$$F_k(x,y)=\left(x^{q+1}+xy^q+y^{q+1}+S_k(xy),\quad x^{q^2+1}+x^{q^2}y+y^{q^2+1}+S_k(xy+(xy)^q)\right).$$

## Binary ANF data and verification

Encode the two field coordinates as consecutive five-bit blocks, constant coefficient first; thus output label $u+32v$ means $(u,v)$. Let $e_i$ denote the unit vector for bit $i$, indexed from 0. There is no constant term; the linear coefficient at $i$ is $F_k(e_i)$, and the coefficient at $i<j$ is $F_k(e_i+e_j)+F_k(e_i)+F_k(e_j)$. These recover the ANF exactly because all displayed field terms have degree at most two in binary coordinates. The quadratic coefficient lists below use lexicographic order of pairs $(i,j)$.

- k=2: linear coefficients 33, 613, 273, 415, 332, 33, 613, 273, 415, 332.
  Quadratic coefficients 818, 201, 870, 651, 33, 822, 217, 844, 646, 240, 168, 158, 4, 561, 568, 65, 455, 730, 685, 16, 712, 396, 585, 391, 957, 42, 233, 147, 187, 975, 13, 345, 810, 114, 858, 818, 201, 870, 651, 240, 168, 158, 730, 685, 957.

- k=3: linear coefficients 33, 282, 323, 843, 453, 33, 282, 323, 843, 453.
  Quadratic coefficients 207, 671, 86, 946, 32, 27, 2, 50, 4, 674, 574, 522, 212, 387, 831, 703, 476, 817, 900, 669, 413, 837, 527, 210, 710, 100, 129, 318, 561, 175, 950, 982, 854, 617, 113, 207, 671, 86, 946, 674, 574, 522, 817, 900, 710.

- k=4: linear coefficients 33, 851, 104, 364, 170, 33, 851, 104, 364, 170.
  Quadratic coefficients 505, 998, 731, 596, 33, 640, 928, 161, 704, 71, 965, 324, 889, 113, 918, 39, 746, 566, 149, 70, 977, 172, 996, 761, 221, 634, 994, 466, 517, 291, 148, 942, 620, 510, 570, 505, 998, 731, 596, 71, 965, 324, 566, 149, 221.

For each nonzero $a$, form the ten columns $F_k(a+e_i)+F_k(a)+F_k(e_i)$. Gaussian elimination over $\mathbb F_2$ gives rank nine in every direction; hence each nonempty derivative fiber has size two. The unique nonzero vector in the orthogonal complement of the image is $\pi_k(a)$. Set $\pi_k(0)=0$. Counting $\pi_k(x+a)+\pi_k(x)$ for all $(a,x)$ with $a\ne0$ gives the following histograms (zero means a derivative value not attained):

| k | Number of cells of multiplicities 0, 2, 4, 6, 8, 10, 12 |
|---:|---|
| 2 | 631911, 323421, 78495, 11775, 1725, 210, 15 |
| 3 | 632286, 322566, 78540, 12675, 1320, 165, 0 |
| 4 | 636591, 316371, 78720, 13740, 1935, 165, 30 |

The spectra distinguish the three examples from each other by the ortho-derivative CCZ invariant for quadratic APN maps, due to Canteaut, Couvreur and Perrin. The source paper compares its spectra with the earlier infinite families in dimension ten. That is the scope of the novelty comparison, not a claim that this project discovered these examples or that the paper classifies all ten-bit APN functions.

**Verification scope.** Exact binary ANF reconstruction, 1,023 derivative ranks and the ortho-derivative differential spectrum for each example; the older-family comparison is explicitly credited to the source. No Lean certification is claimed.
