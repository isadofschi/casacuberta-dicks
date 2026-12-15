/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/LiteratureLocalSmallReeMaximal.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq
-- VENDOR: `Nat.strong_induction_on` case `h` → `ind`.

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BimoduleTrace
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BlockOrthogonality
public import CFSG.CharacterTheory.BlockSectionOrthogonality.GroupAlgebraSpectral
public import CFSG.CharacterTheory.BlockSectionOrthogonality.LocalCoefficients
public import CFSG.CharacterTheory.BlockSectionOrthogonality.PermutationTrace
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.LocalCoefficientRing
public import CFSG.CharacterTheory.Burnside.ScalarKernel
public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.CharacterTheory.PSL2Table.Complete
public import CFSG.CharacterTheory.Semidihedral.MatrixCoverData
public import CFSG.CharacterTheory.Semidihedral.MatrixTorus
public import CFSG.CharacterTheory.Semidihedral.Model
public import CFSG.CharacterTheory.Semidihedral.NormalForm
public import CFSG.CharacterTheory.Semidihedral.OddFieldLift
public import CFSG.CharacterTheory.Semidihedral.Presentation
public import CFSG.CharacterTheory.Semidihedral.ProjectiveSL2Cover
public import CFSG.CharacterTheory.Semidihedral.Subgroups
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.FixedPointComplementAction
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalPQuotientNilpotent
public import CFSG.Dihedral.BlueprintDefs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SylowOpposition
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FaithfulTriangular
public import CFSG.LieType.Ree.FixedBruhatDecomposition
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.LargeReeSylowOpposition
public import CFSG.LieType.Ree.ReeGenericPerfect
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Ree.SmallReeBorelCosetAction
public import CFSG.LieType.Ree.SmallReeCoordinateProduct
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.LiteratureLocalSmallReeCosetPoints
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.RankTwoShapes.AlperinFusion
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Biproducts
public import CFSG.ThirdParty.BrauerInduction.Background.Group.Conjugacy
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionHelpers
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionProduct
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassSumFormula
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Congruence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.DihedralStructure
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Hyp12OfHyp11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Lemma19
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.MainTheoremInfra
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section1
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Coherence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma22
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma24
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma25
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma25Core
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Lemma33
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Lemma34
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Lemma36
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Remark31
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Theorem32
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.ClassSumEvenParity
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.ClassSumOddParity
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Lemma41
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Lemma42
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.NuHatOrbit
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Theorem43
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.TheoremA
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.TheoremC
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.X.ConjugationFamily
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Wielandt
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27CommutatorNotLeFU
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27ComponentLayer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27Solvable
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreInHhat
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreTrivial
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreASevenNormalizerLayerEquality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseDihedralThreeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseComponentData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphStarAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphStarClasses
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.SylowThreeCount
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.SylowThreeJoin
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.UConjugatesGraph
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerPermutation
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerSuzuki
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CrossCharBrauer
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.DegreeBounds
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.PermutationBasisOrbits
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.Cited.HuppertPlane
public import CFSG.Walter.Defs
public import CFSG.Walter.Ree.Model.Cells
public import CFSG.Walter.Ree.Model.Fusion
public import CFSG.Walter.Ree.Model.JTHyp
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4E
public import CFSG.Walter.ReeOrder.JT.Section4H
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.JTMain
public import CFSG.Walter.ReeOrder.Ward.ArithEight
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.LTable
public import CFSG.Walter.ReeOrder.Ward.Mult
public import CFSG.Walter.ReeOrder.Ward.Order
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.Parity
public import CFSG.Walter.ReeOrder.Ward.Values
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.Algebra.Subalgebra.Lattice
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Associated
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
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
public import Mathlib.Algebra.Group.Equiv.TypeTags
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
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.MvPolynomial.Eval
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
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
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
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.Card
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
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorial.DoubleFactorial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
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
public import Mathlib.FieldTheory.ChevalleyWarning
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.KummerPolynomial
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Minpoly.Finite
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
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.CosetCover
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.CardCommute
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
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
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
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
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Basis
public import Mathlib.LinearAlgebra.TensorProduct.Free
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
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
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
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
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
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
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Finiteness.Cardinality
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
public import Mathlib.RingTheory.Nilpotent.Exp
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
public import Mathlib.Tactic.Linarith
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
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Candidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.ComponentClassification.LiteratureLocal.SmallRee

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree
open CFSG.Walter.Ree.Model
open scoped MatrixGroups

theorem card_dvd_ncard_of_free {G α : Type*} [Group G] [Finite G] [MulAction G α] :
    ∀ (n : ℕ) (S : Set α), S.ncard = n → S.Finite → (∀ g : G, ∀ x ∈ S, g • x ∈ S) →
      (∀ g : G, ∀ x ∈ S, g • x = x → g = 1) → Nat.card G ∣ n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro S hn hS hinv hfree
    rcases S.eq_empty_or_nonempty with h0 | ⟨x, hx⟩
    · rw [← hn, h0, Set.ncard_empty]
      exact dvd_zero _
    set O : Set α := Set.range fun g : G => g • x with hO
    have hOS : O ⊆ S := by
      rintro _ ⟨g, rfl⟩
      exact hinv g x hx
    have hOinj : Function.Injective fun g : G => g • x := by
      intro g g' h
      have h1 : (g'⁻¹ * g) • x = x := by
        rw [mul_smul]
        simp only at h
        rw [h, inv_smul_smul]
      have := hfree _ x hx h1
      rw [inv_mul_eq_one] at this
      exact this.symm
    have hOcard : O.ncard = Nat.card G := Set.ncard_range_of_injective hOinj
    have hpos : 0 < Nat.card G := Nat.card_pos
    have hle : Nat.card G ≤ n := by
      rw [← hOcard, ← hn]
      exact Set.ncard_le_ncard hOS hS
    have hdiff : (S \ O).ncard = n - Nat.card G := by
      rw [Set.ncard_sdiff hOS (hS.subset hOS), hn, hOcard]
    have hdvd := ih (n - Nat.card G) (by omega) (S \ O) hdiff (hS.subset fun _ h => h.1)
      (fun g y hy => ⟨hinv g y hy.1, fun ⟨g', hg'⟩ => hy.2 ⟨g⁻¹ * g', by
        simp only at hg' ⊢
        rw [mul_smul, hg', inv_smul_smul]⟩⟩)
      (fun g y hy h => hfree g y hy.1 h)
    have : n = (n - Nat.card G) + Nat.card G := by omega
    rw [this]
    exact dvd_add hdvd dvd_rfl

theorem isConj_of_orderOf_eq_two {G : Type*} [Group G] [Finite G] {r : ℕ} (hr : Odd r)
    (hG : Nat.card G = 2 * r) {x y : G} (hx : orderOf x = 2) (hy : orderOf y = 2) :
    IsConj x y := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hfac : (Nat.card G).factorization 2 = 1 := by
    rw [hG, Nat.factorization_mul (by norm_num) (by rintro rfl; exact (Nat.not_odd_zero hr)),
      Finsupp.add_apply, Nat.Prime.factorization_self Nat.prime_two,
      Nat.factorization_eq_zero_of_not_dvd (fun h => (Nat.not_even_iff_odd.mpr hr)
        (even_iff_two_dvd.mpr h))]
  have hx2 : IsPGroup 2 (Subgroup.zpowers x) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hx, pow_one])
  have hy2 : IsPGroup 2 (Subgroup.zpowers y) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hy, pow_one])
  obtain ⟨P, hP⟩ := hx2.exists_le_sylow
  obtain ⟨Q, hQ⟩ := hy2.exists_le_sylow
  have hcardP : Nat.card (P : Subgroup G) = 2 := by rw [P.card_eq_multiplicity, hfac, pow_one]
  have hcardQ : Nat.card (Q : Subgroup G) = 2 := by rw [Q.card_eq_multiplicity, hfac, pow_one]
  have hPx : (P : Subgroup G) = Subgroup.zpowers x :=
    (Subgroup.eq_of_le_of_card_ge hP (by rw [hcardP, Nat.card_zpowers, hx])).symm
  have hQy : (Q : Subgroup G) = Subgroup.zpowers y :=
    (Subgroup.eq_of_le_of_card_ge hQ (by rw [hcardQ, Nat.card_zpowers, hy])).symm
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G P Q
  have hmem : g * x * g⁻¹ ∈ Subgroup.zpowers y := by
    rw [← hQy, ← hg, Sylow.coe_subgroup_smul, Subgroup.mem_pointwise_smul_iff_inv_smul_mem]
    rw [hPx]
    simp [MulAut.smul_def, MulAut.conj_symm_apply, mul_assoc]
  obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp hmem
  have hk' : y ^ k = y ∨ y ^ k = 1 := by
    rw [← zpow_mod_orderOf, hy]
    rcases Int.emod_two_eq_zero_or_one k with h | h
    · right
      rw [show ((2 : ℕ) : ℤ) = 2 from rfl, h, zpow_zero]
    · left
      rw [show ((2 : ℕ) : ℤ) = 2 from rfl, h, zpow_one]
  rcases hk' with h1 | h1
  · rw [h1] at hk
    exact isConj_iff.mpr ⟨g, hk.symm⟩
  · rw [h1] at hk
    exfalso
    have hx1 : x = 1 := by
      calc x = g⁻¹ * (g * x * g⁻¹) * g := by group
        _ = 1 := by rw [← hk]; group
    rw [hx1, orderOf_one] at hx
    norm_num at hx

