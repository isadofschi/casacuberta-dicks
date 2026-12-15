/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/CLSOddE7RationalEightGroup.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `FiniteField.X_pow_card_sub_X_ne_zero (ZMod p)` → `Polynomial.X_pow_sub_X_ne_zero (R := ZMod p)` (Mathlib rename).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Foundations.QuasisimpleMulEquiv
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupGL
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupIdeal
public import CFSG.LieType.AlgebraicGroups.ConvolutionPoints
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramComorphism
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramRealized
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.RationalCentralizerCocycle
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.ToralCentralizerIdentity
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.Chevalley.CLSOddE7RationalDerivedIndex
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedD4TorusWords
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangAdjointDiagonalLift
public import CFSG.LieType.Chevalley.LangFrobeniusFixedDerived
public import CFSG.LieType.Chevalley.LangPrimeFieldInvolutionTorus
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootDiagonalWeylTransporter
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SignCharacterMasks
public import CFSG.LieType.Chevalley.SignKernelPositiveRepresentatives
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.ToralCentralizerBruhat
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Frobenius
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Ext
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.AlgebraicGeometry.Group.Affine
public import Mathlib.AlgebraicGeometry.Group.Smooth
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.MvPolynomial
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Bialgebra.Quotient
public import Mathlib.RingTheory.Etale.Kaehler
public import Mathlib.RingTheory.FiniteStability
public import Mathlib.RingTheory.FiniteType
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.HopfAlgebra.Convolution
public import Mathlib.RingTheory.HopfAlgebra.Quotient
public import Mathlib.RingTheory.HopfAlgebra.TensorProduct
public import Mathlib.RingTheory.Ideal.Quotient.Nilpotent
public import Mathlib.RingTheory.Jacobson.Ring
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.LocalRing.ResidueField.Ideal
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.Localization.InvSubmonoid
public import Mathlib.RingTheory.MvPolynomial.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.RingTheory.RingHom.Etale
public import Mathlib.RingTheory.RingHom.Smooth
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.Smooth.Local
public import Mathlib.RingTheory.Spectrum.Prime.Chevalley
public import Mathlib.RingTheory.Spectrum.Prime.Jacobson
public import Mathlib.RingTheory.Spectrum.Prime.RingHom
public import Mathlib.RingTheory.Spectrum.Prime.Topology
public import Mathlib.RingTheory.TensorProduct.Free
public import Mathlib.RingTheory.TensorProduct.Nontrivial
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.JacobsonSpace
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Vanishing
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LocalAnalysis.ComponentInitial
  CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley CFSG.LieType.AlgebraicGroups
open scoped commutatorElement

section Group

variable {G : Type*} [Group G]

