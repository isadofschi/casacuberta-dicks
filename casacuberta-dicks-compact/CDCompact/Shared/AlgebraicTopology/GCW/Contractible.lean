/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import TauCeti.AlgebraicTopology.Singular.Contractible

/-!
# Contractible subspaces are acyclic

`isAcyclic_of_contractibleSpace`: a contractible subspace is nonempty and has the singular
homology of a point.
-/

open CategoryTheory

namespace CDCompact

/-- A contractible subspace is acyclic. -/
theorem isAcyclic_of_contractibleSpace {X : Type} [TopologicalSpace X] (C : Set X)
    [ContractibleSpace C] : IsAcyclic C := by
  refine ⟨?_, fun q => ?_⟩
  · obtain ⟨x⟩ := (inferInstance : Nonempty C)
    exact ⟨x, x.2⟩
  · have : ContractibleSpace (TopCat.of C) := ‹ContractibleSpace C›
    infer_instance

end CDCompact
