/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.He.HeTables

/-!
# `He` on `2058` points: the members are proper

Part 3 of `He/HeFour.lean`. Each `K j` preserves a set of `6`, `21`, `1` or `9` points (the
invariant sets found with GAP, as bit masks), which `He.a` or `He.b` does
not preserve. Generated data.
-/

namespace CDCompact.He2058

open TauCeti TauCeti.Sporadic Equiv

/-- The permutations preserving the set with bit mask `m`. -/
def stab (m : ℕ) : Subgroup (Perm (Fin 2058)) where
  carrier := {σ | ∀ x, (m >>> (σ x).val) % 2 = (m >>> x.val) % 2}
  mul_mem' {σ τ} hσ hτ x := by
    have h1 : ∀ x, (m >>> (σ x).val) % 2 = (m >>> x.val) % 2 := hσ
    have h2 : ∀ x, (m >>> (τ x).val) % 2 = (m >>> x.val) % 2 := hτ
    rw [Perm.mul_apply, h1, h2]
  one_mem' _ := rfl
  inv_mem' {σ} hσ x := by
    have h1 : ∀ x, (m >>> (σ x).val) % 2 = (m >>> x.val) % 2 := hσ
    rw [← h1 (σ⁻¹ x)]
    simp

/-- A statement about all `2058` points, checked as `42 × 49` rows. -/
theorem forall_rows {P : Fin 2058 → Prop}
    (h : ∀ q : Fin 42, ∀ r : Fin 49, P (finProdFinEquiv (q, r))) : ∀ x, P x :=
  (finProdFinEquiv (m := 42) (n := 49)).forall_congr_right.mp (Prod.forall.mpr h)

theorem mem_stab_of {m : ℕ} {σ : Perm (Fin 2058)}
    (h : ∀ q : Fin 42, ∀ r : Fin 49, (m >>> (σ (finProdFinEquiv (q, r))).val) % 2 =
      (m >>> (finProdFinEquiv (q, r)).val) % 2) : σ ∈ stab m :=
  forall_rows (P := fun x ↦ (m >>> (σ x).val) % 2 = (m >>> x.val) % 2) h

/-- The 6-point set preserved by `K1`. -/
def mask1 : ℕ := 0x2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000002000000000000000000000000000000000000000004000000000000000000000000000000000800000000000004000000000000000000000

theorem X1_stab1 : X1 ∈ stab mask1 := mem_stab_of (by decide +kernel)

theorem X2_stab1 : X2 ∈ stab mask1 := mem_stab_of (by decide +kernel)

theorem X3_stab1 : X3 ∈ stab mask1 := mem_stab_of (by decide +kernel)

theorem X5_stab1 : X5 ∈ stab mask1 := mem_stab_of (by decide +kernel)

theorem X6_stab1 : X6 ∈ stab mask1 := mem_stab_of (by decide +kernel)

theorem X7_stab1 : X7 ∈ stab mask1 := mem_stab_of (by decide +kernel)

theorem X8_stab1 : X8 ∈ stab mask1 := mem_stab_of (by decide +kernel)

theorem X9_stab1 : X9 ∈ stab mask1 := mem_stab_of (by decide +kernel)

theorem K1P_le_stab : K1P ≤ stab mask1 := by
  rw [K1P, Subgroup.closure_le]
  simp only [Set.insert_subset_iff, Set.singleton_subset_iff, SetLike.mem_coe]
  exact ⟨X1_stab1, X2_stab1, X3_stab1, X5_stab1, X6_stab1, X7_stab1, X8_stab1, X9_stab1⟩

theorem Ga_not_K1P : Ga ∉ K1P := fun h ↦ by
  have h' : ∀ x : Fin 2058, (mask1 >>> (Ga x).val) % 2 = (mask1 >>> x.val) % 2 :=
    K1P_le_stab h
  have := h' 86
  revert this
  decide +kernel

/-- The 21-point set preserved by `K2`. -/
def mask2 : ℕ := 0x800000000000000000000000000000000000000000000000000000000001000000000000002000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000020200000000000000000000000020000000000000000000000040000000000040000000000000000000004000000000001000000000000000000000000000000000000000000080000000000000040000000000240000000100000000000000000000000000000000000000000000000000000004000000000000000000000000000000000800000000000004000008000000002000000

theorem X1_stab2 : X1 ∈ stab mask2 := mem_stab_of (by decide +kernel)

theorem X2_stab2 : X2 ∈ stab mask2 := mem_stab_of (by decide +kernel)