theorem eq_of_cube_add_one_mul_sub_one_eq {x y : ℕ} (hx : 1 ≤ x) (hy : 1 ≤ y)
    (h : (x ^ 3 + 1) * (x - 1) = (y ^ 3 + 1) * (y - 1)) : x = y := by
  by_contra hxy
  rcases Nat.lt_or_gt_of_ne hxy with hlt | hlt
  · have h1 : x ^ 3 + 1 < y ^ 3 + 1 := by
      have := Nat.pow_lt_pow_left hlt (by norm_num : (3 : ℕ) ≠ 0)
      omega
    have h2 : x - 1 < y - 1 := by omega
    have := Nat.mul_lt_mul'' h1 h2
    omega
  · have h1 : y ^ 3 + 1 < x ^ 3 + 1 := by
      have := Nat.pow_lt_pow_left hlt (by norm_num : (3 : ℕ) ≠ 0)
      omega
    have h2 : y - 1 < x - 1 := by omega
    have := Nat.mul_lt_mul'' h1 h2
    omega

theorem three_pow_odd_mod_eight (a : ℕ) : 3 ^ (2 * a + 1) % 8 = 3 := by
  rw [pow_succ, pow_mul, Nat.mul_mod, Nat.pow_mod]
  norm_num

variable {a : ℕ} {K : Type} [Field K] [Finite K] [CharP K ReeTag.G2.prime]

theorem card_torusIn (hK : Nat.card K = 3 ^ (2 * a + 1)) :
    Nat.card ((ReeTag.G2.reeFixedTorus K a).subgroupOf (ReeTag.G2.reeGamma K a)) =
      3 ^ (2 * a + 1) - 1 := by
  have hle : ReeTag.G2.reeFixedTorus K a ≤ ReeTag.G2.reeGamma K a :=
    ReeTag.reeFixedTorus_le_reeFixedBorel.trans ReeTag.reeFixedBorel_le_reeGamma
  rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hle).toEquiv]
  have hbij : Function.Bijective (fun s : Kˣ =>
      (⟨smallReeH a K s, smallReeH_mem hK s⟩ : ReeTag.G2.reeFixedTorus K a)) := by
    refine ⟨fun s s' h => smallReeH_injective (congrArg Subtype.val h), fun g => ?_⟩
    obtain ⟨s, hs⟩ := exists_smallReeH_eq g.2
    exact ⟨s, Subtype.ext hs⟩
  rw [← Nat.card_congr (Equiv.ofBijective _ hbij), Nat.card_units, hK]

theorem card_midXIn (hK : Nat.card K = 3 ^ (2 * a + 1)) {t : ReeTag.G2.reeGamma K a}
    (ht : (t : ModGL ReeTag.G2.tag K) = smallReeH a K (-1)) :
    Nat.card ((ReeTag.G2.reeFixedPosUnipotent K a).subgroupOf (ReeTag.G2.reeGamma K a) ⊓
      Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) :
        Subgroup (ReeTag.G2.reeGamma K a)) = 3 ^ (2 * a + 1) := by
  set X := (ReeTag.G2.reeFixedPosUnipotent K a).subgroupOf (ReeTag.G2.reeGamma K a) ⊓
    Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) with hX
  have hmem : ∀ b : K, midIn hK b ∈ X := by
    intro b
    refine Subgroup.mem_inf.2 ⟨Subgroup.mem_subgroupOf.2 (midIn_mem hK b), ?_⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    apply Subtype.ext
    rw [Subgroup.coe_mul, Subgroup.coe_mul, midIn_val, ht]
    exact (smallReeU_commute_iff (a := a) hK 0 b 0).2 ⟨rfl, rfl⟩
  have hbij : Function.Bijective (fun b : K => (⟨midIn hK b, hmem b⟩ : X)) := by
    refine ⟨fun b b' h => ?_, fun g => ?_⟩
    · have h2 : midIn hK b = midIn hK b' := Subtype.mk.inj h
      have h1 : smallReeU a K 0 b 0 = smallReeU a K 0 b' 0 := by
        rw [← midIn_val hK, ← midIn_val hK, h2]
      exact (smallReeU_inj h1).2.1
    · obtain ⟨hgU, hgC⟩ := Subgroup.mem_inf.1 g.2
      obtain ⟨v, b, c, hvbc⟩ := exists_smallReeU_eq hK (Subgroup.mem_subgroupOf.1 hgU)
      have hcomm : smallReeU a K v b c * smallReeH a K (-1) =
          smallReeH a K (-1) * smallReeU a K v b c := by
        have h1 := congrArg Subtype.val (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hgC)
        rw [Subgroup.coe_mul, Subgroup.coe_mul, ht, ← hvbc] at h1
        exact h1
      obtain ⟨rfl, rfl⟩ := (smallReeU_commute_iff hK v b c).1 hcomm
      refine ⟨b, Subtype.ext (Subtype.ext ?_)⟩
      change ((midIn hK b : ReeTag.G2.reeGamma K a) : ModGL ReeTag.G2.tag K) = _
      rw [midIn_val]
      exact hvbc
  rw [← Nat.card_congr (Equiv.ofBijective _ hbij), hK]

