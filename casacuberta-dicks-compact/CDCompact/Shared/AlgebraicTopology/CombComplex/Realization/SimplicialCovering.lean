/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Map
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Star.Basic
import Mathlib.Topology.Covering.Basic

/-!
# Simplicial coverings realize to covering maps (general part)

A simplicial map `f : K → L` of abstract simplicial complexes is a **simplicial covering**
(`IsSimplicialCovering`) when
* `f` is injective on every face of `K`;
* every face `τ` of `L` containing `f a` lifts to a face of `K` containing `a`;
* this lift is unique: two faces of `K` through `a` with the same image coincide.

We show that its realization `|f| : |K| → |L|` (TauCeti `realizationMap`, weak topologies,
no finiteness) is a covering map (`isCoveringMap_realizationMap`). Each open vertex star
`St(b) = {y | 0 < y b}` is evenly covered: its preimage is the disjoint union of the open stars
`St(a)`, `f a = b`, and `|f|` maps each of them bijectively onto `St(b)`. The topological input
is that a subset `W ⊆ St(b)` is open as soon as `|f|⁻¹ W ∩ St(a)` is: on a closed face `τ ∋ b`
of `L` the trace of `W` is the preimage of that set under the continuous affine section
`Δτ → Δσ` over the lifted face `σ ∋ a`, and faces not containing `b` miss `St(b)`. We then
conclude with Mathlib's `IsOpen.trivializationDiscrete`.
-/

open Set Finsupp AbstractSimplicialComplex Topology TauCeti.SetLike

noncomputable section

namespace CDCompact.Bridge

variable {α β : Type*} [DecidableEq α] [DecidableEq β]
  {K : AbstractSimplicialComplex α} {L : AbstractSimplicialComplex β}

/-- Simplicial maps between abstract simplicial complexes. -/
abbrev SMap (K : AbstractSimplicialComplex α) (L : AbstractSimplicialComplex β) :=
  PreAbstractSimplicialComplex.SimplicialMap K.toPreAbstractSimplicialComplex
    L.toPreAbstractSimplicialComplex

/-- A **simplicial covering**: injective on faces, with unique lifts of faces through every
vertex. -/
structure IsSimplicialCovering (f : SMap K L) : Prop where
  injOn : ∀ σ ∈ K, Set.InjOn f (σ : Set α)
  lift : ∀ (a : α) (τ : Finset β), τ ∈ L → f a ∈ τ → ∃ σ ∈ K, a ∈ σ ∧ σ.image f = τ
  unique : ∀ (a : α) (σ₁ σ₂ : Finset α), σ₁ ∈ K → σ₂ ∈ K → a ∈ σ₁ → a ∈ σ₂ →
    σ₁.image f = σ₂.image f → σ₁ = σ₂

namespace SimplicialCovering

variable (f : SMap K L)

/-! ### The affine section over a face on which `f` is injective -/

/-- A section of `f` over `f '' σ`. -/
def sec [Nonempty α] (σ : Finset α) : β → α := Function.invFunOn f (σ : Set α)

variable {f}

lemma sec_mem [Nonempty α] {σ : Finset α} {c : β} (hc : c ∈ σ.image f) : sec f σ c ∈ σ := by
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hc
  exact Function.invFunOn_mem ⟨a, ha, rfl⟩

lemma f_sec [Nonempty α] {σ : Finset α} {c : β} (hc : c ∈ σ.image f) : f (sec f σ c) = c := by
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hc
  exact Function.invFunOn_eq ⟨a, ha, rfl⟩

lemma sec_f [Nonempty α] {σ : Finset α} (hσ : Set.InjOn f (σ : Set α)) {a : α} (ha : a ∈ σ) :
    sec f σ (f a) = a :=
  hσ (sec_mem (Finset.mem_image_of_mem f ha)) ha (f_sec (Finset.mem_image_of_mem f ha))

lemma image_sec [Nonempty α] {σ : Finset α} (hσ : Set.InjOn f (σ : Set α)) :
    (σ.image f).image (sec f σ) = σ := by
  ext a
  simp only [Finset.mem_image]
  constructor
  · rintro ⟨c, hc, rfl⟩
    exact sec_mem (Finset.mem_image.2 hc)
  · intro ha
    exact ⟨f a, ⟨a, ha, rfl⟩, sec_f hσ ha⟩

/-- Transport a simplex point along an equality of vertex sets. -/
def castSS {s t : Finset α} (h : s = t) (z : StandardSimplex s) : StandardSimplex t :=
  ⟨z.1, h ▸ z.2⟩

lemma continuous_castSS {s t : Finset α} (h : s = t) : Continuous (castSS h) := by
  subst h; exact continuous_id

/-- The affine section `Δτ → Δσ` of `f` over a face `σ` on which `f` is injective. -/
def liftPt [Nonempty α] {σ : Finset α} {τ : Finset β} (hσ : Set.InjOn f (σ : Set α))
    (hστ : σ.image f = τ) (y : StandardSimplex τ) : StandardSimplex σ :=
  castSS (by subst hστ; exact image_sec hσ) (StandardSimplex.map y (sec f σ))

