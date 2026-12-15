/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/PartTwo/Census/Carrier/SpinDOdd.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: trailing `CatalogBridgeFor` corollary block (B1 interface, Blueprint.Catalog) dropped by `axiom_stage_fixes.sh`.
-- VENDOR: TauCeti module moves `TypeB.SerreRelations` → `TypeB.Serre.Relations`, `CFSG.TypeD` → `CFSG.TypeD.Basic`.

import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.GraphTwisted
import all TauCeti.GroupTheory.SpecificGroups.CFSG.TypeD.Basic
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Frobenius
import all TauCeti.Algebra.CharP.Frobenius.Fixed
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.ClassicalGroups.Orthogonal.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Universal.Spin.Action
public import CFSG.LieType.Universal.SpinOmega.Center
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinBFrame
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinBPoints
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinDFrame
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinDPoints
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinFrame
public import CFSG.RankThree.PartTwo.Census.Spin.Basic
public import CFSG.RankThree.PartTwo.Census.Spin.CarrierB
public import CFSG.RankThree.PartTwo.Census.Spin.CarrierBTheta
public import CFSG.RankThree.PartTwo.Census.Spin.CarrierD
public import CFSG.RankThree.PartTwo.Census.Spin.CarrierDTheta
public import CFSG.RankThree.PartTwo.Census.Spin.Witness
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
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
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
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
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
public import Mathlib.LinearAlgebra.CliffordAlgebra.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.Domain
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.TypeStar
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.HopfAlgebra.HopfIdeal.Basic
public import TauCeti.Algebra.Lie.Orthogonal.TypeB.Serre.Relations
public import TauCeti.Algebra.Lie.Orthogonal.TypeB.SpinCarrier.Generation
public import TauCeti.Algebra.Lie.Orthogonal.TypeB.SpinCarrier.IntegralMatrix
public import TauCeti.Algebra.Lie.Orthogonal.TypeD.SpinCarrier.Generation
public import TauCeti.Algebra.Lie.Orthogonal.TypeD.SpinCarrier.IntegralMatrix
public import TauCeti.Algebra.Lie.Presentation.Serre
public import TauCeti.Algebra.Lie.Sl2.SquareZero
public import TauCeti.Algebra.Lie.Symplectic.StandardCarrier.FixedPoints
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.DerivedCentralQuotient
public import TauCeti.GroupTheory.FixedSubgroup
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.FieldCoordinates
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement
public import TauCeti.LinearAlgebra.CliffordAlgebra.CentralSimple.Basic
public import TauCeti.LinearAlgebra.CliffordAlgebra.Grading
public import TauCeti.LinearAlgebra.CliffordAlgebra.PBW
public import TauCeti.LinearAlgebra.CliffordAlgebra.Spin.Basic
public import TauCeti.LinearAlgebra.CliffordAlgebra.Spin.Kernel
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.QuadraticForm.CartanDieudonne.Basic
public import TauCeti.LinearAlgebra.QuadraticForm.OrthogonalGroup.Basic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.TensorProduct.Separation
public import TauCeti.RepresentationTheory.Spin.Polarization.Basic
public import TauCeti.RepresentationTheory.Spin.Structure
public import TauCeti.Algebra.Lie.Orthogonal.TypeD.SpinCarrier.FixedPoints

public noncomputable section

namespace CFSG.RankThree.PartTwo.Census.Carrier.SpinD

open TauCeti TauCeti.TypeDSpinCarrier SpinFrame CFSG.Assembly.LowTwoRank
open CFSG.LieType.Universal.Spin
open scoped commutatorElement

section CentralKernel

variable {G : Type*} [Group G]

theorem commutatorElement_mul_right_of_mem_center {x a b : G}
    (hb : ⁅x, b⁆ ∈ Subgroup.center G) : ⁅x, a * b⁆ = ⁅x, b⁆ * ⁅x, a⁆ := by
  have hc := Subgroup.mem_center_iff.mp hb
  calc ⁅x, a * b⁆ = (x * a * x⁻¹) * ⁅x, b⁆ * a⁻¹ := by
        simp only [commutatorElement_def]
        group
    _ = ⁅x, b⁆ * (x * a * x⁻¹) * a⁻¹ := by rw [hc (x * a * x⁻¹)]
    _ = ⁅x, b⁆ * ⁅x, a⁆ := by
        simp only [commutatorElement_def]
        group

