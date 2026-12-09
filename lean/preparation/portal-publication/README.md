# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Baio et al.’s fixed-marginal negativity conjecture for two qutrits, Eq. (27)

## Original statement

    On $\mathbb{C}^3\otimes\mathbb{C}^3$, let the two prescribed marginals be
    $$
    \rho_A=\operatorname{diag}(1-\lambda_1-\lambda_2,\lambda_1,\lambda_2),\qquad
    \rho_B=\operatorname{diag}(1-\mu_1-\mu_2,\mu_1,\mu_2).
    $$
    In the parameter region below, the candidate from Eq. (27) has the following form in the computational basis.
    $$
    \begin{aligned}
    |\phi\rangle&=\sqrt{1-\lambda_1-\lambda_2}\,|00\rangle
    +\sqrt{\mu_1}\,|11\rangle+\sqrt{\mu_2}\,|22\rangle,\\
    \sigma&=|\phi\rangle\langle\phi|
    +(\lambda_1-\mu_1)|10\rangle\langle10|
    +(\lambda_2-\mu_2)|20\rangle\langle20|.
    \end{aligned}
    $$
    Write $N(X)=\tfrac12(\|X^{\Gamma_B}\|_1-1)$ for the negativity. For every choice of the four parameters satisfying the stated conditions, does every density matrix $R$ with $\operatorname{Tr}_B R=\rho_A$ and $\operatorname{Tr}_A R=\rho_B$ satisfy $N(R)\le N(\sigma)$?

## Source or original work

    Giuseppe Baio, Dariusz Chruściński, Paweł Horodecki, Antonino Messina, and Gniewomir Sarbicki, Bounds on bipartite entanglement from fixed marginals, arXiv:1904.07650v2 (2019). Journal DOI 10.1103/PhysRevA.99.062312. arXiv:1904.07650v2, § IV, p. 7, last paragraph. The branch in § III.A is defined by Eqs. (24) and (27), p. 4, with matrix (30), p. 5. Negativity is Eq. (4), p. 1.

## Definitions and assumptions

    The four parameters are real and satisfy
    $$0\le\lambda_2\le\lambda_1\le 1-\lambda_1-\lambda_2,\qquad
    0\le\mu_2\le\mu_1\le 1-\mu_1-\mu_2,$$
    $$\mu_1+\mu_2\le\lambda_1+\lambda_2,\qquad
    \mu_1<\lambda_1,\qquad \mu_2<\lambda_2.$$
    A density matrix is positive semidefinite and has trace one. The map $\operatorname{Tr}_B$ traces out the second qutrit, and $\operatorname{Tr}_A$ traces out the first. In the product basis, the partial transpose on the second qutrit is $(X^{\Gamma_B})_{(i,j),(k,l)}=X_{(i,l),(k,j)}$. The trace norm $\|Y\|_1$ is the sum of the singular values of $Y$.
