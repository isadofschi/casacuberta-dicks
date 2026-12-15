/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/LargeReeInvolutionCentralizersRankOne.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroups
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.Native
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.NativeRoots
public import CFSG.LieType.Chevalley.PinnedBridge
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylInversion
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.FixedTwoCellParabolics
public import CFSG.LieType.Ree.FixedWeylData
public import CFSG.LieType.Ree.FixedWeylStructure
public import CFSG.LieType.Ree.LargeReeA1Pair
public import CFSG.LieType.Ree.LargeReeTorusExponents
public import CFSG.LieType.Ree.LargeReeTorusRootForms
public import CFSG.LieType.Ree.LocalBlockSylowAction
public import CFSG.LieType.Ree.ReeHolds
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.RelWeylRee
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Ree.SuzukiOrder
public import CFSG.LieType.Ree.SuzukiPerfect
public import CFSG.LieType.Ree.SuzukiSimple
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LinearAlgebra.LinearGroups.ProjectiveSimple
public import CFSG.LinearAlgebra.SL2MinimalFaithfulMatrix
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.SectionRank.LargeRee.Blocks
public import CFSG.LocalAnalysis.SectionRank.LargeRee.RankOneData
public import CFSG.LocalAnalysis.SectionRank.LargeRee.Suzuki
public import CFSG.LocalAnalysis.SectionRank.LargeRee.Torus
public import CFSG.LocalAnalysis.SectionRank.LargeRee.Weyl
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.PSL2Facts.Even
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.Algebra.ZMod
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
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
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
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
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.Geometry.Euclidean.Volume.Basic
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
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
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
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.SelbergSieve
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
public import Mathlib.RingTheory.Henselian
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
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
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
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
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

namespace CFSG.LieType.Ree.LargeReeInvolution

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley ReeTag
open CFSG.LieType.Ree.LargeReeCover (pairedTorusHom pairedTorusHom_apply f4i)

variable (K : Type) [Field K] [Finite K] [CharP K F4.prime] (a : ℕ)

@[expose] def rankOneTorusOne
    : Subgroup (ModGL F4.tag K) :=
  (pairedTorusHom a (f4i 0) (f4i 3)).range

@[expose] def rankOneTorusTwo
    : Subgroup (ModGL F4.tag K) :=
  (pairedTorusHom a (f4i 1) (f4i 2)).range

@[expose] def rankOneGroupOne
    : Subgroup (ModGL F4.tag K) :=
  Subgroup.closure ((F4.reeFixedOrbitUnipotent K a ⟨0, by decide⟩ : Set (ModGL F4.tag K)) ∪
    (rankOneTorusOne K a : Set (ModGL F4.tag K)) ∪
      {canonicalRep (coxeterSystem F4.tag) K (F4.fixedOrbitElement ⟨0, by decide⟩)})

@[expose] def rankOneGroupTwo
    : Subgroup (ModGL F4.tag K) :=
  Subgroup.closure ((F4.reeFixedOrbitUnipotent K a ⟨1, by decide⟩ : Set (ModGL F4.tag K)) ∪
    (rankOneTorusTwo K a : Set (ModGL F4.tag K)) ∪
      {canonicalRep (coxeterSystem F4.tag) K (F4.fixedOrbitElement ⟨1, by decide⟩)})

variable {K a}

omit [Finite K] in
theorem pairedTorusHom_eq_largeReeA1Hom
    (u : Kˣ) :
    pairedTorusHom a (f4i 0) (f4i 3) u = largeReeA1Hom K a (HSL u) := by
  rw [pairedTorusHom_apply, largeReeA1Hom_HSL]
  congr 2

