/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Classical2/TwistedE6Phi3Sylow.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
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
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedD4TorusWords
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootDiagonalWeylTransporter
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.DisjointSolvableKernels
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenCalculus
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenWeyl
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Classical2.TwistedE6Phi3Torus
public import CFSG.RankThree.Classical2.TwistedE6RationalOrder
public import CFSG.RankThree.E6.CoxeterSquareEisensteinLines
public import CFSG.RankThree.E6.RootLatticeTools
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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
public import CFSG.Timmesfeld.Orders.ExceptionalTwistedWeyl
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
public import Mathlib.LinearAlgebra.FreeModule.Finite.CardQuotient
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

namespace CFSG.RankThree.Classical2

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.RankThree.E6
  CFSG.LocalAnalysis.ComponentInitial CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley

section Rational

variable (K : Type) [Field K] (σ : K →+* K) (Ω : Type) [Field Ω] [Algebra K Ω] (Fr : Ω →+* Ω)

@[expose] def phi3C : Subgroup (ModGL Tag.E6 Ω) :=
  (graphFixedRootGroup TwistTag.E6 K σ).map (baseChangeGL (algebraMap K Ω))

@[expose] def phi3CStar (g : ModGL Tag.E6 Ω) : Subgroup (ModGL Tag.E6 Ω) :=
  (phi3C K σ Ω).map (MulAut.conj g⁻¹).toMonoidHom

@[expose] def phi3TStar (g : ModGL Tag.E6 Ω) : Subgroup (ModGL Tag.E6 Ω) :=
  phi3Torus Ω Fr ⊓ phi3CStar K σ Ω g

variable {K σ Ω Fr}

theorem phi3_rational_bridge {ℓ f : ℕ} (hℓ : ℓ.Prime) (hf : 1 ≤ f)
    (hK : Nat.card K = (ℓ ^ f) ^ 2) (hσ : ∀ c, σ c = c ^ (ℓ ^ f)) [IsAlgClosure K Ω]
    (hFr : ∀ c, Fr c = c ^ (ℓ ^ f)) :
    Finite (phi3Rzero Ω Fr) ∧ ⁅phi3Rzero Ω Fr, phi3Rzero Ω Fr⁆ = phi3C K σ Ω ∧
    (∃ k : ℕ, (phi3C K σ Ω).relIndex (phi3Rzero Ω Fr) = 3 ^ k) ∧
    Nat.card (phi3C K σ Ω) = Nat.card (graphFixedRootGroup TwistTag.E6 K σ) ∧
    Nat.card (phi3Rzero Ω Fr) =
      (ℓ ^ f) ^ 36 * ((ℓ ^ f) ^ 12 - 1) * ((ℓ ^ f) ^ 9 + 1) * ((ℓ ^ f) ^ 8 - 1) *
        ((ℓ ^ f) ^ 6 - 1) * ((ℓ ^ f) ^ 5 + 1) * ((ℓ ^ f) ^ 2 - 1) ∧
    ∀ p : ℕ, p.Prime → 3 < p →
      ordProj[p] (Nat.card (phi3C K σ Ω)) = ordProj[p] (Nat.card (phi3Rzero Ω Fr)) := by
  obtain ⟨h1, -, h3, h4, -, h6, h7⟩ :=
    twisted_E6_full_rational_fixed_group_order hℓ hf K hK σ hσ Ω Fr hFr
  exact ⟨h1, h3, h4, Subgroup.card_map_of_injective (baseChangeGL_injective _), h6, h7⟩

