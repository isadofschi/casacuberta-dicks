/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.GroupTheory.MaxSolvable
import CDCompact.Shared.AlgebraicTopology.CombComplex.Forest
import CDCompact.Shared.AlgebraicTopology.CombComplex.FixedEdges
import CDCompact.Shared.AlgebraicTopology.CombComplex.Graph

/-!
# Oliver–Segev graphs (combinatorial)

* `StabParam Y`: the stabilizers of a `G`-set `Y` parametrize the maximal solvable subgroups.
* `IsOSGraph X`: `X` (a combinatorial `G`-complex without 2-cells) is an Oliver–Segev graph, the
  `1`-skeleton of the complexes of [OS02, Examples 3.4, 3.5, 3.7]. Its vertex stabilizers
  parametrize the maximal solvable subgroups (`StabParam`), `X^H` is a tree for every nontrivial
  solvable `H`, and there are as many orbits of vertices as of edges.

Produced by `OSChain.isOSGraph_oneSkel` (`OS/S3/Examples/OSGraphOf.lean`); used as the [OS02] input
of [SC25, Thm. 3.8] (`Comb.combRefinement`).
-/

open Subgroup (IsMaxSolvable)
open MulAction

namespace CDCompact.Comb

variable {G : Type} [Group G]

/-- The stabilizers of a `G`-set parametrize the maximal solvable subgroups. -/
structure StabParam (Y : Type*) [MulAction G Y] : Prop where
  maxSolv : ∀ y : Y, IsMaxSolvable (stabilizer G y)
  existsUnique : ∀ M : Subgroup G, IsMaxSolvable M → ∃! y : Y, stabilizer G y = M

lemma StabParam.eq_of_stab {Y : Type*} [MulAction G Y] (h : StabParam (G := G) Y) {y y' : Y}
    (e : stabilizer G y = stabilizer G y') : y = y' :=
  (h.existsUnique _ (h.maxSolv y')).unique e rfl

namespace CombComplex

/-- **[OS02] input**: `X` is an Oliver–Segev graph. -/
structure IsOSGraph (X : CombComplex G) : Prop where
  noFaces : IsEmpty X.F
  stabParam : StabParam (G := G) X.V
  forest : ∀ H : Subgroup G, H ≠ ⊥ → Group.IsSolvable H → IsForestSet (K := X) (X.FE H)
  conn : ∀ H : Subgroup G, H ≠ ⊥ → Group.IsSolvable H → ∀ v w : X.V, (∀ h ∈ H, h • v = v) →
    (∀ h ∈ H, h • w = w) → Graph.conn X.src X.tgt (X.FE H) v w
  orbits : Nat.card (orbitRel.Quotient G X.V) = Nat.card (orbitRel.Quotient G X.E)

end CombComplex

end CDCompact.Comb
