/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/C8FourFixedLines.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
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
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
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
public import Mathlib.Topology.Sheaves.Init

public section

namespace CFSG.LargeEvenClassification.Helpers


theorem binary_addSubgroup_card_two_finrank {V : Type*} [AddCommGroup V]
    [Module (ZMod 2) V] [Finite V] (L : AddSubgroup V)
    (hcard : Nat.card L = 2) :
    Module.finrank (ZMod 2) ((AddSubgroup.toZModSubmodule 2) L) = 1 := by
  have hcard' : Nat.card ((AddSubgroup.toZModSubmodule 2) L) = 2 := hcard
  have hpow := Module.natCard_eq_pow_finrank (K := ZMod 2) (V := (AddSubgroup.toZModSubmodule 2) L)
  have h : 2 ^ Module.finrank (ZMod 2) ((AddSubgroup.toZModSubmodule 2) L) = 2 ^ 1 := by
    rw [hcard', Nat.card_eq_fintype_card, ZMod.card] at hpow
    exact hpow.symm
  exact (Nat.pow_right_injective (by decide : 2 ≤ 2)) h

theorem binary_addSubgroup_distinct_lines {V : Type*} [AddCommGroup V]
    [Module (ZMod 2) V] [Finite V] (L M : AddSubgroup V)
    (hL : Nat.card L = 2) (hM : Nat.card M = 2) (hne : L ≠ M) :
    Module.finrank (ZMod 2) ((AddSubgroup.toZModSubmodule 2) L) = 1 ∧
    Module.finrank (ZMod 2) ((AddSubgroup.toZModSubmodule 2) M) = 1 ∧
    (AddSubgroup.toZModSubmodule 2) L ≠ (AddSubgroup.toZModSubmodule 2) M := by
  refine ⟨binary_addSubgroup_card_two_finrank L hL,
    binary_addSubgroup_card_two_finrank M hM, ?_⟩
  exact fun h => hne ((AddSubgroup.toZModSubmodule 2).injective h)

end CFSG.LargeEvenClassification.Helpers
