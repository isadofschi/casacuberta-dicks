/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Chevalley/SteinbergBIE6D4Layers.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyInfinitesimals
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Fischer.F4
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Foundations.QuasisimpleMulEquiv
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.C2E6SubsystemBruhatDefs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.EvenTrialityTorusCoordinates
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRankOneImage
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.TrialityAllCharTorusCoordinates
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreUnipotent
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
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
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.CentralSL2Semilinear
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Chevalley.SteinbergBID4Restrict
public import CFSG.RankThree.Chevalley.SteinbergBID4ThetaFixed
public import CFSG.RankThree.Chevalley.SteinbergBID4TrialityDescent
public import CFSG.RankThree.Chevalley.SteinbergBIE6A2Layers
public import CFSG.RankThree.Chevalley.SteinbergBIE6BitPack
public import CFSG.RankThree.Chevalley.SteinbergBIE6Commutant
public import CFSG.RankThree.Chevalley.SteinbergBIE6D4CertDefs
public import CFSG.RankThree.Chevalley.SteinbergBIE6D4CertOne
public import CFSG.RankThree.Chevalley.SteinbergBIE6D4CertTwo
public import CFSG.RankThree.Classical2.MatrixFrobeniusLang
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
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

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.Monster.B.Classical.E6Adjoint
  CFSG.Monster.B.E6.StdF4 CFSG.RankThree.Classical2
open scoped MatrixGroups

variable {Ω : Type} [Field Ω]

theorem exists_finset_pow_eq_self [IsAlgClosed Ω] {ℓ : ℕ} [Fact ℓ.Prime] [CharP Ω ℓ] {m : ℕ}
    (hm : m ≠ 0) : ∃ F : Finset Ω, F.card = ℓ ^ m ∧ ∀ a, a ∈ F ↔ a ^ ℓ ^ m = a := by
  have h := natCard_setOf_pow_eq_self (Ω := Ω) (ℓ := ℓ) hm
  have hfin : ({c : Ω | c ^ ℓ ^ m = c}).Finite := by
    have : Finite ({c : Ω | c ^ ℓ ^ m = c}) := Nat.finite_of_card_ne_zero (by
      rw [h]
      exact pow_ne_zero _ (Fact.out : ℓ.Prime).ne_zero)
    exact Set.toFinite _
  exact ⟨hfin.toFinset, (Nat.card_eq_card_finite_toFinset hfin).symm.trans h,
    fun a => hfin.mem_toFinset⟩

@[expose] def d4Layer (Fr : Ω →+* Ω) (e : ℕ) : Subgroup (ModGL Tag.E6 Ω) :=
  (d4ThetaFixed Ω Fr e).map (subsystemGroup Tag.E6 Ω d4Support).subtype

theorem d4Layer_le (Fr : Ω →+* Ω) (e : ℕ) : d4Layer Fr e ≤ subsystemGroup Tag.E6 Ω d4Support := by
  rintro _ ⟨g, -, rfl⟩
  exact g.2

theorem coe_d4OuterX (a b c : Ω) :
    (((d4OuterX a b c : subsystemGroup Tag.E6 Ω d4Support) : ModGL Tag.E6 Ω) :
      Module.End Ω (RootModule Tag.E6 Ω)) =
      xOp Tag.E6 Ω (d4Idx 0) a * xOp Tag.E6 Ω (d4Idx 1) b * xOp Tag.E6 Ω (d4Idx 3) c := by
  simp only [Subgroup.coe_mul, Units.val_mul, coe_xUnit]

theorem coe_d4OuterY (a b c : Ω) :
    (((d4OuterY a b c : subsystemGroup Tag.E6 Ω d4Support) : ModGL Tag.E6 Ω) :
      Module.End Ω (RootModule Tag.E6 Ω)) =
      yOp Tag.E6 Ω (d4Idx 0) a * yOp Tag.E6 Ω (d4Idx 1) b * yOp Tag.E6 Ω (d4Idx 3) c := by
  simp only [Subgroup.coe_mul, Units.val_mul, coe_yUnit]

section Facts

