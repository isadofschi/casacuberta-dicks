/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.GroupTheory.SubgroupConj

/-!
# Stabilizers, fixed points and orbits

Elementary facts about a group action `G ↷ X`:

* stabilizers: `K ≤ G_a ↔ K` fixes `a` (`le_stabilizer_iff`), `G_{ga} = g G_a g⁻¹` elementwise
  (`mem_stabilizer_smul_iff`), equivariant maps enlarge stabilizers
  (`stabilizer_le_stabilizer_of_map_smul`), `G_{inl a} = G_a` on a sum (`stabilizer_inl`), and for
  finite `G` there is no infinite strictly increasing chain of stabilizers
  (`wellFounded_gt_stabilizer`);
* fixed points of conjugate subgroups: `gHg⁻¹` fixes `x` iff `H` fixes `g⁻¹ x`
  (`forall_conj_smul_eq_iff`), `gPg⁻¹` fixes `g s` iff `P` fixes `s`
  (`forall_mem_conjugateBy_smul_smul_eq_iff`); `H` fixes `g x` iff `H ≤ g G_x g⁻¹`
  (`forall_smul_smul_eq_iff_le_conjugateBy`); an orbit `G x` has an `H`-fixed point iff `H` is
  subconjugate to `G_x` (`exists_mem_orbit_fixed_iff`); if `G_x = H` (finite `G`), the `H`-fixed
  points of `G x` form one `N(H)`-orbit (`fixed_mem_orbit_stabilizer_eq`,
  `exists_normalizer_smul_eq_of_fixed`);
* counting: the fibres of `g ↦ g x` have `|G_x|` elements (`card_fiber_smul`,
  `card_smul_mem`), orbit–stabilizer for a subgroup (`ncard_orbit_subgroup_mul_card`), and a
  finite group acting freely on a finite invariant set divides its size (`card_dvd_of_free`).
-/

open Subgroup (conjugateBy conjugateBy_eq_of_le_conjugateBy mem_normalizer_of_conjugateBy_eq)

namespace MulAction

variable {G : Type*} [Group G]

section Stabilizer

variable {α : Type*} [MulAction G α]

theorem le_stabilizer_iff {K : Subgroup G} {a : α} : K ≤ stabilizer G a ↔ ∀ k ∈ K, k • a = a :=
  ⟨fun h _ hk => mem_stabilizer_iff.mp (h hk), fun h k hk => mem_stabilizer_iff.mpr (h k hk)⟩

theorem mem_stabilizer_smul_iff (g k : G) (a : α) :
    k ∈ stabilizer G (g • a) ↔ g⁻¹ * k * g ∈ stabilizer G a := by
  rw [mem_stabilizer_iff, mem_stabilizer_iff, mul_smul, mul_smul, inv_smul_eq_iff]

/-- An equivariant map enlarges stabilizers. -/
theorem stabilizer_le_stabilizer_of_map_smul {β : Type*} [MulAction G β] (f : α → β)
    (hf : ∀ (g : G) a, f (g • a) = g • f a) (a : α) : stabilizer G a ≤ stabilizer G (f a) :=
  fun g hg => by rw [mem_stabilizer_iff] at hg ⊢; rw [← hf, hg]

theorem stabilizer_inl {β : Type*} [MulAction G β] (a : α) :
    stabilizer G (Sum.inl a : α ⊕ β) = stabilizer G a := by
  ext g; rw [mem_stabilizer_iff, mem_stabilizer_iff]
  exact ⟨fun h => Sum.inl_injective h, fun h => congrArg Sum.inl h⟩

variable (G α) in
/-- For finite `G`, stabilizers satisfy the ascending chain condition. -/
theorem wellFounded_gt_stabilizer [Finite G] :
    WellFounded (fun x y : α => stabilizer G y < stabilizer G x) := by
  have : Finite (Subgroup G) :=
    Finite.of_injective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective
  exact InvImage.wf (fun x : α => stabilizer G x) wellFounded_gt

end Stabilizer

section Fixed

variable {α : Type*} [MulAction G α]

/-- `gHg⁻¹` fixes `x` iff `H` fixes `g⁻¹ x`. -/
theorem forall_conj_smul_eq_iff {H : Subgroup G} (g : G) (x : α) :
    (∀ h ∈ H, (g * h * g⁻¹) • x = x) ↔ ∀ h ∈ H, h • g⁻¹ • x = g⁻¹ • x := by
  constructor
  · intro hx h hh
    calc h • g⁻¹ • x = g⁻¹ • ((g * h * g⁻¹) • x) := by simp [mul_smul]
      _ = g⁻¹ • x := by rw [hx h hh]
  · intro hx h hh
    have := hx h hh
    rw [mul_smul, mul_smul, this, smul_inv_smul]