theorem card_le_sq_card_inf_centralizer {T : Subgroup G} [Finite T]
    (hcomm : ∀ x ∈ T, ∀ y ∈ T, x * y = y * x) (hsq : ∀ y ∈ T, y * y = 1) {v : G}
    (hvT : ∀ y ∈ T, v * y * v⁻¹ ∈ T) (hv2 : ∀ y ∈ T, v * (v * y * v⁻¹) * v⁻¹ = y) :
    Nat.card T ≤ Nat.card (T ⊓ Subgroup.centralizer {v} : Subgroup G) ^ 2 := by
  let φ : T →* T :=
    { toFun := fun y => ⟨y * (v * y * v⁻¹), mul_mem y.2 (hvT y y.2)⟩
      map_one' := Subtype.ext (by simp)
      map_mul' := fun y₁ y₂ => Subtype.ext (by
        change (y₁ : G) * y₂ * (v * (y₁ * y₂) * v⁻¹) =
          (y₁ * (v * y₁ * v⁻¹)) * (y₂ * (v * y₂ * v⁻¹))
        have e : v * ((y₁ : G) * y₂) * v⁻¹ = (v * y₁ * v⁻¹) * (v * y₂ * v⁻¹) := by group
        rw [e]
        have h := hcomm _ y₂.2 _ (hvT y₁ y₁.2)
        calc (y₁ : G) * y₂ * ((v * y₁ * v⁻¹) * (v * y₂ * v⁻¹))
            = y₁ * (y₂ * (v * y₁ * v⁻¹)) * (v * y₂ * v⁻¹) := by group
          _ = y₁ * ((v * y₁ * v⁻¹) * y₂) * (v * y₂ * v⁻¹) := by rw [h]
          _ = _ := by group) }
  set C := T ⊓ Subgroup.centralizer {v} with hC
  have hmemC : ∀ y : G, y ∈ C ↔ y ∈ T ∧ v * y * v⁻¹ = y := fun y => by
    rw [hC, Subgroup.mem_inf, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    constructor
    · rintro ⟨hy, h⟩
      exact ⟨hy, by rw [← h, mul_inv_cancel_right]⟩
    · rintro ⟨hy, h⟩
      refine ⟨hy, ?_⟩
      calc y * v = (v * y * v⁻¹) * v := by rw [h]
        _ = v * y := by group
  have hker : φ.ker = C.subgroupOf T := by
    ext y
    rw [MonoidHom.mem_ker, Subgroup.mem_subgroupOf, hmemC]
    constructor
    · intro h
      have h' : (y : G) * (v * y * v⁻¹) = 1 := congrArg Subtype.val h
      refine ⟨y.2, ?_⟩
      have := eq_inv_of_mul_eq_one_right h'
      rw [this, inv_eq_of_mul_eq_one_right (hsq y y.2)]
    · rintro ⟨-, h⟩
      exact Subtype.ext (by
        change (y : G) * (v * y * v⁻¹) = 1
        rw [h, hsq y y.2])
  have hrange : φ.range ≤ C.subgroupOf T := by
    rintro _ ⟨y, rfl⟩
    rw [Subgroup.mem_subgroupOf, hmemC]
    refine ⟨(φ y).2, ?_⟩
    change v * ((y : G) * (v * y * v⁻¹)) * v⁻¹ = y * (v * y * v⁻¹)
    have e : v * ((y : G) * (v * y * v⁻¹)) * v⁻¹ =
        (v * y * v⁻¹) * (v * (v * y * v⁻¹) * v⁻¹) := by group
    rw [e, hv2 y y.2]
    exact hcomm _ (hvT y y.2) _ y.2
  have hCT : C ≤ T := inf_le_left
  have hcardC : Nat.card (C.subgroupOf T) = Nat.card C :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hCT).toEquiv
  have h1 := Subgroup.card_mul_index φ.ker
  rw [Subgroup.index_ker, hker, hcardC] at h1
  have h2 : Nat.card φ.range ≤ Nat.card C := by
    rw [← hcardC]
    exact Subgroup.card_le_of_le hrange
  rw [← h1, sq]
  exact Nat.mul_le_mul_left _ h2

end Group

section Weyl

variable {τ : Tag} {K : Type} [Field K]

@[expose] def weylTuple
    (w : WeylGroup τ) (b : Fin τ.rank → Kˣ) : Fin τ.rank → Kˣ :=
  fun i => rootChar b (w⁻¹ • (Pi.single i 1 : Fin τ.rank → ℤ))

theorem rootChar_weylTuple
    (w : WeylGroup τ) (b : Fin τ.rank → Kˣ) (u : Fin τ.rank → ℤ) :
    rootChar (weylTuple w b) u = rootChar b (w⁻¹ • u) := by
  conv_rhs => rw [pi_eq_sum_univ u]
  rw [Finset.smul_sum, rootChar_sum]
  refine Finset.prod_congr rfl fun i _ => ?_
  have e : (fun j => if i = j then (1 : ℤ) else 0) = Pi.single i 1 := by
    funext j
    simp [Pi.single_apply, eq_comm]
  rw [e, smul_comm, rootChar_zsmul]
  rfl

theorem canonicalRep_conj_rootDiagUnit
    (w : WeylGroup τ) (b : Fin τ.rank → Kˣ) :
    canonicalRep (coxeterSystem τ) K w * rootDiagUnit τ b *
        (canonicalRep (coxeterSystem τ) K w)⁻¹ = rootDiagUnit τ (weylTuple w b) :=
  ((rootDiagUnit_eq_conj_canonicalRep_iff (weylTuple w b) b w).2 fun v => by
    rw [rootChar_weylTuple, inv_smul_smul]).symm

