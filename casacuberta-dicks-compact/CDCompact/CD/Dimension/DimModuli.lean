/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Dimension.GaugeDim
import CDCompact.CD.Dimension.CentralizerDim
import CDCompact.CD.Dimension.Defs
import CDCompact.CD.Moduli.Defs
import CDCompact.Shared.GroupTheory.GroupAction.Orbit

/-!
# Proof of [SC25, Prop. 8.3], general form (`dimModuliGeneric`)

`dimModuliGauge` (the dimension count of `M` and `ℋ`), `centralizerDimAlternating`, and the
conjugation invariance of `dim C(ρ₀ L)` along orbit representatives.

## Source

[SC25, Prop. 8.3], for any finite acyclic complex and any `ρ₀`. This includes the `Ĝ`-action of
[PSC25, proof of Theorem C], where the 2-cell stabilizers are `Z(Ĝ)`.
-/

open scoped Manifold ContDiff
open CDCompact CDCompact.Comb MulAction

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace BrownData

noncomputable section

variable {G : Type} [Group G] (D : BrownData.{0, 0, 0} G) [Fintype D.E] [Fintype D.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] (ρ₀ : G →* 𝔾)

/-- `dim C(ρ₀ G_x)` depends only on the orbit of `x`. -/
theorem dimCent_stabilizer_smul [Finite G] (X : Type) [MulAction G X] (a : G) (x : X) :
    dimCent I ρ₀ (stabilizer G (a • x)) = dimCent I ρ₀ (stabilizer G x) := by
  rw [dimCent_eq, dimCent_eq]
  exact finrank_fixedSub_stabilizer_smul (adRep I ρ₀) X a x

/-- **[SC25, Prop. 8.3], general form.** If `D` is Brown data for a finite acyclic `G`-2-complex
`K`, then

`dim M − dim ℋ = ∑_{F/G} dim C(ρ₀(G_σ)) + dim C(ρ₀(G_{v₀})) − dim C(ρ₀(G))`.

Under the quotient manifold theorem the left side is `dim M̄` (`QuotientModel`).

The Lean statement is the general form. [PSC25, §5] uses it for `Ĝ = SL₂(q)`, whose 2-cell
stabilizers are `Z(Ĝ)`.

In [SC25] the 2-cells are `k + 1` free orbits, each contributing `dim 𝔾`, and `dim C(ρ₀(G)) =
dim C(ρ₀(G_{v₀})) = 1` cancel by irreducibility, so `dim M̄_k = (k + 1) dim 𝔾`.

Proof route: `dimModuliGauge` and `centralizerDimAlternating`, with dimensions transported along
the bijections of `IsBrownDataFor` (conjugate subgroups have conjugate centralizers). -/
theorem dimModuliGeneric :
    ∀ (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F], Finite G →
      D.IsBrownDataFor K → K.Acyclic →
      (Module.finrank ℝ (∀ e : D.E, EdgeModel I ρ₀ e) : ℤ) - Module.finrank ℝ (GaugeModel D I ρ₀) =
        ∑ᶠ q : orbitRel.Quotient G K.F, (dimCent I ρ₀ (stabilizer G q.out) : ℤ) +
          dimCent I ρ₀ (D.Gv D.root) - dimCent I ρ₀ ⊤ := by
  intro K _ _ _ hfin hbd hK
  obtain ⟨fE, hfE, hGe⟩ := hbd.edge
  obtain ⟨fV, hfV, hGv⟩ := hbd.vertex
  have hgauge := dimModuliGauge D I ρ₀
  have hcd := centralizerDimAlternating G K hK E H I 𝔾 ρ₀
  have hinv : ∀ (X : Type) [MulAction G X] (a : G) (x : X),
      (dimCent I ρ₀ (stabilizer G (a • x)) : ℤ) = dimCent I ρ₀ (stabilizer G x) :=
    fun X _ a x => by exact_mod_cast dimCent_stabilizer_smul I ρ₀ X a x
  have hE := MulAction.sum_stabilizer_orbit_reps (G := G) fE hfE
    (fun L => (dimCent I ρ₀ L : ℤ)) (hinv K.E)
  have hV := MulAction.sum_stabilizer_orbit_reps (G := G) fV hfV
    (fun L => (dimCent I ρ₀ L : ℤ)) (hinv K.V)
  simp only [hGe, hGv] at hgauge ⊢
  rw [hgauge, hE, hV]
  linarith

end

end BrownData
