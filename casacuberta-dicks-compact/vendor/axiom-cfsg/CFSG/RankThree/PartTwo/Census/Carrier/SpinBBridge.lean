/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/PartTwo/Census/Carrier/SpinBBridge.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: trailing `CatalogBridgeFor` corollary block (B1 interface, Blueprint.Catalog) dropped by `axiom_stage_fixes.sh`.
-- VENDOR: TauCeti module moves `TypeB.SerreRelations` → `TypeB.Serre.Relations`, `CFSG.TypeD` → `CFSG.TypeD.Basic`.

public import CFSG.Adapters.LinearFieldTransport
import CFSG.Adapters.RankTwoModelTransports
public import CFSG.Adapters.TypeALinearCandidate
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.RankThreeEvenDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.ClassicalGroups.Symplectic.Perfect
import CFSG.ClassicalInvolution.SmallCases.UpgradeCoverClassical
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Universal.Symplectic
public import CFSG.LieType.Universal.SymplecticRoots
public import CFSG.LocalAnalysis.ComponentClassification.ClassicalModelStatedReverse
public import CFSG.LocalAnalysis.QuasithinUnique.SQTK.TypeCCarrier
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.PGLModelDefs
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.LocalRank.SolvablePrimeComplementCore
public import CFSG.RankThree.LocalRank.ThetaPlaneCentralLine
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinBPoints
public import CFSG.RankThree.PartTwo.Census.Spin.Basic
public import CFSG.RankThree.PartTwo.Census.Spin.CarrierB
public import CFSG.RankThree.PartTwo.Census.Spin.CarrierBTheta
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
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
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
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeB.Two.SpinAgreement
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.TensorProduct.Separation
public import TauCeti.RepresentationTheory.Spin.Polarization.Basic
public import TauCeti.Algebra.Lie.Orthogonal.TypeB.SpinCarrier.FixedPoints
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.GraphTwisted
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeB.Basic
import all TauCeti.GroupTheory.SpecificGroups.CFSG.TypeB.Basic
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Frobenius
import all TauCeti.Algebra.CharP.Frobenius.Fixed

public noncomputable section

namespace CFSG.RankThree.PartTwo.Census.Carrier.SpinB

open TauCeti CFSG.Assembly.LowTwoRank

