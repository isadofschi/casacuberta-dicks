/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Chevalley/SteinbergBID4TrialityDescent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Foundations.QuasisimpleMulEquiv
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.C2E6SubsystemBruhatDefs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.EvenTrialityTorusCoordinates
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedRankOneImage
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedSimplePairs
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SimplyLacedCommutation
public import CFSG.LieType.Chevalley.TrialityAllCharTorusCoordinates
public import CFSG.LieType.Chevalley.TrialityFullAmbientFixedGroup
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.RootSystem.Form
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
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
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.CentralSL2Semilinear
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Chevalley.EvenPinnedRootSL2
public import CFSG.RankThree.Chevalley.SteinbergBID4Restrict
public import CFSG.RankThree.Chevalley.SteinbergBID4ThetaFixed
public import CFSG.RankThree.Chevalley.SteinbergBID4Triality
public import CFSG.RankThree.Lattice.SteinbergBIListMatrix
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
public import CFSG.Timmesfeld.Orders.ExceptionalTwistedWeyl
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.Fin
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Projectivization.PSL.Stabilizer
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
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
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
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

namespace CFSG.RankThree.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley

section Orbits

variable {K : Type} [Field K] (σ : K →+* K)

theorem ringHom_pow_two_apply (c : K) : (σ ^ 2) c = σ (σ c) := by
  rw [pow_two]
  rfl

theorem coe_orbitX_D4_outer (c : orbitField TwistTag.D4 K σ ⟨0, by decide⟩) :
    (orbitX TwistTag.D4 K σ ⟨0, by decide⟩ c : ModGL TwistTag.D4.tag K) =
      xUnit TwistTag.D4.tag K 0 c * xUnit TwistTag.D4.tag K 1 (σ c) *
        xUnit TwistTag.D4.tag K 3 (σ (σ c)) := by
  rw [coe_orbitX]
  have hcard : (TwistTag.D4.orbit ⟨0, by decide⟩).card = 3 := by decide
  have e0 : TwistTag.D4.orbitMin ⟨0, by decide⟩ = 0 := by decide
  have p1 : TwistTag.D4.perm 0 = 1 := by decide
  have p2 : (TwistTag.D4.perm ^ 2) 0 = 3 := by decide
  have h1 : ∀ c' : K, (1 : K →+* K) c' = c' := fun _ => rfl
  rw [hcard, e0]
  simp only [List.range_succ, List.range_zero, List.nil_append, List.cons_append,
    List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, pow_zero, p1, p2,
    Equiv.Perm.coe_one, id_eq, h1, pow_one, ringHom_pow_two_apply, mul_assoc]

theorem coe_orbitY_D4_outer (c : orbitField TwistTag.D4 K σ ⟨0, by decide⟩) :
    (orbitY TwistTag.D4 K σ ⟨0, by decide⟩ c : ModGL TwistTag.D4.tag K) =
      yUnit TwistTag.D4.tag K 0 c * yUnit TwistTag.D4.tag K 1 (σ c) *
        yUnit TwistTag.D4.tag K 3 (σ (σ c)) := by
  rw [coe_orbitY]
  have hcard : (TwistTag.D4.orbit ⟨0, by decide⟩).card = 3 := by decide
  have e0 : TwistTag.D4.orbitMin ⟨0, by decide⟩ = 0 := by decide
  have p1 : TwistTag.D4.perm 0 = 1 := by decide
  have p2 : (TwistTag.D4.perm ^ 2) 0 = 3 := by decide
  have h1 : ∀ c' : K, (1 : K →+* K) c' = c' := fun _ => rfl
  rw [hcard, e0]
  simp only [List.range_succ, List.range_zero, List.nil_append, List.cons_append,
    List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, pow_zero, p1, p2,
    Equiv.Perm.coe_one, id_eq, h1, pow_one, ringHom_pow_two_apply, mul_assoc]

theorem coe_orbitX_D4_middle (b : orbitField TwistTag.D4 K σ ⟨1, by decide⟩) :
    (orbitX TwistTag.D4 K σ ⟨1, by decide⟩ b : ModGL TwistTag.D4.tag K) =
      xUnit TwistTag.D4.tag K 2 b := by
  rw [coe_orbitX]
  have hcard : (TwistTag.D4.orbit ⟨1, by decide⟩).card = 1 := by decide
  have e1 : TwistTag.D4.orbitMin ⟨1, by decide⟩ = 2 := by decide
  rw [hcard, e1]
  simp

theorem coe_orbitY_D4_middle (b : orbitField TwistTag.D4 K σ ⟨1, by decide⟩) :
    (orbitY TwistTag.D4 K σ ⟨1, by decide⟩ b : ModGL TwistTag.D4.tag K) =
      yUnit TwistTag.D4.tag K 2 b := by
  rw [coe_orbitY]
  have hcard : (TwistTag.D4.orbit ⟨1, by decide⟩).card = 1 := by decide
  have e1 : TwistTag.D4.orbitMin ⟨1, by decide⟩ = 2 := by decide
  rw [hcard, e1]
  simp

