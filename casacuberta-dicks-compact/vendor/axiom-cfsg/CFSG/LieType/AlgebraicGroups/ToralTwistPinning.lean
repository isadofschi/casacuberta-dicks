/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/AlgebraicGroups/ToralTwistPinning.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `FiniteField.X_pow_card_sub_X_ne_zero K` → `Polynomial.X_pow_sub_X_ne_zero (R := K)` (Mathlib rename).

public import CFSG.Assembly.Defs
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
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupClosed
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
public import CFSG.LieType.AlgebraicGroups.RootWordRegular
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.ToralCentralizerIdentity
public import CFSG.LieType.AlgebraicGroups.ToralTwistPinningFrobenius
public import CFSG.LieType.AlgebraicGroups.ToralTwistPinningRoots
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.BorelWeylIntersection
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.E6GraphInvertedRootRotation
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRankOneImage
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.LatticeCharacterInterpolation
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.OrthogonalUnionBruhat
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootDiagonalWeylTransporter
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SignKernelStabilizer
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
public import CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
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

section Character

variable {τ : Tag} {k : Type} [Field k]

@[expose] def signCharTuple (χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ) : Fin τ.rank → kˣ :=
  fun i => intUnitsMap k (χ (Multiplicative.ofAdd (Pi.single i 1)))

theorem rootChar_signCharTuple (χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ)
    (v : Fin τ.rank → ℤ) :
    rootChar (signCharTuple (k := k) χ) v = intUnitsMap k (χ (Multiplicative.ofAdd v)) := by
  have hv : Multiplicative.ofAdd v =
      ∏ i, Multiplicative.ofAdd (v i • (Pi.single i 1 : Fin τ.rank → ℤ)) := by
    rw [← ofAdd_sum]
    congr 1
    conv_lhs => rw [← Finset.univ_sum_single v]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← Pi.single_smul, smul_eq_mul, mul_one]
  rw [hv, map_prod, map_prod, rootChar]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [ofAdd_zsmul, map_zpow, map_zpow, signCharTuple]

theorem signCharTuple_sign (χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ) (i : Fin τ.rank) :
    signCharTuple (k := k) χ i = 1 ∨ signCharTuple (k := k) χ i = -1 := by
  rcases Int.units_eq_one_or (χ (Multiplicative.ofAdd (Pi.single i 1))) with h | h
  · left
    rw [signCharTuple, h, map_one]
  · right
    rw [signCharTuple, h]
    exact Units.ext (by simp [intUnitsMap])

theorem rootCharKernel_signCharTuple
    (hk : ringChar k ≠ 2)
    (χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ) :
    rootCharKernel (signCharTuple (k := k) χ) = kernelRoots χ := by
  ext α
  refine and_congr_right fun _ => ?_
  rw [rootChar_signCharTuple, map_eq_one_iff _ (intUnitsMap_injective hk)]

end Character

section Main

variable (p : ℕ) [Fact p.Prime] {τ : Tag} {k : Type} [Field k] [IsAlgClosed k] [CharP k p]

theorem map_frobTwistGL_rootSpan_kernelRoots
    (e : ℕ)
    {χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ} {Q : ModGL τ k} (hQ : Q ∈ monomialSubgroup τ k)
    (hω : weylQuotientHom τ k ⟨Q, hQ⟩ ∈ charStabilizer χ) :
    (rootSpan τ k (kernelRoots χ)).map (frobTwistGL τ k p e Q) = rootSpan τ k (kernelRoots χ) := by
  rw [map_frobTwistGL_rootSpan p e hQ (S := kernelRoots χ) fun α hα => hα.1]
  congr 1
  apply le_antisymm
  · rintro _ ⟨α, hα, rfl⟩
    exact smul_mem_kernelRoots hω hα
  · intro α hα
    exact ⟨(weylQuotientHom τ k ⟨Q, hQ⟩)⁻¹ • α, smul_mem_kernelRoots (inv_mem hω) hα,
      smul_inv_smul _ α⟩

theorem map_frobTwistGL_torusGroup_sup_rootSpan
    (e : ℕ)
    {χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ} {Q : ModGL τ k} (hQ : Q ∈ monomialSubgroup τ k)
    (hQT : Q ∈ Subgroup.normalizer (torusGroup τ k : Set (ModGL τ k)))
    (hω : weylQuotientHom τ k ⟨Q, hQ⟩ ∈ charStabilizer χ) :
    (torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ)).map (frobTwistGL τ k p e Q) =
      torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ) := by
  rw [Subgroup.map_sup, map_frobTwistGL_torusGroup p e hQT,
    map_frobTwistGL_rootSpan_kernelRoots p e hQ hω]

