# CAR-13.5.5: Exact maximum resiliency at optimal immunity

**Author: Luis Noguera.**

For every $n\ge1$, put $e=\lceil n/2\rceil$. With the explicit Laurent-polynomial formula for $R$ in the [shared proof](../ImmunityWalshProfiles.md), the exact answer is
\[
 \boxed{\displaystyle k_{\max}(n)=\sum_{k=1}^{n-1}\mathbf 1_{\{R(n,e,k)>0\}}.}
\]
The counts test vanishing of the necessary low-weight Walsh layers, while their inclusion-exclusion already restricts the functions to optimal immunity. Each condition is nested as $k$ grows; the degree-independent majority restriction guarantees the $k=0$ starting case. Hence the sum counts precisely the nonzero attainable levels. The same proof gives an attaining sign table by successive fixing of coordinates. The formula evaluates all dimensions by finite arithmetic; it is not a simple structural law for the extremum and does not claim the conjectural upper bound is attained in every dimension. No Lean certificate is claimed.
