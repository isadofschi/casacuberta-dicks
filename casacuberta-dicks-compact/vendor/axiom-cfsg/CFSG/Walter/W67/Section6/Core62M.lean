/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section6/Core62M.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.OrderReductions.InvolutionGraph
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.BaerTrick
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.PrimeComplementCore
public import CFSG.LocalAnalysis.ZStar.AbstractStepV
public import CFSG.LocalAnalysis.ZStar.BrauerBlockLift
public import CFSG.LocalAnalysis.ZStar.BrauerCoefficientFormula
public import CFSG.LocalAnalysis.ZStar.BrauerPrincipal
public import CFSG.LocalAnalysis.ZStar.BrauerProjection
public import CFSG.LocalAnalysis.ZStar.CentralizerInduction
public import CFSG.LocalAnalysis.ZStar.ClassProductValue
public import CFSG.LocalAnalysis.ZStar.ClassSums
public import CFSG.LocalAnalysis.ZStar.ComponentFourierSpectral
public import CFSG.LocalAnalysis.ZStar.ComponentIntegralLattice
public import CFSG.LocalAnalysis.ZStar.ComponentResidueFourier
public import CFSG.LocalAnalysis.ZStar.DihedralCentralizer
public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.ModularBrauerQuotient
public import CFSG.LocalAnalysis.ZStar.OddNormalBlock
public import CFSG.LocalAnalysis.ZStar.OddRootResidue
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockCharacterStability
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockFourierStability
public import CFSG.LocalAnalysis.ZStar.PrincipalRegularPower
public import CFSG.LocalAnalysis.ZStar.RegularBrauerQuotient
public import CFSG.LocalAnalysis.ZStar.RegularIdempotent
public import CFSG.LocalAnalysis.ZStar.TwoAdicStepVII
public import CFSG.LocalAnalysis.ZStar.WedderburnCharacters
public import CFSG.Open.FusionDefs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.lemma_14_4_5
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.lemma_7_7
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Suzuki.VI.proposition_2_9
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Wielandt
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
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Section6.Core62A
public import CFSG.Walter.W67.Section6.Core62C
public import CFSG.Walter.W67.Section6.Core62D
public import CFSG.Walter.W67.Section6.Core62E
public import CFSG.Walter.W67.Section6.Core62F
public import CFSG.Walter.W67.Section6.Core62H
public import CFSG.Walter.W67.Section6.Core62I
public import CFSG.Walter.W67.Section6.Core62L
public import CFSG.Walter.W67.W1Basic
public import Mathlib
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.Algebra.Subalgebra.Lattice
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.Algebra.ZMod
public import Mathlib.Algebra.BigOperators.Associated
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
public import Mathlib.Algebra.Category.ModuleCat.Abelian
public import Mathlib.Algebra.Category.ModuleCat.Algebra
public import Mathlib.Algebra.Category.ModuleCat.Colimits
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.MinimalAxioms
public import Mathlib.Algebra.Field.Subfield.Basic
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Action.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Commute.Basic
public import Mathlib.Algebra.Group.Commute.Units
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Defs
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.ForwardDiff
public import Mathlib.Algebra.Group.Hom.Defs
public import Mathlib.Algebra.Group.Hom.End
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.PUnit
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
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
public import Mathlib.Algebra.Group.Submonoid.Units
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.Defs
public import Mathlib.Algebra.Module.Equiv.Basic
public import Mathlib.Algebra.Module.Equiv.Defs
public import Mathlib.Algebra.Module.LinearMap.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.Submodule.Range
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.MvPolynomial.Funext
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Chebyshev
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.GeomSum
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Rat
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Module.AEval
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Int.Parity
public import Mathlib.Algebra.Ring.IsFormallyReal
public import Mathlib.Algebra.Ring.MinimalAxioms
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.Convex.StrictCombination
public import Mathlib.Analysis.InnerProductSpace.OfNorm
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Field.Instances
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Nontrivial.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.CategoryTheory.Limits.Shapes.ZeroObjects
public import Mathlib.CategoryTheory.Preadditive.Schur
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Clique
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.DegreeSum
public import Mathlib.Combinatorics.SimpleGraph.Finite
public import Mathlib.Combinatorics.SimpleGraph.LapMatrix
public import Mathlib.Combinatorics.SimpleGraph.Maps
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Combinatorics.SimpleGraph.Walk.Maps
public import Mathlib.Data.EReal.Inv
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Finsupp.Pointwise
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Fintype.Lattice
public import Mathlib.Data.Fintype.Perm
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Notation
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.List.FinRange
public import Mathlib.Data.List.Permutation
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorial.DoubleFactorial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Factorization.PrimePow
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.GCD.Prime
public import Mathlib.Data.Nat.MaxPowDiv
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Factorial
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.AlgebraicClosure
public import Mathlib.FieldTheory.ChevalleyWarning
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.KummerPolynomial
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.Normal.Basic
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.FieldTheory.PrimitiveElement
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Basic
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.CosetCover
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.CardCommute
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.Jordan
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Period
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.Ring
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.GroupAction.Transitive
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Centralizer
public import Mathlib.GroupTheory.Perm.Cycle.Basic
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.Perm.Subgroup
public import Mathlib.GroupTheory.Perm.Support
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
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
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.BilinearForm.TensorProduct
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Finite
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dimension.FreeAndStrongRankCondition
public import Mathlib.LinearAlgebra.Dual.Defs
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.CharP
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.MvPolynomial
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.PosDef
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
public import Mathlib.LinearAlgebra.Quotient.Card
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Basis
public import Mathlib.LinearAlgebra.TensorProduct.Free
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.TensorProduct.Tower
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Fermat
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Disjoint
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Equiv
public import Mathlib.RepresentationTheory.FDRep
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Artinian.Module
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
public import Mathlib.RingTheory.Finiteness.Prod
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Localization.Rat
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.RingTheory.Norm.Defs
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.RationalRoot
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PowerBasis
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TensorProduct.Finite
public import Mathlib.RingTheory.TensorProduct.IsBaseChangeHom
public import Mathlib.RingTheory.TensorProduct.Maps
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.Trace.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ComputeDegree
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Measurability.Init
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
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
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.FieldTheory.Finite.MinpolyOrbit
public import TauCeti.GroupTheory.DerivedCentralQuotient
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.OrderOfElement.Basic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Candidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement

