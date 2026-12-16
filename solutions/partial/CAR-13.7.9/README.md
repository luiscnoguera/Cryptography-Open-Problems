# CAR-13.7.9: Exact minimum dimension under resilience and immunity constraints

**Author: Luis Noguera.**

[Round 33](../ROUND-33.md) gives the explicit exact formula \(n_0(k,7)=\max(13,k+8)\) for all \(k\ge0\), as well as \(n_0(1,9)=17\) and \(n_0(1,10)=19\). The general two-parameter question remains partial.

Let $e,k$ be positive integers. Write $R(n,e,k)$ for the explicit low-frequency coefficient sum in the [shared proof](../ImmunityWalshProfiles.md); define it to be zero if $k\ge n$ since a sign vector cannot have all Walsh coefficients zero. Put $H=2e-1+k$. Then the answer is
\[
 \boxed{\displaystyle
 n_0(k,e)=1+\sum_{n=1}^{H-1}\prod_{j=1}^n
            \mathbf 1_{\{R(j,e,k)=0\}}.}
\]
This is an exact finite-arithmetic characterization, not a closed asymptotic formula for the locality trade-off.

For the endpoint take majority on $2e-1$ bits and add the parity of $k$ new independent bits. The majority part is balanced, so its Walsh support has no zero vector. The parity part shifts the weight of every nonzero Walsh coefficient by exactly $k$. Thus the sum is at least $k$-resilient. For any nonzero annihilator, choose a fixing of the $k$ new bits on which it remains nonzero; the restriction is an annihilator of majority or its complement and has degree at least $e$. The immunity is at least $e$, as required. Therefore at least one target count is positive by $H$. The products in the formula equal one exactly until the first dimension with a positive count. This proof does not require monotonicity in $n$. The first positive count can also be used to construct an attaining truth table via the shared restriction procedure.

I credit the prior locality-bound and trade-off studies, in particular [*On the algebraic immunity–resiliency trade-off*](https://eprint.iacr.org/2021/649), for the majority/parity construction and bounds. The addition here is the exact coefficient evaluation of the entire range. No Lean certification is claimed.
