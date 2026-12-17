# Counting polyiamonds, polyhexes and polycubes by rooted placements

## Original statement

Extend a rooted cell $k$ times by adding an unoccupied neighbor. For each output form the set of all its allowed images containing a root. Prove that the outputs are exactly the rooted connected shapes of size $n$, that the finite placement procedure gives exactly those images, and that the number of distinct image sets counts the classes for each tiling and convention.

## Source or original work

TOPP names the three families together with polyabolos. Here the three square-lattice conventions are applied separately to each family.

## Definitions and assumptions

Take $n=k+1$ cells in the regular triangular, regular hexagonal or cubic tiling. Require connectivity across full sides in the plane and full faces in space. Allow holes. Use translations, then translations with proper rotations, then all lattice isometries as three separate conventions. Start with a cell at the origin for hexagons and cubes and one root of each orientation for triangles.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Counting Polyominoes

https://raw.githubusercontent.com/edemaine/topp/a60f0f12450cbb508a86c6608fe88c4dc8774553/Problems/P.000037

File SHA-256: 2adc145af6f3aa6d52bb409ae407edd5dd87185fa923755bccac5a376225549a

Problem 37, Related Open Problems, polyiamonds, polyhexes and polycubes

polyiamonds (edge-to-edge unions
of unit equilateral triangles), polyhexes (edge-to-edge unions of unit
regular hexagons), polyabolos (edge-to-edge unions of unit right isosceles
triangles), polycubes (face-to-face unions of unit cubes), etc.
All of these problems are also open.