public section

namespace CFSG.Walter.W67.Sec6

variable {G : Type} [Group G] [Finite G]

namespace Hyp62

variable {r : ℕ} [Fact r.Prime] {J d x₀ y₀ : G} {P₀ P₁ M M₁ H₃ : Subgroup G}
  (h : Hyp62 r J d x₀ y₀ P₀ P₁ M M₁ H₃)
include h

omit [Finite G] in
theorem exists_pow_eq_mul {b a : G} (hb : b ∈ P₁) (ha : a ∈ P₀) (n : ℕ) :
    ∃ b' ∈ P₁, (b * a) ^ n = b' * a ^ n := by
  induction n with
  | zero => exact ⟨1, P₁.one_mem, by simp⟩
  | succ n ih =>
    obtain ⟨b', hb', e⟩ := ih
    refine ⟨b' * (a ^ n * b * (a ^ n)⁻¹), P₁.mul_mem hb'
      ((Subgroup.mem_normalizer_iff.mp (Subgroup.pow_mem _ (h.P₀_le_N ha) n) b).mp hb), ?_⟩
    rw [pow_succ, e, pow_succ]
    group

theorem conj_mul_inv_mem_V {g y : G} (hg : g ∈ Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) :
    Set G)) (hy : y ∈ P₁) (hgy : g * y ^ r * g⁻¹ = y ^ r) : g * y * g⁻¹ * y⁻¹ ∈ Vsub x₀ y₀ := by
  have hu : g * y * g⁻¹ ∈ P₀ ⊔ P₁ :=
    (Subgroup.mem_normalizer_iff.mp hg y).mp (Subgroup.mem_sup_right hy)
  obtain ⟨b, hb, a, ha, hba⟩ := h.mem_P.mp hu
  have hpow : (b * a) ^ r = y ^ r := by rw [hba, conj_pow, hgy]
  obtain ⟨b', hb', e⟩ := h.exists_pow_eq_mul hb ha r
  have har : a ^ r = 1 := by
    have h1 : a ^ r = b'⁻¹ * y ^ r := by rw [← hpow, e]; group
    have h2 : a ^ r ∈ P₀ ⊓ P₁ :=
      Subgroup.mem_inf.mpr ⟨P₀.pow_mem ha r, h1 ▸ P₁.mul_mem (P₁.inv_mem hb') (P₁.pow_mem hy r)⟩
    rwa [h.inf_eq_bot, Subgroup.mem_bot] at h2
  have haX := h.mem_X_of_pow ha har
  have haV : a ∈ Vsub x₀ y₀ := Subgroup.mem_sup_left haX
  have hab : b * a = a * b :=
    (Subgroup.mem_centralizer_iff.mp (h.V_le_center haV) b (Subgroup.mem_sup_right hb))
  have hay : y * a = a * y :=
    (Subgroup.mem_centralizer_iff.mp (h.V_le_center haV) y (Subgroup.mem_sup_right hy))
  have hby : (b * y⁻¹) ^ r = 1 := by
    have h1 : (b * a) ^ r = b ^ r := by rw [(show Commute b a from hab).mul_pow, har, mul_one]
    rw [(show Commute b y⁻¹ from h.P₁_comm b hb _ (P₁.inv_mem hy)).mul_pow, ← h1, hpow, inv_pow,
      mul_inv_cancel]
  have hbyY := h.mem_Y_of_pow (P₁.mul_mem hb (P₁.inv_mem hy)) hby
  have e2 : g * y * g⁻¹ * y⁻¹ = a * (b * y⁻¹) := by
    rw [← hba, hab]
    group
  rw [e2]
  exact (Vsub x₀ y₀).mul_mem haV (Subgroup.mem_sup_right hbyY)

section Detector

variable {S : Subgroup G} (c : CaseB r J x₀ y₀ P₀ P₁ S) {z : G} (hz : z ∈ S)
include c hz

theorem D_mem_Y {v : G} (hv : v ∈ Vsub x₀ y₀) : z * v * z⁻¹ * v⁻¹ ∈ Subgroup.zpowers y₀ := by
  have hyC := h.caseB_yC c
  obtain ⟨a, ha, b, hb, rfl⟩ := h.mem_V_iff.mp hv
  obtain ⟨k, rfl⟩ := (isOfFinOrder_of_finite x₀).mem_powers_iff_mem_zpowers.mpr ha
  have h1 := (c.hx.pow hyC h.y₀_pow h.r_odd k).2.2 z hz
  have hbz : z * b = b * z := (IsT.comm_of_mem_zpowers hyC hb hz).symm
  have e : z * (x₀ ^ k * b) * z⁻¹ * (x₀ ^ k * b)⁻¹ = z * x₀ ^ k * z⁻¹ * (x₀ ^ k)⁻¹ := by
    calc z * (x₀ ^ k * b) * z⁻¹ * (x₀ ^ k * b)⁻¹
        = z * x₀ ^ k * (z⁻¹ * (z * b * z⁻¹) * b⁻¹) * (x₀ ^ k)⁻¹ := by group
      _ = z * x₀ ^ k * z⁻¹ * (x₀ ^ k)⁻¹ := by rw [hbz]; group
  rw [e]
  exact h1

theorem D_mul {v₁ v₂ : G} (hv₁ : v₁ ∈ Vsub x₀ y₀) (hv₂ : v₂ ∈ Vsub x₀ y₀) :
    z * (v₁ * v₂) * z⁻¹ * (v₁ * v₂)⁻¹ = (z * v₁ * z⁻¹ * v₁⁻¹) * (z * v₂ * z⁻¹ * v₂⁻¹) := by
  have hyC := h.caseB_yC c
  have hD := h.D_mem_Y c hz hv₂
  have hv₁S : v₁ ∈ S := c.hPS (h.V_le_P hv₁)
  have e : z * (v₁ * v₂) * z⁻¹ * (v₁ * v₂)⁻¹ =
      (z * v₁ * z⁻¹ * v₁⁻¹) * (v₁ * (z * v₂ * z⁻¹ * v₂⁻¹) * v₁⁻¹) := by group
  rw [e, ← IsT.comm_of_mem_zpowers hyC hD hv₁S, mul_inv_cancel_right]

theorem D_Y {u : G} (hu : u ∈ Subgroup.zpowers y₀) : z * u * z⁻¹ * u⁻¹ = 1 := by
  rw [← IsT.comm_of_mem_zpowers (h.caseB_yC c) hu hz, mul_inv_cancel_right, mul_inv_cancel]

theorem D_conj {v : G} (hv : v ∈ Vsub x₀ y₀) :
    z * (z * v * z⁻¹) * z⁻¹ * (z * v * z⁻¹)⁻¹ = z * v * z⁻¹ * v⁻¹ := by
  have hD := h.D_mem_Y c hz hv
  calc z * (z * v * z⁻¹) * z⁻¹ * (z * v * z⁻¹)⁻¹
      = z * ((z * v * z⁻¹ * v⁻¹) * v) * z⁻¹ * ((z * v * z⁻¹ * v⁻¹) * v)⁻¹ := by group
    _ = (z * (z * v * z⁻¹ * v⁻¹) * z⁻¹ * (z * v * z⁻¹ * v⁻¹)⁻¹) * (z * v * z⁻¹ * v⁻¹) :=
        h.D_mul c hz (Subgroup.mem_sup_right hD) hv
    _ = z * v * z⁻¹ * v⁻¹ := by rw [h.D_Y c hz hD, one_mul]

theorem D_pow {v : G} (hv : v ∈ Vsub x₀ y₀) (k : ℕ) :
    z * v ^ k * z⁻¹ * (v ^ k)⁻¹ = (z * v * z⁻¹ * v⁻¹) ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, h.D_mul c hz (Subgroup.pow_mem _ hv k) hv, ih, pow_succ]

