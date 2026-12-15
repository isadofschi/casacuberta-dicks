/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Defs

/-!
# Composition of cell maps

`CellMap.comp f' f` is `f' ∘ f`. A 2-cell is collapsed by the composite if `f` collapses it, or if
`f` sends it to a cell that `f'` collapses. In the first case the free reduction of the image walk is
transported along `f'` (`red_map_mapStep`).

Also proved here:
* `isComp_comp`: the composite satisfies the relation `IsComp`;
* `Equivariant.comp`: composites of equivariant maps are equivariant;
* `IsComp.trans`: associativity of the relation;
* `IsSurjective.of_isComp`: if `f' ∘ f` is surjective, so is `f'`.
-/

open CDCompact.Comb

namespace CDCompact.Comb

/-- Free reduction commutes with renaming the letters. -/
lemma red_map_mapStep {α β : Type} (φ : α → β) {L L' : List (α × Bool)}
    (h : FreeGroup.Red L L') :
    FreeGroup.Red (L.map (mapStep φ)) (L'.map (mapStep φ)) := by
  unfold FreeGroup.Red at h ⊢
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | tail _ hs ih =>
    refine ih.tail ?_
    cases hs with
    | @not L₁ L₂ x b =>
      have := FreeGroup.Red.Step.not (L₁ := L₁.map (mapStep φ)) (L₂ := L₂.map (mapStep φ))
        (x := φ x) (b := b)
      simpa [mapStep, List.map_append] using this

lemma mapStep_comp {α β γ : Type} (g : β → γ) (f : α → β) :
    mapStep g ∘ mapStep f = mapStep (g ∘ f) := rfl

namespace CellMap

variable {G G' G'' G''' : Type} [Group G] [Group G'] [Group G''] [Group G''']
  {K : CombComplex G} {K' : CombComplex G'} {K'' : CombComplex G''} {K''' : CombComplex G'''}

/-- The composite `f' ∘ f` of cell maps. -/
def comp (f' : CellMap K' K'') (f : CellMap K K') : CellMap K K'' where
  fV := f'.fV ∘ f.fV
  fE := f'.fE ∘ f.fE
  fF σ := (f.fF σ).bind f'.fF
  src_fE e := by simp [f'.src_fE, f.src_fE]
  tgt_fE e := by simp [f'.tgt_fE, f.tgt_fE]
  base_fF σ τ h := by
    cases hσ : f.fF σ with
    | none => simp [hσ] at h
    | some τ' =>
      simp only [hσ, Option.bind_some] at h
      rw [f'.base_fF τ' τ h, f.base_fF σ τ' hσ]
      rfl
  walk_fF σ τ h := by
    cases hσ : f.fF σ with
    | none => simp [hσ] at h
    | some τ' =>
      simp only [hσ, Option.bind_some] at h
      rw [f'.walk_fF τ' τ h, f.walk_fF σ τ' hσ, List.map_map, mapStep_comp]
  collapse σ h := by
    cases hσ : f.fF σ with
    | none =>
      have := red_map_mapStep f'.fE (f.collapse σ hσ)
      rwa [List.map_map, mapStep_comp, List.map_nil] at this
    | some τ' =>
      simp only [hσ, Option.bind_some] at h
      have := f'.collapse τ' h
      rwa [f.walk_fF σ τ' hσ, List.map_map, mapStep_comp] at this

@[simp] lemma comp_fV (f' : CellMap K' K'') (f : CellMap K K') (v : K.V) :
    (f'.comp f).fV v = f'.fV (f.fV v) := rfl
@[simp] lemma comp_fE (f' : CellMap K' K'') (f : CellMap K K') (e : K.E) :
    (f'.comp f).fE e = f'.fE (f.fE e) := rfl
@[simp] lemma comp_fF (f' : CellMap K' K'') (f : CellMap K K') (σ : K.F) :
    (f'.comp f).fF σ = (f.fF σ).bind f'.fF := rfl

/-- The composite is a composite. -/
lemma isComp_comp (f' : CellMap K' K'') (f : CellMap K K') : IsComp (f'.comp f) f f' :=
  ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl⟩

/-- Composites of equivariant maps are equivariant. -/
lemma Equivariant.comp {K₁ K₂ K₃ : CombComplex G} {f' : CellMap K₂ K₃} {f : CellMap K₁ K₂}
    (hf' : f'.Equivariant) (hf : f.Equivariant) : (f'.comp f).Equivariant where
  fV g v := by simp [hf.fV, hf'.fV]
  fE g e := by simp [hf.fE, hf'.fE]
  fF g σ := by
    simp only [comp_fF, hf.fF]
    cases f.fF σ with
    | none => rfl
    | some τ => simp [hf'.fF]

/-- Associativity of the composition relation. If `h = f₂ ∘ f₁` and `k = f₃ ∘ f₂`, then
`h' = f₃ ∘ h` equals `k ∘ f₁`. -/
lemma IsComp.trans {f₁ : CellMap K K'} {f₂ : CellMap K' K''} {f₃ : CellMap K'' K'''}
    {h : CellMap K K''} {k : CellMap K' K'''} {h' : CellMap K K'''}
    (hh : IsComp h f₁ f₂) (hk : IsComp k f₂ f₃) (hh' : IsComp h' h f₃) : IsComp h' f₁ k where
  fV v := by rw [hh'.fV, hh.fV, hk.fV]
  fE e := by rw [hh'.fE, hh.fE, hk.fE]
  fF σ := by
    rw [hh'.fF, hh.fF, Option.bind_assoc]
    congr 1
    funext τ
    rw [hk.fF]

/-- If `h = f' ∘ f` is surjective on cells, so is `f'`. -/
lemma IsSurjective.of_isComp {h : CellMap K K''} {f : CellMap K K'} {f' : CellMap K' K''}
    (hc : IsComp h f f') (hs : h.IsSurjective) : f'.IsSurjective where
  surjV v := by
    obtain ⟨u, hu⟩ := hs.surjV v
    exact ⟨f.fV u, by rw [← hc.fV, hu]⟩
  surjE e := by
    obtain ⟨u, hu⟩ := hs.surjE e
    exact ⟨f.fE u, by rw [← hc.fE, hu]⟩
  surjF τ := by
    obtain ⟨σ, hσ⟩ := hs.surjF τ
    rw [hc.fF] at hσ
    cases h' : f.fF σ with
    | none => simp [h'] at hσ
    | some τ' => exact ⟨τ', by simpa [h'] using hσ⟩

end CellMap

end CDCompact.Comb
