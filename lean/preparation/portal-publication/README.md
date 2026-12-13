# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Prochno–Strzelecki Conjecture on Kolmogorov Numbers of Schatten Class Embeddings

## Original statement

    For every pair of exponents $0<q\le 1$ and $q\le p\le\infty$, does there exist a constant $c_{p,q}>0$ depending only on $p$ and $q$ such that, for every positive integer $N$ and every integer $1\le n\le N^2$, the identity embedding satisfies the following bound?
    $$
    d_n(S_p^N\hookrightarrow S_q^N)\ge c_{p,q}
    \left(\max\left\{1,\frac{N^2-n+1}{N}\right\}\right)^{1/q-1/p}.
    $$

## Source or original work

    Joscha Prochno and Michał Strzelecki, Approximation, Gelfand, and Kolmogorov numbers of Schatten class embeddings, March 2021 preprint. Page ten, subsection one point three, Conjecture one point five.

## Definitions and assumptions

    Let $S_r^N$ be the space of all real $N\times N$ matrices with the unnormalized Schatten gauge. For finite $r>0$, set $\|A\|_{S_r}=(\sum_{j=1}^N\sigma_j(A)^r)^{1/r}$, where $\sigma_j(A)$ are the singular values. At $r=\infty$, use the Euclidean operator norm and the convention $1/\infty=0$.
    
    For the identity embedding, its Kolmogorov number is
    $$
    d_n(S_p^N\hookrightarrow S_q^N)
    = \inf_{\substack{F\le\mathbb R^{N\times N}\\\dim_{\mathbb R}F<n}}
      \ \sup_{\|A\|_{S_p}\le 1}\ \inf_{B\in F}\|A-B\|_{S_q},
    $$
    where $F$ ranges over real linear subspaces.
