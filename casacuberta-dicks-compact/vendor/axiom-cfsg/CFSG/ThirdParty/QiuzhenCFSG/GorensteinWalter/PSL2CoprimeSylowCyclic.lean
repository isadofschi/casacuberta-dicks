/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PSL2CoprimeSylowCyclic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_8_27
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_8_3_split
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.MatrixGroups.PSL2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma114Models
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Mackey
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection10.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection11.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection12.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_11
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_13
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_14
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_15
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_16
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_18
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_19
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_Common
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_13
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_14
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_15
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_16
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_Field
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_Quotient
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_SourceData
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_CalT
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_Correction
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_Delta
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_Conclusion
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_11
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5_to_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_c
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_8_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_8_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.PFsection8_13
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection9.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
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
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.GeomSum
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
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Period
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
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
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
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.TypeStar
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# Coprime odd Sylow subgroups of PSL(2,q)

Odd Sylow subgroups whose defining prime is coprime to the field cardinal lie
in a split or nonsplit cyclic torus.  The proof uses Huppert II.8.5(a)'s
three-family partition and the exact torus-normalizer cardinalities.
-/

noncomputable section

namespace CFSG.GorensteinWalter

open BenderSuzuki.MatrixGroups
open scoped LinearAlgebra.Projectivization Pointwise IsMulCommutative

universe u

