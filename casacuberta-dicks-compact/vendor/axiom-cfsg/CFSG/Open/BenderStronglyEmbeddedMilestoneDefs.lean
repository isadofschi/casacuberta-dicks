/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Open/BenderStronglyEmbeddedMilestoneDefs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Open.FusionDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.Open

open CFSG.Open

open scoped MatrixGroups

@[expose] def fusionBenderBorel (G : Type*) [Group G] (q k : ℕ) : Prop :=
  ∀ Q : Sylow 2 G,
    fusionStronglyEmbedded (Subgroup.normalizer ((Q : Subgroup G) : Set G)) ∧
    (∃ D : Subgroup G, IsCyclic D ∧ Odd (Nat.card D) ∧ (Q : Subgroup G) ⊓ D = ⊥ ∧
      (Q : Subgroup G) ⊔ D = Subgroup.normalizer ((Q : Subgroup G) : Set G)) ∧
    (∀ z ∈ Subgroup.center (Q : Subgroup G), z ^ 2 = 1) ∧
    Nat.card (Subgroup.center (Q : Subgroup G)) = q ∧
    Nat.card (Q : Subgroup G) = q ^ k

end CFSG.Open
