/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/AlgebraicGroups/ToralCentralizerIdentity.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupClosed
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupGL
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupIdeal
public import CFSG.LieType.AlgebraicGroups.ConvolutionPoints
public import CFSG.LieType.AlgebraicGroups.ExactAffineRealization
public import CFSG.LieType.AlgebraicGroups.ExactAffineRealizationGroups
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.InnerTwistDifferential
public import CFSG.LieType.AlgebraicGroups.ReducedGroupSmooth
public import CFSG.LieType.AlgebraicGroups.RootWordBruhatCover
public import CFSG.LieType.AlgebraicGroups.RootWordRegular
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.ToralCentralizerComponent
public import CFSG.LieType.AlgebraicGroups.ToralRootCover
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.AlgebraicGroups.ZariskiPoints
public import CFSG.LieType.Chevalley.BruhatDecomposition
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentLength
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.RootPairCommonField
public import CFSG.LieType.Chevalley.SignCharacterMasks
public import CFSG.LieType.Chevalley.SignKernelPositiveRepresentatives
public import CFSG.LieType.Chevalley.SignKernelSimpleWeyl
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.SignStabilizerQuotients
public import CFSG.LieType.Chevalley.ToralCentralizerBruhat
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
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
public import Mathlib.Algebra.CharP.CharAndCard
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
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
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
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.AlgebraicGroups

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LocalAnalysis.ComponentInitial
  CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley WithConv Topology

open scoped CFSG.ConvolutionPoints

theorem exists_toralCoverData
    {τ : Tag} {M : Type*} [CommGroup M]
    (χ : Multiplicative (Fin τ.rank → ℤ) →* M) :
    ∃ (nI : ℕ) (κ : Fin nI → KernelComponent χ) (m : Fin nI → ℕ)
      (α : (l : Fin nI) → Fin (m l) → Fin τ.rank → ℤ) (v : (Fin τ.rank → ℤ) → WeylGroup τ)
      (j : (Fin τ.rank → ℤ) → Fin τ.rank)
      (ω : KernelComponent χ → WeylGroup τ → List (Fin τ.rank → ℤ)),
      Function.Bijective κ ∧ (∀ l, Function.Injective (α l)) ∧
      (∀ l, Set.range (α l) = posRoots (componentRoots χ (κ l))) ∧
      (∀ i, ∀ β ∈ simpleRoots (componentRoots χ i),
        v β • (Pi.single (j β) 1 : Fin τ.rank → ℤ) = β) ∧
      ∀ i, ∀ w ∈ componentWeylGroup (componentRoots χ i),
        IsComponentWord (componentRoots χ i) (ω i w) ∧ reflectionWordProd (ω i w) = w := by
  classical
  have hk : kernelRoots χ ⊆ {v : Fin τ.rank → ℤ | IsRoot τ v} :=
    fun α h => h.1
  have : Finite (kernelRoots χ) := (finite_setOf_isRoot τ).subset hk
  obtain ⟨nI, ⟨e⟩⟩ := Finite.exists_equiv_fin (KernelComponent χ)
  have hfin : ∀ i : KernelComponent χ, Finite (posRoots (componentRoots χ i)) := fun i =>
    ((finite_setOf_isRoot τ).subset fun β hβ => by
      obtain ⟨⟨hβk, -⟩, -⟩ := hβ
      exact hβk.1).to_subtype
  have hvj : ∀ β : Fin τ.rank → ℤ, ∃ (w : WeylGroup τ) (i : Fin τ.rank),
      IsRoot τ β → w • (Pi.single i 1 : Fin τ.rank → ℤ) = β := fun β => by
    by_cases hβ : IsRoot τ β
    · obtain ⟨w, i, h⟩ := isRoot_iff_exists_smul_single.1 hβ
      exact ⟨w, i, fun _ => h⟩
    · exact ⟨1, ⟨0, τ.rank_pos⟩, fun h => absurd h hβ⟩
  choose v j hvj using hvj
  have hω : ∀ (i : KernelComponent χ) (w : WeylGroup τ), ∃ l : List (Fin τ.rank → ℤ),
      w ∈ componentWeylGroup (componentRoots χ i) →
        IsComponentWord (componentRoots χ i) l ∧ reflectionWordProd l = w := fun i w => by
    by_cases hw : w ∈ componentWeylGroup (componentRoots χ i)
    · obtain ⟨l, hl, e⟩ := mem_componentWeylGroup_iff.1 hw
      exact ⟨l, fun _ => ⟨hl, e⟩⟩
    · exact ⟨[], fun h => absurd h hw⟩
  choose ω hω using hω
  refine ⟨nI, e.symm, fun l => Nat.card (posRoots (componentRoots χ (e.symm l))),
    fun l p => ((Finite.equivFin (posRoots (componentRoots χ (e.symm l)))).symm p :
      Fin τ.rank → ℤ), v, j, ω, e.symm.bijective,
    fun l => Subtype.val_injective.comp (Equiv.injective _), fun l => ?_,
    fun i β hβ => hvj β (simpleRoots_isRoot hβ), hω⟩
  ext β
  constructor
  · rintro ⟨p, rfl⟩
    exact ((Finite.equivFin _).symm p).2
  · intro hβ
    exact ⟨Finite.equivFin _ ⟨β, hβ⟩,
      congrArg Subtype.val ((Finite.equivFin _).symm_apply_apply _)⟩

