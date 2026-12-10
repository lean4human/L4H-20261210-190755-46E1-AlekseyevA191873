# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alekseyev’s zero-main-diagonal Zarankiewicz conjecture (OEIS A191873)

## Original statement

    For every integer $n\ge 3$, consider the $n\times n$ matrices with entries in $\{0,1\}$. A rectangle of ones consists of four ones at the intersections of two distinct rows and two distinct columns. The rows and columns may be nonconsecutive.
    
    Let $D(n)$ be the largest number of ones attained by a matrix with no rectangle of ones and with every entry on the main diagonal equal to zero (A191873). Let $Z(n)$ be the largest number of ones attained by a matrix with no rectangle of ones, with arbitrary main diagonal (A072567). Let $K(n)$ be the least feasible count in A001197. Among integer counts satisfying $0\le k\le n^2$, take the least one for which every matrix with exactly $k$ ones has a rectangle of ones. Show that these extrema and the forcing count are attained and that
    $$D(n)=Z(n)=K(n)-1.$$

## Source or original work

    Max Alekseyev, OEIS A191873, COMMENTS, conjecture dated 29 January 2022, preserved in revision 36.

## Definitions and assumptions

    The two row indices must be distinct from each other, and so must the two column indices. Row indices and column indices may coincide with one another. The forcing count must be physically realizable, so it is bounded above by $n^2$.
