/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/WardLocal/XiOuter.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BimoduleTrace
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BlockOrthogonality
public import CFSG.CharacterTheory.BlockSectionOrthogonality.GroupAlgebraSpectral
public import CFSG.CharacterTheory.BlockSectionOrthogonality.LocalCoefficients
public import CFSG.CharacterTheory.BlockSectionOrthogonality.PermutationTrace
public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.Blocks.InnerProduct
public import CFSG.CharacterTheory.Blocks.VirtualCharacterRing
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.LocalCoefficientRing
public import CFSG.CharacterTheory.DirectProductCharacters
public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.CharacterTheory.PSL2Table.Complete
public import CFSG.CharacterTheory.SmallDefect.Basic
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.FixedPointComplementAction
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalPQuotientNilpotent
public import CFSG.CharacterTheory.Wreathed.CentralSL2.CharacterTools
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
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
public import CFSG.Walter.ReeOrder.Ward.CharTools
public import CFSG.Walter.ReeOrder.Ward.Eta
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.LTable
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.ReeOrder.WardLocal.Block
public import CFSG.Walter.ReeOrder.WardLocal.ClassMult
public import CFSG.Walter.ReeOrder.WardLocal.Five
public import CFSG.Walter.ReeOrder.WardLocal.N1b
public import CFSG.Walter.ReeOrder.WardLocal.NP
public import CFSG.Walter.ReeOrder.WardLocal.Outer
public import CFSG.Walter.ReeOrder.WardLocal.P1
public import CFSG.Walter.ReeOrder.WardLocal.P1b
public import CFSG.Walter.ReeOrder.WardLocal.P1c
public import CFSG.Walter.ReeOrder.WardLocal.P1d
public import CFSG.Walter.ReeOrder.WardLocal.Three
public import Mathlib
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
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
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Nat.Even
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
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Rat
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.IsFormallyReal
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Perm
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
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
public import Mathlib.Geometry.Euclidean.Volume.Basic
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
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.LinearAlgebra.Matrix.PosDef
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
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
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
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PowerBasis
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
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
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical MatrixGroups Pointwise

namespace CFSG.Walter.WardLocal

open CFSG CFSG.Walter.Ward CFSG.Walter.JT CFSG.SmallDefect CFSG.DirectProduct

section CubeExt

variable {G : Type} [Group G] [Fintype G]

omit [Fintype G] in
theorem inv_pow_eq_pow [Finite G] (y : G) (i : ℕ) : (y ^ i)⁻¹ = y ^ (i * (orderOf y - 1)) := by
  have hpos : 0 < orderOf y := orderOf_pos y
  apply inv_eq_of_mul_eq_one_right
  rw [← pow_add, show i + i * (orderOf y - 1) = i * orderOf y by
    rw [Nat.mul_sub, mul_one]; have := Nat.le_mul_of_pos_right i hpos; omega, pow_mul',
    pow_orderOf_eq_one, one_pow]

@[expose] noncomputable def cubeExt (Z : Subgroup G) (y : G) (hZy : ∀ c ∈ Z, c * y = y * c) :
    Subgroup G where
  carrier := {u | ∃ i : ℕ, ∃ c ∈ Z, u = y ^ i * c}
  mul_mem' := by
    rintro a b ⟨i, c, hc, rfl⟩ ⟨j, d, hd, rfl⟩
    refine ⟨i + j, c * d, Z.mul_mem hc hd, ?_⟩
    have : c * y ^ j = y ^ j * c := (Commute.pow_right (hZy c hc) j).eq
    calc y ^ i * c * (y ^ j * d) = y ^ i * (c * y ^ j) * d := by group
      _ = y ^ i * (y ^ j * c) * d := by rw [this]
      _ = y ^ (i + j) * (c * d) := by rw [pow_add]; group
  one_mem' := ⟨0, 1, Z.one_mem, by simp⟩
  inv_mem' := by
    rintro a ⟨i, c, hc, rfl⟩
    refine ⟨i * (orderOf y - 1), c⁻¹, Z.inv_mem hc, ?_⟩
    have hcy : c⁻¹ * y ^ (i * (orderOf y - 1)) = y ^ (i * (orderOf y - 1)) * c⁻¹ :=
      (Commute.pow_right (Commute.inv_left (hZy c hc)) _).eq
    rw [mul_inv_rev, inv_pow_eq_pow, hcy]

