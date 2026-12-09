# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nikolov’s conjecture on nonnegative Chebyshev expansions of snake polynomials

## Original statement

    Let $n\in\mathbb{N}$ and let $\mathcal P_n=\{p\in\mathbb R[x]:\deg p\le n\}$, with the zero polynomial included. Let $\mu:[-1,1]\to[0,\infty)$ be continuous, even and convex. Assume that there exists a nonzero $p\in\mathcal P_n$ satisfying $|p(x)|\le\mu(x)$ for all $x\in[-1,1]$.
    
    A polynomial $\omega\in\mathcal P_n$ is the oriented $n$th snake polynomial associated with $\mu$ if
    $$
    |\omega(x)|\le\mu(x)\qquad(x\in[-1,1]),
    $$
    and there are alternation points
    $$
    1\ge\tau_0>\tau_1>\cdots>\tau_n\ge-1,
    \qquad \omega(\tau_i)=(-1)^i\mu(\tau_i)\quad(0\le i\le n).
    $$
    
    Nikolov conjectures that for every such $n$, $\mu$ and $\omega$, there exist real numbers $a_0,\ldots,a_n\ge0$ such that
    $$
    \omega(x)=\sum_{k=0}^{n} a_k T_k(x),
    $$
    where $T_k$ is the Chebyshev polynomial of the first kind. Is this assertion true?

## Source or original work

    Geno Nikolov, “Snake polynomials with positive Chebyshev expansions,” in Liudmyla Kryvonos, Open problems on polynomials, their zero distribution and related questions: 2023, arXiv:2312.07754v1 (12 December 2023). Geno Nikolov’s contribution, PDF and printed p. 8, “Conjecture (G.N.)”; definition of the majorant, admissibility and snake conditions (a), (b) on p. 6.

## Definitions and assumptions

    All polynomials have real coefficients. The majorant's continuity, nonnegativity, evenness and convexity are on $[-1,1]$. Use the orientation with sign $+1$ at $\tau_0$ as in condition (b) of the source. The first-kind Chebyshev polynomials are defined by $T_0(x)=1$, $T_1(x)=x$ and $T_{k+2}(x)=2xT_{k+1}(x)-T_k(x)$. The displayed expansion is a polynomial identity.
