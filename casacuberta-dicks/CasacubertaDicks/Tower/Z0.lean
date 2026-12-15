/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CasacubertaDicks.Tower.Z0.Pi1
import CasacubertaDicks.Tower.Pi1FG

/-!
# The complex `Z₀`

Let `X` be a simply connected combinatorial `G`-complex and `Y ⊆ X` a finite connected
`G`-subcomplex. The proof in [SC26] takes closed edge paths `γ₁, …, γᵣ` generating `π₁(Y)`, disc
diagrams `φᵢ : Dᵢ → X` bounded by them, and attaches the copies `{g} × Dᵢ` to `Y` along
`g γᵢ`. The result `Z₀` is a finite simply connected `G`-complex with a combinatorial `G`-map
`f₀ : Z₀ → X` extending `Y ⊆ X` (`exists_Z0`).

The Lean proof replaces the disc diagrams by lollipops and collapsed fill cells:
* `CasacubertaDicks.Tower.Z0.Construction`: the data (`Z0.Data`: generators `γ i` of `π₁(Y, y₀)`
  and lollipop decompositions of their images in `X`), cells and attaching walks of `Z₀`;
* `CasacubertaDicks.Tower.Z0.Maps`: the complex `Z0.Z`, the equivariant cell map
  `fMap : Z₀ → X` (collapsing the fill cells), the equivariant embedding `jMap : Y → Z₀`,
  `IsComp`, finiteness;
* `CasacubertaDicks.Tower.Z0.Criterion`: a connector criterion for simple connectivity;
* `CasacubertaDicks.Tower.Z0.Pi1`: `Z_simplyConnected`;
* `CDCompact.Comb.exists_lollis_red`: a loop dying in `π₁(X)` freely reduces to a product of
  lollipops.

Here: choose `y₀`, finitely many generators (`fg_pi1`), walks representing them
(`walkRep_univ`), and lollipop decompositions in the simply connected `X`.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CasacubertaDicks.Tower

open CasacubertaDicks.Comb CDCompact.Comb Z0

/-- Every loop of the free groupoid is the morphism of a closed walk. -/
lemma exists_walk_of_loop {Γ : Type} [Group Γ] (K : CombComplex Γ) (y₀ : K.V)
    (ℓ : vtx K y₀ ⟶ vtx K y₀) :
    ∃ (γ : List (K.E × Bool)) (hγ : IsWalk K.src K.tgt y₀ γ)
      (hc : walkEnd K.src K.tgt y₀ γ = y₀), ℓ = K.wh y₀ γ hγ y₀ hc := by
  obtain ⟨x, y, hx, hy, l, hl, hend, -, hp⟩ := walkRep_univ (K := K) ℓ
  have ex : x = y₀ := vtx_injective hx.symm
  have ey : y = y₀ := vtx_injective hy
  subst ex ey
  exact ⟨l, hl, hend, by rw [hp]; simp⟩

/-- **The complex `Z₀`.** Let `X` be simply connected and `iY : Y → X` an equivariant map from a
finite connected `G`-complex. There is a finite simply connected `G`-complex `Z₀` with an
equivariant cell map `f : Z₀ → X` and an equivariant embedding `j : Y → Z₀` with `iY = f ∘ j`.
The Lean proof differs from [SC26] in that the disc diagrams are replaced by lollipops and
fill cells collapsed by `f`. -/
theorem exists_Z0 (G : Type) [Group G] [Finite G] (X Y : CombComplex G) (iY : CellMap Y X)
    (hX : SimplyConnected X) (hiY : iY.Equivariant) (hfin : IsFinite Y) (hconn : Connected Y) :
    ∃ (Z : CombComplex G) (f : CellMap Z X) (j : CellMap Y Z),
      f.Equivariant ∧ j.Equivariant ∧ j.IsEmbedding ∧ CellMap.IsComp iY j f ∧
      IsFinite Z ∧ SimplyConnected Z := by
  obtain ⟨⟨y₀⟩, hc⟩ := hconn
  obtain ⟨S, hS, hSf⟩ := Group.fg_iff.mp (fg_pi1 Y hfin ⟨⟨y₀⟩, hc⟩ y₀)
  have hw : ∀ s : pi1 Y y₀, ∃ (γ : List (Y.E × Bool)) (hγ : IsWalk Y.src Y.tgt y₀ γ)
      (hγc : walkEnd Y.src Y.tgt y₀ γ = y₀),
      (QuotientGroup.mk (toGraphPi1 Y y₀ (Y.wh y₀ γ hγ y₀ hγc)) : pi1 Y y₀) = s := by
    intro s
    obtain ⟨ℓ, rfl⟩ := QuotientGroup.mk_surjective s
    obtain ⟨γ, hγ, hγc, e⟩ := exists_walk_of_loop Y y₀ ℓ
    exact ⟨γ, hγ, hγc, by rw [toGraphPi1, ← e]⟩
  choose γ hγ hγc hγs using hw
  have hL : ∀ s : pi1 Y y₀, ∃ L : List (Lolli X (iY.fV y₀)),
      FreeGroup.Red ((γ s).map (mapStep iY.fE) ++ rev (L.map Lolli.walk).flatten) [] := by
    intro s
    refine exists_lollis_red _ (iY.isWalk_map _ _ (hγ s)) (by rw [iY.walkEnd_map, hγc s]) ?_
    have hsub := hX.2 (iY.fV y₀)
    exact (QuotientGroup.eq_one_iff (N := rels X (iY.fV y₀)) _).mp (Subsingleton.elim _ _)
  choose L hLred using hL
  let D : Z0.Data iY :=
    { y₀ := y₀
      ι := S
      finι := hSf.to_subtype
      γ := fun s => γ s
      hγ := fun s => hγ s
      hγc := fun s => hγc s
      L := fun s => L s
      red := fun s => hLred s }
  have hgen : Z0.Gen D := by
    unfold Z0.Gen
    rw [eq_top_iff, ← hS]
    refine Subgroup.closure_mono ?_
    intro s hs
    exact ⟨⟨s, hs⟩, hγs s⟩
  exact ⟨Z D, fMap D hiY, jMap D, fMap_equivariant hiY, jMap_equivariant, jMap_isEmbedding,
    isComp hiY, Z_isFinite hfin, Z_simplyConnected hgen (fun v => (hc y₀ v).some)⟩

end CasacubertaDicks.Tower