lemma liftPt_val [Nonempty α] {σ : Finset α} {τ : Finset β} (hσ : Set.InjOn f (σ : Set α))
    (hστ : σ.image f = τ) (y : StandardSimplex τ) :
    (liftPt hσ hστ y).1 = mapDomain (sec f σ) y.1 := rfl

lemma continuous_liftPt [Nonempty α] {σ : Finset α} {τ : Finset β}
    (hσ : Set.InjOn f (σ : Set α)) (hστ : σ.image f = τ) : Continuous (liftPt hσ hστ) :=
  (continuous_castSS (s := τ.image (sec f σ)) (t := σ)
    (by subst hστ; exact image_sec hσ)).comp (StandardSimplex.continuous_map (σ := τ) (sec f σ))

lemma mapDomain_liftPt [Nonempty α] {σ : Finset α} {τ : Finset β}
    (hσ : Set.InjOn f (σ : Set α)) (hστ : σ.image f = τ) (y : StandardSimplex τ) :
    mapDomain f (liftPt hσ hστ y).1 = y.1 := by
  rw [liftPt_val, ← mapDomain_comp]
  conv_rhs => rw [← mapDomain_id (v := y.1)]
  refine mapDomain_congr rfl ?_
  intro c hc
  have hc' : c ∈ σ.image f := hστ ▸ StandardSimplex.support_subset y hc
  exact f_sec hc'

/-! ### Open stars -/

local notation "St" => openStarRealization

lemma mem_St {M : AbstractSimplicialComplex α} {a : α} {x : Realization M} :
    x ∈ St M a ↔ a ∈ x.1.support :=
  mem_openStarRealization_iff_mem_support M

lemma support_F (x : Realization K) :
    (f.realizationMap x).1.support = x.1.support.image f :=
  TauCeti.PreAbstractSimplicialComplex.SimplicialMap.support_realizationMap f x

variable (hf : IsSimplicialCovering f)
include hf

