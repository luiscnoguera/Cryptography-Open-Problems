# CAR-13.5.6: Exact maximum nonlinearity at optimal immunity

**Author: Luis Noguera.**

[Exact optimum in every even dimension](even-dimensions.md): \(2^{n-1}-2^{n/2-1}\), attained at optimal algebraic immunity. The odd-dimensional part remains open in the catalog. [Odd-dimensional lower bound and construction obstructions](odd-dimensions.md).

Let $e=\lceil n/2\rceil$ and evaluate $L$ by the [shared explicit polynomial](../ImmunityWalshProfiles.md). Then
\[
 \boxed{\displaystyle\operatorname{NL}_{\max}(n)=
    \sum_{j=1}^{2^{n-1}}\mathbf 1_{\{L(n,e,j)>0\}}.}
\]
Indeed each Laurent exponent is the whole Walsh spectrum, and the coefficient restriction for $L$ is exactly the condition that every affine distance be at least $j$. Those conditions are nested, and there exists a function of optimal immunity, so counting the positive tests recovers the maximum. The same rank-free coefficient method reconstructs an attaining truth table and can count the ties (subtract the counts at successive thresholds). This is an exact finite-arithmetic formula, not a claimed simple asymptotic description or a certificate in Lean.
