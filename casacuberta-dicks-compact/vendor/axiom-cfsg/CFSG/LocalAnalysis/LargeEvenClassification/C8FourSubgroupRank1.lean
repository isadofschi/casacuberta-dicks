/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/C8FourSubgroupRank1.lean`.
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
theorem c8FourRecordData64_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData64).card = 2 ^ 2 ∧
      c8FourRecordData64.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData65_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData65).card = 2 ^ 2 ∧
      c8FourRecordData65.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData66_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData66).card = 2 ^ 2 ∧
      c8FourRecordData66.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData67_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData67).card = 2 ^ 3 ∧
      c8FourRecordData67.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData68_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData68).card = 2 ^ 3 ∧
      c8FourRecordData68.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData69_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData69).card = 2 ^ 1 ∧
      c8FourRecordData69.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData70_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData70).card = 2 ^ 2 ∧
      c8FourRecordData70.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData71_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData71).card = 2 ^ 2 ∧
      c8FourRecordData71.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData72_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData72).card = 2 ^ 2 ∧
      c8FourRecordData72.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData73_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData73).card = 2 ^ 2 ∧
      c8FourRecordData73.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData74_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData74).card = 2 ^ 2 ∧
      c8FourRecordData74.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData75_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData75).card = 2 ^ 3 ∧
      c8FourRecordData75.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData76_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData76).card = 2 ^ 3 ∧
      c8FourRecordData76.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData77_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData77).card = 2 ^ 2 ∧
      c8FourRecordData77.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData78_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData78).card = 2 ^ 3 ∧
      c8FourRecordData78.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData79_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData79).card = 2 ^ 3 ∧
      c8FourRecordData79.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData80_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData80).card = 2 ^ 1 ∧
      c8FourRecordData80.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData81_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData81).card = 2 ^ 2 ∧
      c8FourRecordData81.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData82_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData82).card = 2 ^ 2 ∧
      c8FourRecordData82.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData83_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData83).card = 2 ^ 2 ∧
      c8FourRecordData83.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData84_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData84).card = 2 ^ 2 ∧
      c8FourRecordData84.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData85_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData85).card = 2 ^ 2 ∧
      c8FourRecordData85.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData86_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData86).card = 2 ^ 3 ∧
      c8FourRecordData86.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData87_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData87).card = 2 ^ 3 ∧
      c8FourRecordData87.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData88_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData88).card = 2 ^ 2 ∧
      c8FourRecordData88.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData89_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData89).card = 2 ^ 3 ∧
      c8FourRecordData89.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData90_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData90).card = 2 ^ 3 ∧
      c8FourRecordData90.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData91_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData91).card = 2 ^ 2 ∧
      c8FourRecordData91.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData92_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData92).card = 2 ^ 3 ∧
      c8FourRecordData92.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData93_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData93).card = 2 ^ 3 ∧
      c8FourRecordData93.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData94_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData94).card = 2 ^ 3 ∧
      c8FourRecordData94.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData95_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData95).card = 2 ^ 4 ∧
      c8FourRecordData95.generators.length = 4 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData96_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData96).card = 2 ^ 1 ∧
      c8FourRecordData96.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData97_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData97).card = 2 ^ 2 ∧
      c8FourRecordData97.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData98_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData98).card = 2 ^ 2 ∧
      c8FourRecordData98.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData99_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData99).card = 2 ^ 2 ∧
      c8FourRecordData99.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData100_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData100).card = 2 ^ 2 ∧
      c8FourRecordData100.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData101_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData101).card = 2 ^ 3 ∧
      c8FourRecordData101.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData102_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData102).card = 2 ^ 1 ∧
      c8FourRecordData102.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData103_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData103).card = 2 ^ 2 ∧
      c8FourRecordData103.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData104_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData104).card = 2 ^ 2 ∧
      c8FourRecordData104.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData105_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData105).card = 2 ^ 2 ∧
      c8FourRecordData105.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData106_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData106).card = 2 ^ 3 ∧
      c8FourRecordData106.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData107_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData107).card = 2 ^ 1 ∧
      c8FourRecordData107.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData108_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData108).card = 2 ^ 2 ∧
      c8FourRecordData108.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData109_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData109).card = 2 ^ 1 ∧
      c8FourRecordData109.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData110_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData110).card = 2 ^ 1 ∧
      c8FourRecordData110.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData111_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData111).card = 2 ^ 2 ∧
      c8FourRecordData111.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData112_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData112).card = 2 ^ 1 ∧
      c8FourRecordData112.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData113_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData113).card = 2 ^ 2 ∧
      c8FourRecordData113.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData114_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData114).card = 2 ^ 1 ∧
      c8FourRecordData114.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData115_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData115).card = 2 ^ 2 ∧
      c8FourRecordData115.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData116_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData116).card = 2 ^ 2 ∧
      c8FourRecordData116.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData117_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData117).card = 2 ^ 2 ∧
      c8FourRecordData117.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData118_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData118).card = 2 ^ 1 ∧
      c8FourRecordData118.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData119_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData119).card = 2 ^ 2 ∧
      c8FourRecordData119.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData120_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData120).card = 2 ^ 2 ∧
      c8FourRecordData120.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData121_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData121).card = 2 ^ 2 ∧
      c8FourRecordData121.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData122_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData122).card = 2 ^ 3 ∧
      c8FourRecordData122.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData123_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData123).card = 2 ^ 1 ∧
      c8FourRecordData123.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData124_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData124).card = 2 ^ 2 ∧
      c8FourRecordData124.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData125_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData125).card = 2 ^ 2 ∧
      c8FourRecordData125.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData126_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData126).card = 2 ^ 1 ∧
      c8FourRecordData126.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData127_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData127).card = 2 ^ 2 ∧
      c8FourRecordData127.generators.length = 2 := by
  decide +kernel

end CFSG.LargeEvenClassification.Helpers
