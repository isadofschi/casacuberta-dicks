/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueBLinearSemilinearFaithfulness.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearFieldAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBLinearSemilinearAction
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PerfectCentralAutomorphism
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
public import Mathlib.Tactic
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

theorem specialLinear_perfect (n : ℕ) (K : Type u) [Field K] [Finite K]
    (hn : 2 ≤ n) (hparameter : 3 ≤ n ∨ 4 ≤ Nat.card K) :
    Group.IsPerfect (SpecialLinearGroup (Fin n) K) := by
  apply CatalogueBGeneralLinear.specialLinear_perfect n K hn
  · rcases hparameter with hn3 | hq4
    · exact Or.inl (by omega)
    · exact Or.inr (by omega)
  · rcases hparameter with hn3 | hq4
    · exact Or.inl (by omega)
    · exact Or.inr (by omega)

theorem slSemilinearAction_eq_one_of_eq_one
    (n : ℕ) (K : Type u) [Field K] [Finite K]
    (hn : 2 ≤ n) (hparameter : 3 ≤ n ∨ 4 ≤ Nat.card K)
    (A : GeneralLinearGroup (Fin n) K) (sigma : K ≃+* K)
    (hidentity : semilinearAction n K A sigma = 1) :
    slSemilinearAction n K A sigma = 1 := by
  apply CFSG.GorensteinWalter.perfect_central_automorphism_eq
    (specialLinear_perfect n K hn hparameter) (slSemilinearAction n K A sigma)
    (MulEquiv.refl (SpecialLinearGroup (Fin n) K))
  intro g
  let q := QuotientGroup.mk' (Subgroup.center (SpecialLinearGroup (Fin n) K))
  have hproj : q (slSemilinearAction n K A sigma g) = q g := by
    rw [← semilinearAction_mk, hidentity]
    rfl
  have hdelta : q (slSemilinearAction n K A sigma g * g⁻¹) = 1 := by
    rw [map_mul, map_inv, hproj, mul_inv_cancel]
  have hmem : slSemilinearAction n K A sigma g * g⁻¹ ∈ q.ker := hdelta
  rwa [QuotientGroup.ker_mk'] at hmem

theorem semilinear_commutation_of_eq_one
    (n : ℕ) (K : Type u) [Field K] [Finite K]
    (hn : 2 ≤ n) (hparameter : 3 ≤ n ∨ 4 ≤ Nat.card K)
    (A : GeneralLinearGroup (Fin n) K) (sigma : K ≃+* K)
    (hidentity : semilinearAction n K A sigma = 1)
    (g : SpecialLinearGroup (Fin n) K) :
    A * glFieldAut (Fin n) K sigma (SpecialLinearGroup.toGL g) =
      SpecialLinearGroup.toGL g * A := by
  have hsl := slSemilinearAction_eq_one_of_eq_one n K hn hparameter A sigma hidentity
  have heq : A * glFieldAut (Fin n) K sigma (SpecialLinearGroup.toGL g) * A⁻¹ =
      SpecialLinearGroup.toGL g := by
    rw [← slSemilinearAction_toGL, hsl]
    rfl
  exact mul_inv_eq_iff_eq_mul.mp heq

theorem unit_scalar_of_semilinearAction_eq_one
    (n : ℕ) (K : Type u) [Field K] [Finite K]
    (hn : 2 ≤ n) (hparameter : 3 ≤ n ∨ 4 ≤ Nat.card K)
    (A : GeneralLinearGroup (Fin n) K) (sigma : K ≃+* K)
    (hidentity : semilinearAction n K A sigma = 1) :
    ∃ c : Kˣ, GeneralLinearGroup.scalar (Fin n) c = A := by
  have hscalar : A.val ∈ Set.range (Matrix.scalar (Fin n)) := by
    apply Matrix.mem_range_scalar_of_commute_single
    intro i j hij
    let g : SpecialLinearGroup (Fin n) K := SpecialLinearGroup.transvection hij 1
    have hfield : glFieldAut (Fin n) K sigma (SpecialLinearGroup.toGL g) =
        SpecialLinearGroup.toGL g := by
      apply GeneralLinearGroup.ext
      intro k l
      change sigma (Matrix.transvection i j 1 k l) = Matrix.transvection i j 1 k l
      simp [Matrix.transvection, Matrix.single, Matrix.one_apply]
    have hcomm := semilinear_commutation_of_eq_one n K hn hparameter A sigma hidentity g
    rw [hfield] at hcomm
    have hmatrix := congrArg Units.val hcomm.symm
    change Matrix.transvection i j 1 * A.val = A.val * Matrix.transvection i j 1 at hmatrix
    change Matrix.single i j 1 * A.val = A.val * Matrix.single i j 1
    simpa only [Matrix.transvection, Matrix.add_mul, Matrix.mul_add,
      Matrix.one_mul, Matrix.mul_one, add_left_cancel_iff] using hmatrix
  have hcenter := GeneralLinearGroup.mem_center_iff_val_mem_range_scalar.mpr hscalar
  rw [GeneralLinearGroup.center_eq_range_scalar] at hcenter
  exact hcenter

theorem field_eq_one_of_semilinearAction_eq_one
    (n : ℕ) (K : Type u) [Field K] [Finite K]
    (hn : 2 ≤ n) (hparameter : 3 ≤ n ∨ 4 ≤ Nat.card K)
    (A : GeneralLinearGroup (Fin n) K) (sigma : K ≃+* K)
    (hidentity : semilinearAction n K A sigma = 1) : sigma = 1 := by
  obtain ⟨c, hscalar⟩ := unit_scalar_of_semilinearAction_eq_one n K hn hparameter
    A sigma hidentity
  let i : Fin n := ⟨0, by omega⟩
  let j : Fin n := ⟨1, by omega⟩
  have hij : i ≠ j := by intro h; have := congrArg Fin.val h; simp [i, j] at this
  apply RingEquiv.ext
  intro a
  let g : SpecialLinearGroup (Fin n) K := SpecialLinearGroup.transvection hij a
  have hcomm := semilinear_commutation_of_eq_one n K hn hparameter A sigma hidentity g
  rw [← hscalar, GeneralLinearGroup.scalar_commute] at hcomm
  have hfixed : glFieldAut (Fin n) K sigma (SpecialLinearGroup.toGL g) =
      SpecialLinearGroup.toGL g := mul_right_cancel hcomm
  have hentry := congrArg (fun M : GeneralLinearGroup (Fin n) K => M i j) hfixed
  change sigma (Matrix.transvection i j a i j) = Matrix.transvection i j a i j at hentry
  simpa [Matrix.transvection, Matrix.single, Matrix.one_apply, hij] using hentry

theorem semilinearAction_eq_one_iff
    (n : ℕ) (K : Type u) [Field K] [Finite K]
    (hn : 2 ≤ n) (hparameter : 3 ≤ n ∨ 4 ≤ Nat.card K)
    (A : GeneralLinearGroup (Fin n) K) (sigma : K ≃+* K) :
    semilinearAction n K A sigma = 1 ↔
      sigma = 1 ∧ ∃ c : Kˣ, GeneralLinearGroup.scalar (Fin n) c = A := by
  constructor
  · intro hidentity
    exact ⟨field_eq_one_of_semilinearAction_eq_one n K hn hparameter A sigma hidentity,
      unit_scalar_of_semilinearAction_eq_one n K hn hparameter A sigma hidentity⟩
  · rintro ⟨rfl, c, rfl⟩
    rw [semilinearAction_scalar, map_one]

theorem involution_scalar_cocycle
    (n : ℕ) (K : Type u) [Field K] [Finite K]
    (hn : 2 ≤ n) (hparameter : 3 ≤ n ∨ 4 ≤ Nat.card K)
    (A : GeneralLinearGroup (Fin n) K) (sigma : K ≃+* K)
    (hsquare : semilinearAction n K A sigma ^ 2 = 1) :
    sigma ^ 2 = 1 ∧ ∃ c : Kˣ,
      GeneralLinearGroup.scalar (Fin n) c = A * glFieldAut (Fin n) K sigma A := by
  rw [semilinearAction_sq] at hsquare
  exact (semilinearAction_eq_one_iff n K hn hparameter _ _).mp hsquare

end

end CFSG.ComponentClassification.CatalogueBLinearSemilinear
