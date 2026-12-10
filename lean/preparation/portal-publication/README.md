# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cuntz’s integral Fourier matrix question on zero-free columns (Section 7, Question (5))

## Original statement

    Let $n\ge 1$. An integral Fourier matrix of dimension $n$ is a matrix $s=(s_{ij})\in\mathbb{Z}^{n\times n}$ for which there exist positive real numbers $d_1,\ldots,d_n$ satisfying the following conditions (indices range from $1$ to $n$).
    
    1. $s_{i1}=1$ for every $i$, and $\det(s)\ne 0$.
    2. $ss^{\mathsf T}=\operatorname{diag}(d_1,\ldots,d_n)$.
    3. $\sqrt{d_j}\,s_{ij}=\sqrt{d_i}\,s_{ji}$ for every $i,j$, with positive square roots.
    4. For every $i,j,\ell$, the structure constant $N_{ij\ell}=\sum_{r=1}^n s_{ri}s_{rj}s_{r\ell}/d_r$ is an integer.
    
    Does there exist an integral Fourier matrix of some positive dimension and a column $k$ such that
    $$
    (\forall i,\ s_{ik}\ne 0)\quad\land\quad(\exists i,\ s_{ik}\ne 1\ \land\ s_{ik}\ne -1)?
    $$
    The formal target is this existential assertion.

## Source or original work

    Michael Cuntz, Integral modular data and congruences, arXiv:math/0611233v2 (3 June 2008), DOI 10.1007/s10801-008-0139-y. §7, Question (5), arXiv p. 21 (journal p. 380). Definition 4.1(1)–(4), arXiv pp. 8–9, and the positive square-root convention in Definition 3.1, pp. 3–4.

## Definitions and assumptions

    The dimension $n$ is any positive integer. The four defining conditions above apply to $s$, with $d_i$ fixed by the diagonal of $ss^{\mathsf T}$ and $\sqrt{d_i}>0$. Structure constants may be positive, zero, or negative. The question concerns integral Fourier matrices as in Definition 4.1(1)–(4).
