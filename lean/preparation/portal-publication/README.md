# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Constructing a zero-sum block obstruction in a specified abelian subgroup

## Original statement

    For the given pair $(G,H)$, construct a multiset $A$ of elements of $H$ with $|A|=|G|$ such that
    $$\prod_{a\in A}\pi(a)=1$$
    in the abelianization of $G$, and such that $A$ has no partition as a multiset into $[G:H]$ blocks $A_j$ for which every block has $|A_j|=|H|$ and $\prod_{a\in A_j}a=1$ in $H$.

## Source or original work

    Mohsen Aliabadi, A Nonabelian Twist on Differences of Bijections, second arXiv version dated June 26, 2026. Section Seven, Problem Seven dot Four, page seventeen.

## Definitions and assumptions

    Let $G$ be an arbitrary finite group and $H\leq G$ an abelian subgroup. Let $\pi:G\to G/[G,G]$ be the canonical projection to the abelianization. All multisets and products count occurrences with multiplicity.

## Source attribution

Authors: Mohsen Aliabadi

Location: Section Seven, Problem Seven dot Four, page seventeen.

Mohsen Aliabadi posed the construction and proved the subgroup partition criterion. The paper recalls Marshall Hall Jr.'s theorem on quotient realizability in finite abelian groups. For an abelian ambient group the theorem gives quotient realizability from the projected product condition, and the corollary then gives the required block partition. This refutes the universal existence reading of the construction.

Previous manuscript commit: `b2f747d5f94945a39a953ae679cdbed3b75718c7`

## 中文题面

对给定的 $(G,H)$，构造由 $H$ 中元素组成的多重集 $A$，使得 $|A|=|G|$ 且
$$\prod_{a\in A}\pi(a)=1$$
在 $G$ 的阿贝尔化中成立，并且 $A$ 无法按多重集划分成 $[G:H]$ 个块 $A_j$，使每一块都满足 $|A_j|=|H|$ 且在 $H$ 中有 $\prod_{a\in A_j}a=1$。
