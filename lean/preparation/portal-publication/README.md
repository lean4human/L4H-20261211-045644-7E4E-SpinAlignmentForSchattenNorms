# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Spin alignment for all finite Schatten orders

## Original statement

    Given the family of states below, write the alignment operator as
    
    $$
    A(\rho)=\sum_{I\subseteq[n]}\mu_I\,\rho_I\otimes Q^{\otimes I^c}.
    $$
    
    Each factor acts on its designated tensor positions. Set $P=|q_1\rangle\langle q_1|$ and define the aligned tuple by $\rho_I^\star=P^{\otimes I}$ for every $I\subseteq[n]$.
    
    For every choice of the data below and every real $1\le p<\infty$, does
    $$
    \|A(\rho)\|_p\le \|A(\rho^\star)\|_p,\qquad
    \|X\|_p=\bigl(\operatorname{tr}|X|^p\bigr)^{1/p},
    \qquad |X|=(X^*X)^{1/2}
    $$
    hold?

## Source or original work

    Alhejji and Knill, Towards a resolution of the spin alignment problem. The paragraph following Theorem Four dot Seven on page twenty-three proposes extending the integer-order result to arbitrary Schatten orders. The alignment problem is defined on pages twelve and thirteen.

## Definitions and assumptions

    Let $d$ be a positive integer, let $n$ be a nonnegative integer, and set $[n]=\{1,\ldots,n\}$. Let $Q$ be a density operator on $\mathbb C^d$ and let $q_1$ be any unit eigenvector for the largest eigenvalue of $Q$. A density operator is positive semidefinite with trace one. Let $(\mu_I)_{I\subseteq[n]}$ be any probability distribution on the subsets of $[n]$. For each $I$, choose an arbitrary density operator $\rho_I$ on the tensor factors indexed by $I$, whose joint space is $\bigotimes_{i\in I}\mathbb C^d$. The complement $I^c$ is taken in $[n]$. An empty tensor product acts on the one-dimensional space $\mathbb C$. The same $Q$, $q_1$ and weights are fixed throughout the comparison.
