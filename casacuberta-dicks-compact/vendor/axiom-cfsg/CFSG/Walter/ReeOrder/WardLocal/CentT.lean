/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/WardLocal/CentT.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BimoduleTrace
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BlockOrthogonality
public import CFSG.CharacterTheory.BlockSectionOrthogonality.Characters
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
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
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
public import CFSG.Walter.ReeOrder.JT.AuxPSL2Borel
public import CFSG.Walter.ReeOrder.Ward.ArithEight
public import CFSG.Walter.ReeOrder.Ward.CharTools
public import CFSG.Walter.ReeOrder.Ward.Columns
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Eta
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Mult
public import CFSG.Walter.ReeOrder.Ward.PBlock
public import CFSG.Walter.ReeOrder.Ward.Parity
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.ReeOrder.WardLocal.ArithThree
public import CFSG.Walter.ReeOrder.WardLocal.Block
public import CFSG.Walter.ReeOrder.WardLocal.ClassMult
public import CFSG.Walter.ReeOrder.WardLocal.PSL
public import CFSG.Walter.ReeOrder.WardLocal.Three
public import CFSG.Walter.ReeOrder.WardLocal.Tools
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

open scoped BigOperators Classical MatrixGroups

namespace CFSG.Walter.WardLocal

open CFSG.Walter.Ward CFSG.SmallDefect CFSG.BlockSectionOrthogonality.Helpers CFSG.DirectProduct
open CFSG.Walter.JT

variable {G : Type} [Group G] [Fintype G] {K : Type} [Field K] [Fintype K] [DecidableEq K]
  [CharP K 3] {q : ℕ} {S : WardSetup G PSL(2, K) q (-1)} {D : S.EtaData} {m : ℕ}
  (B : Block S D m)

namespace Block

omit [Fintype K] [DecidableEq K] in
theorem orderOf_pslU {b : K} (hb : b ≠ 0) : orderOf (pslU b) = 3 :=
  orderOf_eq_prime (pslU_pow_three b) (pslU_ne_one hb)

omit [CharP K 3] in
theorem theta_unip {k : ℕ} (hq : q = 3 ^ (2 * k + 1)) {y : PSL(2, K)} (hy : orderOf y = 3) :
    S.W.θ2 y + S.W.θ3 y = -1 ∧ S.W.θ4 y = 0 ∧ (∀ θ ∈ S.W.RFam, θ y = 1) ∧
      ∀ θ ∈ S.W.SFam, θ y = -1 := by
  have h3q : 3 ∣ q := hq ▸ dvd_pow_self 3 (by omega)
  have hoc : ∀ g : PSL(2, K), orderOf (g⁻¹ * y * g) = 3 := fun g => by
    rw [show g⁻¹ * y * g = g⁻¹ * y * g⁻¹⁻¹ by group, ← MulAut.conj_apply, MulEquiv.orderOf_eq, hy]
  rcases S.W.odd_classes y (by rw [hy]; decide) with h | ⟨g, hg, -⟩ | ⟨g, hg, -⟩ | h
  · rw [h, orderOf_one] at hy; omega
  · exfalso
    have hdvd : orderOf (g⁻¹ * y * g) ∣ Nat.card S.W.Ro := by
      rw [← Subgroup.orderOf_mk _ hg]; exact orderOf_dvd_natCard _
    rw [hoc] at hdvd
    have := S.W.Ro_card
    omega
  · exfalso
    have hdvd : orderOf (g⁻¹ * y * g) ∣ Nat.card S.W.So := by
      rw [← Subgroup.orderOf_mk _ hg]; exact orderOf_dvd_natCard _
    rw [hoc] at hdvd
    have := S.W.So_card
    omega
  · obtain ⟨h1, h2, h3, h4⟩ := h
    refine ⟨by rw [h1]; push_cast; ring, h2, fun θ hθ => by rw [h3 θ hθ]; push_cast; ring,
      fun θ hθ => by rw [h4 θ hθ]; push_cast; ring⟩

