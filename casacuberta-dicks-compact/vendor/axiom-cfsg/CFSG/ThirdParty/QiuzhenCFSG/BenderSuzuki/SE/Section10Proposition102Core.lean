/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Section10Proposition102Core.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.II1Section4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Interfaces
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84Sylow
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma101
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma104
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma106
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Proposition102Algebra
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Proposition102Nilpotent
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section9
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.FinalTheorem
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Mackey
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection10.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection11.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection12.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_11
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_13
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_14
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_15
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_16
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_18
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_19
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_Common
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_13
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_14
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_15
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_16
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_Field
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_Quotient
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_SourceData
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_CalT
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_Correction
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_Delta
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_Conclusion
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_11
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5_to_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_b
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_c
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_8_a
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_8_b
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.PFsection8_13
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection9.Basic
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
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
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Section 10, Proposition 10.2(a)

This module assembles Lemmas 10.1 and 10.6 into the commutator identities of
Proposition 10.2(a).  In particular, the displayed source equality involving
`O^p(E)` is not assumed: the needed derived-subgroup equality is proved from
the checked factorization `E = E' P` and solvability.
-/

noncomputable section

set_option maxHeartbeats 2000000

namespace CFSG.BenderSuzuki

open PFAppendixIII PFchapter1section1
open scoped Pointwise IsMulCommutative commutatorElement

universe u

/-- A factor centralized by `P` does not contribute to the commutator with
`P`. -/
public theorem proposition102_commutator_sup_eq_left
    {X : Type u} [Group X]
    {E C P D : Subgroup X}
    (hD : D = E ⊔ C)
    (hCnormE : C ≤ Subgroup.normalizer (E : Set X))
    (hCcentralP : C ≤ Subgroup.centralizer (P : Set X)) :
    ⁅D, P⁆ = ⁅E, P⁆ := by
  apply le_antisymm
  · rw [Subgroup.commutator_le]
    intro x hx p hp
    have hxprod : x ∈ (E : Set X) * (C : Set X) := by
      rw [← Subgroup.coe_mul_of_right_le_normalizer_left E C hCnormE]
      rw [← hD]
      exact hx
    rcases Set.mem_mul.mp hxprod with ⟨e, he, c, hc, hec⟩
    have hcp : ⁅c, p⁆ = 1 := by
      exact commutatorElement_eq_one_iff_commute.mpr
        (Subgroup.mem_centralizer_iff.mp (hCcentralP hc) p hp).symm
    rw [← hec, commutator_mul_left, hcp]
    simpa using Subgroup.commutator_mem_commutator he hp
  · exact Subgroup.commutator_mono
      (by rw [hD]; exact le_sup_left) le_rfl

/-- The Frattini argument in the opening of the proof of Proposition 10.2:
`D = E C_A(P)`. -/
public theorem proposition102_D_eq_E_sup_C
    {X : Type u} [Group X] [Finite X]
    {M W D : Subgroup X} {t : X}
    (hW : IsMinimalNormalSupplement M D W)
    (hDle : D ≤ M)
    (d : Lemma101Conclusion M W D (W ⊓ D) (peterfalviV D t) t) :
    D = (W ⊓ D) ⊔ lemma104C d := by
  classical
  let E : Subgroup X := W ⊓ D
  let P : Subgroup X := d.choice.P
  let C : Subgroup X := lemma104C d
  let : Fact d.choice.p.Prime := ⟨d.choice.p_prime⟩
  have hED : E ≤ D := inf_le_right
  have hEnormal : (E.subgroupOf D).Normal := by
    simpa [E] using hW.inf_normal_in_right hDle
  have hFrattini : E ⊔ normalizerIn D P = D := by
    simpa [E, P] using
      normal_sup_normalizerIn_eq_of_sylow hED hEnormal d.choice.S
        d.choice.P_eq_map.symm
  have hPE : P ≤ E := by
    change d.choice.P ≤ W ⊓ D
    rw [d.choice.P_eq_map]
    exact Subgroup.map_subtype_le (d.choice.S : Subgroup ↥(W ⊓ D))
  have hEP : E ⊔ P = E := sup_eq_left.mpr hPE
  have hNorm : normalizerIn D P = C ⊔ P := by
    simpa [P, C, lemma104C] using d.normalizer_factorization.1
  symm
  calc
    E ⊔ C = (E ⊔ P) ⊔ C := by rw [hEP]
    _ = E ⊔ (C ⊔ P) := by ac_rfl
    _ = E ⊔ normalizerIn D P := by rw [hNorm]
    _ = D := hFrattini