theorem sq_eq_one_of_isPGroup_two (hK : Nat.card K = 3 ^ (2 * a + 1)) {w₀ : WeylGroup ReeTag.G2.tag}
    (hw₀ : ∀ w, (coxeterSystem ReeTag.G2.tag).length w ≤ (coxeterSystem ReeTag.G2.tag).length w₀)
    {P : Subgroup (ReeTag.G2.reeGamma K a)} (hP : IsPGroup 2 P) {p : ReeTag.G2.reeGamma K a}
    (hp : p ∈ P) : p ^ 2 = 1 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Finite (ModGL ReeTag.G2.tag K) := finite_modGL
  obtain ⟨hE, -, Q, hQ⟩ := smallRee_E8_sylow hK hw₀
  obtain ⟨R, hR⟩ := hP.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq (ReeTag.G2.reeGamma K a) R Q
  have hpQ : g * p * g⁻¹ ∈ (Q : Subgroup (ReeTag.G2.reeGamma K a)) := by
    rw [← hg, Sylow.coe_subgroup_smul, Subgroup.mem_pointwise_smul_iff_inv_smul_mem]
    simpa [MulAut.smul_def, MulAut.conj_symm_apply, mul_assoc] using hR hp
  rw [hQ] at hpQ
  have h2 := @elemPow_eq_one_of_isElementaryAbelian 2 _ _ _ hE _ hpQ
  have h3 : g * p ^ 2 * g⁻¹ = 1 := by
    rw [← conj_pow]
    exact h2
  calc p ^ 2 = g⁻¹ * (g * p ^ 2 * g⁻¹) * g := by group
    _ = 1 := by rw [h3]; group

section Orbit

variable (hK : Nat.card K = 3 ^ (2 * a + 1)) {w₀ : WeylGroup ReeTag.G2.tag}
  (hw₀ : ∀ w, (coxeterSystem ReeTag.G2.tag).length w ≤ (coxeterSystem ReeTag.G2.tag).length w₀)
  {t : ReeTag.G2.reeGamma K a} (ht : (t : ModGL ReeTag.G2.tag K) = smallReeH a K (-1))
include hK hw₀ ht

omit hK in
theorem longestIn_mem_centralizer :
    longestIn a K hw₀ ∈ Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) := by
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  apply Subtype.ext
  rw [Subgroup.coe_mul, Subgroup.coe_mul, ht]
  exact canonicalRep_commute_smallReeH hw₀

omit hw₀ in
theorem torusIn_le_centralizer :
    (ReeTag.G2.reeFixedTorus K a).subgroupOf (ReeTag.G2.reeGamma K a) ≤
      Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) := by
  intro h hh
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  apply Subtype.ext
  rw [Subgroup.coe_mul, Subgroup.coe_mul, ht]
  exact (smallReeH_commute_of_mem hK (Subgroup.mem_subgroupOf.1 hh)).symm

omit hw₀ in
theorem midIn_mem_centralizer (b : K) :
    midIn hK b ∈ Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) := by
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  apply Subtype.ext
  rw [Subgroup.coe_mul, Subgroup.coe_mul, midIn_val, ht]
  exact (smallReeU_commute_iff (a := a) hK 0 b 0).2 ⟨rfl, rfl⟩

theorem fixed_subset_orbit {M : Subgroup (ReeTag.G2.reeGamma K a)}
    (hCM : Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) ≤ M) :
    {ω : ReeTag.G2.reeGamma K a ⧸
        (ReeTag.G2.reeFixedBorel K a).subgroupOf (ReeTag.G2.reeGamma K a) | t • ω = ω} ⊆
      MulAction.orbit M (basePt a K) := by
  intro ω hω
  rcases (torusInv_smul_eq_iff hK hw₀ ht ω).1 hω with rfl | ⟨b, rfl⟩
  · exact MulAction.mem_orbit_self _
  · have hm : midIn hK b * longestIn a K hw₀ ∈ M :=
      hCM (mul_mem (midIn_mem_centralizer hK ht b) (longestIn_mem_centralizer hw₀ ht))
    refine ⟨⟨_, hm⟩, ?_⟩
    change (midIn hK b * longestIn a K hw₀) • basePt a K = midIn hK b • oppPt a K hw₀
    rw [mul_smul, oppPt, basePt, MulAction.Quotient.smul_mk, smul_eq_mul, mul_one]

end Orbit

theorem isMulCommutative_of_sq_eq_one {G : Type*} [Group G] (h : ∀ g : G, g ^ 2 = 1) :
    IsMulCommutative G := by
  refine isMulCommutative_iff.mpr fun x y => ?_
  have hx : x⁻¹ = x := inv_eq_of_mul_eq_one_right (by rw [← sq, h])
  have hy : y⁻¹ = y := inv_eq_of_mul_eq_one_right (by rw [← sq, h])
  have hxy : (x * y)⁻¹ = x * y := inv_eq_of_mul_eq_one_right (by rw [← sq, h])
  calc x * y = (x * y)⁻¹ := hxy.symm
    _ = y⁻¹ * x⁻¹ := mul_inv_rev x y
    _ = y * x := by rw [hx, hy]

