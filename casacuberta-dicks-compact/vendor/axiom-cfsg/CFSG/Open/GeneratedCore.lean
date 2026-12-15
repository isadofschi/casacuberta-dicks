/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Open/GeneratedCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Open.LocalVocabulary
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic

public section

namespace CFSG.Open

variable {G : Type*} [Group G]

@[expose] noncomputable def GLBCore [Finite G] (p k : ℕ) (P : Subgroup G) : Subgroup G :=
  sSup {N | ∃ Q : Subgroup G, Q ≤ P ∧ k ≤ pRank p Q ∧ N = Subgroup.normalizer (Q : Set G)}

@[expose] noncomputable def rankThreeAschCore [Finite G] (k p : ℕ) (P : Subgroup G) : Subgroup G :=
  sSup {N | ∃ X : Subgroup G, X ≤ P ∧ k ≤ pRank p X ∧
    3 ≤ pRank p (X ⊔ (P ⊓ Subgroup.centralizer (X : Set G))) ∧
    N = Subgroup.normalizer (X : Set G)}

end CFSG.Open
