/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Orbit and subgroup enumeration by iterated closure (`decide`-friendly)

`reach f s n`: the points reachable from `s` in at most `n` steps along the maps `f k`.
* `mem_of_mem_reach`: a property stable under the `f k` and true on `s` holds on `reach`.
* `card_closure_eq`: for generators `g k` of a finite group `G` with an injective "evaluation"
  `φ : G → (α → α)` compatible with products, `|⟨g⟩| = |reach (φ ∘ g ∘ ·) {id} n|` once the
  latter is closed under the generators.
-/

namespace CDCompact.U3OddConcrete

variable {β ι : Type*} [DecidableEq β] [Fintype ι]

/-- One closure step (each point is used once, so that kernel evaluation stays linear). -/
def reachStep (f : ι → β → β) (r : Finset β) : Finset β :=
  r.biUnion fun x => insert x (Finset.univ.image fun k => f k x)

/-- Iterated closure of a finset under the maps `f k`. -/
def reach (f : ι → β → β) (s : Finset β) : ℕ → Finset β
  | 0 => s
  | n + 1 => reachStep f (reach f s n)

theorem mem_of_mem_reach {f : ι → β → β} {s : Finset β} {P : β → Prop} (hs : ∀ x ∈ s, P x)
    (hf : ∀ k x, P x → P (f k x)) : ∀ n, ∀ x ∈ reach f s n, P x := by
  intro n
  induction n with
  | zero => exact hs
  | succ n ih =>
    intro x hx
    simp only [reach, reachStep, Finset.mem_biUnion, Finset.mem_insert, Finset.mem_image,
      Finset.mem_univ, true_and] at hx
    obtain ⟨y, hy, rfl | ⟨k, rfl⟩⟩ := hx
    · exact ih x hy
    · exact hf k y (ih y hy)

theorem reach_mono (f : ι → β → β) (s : Finset β) (n : ℕ) : s ⊆ reach f s n := by
  induction n with
  | zero => exact le_rfl
  | succ n ih =>
    refine ih.trans fun x hx => ?_
    simp only [reach, reachStep, Finset.mem_biUnion, Finset.mem_insert]
    exact ⟨x, hx, Or.inl rfl⟩

theorem reach_closed_of_fix {f : ι → β → β} {s : Finset β} {n : ℕ}
    (h : reachStep f (reach f s n) = reach f s n) :
    ∀ k, ∀ b ∈ reach f s n, f k b ∈ reach f s n := by
  intro k b hb
  rw [← h]
  simp only [reachStep, Finset.mem_biUnion, Finset.mem_insert, Finset.mem_image, Finset.mem_univ,
    true_and]
  exact ⟨b, hb, Or.inr ⟨k, rfl⟩⟩

section Group

variable {G : Type*} [Group G] {α : Type*} [Fintype α] [DecidableEq α]

