/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section6/Core62L.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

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
public import CFSG.LocalAnalysis.RankTwoShapes.AlperinFusion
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.X.ConjugationFamily
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.lemma_7_7
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Suzuki.VI.proposition_2_9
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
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
public import CFSG.Walter.Cited.HuppertPlane
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Section6.Core62A
public import CFSG.Walter.W67.Section6.Core62B
public import CFSG.Walter.W67.Section6.Core62E
public import CFSG.Walter.W67.Section6.Core62F
public import CFSG.Walter.W67.Section6.Core62H
public import CFSG.Walter.W67.Section6.Core62I
public import CFSG.Walter.W67.Section6.Core62K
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

theorem le_sup_of_isT {r : ℕ} [Fact r.Prime] {S : Subgroup G} {y₀ t z : G}
    (ht : IsT S y₀ r t) (hyC : y₀ ∈ Subgroup.centralizer (S : Set G)) (hyo : orderOf y₀ = r)
    (hz : z ∈ S) (hcz : z * t * z⁻¹ * t⁻¹ ≠ 1) :
    S ≤ (S ⊓ Subgroup.centralizer ({t} : Set G)) ⊔ Subgroup.zpowers z := by
  have hyr : y₀ ^ r = 1 := by rw [← hyo, pow_orderOf_eq_one]
  set c₀ := z * t * z⁻¹ * t⁻¹ with hc₀
  have hc₀Y : c₀ ∈ Subgroup.zpowers y₀ := ht.2.2 z hz
  have hc₀o : orderOf c₀ = r := orderOf_eq_prime (IsT.pow_eq_one_of_mem_zpowers hyr hc₀Y) hcz
  have hzz := eq_of_le_cyclic (Subgroup.isCyclic_zpowers y₀) (Subgroup.zpowers_le.mpr hc₀Y)
    le_rfl (by rw [Nat.card_zpowers, Nat.card_zpowers, hc₀o, hyo])
  intro s hs
  have hcs : s * t * s⁻¹ * t⁻¹ ∈ Subgroup.zpowers c₀ := hzz ▸ ht.2.2 s hs
  obtain ⟨j, hj⟩ := (isOfFinOrder_of_finite c₀).mem_powers_iff_mem_zpowers.mpr hcs
  have h1 : z ^ j * t * (z ^ j)⁻¹ * t⁻¹ = s * t * s⁻¹ * t⁻¹ := by
    rw [ht.conj_pow hyC hz j]
    exact hj
  have hzjS : (z ^ j)⁻¹ ∈ S := S.inv_mem (S.pow_mem hz j)
  have h2 := IsT.conj_mul hyC ht (S.pow_mem hz j) hzjS
  have h2' : (z ^ j * t * (z ^ j)⁻¹ * t⁻¹) * ((z ^ j)⁻¹ * t * ((z ^ j)⁻¹)⁻¹ * t⁻¹) = 1 := by
    rw [← h2]
    group
  have hc2 := eq_inv_of_mul_eq_one_right h2'
  have h3 := IsT.conj_mul hyC ht hzjS hs
  rw [hc2, h1, inv_mul_cancel] at h3
  have hu : (z ^ j)⁻¹ * s ∈ S ⊓ Subgroup.centralizer ({t} : Set G) := by
    refine Subgroup.mem_inf.mpr ⟨S.mul_mem hzjS hs, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_⟩
    calc (z ^ j)⁻¹ * s * t
        = ((z ^ j)⁻¹ * s) * t * ((z ^ j)⁻¹ * s)⁻¹ * t⁻¹ * t * ((z ^ j)⁻¹ * s) := by group
      _ = t * ((z ^ j)⁻¹ * s) := by rw [h3, one_mul]
  have e : s = z ^ j * ((z ^ j)⁻¹ * s) := by group
  rw [e]
  exact Subgroup.mul_mem _ (Subgroup.mem_sup_right (Subgroup.pow_mem _ (Subgroup.mem_zpowers z) j))
    (Subgroup.mem_sup_left hu)

structure CaseB (r : ℕ) (J x₀ y₀ : G) (P₀ P₁ S : Subgroup G) : Prop where
  hS : IsPGroup r S
  hScard : Nat.card S = r ^ (Nat.card G).factorization r
  hPS : P₀ ⊔ P₁ ≤ S
  hJS : J ∈ Subgroup.normalizer (S : Set G)
  hSP : ¬ S ≤ P₀ ⊔ P₁
  hx : IsT S y₀ r x₀

