# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lin’s operator Wielandt norm conjecture for complex matrices with invertible images

## Original statement

    Does Lin’s Conjecture 3.4 hold for every choice of complex matrices and map satisfying the assumptions below?
    $$
    \left\|\Phi(X^*AY)\,\Phi(Y^*AY)^{-1}\,\Phi(Y^*AX)\,\Phi(X^*AX)^{-1}\right\|_{\mathrm{op}}
    \leq \left(\frac{M-m}{M+m}\right)^2.
    $$

## Source or original work

    Minghua Lin, On an operator Kantorovich inequality for positive linear maps, arXiv:1212.5690v1 (22 December 2012). Journal version in J. Math. Anal. Appl. 402 (2013), 127–132, doi:10.1016/j.jmaa.2013.01.015. §3, p. 7, Conjecture 3.4, equation (3.8). Its hypotheses refer to Theorem 3.1 and the definition of 2-positivity on p. 6. Lin states the conjecture for bounded operators on a Hilbert space. The Lean target takes the finite-dimensional case on complex Hilbert spaces with both indicated inverses defined.

## Definitions and assumptions

    Quantify over all dimensions $n,k\in\mathbb N$, Hermitian $A\in M_n(\mathbb C)$, and real numbers $0<m\leq M$ with $mI_n\preceq A\preceq MI_n$ in the positive semidefinite order. Let $X,Y\in M_n(\mathbb C)$ be partial isometries with orthogonal ranges, so $XX^*X=X$, $YY^*Y=Y$, and $X^*Y=0$. Let $\Phi:M_n(\mathbb C)\to M_k(\mathbb C)$ be any complex-linear map with $\Phi(I_n)=I_k$ satisfying
    $$
    \begin{pmatrix}B&C\\ C^*&D\end{pmatrix}\succeq 0
    \quad\Longrightarrow\quad
    \begin{pmatrix}\Phi(B)&\Phi(C)\\ \Phi(C^*)&\Phi(D)\end{pmatrix}\succeq 0
    $$
    for all $B,C,D\in M_n(\mathbb C)$. Require $\Phi(Y^*AY)$ and $\Phi(X^*AX)$ to be invertible. The symbol $*$ denotes conjugate transpose and $\|\cdot\|_{\mathrm{op}}$ is the operator norm induced by the Euclidean vector norm on $\mathbb C^k$.
