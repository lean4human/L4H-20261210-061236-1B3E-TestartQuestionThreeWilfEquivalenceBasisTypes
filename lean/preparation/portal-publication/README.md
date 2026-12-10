# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does Wilf equivalence determine inversion sequence basis type? (Testart, Question 3)

## Original statement

    For a pattern $\rho$ of length $k$, write
    $$
    A_\rho(n)=\#\{\sigma\in I_n:\rho\not\preceq\sigma\}.
    $$
    A $\rho$-minimal inversion sequence is a Cayley permutation $\sigma\in I_n$ with $\rho\preceq\sigma$ for which there is no shorter Cayley inversion sequence $\tau$ with $\rho\preceq\tau\preceq\sigma$. Write $B_\rho(n)$ for the number of $\rho$-minimal inversion sequences of length $n$.
    
    With $m=\operatorname{mdd}(\rho)=\max_{1\le i\le k}(\rho_i-i+1)$, the inversion sequence basis type of $\rho$ is the ordered tuple
    $$
    \operatorname{ISBT}(\rho)=\bigl(B_\rho(k+m+j)\bigr)_{j=0}^{m}.
    $$
    Its entries count lengths from $k+m$ through $k+2m$, including zero entries in that range.
    
    For any two patterns $\rho$ and $\rho'$, suppose $A_\rho(n)=A_{\rho'}(n)$ for every $n\ge 0$, so that the patterns are Wilf-equivalent for inversion sequences. Must $\operatorname{ISBT}(\rho)=\operatorname{ISBT}(\rho')$? Prove or disprove the implication.

## Source or original work

    Benjamin Testart, On minimal pattern-containing inversion sequences, arXiv:2602.12130v2 (27 February 2026). §7, Question 3 and the preceding paragraph, printed p. 17. The basis type is defined in §5.2, printed p. 14.

## Definitions and assumptions

    A pattern is a nonempty Cayley permutation, a word whose set of values is $\{0,\ldots,M\}$ for some nonnegative integer $M$. Repeated values are allowed. Let $I_n$ be the set of inversion sequences of length $n$, namely integer sequences $\sigma$ with $0\le \sigma_i<i$ for $1\le i\le n$. The set $I_0$ contains the empty sequence.
    
    For a nonempty word $\tau$ of length $r$ and a word $\sigma$ of length $n$, write $\tau\preceq\sigma$ if there are positions $1\le i_1<\cdots<i_r\le n$ with $\tau_a\le\tau_b\iff\sigma_{i_a}\le\sigma_{i_b}$ for all $1\le a,b\le r$.
