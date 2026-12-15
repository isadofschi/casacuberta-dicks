/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/C8FourSubgroupRanks.lean`.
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
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChecks
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChunk0
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChunk1
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChunk10
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChunk11
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChunk12
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChunk13
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChunk2
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChunk3
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChunk4
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChunk5
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChunk6
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChunk7
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChunk8
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChunk9
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroups
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniExact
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

theorem c8Four_all_rank_cards (i : Fin 896) :
    (c8FourRecordBinaryImages (c8FourRecord i)).card =
      2 ^ (c8FourRecord i).generators.length :=
  c8Four_record_property_of_chunks
    (fun r => (c8FourRecordBinaryImages r).card = 2 ^ r.generators.length)
    c8Four_chunk0_rank_cards
    c8Four_chunk1_rank_cards
    c8Four_chunk2_rank_cards
    c8Four_chunk3_rank_cards
    c8Four_chunk4_rank_cards
    c8Four_chunk5_rank_cards
    c8Four_chunk6_rank_cards
    c8Four_chunk7_rank_cards
    c8Four_chunk8_rank_cards
    c8Four_chunk9_rank_cards
    c8Four_chunk10_rank_cards
    c8Four_chunk11_rank_cards
    c8Four_chunk12_rank_cards
    c8Four_chunk13_rank_cards
    i

theorem c8Four_listed_rank (i : Fin 896) :
    pGeneratorRank 2 (c8FourListedSubgroup i) = (c8FourRecord i).generators.length := by
  apply le_antisymm
  · exact c8FourRecord_generator_rank_le (c8FourRecord i) (c8Four_all_records_valid i)
  · have h := c8FourRecord_rank_lower_bound (c8FourRecord i) (c8Four_all_records_valid i)
    rw [c8Four_all_rank_cards, Nat.log_pow (by decide : 1 < 2)] at h
    exact h

end CFSG.LargeEvenClassification.Helpers
