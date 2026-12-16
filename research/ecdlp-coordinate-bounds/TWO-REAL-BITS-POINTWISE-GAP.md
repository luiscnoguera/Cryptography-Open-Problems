# Uniform pointwise gap for two literal x-coordinate bits at distinct centers

This is a classical two-query information bound, not an asymptotic computational hardness theorem. There is no attack or key-recovery implementation.

Let H=<P> have odd prime order N with N comparable to p, and a be uniform on Z/N with canonical parity sign h(a)=(-1)^a. Test (references to sign mean a value in {+1,-1}) f(a)=F(x([m](a-c)P)) and g(a)=G(x([n](a-d)P)), for c!=d and arbitrary nonzero m,n modulo N. F,G are signs associated to a canonical field-coordinate bit. A query at O gets any fixed sign. The second bit's multiplier, center, bit position and any output map can depend on the first answer, as long as each possible second center differs from the first. Assume the only information about a is the two responses and independent randomness.

**Theorem.** Any parity predictor in this model has success at most
~~~text
(3-sqrt(2))/2 + O(log^5(p)/sqrt(p)).
~~~
This bound is pointwise in the two multipliers and centers, without a normalization-height condition or averaging over offsets. For a least significant first x-bit the bound improves to 3/4 + O(log^5(p)/sqrt(p)). Neither bound asserts that the advantage tends to zero.

## 1. Reflect the first bit using the second invariant

Let R_d(a)=2d-a modulo N. Then g(R_d(a))=g(a). Moreover f(R_d(a))=f(a+2(c-d)), by negation symmetry around c. Hence evaluating the first bit at a and its reflected partner uses the *same* multiplier with distinct translates. This is the central point: the joint equidistribution needed below costs only a fixed rational degree, however large and unrelated m and n are.

Let mu be the mean of F over F_p. Let w(a)=h(a)h(R_d(a)). Its + and - sets each have interval indicators with boundedly many pieces in the canonical scalar representation. For f,f' = f o R_d, and either w sign, their joint sign counts differ by O(N e_p) from the product of the corresponding interval size and two independent signs of mean mu, where e_p=O(log^5(p)/sqrt(p)). Indeed, expand the field-coordinate bit indicators in additive characters; their normalized Fourier l1 norms are O(log^2 p). Expand the interval indicators over H with l1 norm O(log N). Every nonconstant linear combination of the two translated x-functions has polar degree at most four. Apply the twisted character-sum estimate of Kohel and Shparlinski with any subgroup character. The all-zero field frequency is the stated independent model. Excluding the at most two undefined coordinate inputs contributes O(1/N). The same one-coordinate argument gives E[h g]=O(e_p) and E[h f]=O(e_p), with no restriction on the individual multiplier.

## 2. Optimize before applying the character-sum estimate

For any real gamma in [-1,1],
~~~text
|E h f g| <= |E h (f-gamma) g| + |gamma| |E h g|.
~~~
Pair a with R_d(a) in the first expectation. Since g is invariant, its absolute value is at most the expected absolute value of the paired average of h(f-gamma). If w=+1 that average has absolute value |(f+f')/2-gamma|. If w=-1 it has absolute value |f-f'|/2. Under the independent sign model from Section 1, the two expectations are respectively
~~~text
C_+(gamma)=(1+mu^2)/2 - mu gamma + (1-mu^2)|gamma|/2
C_-       =(1-mu^2)/2.
~~~
The true weighted average is bounded by the larger of these values plus O(e_p), uniformly in the options. Choose gamma=0 for |mu|<=sqrt(2)-1 and gamma=sign(mu) for |mu|>=sqrt(2)-1. In the first range the larger bound is at most 2-sqrt(2). In the second range C_+=1-|mu| and C_-<C_+, again at most 2-sqrt(2). Thus
~~~text
|E h f g| <= 2-sqrt(2)+O(e_p).
~~~
For an x least significant bit, |mu|=1/p and gamma=0 gives 1/2+O(e_p). Without using that g is a genuine bit, the gamma=0 argument alone still works for *any* second invariant lookup table, since it does not use E[h g]. For a least significant first bit that relaxation is sharp up to the error: on each second-center orbit pick the lookup sign to match the sign of the paired h f average. This is an existence statement about arbitrary tables, not a short coordinate algorithm.

## 3. Two adaptive responses

If the second response on the f=+1 or f=-1 branch is respectively g_+,g_-, then a deterministic output sign is
~~~text
(1+f)/2 * (alpha_+ + beta_+ g_+) + (1-f)/2 * (alpha_- + beta_- g_-)
~~~
where each unary sign map has alpha,beta of absolute value at most 1. The constant and single-bit terms have h-correlation O(e_p), while the mixed coefficients have total absolute value at most 1. Apply Section 2 separately to g_+ and g_-; averaging over independent algorithm randomness does not change the bound. Success is one half plus one half the output's correlation with h.

The bound does not cover seeing the coordinates in full, and is only a gap from perfect prediction. Obtaining cancellation tending to zero for two actual bits with arbitrary slopes and distinct centers is still open in this proof. The new ingredient is the reflection pairing that puts the first bit and its reflected copy on a common scale, so that the character-sum input never sees the degree of either large scalar multiplier.

Credit: David Kohel and Igor Shparlinski, *On Exponential Sums and Group Generators for Elliptic Curves over Finite Fields*, https://www.i2m.univ-amu.fr/perso/david.kohel/pub/character.pdf (twisted subgroup character sums and interval Fourier norm). The pairing, centering optimization and adaptive deduction are written here. No historical priority claim and no Lean certificate.
