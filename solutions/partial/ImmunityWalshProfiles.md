# Exact Walsh-profile counting with an immunity constraint

**Author: Luis Noguera.**

This is a finite coefficient formula, not a closed asymptotic law or a practical large-dimension optimizer. It supplies one shared evaluation for Carlet §13.5, items 5–6, and §13.7, item 9.

Fix $V=\mathbb F_2^n$ and a requested algebraic immunity $e\ge1$. Let $\mathcal S$ be the inclusion-minimal nonempty supports of codewords in $RM(e-1,n)$. This family is prescribed by the known degree-$e-1$ evaluation code; discard duplicates and supports containing another nonempty support. A Boolean function has immunity at least $e$ if and only if it is not constant on any $D\in\mathcal S$. Indeed, an annihilator of $f$ or $1+f$ is exactly a nonzero polynomial with a support on which $f$ is constant. A low-degree support always contains an inclusion-minimal one.

For each $x\in V$ let $v_x=((-1)^{a\cdot x})_{a\in V}$, and use a Laurent variable $z_a$ for each $a$. Use a finite list of events indexed by $(D,\sigma)\in\mathcal S\times\{1,-1\}$: the sign $(-1)^{f(x)}$ is $\sigma$ throughout $D$. For a sublist $J$, put $P_J=0$ if two chosen events force different signs at any common point. Otherwise let $U_J$ be their union with forced sign vector $g_J$, and set
\[
 P_J(z)=
 z^{\sum_{x\in U_J}g_J(x)v_x}
 \prod_{x\notin U_J}\bigl(z^{v_x}+z^{-v_x}\bigr),\qquad
 P_{n,e}(z)=\sum_J(-1)^{|J|}P_J(z).
\]
This explicitly computes a full Walsh-profile enumerator from the smaller-degree code, with no immunity test on candidate degree-unrestricted tables. To prove it, expand a product for each consistent event sublist. Each term represents one completion of the sign vector, with exponent its Walsh vector. The total contribution of any completion is $(1-1)^b$ if it satisfies $b>0$ forbidden events, and one if it satisfies none. Consequently coefficients in the final polynomial count exactly the functions with immunity at least $e$. Coefficient extraction is finite; one may also restrict the Walsh variables to any selected mask set by setting all other variables to one before the computation.

Write $N=2^n$ and use these two operations on the explicit Laurent polynomial:
* $R(n,e,k)$ sums coefficients at exponents with $W(a)=0$ whenever $\mathrm{wt}(a)\le k$, including zero. This specializes to the constant coefficient in only those low-weight variables.
* $L(n,e,j)$ sums coefficients at exponents with $|W(a)|\le N-2j$ at every frequency $a$.

As a result $R$ counts functions of immunity at least $e$ and at least $k$-resiliency. The condition in $L$ is precisely nonlinearity at least $j$ by the affine-distance formula. The counts determine the extrema without iterating over functions satisfying unknown conditions. If an attaining truth table is needed, impose fixed signs one at a time: modify each $P_J$ by discarding inconsistencies with those signs and treating newly fixed points in the leading monomial. Follow any branch with the same positive target coefficient sum.

For even $n=2e$, a majority on $2e-1$ inputs with one ignored input is balanced and has optimal immunity: fixing the ignored coordinate on a nonzero annihilator is the restriction argument, and the general bound is $\lceil n/2\rceil$. The odd case is majority itself. Thus the extremum counts at $k=0$ and $j=0$ are never empty for the optimal immunity target.

This exact coefficient approach may cost substantially more than specialized methods in small dimensions. I do not infer asymptotics or individual security guarantees from it. I credit the [book's definitions and questions](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=518), Courtois–Meier and Meier–Pasalic–Carlet for the annihilator criterion, and the [separate algebraic-immunity/resiliency literature](https://eprint.iacr.org/2021/649) for structural bounds and constructions. This is not a Lean certificate.
