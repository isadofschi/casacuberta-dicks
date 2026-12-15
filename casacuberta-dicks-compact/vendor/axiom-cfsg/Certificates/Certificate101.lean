/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate101.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourActionPredicates
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourActionWitnessesCore
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourCoverObstructions
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourNorm
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupCertificate
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChecks
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupData
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.LargeEvenClassification.RankTwoBinaryEndResidue
public import CFSG.LocalAnalysis.LargeEvenClassification.ResidualRing
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourAction
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Monotonicity.Lemmas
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
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open CFSG CFSG.LargeEvenClassification CFSG.LargeEvenClassification.Helpers

namespace CertificateChecks.Batch101

open CFSG CFSG.LargeEvenClassification CFSG.LargeEvenClassification.Helpers

set_option maxRecDepth 10000
set_option maxHeartbeats 8000000

private theorem c8FourActionRecord832_covered : c8FourActionCovered c8FourRecordData832 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨14, ?_⟩
  decide +kernel

private theorem c8FourActionRecord832_bounded : c8FourActionBounded c8FourRecordData832 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord833_covered : c8FourActionCovered c8FourRecordData833 := by
  apply Or.inr (Or.inr (Or.inr (Or.inr _)))
  refine ⟨51, ?_⟩
  decide +kernel

private theorem c8FourActionRecord833_bounded : c8FourActionBounded c8FourRecordData833 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord834_covered : c8FourActionCovered c8FourRecordData834 := by
  apply Or.inr (Or.inr (Or.inr (Or.inr _)))
  refine ⟨51, ?_⟩
  decide +kernel

private theorem c8FourActionRecord834_bounded : c8FourActionBounded c8FourRecordData834 := by
  decide +kernel

private theorem c8FourActionRecord835_covered : c8FourActionCovered c8FourRecordData835 := by
  apply Or.inr (Or.inr (Or.inr (Or.inr _)))
  refine ⟨51, ?_⟩
  decide +kernel

private theorem c8FourActionRecord835_bounded : c8FourActionBounded c8FourRecordData835 := by
  decide +kernel

private theorem c8FourActionRecord836_covered : c8FourActionCovered c8FourRecordData836 := by
  apply Or.inr (Or.inr (Or.inr (Or.inr _)))
  refine ⟨51, ?_⟩
  decide +kernel

private theorem c8FourActionRecord836_bounded : c8FourActionBounded c8FourRecordData836 := by
  decide +kernel

private theorem c8FourActionRecord837_covered : c8FourActionCovered c8FourRecordData837 := by
  apply Or.inr (Or.inr (Or.inr (Or.inr _)))
  refine ⟨51, ?_⟩
  decide +kernel

private theorem c8FourActionRecord837_bounded : c8FourActionBounded c8FourRecordData837 := by
  decide +kernel

private theorem c8FourActionRecord838_covered : c8FourActionCovered c8FourRecordData838 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨0, ?_⟩
  decide +kernel

private theorem c8FourActionRecord838_bounded : c8FourActionBounded c8FourRecordData838 := by
  decide +kernel

private theorem c8FourActionRecord839_covered : c8FourActionCovered c8FourRecordData839 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨15, ?_⟩
  decide +kernel

private theorem c8FourActionRecord839_bounded : c8FourActionBounded c8FourRecordData839 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord840_covered : c8FourActionCovered c8FourRecordData840 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨0, ?_⟩
  decide +kernel

private theorem c8FourActionRecord840_bounded : c8FourActionBounded c8FourRecordData840 := by
  decide +kernel

private theorem c8FourActionRecord841_covered : c8FourActionCovered c8FourRecordData841 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨3, ?_⟩
  decide +kernel

private theorem c8FourActionRecord841_bounded : c8FourActionBounded c8FourRecordData841 := by
  decide +kernel

private theorem c8FourActionRecord842_covered : c8FourActionCovered c8FourRecordData842 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨1, ?_⟩
  decide +kernel

private theorem c8FourActionRecord842_bounded : c8FourActionBounded c8FourRecordData842 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord843_covered : c8FourActionCovered c8FourRecordData843 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨5, ?_⟩
  decide +kernel

private theorem c8FourActionRecord843_bounded : c8FourActionBounded c8FourRecordData843 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord844_covered : c8FourActionCovered c8FourRecordData844 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨0, ?_⟩
  decide +kernel

private theorem c8FourActionRecord844_bounded : c8FourActionBounded c8FourRecordData844 := by
  decide +kernel

private theorem c8FourActionRecord845_covered : c8FourActionCovered c8FourRecordData845 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨5, ?_⟩
  decide +kernel

private theorem c8FourActionRecord845_bounded : c8FourActionBounded c8FourRecordData845 := by
  decide +kernel

private theorem c8FourActionRecord846_covered : c8FourActionCovered c8FourRecordData846 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨5, ?_⟩
  decide +kernel

private theorem c8FourActionRecord846_bounded : c8FourActionBounded c8FourRecordData846 := by
  decide +kernel

private theorem c8FourActionRecord847_covered : c8FourActionCovered c8FourRecordData847 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨0, ?_⟩
  decide +kernel

