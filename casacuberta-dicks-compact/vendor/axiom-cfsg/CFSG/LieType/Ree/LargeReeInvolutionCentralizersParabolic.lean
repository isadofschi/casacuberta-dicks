/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/LargeReeInvolutionCentralizersParabolic.lean`.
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
public import CFSG.Blueprint.ChevalleyRootGroups
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.Native
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.NativeRoots
public import CFSG.LieType.Chevalley.OppositeBorel
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.PinnedBridge
public import CFSG.LieType.Chevalley.PositiveRootCollection
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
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
public import CFSG.LieType.Ree.LargeReeInvolutionCentralizersRankOne
public import CFSG.LieType.Ree.ReePerfect
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.RelWeylRee
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.RootSystem.Positivity
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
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
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.SectionRank.LargeRee.Blocks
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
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

section Bridge

variable {τ : Tag} {K : Type} [Field K]

theorem map_iSup_nativeRootSubgroups
    (P : Root τ → Prop) :
    (⨆ (α : Root τ) (_ : P α), (nativeRootSubgroups τ K).X α).map (adjointGroup τ K).subtype =
      rootSpan τ K {β | ∃ h : IsRoot τ β, P ⟨β, h⟩} := by
  apply le_antisymm
  · rw [Subgroup.map_iSup]
    refine iSup_le fun α => ?_
    rw [Subgroup.map_iSup]
    refine iSup_le fun hα => ?_
    rw [nativeRootSubgroups_X, ← (rootOperatorFamily τ).subgroupOf_rootSubgroup_eq K α,
      Subgroup.subgroupOf_map_subtype]
    exact inf_le_left.trans (le_iSup₂ (f := fun β (_ : β ∈ {β | ∃ h : IsRoot τ β, P ⟨β, h⟩}) =>
      rootSubgroup τ K β) α.1 ⟨α.2, hα⟩)
  · refine iSup₂_le fun β ⟨hβ, hP⟩ => ?_
    have hle : rootSubgroup τ K β ≤ adjointGroup τ K := rootSubgroup_le_adjointGroup β
    have e : rootSubgroup τ K β =
        ((rootOperatorFamily τ).rootSubgroup K ⟨β, hβ⟩).map (adjointGroup τ K).subtype := by
      rw [← (rootOperatorFamily τ).subgroupOf_rootSubgroup_eq K ⟨β, hβ⟩,
        Subgroup.subgroupOf_map_subtype, inf_eq_left.2 hle]
    rw [e]
    refine Subgroup.map_mono ?_
    rw [← nativeRootSubgroups_X]
    exact le_iSup₂ (f := fun (α : Root τ) (_ : P α) => (nativeRootSubgroups τ K).X α) ⟨β, hβ⟩ hP

theorem map_Uplus_eq_rootSpan
    (w : WeylGroup τ) :
    (Uplus τ K w).map (adjointGroup τ K).subtype =
      rootSpan τ K {β | IsRoot τ β ∧ 0 < height β ∧ 0 < height (w • β)} := by
  rw [Uplus, map_iSup_nativeRootSubgroups]
  congr 1
  ext β
  simp only [Set.mem_ofPred_eq, coe_smul_root]
  exact ⟨fun ⟨h, h1, h2⟩ => ⟨h, h1, h2⟩, fun ⟨h, h1, h2⟩ => ⟨h, h1, h2⟩⟩

theorem map_nativeU_eq_posUnipotent
    [Finite K] :
    (nativeData τ K).U.map (adjointGroup τ K).subtype = posUnipotent τ K := by
  change (⨆ (α : Root τ) (_ : 0 < height α.1), (nativeRootSubgroups τ K).X α).map _ = _
  rw [map_iSup_nativeRootSubgroups]
  congr 1
  ext β
  exact ⟨fun ⟨h, h1⟩ => ⟨h, h1⟩, fun ⟨h, h1⟩ => ⟨h, h1⟩⟩

end Bridge

variable {K : Type} [Field K] [Finite K] [CharP K F4.prime] {a : ℕ}

omit [Field K] [Finite K] [CharP K F4.prime] in
theorem fixedOrbitComplementRoots_eq_setOf
    (j : Fin F4.fixedOrbitCount) :
    F4.fixedOrbitComplementRoots j =
      {β | IsRoot F4.tag β ∧ 0 < height β ∧ 0 < height (F4.fixedOrbitElement j • β)} := by
  ext β
  constructor
  · intro hβ
    obtain ⟨hr, hp, -⟩ := mem_fixedOrbitComplementRoots_iff.1 hβ
    refine ⟨hr, hp, ?_⟩
    have h := smul_mem_fixedOrbitComplementRoots hβ
    exact (mem_fixedOrbitComplementRoots_iff.1 h).2.1
  · rintro ⟨hr, hp, hw⟩
    rw [fixedOrbitComplementRoots_eq]
    refine ⟨⟨hr, hp⟩, fun hE => ?_⟩
    have := height_fixedOrbitElement_smul_neg hE
    omega

theorem coe_blockGen_eq
    (j : Fin F4.fixedOrbitCount) :
    ((CFSG.SectionRank.LargeRee.blockGen ⟨j.1, j.2⟩ : F4.relWeylRee) : WeylGroup F4.tag) =
      F4.fixedOrbitElement j := by
  obtain ⟨j, hj⟩ := j
  change j < 2 at hj
  interval_cases j
  · rw [CFSG.SectionRank.LargeRee.coe_blockGen, blockElt_eq]
    rfl
  · rw [CFSG.SectionRank.LargeRee.coe_blockGen, blockElt_eq]
    rfl

theorem map_UplusFixed
    (j : Fin F4.fixedOrbitCount) :
    (CFSG.SectionRank.LargeRee.UplusFixed F4 K a
        (CFSG.SectionRank.LargeRee.blockGen ⟨j.1, j.2⟩ : WeylGroup F4.tag)).map
          (reeFixedEmb K a) = F4.reeFixedOrbitComplementUnipotent K a j := by
  rw [CFSG.SectionRank.LargeRee.UplusFixed, coe_blockGen_eq, reeFixedEmb, ← Subgroup.map_map,
    Subgroup.map_comap_eq, Subgroup.range_subtype,
    Subgroup.map_inf_eq _ _ _ Subtype.val_injective, map_Uplus_eq_rootSpan,
    map_reeFixed_eq_reeGamma, ← fixedOrbitComplementRoots_eq_setOf,
    reeFixedOrbitComplementUnipotent]
  exact inf_comm _ _

theorem map_UminusFixed
    (j : Fin F4.fixedOrbitCount) :
    (CFSG.SectionRank.LargeRee.UminusFixed F4 K a
        (CFSG.SectionRank.LargeRee.blockGen ⟨j.1, j.2⟩ : WeylGroup F4.tag)).map
          (reeFixedEmb K a) = F4.reeFixedOrbitUnipotent K a j := by
  rw [CFSG.SectionRank.LargeRee.UminusFixed, coe_blockGen_eq, reeFixedEmb, ← Subgroup.map_map,
    Subgroup.map_comap_eq, Subgroup.range_subtype,
    Subgroup.map_inf_eq _ _ _ Subtype.val_injective, map_Uminus_eq_rootSpan,
    map_reeFixed_eq_reeGamma, inversionSet_fixedOrbitElement, reeFixedOrbitUnipotent]
  exact inf_comm _ _

theorem map_reeUnipPart :
    (reeUnipPart F4 K a).map (reeFixedEmb K a) =
    F4.reeFixedPosUnipotent K a := by
  rw [reeUnipPart, reeFixedEmb, ← Subgroup.map_map, Subgroup.map_comap_eq,
    Subgroup.range_subtype, Subgroup.map_inf_eq _ _ _ Subtype.val_injective,
    map_nativeU_eq_posUnipotent, map_reeFixed_eq_reeGamma, reeFixedPosUnipotent]
  exact inf_comm _ _

theorem exists_mul_eq_of_mem_reeFixedPosUnipotent
    (j : Fin F4.fixedOrbitCount)
    {u : ModGL F4.tag K} (hu : u ∈ F4.reeFixedPosUnipotent K a) :
    ∃ v ∈ F4.reeFixedOrbitComplementUnipotent K a j,
      ∃ x ∈ F4.reeFixedOrbitUnipotent K a j, v * x = u := by
  rw [← map_reeUnipPart] at hu
  obtain ⟨u', hu', rfl⟩ := hu
  obtain ⟨v, hv, x, hx, rfl⟩ :=
    CFSG.SectionRank.LargeRee.exists_mem_UplusFixed_blockGen_mem_UminusFixed ⟨j.1, j.2⟩ hu'
  refine ⟨reeFixedEmb K a v, ?_, reeFixedEmb K a x, ?_, (map_mul _ _ _).symm⟩
  · rw [← map_UplusFixed]
    exact ⟨v, hv, rfl⟩
  · rw [← map_UminusFixed]
    exact ⟨x, hx, rfl⟩

theorem reeFixedOrbitComplementUnipotent_inf_reeFixedOrbitUnipotent
    (j : Fin F4.fixedOrbitCount) :
    F4.reeFixedOrbitComplementUnipotent K a j ⊓ F4.reeFixedOrbitUnipotent K a j = ⊥ := by
  rw [← map_UplusFixed, ← map_UminusFixed,
    ← Subgroup.map_inf_eq _ _ _ reeFixedEmb_injective,
    CFSG.SectionRank.LargeRee.UplusFixed_inf_UminusFixed, Subgroup.map_bot]

theorem eq_of_mul_eq_mul_complement
    (j : Fin F4.fixedOrbitCount) {v v' x x' : ModGL F4.tag K}
    (hv : v ∈ F4.reeFixedOrbitComplementUnipotent K a j)
    (hv' : v' ∈ F4.reeFixedOrbitComplementUnipotent K a j)
    (hx : x ∈ F4.reeFixedOrbitUnipotent K a j) (hx' : x' ∈ F4.reeFixedOrbitUnipotent K a j)
    (h : v * x = v' * x') : v = v' ∧ x = x' := by
  have e : v'⁻¹ * v = x' * x⁻¹ := by
    rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, ← h, mul_inv_cancel_right]
  have hm : v'⁻¹ * v ∈ F4.reeFixedOrbitComplementUnipotent K a j ⊓
      F4.reeFixedOrbitUnipotent K a j :=
    Subgroup.mem_inf.2 ⟨mul_mem (inv_mem hv') hv, e ▸ mul_mem hx' (inv_mem hx)⟩
  rw [reeFixedOrbitComplementUnipotent_inf_reeFixedOrbitUnipotent, Subgroup.mem_bot] at hm
  have h1 : v = v' := (inv_mul_eq_one.1 hm).symm
  refine ⟨h1, ?_⟩
  rw [h1] at h
  exact mul_left_cancel h

omit [Field K] [Finite K] [CharP K F4.prime] in
theorem fixedOrbitComplementRoots_absorbs
    (j : Fin F4.fixedOrbitCount) :
    ∀ α, IsRoot F4.tag α ∧ 0 < height α → ∀ β ∈ F4.fixedOrbitComplementRoots j, ∀ m n : ℕ,
      1 ≤ m → 1 ≤ n → IsRoot F4.tag (m • α + n • β) →
        m • α + n • β ∈ F4.fixedOrbitComplementRoots j := by
  intro α ⟨hα, hαp⟩ β hβ m n hm hn hr
  obtain ⟨hβr, hβp, i, hi, hβi⟩ := mem_fixedOrbitComplementRoots_iff.1 hβ
  have hnonneg : ∀ {γ : Fin F4.tag.rank → ℤ}, IsRoot F4.tag γ → 0 < height γ → ∀ k, 0 ≤ γ k := by
    intro γ hγ hγp
    rcases hγ.nonneg_or_nonpos with h | h
    · exact h
    · exfalso
      have : height γ ≤ 0 := Finset.sum_nonpos fun k _ => h k
      omega
  have hβi' : 0 < β i := lt_of_le_of_ne (hnonneg hβr hβp i) (Ne.symm hβi)
  have hαi := hnonneg hα hαp i
  refine mem_fixedOrbitComplementRoots_iff.2 ⟨hr, ?_, i, hi, ?_⟩
  · rw [height_nsmul_add_nsmul]
    have : (1 : ℤ) ≤ m := by exact_mod_cast hm
    have : (1 : ℤ) ≤ n := by exact_mod_cast hn
    nlinarith
  · rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply, nsmul_eq_mul, nsmul_eq_mul]
    have : (1 : ℤ) ≤ n := by exact_mod_cast hn
    have : (0 : ℤ) ≤ m := by exact_mod_cast Nat.zero_le m
    nlinarith

theorem reeFixedOrbitComplementUnipotent_le
    (j : Fin F4.fixedOrbitCount) :
    F4.reeFixedOrbitComplementUnipotent K a j ≤ F4.reeFixedPosUnipotent K a :=
  inf_le_inf_right _ (rootSpan_le_posUnipotent fun _ hα =>
    ⟨(mem_fixedOrbitComplementRoots_iff.1 hα).1, (mem_fixedOrbitComplementRoots_iff.1 hα).2.1⟩)

theorem reeFixedOrbitUnipotent_le
    (j : Fin F4.fixedOrbitCount) :
    F4.reeFixedOrbitUnipotent K a j ≤ F4.reeFixedPosUnipotent K a :=
  inf_le_inf_right _ (rootSpan_le_posUnipotent (fixedOrbitRoots_subset j))

theorem reeFixedPosUnipotent_le_normalizer
    (j : Fin F4.fixedOrbitCount) :
    F4.reeFixedPosUnipotent K a ≤
      Subgroup.normalizer (F4.reeFixedOrbitComplementUnipotent K a j : Set (ModGL F4.tag K)) :=
  fun _ hu => Subgroup.inf_normalizer_le_normalizer_inf (Subgroup.mem_inf.2
    ⟨posUnipotent_le_normalizer_of_absorbs (fun _ hα =>
        ⟨(mem_fixedOrbitComplementRoots_iff.1 hα).1, (mem_fixedOrbitComplementRoots_iff.1 hα).2.1⟩)
      (fixedOrbitComplementRoots_absorbs j) (Subgroup.mem_inf.1 hu).1,
      Subgroup.le_normalizer (Subgroup.mem_inf.1 hu).2⟩)

theorem reeFixedOrbitComplementUnipotent_normal
    (j : Fin F4.fixedOrbitCount) :
    ((F4.reeFixedOrbitComplementUnipotent K a j).subgroupOf (F4.reeFixedPosUnipotent K a)).Normal :=
  Subgroup.normal_subgroupOf_iff_le_normalizer (reeFixedOrbitComplementUnipotent_le j) |>.2
    (reeFixedPosUnipotent_le_normalizer j)

theorem reeFixedTorus_le_normalizer_complement
    (j : Fin F4.fixedOrbitCount) :
    F4.reeFixedTorus K a ≤
      Subgroup.normalizer (F4.reeFixedOrbitComplementUnipotent K a j : Set (ModGL F4.tag K)) :=
  fun _ hh => Subgroup.inf_normalizer_le_normalizer_inf (Subgroup.mem_inf.2
    ⟨torusGroup_le_normalizer_rootSpan (fun _ hα => (mem_fixedOrbitComplementRoots_iff.1 hα).1)
      (Subgroup.mem_inf.1 hh).1, Subgroup.le_normalizer (Subgroup.mem_inf.1 hh).2⟩)

theorem map_conj_reeFixedOrbitComplementUnipotent
    (j : Fin F4.fixedOrbitCount) :
    (F4.reeFixedOrbitComplementUnipotent K a j).map
        (MulAut.conj (canonicalRep (coxeterSystem F4.tag) K (F4.fixedOrbitElement j))).toMonoidHom =
      F4.reeFixedOrbitComplementUnipotent K a j := by
  have hn : canonicalRep (coxeterSystem F4.tag) K (F4.fixedOrbitElement j) ∈ F4.reeGamma K a :=
    (canonicalRep_mem_reeFixedMonomial F4 K a (fixedOrbitElement_mem j)).2
  rw [reeFixedOrbitComplementUnipotent, Subgroup.map_inf_eq _ _ _ (MulAut.conj _).injective,
    (canonical_weyl_root_transport F4.tag K).1 _ _
      fun α hα => (mem_fixedOrbitComplementRoots_iff.1 hα).1,
    (bijOn_fixedOrbitComplementRoots j).image_eq,
    map_conj_eq_of_mem_normalizer (Subgroup.le_normalizer hn)]

theorem exists_mul_eq_of_mem_reeFixedPosUnipotent'
    (j : Fin F4.fixedOrbitCount)
    {u : ModGL F4.tag K} (hu : u ∈ F4.reeFixedPosUnipotent K a) :
    ∃ x ∈ F4.reeFixedOrbitUnipotent K a j,
      ∃ v ∈ F4.reeFixedOrbitComplementUnipotent K a j, x * v = u := by
  obtain ⟨v, hv, x, hx, h⟩ := exists_mul_eq_of_mem_reeFixedPosUnipotent j (inv_mem hu)
  refine ⟨x⁻¹, inv_mem hx, v⁻¹, inv_mem hv, ?_⟩
  rw [← mul_inv_rev, h, inv_inv]

theorem reeFixedOrbitComplementUnipotent_sup
    (j : Fin F4.fixedOrbitCount) :
    F4.reeFixedOrbitComplementUnipotent K a j ⊔ F4.reeFixedOrbitUnipotent K a j =
      F4.reeFixedPosUnipotent K a := by
  refine le_antisymm (sup_le (reeFixedOrbitComplementUnipotent_le j) (reeFixedOrbitUnipotent_le j))
    fun u hu => ?_
  obtain ⟨v, hv, x, hx, rfl⟩ := exists_mul_eq_of_mem_reeFixedPosUnipotent j hu
  exact mul_mem (Subgroup.mem_sup_left hv) (Subgroup.mem_sup_right hx)

theorem card_reeFixedPosUnipotent_eq_mul
    (j : Fin F4.fixedOrbitCount) :
    Nat.card (F4.reeFixedPosUnipotent K a) =
      Nat.card (F4.reeFixedOrbitComplementUnipotent K a j) *
        Nat.card (F4.reeFixedOrbitUnipotent K a j) := by
  rw [← Nat.card_prod]
  refine (Nat.card_congr (Equiv.ofBijective (fun p : F4.reeFixedOrbitComplementUnipotent K a j ×
      F4.reeFixedOrbitUnipotent K a j => (⟨(p.1 : ModGL F4.tag K) * p.2,
        mul_mem (reeFixedOrbitComplementUnipotent_le j p.1.2)
          (reeFixedOrbitUnipotent_le j p.2.2)⟩ : F4.reeFixedPosUnipotent K a)) ⟨?_, ?_⟩)).symm
  · rintro ⟨v, x⟩ ⟨v', x'⟩ h
    obtain ⟨h1, h2⟩ := eq_of_mul_eq_mul_complement j v.2 v'.2 x.2 x'.2 (congrArg Subtype.val h)
    exact Prod.ext (Subtype.ext h1) (Subtype.ext h2)
  · rintro ⟨u, hu⟩
    obtain ⟨v, hv, x, hx, rfl⟩ := exists_mul_eq_of_mem_reeFixedPosUnipotent j hu
    exact ⟨(⟨v, hv⟩, ⟨x, hx⟩), rfl⟩

end CFSG.LieType.Ree.LargeReeInvolution
