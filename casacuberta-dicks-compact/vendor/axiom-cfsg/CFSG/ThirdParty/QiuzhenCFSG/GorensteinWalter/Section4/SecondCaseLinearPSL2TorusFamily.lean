/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCaseLinearPSL2TorusFamily.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_8_27
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonPSL2Partition
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem4_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2DihedralSylow
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseComponentData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseLinearPSL2TorusPartition
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCasePSL2QuotientTorusCard
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerPermutation
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerSuzuki
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CrossCharBrauer
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.DegreeBounds
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.PermutationBasisOrbits
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.Algebra.Subalgebra.Lattice
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Commute.Units
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.Defs
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.Defs
public import Mathlib.Algebra.Module.Equiv.Basic
public import Mathlib.Algebra.Module.Equiv.Defs
public import Mathlib.Algebra.Module.LinearMap.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.Submodule.Range
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Module.AEval
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Parity
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Nontrivial.Defs
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.List.FinRange
public import Mathlib.Data.List.Permutation
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.ChevalleyWarning
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.KummerPolynomial
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.PrimitiveElement
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.CosetCover
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixedPoints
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
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.Support
public import Mathlib.GroupTheory.QuotientGroup.Basic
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.TensorProduct
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dimension.FreeAndStrongRankCondition
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Basis
public import Mathlib.LinearAlgebra.TensorProduct.Free
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Disjoint
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Localization.Rat
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.RationalRoot
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PowerBasis
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TensorProduct.Maps
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.Trace.Basic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# The compatible quotient-torus family for equation (11)

The quotient torus retained by the Section-4 equation-(9) package is chosen
from Huppert's reflected-torus data.  This module proves that the same torus,
not merely an independently chosen torus of the same cardinality, carries the
restricted Huppert II.8.5(a) partition needed by equation (11).
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

open BenderSuzuki
open BenderSuzuki.External