/-- Lemma 10.6 identifies the fixed-point-free subgroup `H=K[A,P]` and the
ambient commutator `[D,P]`. -/
public theorem proposition102_H_core
    {X : Type u} [Group X] [Finite X]
    {M W D : Subgroup X} {t : X}
    (d : Lemma101Conclusion M W D (W ⊓ D) (peterfalviV D t) t)
    (d106 : Lemma106Conclusion M W D (W ⊓ D)
      (peterfalviV D t) t d)
    (ht : IsInvolution t)
    (hDodd : Odd (Nat.card D))
    (hDnorm : t ∈ Subgroup.normalizer (D : Set X)) :
    subgroupCentralizerIn (lemma106H d) d.choice.P = ⊥ ∧
      ⁅D, d.choice.P⁆ = lemma106H d := by
  classical
  let p : ℕ := d.choice.p
  let P : Subgroup X := d.choice.P
  let K : Subgroup X := Subgroup.closure (peterfalviKSet D t)
  let A : Subgroup X := d.choice.initial.A1
  let N : Subgroup X := K ⊔ A
  let C : Subgroup X := lemma104C d
  let H : Subgroup X := lemma106H d
  have hp : p.Prime := by simpa [p] using d.choice.p_prime
  let : Fact p.Prime := ⟨hp⟩
  let : IsMulCommutative P :=
    (isCyclic_of_prime_card (by simpa [P] using d.P_card)).isMulCommutative
  have hA_V : A ≤ peterfalviV D t := by
    dsimp [A]
    rw [d.choice.initial.A1_eq]
    exact inf_le_left
  have hV_D : peterfalviV D t ≤ D := inf_le_left
  have hA_D : A ≤ D := hA_V.trans hV_D
  have hK_D : K ≤ D := by
    rw [Subgroup.closure_le]
    intro x hx
    exact hx.1
  have hN_D : N ≤ D := sup_le hK_D hA_D
  have hP_D : P ≤ D := by
    obtain ⟨Q, hQ⟩ := d.P_sylow_D
    change d.choice.P ≤ D
    rw [hQ]
    exact Subgroup.map_subtype_le (Q : Subgroup D)
  have hA_normal_V : (A.subgroupOf (peterfalviV D t)).Normal := by
    simpa [A] using d.choice.initial.A1_normal_V
  have hPnormA : P ≤ Subgroup.normalizer (A : Set X) :=
    d.choice.P_le_V.trans
      ((Subgroup.normal_subgroupOf_iff_le_normalizer hA_V).mp hA_normal_V)
  have hK_normal_D : (K.subgroupOf D).Normal := by
    simpa [K] using lemma101_peterfalviKernel_normal ht hDodd hDnorm
  have hDnormK : D ≤ Subgroup.normalizer (K : Set X) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hK_D).mp hK_normal_D
  have hPnormK : P ≤ Subgroup.normalizer (K : Set X) := hP_D.trans hDnormK
  have hAnormK : A ≤ Subgroup.normalizer (K : Set X) := hA_D.trans hDnormK
  have hAP_le_A : ⁅A, P⁆ ≤ A := by
    rw [Subgroup.commutator_le]
    intro a ha q hq
    have hqnorm : q ∈ Subgroup.normalizer (A : Set X) := hPnormA hq
    have hconj : q * a⁻¹ * q⁻¹ ∈ A :=
      (Subgroup.mem_normalizer_iff.mp hqnorm a⁻¹).1 (A.inv_mem ha)
    simpa [commutatorElement_def, mul_assoc] using A.mul_mem ha hconj
  have hAPnorm : P ≤
      Subgroup.normalizer ((⁅A, P⁆ : Subgroup X) : Set X) := by
    have hAPnormal : ((⁅A, P⁆).subgroupOf (A ⊔ P)).Normal :=
      commutator_normal_in_sup A P
    exact le_sup_right.trans
      ((Subgroup.normal_subgroupOf_iff_le_normalizer (commutator_le_sup A P)).mp
        hAPnormal)
  have hPnormH : P ≤ Subgroup.normalizer (H : Set X) := by
    intro q hq
    exact mem_normalizer_sup_of_mem_normalizers (hPnormK hq) (hAPnorm hq)
  have hH_le_N : H ≤ N := by
    apply sup_le
    · exact le_sup_left
    · exact hAP_le_A.trans le_sup_right
  have hCentNP : subgroupCentralizerIn N P = C := by
    simpa [N, P, C, K, A] using d106.centralizer_kernel_sup_A1
  have hHcentral : subgroupCentralizerIn H P = ⊥ := by
    rw [Subgroup.eq_bot_iff_forall]
    intro x hx
    have hxC : x ∈ C := by
      have hxNP : x ∈ subgroupCentralizerIn N P := ⟨hH_le_N hx.1, hx.2⟩
      rw [hCentNP] at hxNP
      exact hxNP
    exact Subgroup.disjoint_def.mp d106.normal_complement.disjoint_D
      (Subgroup.mem_sup_left hx.1) hxC
  have hKcentral : subgroupCentralizerIn K P = ⊥ := by
    rw [Subgroup.eq_bot_iff_forall]
    intro x hx
    have hxH : x ∈ subgroupCentralizerIn H P :=
      ⟨Subgroup.mem_sup_left hx.1, hx.2⟩
    rw [hHcentral] at hxH
    exact hxH
  have hNnormal : (N.subgroupOf D).Normal := by
    have hNeq : N = (pPrimeCore p D).map D.subtype := by
      simpa [N, K, A, p] using d.kernel_sup_A1_eq_pPrimeCore
    have hNsub : N.subgroupOf D = pPrimeCore p D := by
      rw [hNeq]
      exact subgroupOf_map_subtype_eq (pPrimeCore p D)
    rw [hNsub]
    exact pPrimeCore_normal
  have hDnormN : D ≤ Subgroup.normalizer (N : Set X) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hN_D).mp hNnormal
  have hPnormN : P ≤ Subgroup.normalizer (N : Set X) := hP_D.trans hDnormN
  have hKsolv : Group.IsSolvable K :=
    odd_order_theorem K (hDodd.of_dvd_nat (Subgroup.card_dvd_of_le hK_D))
  have hcopPN : Nat.Coprime (Nat.card P) (Nat.card N) := by
    have hNeq : N = (pPrimeCore p D).map D.subtype := by
      simpa [N, K, A, p] using d.kernel_sup_A1_eq_pPrimeCore
    have hcardN : Nat.card N = Nat.card (pPrimeCore p D) := by
      rw [hNeq, Subgroup.card_map_of_injective D.subtype_injective]
    rw [hcardN]
    simpa [P, p, d.P_card] using
      (pPrimeCore_coprime_card (p := p) (G := D))
  have hcopPK : Nat.Coprime (Nat.card P) (Nat.card K) :=
    Nat.Coprime.of_dvd_right
      (Subgroup.card_dvd_of_le le_sup_left) hcopPN
  have hKcomm : K = ⁅K, P⁆ :=
    lemma106_eq_commutator_of_coprime_fixedPointFree K P hPnormK
      hKsolv hcopPK hKcentral
  have hNcomm : ⁅N, P⁆ = H := by
    change ⁅K ⊔ A, P⁆ = K ⊔ ⁅A, P⁆
    exact lemma106_commutator_sup_eq hAnormK hPnormK hKcomm.symm
  have hNsupP : N ⊔ P = D := by
    apply le_antisymm
    · exact sup_le hN_D hP_D
    · intro x hxD
      have hxprod : x ∈ (K : Set X) * (A : Set X) * (P : Set X) := by
        rw [← d.D_eq_kernel_mul_A1_mul_P]
        exact hxD
      rcases Set.mem_mul.mp hxprod with ⟨ka, hka, q, hqP, hkaq⟩
      rcases Set.mem_mul.mp hka with ⟨k, hkK, a, haA, hkaa⟩
      rw [← hkaq, ← hkaa]
      have hkN : k ∈ N := (show K ≤ N from le_sup_left) hkK
      have haN : a ∈ N := (show A ≤ N from le_sup_right) haA
      have hkNP : k ∈ N ⊔ P := (show N ≤ N ⊔ P from le_sup_left) hkN
      have haNP : a ∈ N ⊔ P := (show N ≤ N ⊔ P from le_sup_left) haN
      have hqNP : q ∈ N ⊔ P := (show P ≤ N ⊔ P from le_sup_right) hqP
      exact (N ⊔ P).mul_mem ((N ⊔ P).mul_mem hkNP haNP) hqNP
  have hPcentral : P ≤ Subgroup.centralizer (P : Set X) := by
    intro x hx
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    exact congrArg Subtype.val
      (mul_comm (⟨x, hx⟩ : P) (⟨y, hy⟩ : P)).symm
  have hDcomm : ⁅D, P⁆ = H := by
    rw [lemma106_commutator_sup_right_eq hNsupP.symm hPnormN hPcentral]
    exact hNcomm
  exact ⟨by simpa [H, P] using hHcentral,
    by simpa [H, P] using hDcomm⟩

