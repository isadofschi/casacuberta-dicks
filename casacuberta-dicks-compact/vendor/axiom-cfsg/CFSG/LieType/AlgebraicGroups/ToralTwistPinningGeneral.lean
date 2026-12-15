/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/AlgebraicGroups/ToralTwistPinningGeneral.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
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
public import CFSG.LieType.AlgebraicGroups.RationalCentralizerCocycleLang
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.ToralCentralizerIdentity
public import CFSG.LieType.AlgebraicGroups.ToralTwistPinning
public import CFSG.LieType.AlgebraicGroups.ToralTwistPinningFrobenius
public import CFSG.LieType.AlgebraicGroups.ToralTwistPinningRoots
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.E6GraphInvertedRootRotation
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRankOneImage
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.LatticeCharacterInterpolation
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.OrthogonalUnionBruhat
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.RootDiagonalWeylTransporter
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SL2OppositeRootScalar
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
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
public import CFSG.LocalAnalysis.ComponentClassification.UniversalOrbitBlock
public import CFSG.LocalAnalysis.ComponentInitial.CentralSL2Semilinear
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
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
public import Mathlib.Algebra.Category.Grp.Injective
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
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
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

namespace CFSG.LieType.AlgebraicGroups

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LocalAnalysis.ComponentInitial
  CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley

open scoped CFSG.ConvolutionPoints

theorem exists_iterate_eq_of_mapsTo {α : Type*} {f : α → α} {s : Set α} (hs : s.Finite)
    (hf : Set.MapsTo f s s) (hinj : Set.InjOn f s) : ∃ d : ℕ, 1 ≤ d ∧ ∀ x ∈ s, f^[d] x = x := by
  have : Finite s := hs.to_subtype
  have hg : Function.Injective (hf.restrict f s s) := (Set.MapsTo.restrict_inj hf).2 hinj
  let σ : Equiv.Perm s := Equiv.ofBijective _ (Finite.injective_iff_bijective.1 hg)
  refine ⟨orderOf σ, orderOf_pos σ, fun x hx => ?_⟩
  have h1 : (σ ^ orderOf σ) ⟨x, hx⟩ = ⟨x, hx⟩ := by
    rw [pow_orderOf_eq_one]
    rfl
  rw [Equiv.Perm.coe_pow] at h1
  have h2 := hf.coe_iterate_restrict ⟨x, hx⟩ (orderOf σ)
  change ((⇑σ)^[orderOf σ] ⟨x, hx⟩ : α) = _ at h2
  rw [h1] at h2
  exact h2.symm

section General

variable (p : ℕ) [Fact p.Prime] {τ : Tag} {k : Type} [Field k] [CharP k p]

theorem exists_frobTwistGL_pinnedX_of_conj
    (e : ℕ) {Q : ModGL τ k}
    {θ : (Fin τ.rank → ℤ) → Fin τ.rank → ℤ}
    (hQ : ∀ γ, IsRoot τ γ → ∃ μ : kˣ, ∀ c : k,
      Q * pinnedX τ k γ c * Q⁻¹ = pinnedX τ k (θ γ) (μ * c))
    {γ : Fin τ.rank → ℤ} (hγ : IsRoot τ γ) :
    ∃ μ : kˣ, ∀ c : k, frobTwistGL τ k p e Q (pinnedX τ k γ c) =
      pinnedX τ k (θ γ) (μ * iterateFrobenius k p e c) := by
  obtain ⟨μ, hμ⟩ := hQ γ hγ
  exact ⟨μ, fun c => by rw [frobTwistGL_apply, entrywiseFrobGL_pinnedX, hμ]⟩

variable [PerfectRing k p]

theorem map_frobTwistGL_rootSubgroup_of_conj
    (e : ℕ) {Q : ModGL τ k}
    {θ : (Fin τ.rank → ℤ) → Fin τ.rank → ℤ}
    (hQ : ∀ γ, IsRoot τ γ → ∃ μ : kˣ, ∀ c : k,
      Q * pinnedX τ k γ c * Q⁻¹ = pinnedX τ k (θ γ) (μ * c))
    {γ : Fin τ.rank → ℤ} (hγ : IsRoot τ γ) :
    (rootSubgroup τ k γ).map (frobTwistGL τ k p e Q) = rootSubgroup τ k (θ γ) := by
  obtain ⟨μ, hμ⟩ := exists_frobTwistGL_pinnedX_of_conj p e hQ hγ
  refine map_rootSubgroup_eq_of_forall (g := fun c => (μ : k) * iterateFrobenius k p e c)
    (fun c => ?_) hμ
  obtain ⟨d, hd⟩ := (iterateFrobeniusEquiv k p e).surjective (((μ⁻¹ : kˣ) : k) * c)
  refine ⟨d, ?_⟩
  change (μ : k) * (iterateFrobeniusEquiv k p e) d = c
  rw [hd, ← mul_assoc, ← Units.val_mul, mul_inv_cancel, Units.val_one, one_mul]