omit [IsAlgClosed k] in
theorem rootDiagUnit_conj_rootSL2
    (c : Fin τ.rank → kˣ) {γ : Fin τ.rank → ℤ} (hγ : IsRoot τ γ)
    (z : k) :
    rootDiagUnit τ c * rootSL2 τ k γ (uSL z) * (rootDiagUnit τ c)⁻¹ =
        rootSL2 τ k γ (uSL ((rootChar c γ : k) * z)) ∧
      rootDiagUnit τ c * rootSL2 τ k γ (vSL z) * (rootDiagUnit τ c)⁻¹ =
        rootSL2 τ k γ (vSL ((((rootChar c γ)⁻¹ : kˣ) : k) * z)) := by
  obtain ⟨η, -, hv⟩ := exists_rootSL2_vSL_eq (K := k) hγ
  have hneg : rootChar c (-γ) = (rootChar c γ)⁻¹ := by
    rw [eq_inv_iff_mul_eq_one, ← rootChar_add, neg_add_cancel, rootChar_zero]
  refine ⟨?_, ?_⟩
  · rw [rootSL2_uSL_eq, rootDiagUnit_conj_pinnedX c hγ, rootSL2_uSL_eq, mul_smul_comm]
  · rw [hv, rootDiagUnit_conj_pinnedX c (IsRoot.neg hγ), hv, hneg, mul_left_comm]

omit [IsAlgClosed k] in
theorem finite_setOf_entrywiseFrobGL_eq {n : ℕ} (hn : 1 ≤ n) :
    {g : ModGL τ k | entrywiseFrobGL τ k p n g = g}.Finite := by
  classical
  set P : Polynomial k := Polynomial.X ^ (p ^ n) - Polynomial.X with hPdef
  have hq : 1 < p ^ n := Nat.one_lt_pow (by omega) (Fact.out : p.Prime).one_lt
  have hP : P ≠ 0 := Polynomial.X_pow_sub_X_ne_zero (R := k) hq
  let φ : ModGL τ k → Label τ → Label τ → k := fun g b l =>
    ((g : Module.End k (RootModule τ k)) (Finsupp.single b 1)) l
  have hφ : Function.Injective φ := fun g g' h =>
    Units.ext (end_ext_single fun b => Finsupp.ext fun l => congrFun (congrFun h b) l)
  have hsub : {g : ModGL τ k | entrywiseFrobGL τ k p n g = g} ⊆
      φ ⁻¹' (Set.univ.pi fun _ => Set.univ.pi fun _ => P.rootSet k) := by
    intro g hg b _ l _
    have h1 := congrArg (fun A : ModGL τ k =>
      ((A : Module.End k (RootModule τ k)) (Finsupp.single b 1)) l) hg
    simp only [Units.coe_map] at h1
    change (entrywise (iterateFrobenius k p n) (g : Module.End k (RootModule τ k))
      (Finsupp.single b 1)) l = _ at h1
    rw [entrywise_single, Finsupp.mapRange_apply, iterateFrobenius_def] at h1
    rw [Polynomial.mem_rootSet]
    refine ⟨hP, ?_⟩
    simp only [hPdef, map_sub, map_pow, Polynomial.aeval_X]
    rw [h1, sub_self]
  exact ((Set.Finite.pi fun _ => Set.Finite.pi fun _ => Polynomial.rootSet_finite P k).preimage
    hφ.injOn).subset hsub

