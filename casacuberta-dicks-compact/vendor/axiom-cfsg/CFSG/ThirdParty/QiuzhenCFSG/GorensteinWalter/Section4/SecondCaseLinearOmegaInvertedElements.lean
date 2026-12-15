/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCaseLinearOmegaInvertedElements.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem3_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem4_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CentralizerSetupOddCoreNormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.OddInvertedCentralizesNormalInverted
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27IndexTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseLinearEquationEightDefs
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
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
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
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Algebra.Module.Defs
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
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Defs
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
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Galois.Basic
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
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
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
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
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
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PrincipalIdealDomain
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
import Mathlib.GroupTheory.FixedPointFree
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-! # Inverted elements in the linear omega inversion branch -/

noncomputable section

open scoped Pointwise

namespace CFSG.GorensteinWalter

universe u

/-- In the inversion branch of the linear omega trichotomy, the elements of
`U` inverted by the chosen involution form the Fitting subgroup of
`C_U(Q)`.  That subgroup is normal in `U` and lies in `F(U)`.

The hypothesis `hF_full` is the equation-(5) fact `F = C_{F(U)}(s)` (the
data only records the restricted `F = C_{F(U)∩M}(s)`); it is needed to
identify the `s`-fixed elements of `F(U)` with the fixed part `F`. -/
public theorem secondCase_linear_omega_invertedElements_le_fitting
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (w : SecondCaseWitness c)
    (d : SecondCaseComponentData w)
    (od : SecondCaseLinearOmegaData c w d)
    (hF_full : od.F = centralizerIn c.FU (od.s : G))
    (hinvQ : ∀ x : G, x ∈ od.Q.map c.U.subtype →
      (od.s : G) * x * (od.s : G)⁻¹ = x⁻¹) :
    ∃ I : Subgroup G,
      I = fittingSubgroupOf
        (c.U ⊓ Subgroup.centralizer
          ((od.Q.map c.U.subtype : Subgroup G) : Set G)) ∧
      (I : Set G) = invertedElements c.U (od.s : G) ∧
      IsNormalIn I c.U ∧ I ≤ c.FU := by
  classical
  let : Fact (Nat.Prime od.p) := ⟨od.hp_prime⟩
  let s : G := od.s
  let QG : Subgroup G := od.Q.map c.U.subtype
  have hsI : IsInvolution s := od.s_involution
  have hQGleFU : QG ≤ c.FU := secondCase_linear_omega_QG_le_FU c w d od
  have hQGnc : ¬ IsCyclic QG := by
    let eQ : od.Q ≃* QG :=
      Subgroup.equivMapOfInjective od.Q c.U.subtype c.U.subtype_injective
    intro hcyc
    exact od.Q_not_cyclic (eQ.isCyclic.mpr hcyc)
  have hQnotleM : ¬ QG ≤ w.M := by
    intro hQleM
    have hK0leK : od.K0 ≤ od.K := by
      rw [od.K0_eq]
      exact inf_le_right
    have hQGleY : QG ≤ c.FU ⊓ w.M := by
      intro q hq
      exact ⟨hQGleFU hq, hQleM hq⟩
    have hQGleKF : QG ≤ od.K0 ⊔ od.F := by
      rw [od.FU_inter_M_eq]
      exact hQGleY
    have hFleFU : od.F ≤ c.FU := by
      intro f hf
      rw [od.F_fixed] at hf
      exact hf.1.1
    have hFleNK0 : od.F ≤ Subgroup.normalizer (od.K0 : Set G) := by
      intro f hf
      apply Subgroup.centralizer_le_normalizer (od.K0 : Set G)
      rw [Subgroup.mem_centralizer_iff]
      intro k hk
      exact (Subgroup.mem_centralizer_iff.mp (od.F_centralizes_E hf) k
        (od.K_le_E (hK0leK hk)))
    have hInvK0 : ∀ q : G, q ∈ (od.K0 ⊔ od.F : Subgroup G) →
        s * q * s⁻¹ = q⁻¹ → q ∈ od.K0 := by
      intro q hq hqinv
      have hcarrier : ((od.K0 ⊔ od.F : Subgroup G) : Set G) =
          (od.K0 : Set G) * (od.F : Set G) :=
        Subgroup.coe_mul_of_right_le_normalizer_left od.K0 od.F hFleNK0
      have hqprod : q ∈ (od.K0 : Set G) * (od.F : Set G) := by
        change q ∈ ((od.K0 ⊔ od.F : Subgroup G) : Set G) at hq
        rw [hcarrier] at hq
        exact hq
      rcases hqprod with ⟨k, hk, f, hf, rfl⟩
      have hsk : s * k * s⁻¹ = k⁻¹ := by
        have hkI : k ∈ invertedElements (c.U ⊓ w.M) (od.s : G) := by
          rw [← od.K_inverted]
          exact hK0leK hk
        simpa [s] using hkI.2
      have hsf : s * f * s⁻¹ = f := by
        rw [od.F_fixed] at hf
        have hfs : s * f = f * s :=
          (Subgroup.mem_centralizer_iff.mp hf.2 s (by simp [s]))
        calc
          s * f * s⁻¹ = f * s * s⁻¹ := by rw [hfs]
          _ = f := by simp
      have hskf : s * (k * f) * s⁻¹ = k⁻¹ * f := by
        calc
          s * (k * f) * s⁻¹ =
              (s * k * s⁻¹) * (s * f * s⁻¹) := by group
          _ = k⁻¹ * f := by rw [hsk, hsf]
      have hcomm : k * f = f * k :=
        (Subgroup.mem_centralizer_iff.mp (od.F_centralizes_E hf) k
          (od.K_le_E (hK0leK hk)))
      have h1 : k⁻¹ * f = f⁻¹ * k⁻¹ := by
        calc
          k⁻¹ * f = s * (k * f) * s⁻¹ := hskf.symm
          _ = (k * f)⁻¹ := hqinv
          _ = f⁻¹ * k⁻¹ := by group
      have h1' : k⁻¹ * f = k⁻¹ * f⁻¹ := by
        calc
          k⁻¹ * f = f⁻¹ * k⁻¹ := h1
          _ = k⁻¹ * f⁻¹ := by
            calc
              f⁻¹ * k⁻¹ = (k * f)⁻¹ := by group
              _ = (f * k)⁻¹ := by rw [hcomm]
              _ = k⁻¹ * f⁻¹ := by group
      have hf_inv : f = f⁻¹ := by
        calc
          f = k * (k⁻¹ * f) := by group
          _ = k * (k⁻¹ * f⁻¹) := by rw [h1']
          _ = f⁻¹ := by group
      have hsq : f ^ 2 = 1 := by
        calc
          f ^ 2 = f * f := pow_two f
          _ = f * f⁻¹ := by
            conv_rhs =>
              rw [← hf_inv]
          _ = 1 := by simp
      have hUodd : Odd (Nat.card c.U) := by
        change Odd (Nat.card (oddCoreOf c.H))
        exact odd_card_oddCoreOf c.H
      have hfU : f ∈ c.U := (fittingSubgroupOf_le c.U) (hFleFU hf)
      have hord2 : orderOf f ∣ 2 :=
        (orderOf_dvd_iff_pow_eq_one (x := f) (n := 2)).mpr hsq
      have hordU : orderOf f ∣ Nat.card (↥c.U) :=
        Subgroup.orderOf_dvd_natCard c.U hfU
      have hcop : Nat.Coprime 2 (Nat.card (↥c.U)) :=
        Nat.coprime_two_left.mpr hUodd
      have hord1 : orderOf f ∣ 1 := by
        have hdvd : orderOf f ∣ Nat.gcd 2 (Nat.card (↥c.U)) :=
          Nat.dvd_gcd hord2 hordU
        simpa [hcop.gcd_eq_one] using hdvd
      have hf1 : f = 1 := by
        have hord_eq : orderOf f = 1 := Nat.dvd_one.mp hord1
        exact (orderOf_eq_one_iff.mp hord_eq)
      simpa [hf1] using hk
    have hQGleK0 : QG ≤ od.K0 := by
      intro q hq
      exact hInvK0 q (hQGleKF hq) (hinvQ q hq)
    let : IsCyclic od.K := od.K_cyclic
    have hK0cyc : IsCyclic od.K0 := Subgroup.isCyclic_of_le hK0leK
    let : IsCyclic od.K0 := hK0cyc
    have hQGcyc : IsCyclic QG := Subgroup.isCyclic_of_le hQGleK0
    let eQ : od.Q ≃* QG :=
      Subgroup.equivMapOfInjective od.Q c.U.subtype c.U.subtype_injective
    exact od.Q_not_cyclic (eQ.isCyclic.mpr hQGcyc)
  have hQnormalU : IsNormalIn QG c.U := by
    exact map_characteristic_isNormalIn_of_isNormalIn od.Q od.Q_characteristic
      (⟨le_rfl, by
        intro u hu x hx
        exact c.U.mul_mem (c.U.mul_mem hu hx) (c.U.inv_mem hu)⟩)
  let C : Subgroup G := c.U ⊓ Subgroup.centralizer (QG : Set G)
  have hCleU : C ≤ c.U := inf_le_left
  have hCnormalU : IsNormalIn C c.U := by
    refine ⟨hCleU, ?_⟩
    intro u hu x hx
    refine ⟨c.U.mul_mem (c.U.mul_mem hu (hCleU hx)) (c.U.inv_mem hu), ?_⟩
    change u * x * u⁻¹ ∈ Subgroup.centralizer (QG : Set G)
    rw [Subgroup.mem_centralizer_iff]
    intro q hq
    have hbackQ : u⁻¹ * q * u ∈ QG :=
      by simpa using hQnormalU.2 u⁻¹ (c.U.inv_mem hu) q hq
    have hcomm := (Subgroup.mem_centralizer_iff.mp hx.2)
      (u⁻¹ * q * u) hbackQ
    calc
      q * (u * x * u⁻¹) = u * (u⁻¹ * q * u) * x * u⁻¹ := by group
      _ = u * x * (u⁻¹ * q * u) * u⁻¹ := by
        simpa [mul_assoc] using
          congrArg (fun z : G => u * z * u⁻¹) hcomm
      _ = (u * x * u⁻¹) * q := by group
  let FC : Subgroup G := fittingSubgroupOf C
  have hFCnormalU : IsNormalIn FC c.U := by
    change IsNormalIn ((fittingSubgroup C).map C.subtype) c.U
    exact map_characteristic_isNormalIn_of_isNormalIn
      (fittingSubgroup C) (by infer_instance) hCnormalU
  have hFCleFU : FC ≤ c.FU :=
    le_fittingSubgroupOf_of_isNormalIn_nilpotent hFCnormalU.1 hFCnormalU
      (fittingSubgroupOf_isNilpotent C)
  have hUnormalH : IsNormalIn c.U c.H :=
    centralizerSetup_U_isNormalIn_H c
  have hQnormalH : IsNormalIn QG c.H :=
    map_characteristic_isNormalIn_of_isNormalIn od.Q od.Q_characteristic
      (centralizerSetup_U_isNormalIn_H c)
  have hsU : ∀ x : G, x ∈ c.U → s * x * s⁻¹ ∈ c.U :=
    hUnormalH.2 s od.s_mem_H
  have hsQ : ∀ x : G, x ∈ QG → s * x * s⁻¹ ∈ QG :=
    hQnormalH.2 s od.s_mem_H
  have hsC : ∀ x : G, x ∈ C → s * x * s⁻¹ ∈ C := by
    intro x hx
    refine ⟨hsU x hx.1, ?_⟩
    change s * x * s⁻¹ ∈ Subgroup.centralizer (QG : Set G)
    rw [Subgroup.mem_centralizer_iff]
    intro q hq
    have hsqQ : s⁻¹ * q * s ∈ QG := by
      have hsInv : s⁻¹ = s := inv_eq_of_mul_eq_one_right
        (by simpa [pow_two] using hsI.2)
      rw [hsInv]
      simpa [hsInv] using hsQ q hq
    have hcomm := (Subgroup.mem_centralizer_iff.mp hx.2)
      (s⁻¹ * q * s) hsqQ
    calc
      q * (s * x * s⁻¹) = s * (s⁻¹ * q * s) * x * s⁻¹ := by group
      _ = s * x * (s⁻¹ * q * s) * s⁻¹ := by
        simpa [mul_assoc] using
          congrArg (fun z : G => s * z * s⁻¹) hcomm
      _ = (s * x * s⁻¹) * q := by group
  have hsNormC : s ∈ Subgroup.normalizer (C : Set G) := by
    rw [Subgroup.mem_normalizer_iff]
    intro x
    constructor
    · exact hsC x
    · intro hx
      have htwice := hsC (s * x * s⁻¹) hx
      have hsInv : s⁻¹ = s := inv_eq_of_mul_eq_one_right
        (by simpa [pow_two] using hsI.2)
      have hback : s * (s * x * s⁻¹) * s⁻¹ = x := by
        rw [hsInv]
        calc
          s * (s * x * s) * s = (s * s) * x * (s * s) := by group
          _ = x := by simp [show s * s = 1 by simpa [pow_two] using hsI.2]
      rw [hback] at htwice
      exact htwice
  have hCnormalNorm : IsNormalIn C (Subgroup.normalizer (C : Set G)) := by
    refine ⟨Subgroup.le_normalizer, ?_⟩
    intro n hn x hx
    exact (Subgroup.mem_normalizer_iff.mp hn x).mp hx
  have hFCnormalNorm :
      IsNormalIn FC (Subgroup.normalizer (C : Set G)) := by
    change IsNormalIn ((fittingSubgroup C).map C.subtype)
      (Subgroup.normalizer (C : Set G))
    exact map_characteristic_isNormalIn_of_isNormalIn
      (fittingSubgroup C) (by infer_instance) hCnormalNorm
  have hsFC : ∀ x : G, x ∈ FC → s * x * s⁻¹ ∈ FC :=
    hFCnormalNorm.2 s hsNormC
  have hfixedOne : ∀ x : G, x ∈ FC → s * x * s⁻¹ = x → x = 1 := by
    intro x hxFC hxfix
    have hxFU : x ∈ c.FU := hFCleFU hxFC
    have hxF : x ∈ od.F := by
      rw [hF_full]
      refine ⟨hxFU, ?_⟩
      change x ∈ Subgroup.centralizer ({(s : G)} : Set G)
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have hmul := congrArg (fun z : G => z * s) hxfix
      have hcomm : s * x = x * s := by simpa [mul_assoc] using hmul
      exact hcomm.symm
    have hxC : x ∈ C := fittingSubgroupOf_le C hxFC
    by_contra hxne
    have hQGleM : QG ≤ w.M := by
      intro q hq
      by_contra hqM
      have hqx : q * x = x * q :=
        (Subgroup.mem_centralizer_iff.mp hxC.2 q hq)
      have hxconjF : x ∈ conjugateSubgroup od.F q := by
        refine Subgroup.mem_map.mpr ⟨q⁻¹ * x * q, ?_, ?_⟩
        · have hqxq : q * x * q⁻¹ = x := by
            calc
              q * x * q⁻¹ = x * q * q⁻¹ := by rw [hqx]
              _ = x := by simp
          have hpre : q⁻¹ * x * q = x := by
            calc
              q⁻¹ * x * q = q⁻¹ * (x * q) := by rw [mul_assoc]
              _ = q⁻¹ * (q * x) := by rw [hqx.symm]
              _ = x := by group
          rw [hpre]
          exact hxF
        · simp [MulAut.conj_apply]
          group
      have hxcap : x ∈ od.F ⊓ conjugateSubgroup od.F q := ⟨hxF, hxconjF⟩
      have hbot : od.F ⊓ conjugateSubgroup od.F q = ⊥ := od.F_TI q hqM
      have hx1 : x = 1 := by
        have hxbot : x ∈ (⊥ : Subgroup G) := by rwa [hbot] at hxcap
        exact Subgroup.mem_bot.mp hxbot
      exact hxne hx1
    exact hQnotleM hQGleM
  let sFC : Subgroup.normalizer (FC : Set G) :=
    ⟨s, le_normalizer_of_isNormalIn hFCnormalNorm hsNormC⟩
  let phi : MulAut FC := FC.normalizerMonoidHom sFC
  have hphiInv : Function.Involutive phi := by
    intro x
    apply Subtype.ext
    simp only [phi, sFC, Subgroup.normalizerMonoidHom_apply_apply_coe]
    have hsInv : s⁻¹ = s := inv_eq_of_mul_eq_one_right
      (by simpa [pow_two] using hsI.2)
    rw [hsInv]
    calc
      s * (s * (x : G) * s) * s = (s * s) * (x : G) * (s * s) := by group
      _ = (x : G) := by
        simp [show s * s = 1 by simpa [pow_two] using hsI.2]
  have hphiFPF : MonoidHom.FixedPointFree phi := by
    intro x hx
    apply Subtype.ext
    apply hfixedOne x x.2
    simpa [phi, sFC, Subgroup.normalizerMonoidHom_apply_apply_coe] using
      congrArg Subtype.val hx
  have hFCinv : ∀ x : G, x ∈ FC → s * x * s⁻¹ = x⁻¹ := by
    intro x hx
    let xFC : FC := ⟨x, hx⟩
    have hinv := congrFun (hphiFPF.coe_eq_inv_of_involutive hphiInv) xFC
    simpa [phi, sFC, Subgroup.normalizerMonoidHom_apply_apply_coe] using
      congrArg Subtype.val hinv
  have hUodd : Odd (Nat.card c.U) := by
    change Odd (Nat.card (oddCoreOf c.H))
    exact odd_card_oddCoreOf c.H
  have hCodd : Odd (Nat.card C) :=
    Odd.of_dvd_nat hUodd (Subgroup.card_dvd_of_le hCleU)
  have hInvLeFC : ∀ x : G, x ∈ invertedElements c.U s → x ∈ FC := by
    intro x hxInv
    have hxCentQ : x ∈ Subgroup.centralizer (QG : Set G) :=
      inverted_element_centralizes_normal_inverted_subgroup
        c.U QG s hUodd hsU hQnormalU hinvQ hxInv
    have hxC : x ∈ C := ⟨hxInv.1, hxCentQ⟩
    have hxCentFC : x ∈ Subgroup.centralizer (FC : Set G) :=
      inverted_element_centralizes_normal_inverted_subgroup
        c.U FC s hUodd hsU hFCnormalU hFCinv hxInv
    have hCsolv : Group.IsSolvable C := odd_order_theorem C hCodd
    have hxFC : x ∈ FC :=
      fact_1_2_centralizer_fitting_le_fitting C hCsolv ⟨hxC, hxCentFC⟩
    exact hxFC
  have hFCeqInv : (FC : Set G) = invertedElements c.U s := by
    ext x
    constructor
    · intro hx
      exact ⟨hCleU (fittingSubgroupOf_le C hx), hFCinv x hx⟩
    · exact hInvLeFC x
  exact ⟨FC, rfl, hFCeqInv, hFCnormalU, hFCleFU⟩

end CFSG.GorensteinWalter