/-- Restricted Huppert partition for one of the two torus families, assuming
that the selected prime divides this family and not the characteristic or the
other torus family. -/
private theorem restricted_family_of_huppert_partition
    {K : Type u} [Field K] [Finite K]
    {r p : ℕ} [Fact r.Prime] [Fact p.Prime]
    (P : Sylow r (PSL2 K)) (C D : Subgroup (PSL2 K))
    (hpne : p ≠ r) (hpD : ¬ p ∣ Nat.card D)
    (hpart : ∀ x : PSL2 K, x ≠ 1 →
      ∃! T : Subgroup (PSL2 K),
        x ∈ T ∧
          ((∃ g, T = (P : Subgroup (PSL2 K)).map
            (MulAut.conj g).toMonoidHom) ∨
          (∃ g, T = C.map (MulAut.conj g).toMonoidHom) ∨
          (∃ g, T = D.map (MulAut.conj g).toMonoidHom))) :
    ∀ x : PSL2 K, orderOf x = p →
      ∃! T : {T : Subgroup (PSL2 K) // ∃ g : PSL2 K,
        T = C.map (MulAut.conj g).toMonoidHom}, x ∈ T.1 := by
  classical
  intro x hxord
  have hxne : x ≠ 1 := by
    intro hx
    have hp1 : p = 1 := by simpa [hx] using hxord.symm
    exact (Fact.out : Nat.Prime p).ne_one hp1
  obtain ⟨T, hTx, hTuniq⟩ := hpart x hxne
  have hTC : ∃ g : PSL2 K, T = C.map (MulAut.conj g).toMonoidHom := by
    rcases hTx.2 with hP | hC | hD
    · exfalso
      rcases hP with ⟨g, rfl⟩
      rcases Subgroup.mem_map.mp hTx.1 with ⟨y, hy, hyx⟩
      have hyord : orderOf y = p := by
        calc
          orderOf y = orderOf ((MulAut.conj g) y) :=
            ((MulAut.conj g).orderOf_eq y).symm
          _ = orderOf x := congrArg orderOf hyx
          _ = p := hxord
      have hyordP : orderOf (⟨y, hy⟩ : (P : Subgroup (PSL2 K))) = p := by
        simpa [Subgroup.orderOf_coe] using hyord
      obtain ⟨n, hn⟩ := (IsPGroup.iff_orderOf.mp P.isPGroup)
        (⟨y, hy⟩ : (P : Subgroup (PSL2 K)))
      have hpPow : p ∣ r ^ n := by rw [← hn, hyordP]
      have hpr : p ∣ r := (Fact.out : Nat.Prime p).dvd_of_dvd_pow hpPow
      exact hpne ((Nat.prime_dvd_prime_iff_eq
        (Fact.out : Nat.Prime p) (Fact.out : Nat.Prime r)).mp hpr)
    · exact hC
    · exfalso
      rcases hD with ⟨g, rfl⟩
      rcases Subgroup.mem_map.mp hTx.1 with ⟨y, hy, hyx⟩
      have hyord : orderOf y = p := by
        calc
          orderOf y = orderOf ((MulAut.conj g) y) :=
            ((MulAut.conj g).orderOf_eq y).symm
          _ = orderOf x := congrArg orderOf hyx
          _ = p := hxord
      apply hpD
      have hydiv : orderOf y ∣ Nat.card D :=
        Subgroup.orderOf_dvd_natCard D hy
      simpa [hyord] using hydiv
  refine ⟨⟨T, hTC⟩, hTx.1, ?_⟩
  intro T' hT'x
  rcases T'.2 with ⟨g, hg⟩
  have hglobal :
      x ∈ T'.1 ∧
        ((∃ a, T'.1 = (P : Subgroup (PSL2 K)).map
          (MulAut.conj a).toMonoidHom) ∨
        (∃ a, T'.1 = C.map (MulAut.conj a).toMonoidHom) ∨
        (∃ a, T'.1 = D.map (MulAut.conj a).toMonoidHom)) :=
    ⟨hT'x, Or.inr (Or.inl ⟨g, hg⟩)⟩
  exact Subtype.ext (hTuniq T'.1 hglobal)

/-- A unique conjugate-family partition is unchanged when its base subgroup
is replaced by a conjugate. -/
private theorem conjugate_base_family_partition
    {G : Type u} [Group G] [Finite G]
    {p : ℕ} [Fact p.Prime]
    (C V : Subgroup G) (g : G)
    (hV : V = C.map (MulAut.conj g).toMonoidHom)
    (hpart : ∀ x : G, orderOf x = p →
      ∃! T : {T : Subgroup G // ∃ a : G,
        T = C.map (MulAut.conj a).toMonoidHom}, x ∈ T.1) :
    ∀ x : G, orderOf x = p →
      ∃! T : {T : Subgroup G // ∃ a : G,
        T = V.map (MulAut.conj a).toMonoidHom}, x ∈ T.1 := by
  classical
  intro x hx
  obtain ⟨T, hxT, huniq⟩ := hpart x hx
  rcases T.2 with ⟨a, ha⟩
  have hTV : ∃ b : G, T.1 = V.map (MulAut.conj b).toMonoidHom := by
    refine ⟨a * g⁻¹, ?_⟩
    rw [hV, Subgroup.map_map]
    rw [ha]
    apply congrArg (fun f : G →* G => C.map f)
    ext z
    simp [MulAut.conj_apply, mul_assoc]
  refine ⟨⟨T.1, hTV⟩, hxT, ?_⟩
  intro T' hxT'
  rcases T'.2 with ⟨b, hb⟩
  have hTC : ∃ a' : G, T'.1 = C.map (MulAut.conj a').toMonoidHom := by
    refine ⟨b * g, ?_⟩
    rw [hb, hV, Subgroup.map_map]
    apply congrArg (fun f : G →* G => C.map f)
    ext z
    simp [MulAut.conj_apply, mul_assoc]
  have heq := huniq ⟨T'.1, hTC⟩ hxT'
  have hval : T'.1 = T.1 := congrArg
    (fun Z : {W : Subgroup G // ∃ a : G,
      W = C.map (MulAut.conj a).toMonoidHom} => Z.1) heq
  exact Subtype.ext hval

/-- A cyclic even half-torus in `PSL₂(K)` is a conjugate of the corresponding
Huppert torus and therefore carries the restricted unique-family partition
for every odd prime dividing its order. -/
private theorem selected_half_torus_partition
    {K : Type u} [Field K] [Finite K]
    {p : ℕ} [Fact p.Prime]
    (hK : IsOddPrimePower (Nat.card K))
    (V : Subgroup (PSL2 K)) (hVcyc : IsCyclic V)
    (hVeven : Even (Nat.card V))
    (hVcard : Nat.card V = (Nat.card K - 1) / 2 ∨
      Nat.card V = (Nat.card K + 1) / 2)
    (hpodd : Odd p) (hpV : p ∣ Nat.card V) :
    ∀ x : PSL2 K, orderOf x = p →
      ∃! T : {T : Subgroup (PSL2 K) // ∃ g : PSL2 K,
        T = V.map (MulAut.conj g).toMonoidHom}, x ∈ T.1 := by
  classical
  rcases hK with ⟨r, f, hr, hrOdd, hf, hKcard⟩
  let : Fact r.Prime := ⟨hr⟩
  let P : Sylow r (PSL2 K) := Classical.choice Sylow.nonempty
  obtain ⟨U, S, hUcyc, hUcard, hScyc, hScard, hpart⟩ :=
    huppert_II_8_5_a_psl2_cover hKcard P
  have hKodd : Odd (Nat.card K) := by
    rw [hKcard]
    exact hrOdd.pow
  have hgcd : Nat.gcd (Nat.card K - 1) 2 = 2 :=
    gcd_sub_one_two_of_odd hKodd
  have hUcard' : Nat.card U = (Nat.card K - 1) / 2 := by
    simpa [hgcd] using hUcard
  have hScard' : Nat.card S = (Nat.card K + 1) / 2 := by
    simpa [hgcd] using hScard
  have hhalves : (Nat.card K + 1) / 2 = (Nat.card K - 1) / 2 + 1 := by
    rcases hKodd with ⟨a, ha⟩
    omega
  have hpne : p ≠ r := by
    intro hpr
    subst p
    have hrK : r ∣ Nat.card K := by
      rw [hKcard]
      exact dvd_pow_self r (by omega)
    have hrTwice : r ∣ 2 * Nat.card V := dvd_mul_of_dvd_right hpV 2
    have hrOne : r ∣ 1 := by
      rcases hVcard with hminus | hplus
      · have hrMinus : r ∣ Nat.card K - 1 := by
          convert hrTwice using 1
          rw [hminus]
          rcases hKodd with ⟨a, ha⟩
          omega
        convert Nat.dvd_sub hrK hrMinus using 1
        omega
      · have hrPlus : r ∣ Nat.card K + 1 := by
          convert hrTwice using 1
          rw [hplus]
          rcases hKodd with ⟨a, ha⟩
          omega
        convert Nat.dvd_sub hrPlus hrK using 1
        omega
    exact hr.ne_one (Nat.dvd_one.mp hrOne)
  have hnotOpposite :
      (Nat.card V = (Nat.card K - 1) / 2 → ¬ p ∣ Nat.card S) ∧
      (Nat.card V = (Nat.card K + 1) / 2 → ¬ p ∣ Nat.card U) := by
    constructor
    · intro hVminus hpS
      have hpMinus : p ∣ (Nat.card K - 1) / 2 := by simpa [hVminus] using hpV
      have hpPlus : p ∣ (Nat.card K + 1) / 2 := by simpa [hScard'] using hpS
      have hpOne : p ∣ 1 := by
        convert Nat.dvd_sub hpPlus hpMinus using 1
        omega
      exact (Fact.out : Nat.Prime p).ne_one (Nat.dvd_one.mp hpOne)
    · intro hVplus hpU
      have hpPlus : p ∣ (Nat.card K + 1) / 2 := by simpa [hVplus] using hpV
      have hpMinus : p ∣ (Nat.card K - 1) / 2 := by simpa [hUcard'] using hpU
      have hpOne : p ∣ 1 := by
        convert Nat.dvd_sub hpPlus hpMinus using 1
        omega
      exact (Fact.out : Nat.Prime p).ne_one (Nat.dvd_one.mp hpOne)
  let : IsCyclic V := hVcyc
  obtain ⟨v, hvgen⟩ := IsCyclic.exists_generator (α := V)
  let vG : PSL2 K := v
  have hzV : Subgroup.zpowers vG = V := by
    apply le_antisymm
    · exact Subgroup.zpowers_le.mpr v.2
    · intro x hx
      rcases hvgen ⟨x, hx⟩ with ⟨n, hn⟩
      exact ⟨n, congrArg Subtype.val hn⟩
  have hvord : orderOf vG = Nat.card V := by
    calc
      orderOf vG = Nat.card (Subgroup.zpowers vG) := (Nat.card_zpowers vG).symm
      _ = Nat.card V := by rw [hzV]
  have hvne : vG ≠ 1 := by
    intro hv1
    have hcard1 : Nat.card V = 1 := by
      rw [← hvord, hv1]
      simp
    rw [hcard1] at hVeven
    norm_num at hVeven
  obtain ⟨T, hvT, _hTuniq⟩ := hpart vG hvne
  have hVleT : V ≤ T := by
    rw [← hzV]
    intro x hx
    rcases hx with ⟨n, rfl⟩
    exact T.zpow_mem hvT.1 n
  rcases hVcard with hVminus | hVplus
  · have hTS : ¬ ∃ g, T = S.map (MulAut.conj g).toMonoidHom := by
      intro h
      rcases h with ⟨g, hg⟩
      apply hnotOpposite.1 hVminus
      have hvdiv : orderOf vG ∣ Nat.card T :=
        Subgroup.orderOf_dvd_natCard T hvT.1
      have hVdvdS : Nat.card V ∣ Nat.card S := by
        rw [hg, Subgroup.card_map_of_injective
          (K := S) (f := (MulAut.conj g).toMonoidHom)
          (MulAut.conj g).injective, hvord] at hvdiv
        exact hvdiv
      exact dvd_trans hpV hVdvdS
    have hTU : ∃ g, T = U.map (MulAut.conj g).toMonoidHom := by
      rcases hvT.2 with hP | hU | hS
      · exfalso
        rcases hP with ⟨g, hg⟩
        have hvP : vG ∈ (P : Subgroup (PSL2 K)).map
            (MulAut.conj g).toMonoidHom := by
          rw [← hg]
          exact hvT.1
        rcases Subgroup.mem_map.mp hvP with ⟨y, hy, hyv⟩
        have hyord : orderOf y = Nat.card V := by
          calc
            orderOf y = orderOf ((MulAut.conj g) y) :=
              ((MulAut.conj g).orderOf_eq y).symm
            _ = orderOf vG := congrArg orderOf hyv
            _ = Nat.card V := hvord
        have hyordP : orderOf (⟨y, hy⟩ : (P : Subgroup (PSL2 K))) =
            Nat.card V := by simpa [Subgroup.orderOf_coe] using hyord
        obtain ⟨n, hn⟩ := (IsPGroup.iff_orderOf.mp P.isPGroup)
          (⟨y, hy⟩ : (P : Subgroup (PSL2 K)))
        have hpPow : p ∣ r ^ n := by
          rw [← hn, hyordP]
          exact hpV
        have hpr : p ∣ r := (Fact.out : Nat.Prime p).dvd_of_dvd_pow hpPow
        exact hpne ((Nat.prime_dvd_prime_iff_eq
          (Fact.out : Nat.Prime p) hr).mp hpr)
      · exact hU
      · exact (hTS hS).elim
    rcases hTU with ⟨g, hg⟩
    have hTcard : Nat.card T = Nat.card V := by
      rw [hg, Subgroup.card_map_of_injective (MulAut.conj g).injective,
        hUcard', hVminus]
    have hVT : V = T := Subgroup.eq_of_le_of_card_ge hVleT (by rw [hTcard])
    have hVconj : V = U.map (MulAut.conj g).toMonoidHom := hVT.trans hg
    have hrestricted := restricted_family_of_huppert_partition P U S hpne
      (hnotOpposite.1 hVminus) hpart
    exact conjugate_base_family_partition U V g hVconj hrestricted
  · have hTU : ¬ ∃ g, T = U.map (MulAut.conj g).toMonoidHom := by
      intro h
      rcases h with ⟨g, hg⟩
      apply hnotOpposite.2 hVplus
      have hvdiv : orderOf vG ∣ Nat.card T :=
        Subgroup.orderOf_dvd_natCard T hvT.1
      have hVdvdU : Nat.card V ∣ Nat.card U := by
        rw [hg, Subgroup.card_map_of_injective
          (K := U) (f := (MulAut.conj g).toMonoidHom)
          (MulAut.conj g).injective, hvord] at hvdiv
        exact hvdiv
      exact dvd_trans hpV hVdvdU
    have hTS : ∃ g, T = S.map (MulAut.conj g).toMonoidHom := by
      rcases hvT.2 with hP | hU | hS
      · exfalso
        rcases hP with ⟨g, hg⟩
        have hvP : vG ∈ (P : Subgroup (PSL2 K)).map
            (MulAut.conj g).toMonoidHom := by
          rw [← hg]
          exact hvT.1
        rcases Subgroup.mem_map.mp hvP with ⟨y, hy, hyv⟩
        have hyord : orderOf y = Nat.card V := by
          calc
            orderOf y = orderOf ((MulAut.conj g) y) :=
              ((MulAut.conj g).orderOf_eq y).symm
            _ = orderOf vG := congrArg orderOf hyv
            _ = Nat.card V := hvord
        have hyordP : orderOf (⟨y, hy⟩ : (P : Subgroup (PSL2 K))) =
            Nat.card V := by simpa [Subgroup.orderOf_coe] using hyord
        obtain ⟨n, hn⟩ := (IsPGroup.iff_orderOf.mp P.isPGroup)
          (⟨y, hy⟩ : (P : Subgroup (PSL2 K)))
        have hpPow : p ∣ r ^ n := by
          rw [← hn, hyordP]
          exact hpV
        have hpr : p ∣ r := (Fact.out : Nat.Prime p).dvd_of_dvd_pow hpPow
        exact hpne ((Nat.prime_dvd_prime_iff_eq
          (Fact.out : Nat.Prime p) hr).mp hpr)
      · exact (hTU hU).elim
      · exact hS
    rcases hTS with ⟨g, hg⟩
    have hTcard : Nat.card T = Nat.card V := by
      rw [hg, Subgroup.card_map_of_injective (MulAut.conj g).injective,
        hScard', hVplus]
    have hVT : V = T := Subgroup.eq_of_le_of_card_ge hVleT (by rw [hTcard])
    have hVconj : V = S.map (MulAut.conj g).toMonoidHom := hVT.trans hg
    have hrestricted := restricted_family_of_huppert_partition P S U hpne
      (hnotOpposite.2 hVplus) (by
        intro x hx
        obtain ⟨T0, hT0, huniq⟩ := hpart x hx
        refine ⟨T0, ⟨hT0.1, ?_⟩, ?_⟩
        · rcases hT0.2 with hP | hU | hS
          · exact Or.inl hP
          · exact Or.inr (Or.inr hU)
          · exact Or.inr (Or.inl hS)
        · intro T' hT'
          apply huniq T'
          refine ⟨hT'.1, ?_⟩
          rcases hT'.2 with hP | hS | hU
          · exact Or.inl hP
          · exact Or.inr (Or.inr hS)
          · exact Or.inr (Or.inl hU))
    exact conjugate_base_family_partition S V g hVconj hrestricted

/-- The exact quotient torus stored by equation (9) carries Huppert's unique
conjugate-family partition for every odd prime dividing its order. -/
public theorem secondCase_linear_quotientTorus_family_partition
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (w : SecondCaseWitness c)
    (d : SecondCaseComponentData w)
    (K : Type u) [Field K] [Finite K]
    (torus : SecondCasePSL2QuotientTorusCard d K)
    {p : ℕ} [Fact p.Prime]
    (hpodd : Odd p) (hpT : p ∣ Nat.card torus.T) :
    ∀ x : d.E ⧸ Subgroup.center d.E, orderOf x = p →
      ∃! T : {T : Subgroup (d.E ⧸ Subgroup.center d.E) //
        ∃ g : d.E ⧸ Subgroup.center d.E,
          T = torus.T.map (MulAut.conj g).toMonoidHom}, x ∈ T.1 := by
  classical
  let Q : Type u := d.E ⧸ Subgroup.center d.E
  let e : Q ≃* PSL2 K := torus.modelEquiv.some
  let V : Subgroup (PSL2 K) := torus.T.map e.toMonoidHom
  have hVcyc : IsCyclic V := by
    let eT : torus.T ≃* V := Subgroup.equivMapOfInjective torus.T
      e.toMonoidHom e.injective
    exact (MulEquiv.isCyclic eT).mp torus.T_cyclic
  have hVcard_eq : Nat.card V = Nat.card torus.T :=
    Subgroup.card_map_of_injective e.injective
  have hVeven : Even (Nat.card V) := by
    rw [hVcard_eq]
    exact torus.T_even
  have hVcard : Nat.card V = (Nat.card K - 1) / 2 ∨
      Nat.card V = (Nat.card K + 1) / 2 := by
    simpa [hVcard_eq] using torus.T_card
  have hpV : p ∣ Nat.card V := by simpa [hVcard_eq] using hpT
  have hpartV := selected_half_torus_partition torus.primePower V hVcyc
    hVeven hVcard hpodd hpV
  have htransport := transport_psl2_torus_family_partition e V hpartV
  have hback : V.map e.symm.toMonoidHom = torus.T := by
    dsimp [V]
    rw [Subgroup.map_map]
    convert Subgroup.map_id torus.T using 1
    ext x
    simp
  rw [hback] at htransport
  exact htransport

end CFSG.GorensteinWalter
