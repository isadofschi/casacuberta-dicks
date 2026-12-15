/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/C8FourSubgroupValid10.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupCertificate
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupData
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupValidBool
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
theorem c8FourRecordData640_valid : c8FourRecordValid c8FourRecordData640 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData641_valid : c8FourRecordValid c8FourRecordData641 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData642_valid : c8FourRecordValid c8FourRecordData642 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData643_valid : c8FourRecordValid c8FourRecordData643 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData644_valid : c8FourRecordValid c8FourRecordData644 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData645_valid : c8FourRecordValid c8FourRecordData645 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData646_valid : c8FourRecordValid c8FourRecordData646 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData647_valid : c8FourRecordValid c8FourRecordData647 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData648_valid : c8FourRecordValid c8FourRecordData648 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData649_valid : c8FourRecordValid c8FourRecordData649 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData650_valid : c8FourRecordValid c8FourRecordData650 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData651_valid : c8FourRecordValid c8FourRecordData651 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData652_valid : c8FourRecordValid c8FourRecordData652 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData653_valid : c8FourRecordValid c8FourRecordData653 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData654_valid : c8FourRecordValid c8FourRecordData654 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData655_valid : c8FourRecordValid c8FourRecordData655 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData656_valid : c8FourRecordValid c8FourRecordData656 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData657_valid : c8FourRecordValid c8FourRecordData657 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData658_valid : c8FourRecordValid c8FourRecordData658 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData659_valid : c8FourRecordValid c8FourRecordData659 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData660_valid : c8FourRecordValid c8FourRecordData660 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData661_valid : c8FourRecordValid c8FourRecordData661 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData662_valid : c8FourRecordValid c8FourRecordData662 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData663_valid : c8FourRecordValid c8FourRecordData663 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData664_valid : c8FourRecordValid c8FourRecordData664 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData665_valid : c8FourRecordValid c8FourRecordData665 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData666_valid : c8FourRecordValid c8FourRecordData666 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData667_valid : c8FourRecordValid c8FourRecordData667 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData668_valid : c8FourRecordValid c8FourRecordData668 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData669_valid : c8FourRecordValid c8FourRecordData669 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData670_valid : c8FourRecordValid c8FourRecordData670 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData671_valid : c8FourRecordValid c8FourRecordData671 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData672_valid : c8FourRecordValid c8FourRecordData672 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData673_valid : c8FourRecordValid c8FourRecordData673 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData674_valid : c8FourRecordValid c8FourRecordData674 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData675_valid : c8FourRecordValid c8FourRecordData675 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData676_valid : c8FourRecordValid c8FourRecordData676 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData677_valid : c8FourRecordValid c8FourRecordData677 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData678_valid : c8FourRecordValid c8FourRecordData678 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData679_valid : c8FourRecordValid c8FourRecordData679 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData680_valid : c8FourRecordValid c8FourRecordData680 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData681_valid : c8FourRecordValid c8FourRecordData681 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData682_valid : c8FourRecordValid c8FourRecordData682 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData683_valid : c8FourRecordValid c8FourRecordData683 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData684_valid : c8FourRecordValid c8FourRecordData684 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData685_valid : c8FourRecordValid c8FourRecordData685 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData686_valid : c8FourRecordValid c8FourRecordData686 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData687_valid : c8FourRecordValid c8FourRecordData687 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData688_valid : c8FourRecordValid c8FourRecordData688 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData689_valid : c8FourRecordValid c8FourRecordData689 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData690_valid : c8FourRecordValid c8FourRecordData690 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData691_valid : c8FourRecordValid c8FourRecordData691 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData692_valid : c8FourRecordValid c8FourRecordData692 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData693_valid : c8FourRecordValid c8FourRecordData693 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData694_valid : c8FourRecordValid c8FourRecordData694 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData695_valid : c8FourRecordValid c8FourRecordData695 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData696_valid : c8FourRecordValid c8FourRecordData696 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData697_valid : c8FourRecordValid c8FourRecordData697 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData698_valid : c8FourRecordValid c8FourRecordData698 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData699_valid : c8FourRecordValid c8FourRecordData699 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData700_valid : c8FourRecordValid c8FourRecordData700 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData701_valid : c8FourRecordValid c8FourRecordData701 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData702_valid : c8FourRecordValid c8FourRecordData702 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
theorem c8FourRecordData703_valid : c8FourRecordValid c8FourRecordData703 :=
  c8K_valid _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

end CFSG.LargeEvenClassification.Helpers
