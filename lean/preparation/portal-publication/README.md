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

## Source attribution

Authors: Joscha Prochno, Michał Strzelecki

Location: Page ten, subsection one point three, Conjecture one point five. 第十页，第一节第三小节，猜想一点五。

Joscha Prochno and Michał Strzelecki posed the lower bound and obtained the matching upper bound and restricted lower estimates. Trureturing later proved the lower bound over the full conjectured range.
Joscha Prochno 和 Michał Strzelecki 提出了该下界，并给出了匹配的上界以及受限范围内的下界。Trureturing 随后证明了猜想全部范围内的下界。

Previous manuscript commit: `258bebe8e44bf436877a99aa118bc4d30135920b`

## 中文题面

对每一组满足 $0<q\le 1$ 和 $q\le p\le\infty$ 的指数，是否存在仅依赖于 $p$ 和 $q$ 的常数 $c_{p,q}>0$，使得对每个正整数 $N$ 和每个满足 $1\le n\le N^2$ 的整数 $n$，恒等嵌入都满足以下下界？
$$
d_n(S_p^N\hookrightarrow S_q^N)\ge c_{p,q}
\left(\max\left\{1,\frac{N^2-n+1}{N}\right\}\right)^{1/q-1/p}.
$$
