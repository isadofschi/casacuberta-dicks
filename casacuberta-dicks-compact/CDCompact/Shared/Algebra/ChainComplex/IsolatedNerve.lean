/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Embed
import CDCompact.Shared.AlgebraicTopology.OrderComplex.HomologyModule

/-!
# Order complexes: transfer along embeddings, isolated points

* `NerveHomDimLE α m`: the order complex of `α` is homologically `m`-dimensional (chain level:
  reduced homology vanishes above `m` and `H_m` is free).
* `exactAt_inP_range_iff`: for an order embedding `f : α ↪o β`, `Δ(range f) ⊆ Δ(β)` and `Δ(α)`
  have the same exactness (both directions; `exactAt_of_embed` is one of them).
* `exactAt_inP_image_iff`: exactness of `Δ(A)` is the same in `Δ(α)` and, through `f`, in `Δ(β)`.
* `exactAt_inP_orderIso_iff`: invariance of exactness of `Δ(P)` under order automorphisms.
* `nerveHomDimLE_zero_of_isolated`: if every comparable pair of `α` lies in `A ⊆ α` and `Δ(A)`
  has no reduced homology in positive degrees, then `Δ(α)` is homologically `0`-dimensional.
  Higher chains live in `A`, and `H̃_0(α)` embeds in the free module on the points outside `A`.
-/

open Set Finsupp CDCompact.Smith

namespace CDCompact

open CDCompact.Nerve

/-- **The order complex of `α` is homologically `m`-dimensional** (chain level): `H_k = 0` for
`k > m` and `H_m` is free. -/
def NerveHomDimLE (α : Type) [PartialOrder α] (m : ℕ) : Prop :=
  (∀ k, m < k → ExactAt (C := fun n => oS α n →₀ ℤ) (od α) (fun _ => ⊤) (k + 1)) ∧
  Module.Free ℤ (Hom (od α) (fun _ => ⊤) (m + 1))