omit c hz in
theorem phi_pow {y : G} (hy : y ∈ P₀ ⊔ P₁) (hφ : z * y * z⁻¹ * y⁻¹ ∈ Vsub x₀ y₀) (k : ℕ) :
    z * y ^ k * z⁻¹ * (y ^ k)⁻¹ = (z * y * z⁻¹ * y⁻¹) ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hc := Subgroup.mem_centralizer_iff.mp (h.V_le_center hφ) _ (Subgroup.pow_mem _ hy k)
    have e : z * y ^ (k + 1) * z⁻¹ * (y ^ (k + 1))⁻¹ =
        (z * y ^ k * z⁻¹ * (y ^ k)⁻¹) * (y ^ k * (z * y * z⁻¹ * y⁻¹) * (y ^ k)⁻¹) := by
      rw [pow_succ]
      group
    rw [e, ih, hc, mul_inv_cancel_right, pow_succ]

theorem phi_zpow {y : G} (hφ : z * y * z⁻¹ * y⁻¹ ∈ Vsub x₀ y₀) (n : ℕ) :
    z ^ n * y * (z ^ n)⁻¹ * y⁻¹ ∈ Vsub x₀ y₀ ∧
      z * (z ^ n * y * (z ^ n)⁻¹ * y⁻¹) * z⁻¹ * (z ^ n * y * (z ^ n)⁻¹ * y⁻¹)⁻¹ =
        (z * (z * y * z⁻¹ * y⁻¹) * z⁻¹ * (z * y * z⁻¹ * y⁻¹)⁻¹) ^ n := by
  have hzV : z ∈ Subgroup.normalizer ((Vsub x₀ y₀ : Subgroup G) : Set G) :=
    h.normalizer_le (h.le_normalizer_of_isT c.hS c.hPS c.hx hz)
  induction n with
  | zero => simp
  | succ n ih =>
    obtain ⟨hV, hD⟩ := ih
    have e : z ^ (n + 1) * y * (z ^ (n + 1))⁻¹ * y⁻¹ =
        (z * (z ^ n * y * (z ^ n)⁻¹ * y⁻¹) * z⁻¹) * (z * y * z⁻¹ * y⁻¹) := by
      rw [pow_succ']
      group
    have hzw : z * (z ^ n * y * (z ^ n)⁻¹ * y⁻¹) * z⁻¹ ∈ Vsub x₀ y₀ :=
      (Subgroup.mem_normalizer_iff.mp hzV _).mp hV
    refine ⟨by rw [e]; exact (Vsub x₀ y₀).mul_mem hzw hφ, ?_⟩
    rw [e, h.D_mul c hz hzw hφ, h.D_conj c hz hV, hD, pow_succ]

end Detector

section Zeta

variable {S : Subgroup G} (c : CaseB r J x₀ y₀ P₀ P₁ S) {z : G} (hz : z ∈ S)
  (hzJ : J * z * J⁻¹ = z⁻¹) (hzx : z * x₀ * z⁻¹ * x₀⁻¹ ≠ 1)
  (hnz : ¬ ∀ y ∈ P₁, z * y = y * z)
include c hz hzJ hzx hnz

omit [Finite G] c hz hzJ hzx in
theorem exists_y₁ : ∃ y₁ ∈ P₁, z * y₁ ≠ y₁ * z ∧ z * y₁ ^ r = y₁ ^ r * z := by
  classical
  obtain ⟨⟨g₁, hg₁⟩, hg₁gen⟩ := h.P₁_cyc.exists_generator
  have hP₁g : P₁ ≤ Subgroup.zpowers g₁ := by
    intro a ha
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp (hg₁gen ⟨a, ha⟩)
    have : g₁ ^ k = a := congrArg Subtype.val hk
    rw [← this]
    exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers g₁) k
  have hg₁z : z * g₁ ≠ g₁ * z := by
    intro hc
    apply hnz
    intro y hy
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp (hP₁g hy)
    exact (Commute.zpow_right (show Commute z g₁ from hc) k).eq
  obtain ⟨β, hβ⟩ := (IsPGroup.iff_orderOf.mp h.P₁_r) ⟨g₁, hg₁⟩
  rw [Subgroup.orderOf_mk] at hβ
  have hex : ∃ i : ℕ, z * g₁ ^ (r ^ i) = g₁ ^ (r ^ i) * z :=
    ⟨β, by rw [← hβ, pow_orderOf_eq_one, mul_one, one_mul]⟩
  have hi₀ := Nat.find_spec hex
  have hi₀0 : Nat.find hex ≠ 0 := by
    intro h0
    rw [h0, pow_zero, pow_one] at hi₀
    exact hg₁z hi₀
  obtain ⟨j, hj⟩ : ∃ j, Nat.find hex = j + 1 := ⟨Nat.find hex - 1, by omega⟩
  refine ⟨g₁ ^ (r ^ j), P₁.pow_mem hg₁ _, Nat.find_min hex (by omega), ?_⟩
  rw [← pow_mul, ← pow_succ, ← hj]
  exact hi₀

