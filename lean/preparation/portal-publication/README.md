# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chen–Kato–Brandão Conjecture III.1 on the completely contractive data-processing inequality for conditional mutual information

## Original statement

    Let $\mathcal E:C\to C'$ be a finite-dimensional completely positive trace-preserving channel with a finite Kraus representation $\mathcal E(X)=\sum_i K_i X K_i^\dagger$, where $\sum_i K_i^\dagger K_i=I_C$. Its correctable algebra on the whole input system $C$ is
    $$
    \mathcal A(\mathcal E)=\operatorname{Alg}\{O\in\mathcal B(C):[O,K_i^\dagger K_j]=0\text{ for all }i,j\}.
    $$
    For a tripartite density operator, set $I(A:C\mid B)_\rho=S(\rho_{AB})+S(\rho_{BC})-S(\rho_B)-S(\rho_{ABC})$, where $S$ denotes von Neumann entropy and the reduced states are partial traces.
    
    If $\mathcal A(\mathcal E)=\mathbb C I_C$, does there exist a real number $\eta<1$ such that, for every pair of finite-dimensional auxiliary systems $A,B$ and every density operator $\rho_{ABC}$,
    $$
    I(A:C'\mid B)_{(\mathrm{id}_{AB}\otimes\mathcal E)(\rho_{ABC})}\le \eta I(A:C\mid B)_\rho
    $$
    holds?

## Source or original work

    Chi-Fang (Anthony) Chen, Kohtaro Kato, Fernando G. S. L. Brandão, Matrix Product Density Operators: when do they have a local parent Hamiltonian?, arXiv:2010.14682v3 (13 May 2023), § III.C, Conjecture III.1, Eq. (45), p. 16. See Eq. (1), p. 4, and Eq. (22), p. 11, for definitions.

## Definitions and assumptions

    The input and output dimensions of the channel may differ. The Kraus normalization and scalar whole-input correctable algebra are the channel hypotheses. A state is a positive semidefinite operator of trace one, including singular states. The coefficient $\eta$ may depend on $\mathcal E$ and must work simultaneously for all dimensions of $A,B$ and all input states. The paper uses base-two entropy. The Lean target uses natural logarithms, multiplying both sides by the same positive factor $\log 2$.