private theorem c8FourActionRecord847_bounded : c8FourActionBounded c8FourRecordData847 := by
  decide +kernel

private theorem c8FourActionRecord848_covered : c8FourActionCovered c8FourRecordData848 := by
  apply Or.inr (Or.inr (Or.inr (Or.inr _)))
  refine ⟨52, ?_⟩
  decide +kernel

private theorem c8FourActionRecord848_bounded : c8FourActionBounded c8FourRecordData848 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord849_covered : c8FourActionCovered c8FourRecordData849 := by
  apply Or.inl
  decide +kernel

private theorem c8FourActionRecord849_bounded : c8FourActionBounded c8FourRecordData849 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord850_covered : c8FourActionCovered c8FourRecordData850 := by
  apply Or.inr (Or.inr (Or.inr (Or.inr _)))
  refine ⟨52, ?_⟩
  decide +kernel

private theorem c8FourActionRecord850_bounded : c8FourActionBounded c8FourRecordData850 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord851_covered : c8FourActionCovered c8FourRecordData851 := by
  apply Or.inr (Or.inr (Or.inr (Or.inr _)))
  refine ⟨52, ?_⟩
  decide +kernel

private theorem c8FourActionRecord851_bounded : c8FourActionBounded c8FourRecordData851 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord852_covered : c8FourActionCovered c8FourRecordData852 := by
  apply Or.inl
  decide +kernel

private theorem c8FourActionRecord852_bounded : c8FourActionBounded c8FourRecordData852 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord853_covered : c8FourActionCovered c8FourRecordData853 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨16, ?_⟩
  decide +kernel

private theorem c8FourActionRecord853_bounded : c8FourActionBounded c8FourRecordData853 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord854_covered : c8FourActionCovered c8FourRecordData854 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨2, ?_⟩
  decide +kernel

private theorem c8FourActionRecord854_bounded : c8FourActionBounded c8FourRecordData854 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord855_covered : c8FourActionCovered c8FourRecordData855 := by
  apply Or.inr (Or.inl _)
  decide +kernel

private theorem c8FourActionRecord855_bounded : c8FourActionBounded c8FourRecordData855 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord856_covered : c8FourActionCovered c8FourRecordData856 := by
  apply Or.inr (Or.inl _)
  decide +kernel

private theorem c8FourActionRecord856_bounded : c8FourActionBounded c8FourRecordData856 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord857_covered : c8FourActionCovered c8FourRecordData857 := by
  apply Or.inl
  decide +kernel

private theorem c8FourActionRecord857_bounded : c8FourActionBounded c8FourRecordData857 := by
  decide +kernel

private theorem c8FourActionRecord858_covered : c8FourActionCovered c8FourRecordData858 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨1, ?_⟩
  decide +kernel

private theorem c8FourActionRecord858_bounded : c8FourActionBounded c8FourRecordData858 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord859_covered : c8FourActionCovered c8FourRecordData859 := by
  apply Or.inr (Or.inr (Or.inr (Or.inr _)))
  refine ⟨52, ?_⟩
  decide +kernel

private theorem c8FourActionRecord859_bounded : c8FourActionBounded c8FourRecordData859 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord860_covered : c8FourActionCovered c8FourRecordData860 := by
  apply Or.inr (Or.inr (Or.inr (Or.inr _)))
  refine ⟨52, ?_⟩
  decide +kernel

private theorem c8FourActionRecord860_bounded : c8FourActionBounded c8FourRecordData860 := by
  decide +kernel

private theorem c8FourActionRecord861_covered : c8FourActionCovered c8FourRecordData861 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨2, ?_⟩
  decide +kernel

private theorem c8FourActionRecord861_bounded : c8FourActionBounded c8FourRecordData861 := by
  decide +kernel

private theorem c8FourActionRecord862_covered : c8FourActionCovered c8FourRecordData862 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨1, ?_⟩
  decide +kernel

private theorem c8FourActionRecord862_bounded : c8FourActionBounded c8FourRecordData862 := by
  decide +kernel

private theorem c8FourActionRecord863_covered : c8FourActionCovered c8FourRecordData863 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨17, ?_⟩
  decide +kernel

private theorem c8FourActionRecord863_bounded : c8FourActionBounded c8FourRecordData863 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord864_covered : c8FourActionCovered c8FourRecordData864 := by
  apply Or.inl
  decide +kernel

private theorem c8FourActionRecord864_bounded : c8FourActionBounded c8FourRecordData864 := by
  decide +kernel

private theorem c8FourActionRecord865_covered : c8FourActionCovered c8FourRecordData865 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨1, ?_⟩
  decide +kernel

private theorem c8FourActionRecord865_bounded : c8FourActionBounded c8FourRecordData865 := by
  decide +kernel

private theorem c8FourActionRecord866_covered : c8FourActionCovered c8FourRecordData866 := by
  apply Or.inr (Or.inl _)
  decide +kernel

private theorem c8FourActionRecord866_bounded : c8FourActionBounded c8FourRecordData866 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord867_covered : c8FourActionCovered c8FourRecordData867 := by
  apply Or.inl
  decide +kernel