theorem map_frobTwistGL_rootSpan_of_conj
    (e : ℕ) {Q : ModGL τ k}
    {θ : (Fin τ.rank → ℤ) → Fin τ.rank → ℤ}
    (hQ : ∀ γ, IsRoot τ γ → ∃ μ : kˣ, ∀ c : k,
      Q * pinnedX τ k γ c * Q⁻¹ = pinnedX τ k (θ γ) (μ * c))
    {S : Set (Fin τ.rank → ℤ)} (hS : ∀ α ∈ S, IsRoot τ α) :
    (rootSpan τ k S).map (frobTwistGL τ k p e Q) = rootSpan τ k (θ '' S) := by
  simp only [rootSpan, Subgroup.map_iSup]
  apply le_antisymm
  · refine iSup₂_le fun α hα => ?_
    rw [map_frobTwistGL_rootSubgroup_of_conj p e hQ (hS α hα)]
    exact le_iSup₂_of_le (f := fun β (_ : β ∈ θ '' S) => rootSubgroup τ k β) _ ⟨α, hα, rfl⟩
      le_rfl
  · refine iSup₂_le ?_
    rintro _ ⟨α, hα, rfl⟩
    rw [← map_frobTwistGL_rootSubgroup_of_conj p e hQ (hS α hα)]
    exact le_iSup₂_of_le (f := fun β (_ : β ∈ S) =>
      (rootSubgroup τ k β).map (frobTwistGL τ k p e Q)) α hα le_rfl

