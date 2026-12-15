/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Algebra.Group.Subgroup.Pointwise
import Mathlib.GroupTheory.QuotientGroup.Defs
import Mathlib.GroupTheory.Subgroup.Centralizer
import Mathlib.Tactic.Group

/-!
# Conjugation criteria via generators

Membership statements that reduce a conjugation condition on a subgroup to its generators.

* `Subgroup.conj_mem_of_mem_closure`: if `y` conjugates `S` into `H`, it conjugates `⟨S⟩` into `H`.
* `Subgroup.mem_normalizer_closure_of_conj_mem`: `y` normalizes `⟨S⟩` if `y` and `y⁻¹` conjugate
  `S` into `⟨S⟩`; `Subgroup.normal_closure_of_closure_eq_top`: `⟨T⟩` is normal in `G = ⟨S⟩` if
  the elements of `S` and their inverses conjugate `T` into `⟨T⟩`.
* `Subgroup.le_normalizer_of_forall_conj_mem`: `H ≤ N(K)` if `H` conjugates `K` into `K`;
  `Subgroup.le_normalizer_zpowers_of_forall_conj_mem` and
  `Subgroup.mem_normalizer_zpowers_of_conj_mem_of_inv_conj_mem` for cyclic `K = ⟨r⟩`.
* `Subgroup.le_of_forall_mem_zpowers`: a cyclic subgroup lies in `K` as soon as a generator does.
* `Subgroup.conj_mem_map_subtype`, `Subgroup.mem_of_mem_map_subtype`: elements of `N.map K.subtype`
  for a subgroup `N` of `K`.
* Commutators `a b a⁻¹ b⁻¹` in a subgroup: `Subgroup.commutator_swap_mem`,
  `Subgroup.commutator_self_mem`, and `Subgroup.commutator_mem_of_mem_sup_closure` (for
  `H₀ ⊔ ⟨S⟩` with `H₀` normal it suffices to check commutators of generators).
-/

namespace Subgroup

variable {G : Type*} [Group G]

/-- If `y` conjugates every element of `S` into `H`, it conjugates `⟨S⟩` into `H`. -/
theorem conj_mem_of_mem_closure {H : Subgroup G} {S : Set G} {y : G}
    (h : ∀ s ∈ S, y * s * y⁻¹ ∈ H) : ∀ x ∈ Subgroup.closure S, y * x * y⁻¹ ∈ H := by
  have : Subgroup.closure S ≤ H.comap (MulAut.conj y).toMonoidHom :=
    (Subgroup.closure_le _).2 fun s hs ↦ by simpa [MulAut.conj_apply] using h s hs
  exact fun x hx ↦ by simpa [MulAut.conj_apply] using this hx

/-- An element normalizes `⟨S⟩` if it and its inverse conjugate `S` into `⟨S⟩`. -/
theorem mem_normalizer_closure_of_conj_mem {S : Set G} {y : G}
    (hf : ∀ s ∈ S, y * s * y⁻¹ ∈ Subgroup.closure S)
    (hb : ∀ s ∈ S, y⁻¹ * s * y ∈ Subgroup.closure S) :
    y ∈ Subgroup.normalizer (Subgroup.closure S : Set G) := by
  rw [Subgroup.mem_normalizer_iff]
  intro x
  refine ⟨conj_mem_of_mem_closure hf x, fun hx ↦ ?_⟩
  have := conj_mem_of_mem_closure (y := y⁻¹) (by simpa using hb) _ hx
  simpa [mul_assoc] using this

/-- `⟨T⟩` is normal in `G = ⟨S⟩` if every element of `S` and its inverse conjugate `T` into `⟨T⟩`. -/
theorem normal_closure_of_closure_eq_top {S T : Set G}
    (hS : Subgroup.closure S = ⊤)
    (hf : ∀ g ∈ S, ∀ y ∈ T, g * y * g⁻¹ ∈ Subgroup.closure T)
    (hb : ∀ g ∈ S, ∀ y ∈ T, g⁻¹ * y * g ∈ Subgroup.closure T) :
    (Subgroup.closure T).Normal := by
  rw [← Subgroup.normalizer_eq_top_iff, eq_top_iff, ← hS, Subgroup.closure_le]
  exact fun g hg ↦ mem_normalizer_closure_of_conj_mem (hf g hg) (hb g hg)

