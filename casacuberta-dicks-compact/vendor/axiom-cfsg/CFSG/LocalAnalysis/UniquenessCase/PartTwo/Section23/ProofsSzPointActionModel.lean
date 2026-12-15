/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/UniquenessCase/PartTwo/Section23/ProofsSzPointActionModel.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.QiuzhenLegacy.BenderSuzuki.BenderSuzukiBorel
public import CFSG.Assembly.Defs
public import CFSG.Assembly.OrderReductions.InvolutionGraph
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.CoprimeActionSupport.NormalSubgroupSylowJoin
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.GroupTheory.SuzukiPointTorus.Basic
public import CFSG.Holt.Fixed
public import CFSG.LocalAnalysis.ComponentClassification.AschbacherToolkitBenderAutOmega
public import CFSG.LocalAnalysis.ComponentClassification.AschbacherToolkitBenderAutSuzukiModel
public import CFSG.LocalAnalysis.ComponentClassification.AschbacherToolkitBenderBasic
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorSuzukiCommutant
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorSuzukiInvolutions
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorSuzukiOvoid
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverCentralizer
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverInvariants
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverRootData
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverTorus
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
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_6_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.V.theorem_8_14
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.XI.lemma_3_1
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.XI.theorem_3_3
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.lemma_7_7
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Suzuki.VI.proposition_2_9
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.MatrixGroups.Suzuki
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.PStability
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma114Models
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section7Final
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Frattini.Core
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.TBS.TBS
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Wielandt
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
public import Mathlib
public import Mathlib.Algebra.Algebra.Subalgebra.Lattice
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.Algebra.ZMod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.MinimalAxioms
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
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.ForwardDiff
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
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.Equiv.Basic
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.MvPolynomial.Funext
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Module.AEval
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.MinimalAxioms
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Field.Instances
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Finsupp.Pointwise
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.PrimePow
public import Mathlib.Data.Nat.MaxPowDiv
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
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
public import Mathlib.FieldTheory.AlgebraicClosure
public import Mathlib.FieldTheory.ChevalleyWarning
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Normal.Basic
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.PrimitiveElement
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Basic
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixedPoints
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
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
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
public import Mathlib.LinearAlgebra.BilinearForm.TensorProduct
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Finite
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.MvPolynomial
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
public import Mathlib.LinearAlgebra.Quotient.Card
public import Mathlib.LinearAlgebra.Semisimple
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
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Fermat
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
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
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Equiv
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
public import Mathlib.RingTheory.Artinian.Module
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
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
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Measurability.Init
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public noncomputable section

namespace CFSG.LocalAnalysis.UniquenessCase.UC22.SzPointModel

open CFSG.GroupTheory
open CFSG.Holt
open CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator
open CFSG.ShultStronglyClosedTI
open CFSG.BenderSuzuki.MatrixGroups
open CFSG.BenderSuzuki.PFAppendixIII
open CFSG.BenderSuzuki.External
open scoped Matrix LinearAlgebra.Projectivization Pointwise

abbrev K (m : ℕ) : Type := BinaryGaloisField (2 * m + 1)

abbrev G (m : ℕ) : Type := SuzukiMatrixGroup m

abbrev q (m : ℕ) : ℕ := 2 ^ (2 * m + 1)

abbrev SzOvoid (m : ℕ) : Type :=
  {p : Projectivization (K m) (Fin 4 → K m) //
    p ∈ CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator.suzukiOvoidSet m}

abbrev ovoidInfinity (m : ℕ) : SzOvoid m :=
  ⟨CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator.suzukiOvoidInfinity m, Or.inl rfl⟩

attribute [local instance]
  CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator.suzukiOvoidAction

theorem card_root (m : ℕ) (hm : 0 < m) :
    Nat.card (suzukiCoverRoot m) = q m ^ 2 :=
  (suzukiCoverRoot_structure m hm).2.1

private theorem isPGroup_root (m : ℕ) (hm : 0 < m) : IsPGroup 2 (suzukiCoverRoot m) :=
  (suzukiCoverRoot_structure m hm).1

private theorem commutator_root (m : ℕ) (hm : 0 < m) :
    commutator (suzukiCoverRoot m) = Subgroup.center (suzukiCoverRoot m) :=
  (suzukiCoverRoot_structure m hm).2.2.1

