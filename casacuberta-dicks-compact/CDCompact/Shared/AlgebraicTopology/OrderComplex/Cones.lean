/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.OrderComplex.OrderChains

/-!
# Unions of cones over an order complex

Let `P ⊆ Q` and let `t₁ ≠ t₂ ∈ Q` lie above every element of `P`, with `t₁` maximal in `Q` and
everything in `Q` below `t₁` lying in `P`. Then exactness of `Δ(Q)` in degree `n + 3` implies
exactness of `Δ(P)` in degree `n + 2` (`exactAt_of_two_tops`): positive-dimensional cycles of
`Δ(P)` bound.

It is used for the step "`Nv((𝓕_+)_{>H})` is a union of `k ≥ 2` cones on `Nv(𝓕_{>H})`, so
`Nv(𝓕_{>H})` is homologically `0`-dimensional" in the proof of [OS02, Thm. 4.1].

* `app t` appends the top `t`. On a cycle `z`, `∂(z * t) = ± z`, so `z * t₁ - z * t₂` is a cycle
  of `Δ(Q)`.
* `drop t` deletes a final `t`. It commutes with `∂` on `Δ(Q)` and sends `z * t₁ - z * t₂` to `z`.
  So if `z * t₁ - z * t₂ = ∂W`, then `z = ∂(drop W)`.
-/

open Finsupp CDCompact.Smith

namespace CDCompact.Nerve

variable {ι : Type} [PartialOrder ι]

/-- Appending a top vertex. -/
def Chain.snoc {n : ℕ} (σ : Chain ι n) (t : ι) (h : σ.1 (Fin.last n) < t) : Chain ι (n + 1) :=
  ⟨Fin.snoc σ.1 t, by
    refine Fin.strictMono_iff_lt_succ.mpr fun i => ?_
    refine Fin.lastCases ?_ (fun j => ?_) i
    · simpa [Fin.snoc_castSucc, Fin.snoc_last] using h
    · have e : j.castSucc.succ = j.succ.castSucc := Fin.ext (by simp)
      rw [e, Fin.snoc_castSucc, Fin.snoc_castSucc]
      exact σ.2 (Fin.castSucc_lt_succ (i := j))⟩

lemma last_face_le {n : ℕ} (σ : Chain ι (n + 1)) (i : Fin (n + 2)) :
    (σ.face i).1 (Fin.last n) ≤ σ.1 (Fin.last (n + 1)) :=
  σ.2.monotone (Fin.le_last _)

lemma snoc_face_last {n : ℕ} (σ : Chain ι n) (t : ι) (h : σ.1 (Fin.last n) < t) :
    (Chain.snoc σ t h).face (Fin.last (n + 1)) = σ := by
  apply Subtype.ext; funext k
  simp [Chain.face, Chain.snoc, Fin.succAbove_last]

