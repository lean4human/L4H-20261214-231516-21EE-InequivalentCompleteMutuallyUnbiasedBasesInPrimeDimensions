# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Inequivalent complete sets of mutually unbiased bases in prime dimensions

## Original statement

    Does there exist a prime $p$ for which $\mathbb{C}^{p}$ has two inequivalent complete sets of mutually unbiased bases?
    
    Write $B=(B_{b,i})$ and $C=(C_{b,i})$ for the two indexed families. They are equivalent when there exist one unitary or antiunitary map $T$ on $\mathbb{C}^{p}$, a permutation $\pi$ of the basis labels, a permutation $\sigma_b$ of the vector labels for each basis $b$, and phases $\lambda_{b,i}\in\mathbb{C}$ with $|\lambda_{b,i}|=1$, such that
    $$
    C_{\pi(b),\,\sigma_b(i)}=\lambda_{b,i}\,T(B_{b,i})
    \qquad\text{for every } b,i.
    $$
    A positive answer supplies such a prime and two complete families for which no such transformation exists. A negative answer establishes equivalence for every pair of complete families in each prime dimension.

## Source or original work

    Daniel McNulty and Stefan Weigert, Mutually Unbiased Bases in Composite Dimensions – A Review, arXiv version two, 2026. Problem Ten dot Thirteen in subsection Ten dot Three, page seventy-nine.

## Definitions and assumptions

    In each family, the basis label $b$ runs from $0$ to $p$, and the vector label $i$ runs from $0$ to $p-1$. Each of its $p+1$ bases is an orthonormal basis of $\mathbb{C}^{p}$ with the standard Hermitian inner product. For any distinct bases in the same family and every pair of vectors $u,v$ drawn from those bases, require $|\langle u,v\rangle|^{2}=1/p$.