theorem exists_mul_self_eq_frobeniusFixedSubfield {A : Type} [Field A] [ExpChar A 2] {k : ℕ}
    (hk : 0 < k)
    (c : ↥(frobeniusFixedSubfield A 2 k)) : ∃ u : ↥(frobeniusFixedSubfield A 2 k), u * u = c := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_lt hk
  have hc : (c : A) ^ 2 ^ (0 + j + 1) = c := (mem_frobeniusFixedSubfield).1 c.2
  refine ⟨c ^ 2 ^ j, Subtype.ext ?_⟩
  rw [Subfield.coe_mul, SubmonoidClass.coe_pow, ← pow_add, ← two_mul, ← pow_succ']
  simpa using hc

def spinBFixedEquiv (n p k : ℕ) [Fact p.Prime] (A : Type) [Field A] [CharP A p] (hp : p = 2)
    (hk : 0 < k) :
    ↥(fixedSubgroup (TypeBSpinCarrier.frobenius n p k A)) ≃*
      GLSymplecticFin (n + 1) ↥(frobeniusFixedSubfield A p k) := by
  subst hp
  have h2 : (2 : ↥(frobeniusFixedSubfield A 2 k)) = 0 := by
    have h := CharP.cast_eq_zero (↥(frobeniusFixedSubfield A 2 k)) 2
    rwa [Nat.cast_ofNat] at h
  exact (TypeBSpinCarrier.pointsMulEquivFixedSubgroupFrobenius n 2 k A).symm.trans
    (pointsEquivSp n h2 (exists_mul_self_eq_frobeniusFixedSubfield hk))

def typeBGroupEquivStatedProj (r : ℕ) (q : PrimePower) (hv : (LieTypeIndex.B r q).Valid)
    (hp : q.p = 2) (hr : 3 ≤ r) :
    ValidLieTypeIndex.Group ⟨.B r q, hv⟩ ≃*
      StatedProj (StatedSp r ↥(ValidLieTypeIndex.fixedField ⟨.B r q, hv⟩)) := by
  cases r with
  | zero => exact absurd hr (by omega)
  | succ m =>
    have hperf : Group.IsPerfect ↥(GLSymplecticFin (m + 1)
        ↥(frobeniusFixedSubfield (ValidLieTypeIndex.Closure ⟨.B (m + 1) q, hv⟩)
          (ValidLieTypeIndex.characteristic ⟨.B (m + 1) q, hv⟩)
          (ValidLieTypeIndex.fieldExponent ⟨.B (m + 1) q, hv⟩))) :=
      ⟨CFSG.ClassicalGroups.Symplectic.commutator_GLSymplecticFin_eq_top_of_three_le _ _ hr⟩
    letI := hperf
    exact (DerivedCentralQuotient.congr (spinBFixedEquiv m
        (ValidLieTypeIndex.characteristic ⟨.B (m + 1) q, hv⟩)
        (ValidLieTypeIndex.fieldExponent ⟨.B (m + 1) q, hv⟩)
        (ValidLieTypeIndex.Closure ⟨.B (m + 1) q, hv⟩)
        ((show ValidLieTypeIndex.characteristic ⟨.B (m + 1) q, hv⟩ = q.p from
          LieTypeIndex.characteristic_B (m + 1) q).trans hp)
        ((show ValidLieTypeIndex.fieldExponent ⟨.B (m + 1) q, hv⟩ = q.exponent from
          LieTypeIndex.fieldExponent_B (m + 1) q) ▸ q.exponent_pos))).trans
      ((CFSG.ClassicalModels.derivedCentralQuotientEquivCenterQuotient _).trans
        ((QuotientGroup.congr _ _
            (CFSG.LieType.Universal.Symplectic.equivStatedSp (m + 1) _)
            (Subgroup.map_center_eq _)).trans
          (CFSG.LieType.Universal.Symplectic.centerQuotientEquiv (m + 1) _)))

open CFSG.Adapters.RankTwoModelTransports (glCongr glCongr_statedScalars statedProjCongr
  statedProjEquivMapMk)
open CFSG.Assembly.RankThreeEven (projSp)

def typeBGroupEquivProjSp (r : ℕ) (q : PrimePower) (hv : (LieTypeIndex.B r q).Valid)
    (hp : q.p = 2) (hr : 3 ≤ r) [Fact q.p.Prime] :
    ValidLieTypeIndex.Group ⟨.B r q, hv⟩ ≃* projSp r (GaloisField q.p q.exponent) :=
  haveI := CFSG.QuasithinUnique.SQTK.finite_validIndex_fixedField ⟨.B r q, hv⟩
  let φ : ↥(ValidLieTypeIndex.fixedField ⟨.B r q, hv⟩) ≃+* GaloisField q.p q.exponent :=
    CFSG.ClassicalModels.finiteFieldEquivGaloisField _ q.p q.exponent q.exponent_pos (by
      rw [ValidLieTypeIndex.card_fixedField, ValidLieTypeIndex.fieldOrder_eq_characteristic_pow,
        show ValidLieTypeIndex.characteristic ⟨.B r q, hv⟩ = q.p from
          LieTypeIndex.characteristic_B r q,
        show ValidLieTypeIndex.fieldExponent ⟨.B r q, hv⟩ = q.exponent from
          LieTypeIndex.fieldExponent_B r q])
  (typeBGroupEquivStatedProj r q hv hp hr).trans
    ((statedProjCongr (glCongr φ) (CFSG.ClassicalInvolution.Upgrade.glCongr_statedSp φ r)
      (glCongr_statedScalars φ)).trans (statedProjEquivMapMk (StatedSp r _)))

theorem nonempty_typeBGroupEquivProjSp (r f : ℕ) (hr : 3 ≤ r) (q : PrimePower)
    (hv : (LieTypeIndex.B r q).Valid) (hp : q.p = 2) (he : q.exponent = f) :
    Nonempty (ValidLieTypeIndex.Group ⟨.B r q, hv⟩ ≃* projSp r (GaloisField 2 f)) := by
  rcases q with ⟨p, e, hpp, hep⟩
  dsimp only at hp he
  subst hp
  subst he
  have : Fact (Nat.Prime 2) := ⟨hpp⟩
  exact ⟨typeBGroupEquivProjSp r ⟨2, e, hpp, hep⟩ hv rfl hr⟩

end CFSG.RankThree.PartTwo.Census.Carrier.SpinB

