# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Choi matrix and trace criterion for a common normalized finite instrument

## Original statement

    Let $F_a$ be the completely positive map with Kraus operators $V_a^{\dagger}K_{a,m}U$, and define $F'_b$ from $(V'_b)^{\dagger}K'_{b,n}U'$ in the same way. Write $\operatorname{Choi}(F)$ for the canonical unnormalized Choi matrix with the output index first. Is the joint test
    $$\operatorname{Choi}(F_a)=\operatorname{Choi}(F'_{e(a)})\quad\text{for every }a,\qquad
    \sum_a\operatorname{Tr}(\operatorname{Choi}(F_a))=|A|$$
    equivalent to the existence of a normalized logical instrument $L$ from $A$ to $B$ and a bijection $f$ from the left records to its records with the following actual branch equations for every left record $a$ and every complex matrix $X$ on $A$?
    $$
    \begin{aligned}
    J_a(UXU^{\dagger})&=V_aL_{f(a)}(X)V_a^{\dagger},\\
    J'_{e(a)}(U'X(U')^{\dagger})&=V'_{e(a)}L_{f(a)}(X)(V'_{e(a)})^{\dagger}.
    \end{aligned}
    $$
    Here a subscript denotes the completely positive branch map of the indicated instrument. Require also that any normalized witness with its own record bijection satisfying the left equations alone has the same aligned logical branch maps on all complex input matrices.

## Source or original work

    loning, Trureturing issue 43628, December 2026, opening statement and verification checklist.

## Definitions and assumptions

    Let $I,O,I',O',A,B$ be finite types. The two ambient instruments $J,J'$ have complex Kraus operators $K_{a,m}$ and $K'_{b,n}$ from their respective inputs to their outputs. The visible records and hidden Kraus labels are finite. Each instrument satisfies $\sum_{a,m}K_{a,m}^{\dagger}K_{a,m}=\mathbf{1}_I$ or the corresponding primed identity. The ambient dimensions and hidden label counts may differ.
    
    Fix a bijection $e$ between the complete visible record sets, input isometries $U\colon\mathbb{C}^A\to\mathbb{C}^I$ and $U'\colon\mathbb{C}^A\to\mathbb{C}^{I'}$, and for every visible record the output isometries $V_a\colon\mathbb{C}^B\to\mathbb{C}^O$ and $V'_b\colon\mathbb{C}^B\to\mathbb{C}^{O'}$. The sets $A,B$ index the common logical input and output.
