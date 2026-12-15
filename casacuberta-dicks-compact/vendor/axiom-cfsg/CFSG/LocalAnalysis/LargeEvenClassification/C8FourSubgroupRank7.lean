/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/C8FourSubgroupRank7.lean`.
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
theorem c8FourRecordData448_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData448).card = 2 ^ 2 ∧
      c8FourRecordData448.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData449_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData449).card = 2 ^ 2 ∧
      c8FourRecordData449.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData450_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData450).card = 2 ^ 2 ∧
      c8FourRecordData450.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData451_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData451).card = 2 ^ 3 ∧
      c8FourRecordData451.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData452_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData452).card = 2 ^ 3 ∧
      c8FourRecordData452.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData453_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData453).card = 2 ^ 3 ∧
      c8FourRecordData453.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData454_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData454).card = 2 ^ 3 ∧
      c8FourRecordData454.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData455_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData455).card = 2 ^ 2 ∧
      c8FourRecordData455.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData456_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData456).card = 2 ^ 3 ∧
      c8FourRecordData456.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData457_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData457).card = 2 ^ 3 ∧
      c8FourRecordData457.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData458_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData458).card = 2 ^ 3 ∧
      c8FourRecordData458.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData459_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData459).card = 2 ^ 3 ∧
      c8FourRecordData459.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData460_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData460).card = 2 ^ 2 ∧
      c8FourRecordData460.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData461_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData461).card = 2 ^ 3 ∧
      c8FourRecordData461.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData462_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData462).card = 2 ^ 2 ∧
      c8FourRecordData462.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData463_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData463).card = 2 ^ 2 ∧
      c8FourRecordData463.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData464_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData464).card = 2 ^ 3 ∧
      c8FourRecordData464.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData465_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData465).card = 2 ^ 3 ∧
      c8FourRecordData465.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData466_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData466).card = 2 ^ 3 ∧
      c8FourRecordData466.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData467_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData467).card = 2 ^ 3 ∧
      c8FourRecordData467.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData468_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData468).card = 2 ^ 2 ∧
      c8FourRecordData468.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData469_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData469).card = 2 ^ 3 ∧
      c8FourRecordData469.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData470_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData470).card = 2 ^ 3 ∧
      c8FourRecordData470.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData471_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData471).card = 2 ^ 3 ∧
      c8FourRecordData471.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData472_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData472).card = 2 ^ 3 ∧
      c8FourRecordData472.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData473_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData473).card = 2 ^ 2 ∧
      c8FourRecordData473.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData474_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData474).card = 2 ^ 2 ∧
      c8FourRecordData474.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData475_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData475).card = 2 ^ 3 ∧
      c8FourRecordData475.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData476_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData476).card = 2 ^ 3 ∧
      c8FourRecordData476.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData477_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData477).card = 2 ^ 2 ∧
      c8FourRecordData477.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData478_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData478).card = 2 ^ 2 ∧
      c8FourRecordData478.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData479_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData479).card = 2 ^ 2 ∧
      c8FourRecordData479.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData480_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData480).card = 2 ^ 3 ∧
      c8FourRecordData480.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData481_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData481).card = 2 ^ 3 ∧
      c8FourRecordData481.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData482_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData482).card = 2 ^ 3 ∧
      c8FourRecordData482.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData483_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData483).card = 2 ^ 3 ∧
      c8FourRecordData483.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData484_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData484).card = 2 ^ 3 ∧
      c8FourRecordData484.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData485_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData485).card = 2 ^ 4 ∧
      c8FourRecordData485.generators.length = 4 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData486_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData486).card = 2 ^ 4 ∧
      c8FourRecordData486.generators.length = 4 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData487_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData487).card = 2 ^ 3 ∧
      c8FourRecordData487.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData488_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData488).card = 2 ^ 3 ∧
      c8FourRecordData488.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData489_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData489).card = 2 ^ 4 ∧
      c8FourRecordData489.generators.length = 4 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData490_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData490).card = 2 ^ 4 ∧
      c8FourRecordData490.generators.length = 4 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData491_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData491).card = 2 ^ 1 ∧
      c8FourRecordData491.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData492_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData492).card = 2 ^ 2 ∧
      c8FourRecordData492.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData493_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData493).card = 2 ^ 2 ∧
      c8FourRecordData493.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData494_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData494).card = 2 ^ 2 ∧
      c8FourRecordData494.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData495_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData495).card = 2 ^ 2 ∧
      c8FourRecordData495.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData496_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData496).card = 2 ^ 2 ∧
      c8FourRecordData496.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData497_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData497).card = 2 ^ 3 ∧
      c8FourRecordData497.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData498_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData498).card = 2 ^ 3 ∧
      c8FourRecordData498.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData499_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData499).card = 2 ^ 1 ∧
      c8FourRecordData499.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData500_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData500).card = 2 ^ 2 ∧
      c8FourRecordData500.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData501_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData501).card = 2 ^ 2 ∧
      c8FourRecordData501.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData502_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData502).card = 2 ^ 2 ∧
      c8FourRecordData502.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData503_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData503).card = 2 ^ 2 ∧
      c8FourRecordData503.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData504_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData504).card = 2 ^ 2 ∧
      c8FourRecordData504.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData505_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData505).card = 2 ^ 3 ∧
      c8FourRecordData505.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData506_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData506).card = 2 ^ 3 ∧
      c8FourRecordData506.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData507_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData507).card = 2 ^ 1 ∧
      c8FourRecordData507.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData508_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData508).card = 2 ^ 2 ∧
      c8FourRecordData508.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData509_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData509).card = 2 ^ 2 ∧
      c8FourRecordData509.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData510_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData510).card = 2 ^ 2 ∧
      c8FourRecordData510.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData511_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData511).card = 2 ^ 2 ∧
      c8FourRecordData511.generators.length = 2 := by
  decide +kernel

end CFSG.LargeEvenClassification.Helpers