theorem false_of_caseB_zeta : False := by
  have hyC := h.caseB_yC c
  have hSN := h.le_normalizer_of_isT c.hS c.hPS c.hx
  have hzN := hSN hz
  have : Fact (1 < r) := ⟨(Fact.out : r.Prime).one_lt⟩
  obtain ⟨y₁, hy₁, hy₁z, hy₁r⟩ := h.exists_y₁ hnz
  have hy₁r' : z * y₁ ^ r * z⁻¹ = y₁ ^ r := by rw [hy₁r, mul_inv_cancel_right]
  have hφV := h.conj_mul_inv_mem_V hzN hy₁ hy₁r'
  have hy₁P : y₁ ∈ P₀ ⊔ P₁ := Subgroup.mem_sup_right hy₁
  obtain ⟨a₁, ha₁, b₁, hb₁, hφab⟩ := h.mem_V_iff.mp hφV
  have ha₁1 : a₁ ≠ 1 := by
    intro h1
    apply hy₁z
    refine h.caseB_comm_of_mem c hz hzJ hy₁ ?_
    have e : z * y₁ * z⁻¹ = (z * y₁ * z⁻¹ * y₁⁻¹) * y₁ := by group
    rw [e, ← hφab, h1, one_mul]
    exact P₁.mul_mem ((Subgroup.zpowers_le.mpr h.y₀_mem) hb₁) hy₁
  set t₀ := z * (z * y₁ * z⁻¹ * y₁⁻¹) * z⁻¹ * (z * y₁ * z⁻¹ * y₁⁻¹)⁻¹ with ht₀
  have ht₀a : t₀ = z * a₁ * z⁻¹ * a₁⁻¹ := by
    rw [ht₀, ← hφab, h.D_mul c hz (Subgroup.mem_sup_left ha₁) (Subgroup.mem_sup_right hb₁),
      h.D_Y c hz hb₁, mul_one]
  have ht₀Y : t₀ ∈ Subgroup.zpowers y₀ := h.D_mem_Y c hz hφV
  have ht₀1 : t₀ ≠ 1 := by
    intro h1
    rw [ht₀a] at h1
    apply hzx
    have hza : z * a₁ = a₁ * z := by
      calc z * a₁ = z * a₁ * z⁻¹ * a₁⁻¹ * a₁ * z := by group
        _ = a₁ * z := by rw [h1, one_mul]
    have ha₁P₀ : a₁ ∈ P₀ := (Subgroup.zpowers_le.mpr h.x₀_mem) ha₁
    have ha₁r : a₁ ^ r = 1 := by
      obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp ha₁
      rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, ← h.orderOf_x₀,
        pow_orderOf_eq_one, one_zpow]
    have hzz := zpowers_eq_of_cyclic h.P₀_cyc ha₁P₀ h.x₀_mem
      (by rw [orderOf_eq_prime ha₁r ha₁1, h.orderOf_x₀])
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp (hzz ▸ Subgroup.mem_zpowers x₀)
    rw [← hk, (Commute.zpow_right (show Commute z a₁ from hza) k).eq, mul_inv_cancel_right,
      mul_inv_cancel]
  have ht₀o : orderOf t₀ = r :=
    orderOf_eq_prime (IsT.pow_eq_one_of_mem_zpowers h.y₀_pow ht₀Y) ht₀1
  obtain ⟨d', hd'S, hd'P, hd'J, hd'x, ⟨m, hd'y, hm1⟩, hd'o⟩ :=
    h.exists_d' c.hS c.hScard c.hPS c.hJS c.hSP c.hx
  have hd'Y : ∀ u ∈ Subgroup.zpowers y₀, d' * u * d'⁻¹ = u ^ m := by
    intro u hu
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hu
    rw [← conj_zpow, hd'y, ← zpow_natCast, ← zpow_mul, ← zpow_natCast, ← zpow_mul, mul_comm]
  have hd'x' : d'⁻¹ * x₀ * d' = x₀ := by
    calc d'⁻¹ * x₀ * d' = d'⁻¹ * (d' * x₀ * d'⁻¹) * d' := by rw [hd'x]
      _ = x₀ := by group
  have hd'X : ∀ a ∈ Subgroup.zpowers x₀, d' * a * d'⁻¹ = a := by
    intro a ha
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp ha
    rw [← conj_zpow, hd'x]
  have hz'S : d' * z * d'⁻¹ ∈ S := (Subgroup.mem_normalizer_iff.mp hd'S z).mp hz
  have hzNP : Subgroup.zpowers z ≤ Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) :=
    Subgroup.zpowers_le.mpr hzN
  obtain ⟨p, hp, e₁, he₁, hpe⟩ :=
    (mem_sup_iff_of_le_normalizer hzNP).mp (h.caseB_sup c hz hzx hz'S)
  obtain ⟨a, rfl⟩ := (isOfFinOrder_of_finite z).mem_powers_iff_mem_zpowers.mpr he₁
  have hc₀Y : z * x₀ * z⁻¹ * x₀⁻¹ ∈ Subgroup.zpowers y₀ := c.hx.2.2 z hz
  have hc₀o : orderOf (z * x₀ * z⁻¹ * x₀⁻¹) = r :=
    orderOf_eq_prime (IsT.pow_eq_one_of_mem_zpowers h.y₀_pow hc₀Y) hzx
  have hpx : p * x₀ * p⁻¹ * x₀⁻¹ = 1 := by
    rw [Subgroup.mem_centralizer_iff.mp h.x₀_mem_center p hp, mul_inv_cancel_right,
      mul_inv_cancel]
  have hA : (z * x₀ * z⁻¹ * x₀⁻¹) ^ m = (z * x₀ * z⁻¹ * x₀⁻¹) ^ a := by
    have h1 : (d' * z * d'⁻¹) * x₀ * (d' * z * d'⁻¹)⁻¹ * x₀⁻¹ = (z * x₀ * z⁻¹ * x₀⁻¹) ^ m := by
      rw [← hd'Y _ hc₀Y]
      calc (d' * z * d'⁻¹) * x₀ * (d' * z * d'⁻¹)⁻¹ * x₀⁻¹
          = d' * (z * (d'⁻¹ * x₀ * d') * z⁻¹ * (d'⁻¹ * x₀ * d')⁻¹) * d'⁻¹ := by group
        _ = d' * (z * x₀ * z⁻¹ * x₀⁻¹) * d'⁻¹ := by rw [hd'x']
    have h2 : (p * z ^ a) * x₀ * (p * z ^ a)⁻¹ * x₀⁻¹ = (z * x₀ * z⁻¹ * x₀⁻¹) ^ a := by
      rw [IsT.conj_mul hyC c.hx (c.hPS hp) (S.pow_mem hz a), c.hx.conj_pow hyC hz a, hpx, one_mul]
    rw [← h1, ← h2, ← hpe]
  have hd'P₁ : d' * y₁ * d'⁻¹ ∈ P₁ := by
    apply h.mem_P₁_of_inv ((Subgroup.mem_normalizer_iff.mp hd'P y₁).mp hy₁P)
    calc J * (d' * y₁ * d'⁻¹) * J⁻¹ = (J * d') * y₁ * (J * d')⁻¹ := by group
      _ = (d' * J) * y₁ * (d' * J)⁻¹ := by rw [hd'J]
      _ = d' * (J * y₁ * J⁻¹) * d'⁻¹ := by group
      _ = (d' * y₁ * d'⁻¹)⁻¹ := by rw [h.P₁_inv y₁ hy₁]; group
  have hzz := zpowers_eq_of_cyclic h.P₁_cyc hd'P₁ hy₁ (orderOf_conj_mul d' y₁)
  obtain ⟨b, hb⟩ := (isOfFinOrder_of_finite y₁).mem_powers_iff_mem_zpowers.mpr
    (hzz ▸ Subgroup.mem_zpowers (d' * y₁ * d'⁻¹))
  have hb' : y₁ ^ b = d' * y₁ * d'⁻¹ := hb
  have hy₁1 : y₁ ≠ 1 := fun h1 => hy₁z (by rw [h1]; group)
  obtain ⟨n₀, hn₀⟩ : ∃ n : ℕ, y₁ ^ n = y₀ := by
    obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp h.P₁_r) ⟨y₁, hy₁⟩
    rw [Subgroup.orderOf_mk] at hk
    have hk0 : k ≠ 0 := by
      rintro rfl
      rw [pow_zero, orderOf_eq_one_iff] at hk
      exact hy₁1 hk
    have hdvd : r ∣ orderOf y₁ := by rw [hk]; exact dvd_pow_self r hk0
    have ho := orderOf_pow_orderOf_div (orderOf_pos y₁).ne' hdvd
    have hz' := zpowers_eq_of_cyclic h.P₁_cyc (P₁.pow_mem hy₁ _) h.y₀_mem
      (by rw [ho, h.orderOf_y₀])
    obtain ⟨k', hk'⟩ := (isOfFinOrder_of_finite _).mem_powers_iff_mem_zpowers.mpr
      (hz' ▸ Subgroup.mem_zpowers y₀)
    exact ⟨orderOf y₁ / r * k', by rw [pow_mul]; exact hk'⟩
  have hB : y₀ ^ b = y₀ ^ m := by
    rw [← hd'y, ← hn₀, ← conj_pow, ← hb', ← pow_mul, ← pow_mul, mul_comm]
  have hd'V : d' ∈ Subgroup.normalizer ((Vsub x₀ y₀ : Subgroup G) : Set G) := h.normalizer_le hd'P
  have hC1 : d' * (z * y₁ * z⁻¹ * y₁⁻¹) * d'⁻¹ =
      (p * z ^ a) * y₁ ^ b * (p * z ^ a)⁻¹ * (y₁ ^ b)⁻¹ := by
    rw [hpe, hb']
    group
  have hC2 : z * (d' * (z * y₁ * z⁻¹ * y₁⁻¹) * d'⁻¹) * z⁻¹ *
      (d' * (z * y₁ * z⁻¹ * y₁⁻¹) * d'⁻¹)⁻¹ = t₀ := by
    have hb₁' : d' * b₁ * d'⁻¹ ∈ Subgroup.zpowers y₀ := by
      rw [hd'Y b₁ hb₁]
      exact Subgroup.pow_mem _ hb₁ m
    have e : d' * (z * y₁ * z⁻¹ * y₁⁻¹) * d'⁻¹ = a₁ * (d' * b₁ * d'⁻¹) := by
      rw [← hφab, show d' * (a₁ * b₁) * d'⁻¹ = (d' * a₁ * d'⁻¹) * (d' * b₁ * d'⁻¹) by group,
        hd'X a₁ ha₁]
    rw [e, h.D_mul c hz (Subgroup.mem_sup_left ha₁) (Subgroup.mem_sup_right hb₁'),
      h.D_Y c hz hb₁', mul_one, ht₀a]
  have hφb : z * y₁ ^ b * z⁻¹ * (y₁ ^ b)⁻¹ = (z * y₁ * z⁻¹ * y₁⁻¹) ^ b := h.phi_pow hy₁P hφV b
  have hφbV : z * y₁ ^ b * z⁻¹ * (y₁ ^ b)⁻¹ ∈ Vsub x₀ y₀ := by
    rw [hφb]
    exact Subgroup.pow_mem _ hφV b
  obtain ⟨hVa, hDa⟩ := h.phi_zpow c hz hφbV a
  have hDb : z * (z * y₁ ^ b * z⁻¹ * (y₁ ^ b)⁻¹) * z⁻¹ * (z * y₁ ^ b * z⁻¹ * (y₁ ^ b)⁻¹)⁻¹ =
      t₀ ^ b := by
    rw [hφb, h.D_pow c hz hφV b]
  have hpV : p * (z ^ a * y₁ ^ b * (z ^ a)⁻¹ * (y₁ ^ b)⁻¹) * p⁻¹ =
      z ^ a * y₁ ^ b * (z ^ a)⁻¹ * (y₁ ^ b)⁻¹ := by
    rw [Subgroup.mem_centralizer_iff.mp (h.V_le_center hVa) p hp, mul_inv_cancel_right]
  have e3 : (p * z ^ a) * y₁ ^ b * (p * z ^ a)⁻¹ * (y₁ ^ b)⁻¹ =
      (z ^ a * y₁ ^ b * (z ^ a)⁻¹ * (y₁ ^ b)⁻¹) * (p * y₁ ^ b * p⁻¹ * (y₁ ^ b)⁻¹) := by
    rw [← hpV]
    group
  have hw₂V : p * y₁ ^ b * p⁻¹ * (y₁ ^ b)⁻¹ ∈ Vsub x₀ y₀ := by
    have h1 : (p * z ^ a) * y₁ ^ b * (p * z ^ a)⁻¹ * (y₁ ^ b)⁻¹ ∈ Vsub x₀ y₀ := by
      rw [← hC1]
      exact (Subgroup.mem_normalizer_iff.mp hd'V _).mp hφV
    have e4 : p * y₁ ^ b * p⁻¹ * (y₁ ^ b)⁻¹ = (z ^ a * y₁ ^ b * (z ^ a)⁻¹ * (y₁ ^ b)⁻¹)⁻¹ *
        ((p * z ^ a) * y₁ ^ b * (p * z ^ a)⁻¹ * (y₁ ^ b)⁻¹) := by
      rw [e3]
      group
    rw [e4]
    exact (Vsub x₀ y₀).mul_mem ((Vsub x₀ y₀).inv_mem hVa) h1
  have hw₂P : p * y₁ ^ b * p⁻¹ * (y₁ ^ b)⁻¹ ∈ P₁ :=
    P₁.mul_mem ((Subgroup.mem_normalizer_iff.mp ((sup_le h.P₀_le_N Subgroup.le_normalizer) hp)
      _).mp (P₁.pow_mem hy₁ b)) (P₁.inv_mem (P₁.pow_mem hy₁ b))
  have hw₂Y := h.mem_Y_of_pow hw₂P (h.V_pow hw₂V)
  have hD : t₀ = t₀ ^ (b * a) := by
    calc t₀ = z * ((p * z ^ a) * y₁ ^ b * (p * z ^ a)⁻¹ * (y₁ ^ b)⁻¹) * z⁻¹ *
          ((p * z ^ a) * y₁ ^ b * (p * z ^ a)⁻¹ * (y₁ ^ b)⁻¹)⁻¹ := by rw [← hC1, hC2]
      _ = (z * (z ^ a * y₁ ^ b * (z ^ a)⁻¹ * (y₁ ^ b)⁻¹) * z⁻¹ *
            (z ^ a * y₁ ^ b * (z ^ a)⁻¹ * (y₁ ^ b)⁻¹)⁻¹) *
          (z * (p * y₁ ^ b * p⁻¹ * (y₁ ^ b)⁻¹) * z⁻¹ * (p * y₁ ^ b * p⁻¹ * (y₁ ^ b)⁻¹)⁻¹) := by
          rw [e3, h.D_mul c hz hVa hw₂V]
      _ = (t₀ ^ b) ^ a := by rw [h.D_Y c hz hw₂Y, mul_one, hDa, hDb]
      _ = t₀ ^ (b * a) := by rw [← pow_mul]
  have hab : ((b * a : ℕ) : ZMod r) = 1 := by
    have h1 : t₀ ^ (b * a) = t₀ ^ 1 := by rw [← hD, pow_one]
    rw [pow_eq_pow_iff_modEq, ht₀o] at h1
    have := (ZMod.natCast_eq_natCast_iff _ _ _).mpr h1
    rw [this, Nat.cast_one]
  have hma : (m : ZMod r) = a := by
    rw [pow_eq_pow_iff_modEq, hc₀o] at hA
    exact (ZMod.natCast_eq_natCast_iff _ _ _).mpr hA
  have hmb : (m : ZMod r) = b := by
    rw [pow_eq_pow_iff_modEq, h.orderOf_y₀] at hB
    exact ((ZMod.natCast_eq_natCast_iff _ _ _).mpr hB).symm
  have hm2 : (m : ZMod r) ^ 2 = 1 := by
    rw [pow_two]
    calc (m : ZMod r) * m = (b : ZMod r) * a := by rw [← hmb, ← hma]
      _ = 1 := by rw [← Nat.cast_mul]; exact hab
  have hmo : (m : ZMod r) ^ orderOf d' = 1 := by
    have h1 := conj_pow_eq_pow_pow hd'y (orderOf d')
    rw [pow_orderOf_eq_one, one_mul, inv_one, mul_one] at h1
    have h2 : y₀ ^ (m ^ orderOf d') = y₀ ^ 1 := by rw [← h1, pow_one]
    rw [pow_eq_pow_iff_modEq, h.orderOf_y₀] at h2
    have := (ZMod.natCast_eq_natCast_iff _ _ _).mpr h2
    push_cast at this
    exact this
  apply hm1
  have hcop : Nat.Coprime 2 (orderOf d') := Nat.coprime_two_left.mpr hd'o
  have := (pow_gcd_eq_one (a := (m : ZMod r))).mpr ⟨hm2, hmo⟩
  rwa [hcop.gcd_eq_one, pow_one] at this

end Zeta

theorem false_of_caseB {S : Subgroup G} (c : CaseB r J x₀ y₀ P₀ P₁ S) : False := by
  obtain ⟨z, hz, hzJ, hzx⟩ := h.caseB_exists_z c
  by_cases hzP₁ : ∀ y ∈ P₁, z * y = y * z
  · exact h.false_of_caseB_eps c hz hzJ hzx hzP₁
  · exact h.false_of_caseB_zeta c hz hzJ hzx hzP₁

theorem elim : False := by
  obtain ⟨S, hPS, hS, hScard, hJS⟩ := h.exists_sylow
  by_cases hSP : S ≤ P₀ ⊔ P₁
  · have hPeq : P₀ ⊔ P₁ = S := le_antisymm hPS hSP
    exact h.false_of_card_P (by rw [hPeq]; exact hScard)
  · obtain ⟨w, hw, hwY, hwJ | hwJ⟩ := h.exists_w hS hPS hJS hSP
    · exact h.false_of_caseC ⟨hS, hPS, hJS, hSP, hw, hwY, hwJ⟩ hScard
    · exact h.false_of_caseB ⟨hS, hScard, hPS, hJS, hSP, h.isT_x₀ hS hPS hJS hSP hw hwY hwJ⟩

end Hyp62

end CFSG.Walter.W67.Sec6
