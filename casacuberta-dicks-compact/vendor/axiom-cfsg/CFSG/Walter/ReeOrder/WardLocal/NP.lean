/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/WardLocal/NP.lean`.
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
public import CFSG.CharacterTheory.BlockSectionOrthogonality.GroupAlgebraSpectral
public import CFSG.CharacterTheory.BlockSectionOrthogonality.LocalCoefficients
public import CFSG.CharacterTheory.BlockSectionOrthogonality.PermutationTrace
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.LocalCoefficientRing
public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.CharacterTheory.PSL2Table.Complete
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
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
public import CFSG.Walter.ReeOrder.JT.AuxPSL2Borel
public import CFSG.Walter.ReeOrder.Ward.ArithEight
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.LTable
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.ReeOrder.WardLocal.Block
public import CFSG.Walter.ReeOrder.WardLocal.Borel
public import CFSG.Walter.ReeOrder.WardLocal.Group
public import CFSG.Walter.ReeOrder.WardLocal.N1
public import CFSG.Walter.ReeOrder.WardLocal.N1b
public import CFSG.Walter.ReeOrder.WardLocal.P1
public import CFSG.Walter.ReeOrder.WardLocal.P1b
public import CFSG.Walter.ReeOrder.WardLocal.P1c
public import CFSG.Walter.ReeOrder.WardLocal.P1d
public import CFSG.Walter.ReeOrder.WardLocal.PSL
public import CFSG.Walter.ReeOrder.WardLocal.Sylow1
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

open scoped BigOperators Classical MatrixGroups

namespace CFSG.Walter.WardLocal

open CFSG.Walter.Ward CFSG.Walter.JT CFSG.SmallDefect

variable {G : Type} [Group G] [Fintype G] {K : Type} [Field K] [Fintype K] [DecidableEq K]
  [CharP K 3] {q : ℕ} {S : WardSetup G PSL(2, K) q (-1)} {k : ℕ} (hq : q = 3 ^ (2 * k + 1))
  (hK : Fintype.card K = q) (hcT : Nat.card (Subgroup.centralizer ({TT S} : Set G)) ∣ 2 * q ^ 2)
  (hG : Nat.card G = q ^ 3 * (q ^ 3 + 1) * (q - 1)) (hA : (AA S).card = q - 1)
  (hC1 : ∀ x : G, Odd (orderOf x) → 3 ∣ orderOf x →
    Nat.card (Subgroup.centralizer ({x} : Set G)) ∣ 2 * q ^ 3)
  {P : Subgroup G} (hP1P : PP1 S ≤ P) (hPc : Nat.card P = q ^ 3)
  (hPn : ∀ n ∈ NN1 S, ∀ x ∈ P, n * x * n⁻¹ ∈ P) (hN1c : Nat.card (NN1 S) = q ^ 3 * (q - 1))

omit [Fintype G] [Fintype K] [DecidableEq K] [CharP K 3] in
include hq hPc in
theorem isPGroup_P : IsPGroup 3 P :=
  IsPGroup.of_card (n := 3 * (2 * k + 1)) (by rw [hPc, hq, ← pow_mul, mul_comm])

noncomputable def sylP (hq : q = 3 ^ (2 * k + 1)) (hG : Nat.card G = q ^ 3 * (q ^ 3 + 1) * (q - 1))
    (hPc : Nat.card P = q ^ 3) : Sylow 3 G :=
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  Sylow.ofCard P (by rw [hPc, Block.three_part hq hG])

omit [Fintype K] [DecidableEq K] [CharP K 3] in
theorem coe_sylP : ((sylP hq hG hPc : Sylow 3 G) : Subgroup G) = P := by
  rw [sylP, Sylow.coe_ofCard]

omit [CharP K 3] in
include hPn in
theorem NN1_le_normalizer : NN1 S ≤ Subgroup.normalizer (P : Set G) := fun n hn =>
  mem_normalizer_of_conj_mem (fun x hx => hPn n hn x hx)

omit [Fintype G] in
theorem conj_mem_zcen {P : Subgroup G} {n z : G} (hn : n ∈ Subgroup.normalizer (P : Set G))
    (hz : z ∈ zcen P) : n * z * n⁻¹ ∈ zcen P := by
  obtain ⟨hzP, hzc⟩ := mem_zcen.mp hz
  refine mem_zcen.mpr ⟨(Subgroup.mem_normalizer_iff.mp hn z).mp hzP, fun p hp => ?_⟩
  have hp' : n⁻¹ * p * n ∈ P := by
    have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hn) p).mp hp
    simpa using this
  have h := hzc _ hp'
  calc n * z * n⁻¹ * p = n * (z * (n⁻¹ * p * n)) * n⁻¹ := by group
    _ = n * ((n⁻¹ * p * n) * z) * n⁻¹ := by rw [h]
    _ = p * (n * z * n⁻¹) := by group

omit [Fintype G] in
theorem normalizer_le_normalizer_zcen {P : Subgroup G} :
    Subgroup.normalizer (P : Set G) ≤ Subgroup.normalizer (zcen P : Set G) := by
  intro n hn
  rw [Subgroup.mem_normalizer_iff]
  intro z
  refine ⟨conj_mem_zcen hn, fun h => ?_⟩
  have := conj_mem_zcen (Subgroup.inv_mem _ hn) h
  simpa [mul_assoc] using this

include hq hK hcT hG hA hP1P hPc in
theorem zcen_le_CC : zcen P ≤ CC S hq hK hcT hG := by
  intro z hz
  by_cases hz1 : z = 1
  · rw [hz1]; exact Subgroup.one_mem _
  have hFF := FF_le_PP1 (S := S) hq hcT
  have hP'P := coe_sylP hq hG hPc
  have hz' : z ∈ zcen ((sylP hq hG hPc : Sylow 3 G) : Subgroup G) := by rw [hP'P]; exact hz
  have hzP1 : z ∈ PP1 S :=
    zcen_le_PP1 hq hcT (P := sylP hq hG hPc) (by rw [hP'P]; exact hP1P) hFF hz'
  have hle : P ≤ Subgroup.centralizer ({z} : Set G) := fun p hp => by
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]; exact ((mem_zcen.mp hz).2 p hp).symm
  have hcz := Subgroup.card_le_of_le hle
  rw [hPc] at hcz
  have hq3 : 3 ≤ q := by rw [hq]; exact Nat.le_self_pow (by omega) 3
  refine AA_subset_CC hq hK hcT hG hA (mem_AA.mpr ⟨hzP1, hz1, fun t ht h =>
    zcen_no_involution hq hK hcT hG hz' hz1 ht h, ?_⟩)
  calc q ^ 2 < q ^ 3 := Nat.pow_lt_pow_right (by omega) (by norm_num)
    _ ≤ _ := hcz

include hq hcT hPn in
omit [CharP K 3] in
theorem RR_le_normalizer_P : RR S ≤ Subgroup.normalizer (P : Set G) :=
  fun _ hd => NN1_le_normalizer hPn (RR_le_normalizer_PP1 hq hcT hd)

include hq hK hcT hG hA hP1P hPc hPn in
theorem zcen_eq_CC : zcen P = CC S hq hK hcT hG := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hle := zcen_le_CC hq hK hcT hG hA hP1P hPc
  have hZp : IsPGroup 3 (zcen P) := (isPGroup_P hq hPc).to_le (Subgroup.map_subtype_le _)
  obtain ⟨t, ht⟩ := card_RR_invariant hq hK hZp
    ((RR_le_normalizer_P hq hcT hPn).trans normalizer_le_normalizer_zcen)
  have hcle := Subgroup.card_le_of_le hle
  rw [card_CC hq hK hcT hG hA, ht] at hcle
  have hq3 : 3 ≤ q := by rw [hq]; exact Nat.le_self_pow (by omega) 3
  have hPc' : 1 < Nat.card (sylP hq hG hPc : Sylow 3 G) := by
    rw [coe_sylP, hPc]
    calc 1 < 3 ^ 3 := by norm_num
      _ ≤ q ^ 3 := Nat.pow_le_pow_left hq3 3
  obtain ⟨z, hz, hz1⟩ := exists_zcen_ne_one _ hPc'
  rw [coe_sylP] at hz
  have ht1 : 1 ≤ t := by
    rcases Nat.eq_zero_or_pos t with h0 | h0
    · exfalso
      rw [h0, pow_zero] at ht
      have := (Subgroup.card_eq_one.mp ht)
      rw [this] at hz
      exact hz1 ((Subgroup.mem_bot).mp hz)
    · exact h0
  have ht' : t = 1 := by
    by_contra h
    have : q ^ 1 < q ^ t := Nat.pow_lt_pow_right (by omega) (by omega)
    rw [pow_one] at this
    omega
  exact Subgroup.eq_of_le_of_card_ge hle (by rw [card_CC hq hK hcT hG hA, ht, ht', pow_one])

include hq hK hcT hG hA hC1 hP1P hPc hPn hN1c in
theorem normalizer_eq_NN1 : Subgroup.normalizer (P : Set G) = NN1 S := by
  have hle := NN1_le_normalizer hPn (S := S)
  have hq3 : 3 ≤ q := by rw [hq]; exact Nat.le_self_pow (by omega) 3
  obtain ⟨x, hx⟩ : (AA S).Nonempty := by rw [← Finset.card_pos, hA]; omega
  have hZ := zcen_eq_CC hq hK hcT hG hA hP1P hPc hPn
  have hinv : ∀ n ∈ Subgroup.normalizer (P : Set G), ∀ y ∈ AA S, n * y * n⁻¹ ∈ AA S := by
    intro n hn y hy
    have hyC : y ∈ zcen P := by rw [hZ]; exact AA_subset_CC hq hK hcT hG hA hy
    have h1 := conj_mem_zcen hn hyC
    rw [hZ] at h1
    refine mem_AA_of_mem_CC hq hK hcT hG hA h1 (fun h => (mem_AA.mp hy).2.1 ?_)
    have := congrArg (fun t => n⁻¹ * t * n) h
    simpa [mul_assoc] using this
  have htrans : ∀ y ∈ AA S, ∀ z ∈ AA S, ∃ n ∈ Subgroup.normalizer (P : Set G), n * y * n⁻¹ = z := by
    intro y hy z hz
    obtain ⟨w, hw, hwz⟩ := AA_transitive hq hK hcT hG hA hy hz
    exact ⟨w, hle (WW_le_normalizer_PP1 hq hcT hw), hwz⟩
  have hcard := card_eq_card_mul_centralizer _ _ hinv htrans hx
  rw [hA] at hcard
  have hcx := (centralizer_AA hq hK hcT hG hA hC1 hx).2
  have hstab : Nat.card (Subgroup.normalizer (P : Set G) ⊓
      Subgroup.centralizer ({x} : Set G) : Subgroup G) ≤ q ^ 3 := by
    rw [← hcx]; exact Subgroup.card_le_of_le inf_le_right
  symm
  refine Subgroup.eq_of_le_of_card_ge hle ?_
  rw [hN1c, hcard, mul_comm (q ^ 3)]
  exact Nat.mul_le_mul_left _ hstab

include hq hK hcT hG hA hC1 hP1P hPc hPn hN1c in
theorem card_normalizer : Nat.card (Subgroup.normalizer (P : Set G)) = q ^ 3 * (q - 1) := by
  rw [normalizer_eq_NN1 hq hK hcT hG hA hC1 hP1P hPc hPn hN1c, hN1c]

include hq hK hcT hG hA hC1 hP1P hPc hPn hN1c in
theorem conj_mem_PP1 {n x : G} (hn : n ∈ Subgroup.normalizer (P : Set G)) (hx : x ∈ PP1 S) :
    n * x * n⁻¹ ∈ PP1 S := by
  rw [normalizer_eq_NN1 hq hK hcT hG hA hC1 hP1P hPc hPn hN1c] at hn
  exact (Subgroup.mem_normalizer_iff.mp hn x).mp hx

include hq hK hcT hG hA hC1 hP1P hPc hPn hN1c in
theorem WW_le_normalizer : WW S ≤ Subgroup.normalizer (P : Set G) := by
  rw [normalizer_eq_NN1 hq hK hcT hG hA hC1 hP1P hPc hPn hN1c]
  exact WW_le_normalizer_PP1 hq hcT

omit [Fintype K] [DecidableEq K] [CharP K 3] in
include hq in
theorem coprime_q3 : Nat.Coprime (q ^ 3) (q - 1) := by
  have h3 : ¬ 3 ∣ q - 1 := by
    have : 3 ∣ q := hq ▸ dvd_pow_self 3 (by omega)
    have : 1 ≤ q := by rw [hq]; exact Nat.one_le_pow _ _ (by norm_num)
    omega
  rw [show q ^ 3 = 3 ^ (3 * (2 * k + 1)) by rw [hq, ← pow_mul, mul_comm]]
  exact Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr h3)

include hq hK hPc in
omit [CharP K 3] in
theorem inf_WW : P ⊓ WW S = ⊥ :=
  disjoint_iff.mp (Subgroup.disjoint_of_coprime_natCard
    (by rw [hPc, card_WW hq hK]; exact coprime_q3 hq))

include hq hK hcT hG hA hC1 hP1P hPc hPn hN1c in
theorem sup_WW : P ⊔ WW S = Subgroup.normalizer (P : Set G) := by
  have hle : P ⊔ WW S ≤ Subgroup.normalizer (P : Set G) :=
    sup_le Subgroup.le_normalizer (WW_le_normalizer hq hK hcT hG hA hC1 hP1P hPc hPn hN1c)
  apply Subgroup.eq_of_le_of_card_ge hle
  rw [card_normalizer hq hK hcT hG hA hC1 hP1P hPc hPn hN1c]
  have h1 : Nat.card P ∣ Nat.card (P ⊔ WW S : Subgroup G) := Subgroup.card_dvd_of_le le_sup_left
  have h2 : Nat.card (WW S) ∣ Nat.card (P ⊔ WW S : Subgroup G) :=
    Subgroup.card_dvd_of_le le_sup_right
  rw [hPc] at h1
  rw [card_WW hq hK] at h2
  exact Nat.le_of_dvd Nat.card_pos ((coprime_q3 hq).mul_dvd_of_dvd_of_dvd h1 h2)

include hq hK hcT hP1P hPc in
theorem inf_centralizer_J : P ⊓ Subgroup.centralizer ({S.J} : Set G) = FF S := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hKq : Fintype.card K = 3 ^ (2 * k + 1) := hK.trans hq
  have hFle : FF S ≤ P ⊓ Subgroup.centralizer ({S.J} : Set G) := fun x hx =>
    ⟨hP1P (FF_le_PP1 hq hcT hx), CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (FF_comm_J hx)⟩
  refine le_antisymm ?_ hFle
  set H := P ⊓ Subgroup.centralizer ({S.J} : Set G) with hH
  have hHp : IsPGroup 3 H := (isPGroup_P hq hPc).to_le inf_le_left
  set H' := H.comap S.κ with hH'
  have hH'p : IsPGroup 3 H' := hHp.comap_of_injective S.κ S.κ_inj
  have hEH' : pslE K ≤ H' := fun y hy => by
    obtain ⟨c, rfl⟩ := mem_pslE_iff.mp hy
    exact hFle (mem_FF.mpr ⟨c, rfl⟩)
  obtain ⟨Q, hQ⟩ := hH'p.exists_le_sylow
  have hEQ : pslE K = Q := by
    refine Subgroup.eq_of_le_of_card_ge (hEH'.trans hQ) ?_
    have h1 := Sylow.card_eq_multiplicity Q
    have h2 := Sylow.card_eq_multiplicity (sylowE hKq)
    rw [coe_sylowE hKq] at h2
    rw [h1, h2]
  intro x hx
  have hxJ : x * S.J = S.J * x := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hx.2
  have hodd : Odd (orderOf x) := by
    obtain ⟨N, hN⟩ := (IsPGroup.iff_orderOf.mp hHp) ⟨x, hx⟩
    rw [Subgroup.orderOf_mk] at hN
    rw [hN]; exact Odd.pow (by decide)
  obtain ⟨y, rfl⟩ := S.odd_mem_κ hxJ hodd
  have hyE : y ∈ pslE K := by rw [hEQ]; exact hQ hx
  obtain ⟨c, rfl⟩ := mem_pslE_iff.mp hyE
  exact mem_FF.mpr ⟨c, rfl⟩

include hq hK hPc in
omit [CharP K 3] in
theorem inf_centralizer_RR {r : G} (hr : r ∈ RR S) (hr1 : r ≠ 1) :
    P ⊓ Subgroup.centralizer ({r} : Set G) = ⊥ := by
  rw [eq_bot_iff]
  intro x ⟨hxP, hxr⟩
  rw [Subgroup.mem_bot]
  have hxr' : x * r = r * x := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hxr
  have h3 := not_three_dvd_of_commute_RR hK hq hr hr1 hxr'
  obtain ⟨N, hN⟩ := (IsPGroup.iff_orderOf.mp (isPGroup_P hq hPc)) ⟨x, hxP⟩
  rw [Subgroup.orderOf_mk] at hN
  rcases Nat.eq_zero_or_pos N with h0 | h0
  · rw [h0, pow_zero, orderOf_eq_one_iff] at hN; exact hN
  · exact absurd (hN ▸ dvd_pow_self 3 h0.ne') h3

omit [CharP K 3] in
theorem sq_mem_RR {w : G} (hw : w ∈ WW S) : w ^ 2 ∈ RR S := by
  obtain ⟨i, rfl⟩ := (mem_powers_iff_mem_zpowers.mpr hw)
  simp only
  rw [← pow_mul, wgen_pow, mul_comm i 2, pow_mul S.J 2 i, sq S.J, S.J_mul, one_pow, one_mul]
  exact mem_RR.mpr ⟨2 * i, by rw [map_pow]⟩

omit [CharP K 3] in
theorem mem_RR_of_mem_WW {w : G} (hw : w ∈ WW S) (hodd : Odd (orderOf w)) : w ∈ RR S := by
  obtain ⟨t, ht⟩ := hodd
  have h2 := sq_mem_RR hw
  have : w = (w ^ 2) ^ (t + 1) := by
    rw [← pow_mul, show 2 * (t + 1) = orderOf w + 1 by omega, pow_succ, pow_orderOf_eq_one,
      one_mul]
  rw [this]
  exact Subgroup.pow_mem _ h2 _

include hq hK in
omit [CharP K 3] in
theorem sq_ne_one_of_mem_WW {w : G} (hw : w ∈ WW S) (hw1 : w ≠ 1) (hwJ : w ≠ S.J) :
    w ^ 2 ≠ 1 := fun h => by
  rcases WW_sq_eq_one hq hK hw h with h' | h'
  · exact hw1 h'
  · exact hwJ h'

include hq hK hPc in
omit [CharP K 3] in
theorem inf_centralizer_WW {w : G} (hw : w ∈ WW S) (hw1 : w ≠ 1) (hwJ : w ≠ S.J) :
    P ⊓ Subgroup.centralizer ({w} : Set G) = ⊥ := by
  rw [eq_bot_iff]
  intro x ⟨hxP, hxw⟩
  have hxw' : x * w = w * x := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hxw
  have hx2 : x ∈ P ⊓ Subgroup.centralizer ({w ^ 2} : Set G) := by
    refine ⟨hxP, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_⟩
    rw [sq]
    calc x * (w * w) = (x * w) * w := by group
      _ = (w * x) * w := by rw [hxw']
      _ = w * (x * w) := by group
      _ = w * (w * x) := by rw [hxw']
      _ = w * w * x := by group
  rw [inf_centralizer_RR hq hK hPc (sq_mem_RR hw) (sq_ne_one_of_mem_WW hq hK hw hw1 hwJ)] at hx2
  exact hx2

end CFSG.Walter.WardLocal
