# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s A391810 alternating first moment and its generating function

## Original statement

    For each positive integer $n$, define the endpoint and entries of row $n$ of OEIS A391810 by formal Laurent expansion at $x=0$.
    
    $$
    B_n=\left\lfloor\frac{n+1}{2}\right\rfloor^2,\qquad
    T(n,k)=[x^{-k}]\sum_{j\in\mathbb Z}x^j(1-x^j)^{n+j}
    \quad (0\le k\le B_n).
    $$
    
    Form the alternating first moment of the full row.
    
    $$
    A_n=-\sum_{k=0}^{B_n}(-1)^k k\,T(n,k).
    $$
    
    Paul D. Hanna conjectured the following ordinary generating function.
    
    $$
    \sum_{n\ge 1} A_n z^n=\frac{z(1-z+8z^2)}{(1+z)^2(1-2z)^2}.
    $$

## Source or original work

    Paul D. Hanna added Formula (6) to OEIS A391810 on December 21, 2025 (revision 2). Revision 39, dated February 3, 2026, records the row definition in Formula (1) and the conjecture in Formula (6).

## Definitions and assumptions

    The sum over $j\in\mathbb Z$ is coefficientwise in the formal Laurent field $\mathbb Q((x))$. Negative powers of $1-x^j$ use its multiplicative inverse in that field. For $n\ge 1$ the $j=0$ summand is zero. Each coefficient receives only finitely many contributions. The row sum includes both $k=0$ and $k=B_n$. The generating function is a formal power series in $z$ with coefficient zero at index zero. Its denominator is invertible because it has constant coefficient $1$.