theorem weylTuple_weylTuple
    (w w' : WeylGroup τ) (b : Fin τ.rank → Kˣ) :
    weylTuple w (weylTuple w' b) = weylTuple (w * w') b := by
  funext i
  simp only [weylTuple]
  rw [rootChar_weylTuple, mul_inv_rev, mul_smul]

theorem weylTuple_one
    (b : Fin τ.rank → Kˣ) : weylTuple (1 : WeylGroup τ) b = b := by
  funext i
  simp only [weylTuple, inv_one, one_smul]
  simpa using rootChar_nsmul_single b i 1

theorem rootChar_sq_eq_one {b : Fin τ.rank → Kˣ} (hb : ∀ i, b i ^ 2 = 1) (u : Fin τ.rank → ℤ) :
    rootChar b u ^ 2 = 1 := by
  rw [rootChar, ← Finset.prod_pow]
  refine Finset.prod_eq_one fun i _ => ?_
  rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, hb, one_zpow]

theorem weylTuple_sq_eq_one
    {b : Fin τ.rank → Kˣ} (hb : ∀ i, b i ^ 2 = 1) (w : WeylGroup τ)
    (i : Fin τ.rank) : weylTuple w b i ^ 2 = 1 :=
  rootChar_sq_eq_one hb _

end Weyl

section Aux

theorem commutator_subgroupOf_normal {G : Type*} [Group G] (R : Subgroup G) :
    (⁅R, R⁆.subgroupOf R).Normal := by
  have hcomm : ⁅R, R⁆.subgroupOf R = commutator R := by
    rw [← Subgroup.map_subtype_commutator, Subgroup.subgroupOf,
      Subgroup.comap_map_eq_self_of_injective R.subtype_injective]
  rw [hcomm]
  infer_instance

theorem isSolvable_quotient_commutator_subgroupOf {G : Type*} [Group G] (R : Subgroup G)
    [(⁅R, R⁆.subgroupOf R).Normal] : Group.IsSolvable (R ⧸ ⁅R, R⁆.subgroupOf R) := by
  refine Group.isSolvable_of_comm fun a b => ?_
  obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective a
  obtain ⟨y, rfl⟩ := QuotientGroup.mk_surjective b
  rw [← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul, QuotientGroup.eq, Subgroup.mem_subgroupOf]
  have e : (((x * y)⁻¹ * (y * x) : R) : G) = ⁅(y : G)⁻¹, (x : G)⁻¹⁆ := by
    simp only [Subgroup.coe_mul, Subgroup.coe_inv, commutatorElement_def, inv_inv, mul_inv_rev]
    group
  rw [e]
  exact Subgroup.commutator_mem_commutator (inv_mem y.2) (inv_mem x.2)

theorem exists_intUnit_eq_of_sq_eq_one {L : Type*} [Field L] {u : Lˣ} (hu : u ^ 2 = 1) :
    ∃ s : ℤˣ, Units.map (Int.castRingHom L).toMonoidHom s = u := by
  have h : (u : L) * u = 1 := by
    rw [← Units.val_mul, ← sq, hu, Units.val_one]
  rcases mul_self_eq_one_iff.1 h with h1 | h1
  · exact ⟨1, Units.ext (by simp [h1])⟩
  · exact ⟨-1, Units.ext (by simp [h1])⟩

end Aux

section Select

variable {G : Type*} [Group G]

theorem sixteen_le_of_dvd_of_le_sq {N : ℕ} (hdvd : N ∣ 2 ^ 7) (hle : 2 ^ 7 ≤ N ^ 2) :
    16 ≤ N := by
  obtain ⟨k, hk, rfl⟩ := (Nat.dvd_prime_pow Nat.prime_two).1 hdvd
  revert hle
  interval_cases k <;> norm_num