private theorem c8FourActionRecord867_bounded : c8FourActionBounded c8FourRecordData867 := by
  decide +kernel

private theorem c8FourActionRecord868_covered : c8FourActionCovered c8FourRecordData868 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨0, ?_⟩
  decide +kernel

private theorem c8FourActionRecord868_bounded : c8FourActionBounded c8FourRecordData868 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord869_covered : c8FourActionCovered c8FourRecordData869 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨0, ?_⟩
  decide +kernel

private theorem c8FourActionRecord869_bounded : c8FourActionBounded c8FourRecordData869 := by
  decide +kernel

private theorem c8FourActionRecord870_covered : c8FourActionCovered c8FourRecordData870 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨0, ?_⟩
  decide +kernel

private theorem c8FourActionRecord870_bounded : c8FourActionBounded c8FourRecordData870 := by
  decide +kernel

private theorem c8FourActionRecord871_covered : c8FourActionCovered c8FourRecordData871 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨0, ?_⟩
  decide +kernel

private theorem c8FourActionRecord871_bounded : c8FourActionBounded c8FourRecordData871 := by
  decide +kernel

private theorem c8FourActionRecord872_covered : c8FourActionCovered c8FourRecordData872 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨0, ?_⟩
  decide +kernel

private theorem c8FourActionRecord872_bounded : c8FourActionBounded c8FourRecordData872 := by
  decide +kernel

private theorem c8FourActionRecord873_covered : c8FourActionCovered c8FourRecordData873 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨3, ?_⟩
  decide +kernel

private theorem c8FourActionRecord873_bounded : c8FourActionBounded c8FourRecordData873 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord874_covered : c8FourActionCovered c8FourRecordData874 := by
  apply Or.inr (Or.inr (Or.inr (Or.inr _)))
  refine ⟨53, ?_⟩
  decide +kernel

private theorem c8FourActionRecord874_bounded : c8FourActionBounded c8FourRecordData874 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord875_covered : c8FourActionCovered c8FourRecordData875 := by
  apply Or.inl
  decide +kernel

private theorem c8FourActionRecord875_bounded : c8FourActionBounded c8FourRecordData875 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord876_covered : c8FourActionCovered c8FourRecordData876 := by
  apply Or.inr (Or.inl _)
  decide +kernel

private theorem c8FourActionRecord876_bounded : c8FourActionBounded c8FourRecordData876 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord877_covered : c8FourActionCovered c8FourRecordData877 := by
  apply Or.inl
  decide +kernel

private theorem c8FourActionRecord877_bounded : c8FourActionBounded c8FourRecordData877 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord878_covered : c8FourActionCovered c8FourRecordData878 := by
  apply Or.inr (Or.inl _)
  decide +kernel

private theorem c8FourActionRecord878_bounded : c8FourActionBounded c8FourRecordData878 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord879_covered : c8FourActionCovered c8FourRecordData879 := by
  apply Or.inr (Or.inr (Or.inr (Or.inr _)))
  refine ⟨53, ?_⟩
  decide +kernel

private theorem c8FourActionRecord879_bounded : c8FourActionBounded c8FourRecordData879 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord880_covered : c8FourActionCovered c8FourRecordData880 := by
  apply Or.inl
  decide +kernel

private theorem c8FourActionRecord880_bounded : c8FourActionBounded c8FourRecordData880 := by
  decide +kernel

private theorem c8FourActionRecord881_covered : c8FourActionCovered c8FourRecordData881 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨18, ?_⟩
  decide +kernel

private theorem c8FourActionRecord881_bounded : c8FourActionBounded c8FourRecordData881 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord882_covered : c8FourActionCovered c8FourRecordData882 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨1, ?_⟩
  decide +kernel

private theorem c8FourActionRecord882_bounded : c8FourActionBounded c8FourRecordData882 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord883_covered : c8FourActionCovered c8FourRecordData883 := by
  apply Or.inr (Or.inl _)
  decide +kernel

private theorem c8FourActionRecord883_bounded : c8FourActionBounded c8FourRecordData883 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord884_covered : c8FourActionCovered c8FourRecordData884 := by
  apply Or.inl
  decide +kernel

private theorem c8FourActionRecord884_bounded : c8FourActionBounded c8FourRecordData884 := by
  decide +kernel

private theorem c8FourActionRecord885_covered : c8FourActionCovered c8FourRecordData885 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨19, ?_⟩
  decide +kernel

private theorem c8FourActionRecord885_bounded : c8FourActionBounded c8FourRecordData885 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord886_covered : c8FourActionCovered c8FourRecordData886 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨0, ?_⟩
  decide +kernel

private theorem c8FourActionRecord886_bounded : c8FourActionBounded c8FourRecordData886 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord887_covered : c8FourActionCovered c8FourRecordData887 := by
  apply Or.inl
  decide +kernel

private theorem c8FourActionRecord887_bounded : c8FourActionBounded c8FourRecordData887 := by
  decide +kernel

private theorem c8FourActionRecord888_covered : c8FourActionCovered c8FourRecordData888 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨4, ?_⟩
  decide +kernel