namespace Hyp62

variable {r : ℕ} [Fact r.Prime] {J d x₀ y₀ : G} {P₀ P₁ M M₁ H₃ : Subgroup G}
  (h : Hyp62 r J d x₀ y₀ P₀ P₁ M M₁ H₃)
include h

omit [Finite G] in
theorem mem_zpowers_sq {Q : Subgroup G} (hQ : IsPGroup r Q) {z : G} (hz : z ∈ Q) :
    z ∈ Subgroup.zpowers (z ^ 2) := by
  obtain ⟨m, hm⟩ := h.odd_orderOf hQ hz
  have e : z = (z ^ 2) ^ (m + 1) := by
    rw [← pow_mul, show 2 * (m + 1) = orderOf z + 1 by omega, pow_succ, pow_orderOf_eq_one,
      one_mul]
  have : (z ^ 2) ^ (m + 1) ∈ Subgroup.zpowers (z ^ 2) :=
    Subgroup.pow_mem _ (Subgroup.mem_zpowers _) _
  rwa [← e] at this

section CaseB

variable {S : Subgroup G} (c : CaseB r J x₀ y₀ P₀ P₁ S)
include c

theorem caseB_yC : y₀ ∈ Subgroup.centralizer (S : Set G) :=
  h.y₀_mem_centralizer c.hS c.hPS c.hJS c.hSP

theorem caseB_mem_P {s : G} (hs : s ∈ S) (hc : s * x₀ * s⁻¹ * x₀⁻¹ = 1) : s ∈ P₀ ⊔ P₁ := by
  rw [← h.inf_centralizer_eq c.hS c.hPS]
  refine Subgroup.mem_inf.mpr ⟨hs, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_⟩
  calc s * x₀ = s * x₀ * s⁻¹ * x₀⁻¹ * x₀ * s := by group
    _ = x₀ * s := by rw [hc, one_mul]

