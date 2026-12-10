# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Evans–Francis–Jones Conjecture 4 on the Katz cut-off limit for path graphs

## Original statement

    Let $P_n$ be the path on vertices $1,\ldots,n$, with adjacency matrix $A_n$. For $0<\alpha<1/2$, set $K_n(\alpha)=(I-\alpha A_n)^{-1}-I$ and define
    $$p_{n,1}(\alpha)=\min_{1\le i\le n-1}K_n(\alpha)_{i,i+1}-\max_{1\le i\le n-2}K_n(\alpha)_{i,i+2}.$$
    A cut-off value is a root of $p_{n,1}$ in $(0,1/2)$. Theorem 19 with $j=1$ supplies a root in $(1/\sqrt{5},1/2)$ for every integer $n\ge 6$.
    
    Conjecture 4 asserts that for every sequence $(\alpha_n)$ of cut-off values, $\alpha_n>1/\sqrt{5}$ for every $n\ge 6$ and $\lim_{n\to\infty}\alpha_n=1/\sqrt{5}$.

## Source or original work

    Emily J. Evans, Amanda E. Francis, and Rebecca D. Jones, Katz similarity index comparisons, arXiv:2509.02874v1 (2025). §4.2, p. 17, Conjecture 4 (also stated in §1, p. 3). The cut-off is defined on p. 16 following Theorem 19.

## Definitions and assumptions

    The root conditions $0<\alpha_n<1/2$ and $p_{n,1}(\alpha_n)=0$ are required for all $n\ge 6$. The sequence may take arbitrary real values for $n<6$. Lean uses zero-based vertex indices.