theorem phi3_rational_layer {ℓ f : ℕ} (hℓ : ℓ.Prime) (hf : 1 ≤ f)
    (hK : Nat.card K = (ℓ ^ f) ^ 2) (hσ : ∀ c, σ c = c ^ (ℓ ^ f)) [IsAlgClosure K Ω]
    (hFr : ∀ c, Fr c = c ^ (ℓ ^ f)) {g : ModGL Tag.E6 Ω} (hg : g ∈ adjointGroup Tag.E6 Ω)
    (hgn : g⁻¹ * twistE6 Ω Fr g = canonicalRep (coxeterSystem Tag.E6) Ω phi3V) :
    Finite (phi3FixedGroup Ω Fr) ∧
    ⁅phi3FixedGroup Ω Fr, phi3FixedGroup Ω Fr⁆ = phi3CStar K σ Ω g ∧
    phi3CStar K σ Ω g ≤ phi3FixedGroup Ω Fr ∧
    ((phi3CStar K σ Ω g).subgroupOf (phi3FixedGroup Ω Fr)).Normal ∧
    (∃ k : ℕ, ((phi3CStar K σ Ω g).subgroupOf (phi3FixedGroup Ω Fr)).index = 3 ^ k) ∧
    Nat.card (phi3CStar K σ Ω g) = Nat.card (graphFixedRootGroup TwistTag.E6 K σ) ∧
    Nat.card (phi3FixedGroup Ω Fr) =
      (ℓ ^ f) ^ 36 * ((ℓ ^ f) ^ 12 - 1) * ((ℓ ^ f) ^ 9 + 1) * ((ℓ ^ f) ^ 8 - 1) *
        ((ℓ ^ f) ^ 6 - 1) * ((ℓ ^ f) ^ 5 + 1) * ((ℓ ^ f) ^ 2 - 1) ∧
    ∀ p : ℕ, p.Prime → 3 < p →
      ordProj[p] (Nat.card (phi3CStar K σ Ω g)) = ordProj[p] (Nat.card (phi3FixedGroup Ω Fr)) := by
  obtain ⟨hfin, hder, ⟨k, hk⟩, hCcard, hRcard, hpp⟩ := phi3_rational_bridge hℓ hf hK hσ hFr
  have hR := phi3FixedGroup_eq_map hg hgn
  set φ := (MulAut.conj g⁻¹).toMonoidHom
  have hφinj : Function.Injective φ := (MulAut.conj g⁻¹).injective
  have hCs : phi3CStar K σ Ω g = (phi3C K σ Ω).map φ := rfl
  have hRcard' : Nat.card (phi3FixedGroup Ω Fr) = Nat.card (phi3Rzero Ω Fr) := by
    rw [hR, Subgroup.card_map_of_injective hφinj]
  have hCcard' : Nat.card (phi3CStar K σ Ω g) = Nat.card (phi3C K σ Ω) := by
    rw [hCs, Subgroup.card_map_of_injective hφinj]
  have hder' : ⁅phi3FixedGroup Ω Fr, phi3FixedGroup Ω Fr⁆ = phi3CStar K σ Ω g := by
    rw [hR, ← Subgroup.map_commutator, hder, hCs]
  have hle : phi3CStar K σ Ω g ≤ phi3FixedGroup Ω Fr := by
    rw [← hder']
    refine Subgroup.commutator_le.2 fun a ha b hb => ?_
    rw [commutatorElement_def]
    exact mul_mem (mul_mem (mul_mem ha hb) (inv_mem ha)) (inv_mem hb)
  have hnormal : ((phi3CStar K σ Ω g).subgroupOf (phi3FixedGroup Ω Fr)).Normal := by
    have e : (phi3CStar K σ Ω g).subgroupOf (phi3FixedGroup Ω Fr) =
        ⁅(⊤ : Subgroup (phi3FixedGroup Ω Fr)), ⊤⁆ := by
      have h1 : ⁅phi3FixedGroup Ω Fr, phi3FixedGroup Ω Fr⁆ =
          Subgroup.map (phi3FixedGroup Ω Fr).subtype
            ⁅(⊤ : Subgroup (phi3FixedGroup Ω Fr)), ⊤⁆ := by
        rw [Subgroup.map_commutator, ← MonoidHom.range_eq_map (phi3FixedGroup Ω Fr).subtype,
          Subgroup.range_subtype]
      rw [← hder', h1]
      exact Subgroup.comap_map_eq_self_of_injective (Subgroup.subtype_injective _) _
    rw [e]
    infer_instance
  refine ⟨?_, hder', hle, hnormal, ⟨k, ?_⟩, hCcard'.trans hCcard, hRcard'.trans hRcard,
    fun p hp hp3 => ?_⟩
  · rw [hR]
    exact Finite.of_surjective (fun x : phi3Rzero Ω Fr =>
      (⟨φ x, x, x.2, rfl⟩ : (phi3Rzero Ω Fr).map φ)) (by
        rintro ⟨_, x, hx, rfl⟩
        exact ⟨⟨x, hx⟩, rfl⟩)
  · change (phi3CStar K σ Ω g).relIndex (phi3FixedGroup Ω Fr) = 3 ^ k
    rw [hCs, hR, Subgroup.relIndex_map_map_of_injective _ _ hφinj, hk]
  · rw [hCcard', hRcard']
    exact hpp p hp hp3

theorem phi3_sylow_layer {ℓ f : ℕ} (hℓ : ℓ.Prime) (hf : 1 ≤ f)
    (hK : Nat.card K = (ℓ ^ f) ^ 2) (hσ : ∀ c, σ c = c ^ (ℓ ^ f)) [IsAlgClosure K Ω]
    (hFr : ∀ c, Fr c = c ^ (ℓ ^ f)) {p : ℕ} (hp : p.Prime) (hp3 : 3 < p)
    (hpq : p ∣ (ℓ ^ f) ^ 2 + ℓ ^ f + 1) {g : ModGL Tag.E6 Ω} (hg : g ∈ adjointGroup Tag.E6 Ω)
    (hgn : g⁻¹ * twistE6 Ω Fr g = canonicalRep (coxeterSystem Tag.E6) Ω phi3V) :
    (∃ S : Sylow p (phi3CStar K σ Ω g),
      ∀ x ∈ S, (x : ModGL Tag.E6 Ω) ∈ phi3TStar K σ Ω Fr g) ∧
    (∀ P : Subgroup (ModGL Tag.E6 Ω), P ≤ phi3C K σ Ω → IsPGroup p P →
      ∃ c ∈ phi3C K σ Ω, P.map (MulAut.conj c).toMonoidHom ≤
        (phi3TStar K σ Ω Fr g).map (MulAut.conj g).toMonoidHom) ∧
    phi3TorusTorsion Ω Fr p ≤ phi3TStar K σ Ω Fr g := by
  have : Fact p.Prime := ⟨hp⟩
  have : IsAlgClosed Ω := IsAlgClosure.isAlgClosed K
  have : Finite K := Nat.finite_of_card_ne_zero (by
    rw [hK]
    exact pow_ne_zero _ (pow_ne_zero _ hℓ.ne_zero))
  have : Fintype K := Fintype.ofFinite K
  have : Fact ℓ.Prime := ⟨hℓ⟩
  have : CharP K ℓ := charP_of_card_eq_prime_pow (f := f * 2)
    (by rw [← Nat.card_eq_fintype_card, hK, ← pow_mul])
  have : CharP Ω ℓ := charP_of_injective_algebraMap (algebraMap K Ω).injective ℓ
  have hf0 : f ≠ 0 := by omega
  have hq0 : ((ℓ ^ f : ℕ) : Ω) = 0 := by
    rw [Nat.cast_pow, CharP.cast_eq_zero, zero_pow hf0]
  obtain ⟨hfin, -, hle, hnormal, ⟨k, hk⟩, -, hRcard, hpp⟩ :=
    phi3_rational_layer hℓ hf hK hσ hFr hg hgn
  set R := phi3FixedGroup Ω Fr
  set Cs := phi3CStar K σ Ω g
  set T₀ := phi3Torus Ω Fr
  set Ts := phi3TStar K σ Ω Fr g
  have : Finite Cs :=
    Finite.of_injective (Subgroup.inclusion hle) (Subgroup.inclusion_injective hle)
  have hT₀R : T₀ ≤ R := inf_le_right
  have : Finite T₀ := Finite.of_injective (Subgroup.inclusion hT₀R)
    (Subgroup.inclusion_injective hT₀R)
  have hTsT₀ : Ts ≤ T₀ := inf_le_left
  have hTsC : Ts ≤ Cs := inf_le_right
  have : Finite Ts := Finite.of_injective (Subgroup.inclusion hTsT₀)
    (Subgroup.inclusion_injective hTsT₀)
  have hrel : ∀ L : Subgroup (ModGL Tag.E6 Ω), L ≤ R → Cs.relIndex L ∣ 3 ^ k := by
    intro L hL
    have := hnormal
    rw [← Subgroup.relIndex_subgroupOf hL, ← hk]
    exact Subgroup.relIndex_dvd_index_of_normal _ _
  obtain ⟨j, -, hj⟩ := (Nat.dvd_prime_pow Nat.prime_three).1 (hrel T₀ hT₀R)
  have hT₀card : 3 ^ j * Nat.card Ts = Nat.card T₀ := by
    rw [← hj, ← Subgroup.relIndex_mul_card (H := Cs) (K := T₀), inf_comm]
    rfl
  have hp3' : ¬ p ∣ 3 := fun h =>
    absurd ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).1 h) (by omega)
  have hTspos : Nat.card Ts ≠ 0 := Nat.card_pos.ne'
  have hfTs : (Nat.card Ts).factorization p = (Nat.card T₀).factorization p := by
    rw [← hT₀card, Nat.factorization_mul (pow_ne_zero _ (by norm_num)) hTspos,
      Finsupp.add_apply, Nat.factorization_pow, Finsupp.smul_apply,
      Nat.factorization_eq_zero_of_not_dvd hp3', smul_zero, zero_add]
  have hT₀val := (natCard_phi3Torus hFr hq0).1
  have hq1 : 1 ≤ ℓ ^ f := Nat.one_le_pow _ _ hℓ.pos
  have hfT₀ : (Nat.card T₀).factorization p = (Nat.card Cs).factorization p := by
    have h1 := hpp p hp hp3
    have h2 : (Nat.card Cs).factorization p = (Nat.card R).factorization p :=
      Nat.pow_right_injective hp.two_le h1
    rw [h2, hRcard, hT₀val, Nat.factorization_def _ hp, Nat.factorization_def _ hp,
      padicValNat_phi3_torus_order hp hp3 hpq, padicValNat_twistedE6_order hp hp3 hpq hq1]
  obtain ⟨S₀⟩ := (inferInstance : Nonempty (Sylow p Ts))
  set S₁ : Subgroup Cs := ((S₀ : Subgroup Ts).map Ts.subtype).subgroupOf Cs with hS₁
  have hS₁le : (S₀ : Subgroup Ts).map Ts.subtype ≤ Cs := fun x hx => by
    obtain ⟨y, -, rfl⟩ := hx
    exact hTsC y.2
  have hS₁card : Nat.card S₁ = p ^ (Nat.card Cs).factorization p := by
    rw [hS₁, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hS₁le).toEquiv,
      Subgroup.card_map_of_injective (Subgroup.subtype_injective _), Sylow.card_eq_multiplicity,
      hfTs, hfT₀]
  set S : Sylow p Cs := Sylow.ofCard S₁ hS₁card
  have hSTs : ∀ x ∈ S, (x : ModGL Tag.E6 Ω) ∈ Ts := fun x hx => by
    obtain ⟨y, -, hy⟩ := (Subgroup.mem_subgroupOf.1 hx : (x : ModGL Tag.E6 Ω) ∈ _)
    rw [← hy]
    exact y.2
  refine ⟨⟨S, hSTs⟩, ?_, ?_⟩
  ·
    intro P hPC hP
    set C := phi3C K σ Ω
    have : Finite C := Finite.of_injective (fun x : C => (⟨(MulAut.conj g⁻¹) x, x, x.2, rfl⟩ : Cs))
      fun x y h => Subtype.ext ((MulAut.conj g⁻¹).injective (congrArg Subtype.val h))
    set S₂ : Subgroup (ModGL Tag.E6 Ω) :=
      ((S : Subgroup Cs).map Cs.subtype).map (MulAut.conj g).toMonoidHom with hS₂
    have hS₂C : S₂ ≤ C := by
      rintro _ ⟨_, ⟨x, -, rfl⟩, rfl⟩
      obtain ⟨y, hy, hxy⟩ := x.2
      simp only [Subgroup.coe_subtype, MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      rw [← hxy]
      simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      rwa [show g * (g⁻¹ * y * g⁻¹⁻¹) * g⁻¹ = y by group]
    have hCcard : Nat.card C = Nat.card Cs :=
      (Subgroup.card_map_of_injective (MulAut.conj g⁻¹).injective).symm
    have hS₂card : Nat.card (S₂.subgroupOf C) = p ^ (Nat.card C).factorization p := by
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hS₂C).toEquiv, hS₂,
        Subgroup.card_map_of_injective (MulAut.conj g).injective,
        Subgroup.card_map_of_injective (Subgroup.subtype_injective _),
        Sylow.card_eq_multiplicity, hCcard]
    set S₃ : Sylow p C := Sylow.ofCard (S₂.subgroupOf C) hS₂card
    have hP' : IsPGroup p (P.subgroupOf C) := hP.comap_of_injective C.subtype
      (Subgroup.subtype_injective _)
    obtain ⟨Q, hQ⟩ := hP'.exists_le_sylow
    obtain ⟨c, hc⟩ := MulAction.exists_smul_eq C Q S₃
    refine ⟨c, c.2, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    have hxQ : (⟨x, hPC hx⟩ : C) ∈ (Q : Subgroup C) := hQ (Subgroup.mem_subgroupOf.2 hx)
    have hcx : MulAut.conj c • (⟨x, hPC hx⟩ : C) ∈ ((c • Q : Sylow p C) : Subgroup C) := by
      rw [Sylow.coe_subgroup_smul]
      exact Subgroup.smul_mem_pointwise_smul _ _ _ hxQ
    rw [hc] at hcx
    have hcx' := Subgroup.mem_subgroupOf.1 hcx
    obtain ⟨_, ⟨y, hy, rfl⟩, hyx⟩ := hcx'
    exact ⟨y, hSTs y hy, hyx⟩
  ·
    have hTp : phi3TorusTorsion Ω Fr p ≤ T₀ := fun x hx => hx.1
    have h1 := hrel _ (hTp.trans hT₀R)
    have h2 : Cs.relIndex (phi3TorusTorsion Ω Fr p) ∣ p ^ 2 := by
      rw [← natCard_phi3TorusTorsion hFr hq0 hp hpq]
      exact Subgroup.relIndex_dvd_card _ _
    have hcop : Nat.Coprime (3 ^ k) (p ^ 2) :=
      Nat.Coprime.pow k 2 ((Nat.coprime_primes Nat.prime_three hp).2 (by omega))
    have h3 : Cs.relIndex (phi3TorusTorsion Ω Fr p) = 1 :=
      Nat.dvd_one.1 (hcop ▸ Nat.dvd_gcd h1 h2)
    exact le_inf hTp (Subgroup.relIndex_eq_one.1 h3)

