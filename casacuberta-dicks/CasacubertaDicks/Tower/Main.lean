/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CasacubertaDicks.Comb.Aspherical
import CasacubertaDicks.Comb.Homology
import CasacubertaDicks.Comb.Hurewicz
import CasacubertaDicks.Comb.Image
import CasacubertaDicks.Tower.FiniteSub
import CasacubertaDicks.Tower.Step
import CasacubertaDicks.Tower.Termination
import CasacubertaDicks.Tower.Z0
import CasacubertaDicks.Whitehead
import CasacubertaDicks.Realization.FixedPoints

/-!
# The Casacuberta–Dicks conjecture for combinatorial 2-complexes

`hasFixedVertex`: a finite group acting on a contractible combinatorial 2-complex `X`, of any
cardinality, has a fixed vertex. The proof is that of [SC26], by Howie's towers [Howie].

Suppose `G` acts on `X` without fixed vertices.
* Take a finite connected `G`-subcomplex `Y ⊆ X` (`Tower.exists_finiteSubcomplex`), the finite
  simply connected `G`-complex `Z₀` with an equivariant map `f₀ : Z₀ → X` (`Tower.exists_Z0`),
  and the image `K₀ = f₀(Z₀)`, a finite connected `G`-subcomplex of `X`
  (`exists_imageFactorization`).
* Run the tower from `K₀` (`Tower.exists_nextStage`), carrying the property "`Kᵢ` embeds in a
  contractible complex and has no fixed vertex". If `Kᵢ` is not simply connected, it is a finite
  connected subcomplex of a contractible complex, hence aspherical by Whitehead's conjecture
  ([BIKM, Corollary B], in the form `aspherical_of_embedding`). So the universal cover
  containing `Kᵢ₊₁` is contractible (`contractible_of_aspherical`), and `Kᵢ₊₁` has no fixed
  vertex since it maps equivariantly onto `Kᵢ` (`not_hasFixedVertex_of_equivariant`).
* The tower stops (`Tower.exists_simplyConnected_stage`) at a simply connected stage `K_ℓ` inside
  a contractible complex `C`. Then `H₂(K_ℓ) ⊆ H₂(C) = 0` (`h2Zero_of_isEmbedding`), so `K_ℓ` is
  acyclic (`acyclic_of_simplyConnected_of_h2Zero`), hence a finite contractible complex without
  fixed vertices. This contradicts the finite theorem [SC25, Theorem A], [PSC25]
  (`hasFixedVertex_of_finite`).
-/

open CDCompact.Comb

namespace CasacubertaDicks.Comb

open CDCompact.Comb

/-- An equivariant cell map into a complex without fixed vertices has a source without fixed
vertices. -/
theorem not_hasFixedVertex_of_equivariant (G : Type) [Group G] (K K' : CombComplex G)
    (f : CellMap K K') (hf : f.Equivariant) (hK' : ¬ K'.HasFixedVertex) : ¬ K.HasFixedVertex := by
  rintro ⟨v, h⟩
  exact hK' ⟨f.fV v, fun g => by rw [← hf.fV, h g]⟩

/-- **The Casacuberta–Dicks conjecture for combinatorial 2-complexes.** A finite group acting on
a contractible combinatorial 2-complex, of any cardinality, has a fixed vertex. The only
hypothesis is the classification of the finite simple groups, which enters through the finite
theorem (`hasFixedVertex_of_finite`). -/
theorem hasFixedVertex (hCFSG : TauCeti.ClassificationStatement.{0}) (G : Type) [Group G]
    [Finite G] (X : CombComplex G) (hX : Contractible X) : X.HasFixedVertex := by
  by_contra hfree
  -- `Y`, `Z₀` and `K₀ = f₀(Z₀)`
  obtain ⟨Y, iY, hiY, -, hYfin, hYconn⟩ := Tower.exists_finiteSubcomplex G X hX.1.1
  obtain ⟨Z, f, j, hf, -, -, -, hZfin, hZsc⟩ :=
    Tower.exists_Z0 G X Y iY hX.1 hiY hYfin hYconn
  obtain ⟨K₀, q, i, hq, hi, hqs, hie, -, hK₀fin, -, hK₀conn⟩ :=
    exists_imageFactorization G Z X f hf hZfin
  -- the property carried along the tower
  let P : CombComplex G → Prop := fun K =>
    (∃ (C : CombComplex G) (i : CellMap K C), Contractible C ∧ i.IsEmbedding) ∧ ¬ K.HasFixedVertex
  have hK₀P : P K₀ := ⟨⟨X, i, hX, hie⟩, not_hasFixedVertex_of_equivariant G K₀ X i hi hfree⟩
  have step : ∀ (K : CombComplex G) (f₀ : CellMap Z K), f₀.Equivariant → f₀.IsSurjective →
      IsFinite K → Connected K → ¬ SimplyConnected K → P K →
      ∃ (K₁ : CombComplex G) (f₁ : CellMap Z K₁), f₁.Equivariant ∧ f₁.IsSurjective ∧
        IsFinite K₁ ∧ Connected K₁ ∧ cellCount K < cellCount K₁ ∧ P K₁ := by
    intro K f₀ hf₀ hf₀s hKfin hKconn hKsc hPK
    obtain ⟨⟨C, iC, hC, hiC⟩, hKfree⟩ := hPK
    -- Whitehead's conjecture: the stage `K` is aspherical
    have hA := aspherical_of_embedding G G C K iC hC hiC hKfin hKconn
    obtain ⟨K', p, K₁, i₁, f₁, -, q₁, hp, -, -, hi₁, hf₁, hf₁s, hq₁, -, -, -, hK₁fin, hK₁conn,
      hlt⟩ := Tower.exists_nextStage G Z K f₀ hf₀ hf₀s hZfin hZsc hKconn hKsc
    exact ⟨K₁, f₁, hf₁, hf₁s, hK₁fin, hK₁conn, hlt,
      ⟨⟨K', i₁, contractible_of_aspherical G G K K' p hA hp, hi₁⟩,
        not_hasFixedVertex_of_equivariant G K₁ K q₁ hq₁ hKfree⟩⟩
  obtain ⟨Kk, -, -, -, hKkfin, hKksc, hPk⟩ :=
    Tower.exists_simplyConnected_stage G Z K₀ q hq hqs hZfin hK₀fin (hK₀conn hZsc.1) P step hK₀P
  obtain ⟨⟨C, iC, hC, hiC⟩, hKkfree⟩ := hPk
  have hacyc := acyclic_of_simplyConnected_of_h2Zero Kk hKksc
    (h2Zero_of_isEmbedding G G Kk C iC hiC (h2Zero_of_acyclic hC.2))
  exact hKkfree (hasFixedVertex_of_finite hCFSG G Kk hKkfin ⟨hKksc, hacyc⟩)

end CasacubertaDicks.Comb