theorem caseB_exists_z : ∃ z ∈ S, J * z * J⁻¹ = z⁻¹ ∧ z * x₀ * z⁻¹ * x₀⁻¹ ≠ 1 := by
  have hyC := h.caseB_yC c
  obtain ⟨s, hs, hsP⟩ := Set.not_subset.mp c.hSP
  have hJinv := h.J_inv
  refine ⟨s⁻¹ * (J * s * J⁻¹), S.mul_mem (S.inv_mem hs)
    ((Subgroup.mem_normalizer_iff.mp c.hJS s).mp hs), ?_, ?_⟩
  · rw [hJinv]
    calc J * (s⁻¹ * (J * s * J)) * J = J * s⁻¹ * J * s * (J * J) := by group
      _ = J * s⁻¹ * J * s := by rw [h.J_mul_J, mul_one]
      _ = (s⁻¹ * (J * s * J))⁻¹ := by
          rw [show (s⁻¹ * (J * s * J))⁻¹ = J⁻¹ * s⁻¹ * J⁻¹ * s by group, hJinv]
  · intro hc
    apply hsP
    have hJs : J * s * J⁻¹ ∈ S := (Subgroup.mem_normalizer_iff.mp c.hJS s).mp hs
    have h1 := IsT.conj_mul hyC c.hx (S.inv_mem hs) hJs
    rw [hc] at h1
    have hJx : J * x₀ * J⁻¹ = x₀ := by
      rw [← CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (h.P₀_le h.x₀_mem), mul_inv_cancel_right]
    have h2 : (J * s * J⁻¹) * x₀ * (J * s * J⁻¹)⁻¹ * x₀⁻¹ = (s * x₀ * s⁻¹ * x₀⁻¹)⁻¹ := by
      have e : (J * s * J⁻¹) * x₀ * (J * s * J⁻¹)⁻¹ * x₀⁻¹ =
          J * (s * (J⁻¹ * x₀ * J) * s⁻¹ * (J⁻¹ * x₀⁻¹ * J)) * J⁻¹ := by group
      have hJx' : J⁻¹ * x₀ * J = x₀ := by rw [hJinv]; rw [hJinv] at hJx; exact hJx
      have hJx'' : J⁻¹ * x₀⁻¹ * J = x₀⁻¹ := by
        rw [show J⁻¹ * x₀⁻¹ * J = (J⁻¹ * x₀ * J)⁻¹ by group, hJx']
      rw [e, hJx', hJx'']
      obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp (c.hx.2.2 s hs)
      rw [← hk, ← conj_zpow, h.J_y₀, inv_zpow]
    have h3 : s⁻¹ * x₀ * s⁻¹⁻¹ * x₀⁻¹ = (s * x₀ * s⁻¹ * x₀⁻¹)⁻¹ := by
      have h4 := IsT.conj_mul hyC c.hx hs (S.inv_mem hs)
      rw [mul_inv_cancel] at h4
      have h5 : (s * x₀ * s⁻¹ * x₀⁻¹) * (s⁻¹ * x₀ * s⁻¹⁻¹ * x₀⁻¹) = 1 := by
        rw [← h4]; group
      exact eq_inv_of_mul_eq_one_right h5
    rw [h2, h3] at h1
    have hcs := c.hx.2.2 s hs
    have h6 : (s * x₀ * s⁻¹ * x₀⁻¹) * (s * x₀ * s⁻¹ * x₀⁻¹) = 1 := by
      have := congrArg (·⁻¹) h1
      simp only [mul_inv_rev, inv_inv, inv_one] at this
      exact this.symm
    have h7 := h.eq_one_of_sq (Q := Subgroup.zpowers y₀)
      (h.P₁_r.to_le (Subgroup.zpowers_le.mpr h.y₀_mem)) hcs h6
    exact h.caseB_mem_P c hs h7

omit [Finite G] in
theorem caseB_comm_of_mem {z : G} (hz : z ∈ S) (hzJ : J * z * J⁻¹ = z⁻¹) {y : G} (hy : y ∈ P₁)
    (hzy : z * y * z⁻¹ ∈ P₁) : z * y = y * z := by
  have h1 : J * (z * y * z⁻¹) * J⁻¹ = (z * y * z⁻¹)⁻¹ := h.P₁_inv _ hzy
  have h2 : J * (z * y * z⁻¹) * J⁻¹ = z⁻¹ * y⁻¹ * z := by
    calc J * (z * y * z⁻¹) * J⁻¹ = (J * z * J⁻¹) * (J * y * J⁻¹) * (J * z * J⁻¹)⁻¹ := by group
      _ = z⁻¹ * y⁻¹ * z := by rw [hzJ, h.P₁_inv y hy, inv_inv]
  rw [h2] at h1
  have h3 : (z * z) * y⁻¹ = y⁻¹ * (z * z) := by
    calc (z * z) * y⁻¹ = z * (z * y * z⁻¹)⁻¹ * z := by group
      _ = z * (z⁻¹ * y⁻¹ * z) * z := by rw [← h1]
      _ = y⁻¹ * (z * z) := by group
  have h4 : Commute (z ^ 2) y := by
    rw [pow_two]
    exact Commute.inv_right_iff.mp h3
  obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp (h.mem_zpowers_sq c.hS hz)
  rw [← hk]
  exact (h4.zpow_left k).eq

theorem caseB_sup {z : G} (hz : z ∈ S) (hzx : z * x₀ * z⁻¹ * x₀⁻¹ ≠ 1) :
    S ≤ (P₀ ⊔ P₁) ⊔ Subgroup.zpowers z := by
  have := le_sup_of_isT c.hx (h.caseB_yC c) h.orderOf_y₀ hz hzx
  rwa [h.inf_centralizer_eq c.hS c.hPS] at this

theorem caseB_zr {z : G} (hz : z ∈ S) (hzJ : J * z * J⁻¹ = z⁻¹) : z ^ r ∈ P₁ := by
  have hyC := h.caseB_yC c
  have h1 := c.hx.conj_pow hyC hz r
  rw [IsT.pow_eq_one_of_mem_zpowers h.y₀_pow (c.hx.2.2 z hz)] at h1
  have hP := h.caseB_mem_P c (S.pow_mem hz r) h1
  refine h.mem_P₁_of_inv hP ?_
  rw [← conj_pow, hzJ, inv_pow]

end CaseB

theorem false_of_caseC {S : Subgroup G} {w : G} (c : CaseC r J y₀ P₀ P₁ S w)
    (hScard : Nat.card S = r ^ (Nat.card G).factorization r) : False := by
  by_cases hlt : r * Nat.card P₁ < Nat.card ↥(S ⊓ Subgroup.centralizer ({w} : Set G))
  · exact h.false_of_caseC_large c hScard hlt
  · exact h.false_of_caseC_small c (not_lt.mp hlt) hScard

section CaseBEps

variable {S : Subgroup G} (c : CaseB r J x₀ y₀ P₀ P₁ S) {z : G} (hz : z ∈ S)
  (hzJ : J * z * J⁻¹ = z⁻¹) (hzx : z * x₀ * z⁻¹ * x₀⁻¹ ≠ 1)
  (hzP₁ : ∀ y ∈ P₁, z * y = y * z)
include c hz hzJ hzx hzP₁

omit hzx in
theorem caseB_eps_conj {a : G} (ha : a ∈ P₀) : z * a * z⁻¹ * a⁻¹ ∈ P₁ := by
  have hSN := h.le_normalizer_of_isT c.hS c.hPS c.hx
  have hsq : ∀ a ∈ P₀, (z * z) * a * (z * z)⁻¹ * a⁻¹ ∈ P₁ := by
    intro a ha
    have hu : z * a * z⁻¹ ∈ P₀ ⊔ P₁ :=
      (Subgroup.mem_normalizer_iff.mp (hSN hz) a).mp (Subgroup.mem_sup_left ha)
    obtain ⟨b, hb, a', ha', hba⟩ := h.mem_P.mp hu
    have hJa : ∀ x ∈ P₀, J * x * J⁻¹ = x := fun x hx => by
      rw [← CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (h.P₀_le hx), mul_inv_cancel_right]
    have h1 : z⁻¹ * a * z = b⁻¹ * a' := by
      have e1 : J * (z * a * z⁻¹) * J⁻¹ = z⁻¹ * a * z := by
        calc J * (z * a * z⁻¹) * J⁻¹ = (J * z * J⁻¹) * (J * a * J⁻¹) * (J * z * J⁻¹)⁻¹ := by
              group
          _ = z⁻¹ * a * z := by rw [hzJ, hJa a ha, inv_inv]
      have e2 : J * (b * a') * J⁻¹ = b⁻¹ * a' := by
        calc J * (b * a') * J⁻¹ = (J * b * J⁻¹) * (J * a' * J⁻¹) := by group
          _ = b⁻¹ * a' := by rw [h.P₁_inv b hb, hJa a' ha']
      rw [← e1, ← hba, e2]
    have h2 : z * a' * z⁻¹ = b * a := by
      have e : a' = b * (z⁻¹ * a * z) := by rw [h1]; group
      rw [e]
      calc z * (b * (z⁻¹ * a * z)) * z⁻¹ = (z * b) * z⁻¹ * a := by group
        _ = (b * z) * z⁻¹ * a := by rw [hzP₁ b hb]
        _ = b * a := by group
    have h3 : (z * z) * a * (z * z)⁻¹ = b * b * a := by
      calc (z * z) * a * (z * z)⁻¹ = z * (z * a * z⁻¹) * z⁻¹ := by group
        _ = z * (b * a') * z⁻¹ := by rw [← hba]
        _ = (z * b) * z⁻¹ * (z * a' * z⁻¹) := by group
        _ = (b * z) * z⁻¹ * (b * a) := by rw [hzP₁ b hb, h2]
        _ = b * b * a := by group
    rw [h3, mul_inv_cancel_right]
    exact P₁.mul_mem hb hb
  obtain ⟨y, hy⟩ : ∃ y : G, z * z = y := ⟨_, rfl⟩
  rw [hy] at hsq
  have hyP₁ : ∀ b ∈ P₁, y * b = b * y := fun b hb => by
    rw [← hy]
    calc z * z * b = z * (z * b) := by group
      _ = z * (b * z) := by rw [hzP₁ b hb]
      _ = (z * b) * z := by group
      _ = (b * z) * z := by rw [hzP₁ b hb]
      _ = b * (z * z) := by group
  have hpow : ∀ n : ℕ, ∀ a ∈ P₀, y ^ n * a * (y ^ n)⁻¹ * a⁻¹ ∈ P₁ := by
    intro n
    induction n with
    | zero =>
      intro a _
      rw [pow_zero, one_mul, inv_one, mul_one, mul_inv_cancel]
      exact P₁.one_mem
    | succ n ih =>
      intro a ha
      have hc := ih a ha
      have e : y ^ (n + 1) * a * (y ^ (n + 1))⁻¹ * a⁻¹ =
          (y * (y ^ n * a * (y ^ n)⁻¹ * a⁻¹) * y⁻¹) * (y * a * y⁻¹ * a⁻¹) := by
        rw [pow_succ']
        group
      have e2 : y * (y ^ n * a * (y ^ n)⁻¹ * a⁻¹) * y⁻¹ = y ^ n * a * (y ^ n)⁻¹ * a⁻¹ := by
        rw [hyP₁ _ hc, mul_inv_cancel_right]
      rw [e, e2]
      exact P₁.mul_mem hc (hsq a ha)
  obtain ⟨n, hn⟩ := (isOfFinOrder_of_finite y).mem_powers_iff_mem_zpowers.mpr
    (by rw [← hy, ← pow_two]; exact h.mem_zpowers_sq c.hS hz)
  have hn' : y ^ n = z := hn
  have := hpow n a ha
  rwa [hn'] at this

theorem false_of_caseB_eps : False := by
  have hSN := h.le_normalizer_of_isT c.hS c.hPS c.hx
  have hzN : Subgroup.zpowers z ≤ Subgroup.normalizer (P₁ : Set G) := by
    rw [Subgroup.zpowers_le]
    apply Subgroup.centralizer_le_normalizer
    rw [Subgroup.mem_centralizer_iff]
    intro b hb
    exact (hzP₁ b hb).symm
  set R := P₁ ⊔ Subgroup.zpowers z with hR
  have hmemR : ∀ {x : G}, x ∈ R → ∃ b ∈ P₁, ∃ k : ℤ, b * z ^ k = x := fun {x} hx => by
    obtain ⟨b, hb, e, he, rfl⟩ := (mem_sup_iff_of_le_normalizer hzN).mp hx
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp he
    exact ⟨b, hb, k, rfl⟩
  have hzb : ∀ b ∈ P₁, ∀ k : ℤ, z ^ k * b = b * z ^ k := fun b hb k =>
    (Commute.zpow_left (show Commute z b from hzP₁ b hb) k).eq
  have hRab : ∀ x ∈ R, ∀ y ∈ R, x * y = y * x := by
    intro x hx y hy
    obtain ⟨b, hb, k, rfl⟩ := hmemR hx
    obtain ⟨b', hb', k', rfl⟩ := hmemR hy
    have hbb := h.P₁_comm b hb b' hb'
    calc b * z ^ k * (b' * z ^ k') = b * (z ^ k * b') * z ^ k' := by group
      _ = b * (b' * z ^ k) * z ^ k' := by rw [hzb b' hb' k]
      _ = b' * b * (z ^ k * z ^ k') := by rw [← mul_assoc, hbb]; group
      _ = b' * b * (z ^ k' * z ^ k) := by rw [← zpow_add, ← zpow_add, add_comm]
      _ = b' * (b * z ^ k') * z ^ k := by group
      _ = b' * (z ^ k' * b) * z ^ k := by rw [hzb b hb k']
      _ = b' * z ^ k' * (b * z ^ k) := by group
  have hRJ : ∀ x ∈ R, J * x * J⁻¹ = x⁻¹ := by
    intro x hx
    obtain ⟨b, hb, k, rfl⟩ := hmemR hx
    calc J * (b * z ^ k) * J⁻¹ = (J * b * J⁻¹) * (J * z * J⁻¹) ^ k := by rw [conj_zpow]; group
      _ = b⁻¹ * (z ^ k)⁻¹ := by rw [h.P₁_inv b hb, hzJ, inv_zpow]
      _ = (b * z ^ k)⁻¹ := by
          rw [mul_inv_rev]
          have := congrArg (·⁻¹) (hzb b hb k)
          simp only [mul_inv_rev] at this
          exact this
  have hRS : R ≤ S := sup_le (le_sup_right.trans c.hPS) (Subgroup.zpowers_le.mpr hz)
  have hP₀R : P₀ ≤ Subgroup.normalizer (R : Set G) := by
    intro a ha
    apply JT.mem_normalizer_of_conj_mem
    intro x hx
    obtain ⟨b, hb, k, rfl⟩ := hmemR hx
    have hq := h.caseB_eps_conj c hz hzJ hzP₁ ha
    have hq' : a * z * a⁻¹ * z⁻¹ ∈ P₁ := by
      have := P₁.inv_mem hq
      have e : (z * a * z⁻¹ * a⁻¹)⁻¹ = a * z * a⁻¹ * z⁻¹ := by group
      rw [e] at this
      exact this
    have hazR : a * z * a⁻¹ ∈ R := by
      have e : a * z * a⁻¹ = (a * z * a⁻¹ * z⁻¹) * z := by group
      rw [e]
      exact R.mul_mem (Subgroup.mem_sup_left hq') (Subgroup.mem_sup_right (Subgroup.mem_zpowers z))
    have habR : a * b * a⁻¹ ∈ R :=
      Subgroup.mem_sup_left ((Subgroup.mem_normalizer_iff.mp (h.P₀_le_N ha) b).mp hb)
    have e : a * (b * z ^ k) * a⁻¹ = (a * b * a⁻¹) * (a * z * a⁻¹) ^ k := by
      rw [conj_zpow]; group
    rw [e]
    exact R.mul_mem habR (R.zpow_mem hazR k)
  have hSR : S ≤ Subgroup.normalizer (R : Set G) := by
    refine (h.caseB_sup c hz hzx).trans (sup_le (sup_le hP₀R ?_) ?_)
    · exact (le_sup_left : P₁ ≤ R).trans Subgroup.le_normalizer
    · exact (le_sup_right : Subgroup.zpowers z ≤ R).trans Subgroup.le_normalizer
  have hx₀S : x₀ ∈ S := c.hPS h.x₀_mem_P
  have hnc : ¬ ∀ a ∈ S, ∀ b ∈ S, a * b = b * a := fun hab => hzx (by
    rw [hab z hz x₀ hx₀S]; group)
  by_cases hRc : IsCyclic R
  ·
    obtain ⟨⟨g₀, hg₀⟩, hg⟩ := h.P₀_cyc.exists_generator
    have hP₀g : P₀ ≤ Subgroup.zpowers g₀ := by
      intro a ha
      obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp (hg ⟨a, ha⟩)
      have : g₀ ^ k = a := congrArg Subtype.val hk
      rw [← this]
      exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers g₀) k
    exact false_of_metacyclic h.perfect h.r_ne_two c.hScard hRS hSR hRc
      (c.hPS (Subgroup.mem_sup_left hg₀)) ((h.caseB_sup c hz hzx).trans
        (sup_le (sup_le (hP₀g.trans le_sup_right) (le_sup_left.trans le_sup_left))
          (le_sup_right.trans le_sup_left))) hnc
  ·
    obtain ⟨⟨g₁, hg₁⟩, hg₁gen⟩ := h.P₁_cyc.exists_generator
    have hP₁g : P₁ ≤ Subgroup.zpowers g₁ := by
      intro a ha
      obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp (hg₁gen ⟨a, ha⟩)
      have : g₁ ^ k = a := congrArg Subtype.val hk
      rw [← this]
      exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers g₁) k
    have hzr := h.caseB_zr c hz hzJ
    obtain ⟨i, hi⟩ := (isOfFinOrder_of_finite g₁).mem_powers_iff_mem_zpowers.mpr (hP₁g hzr)
    have hi' : g₁ ^ i = z ^ r := hi
    by_cases hri : r ∣ i
    · obtain ⟨i', rfl⟩ := hri
      have hg₁i' : g₁ ^ i' ∈ P₁ := P₁.pow_mem hg₁ i'
      have hwR : z * (g₁ ^ i')⁻¹ ∈ R :=
        R.mul_mem (Subgroup.mem_sup_right (Subgroup.mem_zpowers z))
          (Subgroup.mem_sup_left (P₁.inv_mem hg₁i'))
      have hzg : Commute z (g₁ ^ i')⁻¹ := hzP₁ _ (P₁.inv_mem hg₁i')
      have hwr : (z * (g₁ ^ i')⁻¹) ^ r = 1 := by
        rw [hzg.mul_pow, ← hi', inv_pow, ← pow_mul, mul_comm i' r, mul_inv_cancel]
      have hwY : z * (g₁ ^ i')⁻¹ ∉ Subgroup.zpowers y₀ := by
        intro hw
        apply hzx
        have hzP : z ∈ P₁ := by
          have e : z = (z * (g₁ ^ i')⁻¹) * g₁ ^ i' := by group
          rw [e]
          exact P₁.mul_mem ((Subgroup.zpowers_le.mpr h.y₀_mem) hw) hg₁i'
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (h.M_le (h.P₁_le_M hzP)),
          mul_inv_cancel_right, mul_inv_cancel]
      have hwT : IsT S y₀ r (z * (g₁ ^ i')⁻¹) := by
        refine ⟨hRS hwR, hwr, fun s hs => ?_⟩
        set w := z * (g₁ ^ i')⁻¹ with hw
        have hzNP : Subgroup.zpowers z ≤ Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) :=
          Subgroup.zpowers_le.mpr (hSN hz)
        obtain ⟨p, hp, e, he, rfl⟩ :=
          (mem_sup_iff_of_le_normalizer hzNP).mp (h.caseB_sup c hz hzx hs)
        obtain ⟨b, hb, a, ha, rfl⟩ := h.mem_P.mp hp
        have heR : e ∈ R := (le_sup_right : Subgroup.zpowers z ≤ R) he
        have hbR : b ∈ R := Subgroup.mem_sup_left hb
        have hawR : a * w * a⁻¹ ∈ R := (Subgroup.mem_normalizer_iff.mp (hP₀R ha) w).mp hwR
        have e1 : b * a * e * w * (b * a * e)⁻¹ * w⁻¹ = a * w * a⁻¹ * w⁻¹ := by
          calc b * a * e * w * (b * a * e)⁻¹ * w⁻¹ = b * a * (e * w * e⁻¹) * a⁻¹ * b⁻¹ * w⁻¹ := by
                group
            _ = b * (a * w * a⁻¹) * b⁻¹ * w⁻¹ := by
                rw [hRab e heR w hwR, mul_inv_cancel_right]; group
            _ = a * w * a⁻¹ * w⁻¹ := by
                rw [hRab b hbR _ hawR, mul_inv_cancel_right]
        rw [e1]
        have hq : a * z * a⁻¹ * z⁻¹ ∈ P₁ := by
          have := P₁.inv_mem (h.caseB_eps_conj c hz hzJ hzP₁ ha)
          have e2 : (z * a * z⁻¹ * a⁻¹)⁻¹ = a * z * a⁻¹ * z⁻¹ := by group
          rwa [e2] at this
        have hb'' : a * (g₁ ^ i')⁻¹ * a⁻¹ ∈ P₁ :=
          (Subgroup.mem_normalizer_iff.mp (h.P₀_le_N ha) _).mp (P₁.inv_mem hg₁i')
        have htP : a * w * a⁻¹ * w⁻¹ ∈ P₁ := by
          have e3 : a * w * a⁻¹ * w⁻¹ = (a * z * a⁻¹ * z⁻¹) *
              (z * ((a * (g₁ ^ i')⁻¹ * a⁻¹) * g₁ ^ i') * z⁻¹) := by rw [hw]; group
          rw [e3]
          refine P₁.mul_mem hq ?_
          have hy : (a * (g₁ ^ i')⁻¹ * a⁻¹) * g₁ ^ i' ∈ P₁ := P₁.mul_mem hb'' hg₁i'
          rw [hzP₁ _ hy, mul_inv_cancel_right]
          exact hy
        have htr : (a * w * a⁻¹ * w⁻¹) ^ r = 1 := by
          have hcomm : Commute (a * w * a⁻¹) w⁻¹ := hRab _ hawR _ (R.inv_mem hwR)
          rw [hcomm.mul_pow, conj_pow, hwr, inv_pow, hwr]
          group
        exact h.mem_Y_of_pow htP htr
      exact h.false_of_caseC ⟨c.hS, c.hPS, c.hJS, c.hSP, hwT, hwY, hRJ _ hwR⟩ c.hScard
    ·
      apply hRc
      obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp h.P₁_r) ⟨g₁, hg₁⟩
      rw [Subgroup.orderOf_mk] at hk
      have hcop : Nat.Coprime i (orderOf g₁) := by
        rw [hk]
        exact Nat.Coprime.pow_right k
          (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd Fact.out).mpr hri))
      obtain ⟨m, hm⟩ := exists_pow_eq_self_of_coprime hcop
      have hP₁z : P₁ ≤ Subgroup.zpowers z := by
        refine hP₁g.trans (Subgroup.zpowers_le.mpr ?_)
        rw [← hm, hi', ← pow_mul]
        exact Subgroup.pow_mem _ (Subgroup.mem_zpowers z) _
      have hReq : R = Subgroup.zpowers z := le_antisymm (sup_le hP₁z le_rfl) le_sup_right
      rw [hReq]
      exact Subgroup.isCyclic_zpowers z

end CaseBEps

end Hyp62

end CFSG.Walter.W67.Sec6