omit [IsAlgClosed k] in
theorem pow_smul_mem_of_forall
    {ω : WeylGroup τ} {Δ : Set (Fin τ.rank → ℤ)}
    (hΔ : ∀ β ∈ Δ, ω • β ∈ Δ) (m : ℕ) : ∀ β ∈ Δ, ω ^ m • β ∈ Δ := by
  induction m with
  | zero => intro β hβ; rwa [pow_zero, one_smul]
  | succ m ih => intro β hβ; rw [pow_succ', mul_smul]; exact hΔ _ (ih β hβ)

omit [IsAlgClosed k] in
theorem iterate_frobTwistGL_rootSL2
    (e : ℕ) {Q : ModGL τ k} {ω : WeylGroup τ}
    {Δ : Set (Fin τ.rank → ℤ)} (hΔ : ∀ β ∈ Δ, ω • β ∈ Δ)
    (hpin : ∀ β ∈ Δ, ∀ A : SL2 k, frobTwistGL τ k p e Q (rootSL2 τ k β A) =
      rootSL2 τ k (ω • β) (Matrix.SpecialLinearGroup.map (iterateFrobenius k p e) A)) (m : ℕ) :
    ∀ β ∈ Δ, ∀ A : SL2 k, (frobTwistGL τ k p e Q)^[m] (rootSL2 τ k β A) =
      rootSL2 τ k (ω ^ m • β) (Matrix.SpecialLinearGroup.map (iterateFrobenius k p (e * m)) A) := by
  induction m with
  | zero =>
    intro β _ A
    rw [Function.iterate_zero_apply, pow_zero, one_smul, mul_zero, iterateFrobenius_zero]
    congr 1
  | succ m ih =>
    intro β hβ A
    rw [Function.iterate_succ_apply', ih β hβ A, hpin _ (pow_smul_mem_of_forall hΔ m β hβ),
      pow_succ', mul_smul, show e * (m + 1) = e * m + e by ring,
      ← iterateFrobenius_comp_iterateFrobenius]
    congr 1

variable (τ k) in
theorem ordinary_positive_toral_twist_pinning_normalization
    (hp : p ≠ 2) (e : ℕ) (he : 1 ≤ e)
    (χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ) (ω : WeylGroup τ)
    (hω : ω ∈ kernelPosStabilizer χ) :
    ∃ h ∈ torusGroup τ k,
      (∀ β ∈ unionSimpleRoots χ Set.univ, ∀ A : SL2 k,
        frobTwistGL τ k p e (h * canonicalRep (coxeterSystem τ) k ω) (rootSL2 τ k β A) =
          rootSL2 τ k (ω • β) (Matrix.SpecialLinearGroup.map (iterateFrobenius k p e) A)) ∧
      (rootSpan τ k (kernelRoots χ)).map
          (frobTwistGL τ k p e (h * canonicalRep (coxeterSystem τ) k ω)) =
        rootSpan τ k (kernelRoots χ) ∧
      (torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ)).map
          (frobTwistGL τ k p e (h * canonicalRep (coxeterSystem τ) k ω)) =
        torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ) ∧
      (∀ d : ℕ, 1 ≤ d → (∀ β ∈ unionSimpleRoots χ Set.univ, ω ^ d • β = β) →
        ∀ s ∈ rootSpan τ k (kernelRoots χ),
          (frobTwistGL τ k p e (h * canonicalRep (coxeterSystem τ) k ω))^[d] s =
            entrywiseFrobGL τ k p (e * d) s) ∧
      Finite (fixedPointsIn (rootSpan τ k (kernelRoots χ))
        (frobTwistGL τ k p e (h * canonicalRep (coxeterSystem τ) k ω))) ∧
      ∃ u ∈ torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ),
        (fixedPointsIn (torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ))
            (frobTwistGL τ k p e (h * canonicalRep (coxeterSystem τ) k ω))).map
              (MulAut.conj u).toMonoidHom =
          fixedPointsIn (torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ))
            (frobTwistGL τ k p e (canonicalRep (coxeterSystem τ) k ω)) := by
  classical
  have hk : ringChar k ≠ 2 := by
    rw [ringChar.eq k p]
    exact hp
  set n := canonicalRep (coxeterSystem τ) k ω with hn_def
  set Δ := simpleRoots (kernelRoots χ) with hΔ_def
  have hΔeq : unionSimpleRoots χ Set.univ = (Δ : Set (Fin τ.rank → ℤ)) :=
    unionSimpleRoots_univ_eq
  have hnN : n ∈ monomialSubgroup τ k := canonicalRep_mem_monomialSubgroup k ω
  have hπn : weylQuotientHom τ k ⟨n, hnN⟩ = ω :=
    weylQuotientHom_eq (mapsRootLines_canonicalRep ω)
  have hωΔ : ∀ β ∈ Δ, ω • β ∈ Δ := fun β hβ => smul_mem_simpleRoots_kernelRoots hω hβ
  have hsign : ∀ β : Fin τ.rank → ℤ, ∃ a : kˣ, β ∈ Δ → ∀ c : k,
      frobTwistGL τ k p e n (rootSL2 τ k β (uSL c)) =
          rootSL2 τ k (ω • β) (uSL ((a : k) * iterateFrobenius k p e c)) ∧
        frobTwistGL τ k p e n (rootSL2 τ k β (vSL c)) =
          rootSL2 τ k (ω • β) (vSL (((a⁻¹ : kˣ) : k) * iterateFrobenius k p e c)) := by
    intro β
    by_cases hβ : β ∈ Δ
    · obtain ⟨a, ha⟩ := exists_frobTwistGL_rootSL2 p hp e hnN (simpleRoots_isRoot hβ)
      rw [hπn] at ha
      exact ⟨a, fun _ => ha⟩
    · exact ⟨1, fun h => absurd h hβ⟩
  choose a ha using hsign
  let ν : Fin Δ.card → Fin τ.rank → ℤ := fun i => (Δ.equivFin.symm i : Fin τ.rank → ℤ)
  have hνinj : Function.Injective ν := Subtype.val_injective.comp Δ.equivFin.symm.injective
  have hνΔ : ∀ i, ν i ∈ Δ := fun i => (Δ.equivFin.symm i).2
  obtain ⟨c, hc⟩ := algebraically_closed_lattice_character_interpolation k τ.rank Δ.card ν
    (linearIndependent_simpleRoots_kernelRoots hνinj hνΔ) fun i => (a (ω⁻¹ • ν i))⁻¹
  have hχc : ∀ β ∈ Δ, rootChar c (ω • β) = (a β)⁻¹ := by
    intro β hβ
    have hi := hc (Δ.equivFin ⟨ω • β, hωΔ β hβ⟩)
    have hν : ν (Δ.equivFin ⟨ω • β, hωΔ β hβ⟩) = ω • β := by
      simp only [ν, Equiv.symm_apply_apply]
    rw [hν, inv_smul_smul] at hi
    exact hi
  set h := rootDiagUnit τ c with hh_def
  have hhT : h ∈ torusGroup τ k := rootDiagUnit_mem_torusGroup c
  have hFh : ∀ y, frobTwistGL τ k p e (h * n) y = h * frobTwistGL τ k p e n y * h⁻¹ := by
    intro y
    simp only [frobTwistGL_apply]
    group
  have hpin : ∀ β ∈ Δ, ∀ A : SL2 k, frobTwistGL τ k p e (h * n) (rootSL2 τ k β A) =
      rootSL2 τ k (ω • β) (Matrix.SpecialLinearGroup.map (iterateFrobenius k p e) A) := by
    intro β hβ A
    have hωβ : IsRoot τ (ω • β) := IsRoot.smul (simpleRoots_isRoot hβ) ω
    have heq := MonoidHom.eq_of_eqOn_dense (sl2_closure_upper_lower (K := k))
      (f := (frobTwistGL τ k p e (h * n)).comp (rootSL2 τ k β))
      (g := (rootSL2 τ k (ω • β)).comp
        (Matrix.SpecialLinearGroup.map (iterateFrobenius k p e))) ?_
    · exact DFunLike.congr_fun heq A
    rintro _ (⟨z, rfl⟩ | ⟨z, rfl⟩)
    · change frobTwistGL τ k p e (h * n) (rootSL2 τ k β (uSL z)) =
        rootSL2 τ k (ω • β) (Matrix.SpecialLinearGroup.map (iterateFrobenius k p e) (uSL z))
      rw [hFh, (ha β hβ z).1, (rootDiagUnit_conj_rootSL2 c hωβ _).1, map_uSL, hχc β hβ,
        ← mul_assoc, ← Units.val_mul, inv_mul_cancel, Units.val_one, one_mul]
    · change frobTwistGL τ k p e (h * n) (rootSL2 τ k β (vSL z)) =
        rootSL2 τ k (ω • β) (Matrix.SpecialLinearGroup.map (iterateFrobenius k p e) (vSL z))
      rw [hFh, (ha β hβ z).2, (rootDiagUnit_conj_rootSL2 c hωβ _).2, map_vSL, hχc β hβ,
        inv_inv, ← mul_assoc, ← Units.val_mul, mul_inv_cancel, Units.val_one, one_mul]
  have hhnN : h * n ∈ monomialSubgroup τ k := mul_mem (torusGroup_le_monomialSubgroup hhT) hnN
  have hπhn : weylQuotientHom τ k ⟨h * n, hhnN⟩ = ω := weylQuotientHom_eq (by
    simpa using (mapsRootLines_of_mem_torusGroup hhT).mul (mapsRootLines_canonicalRep ω))
  have hnT : n ∈ Subgroup.normalizer (torusGroup τ k : Set (ModGL τ k)) :=
    canonicalRep_mem_normalizer ω
  have hhnT : h * n ∈ Subgroup.normalizer (torusGroup τ k : Set (ModGL τ k)) :=
    mul_mem (Subgroup.le_normalizer hhT) hnT
  have hωχ : ω ∈ charStabilizer χ := hω.1
  have hS := map_frobTwistGL_rootSpan_kernelRoots p e hhnN (by rw [hπhn]; exact hωχ)
  have hM := map_frobTwistGL_torusGroup_sup_rootSpan p e hhnN hhnT (by rw [hπhn]; exact hωχ)
  have hiter : ∀ d : ℕ, (∀ β ∈ Δ, ω ^ d • β = β) → ∀ s ∈ rootSpan τ k (kernelRoots χ),
      (frobTwistGL τ k p e (h * n))^[d] s = entrywiseFrobGL τ k p (e * d) s := by
    intro d hd s hs
    let Fd : Monoid.End (ModGL τ k) := frobTwistGL τ k p e (h * n)
    have hFd : ⇑(Fd ^ d) = (⇑(frobTwistGL τ k p e (h * n)))^[d] := Monoid.End.coe_pow _ Fd d
    have hle : rootSpan τ k (kernelRoots χ) ≤
        MonoidHom.eqLocus (M := ModGL τ k) (Fd ^ d) (entrywiseFrobGL τ k p (e * d)) := by
      rw [rootSpan_kernelRoots_eq_iSup_rootRankOneGroup]
      refine iSup₂_le fun β hβ => ?_
      rintro _ ⟨A, rfl⟩
      change (Fd ^ d) (rootSL2 τ k β A) = entrywiseFrobGL τ k p (e * d) (rootSL2 τ k β A)
      rw [hFd, iterate_frobTwistGL_rootSL2 p e hωΔ hpin d β hβ A, hd β hβ,
        entrywiseFrobGL_rootSL2 p (e * d) (simpleRoots_isRoot hβ)]
    have h1 := hle hs
    change (Fd ^ d) s = _ at h1
    rwa [hFd] at h1
  have hfin : Finite (fixedPointsIn (rootSpan τ k (kernelRoots χ))
      (frobTwistGL τ k p e (h * n))) := by
    have hd : 1 ≤ orderOf ω := orderOf_pos ω
    have hsub : (fixedPointsIn (rootSpan τ k (kernelRoots χ)) (frobTwistGL τ k p e (h * n)) :
        Set (ModGL τ k)) ⊆ {g | entrywiseFrobGL τ k p (e * orderOf ω) g = g} := by
      intro s hs
      obtain ⟨hsS, hsF⟩ := mem_fixedPointsIn.1 hs
      have h1 := hiter (orderOf ω) (fun β _ => by rw [pow_orderOf_eq_one, one_smul]) s hsS
      rw [Function.iterate_fixed hsF] at h1
      exact h1.symm
    exact ((finite_setOf_entrywiseFrobGL_eq p (Nat.mul_le_mul he hd)).subset hsub).to_subtype
  have hker := rootCharKernel_signCharTuple (k := k) hk χ
  obtain ⟨-, ⟨hMc, -, hMsm, -, -⟩, -⟩ := exceptional_toral_centralizer_identity_component τ k hk
    (signCharTuple χ) (signCharTuple_sign χ)
  have hgroup : toralRootGroup τ k (signCharTuple χ) =
      torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ) := by
    dsimp only [toralRootGroup]
    rw [hker]
  change IsConnectedAlgebraicSubgroup k
    ((toralRootGroup τ k (signCharTuple χ)).map (modGLPoint τ k).toMonoidHom) at hMc
  change Algebra.Smooth k (GLCoord k (Label τ) ⧸
    subgroupIdeal ((toralRootGroup τ k (signCharTuple χ)).map
      (modGLPoint τ k).toMonoidHom)) at hMsm
  rw [hgroup] at hMc hMsm
  have hF₀M : ∀ g ∈ torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ),
      frobTwistGL τ k p e n g ∈ torusGroup τ k ⊔ rootSpan τ k (kernelRoots χ) := by
    intro g hg
    rw [← map_frobTwistGL_torusGroup_sup_rootSpan p e hnN hnT (by rw [hπn]; exact hωχ)]
    exact ⟨g, hg, rfl⟩
  obtain ⟨u, huM, hu⟩ := exists_eq_inv_mul_frobTwistGL p he n hMc hMsm hF₀M
    (Subgroup.mem_sup_left hhT)
  have hF₀u : frobTwistGL τ k p e n u = u * h := by
    rw [hu]
    group
  have hconj : ∀ y, frobTwistGL τ k p e n (u * y * u⁻¹) =
      u * frobTwistGL τ k p e (h * n) y * u⁻¹ := by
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
      calc frobTwistGL τ k p e (h * n) (u⁻¹ * z * u) =
          u⁻¹ * (u * frobTwistGL τ k p e (h * n) (u⁻¹ * z * u) * u⁻¹) * u := by group
        _ = u⁻¹ * z * u := by rw [← h1]
    · simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      group

end Main

end CFSG.LieType.AlgebraicGroups
