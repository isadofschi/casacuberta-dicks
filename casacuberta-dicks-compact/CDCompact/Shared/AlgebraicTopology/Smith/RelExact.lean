/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Abstract

/-!
# Relative exactness for based complexes (for [OS02, Prop. 5.6])

For a based complex `d : ℤ[A (n+1)] → ℤ[A n]` and cell families `Y' ⊆ Y`, `RelExactAt d Y Y' m`
is exactness of the relative complex `ℤ[Y] / ℤ[Y']`, written in elementwise form.

* `exactAt_of_relExactAt`: if `Y'` is exact and `Y / Y'` is exact, then `Y` is exact (one
  half of the long exact sequence).
* `relExactAt_of_exactAt`: if `Y` and `Y'` are exact, so is `Y / Y'`.
* `relExactAt_map`: relative exactness transfers along a cellular chain map. The map must send
  `Y` into `Ŷ` and `Y'` into `Ŷ'`, and restrict to a bijection between the cells of
  `Y ∖ Y'` and those of `Ŷ ∖ Ŷ'`.
* `exactAt_of_injective`: exactness transfers along an injective cellular chain map onto a
  family.
-/

open Finsupp Set

namespace CDCompact.Smith

variable {A : ℕ → Type*} (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))

/-- Exactness of `ℤ[Y] / ℤ[Y']` in degree `m + 1`. -/
def RelExactAt (Y Y' : ∀ n, Set (A n)) (m : ℕ) : Prop :=
  ∀ z ∈ supported ℤ ℤ (Y (m + 1)), d m z ∈ supported ℤ ℤ (Y' m) →
    ∃ w ∈ supported ℤ ℤ (Y (m + 2)), z - d (m + 1) w ∈ supported ℤ ℤ (Y' (m + 1))

/-- A family is closed under `d`. -/
def FamClosed (Y : ∀ n, Set (A n)) : Prop :=
  ∀ n, ∀ z ∈ supported ℤ ℤ (Y (n + 1)), d n z ∈ supported ℤ ℤ (Y n)

variable {d}

lemma relExactAt_empty_iff {Y : ∀ n, Set (A n)} {m : ℕ} :
    RelExactAt d Y (fun _ => ∅) m ↔ ExactAt d (fun n => supported ℤ ℤ (Y n)) m := by
  simp only [RelExactAt, ExactAt, supported_empty, Submodule.mem_bot, sub_eq_zero]
  constructor
  · intro h z hz hdz
    obtain ⟨w, hw, hwz⟩ := h z hz hdz
    exact ⟨w, hw, hwz.symm⟩
  · intro h z hz hdz
    obtain ⟨w, hw, hwz⟩ := h z hz hdz
    exact ⟨w, hw, hwz.symm⟩

/-- **Exactness from a subfamily and the quotient.** -/
lemma exactAt_of_relExactAt (hdd : ∀ n x, d n (d (n + 1) x) = 0) {Y Y' : ∀ n, Set (A n)}
    (hsub : ∀ n, Y' n ⊆ Y n) {m : ℕ} (h' : ExactAt d (fun n => supported ℤ ℤ (Y' n)) m)
    (hr : RelExactAt d Y Y' m) : ExactAt d (fun n => supported ℤ ℤ (Y n)) m := by
  intro z hz hdz
  obtain ⟨w, hw, hzw⟩ := hr z hz (by rw [hdz]; exact zero_mem _)
  obtain ⟨w', hw', hdw'⟩ := h' _ hzw (by rw [map_sub, hdz, hdd, sub_zero])
  refine ⟨w + w', add_mem hw (supported_mono (hsub _) hw'), ?_⟩
  rw [map_add, hdw']; abel

/-- **The quotient of two exact families is exact.** -/
lemma relExactAt_of_exactAt (hdd : ∀ n x, d n (d (n + 1) x) = 0) (h0 : IsEmpty (A 0))
    {Y Y' : ∀ n, Set (A n)} (hsub : ∀ n, Y' n ⊆ Y n) {m : ℕ}
    (h : ExactAt d (fun n => supported ℤ ℤ (Y n)) m)
    (h' : ∀ k, m = k + 1 → ExactAt d (fun n => supported ℤ ℤ (Y' n)) k) :
    RelExactAt d Y Y' m := by
  intro z hz hdz
  match m, z, hz, hdz, h, h' with
  | 0, z, hz, _, h, _ =>
    obtain ⟨w, hw, hwz⟩ := h z hz (by ext a; exact isEmptyElim a)
    exact ⟨w, hw, by rw [hwz, sub_self]; exact zero_mem _⟩
  | k + 1, z, hz, hdz, h, h' =>
    obtain ⟨w', hw', hdw'⟩ := h' k rfl _ hdz (hdd k z)
    obtain ⟨w, hw, hdw⟩ := h (z - w') (sub_mem hz (supported_mono (hsub _) hw'))
      (by rw [map_sub, hdw', sub_self])
    exact ⟨w, hw, by rw [hdw, sub_sub_cancel]; exact hw'⟩

/-! ### Transfer along cellular chain maps -/

variable {B : ℕ → Type*} {e : ∀ n, (B (n + 1) →₀ ℤ) →ₗ[ℤ] (B n →₀ ℤ)}

/-- Splitting a chain along a set. -/
lemma split_supported {α : Type*} (T : Set α) (z : α →₀ ℤ) :
    ∃ z₁ z₂, z = z₁ + z₂ ∧ z₂ ∈ supported ℤ ℤ T ∧ ∀ a ∈ z₁.support, a ∉ T := by
  classical
  refine ⟨z.filter (· ∉ T), z.filter (· ∈ T), ?_, ?_, ?_⟩
  · ext a; by_cases h : a ∈ T <;> simp [h]
  · rw [mem_supported]; intro a ha
    by_contra h; exact Finsupp.mem_support_iff.mp ha (Finsupp.filter_apply_neg _ _ h)
  · intro a ha h; exact Finsupp.mem_support_iff.mp ha (Finsupp.filter_apply_neg _ _ (not_not.mpr h))

/-- **Relative exactness transfers along a cellular chain map** that is bijective on the
relative cells. -/
lemma relExactAt_map (f : ∀ n, A n → B n)
    (hc : ∀ n x, e n (mapDomain (f (n + 1)) x) = mapDomain (f n) (d n x))
    {Y Y' : ∀ n, Set (A n)} {Ŷ Ŷ' : ∀ n, Set (B n)} (hclY : FamClosed d Y)
    (hclŶ' : FamClosed e Ŷ')
    (hY : ∀ n s, s ∈ Y n → f n s ∈ Ŷ n) (hY' : ∀ n s, s ∈ Y' n → f n s ∈ Ŷ' n)
    (hrel : ∀ n s, s ∈ Y n → s ∉ Y' n → f n s ∉ Ŷ' n)
    (hinj : ∀ n s, s ∈ Y n → s ∉ Y' n → ∀ s', s' ∈ Y n → f n s' = f n s → s' = s)
    (hsurj : ∀ n t, t ∈ Ŷ n → t ∉ Ŷ' n → ∃ s ∈ Y n, s ∉ Y' n ∧ f n s = t)
    {m : ℕ} (h : RelExactAt d Y Y' m) : RelExactAt e Ŷ Ŷ' m := by
  classical
  -- coefficients of `mapDomain f u` at the image of a relative cell
  have hcoef : ∀ n (u : A n →₀ ℤ), u ∈ supported ℤ ℤ (Y n) → ∀ s, s ∈ Y n → s ∉ Y' n →
      mapDomain (f n) u (f n s) = u s := by
    intro n u hu s hs hs'
    rw [mapDomain, Finsupp.sum_apply]
    rw [Finsupp.sum, Finset.sum_eq_single s]
    · exact single_eq_same
    · intro a ha hne
      rw [single_apply, if_neg]
      exact fun hfa => hne (hinj n s hs hs' a ((mem_supported ℤ u).mp hu ha) hfa)
    · intro hns
      rw [Finsupp.notMem_support_iff.mp hns, single_zero, Finsupp.zero_apply]
  intro z hz hdz
  obtain ⟨z₁, z₂, rfl, hz₂, hz₁⟩ := split_supported (Ŷ' (m + 1)) z
  -- lift `z₁`
  have hlift : ∀ t ∈ z₁.support, ∃ s ∈ Y (m + 1), s ∉ Y' (m + 1) ∧ f (m + 1) s = t := by
    intro t ht
    have htY : t ∈ Ŷ (m + 1) := by
      have : (z₁ + z₂) t ≠ 0 := by
        rw [Finsupp.add_apply, show z₂ t = 0 from Finsupp.notMem_support_iff.mp
          (fun h => hz₁ t ht ((mem_supported ℤ z₂).mp hz₂ h)), add_zero]
        exact Finsupp.mem_support_iff.mp ht
      exact (mem_supported ℤ _).mp hz (Finsupp.mem_support_iff.mpr this)
    exact hsurj _ t htY (hz₁ t ht)
  choose σ hσY hσY' hσf using hlift
  set x : A (m + 1) →₀ ℤ :=
    ∑ t ∈ z₁.support.attach, single (σ t.1 t.2) (z₁ t.1) with hx
  have hxY : x ∈ supported ℤ ℤ (Y (m + 1)) :=
    Submodule.sum_mem _ fun t _ => single_mem_supported ℤ _ (hσY t.1 t.2)
  have hfx : mapDomain (f (m + 1)) x = z₁ := by
    rw [hx, ← lmapDomain_apply ℤ ℤ, map_sum]
    conv_rhs => rw [← Finsupp.sum_single z₁, Finsupp.sum, ← Finset.sum_attach]
    refine Finset.sum_congr rfl fun t _ => ?_
    rw [lmapDomain_apply, mapDomain_single, hσf t.1 t.2]
  -- `d x` lies in `Y'`
  have hdx : d m x ∈ supported ℤ ℤ (Y' m) := by
    have hdxY : d m x ∈ supported ℤ ℤ (Y m) := hclY m x hxY
    have himg : mapDomain (f m) (d m x) ∈ supported ℤ ℤ (Ŷ' m) := by
      rw [← hc, hfx]
      have : e m z₁ = e m (z₁ + z₂) - e m z₂ := by rw [map_add, add_sub_cancel_right]
      rw [this]
      exact sub_mem hdz (hclŶ' m z₂ hz₂)
    rw [mem_supported]
    intro s hs
    by_contra hs'
    have hsY : s ∈ Y m := (mem_supported ℤ _).mp hdxY hs
    have := hcoef m (d m x) hdxY s hsY hs'
    have hne : mapDomain (f m) (d m x) (f m s) ≠ 0 := by
      rw [this]; exact Finsupp.mem_support_iff.mp hs
    exact hrel m s hsY hs' ((mem_supported ℤ _).mp himg (Finsupp.mem_support_iff.mpr hne))
  obtain ⟨w, hw, hxw⟩ := h x hxY hdx
  refine ⟨mapDomain (f (m + 2)) w, ?_, ?_⟩
  · rw [mem_supported]; intro t ht
    obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp (mapDomain_support ht)
    exact hY _ s ((mem_supported ℤ w).mp hw hs)
  · rw [hc, ← hfx, show mapDomain (f (m + 1)) x + z₂ - mapDomain (f (m + 1)) (d (m + 1) w) =
      mapDomain (f (m + 1)) (x - d (m + 1) w) + z₂ by
        rw [mapDomain_sub]; abel]
    refine add_mem ?_ hz₂
    rw [mem_supported]; intro t ht
    obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp (mapDomain_support ht)
    exact hY' _ s ((mem_supported ℤ _).mp hxw hs)

/-- **Exactness along an injective cellular chain map onto a family.** -/
lemma exactAt_of_injective (f : ∀ n, A n → B n) (hf : ∀ n, Function.Injective (f n))
    (hc : ∀ n x, e n (mapDomain (f (n + 1)) x) = mapDomain (f n) (d n x))
    {Ŷ : ∀ n, Set (B n)} (hŶ : ∀ n, Ŷ n = range (f n)) {m : ℕ}
    (h : ExactAt (C := fun n => A n →₀ ℤ) d (fun _ => ⊤) m) :
    ExactAt e (fun n => supported ℤ ℤ (Ŷ n)) m := by
  have hpre : ∀ n (z : B n →₀ ℤ), z ∈ supported ℤ ℤ (Ŷ n) → ∃ z', mapDomain (f n) z' = z := by
    intro n z hz
    rw [hŶ, ← image_univ, ← lmapDomain_supported] at hz
    obtain ⟨z', -, rfl⟩ := hz
    exact ⟨z', rfl⟩
  intro z hz hdz
  obtain ⟨z', rfl⟩ := hpre _ z hz
  have hdz' : d m z' = 0 := mapDomain_injective (hf m) (by rw [← hc, hdz, mapDomain_zero])
  obtain ⟨w', -, hw'⟩ := h z' Submodule.mem_top hdz'
  refine ⟨mapDomain (f (m + 2)) w', ?_, by rw [hc, hw']⟩
  show _ ∈ supported ℤ ℤ (Ŷ (m + 2))
  rw [hŶ, ← image_univ, ← lmapDomain_supported]
  exact ⟨w', by rw [supported_univ]; exact Submodule.mem_top, rfl⟩

end CDCompact.Smith