theorem frattini_root (m : ℕ) (hm : 0 < m) :
    frattini (suzukiCoverRoot m) = Subgroup.center (suzukiCoverRoot m) := by
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (IsPGroup 2 (suzukiCoverRoot m)) := ⟨isPGroup_root m hm⟩
  apply le_antisymm
  · rw [frattini_eq_closure_commutator_union_powers (p := 2), Subgroup.closure_le]
    rintro x (hx | ⟨y, rfl⟩)
    · rw [commutator_root m hm] at hx
      exact hx
    · obtain ⟨a, b, rfl⟩ := suzukiCoverRootElement_surjective m y
      have hsq : suzukiCoverRootElement m a b ^ 2 =
          suzukiCoverRootElement m 0 (a * suzukiCoverTits m a) := by
        rw [pow_two, suzukiCoverRootElement_mul m hm]
        simp [CharTwo.add_self_eq_zero]
      change suzukiCoverRootElement m a b ^ 2 ∈ Subgroup.center (suzukiCoverRoot m)
      rw [hsq]
      rw [← commutator_root m hm]
      exact ((suzukiCoverRoot_structure m hm).2.2.2 _).mpr ⟨a * suzukiCoverTits m a, rfl⟩
  · rw [← commutator_root m hm]
    exact commutator_le_frattini_of_isPGroup (R := suzukiCoverRoot m) (p := 2)

theorem card_center_root (m : ℕ) (hm : 0 < m) :
    Nat.card (Subgroup.center (suzukiCoverRoot m)) = q m := by
  rw [← commutator_root m hm]
  exact suzukiCoverDerived_card m hm

private theorem card_torus (m : ℕ) (hm : 0 < m) :
    Nat.card (suzukiCoverTorus m) = q m - 1 :=
  suzukiCoverTorus_card m hm

private theorem isCyclic_torus (m : ℕ) (hm : 0 < m) : IsCyclic (suzukiCoverTorus m) :=
  (suzukiCoverTorusEquiv m hm).isCyclic.mp (inferInstance : IsCyclic (K m)ˣ)

private theorem normalizer_root (m : ℕ) (hm : 0 < m) :
    Subgroup.normalizer ((suzukiCoverRoot m : Subgroup (G m)) : Set (G m)) =
      suzukiCoverRoot m ⊔ suzukiCoverTorus m :=
  suzukiCoverRoot_normalizer m hm

private theorem root_inf_torus (m : ℕ) (hm : 0 < m) :
    suzukiCoverRoot m ⊓ suzukiCoverTorus m = ⊥ := by
  apply le_antisymm ?_ bot_le
  intro x hx
  have hx1 : ((x : G m) : GL (Fin 4) (K m)) = 1 := by
    rcases huppert_blackburn_XI_3_1 m hm (suzukiCoverTits m) (suzukiCoverTits_square m) with
      ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hdisjoint, _⟩
    exact Subgroup.disjoint_def.mp hdisjoint hx.1 hx.2
  simpa using hx1

private theorem card_normalizer_root (m : ℕ) (hm : 0 < m) :
    Nat.card (Subgroup.normalizer ((suzukiCoverRoot m : Subgroup (G m)) : Set (G m))) =
      q m ^ 2 * (q m - 1) := by
  have hcard := CFSG.GroupTheory.CoprimeActionSupport.NormalSubgroupSylowJoin.card_sup_mul_card_inf
    (H := suzukiCoverTorus m) (K := suzukiCoverRoot m) (suzukiCoverTorus_le_normalizer m)
  rw [sup_comm, inf_comm, root_inf_torus m hm, Subgroup.card_bot, mul_one,
    card_torus m hm, card_root m hm] at hcard
  rw [normalizer_root m hm]
  simpa [mul_comm] using hcard

