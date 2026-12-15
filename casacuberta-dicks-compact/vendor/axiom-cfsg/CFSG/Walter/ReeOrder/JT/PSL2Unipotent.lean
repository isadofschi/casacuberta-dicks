/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/PSL2Unipotent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_8_27
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma114Models
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonPSL2Partition
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonSylowNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2Cardinality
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
public import CFSG.Walter.ReeOrder.JT.PSL2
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
public import Mathlib.Algebra.Group.End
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
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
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
public import Mathlib.Data.Fintype.Perm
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
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.KummerPolynomial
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
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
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
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PowerBasis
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

public section

namespace CFSG.Walter.JT

open scoped MatrixGroups Pointwise

section PSL2

variable {K : Type} [Field K] [Finite K] {p f : ℕ} [Fact p.Prime]

theorem psl2_card_sylow_p (hK : Nat.card K = p ^ f) (hp : p ≠ 2) (hf : f ≠ 0)
    (P : Sylow p PSL(2, K)) : Nat.card P = p ^ f := by
  have hpodd : Odd p := (Fact.out : p.Prime).odd_of_ne_two hp
  have hKo : GorensteinWalter.IsOddPrimePower (Nat.card K) :=
    ⟨p, f, Fact.out, hpodd, Nat.one_le_iff_ne_zero.mpr hf, hK⟩
  rw [Sylow.card_eq_multiplicity, GorensteinWalter.psl2_card_formula K hKo, hK]
  congr 1
  have hq1 : 1 < p ^ f := Nat.one_lt_pow hf (Fact.out : p.Prime).one_lt
  have hev : 2 ∣ (p ^ f) ^ 2 - 1 := by
    have : Odd ((p ^ f) ^ 2) := (hpodd.pow).pow
    obtain ⟨k, hk⟩ := this
    exact ⟨k, by omega⟩
  rw [Nat.mul_div_assoc _ hev, Nat.factorization_mul (by positivity) (by
    have : 2 < (p ^ f) ^ 2 := by nlinarith
    omega), Finsupp.add_apply, Nat.Prime.factorization_pow Fact.out, Finsupp.single_eq_same,
    Nat.factorization_eq_zero_of_not_dvd, add_zero]
  intro hdvd
  have h1 : p ∣ (p ^ f) ^ 2 - 1 := hdvd.trans (Nat.div_dvd_of_dvd hev)
  have h2 : p ∣ (p ^ f) ^ 2 := dvd_pow (dvd_pow_self p hf) two_ne_zero
  have h3 : p ∣ (p ^ f) ^ 2 - ((p ^ f) ^ 2 - 1) := Nat.dvd_sub h2 h1
  rw [Nat.sub_sub_self (by nlinarith)] at h3
  exact (Fact.out : p.Prime).one_lt.ne' (Nat.dvd_one.mp h3)

theorem psl2_sylow_p_ti (hK : Nat.card K = p ^ f) (P₁ P₂ : Sylow p PSL(2, K))
    {x : PSL(2, K)} (h1 : x ∈ P₁) (h2 : x ∈ P₂) (hx : x ≠ 1) : P₁ = P₂ := by
  obtain ⟨U, S, -, -, -, -, hpart⟩ :=
    Glauberman.Dickson.huppert_II_8_5_a_psl2_cover (F := K) hK P₁
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq PSL(2, K) P₁ P₂
  have hP₂ : (P₂ : Subgroup PSL(2, K)) =
      (P₁ : Subgroup PSL(2, K)).map (MulAut.conj g).toMonoidHom := by
    rw [← hg]
    rfl
  have hu := (hpart x hx).unique
    (y₁ := (P₁ : Subgroup PSL(2, K))) (y₂ := (P₂ : Subgroup PSL(2, K)))
    ⟨h1, Or.inl ⟨1, by ext y; simp⟩⟩ ⟨h2, Or.inl ⟨g, hP₂⟩⟩
  exact Sylow.ext hu

