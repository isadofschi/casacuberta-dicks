/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import CDCompact.Shared.AlgebraicTopology.CWPi1.PresentationMain
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.Topology.CWComplex.Classical.Subcomplex

/-!
# Howie's relative presentation: H2/H3

`CDCompact.howiePresentation`: the cellular presentation of `π₁(C)` relative to `π₁(A)`, an
instance of `Topology.RelCWComplex.exists_presentation_of_subcomplex`
(`Shared/AlgebraicTopology/CWPi1/PresentationMain.lean`). With the Euler count and Hurewicz it
gives `CDCompact.howieSystem` (`Cited/Howie/Main.lean`).
-/

open Topology Topology.RelCWComplex

namespace CDCompact

/-- **The output of H2/H3.** One free generator for each 1-cell of `C ∖ A` off a spanning forest;
one relator for each 2-cell of `C ∖ A`. -/
theorem howiePresentation :
    ∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
      [RelCWComplex.Finite C] (A : CWComplex.Subcomplex C) (hAC : (A : Set X) ⊆ C)
      (x₀ : (A : Set X)),
      DimLE C 2 → PathConnectedSpace (A : Set X) → PathConnectedSpace C →
      ∃ (s r : ℕ)
        (w : Fin r → Monoid.Coprod (FundamentalGroup (A : Set X) x₀) (FreeGroup (Fin s)))
        (e : (Monoid.Coprod (FundamentalGroup (A : Set X) x₀) (FreeGroup (Fin s)) ⧸
            Subgroup.normalClosure (Set.range w)) ≃*
          FundamentalGroup C (Set.inclusion hAC x₀)),
        (∀ γ : FundamentalGroup (A : Set X) x₀,
          e (QuotientGroup.mk (Monoid.Coprod.inl γ)) =
            FundamentalGroup.map ⟨Set.inclusion hAC, continuous_inclusion hAC⟩ x₀ γ) ∧
        r = Nat.card {i : cell C 2 // i ∉ A.I 2} ∧
        s + Nat.card {i : cell C 0 // i ∉ A.I 0} = Nat.card {i : cell C 1 // i ∉ A.I 1} := by
  intro X _ _ C _ _ A hAC x₀ hdim _ _
  exact Topology.RelCWComplex.exists_presentation_of_subcomplex hdim A hAC x₀

end CDCompact
