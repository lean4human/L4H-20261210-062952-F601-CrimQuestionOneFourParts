# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Losing four-part positions in CRIM (Question 1)

## Original statement

    Which integer partitions with exactly four parts are losing positions in CRIM (Column-Row Impartial Merge)? The classification to establish is that $[a,b,c,d]$ is losing if and only if $a$ is even and at least one of the following holds.
    
    1. $d\ge 2$, and at least one of $b$ and $c$ is even.
    2. $d=c=1$, and $b$ is even or $b=1$.
    3. $d=1$, $c\ge 2$, and $b$ is odd.
    4. $d=1$, $c=2$, and either $b\ge 3$ or $a=2$.

## Source or original work

    Ina Bašić, Eric Gottlieb and Matjaž Krnc, CRIM: A Natural Game on Integer Partitions, arXiv:2606.16828v1 (15 June 2026). DOI 10.48550/arXiv.2606.16828. Question 1 in Section Five, Future Work, on page 17 in both the printed paper and the PDF. The authors ask, “Which partitions consisting of four parts are losing?” Trureturing supplied the four-case criterion stated here and proved its necessity and sufficiency in Lean for every nonincreasing quadruple of positive integers.

## Definitions and assumptions

    The row lengths are positive integers satisfying $a\ge b\ge c\ge d\ge 1$ with no upper bound. A move deletes any one row or any one column of the Young diagram and closes the gap to obtain another partition. Column deletion is row deletion in the conjugate partition followed by conjugation. Under normal play the player who has no legal move loses. Equivalently, a position is losing when its Sprague–Grundy value is $0$.

## Source attribution

Authors: Ina Bašić, Eric Gottlieb, Matjaž Krnc

Location: Question 1 in Section Five, Future Work, on page 17 in both the printed paper and the PDF. The authors ask, “Which partitions consisting of four parts are losing?”

Ina Bašić, Eric Gottlieb and Matjaž Krnc posed the classification question in the fixed preprint. Trureturing supplied the four-case criterion and its Lean proof in both directions for every nonincreasing quadruple of positive integers.

Previous manuscript commit: `9f0db38f39dcdbfdac2a069cf17693f597ee91ec`

## 中文题面

在 CRIM（列行无偏合并）游戏中，哪些恰有四项的整数分拆是必败局面？要证明的分类是，分拆 $[a,b,c,d]$ 必败当且仅当 $a$ 为偶数，且以下至少一项成立。

1. $d\ge 2$，且 $b,c$ 中至少有一个为偶数。
2. $d=c=1$，且 $b$ 为偶数或 $b=1$。
3. $d=1$，$c\ge 2$，且 $b$ 为奇数。
4. $d=1$，$c=2$，且 $b\ge 3$ 或 $a=2$。

## 中文来源说明

Ina Bašić、Eric Gottlieb 与 Matjaž Krnc，《CRIM: A Natural Game on Integer Partitions》，arXiv:2606.16828v1（2026 年 6 月 15 日）。DOI 为 10.48550/arXiv.2606.16828。第五节“未来工作”的问题 1，印刷页码和 PDF 页码均为第 17 页。原题问哪些恰有四项的整数分拆是必败局面。这三位论文作者提出分类问题。题面中的四类判据由 Trureturing 给出，其 Lean 证明涵盖全部非增排列的正整数四元组，并证明了必要性和充分性。