end Rational

section Torsion

variable {Ω : Type} [Field Ω] {Fr : Ω →+* Ω}

theorem eisensteinColumn_add {R : Type*} [CommRing R] (r a b a' b' : R) :
    eisensteinColumn r (a + a') (b + b') = eisensteinColumn r a b + eisensteinColumn r a' b' := by
  funext i
  revert i
  change ∀ i : Fin 6, (![-(a + a'), -r * (a + a') + (r - 1) * (b + b'), -(b + b'),
      (1 - r) * (b + b'), a + a', b + b'] : Fin 6 → R) i =
    (![-a, -r * a + (r - 1) * b, -b, (1 - r) * b, a, b] : Fin 6 → R) i +
      (![-a', -r * a' + (r - 1) * b', -b', (1 - r) * b', a', b'] : Fin 6 → R) i
  intro i
  fin_cases i <;> simp <;> ring

theorem nonempty_phi3TorusTorsion_mulEquiv [IsAlgClosed Ω] {q p : ℕ} (hFr : ∀ c, Fr c = c ^ q)
    (hq : (q : Ω) = 0) (hp : p.Prime) (hpq : p ∣ q ^ 2 + q + 1) :
    Nonempty (phi3TorusTorsion Ω Fr p ≃* Multiplicative (ZMod p × ZMod p)) := by
  have : NeZero p := ⟨hp.ne_zero⟩
  have hpΩ : NeZero (p : Ω) := ⟨fun h => by
    obtain ⟨c, hc⟩ := hpq
    have h1 : ((q ^ 2 + q + 1 : ℕ) : Ω) = 0 := by rw [hc, Nat.cast_mul, h, zero_mul]
    push_cast at h1
    rw [hq] at h1
    norm_num at h1⟩
  have := IsSepClosed.hasEnoughRootsOfUnity Ω p
  obtain ⟨ζ₀, hζ₀⟩ := HasEnoughRootsOfUnity.exists_isPrimitiveRoot Ω p
  set ζ : Ωˣ := (hζ₀.isUnit hp.ne_zero).unit with hζdef
  have hζ : IsPrimitiveRoot ζ p := IsPrimitiveRoot.coe_units_iff.mp (by
    rw [hζdef, IsUnit.unit_spec]
    exact hζ₀)
  set r : ZMod p := -(q : ZMod p) with hrdef
  have hr : r ^ 2 - r + 1 = 0 := by
    have h := (ZMod.natCast_eq_zero_iff _ p).mpr hpq
    push_cast at h
    rw [hrdef]
    linear_combination h
  set χ : ZMod p × ZMod p → (Fin Tag.E6.rank → Ωˣ) :=
    fun x i => ζ ^ (eisensteinColumn r x.1 x.2 i).val with hχ
  have hζmod : ∀ n : ℕ, ζ ^ (n % p) = ζ ^ n := fun n => by
    have h := pow_mod_orderOf ζ n
    rw [← hζ.eq_orderOf] at h
    exact h
  have hχadd : ∀ x y, χ (x + y) = χ x * χ y := fun x y => by
    funext i
    simp only [hχ, Prod.fst_add, Prod.snd_add, eisensteinColumn_add, Pi.add_apply, Pi.mul_apply,
      ZMod.val_add, hζmod, pow_add]
  have hχzero : χ 0 = 1 := by
    funext i
    simp only [hχ, Prod.fst_zero, Prod.snd_zero, eisensteinColumn_zero, Pi.zero_apply,
      ZMod.val_zero, pow_zero, Pi.one_apply]
  have hmem : ∀ x, rootDiagUnit Tag.E6 (χ x) ∈ phi3TorusTorsion Ω Fr p := fun x =>
    ⟨⟨rootDiagUnit_mem_torusGroup _,
      torusGroup_le_adjointGroup_E6 (rootDiagUnit_mem_torusGroup _),
      (phi3Theta_rootDiagUnit_eq_iff hFr _).mpr
        ((zetaPow_mem_ker_monomialHom_iff hζ _ _).mpr
          ((phi3Matrix_transpose_mulVec_eq_zero_iff q _).mpr
            (dualMatrix_mulVec_eisensteinColumn hr x.1 x.2)))⟩, by
      change (rootDiagUnitHom Tag.E6 Ω (χ x)) ^ p = 1
      rw [← map_pow]
      change rootDiagUnit Tag.E6 _ = 1
      rw [show (χ x ^ p : Fin Tag.E6.rank → Ωˣ) = 1 by
        funext i
        rw [Pi.pow_apply, hχ, ← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow, Pi.one_apply],
        rootDiagUnit_one]⟩
  let ψ : Multiplicative (ZMod p × ZMod p) →* phi3TorusTorsion Ω Fr p :=
    { toFun := fun x => ⟨rootDiagUnit Tag.E6 (χ (Multiplicative.toAdd x)),
        hmem (Multiplicative.toAdd x)⟩
      map_one' := Subtype.ext (by
        change rootDiagUnit Tag.E6 (χ 0) = 1
        rw [hχzero, rootDiagUnit_one])
      map_mul' := fun x y => Subtype.ext (by
        change rootDiagUnit Tag.E6 (χ (Multiplicative.toAdd x + Multiplicative.toAdd y)) =
          rootDiagUnit Tag.E6 (χ (Multiplicative.toAdd x)) *
            rootDiagUnit Tag.E6 (χ (Multiplicative.toAdd y))
        rw [hχadd, rootDiagUnit_mul]) }
  have hinj : Function.Injective ψ := by
    intro x y hxy
    have h1 := rootDiagUnit_injective (congrArg Subtype.val hxy)
    have h2 : ∀ i, eisensteinColumn r (Multiplicative.toAdd x).1 (Multiplicative.toAdd x).2 i =
        eisensteinColumn r (Multiplicative.toAdd y).1 (Multiplicative.toAdd y).2 i := fun i =>
      ZMod.val_injective p (hζ.pow_inj (ZMod.val_lt _) (ZMod.val_lt _) (congrFun h1 i))
    have h4 := h2 (e6Index 4)
    have h5 := h2 (e6Index 5)
    rw [eisensteinColumn_four, eisensteinColumn_four] at h4
    rw [eisensteinColumn_five, eisensteinColumn_five] at h5
    exact Multiplicative.toAdd.injective (Prod.ext h4 h5)
  have hcard := natCard_phi3TorusTorsion hFr hq hp hpq
  have : Finite (phi3TorusTorsion Ω Fr p) := Nat.finite_of_card_ne_zero (by
    rw [hcard]
    exact pow_ne_zero _ hp.ne_zero)
  have hbij : Function.Bijective ψ := (Nat.bijective_iff_injective_and_card ψ).2 ⟨hinj, by
    rw [hcard, Nat.card_congr Multiplicative.toAdd, Nat.card_prod, Nat.card_zmod, sq]⟩
  exact ⟨(MulEquiv.ofBijective ψ hbij).symm⟩

end Torsion

end CFSG.RankThree.Classical2