theorem orbit_size_cases {a q d j k m : ℕ} (ha : 1 ≤ a) (hq : q = 3 ^ (2 * a + 1))
    (hDM : (q - 1) * 3 ^ j * d = m) (hkm : m = q * (q ^ 2 - 1) * k)
    (hmΓ : m ∣ q ^ 3 * (q - 1) * (q ^ 3 + 1)) (hX : q ∣ d - 1) (hH : q - 1 ∣ d - (q + 1))
    (hqd : q + 1 ≤ d) : d = q + 1 ∨ d = q ^ 3 + 1 := by
  have hq27 : 27 ≤ q := by
    rw [hq]
    calc 27 = 3 ^ 3 := by norm_num
      _ ≤ 3 ^ (2 * a + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hq8 : q % 8 = 3 := hq ▸ three_pow_odd_mod_eight a
  have hq3 : q % 3 = 0 := by rw [hq, pow_succ, Nat.mul_mod_left]
  have hq1 : 0 < q - 1 := by omega
  have hsq : q ^ 2 - 1 = (q - 1) * (q + 1) := by
    have h1 : 1 ≤ q := by omega
    have h2 : 1 ≤ q ^ 2 := Nat.one_le_pow _ _ (by omega)
    zify [h1, h2]
    ring
  have hmain : 3 ^ j * d = q * (q + 1) * k := by
    have h1 : (q - 1) * 3 ^ j * d = q * ((q - 1) * (q + 1)) * k := by rw [hDM, hkm, hsq]
    apply Nat.eq_of_mul_eq_mul_left hq1
    calc (q - 1) * (3 ^ j * d) = (q - 1) * 3 ^ j * d := by ring
      _ = q * ((q - 1) * (q + 1)) * k := h1
      _ = (q - 1) * (q * (q + 1) * k) := by ring
  have hcop3 : Nat.Coprime (q + 1) 3 := by
    rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd Nat.prime_three]
    omega
  obtain ⟨e, he⟩ : q + 1 ∣ d := by
    have h1 : q + 1 ∣ 3 ^ j * d := ⟨q * k, by rw [hmain]; ring⟩
    exact (Nat.Coprime.pow_right j hcop3).dvd_of_dvd_mul_left h1
  have hek : 3 ^ j * e = q * k := by
    have h1 : 3 ^ j * ((q + 1) * e) = q * (q + 1) * k := by rw [← he]; exact hmain
    apply Nat.eq_of_mul_eq_mul_left (show 0 < q + 1 by omega)
    calc (q + 1) * (3 ^ j * e) = 3 ^ j * ((q + 1) * e) := by ring
      _ = q * (q + 1) * k := h1
      _ = (q + 1) * (q * k) := by ring
  have he1 : 1 ≤ e := by
    rcases Nat.eq_zero_or_pos e with h0 | h0
    · rw [he, h0, mul_zero] at hqd
      omega
    · exact h0
  set m₀ := (q - 1) / 2 with hm₀
  have hm₀2 : q - 1 = 2 * m₀ := by omega
  have hqe : q ∣ e - 1 := by
    have h1 : d - 1 = q * e + (e - 1) := by
      rw [he]
      have : (q + 1) * e = q * e + e := by ring
      omega
    rw [h1] at hX
    exact (Nat.dvd_add_right (dvd_mul_right q e)).1 hX
  have hq1e : m₀ ∣ e - 1 := by
    have h1 : d - (q + 1) = (q - 1) * (e - 1) + 2 * (e - 1) := by
      rw [he]
      have h2 : (q + 1) * e = (q + 1) * (e - 1) + (q + 1) := by
        have : e = (e - 1) + 1 := by omega
        conv_lhs => rw [this]
        ring
      have h3 : (q + 1) * (e - 1) = (q - 1) * (e - 1) + 2 * (e - 1) := by
        have : q + 1 = (q - 1) + 2 := by omega
        rw [this]
        ring
      omega
    rw [h1] at hH
    have h2 : q - 1 ∣ 2 * (e - 1) := (Nat.dvd_add_right (dvd_mul_right _ _)).1 hH
    rw [hm₀2] at h2
    exact Nat.dvd_of_mul_dvd_mul_left (by norm_num) h2
  have hcopq : Nat.Coprime q m₀ := by
    rw [hq]
    refine Nat.Coprime.pow_left _ ?_
    rw [Nat.Prime.coprime_iff_not_dvd Nat.prime_three]
    intro h3
    omega
  have hm0e : q * m₀ ∣ e - 1 := Nat.Coprime.mul_dvd_of_dvd_of_dvd hcopq hqe hq1e
  set N := q * (q - 1) + 1 with hNdef
  have hkN : k ∣ q ^ 2 * N := by
    rw [hkm] at hmΓ
    have h1 : q ^ 3 * (q - 1) * (q ^ 3 + 1) = q * (q ^ 2 - 1) * (q ^ 2 * N) := by
      rw [hsq, hNdef]
      have h2 : 1 ≤ q := by omega
      zify [h2]
      ring
    rw [h1] at hmΓ
    have hpos : 0 < q * (q ^ 2 - 1) := by
      rw [hsq]
      positivity
    exact (Nat.mul_dvd_mul_iff_left hpos).1 hmΓ
  have hcope3 : Nat.Coprime e 3 := by
    rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd Nat.prime_three]
    intro h3
    have h4 : 3 ∣ e - 1 := (Nat.dvd_of_mod_eq_zero hq3).trans hqe
    omega
  have hcopeq : Nat.Coprime e q := by
    rw [hq]
    exact Nat.Coprime.pow_right _ hcope3
  have heN : e ∣ N := by
    have h1 : e ∣ q * k := ⟨3 ^ j, by rw [← hek]; ring⟩
    have h2 : e ∣ k := hcopeq.dvd_of_dvd_mul_left h1
    exact (Nat.Coprime.pow_right 2 hcopeq).dvd_of_dvd_mul_left (h2.trans hkN)
  have hecases : e = 1 ∨ e = N := by
    by_cases he1' : e = 1
    · exact Or.inl he1'
    right
    obtain ⟨r, hr⟩ := hm0e
    have hr1 : 1 ≤ r := by
      rcases Nat.eq_zero_or_pos r with h0 | h0
      · rw [h0, mul_zero] at hr
        omega
      · exact h0
    have hbig : q * m₀ + 1 ≤ e := by
      have : q * m₀ ≤ q * m₀ * r := Nat.le_mul_of_pos_right _ hr1
      omega
    obtain ⟨f, hf⟩ := heN
    have hN2 : N = 2 * (q * m₀) + 1 := by
      rw [hNdef, hm₀2]
      ring
    rcases Nat.lt_or_ge f 2 with hf2 | hf2
    · interval_cases f
      · rw [mul_zero] at hf
        omega
      · rw [mul_one] at hf
        exact hf.symm
    · exfalso
      have : 2 * e ≤ e * f := by
        calc 2 * e = e * 2 := by ring
          _ ≤ e * f := Nat.mul_le_mul_left _ hf2
      omega
  rcases hecases with h | h
  · left
    rw [he, h, mul_one]
  · right
    rw [he, h, hNdef]
    have h2 : 1 ≤ q := by omega
    zify [h2]
    ring

section Overgroups

variable (hK : Nat.card K = 3 ^ (2 * a + 1)) {w₀ : WeylGroup ReeTag.G2.tag}
  (hw₀ : ∀ w, (coxeterSystem ReeTag.G2.tag).length w ≤ (coxeterSystem ReeTag.G2.tag).length w₀)
  {t : ReeTag.G2.reeGamma K a} (ht : (t : ModGL ReeTag.G2.tag K) = smallReeH a K (-1))

include hK hw₀ ht in
theorem card_centralizer_torusInv :
    Nat.card (Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a))) =
      3 ^ (2 * a + 1) * ((3 ^ (2 * a + 1)) ^ 2 - 1) := by
  have hmap : (Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a))).map
      (ReeTag.G2.reeGamma K a).subtype = smallReeInvCentralizer a K := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      refine Subgroup.mem_inf.2 ⟨y.2, ?_⟩
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have h1 := congrArg Subtype.val (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hy)
      rw [Subgroup.coe_mul, Subgroup.coe_mul, ht] at h1
      exact h1
    · intro hx
      obtain ⟨hxΓ, hxC⟩ := Subgroup.mem_inf.1 hx
      refine ⟨⟨x, hxΓ⟩, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 (Subtype.ext ?_), rfl⟩
      rw [Subgroup.coe_mul, Subgroup.coe_mul, ht]
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hxC
  rw [← Subgroup.card_map_of_injective (ReeTag.G2.reeGamma K a).subtype_injective, hmap,
    card_smallReeInvCentralizer hw₀ hK]

include hK ht in
theorem centralizer_torusInv_ne_top :
    Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) ≠ ⊤ := by
  intro h
  have hu : smallReeU a K 1 0 0 ∈ ReeTag.G2.reeGamma K a :=
    ReeTag.reeFixedPosUnipotent_le_reeGamma (smallReeU_mem hK 1 0 0)
  have hmem : (⟨_, hu⟩ : ReeTag.G2.reeGamma K a) ∈
      Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) := h ▸ Subgroup.mem_top _
  have h1 := congrArg Subtype.val (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hmem)
  rw [Subgroup.coe_mul, Subgroup.coe_mul, ht] at h1
  exact one_ne_zero ((smallReeU_commute_iff hK 1 0 0).1 h1).1

theorem card_stabilizer_mul_ncard_orbit (M : Subgroup (ReeTag.G2.reeGamma K a)) :
    Nat.card (MulAction.stabilizer M (basePt a K)) * (MulAction.orbit M (basePt a K)).ncard =
      Nat.card M := by
  rw [← MulAction.index_stabilizer]
  exact Subgroup.card_mul_index _