/-- **Subgroup enumeration.** -/
theorem card_closure_eq [Finite G] (φ : G → α → α) (hφ : Function.Injective φ)
    (hmul : ∀ x y, φ (x * y) = φ x ∘ φ y) (hone : φ 1 = id) (g : ι → G) (n : ℕ)
    (hclosed : ∀ k, ∀ h ∈ reach (fun k (f : α → α) => φ (g k) ∘ f) {id} n,
      φ (g k) ∘ h ∈ reach (fun k (f : α → α) => φ (g k) ∘ f) {id} n) :
    Nat.card (Subgroup.closure (Set.range g)) =
      (reach (fun k (f : α → α) => φ (g k) ∘ f) {id} n).card ∧
    ∀ x ∈ Subgroup.closure (Set.range g),
      φ x ∈ reach (fun k (f : α → α) => φ (g k) ∘ f) {id} n := by
  classical
  set R := reach (fun k (f : α → α) => φ (g k) ∘ f) {id} n
  have hsub : ∀ x ∈ Subgroup.closure (Set.range g), φ x ∈ R := by
    intro x hx
    rw [← Subgroup.mem_toSubmonoid, Subgroup.closure_toSubmonoid_of_finite] at hx
    induction hx using Submonoid.closure_induction_left with
    | one => rw [hone]; exact reach_mono _ _ n (Finset.mem_singleton_self _)
    | mul_left a ha y _ hy =>
      obtain ⟨k, rfl⟩ := ha
      rw [hmul]; exact hclosed k _ hy
  have hsup : ∀ f ∈ R, ∃ x ∈ Subgroup.closure (Set.range g), φ x = f := by
    refine mem_of_mem_reach (P := fun f => ∃ x ∈ Subgroup.closure (Set.range g), φ x = f)
      ?_ ?_ n
    · intro f hf
      rw [Finset.mem_singleton] at hf
      exact ⟨1, Subgroup.one_mem _, by rw [hone, hf]⟩
    · rintro k f ⟨x, hx, rfl⟩
      exact ⟨g k * x, Subgroup.mul_mem _ (Subgroup.subset_closure ⟨k, rfl⟩) hx, hmul _ _⟩
  refine ⟨?_, hsub⟩
  rw [← Nat.card_eq_finsetCard]
  refine Nat.card_eq_of_bijective (fun x => ⟨φ x, hsub x x.2⟩) ⟨fun x y hxy => ?_, fun f => ?_⟩
  · exact Subtype.ext (hφ (congrArg Subtype.val hxy))
  · obtain ⟨x, hx, hxf⟩ := hsup f f.2
    exact ⟨⟨x, hx⟩, Subtype.ext hxf⟩

/-- **Subgroup enumeration**, tabulated form: `φ` is an injective code of the elements and the
generators act on codes by `s k` (`φ (g k * x) = s k (φ x)`). -/
theorem card_closure_eq' {β : Type*} [DecidableEq β] [Finite G] (φ : G → β)
    (hφ : Function.Injective φ) (g : ι → G) (s : ι → β → β)
    (hs : ∀ k x, φ (g k * x) = s k (φ x)) (b₀ : β) (h1 : φ 1 = b₀) (n : ℕ)
    (hclosed : ∀ k, ∀ b ∈ reach s {b₀} n, s k b ∈ reach s {b₀} n) :
    Nat.card (Subgroup.closure (Set.range g)) = (reach s {b₀} n).card ∧
    ∀ x ∈ Subgroup.closure (Set.range g), φ x ∈ reach s {b₀} n := by
  classical
  set R := reach s {b₀} n
  have hsub : ∀ x ∈ Subgroup.closure (Set.range g), φ x ∈ R := by
    intro x hx
    rw [← Subgroup.mem_toSubmonoid, Subgroup.closure_toSubmonoid_of_finite] at hx
    induction hx using Submonoid.closure_induction_left with
    | one => rw [h1]; exact reach_mono _ _ n (Finset.mem_singleton_self _)
    | mul_left a ha y _ hy =>
      obtain ⟨k, rfl⟩ := ha
      rw [hs]; exact hclosed k _ hy
  have hsup : ∀ b ∈ R, ∃ x ∈ Subgroup.closure (Set.range g), φ x = b := by
    refine mem_of_mem_reach (P := fun b => ∃ x ∈ Subgroup.closure (Set.range g), φ x = b)
      ?_ ?_ n
    · intro b hb
      rw [Finset.mem_singleton] at hb
      exact ⟨1, Subgroup.one_mem _, by rw [h1, hb]⟩
    · rintro k b ⟨x, hx, rfl⟩
      exact ⟨g k * x, Subgroup.mul_mem _ (Subgroup.subset_closure ⟨k, rfl⟩) hx, hs _ _⟩
  refine ⟨?_, hsub⟩
  rw [← Nat.card_eq_finsetCard]
  refine Nat.card_eq_of_bijective (fun x => ⟨φ x, hsub x x.2⟩) ⟨fun x y hxy => ?_, fun b => ?_⟩
  · exact Subtype.ext (hφ (congrArg Subtype.val hxy))
  · obtain ⟨x, hx, hxb⟩ := hsup b b.2
    exact ⟨⟨x, hx⟩, Subtype.ext hxb⟩

end Group

end CDCompact.U3OddConcrete