theorem isCyclic_normalizer_root_quotient (m : ℕ) (hm : 0 < m) :
    IsCyclic (↥(Subgroup.normalizer ((suzukiCoverRoot m : Subgroup (G m)) : Set (G m))) ⧸
      (suzukiCoverRoot m).subgroupOf
        (Subgroup.normalizer ((suzukiCoverRoot m : Subgroup (G m)) : Set (G m)))) := by
  let N := Subgroup.normalizer ((suzukiCoverRoot m : Subgroup (G m)) : Set (G m))
  let R := suzukiCoverRoot m
  let T := suzukiCoverTorus m
  have hN_eq : N = suzukiCoverRoot m ⊔ suzukiCoverTorus m := normalizer_root m hm
  have : IsCyclic T := isCyclic_torus m hm
  have hT_le : T ≤ N := by
    rw [hN_eq]
    exact le_sup_right
  let φ : T →* ↥N ⧸ R.subgroupOf N :=
    (QuotientGroup.mk' (R.subgroupOf N)).comp (Subgroup.inclusion hT_le)
  have hφ_surj : Function.Surjective φ := by
    intro qq
    obtain ⟨n, rfl⟩ := QuotientGroup.mk'_surjective (R.subgroupOf N) qq
    obtain ⟨r, x, hrt⟩ := suzukiCoverRoot_normalizer_decomposition m hm n n.2
    let t : T := suzukiCoverTorusHom m x
    have htN : (t : G m) ∈ N := hT_le t.2
    have hrN : (r : G m) ∈ N := by
      rw [hN_eq]
      exact (show suzukiCoverRoot m ≤ suzukiCoverRoot m ⊔ suzukiCoverTorus m from
        le_sup_left) r.2
    have hprodN : (r : G m) * (t : G m) ∈ N := N.mul_mem hrN htN
    refine ⟨t, ?_⟩
    change QuotientGroup.mk' (R.subgroupOf N) (⟨(t : G m), htN⟩ : N) =
      QuotientGroup.mk' (R.subgroupOf N) n
    have hn : n = (⟨(r : G m) * (t : G m), hprodN⟩ : N) := by
      apply Subtype.ext
      simpa only [t] using hrt
    rw [hn, QuotientGroup.mk'_apply, QuotientGroup.mk'_apply, QuotientGroup.eq]
    change (t : G m)⁻¹ * ((r : G m) * (t : G m)) ∈ R
    have htinv : (t : G m)⁻¹ ∈ T := T.inv_mem t.2
    have hconj : (t : G m)⁻¹ * (r : G m) * ((t : G m)⁻¹)⁻¹ ∈ R := by
      have h := suzukiCoverTorus_le_normalizer m htinv
      rw [Subgroup.mem_normalizer_iff] at h
      exact (h (r : G m)).mp r.2
    convert hconj using 1
    group
  exact isCyclic_of_surjective φ hφ_surj

theorem card_normalizer_sylow (m : ℕ) (hm : 0 < m) (U : Sylow 2 (G m)) :
    Nat.card (Subgroup.normalizer ((U : Subgroup (G m)) : Set (G m))) = q m ^ 2 * (q m - 1) := by
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq (G m) (suzukiCoverSylow m hm) U
  have hmap : (suzukiCoverRoot m).map (MulAut.conj g).toMonoidHom = (U : Subgroup (G m)) := by
    rw [← suzukiCoverSylow_coe m hm]
    change (g • suzukiCoverSylow m hm : Sylow 2 (G m)).toSubgroup = U.toSubgroup
    rw [hg]
  have hN : Subgroup.normalizer ((U : Subgroup (G m)) : Set (G m)) =
      (Subgroup.normalizer
        ((suzukiCoverRoot m : Subgroup (G m)) : Set (G m))).map
        (MulAut.conj g).toMonoidHom := by
    rw [← hmap, Subgroup.map_equiv_normalizer_eq]
  calc Nat.card (Subgroup.normalizer ((U : Subgroup (G m)) : Set (G m)))
      = Nat.card ((Subgroup.normalizer
          ((suzukiCoverRoot m : Subgroup (G m)) : Set (G m))).map
          (MulAut.conj g).toMonoidHom) := by rw [hN]
    _ = Nat.card (Subgroup.normalizer
          ((suzukiCoverRoot m : Subgroup (G m)) : Set (G m))) :=
        Subgroup.card_map_of_injective (MulAut.conj g).injective
    _ = q m ^ 2 * (q m - 1) := card_normalizer_root m hm

theorem sylow_card_and_center (m : ℕ) (hm : 0 < m) (U : Sylow 2 (G m)) :
    Nat.card (U : Subgroup (G m)) = q m ^ 2 ∧
      IsElementaryAbelian 2 (Subgroup.center (U : Subgroup (G m))) ∧
      Nat.card (Subgroup.center (U : Subgroup (G m))) = q m := by
  rcases CFSG.Open.bender_suzukiMatrixGroup_borel m hm U with ⟨-, -, hpow, hZcard, hcard⟩
  have hZel : IsElementaryAbelian 2 (Subgroup.center (U : Subgroup (G m))) :=
    { toIsMulCommutative := IsMulCommutative.of_comm fun a b =>
        Subtype.ext (Subgroup.mem_center_iff.1 b.2 a)
      exponent_dvd_p := Monoid.exponent_dvd_iff_forall_pow_eq_one.2 fun z =>
        Subtype.ext (by simpa only [Subgroup.coe_pow, Subgroup.coe_one] using hpow z z.2) }
  exact ⟨by simpa only [pow_two] using hcard, hZel, by simpa only [pow_two] using hZcard⟩

private theorem root_fixes_infinity (m : ℕ) (hm : 0 < m) (r : suzukiCoverRoot m) :
    (r : G m) • ovoidInfinity m = ovoidInfinity m := by
  by_cases h1 : r = 1
  · rw [h1]
    exact one_smul _ _
  · have h := (suzuki_root_unique_ovoid_fixed m hm r h1).1
    exact Subtype.ext h

theorem fixSet_root (m : ℕ) (hm : 0 < m) :
    fixSet (SzOvoid m) (suzukiCoverRoot m : Subgroup (G m)) =
      {ovoidInfinity m} := by
  apply Set.eq_singleton_iff_unique_mem.mpr
  refine ⟨?_, ?_⟩
  · rw [mem_fixSet_iff_le_stabilizer]
    intro r hr
    exact root_fixes_infinity m hm ⟨r, hr⟩
  · intro p hp
    let r0 : suzukiCoverRoot m := suzukiCoverRootElement m 1 0
    have hr0 : r0 ≠ 1 := by
      intro h
      have hc := suzukiCoverRootElement_injective m 1 0 0 0
        (h.trans (suzukiCoverRootElement_zero_zero m).symm)
      exact one_ne_zero hc.1
    have hr0fix : (r0 : G m) • p = p := by
      have := (mem_fixSet_iff_le_stabilizer.mp hp) r0.2
      exact this
    have huniq := (suzuki_root_unique_ovoid_fixed m hm r0 hr0).2
    have hval : (Matrix.GeneralLinearGroup.toLin ((r0 : G m) : GL (Fin 4) (K m))).toLinearEquiv •
        p.val = p.val := by
      exact congrArg Subtype.val hr0fix
    exact Subtype.ext (huniq p.val p.property hval)

private theorem fixSet_conj (m : ℕ) (g : G m) (S : Subgroup (G m)) :
    fixSet (SzOvoid m) (S.map (MulAut.conj g).toMonoidHom) =
      g • fixSet (SzOvoid m) S := by
  ext p
  constructor
  · intro hp
    refine ⟨g⁻¹ • p, ?_, by simp⟩
    rw [mem_fixSet_iff_le_stabilizer] at hp ⊢
    intro s hs
    rw [MulAction.mem_stabilizer_iff]
    have hmem : MulAut.conj g s ∈ S.map (MulAut.conj g).toMonoidHom := ⟨s, hs, rfl⟩
    have h := hp hmem
    rw [MulAction.mem_stabilizer_iff] at h
    have := congrArg (fun q : SzOvoid m => g⁻¹ • q) h
    simpa [MulAut.conj_apply, mul_smul] using this
  · rintro ⟨q, hq, rfl⟩
    rw [mem_fixSet_iff_le_stabilizer] at hq ⊢
    intro y hy
    obtain ⟨s, hs, rfl⟩ := hy
    rw [MulAction.mem_stabilizer_iff]
    have h := hq hs
    rw [MulAction.mem_stabilizer_iff] at h
    simpa [MulAut.conj_apply, mul_smul] using congrArg (fun z : SzOvoid m => g • z) h

theorem coe_sylow_smul (m : ℕ) (g : G m) (U : Sylow 2 (G m)) :
    ((g • U : Sylow 2 (G m)) : Subgroup (G m)) =
      (U : Subgroup (G m)).map (MulAut.conj g).toMonoidHom := by
  rw [Sylow.coe_subgroup_smul, Subgroup.pointwise_smul_def]
  rfl

private theorem fixSet_sylow (m : ℕ) (hm : 0 < m) (U : Sylow 2 (G m)) :
    ∃ α : SzOvoid m, fixSet (SzOvoid m) (U : Subgroup (G m)) = {α} := by
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq (G m) (suzukiCoverSylow m hm) U
  refine ⟨g • ovoidInfinity m, ?_⟩
  rw [← hg, coe_sylow_smul, fixSet_conj, suzukiCoverSylow_coe, fixSet_root m hm]
  simp

noncomputable def sylowPoint (m : ℕ) (hm : 0 < m) (U : Sylow 2 (G m)) :
    SzOvoid m :=
  Classical.choose (fixSet_sylow m hm U)

theorem fixSet_sylowPoint (m : ℕ) (hm : 0 < m) (U : Sylow 2 (G m)) :
    fixSet (SzOvoid m) (U : Subgroup (G m)) = {sylowPoint m hm U} :=
  Classical.choose_spec (fixSet_sylow m hm U)

theorem sylowPoint_smul (m : ℕ) (hm : 0 < m) (g : G m) (U : Sylow 2 (G m)) :
    sylowPoint m hm (g • U) = g • sylowPoint m hm U := by
  have hp : sylowPoint m hm U ∈ fixSet (SzOvoid m) (U : Subgroup (G m)) := by
    rw [fixSet_sylowPoint m hm U]
    simp
  have hmem : g • sylowPoint m hm U ∈
      fixSet (SzOvoid m) ((U : Subgroup (G m)).map
        (MulAut.conj g).toMonoidHom) := by
    rw [fixSet_conj, fixSet_sylowPoint m hm U]
    exact Set.smul_mem_smul_set (by simp)
  rw [← coe_sylow_smul] at hmem
  rw [fixSet_sylowPoint m hm (g • U)] at hmem
  exact hmem.symm

theorem sylowPoint_surjective (m : ℕ) (hm : 0 < m) :
    Function.Surjective (sylowPoint m hm) := by
  have : MulAction.IsMultiplyPretransitive (G m) (SzOvoid m) 2 :=
    suzuki_ovoid_two_transitive m
  have : MulAction.IsPretransitive (G m) (SzOvoid m) :=
    MulAction.isPretransitive_of_is_two_pretransitive
  intro p
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq (G m) (ovoidInfinity m) p
  refine ⟨g • suzukiCoverSylow m hm, ?_⟩
  have hroot : sylowPoint m hm (suzukiCoverSylow m hm) = ovoidInfinity m := by
    have h := fixSet_sylowPoint m hm (suzukiCoverSylow m hm)
    rw [suzukiCoverSylow_coe, fixSet_root m hm] at h
    simpa using h.symm
  rw [sylowPoint_smul, hroot, hg]

theorem card_sylow_eq_ovoid (m : ℕ) (hm : 0 < m) :
    Nat.card (Sylow 2 (G m)) = Nat.card (SzOvoid m) := by
  have hS :=
    (CFSG.ComponentClassification.AschbacherToolkit.Bender.SuzukiAut.normalizer_and_card_sylow
      m hm).2
  rw [hS, suzuki_ovoid_card m]
  change Nat.card (CFSG.ComponentClassification.AschbacherToolkit.Bender.SuzukiAut.rootSub m) + 1 =
    (2 ^ (2 * m + 1)) ^ 2 + 1
  rw [← card_root m hm]
  congr 1

noncomputable def sylowPointEquiv (m : ℕ) (hm : 0 < m) :
    Sylow 2 (G m) ≃ SzOvoid m := by
  haveI : Finite (Sylow 2 (G m)) := SuzukiTorusData.sylow_finite
  exact Equiv.ofBijective (sylowPoint m hm)
    ((Nat.bijective_iff_surjective_and_card (sylowPoint m hm)).mpr
      ⟨sylowPoint_surjective m hm, card_sylow_eq_ovoid m hm⟩)

private theorem ovoid_fixes_le_two (m : ℕ) (hm : 0 < m) {x : G m} (hx : x ≠ 1) :
    Nat.card {p : SzOvoid m // x • p = p} ≤ 2 := by
  classical
  let : Fintype (SzOvoid m) := Fintype.ofFinite _
  by_contra h
  have h2 : 2 < Fintype.card {p : SzOvoid m // x • p = p} := by
    rw [← Nat.card_eq_fintype_card]
    omega
  obtain ⟨a, b, c, hab, hac, hbc⟩ := Fintype.two_lt_card_iff.mp h2
  exact suzuki_ovoid_three_point_free m hm x hx a.val b.val c.val
    (fun h => hab (Subtype.ext h)) (fun h => hac (Subtype.ext h))
    (fun h => hbc (Subtype.ext h)) ⟨a.2, b.2, c.2⟩

theorem fixes_le_two_model (m : ℕ) (hm : 0 < m) :
    ∀ x : G m, x ≠ 1 → Nat.card {U : Sylow 2 (G m) // x • U = U} ≤ 2 := by
  intro x hx
  let e : {U : Sylow 2 (G m) // x • U = U} ≃ {p : SzOvoid m // x • p = p} :=
    (sylowPointEquiv m hm).subtypeEquiv (fun U => by
      rw [show sylowPointEquiv m hm U = sylowPoint m hm U from rfl]
      rw [← sylowPoint_smul]
      exact (sylowPointEquiv m hm).injective.eq_iff.symm)
  exact (Nat.card_congr e).trans_le (ovoid_fixes_le_two m hm hx)

theorem root_regular_point (m : ℕ) (_hm : 0 < m) {a b : SzOvoid m}
    (ha : a ≠ ovoidInfinity m) (hb : b ≠ ovoidInfinity m) :
    ∃! r : suzukiCoverRoot m, r • a = b := by
  have ha' : (a.val : Projectivization (K m) (Fin 4 → K m)) ≠
      Projectivization.mk (K m) ![1, 0, 0, 0] (by simp) := fun h => ha (Subtype.ext h)
  have hb' : (b.val : Projectivization (K m) (Fin 4 → K m)) ≠
      Projectivization.mk (K m) ![1, 0, 0, 0] (by simp) := fun h => hb (Subtype.ext h)
  obtain ⟨r, hr, huniq⟩ := suzukiRootClosure_regular_on_ovoid_complement m
    (suzukiCoverTits m) (suzukiCoverTits_apply m) a.val b.val a.property b.property ha' hb'
  let rR : suzukiCoverRoot m := (suzukiCoverRootBridge m).symm r
  refine ⟨rR, ?_, ?_⟩
  · exact Subtype.ext hr
  · intro s hs
    apply (suzukiCoverRootBridge m).injective
    exact huniq ((suzukiCoverRootBridge m) s) (congrArg Subtype.val hs)

private theorem sylowPoint_rootSylow (m : ℕ) (hm : 0 < m) :
    sylowPoint m hm (suzukiCoverSylow m hm) = ovoidInfinity m := by
  have h := fixSet_sylowPoint m hm (suzukiCoverSylow m hm)
  rw [suzukiCoverSylow_coe, fixSet_root m hm] at h
  simpa using h.symm

theorem sylowPoint_eq_smul_infinity (m : ℕ) (hm : 0 < m) {U : Sylow 2 (G m)} {g : G m}
    (hg : g • suzukiCoverSylow m hm = U) :
    sylowPoint m hm U = g • ovoidInfinity m := by
  rw [← hg, sylowPoint_smul, sylowPoint_rootSylow m hm]

private theorem inv_smul_ovoidInfinity_ne (m : ℕ) {g : G m} {p : SzOvoid m}
    (hp : p ≠ g • ovoidInfinity m) : g⁻¹ • p ≠ ovoidInfinity m := by
  intro h
  apply hp
  calc p = g • (g⁻¹ • p) := by rw [← mul_smul, mul_inv_cancel, one_smul]
    _ = g • ovoidInfinity m := by rw [h]

theorem coe_eq_map_root_conj (m : ℕ) (hm : 0 < m) {U : Sylow 2 (G m)} {g : G m}
    (hg : g • suzukiCoverSylow m hm = U) :
    (U : Subgroup (G m)) = (suzukiCoverRoot m).map (MulAut.conj g).toMonoidHom := by
  have h := coe_sylow_smul m g (suzukiCoverSylow m hm)
  rw [hg] at h
  exact h

theorem normalizer_eq_map_root_conj (m : ℕ) (hm : 0 < m) {U : Sylow 2 (G m)} {g : G m}
    (hg : g • suzukiCoverSylow m hm = U) :
    Subgroup.normalizer ((U : Subgroup (G m)) : Set (G m)) =
      (Subgroup.normalizer ((suzukiCoverRoot m : Subgroup (G m)) : Set (G m))).map
        (MulAut.conj g).toMonoidHom := by
  rw [coe_eq_map_root_conj m hm hg,
    Subgroup.map_equiv_normalizer_eq (suzukiCoverRoot m) (MulAut.conj g)]

private theorem exists_root_conj_of_smul_eq (m : ℕ) (hm : 0 < m) {U V W : Sylow 2 (G m)}
    {g : G m} (hg : g • suzukiCoverSylow m hm = U) {u : U}
    (hu : (u : G m) • V = W) :
    ∃ r : suzukiCoverRoot m,
      (r : G m) • (g⁻¹ • sylowPoint m hm V) = g⁻¹ • sylowPoint m hm W ∧
      (u : G m) = g * (r : G m) * g⁻¹ := by
  let pV : SzOvoid m := sylowPoint m hm V
  let pW : SzOvoid m := sylowPoint m hm W
  have hupoint : (u : G m) • pV = pW := by
    have h := congrArg (sylowPointEquiv m hm) hu
    change sylowPoint m hm ((u : G m) • V) = pW at h
    rw [sylowPoint_smul m hm (u : G m) V] at h
    exact h
  have humem : (u : G m) ∈ (U : Subgroup (G m)) := u.2
  rw [coe_eq_map_root_conj m hm hg] at humem
  obtain ⟨r', hr', hconj⟩ := Subgroup.mem_map.mp humem
  have hconj' : g * r' * g⁻¹ = (u : G m) := by
    simpa [MulAut.conj_apply] using hconj
  let a : SzOvoid m := g⁻¹ • pV
  let b : SzOvoid m := g⁻¹ • pW
  have hr'point : (⟨r', hr'⟩ : suzukiCoverRoot m) • a = b := by
    change (r' : G m) • a = b
    have h1 : g • ((r' : G m) • a) = g • b := by
      calc g • ((r' : G m) • a)
          = (g * r' * g⁻¹) • (g • a) := by simp [mul_smul]
        _ = (u : G m) • pV := by rw [hconj']; simp [a]
        _ = pW := hupoint
        _ = g • b := by simp [b]
    exact MulAction.injective g h1
  exact ⟨⟨r', hr'⟩, hr'point, hconj'.symm⟩

private theorem exists_root_regular (m : ℕ) (hm : 0 < m) {U V W : Sylow 2 (G m)} {g : G m}
    (hg : g • suzukiCoverSylow m hm = U) (hV : V ≠ U) (hW : W ≠ U) :
    ∃ r : suzukiCoverRoot m,
      (r : G m) • (g⁻¹ • sylowPoint m hm V) = g⁻¹ • sylowPoint m hm W ∧
      ∀ u : U, (u : G m) • V = W → (u : G m) = g * (r : G m) * g⁻¹ := by
  let pV : SzOvoid m := sylowPoint m hm V
  let pW : SzOvoid m := sylowPoint m hm W
  have hpU : sylowPoint m hm U = g • ovoidInfinity m := sylowPoint_eq_smul_infinity m hm hg
  have hpV : pV ≠ g • ovoidInfinity m := by
    intro h
    exact hV (by
      apply (sylowPointEquiv m hm).injective
      change sylowPoint m hm V = sylowPoint m hm U
      exact h.trans hpU.symm)
  have hpW : pW ≠ g • ovoidInfinity m := by
    intro h
    exact hW (by
      apply (sylowPointEquiv m hm).injective
      change sylowPoint m hm W = sylowPoint m hm U
      exact h.trans hpU.symm)
  let a : SzOvoid m := g⁻¹ • pV
  let b : SzOvoid m := g⁻¹ • pW
  have ha : a ≠ ovoidInfinity m := inv_smul_ovoidInfinity_ne m hpV
  have hb : b ≠ ovoidInfinity m := inv_smul_ovoidInfinity_ne m hpW
  obtain ⟨r, hr, huniq⟩ := root_regular_point m hm ha hb
  refine ⟨r, hr, ?_⟩
  intro u hu
  obtain ⟨r', hr'point, hconj'⟩ := exists_root_conj_of_smul_eq m hm hg hu
  have hreq : r' = r := huniq r' hr'point
  have hr'val : (r' : G m) = (r : G m) := congrArg Subtype.val hreq
  calc (u : G m) = g * (r' : G m) * g⁻¹ := hconj'
    _ = g * (r : G m) * g⁻¹ := by rw [hr'val]

theorem regular_sylow (m : ℕ) (hm : 0 < m) :
    ∀ U V W : Sylow 2 (G m), V ≠ U → W ≠ U →
      ∃! u : U, (u : G m) • V = W := by
  intro U V W hV hW
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq (G m) (suzukiCoverSylow m hm) U
  obtain ⟨r, hr, hcanon⟩ := exists_root_regular m hm hg hV hW
  have hUcoe := coe_eq_map_root_conj m hm hg
  have hmem : g * (r : G m) * g⁻¹ ∈ (U : Subgroup (G m)) := by
    rw [hUcoe]
    exact ⟨(r : G m), r.2, by simp [MulAut.conj_apply, mul_assoc]⟩
  let u : U := ⟨g * (r : G m) * g⁻¹, hmem⟩
  have huV : (u : G m) • V = W := by
    apply (sylowPointEquiv m hm).injective
    change sylowPoint m hm ((u : G m) • V) = sylowPoint m hm W
    rw [sylowPoint_smul m hm (u : G m) V]
    change (g * (r : G m) * g⁻¹) • sylowPoint m hm V = sylowPoint m hm W
    calc (g * (r : G m) * g⁻¹) • sylowPoint m hm V
        = g • ((r : G m) • (g⁻¹ • sylowPoint m hm V)) := by rw [mul_smul, mul_smul]
      _ = g • (g⁻¹ • sylowPoint m hm W) := by rw [hr]
      _ = sylowPoint m hm W := by rw [← mul_smul, mul_inv_cancel, one_smul]
  refine ⟨u, huV, fun u' hu' => ?_⟩
  apply Subtype.ext
  exact hcanon u' hu'

@[instance_reducible]
private noncomputable def sylowNormalizerAction (m : ℕ) (U : Sylow 2 (G m)) :
    MulAction ↥(Subgroup.normalizer ((U : Subgroup (G m)) : Set (G m)))
      {P : Sylow 2 (G m) // P ≠ U} where
  smul n P := ⟨(n : G m) • P.1, by
    intro h
    apply P.2
    have hn : (n : G m) • U = U := (Sylow.smul_eq_iff_mem_normalizer).mpr n.2
    have hn' : (n : G m)⁻¹ • U = U := by
      simpa using congrArg (fun X : Sylow 2 (G m) => (n : G m)⁻¹ • X) hn.symm
    have h' := congrArg (fun X : Sylow 2 (G m) => (n : G m)⁻¹ • X) h
    simpa [hn'] using h'⟩
  one_smul P := Subtype.ext
    (one_smul ↥(Subgroup.normalizer ((U : Subgroup (G m)) : Set (G m))) P.1)
  mul_smul n n' P := Subtype.ext (mul_smul n n' P.1)

private theorem card_other_sylow (m : ℕ) (hm : 0 < m) (U : Sylow 2 (G m)) :
    Nat.card {P : Sylow 2 (G m) // P ≠ U} = q m ^ 2 := by
  classical
  have hcardS : Nat.card (Sylow 2 (G m)) = q m ^ 2 + 1 := by
    rw [card_sylow_eq_ovoid m hm, suzuki_ovoid_card]
  have : Finite (Sylow 2 (G m)) := SuzukiTorusData.sylow_finite
  let : Fintype (Sylow 2 (G m)) := Fintype.ofFinite _
  have h : Nat.card {P : Sylow 2 (G m) // P ≠ U} = Nat.card (Sylow 2 (G m)) - 1 := by
    rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
    exact Set.card_ne_eq U
  omega

private theorem card_inf_normalizer_aux (m : ℕ) (hm : 0 < m) {U V : Sylow 2 (G m)}
    (hUV : U ≠ V) :
    Nat.card ↥(Subgroup.normalizer ((U : Subgroup (G m)) : Set (G m)) ⊓
        Subgroup.normalizer ((V : Subgroup (G m)) : Set (G m))) * q m ^ 2 =
      Nat.card (Subgroup.normalizer ((U : Subgroup (G m)) : Set (G m))) := by
  classical
  let N := Subgroup.normalizer ((U : Subgroup (G m)) : Set (G m))
  let D := N ⊓ Subgroup.normalizer ((V : Subgroup (G m)) : Set (G m))
  let : MulAction ↥N {P : Sylow 2 (G m) // P ≠ U} := sylowNormalizerAction m U
  have htrans : MulAction.IsPretransitive ↥N {P : Sylow 2 (G m) // P ≠ U} :=
    ⟨fun P Q => by
      obtain ⟨u, hu, -⟩ := regular_sylow m hm U P.1 Q.1 P.2 Q.2
      exact ⟨⟨(u : G m), Subgroup.le_normalizer u.2⟩, Subtype.ext hu⟩⟩
  let : MulAction.IsPretransitive ↥N {P : Sylow 2 (G m) // P ≠ U} := htrans
  let Vbar : {P : Sylow 2 (G m) // P ≠ U} := ⟨V, hUV.symm⟩
  have hidx := MulAction.index_stabilizer_of_transitive (↥N) Vbar
  let e : MulAction.stabilizer ↥N Vbar ≃ ↥D :=
    { toFun := fun w => ⟨(w.1 : G m), by
        refine ⟨w.1.2, ?_⟩
        have h : ((w.1 : G m) • V : Sylow 2 (G m)) = V := congrArg Subtype.val w.2
        exact (Sylow.smul_eq_iff_mem_normalizer).mp h⟩
      invFun := fun d => ⟨⟨(d.1 : G m), d.2.1⟩, by
        apply Subtype.ext
        exact (Sylow.smul_eq_iff_mem_normalizer).mpr d.2.2⟩
      left_inv := fun w => rfl
      right_inv := fun d => rfl }
  calc Nat.card D * q m ^ 2
      = Nat.card (MulAction.stabilizer ↥N Vbar) * q m ^ 2 := by
        rw [← Nat.card_congr e]
    _ = Nat.card (MulAction.stabilizer ↥N Vbar) *
          (MulAction.stabilizer ↥N Vbar).index := by
        rw [hidx, card_other_sylow m hm U]
    _ = Nat.card N := Subgroup.card_mul_index _

theorem card_inf_normalizer (m : ℕ) (hm : 0 < m) {U V : Sylow 2 (G m)}
    (hUV : U ≠ V) :
    Nat.card ↥(Subgroup.normalizer ((U : Subgroup (G m)) : Set (G m)) ⊓
      Subgroup.normalizer ((V : Subgroup (G m)) : Set (G m))) = q m - 1 := by
  have haux := card_inf_normalizer_aux m hm hUV
  have hN : Nat.card (Subgroup.normalizer ((U : Subgroup (G m)) : Set (G m))) =
      q m ^ 2 * (q m - 1) := card_normalizer_sylow m hm U
  have hfinal : q m ^ 2 * Nat.card ↥(Subgroup.normalizer
      ((U : Subgroup (G m)) : Set (G m)) ⊓
      Subgroup.normalizer ((V : Subgroup (G m)) : Set (G m))) = q m ^ 2 * (q m - 1) := by
    rw [mul_comm, haux, hN]
  exact Nat.eq_of_mul_eq_mul_left (by positivity) hfinal

end CFSG.LocalAnalysis.UniquenessCase.UC22.SzPointModel

end