/-- `H ≤ N(K)` as soon as every element of `H` conjugates `K` into `K`. -/
theorem le_normalizer_of_forall_conj_mem {H K : Subgroup G}
    (h : ∀ t ∈ H, ∀ z ∈ K, t * z * t⁻¹ ∈ K) : H ≤ Subgroup.normalizer (K : Set G) := by
  intro t ht
  rw [Subgroup.mem_normalizer_iff]
  intro z
  refine ⟨h t ht z, fun hz => ?_⟩
  have := h t⁻¹ (H.inv_mem ht) _ hz
  simpa [mul_assoc] using this

/-- `H ≤ N(⟨r⟩)` as soon as every element of `H` conjugates `r` into `⟨r⟩`. -/
theorem le_normalizer_zpowers_of_forall_conj_mem {H : Subgroup G} {r : G}
    (h : ∀ x ∈ H, x * r * x⁻¹ ∈ Subgroup.zpowers r) :
    H ≤ Subgroup.normalizer (Subgroup.zpowers r : Set G) := by
  intro x hx
  rw [Subgroup.mem_normalizer_iff]
  intro y
  constructor
  · intro hy
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
    rw [← conj_zpow]
    exact Subgroup.zpow_mem _ (h x hx) n
  · intro hy
    obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp hy
    have : y = (x⁻¹ * r * x⁻¹⁻¹) ^ n := by
      rw [conj_zpow, hn]; group
    rw [this]
    exact Subgroup.zpow_mem _ (h _ (H.inv_mem hx)) n

