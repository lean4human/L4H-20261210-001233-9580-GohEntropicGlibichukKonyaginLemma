# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Goh’s entropic Glibichuk–Konyagin lemma conjecture (Conjecture 15)

## Original statement

    Is there an integer $k\ge 3$ such that, for every prime $p$ and every random variable $X$ taking values in $\mathbb{F}_p$, the following inequality holds for mutually independent copies $X_1,\ldots,X_k,X'_1,\ldots,X'_k$ of $X$?
    
    $$
    H\left(\sum_{i=1}^{k} X_iX'_i\right)\ge \min\bigl(2H(X),\log_2 p\bigr)-1.
    $$
    
    Here $H$ denotes Shannon entropy in bits and the sum and products are computed in $\mathbb{F}_p$. Prove or disprove the assertion.

## Source or original work

    Marcel K. Goh, On an entropic analogue of additive energy, Essential Number Theory 5 (2026), no. 2, 243–269, DOI 10.2140/ent.2026.5.243, arXiv:2406.18798v4 (31 March 2026). §6, Conjecture 15, equation (89), arXiv PDF p. 23. The binary logarithm convention is in §2, p. 4, immediately before Proposition F.

## Definitions and assumptions

    The law $\mu:\mathbb{F}_p\to[0,1]$ is arbitrary, with $\sum_{a\in\mathbb{F}_p}\mu(a)=1$. The joint law of the $2k$ copies is the product of their common law. For any law $\nu$ on $\mathbb{F}_p$, $H(\nu)=-\sum_{a\in\mathbb{F}_p}\nu(a)\log_2\nu(a)$, with $0\log_2 0=0$. The same integer $k$ must work for every prime and every law.