/-- The part (a) identities and the fixed-point-free field needed for part
(b). -/
public structure Proposition102PartAConclusion
    {X : Type u} [Group X] [Finite X]
    (M W D E V : Subgroup X) (t : X)
    (d : Lemma101Conclusion M W D E V t) : Prop where
  E_eq_H_mul_P :
    (E : Set X) = (lemma106H d : Set X) * (d.choice.P : Set X)
  derived_eq_H :
    (derivedSubgroup E).map E.subtype = lemma106H d
  commutator_eq_H : ⁅E, d.choice.P⁆ = lemma106H d
  derived_inf_V :
    (derivedSubgroup E).map E.subtype ⊓ V =
      ⁅d.choice.initial.A1, d.choice.P⁆
  centralizer_derived_P :
    subgroupCentralizerIn ((derivedSubgroup E).map E.subtype) d.choice.P = ⊥

/-- Checked assembly of Proposition 10.2(a), with the fixed-point-free
centralizer retained for the nilpotence argument in part (b). -/
public theorem proposition102_part_a
    {X : Type u} [Group X] [Finite X]
    {M W D : Subgroup X} {t : X}
    (hW : IsMinimalNormalSupplement M D W)
    (hDle : D ≤ M)
    (d : Lemma101Conclusion M W D (W ⊓ D) (peterfalviV D t) t)
    (d106 : Lemma106Conclusion M W D (W ⊓ D)
      (peterfalviV D t) t d)
    (ht : IsInvolution t)
    (hDodd : Odd (Nat.card D))
    (hDnorm : t ∈ Subgroup.normalizer (D : Set X)) :
    Proposition102PartAConclusion M W D (W ⊓ D)
      (peterfalviV D t) t d := by
  classical
  let E : Subgroup X := W ⊓ D
  let P : Subgroup X := d.choice.P
  let C : Subgroup X := lemma104C d
  let H : Subgroup X := lemma106H d
  let : Fact d.choice.p.Prime := ⟨d.choice.p_prime⟩
  let : IsMulCommutative P :=
    (isCyclic_of_prime_card (by simpa [P] using d.P_card)).isMulCommutative
  have hED : E ≤ D := inf_le_right
  have hEsolv : Group.IsSolvable E :=
    odd_order_theorem E
      (hDodd.of_dvd_nat (Subgroup.card_dvd_of_le hED))
  have hPE : P ≤ E := by
    change d.choice.P ≤ W ⊓ D
    rw [d.choice.P_eq_map]
    exact Subgroup.map_subtype_le (d.choice.S : Subgroup ↥(W ⊓ D))
  obtain ⟨hHcentral, hDcomm⟩ :=
    (show subgroupCentralizerIn H P = ⊥ ∧ ⁅D, P⁆ = H from by
      simpa [H, P] using proposition102_H_core d d106 ht hDodd hDnorm)
  have hE_normal : (E.subgroupOf D).Normal := by
    simpa [E] using hW.inf_normal_in_right hDle
  have hDnormE : D ≤ Subgroup.normalizer (E : Set X) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hED).mp hE_normal
  have hCcentralP : C ≤ Subgroup.centralizer (P : Set X) := by
    change d.choice.initial.A1 ⊓
      Subgroup.centralizer (d.choice.P : Set X) ≤
      Subgroup.centralizer (d.choice.P : Set X)
    exact inf_le_right
  have hC_D : C ≤ D := by
    change d.choice.initial.A1 ⊓
      Subgroup.centralizer (d.choice.P : Set X) ≤ D
    exact inf_le_left.trans (by
      have hAV : d.choice.initial.A1 ≤ peterfalviV D t := by
        rw [d.choice.initial.A1_eq]
        exact inf_le_left
      exact hAV.trans inf_le_left)
  have hCnormE : C ≤ Subgroup.normalizer (E : Set X) := hC_D.trans hDnormE
  have hD_eq : D = E ⊔ C := by
    simpa [E, C] using proposition102_D_eq_E_sup_C hW hDle d
  have hEder : (derivedSubgroup E).map E.subtype = ⁅E, P⁆ := by
    apply map_derivedSubgroup_eq_commutator_of_solvable_mul hPE hEsolv
      (inferInstance : IsMulCommutative P)
    simpa [E, P] using d.E_eq_derived_mul_P
  have hEcommH : ⁅E, P⁆ = H :=
    (proposition102_commutator_sup_eq_left hD_eq hCnormE hCcentralP).symm.trans
      hDcomm
  have hderivedH : (derivedSubgroup E).map E.subtype = H :=
    hEder.trans hEcommH
  have hEmul : (E : Set X) = (H : Set X) * (P : Set X) := by
    calc
      (E : Set X) =
          ((derivedSubgroup E).map E.subtype : Set X) * (P : Set X) := by
        simpa [E, P] using d.E_eq_derived_mul_P
      _ = (H : Set X) * (P : Set X) := by rw [hderivedH]
  have hinf : (derivedSubgroup E).map E.subtype ⊓ peterfalviV D t =
      ⁅d.choice.initial.A1, d.choice.P⁆ := by
    rw [hderivedH]
    simpa [H] using d106.kernel_commutator_inf_V
  have hcentral :
      subgroupCentralizerIn ((derivedSubgroup E).map E.subtype) P = ⊥ := by
    rw [hderivedH]
    exact hHcentral
  exact {
    E_eq_H_mul_P := by simpa [E, H, P] using hEmul
    derived_eq_H := by simpa [E, H] using hderivedH
    commutator_eq_H := by simpa [E, H, P] using hEcommH
    derived_inf_V := by simpa [E] using hinf
    centralizer_derived_P := by simpa [E, P] using hcentral }

