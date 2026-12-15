/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/ComponentCentralizingFittingLeLayer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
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
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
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
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PerfectNormalLinearModelSimple
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QuasisimpleOfCentralExtension
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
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
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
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
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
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
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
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
public import Mathlib.FieldTheory.Finite.Basic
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
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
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
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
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
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple

namespace CFSG
end CFSG
open CFSG

/-!
# Absorption of a component centralizing the Fitting subgroup

This is the specialized Bender 1.7(v) core needed by Gorenstein--Walter
Lemma 2.5.  For a finite `D`-group `B`, a component of another subgroup that
is contained in `B` and centralizes `F(B)` lies in the layer `E(B)`.
-/

noncomputable section

open scoped Pointwise

namespace CFSG.GorensteinWalter

universe u

/-- A component contained in a finite `D`-group and centralizing its Fitting
subgroup is absorbed by the `D`-group's component layer. -/
public theorem component_le_componentLayerOf_of_isDGroup_of_centralizes_fitting
    {G : Type u} [Group G] [Finite G]
    (A B K : Subgroup G)
    (hD : IsDGroup B)
    (hK : IsComponentOf K A)
    (hKB : K ≤ B)
    (hKF : ⁅K, fittingSubgroupOf B⁆ = ⊥) :
    K ≤ componentLayerOf B := by
  classical
  let Ki : Subgroup B := K.subgroupOf B
  let eKi : Ki ≃* K := Subgroup.subgroupOfEquivOfLe hKB
  have hKne : K ≠ ⊥ :=
    (Subgroup.nontrivial_iff_ne_bot K).mp hK.2.2.1
  have hKine : Ki ≠ ⊥ := by
    intro hbot
    apply hKne
    have hmap : Ki.map B.subtype = K :=
      Subgroup.map_subgroupOf_eq_of_le hKB
    rw [hbot, Subgroup.map_bot] at hmap
    exact hmap.symm
  have hKiperf : Group.IsPerfect Ki := by
    let : Group.IsPerfect K := (Group.isPerfect_def).2 hK.2.2.2.1
    exact Group.IsPerfect.ofSurjective
      (f := eKi.symm.toMonoidHom) eKi.symm.surjective
  let : Group.IsPerfect Ki := hKiperf
  have hKcG : K ≤ Subgroup.centralizer (fittingSubgroupOf B : Set G) :=
    (Subgroup.commutator_eq_bot_iff_le_centralizer).mp hKF
  have hKiC : Ki ≤ Subgroup.centralizer (fittingSubgroup B : Set B) := by
    intro x hx
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    apply Subtype.ext
    have hxK : (x : G) ∈ K := Subgroup.mem_subgroupOf.mp hx
    have hyF : (y : G) ∈ fittingSubgroupOf B :=
      Subgroup.mem_map.mpr ⟨y, hy, rfl⟩
    exact Subgroup.mem_centralizer_iff.mp (hKcG hxK) (y : G) hyF
  let N : Subgroup B := Subgroup.normalClosure (Ki : Set B)
  have hKiN : Ki ≤ N := Subgroup.le_normalClosure
  have hNnormal : N.Normal := Subgroup.normalClosure_normal
  let : N.Normal := hNnormal
  have hNne : N ≠ ⊥ := by
    intro hbot
    apply hKine
    exact le_bot_iff.mp (hKiN.trans (le_of_eq hbot))
  have hNperf : Group.IsPerfect N := by
    apply Subgroup.isPerfect_iff.mpr
    apply le_antisymm
    · exact Subgroup.commutator_le_left (H₁ := N) (H₂ := N)
    · apply Subgroup.normalClosure_le_normal
      intro x hx
      have hx' : x ∈ ⁅Ki, Ki⁆ := by
        rw [Subgroup.commutator_eq_self]
        exact hx
      exact Subgroup.commutator_mono hKiN hKiN hx'
  let : Group.IsPerfect N := hNperf
  have : (fittingSubgroup B).Normal := fittingSubgroup_normal
  have hNCF : N ≤ Subgroup.centralizer (fittingSubgroup B : Set B) := by
    exact Subgroup.normalClosure_le_normal hKiC
  let O : Subgroup B := pPrimeCore 2 B
  let : O.Normal := by
    dsimp [O]
    infer_instance
  have hOodd : Odd (Nat.card O) := by
    have hOcop : Nat.Coprime 2 (Nat.card O) := by
      simpa [O] using pPrimeCore_coprime_card (p := 2) (G := B)
    exact Nat.coprime_two_left.mp hOcop
  have hOsolv : Group.IsSolvable O := odd_order_theorem O hOodd
  let FO : Subgroup B := fittingSubgroupOf O
  have hFOnormal : FO.Normal := by
    dsimp [FO]
    exact fittingSubgroupOf_normal O (inferInstance : O.Normal)
  have hFOnil : Group.IsNilpotent FO := by
    dsimp [FO]
    exact fittingSubgroupOf_isNilpotent O
  have hFOF : FO ≤ fittingSubgroup B :=
    le_sSup ⟨hFOnormal, hFOnil⟩
  have hNCFO : N ≤ Subgroup.centralizer (FO : Set B) :=
    hNCF.trans (Subgroup.centralizer_le hFOF)
  have hNOFO : N ⊓ O ≤ FO := by
    have hle : N ⊓ O ≤ O ⊓ Subgroup.centralizer (FO : Set B) :=
      le_inf inf_le_right (inf_le_left.trans hNCFO)
    have hfact : O ⊓ Subgroup.centralizer (FO : Set B) ≤ FO := by
      simpa [FO] using
        (fact_1_2_centralizer_fitting_le_fitting O hOsolv)
    exact hle.trans hfact
  let q : B →* B ⧸ O := QuotientGroup.mk' O
  let S : Subgroup (B ⧸ O) := N.map q
  let f : N →* S :=
    (q.comp N.subtype).codRestrict S (fun x =>
      Subgroup.mem_map.mpr ⟨x, x.2, rfl⟩)
  have hf : Function.Surjective f := by
    intro y
    rcases Subgroup.mem_map.mp y.2 with ⟨x, hx, hxy⟩
    refine ⟨⟨x, hx⟩, ?_⟩
    apply Subtype.ext
    exact hxy
  have hSnormal : S.Normal := by
    dsimp [S]
    exact hNnormal.map q (QuotientGroup.mk'_surjective O)
  have hSperf : Group.IsPerfect S := by
    dsimp [S]
    exact Group.IsPerfect.map q
  have hSne : S ≠ ⊥ := by
    intro hbot
    have hNleO : N ≤ O := by
      have hker : N ≤ q.ker := (Subgroup.map_eq_bot_iff N).mp hbot
      simpa [q, QuotientGroup.ker_mk'] using hker
    let NO : Subgroup O := N.subgroupOf O
    let : Group.IsSolvable O := hOsolv
    have : Group.IsSolvable NO := inferInstance
    let eNO : NO ≃* N := Subgroup.subgroupOfEquivOfLe hNleO
    have hNsolv : Group.IsSolvable N :=
      Group.isSolvable_of_surjective (f := eNO.toMonoidHom) eNO.surjective
    let : Nontrivial N := (Subgroup.nontrivial_iff_ne_bot N).2 hNne
    exact Group.IsPerfect.not_isSolvable N hNsolv
  have hSsimple : IsSimpleGroup S := by
    rcases hD with ⟨_hSylow, hQ⟩ | ⟨_hSylow, hA7⟩ |
        ⟨_hSylow, LField, hLField, L, hLnormal, hLindex, hLmodel⟩
    · have hSp : IsPGroup 2 S := hQ.to_subgroup S
      let : Group.IsNilpotent S := hSp.isNilpotent
      have hSsolv : Group.IsSolvable S := inferInstance
      let : Nontrivial S := (Subgroup.nontrivial_iff_ne_bot S).2 hSne
      let : Group.IsPerfect S := hSperf
      exact False.elim (Group.IsPerfect.not_isSolvable S hSsolv)
    · rcases hA7 with ⟨eA7⟩
      have hA7simple : IsSimpleGroup (alternatingGroup (Fin 7)) :=
        alternatingGroup.isSimpleGroup (by norm_num)
      have hQsimple : IsSimpleGroup (B ⧸ O) :=
        (MulEquiv.isSimpleGroup_congr eA7).mpr hA7simple
      have hStop : S = ⊤ :=
        ((haveI := hSnormal; hQsimple.eq_bot_or_eq_top_of_normal S)).resolve_left hSne
      let eS : S ≃* (B ⧸ O) :=
        (MulEquiv.subgroupCongr hStop).trans Subgroup.topEquiv
      exact (MulEquiv.isSimpleGroup_congr eS).mpr hQsimple
    · exact perfect_normal_subgroup_isSimple_of_linear_model
        S L hSnormal hSne hSperf hLnormal hLindex
        LField hLField hLmodel
  have hker_center : f.ker ≤ Subgroup.center N := by
    intro x hx
    rw [Subgroup.mem_center_iff]
    intro y
    apply Subtype.ext
    have hfx : f x = 1 := MonoidHom.mem_ker.mp hx
    have hxq : q (x : B) = 1 := congrArg Subtype.val hfx
    have hxO : (x : B) ∈ O :=
      (QuotientGroup.eq_one_iff (N := O) (x := (x : B))).mp hxq
    have hxFO : (x : B) ∈ FO := hNOFO ⟨x.2, hxO⟩
    have hyC : (y : B) ∈ Subgroup.centralizer (fittingSubgroup B : Set B) :=
      hNCF y.2
    exact (Subgroup.mem_centralizer_iff.mp hyC (x : B) (hFOF hxFO)).symm
  have hNq : IsQuasisimple N :=
    isQuasisimple_of_perfect_of_ker_le_center_of_surjective_simple
      f hf ((Subgroup.nontrivial_iff_ne_bot N).2 hNne) hNperf
      hSsimple hker_center
  have hNcompTop : IsComponentOf N (⊤ : Subgroup B) :=
    ⟨le_top, hNnormal.isSubnormal.subgroupOf, hNq⟩
  let Nm : Subgroup G := N.map B.subtype
  have hNmcomp : IsComponentOf Nm B := by
    refine ⟨Subgroup.map_subtype_le N, ?_, ?_⟩
    · have hNsub : N.IsSubnormal := by
        have hmap : ((N.subgroupOf (⊤ : Subgroup B)).map
            (⊤ : Subgroup B).subtype).IsSubnormal :=
          hNcompTop.2.1.map (f := (⊤ : Subgroup B).subtype)
            (by intro x; exact ⟨⟨x, trivial⟩, rfl⟩)
        rwa [Subgroup.map_subgroupOf_eq_of_le (le_top : N ≤ (⊤ : Subgroup B))]
          at hmap
      have hEq : Nm.subgroupOf B = N := by
        apply le_antisymm
        · intro y hy
          rw [Subgroup.mem_subgroupOf] at hy
          rcases Subgroup.mem_map.mp hy with ⟨x, hx, hxy⟩
          have hyx : x = y := B.subtype_injective (by simpa using hxy)
          simpa [hyx] using hx
        · intro y hy
          rw [Subgroup.mem_subgroupOf]
          exact Subgroup.mem_map.mpr ⟨y, hy, rfl⟩
      simpa [hEq] using hNsub
    · let eNm : N ≃* Nm :=
        Subgroup.equivMapOfInjective N B.subtype B.subtype_injective
      have hNontriv : Nontrivial Nm := by
        let : Nontrivial N := hNq.1
        exact eNm.toEquiv.injective.nontrivial
      have hPerf : Group.IsPerfect Nm := by
        let : Group.IsPerfect N := (Group.isPerfect_def).2 hNq.2.1
        exact Group.IsPerfect.ofSurjective
          (f := eNm.toMonoidHom) eNm.surjective
      have hcenter : (Subgroup.center N).map eNm.toMonoidHom =
          Subgroup.center Nm := by
        apply le_antisymm
        · intro x hx
          rcases hx with ⟨y, hy, rfl⟩
          exact (Subgroup.centerCongr eNm ⟨y, hy⟩).2
        · intro x hx
          refine ⟨eNm.symm x, ?_, ?_⟩
          · exact ((Subgroup.centerCongr eNm).symm ⟨x, hx⟩).2
          · exact eNm.apply_symm_apply x
      have hSimple : IsSimpleGroup (Nm ⧸ Subgroup.center Nm) :=
        (MulEquiv.isSimpleGroup_congr
          (QuotientGroup.congr (Subgroup.center N) (Subgroup.center Nm)
            eNm hcenter)).mp hNq.2.2
      exact ⟨hNontriv, (Group.isPerfect_def).1 hPerf, hSimple⟩
  have hKleNm : K ≤ Nm := by
    intro x hx
    exact Subgroup.mem_map.mpr
      ⟨⟨x, hKB hx⟩, hKiN (Subgroup.mem_subgroupOf.mpr hx), rfl⟩
  exact hKleNm.trans
    (le_sSup (s := {E : Subgroup G | IsComponentOf E B}) hNmcomp)

end CFSG.GorensteinWalter