theorem psl2_sylow_p_borel (hK : Nat.card K = p ^ f) (hp : p ≠ 2) (hf : f ≠ 0)
    (P : Sylow p PSL(2, K)) :
    IsMulCommutative (P : Subgroup PSL(2, K)) ∧
      Nat.card (Subgroup.normalizer ((P : Subgroup PSL(2, K)) : Set PSL(2, K))) ∣
        p ^ f * ((p ^ f - 1) / 2) ∧
      ∀ n ∈ Subgroup.normalizer ((P : Subgroup PSL(2, K)) : Set PSL(2, K)), n ∉ P →
        ∀ x ∈ P, x ≠ 1 → n * x * n⁻¹ ≠ x := by
  classical
  set ι := (⊤ : Subgroup PSL(2, K)).subtype with hιdef
  have hι : Function.Injective ι := Subtype.val_injective
  set P' : Sylow p (⊤ : Subgroup PSL(2, K)) := P.subtype le_top with hP'def
  have hP'coe : (P' : Subgroup (⊤ : Subgroup PSL(2, K))) =
      (P : Subgroup PSL(2, K)).subgroupOf ⊤ := Sylow.coe_subtype _ _
  have hP'map : (P' : Subgroup (⊤ : Subgroup PSL(2, K))).map ι = P := by
    rw [hP'coe, Subgroup.subgroupOf_map_subtype, inf_top_eq]
  have hcardP : Nat.card P = p ^ f := psl2_card_sylow_p hK hp hf P
  have hcardP' : Nat.card (P' : Subgroup (⊤ : Subgroup PSL(2, K))) = p ^ f := by
    rw [← Subgroup.card_map_of_injective hι, hP'map, hcardP]
  have hP'ne : (P' : Subgroup (⊤ : Subgroup PSL(2, K))) ≠ ⊥ := by
    intro h0
    rw [h0, Subgroup.card_bot] at hcardP'
    exact (Nat.one_lt_pow hf (Fact.out : p.Prime).one_lt).ne' hcardP'.symm
  set N := Subgroup.normalizer
    ((P' : Subgroup (⊤ : Subgroup PSL(2, K))) : Set (⊤ : Subgroup PSL(2, K))) with hNdef
  have hNmap : N.map ι = Subgroup.normalizer ((P : Subgroup PSL(2, K)) : Set PSL(2, K)) := by
    rw [hNdef, map_normalizer_of_injective ι hι, hP'map, hιdef, Subgroup.range_subtype,
      top_inf_eq]
  obtain ⟨-, hdvd, hfix, U, T, conjH, hinj, -, hU, -, -, -, hPU, -⟩ :=
    Glauberman.Dickson.h821_borel_quotient_data (F := K) hK ⊤ P' hP'ne N rfl
      ((P' : Subgroup (⊤ : Subgroup PSL(2, K))).subgroupOf N) rfl
  have hmemP' : ∀ {a : PSL(2, K)}, a ∈ P →
      (⟨a, trivial⟩ : (⊤ : Subgroup PSL(2, K))) ∈ (P' : Subgroup (⊤ : Subgroup PSL(2, K))) := by
    intro a ha
    rw [hP'coe, Subgroup.mem_subgroupOf]
    exact ha
  refine ⟨?_, ?_, ?_⟩
  ·
    refine ⟨⟨fun ⟨a, ha⟩ ⟨b, hb⟩ => Subtype.ext ?_⟩⟩
    have hc := hU.is_comm.comm ⟨conjH ⟨a, trivial⟩, hPU ⟨_, hmemP' ha, rfl⟩⟩
      ⟨conjH ⟨b, trivial⟩, hPU ⟨_, hmemP' hb, rfl⟩⟩
    have := @hinj ((⟨a, trivial⟩ : (⊤ : Subgroup PSL(2, K))) * ⟨b, trivial⟩)
      (⟨b, trivial⟩ * ⟨a, trivial⟩) (by rw [map_mul, map_mul]; exact congrArg Subtype.val hc)
    change a * b = b * a
    exact congrArg Subtype.val this
  ·
    have hcardN : Nat.card N =
        Nat.card (Subgroup.normalizer ((P : Subgroup PSL(2, K)) : Set PSL(2, K))) := by
      rw [← hNmap, Subgroup.card_map_of_injective hι]
    have h1 := Subgroup.card_eq_card_quotient_mul_card_subgroup
      ((P' : Subgroup (⊤ : Subgroup PSL(2, K))).subgroupOf N)
    have hPN : Nat.card ((P' : Subgroup (⊤ : Subgroup PSL(2, K))).subgroupOf N) = p ^ f := by
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe Subgroup.le_normalizer).toEquiv, hcardP']
    have hpodd : Odd p := (Fact.out : p.Prime).odd_of_ne_two hp
    have hgcd : Nat.gcd (p ^ f - 1) 2 = 2 := by
      apply Nat.gcd_eq_right
      obtain ⟨k, hk⟩ := hpodd.pow (n := f)
      exact ⟨k, by omega⟩
    rw [hK, hgcd] at hdvd
    rw [← hcardN, h1, hPN, mul_comm]
    exact Nat.mul_dvd_mul_left _ hdvd
  ·
    intro n hn hnP x hxP hx1 hcomm
    obtain ⟨m, hmN, hmn⟩ := hNmap ▸ hn
    have hm : m = ⟨n, trivial⟩ := Subtype.ext hmn
    subst hm
    refine hfix ⟨⟨n, trivial⟩, hmN⟩ ?_ ⟨⟨x, trivial⟩, hmemP' hxP⟩ ?_ ?_
    · intro h0
      apply hnP
      rw [Subgroup.mem_subgroupOf, hP'coe, Subgroup.mem_subgroupOf] at h0
      exact h0
    · intro h0
      apply hx1
      exact congrArg (fun y : (P' : Subgroup (⊤ : Subgroup PSL(2, K))) =>
        ((y : (⊤ : Subgroup PSL(2, K))) : PSL(2, K))) h0
    · exact Subtype.ext hcomm

end PSL2

structure PSL2UnipotentFacts {G : Type*} [Group G] (F : Subgroup G) (p f : ℕ) : Prop where
  exists_le : ∀ P : Subgroup G, P ≤ F → IsPGroup p P →
    ∃ R : Subgroup G, P ≤ R ∧ R ≤ F ∧ Nat.card R = p ^ f
  card_dvd : ∀ P : Subgroup G, P ≤ F → IsPGroup p P → Nat.card P ∣ p ^ f
  abelian : ∀ R : Subgroup G, R ≤ F → Nat.card R = p ^ f → IsMulCommutative R
  ti : ∀ R₁ R₂ : Subgroup G, R₁ ≤ F → R₂ ≤ F → Nat.card R₁ = p ^ f → Nat.card R₂ = p ^ f →
    ∀ x ∈ R₁, x ∈ R₂ → x ≠ 1 → R₁ = R₂
  normalizer : ∀ R : Subgroup G, R ≤ F → Nat.card R = p ^ f →
    Nat.card (F ⊓ Subgroup.normalizer (R : Set G) : Subgroup G) ∣ p ^ f * ((p ^ f - 1) / 2)
  centralizer : ∀ R : Subgroup G, R ≤ F → Nat.card R = p ^ f → ∀ x ∈ R, x ≠ 1 →
    F ⊓ Subgroup.centralizer ({x} : Set G) = R

theorem psl2UnipotentFacts {G : Type*} [Group G] {p f : ℕ} [Fact p.Prime] (F : Subgroup G)
    (e : F ≃* PSL(2, GaloisField p f)) (hp : p ≠ 2) (hf : f ≠ 0) :
    PSL2UnipotentFacts F p f := by
  classical
  set K := GaloisField p f
  have hKcard : Nat.card K = p ^ f := GaloisField.card p f hf
  let ι : PSL(2, K) →* G := F.subtype.comp e.symm.toMonoidHom
  have hι : Function.Injective ι := F.subtype_injective.comp e.symm.injective
  have hrange : ι.range = F := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact (e.symm y).2
    · intro hx
      exact ⟨e ⟨x, hx⟩, by simp [ι]⟩
  have hmapcomap : ∀ X : Subgroup G, X ≤ F → (X.comap ι).map ι = X := fun X hX =>
    Subgroup.map_comap_eq_self (hrange ▸ hX)
  have hcardcomap : ∀ X : Subgroup G, X ≤ F → Nat.card (X.comap ι) = Nat.card X := fun X hX => by
    rw [← Subgroup.card_map_of_injective hι, hmapcomap X hX]
  have hfac : p ^ (Nat.card PSL(2, K)).factorization p = p ^ f := by
    rw [← Sylow.card_eq_multiplicity (default : Sylow p PSL(2, K))]
    exact psl2_card_sylow_p hKcard hp hf _
  have hsyl : ∀ R : Subgroup G, R ≤ F → Nat.card R = p ^ f →
      ∃ S : Sylow p PSL(2, K), (S : Subgroup PSL(2, K)).map ι = R := by
    intro R hRF hR
    refine ⟨Sylow.ofCard (R.comap ι) (by rw [hcardcomap R hRF, hR, hfac]), ?_⟩
    exact hmapcomap R hRF
  have hpg : ∀ P : Subgroup G, P ≤ F → IsPGroup p P → IsPGroup p (P.comap ι) :=
    fun P hPF hP => hP.of_equiv (((P.comap ι).equivMapOfInjective ι hι).trans
      (MulEquiv.subgroupCongr (hmapcomap P hPF))).symm
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro P hPF hP
    obtain ⟨S, hS⟩ := (hpg P hPF hP).exists_le_sylow
    refine ⟨(S : Subgroup PSL(2, K)).map ι, ?_, ?_, ?_⟩
    · rw [← hmapcomap P hPF]
      exact Subgroup.map_mono hS
    · rw [← hrange]
      exact Subgroup.map_le_range ι _
    · rw [Subgroup.card_map_of_injective hι]
      exact psl2_card_sylow_p hKcard hp hf S
  · intro P hPF hP
    obtain ⟨S, hS⟩ := (hpg P hPF hP).exists_le_sylow
    rw [← hcardcomap P hPF, ← psl2_card_sylow_p hKcard hp hf S]
    exact Subgroup.card_dvd_of_le hS
  · intro R hRF hR
    obtain ⟨S, rfl⟩ := hsyl R hRF hR
    have hab := (psl2_sylow_p_borel hKcard hp hf S).1
    have eS := (S : Subgroup PSL(2, K)).equivMapOfInjective ι hι
    exact ⟨⟨fun a b => eS.symm.injective (by rw [map_mul, map_mul]; exact hab.is_comm.comm _ _)⟩⟩
  · intro R₁ R₂ hR₁F hR₂F hR₁ hR₂ x hx₁ hx₂ hx1
    obtain ⟨S₁, rfl⟩ := hsyl R₁ hR₁F hR₁
    obtain ⟨S₂, rfl⟩ := hsyl R₂ hR₂F hR₂
    obtain ⟨y, hy₁, rfl⟩ := hx₁
    obtain ⟨y', hy₂, hyy⟩ := hx₂
    have hyy' : y' = y := hι hyy
    subst hyy'
    rw [psl2_sylow_p_ti hKcard S₁ S₂ hy₁ hy₂ (fun h0 => hx1 (by rw [h0, map_one]))]
  · intro R hRF hR
    obtain ⟨S, rfl⟩ := hsyl R hRF hR
    have h := map_normalizer_of_injective ι hι (S : Subgroup PSL(2, K))
    rw [hrange] at h
    rw [← h, Subgroup.card_map_of_injective hι]
    exact (psl2_sylow_p_borel hKcard hp hf S).2.1
  · intro R hRF hR x hx hx1
    obtain ⟨S, rfl⟩ := hsyl R hRF hR
    obtain ⟨y, hy, rfl⟩ := hx
    have hy1 : y ≠ 1 := fun h0 => hx1 (by rw [h0, map_one])
    obtain ⟨hab, -, hfrob⟩ := psl2_sylow_p_borel hKcard hp hf S
    have hC : Subgroup.centralizer ({y} : Set PSL(2, K)) = S := by
      apply le_antisymm
      · intro g hg
        have hgy : g * y * g⁻¹ = y := by
          rw [(CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hg), mul_inv_cancel_right]
        have hgS : g ∈ Subgroup.normalizer ((S : Subgroup PSL(2, K)) : Set PSL(2, K)) := by
          have hS' : (g • S : Sylow p PSL(2, K)) = S := by
            refine (psl2_sylow_p_ti hKcard S (g • S) hy ?_ hy1).symm
            change y ∈ MulAut.conj g • (S : Subgroup PSL(2, K))
            exact ⟨y, hy, hgy⟩
          exact (Sylow.smul_eq_iff_mem_normalizer).mp hS'
        by_contra hgS'
        exact hfrob g hgS hgS' y hy hy1 hgy
      · intro z hz
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        exact congrArg Subtype.val (hab.is_comm.comm ⟨z, hz⟩ ⟨y, hy⟩)
    have h := map_centralizer_singleton_of_injective ι hι y
    rw [hrange, hC] at h
    exact h.symm

end CFSG.Walter.JT