/-- The empty poset is homologically `m`-dimensional. -/
lemma nerveHomDimLE_of_isEmpty (α : Type) [PartialOrder α] [IsEmpty α] (m : ℕ) :
    NerveHomDimLE α m := by
  have hE : ∀ n, IsEmpty (oS α (n + 2)) := fun n =>
    ⟨fun σ => IsEmpty.false (σ.1 0)⟩
  refine ⟨fun k _ z _ _ => ⟨0, zero_mem _, ?_⟩, ?_⟩
  · rw [map_zero, eq_zero_of_isEmpty' (hE k) z]
  · have : Subsingleton (cyc (od α) (fun _ => ⊤) (m + 1)) :=
      ⟨fun a b => Subtype.ext ((eq_zero_of_isEmpty' (hE m) _).trans
        (eq_zero_of_isEmpty' (hE m) _).symm)⟩
    infer_instance

end CDCompact

namespace CDCompact.Nerve

variable {α β : Type} [PartialOrder α] [PartialOrder β]

/-- **Exactness along an order embedding, both directions.** -/
theorem exactAt_inP_range_iff (f : α ↪o β) (m : ℕ) :
    ExactAt (od β) (fun k => supported ℤ ℤ (inP (range f) k)) m ↔
      ExactAt (C := fun n => oS α n →₀ ℤ) (od α) (fun _ => ⊤) m := by
  refine ⟨exactAt_of_embed f m, fun h z hz hdz => ?_⟩
  obtain ⟨z', rfl⟩ := exists_oMap f _ z hz
  have : od α m z' = 0 := oMap_injective f m (by rw [← od_oMap, hdz, map_zero])
  obtain ⟨w, -, hw⟩ := h z' Submodule.mem_top this
  exact ⟨oMap f _ w, oMap_mem f _ w, by rw [od_oMap, hw]⟩

/-- Exactness of `Δ(P)` inside `Δ(β)` is exactness of `Δ(P)` itself. -/
theorem exactAt_inP_iff_subtype (P : Set β) (m : ℕ) :
    ExactAt (od β) (fun k => supported ℤ ℤ (inP P k)) m ↔
      ExactAt (C := fun n => oS P n →₀ ℤ) (od P) (fun _ => ⊤) m := by
  have h := exactAt_inP_range_iff (OrderEmbedding.subtype (· ∈ P)) m
  rwa [show range (OrderEmbedding.subtype (· ∈ P)) = P by ext x; simp] at h

/-- **Exactness of `Δ(A)` transfers along an order embedding.** -/
theorem exactAt_inP_image_iff (f : α ↪o β) (A : Set α) (m : ℕ) :
    ExactAt (od α) (fun k => supported ℤ ℤ (inP A k)) m ↔
      ExactAt (od β) (fun k => supported ℤ ℤ (inP (f '' A) k)) m := by
  rw [exactAt_inP_iff_subtype]
  have h := exactAt_inP_range_iff ((OrderEmbedding.subtype (· ∈ A)).trans f) m
  rw [show range ((OrderEmbedding.subtype (· ∈ A)).trans f) = f '' A by ext x; simp] at h
  exact h.symm

/-- **Exactness of `Δ(P)` is invariant under order automorphisms.** -/
theorem exactAt_inP_orderIso_iff (e : β ≃o β) (P : Set β) (m : ℕ) :
    ExactAt (od β) (fun k => supported ℤ ℤ (inP P k)) m ↔
      ExactAt (od β) (fun k => supported ℤ ℤ (inP (e '' P) k)) m := by
  have h := exactAt_inP_image_iff e.toOrderEmbedding P m
  simpa using h

/-! ### Isolated points -/

section Isolated

variable (A : Set α) (hiso : ∀ x y : α, x < y → x ∈ A ∧ y ∈ A)

include hiso in
/-- Every vertex of a chain with at least two elements lies in `A`. -/
lemma chain_mem_of_isolated {n : ℕ} (σ : Chain α (n + 1)) (i : Fin (n + 2)) : σ.1 i ∈ A := by
  by_cases hi : i = 0
  · subst hi
    exact (hiso _ _ (σ.2 (Fin.lt_def.mpr (by simp)) : σ.1 0 < σ.1 (Fin.last (n + 1)))).1
  · exact (hiso _ _ (σ.2 (Fin.pos_of_ne_zero hi))).2

include hiso in
lemma mem_supported_of_isolated (n : ℕ) (z : oS α (n + 3) →₀ ℤ) :
    z ∈ supported ℤ ℤ (inP A (n + 3)) := by
  rw [mem_supported]
  intro σ _
  exact fun i => chain_mem_of_isolated A hiso (σ : Chain α (n + 1)) i

include hiso in
/-- **A poset whose comparabilities all lie in a homologically trivial part is homologically
`0`-dimensional.** -/
theorem nerveHomDimLE_zero_of_isolated
    (hA : ∀ m, 1 ≤ m → ExactAt (od α) (fun n => supported ℤ ℤ (inP A n)) m) :
    NerveHomDimLE α 0 := by
  classical
  refine ⟨fun k hk z _ hz => ?_, ?_⟩
  · obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
    obtain ⟨w, -, hw⟩ := hA (k' + 2) (by omega) z (mem_supported_of_isolated A hiso k' z) hz
    exact ⟨w, Submodule.mem_top, hw⟩
  · set P : ∀ n, Submodule ℤ (oS α n →₀ ℤ) := fun _ => ⊤
    let Θ : cyc (od α) P 1 →ₗ[ℤ] (↥(inP A 2)ᶜ →₀ ℤ) :=
      Finsupp.lsubtypeDomain (inP A 2)ᶜ ∘ₗ (cyc (od α) P 1).subtype
    have hker : LinearMap.ker Θ = (bdy (od α) P 1).comap (cyc (od α) P 1).subtype := by
      ext z
      rw [LinearMap.mem_ker, Submodule.mem_comap]
      constructor
      · intro h
        have hzA : (z : oS α 2 →₀ ℤ) ∈ supported ℤ ℤ (inP A 2) := by
          rw [mem_supported']
          intro x hx
          have := congrArg (fun f => f ⟨x, hx⟩) h
          simpa [Θ, Finsupp.lsubtypeDomain_apply] using this
        obtain ⟨w, -, hw⟩ := hA 1 le_rfl z hzA (LinearMap.mem_ker.mp z.2.2)
        exact ⟨w, Submodule.mem_top, hw⟩
      · rintro ⟨v, -, hvz⟩
        have hz : (z : oS α 2 →₀ ℤ) ∈ supported ℤ ℤ (inP A 2) := by
          rw [show (z : oS α 2 →₀ ℤ) = od α 2 v from hvz.symm]
          exact od_mem_inP A 2 (mem_supported_of_isolated A hiso 0 v)
        ext ⟨x, hx⟩
        simp only [Θ, LinearMap.comp_apply, Finsupp.lsubtypeDomain_apply,
          Finsupp.subtypeDomain_apply, Finsupp.coe_zero, Pi.zero_apply]
        exact (mem_supported' _ _).mp hz x hx
    have e2 : Hom (od α) P 1 ≃ₗ[ℤ] LinearMap.range Θ :=
      (Submodule.quotEquivOfEq _ _ hker.symm).trans Θ.quotKerEquivRange
    have := Submodule.free_of_isPrincipalIdealRing (LinearMap.range Θ)
    exact Module.Free.of_equiv e2.symm

end Isolated

end CDCompact.Nerve
