/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/LinearULift.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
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
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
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
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod

namespace CFSG
end CFSG
open CFSG

universe u v

namespace CFSG.GorensteinWalter

noncomputable section

private def sl2ULiftEquiv (R : Type v) [CommRing R] :
    Matrix.SpecialLinearGroup (Fin 2) (ULift.{u} R) ≃*
      Matrix.SpecialLinearGroup (Fin 2) R := by
  let f : Matrix.SpecialLinearGroup (Fin 2) (ULift.{u} R) →*
      Matrix.SpecialLinearGroup (Fin 2) R :=
    Matrix.SpecialLinearGroup.map ULift.ringEquiv.toRingHom
  let g : Matrix.SpecialLinearGroup (Fin 2) R →*
      Matrix.SpecialLinearGroup (Fin 2) (ULift.{u} R) :=
    Matrix.SpecialLinearGroup.map ULift.ringEquiv.symm.toRingHom
  refine MonoidHom.toMulEquiv f g ?_ ?_
  · ext x i j
    rfl
  · ext x i j
    rfl

/-- `PSL₂` is invariant under a universe lift of its coefficient ring. -/
public def psl2ULiftEquiv (R : Type v) [CommRing R] :
    PSL2 (ULift.{u} R) ≃* PSL2 R := by
  let e : Matrix.SpecialLinearGroup (Fin 2) (ULift.{u} R) ≃*
      Matrix.SpecialLinearGroup (Fin 2) R := sl2ULiftEquiv R
  apply QuotientGroup.congr (Subgroup.center _) (Subgroup.center _) e
  ext x
  simp only [Subgroup.mem_map, Subgroup.mem_center_iff]
  constructor
  · rintro ⟨y, hy, rfl⟩ z
    obtain ⟨w, rfl⟩ := e.surjective z
    simpa using congrArg e (hy w)
  · intro hx
    refine ⟨e.symm x, ?_, e.apply_symm_apply x⟩
    intro z
    apply e.injective
    simpa using hx (e z)

private def gl2ULiftEquiv (R : Type v) [CommRing R] :
    Matrix.GeneralLinearGroup (Fin 2) (ULift.{u} R) ≃*
      Matrix.GeneralLinearGroup (Fin 2) R := by
  let f : Matrix.GeneralLinearGroup (Fin 2) (ULift.{u} R) →*
      Matrix.GeneralLinearGroup (Fin 2) R :=
    Matrix.GeneralLinearGroup.map ULift.ringEquiv.toRingHom
  let g : Matrix.GeneralLinearGroup (Fin 2) R →*
      Matrix.GeneralLinearGroup (Fin 2) (ULift.{u} R) :=
    Matrix.GeneralLinearGroup.map ULift.ringEquiv.symm.toRingHom
  refine MonoidHom.toMulEquiv f g ?_ ?_
  · ext x i j
    rfl
  · ext x i j
    rfl

/-- `PGL₂` is invariant under a universe lift of its coefficient ring. -/
public def pgl2ULiftEquiv (R : Type v) [CommRing R] :
    PGL2 (ULift.{u} R) ≃* PGL2 R := by
  let e : Matrix.GeneralLinearGroup (Fin 2) (ULift.{u} R) ≃*
      Matrix.GeneralLinearGroup (Fin 2) R := gl2ULiftEquiv R
  apply QuotientGroup.congr (Subgroup.center _) (Subgroup.center _) e
  ext x
  simp only [Subgroup.mem_map, Subgroup.mem_center_iff]
  constructor
  · rintro ⟨y, hy, rfl⟩ z
    obtain ⟨w, rfl⟩ := e.surjective z
    simpa using congrArg e (hy w)
  · intro hx
    refine ⟨e.symm x, ?_, e.apply_symm_apply x⟩
    intro z
    apply e.injective
    simpa using hx (e z)

end

end CFSG.GorensteinWalter