include hK hw₀ ht in
theorem exists_card_stabilizer_basePt {M : Subgroup (ReeTag.G2.reeGamma K a)}
    (hCM : Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) ≤ M) :
    ∃ j, Nat.card (MulAction.stabilizer M (basePt a K)) = (3 ^ (2 * a + 1) - 1) * 3 ^ j := by
  obtain ⟨-, -, -, -, -, -, -, -, hcardBorel, -⟩ := small_Ree_Borel_coset_Sylow_action a K hK w₀ hw₀
  set D := MulAction.stabilizer M (basePt a K) with hDdef
  have hDB : Nat.card D ∣ (3 ^ (2 * a + 1)) ^ 3 * (3 ^ (2 * a + 1) - 1) := by
    have hle : D.map M.subtype ≤
        (ReeTag.G2.reeFixedBorel K a).subgroupOf (ReeTag.G2.reeGamma K a) := by
      rintro _ ⟨m, hm, rfl⟩
      exact Subgroup.mem_subgroupOf.2 (mem_borel_of_smul_basePt (MulAction.mem_stabilizer_iff.1 hm))
    have h1 := Subgroup.card_dvd_of_le hle
    rw [Subgroup.card_map_of_injective M.subtype_injective] at h1
    rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe ReeTag.reeFixedBorel_le_reeGamma).toEquiv,
      hcardBorel] at h1
  have hHM : (ReeTag.G2.reeFixedTorus K a).subgroupOf (ReeTag.G2.reeGamma K a) ≤ M :=
    (torusIn_le_centralizer hK ht).trans hCM
  have hHD : 3 ^ (2 * a + 1) - 1 ∣ Nat.card D := by
    have hle : ((ReeTag.G2.reeFixedTorus K a).subgroupOf (ReeTag.G2.reeGamma K a)).subgroupOf M ≤
        D := by
      intro h hh
      rw [MulAction.mem_stabilizer_iff]
      exact smul_basePt_of_mem_borel (ReeTag.reeFixedTorus_le_reeFixedBorel
        (Subgroup.mem_subgroupOf.1 (Subgroup.mem_subgroupOf.1 hh)))
    have h1 := Subgroup.card_dvd_of_le hle
    rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hHM).toEquiv, card_torusIn hK] at h1
  have hq1 : 0 < 3 ^ (2 * a + 1) - 1 := by
    have : 3 ≤ 3 ^ (2 * a + 1) := Nat.le_self_pow (by omega) 3
    omega
  obtain ⟨r, hr⟩ := hHD
  have hr3 : r ∣ (3 ^ (2 * a + 1)) ^ 3 := by
    rw [hr, mul_comm ((3 ^ (2 * a + 1)) ^ 3)] at hDB
    exact (Nat.mul_dvd_mul_iff_left hq1).1 hDB
  rw [← pow_mul] at hr3
  obtain ⟨j, -, rfl⟩ := (Nat.dvd_prime_pow Nat.prime_three).1 hr3
  exact ⟨j, hr⟩

include hK hw₀ ht in
theorem dvd_ncard_orbit_sub_one {M : Subgroup (ReeTag.G2.reeGamma K a)}
    (hCM : Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) ≤ M) :
    3 ^ (2 * a + 1) ∣ (MulAction.orbit M (basePt a K)).ncard - 1 := by
  set Δ := MulAction.orbit M (basePt a K) with hΔdef
  have hΔfin : Δ.Finite := Set.toFinite _
  have hξΔ : basePt a K ∈ Δ := MulAction.mem_orbit_self _
  set X := (ReeTag.G2.reeFixedPosUnipotent K a).subgroupOf (ReeTag.G2.reeGamma K a) ⊓
    Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) with hXdef
  have hXM : X ≤ M := inf_le_right.trans hCM
  have h1 := card_dvd_ncard_of_free (G := X) (Δ.ncard - 1) (Δ \ {basePt a K})
    (Set.ncard_sdiff_singleton_of_mem hξΔ) (hΔfin.subset fun _ h => h.1)
    (fun x ω hω => by
      refine ⟨MulAction.mem_orbit_of_mem_orbit (⟨x, hXM x.2⟩ : M) hω.1, fun h => hω.2 ?_⟩
      have hxB : ((x : ReeTag.G2.reeGamma K a) : ModGL ReeTag.G2.tag K) ∈
          ReeTag.G2.reeFixedBorel K a :=
        ReeTag.reeFixedPosUnipotent_le_reeFixedBorel
          (Subgroup.mem_subgroupOf.1 (Subgroup.mem_inf.1 x.2).1)
      have h2 : (x : ReeTag.G2.reeGamma K a) • ω = basePt a K := h
      calc ω = (x : ReeTag.G2.reeGamma K a)⁻¹ • ((x : ReeTag.G2.reeGamma K a) • ω) := by
            rw [inv_smul_smul]
        _ = (x : ReeTag.G2.reeGamma K a)⁻¹ • basePt a K := by rw [h2]
        _ = basePt a K := smul_basePt_of_mem_borel (inv_mem hxB))
    (fun x ω hω h => by
      by_contra hx1
      exact hω.2 (eq_basePt_of_smul_eq hK hw₀
        (Subgroup.mem_subgroupOf.1 (Subgroup.mem_inf.1 x.2).1)
        (fun h' => hx1 (Subtype.ext h')) h))
  rwa [card_midXIn hK ht] at h1

include hK hw₀ ht in
theorem basePt_oppPt_mem_fixed :
    t • basePt a K = basePt a K ∧ t • oppPt a K hw₀ = oppPt a K hw₀ := by
  refine ⟨(torusInv_smul_eq_iff hK hw₀ ht _).2 (Or.inl rfl),
    (torusInv_smul_eq_iff hK hw₀ ht _).2 (Or.inr ⟨0, ?_⟩)⟩
  rw [show midIn hK (0 : K) = 1 from Subtype.ext smallReeCoord_zero, one_smul]

include hK hw₀ ht in
theorem dvd_ncard_orbit_sub_fixed {M : Subgroup (ReeTag.G2.reeGamma K a)}
    (hCM : Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) ≤ M) :
    3 ^ (2 * a + 1) - 1 ∣ (MulAction.orbit M (basePt a K)).ncard - (3 ^ (2 * a + 1) + 1) := by
  set Δ := MulAction.orbit M (basePt a K) with hΔdef
  have hΔfin : Δ.Finite := Set.toFinite _
  set Fix := {ω : ReeTag.G2.reeGamma K a ⧸
    (ReeTag.G2.reeFixedBorel K a).subgroupOf (ReeTag.G2.reeGamma K a) | t • ω = ω} with hFixdef
  have hFixΔ : Fix ⊆ Δ := fixed_subset_orbit hK hw₀ ht hCM
  have hFixcard : Fix.ncard = 3 ^ (2 * a + 1) + 1 := ncard_fixed_torusInv hK hw₀ ht
  obtain ⟨hξFix, hηFix⟩ := basePt_oppPt_mem_fixed hK hw₀ ht
  have hHM : (ReeTag.G2.reeFixedTorus K a).subgroupOf (ReeTag.G2.reeGamma K a) ≤ M :=
    (torusIn_le_centralizer hK ht).trans hCM
  have h1 := card_dvd_ncard_of_free
    (G := (ReeTag.G2.reeFixedTorus K a).subgroupOf (ReeTag.G2.reeGamma K a))
    (Δ.ncard - (3 ^ (2 * a + 1) + 1)) (Δ \ Fix)
    (by rw [Set.ncard_sdiff hFixΔ (hΔfin.subset hFixΔ), hFixcard])
    (hΔfin.subset fun _ h => h.1)
    (fun h ω hω => by
      refine ⟨MulAction.mem_orbit_of_mem_orbit (⟨h, hHM h.2⟩ : M) hω.1, fun hfix => hω.2 ?_⟩
      have hht : (h : ReeTag.G2.reeGamma K a) * t = t * h :=
        CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 (torusIn_le_centralizer hK ht h.2)
      have h2 : t • ((h : ReeTag.G2.reeGamma K a) • ω) = (h : ReeTag.G2.reeGamma K a) • ω := hfix
      rw [smul_smul, ← hht, mul_smul] at h2
      exact smul_left_cancel _ h2)
    (fun h ω hω hfix => by
      obtain ⟨s, hs⟩ := exists_smallReeH_eq (Subgroup.mem_subgroupOf.1 h.2)
      by_cases hs1 : s = 1
      · apply Subtype.ext
        apply Subtype.ext
        rw [← hs, hs1]
        exact smallReeH_one
      by_cases hs2 : s = -1
      · exfalso
        have hht : (h : ReeTag.G2.reeGamma K a) = t := Subtype.ext (by rw [← hs, hs2, ht])
        apply hω.2
        change t • ω = ω
        rw [← hht]
        exact hfix
      · exfalso
        rcases eq_basePt_or_eq_oppPt_of_torus_smul hK hw₀ hs1 hs2 hs.symm hfix with h0 | h0
        · exact hω.2 (h0 ▸ hξFix)
        · exact hω.2 (h0 ▸ hηFix))
  rwa [card_torusIn hK] at h1

