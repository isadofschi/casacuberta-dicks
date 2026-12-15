/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueBLinearSemilinearAction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearFieldAction
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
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
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection

public section

namespace CFSG.ComponentClassification.CatalogueBLinearSemilinear

noncomputable section

open Matrix CatalogueBHigherLinearAction CatalogueBHigherLinearField

universe u

@[expose] def slSemilinearAction (n : ℕ) (K : Type u) [Field K]
    (A : GeneralLinearGroup (Fin n) K) (sigma : K ≃+* K) :
    MulAut (SpecialLinearGroup (Fin n) K) :=
  slConjugation n K A * slFieldAut (Fin n) K sigma

@[expose] def semilinearAction (n : ℕ) (K : Type u) [Field K]
    (A : GeneralLinearGroup (Fin n) K) (sigma : K ≃+* K) :
    MulAut (ProjectiveSpecialLinearGroup (Fin n) K) :=
  innerDiagonalAction n K A * pslFieldAut (Fin n) K sigma

theorem slSemilinearAction_toGL (n : ℕ) (K : Type u) [Field K]
    (A : GeneralLinearGroup (Fin n) K) (sigma : K ≃+* K)
    (g : SpecialLinearGroup (Fin n) K) :
    SpecialLinearGroup.toGL (slSemilinearAction n K A sigma g) =
      A * glFieldAut (Fin n) K sigma (SpecialLinearGroup.toGL g) * A⁻¹ := by
  change SpecialLinearGroup.toGL
    (slConjugation n K A (slFieldAut (Fin n) K sigma g)) = _
  rw [toGL_slConjugation]
  congr 2
  exact toGL_slFieldEquiv (Fin n) sigma g

theorem slSemilinearAction_matrix (n : ℕ) (K : Type u) [Field K]
    (A : GeneralLinearGroup (Fin n) K) (sigma : K ≃+* K)
    (g : SpecialLinearGroup (Fin n) K) :
    (slSemilinearAction n K A sigma g : Matrix (Fin n) (Fin n) K) =
      A.val * sigma.toRingHom.mapMatrix g * (A⁻¹).val :=
  congrArg Units.val (slSemilinearAction_toGL n K A sigma g)

theorem semilinearAction_mk (n : ℕ) (K : Type u) [Field K]
    (A : GeneralLinearGroup (Fin n) K) (sigma : K ≃+* K)
    (g : SpecialLinearGroup (Fin n) K) :
    semilinearAction n K A sigma
        ((QuotientGroup.mk' (Subgroup.center (SpecialLinearGroup (Fin n) K))) g) =
      (QuotientGroup.mk' (Subgroup.center (SpecialLinearGroup (Fin n) K)))
        (slSemilinearAction n K A sigma g) := by
  change innerDiagonalAction n K A
    (pslFieldAut (Fin n) K sigma (QuotientGroup.mk g)) = _
  have hfield := pslFieldAut_mk (Fin n) K sigma g
  rw [hfield]
  exact innerDiagonalAction_mk n K A (slFieldAut (Fin n) K sigma g)

theorem slSemilinearAction_mul (n : ℕ) (K : Type u) [Field K]
    (A B : GeneralLinearGroup (Fin n) K) (sigma rho : K ≃+* K) :
    slSemilinearAction n K A sigma * slSemilinearAction n K B rho =
      slSemilinearAction n K (A * glFieldAut (Fin n) K sigma B) (sigma * rho) := by
  apply MulEquiv.ext
  intro g
  apply SpecialLinearGroup.toGL_injective
  change SpecialLinearGroup.toGL
    (slSemilinearAction n K A sigma (slSemilinearAction n K B rho g)) = _
  rw [slSemilinearAction_toGL, slSemilinearAction_toGL,
    slSemilinearAction_toGL, map_mul, map_mul, map_inv]
  have hfield : glFieldAut (Fin n) K (sigma * rho) (SpecialLinearGroup.toGL g) =
      glFieldAut (Fin n) K sigma
        (glFieldAut (Fin n) K rho (SpecialLinearGroup.toGL g)) := by
    rw [map_mul]
    rfl
  rw [hfield]
  group

theorem semilinearAction_mul (n : ℕ) (K : Type u) [Field K]
    (A B : GeneralLinearGroup (Fin n) K) (sigma rho : K ≃+* K) :
    semilinearAction n K A sigma * semilinearAction n K B rho =
      semilinearAction n K (A * glFieldAut (Fin n) K sigma B) (sigma * rho) := by
  apply MulEquiv.ext
  intro x
  obtain ⟨g, rfl⟩ := QuotientGroup.mk'_surjective
    (Subgroup.center (SpecialLinearGroup (Fin n) K)) x
  change semilinearAction n K A sigma
    (semilinearAction n K B rho
      ((QuotientGroup.mk' (Subgroup.center (SpecialLinearGroup (Fin n) K))) g)) = _
  rw [semilinearAction_mk, semilinearAction_mk, semilinearAction_mk]
  exact congrArg (QuotientGroup.mk' (Subgroup.center (SpecialLinearGroup (Fin n) K)))
    (DFunLike.congr_fun (slSemilinearAction_mul n K A B sigma rho) g)

theorem semilinearAction_sq (n : ℕ) (K : Type u) [Field K]
    (A : GeneralLinearGroup (Fin n) K) (sigma : K ≃+* K) :
    semilinearAction n K A sigma ^ 2 =
      semilinearAction n K (A * glFieldAut (Fin n) K sigma A) (sigma ^ 2) := by
  simpa only [pow_two] using semilinearAction_mul n K A A sigma sigma

theorem semilinearAction_one_field (n : ℕ) (K : Type u) [Field K]
    (A : GeneralLinearGroup (Fin n) K) :
    semilinearAction n K A 1 = innerDiagonalAction n K A := by
  simp [semilinearAction]

theorem semilinearAction_scalar (n : ℕ) (K : Type u) [Field K]
    (c : Kˣ) (sigma : K ≃+* K) :
    semilinearAction n K (GeneralLinearGroup.scalar (Fin n) c) sigma =
      pslFieldAut (Fin n) K sigma := by
  rw [semilinearAction, innerDiagonalAction_scalar, one_mul]

end

end CFSG.ComponentClassification.CatalogueBLinearSemilinear
