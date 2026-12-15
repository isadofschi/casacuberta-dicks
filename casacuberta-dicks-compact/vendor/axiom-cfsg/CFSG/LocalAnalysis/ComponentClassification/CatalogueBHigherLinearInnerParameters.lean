/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueBHigherLinearInnerParameters.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearInnerFaithfulness
public import CFSG.Open.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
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
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection

public section

namespace CFSG.ComponentClassification.CatalogueBHigherLinearInner

noncomputable section

open CatalogueBHigherLinearAction

universe u

theorem ringChar_ne_two_of_odd_card (K : Type u) [Field K] [Finite K]
    (hodd : Odd (Nat.card K)) : ringChar K ≠ 2 := by
  let : Fintype K := Fintype.ofFinite K
  have hmod : Fintype.card K % 2 = 1 := by
    rw [← Nat.card_eq_fintype_card]
    exact Nat.odd_iff.mp hodd
  intro hchar
  have heven := FiniteField.even_card_of_char_two hchar
  omega

theorem sl_quasisimple (n : ℕ) (K : Type u) [Field K] [Finite K]
    (hn : 2 ≤ n) (hparameter : 3 ≤ n ∨ 5 ≤ Nat.card K) :
    CFSG.IsQuasisimple (Matrix.SpecialLinearGroup (Fin n) K) := by
  apply CatalogueBGeneralLinear.specialLinear_quasisimple n K hn
  · rcases hparameter with hn3 | hq5
    · exact Or.inl (by omega)
    · exact Or.inr (by omega)
  · rcases hparameter with hn3 | hq5
    · exact Or.inl (by omega)
    · exact Or.inr (by omega)

theorem inner_involution_projective_data
    (n : ℕ) (K : Type u) [Field K] [Finite K]
    (hn : 2 ≤ n) (hparameter : 3 ≤ n ∨ 5 ≤ Nat.card K)
    (A : Matrix.GeneralLinearGroup (Fin n) K)
    (hne : innerDiagonalAction n K A ≠ 1)
    (hsq : innerDiagonalAction n K A ^ 2 = 1) :
    Matrix.ProjGenLinGroup.mk A ≠ 1 ∧
      Matrix.ProjGenLinGroup.mk A ^ 2 = 1 ∧
        ∃ c : Kˣ, A ^ 2 = Matrix.GeneralLinearGroup.scalar (Fin n) c := by
  refine ⟨projective_ne_one_of_innerDiagonalAction_ne_one n K A hne,
    projective_sq_eq_one_of_innerDiagonalAction_sq_eq_one n K hn hparameter A hsq, ?_⟩
  obtain ⟨c, hc⟩ := unit_scalar_sq_of_innerDiagonalAction_sq_eq_one n K hn hparameter A hsq
  exact ⟨c, hc.symm⟩

theorem sl_center_scalar_iff (n : ℕ) (K : Type u) [Field K] (hn : 1 ≤ n)
    (g : Matrix.SpecialLinearGroup (Fin n) K) :
    g ∈ Subgroup.center (Matrix.SpecialLinearGroup (Fin n) K) ↔
      ∃ c : K, c ^ n = 1 ∧ Matrix.scalar (Fin n) c = g := by
  let : Nonempty (Fin n) := Fin.pos_iff_nonempty.mp (by omega)
  simpa only [Fintype.card_fin] using
    (Matrix.SpecialLinearGroup.mem_center_iff (A := g))

@[expose] def slScalarCenter (n : ℕ) (K : Type u) [Field K] :
    Subgroup (Matrix.SpecialLinearGroup (Fin n) K) where
  carrier := {g | ∃ c : Kˣ, c ^ n = 1 ∧
    Matrix.SpecialLinearGroup.toGL g = Matrix.GeneralLinearGroup.scalar (Fin n) c}
  one_mem' := ⟨1, by simp⟩
  mul_mem' := by
    rintro g h ⟨c, hc, hcg⟩ ⟨d, hd, hdh⟩
    refine ⟨c * d, by simp [mul_pow, hc, hd], ?_⟩
    rw [map_mul, hcg, hdh, map_mul]
  inv_mem' := by
    rintro g ⟨c, hc, hcg⟩
    refine ⟨c⁻¹, by simp [inv_pow, hc], ?_⟩
    rw [map_inv, hcg, map_inv]

theorem slScalarCenter_eq_center (n : ℕ) (K : Type u) [Field K] :
    slScalarCenter n K = Subgroup.center (Matrix.SpecialLinearGroup (Fin n) K) := by
  ext g
  change (∃ c : Kˣ, c ^ n = 1 ∧
    Matrix.SpecialLinearGroup.toGL g = Matrix.GeneralLinearGroup.scalar (Fin n) c) ↔ _
  constructor
  · rintro ⟨c, _hc, hcg⟩
    apply (Matrix.SpecialLinearGroup.toGL_mem_center_iff g).mp
    rw [hcg, Matrix.GeneralLinearGroup.center_eq_range_scalar]
    exact ⟨c, rfl⟩
  · intro hg
    have hGL := (Matrix.SpecialLinearGroup.toGL_mem_center_iff g).mpr hg
    rw [Matrix.GeneralLinearGroup.center_eq_range_scalar] at hGL
    obtain ⟨c, hc⟩ := hGL
    refine ⟨c, ?_, hc.symm⟩
    have hdet := congrArg Matrix.GeneralLinearGroup.det hc
    simpa only [Matrix.GeneralLinearGroup.det_scalar, Fintype.card_fin,
      Matrix.SpecialLinearGroup.coeToGL_det] using hdet

instance slScalarCenterNormal (n : ℕ) (K : Type u) [Field K] :
    (slScalarCenter n K).Normal := by
  rw [slScalarCenter_eq_center]
  infer_instance

abbrev ScalarProjectiveSpecialLinear (n : ℕ) (K : Type u) [Field K] :=
  Matrix.SpecialLinearGroup (Fin n) K ⧸ slScalarCenter n K

@[expose] def scalarProjectiveSpecialLinearEquiv (n : ℕ) (K : Type u) [Field K] :
    ScalarProjectiveSpecialLinear n K ≃* Matrix.ProjectiveSpecialLinearGroup (Fin n) K :=
  QuotientGroup.quotientMulEquivOfEq (slScalarCenter_eq_center n K)

theorem scalarProjectiveSpecialLinearEquiv_mk (n : ℕ) (K : Type u) [Field K]
    (g : Matrix.SpecialLinearGroup (Fin n) K) :
    scalarProjectiveSpecialLinearEquiv n K ((QuotientGroup.mk' (slScalarCenter n K)) g) =
      (QuotientGroup.mk' (Subgroup.center (Matrix.SpecialLinearGroup (Fin n) K))) g :=
  QuotientGroup.quotientMulEquivOfEq_mk (slScalarCenter_eq_center n K) g

end

end CFSG.ComponentClassification.CatalogueBHigherLinearInner