variable {Fr : Ω →+* Ω} {q : ℕ} (hFr : ∀ c, Fr c = c ^ q) {e : ℕ} (he : e = 1 ∨ e = 2)
  {X : Module.End Ω (RootModule Tag.E6 Ω)}

include hFr he

theorem commute_outerX_of_mem (hX : X ∈ e6Commutant (d4Layer Fr e : Set (ModGL Tag.E6 Ω)))
    {a : Ω} (ha : a ^ (q ^ 3) = a) :
    Commute X (xOp Tag.E6 Ω (d4Idx 0) a * xOp Tag.E6 Ω (d4Idx 1) (a ^ (q ^ e)) *
      xOp Tag.E6 Ω (d4Idx 3) (a ^ (q ^ (2 * e)))) := by
  rw [← coe_d4OuterX]
  exact hX _ ⟨_, d4OuterX_mem_d4ThetaFixed hFr he ha, rfl⟩

theorem commute_outerY_of_mem (hX : X ∈ e6Commutant (d4Layer Fr e : Set (ModGL Tag.E6 Ω)))
    {a : Ω} (ha : a ^ (q ^ 3) = a) :
    Commute X (yOp Tag.E6 Ω (d4Idx 0) a * yOp Tag.E6 Ω (d4Idx 1) (a ^ (q ^ e)) *
      yOp Tag.E6 Ω (d4Idx 3) (a ^ (q ^ (2 * e)))) := by
  rw [← coe_d4OuterY]
  exact hX _ ⟨_, d4OuterY_mem_d4ThetaFixed hFr he ha, rfl⟩

theorem commute_middle_of_mem (hX : X ∈ e6Commutant (d4Layer Fr e : Set (ModGL Tag.E6 Ω)))
    {b : Ω} (hb : b ^ q = b) :
    Commute X (xOp Tag.E6 Ω (d4Idx 2) b) ∧ Commute X (yOp Tag.E6 Ω (d4Idx 2) b) := by
  obtain ⟨h1, h2⟩ := d4Middle_mem_d4ThetaFixed hFr he hb
  have e1 := hX _ ⟨_, h1, rfl⟩
  have e2 := hX _ ⟨_, h2, rfl⟩
  simp only [Subgroup.coe_subtype, coe_xUnit, coe_yUnit] at e1 e2
  exact ⟨e1, e2⟩

end Facts

section Separation

variable {M : Type*} [Ring M] [Algebra Ω M]

theorem commute_sum_smul_iff {ι : Type*} [Fintype ι] (X : M) (f : ι → Ω) (C : ι → M) :
    Commute X (∑ t, f t • C t) ↔ ∑ t, f t • (X * C t - C t * X) = 0 := by
  rw [Commute, SemiconjBy, ← sub_eq_zero, Finset.mul_sum, Finset.sum_mul, ← Finset.sum_sub_distrib]
  simp only [mul_smul_comm, smul_mul_assoc, smul_sub]

theorem commute_of_forall_commute_sum_pow {ι : Type*} [Fintype ι] {X : M} {C : ι → M}
    {n : ι → ℕ} (hn : Function.Injective n) {F : Finset Ω} (hF : ∀ t, n t < F.card)
    (h : ∀ a ∈ F, Commute X (∑ t, a ^ n t • C t)) (t : ι) : Commute X (C t) :=
  sub_eq_zero.1 (eq_zero_of_forall_sum_pow_smul hn hF
    (fun a ha => (commute_sum_smul_iff X _ C).1 (h a ha)) t)

theorem commute_of_commute_one_add {X Y : M} (h : Commute X (1 + Y)) : Commute X Y := by
  have e := h.eq
  rw [mul_add, add_mul, mul_one, one_mul] at e
  exact add_left_cancel e

end Separation