lemma snoc_face_castSucc {n : ℕ} (σ : Chain ι (n + 1)) (t : ι) (h : σ.1 (Fin.last (n + 1)) < t)
    (i : Fin (n + 2)) (h' : (σ.face i).1 (Fin.last n) < t) :
    (Chain.snoc σ t h).face i.castSucc = Chain.snoc (σ.face i) t h' := by
  apply Subtype.ext; funext k
  refine Fin.lastCases ?_ (fun k => ?_) k
  · have : i.castSucc.succAbove (Fin.last (n + 1)) = Fin.last (n + 2) := by
      rw [Fin.succAbove_of_le_castSucc _ _ (Fin.castSucc_le_castSucc_iff.mpr (Fin.le_last i))]
      simp
    simp [Chain.face, Chain.snoc, this]
  · have : i.castSucc.succAbove k.castSucc = (i.succAbove k).castSucc := by
      rcases i with ⟨i, hi⟩; rcases k with ⟨k, hk⟩
      simp only [Fin.succAbove, Fin.lt_def, Fin.val_castSucc]
      split_ifs <;> simp_all
    simp [Chain.face, Chain.snoc, this]

variable (t : ι)

open Classical in
/-- Append `t` (when possible). -/
noncomputable def app (n : ℕ) : (Chain ι n →₀ ℤ) →ₗ[ℤ] (Chain ι (n + 1) →₀ ℤ) :=
  linearCombination ℤ (fun σ => if h : σ.1 (Fin.last n) < t then single (Chain.snoc σ t h) 1 else 0)

open Classical in
/-- Delete a final `t`. -/
noncomputable def drop (n : ℕ) : (Chain ι (n + 1) →₀ ℤ) →ₗ[ℤ] (Chain ι n →₀ ℤ) :=
  linearCombination ℤ (fun τ => if τ.1 (Fin.last (n + 1)) = t then
    single (τ.face (Fin.last (n + 1))) 1 else 0)

variable {t}

lemma app_single {n : ℕ} (σ : Chain ι n) (h : σ.1 (Fin.last n) < t) :
    app t n (single σ 1) = single (Chain.snoc σ t h) 1 := by
  classical
  simp only [app, linearCombination_single, one_smul, h, ↓reduceDIte]

lemma drop_single_of_eq {n : ℕ} (τ : Chain ι (n + 1)) (h : τ.1 (Fin.last (n + 1)) = t) :
    drop t n (single τ 1) = single (τ.face (Fin.last (n + 1))) 1 := by
  classical
  simp only [drop, linearCombination_single, one_smul, h, ↓reduceIte]

lemma drop_single_of_ne {n : ℕ} (τ : Chain ι (n + 1)) (h : τ.1 (Fin.last (n + 1)) ≠ t) :
    drop t n (single τ 1) = 0 := by
  classical
  simp only [drop, linearCombination_single, one_smul, h, ↓reduceIte]

lemma drop_snoc {n : ℕ} (σ : Chain ι n) (h : σ.1 (Fin.last n) < t) :
    drop t n (single (Chain.snoc σ t h) 1) = single σ 1 := by
  rw [drop_single_of_eq _ (by simp [Chain.snoc]), snoc_face_last]

/-- **`∂(σ * t) = (∂σ) * t ± σ`.** -/
lemma bdChain_snoc {n : ℕ} (σ : Chain ι (n + 1)) (h : σ.1 (Fin.last (n + 1)) < t) :
    bdChain (Chain.snoc σ t h) =
      app t n (bdChain σ) + (-1 : ℤ) ^ (n + 2) • single σ 1 := by
  rw [bdChain, Fin.sum_univ_castSucc, snoc_face_last, Fin.val_last]
  congr 1
  rw [bdChain, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  have h' : (σ.face i).1 (Fin.last n) < t := lt_of_le_of_lt (last_face_le σ i) h
  rw [map_zsmul, app_single _ h', snoc_face_castSucc σ t h i h', Fin.val_castSucc]

lemma drop_app_bdChain {k : ℕ} (σ : Chain ι (k + 1)) (h : σ.1 (Fin.last (k + 1)) < t) :
    drop t k (app t k (bdChain σ)) = bdChain σ := by
  rw [bdChain, map_sum, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  have h' : (σ.face i).1 (Fin.last k) < t := lt_of_le_of_lt (last_face_le σ i) h
  rw [map_zsmul, map_zsmul, app_single _ h', drop_snoc]

lemma snoc_face_last_eq {k : ℕ} (τ : Chain ι (k + 1)) (h : τ.1 (Fin.last (k + 1)) = t)
    (h' : (τ.face (Fin.last (k + 1))).1 (Fin.last k) < t) :
    Chain.snoc (τ.face (Fin.last (k + 1))) t h' = τ := by
  apply Subtype.ext; funext j
  refine Fin.lastCases ?_ (fun j => ?_) j
  · simp [Chain.snoc, h]
  · simp [Chain.snoc, Chain.face, Fin.succAbove_last]

/-- **`drop t` commutes with `∂`** on chains whose top `t` is maximal. -/
lemma drop_bdChain {Q : Set ι} (hmax : ∀ x ∈ Q, ¬ t < x) {k : ℕ} (τ : Chain ι (k + 2))
    (hτ : ∀ i, τ.1 i ∈ Q) :
    drop t k (bdChain τ) = od ι (k + 2) (drop t (k + 1) (single τ 1)) := by
  by_cases hl : τ.1 (Fin.last (k + 2)) = t
  · have hσ : (τ.face (Fin.last (k + 2))).1 (Fin.last (k + 1)) < t := by
      rw [← hl]
      simp only [Chain.face, Function.comp_apply, Fin.succAbove_last]
      exact τ.2 (Fin.castSucc_lt_last _)
    conv_lhs => rw [← snoc_face_last_eq τ hl hσ]
    rw [bdChain_snoc _ hσ, map_add, drop_app_bdChain _ hσ, map_zsmul,
      drop_single_of_ne _ hσ.ne, smul_zero, add_zero, drop_single_of_eq _ hl, od_two_single,
      one_smul]
  · -- `t` does not occur in `τ`
    have hnot : ∀ j, τ.1 j ≠ t := by
      intro j hj
      rcases (Fin.le_last j).lt_or_eq with hlt | heq
      · exact hmax _ (hτ _) (hj ▸ τ.2 hlt)
      · exact hl (heq ▸ hj)
    rw [drop_single_of_ne _ hl, map_zero, bdChain, map_sum]
    refine Finset.sum_eq_zero fun i _ => ?_
    rw [map_zsmul, drop_single_of_ne (τ.face i) (hnot _), smul_zero]

section Tops

variable {P Q : Set ι} {t₁ t₂ : ι}

/-- `∂(z * t) = (∂z) * t ± z` for chains in `P` below `t`. -/
lemma od_app {n : ℕ} (hlt : ∀ p ∈ P, p < t) {z : Chain ι (n + 1) →₀ ℤ}
    (hz : z ∈ supported ℤ ℤ (inP P (n + 3))) :
    od ι (n + 3) (app t (n + 1) z) = app t n (od ι (n + 2) z) + (-1 : ℤ) ^ (n + 2) • z := by
  let L : (Chain ι (n + 1) →₀ ℤ) →ₗ[ℤ] (Chain ι (n + 1) →₀ ℤ) :=
    od ι (n + 3) ∘ₗ app t (n + 1) - app t n ∘ₗ od ι (n + 2) -
      (-1 : ℤ) ^ (n + 2) • (LinearMap.id : (Chain ι (n + 1) →₀ ℤ) →ₗ[ℤ] _)
  have h := map_mem_of_supported L ⊥ (fun σ hσ => by
    have hσt : σ.1 (Fin.last (n + 1)) < t := hlt _ (hσ _)
    rw [Submodule.mem_bot]
    simp only [L, LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.smul_apply,
      LinearMap.id_apply]
    rw [app_single _ hσt, od_two_single, one_smul, bdChain_snoc _ hσt, od_two_single, one_smul]
    abel) z hz
  rw [Submodule.mem_bot] at h
  simp only [L, LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.smul_apply,
    LinearMap.id_apply] at h
  rw [sub_eq_zero, sub_eq_iff_eq_add] at h
  rw [h]; exact add_comm _ _

/-- **Two tops make positive-dimensional cycles bound.** -/
theorem exactAt_of_two_tops (hPQ : P ⊆ Q) (ht₁ : t₁ ∈ Q) (ht₂ : t₂ ∈ Q) (hne : t₁ ≠ t₂)
    (hlt₁ : ∀ p ∈ P, p < t₁) (hlt₂ : ∀ p ∈ P, p < t₂) (hmax : ∀ x ∈ Q, ¬ t₁ < x)
    (hbelow : ∀ x ∈ Q, x < t₁ → x ∈ P) (n : ℕ)
    (hQ : ExactAt (od ι) (fun m => supported ℤ ℤ (inP Q m)) (n + 3)) :
    ExactAt (od ι) (fun m => supported ℤ ℤ (inP P m)) (n + 2) := by
  intro z hz hdz
  change Chain ι (n + 1) →₀ ℤ at z
  let u : Chain ι (n + 2) →₀ ℤ := app t₁ (n + 1) z - app t₂ (n + 1) z
  -- `u` lies in `Δ(Q)`
  have happ_mem : ∀ t ∈ Q, (∀ p ∈ P, p < t) →
      app t (n + 1) z ∈ supported ℤ ℤ (inP Q (n + 4)) := by
    intro t ht hlt
    refine map_mem_of_supported _ _ (fun σ hσ => ?_) z hz
    rw [app_single _ (hlt _ (hσ _))]
    refine single_mem_supported ℤ 1 fun i => ?_
    refine Fin.lastCases ?_ (fun j => ?_) i
    · simpa [Chain.snoc] using ht
    · simpa [Chain.snoc] using hPQ (hσ j)
  have hu : u ∈ supported ℤ ℤ (inP Q (n + 4)) :=
    sub_mem (happ_mem t₁ ht₁ hlt₁) (happ_mem t₂ ht₂ hlt₂)
  have hdu : od ι (n + 3) u = 0 := by
    change od ι (n + 2) z = 0 at hdz
    simp only [u, map_sub, od_app hlt₁ hz, od_app hlt₂ hz, hdz, map_zero, zero_add, sub_self]
  obtain ⟨W, hW, hdW⟩ := hQ u hu hdu
  change Chain ι (n + 3) →₀ ℤ at W
  -- `drop t₁` sends `u` to `z`
  have hdrop_u : drop t₁ (n + 1) u = z := by
    have h1 := map_mem_of_supported (drop t₁ (n + 1) ∘ₗ app t₁ (n + 1) - LinearMap.id) ⊥
      (fun σ hσ => by
        rw [Submodule.mem_bot, LinearMap.sub_apply, LinearMap.comp_apply,
          app_single _ (hlt₁ _ (hσ _)), drop_snoc, LinearMap.id_apply, sub_self]) z hz
    have h2 := map_mem_of_supported (drop t₁ (n + 1) ∘ₗ app t₂ (n + 1)) ⊥
      (fun σ hσ => by
        rw [Submodule.mem_bot, LinearMap.comp_apply, app_single _ (hlt₂ _ (hσ _)),
          drop_single_of_ne _ (by simpa [Chain.snoc] using hne.symm)]) z hz
    rw [Submodule.mem_bot, LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.id_apply,
      sub_eq_zero] at h1
    rw [Submodule.mem_bot, LinearMap.comp_apply] at h2
    simp only [u, map_sub, h1, h2, sub_zero]
  -- `drop t₁` commutes with `∂` on `Δ(Q)`
  have hcomm : drop t₁ (n + 1) (od ι (n + 4) W) = od ι (n + 3) (drop t₁ (n + 2) W) := by
    have h := map_mem_of_supported
      (drop t₁ (n + 1) ∘ₗ od ι (n + 4) - od ι (n + 3) ∘ₗ drop t₁ (n + 2)) ⊥
      (fun τ hτ => by
        rw [Submodule.mem_bot, LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.comp_apply,
          od_two_single, one_smul, drop_bdChain hmax τ hτ, sub_self]) W hW
    rwa [Submodule.mem_bot, LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.comp_apply,
      sub_eq_zero] at h
  refine ⟨drop t₁ (n + 2) W, ?_, ?_⟩
  · refine map_mem_of_supported _ _ (fun τ hτ => ?_) W hW
    by_cases hl : τ.1 (Fin.last (n + 3)) = t₁
    · rw [drop_single_of_eq _ hl]
      refine single_mem_supported ℤ 1 fun j => hbelow _ (hτ _) ?_
      rw [← hl]
      simp only [Chain.face, Function.comp_apply, Fin.succAbove_last]
      exact τ.2 (Fin.castSucc_lt_last _)
    · rw [drop_single_of_ne _ hl]; exact zero_mem _
  · rw [← hcomm, hdW, hdrop_u]

end Tops

end CDCompact.Nerve
