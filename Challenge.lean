/-
Copyright 2025 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Geometry.Manifold.Instances.Sphere
public import Mathlib.Geometry.Manifold.SmoothEmbedding

@[expose] public section

/-!
# Inscribed Square Problem for $C^2$ Jordan Curves (Stromquist 1989)

The *inscribed square problem* (Toeplitz conjecture, 1911) asks whether every simple closed
curve (Jordan curve) in $\mathbb{R}^2$ contains the four vertices of a square. While the
general case for arbitrary continuous Jordan curves remains open, Walter Stromquist (1989)
proved that every $C^2$ (and in fact locally monotone) Jordan curve admits an inscribed square.

This file states the exact theorem `InscribedSquare.exists_inscribed_square_of_C2` and
auxiliary structure `InscribedSquare.IsRectangle` from `google-deepmind/formal-conjectures`
(`FormalConjectures/Wikipedia/InscribedSquare.lean` at commit
`f606af160664c5a10952e9a957b100a1cd45bbeb`).

*References:*
- O. Toeplitz, *Über einige Aufgaben der Analysis situs*, Verhandlungen der Schweizerischen
  Naturforschenden Gesellschaft **94** (1911), 197.
- W. Stromquist, *Inscribed squares and square-like quadrilaterals in closed curves*,
  Mathematika **36** (1989), no. 2, 187–197.
- B. Matschke, *A survey on the square peg problem*, Notices of the AMS **61** (2014),
  no. 4, 346–352; and *Quadrilaterals inscribed in convex curves*, arXiv:2005.09193.
-/

scoped[EuclideanGeometry] notation "ℝ²" => EuclideanSpace ℝ (Fin 2)

open Topology ContDiff Manifold
open scoped EuclideanGeometry

namespace InscribedSquare

/-- Four points `a b c d` in the plane form a rectangle with `a` opposite to `c` iff the line
segments from `a` to `c` and from `b` to `d` have both the same length and the same midpoint, acting
as the diagonals of the rectangle. We also require the rectangle to be nondegenerate and have a
given aspect ratio `ratio : ℝ`. -/
structure IsRectangle (a b c d : ℝ²) (ratio : ℝ) : Prop where
  diagonal_midpoints_eq : a + c = b + d
  diagonal_lengths_eq : dist a c = dist b d
  a_ne_b : a ≠ b
  b_ne_c : b ≠ c
  has_ratio : (dist a b) / (dist b c) = ratio

/--
Every $C^2$ Jordan curve in $\mathbb{R}^2$ admits an inscribed square.
Here a $C^2$ Jordan curve is a $C^2$ embedding of the circle into the plane, i.e. a $C^2$
simple closed curve with nowhere vanishing velocity.
-/
theorem exists_inscribed_square_of_C2 (γ : Circle → ℝ²)
    (hγ : IsSmoothEmbedding (𝓡 1) (𝓡 2) 2 γ) :
    ∃ t₁ t₂ t₃ t₄, IsRectangle (γ t₁) (γ t₂) (γ t₃) (γ t₄) 1 := by
  sorry

end InscribedSquare
