# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A universal vertex in complementary diminished Sombor minimizers (Albalahi et al., Conjecture 4.1)

## Original statement

    For a finite simple graph $G$, let $d_G(v)$ be the degree of vertex $v$ and define the complementary diminished Sombor index by
    $$
    \operatorname{CDSO}(G)=\sum_{\{u,v\}\in E(G)}
    \frac{\sqrt{d_G(u)^2+d_G(v)^2}}{\max\{d_G(u),d_G(v)\}}.
    $$
    
    Prove or refute the following assertion. For every $n,\ell\in\mathbb{N}$ with $\ell\ge 1$, if a connected $n$-vertex simple graph $G$ of cyclomatic number $\ell$ minimizes $\operatorname{CDSO}$ among all connected $n$-vertex simple graphs of cyclomatic number $\ell$, then $G$ has a vertex adjacent to every other vertex.

## Source or original work

    Abeer M. Albalahi, Shibsankar Das, Akbar Ali, Jayjit Barman, and Amjad E. Hamza. On the hyperbolic Sombor index and its counterpart. Discrete Mathematics Letters 16 (2025), 108–115. DOI 10.47443/dml.2025.176. Section 4, Conjecture 4.1, CDSO-minimization branch, printed p. 115 (PDF p. 8).

## Definitions and assumptions

    Fix $n,\ell\in\mathbb{N}$ with $\ell\ge 1$. Compare only finite connected simple graphs with $n$ vertices and cyclomatic number $\ell$. The cyclomatic number is the minimum number of edges that must be deleted to make the graph acyclic.
