/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/C8FourSubgroupRank3.lean`.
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
theorem c8FourRecordData192_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData192).card = 2 ^ 2 ∧
      c8FourRecordData192.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData193_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData193).card = 2 ^ 3 ∧
      c8FourRecordData193.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData194_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData194).card = 2 ^ 1 ∧
      c8FourRecordData194.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData195_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData195).card = 2 ^ 2 ∧
      c8FourRecordData195.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData196_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData196).card = 2 ^ 2 ∧
      c8FourRecordData196.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData197_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData197).card = 2 ^ 2 ∧
      c8FourRecordData197.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData198_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData198).card = 2 ^ 3 ∧
      c8FourRecordData198.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData199_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData199).card = 2 ^ 2 ∧
      c8FourRecordData199.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData200_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData200).card = 2 ^ 2 ∧
      c8FourRecordData200.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData201_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData201).card = 2 ^ 3 ∧
      c8FourRecordData201.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData202_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData202).card = 2 ^ 1 ∧
      c8FourRecordData202.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData203_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData203).card = 2 ^ 2 ∧
      c8FourRecordData203.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData204_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData204).card = 2 ^ 2 ∧
      c8FourRecordData204.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData205_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData205).card = 2 ^ 1 ∧
      c8FourRecordData205.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData206_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData206).card = 2 ^ 2 ∧
      c8FourRecordData206.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData207_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData207).card = 2 ^ 2 ∧
      c8FourRecordData207.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData208_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData208).card = 2 ^ 2 ∧
      c8FourRecordData208.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData209_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData209).card = 2 ^ 3 ∧
      c8FourRecordData209.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData210_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData210).card = 2 ^ 2 ∧
      c8FourRecordData210.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData211_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData211).card = 2 ^ 2 ∧
      c8FourRecordData211.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData212_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData212).card = 2 ^ 2 ∧
      c8FourRecordData212.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData213_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData213).card = 2 ^ 2 ∧
      c8FourRecordData213.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData214_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData214).card = 2 ^ 3 ∧
      c8FourRecordData214.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData215_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData215).card = 2 ^ 1 ∧
      c8FourRecordData215.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData216_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData216).card = 2 ^ 2 ∧
      c8FourRecordData216.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData217_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData217).card = 2 ^ 2 ∧
      c8FourRecordData217.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData218_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData218).card = 2 ^ 2 ∧
      c8FourRecordData218.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData219_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData219).card = 2 ^ 2 ∧
      c8FourRecordData219.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData220_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData220).card = 2 ^ 3 ∧
      c8FourRecordData220.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData221_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData221).card = 2 ^ 1 ∧
      c8FourRecordData221.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData222_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData222).card = 2 ^ 2 ∧
      c8FourRecordData222.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData223_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData223).card = 2 ^ 2 ∧
      c8FourRecordData223.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData224_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData224).card = 2 ^ 2 ∧
      c8FourRecordData224.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData225_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData225).card = 2 ^ 2 ∧
      c8FourRecordData225.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData226_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData226).card = 2 ^ 3 ∧
      c8FourRecordData226.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData227_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData227).card = 2 ^ 2 ∧
      c8FourRecordData227.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData228_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData228).card = 2 ^ 3 ∧
      c8FourRecordData228.generators.length = 3 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData229_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData229).card = 2 ^ 1 ∧
      c8FourRecordData229.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData230_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData230).card = 2 ^ 1 ∧
      c8FourRecordData230.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData231_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData231).card = 2 ^ 2 ∧
      c8FourRecordData231.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData232_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData232).card = 2 ^ 2 ∧
      c8FourRecordData232.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData233_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData233).card = 2 ^ 2 ∧
      c8FourRecordData233.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData234_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData234).card = 2 ^ 2 ∧
      c8FourRecordData234.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData235_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData235).card = 2 ^ 2 ∧
      c8FourRecordData235.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData236_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData236).card = 2 ^ 2 ∧
      c8FourRecordData236.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData237_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData237).card = 2 ^ 2 ∧
      c8FourRecordData237.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData238_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData238).card = 2 ^ 2 ∧
      c8FourRecordData238.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData239_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData239).card = 2 ^ 1 ∧
      c8FourRecordData239.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData240_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData240).card = 2 ^ 2 ∧
      c8FourRecordData240.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData241_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData241).card = 2 ^ 2 ∧
      c8FourRecordData241.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData242_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData242).card = 2 ^ 2 ∧
      c8FourRecordData242.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData243_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData243).card = 2 ^ 2 ∧
      c8FourRecordData243.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData244_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData244).card = 2 ^ 2 ∧
      c8FourRecordData244.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData245_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData245).card = 2 ^ 2 ∧
      c8FourRecordData245.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData246_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData246).card = 2 ^ 2 ∧
      c8FourRecordData246.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData247_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData247).card = 2 ^ 1 ∧
      c8FourRecordData247.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData248_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData248).card = 2 ^ 2 ∧
      c8FourRecordData248.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData249_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData249).card = 2 ^ 2 ∧
      c8FourRecordData249.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData250_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData250).card = 2 ^ 2 ∧
      c8FourRecordData250.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData251_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData251).card = 2 ^ 2 ∧
      c8FourRecordData251.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData252_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData252).card = 2 ^ 2 ∧
      c8FourRecordData252.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData253_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData253).card = 2 ^ 1 ∧
      c8FourRecordData253.generators.length = 1 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData254_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData254).card = 2 ^ 2 ∧
      c8FourRecordData254.generators.length = 2 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData255_rank_card :
    (c8FourRecordBinaryImages c8FourRecordData255).card = 2 ^ 2 ∧
      c8FourRecordData255.generators.length = 2 := by
  decide +kernel

end CFSG.LargeEvenClassification.Helpers