/-- If `l` normalizes `H`, it maps `H`-fixed points to `H`-fixed points. -/
theorem forall_smul_smul_eq_of_conj_mem {H : Subgroup G} {l : G}
    (hl : ∀ h ∈ H, l⁻¹ * h * l ∈ H) {x : α} (hx : ∀ h ∈ H, h • x = x) :
    ∀ h ∈ H, h • l • x = l • x := by
  intro h hh
  rw [show h • l • x = l • (l⁻¹ * h * l) • x by simp [mul_smul], hx _ (hl h hh)]

/-- `g P g⁻¹` fixes `g • s` iff `P` fixes `s`. -/
theorem forall_mem_conjugateBy_smul_smul_eq_iff {s : α} {P : Subgroup G} (g : G) :
    (∀ x ∈ conjugateBy g P, x • g • s = g • s) ↔ ∀ x ∈ P, x • s = s := by
  constructor
  · intro h x hx
    have := h _ (Subgroup.conj_mem_conjugateBy (g := g) hx)
    simpa [mul_smul] using this
  · intro h x hx
    rw [Subgroup.mem_conjugateBy] at hx
    have := h _ hx
    rw [show x • g • s = g • (g⁻¹ * x * g) • s by simp [mul_smul], this]

/-- `H` fixes `g • x` iff `H ≤ g G_x g⁻¹`. -/
theorem forall_smul_smul_eq_iff_le_conjugateBy (H : Subgroup G) (g : G) (x : α) :
    (∀ h ∈ H, h • (g • x) = g • x) ↔ H ≤ conjugateBy g (stabilizer G x) := by
  rw [show conjugateBy g (stabilizer G x) = stabilizer G (g • x) from
    (stabilizer_smul_eq_stabilizer_map_conj g x).symm]
  exact ⟨fun h k hk => mem_stabilizer_iff.mpr (h k hk), fun h k hk => mem_stabilizer_iff.mp (h hk)⟩

/-- The orbit `G x` has an `H`-fixed point iff `H` lies in a conjugate of `G_x`. -/
theorem exists_mem_orbit_fixed_iff (H : Subgroup G) (x : α) :
    (∃ y ∈ orbit G x, ∀ h ∈ H, h • y = y) ↔ ∃ g : G, H ≤ conjugateBy g (stabilizer G x) := by
  constructor
  · rintro ⟨y, ⟨g, rfl⟩, hy⟩
    exact ⟨g, (forall_smul_smul_eq_iff_le_conjugateBy H g x).mp hy⟩
  · rintro ⟨g, hg⟩
    exact ⟨g • x, ⟨g, rfl⟩, (forall_smul_smul_eq_iff_le_conjugateBy H g x).mpr hg⟩

/-- If `G_x = H` and `y ∈ G x` is `H`-fixed, then `G_y = H` and `y = n x` with `n ∈ N(H)`. -/
theorem fixed_mem_orbit_stabilizer_eq [Finite G] {H : Subgroup G} {x y : α}
    (hxy : y ∈ orbit G x) (hx : stabilizer G x = H) (hy : ∀ h ∈ H, h • y = y) :
    stabilizer G y = H ∧ ∃ n ∈ Subgroup.normalizer (H : Set G), n • x = y := by
  obtain ⟨g, rfl⟩ := hxy
  have hle := (forall_smul_smul_eq_iff_le_conjugateBy H g x).mp hy
  rw [hx] at hle
  have heq := conjugateBy_eq_of_le_conjugateBy hle
  refine ⟨?_, g, mem_normalizer_of_conjugateBy_eq heq, rfl⟩
  rw [stabilizer_smul_eq_stabilizer_map_conj, hx]
  exact heq

/-- Two `H`-fixed points of the orbit of `x`, where `G_x = H`, differ by an element of `N(H)`. -/
theorem exists_normalizer_smul_eq_of_fixed [Finite G] {H : Subgroup G} {x y₁ y₂ : α}
    (h₁ : y₁ ∈ orbit G x) (h₂ : y₂ ∈ orbit G x) (hx : stabilizer G x = H)
    (hy₁ : ∀ h ∈ H, h • y₁ = y₁) (hy₂ : ∀ h ∈ H, h • y₂ = y₂) :
    ∃ n ∈ Subgroup.normalizer (H : Set G), n • y₁ = y₂ := by
  obtain ⟨-, n₁, hn₁, rfl⟩ := fixed_mem_orbit_stabilizer_eq h₁ hx hy₁
  obtain ⟨-, n₂, hn₂, rfl⟩ := fixed_mem_orbit_stabilizer_eq h₂ hx hy₂
  refine ⟨n₂ * n₁⁻¹, mul_mem hn₂ (inv_mem hn₁), ?_⟩
  rw [mul_smul, inv_smul_smul]

