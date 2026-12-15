/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Classical2/TwistedE6Phi3Centralizer.lean`.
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
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedD4TorusWords
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.LangRootRankOneTorus
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.ToralCentralizerBruhat
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FaithfulTriangular
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.BruhatExtras
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.Minuscule.Unipotent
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
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenCalculus
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenWeyl
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.LinearMonomial
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Classical2.TwistedE6Phi3Torus
public import CFSG.RankThree.E6.CoxeterSquareEisensteinLines
public import CFSG.RankThree.E6.LargePrimeStabilizers
public import CFSG.RankThree.E6.RootLatticeTools
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section1.Reconstruction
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
open scoped Matrix

section General

variable {τ : Tag} {K : Type} [Field K]

theorem mem_torusGroup_of_mapsRootLines_one {g : ModGL τ K} (hg : g ∈ monomialSubgroup τ K)
    (h1 : MapsRootLines g 1) : g ∈ torusGroup τ K := by
  obtain ⟨-, ⟨ρ, -, hρ, -, -, hker⟩, -⟩ := Weyl_normalizer_quotient τ K
  have hρ1 : ρ ⟨g, hg⟩ = 1 := MapsRootLines.unique (R := K) (hρ ⟨g, hg⟩) h1
  have hker1 : (⟨g, hg⟩ : monomialSubgroup τ K) ∈ ρ.ker := hρ1
  rw [hker] at hker1
  exact hker1

theorem canonicalRep_rootReflection_mem {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) :
    canonicalRep (coxeterSystem τ) K (rootReflection α) ∈
      torusGroup τ K ⊔ (rootSubgroup τ K α ⊔ rootSubgroup τ K (-α)) := by
  obtain ⟨hL, -, hN, -⟩ := exceptional_Lang_root_rank_one_torus_transport τ K hα
  obtain ⟨hnN, hρn⟩ := hN 1
  have hnL : rootWeylSL2 τ K α 1 ∈ rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) := by
    rw [← hL]
    exact ⟨_, rfl⟩
  have hmaps : MapsRootLines (rootWeylSL2 τ K α 1) (rootReflection α) := by
    rw [← hρn]
    exact mapsRootLines_weylQuotientHom (R := K) ⟨rootWeylSL2 τ K α 1, hnN⟩
  have hcN : canonicalRep (coxeterSystem τ) K (rootReflection α) ∈ monomialSubgroup τ K :=
    Subgroup.mem_sup_right (canonicalRep_mem_closure (coxeterSystem τ) K _)
  have hh : canonicalRep (coxeterSystem τ) K (rootReflection α) * (rootWeylSL2 τ K α 1)⁻¹ ∈
      torusGroup τ K := by
    refine mem_torusGroup_of_mapsRootLines_one (mul_mem hcN (inv_mem hnN)) ?_
    have h := (mapsRootLines_canonicalRep (R := K) (rootReflection α)).mul hmaps.inv
    rwa [mul_inv_cancel] at h
  have e : canonicalRep (coxeterSystem τ) K (rootReflection α) =
      (canonicalRep (coxeterSystem τ) K (rootReflection α) * (rootWeylSL2 τ K α 1)⁻¹) *
        rootWeylSL2 τ K α 1 := by group
  rw [e]
  exact mul_mem (Subgroup.mem_sup_left hh) (Subgroup.mem_sup_right hnL)

theorem canonicalRep_mem_of_mem_closure {S : Set (Fin τ.rank → ℤ)}
    (hS : ∀ α ∈ S, IsRoot τ α ∧ -α ∈ S) {w : WeylGroup τ}
    (hw : w ∈ Subgroup.closure {s | ∃ α ∈ S, s = rootReflection α}) :
    canonicalRep (coxeterSystem τ) K w ∈ torusGroup τ K ⊔ rootSpan τ K S := by
  induction hw using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨α, hα, rfl⟩ := hx
    have hle : rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) ≤ rootSpan τ K S :=
      sup_le (le_iSup₂_of_le (f := fun β (_ : β ∈ S) => rootSubgroup τ K β) α hα le_rfl)
        (le_iSup₂_of_le (f := fun β (_ : β ∈ S) => rootSubgroup τ K β) (-α) (hS α hα).2 le_rfl)
    exact sup_le_sup_left hle (torusGroup τ K) (canonicalRep_rootReflection_mem (hS α hα).1)
  | one =>
    rw [canonicalRep_one]
    exact one_mem _
  | mul x y _ _ hx hy =>
    obtain ⟨k, hk, hxy⟩ := canonicalRep_mul_mem (R := K) x y
    have e : canonicalRep (coxeterSystem τ) K (x * y) =
        k⁻¹ * (canonicalRep (coxeterSystem τ) K x * canonicalRep (coxeterSystem τ) K y) := by
      rw [hxy, inv_mul_cancel_left]
    rw [e]
    exact mul_mem (Subgroup.mem_sup_left (inv_mem hk)) (mul_mem hx hy)
  | inv x _ hx =>
    obtain ⟨k, hk, hxy⟩ := canonicalRep_mul_mem (R := K) x x⁻¹
    rw [mul_inv_cancel, canonicalRep_one, mul_one] at hxy
    have e : canonicalRep (coxeterSystem τ) K x⁻¹ = (canonicalRep (coxeterSystem τ) K x)⁻¹ * k := by
      rw [← hxy, inv_mul_cancel_left]
    rw [e]
    exact mul_mem (inv_mem hx) (Subgroup.mem_sup_left hk)

theorem toralCentralizer_eq_sup (a : Fin τ.rank → Kˣ)
    (hW : ∀ w ∈ rootCharStabilizer a,
      w ∈ Subgroup.closure {s | ∃ α ∈ rootCharKernel a, s = rootReflection α}) :
    toralCentralizer τ K a = torusGroup τ K ⊔ rootSpan τ K (rootCharKernel a) := by
  have hS : ∀ α ∈ rootCharKernel a, IsRoot τ α ∧ -α ∈ rootCharKernel a := fun α hα =>
    ⟨hα.1, CFSG.LieType.Chevalley.IsRoot.neg hα.1, by rw [rootChar_neg', hα.2, inv_one]⟩
  have hcl : Subgroup.closure ((fun w => canonicalRep (coxeterSystem τ) K w) ''
      rootCharStabilizer a) ≤ torusGroup τ K ⊔ rootSpan τ K (rootCharKernel a) := by
    rw [Subgroup.closure_le]
    rintro _ ⟨w, hw, rfl⟩
    exact canonicalRep_mem_of_mem_closure hS (hW w hw)
  rw [(Chevalley_toral_centralizer_Bruhat_factors τ K a).2.2.2, sup_eq_left.2 hcl]

end General

section Characters

variable {Ω : Type} [Field Ω]

theorem rootChar_zetaPow_eq_one_iff {p : ℕ} [NeZero p] {ζ : Ωˣ} (hζ : IsPrimitiveRoot ζ p)
    (z : Fin Tag.E6.rank → ZMod p) (v : Fin Tag.E6.rank → ℤ) :
    rootChar (fun i => ζ ^ (z i).val) v = 1 ↔ charVal z v = 0 := by
  have h : rootChar (fun i => ζ ^ (z i).val) v = ζ ^ (∑ i, v i * ((z i).val : ℤ)) := by
    rw [rootChar, zpow_finsetSum]
    refine Finset.prod_congr rfl fun i _ => ?_
    rw [← zpow_natCast, ← zpow_mul, mul_comm]
  rw [h, hζ.zpow_eq_one_iff_dvd, ← ZMod.intCast_zmod_eq_zero_iff_dvd, charVal]
  push_cast
  simp only [ZMod.natCast_zmod_val]

theorem rootCharKernel_zetaPow {p : ℕ} [NeZero p] {ζ : Ωˣ} (hζ : IsPrimitiveRoot ζ p)
    (z : Fin Tag.E6.rank → ZMod p) :
    rootCharKernel (fun i => ζ ^ (z i).val) = rootKernel z := by
  ext α
  exact and_congr_right fun _ => rootChar_zetaPow_eq_one_iff hζ z α

theorem mem_rootCharStabilizer_zetaPow {p : ℕ} [NeZero p] {ζ : Ωˣ} (hζ : IsPrimitiveRoot ζ p)
    (z : Fin Tag.E6.rank → ZMod p) (w : WeylGroup Tag.E6) :
    w ∈ rootCharStabilizer (fun i => ζ ^ (z i).val) ↔ w ∈ dualWeylStabilizer z := by
  refine forall_congr' fun v => ?_
  rw [← mul_inv_eq_one, ← rootChar_sub, rootChar_zetaPow_eq_one_iff hζ, charVal_sub,
    sub_eq_zero]

theorem toralCentralizer_zetaPow_eq {p : ℕ} [Fact p.Prime] (hp5 : 5 < p) {ζ : Ωˣ}
    (hζ : IsPrimitiveRoot ζ p) (z : Fin Tag.E6.rank → ZMod p) :
    toralCentralizer Tag.E6 Ω (fun i => ζ ^ (z i).val) =
      torusGroup Tag.E6 Ω ⊔ rootSpan Tag.E6 Ω (rootKernel z) := by
  rw [toralCentralizer_eq_sup, rootCharKernel_zetaPow hζ]
  intro w hw
  rw [rootCharKernel_zetaPow hζ, ← dualWeylStabilizer_eq_closure hp5 z]
  exact (mem_rootCharStabilizer_zetaPow hζ z w).1 hw

end Characters

section Torsion

variable {Ω : Type} [Field Ω] {Fr : Ω →+* Ω}

theorem exists_eq_rootDiagUnit_eisenstein [IsAlgClosed Ω] {q p : ℕ} (hFr : ∀ c, Fr c = c ^ q)
    {ζ : Ωˣ} (hζ : IsPrimitiveRoot ζ p) [NeZero p] {x : ModGL Tag.E6 Ω}
    (hx : x ∈ phi3TorusTorsion Ω Fr p) (hr : (-(q : ZMod p)) ^ 2 - -(q : ZMod p) + 1 = 0) :
    ∃ a b : ZMod p,
      x = rootDiagUnit Tag.E6 (fun i => ζ ^ (eisensteinColumn (-(q : ZMod p)) a b i).val) := by
  obtain ⟨b, hb⟩ := exists_rootDiagUnit_eq_of_mem_torusGroup hx.1.1
  have hbker : b ∈ (monomialHom (G := Ωˣ) (phi3Matrix q)ᵀ).ker :=
    (phi3Theta_rootDiagUnit_eq_iff hFr b).mp (by rw [← hb]; exact hx.1.2.2)
  have hbp : ∀ i, b i ^ p = 1 := by
    have h1 : rootDiagUnit Tag.E6 (b ^ p) = rootDiagUnit Tag.E6 1 := by
      rw [rootDiagUnit_one]
      change rootDiagUnitHom Tag.E6 Ω (b ^ p) = 1
      rw [map_pow]
      change rootDiagUnit Tag.E6 b ^ p = 1
      rw [← hb]
      exact hx.2
    intro i
    exact congrFun (rootDiagUnit_injective h1) i
  have hmem : ∀ i, ∃ m : ℤ, ζ ^ m = b i := fun i => by
    have : b i ∈ rootsOfUnity p Ω := (mem_rootsOfUnity p (b i)).mpr (hbp i)
    rw [← hζ.zpowers_eq] at this
    obtain ⟨m, hm⟩ := this
    exact ⟨m, hm⟩
  choose m hm using hmem
  set z : Fin Tag.E6.rank → ZMod p := fun i => (m i : ZMod p) with hz
  have hzb : (fun i => ζ ^ (z i).val) = b := by
    funext i
    have h1 := zpow_mod_orderOf ζ (m i)
    rw [← hζ.eq_orderOf] at h1
    rw [← hm i, ← zpow_natCast, hz, ZMod.val_intCast, h1]
  have hzc : (dualMatrix (ZMod p) e6CoxeterSq) *ᵥ z = (-(q : ZMod p)) • z := by
    rw [← phi3Matrix_transpose_mulVec_eq_zero_iff q z, ← zetaPow_mem_ker_monomialHom_iff hζ, hzb]
    exact hbker
  refine ⟨z (e6Index 4), z (e6Index 5), ?_⟩
  rw [← eq_eisensteinColumn_of_dualMatrix_mulVec hr hzc, hzb, hb]

theorem rootKernel_eisenstein_trichotomy {p : ℕ} [Fact p.Prime] (hp3 : 3 < p) {r : ZMod p}
    (hr : r ^ 2 - r + 1 = 0) {a b : ZMod p} (hab : (a, b) ≠ 0) :
    rootKernel (eisensteinColumn r a b) = ∅ ∨
      (∃ w : WeylGroup Tag.E6,
        (w • ·) '' rootKernel (eisensteinColumn r a b) = parabolicRoots Tag.E6 support13) ∨
      ∃ w : WeylGroup Tag.E6,
        (w • ·) '' rootKernel (eisensteinColumn r a b) = parabolicRoots Tag.E6 supportA2A2 := by
  obtain ⟨-, -, -, -, h⟩ := E6_Coxeter_square_eight_Eisenstein_root_kernel_lines
  obtain ⟨-, -, -, hne, -, hA2A2, hA2⟩ := h p hp3 r hr
  by_cases h0 : (rootKernel (eisensteinColumn r a b)).Nonempty
  · obtain ⟨k, hk⟩ := (hne a b hab).1 h0
    by_cases hk4 : k.val < 4
    · obtain ⟨w, hw, -⟩ := hA2A2 k hk4
      exact Or.inr (Or.inr ⟨w, (hw a b hab hk).1⟩)
    · obtain ⟨w, hw, -⟩ := hA2 k (by omega)
      exact Or.inr (Or.inl ⟨w, (hw a b hab hk).1⟩)
  · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 h0)

end Torsion

section RootKernel

variable {Ω : Type} [Field Ω]

@[expose] def torusRootKernel (x : ModGL Tag.E6 Ω) : Set (Fin Tag.E6.rank → ℤ) :=
  {α | IsRoot Tag.E6 α ∧ ∃ b, x = rootDiagUnit Tag.E6 b ∧ rootChar b α = 1}

theorem torusRootKernel_rootDiagUnit (b : Fin Tag.E6.rank → Ωˣ) :
    torusRootKernel (rootDiagUnit Tag.E6 b) = rootCharKernel b := by
  ext α
  refine and_congr_right fun _ => ⟨?_, fun h => ⟨b, rfl, h⟩⟩
  rintro ⟨b', hb', h⟩
  rwa [rootDiagUnit_injective hb'.symm] at h

theorem exists_eq_rootDiagUnit_zetaPow {p : ℕ} [NeZero p] {ζ : Ωˣ} (hζ : IsPrimitiveRoot ζ p)
    {x : ModGL Tag.E6 Ω} (hx : x ∈ torusGroup Tag.E6 Ω) (hxp : x ^ p = 1) :
    ∃ z : Fin Tag.E6.rank → ZMod p, x = rootDiagUnit Tag.E6 (fun i => ζ ^ (z i).val) := by
  obtain ⟨b, hb⟩ := exists_rootDiagUnit_eq_of_mem_torusGroup hx
  have hbp : ∀ i, b i ^ p = 1 := by
    have h1 : rootDiagUnit Tag.E6 (b ^ p) = rootDiagUnit Tag.E6 1 := by
      rw [rootDiagUnit_one]
      change rootDiagUnitHom Tag.E6 Ω (b ^ p) = 1
      rw [map_pow]
      change rootDiagUnit Tag.E6 b ^ p = 1
      rw [← hb]
      exact hxp
    intro i
    exact congrFun (rootDiagUnit_injective h1) i
  have hmem : ∀ i, ∃ m : ℤ, ζ ^ m = b i := fun i => by
    have : b i ∈ rootsOfUnity p Ω := (mem_rootsOfUnity p (b i)).mpr (hbp i)
    rw [← hζ.zpowers_eq] at this
    obtain ⟨m, hm⟩ := this
    exact ⟨m, hm⟩
  choose m hm using hmem
  refine ⟨fun i => (m i : ZMod p), ?_⟩
  rw [hb]
  congr 1
  funext i
  have h1 := zpow_mod_orderOf ζ (m i)
  rw [← hζ.eq_orderOf] at h1
  rw [← hm i, ← zpow_natCast, ZMod.val_intCast, h1]

theorem centralizer_eq_sup_of_pow_eq_one [IsAlgClosed Ω] {p : ℕ} [Fact p.Prime] (hp5 : 5 < p)
    (hpΩ : (p : Ω) ≠ 0) {x : ModGL Tag.E6 Ω} (hx : x ∈ torusGroup Tag.E6 Ω) (hxp : x ^ p = 1) :
    adjointGroup Tag.E6 Ω ⊓ Subgroup.centralizer {x} =
      torusGroup Tag.E6 Ω ⊔ rootSpan Tag.E6 Ω (torusRootKernel x) := by
  have : NeZero (p : Ω) := ⟨hpΩ⟩
  have := IsSepClosed.hasEnoughRootsOfUnity Ω p
  obtain ⟨ζ₀, hζ₀⟩ := HasEnoughRootsOfUnity.exists_isPrimitiveRoot Ω p
  have hp0 : p ≠ 0 := (Fact.out : p.Prime).ne_zero
  set ζ : Ωˣ := (hζ₀.isUnit hp0).unit with hζdef
  have hζ : IsPrimitiveRoot ζ p := IsPrimitiveRoot.coe_units_iff.mp (by
    rw [hζdef, IsUnit.unit_spec]
    exact hζ₀)
  obtain ⟨z, rfl⟩ := exists_eq_rootDiagUnit_zetaPow hζ hx hxp
  rw [torusRootKernel_rootDiagUnit, rootCharKernel_zetaPow hζ, ← toralCentralizer_zetaPow_eq hp5 hζ]
  rfl

end RootKernel

end CFSG.RankThree.Classical2
