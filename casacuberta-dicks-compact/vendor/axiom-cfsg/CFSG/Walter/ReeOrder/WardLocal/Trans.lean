/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/WardLocal/Trans.lean`.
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
public import CFSG.CharacterTheory.Blocks.InnerProduct
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.LocalCoefficientRing
public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.CharacterTheory.PSL2Table.Complete
public import CFSG.CharacterTheory.PermutationCharacterOrbits
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.FixedPointComplementAction
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalPQuotientNilpotent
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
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
public import CFSG.Walter.ReeOrder.Ward.ArithEight
public import CFSG.Walter.ReeOrder.Ward.Columns4
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Eta
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Parity
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.WardLocal.Block
public import CFSG.Walter.ReeOrder.WardLocal.CentT
public import CFSG.Walter.ReeOrder.WardLocal.Five
public import CFSG.Walter.ReeOrder.WardLocal.N1b
public import CFSG.Walter.ReeOrder.WardLocal.NP
public import CFSG.Walter.ReeOrder.WardLocal.P1
public import CFSG.Walter.ReeOrder.WardLocal.P1b
public import CFSG.Walter.ReeOrder.WardLocal.P1c
public import CFSG.Walter.ReeOrder.WardLocal.Perm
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

variable {G : Type} [Group G] [Fintype G] {K : Type} [Field K] [Fintype K] [DecidableEq K]
  [CharP K 3] {q : ℕ} {S : WardSetup G PSL(2, K) q (-1)} {D : S.EtaData} {m : ℕ}
  (B : Block S D m) {k : ℕ} (hq : q = 3 ^ (2 * k + 1)) (hK : Fintype.card K = q)
  (hG : Nat.card G = q ^ 3 * (q ^ 3 + 1) * (q - 1))
  {P : Subgroup G} (hP1P : PP1 S ≤ P) (hPc : Nat.card P = q ^ 3)
  (hPn : ∀ n ∈ NN1 S, ∀ x ∈ P, n * x * n⁻¹ ∈ P) (hN1c : Nat.card (NN1 S) = q ^ 3 * (q - 1))
  {Q : Subgroup G} {g : G} (hQ : ∀ x, x ∈ Q ↔ g⁻¹ * x * g ∈ P)

namespace Block

include hQ in
omit [Fintype G] [Fintype K] [DecidableEq K] [CharP K 3] in
theorem mem_normalizer_Q {n : G} : n ∈ Subgroup.normalizer (Q : Set G) ↔
    g⁻¹ * n * g ∈ Subgroup.normalizer (P : Set G) :=
  mem_normalizer_of_conj hQ

include hq hPc hQ in
omit [Fintype G] [Fintype K] [DecidableEq K] [CharP K 3] in
theorem isPGroup_Q : IsPGroup 3 Q := by
  rw [IsPGroup.iff_orderOf]
  rintro ⟨x, hx⟩
  obtain ⟨N, hN⟩ := (IsPGroup.iff_orderOf.mp (isPGroup_P hq hPc)) ⟨_, (hQ x).mp hx⟩
  refine ⟨N, ?_⟩
  rw [Subgroup.orderOf_mk] at hN ⊢
  rw [← hN, show g⁻¹ * x * g = g⁻¹ * x * g⁻¹⁻¹ by group, ← MulAut.conj_apply,
    MulEquiv.orderOf_eq]

include hQ in
omit [Fintype K] [DecidableEq K] [CharP K 3] in
theorem card_normalizer_Q : Nat.card (Subgroup.normalizer (Q : Set G)) =
    Nat.card (Subgroup.normalizer (P : Set G)) := by
  rw [← card_filter_eq, ← card_filter_eq, Finset.card_eq_sum_ones, Finset.card_eq_sum_ones,
    ← Nat.cast_inj (R := ℂ)]
  push_cast
  exact sum_conj (fun n => mem_normalizer_Q hQ) (fun _ => 1)

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem sum_normalizer_Q :
    ∑ n ∈ Finset.univ.filter (· ∈ Subgroup.normalizer (Q : Set G)), B.ξ₃ n =
      Nat.card (Subgroup.normalizer (Q : Set G)) := by
  rw [sum_conj (fun n => mem_normalizer_Q hQ), card_normalizer_Q hQ]
  simp_rw [B.xi3_class]
  exact B.sum_normalizer hq hK hG hP1P hPc hPn hN1c

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem xi3_cases_Q {n : G} (hn : n ∈ Subgroup.normalizer (Q : Set G)) :
    n = 1 ∨ orderOf n = 2 ∨ B.ξ₃ n = 0 ∨ B.ξ₃ n = 1 := by
  have h := B.xi3_cases hq hK hG hP1P hPc hPn hN1c ((mem_normalizer_Q hQ).mp hn)
  have ho : orderOf (g⁻¹ * n * g) = orderOf n := by
    rw [show g⁻¹ * n * g = g⁻¹ * n * g⁻¹⁻¹ by group, ← MulAut.conj_apply, MulEquiv.orderOf_eq]
  have hx : B.ξ₃ (g⁻¹ * n * g) = B.ξ₃ n := by
    rw [show g⁻¹ * n * g = g⁻¹ * n * g⁻¹⁻¹ by group, B.xi3_class]
  rw [ho, hx] at h
  rcases h with h | h
  · left
    have := congrArg (fun t => g * t * g⁻¹) h
    simpa [mul_assoc] using this
  · exact Or.inr h

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem card_normalizer_Q_eq : Nat.card (Subgroup.normalizer (Q : Set G)) = q ^ 3 * (q - 1) := by
  rw [card_normalizer_Q hQ, card_normalizer hq hK (B.hcT hq hK hG) hG (B.card_AA hq hK hG)
    (fun _ hx h3 => B.card_centralizer_dvd hq hG hx h3) hP1P hPc hPn hN1c]

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem index_normalizer_Q : (Subgroup.normalizer (Q : Set G)).index = q ^ 3 + 1 := by
  have h := (Subgroup.normalizer (Q : Set G)).card_mul_index
  rw [B.card_normalizer_Q_eq hq hK hG hP1P hPc hPn hN1c hQ, hG] at h
  have hq3 : 3 ≤ q := by rw [hq]; exact Nat.le_self_pow (by omega) 3
  have hpos : 0 < q ^ 3 * (q - 1) := by
    have : 0 < q - 1 := by omega
    positivity
  have : q ^ 3 * (q - 1) * (Subgroup.normalizer (Q : Set G)).index =
      q ^ 3 * (q - 1) * (q ^ 3 + 1) := by rw [h]; ring
  exact Nat.eq_of_mul_eq_mul_left hpos this

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem fixedPointCount_eq :
    fixedPointCount G (G ⧸ Subgroup.normalizer (Q : Set G)) = 1 + B.ξ₃ := by
  have hpair : BlocksInnerProduct (fixedPointCount G (G ⧸ Subgroup.normalizer (Q : Set G)))
      B.ξ₃ = 1 := by
    rw [blocksInnerProduct_fixedPointCount _ _ (fun g x => B.xi3_class g x) B.real_3,
      B.sum_normalizer_Q hq hK hG hP1P hPc hPn hN1c hQ]
    have : (Nat.card (Subgroup.normalizer (Q : Set G)) : ℂ) ≠ 0 :=
      Nat.cast_ne_zero.mpr Nat.card_pos.ne'
    field_simp
  have hdeg : deg B.ξ₃ + 1 = Nat.card (G ⧸ Subgroup.normalizer (Q : Set G)) := by
    rw [← Subgroup.index, B.index_normalizer_Q hq hK hG hP1P hPc hPn hN1c hQ, B.deg_3]
    push_cast; ring
  exact fixedPointCount_eq_one_add B.irr_3 B.n13.symm hdeg hpair

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem card_fixedBy {x : G} {n : ℕ} (h : 1 + B.ξ₃ x = n) :
    Nat.card (MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) x) = n := by
  have h1 := congrFun (B.fixedPointCount_eq hq hK hG hP1P hPc hPn hN1c hQ) x
  rw [fixedPointCount, Pi.add_apply, Pi.one_apply, h] at h1
  exact_mod_cast h1

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem card_fixedBy_three {x : G} (hx : 3 ∣ orderOf x) :
    Nat.card (MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) x) = 1 :=
  B.card_fixedBy hq hK hG hP1P hPc hPn hN1c hQ (by rw [B.xi3_eq_zero hq hG hx]; simp)

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem card_fixedBy_involution {t : G} (ht : orderOf t = 2) :
    Nat.card (MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) t) = q + 1 :=
  B.card_fixedBy hq hK hG hP1P hPc hPn hN1c hQ (by rw [B.xi3_involution ht]; push_cast; ring)

omit [Fintype G] in
theorem conj_smul_eq_of_mem_normalizer {H : Subgroup G} {c : G}
    (hc : c ∈ Subgroup.normalizer (H : Set G)) : MulAut.conj c • H = H := by
  ext x
  rw [mem_conj_smul_iff]
  have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hc) x)
  rw [inv_inv] at this
  exact this.symm

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem inf_conj (c : G) : Q ⊓ (MulAut.conj c • Q) = ⊥ ∨ Q ⊓ (MulAut.conj c • Q) = Q := by
  by_cases h : Q ⊓ (MulAut.conj c • Q) = ⊥
  · exact Or.inl h
  right
  obtain ⟨⟨x, hx⟩, hx1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp h
  have hx1' : x ≠ 1 := fun h' => hx1 (Subtype.ext h')
  obtain ⟨hxQ, hxc⟩ := Subgroup.mem_inf.mp hx
  rw [mem_conj_smul_iff] at hxc
  have h3 : 3 ∣ orderOf x := three_dvd_of_mem (isPGroup_Q hq hPc hQ) hxQ hx1'
  have hcard := B.card_fixedBy_three hq hK hG hP1P hPc hPn hN1c hQ h3
  have hf1 : ((1 : G) : G ⧸ Subgroup.normalizer (Q : Set G)) ∈
      MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) x := by
    rw [MulAction.mem_fixedBy, smul_mk_eq_iff]
    simpa using Subgroup.le_normalizer hxQ
  have hfc : (c : G ⧸ Subgroup.normalizer (Q : Set G)) ∈
      MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) x := by
    rw [MulAction.mem_fixedBy, smul_mk_eq_iff]
    exact Subgroup.le_normalizer hxc
  have : Subsingleton (MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) x) :=
    (Nat.card_eq_one_iff_unique.mp hcard).1
  have heq := congrArg Subtype.val (Subsingleton.elim (⟨_, hf1⟩ :
    MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) x) ⟨_, hfc⟩)
  simp only at heq
  have hcN : c ∈ Subgroup.normalizer (Q : Set G) := by
    have := QuotientGroup.eq.mp heq
    simpa using this
  rw [conj_smul_eq_of_mem_normalizer hcN, inf_idem]

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem isMultiplyPretransitive :
    MulAction.IsMultiplyPretransitive G (G ⧸ Subgroup.normalizer (Q : Set G)) 2 := by
  have h := (permutation_character_orbit_count G (G ⧸ Subgroup.normalizer (Q : Set G))).2.2.2
    inferInstance (by
      rw [← Subgroup.index, B.index_normalizer_Q hq hK hG hP1P hPc hPn hN1c hQ]
      have : 1 ≤ q ^ 3 := Nat.one_le_pow _ _ (by rw [hq]; positivity)
      omega)
  refine h.mpr ?_
  rw [B.fixedPointCount_eq hq hK hG hP1P hPc hPn hN1c hQ, add_sub_cancel_left]
  exact B.irr_3

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem eq_one_or_involution {n : G} (hn : n ∈ Subgroup.normalizer (Q : Set G))
    (h3 : 3 ≤ Nat.card (MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) n)) :
    n = 1 ∨ orderOf n = 2 := by
  rcases B.xi3_cases_Q hq hK hG hP1P hPc hPn hN1c hQ hn with h | h | h | h
  · exact Or.inl h
  · exact Or.inr h
  · rw [B.card_fixedBy hq hK hG hP1P hPc hPn hN1c hQ (n := 1) (by rw [h]; simp)] at h3
    omega
  · rw [B.card_fixedBy hq hK hG hP1P hPc hPn hN1c hQ (n := 2) (by rw [h]; norm_num)] at h3
    omega

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem eq_one_or_involution' {s : G}
    (h3 : 3 ≤ Nat.card (MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) s))
    (a : G ⧸ Subgroup.normalizer (Q : Set G)) (ha : s • a = a) : s = 1 ∨ orderOf s = 2 := by
  obtain ⟨g₀, hg₀⟩ := MulAction.exists_smul_eq G a ((1 : G) : G ⧸ Subgroup.normalizer (Q : Set G))
  set s' := g₀ * s * g₀⁻¹ with hs'
  have hs'N : s' ∈ Subgroup.normalizer (Q : Set G) := by
    have h1 : s' • ((1 : G) : G ⧸ Subgroup.normalizer (Q : Set G)) = (1 : G) := by
      rw [← hg₀, hs', mul_smul, mul_smul, inv_smul_smul, ha]
    rw [smul_mk_eq_iff] at h1
    simpa using h1
  have hcard : Nat.card (MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) s') =
      Nat.card (MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) s) := by
    have h1 := congrFun (B.fixedPointCount_eq hq hK hG hP1P hPc hPn hN1c hQ) (g₀ * s * g₀⁻¹)
    have h2 := congrFun (B.fixedPointCount_eq hq hK hG hP1P hPc hPn hN1c hQ) s
    simp only [Pi.add_apply, Pi.one_apply] at h1 h2
    rw [B.xi3_class, ← h2] at h1
    simp only [fixedPointCount] at h1
    exact_mod_cast h1
  rcases B.eq_one_or_involution hq hK hG hP1P hPc hPn hN1c hQ hs'N (hcard ▸ h3) with h | h
  · left
    have := congrArg (fun t => g₀⁻¹ * t * g₀) h
    simpa [hs', mul_assoc] using this
  · right
    rw [← h, hs', show g₀ * s * g₀⁻¹ = MulAut.conj g₀ s from rfl, MulEquiv.orderOf_eq]

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem faithfulSMul : FaithfulSMul G (G ⧸ Subgroup.normalizer (Q : Set G)) := by
  refine ⟨fun {g₁ g₂} h => ?_⟩
  set n := g₂⁻¹ * g₁ with hn
  have hfix : ∀ a : G ⧸ Subgroup.normalizer (Q : Set G), n • a = a := by
    intro a; rw [hn, mul_smul, h a, inv_smul_smul]
  have hall : Nat.card (MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) n) =
      q ^ 3 + 1 := by
    rw [← B.index_normalizer_Q hq hK hG hP1P hPc hPn hN1c hQ, Subgroup.index]
    rw [show MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) n = Set.univ from
      Set.eq_univ_of_forall hfix, Nat.card_univ]
  have hq3 : 3 ≤ q := by rw [hq]; exact Nat.le_self_pow (by omega) 3
  have h3 : 3 ≤ Nat.card (MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) n) := by
    rw [hall]
    have : 27 ≤ q ^ 3 := by
      calc 27 = 3 ^ 3 := by norm_num
        _ ≤ q ^ 3 := Nat.pow_le_pow_left hq3 3
    omega
  rcases B.eq_one_or_involution' hq hK hG hP1P hPc hPn hN1c hQ h3 _
    (hfix ((1 : G) : G ⧸ Subgroup.normalizer (Q : Set G))) with h1 | h2
  · have := congrArg (fun t => g₂ * t) h1
    simpa [hn] using this
  · exfalso
    rw [B.card_fixedBy_involution hq hK hG hP1P hPc hPn hN1c hQ h2] at hall
    have : q < q ^ 3 := by
      calc q = q ^ 1 := (pow_one q).symm
        _ < q ^ 3 := Nat.pow_lt_pow_right (by omega) (by norm_num)
    omega

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem card_stabilizer_three_le (a b c : G ⧸ Subgroup.normalizer (Q : Set G)) (hab : a ≠ b)
    (hac : a ≠ c) (hbc : b ≠ c) : Nat.card (MulAction.stabilizer G a ⊓ MulAction.stabilizer G b ⊓
      MulAction.stabilizer G c : Subgroup G) ≤ 2 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hel : ∀ s ∈ (MulAction.stabilizer G a ⊓ MulAction.stabilizer G b ⊓
      MulAction.stabilizer G c : Subgroup G), s = 1 ∨ orderOf s = 2 := by
    intro s hs
    obtain ⟨hsab, hsc⟩ := Subgroup.mem_inf.mp hs
    obtain ⟨hsa, hsb⟩ := Subgroup.mem_inf.mp hsab
    rw [MulAction.mem_stabilizer_iff] at hsa hsb hsc
    have h3 : 3 ≤ Nat.card (MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) s) := by
      rw [Nat.card_eq_fintype_card]
      have := (Fintype.two_lt_card_iff
        (α := MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) s)).mpr
        ⟨⟨a, hsa⟩, ⟨b, hsb⟩, ⟨c, hsc⟩,
        fun h => hab (congrArg Subtype.val h), fun h => hac (congrArg Subtype.val h),
        fun h => hbc (congrArg Subtype.val h)⟩
      omega
    exact B.eq_one_or_involution' hq hK hG hP1P hPc hPn hN1c hQ h3 a hsa
  have hp : IsPGroup 2 (MulAction.stabilizer G a ⊓ MulAction.stabilizer G b ⊓
      MulAction.stabilizer G c : Subgroup G) := by
    rw [IsPGroup.iff_orderOf]
    rintro ⟨s, hs⟩
    rw [Subgroup.orderOf_mk]
    rcases hel s hs with rfl | h
    · exact ⟨0, by simp⟩
    · exact ⟨1, by rw [h, pow_one]⟩
  obtain ⟨e, he⟩ := hp.exists_card_eq
  have hdvd : Nat.card (MulAction.stabilizer G a ⊓ MulAction.stabilizer G b ⊓
      MulAction.stabilizer G c : Subgroup G) ∣ q ^ 3 * (q - 1) := by
    have h1 : Nat.card (MulAction.stabilizer G a ⊓ MulAction.stabilizer G b ⊓
      MulAction.stabilizer G c : Subgroup G) ∣ Nat.card (MulAction.stabilizer G a) :=
      Subgroup.card_dvd_of_le (inf_le_left.trans inf_le_left)
    have h2 := (MulAction.stabilizer G a).card_mul_index
    rw [MulAction.index_stabilizer_of_transitive, ← Subgroup.index,
      B.index_normalizer_Q hq hK hG hP1P hPc hPn hN1c hQ, hG] at h2
    have hq3 : 3 ≤ q := by rw [hq]; exact Nat.le_self_pow (by omega) 3
    have h2' : Nat.card (MulAction.stabilizer G a) = q ^ 3 * (q - 1) := by
      have : Nat.card (MulAction.stabilizer G a) * (q ^ 3 + 1) = q ^ 3 * (q - 1) * (q ^ 3 + 1) :=
        by rw [h2]; ring
      exact Nat.eq_of_mul_eq_mul_right (by positivity) this
    rwa [h2'] at h1
  rw [he] at hdvd ⊢
  obtain ⟨k', hk', hodd⟩ := Block.q_half hq
  have hle : e ≤ 1 := by
    by_contra hlt
    push Not at hlt
    have h4 : 4 ∣ q ^ 3 * (q - 1) := (pow_dvd_pow 2 hlt).trans hdvd
    have hq1 : q - 1 = 2 * k' := by omega
    rw [hq1] at h4
    have hqodd : Odd (q ^ 3) := by rw [hq, ← pow_mul]; exact Odd.pow (by decide)
    have : Odd (q ^ 3 * k') := hqodd.mul hodd
    obtain ⟨t, ht⟩ := this
    have : 4 ∣ 2 * (q ^ 3 * k') := by rw [mul_left_comm] at h4; exact h4
    omega
  calc 2 ^ e ≤ 2 ^ 1 := Nat.pow_le_pow_right (by norm_num) hle
    _ = 2 := by norm_num

include B hq hK hG hP1P hPc hPn hN1c hQ in
theorem exists_card_stabilizer_three_eq : ∃ a b c : G ⧸ Subgroup.normalizer (Q : Set G),
    a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ Nat.card (MulAction.stabilizer G a ⊓ MulAction.stabilizer G b ⊓
      MulAction.stabilizer G c : Subgroup G) = 2 := by
  have hJ := B.card_fixedBy_involution hq hK hG hP1P hPc hPn hN1c hQ S.orderOf_J
  have hq3 : 3 ≤ q := by rw [hq]; exact Nat.le_self_pow (by omega) 3
  have h2 : 2 < Fintype.card (MulAction.fixedBy (G ⧸ Subgroup.normalizer (Q : Set G)) S.J) := by
    rw [← Nat.card_eq_fintype_card, hJ]; omega
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩, ⟨c, hc⟩, hab, hac, hbc⟩ := Fintype.two_lt_card_iff.mp h2
  have hab' : a ≠ b := fun h => hab (Subtype.ext h)
  have hac' : a ≠ c := fun h => hac (Subtype.ext h)
  have hbc' : b ≠ c := fun h => hbc (Subtype.ext h)
  refine ⟨a, b, c, hab', hac', hbc', le_antisymm
    (B.card_stabilizer_three_le hq hK hG hP1P hPc hPn hN1c hQ a b c hab' hac' hbc') ?_⟩
  have hJs : S.J ∈ (MulAction.stabilizer G a ⊓ MulAction.stabilizer G b ⊓
      MulAction.stabilizer G c : Subgroup G) := ⟨⟨ha, hb⟩, hc⟩
  have hne : (MulAction.stabilizer G a ⊓ MulAction.stabilizer G b ⊓
      MulAction.stabilizer G c : Subgroup G) ≠ ⊥ := by
    intro h
    rw [h, Subgroup.mem_bot] at hJs
    exact S.J_ne hJs
  have := (Subgroup.one_lt_card_iff_ne_bot _).mpr hne
  omega

end Block

end CFSG.Walter.WardLocal