theorem commutator_le_centralizer_of_mem_center (P : Subgroup G) {x : G}
    (hx : ∀ y ∈ P, ⁅x, y⁆ ∈ Subgroup.center G) : ⁅P, P⁆ ≤ Subgroup.centralizer {x} := by
  rw [Subgroup.commutator_le]
  intro a ha b hb
  have hmul : ∀ {y z : G}, z ∈ P → ⁅x, y * z⁆ = ⁅x, z⁆ * ⁅x, y⁆ := fun hz =>
    commutatorElement_mul_right_of_mem_center (hx _ hz)
  have hinv : ∀ {y : G}, y ∈ P → ⁅x, y⁻¹⁆ = ⁅x, y⁆⁻¹ := fun {y} hy => by
    have h := hmul (y := y) (inv_mem hy)
    rw [mul_inv_cancel, commutatorElement_one_right] at h
    exact (eq_inv_of_mul_eq_one_left h.symm)
  have hcomm : ∀ {y z : G}, y ∈ P → z ∈ P → ⁅x, y⁆ * ⁅x, z⁆ = ⁅x, z⁆ * ⁅x, y⁆ :=
    fun {_ z} hy _ => (Subgroup.mem_center_iff.mp (hx _ hy) ⁅x, z⁆).symm
  have key : ⁅x, ⁅a, b⁆⁆ = 1 := by
    rw [commutatorElement_def a b, hmul (inv_mem hb), hmul (inv_mem ha), hmul hb, hinv ha,
      hinv hb]
    have h1 := hcomm ha hb
    calc ⁅x, b⁆⁻¹ * (⁅x, a⁆⁻¹ * (⁅x, b⁆ * ⁅x, a⁆))
        = ⁅x, b⁆⁻¹ * (⁅x, a⁆⁻¹ * (⁅x, a⁆ * ⁅x, b⁆)) := by rw [h1]
      _ = 1 := by group
  rw [Subgroup.mem_centralizer_singleton_iff]
  exact ((commutatorElement_eq_one_iff_mul_comm).mp key).symm