private theorem c8FourActionRecord888_bounded : c8FourActionBounded c8FourRecordData888 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord889_covered : c8FourActionCovered c8FourRecordData889 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨0, ?_⟩
  decide +kernel

private theorem c8FourActionRecord889_bounded : c8FourActionBounded c8FourRecordData889 := by
  decide +kernel

private theorem c8FourActionRecord890_covered : c8FourActionCovered c8FourRecordData890 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨2, ?_⟩
  decide +kernel

private theorem c8FourActionRecord890_bounded : c8FourActionBounded c8FourRecordData890 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord891_covered : c8FourActionCovered c8FourRecordData891 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨1, ?_⟩
  decide +kernel

private theorem c8FourActionRecord891_bounded : c8FourActionBounded c8FourRecordData891 := by
  decide +kernel

private theorem c8FourActionRecord892_covered : c8FourActionCovered c8FourRecordData892 := by
  apply Or.inl
  decide +kernel

private theorem c8FourActionRecord892_bounded : c8FourActionBounded c8FourRecordData892 := by
  exact c8FourActionBounded_of_small _ (by decide +kernel)

private theorem c8FourActionRecord893_covered : c8FourActionCovered c8FourRecordData893 := by
  apply Or.inl
  decide +kernel

private theorem c8FourActionRecord893_bounded : c8FourActionBounded c8FourRecordData893 := by
  decide +kernel

private theorem c8FourActionRecord894_covered : c8FourActionCovered c8FourRecordData894 := by
  apply Or.inl
  decide +kernel

private theorem c8FourActionRecord894_bounded : c8FourActionBounded c8FourRecordData894 := by
  decide +kernel

private theorem c8FourActionRecord895_covered : c8FourActionCovered c8FourRecordData895 := by
  apply Or.inr (Or.inr (Or.inr (Or.inl _)))
  refine ⟨0, ?_⟩
  decide +kernel

private theorem c8FourActionRecord895_bounded : c8FourActionBounded c8FourRecordData895 := by
  decide +kernel

private theorem c8FourActionChunk13_covered (j : Fin 64) :
    c8FourActionCovered (c8FourRecordChunk13[j.val]!) := by
  fin_cases j
  · exact c8FourActionRecord832_covered
  · exact c8FourActionRecord833_covered
  · exact c8FourActionRecord834_covered
  · exact c8FourActionRecord835_covered
  · exact c8FourActionRecord836_covered
  · exact c8FourActionRecord837_covered
  · exact c8FourActionRecord838_covered
  · exact c8FourActionRecord839_covered
  · exact c8FourActionRecord840_covered
  · exact c8FourActionRecord841_covered
  · exact c8FourActionRecord842_covered
  · exact c8FourActionRecord843_covered
  · exact c8FourActionRecord844_covered
  · exact c8FourActionRecord845_covered
  · exact c8FourActionRecord846_covered
  · exact c8FourActionRecord847_covered
  · exact c8FourActionRecord848_covered
  · exact c8FourActionRecord849_covered
  · exact c8FourActionRecord850_covered
  · exact c8FourActionRecord851_covered
  · exact c8FourActionRecord852_covered
  · exact c8FourActionRecord853_covered
  · exact c8FourActionRecord854_covered
  · exact c8FourActionRecord855_covered
  · exact c8FourActionRecord856_covered
  · exact c8FourActionRecord857_covered
  · exact c8FourActionRecord858_covered
  · exact c8FourActionRecord859_covered
  · exact c8FourActionRecord860_covered
  · exact c8FourActionRecord861_covered
  · exact c8FourActionRecord862_covered
  · exact c8FourActionRecord863_covered
  · exact c8FourActionRecord864_covered
  · exact c8FourActionRecord865_covered
  · exact c8FourActionRecord866_covered
  · exact c8FourActionRecord867_covered
  · exact c8FourActionRecord868_covered
  · exact c8FourActionRecord869_covered
  · exact c8FourActionRecord870_covered
  · exact c8FourActionRecord871_covered
  · exact c8FourActionRecord872_covered
  · exact c8FourActionRecord873_covered
  · exact c8FourActionRecord874_covered
  · exact c8FourActionRecord875_covered
  · exact c8FourActionRecord876_covered
  · exact c8FourActionRecord877_covered
  · exact c8FourActionRecord878_covered
  · exact c8FourActionRecord879_covered
  · exact c8FourActionRecord880_covered
  · exact c8FourActionRecord881_covered
  · exact c8FourActionRecord882_covered
  · exact c8FourActionRecord883_covered
  · exact c8FourActionRecord884_covered
  · exact c8FourActionRecord885_covered
  · exact c8FourActionRecord886_covered
  · exact c8FourActionRecord887_covered
  · exact c8FourActionRecord888_covered
  · exact c8FourActionRecord889_covered
  · exact c8FourActionRecord890_covered
  · exact c8FourActionRecord891_covered
  · exact c8FourActionRecord892_covered
  · exact c8FourActionRecord893_covered
  · exact c8FourActionRecord894_covered
  · exact c8FourActionRecord895_covered

