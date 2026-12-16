# CAR-13.6.11: A CAPN map that is neither AB nor a permutation

**Project proof: Luis Noguera.** [Carlet, §13.6, item 11](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=519).

The answer is yes. Over the field $K=\mathbb F_2[t]/(t^5+t^2+1)$, put $G(0)=0$ and $G(x)=x^{-1}$ for $x\ne0$. Then
$$H(x)=G(x)+x$$
is componentwise APN (CAPN), is not almost bent (AB), and is not a permutation since $H(0)=H(1)=0$.

## CAPN by a fourth-moment calculation

Write $N=|K|$ and $W_G(u,v)=\sum_x(-1)^{\operatorname{Tr}(ux+vG(x))}$. The CAPN condition is $\sum_u W_G(u,v)^4=2N^3$ for each $v\ne0$.

In any odd dimension, $G$ is APN. For a nonzero shift $a$, the derivative at $x=0,a$ is $a^{-1}$. For $x\notin\{0,a\}$, solving $G(x)+G(x+a)=b$ amounts to solving $b x(x+a)=a$. It has at most two roots; the exceptional value $b=a^{-1}$ would require $(x/a)^2+x/a=1$, which is impossible because the left side has trace zero and $\operatorname{Tr}(1)=1$.

Let $\delta(a,b)$ be the number of solutions of the derivative equation. Character orthogonality shows
$$\sum_{u,v}W_G(u,v)^4=N^2\sum_{a,b}\delta(a,b)^2.$$
Indeed, expanding counts ordered quadruples whose input sum and output sum both vanish; the two ordered pairs have common input difference $a$ and output difference $b$. For $a=0$ the contribution to the right-hand inner sum is $N^2$; for each $a\ne0$ it is $2N$, since all nonempty APN fibers have size two. The $v=0$ Walsh contribution is $N^4$. Thus the sum over $u$ and nonzero $v$ is $2N^3(N-1)$. Substituting $x=vy$ shows $W_G(u,v)=W_G(uv,1)$ when $v\ne0$, so all $N-1$ component sums are equal, and each is $2N^3$. Finally, $W_H(u,v)=W_G(u+v,v)$, so adding the identity preserves these sums.

## Not almost bent

In dimension five an AB map has Walsh entries $0$ or $\pm8$ for nonzero output components. But $W_H(0,1)=12$. For a reproducible exact check, label each field element by the integer encoding its five coefficients, with the constant coefficient in the lowest bit. The ten labels with $\operatorname{Tr}(x+G(x))=1$ are
$$6,8,10,14,19,20,22,25,29,30.$$
The other 22 contribute $+1$. These entries follow by reducing powers modulo $t^5+t^2+1$, using $G(x)=x^{30}$ for $x\ne0$ and $\operatorname{Tr}(z)=z+z^2+z^4+z^8+z^{16}$. The modulus has no linear factor and has remainder $1$ modulo the only irreducible quadratic $t^2+t+1$, so it is irreducible (a reducible quintic has a factor of degree at most two).

**Credit and scope.** I use the classical odd-dimensional inverse APN mapping and reconstruct the fourth-moment computation behind the observation of [Berger, Canteaut, Charpin and Laigle-Chapuy](https://doi.org/10.1109/TIT.2006.880036) that APN power permutations are CAPN. The project contribution is the explicit nonbijective witness and the checked non-AB coefficient. The witness is EA-equivalent to the inverse; the question does not ask for EA inequivalence to power maps. Written proof with an exact finite-field calculation; no new Lean certificate.
