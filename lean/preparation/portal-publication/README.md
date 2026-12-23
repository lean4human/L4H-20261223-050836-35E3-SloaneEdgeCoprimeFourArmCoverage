# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do four spiral arms with coprime edge neighbours cover every integer above one?

## Original statement

    Put $2,3,4,5$ clockwise in the upper right, lower right, lower left and upper left cells around one vertex of a square grid. Each number starts an arm. The arm starting at $2$ moves right one cell, down three, left five, up seven, then right nine, continuing clockwise with successive odd run lengths. Rotate this path about the common vertex by one, two and three clockwise quarter turns for the other arms.
    
    Extend the arms one cell at a time in the repeating order $2,3,4,5$. At each new cell put the least integer greater than $1$ that has not been used anywhere on the grid and is coprime to every number already in a cell sharing an edge with it. Diagonals impose no condition.
    
    Does every integer greater than $1$ eventually occur on at least one of the four arms?

## Source or original work

    N. J. A. Sloane proposed this version in April 2015. In Open Math Agents, sturdy4days proved existence and uniqueness of the sequence and occurrence of every positive power of a prime. Two divisibility conditions in the reduction remain open.

## Definitions and assumptions

    The grid is infinite in all directions. Each new label must differ from every earlier label, including labels on other arms.
