# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Tebni’s prime and power-of-two row divisibility conjectures for OEIS A341724

## Original statement

    Define the entries of the triangle by
    $$
    T(n,k)=n![x^n]\frac{x^k}{k!\bigl(1-2\sinh(-x)\bigr)}.
    $$
    
    Prove both of Tebni’s conjectures.
    
    1. For every prime $p$ and every $0<k<p$, the coefficient $T(p,k)$ is an integer divisible by $p$.
    2. For every $m\ge 0$, put $n=2^m$. For every $0\le k<n$, the coefficient $T(n,k)$ is an integer divisible by $n$.

## Source or original work

    Mélika Tebni, OEIS A341724, both conjectures in COMMENTS and the column exponential generating function in FORMULA, September 4, 2023.

## Definitions and assumptions

    All indices and exponents are natural numbers, including zero. The notation $[x^n]$ extracts the ordinary coefficient of $x^n$. Take the inverse in the ring $\mathbb{Q}[[x]]$ of rational formal power series, with $\sinh x=\sum_{j\ge 0}x^{2j+1}/(2j+1)!$.
