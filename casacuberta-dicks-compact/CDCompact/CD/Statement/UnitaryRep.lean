/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# Nontrivial unitary representations of the fundamental group

`HasNontrivialUnitaryRep C`: the fundamental group of `C` (at some base point) has a nontrivial
homomorphism to some `U(m)`. This is the conclusion of the Casacuberta–Dicks theorem for an
acyclic fixed-point-free `G`-complex ([SC25, Theorem A]). A simply connected complex has no such
representation (`not_hasNontrivialUnitaryRep_of_simplyConnected`).

## Source

The conclusion of [SC25, Theorem A] (second sentence), of [SC25, Theorem B] and of
[PSC25, Theorem C].
-/

open Set Topology Topology.RelCWComplex CategoryTheory

namespace CDCompact

variable {X : Type} [TopologicalSpace X]

/-- The fundamental group of `C` admits a nontrivial unitary representation. -/
def HasNontrivialUnitaryRep (C : Set X) : Prop :=
  ∃ (m : ℕ) (x₀ : C) (ρ : FundamentalGroup C x₀ →* U m), ρ ≠ 1

/-- A simply connected space has no nontrivial unitary representation of its fundamental group. -/
theorem not_hasNontrivialUnitaryRep_of_simplyConnected {X : Type} [TopologicalSpace X]
    (C : Set X) [SimplyConnectedSpace C] : ¬ HasNontrivialUnitaryRep C := by
  rintro ⟨m, x₀, ρ, hρ⟩
  apply hρ
  ext γ
  have : γ = 1 := Subsingleton.elim _ _
  simp [this]

end CDCompact