theorem digits3_injective {q : ℕ} (hq : 3 ≤ q) :
    Function.Injective fun t : Fin 3 × Fin 3 × Fin 3 =>
      (t.1 : ℕ) + q * ((t.2.1 : ℕ) + q * (t.2.2 : ℕ)) := by
  rintro ⟨a, b, c⟩ ⟨a', b', c'⟩ h
  simp only at h
  have ha : (a : ℕ) < q := by have := a.2; omega
  have ha' : (a' : ℕ) < q := by have := a'.2; omega
  have hb : (b : ℕ) < q := by have := b.2; omega
  have hb' : (b' : ℕ) < q := by have := b'.2; omega
  have h1 := congrArg (· % q) h
  simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt ha'] at h1
  have h2 := congrArg (· / q) h
  rw [Nat.add_mul_div_left _ _ (by omega), Nat.add_mul_div_left _ _ (by omega),
    Nat.div_eq_of_lt ha, Nat.div_eq_of_lt ha', zero_add, zero_add] at h2
  have h3 := congrArg (· % q) h2
  simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hb, Nat.mod_eq_of_lt hb'] at h3
  have h4 := congrArg (· / q) h2
  rw [Nat.add_mul_div_left _ _ (by omega), Nat.add_mul_div_left _ _ (by omega),
    Nat.div_eq_of_lt hb, Nat.div_eq_of_lt hb', zero_add, zero_add] at h4
  rw [Fin.ext h1, Fin.ext h3, Fin.ext h4]

theorem digits3_lt {q : ℕ} (hq : 3 ≤ q) (t : Fin 3 × Fin 3 × Fin 3) :
    (t.1 : ℕ) + q * ((t.2.1 : ℕ) + q * (t.2.2 : ℕ)) < q ^ 3 := by
  have h1 : (t.1 : ℕ) ≤ 2 := by have := t.1.2; omega
  have h2 : (t.2.1 : ℕ) ≤ 2 := by have := t.2.1.2; omega
  have h3 : (t.2.2 : ℕ) ≤ 2 := by have := t.2.2.2; omega
  have : (t.1 : ℕ) + q * ((t.2.1 : ℕ) + q * (t.2.2 : ℕ)) ≤ 2 + q * (2 + q * 2) := by
    gcongr
  have e1 : 3 * q ≤ q * q := Nat.mul_le_mul_right q hq
  have e2 : 3 * (q * q) ≤ q * (q * q) := Nat.mul_le_mul_right (q * q) hq
  rw [show q ^ 3 = q * (q * q) by ring]
  nlinarith

theorem outer_expand_x (a b c : Ω) :
    xOp Tag.E6 Ω (d4Idx 0) a * xOp Tag.E6 Ω (d4Idx 1) b * xOp Tag.E6 Ω (d4Idx 3) c =
      ∑ t : Fin 3 × Fin 3 × Fin 3, (a ^ (t.1 : ℕ) * b ^ (t.2.1 : ℕ) * c ^ (t.2.2 : ℕ)) •
        (quadCoeff (xCoeff Tag.E6 Ω (d4Idx 0) 1) (xCoeff Tag.E6 Ω (d4Idx 0) 2) t.1 *
          quadCoeff (xCoeff Tag.E6 Ω (d4Idx 1) 1) (xCoeff Tag.E6 Ω (d4Idx 1) 2) t.2.1 *
          quadCoeff (xCoeff Tag.E6 Ω (d4Idx 3) 1) (xCoeff Tag.E6 Ω (d4Idx 3) 2) t.2.2) := by
  rw [xOp_E6_eq, xOp_E6_eq, xOp_E6_eq, triple_expand]

theorem outer_expand_y (a b c : Ω) :
    yOp Tag.E6 Ω (d4Idx 0) a * yOp Tag.E6 Ω (d4Idx 1) b * yOp Tag.E6 Ω (d4Idx 3) c =
      ∑ t : Fin 3 × Fin 3 × Fin 3, (a ^ (t.1 : ℕ) * b ^ (t.2.1 : ℕ) * c ^ (t.2.2 : ℕ)) •
        (quadCoeff (yCoeff Tag.E6 Ω (d4Idx 0) 1) (yCoeff Tag.E6 Ω (d4Idx 0) 2) t.1 *
          quadCoeff (yCoeff Tag.E6 Ω (d4Idx 1) 1) (yCoeff Tag.E6 Ω (d4Idx 1) 2) t.2.1 *
          quadCoeff (yCoeff Tag.E6 Ω (d4Idx 3) 1) (yCoeff Tag.E6 Ω (d4Idx 3) 2) t.2.2) := by
  rw [yOp_E6_eq, yOp_E6_eq, yOp_E6_eq, triple_expand]

theorem outer_expand_x_two [CharP Ω 2] (a b c : Ω) :
    xOp Tag.E6 Ω (d4Idx 0) a * xOp Tag.E6 Ω (d4Idx 1) b * xOp Tag.E6 Ω (d4Idx 3) c =
      ∑ t : Fin 3 × Fin 3 × Fin 3, (a ^ (t.1 : ℕ) * b ^ (t.2.1 : ℕ) * c ^ (t.2.2 : ℕ)) •
        (coeffEnd (R := Ω) 7 t.1 * coeffEnd 8 t.2.1 * coeffEnd 10 t.2.2) := by
  rw [xOp_eq_lab, xOp_eq_lab, xOp_eq_lab, triple_expand]
  rfl

theorem outer_expand_y_two [CharP Ω 2] (a b c : Ω) :
    yOp Tag.E6 Ω (d4Idx 0) a * yOp Tag.E6 Ω (d4Idx 1) b * yOp Tag.E6 Ω (d4Idx 3) c =
      ∑ t : Fin 3 × Fin 3 × Fin 3, (a ^ (t.1 : ℕ) * b ^ (t.2.1 : ℕ) * c ^ (t.2.2 : ℕ)) •
        (coeffEnd (R := Ω) 14 t.1 * coeffEnd 16 t.2.1 * coeffEnd 20 t.2.2) := by
  rw [yOp_eq_lab, yOp_eq_lab, yOp_eq_lab, triple_expand]
  rfl

section Large

variable {M : Type*} [Ring M] [Algebra Ω M]

theorem digits3_swap_injective {q : ℕ} (hq : 3 ≤ q) :
    Function.Injective fun t : Fin 3 × Fin 3 × Fin 3 =>
      (t.1 : ℕ) + q * ((t.2.2 : ℕ) + q * (t.2.1 : ℕ)) := by
  intro t s h
  have := digits3_injective hq (a₁ := (t.1, t.2.2, t.2.1)) (a₂ := (s.1, s.2.2, s.2.1)) h
  simp only [Prod.mk.injEq] at this
  exact Prod.ext this.1 (Prod.ext this.2.2 this.2.1)

theorem commute_coeffs_of_outer {q e : ℕ} (hq : 3 ≤ q) (he : e = 1 ∨ e = 2) {F : Finset Ω}
    (hFc : F.card = q ^ 3) (hF : ∀ a ∈ F, a ^ (q ^ 3) = a) {X : M}
    {C : Fin 3 × Fin 3 × Fin 3 → M}
    (h : ∀ a ∈ F, Commute X (∑ t : Fin 3 × Fin 3 × Fin 3,
      (a ^ (t.1 : ℕ) * (a ^ (q ^ e)) ^ (t.2.1 : ℕ) * (a ^ (q ^ (2 * e))) ^ (t.2.2 : ℕ)) • C t))
    (t : Fin 3 × Fin 3 × Fin 3) : Commute X (C t) := by
  rcases he with rfl | rfl
  · refine commute_of_forall_commute_sum_pow (digits3_injective hq)
      (fun t => hFc ▸ digits3_lt hq t) (fun a ha => ?_) t
    convert h a ha using 3 with s
    rw [← pow_mul, ← pow_mul, ← pow_add, ← pow_add]
    congr 1
    ring
  · refine commute_of_forall_commute_sum_pow (digits3_swap_injective hq)
      (fun t => hFc ▸ digits3_lt hq (t.1, t.2.2, t.2.1)) (fun a ha => ?_) t
    convert h a ha using 3 with s
    have h4 : a ^ (q ^ (2 * 2)) = a ^ q := by
      rw [show 2 * 2 = 3 + 1 by rfl, pow_succ, pow_mul, hF a ha]
    rw [h4, ← pow_mul, ← pow_mul, ← pow_add, ← pow_add]
    congr 1
    ring

end Large

section Small

variable {M : Type*} [Ring M] [Algebra Ω M]

theorem classList_toFinset (e r : ℕ) :
    (classList e r).toFinset = Finset.univ.filter fun t => tripleExp e t % 7 = r := by
  ext t
  simp [classList, mem_tripleList]

theorem sum_classList (e r : ℕ) (C : Fin 3 × Fin 3 × Fin 3 → M) :
    ((classList e r).map C).sum =
      ∑ t ∈ Finset.univ.filter (fun t => tripleExp e t % 7 = r), C t := by
  classical
  rw [← classList_toFinset]
  exact (List.sum_toFinset C (nodup_tripleList.filter _)).symm

theorem sum_pow_tripleExp {a : Ω} (ha : a ^ 7 = 1) (e : ℕ) (C : Fin 3 × Fin 3 × Fin 3 → M) :
    ∑ t : Fin 3 × Fin 3 × Fin 3, a ^ tripleExp e t • C t =
      ∑ r : Fin 7, a ^ (r : ℕ) • ((classList e r).map C).sum := by
  classical
  set g : Fin 3 × Fin 3 × Fin 3 → Fin 7 := fun t => ⟨tripleExp e t % 7, Nat.mod_lt _ (by norm_num)⟩
  rw [← Finset.sum_fiberwise Finset.univ g]
  refine Finset.sum_congr rfl fun r _ => ?_
  rw [sum_classList, Finset.smul_sum]
  have hfilter : (Finset.univ.filter fun t => g t = r) =
      Finset.univ.filter fun t => tripleExp e t % 7 = r := by
    ext t
    simp [g, Fin.ext_iff]
  rw [hfilter]
  refine Finset.sum_congr rfl fun t ht => ?_
  rw [Finset.mem_filter] at ht
  rw [pow_eq_pow_mod (tripleExp e t) ha, ht.2]

theorem commute_classes_of_outer {e : ℕ} {F : Finset Ω} (hFc : F.card = 7)
    (hF : ∀ a ∈ F, a ^ 7 = 1) {X : M} {C : Fin 3 × Fin 3 × Fin 3 → M}
    (h : ∀ a ∈ F, Commute X (∑ t : Fin 3 × Fin 3 × Fin 3,
      (a ^ (t.1 : ℕ) * (a ^ (2 ^ e)) ^ (t.2.1 : ℕ) * (a ^ (2 ^ (2 * e))) ^ (t.2.2 : ℕ)) • C t))
    {r : ℕ} (hr : r < 7) : Commute X ((classList e r).map C).sum := by
  have key := commute_of_forall_commute_sum_pow (n := fun r : Fin 7 => (r : ℕ))
    (fun a b hab => Fin.ext hab) (F := F) (fun r => by rw [hFc]; exact r.2)
    (C := fun r : Fin 7 => ((classList e (r : ℕ)).map C).sum)
    (fun a ha => by
      rw [← sum_pow_tripleExp (hF a ha)]
      convert h a ha using 3 with t
      rw [← pow_mul, ← pow_mul, ← pow_add, ← pow_add, tripleExp]
      congr 1
      ring) ⟨r, hr⟩
  exact key

end Small

theorem natCast_d4Idx_val (k : Fin Tag.D4.rank) : d4Idx k = ⟨(k : ℕ) + 1, by
    have h := k.2
    change (k : ℕ) < 4 at h
    change (k : ℕ) + 1 < 6
    omega⟩ := rfl

theorem e6Commutant_d4Layer [IsAlgClosed Ω] {ℓ d : ℕ} (hℓ : ℓ.Prime) (hd : 1 ≤ d) [CharP Ω ℓ]
    {Fr : Ω →+* Ω} (hFr : ∀ c, Fr c = c ^ (ℓ ^ d)) {e : ℕ} (he : e = 1 ∨ e = 2) :
    e6Commutant (d4Layer Fr e : Set (ModGL Tag.E6 Ω)) =
      e6Commutant (subsystemGroup Tag.E6 Ω d4Support : Set (ModGL Tag.E6 Ω)) := by
  have : Fact ℓ.Prime := ⟨hℓ⟩
  refine Set.Subset.antisymm (fun X hX => ?_) (e6Commutant_anti (d4Layer_le Fr e))
  suffices key : ∀ k : Fin Tag.D4.rank, ∀ c : Ω,
      Commute X (xOp Tag.E6 Ω (d4Idx k) c) ∧ Commute X (yOp Tag.E6 Ω (d4Idx k) c) by
    refine mem_e6Commutant_subsystemGroup (fun i hi c => ?_) (fun i hi c => ?_)
    · obtain ⟨k, rfl⟩ := exists_d4Idx_eq hi
      exact (key k c).1
    · obtain ⟨k, rfl⟩ := exists_d4Idx_eq hi
      exact (key k c).2
  obtain ⟨FK, hFKc, hFK⟩ := exists_finset_pow_eq_self (Ω := Ω) (ℓ := ℓ) (m := d * 3) (by omega)
  rw [pow_mul] at hFKc
  have hFK' : ∀ a ∈ FK, a ^ ((ℓ ^ d) ^ 3) = a := fun a ha => by rw [← pow_mul]; exact (hFK a).1 ha
  by_cases hq : 3 ≤ ℓ ^ d
  · obtain ⟨Fk, hFkc, hFk⟩ := exists_finset_pow_eq_self (Ω := Ω) (ℓ := ℓ) (m := d) (by omega)
    have hk3 : 3 ≤ Fk.card := hFkc ▸ hq
    have hcx := commute_coeffs_of_outer hq he hFKc hFK' (fun a ha => by
      rw [← outer_expand_x]
      exact commute_outerX_of_mem hFr he hX (hFK' a ha))
    have hcy := commute_coeffs_of_outer hq he hFKc hFK' (fun a ha => by
      rw [← outer_expand_y]
      exact commute_outerY_of_mem hFr he hX (hFK' a ha))
    have hmid : ∀ b ∈ Fk, Commute X (xOp Tag.E6 Ω (d4Idx 2) b) ∧
        Commute X (yOp Tag.E6 Ω (d4Idx 2) b) := fun b hb =>
      commute_middle_of_mem hFr he hX ((hFk b).1 hb)
    intro k c
    fin_cases k
    · have a1 := hcx (1, 0, 0)
      have a2 := hcx (2, 0, 0)
      have b1 := hcy (1, 0, 0)
      have b2 := hcy (2, 0, 0)
      simp only [quadCoeff, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        mul_one] at a1 a2 b1 b2
      rw [xOp_E6_eq, yOp_E6_eq]
      exact ⟨commute_one_add_of_commute a1 a2 c, commute_one_add_of_commute b1 b2 c⟩
    · have a1 := hcx (0, 1, 0)
      have a2 := hcx (0, 2, 0)
      have b1 := hcy (0, 1, 0)
      have b2 := hcy (0, 2, 0)
      simp only [quadCoeff, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        mul_one, one_mul] at a1 a2 b1 b2
      rw [xOp_E6_eq, yOp_E6_eq]
      exact ⟨commute_one_add_of_commute a1 a2 c, commute_one_add_of_commute b1 b2 c⟩
    · exact ⟨commute_xOp_of_three_le_card hk3 (fun b hb => (hmid b hb).1) c,
        commute_yOp_of_three_le_card hk3 (fun b hb => (hmid b hb).2) c⟩
    · have a1 := hcx (0, 0, 1)
      have a2 := hcx (0, 0, 2)
      have b1 := hcy (0, 0, 1)
      have b2 := hcy (0, 0, 2)
      simp only [quadCoeff, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        one_mul] at a1 a2 b1 b2
      rw [xOp_E6_eq, yOp_E6_eq]
      exact ⟨commute_one_add_of_commute a1 a2 c, commute_one_add_of_commute b1 b2 c⟩
  ·
    classical
    have h2 : ℓ ^ d = 2 := by
      have h1 : 2 ≤ ℓ ^ d := le_trans hℓ.two_le (Nat.le_self_pow (by omega) ℓ)
      omega
    have hℓ2 := two_of_prime_pow_eq_two hℓ hd h2
    subst hℓ2
    have : CharP Ω 2 := inferInstance
    rw [h2] at hFr hFKc hFK'
    set Fs := FK.erase 0 with hFs
    have h0 : (0 : Ω) ∈ FK := (hFK 0).2 (zero_pow (pow_ne_zero _ two_ne_zero))
    have hFsc : Fs.card = 7 := by
      rw [hFs, Finset.card_erase_of_mem h0, hFKc]
      norm_num
    have hFs7 : ∀ a ∈ Fs, a ^ 7 = 1 := fun a ha => by
      obtain ⟨ha0, haK⟩ := Finset.mem_erase.1 ha
      have h8 : a ^ (7 + 1) = a := by simpa using hFK' a haK
      rw [pow_succ] at h8
      exact mul_right_cancel₀ ha0 (h8.trans (one_mul a).symm)
    have hFs8 : ∀ a ∈ Fs, a ^ (2 ^ 3) = a := fun a ha => hFK' a (Finset.mem_of_mem_erase ha)
    have hP : ∀ r < 7, Commute X (classEnd (R := Ω) 7 8 10 e r) := fun r hr =>
      commute_classes_of_outer hFsc hFs7 (fun a ha => by
        rw [← outer_expand_x_two]
        exact commute_outerX_of_mem hFr he hX (hFs8 a ha)) hr
    have hQ : ∀ r < 7, Commute X (classEnd (R := Ω) 14 16 20 e r) := fun r hr =>
      commute_classes_of_outer hFsc hFs7 (fun a ha => by
        rw [← outer_expand_y_two]
        exact commute_outerY_of_mem hFr he hX (hFs8 a ha)) hr
    obtain ⟨m1, m2⟩ := commute_middle_of_mem hFr he hX (one_pow 2)
    rw [xOp_eq_lab, one_smul, one_pow, one_smul, add_assoc] at m1
    rw [yOp_eq_lab, one_smul, one_pow, one_smul, add_assoc] at m2
    have hM₁ := commute_of_commute_one_add m1
    have hM₂ := commute_of_commute_one_add m2
    intro k c
    rcases he with rfl | rfl
    · exact commute_of_d4Cert d4LettersOK_one d4TargetsOK_one hP hQ hM₁ hM₂ k k.2 c
    · exact commute_of_d4Cert d4LettersOK_two d4TargetsOK_two hP hQ hM₁ hM₂ k k.2 c

theorem simpleRootSL2_mem_d4Layer {q : ℕ} {Fr : Ω →+* Ω} (hFr : ∀ c, Fr c = c ^ q) {e : ℕ}
    (he : e = 1 ∨ e = 2) {k : Type} [Field k] (ι : k →+* Ω) (hι : ∀ b, ι b ^ q = ι b)
    (A : SL(2, k)) :
    simpleRootSL2 Tag.E6 Ω (d4Idx 2) (Matrix.SpecialLinearGroup.map ι A) ∈ d4Layer Fr e := by
  have hT : (d4Layer Fr e).comap ((simpleRootSL2 Tag.E6 Ω (d4Idx 2)).comp
      (Matrix.SpecialLinearGroup.map ι)) = ⊤ := by
    refine eq_top_iff.2 ?_
    rw [← (CFSG.LocalAnalysis.ComponentInitial.sl2_closure_upper_lower :
      Subgroup.closure (Set.range (uSL (K := k)) ∪ Set.range vSL) = ⊤), Subgroup.closure_le]
    rintro _ (⟨b, rfl⟩ | ⟨b, rfl⟩)
    · change simpleRootSL2 Tag.E6 Ω (d4Idx 2) (Matrix.SpecialLinearGroup.map ι (uSL b)) ∈
        d4Layer Fr e
      rw [map_uSL, simpleRootSL2_uSL]
      exact ⟨_, (d4Middle_mem_d4ThetaFixed hFr he (hι b)).1, rfl⟩
    · change simpleRootSL2 Tag.E6 Ω (d4Idx 2) (Matrix.SpecialLinearGroup.map ι (vSL b)) ∈
        d4Layer Fr e
      rw [map_vSL, simpleRootSL2_vSL]
      exact ⟨_, (d4Middle_mem_d4ThetaFixed hFr he (hι b)).2, rfl⟩
  have hA : A ∈ (d4Layer Fr e).comap ((simpleRootSL2 Tag.E6 Ω (d4Idx 2)).comp
      (Matrix.SpecialLinearGroup.map ι)) := hT ▸ Subgroup.mem_top A
  exact hA

end CFSG.RankThree.Chevalley
