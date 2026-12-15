/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.OrderComplex.OrderChains
import CDCompact.Shared.AlgebraicTopology.OrderComplex.QIso

/-!
# Order complexes along order embeddings

An order embedding `f : α ↪o β` identifies `Δ(α)` with the subcomplex `Δ(range f)` of `Δ(β)`
(`oMap`). `exactAt_of_embed` transfers exactness from the subcomplex to `Δ(α)`, and
`qisoAt_of_embed` transfers homology isomorphisms `Δ(range (e ∘ i)) ⊆ Δ(range e)` to
`Δ(α₀) → Δ(α)`. `Set.inclusionOrderEmbedding`: the inclusion of subsets of a preorder as an order
embedding.
-/

open Finsupp CDCompact.Smith Set

namespace Set

variable {α : Type*} [Preorder α] {s t : Set α}

/-- The inclusion `s ⊆ t` of subsets of a preorder, as an order embedding. -/
def inclusionOrderEmbedding (h : s ⊆ t) : s ↪o t where
  toFun := Set.inclusion h
  inj' := Set.inclusion_injective h
  map_rel_iff' := Iff.rfl

@[simp] lemma coe_inclusionOrderEmbedding (h : s ⊆ t) :
    (inclusionOrderEmbedding h : s → t) = Set.inclusion h := rfl

lemma range_inclusionOrderEmbedding_trans_subtype (h : s ⊆ t) :
    range ((inclusionOrderEmbedding h).trans (OrderEmbedding.subtype (· ∈ t))) = s := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩; exact y.2
  · intro hx; exact ⟨⟨x, hx⟩, rfl⟩

end Set

namespace CDCompact.Nerve

variable {α β : Type} [PartialOrder α] [PartialOrder β] (f : α ↪o β)

/-- Chains are pushed forward along `f`. -/
def chainMap {n : ℕ} (σ : Chain α n) : Chain β n := ⟨f ∘ σ.1, f.strictMono.comp σ.2⟩

lemma chainMap_face {n : ℕ} (σ : Chain α (n + 1)) (i : Fin (n + 2)) :
    chainMap f (σ.face i) = (chainMap f σ).face i := rfl

lemma chainMap_injective {n : ℕ} : Function.Injective (chainMap f (n := n)) := fun _ _ h =>
  Subtype.ext (funext fun k => f.injective (congrFun (congrArg Subtype.val h) k))

/-- The chain map `Δ(α) → Δ(β)`. -/
noncomputable def oMap : ∀ m, (oS α m →₀ ℤ) →ₗ[ℤ] (oS β m →₀ ℤ)
  | 0 => 0
  | 1 => lmapDomain ℤ ℤ (fun _ => PUnit.unit)
  | n + 2 => lmapDomain ℤ ℤ (chainMap f (n := n))

lemma bdChain_chainMap {n : ℕ} (σ : Chain α (n + 1)) :
    bdChain (chainMap f σ) = mapDomain (chainMap f) (bdChain σ) := by
  rw [bdChain, bdChain, ← lmapDomain_apply ℤ ℤ, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_zsmul, lmapDomain_apply, mapDomain_single, chainMap_face]

lemma od_oMap : ∀ m (x : oS α (m + 1) →₀ ℤ), od β m (oMap f (m + 1) x) = oMap f m (od α m x)
  | 0, _ => rfl
  | 1, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
    | single σ c =>
      change od β 1 (mapDomain (chainMap f) (single (σ : Chain α 0) c)) =
        mapDomain _ (od α 1 (single σ c))
      rw [mapDomain_single, od_one_single, od_one_single, mapDomain_single]
  | n + 2, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
    | single σ c =>
      change od β (n + 2) (mapDomain (chainMap f) (single (σ : Chain α (n + 1)) c)) =
        mapDomain (chainMap f) (od α (n + 2) (single σ c))
      rw [mapDomain_single, od_two_single, od_two_single, mapDomain_smul, bdChain_chainMap]

lemma oMap_injective : ∀ m, Function.Injective (oMap f m)
  | 0 => fun a b _ => by ext s; exact isEmptyElim (α := PEmpty) s
  | 1 => mapDomain_injective (fun _ _ _ => Subsingleton.elim _ _)
  | n + 2 => mapDomain_injective (chainMap_injective f)

lemma oMap_mem : ∀ m (x : oS α m →₀ ℤ), oMap f m x ∈ supported ℤ ℤ (inP (range f) m)
  | 0, _ => by rw [show inP (range f) 0 = univ from rfl, supported_univ]; exact Submodule.mem_top
  | 1, _ => by rw [show inP (range f) 1 = univ from rfl, supported_univ]; exact Submodule.mem_top
  | n + 2, x => by
    classical
    rw [mem_supported]
    intro τ hτ
    obtain ⟨σ, -, rfl⟩ := Finset.mem_image.mp (mapDomain_support hτ)
    exact fun i => ⟨σ.1 i, rfl⟩