end Orbits


section Generators

open Matrix

variable {Ω : Type} [Field Ω]

abbrev d4QX (k : Fin Tag.D4.rank) (c : Ω) : subsystemGroup Tag.E6 Ω d4Support :=
  ⟨xUnit Tag.E6 Ω (d4Idx k) c, xUnit_mem_subsystemGroup (d4Idx_mem k) c⟩

abbrev d4QY (k : Fin Tag.D4.rank) (c : Ω) : subsystemGroup Tag.E6 Ω d4Support :=
  ⟨yUnit Tag.E6 Ω (d4Idx k) c, yUnit_mem_subsystemGroup (d4Idx_mem k) c⟩

theorem commute_d4QX {k l : Fin Tag.D4.rank} (hkl : Tag.E6.cartan (d4Idx k) (d4Idx l) = 0)
    (c d : Ω) : Commute (d4QX k c) (d4QX l d) := by
  have h0 : (Pi.single (d4Idx k) 1 : Fin Tag.E6.rank → ℤ) ⬝ᵥ
      (Tag.E6.symmetrizedCartan *ᵥ Pi.single (d4Idx l) 1) = 0 := by
    rw [Tag.symmetrizedCartan, show Tag.E6.symmetrizer = 1 from rfl, one_mul]
    simpa [mulVec_single] using hkl
  have h := (simply_laced_orthogonal_root_commutation Tag.E6 (Or.inr (Or.inl rfl))).2 Ω _ _
    (isRoot_single _ (d4Idx k)) (isRoot_single _ (d4Idx l)) h0 _
    (Subgroup.subset_closure ⟨c, rfl⟩) _ (Subgroup.subset_closure ⟨d, rfl⟩)
  rw [pinnedX_single, pinnedX_single] at h
  exact Subtype.ext h

theorem commute_d4QY {k l : Fin Tag.D4.rank} (hkl : Tag.E6.cartan (d4Idx k) (d4Idx l) = 0)
    (c d : Ω) : Commute (d4QY k c) (d4QY l d) := by
  have h0 : (-Pi.single (d4Idx k) 1 : Fin Tag.E6.rank → ℤ) ⬝ᵥ
      (Tag.E6.symmetrizedCartan *ᵥ -Pi.single (d4Idx l) 1) = 0 := by
    rw [mulVec_neg, dotProduct_neg, neg_dotProduct, neg_neg, Tag.symmetrizedCartan,
      show Tag.E6.symmetrizer = 1 from rfl, one_mul]
    simpa [mulVec_single] using hkl
  have h := (simply_laced_orthogonal_root_commutation Tag.E6 (Or.inr (Or.inl rfl))).2 Ω _ _
    (isRoot_neg_single _ (d4Idx k)) (isRoot_neg_single _ (d4Idx l)) h0 _
    (Subgroup.subset_closure ⟨c, rfl⟩) _ (Subgroup.subset_closure ⟨d, rfl⟩)
  rw [pinnedX_neg_single, pinnedX_neg_single] at h
  exact Subtype.ext h

theorem cartan_outer : Tag.E6.cartan (d4Idx 0) (d4Idx 1) = 0 ∧
    Tag.E6.cartan (d4Idx 0) (d4Idx 3) = 0 ∧ Tag.E6.cartan (d4Idx 1) (d4Idx 3) = 0 := by
  decide

