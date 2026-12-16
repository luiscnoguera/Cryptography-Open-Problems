# An eight-bit permutation extending the six-bit witness

**Luis Noguera.** I found a bijection \(P:\mathbb F_2^8\to\mathbb F_2^8\) of differential uniformity exactly six that retains the [CAR-13.6.19 witness](../../solutions/ours/CAR-13.6.19/README.md) on a specified subspace. In byte notation, for \(0\le x<64\) the high nibble of \(P(x)\) is exactly \(H(x)\), where \(H\) is that \(6\to4\) witness. These 64 restrictions are imposed simultaneously on one permutation. The low nibble is chosen along with the other 192 rows.

The construction is a finite constrained search with a reproducible certificate. It is not a theorem for arbitrary dimensions or arbitrary \(6\to4\) maps. Six is not the best known differential uniformity for unrestricted eight-bit permutations; ordinary inversion is 4-uniform [by Nyberg's result](https://users.ics.aalto.fi/knyberg/publications/diffuni.pdf#page=8). The point here is **extension with a prescribed restriction**, not a better standalone cipher.

## Exact witness and verification

The [byte table](permutation.hex) lists entries in increasing input order. [Run the independent verifier](check.js) with Node.js. It verifies that the table is a permutation, that all 64 nibble constraints hold, and that all 65,280 nonzero-direction differential entries have the following counts:

| Entry value | Number |
|---:|---:|
| 0 | 39,164 |
| 2 | 20,364 |
| 4 | 4,980 |
| 6 | 772 |

For example \(P(x)\mathbin{\oplus}P(x\mathbin{\oplus}1)=140\) exactly at \(x=70,71,222,223,252,253\). The vectorial nonlinearity of this particular permutation is 98 (maximum absolute nontrivial Walsh coefficient 60); I make no optimality or production-security claim about it.

## What was reused

As in the smaller example, count unordered pairs with prescribed input and output differences. For each nonzero \(a\), the unordered pairs \(\{x,x\oplus a\}\) partition the inputs, and each contributes two to a differential entry. I searched over permutations subject to the 64 fixed high nibbles and penalized a bin exactly when it collected four or more such pairs. A swap touches only the pairs incident to its two inputs, so the counts can be updated locally without recomputing the table. The [deterministic search replay](search.js) starts from a seeded completion, uses only swaps preserving the constraints, and returns a witness when its penalty reaches zero. The exhaustive verifier does not depend on the search.

For the separate \(8\to6\) problem, the original two-coordinate quotient test did not succeed on the three APN monomial graphs \(x^3,x^9,x^{57}\) in \(\mathbb F_{256}\). I checked all suitable 2-planes up to the scaling symmetry \((x,y)\mapsto(sx,s^d y)\); each had a whole translate in the graph's pair-sum set. Thus these three APN graphs do not work through that particular quotient method, even after a coordinate change. This is not a nonexistence result for \(8\to6\).

As a separate exact check, projecting this particular 8-bit permutation to six bits was also insufficient: across all 10,795 two-dimensional output kernels the smallest resulting uniformity was 14 (attained for nine kernels). This is a result about this permutation only.

For a production-oriented reading of what this example does and does not establish, see [Cryptographic design guardrails](DESIGN-GUARDRAILS.md).