variable {τ : Tag} {k : Type} [Field k]

variable (τ k) in
abbrev toralCentralizerPointSubgroup
    (a : Fin τ.rank → kˣ) :
    Subgroup (WithConv (GLCoord k (Label τ) →ₐ[k] k)) :=
  (toralCentralizer τ k a).map (modGLPoint τ k).toMonoidHom

variable (τ k) in
abbrev toralRootPointSubgroup
    (a : Fin τ.rank → kˣ) :
    Subgroup (WithConv (GLCoord k (Label τ) →ₐ[k] k)) :=
  (toralRootGroup τ k a).map (modGLPoint τ k).toMonoidHom

theorem transportPoints_toralCentralizer
    (a : Fin τ.rank → kˣ) :
    transportPoints (modGLPoint τ k) (toralCentralizer τ k a) =
      groupPoints τ k ∩ {y | y.comp (innerCo (modGLPoint τ k (rootDiagUnit τ a))) = y} := by
  ext y
  rw [Set.mem_inter_iff, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨g, hg, rfl⟩
    obtain ⟨hgG, hgc⟩ := mem_toralCentralizer.1 hg
    refine ⟨by rwa [groupPoints, Set.mem_ofPred_eq, toConv_ofConv, MulEquiv.symm_apply_apply], ?_⟩
    have h := point_comp_innerCo (modGLPoint τ k g) (modGLPoint τ k (rootDiagUnit τ a))
    rw [← map_inv, ← map_mul, ← map_mul, hgc] at h
    exact congrArg ofConv h
  · rintro ⟨hG, hc⟩
    refine ⟨(modGLPoint τ k).symm (toConv y), mem_toralCentralizer.2 ⟨hG, ?_⟩, ?_⟩
    · have h := point_comp_innerCo (toConv y) (modGLPoint τ k (rootDiagUnit τ a))
      rw [ofConv_toConv, hc] at h
      apply (modGLPoint τ k).injective
      rw [map_mul, map_mul, map_inv, MulEquiv.apply_symm_apply]
      exact h.symm
    · simp only [MulEquiv.apply_symm_apply, ofConv_toConv]

theorem isPointClosed_toralCentralizer
    [IsAlgClosed k] (a : Fin τ.rank → kˣ) :
    IsPointClosed k (subgroupPoints (toralCentralizerPointSubgroup τ k a)) := by
  rw [subgroupPoints_map, transportPoints_toralCentralizer]
  exact (exceptional_Lang_exact_affine_group_realization k τ).1.1.inter
    (isPointClosed_setOf_comp_eq _)

theorem kernelReflectionGroup_eq_kernelWeylGroup_rootCharHom
    (a : Fin τ.rank → kˣ) :
    kernelReflectionGroup a = kernelWeylGroup (rootCharHom a) :=
  rfl

theorem mem_kernelReflectionGroup_of_canonicalRep_mem
    [IsAlgClosed k] (hk : ringChar k ≠ 2)
    {a : Fin τ.rank → kˣ} (ha : ∀ i, a i = 1 ∨ a i = -1) {w : WeylGroup τ}
    (hw : canonicalRep (coxeterSystem τ) k w ∈ toralRootGroup τ k a) :
    w ∈ kernelReflectionGroup a := by
  obtain ⟨nI, κ, m, α, v, j, ω, hκ, hα, hαr, hvj, hω⟩ := exists_toralCoverData (rootCharHom a)
  obtain ⟨-, -, -, -, -, -, -, -, hidx, -, -⟩ :=
    exceptional_toral_root_subgroup_regular_cover τ k hk a ha κ hκ α hα hαr v j hvj ω hω
  obtain ⟨u, hu, hnu⟩ := hidx _ hw
  have huw : u = w := by
    by_contra hne
    exact Set.disjoint_left.1 (disjoint_bruhatCell hne) hnu (canonicalRep_mem_bruhatCell w)
  rw [kernelReflectionGroup_eq_kernelWeylGroup_rootCharHom, kernelWeylGroup_eq_closure, ← huw]
  exact hu

theorem nonempty_quotient_subgroupOf_mulEquiv {G : Type*} [Group G] {H H' N N' : Subgroup G}
    [(N.subgroupOf H).Normal] [(N'.subgroupOf H').Normal] (hH : H = H') (hN : N = N') :
    Nonempty (H ⧸ N.subgroupOf H ≃* H' ⧸ N'.subgroupOf H') := by
  subst hH hN
  exact ⟨MulEquiv.refl _⟩

theorem nonempty_weylQuotient_mulEquiv_charQuotient
    (hk : ringChar k ≠ 2) {a : Fin τ.rank → kˣ}
    (ha : ∀ i, a i = 1 ∨ a i = -1) :
    Nonempty (rootCharStabilizerSubgroup a ⧸
        (kernelReflectionGroup a).subgroupOf (rootCharStabilizerSubgroup a) ≃*
      CharQuotient (maskChar (signTupleBits a))) :=
  have := (sign_character_Weyl_stabilizer_quotients τ (maskChar (signTupleBits a))).2.1
  nonempty_quotient_subgroupOf_mulEquiv
    (Subgroup.ext fun _ => mem_rootCharStabilizer_iff hk ha)
    (kernelReflectionGroup_eq_kernelWeylGroup hk ha)

variable (τ k) in
theorem exceptional_toral_centralizer_identity_component
    [IsAlgClosed k] (hk : ringChar k ≠ 2)
    (a : Fin τ.rank → kˣ) (ha : ∀ i, a i = 1 ∨ a i = -1) :
    (IsPointClosed k (subgroupPoints (toralCentralizerPointSubgroup τ k a)) ∧
      subgroupIdeal (adjointPointSubgroup τ k) ≤
        subgroupIdeal (toralCentralizerPointSubgroup τ k a) ∧
      pointsZero k (subgroupIdeal (toralCentralizerPointSubgroup τ k a)) =
        subgroupPoints (toralCentralizerPointSubgroup τ k a) ∧
      (subgroupIdeal (toralCentralizerPointSubgroup τ k a)).IsHopfIdeal k ∧
      (subgroupIdeal (toralCentralizerPointSubgroup τ k a)).IsRadical ∧
      IsReduced (GLCoord k (Label τ) ⧸ subgroupIdeal (toralCentralizerPointSubgroup τ k a)) ∧
      (∀ J : Ideal (GLCoord k (Label τ)), J.IsRadical →
        pointsZero k J = subgroupPoints (toralCentralizerPointSubgroup τ k a) →
          J = subgroupIdeal (toralCentralizerPointSubgroup τ k a)) ∧
      (∃ e : WithConv ((GLCoord k (Label τ) ⧸
          subgroupIdeal (toralCentralizerPointSubgroup τ k a)) →ₐ[k] k) ≃*
            toralCentralizer τ k a, ∀ φ,
        ((e φ : toralCentralizer τ k a) : ModGL τ k) =
          (modGLPoint τ k).symm (toConv (φ.ofConv.comp (Ideal.Quotient.mkₐ k _)))) ∧
      Algebra.Smooth k
        (GLCoord k (Label τ) ⧸ subgroupIdeal (toralCentralizerPointSubgroup τ k a))) ∧
    (IsConnectedAlgebraicSubgroup k (toralRootPointSubgroup τ k a) ∧
      connectedComponentIn (PrimeSpectrum.zeroLocus
          (subgroupIdeal (toralCentralizerPointSubgroup τ k a) : Set (GLCoord k (Label τ))))
          (pointSpec (1 : WithConv (GLCoord k (Label τ) →ₐ[k] k)).ofConv) =
        PrimeSpectrum.zeroLocus
          (subgroupIdeal (toralRootPointSubgroup τ k a) : Set (GLCoord k (Label τ))) ∧
      Algebra.Smooth k (GLCoord k (Label τ) ⧸ subgroupIdeal (toralRootPointSubgroup τ k a)) ∧
      IrreducibleSpace
        (PrimeSpectrum (GLCoord k (Label τ) ⧸ subgroupIdeal (toralRootPointSubgroup τ k a))) ∧
      ∃ e : WithConv ((GLCoord k (Label τ) ⧸ subgroupIdeal (toralRootPointSubgroup τ k a)) →ₐ[k]
          k) ≃* toralRootGroup τ k a, ∀ φ,
        ((e φ : toralRootGroup τ k a) : ModGL τ k) =
          (modGLPoint τ k).symm (toConv (φ.ofConv.comp (Ideal.Quotient.mkₐ k _)))) ∧
    (toralRootGroup τ k a ≤ toralCentralizer τ k a ∧
      ((toralRootGroup τ k a).subgroupOf (toralCentralizer τ k a)).Normal ∧
      kernelReflectionGroup a ≤ rootCharStabilizerSubgroup a ∧
      ((kernelReflectionGroup a).subgroupOf (rootCharStabilizerSubgroup a)).Normal ∧
      ∃ e : rootCharStabilizerSubgroup a ⧸
          (kernelReflectionGroup a).subgroupOf (rootCharStabilizerSubgroup a) ≃*
            toralCentralizer τ k a ⧸ (toralRootGroup τ k a).subgroupOf (toralCentralizer τ k a),
        ∀ w : rootCharStabilizerSubgroup a, e (QuotientGroup.mk w) =
          QuotientGroup.mk ⟨canonicalRep (coxeterSystem τ) k w,
            canonicalRep_mem_toralCentralizer w.2⟩) ∧
    Finite (toralCentralizer τ k a ⧸ (toralRootGroup τ k a).subgroupOf (toralCentralizer τ k a)) ∧
    ((τ = .G2 ∨ τ = .F4 ∨ τ = .E6 ∨ τ = .E8) → toralRootGroup τ k a = toralCentralizer τ k a) ∧
    (τ = .E7 → Nat.card (toralCentralizer τ k a ⧸
      (toralRootGroup τ k a).subgroupOf (toralCentralizer τ k a)) ∣ 2) ∧
    (τ = .D4 → Nat.card (toralCentralizer τ k a ⧸
        (toralRootGroup τ k a).subgroupOf (toralCentralizer τ k a)) ∣ 4 ∧
      CFSG.IsElementaryAbelian 2 (toralCentralizer τ k a ⧸
        (toralRootGroup τ k a).subgroupOf (toralCentralizer τ k a))) := by
  classical
  set Zp := toralCentralizerPointSubgroup τ k a with hZp
  set Mp := toralRootPointSubgroup τ k a with hMp
  have hZcl : IsPointClosed k (subgroupPoints Zp) := isPointClosed_toralCentralizer a
  have hZ : pointsZero k (subgroupIdeal Zp) = subgroupPoints Zp :=
    pointsZero_pointsIdeal_of_isPointClosed hZcl
  have hZrad : (subgroupIdeal Zp).IsRadical := isRadical_pointsIdeal _
  have hZred : IsReduced (GLCoord k (Label τ) ⧸ subgroupIdeal Zp) :=
    (Ideal.isRadical_iff_quotient_reduced _).1 hZrad
  have hZG : Zp ≤ adjointPointSubgroup τ k := Subgroup.map_mono inf_le_left
  have hGZ : subgroupIdeal (adjointPointSubgroup τ k) ≤ subgroupIdeal Zp := fun f hf =>
    mem_pointsIdeal.2 fun y hy => mem_pointsIdeal.1 hf y (hZG hy)
  obtain ⟨nI, κ, m, α, v, j, ω, hκ, hα, hαr, hvj, hω⟩ := exists_toralCoverData (rootCharHom a)
  obtain ⟨-, -, -, -, -, -, -, -, -, hirr, hcons⟩ :=
    exceptional_toral_root_subgroup_regular_cover τ k hk a ha κ hκ α hα hαr v j hvj ω hω
  obtain ⟨-, hM, hMe⟩ := isConnectedAlgebraicSubgroup_map (modGLPoint τ k)
    (toralRootGroup τ k a) hcons hirr
  obtain ⟨hMsm, -, hMirr⟩ := hM.smooth
  obtain ⟨hMX, hMn, hWS, hWn, φ, hφs, hφ⟩ :=
    Chevalley_toral_centralizer_root_generated_quotient τ k a
  have hφi : Function.Injective φ := by
    refine (injective_iff_map_eq_one φ).2 fun q hq => ?_
    obtain ⟨w, rfl⟩ := QuotientGroup.mk_surjective q
    rw [hφ, QuotientGroup.eq_one_iff, Subgroup.mem_subgroupOf] at hq
    rw [QuotientGroup.eq_one_iff, Subgroup.mem_subgroupOf]
    exact mem_kernelReflectionGroup_of_canonicalRep_mem hk ha hq
  set e := MulEquiv.ofBijective φ ⟨hφi, hφs⟩ with he
  have hfinQ : Finite (toralCentralizer τ k a ⧸
      (toralRootGroup τ k a).subgroupOf (toralCentralizer τ k a)) := Finite.of_surjective φ hφs
  have hMZ : Mp ≤ Zp := Subgroup.map_mono hMX
  have hdiff : IsPointClosed k (subgroupPoints Zp \ subgroupPoints Mp) := by
    refine isPointClosed_subgroupPoints_diff hMZ hM.isPointClosed (Set.finite_range fun
      q : toralCentralizer τ k a ⧸ (toralRootGroup τ k a).subgroupOf (toralCentralizer τ k a) =>
        modGLPoint τ k (q.out : ModGL τ k)) ?_ ?_
    · rintro _ ⟨q, rfl⟩
      exact ⟨q.out, q.out.2, rfl⟩
    · rintro _ ⟨g, hg, rfl⟩
      refine ⟨_, ⟨QuotientGroup.mk ⟨g, hg⟩, rfl⟩, ?_⟩
      have h1 := QuotientGroup.out_eq' (QuotientGroup.mk ⟨g, hg⟩ : toralCentralizer τ k a ⧸
        (toralRootGroup τ k a).subgroupOf (toralCentralizer τ k a))
      rw [QuotientGroup.eq, Subgroup.mem_subgroupOf] at h1
      refine ⟨_, h1, ?_⟩
      simp only [MulEquiv.toMonoidHom_eq_coe, MonoidHom.coe_ofClass, Subgroup.coe_mul,
        Subgroup.coe_inv, map_mul, map_inv]
  refine ⟨⟨hZcl, hGZ, hZ, inferInstance, hZrad, hZred,
    fun J hJ hJZ => eq_subgroupIdeal_of_pointsZero_eq Zp hJ hJZ,
    ⟨(subgroupQuotientPointsEquiv Zp hZ).trans
      ((modGLPoint τ k).subgroupMap (toralCentralizer τ k a)).symm, fun _ => rfl⟩,
    (smooth_of_hopfAlgebra_of_isReduced k _).1⟩,
    ⟨hM, connectedComponentIn_zeroLocus_eq hMZ hM hdiff, hMsm, hMirr, hMe⟩,
    ⟨hMX, hMn, hWS, hWn, e, fun w => hφ w⟩, hfinQ, ?_, ?_, ?_⟩
  ·
    intro hτ
    have hW := (sign_character_Weyl_stabilizer_quotients τ (maskChar (signTupleBits a))).2.2.1 hτ
    refine le_antisymm hMX fun g hg => ?_
    obtain ⟨q, hq⟩ := hφs (QuotientGroup.mk ⟨g, hg⟩)
    obtain ⟨w, rfl⟩ := QuotientGroup.mk_surjective q
    have hw : (w : WeylGroup τ) ∈ kernelReflectionGroup a := by
      rw [kernelReflectionGroup_eq_kernelWeylGroup hk ha, ← hW]
      exact (mem_rootCharStabilizer_iff hk ha).1 w.2
    have h1 : (QuotientGroup.mk w : rootCharStabilizerSubgroup a ⧸
        (kernelReflectionGroup a).subgroupOf (rootCharStabilizerSubgroup a)) = 1 := by
      rw [QuotientGroup.eq_one_iff, Subgroup.mem_subgroupOf]
      exact hw
    rw [h1, map_one, eq_comm, QuotientGroup.eq_one_iff, Subgroup.mem_subgroupOf] at hq
    exact hq
  · intro hτ
    obtain ⟨e'⟩ := nonempty_weylQuotient_mulEquiv_charQuotient hk ha
    rw [Nat.card_congr (e.symm.trans e').toEquiv]
    exact (sign_character_Weyl_stabilizer_quotients τ _).2.2.2.1 hτ
  · intro hτ
    obtain ⟨e'⟩ := nonempty_weylQuotient_mulEquiv_charQuotient hk ha
    obtain ⟨h4, hEA⟩ := (sign_character_Weyl_stabilizer_quotients τ _).2.2.2.2 hτ
    exact ⟨by rw [Nat.card_congr (e.symm.trans e').toEquiv]; exact h4,
      isElementaryAbelian_of_mulEquiv (e.symm.trans e') hEA⟩

end CFSG.LieType.AlgebraicGroups