omit [CharP K 3] in
theorem isIntegral_half_sub {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) (y : PSL(2, K)) :
    IsIntegral ℤ ((χ (S.κ y) - χ (S.J * S.κ y)) / 2) := by
  have h1 := S.τ_expand hχ y
  have h2 := S.σ_expand hχ y
  simp only [WardSetup.τ, WardSetup.σ] at h1 h2
  have : (χ (S.κ y) - χ (S.J * S.κ y)) / 2 =
      ∑ θ ∈ (irreducibles_finite PSL(2, K)).toFinset, (S.mb χ θ : ℂ) * θ y := by
    rw [h1, h2, ← Finset.sum_sub_distrib, Finset.sum_div]
    refine Finset.sum_congr rfl fun θ _ => ?_
    have := S.two_mb χ θ
    have h' : ((2 * (S.mb χ θ : ℤ) : ℤ) : ℂ) = ((S.Ar χ θ - S.M χ θ : ℤ) : ℂ) := by rw [this]
    push_cast at h'
    linear_combination (-(θ y) / 2) * h'
  rw [this]
  refine IsIntegral.sum _ fun θ hθ => ?_
  rw [Set.Finite.mem_toFinset] at hθ
  have := (isIntegral_algebraMap (R := ℤ) (A := ℂ) (x := (S.mb χ θ : ℤ))).mul
    (isIntegral_irr hθ y)
  simpa using this

omit [CharP K 3] in
theorem xi_J_unip {k : ℕ} (hq : q = 3 ^ (2 * k + 1)) {y : PSL(2, K)} (hy : orderOf y = 3) :
    B.ξ₂ (S.J * S.κ y) = -1 ∧ B.ξ₃ (S.J * S.κ y) = 0 ∧ B.ξ₄ (S.J * S.κ y) = 0 := by
  obtain ⟨hθ, -, -, -⟩ := theta_unip (S := S) hq hy
  have hodd : Odd (orderOf y) := by rw [hy]; decide
  have h2S1 : B.ξ₂ ∈ S.S1 := by rw [B.hS1]; simp
  have h3S1 : B.ξ₃ ∈ S.S1 := by rw [B.hS1]; simp
  have h4S1 : B.ξ₄ ∈ S.S1 := by rw [B.hS1]; simp
  have h3S2 : B.ξ₃ ∈ S.S2 := by rw [B.hS2]; simp
  have h4S2 : B.ξ₄ ∈ S.S2 := by rw [B.hS2]; simp
  have hval : ∀ {χ : G → ℂ}, χ ∈ BlocksIrr G → χ ∈ S.S1 →
      χ (S.J * S.κ y) = S.d1 χ + S.d2 χ * S.W.θ2 y + S.d3 χ * S.W.θ3 y := by
    intro χ hχ h1
    obtain ⟨hR, hS⟩ := S.P_rows hχ (Or.inl h1)
    have hd := S.σ_decomp hχ hodd
    rw [Finset.sum_eq_zero (fun θ hθ => by rw [hR θ hθ]; simp),
      Finset.sum_eq_zero (fun θ hθ => by rw [hS θ hθ]; simp)] at hd
    simp only [WardSetup.σ] at hd
    rw [hd]
    push_cast
    ring
  refine ⟨?_, ?_, ?_⟩
  · rw [hval B.irr_2 h2S1, B.d1_2, S.van2 B.irr_2 B.ξ₂_S2, S.van3 B.irr_2 B.ξ₂_S3]
    simp
  · rw [hval B.irr_3 h3S1, (S.agree12 h3S1 h3S2).symm, (S.agree13 h3S1 B.ξ₃_S3).symm, B.d1_3]
    push_cast
    linear_combination hθ
  · rw [hval B.irr_4 h4S1, (S.agree12 h4S1 h4S2).symm, (S.agree13 h4S1 B.ξ₄_S3).symm, B.d1_4]
    push_cast
    linear_combination -hθ

theorem q_half {k q : ℕ} (hq : q = 3 ^ (2 * k + 1)) : ∃ k' : ℕ, q = 2 * k' + 1 ∧ Odd k' := by
  have h4 : q % 4 = 3 := by
    rw [hq, pow_succ, pow_mul, Nat.mul_mod, Nat.pow_mod]
    norm_num
  exact ⟨q / 2, by omega, ⟨q / 4, by omega⟩⟩