/-- `g x g⁻¹` moves `p` if `g • q = p` and `x` moves `q`. -/
theorem conj_smul_ne {g x : G} {p q : α} (hg : g • q = p) (hx : x • q ≠ q) :
    (g * x * g⁻¹) • p ≠ p := by
  intro h
  apply hx
  have hq : g⁻¹ • p = q := by rw [← hg, inv_smul_smul]
  rw [mul_smul, mul_smul, hq, ← hg] at h
  exact smul_left_cancel g h

end Fixed

section Counting

variable {α : Type*} [MulAction G α]

/-- **Fibres of `g ↦ g • x`** have the size of the stabilizer. -/
theorem card_fiber_smul (x y : α) (hy : ∃ g₀ : G, g₀ • x = y) :
    Nat.card {g : G // g • x = y} = Nat.card (stabilizer G x) := by
  obtain ⟨g₀, rfl⟩ := hy
  refine Nat.card_congr
    { toFun := fun g => ⟨g₀⁻¹ * g.1, by
        show (g₀⁻¹ * g.1) • x = x
        rw [mul_smul, g.2, inv_smul_smul]⟩
      invFun := fun h => ⟨g₀ * h.1, by rw [mul_smul, h.2]⟩
      left_inv := fun g => by simp
      right_inv := fun h => by simp }

/-- `|{g | g • x ∈ A}| = |A| · |G_x|` for `A` inside the orbit of `x`. -/
theorem card_smul_mem [Finite G] [Finite α] (x : α) (A : Set α)
    (hA : ∀ y ∈ A, ∃ g₀ : G, g₀ • x = y) :
    Nat.card {g : G // g • x ∈ A} = Nat.card A * Nat.card (stabilizer G x) := by
  classical
  have : Fintype α := Fintype.ofFinite α
  have : Fintype G := Fintype.ofFinite G
  rw [← Nat.card_congr (Equiv.sigmaFiberEquiv (fun g : {g : G // g • x ∈ A} =>
    (⟨g.1 • x, g.2⟩ : A))), Nat.card_sigma]
  have hfib : ∀ a : A, Nat.card {g : {g : G // g • x ∈ A} // (⟨g.1 • x, g.2⟩ : A) = a} =
      Nat.card (stabilizer G x) := fun a => by
    rw [← card_fiber_smul x a.1 (hA a.1 a.2)]
    exact Nat.card_congr
      { toFun := fun g => ⟨g.1.1, congrArg Subtype.val g.2⟩
        invFun := fun g => ⟨⟨g.1, by rw [g.2]; exact a.2⟩, Subtype.ext g.2⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
  simp only [hfib, Finset.sum_const, Finset.card_univ, smul_eq_mul, Nat.card_eq_fintype_card]

/-- Orbit–stabilizer for a subgroup `L`: `|L x| · |G_x ∩ L| = |L|`. -/
theorem ncard_orbit_subgroup_mul_card (L : Subgroup G) (x : α) :
    (orbit L x).ncard * Nat.card ↥(stabilizer G x ⊓ L) = Nat.card L := by
  rw [← index_stabilizer, ← stabilizer_subgroupOf]
  exact Subgroup.relIndex_mul_card (H := stabilizer G x) (K := L)

theorem smul_mem_orbit_subgroup {L : Subgroup G} {g : G} (hg : g ∈ L) (x : α) :
    g • x ∈ orbit L x :=
  ⟨⟨g, hg⟩, rfl⟩

theorem exists_smul_eq_of_mem_orbit_subgroup {L : Subgroup G} {x y : α} (h : y ∈ orbit L x) :
    ∃ g ∈ L, g • x = y := by
  obtain ⟨⟨g, hg⟩, rfl⟩ := h
  exact ⟨g, hg, rfl⟩

/-- A finite group acting freely on a finite invariant set: its order divides the set's size. -/
theorem card_dvd_of_free [Fintype G] (T : Finset α) (hT : ∀ g : G, ∀ y ∈ T, g • y ∈ T)
    (hfree : ∀ g : G, ∀ y ∈ T, g • y = y → g = 1) : Fintype.card G ∣ T.card := by
  classical
  let A : SubMulAction G α := { carrier := (T : Set α), smul_mem' := fun g y hy => hT g y hy }
  let : Fintype A := Fintype.ofFinset T (fun _ => Iff.rfl)
  have hstab : ∀ y : A, Fintype.card (stabilizer G y) = 1 := by
    intro y
    rw [Fintype.card_eq_one_iff]
    refine ⟨1, fun ⟨g, hg⟩ => Subtype.ext ?_⟩
    exact hfree g y.1 y.2 (congrArg Subtype.val (mem_stabilizer_iff.mp hg))
  have hcard : Fintype.card A = T.card := by
    exact Fintype.card_ofFinset T _
  rw [← hcard, card_eq_sum_card_group_div_card_stabilizer G A]
  simp only [hstab, Nat.div_one]
  exact Finset.dvd_sum fun _ _ => dvd_rfl

end Counting

end MulAction
