/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/PartTwo/Census/Carrier/SpinTDOdd.lean`.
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
public import CFSG.LieType.Universal.Spin.Chevalley.Basic
public import CFSG.LieType.Universal.SpinOmega.Center
public import CFSG.LocalAnalysis.QuasithinUnique.SQTK.TypeCCarrier
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.LocalRank.SolvablePrimeComplementCore
public import CFSG.RankThree.LocalRank.ThetaPlaneCentralLine
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinBPoints
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinDOdd
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinDPoints
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinDTwist
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinFrame
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinTDBridge
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinTDForm
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinTDGroup
public import CFSG.RankThree.PartTwo.Census.Spin.Basic
public import CFSG.RankThree.PartTwo.Census.Spin.CarrierB
public import CFSG.RankThree.PartTwo.Census.Spin.CarrierD
public import CFSG.RankThree.PartTwo.Census.Spin.Witness
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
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
public import Mathlib.FieldTheory.Finite.Basic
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
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeD.Basic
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
import all TauCeti.GroupTheory.SpecificGroups.CFSG.TypeD.Basic
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Frobenius
import all TauCeti.Algebra.CharP.Frobenius.Fixed

public noncomputable section

namespace CFSG.RankThree.PartTwo.Census.Carrier.SpinD

open TauCeti TauCeti.TypeDSpinCarrier CFSG.Assembly.LowTwoRank CFSG.LieType.Universal.Spin
open SpinFrame

section Twisted

variable {m : ℕ} (hn : 4 ≤ m + 1) {L : Type} [Field L] (θ : L →+* L)

@[expose] def sigmaGL : GL (DI (m + 1)) L →* GL (DI (m + 1)) L :=
  ((tauM m).reindexGL L).toMonoidHom.comp (Matrix.GeneralLinearGroup.map θ)

theorem coe_sigmaGL (A : GL (DI (m + 1)) L) :
    ((sigmaGL θ A : GL (DI (m + 1)) L) : Matrix (DI (m + 1)) (DI (m + 1)) L) =
      ((A : Matrix (DI (m + 1)) (DI (m + 1)) L).map θ).submatrix (tauM m) (tauM m) := by
  rw [sigmaGL, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, Equiv.coe_reindexGL,
    Equiv.symm_swap]
  rfl

@[expose] def twistedPoints : Subgroup (points (m + 1) hn L) :=
  (fixedSubgroup (sigmaGL θ)).comap (orthPoints (m + 1) hn L)

theorem mem_twistedPoints_iff (g : points (m + 1) hn L) :
    g ∈ twistedPoints hn θ ↔
      (((orthPoints (m + 1) hn L g : GL (DI (m + 1)) L) :
        Matrix (DI (m + 1)) (DI (m + 1)) L).map θ).submatrix (tauM m) (tauM m) =
        ((orthPoints (m + 1) hn L g : GL (DI (m + 1)) L) :
          Matrix (DI (m + 1)) (DI (m + 1)) L) := by
  rw [twistedPoints, Subgroup.mem_comap, mem_fixedSubgroup, Units.ext_iff, coe_sigmaGL]

end Twisted

section Steinberg

variable {m : ℕ} (hn : 4 ≤ m + 1) {L : Type} [Field L] (p : ℕ) [ExpChar L p] (k : ℕ)

abbrev steinbergTD : points (m + 1) hn L →* points (m + 1) hn L :=
  (graphAutPoints (m + 1) hn L).toMonoidHom.comp (frobenius (m + 1) hn p k L)

theorem orthPoints_steinbergTD (g : points (m + 1) hn L) :
    ((orthPoints (m + 1) hn L (steinbergTD hn p k g) : GL (DI (m + 1)) L) :
        Matrix (DI (m + 1)) (DI (m + 1)) L) =
      (((orthPoints (m + 1) hn L g : GL (DI (m + 1)) L) :
        Matrix (DI (m + 1)) (DI (m + 1)) L).map (iterateFrobenius L p k)).submatrix (tauM m)
          (tauM m) := by
  rw [steinbergTD, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, orthPoints_graphAutPoints,
    orthPoints_frobenius]
  rfl

theorem fixedSubgroup_le_twistedPoints :
    fixedSubgroup (steinbergTD hn p k) ≤ twistedPoints hn (iterateFrobenius L p k) := by
  intro g hg
  rw [mem_twistedPoints_iff, ← orthPoints_steinbergTD, (mem_fixedSubgroup.mp hg)]

theorem inv_mul_steinbergTD_mem_ker {g : points (m + 1) hn L}
    (hg : g ∈ twistedPoints hn (iterateFrobenius L p k)) :
    g⁻¹ * steinbergTD hn p k g ∈ (orthPoints (m + 1) hn L).ker := by
  rw [MonoidHom.mem_ker, map_mul, map_inv]
  have h := (mem_twistedPoints_iff hn _ g).mp hg
  rw [← orthPoints_steinbergTD] at h
  rw [Units.ext h, inv_mul_cancel]

theorem inv_mul_steinbergTD_mem_center (g : twistedPoints hn (iterateFrobenius L p k)) :
    (g : points (m + 1) hn L)⁻¹ * steinbergTD hn p k g ∈ Subgroup.center (points (m + 1) hn L) :=
  orthPoints_ker_le_center (m + 1) hn L (inv_mul_steinbergTD_mem_ker hn p k g.2)

@[expose] def deltaTD : twistedPoints hn (iterateFrobenius L p k) →*
    Subgroup.center (points (m + 1) hn L) where
  toFun g := ⟨(g : points (m + 1) hn L)⁻¹ * steinbergTD hn p k g,
    inv_mul_steinbergTD_mem_center hn p k g⟩
  map_one' := by
    apply Subtype.ext
    simp
  map_mul' g h := by
    apply Subtype.ext
    have hc := Subgroup.mem_center_iff.mp (inv_mul_steinbergTD_mem_center hn p k g)
    simp only [Subgroup.coe_mul, map_mul, mul_inv_rev]
    calc (h : points (m + 1) hn L)⁻¹ * (g : points (m + 1) hn L)⁻¹ *
          (steinbergTD hn p k g * steinbergTD hn p k h)
        = (h : points (m + 1) hn L)⁻¹ * ((g : points (m + 1) hn L)⁻¹ * steinbergTD hn p k g) *
            steinbergTD hn p k h := by group
      _ = ((g : points (m + 1) hn L)⁻¹ * steinbergTD hn p k g) * (h : points (m + 1) hn L)⁻¹ *
            steinbergTD hn p k h := by rw [hc]
      _ = _ := by group

theorem commutator_twistedPoints_le :
    _root_.commutator (twistedPoints hn (iterateFrobenius L p k)) ≤
      (fixedSubgroup (steinbergTD hn p k)).subgroupOf
        (twistedPoints hn (iterateFrobenius L p k)) := by
  intro g hg
  have h := Abelianization.commutator_subset_ker (deltaTD hn p k) hg
  rw [MonoidHom.mem_ker] at h
  rw [Subgroup.mem_subgroupOf, mem_fixedSubgroup]
  have h' : (g : points (m + 1) hn L)⁻¹ * steinbergTD hn p k g = 1 := congrArg Subtype.val h
  calc steinbergTD hn p k g = (g : points (m + 1) hn L) *
        ((g : points (m + 1) hn L)⁻¹ * steinbergTD hn p k g) := by group
    _ = g := by rw [h', mul_one]

end Steinberg

section Candidate

variable {m : ℕ} (hn : 4 ≤ m + 1) {L : Type} [Field L] (p : ℕ) [ExpChar L p] (k : ℕ)
  (S : Subfield L) (hS : ∀ x, x ∈ S ↔ iterateFrobenius L p k x = x) {ω : L}
  (hω : ω ≠ iterateFrobenius L p k ω)
  (hθω : iterateFrobenius L p k (iterateFrobenius L p k ω) = ω)

@[expose] def psiFixed : fixedSubgroup (steinbergTD hn (L := L) p k) →* GL (MI m) S :=
  (psiS hn (iterateFrobenius L p k) S hS hω hθω (twistedPoints hn (iterateFrobenius L p k))
    (mem_twistedPoints_iff hn _)).comp
      (Subgroup.inclusion (fixedSubgroup_le_twistedPoints hn p k))

theorem psiFixed_ker_le_center :
    (psiFixed hn p k S hS hω hθω).ker ≤ Subgroup.center _ := by
  intro g hg
  rw [MonoidHom.mem_ker] at hg
  have h1 := congrArg (Matrix.GeneralLinearGroup.map S.subtype) hg
  rw [psiFixed, MonoidHom.comp_apply, map_psiS, map_one, psiL_apply] at h1
  have h2 : orthPoints (m + 1) hn L (g : points (m + 1) hn L) = 1 :=
    conjGL_injective _ (h1.trans (map_one _).symm)
  have hc := orthPoints_ker_le_center (m + 1) hn L (MonoidHom.mem_ker.mpr h2)
  rw [Subgroup.mem_center_iff] at hc ⊢
  intro y
  exact Subtype.ext (hc y)

theorem commutator_range_psiFixed [Finite S] :
    ⁅(psiFixed hn p k S hS hω hθω).range, (psiFixed hn p k S hS hω hθω).range⁆ =
      StatedOmega (StatedQuadMinus (m + 1) S (coefB (iterateFrobenius L p k) S hS hθω)
        (coefC (iterateFrobenius L p k) S hS hθω)) := by
  set ψ' := psiS hn (iterateFrobenius L p k) S hS hω hθω
    (twistedPoints hn (iterateFrobenius L p k)) (mem_twistedPoints_iff hn _)
  have hle : (psiFixed hn p k S hS hω hθω).range ≤ ψ'.range := by
    rintro _ ⟨g, rfl⟩
    exact ⟨_, rfl⟩
  have hΩ := commutator_range_psiS hn (iterateFrobenius L p k) S hS hω hθω
    (twistedPoints hn (iterateFrobenius L p k)) (mem_twistedPoints_iff hn _)
  have hge : StatedOmega (StatedQuadMinus (m + 1) S (coefB (iterateFrobenius L p k) S hS hθω)
      (coefC (iterateFrobenius L p k) S hS hθω)) ≤ (psiFixed hn p k S hS hω hθω).range := by
    rw [← hΩ, ← Subgroup.map_top, ← Subgroup.map_commutator, ← _root_.commutator_def]
    rintro _ ⟨g, hg, rfl⟩
    have hgF := commutator_twistedPoints_le hn p k hg
    rw [Subgroup.mem_subgroupOf] at hgF
    exact ⟨⟨g, hgF⟩, rfl⟩
  apply le_antisymm
  · rw [← hΩ]
    exact Subgroup.commutator_mono hle hle
  · have hperf := isPerfect_statedOmega_quadMinus (K := S) (n := m + 1) hn
      (coef_irreducible _ S hS hθω hω)
    have e : ⁅StatedOmega (StatedQuadMinus (m + 1) S (coefB (iterateFrobenius L p k) S hS hθω)
        (coefC (iterateFrobenius L p k) S hS hθω)),
        StatedOmega (StatedQuadMinus (m + 1) S (coefB (iterateFrobenius L p k) S hS hθω)
        (coefC (iterateFrobenius L p k) S hS hθω))⁆ =
        StatedOmega (StatedQuadMinus (m + 1) S (coefB (iterateFrobenius L p k) S hS hθω)
          (coefC (iterateFrobenius L p k) S hS hθω)) := by
      rw [← Subgroup.map_subtype_commutator, hperf.commutator_eq_top, Subgroup.map_top,
        Subgroup.range_subtype]
    rw [← e]
    exact Subgroup.commutator_mono hge hge

def dcqEquivTwistedFixed [Finite S] :
    DerivedCentralQuotient (fixedSubgroup (steinbergTD hn (L := L) p k)) ≃*
      StatedProj (StatedOmega (StatedQuadMinus (m + 1) S
        (coefB (iterateFrobenius L p k) S hS hθω) (coefC (iterateFrobenius L p k) S hS hθω))) := by
  have hperf := isPerfect_statedOmega_quadMinus (K := S) (n := m + 1) hn
    (coef_irreducible _ S hS hθω hω)
  have e : ⁅StatedOmega (StatedQuadMinus (m + 1) S (coefB (iterateFrobenius L p k) S hS hθω)
      (coefC (iterateFrobenius L p k) S hS hθω)),
      StatedOmega (StatedQuadMinus (m + 1) S (coefB (iterateFrobenius L p k) S hS hθω)
      (coefC (iterateFrobenius L p k) S hS hθω))⁆ =
      StatedOmega (StatedQuadMinus (m + 1) S (coefB (iterateFrobenius L p k) S hS hθω)
        (coefC (iterateFrobenius L p k) S hS hθω)) := by
    rw [← Subgroup.map_subtype_commutator, hperf.commutator_eq_top, Subgroup.map_top,
      Subgroup.range_subtype]
  exact (dcqEquivOfCentralKernel (psiFixed hn p k S hS hω hθω)
    (psiFixed_ker_le_center hn p k S hS hω hθω)
    (commutator_range_psiFixed hn p k S hS hω hθω) e).trans
    (QuotientGroup.quotientMulEquivOfEq (center_statedOmega_quadMinus hn
      (coef_irreducible _ S hS hθω hω)))

end Candidate

theorem exists_typeTwistedDGroupEquivStatedProj_of_valid (r : ℕ) (q : PrimePower)
    (hv : (LieTypeIndex.twistedD r q).Valid) :
    ∃ b c : ↥(ValidLieTypeIndex.fixedField ⟨.twistedD r q, hv⟩),
      (∀ s, s ^ 2 + b * s + c ≠ 0) ∧
        Nonempty (ValidLieTypeIndex.Group ⟨.twistedD r q, hv⟩ ≃*
          StatedProj (StatedOmega
            (StatedQuadMinus r ↥(ValidLieTypeIndex.fixedField ⟨.twistedD r q, hv⟩) b c))) := by
  have hr : 4 ≤ r := (LieTypeIndex.inStandardRange_iff _).mp ((LieTypeIndex.valid_iff _).mp hv).1
  obtain ⟨m, rfl⟩ : ∃ m, r = m + 1 := ⟨r - 1, by omega⟩
  have hS : ∀ x, x ∈ ValidLieTypeIndex.fixedField ⟨.twistedD (m + 1) q, hv⟩ ↔
      iterateFrobenius (ValidLieTypeIndex.Closure ⟨.twistedD (m + 1) q, hv⟩)
        (ValidLieTypeIndex.characteristic ⟨.twistedD (m + 1) q, hv⟩)
        (ValidLieTypeIndex.fieldExponent ⟨.twistedD (m + 1) q, hv⟩) x = x := by
    intro x
    rw [ValidLieTypeIndex.mem_fixedField, iterateFrobenius_def,
      ValidLieTypeIndex.fieldOrder_eq_characteristic_pow]
  have := CFSG.QuasithinUnique.SQTK.finite_validIndex_fixedField ⟨.twistedD (m + 1) q, hv⟩
  obtain ⟨ω, hω, hθω⟩ := exists_twist_root _ _ hS
  exact ⟨coefB _ _ hS hθω, coefC _ _ hS hθω, coef_irreducible _ _ hS hθω hω,
    ⟨dcqEquivTwistedFixed hr _ _ _ hS hω hθω⟩⟩

end CFSG.RankThree.PartTwo.Census.Carrier.SpinD