abbrev d4OuterX (a a' a'' : Ω) : subsystemGroup Tag.E6 Ω d4Support :=
  d4QX 0 a * d4QX 1 a' * d4QX 3 a''

abbrev d4OuterY (a a' a'' : Ω) : subsystemGroup Tag.E6 Ω d4Support :=
  d4QY 0 a * d4QY 1 a' * d4QY 3 a''

theorem mul_mul_cycle_of_commute {G : Type*} [Group G] {a b c : G} (hab : Commute a b)
    (hac : Commute a c) : b * c * a = a * b * c := by
  rw [mul_assoc, ← hac.eq, ← mul_assoc, ← hab.eq]

theorem mul_mul_cycle_of_commute' {G : Type*} [Group G] {a b c : G} (hac : Commute a c)
    (hbc : Commute b c) : c * a * b = a * b * c := by
  rw [← hac.eq, mul_assoc, ← hbc.eq, ← mul_assoc]


theorem d4QBaseChange_d4QX (Fr : Ω →+* Ω) (k : Fin Tag.D4.rank) (c : Ω) :
    d4QBaseChange Ω Fr (d4QX k c) = d4QX k (Fr c) :=
  Subtype.ext (baseChangeGL_xUnit Fr _ c)

theorem d4QBaseChange_d4QY (Fr : Ω →+* Ω) (k : Fin Tag.D4.rank) (c : Ω) :
    d4QBaseChange Ω Fr (d4QY k c) = d4QY k (Fr c) :=
  Subtype.ext (baseChangeGL_yUnit Fr _ c)

theorem d4Theta_d4QX (Fr : Ω →+* Ω) (k : Fin Tag.D4.rank) (c : Ω) :
    d4Theta Ω Fr 1 (d4QX k c) = d4QX (d4Rho k) (Fr c) ∧
      d4Theta Ω Fr 2 (d4QX k c) = d4QX (d4Rho (d4Rho k)) (Fr c) := by
  refine ⟨?_, ?_⟩
  · rw [d4Theta_apply, d4QBaseChange_d4QX, pow_one]
    exact d4Triality_xUnit k (Fr c)
  · rw [d4Theta_apply, d4QBaseChange_d4QX, pow_two, MulAut.mul_apply]
    rw [show (d4Triality Ω) (d4QX k (Fr c)) = d4QX (d4Rho k) (Fr c) from d4Triality_xUnit k _]
    exact d4Triality_xUnit (d4Rho k) (Fr c)

theorem d4Theta_d4QY (Fr : Ω →+* Ω) (k : Fin Tag.D4.rank) (c : Ω) :
    d4Theta Ω Fr 1 (d4QY k c) = d4QY (d4Rho k) (Fr c) ∧
      d4Theta Ω Fr 2 (d4QY k c) = d4QY (d4Rho (d4Rho k)) (Fr c) := by
  refine ⟨?_, ?_⟩
  · rw [d4Theta_apply, d4QBaseChange_d4QY, pow_one]
    exact d4Triality_yUnit k (Fr c)
  · rw [d4Theta_apply, d4QBaseChange_d4QY, pow_two, MulAut.mul_apply]
    rw [show (d4Triality Ω) (d4QY k (Fr c)) = d4QY (d4Rho k) (Fr c) from d4Triality_yUnit k _]
    exact d4Triality_yUnit (d4Rho k) (Fr c)

theorem d4Rho_values : d4Rho 0 = 1 ∧ d4Rho 1 = 3 ∧ d4Rho 2 = 2 ∧ d4Rho 3 = 0 :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem frob_pow_pow {Fr : Ω →+* Ω} {q : ℕ} (hFr : ∀ c, Fr c = c ^ q) (a : Ω) (m : ℕ) :
    Fr (a ^ (q ^ m)) = a ^ (q ^ (m + 1)) := by
  rw [hFr, ← pow_mul, pow_succ]

theorem d4OuterX_mem_d4ThetaFixed {Fr : Ω →+* Ω} {q : ℕ} (hFr : ∀ c, Fr c = c ^ q) {e : ℕ}
    (he : e = 1 ∨ e = 2) {a : Ω} (ha : a ^ (q ^ 3) = a) :
    d4OuterX a (a ^ (q ^ e)) (a ^ (q ^ (2 * e))) ∈ d4ThetaFixed Ω Fr e := by
  obtain ⟨h01, h03, h13⟩ := cartan_outer
  rw [mem_d4ThetaFixed, d4OuterX, map_mul, map_mul]
  rcases he with rfl | rfl
  · rw [(d4Theta_d4QX Fr 0 a).1, (d4Theta_d4QX Fr 1 _).1, (d4Theta_d4QX Fr 3 _).1]
    have e1 : Fr a = a ^ (q ^ 1) := by rw [hFr, pow_one]
    have e2 : Fr (a ^ (q ^ 1)) = a ^ (q ^ (2 * 1)) := by rw [frob_pow_pow hFr]
    have e3 : Fr (a ^ (q ^ (2 * 1))) = a := by rw [frob_pow_pow hFr, ha]
    rw [e1, e2, e3]
    exact mul_mul_cycle_of_commute (commute_d4QX h01 _ _) (commute_d4QX h03 _ _)
  · rw [(d4Theta_d4QX Fr 0 a).2, (d4Theta_d4QX Fr 1 _).2, (d4Theta_d4QX Fr 3 _).2]
    have e1 : Fr a = a ^ (q ^ (2 * 2)) := by
      rw [hFr, show 2 * 2 = 3 + 1 by rfl, pow_succ, pow_mul, ha]
    have e2 : Fr (a ^ (q ^ 2)) = a := by rw [frob_pow_pow hFr, ha]
    have e3 : Fr (a ^ (q ^ (2 * 2))) = a ^ (q ^ 2) := by
      rw [frob_pow_pow hFr, show 2 * 2 + 1 = 3 + 2 by rfl, pow_add, pow_mul, ha]
    rw [e1, e2, e3]
    exact mul_mul_cycle_of_commute' (commute_d4QX h03 _ _) (commute_d4QX h13 _ _)

theorem d4OuterY_mem_d4ThetaFixed {Fr : Ω →+* Ω} {q : ℕ} (hFr : ∀ c, Fr c = c ^ q) {e : ℕ}
    (he : e = 1 ∨ e = 2) {a : Ω} (ha : a ^ (q ^ 3) = a) :
    d4OuterY a (a ^ (q ^ e)) (a ^ (q ^ (2 * e))) ∈ d4ThetaFixed Ω Fr e := by
  obtain ⟨h01, h03, h13⟩ := cartan_outer
  rw [mem_d4ThetaFixed, d4OuterY, map_mul, map_mul]
  rcases he with rfl | rfl
  · rw [(d4Theta_d4QY Fr 0 a).1, (d4Theta_d4QY Fr 1 _).1, (d4Theta_d4QY Fr 3 _).1]
    have e1 : Fr a = a ^ (q ^ 1) := by rw [hFr, pow_one]
    have e2 : Fr (a ^ (q ^ 1)) = a ^ (q ^ (2 * 1)) := by rw [frob_pow_pow hFr]
    have e3 : Fr (a ^ (q ^ (2 * 1))) = a := by rw [frob_pow_pow hFr, ha]
    rw [e1, e2, e3]
    exact mul_mul_cycle_of_commute (commute_d4QY h01 _ _) (commute_d4QY h03 _ _)
  · rw [(d4Theta_d4QY Fr 0 a).2, (d4Theta_d4QY Fr 1 _).2, (d4Theta_d4QY Fr 3 _).2]
    have e1 : Fr a = a ^ (q ^ (2 * 2)) := by
      rw [hFr, show 2 * 2 = 3 + 1 by rfl, pow_succ, pow_mul, ha]
    have e2 : Fr (a ^ (q ^ 2)) = a := by rw [frob_pow_pow hFr, ha]
    have e3 : Fr (a ^ (q ^ (2 * 2))) = a ^ (q ^ 2) := by
      rw [frob_pow_pow hFr, show 2 * 2 + 1 = 3 + 2 by rfl, pow_add, pow_mul, ha]
    rw [e1, e2, e3]
    exact mul_mul_cycle_of_commute' (commute_d4QY h03 _ _) (commute_d4QY h13 _ _)

theorem d4Middle_mem_d4ThetaFixed {Fr : Ω →+* Ω} {q : ℕ} (hFr : ∀ c, Fr c = c ^ q) {e : ℕ}
    (he : e = 1 ∨ e = 2) {b : Ω} (hb : b ^ q = b) :
    d4QX 2 b ∈ d4ThetaFixed Ω Fr e ∧ d4QY 2 b ∈ d4ThetaFixed Ω Fr e := by
  have hFb : Fr b = b := by rw [hFr, hb]
  rw [mem_d4ThetaFixed, mem_d4ThetaFixed]
  rcases he with rfl | rfl
  · rw [(d4Theta_d4QX Fr 2 b).1, (d4Theta_d4QY Fr 2 b).1, hFb]
    exact ⟨rfl, rfl⟩
  · rw [(d4Theta_d4QX Fr 2 b).2, (d4Theta_d4QY Fr 2 b).2, hFb]
    exact ⟨rfl, rfl⟩

variable (Ω) in
@[expose] def d4ThetaGens (q e : ℕ) : Set (subsystemGroup Tag.E6 Ω d4Support) :=
  {g | ∃ a : Ω, a ^ (q ^ 3) = a ∧ (g = d4OuterX a (a ^ (q ^ e)) (a ^ (q ^ (2 * e))) ∨
    g = d4OuterY a (a ^ (q ^ e)) (a ^ (q ^ (2 * e))))} ∪
  {g | ∃ b : Ω, b ^ q = b ∧ (g = d4QX 2 b ∨ g = d4QY 2 b)}

theorem closure_d4ThetaGens_le {Fr : Ω →+* Ω} {q : ℕ} (hFr : ∀ c, Fr c = c ^ q) {e : ℕ}
    (he : e = 1 ∨ e = 2) : Subgroup.closure (d4ThetaGens Ω q e) ≤ d4ThetaFixed Ω Fr e := by
  refine (Subgroup.closure_le _).2 ?_
  rintro g (⟨a, ha, rfl | rfl⟩ | ⟨b, hb, rfl | rfl⟩)
  · exact d4OuterX_mem_d4ThetaFixed hFr he ha
  · exact d4OuterY_mem_d4ThetaFixed hFr he ha
  · exact (d4Middle_mem_d4ThetaFixed hFr he hb).1
  · exact (d4Middle_mem_d4ThetaFixed hFr he hb).2

end Generators


section Descent

variable {ℓ d : ℕ} {K : Type} [Field K] {Ω : Type} [Field Ω] [Algebra K Ω] [IsAlgClosure K Ω]
  {e : ℕ} {σ : K →+* K} {Fr : Ω →+* Ω}

theorem d4Res_image_d4ThetaFixed (hℓ : ℓ.Prime) (hd : 1 ≤ d) (hK : Nat.card K = (ℓ ^ d) ^ 3)
    (he : e = 1 ∨ e = 2) (hσ : ∀ c, σ c = c ^ ((ℓ ^ d) ^ e)) (hFr : ∀ c, Fr c = c ^ (ℓ ^ d))
    (y : ModGL Tag.D4 Ω) :
    (∃ g ∈ d4ThetaFixed Ω Fr e, d4Res Ω g = y) ↔
      y ∈ (graphFixedRootGroup TwistTag.D4 K σ).map (baseChangeGL (algebraMap K Ω)) := by
  have h := (triality_both_field_orientations_simple_full_ambient_fixed_group ℓ d hℓ hd K hK Ω
    e he σ hσ Fr hFr).2.1
  rw [d4Res_mem_fixed_iff Fr he]
  exact Set.ext_iff.1 h y

omit [IsAlgClosure K Ω] in
theorem exists_d4ThetaFixed_equiv_of_image (he : e = 1 ∨ e = 2)
    (himg : ∀ y : ModGL Tag.D4 Ω, (∃ g ∈ d4ThetaFixed Ω Fr e, d4Res Ω g = y) ↔
      y ∈ (graphFixedRootGroup TwistTag.D4 K σ).map (baseChangeGL (algebraMap K Ω))) :
    ∃ φ : d4ThetaFixed Ω Fr e ≃* graphFixedRootGroup TwistTag.D4 K σ,
      ∀ g, baseChangeGL (algebraMap K Ω) (φ g : ModGL TwistTag.D4.tag K) = d4Res Ω g := by
  have hmem : ∀ g : d4ThetaFixed Ω Fr e, ∃ c ∈ graphFixedRootGroup TwistTag.D4 K σ,
      baseChangeGL (algebraMap K Ω) c = d4Res Ω g := fun g =>
    Subgroup.mem_map.1 ((himg _).1 ⟨g, g.2, rfl⟩)
  choose f hf1 hf2 using hmem
  have hinj := baseChangeGL_injective (τ := TwistTag.D4.tag) (algebraMap K Ω)
  let φ : d4ThetaFixed Ω Fr e →* graphFixedRootGroup TwistTag.D4 K σ :=
    { toFun g := ⟨f g, hf1 g⟩
      map_one' := by
        apply Subtype.ext
        apply hinj
        rw [hf2]
        exact (map_one (d4Res Ω)).trans (map_one (baseChangeGL (algebraMap K Ω))).symm
      map_mul' g g' := by
        apply Subtype.ext
        apply hinj
        rw [Subgroup.coe_mul, map_mul (baseChangeGL (algebraMap K Ω)), hf2, hf2, hf2]
        exact map_mul (d4Res Ω) _ _ }
  refine ⟨MulEquiv.ofBijective φ ⟨fun g g' h => ?_, fun c => ?_⟩, fun g => hf2 g⟩
  · have h' : d4Res Ω g = d4Res Ω g' := by
      rw [← hf2, ← hf2]
      exact congrArg (fun x : graphFixedRootGroup TwistTag.D4 K σ =>
        baseChangeGL (algebraMap K Ω) (x : ModGL TwistTag.D4.tag K)) h
    exact Subtype.ext (d4Res_injOn_d4ThetaFixed Fr he g.2 g'.2 h')
  · obtain ⟨g, hg, hgc⟩ := (himg _).2
      (Subgroup.mem_map_of_mem _ c.2)
    refine ⟨⟨g, hg⟩, Subtype.ext (hinj ?_)⟩
    change baseChangeGL (algebraMap K Ω) (f ⟨g, hg⟩) = _
    rw [hf2, hgc]
    rfl

theorem exists_d4ThetaFixed_equiv (hℓ : ℓ.Prime) (hd : 1 ≤ d) (hK : Nat.card K = (ℓ ^ d) ^ 3)
    (he : e = 1 ∨ e = 2) (hσ : ∀ c, σ c = c ^ ((ℓ ^ d) ^ e)) (hFr : ∀ c, Fr c = c ^ (ℓ ^ d)) :
    ∃ φ : d4ThetaFixed Ω Fr e ≃* graphFixedRootGroup TwistTag.D4 K σ,
      ∀ g, baseChangeGL (algebraMap K Ω) (φ g : ModGL TwistTag.D4.tag K) = d4Res Ω g :=
  exists_d4ThetaFixed_equiv_of_image he (d4Res_image_d4ThetaFixed hℓ hd hK he hσ hFr)


theorem d4Res_d4OuterX (a a' a'' : Ω) :
    d4Res Ω (d4OuterX a a' a'') =
      xUnit Tag.D4 Ω 0 a * xUnit Tag.D4 Ω 1 a' * xUnit Tag.D4 Ω 3 a'' := by
  rw [d4OuterX, map_mul, map_mul, d4Res_xUnit, d4Res_xUnit, d4Res_xUnit]

theorem d4Res_d4OuterY (a a' a'' : Ω) :
    d4Res Ω (d4OuterY a a' a'') =
      yUnit Tag.D4 Ω 0 a * yUnit Tag.D4 Ω 1 a' * yUnit Tag.D4 Ω 3 a'' := by
  rw [d4OuterY, map_mul, map_mul, d4Res_yUnit, d4Res_yUnit, d4Res_yUnit]

omit [IsAlgClosure K Ω] in
variable (σ) in
theorem d4Res_d4OuterX_eq_orbitX (c : orbitField TwistTag.D4 K σ ⟨0, by decide⟩) :
    (d4Res Ω (d4OuterX (algebraMap K Ω c) (algebraMap K Ω (σ c))
      (algebraMap K Ω (σ (σ c)))) : ModGL TwistTag.D4.tag Ω) =
      baseChangeGL (algebraMap K Ω) (orbitX TwistTag.D4 K σ ⟨0, by decide⟩ c :
        ModGL TwistTag.D4.tag K) := by
  rw [d4Res_d4OuterX, coe_orbitX_D4_outer, map_mul (baseChangeGL _), map_mul (baseChangeGL _),
    baseChangeGL_xUnit, baseChangeGL_xUnit, baseChangeGL_xUnit]
  rfl

omit [IsAlgClosure K Ω] in
variable (σ) in
theorem d4Res_d4OuterY_eq_orbitY (c : orbitField TwistTag.D4 K σ ⟨0, by decide⟩) :
    (d4Res Ω (d4OuterY (algebraMap K Ω c) (algebraMap K Ω (σ c))
      (algebraMap K Ω (σ (σ c)))) : ModGL TwistTag.D4.tag Ω) =
      baseChangeGL (algebraMap K Ω) (orbitY TwistTag.D4 K σ ⟨0, by decide⟩ c :
        ModGL TwistTag.D4.tag K) := by
  rw [d4Res_d4OuterY, coe_orbitY_D4_outer, map_mul (baseChangeGL _), map_mul (baseChangeGL _),
    baseChangeGL_yUnit, baseChangeGL_yUnit, baseChangeGL_yUnit]
  rfl

omit [IsAlgClosure K Ω] in
variable (σ) in
theorem d4Res_d4QX_eq_orbitX (b : orbitField TwistTag.D4 K σ ⟨1, by decide⟩) :
    (d4Res Ω (d4QX 2 (algebraMap K Ω b)) : ModGL TwistTag.D4.tag Ω) =
      baseChangeGL (algebraMap K Ω) (orbitX TwistTag.D4 K σ ⟨1, by decide⟩ b :
        ModGL TwistTag.D4.tag K) := by
  rw [coe_orbitX_D4_middle, baseChangeGL_xUnit]
  exact d4Res_xUnit _ _

omit [IsAlgClosure K Ω] in
variable (σ) in
theorem d4Res_d4QY_eq_orbitY (b : orbitField TwistTag.D4 K σ ⟨1, by decide⟩) :
    (d4Res Ω (d4QY 2 (algebraMap K Ω b)) : ModGL TwistTag.D4.tag Ω) =
      baseChangeGL (algebraMap K Ω) (orbitY TwistTag.D4 K σ ⟨1, by decide⟩ b :
        ModGL TwistTag.D4.tag K) := by
  rw [coe_orbitY_D4_middle, baseChangeGL_yUnit]
  exact d4Res_yUnit _ _

theorem d4ThetaFixed_eq_closure (hℓ : ℓ.Prime) (hd : 1 ≤ d) (hK : Nat.card K = (ℓ ^ d) ^ 3)
    (he : e = 1 ∨ e = 2) (hσ : ∀ c, σ c = c ^ ((ℓ ^ d) ^ e)) (hFr : ∀ c, Fr c = c ^ (ℓ ^ d)) :
    d4ThetaFixed Ω Fr e = Subgroup.closure (d4ThetaGens Ω (ℓ ^ d) e) := by
  have : Finite K := Nat.finite_of_card_ne_zero (by
    rw [hK]
    exact pow_ne_zero _ (pow_ne_zero _ hℓ.ne_zero))
  have : Fintype K := Fintype.ofFinite K
  set q := ℓ ^ d with hqdef
  have hq3 : ∀ c : K, c ^ (q ^ 3) = c := fun c => by
    rw [← hK, Nat.card_eq_fintype_card, FiniteField.pow_card]
  obtain ⟨σE, hσE⟩ : ∃ σE : K ≃+* K, σE.toRingHom = σ :=
    ⟨RingEquiv.ofBijective σ ⟨σ.injective, Finite.surjective_of_injective σ.injective⟩,
      RingHom.ext fun _ => rfl⟩
  set A := Subgroup.closure (d4ThetaGens Ω q e)
  have hA : A ≤ d4ThetaFixed Ω Fr e := closure_d4ThetaGens_le hFr he
  set ι := algebraMap K Ω
  have hισ : ∀ c, ι (σ c) = ι c ^ (q ^ e) := fun c => by rw [hσ, map_pow]
  have hισσ : ∀ c, ι (σ (σ c)) = ι c ^ (q ^ (2 * e)) := fun c => by
    rw [hσ, hσ, ← pow_mul, map_pow, two_mul, pow_add]
  have hι3 : ∀ c, ι c ^ (q ^ 3) = ι c := fun c => by rw [← map_pow, hq3]
  let r' : subsystemGroup Tag.E6 Ω d4Support →* ModGL TwistTag.D4.tag Ω := d4Res Ω
  have hgen : ∀ a : Fin TwistTag.D4.foldedTag.rank,
      (orbitRankOneGroup TwistTag.D4 K σ a).map (baseChangeGL ι) ≤ A.map r' := by
    intro a
    rw [orbitRankOneGroup, MonoidHom.map_closure, Subgroup.closure_le]
    obtain ⟨n, hn⟩ := a
    have hn' : n < 2 := hn
    interval_cases n
    · rintro _ ⟨_, ⟨c, rfl⟩ | ⟨c, rfl⟩, rfl⟩
      · refine ⟨d4OuterX (ι c) (ι c ^ (q ^ e)) (ι c ^ (q ^ (2 * e))),
          Subgroup.subset_closure (Or.inl ⟨ι c, hι3 c, Or.inl rfl⟩), ?_⟩
        have h := d4Res_d4OuterX_eq_orbitX (Ω := Ω) σ c
        rw [hισ, hισσ] at h
        exact h
      · refine ⟨d4OuterY (ι c) (ι c ^ (q ^ e)) (ι c ^ (q ^ (2 * e))),
          Subgroup.subset_closure (Or.inl ⟨ι c, hι3 c, Or.inr rfl⟩), ?_⟩
        have h := d4Res_d4OuterY_eq_orbitY (Ω := Ω) σ c
        rw [hισ, hισσ] at h
        exact h
    · have hb : ∀ b : orbitField TwistTag.D4 K σ ⟨1, by decide⟩, ι b ^ q = ι b := by
        intro b
        have hb1 : σ b = b := by
          have := (mem_orbitField (t := TwistTag.D4) (σ := σ)).1 b.2
          rwa [show (TwistTag.D4.orbit ⟨1, by decide⟩).card = 1 by decide, pow_one] at this
        rw [hσ] at hb1
        rw [← map_pow]
        congr 1
        rcases he with rfl | rfl
        · rwa [pow_one] at hb1
        · calc (b : K) ^ q = ((b : K) ^ (q ^ 2)) ^ q := by rw [hb1]
            _ = b := by rw [← pow_mul, ← pow_succ, hq3]
      rintro _ ⟨_, ⟨b, rfl⟩ | ⟨b, rfl⟩, rfl⟩
      · exact ⟨d4QX 2 (ι b), Subgroup.subset_closure (Or.inr ⟨ι b, hb b, Or.inl rfl⟩),
          d4Res_d4QX_eq_orbitX (Ω := Ω) σ b⟩
      · exact ⟨d4QY 2 (ι b), Subgroup.subset_closure (Or.inr ⟨ι b, hb b, Or.inr rfl⟩),
          d4Res_d4QY_eq_orbitY (Ω := Ω) σ b⟩
  have hC0 := (exceptional_fixed_simple_pair_generation TwistTag.D4 K σE).1
  rw [hσE] at hC0
  refine le_antisymm (fun g hg => ?_) hA
  obtain ⟨c, hc, hcg⟩ := Subgroup.mem_map.1 ((d4Res_image_d4ThetaFixed hℓ hd hK he hσ hFr _).1
    ⟨g, hg, rfl⟩)
  have hc' : baseChangeGL ι c ∈ (graphFixedRootGroup TwistTag.D4 K σ).map (baseChangeGL ι) :=
    Subgroup.mem_map_of_mem _ hc
  rw [hC0, Subgroup.map_iSup] at hc'
  obtain ⟨h, hhA, hh⟩ := (iSup_le hgen) hc'
  have e1 : h = g := d4Res_injOn_d4ThetaFixed Fr he (hA hhA) hg (hh.trans hcg)
  rw [← e1]
  exact hhA

end Descent


section SL2

open CFSG.LocalAnalysis.ComponentInitial

variable {Ω : Type} [Field Ω]

theorem simpleRootSL2_injective_of_field (τ : Tag) (i : Fin τ.rank) :
    Function.Injective (simpleRootSL2 τ Ω i) := by
  by_cases h2 : ringChar Ω = 2
  · have : CharP Ω 2 := ringChar.of_eq h2
    exact simpleRootSL2_injective_of_charTwo i
  · exact simpleRootSL2_injective h2 i

theorem exists_d4ThetaFixed_SL2 {Fr : Ω →+* Ω} {q : ℕ} (hFr : ∀ c, Fr c = c ^ q) {e : ℕ}
    (he : e = 1 ∨ e = 2) :
    ∃ ψ : SL2 (RingHom.eqLocusField Fr (RingHom.id Ω)) →* d4ThetaFixed Ω Fr e,
      Function.Injective ψ ∧ ∀ b : RingHom.eqLocusField Fr (RingHom.id Ω),
        (((ψ (uSL b) : subsystemGroup Tag.E6 Ω d4Support) : ModGL Tag.E6 Ω) =
          xUnit Tag.E6 Ω 3 b) ∧
        (((ψ (vSL b) : subsystemGroup Tag.E6 Ω d4Support) : ModGL Tag.E6 Ω) =
          yUnit Tag.E6 Ω 3 b) := by
  set k := RingHom.eqLocusField Fr (RingHom.id Ω)
  set F : SL2 k →* ModGL Tag.E6 Ω :=
    (simpleRootSL2 Tag.E6 Ω 3).comp (Matrix.SpecialLinearGroup.map k.subtype)
  have hFu : ∀ b : k, F (uSL b) = xUnit Tag.E6 Ω 3 b := fun b => by
    simp only [F, MonoidHom.comp_apply, map_uSL, simpleRootSL2_uSL]
    rfl
  have hFv : ∀ b : k, F (vSL b) = yUnit Tag.E6 Ω 3 b := fun b => by
    simp only [F, MonoidHom.comp_apply, map_vSL, simpleRootSL2_vSL]
    rfl
  have hb : ∀ b : k, (b : Ω) ^ q = b := fun b => by
    rw [← hFr]
    exact b.2
  set T : Subgroup (SL2 k) :=
    ((d4ThetaFixed Ω Fr e).map (subsystemGroup Tag.E6 Ω d4Support).subtype).comap F
  have hT : T = ⊤ := by
    refine eq_top_iff.2 ?_
    rw [← (sl2_closure_upper_lower : Subgroup.closure (Set.range (uSL (K := k)) ∪
      Set.range vSL) = ⊤), Subgroup.closure_le]
    rintro _ (⟨b, rfl⟩ | ⟨b, rfl⟩)
    · exact ⟨d4QX 2 b, (d4Middle_mem_d4ThetaFixed hFr he (hb b)).1, (hFu b).symm⟩
    · exact ⟨d4QY 2 b, (d4Middle_mem_d4ThetaFixed hFr he (hb b)).2, (hFv b).symm⟩
  have hmem : ∀ A, ∃ g ∈ d4ThetaFixed Ω Fr e, (g : ModGL Tag.E6 Ω) = F A := fun A => by
    have h : A ∈ T := hT ▸ Subgroup.mem_top A
    obtain ⟨g, hg, hgA⟩ := Subgroup.mem_map.1 h
    exact ⟨g, hg, hgA⟩
  choose f hf1 hf2 using hmem
  have hQ : ∀ A, F A ∈ subsystemGroup Tag.E6 Ω d4Support := fun A => by
    rw [← hf2 A]
    exact (f A).2
  let G : SL2 k →* subsystemGroup Tag.E6 Ω d4Support := F.codRestrict _ hQ
  have hG : ∀ A, G A ∈ d4ThetaFixed Ω Fr e := fun A => by
    have e1 : G A = f A := Subtype.ext (hf2 A).symm
    rw [e1]
    exact hf1 A
  refine ⟨G.codRestrict _ hG, fun A B h => ?_, fun b => ⟨hFu b, hFv b⟩⟩
  have h' : F A = F B := congrArg (fun g : d4ThetaFixed Ω Fr e =>
    ((g : subsystemGroup Tag.E6 Ω d4Support) : ModGL Tag.E6 Ω)) h
  have hmap : Function.Injective (Matrix.SpecialLinearGroup.map (n := Fin 2) k.subtype) :=
    fun X Y hXY => Subtype.ext (Matrix.ext fun i j => Subtype.ext (congrFun (congrFun
      (congrArg Subtype.val hXY) i) j))
  exact hmap (simpleRootSL2_injective_of_field Tag.E6 3 h')

end SL2

end CFSG.RankThree.Chevalley