/-- `t ∈ N(⟨x⟩)` when `t x t⁻¹` and `t⁻¹ x t` lie in `⟨x⟩`. -/
theorem mem_normalizer_zpowers_of_conj_mem_of_inv_conj_mem {t x : G}
    (h : t * x * t⁻¹ ∈ Subgroup.zpowers x) (h' : t⁻¹ * x * t ∈ Subgroup.zpowers x) :
    t ∈ Subgroup.normalizer (Subgroup.zpowers x : Set G) := by
  have key : ∀ s : G, s * x * s⁻¹ ∈ Subgroup.zpowers x →
      ∀ y ∈ Subgroup.zpowers x, s * y * s⁻¹ ∈ Subgroup.zpowers x := by
    rintro s hs _ ⟨m, rfl⟩
    have : s * x ^ m * s⁻¹ = (s * x * s⁻¹) ^ m := by
      rw [← MulAut.conj_apply, ← MulAut.conj_apply, map_zpow]
    simp only at this ⊢
    rw [this]
    exact Subgroup.zpow_mem _ hs m
  rw [Subgroup.mem_normalizer_iff]
  intro y
  refine ⟨key t h y, fun hy => ?_⟩
  have := key t⁻¹ (by rwa [inv_inv]) _ hy
  simpa [mul_assoc] using this

/-- A cyclic subgroup lies in `K` as soon as a generator does. -/
theorem le_of_forall_mem_zpowers {H K : Subgroup G} {g : H}
    (hg : ∀ x : H, x ∈ Subgroup.zpowers g) (hK : (g : G) ∈ K) : H ≤ K := by
  intro x hx
  obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp (hg ⟨x, hx⟩)
  have : x = (g : G) ^ n := by rw [← Subgroup.coe_zpow, hn]
  rw [this]
  exact K.zpow_mem hK n

/-- A conjugate of an element of `N.map K.subtype`, `N` normal in `K`, by an element of `K`. -/
theorem conj_mem_map_subtype {K : Subgroup G} {N : Subgroup K} [N.Normal] {w s : G}
    (hw : w ∈ K) (hs : s ∈ N.map K.subtype) : w * s * w⁻¹ ∈ N.map K.subtype := by
  obtain ⟨s', hs', rfl⟩ := hs
  exact ⟨_, ‹N.Normal›.conj_mem _ hs' ⟨w, hw⟩, by simp⟩

/-- An element of `K` whose value lies in `N.map K.subtype` lies in `N`. -/
theorem mem_of_mem_map_subtype {K : Subgroup G} {N : Subgroup K} {x : K}
    (h : (x : G) ∈ N.map K.subtype) : x ∈ N :=
  (Subgroup.mem_map_iff_mem K.subtype_injective).1 h

/-- A commutator relation for `(a, b)` gives the one for `(b, a)`. -/
theorem commutator_swap_mem {H : Subgroup G} {a b : G}
    (h : a * b * a⁻¹ * b⁻¹ ∈ H) : b * a * b⁻¹ * a⁻¹ ∈ H := by
  have := H.inv_mem h
  rwa [show (a * b * a⁻¹ * b⁻¹)⁻¹ = b * a * b⁻¹ * a⁻¹ by group] at this

theorem commutator_self_mem {H : Subgroup G} (a : G) : a * a * a⁻¹ * a⁻¹ ∈ H := by
  rw [mul_inv_cancel_right, mul_inv_cancel]
  exact H.one_mem

/-- For `H₀` normal, the commutators of `H₀ ⊔ ⟨S⟩` lie in `H₀` as soon as the commutators of
elements of `S` do. -/
theorem commutator_mem_of_mem_sup_closure (H₀ : Subgroup G) [H₀.Normal] (S : Set G)
    (hS : ∀ s ∈ S, ∀ t ∈ S, s * t * s⁻¹ * t⁻¹ ∈ H₀) :
    ∀ a ∈ H₀ ⊔ Subgroup.closure S, ∀ b ∈ H₀ ⊔ Subgroup.closure S, a * b * a⁻¹ * b⁻¹ ∈ H₀ := by
  set ψ := QuotientGroup.mk' H₀
  have key : ∀ a b : G, a * b * a⁻¹ * b⁻¹ ∈ H₀ ↔ ψ b * ψ a = ψ a * ψ b := by
    intro a b
    rw [← QuotientGroup.eq_one_iff (N := H₀)]
    change ψ (a * b * a⁻¹ * b⁻¹) = 1 ↔ _
    simp only [map_mul, map_inv]
    constructor
    · intro h
      calc ψ b * ψ a = (ψ a * ψ b * (ψ a)⁻¹ * (ψ b)⁻¹)⁻¹ * (ψ a * ψ b) := by group
        _ = ψ a * ψ b := by rw [h, inv_one, one_mul]
    · intro h
      calc ψ a * ψ b * (ψ a)⁻¹ * (ψ b)⁻¹ = (ψ b * ψ a) * (ψ a)⁻¹ * (ψ b)⁻¹ := by rw [h]
        _ = 1 := by group
  have hH : ∀ z ∈ H₀, ψ z = 1 := fun z hz => (QuotientGroup.eq_one_iff z).2 hz
  -- every element of `H₀ ⊔ ⟨S⟩` commutes with `ψ '' S` modulo `H₀`
  have h1 : H₀ ⊔ Subgroup.closure S ≤ (Subgroup.centralizer (ψ '' S)).comap ψ := by
    refine sup_le (fun z hz => ?_) ((Subgroup.closure_le _).2 fun s hs => ?_)
    · rw [Subgroup.mem_comap, Subgroup.mem_centralizer_iff]
      intro _ _; rw [hH z hz, mul_one, one_mul]
    · rw [SetLike.mem_coe, Subgroup.mem_comap, Subgroup.mem_centralizer_iff]
      rintro _ ⟨t, ht, rfl⟩
      exact ((key s t).1 (hS s hs t ht))
  have h2 : H₀ ⊔ Subgroup.closure S ≤
      (Subgroup.centralizer (ψ '' (H₀ ⊔ Subgroup.closure S : Subgroup G))).comap ψ := by
    refine sup_le (fun z hz => ?_) ((Subgroup.closure_le _).2 fun s hs => ?_)
    · rw [Subgroup.mem_comap, Subgroup.mem_centralizer_iff]
      intro _ _; rw [hH z hz, mul_one, one_mul]
    · rw [SetLike.mem_coe, Subgroup.mem_comap, Subgroup.mem_centralizer_iff]
      rintro _ ⟨b, hb, rfl⟩
      have := Subgroup.mem_centralizer_iff.1 (Subgroup.mem_comap.1 (h1 hb)) (ψ s) ⟨s, hs, rfl⟩
      exact this.symm
  intro a ha b hb
  rw [key]
  exact (Subgroup.mem_centralizer_iff.1 (Subgroup.mem_comap.1 (h2 ha)) (ψ b) ⟨b, hb, rfl⟩)

end Subgroup
