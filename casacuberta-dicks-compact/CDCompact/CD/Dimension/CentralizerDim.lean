/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.LieAlgCentralizer
import CDCompact.Shared.Geometry.Lie.ClosedSubgroupLieAlgebra
import CDCompact.CD.Dimension.FixedDim

/-!
# Proof of `centralizerDimAlternating` ([SC25, Cor. 8.2] for any Lie group)

`dim C_𝔾(ρ₀(L)) = dim 𝔤^L` for the adjoint representation (`lieAlgebraOfCentralizer` plus
injectivity of the differential of the inclusion), then `fixedDimAlternating`.

## Source

[SC25, Cor. 8.2]. The Lean statement holds for any Lie group ([SC25] proves it for `U(n)` through
Lemma 7.5).
-/

open scoped Manifold ContDiff

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace CDCompact

variable {E H G : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G] [T2Space G]

namespace Comb

variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾] [T2Space 𝔾]
  {Γ : Type} [Group Γ]

theorem dimCent_eq [IsTopologicalGroup 𝔾] (ρ₀ : Γ →* 𝔾) (L : Subgroup Γ) [Finite L] :
    dimCent I ρ₀ L = Module.finrank ℝ (fixedSub (adRep I ρ₀) L) := by
  have hS : (ρ₀ '' (L : Set Γ)).Finite := Set.Finite.image _ (Set.toFinite _)
  have hclosed := Set.isClosed_centralizer (ρ₀ '' (L : Set Γ))
  letI := ClosedSubgroup.chartedSpace I (K := Subgroup.centralizer (ρ₀ '' (L : Set Γ))) hclosed
  have hrange := lieAlgebraOfCentralizer E H I 𝔾 (ρ₀ '' (L : Set Γ)) hS
  have hinj := injective_dM_subtypeVal (I := I) (Subgroup.centralizer (ρ₀ '' (L : Set Γ))) hclosed
  let f : ClosedSubgroup.Model I (Subgroup.centralizer (ρ₀ '' (L : Set Γ))) →ₗ[ℝ] E :=
    (dM 𝓘(ℝ, ClosedSubgroup.Model I (Subgroup.centralizer (ρ₀ '' (L : Set Γ)))) I
      (fun x : Subgroup.centralizer (ρ₀ '' (L : Set Γ)) => (x : 𝔾)) 1).toLinearMap
  have hsub : LinearMap.range f = fixedSub (adRep I ρ₀) L := by
    ext X
    have hX := Set.ext_iff.1 hrange X
    simp only [Set.mem_range, Set.mem_setOf_eq, Set.mem_image] at hX
    show X ∈ LinearMap.range f ↔ X ∈ fixedSub (adRep I ρ₀) L
    rw [LinearMap.mem_range]
    refine (show (∃ w, f w = X) ↔ ∃ y, _ = X from Iff.rfl).trans (hX.trans ?_)
    simp only [fixedSub, Submodule.mem_iInf, LinearMap.mem_ker, LinearMap.sub_apply,
      LinearMap.id_apply, sub_eq_zero, Subtype.forall]
    constructor
    · intro h g hg
      exact h (ρ₀ g) ⟨g, hg, rfl⟩
    · rintro h _ ⟨g, hg, rfl⟩
      exact h g hg
  unfold dimCent
  rw [← hsub, LinearMap.finrank_range_of_inj hinj]

open MulAction in
/-- **[SC25, Cor. 8.2], for any Lie group.** For a finite acyclic `G`-2-complex and any homomorphism
`ρ₀ : G → 𝔾` to a Lie group,

`dim C(ρ₀(G)) - ∑_{V/G} dim C(ρ₀(G_v)) + ∑_{E/G} dim C(ρ₀(G_e)) - ∑_{F/G} dim C(ρ₀(G_σ)) = 0`.

Proof route: `lieAlgebraOfCentralizer` (`dim C(ρ₀(H)) = dim 𝔤^H` for the adjoint action) and
`fixedDimAlternating` for `Ad ∘ ρ₀` on `𝔤 = E`. [SC25] has it for `𝔾 = U(n)` via Lemma 7.5. -/
theorem centralizerDimAlternating :
    ∀ (G : Type) [Group G] [Finite G] (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F],
      K.Acyclic →
      ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
        (H : Type) [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
        (𝔾 : Type) [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
        [IsTopologicalGroup 𝔾] [T2Space 𝔾] (ρ₀ : G →* 𝔾),
        (dimCent I ρ₀ ⊤ : ℤ) +
            ∑ᶠ q : orbitRel.Quotient G K.E, (dimCent I ρ₀ (stabilizer G q.out) : ℤ) =
          ∑ᶠ q : orbitRel.Quotient G K.V, (dimCent I ρ₀ (stabilizer G q.out) : ℤ) +
            ∑ᶠ q : orbitRel.Quotient G K.F, (dimCent I ρ₀ (stabilizer G q.out) : ℤ) := by
  intro G _ _ K _ _ _ hK E _ _ _ H _ I 𝔾 _ _ _ _ _ _ ρ₀
  have h := fixedDimAlternating G K hK ℝ E (adRep I ρ₀)
  simpa only [dimCent_eq] using h

end Comb

end CDCompact