theorem eq_one_of_cubeExt {Z : Subgroup G} {y : G} (hZy : ∀ c ∈ Z, c * y = y * c)
    (hZab : ∀ c ∈ Z, ∀ d ∈ Z, c * d = d * c) (hy3 : y ^ 3 ∈ Z) (hy1 : y ∉ Z) (hy2 : y ^ 2 ∉ Z)
    {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G)
    (hZsum : ∑ c ∈ Finset.univ.filter (· ∈ Z), χ c = Nat.card Z)
    (hval1 : ∀ c ∈ Z, χ (y * c) = χ y) (hval2 : ∀ c ∈ Z, χ (y ^ 2 * c) = χ y) : χ y = 1 := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  set A := cubeExt Z y hZy with hA
  have hyA : y ∈ A := ⟨1, 1, Z.one_mem, by simp⟩
  have hZA : Z ≤ A := fun c hc => ⟨0, c, hc, by simp⟩
  have hpowA : ∀ (i : ℕ) (c : Z), y ^ i * (c : G) ∈ A := fun i c => ⟨i, c, c.2, rfl⟩
  let φ : Fin 3 × Z → A := fun p => ⟨y ^ (p.1 : ℕ) * p.2, hpowA _ _⟩
  have hkey' : ∀ i j : ℕ, i < 3 → j < 3 → y ^ i * (y ^ j)⁻¹ ∈ Z → i = j := by
    intro i j hi hj h
    have hy1' : y⁻¹ ∉ Z := fun h' => hy1 (by simpa using Z.inv_mem h')
    have hy2' : (y ^ 2)⁻¹ ∉ Z := fun h' => hy2 (by simpa using Z.inv_mem h')
    interval_cases i <;> interval_cases j
    · rfl
    · rw [show y ^ 0 * (y ^ 1)⁻¹ = y⁻¹ by group] at h; exact absurd h hy1'
    · rw [show y ^ 0 * (y ^ 2)⁻¹ = (y ^ 2)⁻¹ by group] at h; exact absurd h hy2'
    · rw [show y ^ 1 * (y ^ 0)⁻¹ = y by group] at h; exact absurd h hy1
    · rfl
    · rw [show y ^ 1 * (y ^ 2)⁻¹ = y⁻¹ by group] at h; exact absurd h hy1'
    · rw [show y ^ 2 * (y ^ 0)⁻¹ = y ^ 2 by group] at h; exact absurd h hy2
    · rw [show y ^ 2 * (y ^ 1)⁻¹ = y by group] at h; exact absurd h hy1
    · rfl
  have hkey : ∀ i j : Fin 3, y ^ (i : ℕ) * (y ^ (j : ℕ))⁻¹ ∈ Z → i = j := fun i j h =>
    Fin.ext (hkey' i j i.2 j.2 h)
  have hinj : Function.Injective φ := by
    rintro ⟨i, c⟩ ⟨j, d⟩ h
    have h' : y ^ (i : ℕ) * (c : G) = y ^ (j : ℕ) * d := congrArg Subtype.val h
    have hij : i = j := by
      apply hkey
      have : y ^ (i : ℕ) * (y ^ (j : ℕ))⁻¹ = (d : G) * (c : G)⁻¹ := by
        have e := congrArg (fun t => t * (c : G)⁻¹ * (y ^ (j : ℕ))⁻¹) h'
        simp only [mul_inv_cancel_right] at e
        rw [e]
        have hdy : (d : G) * y ^ (j : ℕ) = y ^ (j : ℕ) * d := (Commute.pow_right (hZy d d.2) _).eq
        have hcy : (c : G)⁻¹ * (y ^ (j : ℕ))⁻¹ = (y ^ (j : ℕ))⁻¹ * (c : G)⁻¹ :=
          (Commute.inv_inv (Commute.pow_right (hZy c c.2) _)).eq
        calc y ^ (j : ℕ) * d * (c : G)⁻¹ * (y ^ (j : ℕ))⁻¹
            = y ^ (j : ℕ) * d * ((c : G)⁻¹ * (y ^ (j : ℕ))⁻¹) := by group
          _ = y ^ (j : ℕ) * d * ((y ^ (j : ℕ))⁻¹ * (c : G)⁻¹) := by rw [hcy]
          _ = y ^ (j : ℕ) * (d * (y ^ (j : ℕ))⁻¹) * (c : G)⁻¹ := by group
          _ = (d : G) * (c : G)⁻¹ := by
              rw [show (d : G) * (y ^ (j : ℕ))⁻¹ = (y ^ (j : ℕ))⁻¹ * d from
                (Commute.inv_right (Commute.pow_right (hZy d d.2) _)).eq]
              group
      rw [this]; exact Z.mul_mem d.2 (Z.inv_mem c.2)
    subst hij
    have hcd : (c : G) = d := mul_left_cancel h'
    rw [Subtype.ext hcd]
  have hsurj : Function.Surjective φ := by
    rintro ⟨u, i, c, hc, rfl⟩
    refine ⟨(⟨i % 3, Nat.mod_lt _ (by norm_num)⟩, ⟨(y ^ 3) ^ (i / 3) * c,
      Z.mul_mem (Z.pow_mem hy3 _) hc⟩), Subtype.ext ?_⟩
    show y ^ (i % 3) * ((y ^ 3) ^ (i / 3) * c) = y ^ i * c
    rw [← mul_assoc, ← pow_mul, ← pow_add, show i % 3 + 3 * (i / 3) = i from Nat.mod_add_div i 3]
  have hbij : Function.Bijective φ := ⟨hinj, hsurj⟩
  have hcardA : Nat.card A = 3 * Nat.card Z := by
    rw [← Nat.card_congr (Equiv.ofBijective φ hbij), Nat.card_prod, Nat.card_fin]
  have hsumA : ∀ F : A → ℂ, ∑ u : A, F u =
      ∑ c : Z, F (φ (0, c)) + ∑ c : Z, F (φ (1, c)) + ∑ c : Z, F (φ (2, c)) := by
    intro F
    rw [← Function.Bijective.sum_comp hbij F, Fintype.sum_prod_type, Fin.sum_univ_three]
  set Z' := Z.subgroupOf A with hZ'
  have hZ'n : Z'.Normal := ⟨fun z hz a => by
    show ((a * z * a⁻¹ : A) : G) ∈ Z
    obtain ⟨i, c, hc, hac⟩ := a.2
    simp only [Subgroup.coe_mul, Subgroup.coe_inv]
    have hz' : (z : G) ∈ Z := hz
    have hcom : (a : G) * z = z * a := by
      rw [hac]
      have h1 : (z : G) * y ^ i = y ^ i * z := (Commute.pow_right (hZy z hz') i).eq
      calc y ^ i * c * (z : G) = y ^ i * (c * z) := by group
        _ = y ^ i * (z * c) := by rw [hZab c hc z hz']
        _ = (y ^ i * z) * c := by group
        _ = (z * y ^ i) * c := by rw [h1]
        _ = (z : G) * (y ^ i * c) := by group
    rw [hcom]; simpa using hz'⟩
  have hcardQ : Nat.card (A ⧸ Z') = 3 := by
    have h := Z'.card_eq_card_quotient_mul_card_subgroup
    rw [hcardA, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hZA).toEquiv] at h
    have hpos : 0 < Nat.card Z := Nat.card_pos
    have : 3 * Nat.card Z = Nat.card (A ⧸ Z') * Nat.card Z := h
    exact (Nat.eq_of_mul_eq_mul_right hpos this).symm
  set ybar : A ⧸ Z' := QuotientGroup.mk ⟨y, hyA⟩ with hybar
  have hybar1 : ybar ≠ 1 := by
    intro h
    have := (QuotientGroup.eq_one_iff (N := Z') (⟨y, hyA⟩ : A)).mp h
    exact hy1 this
  have hgen : ∀ x : A ⧸ Z', x ∈ Subgroup.zpowers ybar := by
    intro x; rw [zpowers_eq_top_of_prime_card hcardQ hybar1]; exact Subgroup.mem_top x
  have hordy : orderOf ybar = 3 := by
    apply orderOf_eq_prime _ hybar1
    rw [← hcardQ]; exact pow_card_eq_one'
  have hω := Complex.isPrimitiveRoot_exp 3 (by norm_num)
  set ω : ℂ := Complex.exp (2 * Real.pi * Complex.I / (3 : ℕ)) with hωdef
  set ωu : ℂˣ := (hω.isUnit (by norm_num)).unit with hωu
  have hωu' : (ωu : ℂ) = ω := IsUnit.unit_spec _
  have hωdvd : orderOf ωu ∣ orderOf ybar := by
    rw [hordy]
    apply orderOf_dvd_of_pow_eq_one
    apply Units.ext
    rw [Units.val_pow_eq_pow_val, hωu', hω.pow_eq_one, Units.val_one]
  let νbar : A ⧸ Z' →* ℂˣ := monoidHomOfForallMemZpowers hgen hωdvd
  let ν : A →* ℂ := (Units.coeHom ℂ).comp (νbar.comp (QuotientGroup.mk' Z'))
  have hνZ : ∀ c : Z, ν ⟨c, hZA c.2⟩ = 1 := by
    intro c
    simp only [ν, MonoidHom.comp_apply, QuotientGroup.mk'_apply]
    rw [(QuotientGroup.eq_one_iff (N := Z') (⟨c, hZA c.2⟩ : A)).mpr c.2, map_one, map_one]
  have hνy : ν ⟨y, hyA⟩ = ω := by
    simp only [ν, MonoidHom.comp_apply, QuotientGroup.mk'_apply]
    rw [← hybar, monoidHomOfForallMemZpowers_apply_gen, Units.coeHom_apply, hωu']
  have hφ : ∀ (i : Fin 3) (c : Z), φ (i, c) = ⟨y, hyA⟩ ^ (i : ℕ) * ⟨c, hZA c.2⟩ := by
    intro i c; apply Subtype.ext; simp [φ]
  have hνφ : ∀ (i : Fin 3) (c : Z), ν (φ (i, c)) = ω ^ (i : ℕ) := by
    intro i c; rw [hφ, map_mul, map_pow, hνy, hνZ, mul_one]
  have hsum0 : ∑ c : Z, χ (φ (0, c)) = Nat.card Z := by
    rw [← hZsum]
    have : ∀ c : Z, χ ((φ (0, c) : A) : G) = χ c := fun c => by simp [φ]
    rw [Finset.sum_congr rfl fun c _ => this c]
    exact (Finset.sum_subtype (Finset.univ.filter (· ∈ Z)) (by simp) χ).symm
  have hsum1 : ∑ c : Z, χ (φ (1, c)) = Nat.card Z * χ y := by
    rw [Finset.sum_congr rfl fun c _ => show χ (φ (1, c)) = χ y by simpa [φ] using hval1 c c.2,
      Finset.sum_const, Finset.card_univ, nsmul_eq_mul, Nat.card_eq_fintype_card]
  have hsum2 : ∑ c : Z, χ (φ (2, c)) = Nat.card Z * χ y := by
    rw [Finset.sum_congr rfl fun c _ => show χ (φ (2, c)) = χ y by simpa [φ] using hval2 c c.2,
      Finset.sum_const, Finset.card_univ, nsmul_eq_mul, Nat.card_eq_fintype_card]
  have hZ0 : (Nat.card Z : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Nat.card_pos.ne'
  obtain ⟨n₀, hn₀⟩ := exists_natCast_restrict A.subtype hχ (one_mem_blocksIrr A)
  have h0 : (n₀ : ℂ) = (1 + 2 * χ y) / 3 := by
    rw [← hn₀, BlocksInnerProduct, hcardA]
    simp only [Function.comp_apply, Pi.one_apply, map_one, mul_one]
    rw [hsumA (fun u => χ (A.subtype u))]
    simp only [Subgroup.coe_subtype]
    have e0 : ∑ c : Z, χ ((φ (0, c) : A) : G) = Nat.card Z := hsum0
    have e1 : ∑ c : Z, χ ((φ (1, c) : A) : G) = Nat.card Z * χ y := hsum1
    have e2 : ∑ c : Z, χ ((φ (2, c) : A) : G) = Nat.card Z * χ y := hsum2
    rw [e0, e1, e2]
    push_cast
    field_simp
    ring
  obtain ⟨n₁, hn₁⟩ := exists_natCast_restrict A.subtype hχ
    (CFSG.Wreathed.CentralSL2.monoidHom_mem_blocksIrr ν)
  have hωsum : 1 + ω + ω ^ 2 = 0 := by
    have := hω.geom_sum_eq_zero (by norm_num)
    simpa [Finset.sum_range_succ] using this
  have h1 : (n₁ : ℂ) = (1 - χ y) / 3 := by
    rw [← hn₁, BlocksInnerProduct, hcardA]
    simp only [Function.comp_apply]
    rw [hsumA (fun u => χ (A.subtype u) * starRingEnd ℂ (ν u))]
    simp only [Subgroup.coe_subtype, hνφ]
    rw [← Finset.sum_mul, ← Finset.sum_mul, ← Finset.sum_mul]
    have e0 : ∑ c : Z, χ ((φ (0, c) : A) : G) = Nat.card Z := hsum0
    have e1 : ∑ c : Z, χ ((φ (1, c) : A) : G) = Nat.card Z * χ y := hsum1
    have e2 : ∑ c : Z, χ ((φ (2, c) : A) : G) = Nat.card Z * χ y := hsum2
    rw [e0, e1, e2]
    have hc : starRingEnd ℂ ω + starRingEnd ℂ ω ^ 2 = -1 := by
      have := congrArg (starRingEnd ℂ) hωsum
      simp only [map_add, map_one, map_pow, map_zero] at this
      linear_combination this
    simp only [Fin.val_zero, Fin.val_one, Fin.val_two, pow_zero, map_one, mul_one, pow_one,
      map_pow]
    push_cast
    field_simp
    linear_combination χ y * hc
  have hsum : (n₀ : ℂ) + 2 * n₁ = 1 := by rw [h0, h1]; ring
  have hsum' : n₀ + 2 * n₁ = 1 := by exact_mod_cast hsum
  have hn₁0 : n₁ = 0 := by omega
  rw [hn₁0, Nat.cast_zero] at h1
  linear_combination 3 * h1

end CubeExt

end CFSG.Walter.WardLocal

namespace CFSG.Walter.WardLocal

open CFSG CFSG.Walter.Ward CFSG.Walter.JT CFSG.SmallDefect CFSG.DirectProduct

variable {G : Type} [Group G] [Fintype G] {K : Type} [Field K] [Fintype K] [DecidableEq K]
  [CharP K 3] {q : ℕ} {S : WardSetup G PSL(2, K) q (-1)} {D : S.EtaData} {m : ℕ}
  (B : Block S D m) {k : ℕ} (hq : q = 3 ^ (2 * k + 1)) (hK : Fintype.card K = q)
  (hG : Nat.card G = q ^ 3 * (q ^ 3 + 1) * (q - 1))
  {P : Subgroup G} (hP1P : PP1 S ≤ P) (hPc : Nat.card P = q ^ 3)
  (hPn : ∀ n ∈ NN1 S, ∀ x ∈ P, n * x * n⁻¹ ∈ P) (hN1c : Nat.card (NN1 S) = q ^ 3 * (q - 1))

theorem irr_class {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) (g x : G) : χ (g * x * g⁻¹) = χ x :=
  blocksVChar_isClassFunction (AddSubgroup.subset_closure hχ) x g

namespace Block

include B hq hK hG hP1P hPc hPn in
theorem mem_AA_of_zcen {x : G} (hx : x ∈ zcen P) (hx1 : x ≠ 1) : x ∈ AA S := by
  have hZ := zcen_eq_CC hq hK (B.hcT hq hK hG) hG (B.card_AA hq hK hG) hP1P hPc hPn
  rw [hZ] at hx
  exact mem_AA_of_mem_CC hq hK (B.hcT hq hK hG) hG (B.card_AA hq hK hG) hx hx1

include B hq hK hG hP1P hPc hPn in
theorem zcen_val {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) {X X' : G} (hX : X ∈ zcen P) (hX1 : X ≠ 1)
    (hX' : X' ∈ zcen P) (hX'1 : X' ≠ 1) : χ X' = χ X := by
  obtain ⟨w, -, hw⟩ := AA_transitive hq hK (B.hcT hq hK hG) hG (B.card_AA hq hK hG)
    (B.mem_AA_of_zcen hq hK hG hP1P hPc hPn hX hX1)
    (B.mem_AA_of_zcen hq hK hG hP1P hPc hPn hX' hX'1)
  rw [← hw, irr_class hχ]

include B hq hK hG hP1P hPc hPn in
theorem sum_zcen {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) {X : G} (hX : X ∈ zcen P) (hX1 : X ≠ 1) :
    ∑ c ∈ Finset.univ.filter (· ∈ zcen P), χ c = χ 1 + ((q : ℂ) - 1) * χ X := by
  have h1 : (1 : G) ∈ Finset.univ.filter (· ∈ zcen P) := by simp [(zcen P).one_mem]
  rw [← Finset.add_sum_erase _ _ h1]
  have hconst : ∀ c ∈ (Finset.univ.filter (· ∈ zcen P)).erase 1, χ c = χ X := by
    intro c hc
    rw [Finset.mem_erase, Finset.mem_filter] at hc
    exact B.zcen_val hq hK hG hP1P hPc hPn hχ hX hX1 hc.2.2 hc.1
  rw [Finset.sum_congr rfl hconst, Finset.sum_const, Finset.card_erase_of_mem h1,
    card_filter_eq, B.card_zcen hq hK hG hP1P hPc hPn, nsmul_eq_mul]
  have hq1 : 1 ≤ q := by rw [hq]; exact Nat.one_le_pow _ _ (by norm_num)
  push_cast [Nat.cast_sub hq1]
  ring

include B hq hK hG hP1P hPc hPn hN1c in
theorem xi2_outer {y : G} (hy : y ∈ P) (hyP1 : y ∉ PP1 S) : B.ξ₂ y = 1 ∧ B.ξ₄ y = 0 := by
  have hcT := B.hcT hq hK hG
  have hZP1 := B.zcen_le_PP1 hq hK hG hP1P hPc hPn
  have hy3 := B.cube_mem_zcen hq hK hG hP1P hPc hPn hN1c hy hyP1
  have hy1 : y ∉ zcen P := fun h => hyP1 (hZP1 h)
  have hy2 : y ^ 2 ∉ zcen P := by
    intro h
    apply hyP1
    have : y = y ^ 3 * (y ^ 2)⁻¹ := by group
    rw [this]; exact (PP1 S).mul_mem (hZP1 hy3) ((PP1 S).inv_mem (hZP1 h))
  have hZy : ∀ c ∈ zcen P, c * y = y * c := fun c hc => (mem_zcen.mp hc).2 y hy
  have hZab : ∀ c ∈ zcen P, ∀ d ∈ zcen P, c * d = d * c := fun c hc d hd =>
    (mem_zcen.mp hc).2 d (mem_zcen.mp hd).1
  have hq3 : 3 ≤ q := by rw [hq]; exact Nat.le_self_pow (by omega) 3
  obtain ⟨X, hX, hX1⟩ : ∃ X ∈ zcen P, X ≠ 1 := by
    have h := B.card_zcen hq hK hG hP1P hPc hPn
    by_contra hall
    push Not at hall
    have : zcen P = ⊥ := (Subgroup.eq_bot_iff_forall _).mpr hall
    rw [this, Subgroup.card_bot] at h
    omega
  have hXA := B.mem_AA_of_zcen hq hK hG hP1P hPc hPn hX hX1
  have hξX : B.ξ₂ X = 1 - q := by
    rw [B.xi2_PP1 hq hK hG (hZP1 hX) hX1]; simp [hXA]
  have hZsum : ∑ c ∈ Finset.univ.filter (· ∈ zcen P), B.ξ₂ c = Nat.card (zcen P) := by
    rw [B.sum_zcen hq hK hG hP1P hPc hPn B.irr_2 hX hX1, hξX, B.xi_one.1,
      B.card_zcen hq hK hG hP1P hPc hPn]
    ring
  have hval1 : ∀ c ∈ zcen P, B.ξ₂ (y * c) = B.ξ₂ y := fun c hc => by
    obtain ⟨a, -, ha⟩ := B.exists_conj_outer hq hK hG hP1P hPc hPn hy hyP1 hc
    rw [← ha, irr_class B.irr_2]
  have hyinv : y⁻¹ ∉ PP1 S := fun h => hyP1 (by simpa using (PP1 S).inv_mem h)
  have hval2 : ∀ c ∈ zcen P, B.ξ₂ (y ^ 2 * c) = B.ξ₂ y := fun c hc => by
    obtain ⟨a, -, ha⟩ := B.exists_conj_outer hq hK hG hP1P hPc hPn (P.inv_mem hy) hyinv
      ((zcen P).mul_mem hy3 hc)
    have e : y ^ 2 * c = y⁻¹ * (y ^ 3 * c) := by group
    rw [e, ← ha, irr_class B.irr_2, inv_eq_conj B.irr_2]
    exact congrFun B.real_2 y
  have h2 := eq_one_of_cubeExt hZy hZab hy3 hy1 hy2 B.irr_2 hZsum hval1 hval2
  refine ⟨h2, ?_⟩
  have hy1' : y ≠ 1 := fun h => hy1 (h ▸ (zcen P).one_mem)
  have h3 : 3 ∣ orderOf y := three_dvd_of_mem (isPGroup_P hq hPc) hy hy1'
  have hodd : Odd (orderOf y) := by
    obtain ⟨N, hN⟩ := (IsPGroup.iff_orderOf.mp (isPGroup_P hq hPc)) ⟨y, hy⟩
    rw [Subgroup.orderOf_mk] at hN
    rw [hN]; exact Odd.pow (by decide)
  have h24 := (B.eta_eq_one hq hG hodd h3 S.i₀).2.2
  linear_combination h24 - h2

end Block

end CFSG.Walter.WardLocal
