/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import CDCompact.Cited.Brown.TwoCells

/-!
# Brown's theorem for `G`-CW 2-complexes: the topological interface

Brown states his theorems for `G`-CW complexes ([Br, §1]); everything else in `Cited/Brown/`
is combinatorial (the `G`-graph of the 1-skeleton). `GraphModel` is a combinatorial `G`-graph
standing for the 1-skeleton of a `G`-CW complex `C`. The statement that such a model computes
`π₁(C)` for every choice of Brown's data is not formalized. The
consumers in `CD/Presentation/Consequences.lean` (`brown_topological`, `hasNontrivialUnitaryRep_of_repr`)
take the isomorphism `π₁(C) ≅ Pi1Comb` as an explicit hypothesis.
-/


open CategoryTheory Topology IsGGraph Quiver

namespace CDCompact

variable {X : Type} [TopologicalSpace X]

/-- A combinatorial `G`-graph standing for the 1-skeleton of `C`: its vertices are identified,
equivariantly, with points of `C` (the 0-cells), and it is connected. -/
structure GraphModel (G : Type) [Group G] (C : Set X) [MulAction G C] where
  /-- The vertices (0-cells). -/
  V : Type
  /-- The oriented edges (1-cells, with a `G`-invariant orientation). -/
  [quiver : Quiver.{1} V]
  [actV : MulAction G V]
  [actE : MulAction G (Edges V)]
  [isGGraph : IsGGraph G V]
  /-- The point of `C` at each vertex. -/
  vtx : V → C
  vtx_smul : ∀ (g : G) (v : V), vtx (g • v) = g • vtx v
  vtx_injective : Function.Injective vtx
  connected : IsConnectedGraph V

attribute [instance] GraphModel.quiver GraphModel.actV GraphModel.actE GraphModel.isGGraph

end CDCompact