theorem rankOneGroupOne_eq_range
    (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    rankOneGroupOne K a = (largeReeA1Hom K a).range := by
  have hrange := largeReeA1Hom_range (K := K) (a := a) hK
  have hn : canonicalRep (coxeterSystem F4.tag) K (F4.fixedOrbitElement ⟨0, by decide⟩) ∈
      rankOneGroupOne K a := Subgroup.subset_closure (.inr rfl)
  apply le_antisymm
  · rw [rankOneGroupOne, Subgroup.closure_le]
    rintro g ((hg | ⟨u, rfl⟩) | rfl)
    · rw [SetLike.mem_coe, hrange]
      exact Subgroup.mem_sup_left hg
    · exact ⟨HSL u, (pairedTorusHom_eq_largeReeA1Hom u).symm⟩
    · exact ⟨WSL, by rw [largeReeA1Hom_WSL, canonicalRep_F4_fixedOrbitElement_zero]⟩
  · rw [hrange, largeReeA1M]
    refine sup_le (fun g hg => Subgroup.subset_closure (.inl (.inl hg))) ?_
    have hY : largeReeA1Y K a = (F4.reeFixedOrbitUnipotent K a ⟨0, by decide⟩).map
        (MulAut.conj (canonicalRep (coxeterSystem F4.tag) K
          (F4.fixedOrbitElement ⟨0, by decide⟩))).toMonoidHom :=
      (map_conj_reeFixedOrbitUnipotent _).symm
    rw [hY]
    rintro _ ⟨x, hx, rfl⟩
    have hx' : x ∈ rankOneGroupOne K a := Subgroup.subset_closure (.inl (.inl hx))
    exact mul_mem (mul_mem hn hx') (inv_mem hn)

omit [Finite K] in
theorem largeReeA1Hom_injective
    : Function.Injective (largeReeA1Hom K a) :=
  (injective_iff_map_eq_one _).2 fun _ hg => eq_one_of_largeReeA1Hom_eq_one a hg

variable (K a) in
@[expose] def rankOneEquivSL
    (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    SL2 K ≃* rankOneGroupOne K a :=
  (MonoidHom.ofInjective largeReeA1Hom_injective).trans
    (MulEquiv.subgroupCongr (rankOneGroupOne_eq_range hK).symm)

theorem coe_rankOneEquivSL
    (hK : Nat.card K = 2 ^ (2 * a + 1)) (g : SL2 K) :
    (rankOneEquivSL K a hK g : ModGL F4.tag K) = largeReeA1Hom K a g :=
  rfl

theorem card_rankOneGroupOne
    (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    Nat.card (rankOneGroupOne K a) = 2 ^ (2 * a + 1) * ((2 ^ (2 * a + 1)) ^ 2 - 1) := by
  rw [← Nat.card_congr (rankOneEquivSL K a hK).toEquiv,
    CFSG.SL2MinimalFaithful.card_specialLinearGroup_fin_two, hK]

omit [Finite K] in
theorem exists_SL2_mul_ne_mul : ∃ x y : SL2 K, x * y ≠ y * x := by
  have : CharP K 2 := ‹CharP K F4.prime›
  refine ⟨uSL 1, vSL 1, fun h => ?_⟩
  have h00 := congrArg (fun g : SL2 K => (g : Matrix (Fin 2) (Fin 2) K) 0 0) h
  change ((uSL 1 : SL2 K) * (vSL 1 : SL2 K) : Matrix (Fin 2) (Fin 2) K) 0 0 =
    ((vSL 1 : SL2 K) * (uSL 1 : SL2 K) : Matrix (Fin 2) (Fin 2) K) 0 0 at h00
  simp [uSL, vSL, Matrix.mul_apply, Fin.sum_univ_two] at h00

theorem isSimpleGroup_SL2 (ha : 1 ≤ a) (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    IsSimpleGroup (SL2 K) := by
  have : CharP K 2 := ‹CharP K F4.prime›
  have := Fintype.ofFinite K
  have h4 : ∃ s : Finset K, s.card = 4 := by
    have hle : 4 ≤ (Finset.univ : Finset K).card := by
      rw [Finset.card_univ, ← Nat.card_eq_fintype_card, hK]
      calc 4 = 2 ^ 2 := by norm_num
        _ ≤ 2 ^ (2 * a + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    obtain ⟨s, -, hs⟩ := Finset.exists_subset_card_eq hle
    exact ⟨s, hs⟩
  obtain ⟨-, hsimple, -⟩ :=
    CFSG.LinearGroups.linear_projective_simple (K := K) (n := 2) le_rfl (Or.inr h4)
  exact (CFSG.Walter.psl2MulEquivSL2OfCharTwo (K := K)).symm.isSimpleGroup

theorem isSimpleGroup_rankOneGroupOne
    (ha : 1 ≤ a) (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    IsSimpleGroup (rankOneGroupOne K a) ∧ ∃ x y : rankOneGroupOne K a, x * y ≠ y * x := by
  have := isSimpleGroup_SL2 ha hK
  refine ⟨(rankOneEquivSL K a hK).symm.isSimpleGroup, ?_⟩
  obtain ⟨x, y, hxy⟩ := exists_SL2_mul_ne_mul (K := K)
  refine ⟨rankOneEquivSL K a hK x, rankOneEquivSL K a hK y, fun h => hxy ?_⟩
  rw [← map_mul, ← map_mul] at h
  exact (rankOneEquivSL K a hK).injective h

variable (K a) in
abbrev reeFixedEmb :
    reeFixed F4 K a →* ModGL F4.tag K :=
  (adjointGroup F4.tag K).subtype.comp (reeFixed F4 K a).subtype

theorem reeFixedEmb_injective :
    Function.Injective (reeFixedEmb K a) :=
  Subtype.val_injective.comp Subtype.val_injective

theorem map_reeFixed_eq_reeGamma :
    (reeFixed F4 K a).map (adjointGroup F4.tag K).subtype = F4.reeGamma K a := by
  rw [reeGamma_eq_reeFixedGroup, reeFixedGroup_eq_map_reeFixed]

omit [Finite K] [CharP K F4.prime] in
theorem map_Uminus_eq_rootSpan
    (w : WeylGroup F4.tag) :
    (Uminus F4.tag K w).map (adjointGroup F4.tag K).subtype =
      rootSpan F4.tag K (inversionSet w) := by
  apply le_antisymm
  · rw [Uminus, Subgroup.map_iSup]
    refine iSup_le fun α => ?_
    rw [Subgroup.map_iSup]
    refine iSup_le fun hα => ?_
    rw [nativeRootSubgroups_X, ← (rootOperatorFamily F4.tag).subgroupOf_rootSubgroup_eq K α,
      Subgroup.subgroupOf_map_subtype]
    refine inf_le_left.trans ?_
    exact le_iSup₂ (f := fun β (_ : β ∈ inversionSet w) => rootSubgroup F4.tag K β) α.1
      ⟨α.2, hα.1, (w • α).2, by rw [← coe_smul_root]; exact hα.2⟩
  · refine iSup₂_le fun β hβ => ?_
    have hle : rootSubgroup F4.tag K β ≤ adjointGroup F4.tag K := rootSubgroup_le_adjointGroup β
    have e : rootSubgroup F4.tag K β =
        ((rootOperatorFamily F4.tag).rootSubgroup K ⟨β, hβ.1⟩).map
          (adjointGroup F4.tag K).subtype := by
      rw [← (rootOperatorFamily F4.tag).subgroupOf_rootSubgroup_eq K ⟨β, hβ.1⟩,
        Subgroup.subgroupOf_map_subtype, inf_eq_left.2 hle]
    rw [e]
    refine Subgroup.map_mono ?_
    rw [Uminus, ← nativeRootSubgroups_X]
    exact le_iSup₂ (f := fun (α : Root F4.tag) (_ : 0 < height α.1 ∧ height (w • α).1 < 0) =>
      (nativeRootSubgroups F4.tag K).X α) ⟨β, hβ.1⟩
      ⟨hβ.2.1, by rw [coe_smul_root]; exact hβ.2.2.2⟩

omit [Field K] [Finite K] [CharP K F4.prime] in
theorem inversionSet_fixedOrbitElement
    (j : Fin F4.fixedOrbitCount) :
    inversionSet (F4.fixedOrbitElement j) = F4.fixedOrbitRoots j := by
  refine Set.Subset.antisymm (inversionSet_fixedOrbitElement_subset j) fun α hα => ?_
  obtain ⟨hr, hp, -⟩ := mem_fixedOrbitRoots_iff.1 hα
  exact ⟨hr, hp, CFSG.LieType.Chevalley.IsRoot.smul hr _, height_fixedOrbitElement_smul_neg hα⟩

theorem map_blockX_one :
    (CFSG.SectionRank.LargeRee.blockX (K := K) a 1).map (reeFixedEmb K a) =
      F4.reeFixedOrbitUnipotent K a ⟨1, by decide⟩ := by
  have hw : ((CFSG.SectionRank.LargeRee.blockGen 1 : F4.relWeylRee) : WeylGroup F4.tag) =
      F4.fixedOrbitElement ⟨1, by decide⟩ := by
    rw [CFSG.SectionRank.LargeRee.coe_blockGen_one, blockElt_eq]
    rfl
  rw [CFSG.SectionRank.LargeRee.blockX, CFSG.SectionRank.LargeRee.UminusFixed, hw,
    reeFixedEmb, ← Subgroup.map_map, Subgroup.map_comap_eq, Subgroup.range_subtype,
    Subgroup.map_inf_eq _ _ _ Subtype.val_injective, map_Uminus_eq_rootSpan,
    map_reeFixed_eq_reeGamma, inversionSet_fixedOrbitElement, reeFixedOrbitUnipotent]
  exact inf_comm _ _

theorem map_blockT_one
    (hK : Nat.card K = F4.prime ^ (2 * a + 1)) :
    (CFSG.SectionRank.LargeRee.blockT a hK 1).map (reeFixedEmb K a) = rankOneTorusTwo K a := by
  rw [CFSG.SectionRank.LargeRee.blockT_one, CFSG.SectionRank.LargeRee.reeTorusSub,
    MonoidHom.map_range, rankOneTorusTwo]
  congr 1

theorem reeFixedEmb_relNrepHom_one :
    reeFixedEmb K a (CFSG.SectionRank.LargeRee.relNrepHom K a
        (CFSG.SectionRank.LargeRee.blockGen 1)) =
      canonicalRep (coxeterSystem F4.tag) K (F4.fixedOrbitElement ⟨1, by decide⟩) := by
  change ((CFSG.SectionRank.LargeRee.relNrepHom K a (CFSG.SectionRank.LargeRee.blockGen 1) :
    adjointGroup F4.tag K) : ModGL F4.tag K) = _
  rw [CFSG.SectionRank.LargeRee.coe_relNrepHom_blockGen_one, blockElt_eq]
  rfl

theorem rankOneGroupTwo_eq_map
    (hK : Nat.card K = F4.prime ^ (2 * a + 1)) :
    rankOneGroupTwo K a = (CFSG.SectionRank.LargeRee.r2 K a hK).map (reeFixedEmb K a) := by
  rw [CFSG.SectionRank.LargeRee.r2, MonoidHom.map_closure, Set.image_union, Set.image_union,
    Set.image_singleton, ← Subgroup.coe_map, ← Subgroup.coe_map, map_blockX_one,
    map_blockT_one hK, reeFixedEmb_relNrepHom_one, rankOneGroupTwo]

variable (K a) in
@[expose] def rankOneEquivSuzuki
    (ha : 1 ≤ a) (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    rankOneGroupTwo K a ≃* CFSG.Blueprint.suzukiGroup a K :=
  (MulEquiv.subgroupCongr (rankOneGroupTwo_eq_map hK)).trans
    ((Subgroup.equivMapOfInjective _ _ reeFixedEmb_injective).symm.trans
      (CFSG.SectionRank.LargeRee.r2EquivSuzuki K a hK ha))

theorem card_rankOneGroupTwo
    (ha : 1 ≤ a) (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    Nat.card (rankOneGroupTwo K a) =
      (2 ^ (2 * a + 1)) ^ 2 * (2 ^ (2 * a + 1) - 1) * ((2 ^ (2 * a + 1)) ^ 2 + 1) := by
  rw [Nat.card_congr (rankOneEquivSuzuki K a ha hK).toEquiv, suzuki_order hK]

theorem exists_mul_ne_mul_of_commutator_eq_top {G : Type*} [Group G] [Nontrivial G]
    (h : commutator G = ⊤) : ∃ x y : G, x * y ≠ y * x := by
  by_contra hcomm
  push Not at hcomm
  have hbot : commutator G = ⊥ := by
    rw [commutator, eq_bot_iff, Subgroup.commutator_le]
    intro x _ y _
    rw [Subgroup.mem_bot, commutatorElement_eq_one_iff_mul_comm]
    exact hcomm x y
  obtain ⟨g, hg⟩ := exists_ne (1 : G)
  have hg' : g ∈ commutator G := h ▸ Subgroup.mem_top g
  rw [hbot, Subgroup.mem_bot] at hg'
  exact hg hg'

theorem isSimpleGroup_rankOneGroupTwo
    (ha : 1 ≤ a) (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    IsSimpleGroup (rankOneGroupTwo K a) ∧ ∃ x y : rankOneGroupTwo K a, x * y ≠ y * x := by
  obtain ⟨-, hnt, hs⟩ := suzuki_simple ha hK
  refine ⟨(rankOneEquivSuzuki K a ha hK).isSimpleGroup, ?_⟩
  obtain ⟨x, y, hxy⟩ := exists_mul_ne_mul_of_commutator_eq_top (suzuki_perfect ha hK).1
  set e := (rankOneEquivSuzuki K a ha hK).symm
  refine ⟨e x, e y, fun h => hxy ?_⟩
  rw [← map_mul, ← map_mul] at h
  exact e.injective h

end CFSG.LieType.Ree.LargeReeInvolution
