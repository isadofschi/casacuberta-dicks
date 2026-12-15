/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueBHigherLinearAction.lean`.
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
public import CFSG.Open.OrderForm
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
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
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
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection

public section

namespace CFSG.ComponentClassification.CatalogueBHigherLinearAction

noncomputable section

open Matrix

universe u

abbrev pslRange (n : ℕ) (K : Type u) [Field K] :
    Subgroup (Matrix.ProjGenLinGroup (Fin n) K) :=
  (Matrix.ProjectiveSpecialLinearGroup.toPGL (n := Fin n) (R := K)).range

theorem slToPGL_kernel (n : ℕ) (K : Type u) [Field K] :
    (Matrix.SpecialLinearGroup.toPGL (n := Fin n) (R := K)).ker =
      Subgroup.center (Matrix.SpecialLinearGroup (Fin n) K) :=
  Matrix.SpecialLinearGroup.toPGL_ker

theorem pslInclusion_injective (n : ℕ) (K : Type u) [Field K] :
    Function.Injective (Matrix.ProjectiveSpecialLinearGroup.toPGL
      (n := Fin n) (R := K)) :=
  Matrix.ProjectiveSpecialLinearGroup.toPGL_injective

theorem pslRange_eq_map (n : ℕ) (K : Type u) [Field K] :
    pslRange n K = (CatalogueBGeneralLinear.specialLinearRange n K).map
      Matrix.ProjGenLinGroup.mk := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    obtain ⟨g, rfl⟩ := QuotientGroup.mk'_surjective
      (Subgroup.center (Matrix.SpecialLinearGroup (Fin n) K)) y
    exact ⟨Matrix.SpecialLinearGroup.toGL g, ⟨g, rfl⟩,
      (Matrix.ProjectiveSpecialLinearGroup.toPGL_mk g).symm⟩
  · rintro ⟨_, ⟨g, rfl⟩, rfl⟩
    exact ⟨QuotientGroup.mk g, Matrix.ProjectiveSpecialLinearGroup.toPGL_mk g⟩

instance pslRangeNormal (n : ℕ) (K : Type u) [Field K] : (pslRange n K).Normal := by
  rw [pslRange_eq_map]
  exact (inferInstance : (CatalogueBGeneralLinear.specialLinearRange n K).Normal).map
    Matrix.ProjGenLinGroup.mk Matrix.ProjGenLinGroup.mk_surjective

@[expose] def pslRangeEquiv (n : ℕ) (K : Type u) [Field K] :
    Matrix.ProjectiveSpecialLinearGroup (Fin n) K ≃* pslRange n K :=
  MonoidHom.ofInjective Matrix.ProjectiveSpecialLinearGroup.toPGL_injective

theorem pslRangeEquiv_val (n : ℕ) (K : Type u) [Field K]
    (x : Matrix.ProjectiveSpecialLinearGroup (Fin n) K) :
    (pslRangeEquiv n K x).val = Matrix.ProjectiveSpecialLinearGroup.toPGL x := rfl

theorem pslRangeEquiv_symm_toPGL (n : ℕ) (K : Type u) [Field K]
    (x : pslRange n K) :
    Matrix.ProjectiveSpecialLinearGroup.toPGL ((pslRangeEquiv n K).symm x) = x.val :=
  congrArg Subtype.val ((pslRangeEquiv n K).apply_symm_apply x)

@[expose] def pglAction (n : ℕ) (K : Type u) [Field K] :
    Matrix.ProjGenLinGroup (Fin n) K →*
      MulAut (Matrix.ProjectiveSpecialLinearGroup (Fin n) K) :=
  (MulAut.congr (pslRangeEquiv n K).symm).toMonoidHom.comp
    (MulAut.conjNormal (H := pslRange n K))

theorem toPGL_pglAction (n : ℕ) (K : Type u) [Field K]
    (a : Matrix.ProjGenLinGroup (Fin n) K)
    (x : Matrix.ProjectiveSpecialLinearGroup (Fin n) K) :
    Matrix.ProjectiveSpecialLinearGroup.toPGL (pglAction n K a x) =
      a * Matrix.ProjectiveSpecialLinearGroup.toPGL x * a⁻¹ := by
  let e := pslRangeEquiv n K
  change ((e (e.symm ((MulAut.conjNormal (H := pslRange n K) a) (e x)))) :
    Matrix.ProjGenLinGroup (Fin n) K) = _
  rw [e.apply_symm_apply, MulAut.conjNormal_apply]
  rfl

theorem pglAction_toPGL (n : ℕ) (K : Type u) [Field K]
    (x : Matrix.ProjectiveSpecialLinearGroup (Fin n) K) :
    pglAction n K (Matrix.ProjectiveSpecialLinearGroup.toPGL x) = MulAut.conj x := by
  ext y
  apply Matrix.ProjectiveSpecialLinearGroup.toPGL_injective
  rw [toPGL_pglAction]
  simp [MulAut.conj_apply]

@[expose] def slConjugation (n : ℕ) (K : Type u) [Field K] :
    Matrix.GeneralLinearGroup (Fin n) K →*
      MulAut (Matrix.SpecialLinearGroup (Fin n) K) :=
  (MulAut.congr (CatalogueBGeneralLinear.rangeEquivSpecialLinear n K)).toMonoidHom.comp
    (MulAut.conjNormal (H := CatalogueBGeneralLinear.specialLinearRange n K))

theorem toGL_slConjugation (n : ℕ) (K : Type u) [Field K]
    (A : Matrix.GeneralLinearGroup (Fin n) K)
    (g : Matrix.SpecialLinearGroup (Fin n) K) :
    Matrix.SpecialLinearGroup.toGL (slConjugation n K A g) =
      A * Matrix.SpecialLinearGroup.toGL g * A⁻¹ := by
  let e := CatalogueBGeneralLinear.specialLinearEquivRange n K
  change Matrix.SpecialLinearGroup.toGL
    (e.symm ((MulAut.conjNormal (H := CatalogueBGeneralLinear.specialLinearRange n K) A)
      (e g))) = _
  exact (CatalogueBGeneralLinear.rangeEquivSpecialLinear_toGL n K
    ((MulAut.conjNormal (H := CatalogueBGeneralLinear.specialLinearRange n K) A)
      (e g))).trans (MulAut.conjNormal_apply A (e g))

theorem slConjugation_matrix (n : ℕ) (K : Type u) [Field K]
    (A : Matrix.GeneralLinearGroup (Fin n) K)
    (g : Matrix.SpecialLinearGroup (Fin n) K) :
    (slConjugation n K A g : Matrix (Fin n) (Fin n) K) =
      A.val * (g : Matrix (Fin n) (Fin n) K) * (A⁻¹).val :=
  congrArg Units.val (toGL_slConjugation n K A g)

theorem slConjugation_entry (n : ℕ) (K : Type u) [Field K]
    (A : Matrix.GeneralLinearGroup (Fin n) K)
    (g : Matrix.SpecialLinearGroup (Fin n) K) (i j : Fin n) :
    (slConjugation n K A g : Matrix (Fin n) (Fin n) K) i j =
      (A.val * (g : Matrix (Fin n) (Fin n) K) * (A⁻¹).val) i j :=
  congrArg (fun M : Matrix (Fin n) (Fin n) K => M i j)
    (slConjugation_matrix n K A g)

theorem slConjugation_scalar (n : ℕ) (K : Type u) [Field K] (c : Kˣ) :
    slConjugation n K (Matrix.GeneralLinearGroup.scalar (Fin n) c) = 1 := by
  apply MulEquiv.ext
  intro g
  change slConjugation n K (Matrix.GeneralLinearGroup.scalar (Fin n) c) g = g
  apply Matrix.SpecialLinearGroup.toGL_injective
  rw [toGL_slConjugation, Matrix.GeneralLinearGroup.scalar_commute]
  simp

@[expose] def innerDiagonalAction (n : ℕ) (K : Type u) [Field K] :
    Matrix.GeneralLinearGroup (Fin n) K →*
      MulAut (Matrix.ProjectiveSpecialLinearGroup (Fin n) K) :=
  (pglAction n K).comp Matrix.ProjGenLinGroup.mk

theorem innerDiagonalAction_eq_pglAction (n : ℕ) (K : Type u) [Field K]
    (A : Matrix.GeneralLinearGroup (Fin n) K) :
    innerDiagonalAction n K A = pglAction n K (Matrix.ProjGenLinGroup.mk A) := rfl

theorem innerDiagonalAction_mk (n : ℕ) (K : Type u) [Field K]
    (A : Matrix.GeneralLinearGroup (Fin n) K)
    (g : Matrix.SpecialLinearGroup (Fin n) K) :
    innerDiagonalAction n K A
        ((QuotientGroup.mk' (Subgroup.center (Matrix.SpecialLinearGroup (Fin n) K))) g) =
      (QuotientGroup.mk' (Subgroup.center (Matrix.SpecialLinearGroup (Fin n) K)))
        (slConjugation n K A g) := by
  apply Matrix.ProjectiveSpecialLinearGroup.toPGL_injective
  rw [innerDiagonalAction_eq_pglAction, toPGL_pglAction]
  change Matrix.ProjGenLinGroup.mk A *
    Matrix.ProjGenLinGroup.mk (Matrix.SpecialLinearGroup.toGL g) *
    (Matrix.ProjGenLinGroup.mk A)⁻¹ =
      Matrix.ProjGenLinGroup.mk (Matrix.SpecialLinearGroup.toGL (slConjugation n K A g))
  rw [toGL_slConjugation, map_mul, map_mul, map_inv]

theorem innerDiagonalAction_scalar (n : ℕ) (K : Type u) [Field K] (c : Kˣ) :
    innerDiagonalAction n K (Matrix.GeneralLinearGroup.scalar (Fin n) c) = 1 := by
  rw [innerDiagonalAction_eq_pglAction, Matrix.ProjGenLinGroup.mk_scalar, map_one]

theorem innerDiagonalAction_mk_matrix (n : ℕ) (K : Type u) [Field K]
    (A : Matrix.GeneralLinearGroup (Fin n) K)
    (g : Matrix.SpecialLinearGroup (Fin n) K) :
    innerDiagonalAction n K A
        ((QuotientGroup.mk' (Subgroup.center (Matrix.SpecialLinearGroup (Fin n) K))) g) =
      QuotientGroup.mk (slConjugation n K A g) ∧
      (slConjugation n K A g : Matrix (Fin n) (Fin n) K) =
        A.val * (g : Matrix (Fin n) (Fin n) K) * (A⁻¹).val :=
  ⟨innerDiagonalAction_mk n K A g, slConjugation_matrix n K A g⟩

end

end CFSG.ComponentClassification.CatalogueBHigherLinearAction
