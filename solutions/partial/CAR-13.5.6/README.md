# CAR-13.5.6: Exact maximum nonlinearity at optimal immunity

**Author: Luis Noguera.**

Let $e=\lceil n/2\rceil$ and evaluate $L$ by the [shared explicit polynomial](../ImmunityWalshProfiles.md). Then
\[
 \boxed{\displaystyle\operatorname{NL}_{\max}(n)=
    \sum_{j=1}^{2^{n-1}}\mathbf 1_{\{L(n,e,j)>0\}}.}
\]
Indeed each Laurent exponent is the whole Walsh spectrum, and the coefficient restriction for $L$ is exactly the condition that every affine distance be at least $j$. Those conditions are nested, and there exists a function of optimal immunity, so counting the positive tests recovers the maximum. The same rank-free coefficient method reconstructs an attaining truth table and can count the ties (subtract the counts at successive thresholds). This is an exact finite-arithmetic formula, not a claimed simple asymptotic description or a certificate in Lean.
