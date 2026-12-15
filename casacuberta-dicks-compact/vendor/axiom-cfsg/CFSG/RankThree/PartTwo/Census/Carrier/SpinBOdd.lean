/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/PartTwo/Census/Carrier/SpinBOdd.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: trailing `CatalogBridgeFor` corollary block (B1 interface, Blueprint.Catalog) dropped by `axiom_stage_fixes.sh`.
-- VENDOR: TauCeti module moves `TypeB.SerreRelations` → `TypeB.Serre.Relations`, `CFSG.TypeD` → `CFSG.TypeD.Basic`.

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.ClassicalGroups.Orthogonal.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Universal.Spin.Action
public import CFSG.LieType.Universal.SpinOmega.Center
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.LocalRank.SolvablePrimeComplementCore
public import CFSG.RankThree.LocalRank.ThetaPlaneCentralLine
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinBOrth
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinBPoints
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinDOdd
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinDPoints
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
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
public import Mathlib.GroupTheory.PresentedGroup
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
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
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
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Bool
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.HopfAlgebra.HopfIdeal.Basic
public import TauCeti.Algebra.Lie.Orthogonal.TypeB.Serre.Relations
public import TauCeti.Algebra.Lie.Orthogonal.TypeB.SpinCarrier.FixedPoints
public import TauCeti.Algebra.Lie.Orthogonal.TypeB.SpinCarrier.Generation
public import TauCeti.Algebra.Lie.Orthogonal.TypeB.SpinCarrier.IntegralMatrix
public import TauCeti.Algebra.Lie.Orthogonal.TypeD.SpinCarrier.FixedPoints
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
public import TauCeti.GroupTheory.Presentation.GroupPresentation
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.FieldCoordinates
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Presentation
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeB.Basic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeB.Two.SpinAgreement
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
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.GraphTwisted
import all TauCeti.GroupTheory.SpecificGroups.CFSG.TypeB.Basic
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Frobenius
import all TauCeti.Algebra.CharP.Frobenius.Fixed

public noncomputable section

namespace CFSG.RankThree.PartTwo.Census.Carrier.SpinB

open TauCeti CFSG.Assembly.LowTwoRank CFSG.LieType.Universal.Spin
open CFSG.RankThree.PartTwo.Census.Carrier.SpinD (dcqEquivOfCentralKernel)

theorem two_ne_zero_frobeniusFixedSubfield {A : Type} [Field A] {p : ℕ} [Fact p.Prime]
    [CharP A p] (hp : p ≠ 2) (k : ℕ) : (2 : ↥(frobeniusFixedSubfield A p k)) ≠ 0 := by
  intro h
  have h' : ((2 : ℕ) : ↥(frobeniusFixedSubfield A p k)) = 0 := by rwa [Nat.cast_ofNat]
  rw [CharP.cast_eq_zero_iff _ p] at h'
  exact hp ((Nat.prime_dvd_prime_iff_eq Fact.out Nat.prime_two).mp h')

def typeBGroupEquivStatedProj_odd (r : ℕ) (q : PrimePower) (hv : (LieTypeIndex.B r q).Valid)
    (hp : q.p ≠ 2) (hr : 3 ≤ r) :
    ValidLieTypeIndex.Group ⟨.B r q, hv⟩ ≃*
      StatedProj (StatedOmega
        (StatedQuadOdd r ↥(ValidLieTypeIndex.fixedField ⟨.B r q, hv⟩))) := by
  cases r with
  | zero => exact absurd hr (by omega)
  | succ m =>
    have h2 := two_ne_zero_frobeniusFixedSubfield
      (A := ValidLieTypeIndex.Closure ⟨.B (m + 1) q, hv⟩)
      (fun h => hp ((show ValidLieTypeIndex.characteristic ⟨.B (m + 1) q, hv⟩ = q.p from
        LieTypeIndex.characteristic_B (m + 1) q).symm.trans h))
      (ValidLieTypeIndex.fieldExponent ⟨.B (m + 1) q, hv⟩)
    have hperf := isPerfect_statedOmega_quadOdd (n := m + 1) h2 hr
    have hperf' : ⁅StatedOmega (StatedQuadOdd (m + 1) ↥(frobeniusFixedSubfield
          (ValidLieTypeIndex.Closure ⟨.B (m + 1) q, hv⟩)
          (ValidLieTypeIndex.characteristic ⟨.B (m + 1) q, hv⟩)
          (ValidLieTypeIndex.fieldExponent ⟨.B (m + 1) q, hv⟩))),
        StatedOmega (StatedQuadOdd (m + 1) ↥(frobeniusFixedSubfield
          (ValidLieTypeIndex.Closure ⟨.B (m + 1) q, hv⟩)
          (ValidLieTypeIndex.characteristic ⟨.B (m + 1) q, hv⟩)
          (ValidLieTypeIndex.fieldExponent ⟨.B (m + 1) q, hv⟩)))⁆ =
        StatedOmega (StatedQuadOdd (m + 1) ↥(frobeniusFixedSubfield
          (ValidLieTypeIndex.Closure ⟨.B (m + 1) q, hv⟩)
          (ValidLieTypeIndex.characteristic ⟨.B (m + 1) q, hv⟩)
          (ValidLieTypeIndex.fieldExponent ⟨.B (m + 1) q, hv⟩))) := by
      rw [← Subgroup.map_subtype_commutator, hperf.commutator_eq_top, Subgroup.map_top,
        Subgroup.range_subtype]
    let e1 : ValidLieTypeIndex.Group ⟨.B (m + 1) q, hv⟩ ≃* DerivedCentralQuotient
        ↥(TypeBSpinCarrier.points m ↥(frobeniusFixedSubring
          (ValidLieTypeIndex.Closure ⟨.B (m + 1) q, hv⟩)
          (ValidLieTypeIndex.characteristic ⟨.B (m + 1) q, hv⟩)
          (ValidLieTypeIndex.fieldExponent ⟨.B (m + 1) q, hv⟩))) :=
      DerivedCentralQuotient.congr (TypeBSpinCarrier.pointsMulEquivFixedSubgroupFrobenius m
        (ValidLieTypeIndex.characteristic ⟨.B (m + 1) q, hv⟩)
        (ValidLieTypeIndex.fieldExponent ⟨.B (m + 1) q, hv⟩)
        (ValidLieTypeIndex.Closure ⟨.B (m + 1) q, hv⟩)).symm
    let e2 := dcqEquivOfCentralKernel (orthPointsB m _) (orthPointsB_ker_le_center m)
      (commutator_rangeB m h2 (by omega)) hperf'
    let e3 := QuotientGroup.quotientMulEquivOfEq (center_statedOmega_quadOdd (K := ↥(
      frobeniusFixedSubfield (ValidLieTypeIndex.Closure ⟨.B (m + 1) q, hv⟩)
        (ValidLieTypeIndex.characteristic ⟨.B (m + 1) q, hv⟩)
        (ValidLieTypeIndex.fieldExponent ⟨.B (m + 1) q, hv⟩))) (n := m + 1) h2 hr)
    exact e1.trans (e2.trans e3)

end CFSG.RankThree.PartTwo.Census.Carrier.SpinB