/-- The derived subgroup in part (a) is nilpotent by the checked
fixed-point-free prime-order endpoint. -/
public theorem proposition102_derived_nilpotent
    {X : Type u} [Group X] [Finite X]
    {M W D E V : Subgroup X} {t : X}
    {d : Lemma101Conclusion M W D E V t}
    (h : Proposition102PartAConclusion M W D E V t d) :
    Group.IsNilpotent ((derivedSubgroup E).map E.subtype) := by
  let P : Subgroup X := d.choice.P
  let H : Subgroup X := (derivedSubgroup E).map E.subtype
  have hPE : P ≤ E := by
    change d.choice.P ≤ E
    rw [d.choice.P_eq_map]
    exact Subgroup.map_subtype_le (d.choice.S : Subgroup E)
  have hHnormalE : (H.subgroupOf E).Normal := by
    change (((derivedSubgroup E).map E.subtype).subgroupOf E).Normal
    rw [subgroupOf_map_subtype_eq]
    infer_instance
  have hPnormH : P ≤ Subgroup.normalizer (H : Set X) :=
    hPE.trans
      ((Subgroup.normal_subgroupOf_iff_le_normalizer
        (Subgroup.map_subtype_le (derivedSubgroup E))).mp hHnormalE)
  have hPprime : Nat.Prime (Nat.card P) := by
    simpa [P, d.P_card] using d.choice.p_prime
  apply proposition102_nilpotent_of_prime_fixedPointFree H P hPnormH hPprime
  simpa [H, P] using h.centralizer_derived_P

end CFSG.BenderSuzuki