theorem exists_frobTwistGL_rootSL2_of_conj
    (hp : p ≠ 2) (e : ℕ) {Q : ModGL τ k}
    {θ : (Fin τ.rank → ℤ) → Fin τ.rank → ℤ}
    (hQ : ∀ γ, IsRoot τ γ → ∃ μ : kˣ, ∀ c : k,
      Q * pinnedX τ k γ c * Q⁻¹ = pinnedX τ k (θ γ) (μ * c))
    {β : Fin τ.rank → ℤ} (hβ : IsRoot τ β) (hθβ : IsRoot τ (θ β)) (hθneg : θ (-β) = -θ β) :
    ∃ a : kˣ, ∀ c : k,
      frobTwistGL τ k p e Q (rootSL2 τ k β (uSL c)) =
          rootSL2 τ k (θ β)
            (uSL ((a : k) * iterateFrobenius k p e c)) ∧
        frobTwistGL τ k p e Q (rootSL2 τ k β (vSL c)) =
          rootSL2 τ k (θ β)
            (vSL (((a⁻¹ : kˣ) : k) * iterateFrobenius k p e c)) := by
  have hk : ringChar k ≠ 2 := by
    rw [ringChar.eq k p]
    exact hp
  have hwβ : IsRoot τ (θ β) := hθβ
  obtain ⟨μ, hμ⟩ := exists_frobTwistGL_pinnedX_of_conj p e hQ hβ
  have hε := pinnedSign_eq τ β
  have hε' := pinnedSign_eq τ (θ β)
  set ε := (pinnedData τ β).2.2
  set ε' := (pinnedData τ (θ β)).2.2
  set a : kˣ := Units.mk0 ((ε' : k) * ε * μ)
    (mul_ne_zero (mul_ne_zero (intCast_ne_zero_of_sign hε') (intCast_ne_zero_of_sign hε))
      μ.ne_zero) with ha
  have hu : ∀ c, frobTwistGL τ k p e Q (rootSL2 τ k β (uSL c)) =
      rootSL2 τ k (θ β) (uSL ((a : k) * iterateFrobenius k p e c)) := by
    intro c
    rw [rootSL2_uSL_eq, hμ, rootSL2_uSL_eq, map_zsmul, zsmul_eq_mul, zsmul_eq_mul, ha,
      Units.val_mk0]
    congr 1
    linear_combination -((μ : k) * (ε : k) * iterateFrobenius k p e c) *
      intCast_mul_self_of_sign (k := k) hε'
  obtain ⟨μ', hμ'⟩ := exists_frobTwistGL_pinnedX_of_conj p e hQ (IsRoot.neg hβ)
  obtain ⟨η, hη, hv⟩ := exists_rootSL2_vSL_eq (K := k) hβ
  obtain ⟨η', hη', hv'⟩ := exists_rootSL2_vSL_eq (K := k) hwβ
  have hη0 : η ≠ 0 := fun h => by rw [h, zero_mul] at hη; exact zero_ne_one hη
  have hη'0 : η' ≠ 0 := fun h => by rw [h, zero_mul] at hη'; exact zero_ne_one hη'
  have hση : iterateFrobenius k p e η = η := by
    rcases mul_self_eq_one_iff.1 hη with h | h <;> rw [h]
    · exact map_one _
    · rw [map_neg, map_one]
  set b : kˣ := Units.mk0 (η' * μ' * η) (mul_ne_zero (mul_ne_zero hη'0 μ'.ne_zero) hη0) with hb
  have hl : ∀ c, frobTwistGL τ k p e Q (rootSL2 τ k β (vSL c)) =
      rootSL2 τ k (θ β) (vSL ((b : k) * iterateFrobenius k p e c)) := by
    intro c
    rw [hv, hμ', hθneg, hv', map_mul, hση, hb, Units.val_mk0]
    congr 1
    linear_combination -((μ' : k) * η * iterateFrobenius k p e c) * hη'
  obtain ⟨-, -, -, -, -, -, -, hinj, -⟩ :=
    exceptional_Lang_root_rank_one_data τ k (θ β)
  obtain ⟨hρinj, e', he'⟩ := hinj hk
  obtain ⟨-, -, -, -, -, -, -, hinjβ, -⟩ := exceptional_Lang_root_rank_one_data τ k β
  have hmem : ∀ A, frobTwistGL τ k p e Q (rootSL2 τ k β A) ∈
      rootRankOneGroup τ k (θ β) := by
    intro A
    have htop : (rootRankOneGroup τ k (θ β)).comap
        ((frobTwistGL τ k p e Q).comp (rootSL2 τ k β)) = ⊤ := by
      rw [eq_top_iff, ← sl2_closure_upper_lower, Subgroup.closure_le]
      rintro _ (⟨c, rfl⟩ | ⟨c, rfl⟩)
      · exact ⟨uSL _, (hu c).symm⟩
      · exact ⟨vSL _, (hl c).symm⟩
    have hA : A ∈ (rootRankOneGroup τ k (θ β)).comap
        ((frobTwistGL τ k p e Q).comp (rootSL2 τ k β)) := by
      rw [htop]
      exact Subgroup.mem_top A
    exact hA
  let T : SL2 k →* SL2 k := e'.symm.toMonoidHom.comp
    (((frobTwistGL τ k p e Q).comp (rootSL2 τ k β)).codRestrict _ hmem)
  have hT : ∀ A, rootSL2 τ k (θ β) (T A) =
      frobTwistGL τ k p e Q (rootSL2 τ k β A) := by
    intro A
    rw [← he']
    simp [T]
  have hTinj : Function.Injective T := fun A B h => by
    have h' := congrArg (rootSL2 τ k (θ β)) h
    rw [hT, hT] at h'
    exact (hinjβ hk).1 (frobTwistGL_injective p e Q h')
  have hTu : ∀ c, T (uSL c) = uSL ((a : k) * (iterateFrobeniusEquiv k p e) c) := fun c =>
    hρinj (by rw [hT, hu]; rfl)
  have hTl : ∀ c, T (vSL c) = vSL ((b : k) * (iterateFrobeniusEquiv k p e) c) := fun c =>
    hρinj (by rw [hT, hl]; rfl)
  obtain ⟨hab, -⟩ := SL2_opposite_root_scalar_compatibility hk (iterateFrobeniusEquiv k p e) a b T
    hTu hTl (map_neg_one_of_injective hk hTinj)
  have hb' : b = a⁻¹ := eq_inv_of_mul_eq_one_right hab
  refine ⟨a, fun c => ⟨hu c, ?_⟩⟩
  rw [hl, hb']


end General

section Main

variable (p : ℕ) [Fact p.Prime] {τ : Tag} {k : Type} [Field k] [IsAlgClosed k] [CharP k p]

omit [IsAlgClosed k] in
theorem iterate_frobTwistGL_rootSL2_of_map
    (e : ℕ) {Q : ModGL τ k}
    {θ : (Fin τ.rank → ℤ) → Fin τ.rank → ℤ} {Δ : Set (Fin τ.rank → ℤ)}
    (hΔ : Set.MapsTo θ Δ Δ)
    (hpin : ∀ β ∈ Δ, ∀ A : SL2 k, frobTwistGL τ k p e Q (rootSL2 τ k β A) =
      rootSL2 τ k (θ β) (Matrix.SpecialLinearGroup.map (iterateFrobenius k p e) A)) (m : ℕ) :
    ∀ β ∈ Δ, ∀ A : SL2 k, (frobTwistGL τ k p e Q)^[m] (rootSL2 τ k β A) =
      rootSL2 τ k (θ^[m] β) (Matrix.SpecialLinearGroup.map (iterateFrobenius k p (e * m)) A) := by
  induction m with
  | zero =>
    intro β _ A
    rw [Function.iterate_zero_apply, Function.iterate_zero_apply, mul_zero,
      iterateFrobenius_zero]
    congr 1
  | succ m ih =>
    intro β hβ A
    rw [Function.iterate_succ_apply', ih β hβ A, hpin _ (hΔ.iterate m hβ),
      Function.iterate_succ_apply', show e * (m + 1) = e * m + e by ring,
      ← iterateFrobenius_comp_iterateFrobenius]
    congr 1

variable (τ k) in
@[expose] def IsTwistPinningNormalization
    (p e : ℕ) [Fact p.Prime] [CharP k p]
    (χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ) (θ : (Fin τ.rank → ℤ) → Fin τ.rank → ℤ)
    (Q₀ : ModGL τ k) : Prop :=
  ∃ h ∈ torusGroup τ k,
    (∀ β ∈ unionSimpleRoots χ Set.univ, ∀ A : SL2 k,
      frobTwistGL τ k p e (h * Q₀) (rootSL2 τ k β A) =
        rootSL2 τ k (θ β) (Matrix.SpecialLinearGroup.map (iterateFrobenius k p e) A)) ∧
    (rootSpan τ k (kernelRoots χ)).map (frobTwistGL τ k p e (h * Q₀)) =
      rootSpan τ k (kernelRoots χ) ∧
    (torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ)).map (frobTwistGL τ k p e (h * Q₀)) =
      torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ) ∧
    (∀ d : ℕ, 1 ≤ d → (∀ β ∈ unionSimpleRoots χ Set.univ, θ^[d] β = β) →
      ∀ s ∈ rootSpan τ k (kernelRoots χ),
        (frobTwistGL τ k p e (h * Q₀))^[d] s = entrywiseFrobGL τ k p (e * d) s) ∧
    Finite (fixedPointsIn (rootSpan τ k (kernelRoots χ)) (frobTwistGL τ k p e (h * Q₀))) ∧
    ∃ u ∈ torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ),
      (fixedPointsIn (torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ))
          (frobTwistGL τ k p e (h * Q₀))).map (MulAut.conj u).toMonoidHom =
        fixedPointsIn (torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ)) (frobTwistGL τ k p e Q₀)

theorem isTwistPinningNormalization_of_conj
    (hp : p ≠ 2) {e : ℕ} (he : 1 ≤ e)
    (χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ) {Q₀ : ModGL τ k}
    {θ : (Fin τ.rank → ℤ) → Fin τ.rank → ℤ}
    (hQ₀ : ∀ γ, IsRoot τ γ → ∃ μ : kˣ, ∀ c : k,
      Q₀ * pinnedX τ k γ c * Q₀⁻¹ = pinnedX τ k (θ γ) (μ * c))
    (hQ₀T : Q₀ ∈ Subgroup.normalizer (torusGroup τ k : Set (ModGL τ k)))
    (hθroot : ∀ γ, IsRoot τ γ → IsRoot τ (θ γ)) (hθneg : ∀ v, θ (-v) = -θ v)
    (hθinj : Function.Injective θ) (hθS : θ '' kernelRoots χ = kernelRoots χ)
    (hθΔ : θ '' unionSimpleRoots χ Set.univ = unionSimpleRoots χ Set.univ) :
    IsTwistPinningNormalization τ k p e χ θ Q₀ := by
  classical
  have hk : ringChar k ≠ 2 := by
    rw [ringChar.eq k p]
    exact hp
  set Δ := simpleRoots (kernelRoots χ) with hΔ_def
  have hΔeq : unionSimpleRoots χ Set.univ = (Δ : Set (Fin τ.rank → ℤ)) :=
    unionSimpleRoots_univ_eq
  rw [hΔeq] at hθΔ
  have hθΔ' : Set.MapsTo θ (Δ : Set (Fin τ.rank → ℤ)) Δ := fun β hβ => by
    have h1 : θ β ∈ θ '' (Δ : Set (Fin τ.rank → ℤ)) := ⟨β, hβ, rfl⟩
    rwa [hθΔ] at h1
  have hsign : ∀ β : Fin τ.rank → ℤ, ∃ a : kˣ, β ∈ Δ → ∀ c : k,
      frobTwistGL τ k p e Q₀ (rootSL2 τ k β (uSL c)) =
          rootSL2 τ k (θ β) (uSL ((a : k) * iterateFrobenius k p e c)) ∧
        frobTwistGL τ k p e Q₀ (rootSL2 τ k β (vSL c)) =
          rootSL2 τ k (θ β) (vSL (((a⁻¹ : kˣ) : k) * iterateFrobenius k p e c)) := by
    intro β
    by_cases hβ : β ∈ Δ
    · obtain ⟨a, ha⟩ := exists_frobTwistGL_rootSL2_of_conj p hp e hQ₀ (simpleRoots_isRoot hβ)
        (hθroot β (simpleRoots_isRoot hβ)) (hθneg β)
      exact ⟨a, fun _ => ha⟩
    · exact ⟨1, fun h => absurd h hβ⟩
  choose a ha using hsign
  have hpre : ∀ β ∈ Δ, Function.invFunOn θ (Δ : Set (Fin τ.rank → ℤ)) (θ β) = β :=
    fun β hβ => hθinj.injOn.leftInvOn_invFunOn hβ
  let ν : Fin Δ.card → Fin τ.rank → ℤ := fun i => (Δ.equivFin.symm i : Fin τ.rank → ℤ)
  have hνinj : Function.Injective ν := Subtype.val_injective.comp Δ.equivFin.symm.injective
  have hνΔ : ∀ i, ν i ∈ Δ := fun i => (Δ.equivFin.symm i).2
  obtain ⟨c, hc⟩ := algebraically_closed_lattice_character_interpolation k τ.rank Δ.card ν
    (linearIndependent_simpleRoots_kernelRoots hνinj hνΔ)
    fun i => (a (Function.invFunOn θ (Δ : Set (Fin τ.rank → ℤ)) (ν i)))⁻¹
  have hχc : ∀ β ∈ Δ, rootChar c (θ β) = (a β)⁻¹ := by
    intro β hβ
    have hi := hc (Δ.equivFin ⟨θ β, hθΔ' hβ⟩)
    have hν : ν (Δ.equivFin ⟨θ β, hθΔ' hβ⟩) = θ β := by
      simp only [ν, Equiv.symm_apply_apply]
    rw [hν, hpre β hβ] at hi
    exact hi
  set h := rootDiagUnit τ c with hh_def
  have hhT : h ∈ torusGroup τ k := rootDiagUnit_mem_torusGroup c
  have hFh : ∀ y, frobTwistGL τ k p e (h * Q₀) y = h * frobTwistGL τ k p e Q₀ y * h⁻¹ := by
    intro y
    simp only [frobTwistGL_apply]
    group
  have hpin : ∀ β ∈ Δ, ∀ A : SL2 k, frobTwistGL τ k p e (h * Q₀) (rootSL2 τ k β A) =
      rootSL2 τ k (θ β) (Matrix.SpecialLinearGroup.map (iterateFrobenius k p e) A) := by
    intro β hβ A
    have hθβ : IsRoot τ (θ β) := hθroot β (simpleRoots_isRoot hβ)
    have heq := MonoidHom.eq_of_eqOn_dense (sl2_closure_upper_lower (K := k))
      (f := (frobTwistGL τ k p e (h * Q₀)).comp (rootSL2 τ k β))
      (g := (rootSL2 τ k (θ β)).comp
        (Matrix.SpecialLinearGroup.map (iterateFrobenius k p e))) ?_
    · exact DFunLike.congr_fun heq A
    rintro _ (⟨z, rfl⟩ | ⟨z, rfl⟩)
    · change frobTwistGL τ k p e (h * Q₀) (rootSL2 τ k β (uSL z)) =
        rootSL2 τ k (θ β) (Matrix.SpecialLinearGroup.map (iterateFrobenius k p e) (uSL z))
      rw [hFh, (ha β hβ z).1, (rootDiagUnit_conj_rootSL2 c hθβ _).1, map_uSL, hχc β hβ,
        ← mul_assoc, ← Units.val_mul, inv_mul_cancel, Units.val_one, one_mul]
    · change frobTwistGL τ k p e (h * Q₀) (rootSL2 τ k β (vSL z)) =
        rootSL2 τ k (θ β) (Matrix.SpecialLinearGroup.map (iterateFrobenius k p e) (vSL z))
      rw [hFh, (ha β hβ z).2, (rootDiagUnit_conj_rootSL2 c hθβ _).2, map_vSL, hχc β hβ,
        inv_inv, ← mul_assoc, ← Units.val_mul, mul_inv_cancel, Units.val_one, one_mul]
  have hhQ₀ : ∀ γ, IsRoot τ γ → ∃ μ : kˣ, ∀ c' : k,
      (h * Q₀) * pinnedX τ k γ c' * (h * Q₀)⁻¹ = pinnedX τ k (θ γ) (μ * c') := by
    intro γ hγ
    obtain ⟨μ, hμ⟩ := hQ₀ γ hγ
    refine ⟨rootChar c (θ γ) * μ, fun c' => ?_⟩
    calc (h * Q₀) * pinnedX τ k γ c' * (h * Q₀)⁻¹ =
        h * (Q₀ * pinnedX τ k γ c' * Q₀⁻¹) * h⁻¹ := by group
      _ = _ := by
        rw [hμ, rootDiagUnit_conj_pinnedX c (hθroot γ hγ), Units.val_mul, mul_assoc]
  have hhQ₀T : h * Q₀ ∈ Subgroup.normalizer (torusGroup τ k : Set (ModGL τ k)) :=
    mul_mem (Subgroup.le_normalizer hhT) hQ₀T
  have hSmap : ∀ {Q : ModGL τ k}, (∀ γ, IsRoot τ γ → ∃ μ : kˣ, ∀ c' : k,
      Q * pinnedX τ k γ c' * Q⁻¹ = pinnedX τ k (θ γ) (μ * c')) →
      (rootSpan τ k (kernelRoots χ)).map (frobTwistGL τ k p e Q) =
        rootSpan τ k (kernelRoots χ) := fun hQ => by
    rw [map_frobTwistGL_rootSpan_of_conj p e hQ fun α (hα : α ∈ kernelRoots χ) => hα.1, hθS]
  have hS := hSmap hhQ₀
  have hM : (torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ)).map
      (frobTwistGL τ k p e (h * Q₀)) = torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ) := by
    rw [Subgroup.map_sup, map_frobTwistGL_torusGroup p e hhQ₀T, hS]
  have hiter : ∀ d : ℕ, (∀ β ∈ Δ, θ^[d] β = β) → ∀ s ∈ rootSpan τ k (kernelRoots χ),
      (frobTwistGL τ k p e (h * Q₀))^[d] s = entrywiseFrobGL τ k p (e * d) s := by
    intro d hd s hs
    let Fd : Monoid.End (ModGL τ k) := frobTwistGL τ k p e (h * Q₀)
    have hFd : ⇑(Fd ^ d) = (⇑(frobTwistGL τ k p e (h * Q₀)))^[d] := Monoid.End.coe_pow _ Fd d
    have hle : rootSpan τ k (kernelRoots χ) ≤
        MonoidHom.eqLocus (M := ModGL τ k) (Fd ^ d) (entrywiseFrobGL τ k p (e * d)) := by
      rw [rootSpan_kernelRoots_eq_iSup_rootRankOneGroup]
      refine iSup₂_le fun β hβ => ?_
      rintro _ ⟨A, rfl⟩
      change (Fd ^ d) (rootSL2 τ k β A) = entrywiseFrobGL τ k p (e * d) (rootSL2 τ k β A)
      rw [hFd, iterate_frobTwistGL_rootSL2_of_map p e hθΔ' hpin d β hβ A, hd β hβ,
        entrywiseFrobGL_rootSL2 p (e * d) (simpleRoots_isRoot hβ)]
    have h1 := hle hs
    change (Fd ^ d) s = _ at h1
    rwa [hFd] at h1
  have hfin : Finite (fixedPointsIn (rootSpan τ k (kernelRoots χ))
      (frobTwistGL τ k p e (h * Q₀))) := by
    obtain ⟨d, hd, hdΔ⟩ := exists_iterate_eq_of_mapsTo Δ.finite_toSet hθΔ' hθinj.injOn
    have hsub : (fixedPointsIn (rootSpan τ k (kernelRoots χ)) (frobTwistGL τ k p e (h * Q₀)) :
        Set (ModGL τ k)) ⊆ {g | entrywiseFrobGL τ k p (e * d) g = g} := by
      intro s hs
      obtain ⟨hsS, hsF⟩ := mem_fixedPointsIn.1 hs
      have h1 := hiter d hdΔ s hsS
      rw [Function.iterate_fixed hsF] at h1
      exact h1.symm
    exact ((finite_setOf_entrywiseFrobGL_eq p (Nat.mul_le_mul he hd)).subset hsub).to_subtype
  have hker := rootCharKernel_signCharTuple (k := k) hk χ
  obtain ⟨-, ⟨hMc, -, hMsm, -, -⟩, -⟩ := exceptional_toral_centralizer_identity_component τ k hk
    (signCharTuple χ) (signCharTuple_sign χ)
  rw [toralRootPointSubgroup, toralRootGroup, hker] at hMc hMsm
  have hF₀M : ∀ g ∈ torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ),
      frobTwistGL τ k p e Q₀ g ∈ torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ) := by
    intro g hg
    have hM₀ : (torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ)).map (frobTwistGL τ k p e Q₀) =
        torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ) := by
      rw [Subgroup.map_sup, map_frobTwistGL_torusGroup p e hQ₀T, hSmap hQ₀]
    rw [← hM₀]
    exact ⟨g, hg, rfl⟩
  obtain ⟨u, huM, hu⟩ := exists_eq_inv_mul_frobTwistGL p he Q₀ hMc hMsm hF₀M
    (Subgroup.mem_sup_left hhT)
  have hF₀u : frobTwistGL τ k p e Q₀ u = u * h := by
    rw [hu]
    group
  have hconj : ∀ y, frobTwistGL τ k p e Q₀ (u * y * u⁻¹) =
      u * frobTwistGL τ k p e (h * Q₀) y * u⁻¹ := by
    intro y
    rw [map_mul, map_mul, map_inv, hF₀u, hFh]
    group
  have hΔ' : ∀ β ∈ unionSimpleRoots χ Set.univ, β ∈ Δ := fun β hβ => by
    rw [← Finset.mem_coe, ← hΔeq]
    exact hβ
  refine ⟨h, hhT, fun β hβ A => hpin β (hΔ' β hβ) A, hS, hM,
    fun d _ hd => hiter d fun β hβ => hd β (by rw [hΔeq]; exact hβ), hfin, u, huM, ?_⟩
  ext z
  rw [Subgroup.mem_map, mem_fixedPointsIn]
  constructor
  · rintro ⟨y, hy, rfl⟩
    obtain ⟨hyM, hyF⟩ := mem_fixedPointsIn.1 hy
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    exact ⟨mul_mem (mul_mem huM hyM) (inv_mem huM), by rw [hconj, hyF]⟩
  · rintro ⟨hzM, hzF⟩
    refine ⟨u⁻¹ * z * u, mem_fixedPointsIn.2 ⟨mul_mem (mul_mem (inv_mem huM) hzM) huM, ?_⟩, ?_⟩
    · have h1 := hconj (u⁻¹ * z * u)
      rw [show u * (u⁻¹ * z * u) * u⁻¹ = z by group, hzF] at h1
      calc frobTwistGL τ k p e (h * Q₀) (u⁻¹ * z * u) =
          u⁻¹ * (u * frobTwistGL τ k p e (h * Q₀) (u⁻¹ * z * u) * u⁻¹) * u := by group
        _ = u⁻¹ * z * u := by rw [← h1]
    · simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      group

end Main

end CFSG.LieType.AlgebraicGroups
