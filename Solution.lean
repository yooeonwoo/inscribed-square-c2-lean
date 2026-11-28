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

public import InscribedSquareC2

@[expose] public section

/-!
# Proved Solution

Supplies a complete, sorry-free Lean 4 proof of `InscribedSquare.exists_inscribed_square_of_C2`
matching `Challenge.lean` verbatim and using only the three standard Lean axioms
(`propext`, `Quot.sound`, `Classical.choice`).
-/

open Topology ContDiff Manifold
open scoped EuclideanGeometry

namespace InscribedSquare

theorem exists_inscribed_square_of_C2 (γ : Circle → ℝ²)
    (hγ : IsSmoothEmbedding (𝓡 1) (𝓡 2) 2 γ) :
    ∃ t₁ t₂ t₃ t₄, IsRectangle (γ t₁) (γ t₂) (γ t₃) (γ t₄) 1 :=
  OMA.C2Square.exists_inscribed_square_of_C2_proof γ hγ

end InscribedSquare
