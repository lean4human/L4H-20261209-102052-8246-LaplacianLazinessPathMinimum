# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mohan–Tamon–Xu–Zhan’s Path-Minimum Question for Laplacian Laziness

## Original statement

    For every positive integer $n$ and every simple unweighted graph $G$ on $n$ vertices, does $\operatorname{tr}(\widehat M_{P_n})\le\operatorname{tr}(\widehat M_G)$ hold?

## Source or original work

    Amulya Mohan, Christino Tamon, Yichi Xu and Hanmeng Zhan, Laziness of Quantum Walks on Graphs, arXiv:2608.20739v1 (2026). §8(ii), printed and PDF p. 46. The average mixing matrix and laziness are defined in §1, p. 2.

## Definitions and assumptions

    Let $n\ge 1$ and let $G$ be any simple unweighted graph on $n$ vertices. Write $L_G=D_G-A_G$ for its real Laplacian, where $D_G$ is the diagonal degree matrix and $A_G$ is the adjacency matrix. For each distinct eigenvalue $\lambda$ of $L_G$, let $E_\lambda$ be the orthogonal projector onto the full $\lambda$-eigenspace. With $\circ$ denoting the entrywise product, set
    $$
    \widehat M_G=\sum_\lambda E_\lambda\circ E_\lambda,
    \qquad
    \operatorname{tr}(\widehat M_G)=\sum_{v\in V(G)}\sum_\lambda(E_\lambda)_{vv}^{2}.
    $$
    The trace is the paper’s Laplacian laziness. The graph $G$ may be disconnected. The path $P_n$ has $n$ vertices with edges between consecutive vertices.
