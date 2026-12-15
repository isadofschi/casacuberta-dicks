/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/StronglyEmbedded/Catalog/TypeA.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.StronglyEmbedded.Catalog.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
import all TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.GraphTwisted
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType

public section

namespace CFSG.BenderSuzuki.Catalog

open TauCeti

variable (r : ℕ) (q : PrimePower) (hv : (LieTypeIndex.A r q).Valid)

instance charP_closure_A : CharP (ValidLieTypeIndex.Closure ⟨_, hv⟩) q.p := by
  have h := (inferInstance : CharP (ValidLieTypeIndex.Closure ⟨_, hv⟩)
    (ValidLieTypeIndex.characteristic ⟨_, hv⟩))
  simpa only [ValidLieTypeIndex.characteristic, LieTypeIndex.characteristic_A] using h

noncomputable def carrierEquivA :
    ValidLieTypeIndex.AmbientGroup ⟨_, hv⟩ ≃* (TypeALieIndex.ofA r q hv).StandardGroup :=
  (TypeALieIndex.ofA r q hv).carrierEquivSpecialLinear

private theorem carrierEquiv_comp_steinberg [Fact q.p.Prime] :
    (carrierEquivA r q hv).toMonoidHom.comp
      (ValidLieTypeIndex.steinberg ⟨_, hv⟩) =
    (slFrobenius (p := q.p) (ValidLieTypeIndex.Closure ⟨_, hv⟩) q.exponent).comp
      (carrierEquivA r q hv).toMonoidHom := by
  refine MonoidHom.ext fun g => Matrix.SpecialLinearGroup.ext _ _ fun i j => ?_
  have key := (TypeALieIndex.ofA r q hv).carrierEquivSpecialLinear_steinberg g
  rw [TypeALieIndex.specialLinearSteinberg, TypeALieIndex.specialLinearGraphAut_ofA] at key
  refine (congrArg (fun x : (TypeALieIndex.ofA r q hv).StandardGroup => x.1 i j) key).trans ?_
  simp [TypeALieIndex.specialLinearFrobenius, iterateFrobenius_def, carrierEquivA,
    ValidLieTypeIndex.characteristic, ValidLieTypeIndex.fieldExponent]
  rfl

noncomputable def groupEquivPSL
    [Fact q.p.Prime]
    [IsSimpleGroup (Matrix.ProjectiveSpecialLinearGroup (Fin (r + 1)) (GaloisField q.p q.exponent))]
    (hP : ¬ IsMulCommutative
      (Matrix.ProjectiveSpecialLinearGroup (Fin (r + 1)) (GaloisField q.p q.exponent))) :
    ValidLieTypeIndex.Group ⟨_, hv⟩ ≃*
      Matrix.ProjectiveSpecialLinearGroup (Fin (r + 1)) (GaloisField q.p q.exponent) :=
  (FixedPointCandidate.congr _ (carrierEquiv_comp_steinberg r q hv)).trans
    (fixedPointCandidateEquivPSL (m := Fin (r + 1)) q.exponent_pos.ne' hP)

end CFSG.BenderSuzuki.Catalog