private theorem c8FourActionChunk13_bounded (j : Fin 64) :
    c8FourActionBounded (c8FourRecordChunk13[j.val]!) := by
  fin_cases j
  · exact c8FourActionRecord832_bounded
  · exact c8FourActionRecord833_bounded
  · exact c8FourActionRecord834_bounded
  · exact c8FourActionRecord835_bounded
  · exact c8FourActionRecord836_bounded
  · exact c8FourActionRecord837_bounded
  · exact c8FourActionRecord838_bounded
  · exact c8FourActionRecord839_bounded
  · exact c8FourActionRecord840_bounded
  · exact c8FourActionRecord841_bounded
  · exact c8FourActionRecord842_bounded
  · exact c8FourActionRecord843_bounded
  · exact c8FourActionRecord844_bounded
  · exact c8FourActionRecord845_bounded
  · exact c8FourActionRecord846_bounded
  · exact c8FourActionRecord847_bounded
  · exact c8FourActionRecord848_bounded
  · exact c8FourActionRecord849_bounded
  · exact c8FourActionRecord850_bounded
  · exact c8FourActionRecord851_bounded
  · exact c8FourActionRecord852_bounded
  · exact c8FourActionRecord853_bounded
  · exact c8FourActionRecord854_bounded
  · exact c8FourActionRecord855_bounded
  · exact c8FourActionRecord856_bounded
  · exact c8FourActionRecord857_bounded
  · exact c8FourActionRecord858_bounded
  · exact c8FourActionRecord859_bounded
  · exact c8FourActionRecord860_bounded
  · exact c8FourActionRecord861_bounded
  · exact c8FourActionRecord862_bounded
  · exact c8FourActionRecord863_bounded
  · exact c8FourActionRecord864_bounded
  · exact c8FourActionRecord865_bounded
  · exact c8FourActionRecord866_bounded
  · exact c8FourActionRecord867_bounded
  · exact c8FourActionRecord868_bounded
  · exact c8FourActionRecord869_bounded
  · exact c8FourActionRecord870_bounded
  · exact c8FourActionRecord871_bounded
  · exact c8FourActionRecord872_bounded
  · exact c8FourActionRecord873_bounded
  · exact c8FourActionRecord874_bounded
  · exact c8FourActionRecord875_bounded
  · exact c8FourActionRecord876_bounded
  · exact c8FourActionRecord877_bounded
  · exact c8FourActionRecord878_bounded
  · exact c8FourActionRecord879_bounded
  · exact c8FourActionRecord880_bounded
  · exact c8FourActionRecord881_bounded
  · exact c8FourActionRecord882_bounded
  · exact c8FourActionRecord883_bounded
  · exact c8FourActionRecord884_bounded
  · exact c8FourActionRecord885_bounded
  · exact c8FourActionRecord886_bounded
  · exact c8FourActionRecord887_bounded
  · exact c8FourActionRecord888_bounded
  · exact c8FourActionRecord889_bounded
  · exact c8FourActionRecord890_bounded
  · exact c8FourActionRecord891_bounded
  · exact c8FourActionRecord892_bounded
  · exact c8FourActionRecord893_bounded
  · exact c8FourActionRecord894_bounded
  · exact c8FourActionRecord895_bounded

end CertificateChecks.Batch101

namespace Certificates

open CertificateChecks