include hK hw₀ ht in
theorem ncard_orbit_cases (ha : 1 ≤ a) {M : Subgroup (ReeTag.G2.reeGamma K a)}
    (hCM : Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) ≤ M) :
    (MulAction.orbit M (basePt a K)).ncard = 3 ^ (2 * a + 1) + 1 ∨
      (MulAction.orbit M (basePt a K)).ncard = (3 ^ (2 * a + 1)) ^ 3 + 1 := by
  obtain ⟨-, -, -, -, -, -, -, -, -, hcardΓ, -⟩ := small_Ree_Borel_coset_Sylow_action a K hK w₀ hw₀
  obtain ⟨j, hj⟩ := exists_card_stabilizer_basePt hK hw₀ ht hCM
  obtain ⟨k, hk⟩ := Subgroup.card_dvd_of_le hCM
  have hMΓ := Subgroup.card_subgroup_dvd_card M
  have hqd : 3 ^ (2 * a + 1) + 1 ≤ (MulAction.orbit M (basePt a K)).ncard := by
    rw [← ncard_fixed_torusInv hK hw₀ ht]
    exact Set.ncard_le_ncard (fixed_subset_orbit hK hw₀ ht hCM) (Set.toFinite _)
  rw [hcardΓ] at hMΓ
  exact orbit_size_cases (m := Nat.card M) (k := k) (j := j) ha rfl
    (by rw [← hj, card_stabilizer_mul_ncard_orbit])
    (by rw [hk, card_centralizer_torusInv hK hw₀ ht]) hMΓ
    (dvd_ncard_orbit_sub_one hK hw₀ ht hCM) (dvd_ncard_orbit_sub_fixed hK hw₀ ht hCM) hqd

end Overgroups

section Cases

variable (hK : Nat.card K = 3 ^ (2 * a + 1)) {w₀ : WeylGroup ReeTag.G2.tag}
  (hw₀ : ∀ w, (coxeterSystem ReeTag.G2.tag).length w ≤ (coxeterSystem ReeTag.G2.tag).length w₀)
  {t : ReeTag.G2.reeGamma K a} (ht : (t : ModGL ReeTag.G2.tag K) = smallReeH a K (-1))
include hK hw₀ ht

theorem le_centralizer_of_ncard_orbit {M : Subgroup (ReeTag.G2.reeGamma K a)}
    (hCM : Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) ≤ M)
    (hd : (MulAction.orbit M (basePt a K)).ncard = 3 ^ (2 * a + 1) + 1) :
    M ≤ Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) := by
  set Δ := MulAction.orbit M (basePt a K) with hΔdef
  set Fix := {ω : ReeTag.G2.reeGamma K a ⧸
    (ReeTag.G2.reeFixedBorel K a).subgroupOf (ReeTag.G2.reeGamma K a) | t • ω = ω} with hFixdef
  have hFixΔ : Fix ⊆ Δ := fixed_subset_orbit hK hw₀ ht hCM
  have hΔeq : Fix = Δ := Set.eq_of_subset_of_ncard_le hFixΔ
    (by rw [ncard_fixed_torusInv hK hw₀ ht, ← hd]) (Set.toFinite _)
  intro m hm
  have hfix : ∀ ω : ReeTag.G2.reeGamma K a ⧸
      (ReeTag.G2.reeFixedBorel K a).subgroupOf (ReeTag.G2.reeGamma K a),
      t • ω = ω → (m * t * m⁻¹) • ω = ω := by
    intro ω hω
    have h1 : m⁻¹ • ω ∈ Δ :=
      MulAction.mem_orbit_of_mem_orbit (⟨m⁻¹, inv_mem hm⟩ : M) (hFixΔ hω)
    rw [← hΔeq] at h1
    have h2 : t • (m⁻¹ • ω) = m⁻¹ • ω := h1
    rw [mul_smul, mul_smul, h2, smul_inv_smul]
  rcases eq_one_or_eq_of_forall_fixed hK hw₀ ht hfix with h | h
  · exfalso
    have h1 : t = 1 := by
      calc t = m⁻¹ * (m * t * m⁻¹) * m := by group
        _ = 1 := by rw [h]; group
    have h2 : (t : ModGL ReeTag.G2.tag K) = 1 := by rw [h1]; rfl
    rw [ht] at h2
    exact smallReeH_neg_one_ne_one h2
  · refine CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 ?_
    calc m * t = (m * t * m⁻¹) * m := by group
      _ = t * m := by rw [h]

