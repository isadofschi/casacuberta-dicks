/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/C8FourSubgroupRank12.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourRecordDataAudit
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupCertificate
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupData
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LargeEvenClassification.Helpers

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData768_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData768).card = 2 ^ 2 ∧
      c8FourRecordData768.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData769_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData769).card = 2 ^ 2 ∧
      c8FourRecordData769.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData770_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData770).card = 2 ^ 2 ∧
      c8FourRecordData770.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData771_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData771).card = 2 ^ 2 ∧
      c8FourRecordData771.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData772_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData772).card = 2 ^ 2 ∧
      c8FourRecordData772.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData773_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData773).card = 2 ^ 3 ∧
      c8FourRecordData773.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData774_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData774).card = 2 ^ 2 ∧
      c8FourRecordData774.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData775_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData775).card = 2 ^ 2 ∧
      c8FourRecordData775.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData776_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData776).card = 2 ^ 2 ∧
      c8FourRecordData776.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData777_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData777).card = 2 ^ 3 ∧
      c8FourRecordData777.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData778_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData778).card = 2 ^ 3 ∧
      c8FourRecordData778.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData779_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData779).card = 2 ^ 3 ∧
      c8FourRecordData779.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData780_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData780).card = 2 ^ 1 ∧
      c8FourRecordData780.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData781_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData781).card = 2 ^ 2 ∧
      c8FourRecordData781.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData782_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData782).card = 2 ^ 2 ∧
      c8FourRecordData782.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData783_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData783).card = 2 ^ 2 ∧
      c8FourRecordData783.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData784_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData784).card = 2 ^ 2 ∧
      c8FourRecordData784.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData785_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData785).card = 2 ^ 2 ∧
      c8FourRecordData785.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData786_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData786).card = 2 ^ 2 ∧
      c8FourRecordData786.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData787_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData787).card = 2 ^ 3 ∧
      c8FourRecordData787.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData788_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData788).card = 2 ^ 2 ∧
      c8FourRecordData788.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData789_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData789).card = 2 ^ 2 ∧
      c8FourRecordData789.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData790_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData790).card = 2 ^ 3 ∧
      c8FourRecordData790.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData791_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData791).card = 2 ^ 1 ∧
      c8FourRecordData791.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData792_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData792).card = 2 ^ 2 ∧
      c8FourRecordData792.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData793_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData793).card = 2 ^ 2 ∧
      c8FourRecordData793.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData794_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData794).card = 2 ^ 2 ∧
      c8FourRecordData794.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData795_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData795).card = 2 ^ 2 ∧
      c8FourRecordData795.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData796_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData796).card = 2 ^ 2 ∧
      c8FourRecordData796.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData797_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData797).card = 2 ^ 2 ∧
      c8FourRecordData797.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData798_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData798).card = 2 ^ 3 ∧
      c8FourRecordData798.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData799_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData799).card = 2 ^ 3 ∧
      c8FourRecordData799.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData800_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData800).card = 2 ^ 2 ∧
      c8FourRecordData800.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData801_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData801).card = 2 ^ 2 ∧
      c8FourRecordData801.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData802_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData802).card = 2 ^ 2 ∧
      c8FourRecordData802.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData803_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData803).card = 2 ^ 3 ∧
      c8FourRecordData803.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData804_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData804).card = 2 ^ 3 ∧
      c8FourRecordData804.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData805_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData805).card = 2 ^ 2 ∧
      c8FourRecordData805.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData806_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData806).card = 2 ^ 2 ∧
      c8FourRecordData806.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData807_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData807).card = 2 ^ 3 ∧
      c8FourRecordData807.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData808_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData808).card = 2 ^ 3 ∧
      c8FourRecordData808.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData809_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData809).card = 2 ^ 3 ∧
      c8FourRecordData809.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData810_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData810).card = 2 ^ 3 ∧
      c8FourRecordData810.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData811_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData811).card = 2 ^ 4 ∧
      c8FourRecordData811.generators.length = 4 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData812_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData812).card = 2 ^ 2 ∧
      c8FourRecordData812.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData813_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData813).card = 2 ^ 3 ∧
      c8FourRecordData813.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData814_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData814).card = 2 ^ 2 ∧
      c8FourRecordData814.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData815_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData815).card = 2 ^ 3 ∧
      c8FourRecordData815.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData816_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData816).card = 2 ^ 3 ∧
      c8FourRecordData816.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData817_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData817).card = 2 ^ 2 ∧
      c8FourRecordData817.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData818_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData818).card = 2 ^ 3 ∧
      c8FourRecordData818.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData819_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData819).card = 2 ^ 3 ∧
      c8FourRecordData819.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData820_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData820).card = 2 ^ 1 ∧
      c8FourRecordData820.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData821_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData821).card = 2 ^ 2 ∧
      c8FourRecordData821.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData822_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData822).card = 2 ^ 2 ∧
      c8FourRecordData822.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData823_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData823).card = 2 ^ 2 ∧
      c8FourRecordData823.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData824_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData824).card = 2 ^ 2 ∧
      c8FourRecordData824.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData825_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData825).card = 2 ^ 2 ∧
      c8FourRecordData825.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData826_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData826).card = 2 ^ 2 ∧
      c8FourRecordData826.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData827_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData827).card = 2 ^ 3 ∧
      c8FourRecordData827.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData828_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData828).card = 2 ^ 3 ∧
      c8FourRecordData828.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData829_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData829).card = 2 ^ 2 ∧
      c8FourRecordData829.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData830_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData830).card = 2 ^ 3 ∧
      c8FourRecordData830.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData831_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData831).card = 2 ^ 3 ∧
      c8FourRecordData831.generators.length = 3 := by
  decide +kernel

end CFSG.LargeEvenClassification.Helpers
