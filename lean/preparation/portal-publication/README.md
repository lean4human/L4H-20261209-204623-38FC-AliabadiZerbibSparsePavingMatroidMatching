# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Matching to a sparse paving matroid over a torsion-free abelian group (Aliabadi–Zerbib, Question 2.7)

## Original statement

    Under these hypotheses, must $M$ be matched to $N$? That is, for every ordered basis $(a_1,\ldots,a_n)$ of $M$, must there exist an ordered basis $(b_1,\ldots,b_n)$ of $N$ such that $a_i+b_i\notin E(M)$ for every $1\le i\le n$?

## Source or original work

    Mohsen Aliabadi and Shira Zerbib, Matchings in matroids over abelian groups, arXiv:2202.07719v3 (13 February 2024). Journal of Algebraic Combinatorics (2024), DOI 10.1007/s10801-024-01308-z. arXiv:2202.07719v3, §2, Question 2.7, p. 5. See §1.2, p. 2, for the matroid conventions, sparse paving and Definition 1.3(1)–(2).

## Definitions and assumptions

    Let $G$ be a torsion-free abelian group, written additively. Let $M$ and $N$ be finite loopless matroids on ground sets $E(M),E(N)\subseteq G$, of the same rank $n>0$. Assume $N$ is sparse paving, $0\notin E(N)$ and either $\lvert E(M)\rvert+1=\lvert E(N)\rvert$ or $\lvert E(M)\rvert=\lvert E(N)\rvert$. A rank-$r$ matroid is paving if each $(r-1)$-element subset of its ground set is independent. A matroid is sparse paving if it and its dual are both paving.
