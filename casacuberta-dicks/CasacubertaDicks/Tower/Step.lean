/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Comp
import CasacubertaDicks.Comb.Image
import CasacubertaDicks.Comb.EquivariantLift
import CasacubertaDicks.Comb.Section

/-!
# One step of the tower

Howie's tower argument [Howie], in the equivariant form used in the proof of the main theorem
[SC26]. Let `K` be a finite connected `G`-complex that is not simply connected, and `f : Z → K` an
equivariant surjection from a finite simply connected `Z`. Then (`exists_nextStage`):
* `G` acts on the universal cover `p : K' → K`, and `f` lifts to an equivariant `f' : Z → K'`
  (`exists_equivariantLift`);
* `f' = i ∘ f₁` with `f₁ : Z → K₁` surjective onto the image `K₁ = f'(Z)` and `i : K₁ → K'` an
  embedding (`exists_imageFactorization`);
* `q = p ∘ i : K₁ → K` is surjective, because `q ∘ f₁ = f`. If `K₁` had at most as many cells as
  `K`, the inverse of `q` would give a section of `p`, and `K` would be simply connected
  (`simplyConnected_of_section`). So `K₁` has more cells than `K`.
-/

open CDCompact.Comb

namespace CasacubertaDicks.Tower

open CasacubertaDicks.Comb CDCompact.Comb CDCompact.Comb.CellMap

/-- **One step of the tower.** Let `K` be a connected `G`-complex that is not simply connected,
and `f : Z → K` an equivariant surjection from a finite simply connected `Z` (so `K` is finite
too). Then
there are a `G`-equivariant universal covering `p : K' → K` and a finite connected `G`-subcomplex
`K₁ ⊆ K'`, the image of the lift `f'` of `f`, so that `f' = i ∘ f₁` with `f₁ : Z → K₁`
surjective. The restricted covering `q = p ∘ i : K₁ → K` is equivariant, and `K₁` has strictly
more cells than `K`. -/
theorem exists_nextStage (G : Type) [Group G] (Z K : CombComplex G) (f : CellMap Z K)
    (hf : f.Equivariant) (hfs : f.IsSurjective) (hZfin : IsFinite Z) (hZsc : SimplyConnected Z)
    (hKconn : Connected K) (hKsc : ¬ SimplyConnected K) :
    ∃ (K' : CombComplex G) (p : CellMap K' K) (K₁ : CombComplex G) (i : CellMap K₁ K')
      (f₁ : CellMap Z K₁) (f' : CellMap Z K') (q : CellMap K₁ K),
      p.IsUniversalCover ∧ p.Equivariant ∧ i.Equivariant ∧ i.IsEmbedding ∧ f₁.Equivariant ∧
      f₁.IsSurjective ∧ q.Equivariant ∧ CellMap.IsComp f f' p ∧ CellMap.IsComp f' f₁ i ∧
      CellMap.IsComp q i p ∧ IsFinite K₁ ∧ Connected K₁ ∧ cellCount K < cellCount K₁ := by
  obtain ⟨K', p, f', hp, hpe, hf'e, hc₁⟩ := exists_equivariantLift G Z K f hf hZsc hKconn
  obtain ⟨K₁, f₁, i, hf₁e, hie, hf₁s, hiemb, hc₂, hK₁fin, -, hK₁conn⟩ :=
    exists_imageFactorization G Z K' f' hf'e hZfin
  -- `q = p ∘ i`, and `f = q ∘ f₁`
  have hqc : IsComp (p.comp i) i p := isComp_comp p i
  have hfq : IsComp f f₁ (p.comp i) := IsComp.trans hc₂ hqc hc₁
  have hqs : (p.comp i).IsSurjective := IsSurjective.of_isComp hfq hfs
  refine ⟨K', p, K₁, i, f₁, f', p.comp i, hp, hpe, hie, hiemb, hf₁e, hf₁s, hpe.comp hie, hc₁,
    hc₂, hqc, hK₁fin, hK₁conn hZsc.1, ?_⟩
  by_contra hle
  exact hKsc (simplyConnected_of_section G G G K K' K₁ p i (p.comp i) hp hqc hqs hK₁fin
    (not_lt.mp hle))

end CasacubertaDicks.Tower