theorem exists_elemAbelian_eight_le_inf {R H B : Subgroup G} [Finite R] (hBR : B ≤ R)
    (hidx : (H.subgroupOf R).index ≤ 2) (hcomm : ∀ y ∈ B, ∀ y' ∈ B, y * y' = y' * y)
    (hsq : ∀ y ∈ B, y ^ 2 = 1) (hcard : 16 ≤ Nat.card B) :
    ∃ E : Subgroup G, E ≤ H ⊓ B ∧ CFSG.Open.IsElemAbelian 2 E ∧ Nat.card E = 8 := by
  have hR0 : (H.subgroupOf R).index ≠ 0 := Subgroup.index_ne_zero_of_finite
  have hrel : H.relIndex B ≤ 2 := (Subgroup.relIndex_le_of_le_right hBR hR0).trans hidx
  have hmul := Subgroup.relIndex_mul_card H B
  have hfin : Finite ↥(H ⊓ B) :=
    Finite.of_injective _ (Subgroup.inclusion_injective (inf_le_right.trans hBR : H ⊓ B ≤ R))
  have h8 : 8 ≤ Nat.card ↥(H ⊓ B) := by
    have := Nat.mul_le_mul_right (Nat.card ↥(H ⊓ B)) hrel
    omega
  have hP : IsPGroup 2 ↥(H ⊓ B) := fun y => ⟨1, Subtype.ext (by simpa using hsq y y.2.2)⟩
  obtain ⟨n, hn⟩ := hP.exists_card_eq
  have h3 : 2 ^ 3 ∣ Nat.card ↥(H ⊓ B) := by
    rw [hn]
    refine pow_dvd_pow 2 ?_
    by_contra h
    have : 2 ^ n ≤ 2 ^ 2 := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega
  obtain ⟨K, hK⟩ := Sylow.exists_subgroup_card_pow_prime 2 h3
  refine ⟨K.map (H ⊓ B).subtype, Subgroup.map_subtype_le K, ⟨⟨⟨?_⟩⟩, ?_⟩, ?_⟩
  · rintro ⟨_, y, -, rfl⟩ ⟨_, y', -, rfl⟩
    exact Subtype.ext (hcomm _ y.2.2 _ y'.2.2)
  · rintro _ ⟨y, -, rfl⟩
    exact hsq _ y.2.2
  · rw [Subgroup.card_map_of_injective (Subgroup.subtype_injective _), hK]
    norm_num

end Select

section SignDiag

variable {τ : Tag} {L : Type} [Field L]

theorem rootDiagUnit_conj_rootDiagUnit (a b : Fin τ.rank → Lˣ) :
    rootDiagUnit τ a * rootDiagUnit τ b * (rootDiagUnit τ a)⁻¹ = rootDiagUnit τ b := by
  rw [← rootDiagUnit_mul, mul_comm a b, rootDiagUnit_mul, mul_inv_cancel_right]

variable (τ L) in
@[expose] def signDiagGroup : Subgroup (ModGL τ L) :=
  ((rootDiagUnitHom τ L).comp (MonoidHom.compLeft (intUnitsMap L) (Fin τ.rank))).range

theorem mem_signDiagGroup {y : ModGL τ L} :
    y ∈ signDiagGroup τ L ↔ ∃ b : Fin τ.rank → Lˣ, (∀ i, b i ^ 2 = 1) ∧ rootDiagUnit τ b = y := by
  constructor
  · rintro ⟨s, rfl⟩
    refine ⟨fun i => intUnitsMap L (s i), fun i => ?_, rfl⟩
    rw [← map_pow, Int.units_sq, map_one]
  · rintro ⟨b, hb, rfl⟩
    choose s hs using fun i => exists_intUnit_eq_of_sq_eq_one (hb i)
    exact ⟨s, congrArg (rootDiagUnit τ) (funext hs)⟩

theorem card_signDiagGroup
    (hL : ringChar L ≠ 2) :
    Nat.card (signDiagGroup τ L) = 2 ^ τ.rank := by
  have hinj : Function.Injective
      ((rootDiagUnitHom τ L).comp (MonoidHom.compLeft (intUnitsMap L) (Fin τ.rank))) := by
    intro s s' h
    change rootDiagUnit τ (fun i => intUnitsMap L (s i)) =
      rootDiagUnit τ (fun i => intUnitsMap L (s' i)) at h
    funext i
    exact intUnitsMap_injective hL (congrFun (rootDiagUnit_injective h) i)
  rw [signDiagGroup, ← Nat.card_congr (MonoidHom.ofInjective hinj).toEquiv, Nat.card_fun,
    Nat.card_eq_fintype_card (α := ℤˣ), Fintype.card_units_int, Nat.card_fin]

theorem signDiagGroup_comm {y y' : ModGL τ L} (hy : y ∈ signDiagGroup τ L)
    (hy' : y' ∈ signDiagGroup τ L) : y * y' = y' * y := by
  obtain ⟨b, -, rfl⟩ := mem_signDiagGroup.1 hy
  obtain ⟨b', -, rfl⟩ := mem_signDiagGroup.1 hy'
  rw [← rootDiagUnit_mul, ← rootDiagUnit_mul, mul_comm]

theorem signDiagGroup_mul_self {y : ModGL τ L} (hy : y ∈ signDiagGroup τ L) : y * y = 1 := by
  obtain ⟨b, hb, rfl⟩ := mem_signDiagGroup.1 hy
  rw [← rootDiagUnit_mul, ← rootDiagUnit_one]
  congr 1
  funext i
  rw [Pi.mul_apply, ← pow_two, hb, Pi.one_apply]

theorem canonicalRep_conj_mem_signDiagGroup
    (w : WeylGroup τ) {y : ModGL τ L}
    (hy : y ∈ signDiagGroup τ L) :
    canonicalRep (coxeterSystem τ) L w * y * (canonicalRep (coxeterSystem τ) L w)⁻¹ ∈
      signDiagGroup τ L := by
  obtain ⟨b, hb, rfl⟩ := mem_signDiagGroup.1 hy
  rw [canonicalRep_conj_rootDiagUnit]
  exact mem_signDiagGroup.2 ⟨_, weylTuple_sq_eq_one hb w, rfl⟩

theorem canonicalRep_conj_conj_of_mul_self
    {w : WeylGroup τ} (hw : w * w = 1)
    (b : Fin τ.rank → Lˣ) :
    canonicalRep (coxeterSystem τ) L w *
        (canonicalRep (coxeterSystem τ) L w * rootDiagUnit τ b *
          (canonicalRep (coxeterSystem τ) L w)⁻¹) *
        (canonicalRep (coxeterSystem τ) L w)⁻¹ = rootDiagUnit τ b := by
  rw [canonicalRep_conj_rootDiagUnit, canonicalRep_conj_rootDiagUnit, weylTuple_weylTuple, hw,
    weylTuple_one]

theorem signDiagGroup_le_toralCentralizer
    [IsAlgClosed L] (a : Fin τ.rank → Lˣ) :
    signDiagGroup τ L ≤ toralCentralizer τ L a := by
  intro y hy
  obtain ⟨b, -, rfl⟩ := mem_signDiagGroup.1 hy
  exact mem_toralCentralizer.2
    ⟨(exceptional_Lang_adjoint_diagonal_lift τ L b).1, rootDiagUnit_conj_rootDiagUnit a b⟩

end SignDiag

theorem odd_E7_rational_involution_fixed_eight_group
    (K : Type) [Field K] [Finite K]
    (hK : Odd (Nat.card K)) (L : Type) [Field L] [Algebra K L] [IsAlgClosure K L]
    (Fr : L →+* L) (hFr : ∀ c, Fr c = c ^ Nat.card K) (x : ModGL Tag.E7 L)
    (hxR : x ∈ adjointGroup Tag.E7 L ⊓ (Units.map (entrywiseHom Fr)).eqLocus (MonoidHom.id _))
    (hx2 : x ^ 2 = 1) :
    ∃ E : Subgroup (ModGL Tag.E7 L),
      E ≤ ⁅adjointGroup Tag.E7 L ⊓ (Units.map (entrywiseHom Fr)).eqLocus (MonoidHom.id _),
          adjointGroup Tag.E7 L ⊓ (Units.map (entrywiseHom Fr)).eqLocus (MonoidHom.id _)⁆ ⊓
        Subgroup.centralizer {x} ∧
      CFSG.Open.IsElemAbelian 2 E ∧ Nat.card E = 8 := by
  classical
  have : Fintype K := Fintype.ofFinite K
  have : IsAlgClosed L := IsAlgClosure.isAlgClosed K
  have : Algebra.IsAlgebraic K L := IsAlgClosure.isAlgebraic
  set p := ringChar K with hpdef
  have : CharP K p := ringChar.charP K
  obtain ⟨e', hpp, hcardK⟩ := FiniteField.card K p
  have : Fact p.Prime := ⟨hpp⟩
  set e := (e' : ℕ) with hedef
  have he1 : 1 ≤ e := e'.pos
  have hcardK' : Nat.card K = p ^ e := by rw [Nat.card_eq_fintype_card, hcardK]
  have hp2 : p ≠ 2 := by
    intro h2
    rw [hcardK', h2] at hK
    exact (Nat.not_even_iff_odd.2 hK) ((Nat.even_pow' (by omega)).2 even_two)
  have : CharP L p := charP_of_injective_algebraMap (algebraMap K L).injective p
  have hL2 : ringChar L ≠ 2 := by rw [ringChar.eq L p]; exact hp2
  have hFrIt : iterateFrobenius L p e = Fr := RingHom.ext fun c => by
    rw [iterateFrobenius_def, hFr, hcardK']
  set F := frobTwistGL Tag.E7 L p e 1 with hFdef
  have hF : ∀ g, F g = Units.map (entrywiseHom Fr) g := fun g => by
    rw [hFdef, frobTwistGL_apply, one_mul, inv_one, mul_one, ← hFrIt]
  have hRF : adjointGroup Tag.E7 L ⊓ (Units.map (entrywiseHom Fr)).eqLocus (MonoidHom.id _) =
      fixedPointsIn (adjointGroup Tag.E7 L) F := by
    ext g
    refine and_congr_right fun _ => ?_
    change Units.map (entrywiseHom Fr) g = g ↔ F g = g
    rw [hF]
  obtain ⟨hRfin, hder, hidx⟩ := odd_E7_rational_derived_index_at_most_two K hK L Fr hFr
  rw [← hder] at hidx
  rw [hRF] at hRfin hidx hxR ⊢
  set R := fixedPointsIn (adjointGroup Tag.E7 L) F with hRdef
  set H := ⁅R, R⁆ with hHdef
  have hHR : H ≤ R := Subgroup.commutator_le_self R
  have hnorm := commutator_subgroupOf_normal R
  have hsolv := isSolvable_quotient_commutator_subgroupOf R
  have halg : letI := ZMod.algebra L p; Algebra.IsAlgebraic (ZMod p) L := by
    let _ : Algebra (ZMod p) L := ZMod.algebra L p
    refine ⟨fun y => ?_⟩
    obtain ⟨E, hEf, hyE, -⟩ := exists_finite_subfield_of_finset (K := K) ({y} : Finset L)
    have hy : y ∈ E := hyE (Finset.mem_coe.2 (Finset.mem_singleton_self y))
    have : Fintype E := Fintype.ofFinite E
    have hpow : y ^ Fintype.card E = y := by
      have := FiniteField.pow_card (⟨y, hy⟩ : E)
      exact congrArg Subtype.val this
    have hcard : 1 < Fintype.card E := Fintype.one_lt_card
    refine ⟨Polynomial.X ^ Fintype.card E - Polynomial.X,
      Polynomial.X_pow_sub_X_ne_zero (R := ZMod p) hcard, ?_⟩
    rw [map_sub, map_pow, Polynomial.aeval_X, hpow, sub_self]
  have hxG : x ∈ adjointGroup Tag.E7 L := hxR.1
  have hxF : F x = x := hxR.2
  obtain ⟨g, hg, a, ha, hgx⟩ :=
    exceptional_Lang_algebraic_prime_field_involution_torus hp2 L halg Tag.E7 hxG hx2
  have hFsign : ∀ b : Fin Tag.E7.rank → Lˣ, (∀ i, b i ^ 2 = 1) →
      F (rootDiagUnit Tag.E7 b) = rootDiagUnit Tag.E7 b := by
    intro b hb
    rw [hF]
    refine Units.ext ?_
    rw [Units.coe_map]
    change entrywise Fr (rootDiag b) = rootDiag b
    rw [entrywise_rootDiag]
    congr 1
    funext i
    obtain ⟨s, hs⟩ := exists_intUnit_eq_of_sq_eq_one (hb i)
    rw [← hs, ← MonoidHom.comp_apply, ← Units.map_comp]
    exact congrArg (fun φ : ℤ →* L => Units.map φ s)
      (congrArg RingHom.toMonoidHom (RingHom.ext_int (Fr.comp (Int.castRingHom L))
        (Int.castRingHom L)))
  have hasq : ∀ i, a i ^ 2 = 1 := fun i => by
    rcases ha i with h | h <;> rw [h] <;> simp
  have ht : F (rootDiagUnit Tag.E7 a) = rootDiagUnit Tag.E7 a := hFsign a hasq
  have hFG : ∀ y ∈ adjointGroup Tag.E7 L, F y ∈ adjointGroup Tag.E7 L := fun y hy => by
    rw [hFdef, frobTwistGL_apply, one_mul, inv_one, mul_one]
    exact entrywiseFrobGL_mem p e hy
  set Z := toralCentralizer Tag.E7 L a with hZdef
  set M := toralRootGroup Tag.E7 L a with hMdef
  have hcZ : g * (F g)⁻¹ ∈ Z := by
    refine mem_toralCentralizer.2 ⟨mul_mem hg (inv_mem (hFG g hg)), ?_⟩
    have hFgx : F g * x * (F g)⁻¹ = rootDiagUnit Tag.E7 a := by
      rw [← ht, ← hgx, map_mul, map_mul, map_inv, hxF]
    calc rootDiagUnit Tag.E7 a * (g * (F g)⁻¹) * (rootDiagUnit Tag.E7 a)⁻¹
        = (g * x * g⁻¹) * (g * (F g)⁻¹) * (F g * x * (F g)⁻¹)⁻¹ := by rw [hgx, hFgx]
      _ = g * (F g)⁻¹ := by group
  obtain ⟨-, -, ⟨-, -, -, -, eW, heW⟩, -⟩ :=
    exceptional_toral_centralizer_identity_component Tag.E7 L hL2 a ha
  obtain ⟨w', hw'⟩ := QuotientGroup.mk_surjective (eW.symm (QuotientGroup.mk ⟨_, hcZ⟩))
  set χ := maskChar (signTupleBits a) with hχ
  obtain ⟨-, hΩle, hKWle, -, huniq, -, -, hΩ2, -⟩ :=
    sign_kernel_positive_Weyl_component_representatives Tag.E7 χ
  obtain ⟨⟨u, ω⟩, ⟨hu, hω, hwuω⟩, -⟩ :=
    huniq _ ((mem_rootCharStabilizer_iff hL2 ha).1 (mem_rootCharStabilizerSubgroup.1 w'.2))
  have hωW : ω ∈ rootCharStabilizerSubgroup a := (mem_rootCharStabilizer_iff hL2 ha).2 (hΩle hω)
  have huW : u ∈ rootCharStabilizerSubgroup a := (mem_rootCharStabilizer_iff hL2 ha).2 (hKWle hu)
  have huK : u ∈ kernelReflectionGroup a := by
    rw [kernelReflectionGroup_eq_kernelWeylGroup hL2 ha]
    exact hu
  have hω2 : ω * ω = 1 := by
    have hcard := hΩ2 rfl
    have hx : (⟨ω, hω⟩ : kernelPosStabilizer χ) ^ 2 = 1 := by
      obtain ⟨k, hk⟩ := hcard
      rw [hk, pow_mul, pow_card_eq_one', one_pow]
    have := congrArg Subtype.val hx
    simpa [pow_two] using this
  have hmk : (QuotientGroup.mk w' : rootCharStabilizerSubgroup a ⧸
      (kernelReflectionGroup a).subgroupOf (rootCharStabilizerSubgroup a)) =
        QuotientGroup.mk ⟨ω, hωW⟩ := by
    have e : w' = ⟨u, huW⟩ * ⟨ω, hωW⟩ := Subtype.ext hwuω
    rw [e, QuotientGroup.mk_mul,
      (QuotientGroup.eq_one_iff _).2 (Subgroup.mem_subgroupOf.2 huK), one_mul]
  have hnω := heW ⟨ω, hωW⟩
  rw [← hmk, hw', MulEquiv.apply_symm_apply] at hnω
  have hvZ : canonicalRep (coxeterSystem Tag.E7) L ω ∈ Z := canonicalRep_mem_toralCentralizer hωW
  have hdiv := Subgroup.mem_subgroupOf.1 (QuotientGroup.eq_iff_div_mem.1 hnω)
  have hcv : ∃ m ∈ M, g * (F g)⁻¹ = m * canonicalRep (coxeterSystem Tag.E7) L ω :=
    ⟨g * (F g)⁻¹ / canonicalRep (coxeterSystem Tag.E7) L ω, hdiv, (div_mul_cancel _ _).symm⟩
  obtain ⟨z, -, -, hconj, -⟩ := rational_centralizer_cocycle_reduction_of_map_conj p hp2 he1
    (D := 1) (IsDiagramTwistMatrix.map_conj_eq (Or.inl rfl)) hRfin hHR ha hg hgx ht hvZ hcv
  set v := canonicalRep (coxeterSystem Tag.E7) L ω with hvdef
  set T := signDiagGroup Tag.E7 L with hTdef
  have hTcard : Nat.card T = 2 ^ 7 := card_signDiagGroup hL2
  have : Finite T := Nat.finite_of_card_ne_zero (by rw [hTcard]; norm_num)
  have hTv2 : ∀ y ∈ T, v * (v * y * v⁻¹) * v⁻¹ = y := by
    intro y hy
    obtain ⟨b, -, rfl⟩ := mem_signDiagGroup.1 hy
    exact canonicalRep_conj_conj_of_mul_self hω2 b
  have hA := card_le_sq_card_inf_centralizer (T := T) (fun _ hy _ hy' => signDiagGroup_comm hy hy')
    (fun _ hy => signDiagGroup_mul_self hy) (fun _ hy => canonicalRep_conj_mem_signDiagGroup ω hy)
    hTv2
  have hA16 : 16 ≤ Nat.card (T ⊓ Subgroup.centralizer {v} : Subgroup (ModGL Tag.E7 L)) :=
    sixteen_le_of_dvd_of_le_sq (hTcard ▸ Subgroup.card_dvd_of_le inf_le_left) (hTcard ▸ hA)
  have hAS : T ⊓ Subgroup.centralizer {v} ≤
      fixedPointsIn Z ((MulAut.conj v).toMonoidHom.comp F) := by
    rintro y ⟨hyT, hyv⟩
    refine ⟨signDiagGroup_le_toralCentralizer a hyT, ?_⟩
    obtain ⟨b, hb, rfl⟩ := mem_signDiagGroup.1 hyT
    change v * F (rootDiagUnit Tag.E7 b) * v⁻¹ = rootDiagUnit Tag.E7 b
    rw [hFsign b hb, mul_inv_eq_iff_eq_mul]
    exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hyv).symm
  set B := (T ⊓ Subgroup.centralizer {v}).comap (MulAut.conj (z * g)).toMonoidHom with hBdef
  have hBR : B ≤ R ⊓ Subgroup.centralizer {x} := by
    intro y hy
    obtain ⟨y', hy', hyy'⟩ := (SetLike.ext_iff.1 hconj _).2 (hAS hy)
    rwa [← (MulAut.conj (z * g)).injective hyy']
  have hBcard :
      Nat.card B = Nat.card (T ⊓ Subgroup.centralizer {v} : Subgroup (ModGL Tag.E7 L)) := by
    rw [hBdef, Subgroup.comap_equiv_eq_map_symm',
      Subgroup.card_map_of_injective (MulEquiv.injective _)]
  have hBcomm : ∀ y ∈ B, ∀ y' ∈ B, y * y' = y' * y := by
    intro y hy y' hy'
    have h := signDiagGroup_comm hy.1 hy'.1
    rw [← map_mul, ← map_mul] at h
    exact (MulAut.conj (z * g)).injective h
  have hBsq : ∀ y ∈ B, y ^ 2 = 1 := by
    intro y hy
    have h := signDiagGroup_mul_self hy.1
    rw [← map_mul, ← map_one (MulAut.conj (z * g)).toMonoidHom] at h
    rw [pow_two]
    exact (MulAut.conj (z * g)).injective h
  obtain ⟨E, hEle, hEab, hEcard⟩ := exists_elemAbelian_eight_le_inf (hBR.trans inf_le_left) hidx
    hBcomm hBsq (hBcard ▸ hA16)
  exact ⟨E, fun y hy => ⟨(hEle hy).1, (hBR (hEle hy).2).2⟩, hEab, hEcard⟩

end CFSG.LieType.Chevalley
