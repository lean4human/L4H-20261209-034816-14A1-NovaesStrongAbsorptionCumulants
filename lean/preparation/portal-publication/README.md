# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Novaes’s strong-absorption cumulant conjecture for Wigner time delay

## Original statement

    Let $M\ge 1$ be the number of channels. Consider a chaotic cavity with perfect coupling, uniform absorption and broken time-reversal symmetry ($\beta=2$). Measure delays in units of the classical dwell time $\tau_d$ and let $\gamma=\tau_d/\tau_a>0$, where $\tau_a$ is the absorption time. In Novaes’s convention $Q=(I_M-SS^\dagger)/\gamma$. In the finite-channel random-matrix law, the inverse proper delays are $\gamma+x_i$. Use the probability law on $x_i\ge 0$ and $0\le y_j\le\gamma$ with density proportional to
    $$
    \exp\!\left[-M\left(\sum_{i=1}^M x_i+\sum_{j=1}^M y_j\right)\right]\Delta(x)^2\Delta(y)^2\prod_{i,j=1}^M(\gamma+x_i-y_j).
    $$
    Here $\Delta(z)=\prod_{i<j}(z_j-z_i)$ and $\mathbb{E}_\gamma$ denotes expectation under this normalized law. The Wigner time delay and its $n$th cumulant are
    $$
    \tau_W=M^{-1}\operatorname{Tr}(Q)=M^{-1}\sum_{i=1}^M(\gamma+x_i)^{-1},\qquad
    k_n(\gamma)=\left.\frac{d^n}{dt^n}\log \mathbb{E}_\gamma[e^{t\tau_W}]\right|_{t=0}.
    $$
    Prove the conjectured expansion for each fixed $M\ge 1$ and each integer $n>1$ as $\gamma\to+\infty$:
    $$
    (-1)^n k_n(\gamma)
    =\frac{(n-1)!}{M^{2n-2}\gamma^{2n}}
    -\frac{(2n-1)n(n-1)!}{M^{2n-2}\gamma^{2n+1}}
    +O\!\left(\gamma^{-(2n+2)}\right).
    $$
    The remainder means that for each pair $(M,n)$ there exist $C$ and $\gamma_0>0$ such that the absolute error after subtracting the two displayed terms from $(-1)^n k_n(\gamma)$ is at most $C/\gamma^{2n+2}$ for every $\gamma\ge\gamma_0$.

## Source or original work

    Marcel Novaes, Time delay statistics for chaotic cavities with absorption, arXiv:2305.18235v1 (2023), §5, p. 7, Eq. (58). Section 1 defines the normalized trace and the absorption parameter, and §2 fixes the unit of time. The probability law comes from Grabsch, reference [26] in Novaes.

## Definitions and assumptions

    $M$ is a positive integer and $n$ is an integer at least two. The model has perfect coupling, uniform absorption and $\beta=2$. The limit varies $\gamma>0$ with $M$ and $n$ fixed. Both the bound constant and the threshold may depend on $M$ and $n$.
