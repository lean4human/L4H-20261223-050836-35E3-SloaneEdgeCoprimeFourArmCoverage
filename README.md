# Do four spiral arms with coprime edge neighbours cover every integer above one?

## Original statement

Put $2,3,4,5$ clockwise in the upper right, lower right, lower left and upper left cells around one vertex of a square grid. Each number starts an arm. The arm starting at $2$ moves right one cell, down three, left five, up seven, then right nine, continuing clockwise with successive odd run lengths. Rotate this path about the common vertex by one, two and three clockwise quarter turns for the other arms.

Extend the arms one cell at a time in the repeating order $2,3,4,5$. At each new cell put the least integer greater than $1$ that has not been used anywhere on the grid and is coprime to every number already in a cell sharing an edge with it. Diagonals impose no condition.

Does every integer greater than $1$ eventually occur on at least one of the four arms?

## Source or original work

N. J. A. Sloane proposed this version in April 2015. In Open Math Agents, sturdy4days proved existence and uniqueness of the sequence and occurrence of every positive power of a prime. Two divisibility conditions in the reduction remain open.

## Definitions and assumptions

The grid is infinite in all directions. Each new label must differ from every earlier label, including labels on other arms.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Four spiral arms with coprime edge neighbours starting at two, three, four and five

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A257/A257335.seq

Paper 6b2b3cf648baa47a9b8b32ca / 3 / root

SHA-256: 4e31ea97fd10a1abfccd9a7d7867cfcbb5b37ab17e6edfdc5677fc5d51479386

OEIS A257335, revision fifteen, lines five to ten and thirteen, construction and coverage of all four arms

%N A257335 Construct spiral of numbers on square grid as in Comments; sequence gives terms along the "2" arm.
%C A257335 Place numbers 2,3,4,5 clockwise around a grid point (see illustration in "Spiral" link). Divide grid into four spiral arms.
%C A257335 Extend each arm one step at a time, in rotation: first the 2 arm, then the 3 arm, then the 4 arm, then the 5 arm, then the 2 arm, etc.
%C A257335 Rule for extending: next term in arm is smallest number such that each cell in the grid is relatively prime to its four (N,S,E,W) neighbors. Every term in the entire grid must be different.
%C A257335 The four arms are A257335, A257336, A257337, A257338.
%C A257335 Conjecture: every number > 1 appears in one of the four arms.
%H A257335 Lars Blomberg, <a href="/A257335/b257335.txt">Table of n, a(n) for n = 1..10000</a>
%H A257335 Popular Computing (Calabasas, CA), <a href="/A257321/a257321.png">Problem 146: Gcd</a>, Vol. 4 (No. 45, Dec 1976), page PC45-4.
%H A257335 N. J. A. Sloane, <a href="/A257335/a257335.png">Spiral showing initial terms of A257335-A257338</a>
