/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.OS.S0.NerveRemove
import CDCompact.Shared.AlgebraicTopology.OrderComplex.TopCone

/-!
# Quillen's retraction lemmas ([OS02, Lemma 0.3], [Quillen, 1.3–1.5]; homology form)

Both are applications of the vertex-set retraction criterion `qisoAt_of_vretract`
(`Shared/AlgebraicTopology/OrderComplex/VertexCarrier.lean`).
* `qisoAt_of_retraction` ([OS02, Lemma 0.3(a)]): let `r : S → T ⊆ S` be monotone with `r|_T = id`,
  and either `r ≤ id` or `r ≥ id`. Then `Δ(T) ⊆ Δ(S)` is a homology equivalence.
* `exactAt_of_inf_mem`, `exactAt_of_sup_mem` ([OS02, Lemma 0.3(b)]): if `H ↦ H ⊓ H₀` (resp.
  `H ↦ H ⊔ H₀`) maps a family `𝓗` with `H₀ ∈ 𝓗` into itself, then `Δ(𝓗)` is acyclic.
-/

open Finsupp Set CDCompact.Smith

namespace CDCompact.Nerve

variable {α : Type} [PartialOrder α]

/-- **[OS02, Lemma 0.3(a)], homology form.** -/
theorem qisoAt_of_retraction (S T : Set α) (hTS : T ⊆ S) (r : α → α)
    (hmono : ∀ x ∈ S, ∀ y ∈ S, x ≤ y → r x ≤ r y) (hrT : ∀ x ∈ S, r x ∈ T)
    (hrid : ∀ x ∈ T, r x = x) (hdir : (∀ x ∈ S, r x ≤ x) ∨ (∀ x ∈ S, x ≤ r x)) (m : ℕ) :
    QIsoAt (od α) (od α) (fun n => supported ℤ ℤ (inP T n))
      (fun n => supported ℤ ℤ (inP S n)) (fun _ => LinearMap.id) m := by
  have hmσ : ∀ {n} (σ : Chain α n), (∀ k, σ.1 k ∈ S) → ∀ i j, i ≤ j → r (σ.1 i) ≤ r (σ.1 j) :=
    fun σ hσ i j hij => hmono _ (hσ i) _ (hσ j) (σ.2.monotone hij)
  refine qisoAt_of_vretract S T hTS (fun _ σ => r '' verts σ) ?_ ?_ ?_ ?_ ?_ m
  · rintro n σ hσ _ ⟨_, ⟨k, rfl⟩, rfl⟩; exact hrT _ (hσ k)
  · intro n σ hσ m
    refine exactAt_cone (a := r (σ.1 0)) (show r (σ.1 0) ∈ r '' verts σ from ⟨_, ⟨0, rfl⟩, rfl⟩) ?_ m
    rintro _ ⟨_, ⟨k, rfl⟩, rfl⟩; exact hmσ σ hσ 0 k (Fin.zero_le k)
  · intro n σ hσ i; exact image_mono (verts_face_subset σ i)
  · intro n σ hσ
    ext x; constructor
    · rintro ⟨_, ⟨k, rfl⟩, rfl⟩; rw [hrid _ (hσ k)]; exact ⟨k, rfl⟩
    · rintro ⟨k, rfl⟩; exact ⟨_, ⟨k, rfl⟩, hrid _ (hσ k)⟩
  · intro n σ hσ m
    rcases hdir with hle | hge
    · refine exactAt_cone (a := r (σ.1 0)) (Or.inl ⟨_, ⟨0, rfl⟩, rfl⟩) ?_ m
      rintro _ (⟨_, ⟨k, rfl⟩, rfl⟩ | ⟨k, rfl⟩)
      · exact hmσ σ hσ 0 k (Fin.zero_le k)
      · exact (hle _ (hσ 0)).trans (σ.2.monotone (Fin.zero_le k))
    · refine exactAt_cone_top (t := r (σ.1 (Fin.last n))) (Or.inl ⟨_, ⟨_, rfl⟩, rfl⟩) ?_ m
      rintro _ (⟨_, ⟨k, rfl⟩, rfl⟩ | ⟨k, rfl⟩)
      · exact hmσ σ hσ k _ (Fin.le_last k)
      · exact (σ.2.monotone (Fin.le_last k)).trans (hge _ (hσ _))

section Lattice

variable {β : Type} [Lattice β]

/-- **[OS02, Lemma 0.3(b)], meets.** -/
theorem exactAt_of_inf_mem (𝓗 : Set β) {H₀ : β} (hH₀ : H₀ ∈ 𝓗)
    (hinf : ∀ H ∈ 𝓗, H ⊓ H₀ ∈ 𝓗) (m : ℕ) :
    ExactAt (od β) (fun n => supported ℤ ℤ (inP 𝓗 n)) m := by
  set T := {H | H ∈ 𝓗 ∧ H ≤ H₀}
  have hTS : T ⊆ 𝓗 := fun _ h => h.1
  have hq := qisoAt_of_retraction 𝓗 T hTS (· ⊓ H₀) (fun _ _ _ _ h => inf_le_inf_right _ h)
    (fun H hH => ⟨hinf H hH, inf_le_right⟩) (fun H hH => inf_eq_left.mpr hH.2)
    (Or.inl fun _ _ => inf_le_left) m
  exact (exactAt_of_qisoAt_id hTS hq).mp
    (exactAt_cone_top (P := T) (t := H₀) ⟨hH₀, le_rfl⟩ (fun _ h => h.2) m)

/-- **[OS02, Lemma 0.3(b)], joins.** -/
theorem exactAt_of_sup_mem (𝓗 : Set β) {H₀ : β} (hH₀ : H₀ ∈ 𝓗)
    (hsup : ∀ H ∈ 𝓗, H ⊔ H₀ ∈ 𝓗) (m : ℕ) :
    ExactAt (od β) (fun n => supported ℤ ℤ (inP 𝓗 n)) m := by
  set T := {H | H ∈ 𝓗 ∧ H₀ ≤ H}
  have hTS : T ⊆ 𝓗 := fun _ h => h.1
  have hq := qisoAt_of_retraction 𝓗 T hTS (· ⊔ H₀) (fun _ _ _ _ h => sup_le_sup_right h _)
    (fun H hH => ⟨hsup H hH, le_sup_right⟩) (fun H hH => sup_eq_left.mpr hH.2)
    (Or.inr fun _ _ => le_sup_left) m
  exact (exactAt_of_qisoAt_id hTS hq).mp
    (exactAt_cone (P := T) (a := H₀) ⟨hH₀, le_rfl⟩ (fun _ h => h.2) m)

end Lattice

end CDCompact.Nerve
