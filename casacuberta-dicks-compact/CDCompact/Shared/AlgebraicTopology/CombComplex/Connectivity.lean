/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Ops

/-!
# Combinatorial 2-complexes: connectivity, simple connectivity, `H₂ = 0`

* `Connected`: nonempty, with connected `1`-skeleton.
* `SimplyConnected`: connected with trivial combinatorial `π₁` (`CombComplex.pi1`).
* `H2Zero`: `∂₂` is injective; there are no `3`-cells, so this says `H₂ = 0`.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CDCompact.Comb

variable {G : Type} [Group G]

/-- `K` is nonempty and its 1-skeleton is connected. -/
def Connected (K : CombComplex G) : Prop :=
  Nonempty K.V ∧ ∀ v w : K.V, Nonempty (vtx K v ⟶ vtx K w)

/-- `K` is connected and its combinatorial fundamental group is trivial. -/
def SimplyConnected (K : CombComplex G) : Prop :=
  Connected K ∧ ∀ v₀ : K.V, Subsingleton (pi1 K v₀)

/-- `H₂(K) = 0`: the boundary map on 2-chains is injective (there are no 3-cells). -/
def H2Zero (K : CombComplex G) : Prop :=
  Function.Injective (K.d 3)

end CDCompact.Comb
