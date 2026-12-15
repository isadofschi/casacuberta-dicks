/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import CDCompact.Shared.GroupTheory.SubgroupConj

/-!
# Cyclic subgroups and normalizers

* `Subgroup.zpowers_eq_zpowers_of_isCyclic_of_orderOf_eq`: inside a finite cyclic subgroup,
  elements of equal order generate the same subgroup.
* `Subgroup.le_normalizer_zpowers_of_isCyclic_of_card_eq_two_mul`: if `T ≤ N ≤ N(T)` with `T`
  cyclic of index `2` in `N`, then every odd-order `y ∈ N` lies in `T` and `N` normalizes
  `⟨y⟩`.
-/

namespace Subgroup

variable {G : Type*} [Group G]

/-- In a cyclic subgroup, elements of equal order generate the same subgroup. -/
theorem zpowers_eq_zpowers_of_isCyclic_of_orderOf_eq [Finite G] {T : Subgroup G} (hT : IsCyclic T)
    {a b : G} (ha : a ∈ T) (hb : b ∈ T) (h : orderOf a = orderOf b) :
    Subgroup.zpowers a = Subgroup.zpowers b := by
  have : Subgroup.zpowers (⟨a, ha⟩ : T) = Subgroup.zpowers ⟨b, hb⟩ := by
    rw [IsCyclic.subgroup_eq_iff_card_eq, Nat.card_zpowers, Nat.card_zpowers,
      Subgroup.orderOf_mk, Subgroup.orderOf_mk, h]
  have := congrArg (Subgroup.map T.subtype) this
  rwa [MonoidHom.map_zpowers, MonoidHom.map_zpowers] at this

/-- If `T ⊴ N` is cyclic of index `2`, every odd order element of `N` lies in `T` and `N`
normalizes the subgroup it generates. -/
theorem le_normalizer_zpowers_of_isCyclic_of_card_eq_two_mul [Finite G] {T N : Subgroup G}
    (hTN : T ≤ N) (hN : N ≤ Subgroup.normalizer (T : Set G)) (hT : IsCyclic T)
    (hcard : Nat.card N = 2 * Nat.card T) {y : G} (hy : y ∈ N) (hodd : Odd (orderOf y)) :
    N ≤ Subgroup.normalizer (Subgroup.zpowers y : Set G) := by
  have hTn : (T.subgroupOf N).Normal :=
    ⟨fun a ha n => by
      have := (Subgroup.mem_normalizer_iff.mp (hN n.2) a).mp ha
      simpa [Subgroup.mem_subgroupOf] using this⟩
  -- `y ∈ T`
  have hyT : y ∈ T := by
    have hq : Nat.card (N ⧸ T.subgroupOf N) = 2 := by
      have h1 := Subgroup.card_eq_card_quotient_mul_card_subgroup (T.subgroupOf N)
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hTN).toEquiv] at h1
      have hpos : 0 < Nat.card T := Nat.card_pos
      rw [hcard] at h1
      exact (Nat.eq_of_mul_eq_mul_right hpos h1).symm
    set z : N ⧸ T.subgroupOf N := QuotientGroup.mk' (T.subgroupOf N) ⟨y, hy⟩
    have h2 : orderOf z ∣ 2 := hq ▸ _root_.orderOf_dvd_natCard z
    have h3 : orderOf z ∣ orderOf y := by
      have := orderOf_map_dvd (QuotientGroup.mk' (T.subgroupOf N)) (⟨y, hy⟩ : N)
      rwa [Subgroup.orderOf_mk] at this
    have h4 : orderOf z = 1 := by
      have := Nat.dvd_gcd h2 h3
      rw [Nat.Coprime.gcd_eq_one] at this
      · exact Nat.dvd_one.mp this
      · exact (Nat.coprime_two_left.mpr hodd)
    rw [orderOf_eq_one_iff] at h4
    have h5 := (QuotientGroup.eq_one_iff (N := T.subgroupOf N) (⟨y, hy⟩ : N)).mp h4
    simpa [Subgroup.mem_subgroupOf] using h5
  intro n hn
  apply mem_normalizer_of_conjugateBy_eq
  rw [conjugateBy_zpowers]
  have hnyT : n * y * n⁻¹ ∈ T := (Subgroup.mem_normalizer_iff.mp (hN hn) y).mp hyT
  exact zpowers_eq_zpowers_of_isCyclic_of_orderOf_eq hT hnyT hyT (by
    rw [show n * y * n⁻¹ = MulAut.conj n y from rfl, MulEquiv.orderOf_eq])

end Subgroup
