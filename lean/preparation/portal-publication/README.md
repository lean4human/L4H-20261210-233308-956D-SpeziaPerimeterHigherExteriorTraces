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

## Source attribution

Authors: Stefano Spezia

Location: OEIS A330700, COMMENTS, second statement in the Conjectures block (unpaginated).

Stefano Spezia proposed the conjecture in OEIS A330700. The Trureturing project gives a Lean proof in Higher exterior traces of the perimeter matrix.

Previous manuscript commit: `965f4a33abca85d544b3d2b2525a0448b07c138d`

## 中文题面

对每个正整数 $n$，令 $M(n)$ 为如下 $n\times n$ 矩阵
$$
M(n)_{ij}=
\begin{cases}
ij & \text{若 } i<3 \text{ 或 } j<3,\\
2(i+j)-4 & \text{若 } i\ge 3 \text{ 且 } j\ge 3,
\end{cases}
\qquad 1\le i,j\le n.
$$

下式是否对每个整数 $k>2$ 都成立？
$$
\operatorname{tr}\!\left(\bigwedge\nolimits^k M(n)\right)=0.
$$

## Mathematical value

The conjecture tests whether all characteristic polynomial coefficients associated with exterior powers above order two vanish.

## 中文价值说明

该猜想检验周长矩阵的特征多项式中与阶数严格大于二的外幂对应的系数是否全部为零。
