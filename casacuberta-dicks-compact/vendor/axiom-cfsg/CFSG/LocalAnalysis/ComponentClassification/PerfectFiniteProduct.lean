/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/PerfectFiniteProduct.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Abelianization` → `Group.Abelianization` (Mathlib move).

public import CFSG.Assembly.Defs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.PerfectAutomorphisms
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.ComponentClassification.PerfectFiniteProduct

theorem perfect {Index : Type*} [Finite Index] (factors : Index → Type*)
    [∀ index, Group (factors index)] [∀ index, Group.IsPerfect (factors index)] :
    Group.IsPerfect ((index : Index) → factors index) := by
  classical
  let product := (index : Index) → factors index
  let projection := Group.Abelianization.of (G := product)
  have htrivial : projection = 1 := by
    apply MonoidHom.pi_ext
    intro index member
    have heq := PerfectAutomorphisms.hom_eq_one_of_commutative
      (projection.comp (MonoidHom.mulSingle factors index))
    exact congrArg (fun homomorphism : factors index →* Group.Abelianization product =>
      homomorphism member) heq
  constructor
  apply top_unique
  intro member _
  have hone := congrArg (fun homomorphism : product →* Group.Abelianization product =>
    homomorphism member) htrivial
  have hkernel : member ∈ projection.ker := MonoidHom.mem_ker.mpr hone
  rwa [Group.Abelianization.ker_of] at hkernel

end CFSG.ComponentClassification.PerfectFiniteProduct