theorem isConj_of_ncard_orbit {M : Subgroup (ReeTag.G2.reeGamma K a)}
    (hCM : Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) ≤ M)
    (hd : (MulAction.orbit M (basePt a K)).ncard = (3 ^ (2 * a + 1)) ^ 3 + 1) (y : M)
    (hy : orderOf y = 2) :
    IsConj (⟨t, hCM (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 rfl)⟩ : M) y := by
  obtain ⟨-, -, -, -, -, -, -, hcardΩ, -⟩ := small_Ree_Borel_coset_Sylow_action a K hK w₀ hw₀
  set Δ := MulAction.orbit M (basePt a K) with hΔdef
  have hΔuniv : Δ = Set.univ := by
    refine Set.eq_of_subset_of_ncard_le (Set.subset_univ _) ?_ (Set.toFinite _)
    rw [Set.ncard_univ, hcardΩ, ← hd]
  set tM : M := ⟨t, hCM (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 rfl)⟩ with htMdef
  obtain ⟨htξ, -⟩ := basePt_oppPt_mem_fixed hK hw₀ ht
  have htMD : tM ∈ MulAction.stabilizer M (basePt a K) := MulAction.mem_stabilizer_iff.2 htξ
  obtain ⟨j, hj⟩ := exists_card_stabilizer_basePt hK hw₀ ht hCM
  set q := 3 ^ (2 * a + 1) with hqdef
  have hq8 : q % 8 = 3 := three_pow_odd_mod_eight a
  set m₀ := (q - 1) / 2 with hm₀
  have hm₀2 : q - 1 = 2 * m₀ := by omega
  have hDodd : Odd (m₀ * 3 ^ j) := by
    refine Nat.odd_mul.2 ⟨?_, Odd.pow (by decide)⟩
    rw [Nat.odd_iff]
    omega
  have hD2 : Nat.card (MulAction.stabilizer M (basePt a K)) = 2 * (m₀ * 3 ^ j) := by
    rw [hj, hm₀2]
    ring
  obtain ⟨-, -, -, -, -, hfus⟩ := small_Ree_prime_field_involution_fusion a K hK w₀ hw₀
  have hy' : orderOf ((y : ReeTag.G2.reeGamma K a) : ModGL ReeTag.G2.tag K) = 2 := by
    rw [Subgroup.orderOf_coe, Subgroup.orderOf_coe, hy]
  obtain ⟨g, hgΓ, hg⟩ := hfus _ (y : ReeTag.G2.reeGamma K a).2 hy'
  set g' : ReeTag.G2.reeGamma K a := ⟨g, hgΓ⟩ with hg'def
  have hg' : g' * (y : ReeTag.G2.reeGamma K a) * g'⁻¹ = t := Subtype.ext (by
    rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, ht]
    exact hg)
  have hω : (y : ReeTag.G2.reeGamma K a) • (g'⁻¹ • basePt a K) = g'⁻¹ • basePt a K := by
    have e : (y : ReeTag.G2.reeGamma K a) = g'⁻¹ * t * g' := by rw [← hg']; group
    rw [e, mul_smul, mul_smul, smul_inv_smul, htξ]
  have hωΔ : g'⁻¹ • basePt a K ∈ Δ := hΔuniv ▸ Set.mem_univ _
  obtain ⟨m, hm0⟩ := hωΔ
  have hm : m • basePt a K = g'⁻¹ • basePt a K := hm0
  have hyD : m⁻¹ * y * m ∈ MulAction.stabilizer M (basePt a K) := by
    rw [MulAction.mem_stabilizer_iff, mul_smul, mul_smul, hm]
    change (m⁻¹ : M) • ((y : ReeTag.G2.reeGamma K a) • (g'⁻¹ • basePt a K)) = basePt a K
    rw [hω, ← hm, inv_smul_smul]
  have hyo : orderOf (m⁻¹ * y * m) = 2 := by
    have hsc : SemiconjBy m⁻¹ y (m⁻¹ * y * m) := by
      simp only [SemiconjBy]
      group
    rw [← SemiconjBy.orderOf_eq m⁻¹ hsc, hy]
  have hto : orderOf tM = 2 := by
    rw [htMdef, Subgroup.orderOf_mk]
    have h1 : orderOf (t : ModGL ReeTag.G2.tag K) = 2 := by
      rw [ht]
      exact (Subgroup.orderOf_mk _ _).symm.trans (orderOf_smallReeH_neg_one hK)
    rwa [Subgroup.orderOf_coe] at h1
  have hc := isConj_of_orderOf_eq_two hDodd hD2 (x := ⟨tM, htMD⟩) (y := ⟨m⁻¹ * y * m, hyD⟩)
    (by rw [Subgroup.orderOf_mk]; exact hto) (by rw [Subgroup.orderOf_mk]; exact hyo)
  obtain ⟨c, hc⟩ := isConj_iff.mp hc
  have hc' := congrArg Subtype.val hc
  simp only [Subgroup.coe_mul, Subgroup.coe_inv] at hc'
  refine isConj_iff.mpr ⟨m * c, ?_⟩
  calc m * c * tM * (m * c)⁻¹ = m * ((c : M) * tM * (c : M)⁻¹) * m⁻¹ := by group
    _ = m * (m⁻¹ * y * m) * m⁻¹ := by rw [hc']
    _ = y := by group

end Cases

section Final

variable (hK : Nat.card K = 3 ^ (2 * a + 1)) {w₀ : WeylGroup ReeTag.G2.tag}
  (hw₀ : ∀ w, (coxeterSystem ReeTag.G2.tag).length w ≤ (coxeterSystem ReeTag.G2.tag).length w₀)
  {t : ReeTag.G2.reeGamma K a} (ht : (t : ModGL ReeTag.G2.tag K) = smallReeH a K (-1))

include hK hw₀ ht in
theorem index_ne_two_of_isConj {M : Subgroup (ReeTag.G2.reeGamma K a)}
    (hCM : Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a)) ≤ M)
    (hconj : ∀ y : M, orderOf y = 2 →
      IsConj (⟨t, hCM (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 rfl)⟩ : M) y)
    (N : Subgroup M) : N.index ≠ 2 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set tM : M := ⟨t, hCM (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 rfl)⟩ with htMdef
  intro hN
  have hNn : N.Normal := Subgroup.normal_of_index_eq_two hN
  have hNM : Nat.card N * 2 = Nat.card M := by rw [← hN]; exact N.card_mul_index
  have h8C : 8 ∣ Nat.card (Subgroup.centralizer ({t} : Set (ReeTag.G2.reeGamma K a))) := by
    rw [card_centralizer_torusInv hK hw₀ ht]
    refine Dvd.dvd.mul_left ?_ _
    have h1 : ((3 ^ (2 * a + 1)) ^ 2) % 8 = 1 := by
      rw [Nat.pow_mod, three_pow_odd_mod_eight a]
    have h2 : 1 ≤ (3 ^ (2 * a + 1)) ^ 2 := Nat.one_le_pow _ _ (by positivity)
    omega
  have h8M : 8 ∣ Nat.card M := h8C.trans (Subgroup.card_dvd_of_le hCM)
  have h2N : 2 ∣ Nat.card N := by omega
  obtain ⟨z, hz⟩ := exists_prime_orderOf_dvd_card' 2 h2N
  have hzM : orderOf (z : M) = 2 := by rw [Subgroup.orderOf_coe, hz]
  have htN : tM ∈ N := by
    obtain ⟨c, hc⟩ := isConj_iff.mp (hconj _ hzM)
    have h1 : tM = c⁻¹ * (z : M) * c⁻¹⁻¹ := by rw [← hc]; group
    rw [h1]
    exact hNn.conj_mem _ z.2 c⁻¹
  obtain ⟨P⟩ : Nonempty (Sylow 2 M) := inferInstance
  have hPN : ¬ (P : Subgroup M) ≤ N := by
    intro hle
    have h1 := Subgroup.card_dvd_of_le hle
    rw [P.card_eq_multiplicity] at h1
    have h3 : 2 ^ ((Nat.card M).factorization 2 + 1) ∣ Nat.card M := by
      rw [pow_succ]
      calc 2 ^ (Nat.card M).factorization 2 * 2 ∣ Nat.card N * 2 := Nat.mul_dvd_mul_right h1 2
        _ = Nat.card M := hNM
    exact Nat.pow_succ_factorization_not_dvd Nat.card_pos.ne' Nat.prime_two h3
  obtain ⟨p, hpP, hpN⟩ := Set.not_subset.mp hPN
  have hp2 : p ^ 2 = 1 := by
    have hPΓ : IsPGroup 2 ((P : Subgroup M).map M.subtype) := P.isPGroup.map _
    have h1 := sq_eq_one_of_isPGroup_two hK hw₀ hPΓ ⟨p, hpP, rfl⟩
    exact Subtype.ext (by rw [Subgroup.coe_pow]; exact h1)
  have hp1 : p ≠ 1 := fun h => hpN (h ▸ N.one_mem)
  have hpo : orderOf p = 2 := orderOf_eq_prime hp2 hp1
  obtain ⟨c, hc⟩ := isConj_iff.mp (hconj p hpo)
  exact hpN (hc ▸ hNn.conj_mem tM htN c)

end Final

theorem eq_top_of_ncard_orbit (ha : 1 ≤ a) (hK : Nat.card K = 3 ^ (2 * a + 1))
    {M : Subgroup (ReeTag.G2.reeGamma K a)}
    (hCM : Subgroup.centralizer ({(smallReeJTHyp ha hK).t} : Set (ReeTag.G2.reeGamma K a)) ≤ M)
    (hd : (MulAction.orbit M (basePt a K)).ncard = (3 ^ (2 * a + 1)) ^ 3 + 1) : M = ⊤ := by
  obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element ReeTag.G2.tag
  have : Finite (ModGL ReeTag.G2.tag K) := finite_modGL
  set J := smallReeJTHyp ha hK with hJ
  have ht : (J.t : ModGL ReeTag.G2.tag K) = smallReeH a K (-1) := rfl
  set tM : M := ⟨J.t, hCM (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 rfl)⟩ with htMdef
  have hconj := isConj_of_ncard_orbit hK hw₀ ht hCM hd
  have hidx := index_ne_two_of_isConj hK hw₀ ht hCM hconj
  have hFM : J.F ≤ M := J.le_centralizer.trans hCM
  have habel : CFSG.Walter.HasAbelianSylowTwo M := by
    intro P
    apply isMulCommutative_of_sq_eq_one
    intro x
    have hPΓ : IsPGroup 2 ((P : Subgroup M).map M.subtype) := P.isPGroup.map _
    have h1 := sq_eq_one_of_isPGroup_two hK hw₀ hPΓ ⟨(x : M), x.2, rfl⟩
    exact Subtype.ext (Subtype.ext (by
      rw [Subgroup.coe_pow, Subgroup.coe_pow, OneMemClass.coe_one, OneMemClass.coe_one]
      exact h1))
  have hcentM : Subgroup.centralizer ({tM} : Set M) = Subgroup.zpowers tM ⊔ J.F.subgroupOf M := by
    apply Subgroup.map_injective M.subtype_injective
    rw [Subgroup.map_sup, MonoidHom.map_zpowers, Subgroup.subgroupOf_map_subtype,
      inf_of_le_left hFM]
    change _ = Subgroup.zpowers J.t ⊔ J.F
    rw [← J.centralizer_eq]
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2
        (congrArg Subtype.val (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hy))
    · intro hx
      refine ⟨⟨x, hCM hx⟩, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 (Subtype.ext ?_), rfl⟩
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hx
  let JM : CFSG.Walter.JT.JTHyp M :=
    { p := 3
      f := 2 * a + 1
      five_lt := J.five_lt
      abelian_sylow := habel
      index_ne_two := hidx
      t := tM
      orderOf_t := by rw [htMdef, Subgroup.orderOf_mk]; exact J.orderOf_t
      F := J.F.subgroupOf M
      le_centralizer := by
        intro x hx
        refine CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 (Subtype.ext ?_)
        exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1
          (J.le_centralizer (Subgroup.mem_subgroupOf.1 hx))
      t_not_mem := fun h => J.t_not_mem (Subgroup.mem_subgroupOf.1 h)
      centralizer_eq := hcentM
      iso := (Subgroup.subgroupOfEquivOfLe hFM).trans J.iso }
  obtain ⟨-, -, -, -, ⟨hR⟩⟩ := JM.jt_theoremA_of_ne_two (show (3 : ℕ) ≠ 2 by decide)
  obtain ⟨⟨k', hk'1, hq'⟩, hcardM⟩ := CFSG.Walter.Ward.ward_order hR
  obtain ⟨-, -, -, -, -, -, -, -, -, hcardΓ, -⟩ := small_Ree_Borel_coset_Sylow_action a K hK w₀ hw₀
  obtain ⟨j, hj⟩ := exists_card_stabilizer_basePt hK hw₀ ht hCM
  have hM1 : Nat.card M = (3 ^ (2 * a + 1)) ^ 3 * 0 + ((3 ^ (2 * a + 1)) ^ 3 + 1) *
      (3 ^ (2 * a + 1) - 1) * 3 ^ j := by
    rw [← card_stabilizer_mul_ncard_orbit M, hj, hd]
    ring
  set q := 3 ^ (2 * a + 1) with hqdef
  set q' := hR.q with hq'def
  have hq27 : 27 ≤ q := by
    calc 27 = 3 ^ 3 := by norm_num
      _ ≤ 3 ^ (2 * a + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hq'3 : 3 ≤ q' := by rw [hq']; exact Nat.le_self_pow (by omega) 3
  have hq3 : q % 3 = 0 := by rw [hqdef, pow_succ, Nat.mul_mod_left]
  have hq'm : q' % 3 = 0 := by rw [hq', pow_succ, Nat.mul_mod_left]
  have hA : Nat.Coprime ((q ^ 3 + 1) * (q - 1)) 3 := by
    rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd Nat.prime_three]
    intro h
    rcases (Nat.Prime.dvd_mul Nat.prime_three).1 h with h1 | h1
    · have : (q ^ 3) % 3 = 0 := by rw [Nat.pow_mod, hq3]
      omega
    · omega
  have hA' : Nat.Coprime ((q' ^ 3 + 1) * (q' - 1)) 3 := by
    rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd Nat.prime_three]
    intro h
    rcases (Nat.Prime.dvd_mul Nat.prime_three).1 h with h1 | h1
    · have : (q' ^ 3) % 3 = 0 := by rw [Nat.pow_mod, hq'm]
      omega
    · omega
  have heq : (q ^ 3 + 1) * (q - 1) * 3 ^ j = q' ^ 3 * ((q' ^ 3 + 1) * (q' - 1)) := by
    rw [← mul_assoc, ← hcardM, hM1]
    ring
  have hAA : (q ^ 3 + 1) * (q - 1) = (q' ^ 3 + 1) * (q' - 1) := by
    apply Nat.dvd_antisymm
    · have h1 : (q ^ 3 + 1) * (q - 1) ∣ q' ^ 3 * ((q' ^ 3 + 1) * (q' - 1)) :=
        ⟨3 ^ j, heq.symm⟩
      have h2 : Nat.Coprime ((q ^ 3 + 1) * (q - 1)) (q' ^ 3) := by
        have h3 : Nat.Coprime ((q ^ 3 + 1) * (q - 1)) q' := by
          rw [hq']
          exact Nat.Coprime.pow_right _ hA
        exact Nat.Coprime.pow_right 3 h3
      exact h2.dvd_of_dvd_mul_left h1
    · have h1 : (q' ^ 3 + 1) * (q' - 1) ∣ 3 ^ j * ((q ^ 3 + 1) * (q - 1)) :=
        ⟨q' ^ 3, by rw [mul_comm (3 ^ j), heq]; ring⟩
      exact (Nat.Coprime.pow_right j hA').dvd_of_dvd_mul_left h1
  have hqq : q = q' := eq_of_cube_add_one_mul_sub_one_eq (by omega) (by omega) hAA
  have h3j : 3 ^ j = q ^ 3 := by
    have hApos : 0 < (q ^ 3 + 1) * (q - 1) := Nat.mul_pos (by positivity) (by omega)
    rw [← hqq] at heq
    apply Nat.eq_of_mul_eq_mul_left hApos
    calc (q ^ 3 + 1) * (q - 1) * 3 ^ j = q ^ 3 * ((q ^ 3 + 1) * (q - 1)) := heq
      _ = (q ^ 3 + 1) * (q - 1) * q ^ 3 := by ring
  rw [← Subgroup.card_eq_iff_eq_top, hM1, h3j, hcardΓ]
  ring

theorem centralizer_torusInv_isCoatom (ha : 1 ≤ a) (hK : Nat.card K = 3 ^ (2 * a + 1)) :
    IsCoatom (Subgroup.centralizer
      ({(smallReeJTHyp ha hK).t} : Set (ReeTag.G2.reeGamma K a))) := by
  obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element ReeTag.G2.tag
  have ht : ((smallReeJTHyp ha hK).t : ModGL ReeTag.G2.tag K) = smallReeH a K (-1) := rfl
  refine ⟨centralizer_torusInv_ne_top hK ht, fun M hCM => ?_⟩
  rcases ncard_orbit_cases hK hw₀ ht ha hCM.le with hd | hd
  · exact absurd (le_centralizer_of_ncard_orbit hK hw₀ ht hCM.le hd) hCM.not_ge
  · exact eq_top_of_ncard_orbit ha hK hCM.le hd

end CFSG.ComponentClassification.LiteratureLocal.SmallRee