lemma exists_oMap : ∀ m (w : oS β m →₀ ℤ), w ∈ supported ℤ ℤ (inP (range f) m) →
    ∃ w', oMap f m w' = w
  | 0, w, _ => ⟨0, by ext s; exact isEmptyElim (α := PEmpty) s⟩
  | 1, w, _ => ⟨w, by
      change mapDomain (fun _ => PUnit.unit) w = w
      rw [show (fun _ : PUnit => PUnit.unit) = id from funext fun _ => rfl, mapDomain_id]⟩
  | n + 2, w, hw => by
    have hsub : inP (range f) (n + 2) ⊆ chainMap f '' (univ : Set (Chain α n)) := by
      intro τ hτ
      choose g hg using (hτ : ∀ i, τ.1 i ∈ range f)
      refine ⟨⟨g, fun i j hij => ?_⟩, trivial, Subtype.ext (funext fun i => hg i)⟩
      have := τ.2 hij
      rw [← hg i, ← hg j] at this
      exact f.lt_iff_lt.mp this
    have hw' := supported_mono hsub hw
    rw [← lmapDomain_supported] at hw'
    obtain ⟨w', -, rfl⟩ := hw'
    exact ⟨w', rfl⟩

/-- **Exactness along an order embedding.** -/
theorem exactAt_of_embed (m : ℕ)
    (h : ExactAt (od β) (fun k => supported ℤ ℤ (inP (range f) k)) m) :
    ExactAt (C := fun n => oS α n →₀ ℤ) (od α) (fun _ => ⊤) m := by
  intro z _ hz
  obtain ⟨w, hw, hwz⟩ := h (oMap f (m + 1) z) (oMap_mem f _ z) (by rw [od_oMap, hz, map_zero])
  obtain ⟨w', rfl⟩ := exists_oMap f _ w hw
  refine ⟨w', Submodule.mem_top, oMap_injective f (m + 1) ?_⟩
  rw [← od_oMap, hwz]

lemma oMap_comp {α β γ : Type} [PartialOrder α] [PartialOrder β] [PartialOrder γ]
    (g : α ↪o β) (f : β ↪o γ) : ∀ m x, oMap f m (oMap g m x) = oMap (g.trans f) m x
  | 0, x => by ext s; exact isEmptyElim (α := PEmpty) s
  | 1, x => by
    change mapDomain _ (mapDomain _ x) = mapDomain _ x
    rw [← mapDomain_comp]
  | n + 2, x => by
    change mapDomain _ (mapDomain _ x) = mapDomain _ x
    rw [← mapDomain_comp]; rfl

/-- **Transfer of `QIsoAt` along order embeddings**: a homology isomorphism between the
supported complexes `Δ(range (e ∘ i)) ⊆ Δ(range e)` is one between `Δ(α₀) → Δ(α)`. -/
theorem qisoAt_of_embed {α₀ α β : Type} [PartialOrder α₀] [PartialOrder α] [PartialOrder β]
    (i : α₀ ↪o α) (e : α ↪o β) (m : ℕ)
    (h : QIsoAt (od β) (od β) (fun n => supported ℤ ℤ (inP (range (i.trans e)) n))
      (fun n => supported ℤ ℤ (inP (range e) n)) (fun _ => LinearMap.id) m) :
    QIsoAt (A := oS α₀) (od α₀) (od α) (fun _ => ⊤) (fun _ => ⊤) (oMap i) m := by
  constructor
  · intro z _ hz
    obtain ⟨x, hx, hdx, w, hw, hzw⟩ := h.1 (oMap e (m + 1) z) (oMap_mem e _ z)
      (by rw [od_oMap, hz, map_zero])
    obtain ⟨x', rfl⟩ := exists_oMap (i.trans e) _ x hx
    obtain ⟨w', rfl⟩ := exists_oMap e _ w hw
    refine ⟨x', Submodule.mem_top, oMap_injective (i.trans e) m ?_, w', Submodule.mem_top,
      oMap_injective e (m + 1) ?_⟩
    · rw [← od_oMap, hdx, map_zero]
    · rw [map_sub, oMap_comp, ← od_oMap, ← hzw]; rfl
  · intro x _ hdx w _ hfw
    obtain ⟨v, hv, hdv⟩ := h.2 (oMap (i.trans e) (m + 1) x) (oMap_mem _ _ x)
      (by rw [od_oMap, hdx, map_zero]) (oMap e (m + 2) w) (oMap_mem e _ w)
      (by rw [od_oMap, ← hfw, oMap_comp]; rfl)
    obtain ⟨v', rfl⟩ := exists_oMap (i.trans e) _ v hv
    exact ⟨v', Submodule.mem_top, oMap_injective (i.trans e) (m + 1) (by rw [← od_oMap]; exact hdv)⟩

end CDCompact.Nerve
