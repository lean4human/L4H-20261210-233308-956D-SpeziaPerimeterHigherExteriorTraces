# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Spezia’s higher exterior trace conjecture for the perimeter matrix

## Original statement

    For each positive integer $n$, let $M(n)$ be the $n\times n$ matrix with entries
    $$
    M(n)_{ij}=
    \begin{cases}
    ij & \text{if } i<3 \text{ or } j<3,\\
    2(i+j)-4 & \text{if } i\ge 3 \text{ and } j\ge 3,
    \end{cases}
    \qquad 1\le i,j\le n.
    $$
    
    Is the following identity true for every integer $k>2$?
    $$
    \operatorname{tr}\!\left(\bigwedge\nolimits^k M(n)\right)=0.
    $$

## Source or original work

    Stefano Spezia, OEIS A330700. See COMMENTS, the second statement in the Conjectures block.

## Definitions and assumptions

    Use one-based indices and regard $M(n)$ as an endomorphism of $\mathbb{C}^n$. For $k>n$, the exterior power acts on the zero-dimensional space and its trace is zero.