def dcqEquivOfCentralKernel {H M : Type*} [Group H] [Group M] (ψ : H →* M)
    (hker : ψ.ker ≤ Subgroup.center H) {Ω : Subgroup M} (h : ⁅ψ.range, ψ.range⁆ = Ω)
    (hperf : ⁅Ω, Ω⁆ = Ω) : DerivedCentralQuotient H ≃* ↥Ω ⧸ Subgroup.center ↥Ω := by
  have hmap : (_root_.commutator H).map ψ = Ω := by
    rw [_root_.commutator_def, Subgroup.map_commutator, Subgroup.map_top, h]
  have hmem : ∀ x : _root_.commutator H, ψ x ∈ Ω := fun x => hmap ▸ ⟨x, x.2, rfl⟩
  let ψP : _root_.commutator H →* Ω := (ψ.comp (_root_.commutator H).subtype).codRestrict Ω hmem
  have hsurj : Function.Surjective ψP := by
    rintro ⟨y, hy⟩
    rw [← hmap] at hy
    obtain ⟨x, hx, rfl⟩ := hy
    exact ⟨⟨x, hx⟩, rfl⟩
  let f : _root_.commutator H →* ↥Ω ⧸ Subgroup.center ↥Ω :=
    (QuotientGroup.mk' (Subgroup.center ↥Ω)).comp ψP
  have hf : Function.Surjective f :=
    (QuotientGroup.mk'_surjective _).comp hsurj
  have hkerf : Subgroup.center (_root_.commutator H) = f.ker := by
    ext x
    rw [MonoidHom.mem_ker, MonoidHom.comp_apply, QuotientGroup.mk'_apply,
      QuotientGroup.eq_one_iff]
    constructor
    · intro hx
      rw [Subgroup.mem_center_iff]
      intro ω
      obtain ⟨y, rfl⟩ := hsurj ω
      rw [← map_mul, ← map_mul, Subgroup.mem_center_iff.mp hx y]
    · intro hx
      have hcom : ∀ y ∈ _root_.commutator H, ⁅(x : H), y⁆ ∈ Subgroup.center H := by
        intro y hy
        apply hker
        rw [MonoidHom.mem_ker, map_commutatorElement]
        have h1 := Subgroup.mem_center_iff.mp hx (ψP ⟨y, hy⟩)
        have h2 : ψ (x : H) * ψ y = ψ y * ψ (x : H) :=
          (congrArg Subtype.val h1).symm
        exact (commutatorElement_eq_one_iff_mul_comm).mpr h2
      have hcent := commutator_le_centralizer_of_mem_center (_root_.commutator H) hcom
      rw [Subgroup.mem_center_iff]
      intro y
      have hy' : ψ (y : H) ∈ (⁅_root_.commutator H, _root_.commutator H⁆).map ψ := by
        rw [Subgroup.map_commutator, hmap, hperf]
        exact hmem y
      obtain ⟨y', hy'm, hy'e⟩ := hy'
      have hz : y'⁻¹ * (y : H) ∈ Subgroup.center H := by
        apply hker
        rw [MonoidHom.mem_ker, map_mul, map_inv, hy'e, inv_mul_cancel]
      have hxy' : (x : H) * y' = y' * (x : H) :=
        ((Subgroup.mem_centralizer_singleton_iff).mp (hcent hy'm)).symm
      apply Subtype.ext
      rw [Subgroup.coe_mul, Subgroup.coe_mul]
      calc (y : H) * (x : H) = y' * (y'⁻¹ * (y : H)) * (x : H) := by group
        _ = y' * ((x : H) * (y'⁻¹ * (y : H))) := by
            rw [mul_assoc, (Subgroup.mem_center_iff.mp hz (x : H))]
        _ = (x : H) * (y : H) := by
            rw [← mul_assoc, ← hxy', mul_assoc, ← mul_assoc y', mul_inv_cancel, one_mul]
  exact (QuotientGroup.quotientMulEquivOfEq hkerf).trans
    (QuotientGroup.quotientKerEquivOfSurjective f hf)

end CentralKernel

section Kernel

variable (n : ℕ) (hn : 4 ≤ n)

theorem orthPoints_ker_le_center (K : Type) [Field K] :
    (orthPoints n hn K).ker ≤ Subgroup.center (points n hn K) := by
  intro g hg
  rw [MonoidHom.mem_ker] at hg
  have hρ : (frame n).rho K (g : GL (Fin (dimension n)) K) = 1 := by
    rw [← coe_orthPoints, hg, Units.val_one]
  have hcomm : ∀ a, ((g : Matrix.GeneralLinearGroup (Fin (dimension n)) K) :
      Matrix (Fin (dimension n)) (Fin (dimension n)) K) * (frame n).gamA K a =
      (frame n).gamA K a * ((g : Matrix.GeneralLinearGroup (Fin (dimension n)) K) :
        Matrix (Fin (dimension n)) (Fin (dimension n)) K) := fun a => by
    have h := (frame n).conj_eq_of_rho_eq_one (points_le_normGroup n hn K g.2) hρ a
    have hgg : (↑(g : Matrix.GeneralLinearGroup (Fin (dimension n)) K)⁻¹ :
        Matrix (Fin (dimension n)) (Fin (dimension n)) K) *
        ((g : Matrix.GeneralLinearGroup (Fin (dimension n)) K) :
          Matrix (Fin (dimension n)) (Fin (dimension n)) K) = 1 := by
      rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
    calc ((g : Matrix.GeneralLinearGroup (Fin (dimension n)) K) :
          Matrix (Fin (dimension n)) (Fin (dimension n)) K) * (frame n).gamA K a
        = ((g : Matrix.GeneralLinearGroup (Fin (dimension n)) K) :
            Matrix (Fin (dimension n)) (Fin (dimension n)) K) * (frame n).gamA K a *
          ((↑(g : Matrix.GeneralLinearGroup (Fin (dimension n)) K)⁻¹ :
            Matrix (Fin (dimension n)) (Fin (dimension n)) K) *
          ((g : Matrix.GeneralLinearGroup (Fin (dimension n)) K) :
            Matrix (Fin (dimension n)) (Fin (dimension n)) K)) := by rw [hgg, mul_one]
      _ = _ := by rw [← mul_assoc, h]
  have hs := eq_smul_one_of_commute n _ hcomm
  rw [Subgroup.mem_center_iff]
  intro h
  apply Subtype.ext
  apply Units.ext
  simp only [Subgroup.coe_mul, Units.val_mul]
  rw [hs, Matrix.mul_smul, Matrix.smul_mul, mul_one, one_mul]

end Kernel

def typeDGroupEquivStatedProj_of_valid (r : ℕ) (q : PrimePower) (hv : (LieTypeIndex.D r q).Valid) :
    ValidLieTypeIndex.Group ⟨.D r q, hv⟩ ≃*
      StatedProj (StatedOmega
        (StatedQuadPlus r ↥(ValidLieTypeIndex.fixedField ⟨.D r q, hv⟩))) := by
  have hr : 4 ≤ r := (LieTypeIndex.inStandardRange_iff _).mp ((LieTypeIndex.valid_iff _).mp hv).1
  have hperf := isPerfect_statedOmega_quadPlus (n := r)
    (K := ↥(frobeniusFixedSubfield (ValidLieTypeIndex.Closure ⟨.D r q, hv⟩)
      (ValidLieTypeIndex.characteristic ⟨.D r q, hv⟩)
      (ValidLieTypeIndex.fieldExponent ⟨.D r q, hv⟩))) (by omega)
  have hperf' : ⁅StatedOmega (StatedQuadPlus r ↥(frobeniusFixedSubfield
        (ValidLieTypeIndex.Closure ⟨.D r q, hv⟩) (ValidLieTypeIndex.characteristic ⟨.D r q, hv⟩)
        (ValidLieTypeIndex.fieldExponent ⟨.D r q, hv⟩))),
      StatedOmega (StatedQuadPlus r ↥(frobeniusFixedSubfield
        (ValidLieTypeIndex.Closure ⟨.D r q, hv⟩) (ValidLieTypeIndex.characteristic ⟨.D r q, hv⟩)
        (ValidLieTypeIndex.fieldExponent ⟨.D r q, hv⟩)))⁆ =
      StatedOmega (StatedQuadPlus r ↥(frobeniusFixedSubfield
        (ValidLieTypeIndex.Closure ⟨.D r q, hv⟩) (ValidLieTypeIndex.characteristic ⟨.D r q, hv⟩)
        (ValidLieTypeIndex.fieldExponent ⟨.D r q, hv⟩))) := by
    rw [← Subgroup.map_subtype_commutator, hperf.commutator_eq_top, Subgroup.map_top,
      Subgroup.range_subtype]
  let e1 : ValidLieTypeIndex.Group ⟨.D r q, hv⟩ ≃* DerivedCentralQuotient
      ↥(TypeDSpinCarrier.points r hr ↥(frobeniusFixedSubring
        (ValidLieTypeIndex.Closure ⟨.D r q, hv⟩) (ValidLieTypeIndex.characteristic ⟨.D r q, hv⟩)
        (ValidLieTypeIndex.fieldExponent ⟨.D r q, hv⟩))) :=
    DerivedCentralQuotient.congr (TypeDSpinCarrier.pointsMulEquivFixedSubgroupFrobenius r hr
      (ValidLieTypeIndex.characteristic ⟨.D r q, hv⟩)
      (ValidLieTypeIndex.fieldExponent ⟨.D r q, hv⟩)
      (ValidLieTypeIndex.Closure ⟨.D r q, hv⟩)).symm
  let e2 := dcqEquivOfCentralKernel (orthPoints r hr _) (orthPoints_ker_le_center r hr _)
    (commutator_range r hr) hperf'
  let e3 := QuotientGroup.quotientMulEquivOfEq (center_statedOmega_quadPlus (K := ↥(
    frobeniusFixedSubfield (ValidLieTypeIndex.Closure ⟨.D r q, hv⟩)
      (ValidLieTypeIndex.characteristic ⟨.D r q, hv⟩)
      (ValidLieTypeIndex.fieldExponent ⟨.D r q, hv⟩))) (n := r) (by omega))
  exact e1.trans (e2.trans e3)

end CFSG.RankThree.PartTwo.Census.Carrier.SpinD

