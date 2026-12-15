/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/BorelTits/Matrix.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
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

namespace CFSG.LieType.BorelTits

universe u v

variable {ι : Type u} [Fintype ι] [DecidableEq ι] {K : Type v} [Field K]

@[expose] noncomputable def natRep (H : Subgroup (GL ι K)) : H →* Module.End K (ι → K) :=
  ((Matrix.toLinAlgEquiv' : Matrix ι ι K ≃ₐ[K] Module.End K (ι → K)).toMonoidHom).comp
    ((Units.coeHom (Matrix ι ι K)).comp H.subtype)

@[simp] theorem natRep_apply (H : Subgroup (GL ι K)) (h : H) (v : ι → K) :
    natRep H h v = Matrix.mulVec ((h : GL ι K) : Matrix ι ι K) v := by
  simp [natRep, Matrix.toLinAlgEquiv'_apply]

theorem natRep_injective (H : Subgroup (GL ι K)) : Function.Injective (natRep H) := by
  intro a b hab
  apply Subtype.ext
  apply Units.ext
  have : ((a : GL ι K) : Matrix ι ι K).toLin' = ((b : GL ι K) : Matrix ι ι K).toLin' := by
    refine LinearMap.ext fun v => ?_
    have := congrArg (fun f : Module.End K (ι → K) => f v) hab
    simpa using this
  exact Matrix.toLin'.injective this

end CFSG.LieType.BorelTits