set_option maxHeartbeats 4000000 in
public theorem psl2_sylow_isCyclic_of_coprime_field_card
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f) (hKseven : 7 ≤ Nat.card K) :
    ∀ r [Fact r.Prime], r ≠ 2 → Nat.Coprime r (Nat.card K) →
      ∀ R : Sylow r (PSL2MatrixGroup K), IsCyclic R := by
  intro r hrFact hrne hrcop R
  obtain ⟨U, S, hUc, hUcard, hSc, hScard, hpart⟩ :=
    BenderSuzuki.External.huppert_II_8_5_a_psl2_partition
      (F := K) (p := p) (f := f) hKcard
      (default : Sylow p (PSL2MatrixGroup K))
  have hP0card :
      Nat.card ((default : Sylow p (PSL2MatrixGroup K)) :
        Subgroup (PSL2MatrixGroup K)) = Nat.card K := by
    obtain ⟨eP0⟩ :=
      BenderSuzuki.External.huppert_II_8_2_a_sylow_equiv_additive
        hKcard (default : Sylow p (PSL2MatrixGroup K))
    exact (Nat.card_congr eP0.toEquiv).symm
  by_cases hRbot : (R : Subgroup (PSL2MatrixGroup K)) = ⊥
  · apply IsCyclic.mk
    refine ⟨1, ?_⟩
    intro z
    refine ⟨0, ?_⟩
    apply Subtype.ext
    have hzbot : (z : PSL2MatrixGroup K) ∈
        (⊥ : Subgroup (PSL2MatrixGroup K)) := by
      rw [← hRbot]
      exact z.property
    simpa using (Subgroup.mem_bot.mp hzbot).symm
  have hRcard_gt : 1 < Nat.card (R : Subgroup (PSL2MatrixGroup K)) :=
    (Subgroup.one_lt_card_iff_ne_bot _).2 hRbot
  obtain ⟨k, hk⟩ : ∃ k : ℕ,
      Nat.card (R : Subgroup (PSL2MatrixGroup K)) = r ^ k :=
    (IsPGroup.iff_card.mp R.isPGroup)
  have hkpos : 0 < k := by
    by_contra hk0
    have hkz : k = 0 := Nat.eq_zero_of_not_pos hk0
    rw [hkz, pow_zero] at hk
    omega
  have hrdivR : r ∣ Nat.card (R : Subgroup (PSL2MatrixGroup K)) := by
    rw [hk]
    exact dvd_pow_self r (Nat.ne_of_gt hkpos)
  have hrdivG : r ∣ Nat.card (PSL2MatrixGroup K) := by
    have hcarddiv : Nat.card (R : Subgroup (PSL2MatrixGroup K)) ∣
        Nat.card (⊤ : Subgroup (PSL2MatrixGroup K)) :=
      Subgroup.card_dvd_of_le le_top
    exact dvd_trans hrdivR (by simpa using hcarddiv)
  let : Nontrivial (R : Type _) :=
    Finite.one_lt_card_iff_nontrivial.mp hRcard_gt
  have hcenterNontrivial :
      Nontrivial (Subgroup.center (R : Subgroup (PSL2MatrixGroup K))) :=
    IsPGroup.center_nontrivial
      (G := (R : Subgroup (PSL2MatrixGroup K)))
      (Sylow.isPGroup R)
  have hcenterCard_gt : 1 < Nat.card (Subgroup.center
      (R : Subgroup (PSL2MatrixGroup K))) :=
    Finite.one_lt_card_iff_nontrivial.mpr hcenterNontrivial
  have hrdivCenter : r ∣ Nat.card (Subgroup.center
      (R : Subgroup (PSL2MatrixGroup K))) := by
    obtain ⟨kc, hkc⟩ :=
      (IsPGroup.iff_card.mp ((Sylow.isPGroup R).to_subgroup
        (Subgroup.center (R : Subgroup (PSL2MatrixGroup K)))))
    have hkcpos : 0 < kc := by
      by_contra hk0
      have hkz : kc = 0 := Nat.eq_zero_of_not_pos hk0
      rw [hkz, pow_zero] at hkc
      have hcardone : Nat.card (Subgroup.center
          (R : Subgroup (PSL2MatrixGroup K))) = 1 := hkc
      have hnot : ¬ Nontrivial (Subgroup.center
          (R : Subgroup (PSL2MatrixGroup K))) := by
        rw [not_nontrivial_iff_subsingleton]
        exact (Nat.card_eq_one_iff_unique.mp hcardone).1
      exact hnot hcenterNontrivial
    rw [hkc]
    exact dvd_pow_self r (Nat.ne_of_gt hkcpos)
  obtain ⟨z, hzorder⟩ :=
    exists_prime_orderOf_dvd_card'
      (G := Subgroup.center (R : Subgroup (PSL2MatrixGroup K))) r
      hrdivCenter
  have hzR : (z : PSL2MatrixGroup K) ∈ (R : Subgroup _) :=
    (z : R).property
  have hzne : (z : PSL2MatrixGroup K) ≠ 1 := by
    intro hz
    have hzcenterone : z =
        (1 : Subgroup.center (R : Subgroup (PSL2MatrixGroup K))) := by
      apply Subtype.ext
      apply Subtype.ext
      exact hz
    have : (1 : ℕ) = r := by simpa [hzcenterone] using hzorder
    exact hrFact.out.ne_one this.symm
  have hzcR : ∀ y : R, (z : PSL2MatrixGroup K) * (y : _) =
      (y : _) * (z : _) := by
    intro y
    exact congrArg Subtype.val
      (Subgroup.mem_center_iff.mp z.property (y : R)).symm
  have hzorderG : orderOf (z : PSL2MatrixGroup K) = r := by
    calc
      orderOf (z : PSL2MatrixGroup K) = orderOf (z : R) :=
        Subgroup.orderOf_coe (z : R)
      _ = orderOf z := Subgroup.orderOf_coe z
      _ = r := hzorder
  obtain ⟨T, hzT, hTuniq⟩ := hpart (z : PSL2MatrixGroup K) hzne
  let Family : Subgroup (PSL2MatrixGroup K) → Prop := fun T =>
    (∃ g, T = (default : Sylow p (PSL2MatrixGroup K)).map
      (MulAut.conj g).toMonoidHom) ∨
      (∃ g, T = U.map (MulAut.conj g).toMonoidHom) ∨
      (∃ g, T = S.map (MulAut.conj g).toMonoidHom)
  have hpartitionFamily : ∀ x : PSL2MatrixGroup K, x ≠ 1 →
      ∃! T : Subgroup (PSL2MatrixGroup K), x ∈ T ∧ Family T := by
    simpa [Family] using hpart
  have hfamily_map : ∀ (T : Subgroup (PSL2MatrixGroup K))
      (x : PSL2MatrixGroup K), Family T → Family (T.map (MulAut.conj x).toMonoidHom) := by
    intro T x hT
    rcases hT with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩
    · left
      refine ⟨x * g, ?_⟩
      rw [hg, Subgroup.map_map]
      congr 1
      ext y
      change x * (g * y * g⁻¹) * x⁻¹ =
        (x * g) * y * (x * g)⁻¹
      rw [mul_inv_rev]
      simp only [mul_assoc]
    · right; left
      refine ⟨x * g, ?_⟩
      rw [hg, Subgroup.map_map]
      congr 1
      ext y
      change x * (g * y * g⁻¹) * x⁻¹ =
        (x * g) * y * (x * g)⁻¹
      rw [mul_inv_rev]
      simp only [mul_assoc]
    · right; right
      refine ⟨x * g, ?_⟩
      rw [hg, Subgroup.map_map]
      congr 1
      ext y
      change x * (g * y * g⁻¹) * x⁻¹ =
        (x * g) * y * (x * g)⁻¹
      rw [mul_inv_rev]
      simp only [mul_assoc]
  rcases hzT.2 with hTP | hTU | hTS
  · exfalso
    rcases hTP with ⟨g, hg⟩
    have hTcard : Nat.card T = Nat.card K := by
      rw [hg, Subgroup.card_map_of_injective (MulAut.conj g).injective,
        hP0card]
    have hrdivT : r ∣ Nat.card T := by
      have hord : orderOf (z : PSL2MatrixGroup K) ∣ Nat.card T := by
        simpa [Subgroup.orderOf_coe] using
          (orderOf_dvd_natCard (⟨(z : PSL2MatrixGroup K), hzT.1⟩ : T))
      simpa [hzorderG] using hord
    have hrone : r = 1 := by
      apply Nat.eq_one_of_dvd_coprimes hrcop
      · exact dvd_refl r
      · simpa [hTcard] using hrdivT
    exact hrFact.out.ne_one hrone
  · rcases hTU with ⟨g, hg⟩
    have hRnorm : (R : Subgroup (PSL2MatrixGroup K)) ≤
        Subgroup.normalizer (T : Set (PSL2MatrixGroup K)) := by
      apply subgroup_le_normalizer_of_conj_mem T (R : Subgroup _)
      intro x hx hh
      let Tconj : Subgroup (PSL2MatrixGroup K) :=
        T.map ((MulAut.conj (x : PSL2MatrixGroup K)).toMonoidHom)
      have hTconjEq : Tconj = T := by
        apply hTuniq
        refine ⟨?_, ?_⟩
        · change (z : PSL2MatrixGroup K) ∈
            T.map ((MulAut.conj (x : PSL2MatrixGroup K)).toMonoidHom)
          rw [Subgroup.mem_map]
          refine ⟨(z : PSL2MatrixGroup K), hzT.1, ?_⟩
          change (x : PSL2MatrixGroup K) * (z : _) *
              (x : PSL2MatrixGroup K)⁻¹ = (z : _)
          have hcz := hzcR x
          calc
            (x : PSL2MatrixGroup K) * (z : _) *
                (x : PSL2MatrixGroup K)⁻¹ =
                ((z : _) * (x : PSL2MatrixGroup K)) *
                  (x : PSL2MatrixGroup K)⁻¹ := by rw [hcz.symm]
            _ = (z : _) := by simp [mul_assoc]
        · simpa [Tconj, Family] using hfamily_map T (x : PSL2MatrixGroup K) (by
            right; left; exact ⟨g, hg⟩)
      have hmap : (x : PSL2MatrixGroup K) * hx *
          (x : PSL2MatrixGroup K)⁻¹ ∈ Tconj := by
        change (x : PSL2MatrixGroup K) * hx *
            (x : PSL2MatrixGroup K)⁻¹ ∈
          T.map ((MulAut.conj (x : PSL2MatrixGroup K)).toMonoidHom)
        rw [Subgroup.mem_map]
        exact ⟨hx, hh, rfl⟩
      rw [hTconjEq] at hmap
      exact hmap
    obtain ⟨U0, hU0cyclic, hU0card, hU0normalizer⟩ :=
      BenderSuzuki.External.huppert_II_8_3_split_torus_normalizer_card
        (F := K) (p := p) (f := f) hKcard
    have hU0card_gt : 1 < Nat.card U0 := by
      have hgcdpos : 0 < Nat.gcd (Nat.card K - 1) 2 :=
        Nat.gcd_pos_of_pos_right _ (by norm_num)
      have hgcdle : Nat.gcd (Nat.card K - 1) 2 ≤ 2 :=
        Nat.gcd_le_right _ (by norm_num)
      rw [hU0card]
      have hthree : 3 ≤
          (Nat.card K - 1) / Nat.gcd (Nat.card K - 1) 2 := by
        apply (Nat.le_div_iff_mul_le hgcdpos).2
        omega
      omega
    have hU0ne : U0 ≠ ⊥ := by
      rw [← Subgroup.one_lt_card_iff_ne_bot]
      exact hU0card_gt
    have hU0align : ∃ a : PSL2MatrixGroup K,
        U0 = U.map (MulAut.conj a).toMonoidHom := by
      obtain ⟨u, hu_ne⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hU0ne
      have huG : (u : PSL2MatrixGroup K) ≠ 1 := by
        intro hu
        apply hu_ne
        apply Subtype.ext
        exact hu
      obtain ⟨T0, huT0, hT0uniq⟩ := hpart (u : PSL2MatrixGroup K) huG
      have hU0leT0 : U0 ≤ T0 :=
          BenderSuzuki.lemma114_cyclic_le_unique_partition_family Family
          hpartitionFamily huG huT0.1 (by simpa [Family] using huT0.2)
          u.property hU0cyclic
      rcases huT0.2 with hT0P | hT0U | hT0S
      · exfalso
        rcases hT0P with ⟨g, hg⟩
        have hcop : Nat.Coprime (Nat.card U0) (Nat.card T0) := by
          rw [hg, Subgroup.card_map_of_injective
            (MulAut.conj g).injective]
          rw [hU0card, hP0card]
          exact (BenderSuzuki.lemma114_q_coprime_split_order
            (Nat.card K) Nat.card_pos).symm
        exact huG (BenderSuzuki.lemma114_mem_eq_one_of_coprime_card U0 T0 hcop
          u.property (hU0leT0 u.property))
      · rcases hT0U with ⟨a, ha⟩
        refine ⟨a, ?_⟩
        calc
          U0 = T0 := Subgroup.eq_of_le_of_card_ge hU0leT0 (by
            rw [ha, Subgroup.card_map_of_injective
              (MulAut.conj a).injective, hU0card, hUcard])
          _ = U.map (MulAut.conj a).toMonoidHom := ha
      · exfalso
        rcases hT0S with ⟨g, hg⟩
        have hcop : Nat.Coprime (Nat.card U0) (Nat.card T0) := by
          rw [hg, Subgroup.card_map_of_injective
            (MulAut.conj g).injective]
          rw [hU0card, hScard]
          exact BenderSuzuki.lemma114_split_nonsplit_order_coprime
            (Nat.card K) (Finite.one_lt_card (α := K))
        exact huG (BenderSuzuki.lemma114_mem_eq_one_of_coprime_card U0 T0 hcop
          u.property (hU0leT0 u.property))
    obtain ⟨a, ha⟩ := hU0align
    let b : PSL2MatrixGroup K := g * a⁻¹
    have hTmap : T = U0.map (MulAut.conj b).toMonoidHom := by
      have heq :
          (MulEquiv.toMonoidHom (MulAut.conj b)).comp
              (MulEquiv.toMonoidHom (MulAut.conj a)) =
            MulEquiv.toMonoidHom (MulAut.conj g) := by
        apply MonoidHom.ext
        intro x
        change b * (a * x * a⁻¹) * b⁻¹ = g * x * g⁻¹
        have hb_inv : b⁻¹ = a * g⁻¹ := by
          dsimp [b]
          rw [mul_inv_rev, inv_inv]
        rw [hb_inv]
        rw [show b = g * a⁻¹ by rfl]
        simp only [mul_assoc]
        rw [@inv_mul_cancel_left (PSL2MatrixGroup K) _]
        rw [@inv_mul_cancel_left (PSL2MatrixGroup K) _]
      rw [hg, ha, Subgroup.map_map, heq]
    have hTnormcard :
        Nat.card (Subgroup.normalizer (T : Set (PSL2MatrixGroup K))) =
          2 * Nat.card T := by
      calc
        Nat.card (Subgroup.normalizer (T : Set (PSL2MatrixGroup K))) =
            Nat.card ((Subgroup.normalizer (U0 : Set (PSL2MatrixGroup K))).map
              (MulAut.conj b).toMonoidHom) := by
          rw [hTmap, Subgroup.map_equiv_normalizer_eq]
        _ = Nat.card (Subgroup.normalizer (U0 : Set (PSL2MatrixGroup K))) := by
          rw [Subgroup.card_map_of_injective (K :=
            Subgroup.normalizer (U0 : Set (PSL2MatrixGroup K)))
            (f := (MulAut.conj b).toMonoidHom) (MulAut.conj b).injective]
        _ = 2 * Nat.card U0 := hU0normalizer U0 le_rfl hU0ne
        _ = 2 * Nat.card T := by
          rw [hg, Subgroup.card_map_of_injective (K := U)
            (f := (MulAut.conj g).toMonoidHom) (MulAut.conj g).injective]
          rw [hU0card, hUcard]
    have hRodd : Odd (Nat.card (R : Subgroup (PSL2MatrixGroup K))) := by
      rw [hk]
      exact (hrFact.out.odd_of_ne_two hrne).pow
    have hTcyclic : IsCyclic T := by
      rw [hg]
      exact (MulEquiv.subgroupMap (MulAut.conj g) U).isCyclic.mp hUc
    let : IsCyclic T := hTcyclic
    exact Subgroup.isCyclic_of_le
      (BenderSuzuki.lemma114_odd_subgroup_le_of_normalizer_card_two hRnorm hRodd hTnormcard)

  · rcases hTS with ⟨g, hg⟩
    have hRnorm : (R : Subgroup (PSL2MatrixGroup K)) ≤
        Subgroup.normalizer (T : Set (PSL2MatrixGroup K)) := by
      apply subgroup_le_normalizer_of_conj_mem T (R : Subgroup _)
      intro x hx hh
      let Tconj : Subgroup (PSL2MatrixGroup K) :=
        T.map ((MulAut.conj (x : PSL2MatrixGroup K)).toMonoidHom)
      have hTconjEq : Tconj = T := by
        apply hTuniq
        refine ⟨?_, ?_⟩
        · change (z : PSL2MatrixGroup K) ∈
            T.map ((MulAut.conj (x : PSL2MatrixGroup K)).toMonoidHom)
          rw [Subgroup.mem_map]
          refine ⟨(z : PSL2MatrixGroup K), hzT.1, ?_⟩
          change (x : PSL2MatrixGroup K) * (z : _) *
              (x : PSL2MatrixGroup K)⁻¹ = (z : _)
          have hcz := hzcR x
          calc
            (x : PSL2MatrixGroup K) * (z : _) *
                (x : PSL2MatrixGroup K)⁻¹ =
                ((z : _) * (x : PSL2MatrixGroup K)) *
                  (x : PSL2MatrixGroup K)⁻¹ := by rw [hcz.symm]
            _ = (z : _) := by simp [mul_assoc]
        · simpa [Tconj, Family] using hfamily_map T (x : PSL2MatrixGroup K) (by
            right; right; exact ⟨g, hg⟩)
      have hmap : (x : PSL2MatrixGroup K) * hx *
          (x : PSL2MatrixGroup K)⁻¹ ∈ Tconj := by
        change (x : PSL2MatrixGroup K) * hx *
            (x : PSL2MatrixGroup K)⁻¹ ∈
          T.map ((MulAut.conj (x : PSL2MatrixGroup K)).toMonoidHom)
        rw [Subgroup.mem_map]
        exact ⟨hx, hh, rfl⟩
      rw [hTconjEq] at hmap
      exact hmap
    obtain ⟨S0, hS0cyclic, hS0card, hS0normalizer⟩ :=
      BenderSuzuki.External.huppert_II_8_4_nonsplit_torus_normalizer_card
        (F := K) (p := p) (f := f) hKcard
    have hS0card_gt : 1 < Nat.card S0 := by
      have hgcdpos : 0 < Nat.gcd (Nat.card K - 1) 2 :=
        Nat.gcd_pos_of_pos_right _ (by norm_num)
      have hgcdle : Nat.gcd (Nat.card K - 1) 2 ≤ 2 :=
        Nat.gcd_le_right _ (by norm_num)
      rw [hS0card]
      have hfour : 4 ≤
          (Nat.card K + 1) / Nat.gcd (Nat.card K - 1) 2 := by
        apply (Nat.le_div_iff_mul_le hgcdpos).2
        omega
      omega
    have hS0ne : S0 ≠ ⊥ := by
      rw [← Subgroup.one_lt_card_iff_ne_bot]
      exact hS0card_gt
    have hS0align : ∃ a : PSL2MatrixGroup K,
        S0 = S.map (MulAut.conj a).toMonoidHom := by
      obtain ⟨u, hu_ne⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hS0ne
      have huG : (u : PSL2MatrixGroup K) ≠ 1 := by
        intro hu
        apply hu_ne
        apply Subtype.ext
        exact hu
      obtain ⟨T0, huT0, hT0uniq⟩ := hpart (u : PSL2MatrixGroup K) huG
      have hS0leT0 : S0 ≤ T0 :=
          BenderSuzuki.lemma114_cyclic_le_unique_partition_family Family
          hpartitionFamily huG huT0.1 (by simpa [Family] using huT0.2)
          u.property hS0cyclic
      rcases huT0.2 with hT0P | hT0U | hT0S
      · exfalso
        rcases hT0P with ⟨g, hg⟩
        have hcop : Nat.Coprime (Nat.card S0) (Nat.card T0) := by
          rw [hg, Subgroup.card_map_of_injective
            (MulAut.conj g).injective]
          rw [hS0card, hP0card]
          exact (BenderSuzuki.lemma114_q_coprime_nonsplit_order
            (Nat.card K) Nat.card_pos).symm
        exact huG (BenderSuzuki.lemma114_mem_eq_one_of_coprime_card S0 T0 hcop
          u.property (hS0leT0 u.property))
      · exfalso
        rcases hT0U with ⟨g, hg⟩
        have hcop : Nat.Coprime (Nat.card S0) (Nat.card T0) := by
          rw [hg, Subgroup.card_map_of_injective
            (MulAut.conj g).injective]
          rw [hS0card, hUcard]
          exact (BenderSuzuki.lemma114_split_nonsplit_order_coprime
            (Nat.card K) (Finite.one_lt_card (α := K))).symm
        exact huG (BenderSuzuki.lemma114_mem_eq_one_of_coprime_card S0 T0 hcop
          u.property (hS0leT0 u.property))
      · rcases hT0S with ⟨a, ha⟩
        refine ⟨a, ?_⟩
        calc
          S0 = T0 := Subgroup.eq_of_le_of_card_ge hS0leT0 (by
            rw [ha, Subgroup.card_map_of_injective
              (MulAut.conj a).injective, hS0card, hScard])
          _ = S.map (MulAut.conj a).toMonoidHom := ha
    obtain ⟨a, ha⟩ := hS0align
    let b : PSL2MatrixGroup K := g * a⁻¹
    have hTmap : T = S0.map (MulAut.conj b).toMonoidHom := by
      have heq :
          (MulEquiv.toMonoidHom (MulAut.conj b)).comp
              (MulEquiv.toMonoidHom (MulAut.conj a)) =
            MulEquiv.toMonoidHom (MulAut.conj g) := by
        apply MonoidHom.ext
        intro x
        change b * (a * x * a⁻¹) * b⁻¹ = g * x * g⁻¹
        have hb_inv : b⁻¹ = a * g⁻¹ := by
          dsimp [b]
          rw [mul_inv_rev, inv_inv]
        rw [hb_inv]
        rw [show b = g * a⁻¹ by rfl]
        simp only [mul_assoc]
        rw [@inv_mul_cancel_left (PSL2MatrixGroup K) _]
        rw [@inv_mul_cancel_left (PSL2MatrixGroup K) _]
      rw [hg, ha, Subgroup.map_map, heq]
    have hTnormcard :
        Nat.card (Subgroup.normalizer (T : Set (PSL2MatrixGroup K))) =
          2 * Nat.card T := by
      calc
        Nat.card (Subgroup.normalizer (T : Set (PSL2MatrixGroup K))) =
            Nat.card ((Subgroup.normalizer (S0 : Set (PSL2MatrixGroup K))).map
              (MulAut.conj b).toMonoidHom) := by
          rw [hTmap, Subgroup.map_equiv_normalizer_eq]
        _ = Nat.card (Subgroup.normalizer (S0 : Set (PSL2MatrixGroup K))) := by
          rw [Subgroup.card_map_of_injective (K :=
            Subgroup.normalizer (S0 : Set (PSL2MatrixGroup K)))
            (f := (MulAut.conj b).toMonoidHom) (MulAut.conj b).injective]
        _ = 2 * Nat.card S0 := hS0normalizer
        _ = 2 * Nat.card T := by
          rw [hg, Subgroup.card_map_of_injective (K := S)
            (f := (MulAut.conj g).toMonoidHom) (MulAut.conj g).injective]
          rw [hS0card, hScard]
    have hRodd : Odd (Nat.card (R : Subgroup (PSL2MatrixGroup K))) := by
      rw [hk]
      exact (hrFact.out.odd_of_ne_two hrne).pow
    have hTcyclic : IsCyclic T := by
      rw [hg]
      exact (MulEquiv.subgroupMap (MulAut.conj g) S).isCyclic.mp hSc
    let : IsCyclic T := hTcyclic
    exact Subgroup.isCyclic_of_le
      (BenderSuzuki.lemma114_odd_subgroup_le_of_normalizer_card_two hRnorm hRodd hTnormcard)


end CFSG.GorensteinWalter
