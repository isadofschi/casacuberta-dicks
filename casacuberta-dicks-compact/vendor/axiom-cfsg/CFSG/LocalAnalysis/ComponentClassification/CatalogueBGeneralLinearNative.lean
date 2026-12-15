/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueBGeneralLinearNative.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.SpecialLinearPerfect
public import CFSG.Assembly.Defs
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBAlternatingSymmetric
public import CFSG.LocalAnalysis.ComponentClassification.Components
public import CFSG.LocalAnalysis.ComponentClassification.Helpers
public import CFSG.Open.Defs
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_13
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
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

namespace CFSG.ComponentClassification.CatalogueBGeneralLinear

noncomputable section

open Matrix

universe u

abbrev specialLinearRange (n : ℕ) (K : Type u) [Field K] :
    Subgroup (Matrix.GeneralLinearGroup (Fin n) K) :=
  (Matrix.SpecialLinearGroup.toGL :
    Matrix.SpecialLinearGroup (Fin n) K →* Matrix.GeneralLinearGroup (Fin n) K).range

@[expose] def specialLinearEquivRange (n : ℕ) (K : Type u) [Field K] :
    Matrix.SpecialLinearGroup (Fin n) K ≃* specialLinearRange n K :=
  MonoidHom.ofInjective Matrix.SpecialLinearGroup.toGL_injective

theorem specialLinearEquivRange_val (n : ℕ) (K : Type u) [Field K]
    (A : Matrix.SpecialLinearGroup (Fin n) K) :
    (specialLinearEquivRange n K A).val = Matrix.SpecialLinearGroup.toGL A := rfl

@[expose] def rangeEquivSpecialLinear (n : ℕ) (K : Type u) [Field K] :
    specialLinearRange n K ≃* Matrix.SpecialLinearGroup (Fin n) K :=
  (specialLinearEquivRange n K).symm

theorem rangeEquivSpecialLinear_toGL (n : ℕ) (K : Type u) [Field K]
    (A : specialLinearRange n K) :
    Matrix.SpecialLinearGroup.toGL (rangeEquivSpecialLinear n K A) = A.val := by
  exact congrArg Subtype.val ((specialLinearEquivRange n K).apply_symm_apply A)

theorem specialLinearRange_eq_detKernel (n : ℕ) (K : Type u) [Field K] :
    specialLinearRange n K = (Matrix.GeneralLinearGroup.det : Matrix.GeneralLinearGroup (Fin n) K →* Kˣ).ker :=
  Matrix.SpecialLinearGroup.range_toGL_eq_ker_det

instance specialLinearRangeNormal (n : ℕ) (K : Type u) [Field K] :
    (specialLinearRange n K).Normal := by
  rw [specialLinearRange_eq_detKernel]
  infer_instance

@[expose] def determinantQuotientHom (n : ℕ) (K : Type u) [Field K] :
    Matrix.GeneralLinearGroup (Fin n) K ⧸ specialLinearRange n K →* Kˣ :=
  QuotientGroup.lift (specialLinearRange n K) Matrix.GeneralLinearGroup.det
    (le_of_eq (specialLinearRange_eq_detKernel n K))

theorem determinantQuotientHom_injective (n : ℕ) (K : Type u) [Field K] :
    Function.Injective (determinantQuotientHom n K) := by
  exact (QuotientGroup.injective_lift_iff _ _ _).mpr
    (specialLinearRange_eq_detKernel n K)

theorem determinantQuotient_commutative (n : ℕ) (K : Type u) [Field K] :
    IsMulCommutative (Matrix.GeneralLinearGroup (Fin n) K ⧸ specialLinearRange n K) := by
  apply isMulCommutative_iff.mpr
  intro A B
  apply determinantQuotientHom_injective n K
  simp only [map_mul, mul_comm]

theorem determinantQuotient_solvable (n : ℕ) (K : Type u) [Field K] :
    Group.IsSolvable (Matrix.GeneralLinearGroup (Fin n) K ⧸ specialLinearRange n K) :=
  Group.isSolvable_of_isSolvable_injective (determinantQuotientHom_injective n K)

theorem specialLinear_perfect (n : ℕ) (K : Type u) [Field K] [Finite K]
    (hn : 2 ≤ n) (h22 : n ≠ 2 ∨ Nat.card K ≠ 2)
    (h23 : n ≠ 2 ∨ Nat.card K ≠ 3) :
    Group.IsPerfect (Matrix.SpecialLinearGroup (Fin n) K) := by
  by_cases hn2 : n = 2
  · subst n
    have hK : 4 ≤ Nat.card K := by
      have htwo : 2 ≤ Nat.card K := Nat.succ_le_iff.mpr Finite.one_lt_card
      simp only [ne_eq, not_true_eq_false, false_or] at h22 h23
      omega
    exact CFSG.ClassicalModels.specialLinear_isPerfect_two_of_four_le_card K hK
  · exact CFSG.ClassicalModels.specialLinear_isPerfect_of_three_le (by omega)

theorem projectiveSpecialLinear_simple (n : ℕ) (K : Type u) [Field K]
    (hn : 2 ≤ n) (h22 : n ≠ 2 ∨ Nat.card K ≠ 2)
    (h23 : n ≠ 2 ∨ Nat.card K ≠ 3) :
    IsSimpleGroup (Matrix.ProjectiveSpecialLinearGroup (Fin n) K) :=
  CFSG.BenderSuzuki.External.huppert_II_6_13 n hn h22 h23

theorem specialLinear_quasisimple (n : ℕ) (K : Type u) [Field K] [Finite K]
    (hn : 2 ≤ n) (h22 : n ≠ 2 ∨ Nat.card K ≠ 2)
    (h23 : n ≠ 2 ∨ Nat.card K ≠ 3) :
    CFSG.IsQuasisimple (Matrix.SpecialLinearGroup (Fin n) K) := by
  let : Group.IsPerfect (Matrix.SpecialLinearGroup (Fin n) K) :=
    specialLinear_perfect n K hn h22 h23
  let : IsSimpleGroup (Matrix.ProjectiveSpecialLinearGroup (Fin n) K) :=
    projectiveSpecialLinear_simple n K hn h22 h23
  apply CatalogueBAlternating.quasisimple_iff_native.mpr
  exact ⟨Group.IsPerfect.commutator_eq_top, inferInstance⟩

theorem specialLinearRange_quasisimple (n : ℕ) (K : Type u) [Field K] [Finite K]
    (hn : 2 ≤ n) (h22 : n ≠ 2 ∨ Nat.card K ≠ 2)
    (h23 : n ≠ 2 ∨ Nat.card K ≠ 3) :
    CFSG.IsQuasisimple (specialLinearRange n K) :=
  CatalogueBAlternating.quasisimple_iff_native.mpr
    (Components.quasisimple_of_equiv (rangeEquivSpecialLinear n K)
      (CatalogueBAlternating.quasisimple_iff_native.mp
        (specialLinear_quasisimple n K hn h22 h23)))

end

end CFSG.ComponentClassification.CatalogueBGeneralLinear
