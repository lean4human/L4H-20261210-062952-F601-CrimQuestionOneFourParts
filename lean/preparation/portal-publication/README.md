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

    Ina Bašić, Eric Gottlieb and Matjaž Krnc, CRIM: A Natural Game on Integer Partitions, arXiv:2606.16828v1 (15 June 2026). §5, Question 1, printed and PDF p. 17, “Which partitions consisting of four parts are losing?”

## Definitions and assumptions

    The row lengths are positive integers satisfying $a\ge b\ge c\ge d\ge 1$ with no upper bound. A move deletes any one row or any one column of the Young diagram and closes the gap to obtain another partition. Column deletion is row deletion in the conjugate partition followed by conjugation. Under normal play the player who has no legal move loses. Equivalently, a position is losing when its Sprague–Grundy value is $0$.
