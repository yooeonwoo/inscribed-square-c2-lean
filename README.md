# Inscribed Square Problem for $C^2$ Jordan Curves — Lean 4 Proof

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24625491.svg)](https://doi.org/10.5281/zenodo.24625491)

A complete, sorry-free Lean 4 / Mathlib formalization of **Stromquist's Theorem (1989)** for the **Toeplitz Inscribed Square Problem (1911)**:

> Every $C^2$ Jordan curve $\gamma : S^1 \hookrightarrow \mathbb{R}^2$ (a $C^2$ embedding of the circle into the plane with nowhere-vanishing velocity) contains four points forming the vertices of a nondegenerate square.

## Main Formalized Declaration

Stated in [`Challenge.lean`](Challenge.lean), proved in [`Solution.lean`](Solution.lean), and verified via [`comparator.json`](comparator.json) using only the three standard Lean axioms (`propext`, `Quot.sound`, `Classical.choice`):

- **`InscribedSquare.exists_inscribed_square_of_C2`** — exact upstream statement from [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/f606af160664c5a10952e9a957b100a1cd45bbeb/FormalConjectures/Wikipedia/InscribedSquare.lean) (included in `FC100SolvedSet2`).

## Proof Overview

The proof in [`InscribedSquareC2/Proof.lean`](InscribedSquareC2/Proof.lean) proceeds by a discrete topological parity argument on iterated barycentric subdivisions of the standard 4-simplex $\Delta^4$ parameterizing ordered 4-tuples of points on $S^1$:

1. **Simplicial Complex & Sperner Parity Foundation (`OAI.Tingley`):** Iterated barycentric subdivisions of the standard simplex, carrier complexes, mesh-shrinking bounds (`(n / (n + 1))^k`), and codimension-1 double-counting parity lemmas (adapted under Apache-2.0 from OpenAI's `openai/math` Tingley formalization).
2. **$C^2$ Curve Local Chord Monotonicity & Square Criterion (`OMA.C2Square` Part A):** Lifts $\gamma : S^1 \to \mathbb{R}^2$ to a 1-periodic $C^2$ immersion on $\mathbb{R}$, proves uniform local chord-length monotonicity on short arcs from the non-vanishing derivative and second-derivative bound, and shows that an equilateral planar quadrilateral with equal diagonals is a nondegenerate `IsRectangle` with aspect ratio `1`.
3. **Signed Sperner Double-Counting Parity (`OMA.C2Square` Part B):** Proves a signed Sperner contradiction on $\Delta^4$ where boundary faces $0,1,2$ obey Sperner boundary conditions and the seam gluing face $0$ to face $4$ reverses the diagonal sign, ruling out uniform diagonal sign on all fully-labeled 4-cells.
4. **Lexicographic Labeling, Degeneracy Exclusion & Compactness Limit (`OMA.C2Square` Part C):** Assigns each simplex vertex the index of the longest side (broken lexicographically), forces crossing 4-cells at every subdivision level $k$, extracts a convergent subsequence via compactness of $\Delta^4$, excludes collapsed vertices via the $C^2$ local chord bound, and concludes that the limit 4-tuple forms an inscribed square.

## Attribution & License

Licensed under the Apache License, Version 2.0 ([`LICENSE`](LICENSE)).

- Statement & `IsRectangle` structure from Google DeepMind's [`formal-conjectures`](https://github.com/google-deepmind/formal-conjectures) (Apache-2.0).
- Simplicial-complex / barycentric-subdivision foundation (`OAI.Tingley`) adapted from OpenAI [`openai/math`](https://github.com/openai/math) commit `3344da59991ed94f9ba711217b29c1d760badfa6` (Apache-2.0).
- $C^2$ inscribed square proof developed with multi-model AI assistance (Gemini 4 Neon, Claude Fable 5.2, GPT-6.2 Astra) directed and verified by Eonwoo Yoo (`@yooeonwoo`).