omit [CharP K 3] in
theorem real_unip_const {k : ℕ} (hq : q = 3 ^ (2 * k + 1)) (hK : Fintype.card K = q)
    {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) (hreal : starRingEnd ℂ ∘ χ = χ) {b : K} (hb : b ≠ 0) :
    χ (S.κ (pslU b)) = χ (S.κ (pslU 1)) := by
  obtain ⟨k', hk', hodd⟩ := q_half hq
  obtain ⟨j, hj | hj⟩ := conj_pslU (hK.trans hk') hodd hb
  · rw [← hj, map_mul, map_mul, map_inv]
    exact blocksVChar_isClassFunction (AddSubgroup.subset_closure hχ) _ _
  · rw [← hj, map_mul, map_mul, map_inv,
      blocksVChar_isClassFunction (AddSubgroup.subset_closure hχ), ← pslU_inv, map_inv,
      inv_eq_conj hχ]
    have := congrFun hreal (S.κ (pslU 1))
    simpa using this

omit [CharP K 3] in
theorem real_unip_mul_q {k : ℕ} (hq : q = 3 ^ (2 * k + 1)) (hK : Fintype.card K = q)
    {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) (hreal : starRingEnd ℂ ∘ χ = χ) {d : ℤ}
    (hd : χ 1 = (q : ℂ) * d) : ∃ a : ℤ, χ (S.κ (pslU 1)) = a * q := by
  set t := χ (S.κ (pslU 1)) with ht
  let φ : pslE K →* G := S.κ.comp (pslE K).subtype
  obtain ⟨n, hn⟩ := exists_natCast_restrict φ hχ (one_mem_blocksIrr (pslE K))
  have hcardU : Nat.card (pslE K) = q := by rw [card_pslE, Nat.card_eq_fintype_card, hK]
  have hsum : ∑ u : pslE K, (χ ∘ φ) u * starRingEnd ℂ ((1 : pslE K → ℂ) u) =
      (q : ℂ) * d + ((q : ℂ) - 1) * t := by
    have hval : ∀ u : pslE K, (χ ∘ φ) u * starRingEnd ℂ ((1 : pslE K → ℂ) u) =
        if u = 1 then (q : ℂ) * d else t := by
      intro u
      simp only [Pi.one_apply, map_one, mul_one, Function.comp_apply]
      split_ifs with hu
      · rw [hu, map_one, hd]
      · obtain ⟨_, ⟨b, rfl⟩⟩ := u
        have hb : b ≠ 0 := by
          rintro rfl
          exact hu (Subtype.ext (pslU_zero))
        exact real_unip_const hq hK hχ hreal hb
    rw [Finset.sum_congr rfl fun u _ => hval u, Finset.sum_ite, Finset.sum_const,
      Finset.sum_const, Finset.filter_eq']
    simp only [Finset.mem_univ, ↓reduceIte, Finset.card_singleton, one_smul, nsmul_eq_mul]
    congr 1
    have hfe : (Finset.univ.filter fun u : pslE K => ¬ u = 1) = Finset.univ.erase 1 := by
      ext u; simp
    have : (Finset.univ.filter fun u : pslE K => ¬ u = 1).card = q - 1 := by
      rw [hfe, Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ,
        ← Nat.card_eq_fintype_card, hcardU]
    rw [this]
    have hq1 : 1 ≤ q := by rw [hq]; exact Nat.one_le_pow _ _ (by norm_num)
    push_cast [Nat.cast_sub hq1]
    ring
  unfold BlocksInnerProduct at hn
  rw [hsum, hcardU] at hn
  have hq0 : (q : ℂ) ≠ 0 := by
    have : 0 < q := by rw [hq]; positivity
    exact_mod_cast this.ne'
  have hq1 : (q : ℂ) - 1 ≠ 0 := by
    have : 3 ≤ q := by rw [hq]; exact Nat.le_self_pow (by omega) 3
    have : ((q : ℤ) - 1 : ℤ) ≠ 0 := by omega
    exact_mod_cast this
  have hteq : t = (((q * n - q * d : ℤ) : ℚ) / ((q - 1 : ℤ) : ℚ) : ℚ) := by
    push_cast
    field_simp at hn ⊢
    linear_combination hn
  obtain ⟨z, hz⟩ := exists_int_of_isIntegral (isIntegral_irr hχ _) hteq
  have hzq : (q : ℤ) ∣ ((q : ℤ) - 1) * z := by
    refine ⟨n - d, ?_⟩
    have : (((q : ℤ) - 1) * z : ℂ) = ((q * (n - d) : ℤ) : ℂ) := by
      push_cast
      rw [← hz]
      field_simp at hn
      linear_combination hn
    exact_mod_cast this
  have hcop : IsCoprime (q : ℤ) ((q : ℤ) - 1) := ⟨1, -1, by ring⟩
  obtain ⟨a, ha⟩ := hcop.dvd_of_dvd_mul_left hzq
  refine ⟨a, ?_⟩
  show χ (S.κ (pslU 1)) = _
  rw [hz, ha]; push_cast; ring

theorem card_shape {n c : ℕ} (hc : c ∣ 2 * (3 ^ n) ^ 3) (h2 : 2 ∣ c) :
    ∃ j ≤ 3 * n, c = 2 * 3 ^ j := by
  obtain ⟨c', rfl⟩ := h2
  have : c' ∣ 3 ^ (3 * n) := by
    have h1 : c' ∣ (3 ^ n) ^ 3 := (Nat.mul_dvd_mul_iff_left (by norm_num : 0 < 2)).mp hc
    rwa [← pow_mul, mul_comm] at h1
  obtain ⟨j, hj, rfl⟩ := (Nat.dvd_prime_pow Nat.prime_three).mp this
  exact ⟨j, hj, rfl⟩

variable {k : ℕ} (hq : q = 3 ^ (2 * k + 1)) (hG : Nat.card G = q ^ 3 * (q ^ 3 + 1) * (q - 1))
  (hK : Fintype.card K = q)
include hq hG hK

theorem T_data : B.ξ₄ (S.κ (pslU 1)) = 0 ∧ B.ξ₂ (S.κ (pslU 1)) = 1 ∧
    Nat.card (Subgroup.centralizer ({S.κ (pslU 1)} : Set G)) ∣ 2 * q ^ 2 := by
  set T := S.κ (pslU (1 : K)) with hT
  have hT3 : orderOf T = 3 := by rw [hT, S.orderOf_κ, orderOf_pslU one_ne_zero]
  have hTodd : Odd (orderOf T) := by rw [hT3]; decide
  have hT33 : 3 ∣ orderOf T := by rw [hT3]
  obtain ⟨a, ha⟩ := real_unip_mul_q (S := S) hq hK B.irr_4 B.real_4
    (d := (q : ℤ) ^ 2 - q + 1) (by rw [B.xi_one.2.2]; push_cast; ring)
  have hJT := (B.xi_J_unip hq (orderOf_pslU (one_ne_zero (α := K)))).2.2
  have hpar : Even a := by
    have hint := isIntegral_half_sub B.irr_4 (S := S) (pslU (1 : K))
    rw [hJT, ← hT, ha] at hint
    obtain ⟨w, hw⟩ := exists_int_of_isIntegral hint (r := (a * q : ℚ) / 2) (by push_cast; ring)
    have hw' : a * q = 2 * w := by
      have : ((a * q : ℤ) : ℂ) = ((2 * w : ℤ) : ℂ) := by
        push_cast; linear_combination 2 * hw
      exact_mod_cast this
    have hqodd : Odd (q : ℤ) := by
      rw [hq]; push_cast; exact Odd.pow (by decide)
    rcases Int.even_or_odd a with h | h
    · exact h
    · exfalso
      have : Odd (a * q) := h.mul hqodd
      rw [hw'] at this
      exact (Int.not_even_iff_odd.mpr this) (even_two_mul w)
  have h24 := (B.eta_eq_one hq hG hTodd hT33 S.i₀).2.2
  have hξ2 : B.ξ₂ T = 1 - a * q := by rw [← ha]; linear_combination h24
  have hcdvd := B.card_centralizer_dvd hq hG hTodd hT33
  set c := Nat.card (Subgroup.centralizer ({T} : Set G)) with hc
  have hJmem : S.J ∈ Subgroup.centralizer ({T} : Set G) := by
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact (S.κ_comm (pslU 1)).symm
  have h2c : 2 ∣ c := by
    have := Subgroup.orderOf_dvd_natCard _ hJmem
    rwa [S.orderOf_J] at this
  obtain ⟨j, hj, hcj⟩ := card_shape (n := 2 * k + 1) (hq ▸ hcdvd) h2c
  have hlow : 1 + (1 - a * q) ^ 2 + (a * q) ^ 2 ≤ (2 * 3 ^ j : ℤ) := by
    have hX : ({1, B.ξ₂, B.ξ₄} : Finset (G → ℂ)) ⊆ (irreducibles_finite G).toFinset := by
      intro χ hχ
      simp only [Finset.mem_insert, Finset.mem_singleton] at hχ
      rw [Set.Finite.mem_toFinset]
      rcases hχ with rfl | rfl | rfl
      · exact one_mem_blocksIrr G
      · exact B.irr_2
      · exact B.irr_4
    have h := sum_normSq_le T hX
    rw [Finset.sum_insert (by simp [B.n12, B.n14]), Finset.sum_pair B.n24, hξ2, ha] at h
    rw [← hc, hcj] at h
    simp only [Pi.one_apply, map_one] at h
    have e1 : Complex.normSq (1 - (a : ℂ) * q) = ((1 - a * q : ℤ) : ℝ) ^ 2 := by
      rw [show (1 - (a : ℂ) * q) = ((1 - a * q : ℤ) : ℂ) by push_cast; ring, Complex.normSq_intCast]
      ring
    have e2 : Complex.normSq ((a : ℂ) * q) = ((a * q : ℤ) : ℝ) ^ 2 := by
      rw [show ((a : ℂ) * q) = ((a * q : ℤ) : ℂ) by push_cast; ring, Complex.normSq_intCast]
      ring
    rw [e1, e2] at h
    have h' : ((1 + (1 - a * q) ^ 2 + (a * q) ^ 2 : ℤ) : ℝ) ≤ ((2 * 3 ^ j : ℤ) : ℝ) := by
      push_cast at h ⊢; linarith
    exact_mod_cast h'
  obtain ⟨r, hr, hr1⟩ := S.exists_Ro
  have hcm := class_mult T T (S.κ r)
  rw [B.sum_R hq hG hTodd hT33 hTodd hT33 hr hr1, ← hc, hξ2, ha, hcj, hG] at hcm
  set N := (((cls T ×ˢ cls T).filter fun p => p.1 * p.2 = S.κ r).card : ℕ) with hN
  have hq1 : 1 ≤ q := by rw [hq]; exact Nat.one_le_pow _ _ (by norm_num)
  have hq0 : (q : ℂ) ≠ 0 := by exact_mod_cast (show q ≠ 0 by omega)
  have hw0 : (q : ℂ) ^ 2 - q + 1 ≠ 0 := by
    have : ((q : ℤ) ^ 2 - q + 1 : ℤ) ≠ 0 := by nlinarith
    exact_mod_cast this
  have hz : ((N : ℤ) * (2 * 3 ^ j) ^ 2 : ℤ) =
      (q : ℤ) ^ 4 * (q - 1) * ((a * (q + 1) - 1) ^ 2 + q ^ 2) := by
    have : (((N : ℤ) * (2 * 3 ^ j) ^ 2 : ℤ) : ℂ) =
        (((q : ℤ) ^ 4 * (q - 1) * ((a * (q + 1) - 1) ^ 2 + q ^ 2) : ℤ) : ℂ) := by
      push_cast [Nat.cast_sub hq1] at hcm ⊢
      rw [show (N : ℂ) * (2 * 3 ^ j) ^ 2 = (N : ℂ) * (2 * 3 ^ j) * (2 * 3 ^ j) by ring, hcm]
      obtain ⟨w, hw⟩ : ∃ w : ℂ, w = (q : ℂ) ^ 2 - q + 1 := ⟨_, rfl⟩
      rw [← hw]
      rw [← hw] at hw0
      rw [show (q : ℂ) ^ 3 + 1 = ((q : ℂ) + 1) * w by rw [hw]; ring]
      have hq10 : (q : ℂ) + 1 ≠ 0 := by
        have : ((q : ℤ) + 1 : ℤ) ≠ 0 := by omega
        exact_mod_cast this
      field_simp
      rw [hw]
      ring
    exact_mod_cast this
  obtain ⟨ha0, hj2⟩ := cT_arith (q := (q : ℤ)) (n := 2 * k + 1) (by rw [hq]; push_cast; ring)
    (by omega) hj hpar hz hlow
  refine ⟨by rw [ha, ha0]; simp, by rw [hξ2, ha0]; simp, ?_⟩
  rw [hcj, hq, ← pow_mul]
  exact Nat.mul_dvd_mul_left 2 (pow_dvd_pow 3 (by omega))

end Block

end CFSG.Walter.WardLocal