theorem X3_stab2 : X3 ∈ stab mask2 := mem_stab_of (by decide +kernel)

theorem X4_stab2 : X4 ∈ stab mask2 := mem_stab_of (by decide +kernel)

theorem X6_stab2 : X6 ∈ stab mask2 := mem_stab_of (by decide +kernel)

theorem X7_stab2 : X7 ∈ stab mask2 := mem_stab_of (by decide +kernel)

theorem X8_stab2 : X8 ∈ stab mask2 := mem_stab_of (by decide +kernel)

theorem X9_stab2 : X9 ∈ stab mask2 := mem_stab_of (by decide +kernel)

theorem K2P_le_stab : K2P ≤ stab mask2 := by
  rw [K2P, Subgroup.closure_le]
  simp only [Set.insert_subset_iff, Set.singleton_subset_iff, SetLike.mem_coe]
  exact ⟨X1_stab2, X2_stab2, X3_stab2, X4_stab2, X6_stab2, X7_stab2, X8_stab2, X9_stab2⟩

theorem Ga_not_K2P : Ga ∉ K2P := fun h ↦ by
  have h' : ∀ x : Fin 2058, (mask2 >>> (Ga x).val) % 2 = (mask2 >>> x.val) % 2 :=
    K2P_le_stab h
  have := h' 25
  revert this
  decide +kernel

/-- The 1-point set preserved by `K3`. -/
def mask3 : ℕ := 0x4000000000000000000000

theorem X1_stab3 : X1 ∈ stab mask3 := mem_stab_of (by decide +kernel)

theorem X2_stab3 : X2 ∈ stab mask3 := mem_stab_of (by decide +kernel)

theorem X3_stab3 : X3 ∈ stab mask3 := mem_stab_of (by decide +kernel)

theorem X4_stab3 : X4 ∈ stab mask3 := mem_stab_of (by decide +kernel)

theorem X5_stab3 : X5 ∈ stab mask3 := mem_stab_of (by decide +kernel)

theorem X7_stab3 : X7 ∈ stab mask3 := mem_stab_of (by decide +kernel)

theorem X8_stab3 : X8 ∈ stab mask3 := mem_stab_of (by decide +kernel)

theorem X9_stab3 : X9 ∈ stab mask3 := mem_stab_of (by decide +kernel)

theorem K3P_le_stab : K3P ≤ stab mask3 := by
  rw [K3P, Subgroup.closure_le]
  simp only [Set.insert_subset_iff, Set.singleton_subset_iff, SetLike.mem_coe]
  exact ⟨X1_stab3, X2_stab3, X3_stab3, X4_stab3, X5_stab3, X7_stab3, X8_stab3, X9_stab3⟩

theorem Ga_not_K3P : Ga ∉ K3P := fun h ↦ by
  have h' : ∀ x : Fin 2058, (mask3 >>> (Ga x).val) % 2 = (mask3 >>> x.val) % 2 :=
    K3P_le_stab h
  have := h' 86
  revert this
  decide +kernel

/-- The 9-point set preserved by `K4`. -/
def mask4 : ℕ := 0x40000000000000000000000000000000000000040000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000040000000000000000000000000004000000000000000000000000000000000000000000000000000000000201000000000000000000000000000000000000000000000080000000000000000000000000000

theorem X1_stab4 : X1 ∈ stab mask4 := mem_stab_of (by decide +kernel)

theorem X2_stab4 : X2 ∈ stab mask4 := mem_stab_of (by decide +kernel)

theorem X3_stab4 : X3 ∈ stab mask4 := mem_stab_of (by decide +kernel)

theorem X4_stab4 : X4 ∈ stab mask4 := mem_stab_of (by decide +kernel)

theorem X5_stab4 : X5 ∈ stab mask4 := mem_stab_of (by decide +kernel)

theorem X6_stab4 : X6 ∈ stab mask4 := mem_stab_of (by decide +kernel)

theorem K4P_le_stab : K4P ≤ stab mask4 := by
  rw [K4P, Subgroup.closure_le]
  simp only [Set.insert_subset_iff, Set.singleton_subset_iff, SetLike.mem_coe]
  exact ⟨X1_stab4, X2_stab4, X3_stab4, X4_stab4, X5_stab4, X6_stab4⟩

theorem Ga_not_K4P : Ga ∉ K4P := fun h ↦ by
  have h' : ∀ x : Fin 2058, (mask4 >>> (Ga x).val) % 2 = (mask4 >>> x.val) % 2 :=
    K4P_le_stab h
  have := h' 114
  revert this
  decide +kernel

end CDCompact.He2058
