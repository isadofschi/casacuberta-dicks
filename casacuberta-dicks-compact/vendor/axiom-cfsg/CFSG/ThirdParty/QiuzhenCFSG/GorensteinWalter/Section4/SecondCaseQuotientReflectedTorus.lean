/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCaseQuotientReflectedTorus.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem4_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ASevenStructureFacts
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseCentralizerSylow
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseComponentCentralSylow
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseComponentData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseReflectionASevenFixedSylow
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseReflectionPSL2FixedSylow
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
public import Mathlib.GroupTheory.GroupAction.CardCommute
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
public import Mathlib.GroupTheory.Perm.Centralizer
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
# Section 4: the common reflected-quotient package

This is the quotient-level package shared by equations (1)--(3) in Section 4.
Given the ambient Sylow subgroups from
`secondCase_centralizer_contains_sylow`, and either fixed-Sylow endpoint, we
produce a cyclic reflected torus `T` in `E / Z(E)` together with an
involution `s ∈ E` whose image is the reflection of that torus.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u v

private local instance fact_prime_two : Fact (Nat.Prime 2) := ⟨by decide⟩

/-- The quotient image of an involution is an involution when the kernel has
odd order. -/
private theorem quotient_involution_of_involution
    {Q : Type u} [Group Q] [Finite Q]
    (N : Subgroup Q) [N.Normal] (hNodd : Odd (Nat.card N))
    {x : Q} (hx : IsInvolution x) :
    IsInvolution (QuotientGroup.mk' N x) := by
  constructor
  · intro hqx
    have hxN : x ∈ N :=
      (QuotientGroup.eq_one_iff (N := N) x).mp hqx
    let xN : N := ⟨x, hxN⟩
    have hxNI : IsInvolution xN := by
      constructor
      · intro hone
        exact hx.1 (congrArg Subtype.val hone)
      · exact Subtype.ext hx.2
    have hxNOrder : orderOf xN = 2 :=
      orderOf_eq_prime hxNI.2 hxNI.1
    have htwo : 2 ∣ Nat.card N := by
      rw [← hxNOrder]
      exact orderOf_dvd_natCard xN
    exact hNodd.not_two_dvd_nat htwo
  · simpa using congrArg (QuotientGroup.mk' N) hx.2

/-- An involutive element of a quotient, lying in the image of a Sylow
`2`-subgroup, lifts to an involution in that Sylow subgroup when the quotient
kernel has odd order. -/
private theorem lift_involution_in_sylow_of_quotient
    {E : Type u} [Group E] [Finite E]
    (Z : Subgroup E) [Z.Normal] (hZodd : Odd (Nat.card Z))
    (P : Sylow 2 E) {sbar : E ⧸ Z}
    (hsbarP : sbar ∈
      (P.mapSurjective (QuotientGroup.mk'_surjective Z) : Subgroup (E ⧸ Z)))
    (hsbarI : IsInvolution sbar) :
    ∃ s : E, s ∈ (P : Subgroup E) ∧ QuotientGroup.mk' Z s = sbar ∧
      IsInvolution s := by
  classical
  let q : E →* E ⧸ Z := QuotientGroup.mk' Z
  rw [Sylow.coe_mapSurjective] at hsbarP
  rcases Subgroup.mem_map.mp hsbarP with ⟨s, hsP, hsq⟩
  have hs2Z : s ^ 2 ∈ Z := by
    apply (QuotientGroup.eq_one_iff (N := Z) (s ^ 2)).mp
    calc
      q (s ^ 2) = (q s) ^ 2 := by
        exact map_pow q s 2
      _ = sbar ^ 2 := by rw [hsq]
      _ = 1 := hsbarI.2
  have hs2odd : Odd (orderOf (s ^ 2)) := by
    exact Odd.of_dvd_nat hZodd (Subgroup.orderOf_dvd_natCard Z hs2Z)
  let sP : P := ⟨s, hsP⟩
  have hordP : ∃ k : ℕ, orderOf sP = 2 ^ k :=
    (IsPGroup.iff_orderOf.mp P.isPGroup) sP
  rcases hordP with ⟨k, hk⟩
  have hs2pow : orderOf (s ^ 2) ∣ 2 ^ k := by
    have hordSE : orderOf (s : E) = orderOf sP :=
      orderOf_injective (P : Subgroup E).subtype
        (P : Subgroup E).subtype_injective sP
    have hordS2 : orderOf (s ^ 2) = orderOf (sP ^ 2) :=
      orderOf_injective (P : Subgroup E).subtype
        (P : Subgroup E).subtype_injective (sP ^ 2)
    calc
      orderOf (s ^ 2) ∣ orderOf (s : E) := by
        rw [hordS2, hordSE]
        exact orderOf_pow_dvd (n := 2) (x := sP)
      _ = orderOf sP := hordSE
      _ = 2 ^ k := hk
  have hs2one : s ^ 2 = 1 := by
    have hord1 : orderOf (s ^ 2) = 1 := by
      rcases (Nat.dvd_prime_pow Nat.prime_two).mp hs2pow with ⟨n, _hn, hxeq⟩
      have hn0 : n = 0 := by
        by_contra hn0
        have h2dvd : 2 ∣ orderOf (s ^ 2) := by
          rw [hxeq]
          exact ⟨2 ^ (n - 1), by
            rw [show n = (n - 1) + 1 by omega, pow_succ']
            rfl⟩
        exact hs2odd.not_two_dvd_nat h2dvd
      simpa [hn0] using hxeq
    exact orderOf_eq_one_iff.mp hord1
  have hsne : s ≠ 1 := by
    intro hs1
    apply hsbarI.1
    calc
      sbar = q s := hsq.symm
      _ = 1 := by
        rw [hs1]
        simp [q]
  exact ⟨s, hsP, hsq, hsne, hs2one⟩

/-- A subgroup centralizing `t` maps into the centralizer of its image under
an equivalence. -/
private theorem centralizer_map_le
    {Q : Type u} {S : Type v} [Group Q] [Group S]
    (e : Q ≃* S) {P : Subgroup Q} {t : Q}
    (hP : P ≤ Subgroup.centralizer ({t} : Set Q)) :
    P.map e.toMonoidHom ≤ Subgroup.centralizer ({e t} : Set S) := by
  intro y hy
  rcases Subgroup.mem_map.mp hy with ⟨x, hx, rfl⟩
  have hxcent : x ∈ Subgroup.centralizer ({t} : Set Q) := hP hx
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  have hcomm : x * t = t * x :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hxcent
  calc
    (e.toMonoidHom x) * (e.toMonoidHom t) = e.toMonoidHom (x * t) := by
      rw [map_mul]
    _ = e.toMonoidHom (t * x) := by rw [hcomm]
    _ = (e.toMonoidHom t) * (e.toMonoidHom x) := by
      rw [map_mul]

/-- Transport an endpoint reflected-torus package through an equivalence of
the quotient models. -/
private theorem quotient_fixedSylow_transport
    {Q : Type u} {S : Type v} [Group Q] [Finite Q] [Group S] [Finite S]
    (e : Q ≃* S)
    (P : Sylow 2 Q) {t : Q}
    (hendpoint :
      ∃ T : Subgroup S, ∃ s : S,
        IsCyclic T ∧
          s ∈ (P.map e.toMonoidHom : Subgroup S) ∧
          s ∉ T ∧ IsInvolution s ∧
            (∀ x : S, x ∈ T → s * x * s⁻¹ = x⁻¹) ∧
              ∀ X : Subgroup S,
                (∀ x : S, x ∈ X → Odd (orderOf x)) →
                  X ≤ Subgroup.centralizer ({e t} : Set S) → X ≤ T) :
    ∃ T : Subgroup Q, ∃ s : Q,
      IsCyclic T ∧ s ∈ (P : Subgroup Q) ∧ s ∉ T ∧ IsInvolution s ∧
        (∀ x : Q, x ∈ T → s * x * s⁻¹ = x⁻¹) ∧
          ∀ X : Subgroup Q,
            (∀ x : Q, x ∈ X → Odd (orderOf x)) →
              X ≤ Subgroup.centralizer ({t} : Set Q) → X ≤ T := by
  classical
  rcases hendpoint with ⟨TS, sS, hTcycS, hsSP, hsSnotT, hsSI, hinvS, hcontainS⟩
  let T : Subgroup Q := TS.map e.symm.toMonoidHom
  let s : Q := e.symm sS
  have hTcyc : IsCyclic T := by
    let eT : TS ≃* T :=
      Subgroup.equivMapOfInjective TS e.symm.toMonoidHom e.symm.injective
    exact (MulEquiv.isCyclic eT).mp hTcycS
  have hsP : s ∈ (P : Subgroup Q) := by
    change sS ∈ (P.map e.toMonoidHom : Subgroup S) at hsSP
    rcases Subgroup.mem_map.mp hsSP with ⟨p, hpP, hpeq⟩
    have hp_eq : p = s := by
      apply e.injective
      calc
        e p = sS := hpeq
        _ = e (e.symm sS) := by simp
    simpa [s, hp_eq] using hpP
  have hs_not_T : s ∉ T := by
    intro hsT
    rcases Subgroup.mem_map.mp hsT with ⟨y, hyTS, hyeq⟩
    have hy_eq : y = sS := by
      apply e.symm.injective
      calc
        e.symm y = s := hyeq
        _ = e.symm sS := rfl
    exact hsSnotT (by simpa [hy_eq] using hyTS)
  have hsI : IsInvolution s := by
    constructor
    · intro hs1
      apply hsSI.1
      have h : e.symm sS = 1 := by simpa [s] using hs1
      have hsS1 : sS = 1 := by
        have h' := congrArg e h
        simpa using h'
      exact hsS1
    · calc
        s ^ 2 = e.symm.toMonoidHom (sS ^ 2) := by
          simp [s, map_pow]
        _ = 1 := by
          rw [hsSI.2]
          simp
  have hinvT : ∀ x : Q, x ∈ T → s * x * s⁻¹ = x⁻¹ := by
    intro x hx
    rcases Subgroup.mem_map.mp hx with ⟨y, hyTS, hx_eq⟩
    calc
      s * x * s⁻¹ = e.symm.toMonoidHom (sS * y * sS⁻¹) := by
        rw [← hx_eq]
        dsimp [s]
        rw [e.symm.map_mul, e.symm.map_mul, e.symm.map_inv]
      _ = e.symm.toMonoidHom (y⁻¹) := by rw [hinvS y hyTS]
      _ = (e.symm.toMonoidHom y)⁻¹ := by
        rw [e.symm.toMonoidHom.map_inv]
      _ = x⁻¹ := by rw [hx_eq]
  have hcontain : ∀ X : Subgroup Q,
      (∀ x : Q, x ∈ X → Odd (orderOf x)) →
        X ≤ Subgroup.centralizer ({t} : Set Q) → X ≤ T := by
    intro X hXodd hXcent x hx
    let XS : Subgroup S := X.map e.toMonoidHom
    have hXSodd : ∀ y : S, y ∈ XS → Odd (orderOf y) := by
      intro y hy
      rcases Subgroup.mem_map.mp hy with ⟨x0, hx0, rfl⟩
      have hord : orderOf (e.toMonoidHom x0) = orderOf x0 :=
        (e.orderOf_eq x0)
      rw [hord]
      exact hXodd x0 hx0
    have hXScent : XS ≤ Subgroup.centralizer ({e t} : Set S) := by
      intro y hy
      rcases Subgroup.mem_map.mp hy with ⟨x0, hx0, rfl⟩
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have hcomm : x0 * t = t * x0 :=
        CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hXcent hx0)
      calc
        (e.toMonoidHom x0) * (e.toMonoidHom t) =
            e.toMonoidHom (x0 * t) := by rw [map_mul]
        _ = e.toMonoidHom (t * x0) := by rw [hcomm]
        _ = (e.toMonoidHom t) * (e.toMonoidHom x0) := by rw [map_mul]
    have hXST : XS ≤ TS := hcontainS XS hXSodd hXScent
    have hxS : e.toMonoidHom x ∈ XS :=
      Subgroup.mem_map.mpr ⟨x, hx, rfl⟩
    have hxT : e.toMonoidHom x ∈ TS := hXST hxS
    exact Subgroup.mem_map.mpr ⟨e.toMonoidHom x, hxT, e.symm_apply_apply x⟩
  exact ⟨T, s, hTcyc, hsP, hs_not_T, hsI, hinvT, hcontain⟩

/-- Assemble the ambient Sylow data and the transported quotient reflector
into the common reflected-quotient package. -/
private theorem assemble_common_package
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (w : SecondCaseWitness c)
    (d : SecondCaseComponentData w)
    (SM : Sylow 2 (↥w.M))
    (hSMcent : ((SM : Subgroup w.M).map w.M.subtype) ≤
      Subgroup.centralizer ({c.t} : Set G))
    (SE : Sylow 2 (↥d.E))
    (hSEamb : (SE : Subgroup d.E).map d.E.subtype =
      ((SM : Subgroup w.M).map w.M.subtype) ⊓ d.E)
    (T : Subgroup (d.E ⧸ Subgroup.center d.E))
    {sbar : d.E ⧸ Subgroup.center d.E}
    (hsbarP : sbar ∈
      (SE.mapSurjective (QuotientGroup.mk'_surjective (Subgroup.center d.E)) :
        Subgroup (d.E ⧸ Subgroup.center d.E)))
    (hTcyc : IsCyclic T) (hsbar_not_T : sbar ∉ T)
    (hsbarI : IsInvolution sbar)
    (hinvT : ∀ x : d.E ⧸ Subgroup.center d.E, x ∈ T →
      sbar * x * sbar⁻¹ = x⁻¹)
    (hcontainT : ∀ X : Subgroup (d.E ⧸ Subgroup.center d.E),
      (∀ x : d.E ⧸ Subgroup.center d.E, x ∈ X → Odd (orderOf x)) →
        X ≤ Subgroup.centralizer
          ({QuotientGroup.mk' (Subgroup.center d.E) ⟨c.t, d.t_mem_E⟩} :
            Set (d.E ⧸ Subgroup.center d.E)) → X ≤ T) :
    ∃ SM : Sylow 2 (↥w.M),
      ((SM : Subgroup w.M).map w.M.subtype) ≤
        Subgroup.centralizer ({c.t} : Set G) ∧
      ∃ SE : Sylow 2 (↥d.E),
        (SE : Subgroup d.E).map d.E.subtype =
          ((SM : Subgroup w.M).map w.M.subtype) ⊓ d.E ∧
        ∃ T : Subgroup (d.E ⧸ Subgroup.center d.E),
          ∃ s : d.E,
            let q : d.E →* d.E ⧸ Subgroup.center d.E :=
              QuotientGroup.mk' (Subgroup.center d.E)
            IsCyclic T ∧ s ∈ (SE : Subgroup d.E) ∧ IsInvolution s ∧
              q s ∉ T ∧
              (∀ x : d.E ⧸ Subgroup.center d.E, x ∈ T →
                q s * x * (q s)⁻¹ = x⁻¹) ∧
              ∀ X : Subgroup (d.E ⧸ Subgroup.center d.E),
                (∀ x : d.E ⧸ Subgroup.center d.E, x ∈ X →
                  Odd (orderOf x)) →
                  X ≤ Subgroup.centralizer
                    ({q ⟨c.t, d.t_mem_E⟩} :
                      Set (d.E ⧸ Subgroup.center d.E)) →
                    X ≤ T := by
  classical
  obtain ⟨s, hsSE, hqs, hsI⟩ := lift_involution_in_sylow_of_quotient
    (Subgroup.center d.E) d.center_odd SE (hsbarP := hsbarP) hsbarI
  refine ⟨SM, hSMcent, SE, hSEamb, T, s, hTcyc, hsSE, hsI, ?_, ?_,
    hcontainT⟩
  · rw [hqs]
    exact hsbar_not_T
  · intro x hx
    rw [hqs]
    exact hinvT x hx

/-- The common reflected-quotient package for the second case. -/
public theorem secondCase_quotient_reflected_torus_data
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (w : SecondCaseWitness c)
    (d : SecondCaseComponentData w) :
    ∃ SM : Sylow 2 (↥w.M),
      ((SM : Subgroup w.M).map w.M.subtype) ≤
        Subgroup.centralizer ({c.t} : Set G) ∧
      ∃ SE : Sylow 2 (↥d.E),
        (SE : Subgroup d.E).map d.E.subtype =
          ((SM : Subgroup w.M).map w.M.subtype) ⊓ d.E ∧
        ∃ T : Subgroup (d.E ⧸ Subgroup.center d.E),
          ∃ s : d.E,
            let q : d.E →* d.E ⧸ Subgroup.center d.E :=
              QuotientGroup.mk' (Subgroup.center d.E)
            IsCyclic T ∧ s ∈ (SE : Subgroup d.E) ∧ IsInvolution s ∧
              q s ∉ T ∧
              (∀ x : d.E ⧸ Subgroup.center d.E, x ∈ T →
                q s * x * (q s)⁻¹ = x⁻¹) ∧
              ∀ X : Subgroup (d.E ⧸ Subgroup.center d.E),
                (∀ x : d.E ⧸ Subgroup.center d.E, x ∈ X →
                  Odd (orderOf x)) →
                  X ≤ Subgroup.centralizer
                    ({q ⟨c.t, d.t_mem_E⟩} :
                      Set (d.E ⧸ Subgroup.center d.E)) →
                    X ≤ T := by
  classical
  obtain ⟨SM, hSMcent, SE, hSEamb⟩ :=
    secondCase_centralizer_contains_sylow c w d
  let Q : Type u := d.E ⧸ Subgroup.center d.E
  let q : d.E →* Q := QuotientGroup.mk' (Subgroup.center d.E)
  let P : Sylow 2 Q :=
    SE.mapSurjective (QuotientGroup.mk'_surjective (Subgroup.center d.E))
  let tQ : Q := q ⟨c.t, d.t_mem_E⟩
  have hSEamb_le : (SE : Subgroup d.E).map d.E.subtype ≤
      Subgroup.centralizer ({c.t} : Set G) := by
    rw [hSEamb]
    exact le_trans inf_le_left hSMcent
  have htQ : IsInvolution tQ := by
    have htE : IsInvolution (⟨c.t, d.t_mem_E⟩ : d.E) := by
      constructor
      · intro h1
        exact c.t_involution.1 (congrArg Subtype.val h1)
      · apply Subtype.ext
        simpa [pow_two] using c.t_involution.2
    change IsInvolution
      (QuotientGroup.mk' (Subgroup.center d.E) ⟨c.t, d.t_mem_E⟩)
    exact quotient_involution_of_involution (Subgroup.center d.E)
      d.center_odd htE
  have hPcentQ : (P : Subgroup Q) ≤
      Subgroup.centralizer ({tQ} : Set Q) := by
    intro y hy
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    rw [Sylow.coe_mapSurjective] at hy
    rcases Subgroup.mem_map.mp hy with ⟨e, he, rfl⟩
    have heMap : (e : G) ∈ (SE : Subgroup d.E).map d.E.subtype :=
      Subgroup.mem_map.mpr ⟨e, he, rfl⟩
    have heC : (e : G) ∈ Subgroup.centralizer ({c.t} : Set G) :=
      hSEamb_le heMap
    have hcomm : (e : G) * c.t = c.t * (e : G) :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp heC
    have hcommE : e * (⟨c.t, d.t_mem_E⟩ : d.E) =
        (⟨c.t, d.t_mem_E⟩ : d.E) * e := Subtype.ext hcomm
    calc
      q e * q (⟨c.t, d.t_mem_E⟩ : d.E) =
          q (e * (⟨c.t, d.t_mem_E⟩ : d.E)) := by
        exact (map_mul q e (⟨c.t, d.t_mem_E⟩ : d.E)).symm
      _ = q ((⟨c.t, d.t_mem_E⟩ : d.E) * e) := by rw [hcommE]
      _ = q (⟨c.t, d.t_mem_E⟩ : d.E) * q e := by
        exact map_mul q (⟨c.t, d.t_mem_E⟩ : d.E) e
  cases hmodel : d.model with
  | alternating eA =>
      let e : Q ≃* alternatingGroup (Fin 7) := eA.some
      let PA : Sylow 2 (alternatingGroup (Fin 7)) :=
        P.mapSurjective (f := e.toMonoidHom) e.toEquiv.surjective
      have htA : IsInvolution (e tQ) := by
        constructor
        · intro h1
          apply htQ.1
          have h' := congrArg e.symm h1
          simpa using h'
        · simpa using congrArg e htQ.2
      have hPAcent : (PA : Subgroup (alternatingGroup (Fin 7))) ≤
          Subgroup.centralizer ({e tQ} : Set (alternatingGroup (Fin 7))) := by
        exact centralizer_map_le e hPcentQ
      obtain ⟨TS, sS, hTcycS, hsSP, hsSnotT, hsSI, hinvS, hcontainS⟩ :=
        secondCase_reflection_a7_torus_fixedSylow PA htA hPAcent
      obtain ⟨T, sbar, hTcyc, hsbarP, hsbar_not_T, hsbarI, hinvT,
          hcontainT⟩ :=
        quotient_fixedSylow_transport e P
          ⟨TS, sS, hTcycS, hsSP, hsSnotT, hsSI, hinvS, hcontainS⟩
      exact assemble_common_package c w d SM hSMcent SE hSEamb T
        hsbarP hTcyc hsbar_not_T hsbarI hinvT hcontainT
  | projectiveSpecialLinear K hKprimePower eP =>
      let e : Q ≃* PSL2 K := eP.some
      let PP : Sylow 2 (PSL2 K) :=
        P.mapSurjective (f := e.toMonoidHom) e.toEquiv.surjective
      have htP : IsInvolution (e tQ) := by
        constructor
        · intro h1
          apply htQ.1
          have h' := congrArg e.symm h1
          simpa using h'
        · simpa using congrArg e htQ.2
      have hPPcent : (PP : Subgroup (PSL2 K)) ≤
          Subgroup.centralizer ({e tQ} : Set (PSL2 K)) := by
        exact centralizer_map_le e hPcentQ
      obtain ⟨TS, sS, hTcycS, htTS, hsSP, hsSnotT, hsSI, _hPdecompS,
          _hnormalizerS, hinvS, hcontainS⟩ :=
        secondCase_reflection_psl2_torus_fixedSylow K hKprimePower PP htP hPPcent
      obtain ⟨T, sbar, hTcyc, hsbarP, hsbar_not_T, hsbarI, hinvT,
          hcontainT⟩ :=
        quotient_fixedSylow_transport e P
          ⟨TS, sS, hTcycS, hsSP, hsSnotT, hsSI, hinvS, hcontainS⟩
      exact assemble_common_package c w d SM hSMcent SE hSEamb T
        hsbarP hTcyc hsbar_not_T hsbarI hinvT hcontainT

end CFSG.GorensteinWalter
