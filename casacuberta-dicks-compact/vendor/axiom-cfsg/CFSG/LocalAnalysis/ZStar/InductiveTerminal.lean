/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ZStar/InductiveTerminal.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.ZStar.TransferReduction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Std.Tactic.BVDecide.Normalize.Prop

public section

namespace CFSG

namespace ZStar.InductiveTerminal

open ZStar.TransferReduction

universe u

variable {G : Type u} [Group G] [Fintype G]

theorem zStar_of_commutator_terminal_with_ih
    (hterminal :
      ∀ {X : Type u} [Group X] [Fintype X] {x : X},
        Isolated x → x * x = 1 →
        (∀ H : Subgroup X, H.Normal → x ∈ H → H = ⊤) →
        (commutator X = ⊤ ∨ (commutator X).index = 2) →
        (∀ {Y : Type u} [Group Y] [Fintype Y] {y : Y},
          Nat.card Y < Nat.card X → Isolated y → y * y = 1 →
          ∃ N : Subgroup Y, N.Normal ∧ Odd (Nat.card N) ∧
            ∀ g : Y, g * y * g⁻¹ * y⁻¹ ∈ N) →
        ∃ N : Subgroup X, N.Normal ∧ Odd (Nat.card N) ∧
          ∀ g : X, g * x * g⁻¹ * x⁻¹ ∈ N)
    {t : G} (ht : Isolated t) (ht2 : t * t = 1) :
    ∃ N : Subgroup G, N.Normal ∧ Odd (Nat.card N) ∧
      ∀ g : G, g * t * g⁻¹ * t⁻¹ ∈ N := by
  let rec go (X : Type u) [Group X] [Fintype X] (x : X)
      (hx : Isolated x) (hx2 : x * x = 1) :
      ∃ N : Subgroup X, N.Normal ∧ Odd (Nat.card N) ∧
        ∀ g : X, g * x * g⁻¹ * x⁻¹ ∈ N := by
    classical
    by_cases hmin : ∀ H : Subgroup X, H.Normal → x ∈ H → H = ⊤
    · refine hterminal hx hx2 hmin
        (commutator_eq_top_or_index_eq_two_of_no_proper_normal_overgroup
          hx2 hmin) ?_
      intro Y _ _ y hYX hy hy2
      exact go Y y hy hy2
    · push Not at hmin
      obtain ⟨H, hHnormal, hxH, hHne⟩ := hmin
      let _ : H.Normal := hHnormal
      let xH : H := ⟨x, hxH⟩
      have hxH2 : xH * xH = 1 := by
        apply Subtype.ext
        exact hx2
      have hisolatedH : Isolated xH := by
        intro h hh
        apply Subtype.ext
        exact hx (h : X) (congrArg Subtype.val hh)
      have hcard : Nat.card H < Nat.card X := by
        have hle : Nat.card H ≤ Nat.card X := Subgroup.card_le_card_group H
        apply lt_of_le_of_ne hle
        intro heq
        exact hHne ((Subgroup.card_eq_iff_eq_top H).mp heq)
      obtain ⟨K, hKnormal, hKodd, hKcomm⟩ :=
        go H xH hisolatedH hxH2
      let KX : Subgroup X := Subgroup.map H.subtype K
      have hKXH : KX ≤ H := Subgroup.map_subtype_le K
      have hrestrict : KX.subgroupOf H = K := by
        apply Subgroup.map_subtype_inj.mp
        rw [Subgroup.map_subgroupOf_eq_of_le hKXH]
      have hKXnormal : (KX.subgroupOf H).Normal := by
        rw [hrestrict]
        exact hKnormal
      have hKXodd : Odd (Nat.card KX) := by
        rw [show Nat.card KX = Nat.card K by
          exact Subgroup.card_subtype H K]
        exact hKodd
      have hKXcomm :
          ∀ h : H, (h : X) * x * (h : X)⁻¹ * x⁻¹ ∈ KX := by
        intro h
        refine ⟨h * xH * h⁻¹ * xH⁻¹, hKcomm h, ?_⟩
        rfl
      exact normal_overgroup_lifting hx hx2 H KX hxH hKXH
        hKXnormal hKXodd hKXcomm
  termination_by Nat.card X
  decreasing_by
    · exact hYX
    · simpa only [Nat.card_eq_fintype_card] using hcard
  exact go G t ht ht2

end ZStar.InductiveTerminal

end CFSG
