/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.NoncommCoprod
import CDCompact.Shared.GroupTheory.SubgroupConj

/-!
# Elementwise commuting subgroups

* `Subgroup.card_sup_of_commute`, `Subgroup.exists_mul_of_mem_sup_of_commute`: if `A` and `B`
  commute elementwise, then `A ⊔ B = A B`, and `|A ⊔ B| = |A| |B|` when `A ⊓ B = ⊥`
  (`A ⊔ B` is the image of `A × B` under `MonoidHom.noncommCoprod`).
* Elements of a commutative subgroup commute: `Subgroup.mul_comm_of_isMulCommutative`,
  `Subgroup.mul_comm_of_isCyclic`, `Subgroup.mul_comm_of_forall_sq_eq_one` (exponent `2`).
* `Subgroup.mul_comm_of_mem_conjugateBy`: conjugates of a commutative subgroup are commutative.
-/

namespace Subgroup

variable {G : Type*} [Group G]

/-- `|A ⊔ B| = |A| |B|` when `A` and `B` commute elementwise and `A ⊓ B = ⊥`. -/
theorem card_sup_of_commute {A B : Subgroup G} (hc : ∀ a ∈ A, ∀ b ∈ B, a * b = b * a)
    (hinf : A ⊓ B = ⊥) : Nat.card ↥(A ⊔ B) = Nat.card A * Nat.card B := by
  have comm : ∀ (a : A) (b : B), Commute (A.subtype a) (B.subtype b) := fun a b => hc a a.2 b b.2
  have hinj := (MonoidHom.noncommCoprod_injective A.subtype B.subtype comm).mpr
    ⟨A.subtype_injective, B.subtype_injective, by
      rw [Subgroup.range_subtype, Subgroup.range_subtype, disjoint_iff]; exact hinf⟩
  have hr := MonoidHom.noncommCoprod_range A.subtype B.subtype comm
  rw [Subgroup.range_subtype, Subgroup.range_subtype] at hr
  rw [← hr, ← Nat.card_prod]
  exact (Nat.card_congr (MonoidHom.ofInjective hinj).toEquiv).symm

/-- Every element of `A ⊔ B` is a product `a b` when `A` and `B` commute elementwise. -/
theorem exists_mul_of_mem_sup_of_commute {A B : Subgroup G}
    (hc : ∀ a ∈ A, ∀ b ∈ B, a * b = b * a) {x : G} (hx : x ∈ A ⊔ B) :
    ∃ a ∈ A, ∃ b ∈ B, x = a * b := by
  have comm : ∀ (a : A) (b : B), Commute (A.subtype a) (B.subtype b) := fun a b => hc a a.2 b b.2
  have hr := MonoidHom.noncommCoprod_range A.subtype B.subtype comm
  rw [Subgroup.range_subtype, Subgroup.range_subtype] at hr
  rw [← hr] at hx
  obtain ⟨⟨a, b⟩, rfl⟩ := hx
  exact ⟨a, a.2, b, b.2, rfl⟩

/-- Elements of a commutative subgroup commute. -/
theorem mul_comm_of_isMulCommutative {L : Subgroup G} [IsMulCommutative L] {a b : G}
    (ha : a ∈ L) (hb : b ∈ L) : a * b = b * a :=
  congrArg Subtype.val (‹IsMulCommutative L›.is_comm.comm (⟨a, ha⟩ : L) ⟨b, hb⟩)

/-- Elements of a cyclic subgroup commute. -/
theorem mul_comm_of_isCyclic {K : Subgroup G} (hK : IsCyclic K) {a b : G} (ha : a ∈ K)
    (hb : b ∈ K) : a * b = b * a := by
  let _ := IsCyclic.commGroup (α := K)
  exact congrArg Subtype.val (mul_comm (⟨a, ha⟩ : K) ⟨b, hb⟩)

/-- Elements of a subgroup of exponent `2` commute. -/
theorem mul_comm_of_forall_sq_eq_one {E : Subgroup G} (h : ∀ e ∈ E, e ^ 2 = 1) {a b : G}
    (ha : a ∈ E) (hb : b ∈ E) : a * b = b * a := by
  have ha' : a⁻¹ = a := inv_eq_of_mul_eq_one_right (by rw [← sq]; exact h a ha)
  have hb' : b⁻¹ = b := inv_eq_of_mul_eq_one_right (by rw [← sq]; exact h b hb)
  have hab : (a * b)⁻¹ = a * b :=
    inv_eq_of_mul_eq_one_right (by rw [← sq]; exact h _ (E.mul_mem ha hb))
  rw [mul_inv_rev, ha', hb'] at hab
  exact hab.symm

/-- A conjugate of a commutative subgroup is commutative. -/
theorem mul_comm_of_mem_conjugateBy {A : Subgroup G} (hc : ∀ x ∈ A, ∀ y ∈ A, x * y = y * x) (g : G) :
    ∀ x ∈ conjugateBy g A, ∀ y ∈ conjugateBy g A, x * y = y * x := by
  intro x hx y hy
  rw [mem_conjugateBy] at hx hy
  have := hc _ hx _ hy
  calc x * y = g * ((g⁻¹ * x * g) * (g⁻¹ * y * g)) * g⁻¹ := by group
    _ = g * ((g⁻¹ * y * g) * (g⁻¹ * x * g)) * g⁻¹ := by rw [this]
    _ = y * x := by group

end Subgroup