open CFSG CFSG.LargeEvenClassification CFSG.LargeEvenClassification.Helpers in
theorem certificate101 : (c8FourActionCovered c8FourRecordData832)
    ∧ (c8FourActionBounded c8FourRecordData832)
    ∧ (c8FourActionCovered c8FourRecordData833)
    ∧ (c8FourActionBounded c8FourRecordData833)
    ∧ (c8FourActionCovered c8FourRecordData834)
    ∧ (c8FourActionBounded c8FourRecordData834)
    ∧ (c8FourActionCovered c8FourRecordData835)
    ∧ (c8FourActionBounded c8FourRecordData835)
    ∧ (c8FourActionCovered c8FourRecordData836)
    ∧ (c8FourActionBounded c8FourRecordData836)
    ∧ (c8FourActionCovered c8FourRecordData837)
    ∧ (c8FourActionBounded c8FourRecordData837)
    ∧ (c8FourActionCovered c8FourRecordData838)
    ∧ (c8FourActionBounded c8FourRecordData838)
    ∧ (c8FourActionCovered c8FourRecordData839)
    ∧ (c8FourActionBounded c8FourRecordData839)
    ∧ (c8FourActionCovered c8FourRecordData840)
    ∧ (c8FourActionBounded c8FourRecordData840)
    ∧ (c8FourActionCovered c8FourRecordData841)
    ∧ (c8FourActionBounded c8FourRecordData841)
    ∧ (c8FourActionCovered c8FourRecordData842)
    ∧ (c8FourActionBounded c8FourRecordData842)
    ∧ (c8FourActionCovered c8FourRecordData843)
    ∧ (c8FourActionBounded c8FourRecordData843)
    ∧ (c8FourActionCovered c8FourRecordData844)
    ∧ (c8FourActionBounded c8FourRecordData844)
    ∧ (c8FourActionCovered c8FourRecordData845)
    ∧ (c8FourActionBounded c8FourRecordData845)
    ∧ (c8FourActionCovered c8FourRecordData846)
    ∧ (c8FourActionBounded c8FourRecordData846)
    ∧ (c8FourActionCovered c8FourRecordData847)
    ∧ (c8FourActionBounded c8FourRecordData847)
    ∧ (c8FourActionCovered c8FourRecordData848)
    ∧ (c8FourActionBounded c8FourRecordData848)
    ∧ (c8FourActionCovered c8FourRecordData849)
    ∧ (c8FourActionBounded c8FourRecordData849)
    ∧ (c8FourActionCovered c8FourRecordData850)
    ∧ (c8FourActionBounded c8FourRecordData850)
    ∧ (c8FourActionCovered c8FourRecordData851)
    ∧ (c8FourActionBounded c8FourRecordData851)
    ∧ (c8FourActionCovered c8FourRecordData852)
    ∧ (c8FourActionBounded c8FourRecordData852)
    ∧ (c8FourActionCovered c8FourRecordData853)
    ∧ (c8FourActionBounded c8FourRecordData853)
    ∧ (c8FourActionCovered c8FourRecordData854)
    ∧ (c8FourActionBounded c8FourRecordData854)
    ∧ (c8FourActionCovered c8FourRecordData855)
    ∧ (c8FourActionBounded c8FourRecordData855)
    ∧ (c8FourActionCovered c8FourRecordData856)
    ∧ (c8FourActionBounded c8FourRecordData856)
    ∧ (c8FourActionCovered c8FourRecordData857)
    ∧ (c8FourActionBounded c8FourRecordData857)
    ∧ (c8FourActionCovered c8FourRecordData858)
    ∧ (c8FourActionBounded c8FourRecordData858)
    ∧ (c8FourActionCovered c8FourRecordData859)
    ∧ (c8FourActionBounded c8FourRecordData859)
    ∧ (c8FourActionCovered c8FourRecordData860)
    ∧ (c8FourActionBounded c8FourRecordData860)
    ∧ (c8FourActionCovered c8FourRecordData861)
    ∧ (c8FourActionBounded c8FourRecordData861)
    ∧ (c8FourActionCovered c8FourRecordData862)
    ∧ (c8FourActionBounded c8FourRecordData862)
    ∧ (c8FourActionCovered c8FourRecordData863)
    ∧ (c8FourActionBounded c8FourRecordData863)
    ∧ (c8FourActionCovered c8FourRecordData864)
    ∧ (c8FourActionBounded c8FourRecordData864)
    ∧ (c8FourActionCovered c8FourRecordData865)
    ∧ (c8FourActionBounded c8FourRecordData865)
    ∧ (c8FourActionCovered c8FourRecordData866)
    ∧ (c8FourActionBounded c8FourRecordData866)
    ∧ (c8FourActionCovered c8FourRecordData867)
    ∧ (c8FourActionBounded c8FourRecordData867)
    ∧ (c8FourActionCovered c8FourRecordData868)
    ∧ (c8FourActionBounded c8FourRecordData868)
    ∧ (c8FourActionCovered c8FourRecordData869)
    ∧ (c8FourActionBounded c8FourRecordData869)
    ∧ (c8FourActionCovered c8FourRecordData870)
    ∧ (c8FourActionBounded c8FourRecordData870)
    ∧ (c8FourActionCovered c8FourRecordData871)
    ∧ (c8FourActionBounded c8FourRecordData871)
    ∧ (c8FourActionCovered c8FourRecordData872)
    ∧ (c8FourActionBounded c8FourRecordData872)
    ∧ (c8FourActionCovered c8FourRecordData873)
    ∧ (c8FourActionBounded c8FourRecordData873)
    ∧ (c8FourActionCovered c8FourRecordData874)
    ∧ (c8FourActionBounded c8FourRecordData874)
    ∧ (c8FourActionCovered c8FourRecordData875)
    ∧ (c8FourActionBounded c8FourRecordData875)
    ∧ (c8FourActionCovered c8FourRecordData876)
    ∧ (c8FourActionBounded c8FourRecordData876)
    ∧ (c8FourActionCovered c8FourRecordData877)
    ∧ (c8FourActionBounded c8FourRecordData877)
    ∧ (c8FourActionCovered c8FourRecordData878)
    ∧ (c8FourActionBounded c8FourRecordData878)
    ∧ (c8FourActionCovered c8FourRecordData879)
    ∧ (c8FourActionBounded c8FourRecordData879)
    ∧ (c8FourActionCovered c8FourRecordData880)
    ∧ (c8FourActionBounded c8FourRecordData880)
    ∧ (c8FourActionCovered c8FourRecordData881)
    ∧ (c8FourActionBounded c8FourRecordData881)
    ∧ (c8FourActionCovered c8FourRecordData882)
    ∧ (c8FourActionBounded c8FourRecordData882)
    ∧ (c8FourActionCovered c8FourRecordData883)
    ∧ (c8FourActionBounded c8FourRecordData883)
    ∧ (c8FourActionCovered c8FourRecordData884)
    ∧ (c8FourActionBounded c8FourRecordData884)
    ∧ (c8FourActionCovered c8FourRecordData885)
    ∧ (c8FourActionBounded c8FourRecordData885)
    ∧ (c8FourActionCovered c8FourRecordData886)
    ∧ (c8FourActionBounded c8FourRecordData886)
    ∧ (c8FourActionCovered c8FourRecordData887)
    ∧ (c8FourActionBounded c8FourRecordData887)
    ∧ (c8FourActionCovered c8FourRecordData888)
    ∧ (c8FourActionBounded c8FourRecordData888)
    ∧ (c8FourActionCovered c8FourRecordData889)
    ∧ (c8FourActionBounded c8FourRecordData889)
    ∧ (c8FourActionCovered c8FourRecordData890)
    ∧ (c8FourActionBounded c8FourRecordData890)
    ∧ (c8FourActionCovered c8FourRecordData891)
    ∧ (c8FourActionBounded c8FourRecordData891)
    ∧ (c8FourActionCovered c8FourRecordData892)
    ∧ (c8FourActionBounded c8FourRecordData892)
    ∧ (c8FourActionCovered c8FourRecordData893)
    ∧ (c8FourActionBounded c8FourRecordData893)
    ∧ (c8FourActionCovered c8FourRecordData894)
    ∧ (c8FourActionBounded c8FourRecordData894)
    ∧ (c8FourActionCovered c8FourRecordData895)
    ∧ (c8FourActionBounded c8FourRecordData895) := by
  exact ⟨CertificateChecks.Batch101.c8FourActionRecord832_covered, CertificateChecks.Batch101.c8FourActionRecord832_bounded, CertificateChecks.Batch101.c8FourActionRecord833_covered, CertificateChecks.Batch101.c8FourActionRecord833_bounded, CertificateChecks.Batch101.c8FourActionRecord834_covered, CertificateChecks.Batch101.c8FourActionRecord834_bounded, CertificateChecks.Batch101.c8FourActionRecord835_covered, CertificateChecks.Batch101.c8FourActionRecord835_bounded, CertificateChecks.Batch101.c8FourActionRecord836_covered, CertificateChecks.Batch101.c8FourActionRecord836_bounded, CertificateChecks.Batch101.c8FourActionRecord837_covered, CertificateChecks.Batch101.c8FourActionRecord837_bounded, CertificateChecks.Batch101.c8FourActionRecord838_covered, CertificateChecks.Batch101.c8FourActionRecord838_bounded, CertificateChecks.Batch101.c8FourActionRecord839_covered, CertificateChecks.Batch101.c8FourActionRecord839_bounded, CertificateChecks.Batch101.c8FourActionRecord840_covered, CertificateChecks.Batch101.c8FourActionRecord840_bounded, CertificateChecks.Batch101.c8FourActionRecord841_covered, CertificateChecks.Batch101.c8FourActionRecord841_bounded, CertificateChecks.Batch101.c8FourActionRecord842_covered, CertificateChecks.Batch101.c8FourActionRecord842_bounded, CertificateChecks.Batch101.c8FourActionRecord843_covered, CertificateChecks.Batch101.c8FourActionRecord843_bounded, CertificateChecks.Batch101.c8FourActionRecord844_covered, CertificateChecks.Batch101.c8FourActionRecord844_bounded, CertificateChecks.Batch101.c8FourActionRecord845_covered, CertificateChecks.Batch101.c8FourActionRecord845_bounded, CertificateChecks.Batch101.c8FourActionRecord846_covered, CertificateChecks.Batch101.c8FourActionRecord846_bounded, CertificateChecks.Batch101.c8FourActionRecord847_covered, CertificateChecks.Batch101.c8FourActionRecord847_bounded, CertificateChecks.Batch101.c8FourActionRecord848_covered, CertificateChecks.Batch101.c8FourActionRecord848_bounded, CertificateChecks.Batch101.c8FourActionRecord849_covered, CertificateChecks.Batch101.c8FourActionRecord849_bounded, CertificateChecks.Batch101.c8FourActionRecord850_covered, CertificateChecks.Batch101.c8FourActionRecord850_bounded, CertificateChecks.Batch101.c8FourActionRecord851_covered, CertificateChecks.Batch101.c8FourActionRecord851_bounded, CertificateChecks.Batch101.c8FourActionRecord852_covered, CertificateChecks.Batch101.c8FourActionRecord852_bounded, CertificateChecks.Batch101.c8FourActionRecord853_covered, CertificateChecks.Batch101.c8FourActionRecord853_bounded, CertificateChecks.Batch101.c8FourActionRecord854_covered, CertificateChecks.Batch101.c8FourActionRecord854_bounded, CertificateChecks.Batch101.c8FourActionRecord855_covered, CertificateChecks.Batch101.c8FourActionRecord855_bounded, CertificateChecks.Batch101.c8FourActionRecord856_covered, CertificateChecks.Batch101.c8FourActionRecord856_bounded, CertificateChecks.Batch101.c8FourActionRecord857_covered, CertificateChecks.Batch101.c8FourActionRecord857_bounded, CertificateChecks.Batch101.c8FourActionRecord858_covered, CertificateChecks.Batch101.c8FourActionRecord858_bounded, CertificateChecks.Batch101.c8FourActionRecord859_covered, CertificateChecks.Batch101.c8FourActionRecord859_bounded, CertificateChecks.Batch101.c8FourActionRecord860_covered, CertificateChecks.Batch101.c8FourActionRecord860_bounded, CertificateChecks.Batch101.c8FourActionRecord861_covered, CertificateChecks.Batch101.c8FourActionRecord861_bounded, CertificateChecks.Batch101.c8FourActionRecord862_covered, CertificateChecks.Batch101.c8FourActionRecord862_bounded, CertificateChecks.Batch101.c8FourActionRecord863_covered, CertificateChecks.Batch101.c8FourActionRecord863_bounded, CertificateChecks.Batch101.c8FourActionRecord864_covered, CertificateChecks.Batch101.c8FourActionRecord864_bounded, CertificateChecks.Batch101.c8FourActionRecord865_covered, CertificateChecks.Batch101.c8FourActionRecord865_bounded, CertificateChecks.Batch101.c8FourActionRecord866_covered, CertificateChecks.Batch101.c8FourActionRecord866_bounded, CertificateChecks.Batch101.c8FourActionRecord867_covered, CertificateChecks.Batch101.c8FourActionRecord867_bounded, CertificateChecks.Batch101.c8FourActionRecord868_covered, CertificateChecks.Batch101.c8FourActionRecord868_bounded, CertificateChecks.Batch101.c8FourActionRecord869_covered, CertificateChecks.Batch101.c8FourActionRecord869_bounded, CertificateChecks.Batch101.c8FourActionRecord870_covered, CertificateChecks.Batch101.c8FourActionRecord870_bounded, CertificateChecks.Batch101.c8FourActionRecord871_covered, CertificateChecks.Batch101.c8FourActionRecord871_bounded, CertificateChecks.Batch101.c8FourActionRecord872_covered, CertificateChecks.Batch101.c8FourActionRecord872_bounded, CertificateChecks.Batch101.c8FourActionRecord873_covered, CertificateChecks.Batch101.c8FourActionRecord873_bounded, CertificateChecks.Batch101.c8FourActionRecord874_covered, CertificateChecks.Batch101.c8FourActionRecord874_bounded, CertificateChecks.Batch101.c8FourActionRecord875_covered, CertificateChecks.Batch101.c8FourActionRecord875_bounded, CertificateChecks.Batch101.c8FourActionRecord876_covered, CertificateChecks.Batch101.c8FourActionRecord876_bounded, CertificateChecks.Batch101.c8FourActionRecord877_covered, CertificateChecks.Batch101.c8FourActionRecord877_bounded, CertificateChecks.Batch101.c8FourActionRecord878_covered, CertificateChecks.Batch101.c8FourActionRecord878_bounded, CertificateChecks.Batch101.c8FourActionRecord879_covered, CertificateChecks.Batch101.c8FourActionRecord879_bounded, CertificateChecks.Batch101.c8FourActionRecord880_covered, CertificateChecks.Batch101.c8FourActionRecord880_bounded, CertificateChecks.Batch101.c8FourActionRecord881_covered, CertificateChecks.Batch101.c8FourActionRecord881_bounded, CertificateChecks.Batch101.c8FourActionRecord882_covered, CertificateChecks.Batch101.c8FourActionRecord882_bounded, CertificateChecks.Batch101.c8FourActionRecord883_covered, CertificateChecks.Batch101.c8FourActionRecord883_bounded, CertificateChecks.Batch101.c8FourActionRecord884_covered, CertificateChecks.Batch101.c8FourActionRecord884_bounded, CertificateChecks.Batch101.c8FourActionRecord885_covered, CertificateChecks.Batch101.c8FourActionRecord885_bounded, CertificateChecks.Batch101.c8FourActionRecord886_covered, CertificateChecks.Batch101.c8FourActionRecord886_bounded, CertificateChecks.Batch101.c8FourActionRecord887_covered, CertificateChecks.Batch101.c8FourActionRecord887_bounded, CertificateChecks.Batch101.c8FourActionRecord888_covered, CertificateChecks.Batch101.c8FourActionRecord888_bounded, CertificateChecks.Batch101.c8FourActionRecord889_covered, CertificateChecks.Batch101.c8FourActionRecord889_bounded, CertificateChecks.Batch101.c8FourActionRecord890_covered, CertificateChecks.Batch101.c8FourActionRecord890_bounded, CertificateChecks.Batch101.c8FourActionRecord891_covered, CertificateChecks.Batch101.c8FourActionRecord891_bounded, CertificateChecks.Batch101.c8FourActionRecord892_covered, CertificateChecks.Batch101.c8FourActionRecord892_bounded, CertificateChecks.Batch101.c8FourActionRecord893_covered, CertificateChecks.Batch101.c8FourActionRecord893_bounded, CertificateChecks.Batch101.c8FourActionRecord894_covered, CertificateChecks.Batch101.c8FourActionRecord894_bounded, CertificateChecks.Batch101.c8FourActionRecord895_covered, CertificateChecks.Batch101.c8FourActionRecord895_bounded⟩

end Certificates
