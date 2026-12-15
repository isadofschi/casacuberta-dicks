/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Howie.Presentation
import CDCompact.Shared.AlgebraicTopology.GCW.Acyclic
import CDCompact.Shared.GroupTheory.ExponentSum

/-!
# Howie's relative presentation (H6 assembly)

`howieSystem` ([Howie, Prop. 2.3(i)]), from the cellular
presentation of `π₁(C)` relative to `π₁(A)` (`howiePresentation`, H2/H3,
`Shared/AlgebraicTopology/CWPi1/`):
- The Euler count makes the presentation square.
- `π₁(C)` is perfect (Hurewicz in degree one).
- Hence the exponent-sum matrix has nonzero determinant (`ExponentSum.det_exponentSum_ne_zero_fin`).
-/

open Topology Topology.RelCWComplex

namespace CDCompact

/-- **Howie** ([Howie, Prop. 2.3(i)]). Let `A` be an acyclic
subcomplex of a finite acyclic 2-complex `C`, and `x₀ ∈ A`. Then
`π₁(C) ≅ (π₁(A) ∗ F(n)) / ⟨⟨w₁, …, wₙ⟩⟩` for words `wᵢ` whose exponent-sum matrix is
invertible over `ℚ`. The isomorphism is compatible with the map induced by `A ⊆ C`. -/
theorem howieSystem :
    ∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
      [RelCWComplex.Finite C] (A : CWComplex.Subcomplex C) (hAC : (A : Set X) ⊆ C)
      (x₀ : (A : Set X)),
      DimLE C 2 → IsAcyclic C → IsAcyclic (A : Set X) →
      ∃ (n : ℕ) (w : Fin n → Monoid.Coprod (FundamentalGroup (A : Set X) x₀) (FreeGroup (Fin n)))
        (e : (Monoid.Coprod (FundamentalGroup (A : Set X) x₀) (FreeGroup (Fin n)) ⧸
            Subgroup.normalClosure (Set.range w)) ≃*
          FundamentalGroup C (Set.inclusion hAC x₀)),
        (Matrix.of fun i j => (exponentSumOf (w i) j : ℚ)).det ≠ 0 ∧
        ∀ γ : FundamentalGroup (A : Set X) x₀,
          e (QuotientGroup.mk (Monoid.Coprod.inl γ)) =
            FundamentalGroup.map ⟨Set.inclusion hAC, continuous_inclusion hAC⟩ x₀ γ := by
  intro X _ _ C _ _ A hAC x₀ hdim hC hA
  have := hC.pathConnectedSpace
  have := hA.pathConnectedSpace
  obtain ⟨s, r, w, e, he, hr, hs⟩ := howiePresentation X C A hAC x₀ hdim inferInstance inferInstance
  have hcount := IsAcyclic.card_compl_zero_add_card_compl_two A hdim hC hA
  have hrs : r = s := by omega
  subst hrs
  refine ⟨r, w, e, ?_, he⟩
  have hperf : commutator (Monoid.Coprod (FundamentalGroup (A : Set X) x₀) (FreeGroup (Fin r)) ⧸
      Subgroup.normalClosure (Set.range w)) = ⊤ := by
    have h1 := hC.commutator_eq_top (Set.inclusion hAC x₀)
    have hs : Function.Surjective e.symm.toMonoidHom := e.symm.surjective
    rw [commutator_def, ← Subgroup.map_top_of_surjective _ hs, ← Subgroup.map_commutator,
      ← commutator_def, h1]
  exact ExponentSum.det_exponentSum_ne_zero_fin w hperf

end CDCompact