/-- A point supported in a face `σ ∋ a` whose image lies in `St(f a)` lies in `St(a)`. -/
lemma mem_St_of_support {σ : Finset α} (hσ : σ ∈ K) {a : α} (ha : a ∈ σ) {x : Realization K}
    (hx : x.1.support ⊆ σ) (hFx : f.realizationMap x ∈ St L (f a)) : x ∈ St K a := by
  rw [mem_St, support_F] at hFx
  obtain ⟨a', ha', he⟩ := Finset.mem_image.1 hFx
  rw [mem_St, ← hf.injOn σ hσ (hx ha') ha he]
  exact ha'

lemma disjoint_St {a₁ a₂ : α} (hne : a₁ ≠ a₂) (he : f a₁ = f a₂) :
    Disjoint (St K a₁) (St K a₂) := by
  rw [Set.disjoint_left]
  intro x h₁ h₂
  rw [mem_St] at h₁ h₂
  exact hne (hf.injOn _ (support_mem K x) h₁ h₂ he)

lemma exists_of_mem_preimage {b : β} {x : Realization K}
    (hx : f.realizationMap x ∈ St L b) : ∃ a, f a = b ∧ x ∈ St K a := by
  rw [mem_St, support_F] at hx
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hx
  exact ⟨a, rfl, mem_St.2 ha⟩

lemma injOn_St (a : α) : Set.InjOn f.realizationMap (St K a) := by
  intro x₁ h₁ x₂ h₂ he
  rw [mem_St] at h₁ h₂
  have hs : x₁.1.support = x₂.1.support := by
    apply hf.unique a _ _ (support_mem K x₁) (support_mem K x₂) h₁ h₂
    rw [← support_F, ← support_F, he]
  apply Subtype.ext
  have hv := congrArg Subtype.val he
  rw [PreAbstractSimplicialComplex.SimplicialMap.realizationMap_val,
    PreAbstractSimplicialComplex.SimplicialMap.realizationMap_val] at hv
  exact mapDomain_injOn _ (hf.injOn _ (support_mem K x₁))
    (show ((x₁.1.support : Set α)) ⊆ x₁.1.support from subset_rfl)
    (show ((x₂.1.support : Set α)) ⊆ x₁.1.support by rw [hs]) hv

lemma surjOn_St (a : α) : Set.SurjOn f.realizationMap (St K a) (St L (f a)) := by
  intro y hy
  have hy' : f a ∈ y.1.support := mem_St.1 hy
  obtain ⟨σ, hσ, haσ, hστ⟩ := hf.lift a _ (support_mem L y) hy'
  haveI : Nonempty α := ⟨a⟩
  have hinj := hf.injOn σ hσ
  set x := faceInclusion K ⟨σ, hσ⟩
    (liftPt hinj hστ ⟨y.1, mem_convexHull_carrier L y⟩) with hx
  have hFx : f.realizationMap x = y := by
    apply Subtype.ext
    rw [PreAbstractSimplicialComplex.SimplicialMap.realizationMap_val, hx, faceInclusion_val,
      mapDomain_liftPt]
  refine ⟨x, ?_, hFx⟩
  refine mem_St_of_support hf hσ haσ ?_ (hFx ▸ hy)
  rw [hx, faceInclusion_val]
  exact StandardSimplex.support_subset _

lemma isOpen_iff_St {a : α} {W : Set (Realization L)} (hW : W ⊆ St L (f a)) :
    IsOpen W ↔ IsOpen (f.realizationMap ⁻¹' W ∩ St K a) := by
  constructor
  · intro h
    exact (h.preimage f.realizationMap.continuous).inter (isOpen_openStarRealization K a)
  intro hO
  haveI : Nonempty α := ⟨a⟩
  -- the weak topology on `|L|`: test openness face by face
  change @IsOpen _ (⨆ τ : Face L, TopologicalSpace.coinduced (faceInclusion L τ) inferInstance) W
  rw [isOpen_iSup_iff]
  intro τ
  rw [isOpen_coinduced]
  by_cases hb : f a ∈ τ.1
  · obtain ⟨σ, hσ, haσ, hστ⟩ := hf.lift a _ τ.2 hb
    have hinj := hf.injOn σ hσ
    have key : ∀ y : StandardSimplex τ.1,
        f.realizationMap (faceInclusion K ⟨σ, hσ⟩ (liftPt hinj hστ y)) = faceInclusion L τ y := by
      intro y
      apply Subtype.ext
      rw [PreAbstractSimplicialComplex.SimplicialMap.realizationMap_val, faceInclusion_val,
        faceInclusion_val, mapDomain_liftPt]
    have heq : faceInclusion L τ ⁻¹' W =
        liftPt hinj hστ ⁻¹' (faceInclusion K ⟨σ, hσ⟩ ⁻¹' (f.realizationMap ⁻¹' W ∩ St K a)) := by
      ext y
      simp only [Set.mem_preimage, Set.mem_inter_iff, key]
      constructor
      · intro hy
        refine ⟨hy, mem_St_of_support hf hσ haσ ?_ (by rw [key]; exact hW hy)⟩
        rw [faceInclusion_val]
        exact StandardSimplex.support_subset _
      · exact fun h => h.1
    rw [heq]
    have h1 : IsOpen (faceInclusion K ⟨σ, hσ⟩ ⁻¹' (f.realizationMap ⁻¹' W ∩ St K a)) :=
      hO.preimage (continuous_faceInclusion K ⟨σ, hσ⟩)
    exact h1.preimage (continuous_liftPt hinj hστ)
  · convert isOpen_empty
    ext y
    simp only [Set.mem_preimage, Set.mem_empty_iff_false, iff_false]
    intro hy
    have h1 := mem_St.1 (hW hy)
    rw [faceInclusion_val] at h1
    exact hb (StandardSimplex.support_subset y h1)

/-- **A simplicial covering realizes to a covering map.** -/
theorem isCoveringMap_realizationMap : IsCoveringMap f.realizationMap := by
  intro y
  obtain ⟨b, hb⟩ := L.exists_mem_openStarRealization y
  by_cases hne : ∃ a, f a = b
  · obtain ⟨a₀, rfl⟩ := hne
    haveI : Nonempty (Realization L → Realization K) := ⟨fun _ => vertex K a₀⟩
    let ι := {a : α // f a = f a₀}
    letI : TopologicalSpace ι := ⊥
    have : DiscreteTopology ι := ⟨rfl⟩
    have : Nonempty ι := ⟨⟨a₀, rfl⟩⟩
    let t := (isOpen_openStarRealization L (f a₀)).trivializationDiscrete
      (f := f.realizationMap) (fun i : ι => St K i.1) _
      (fun i W hW => isOpen_iff_St hf (a := i.1) (by rw [i.2]; exact hW))
      (fun i => injOn_St hf i.1)
      (fun i => by have h := surjOn_St hf i.1; rwa [i.2] at h)
      (fun i j hij => disjoint_St hf (fun h => hij (Subtype.ext h)) (i.2.trans j.2.symm))
      (fun x hx => by
        obtain ⟨a, ha, hxa⟩ := exists_of_mem_preimage hf hx
        exact Set.mem_iUnion.2 ⟨⟨a, ha⟩, hxa⟩)
    exact (IsEvenlyCovered.of_trivialization (t := t) hb).to_isEvenlyCovered_preimage
  · push_neg at hne
    have hempty : f.realizationMap ⁻¹' St L b = ∅ := by
      ext x
      simp only [Set.mem_preimage, Set.mem_empty_iff_false, iff_false]
      intro hx
      obtain ⟨a, ha, -⟩ := exists_of_mem_preimage hf hx
      exact hne a ha
    haveI : IsEmpty (f.realizationMap ⁻¹' {y}) := by
      refine ⟨fun x => ?_⟩
      have : (x : Realization K) ∈ f.realizationMap ⁻¹' St L b := by
        rw [Set.mem_preimage, x.2]; exact hb
      rw [hempty] at this
      exact this
    exact IsEvenlyCovered.of_preimage_eq_empty _
      ((isOpen_openStarRealization L b).mem_nhds hb) hempty

end SimplicialCovering

end CDCompact.Bridge
