/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.GroupTheory.SubgroupConj

/-!
# `p`-subgroups and Sylow subgroups

* `IsPGroup.map_iff_of_injective`, `IsPGroup.zpowers_of_orderOf_eq`;
* **Frattini argument**: if `N_G(S) ≤ L` for a Sylow subgroup `S`, then `L` is self-normalizing
  (`Sylow.normalizer_eq_of_normalizer_le`; `Sylow.mem_of_normalizer_le_of_le_conjugateBy`);
* `Subgroup.exists_mem_conjugateBy_eq_of_isPGroup`: two `p`-subgroups of `K` of the maximal
  order of `p`-subgroups of `K` are conjugate by an element of `K` (Sylow's theorem in `K`).
-/

open Subgroup (conjugateBy conjugateBy_eq_of_mem_normalizer)

theorem IsPGroup.map_iff_of_injective {G G' : Type*} [Group G] [Group G'] {p : ℕ} {f : G →* G'}
    (hf : Function.Injective f) (P : Subgroup G) : IsPGroup p (P.map f) ↔ IsPGroup p P := by
  let φ : P ≃* P.map f := P.equivMapOfInjective f hf
  exact ⟨fun h => h.of_equiv φ.symm, fun h => h.of_equiv φ⟩

/-- An element of order `p` generates a `p`-subgroup. -/
theorem IsPGroup.zpowers_of_orderOf_eq {G : Type*} [Group G] {p : ℕ} {t : G}
    (ht : orderOf t = p) : IsPGroup p (Subgroup.zpowers t) :=
  IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, ht, pow_one])

namespace Sylow

variable {G : Type*} [Group G] [Finite G]

/-- If `N_G(S) ≤ L` for a Sylow subgroup `S`, and `S ≤ hLh⁻¹`, then `h ∈ L`. -/
theorem mem_of_normalizer_le_of_le_conjugateBy {p : ℕ} [Fact p.Prime] (S : Sylow p G)
    {L : Subgroup G} (hL : Subgroup.normalizer ((S : Subgroup G) : Set G) ≤ L) {h : G}
    (hh : (S : Subgroup G) ≤ conjugateBy h L) : h ∈ L := by
  have h1 : (S : Subgroup G) ≤ L := Subgroup.le_normalizer.trans hL
  have h2 : ((h⁻¹ • S : Sylow p G) : Subgroup G) ≤ L := by
    intro x hx
    rw [Sylow.coe_subgroup_smul, Subgroup.mem_smul_pointwise_iff_exists] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    obtain ⟨z, hz, hzy⟩ := hh hy
    have : (MulAut.conj h⁻¹ • y) = z := by
      rw [← hzy]; simp [MulAut.smul_def, MulAut.conj_apply, mul_assoc]
    rw [this]; exact hz
  obtain ⟨l, hl⟩ := MulAction.exists_smul_eq L ((h⁻¹ • S).subtype h2) (S.subtype h1)
  simp_rw [Sylow.smul_subtype, Subgroup.smul_def, smul_smul] at hl
  have hn := Sylow.smul_eq_iff_mem_normalizer.mp (Sylow.subtype_injective hl)
  have hmem : (l : G) * h⁻¹ ∈ L := hL hn
  have : h⁻¹ ∈ L := by
    have := L.mul_mem (L.inv_mem l.2) hmem
    simpa using this
  simpa using L.inv_mem this

/-- **Frattini argument.** If `N_G(S) ≤ L` for a Sylow subgroup `S`, then `L` is
self-normalizing. -/
theorem normalizer_eq_of_normalizer_le {p : ℕ} [Fact p.Prime] (S : Sylow p G)
    {L : Subgroup G} (hL : Subgroup.normalizer ((S : Subgroup G) : Set G) ≤ L) :
    Subgroup.normalizer (L : Set G) = L := by
  refine le_antisymm (fun h hh => mem_of_normalizer_le_of_le_conjugateBy S hL ?_)
      Subgroup.le_normalizer
  rw [conjugateBy_eq_of_mem_normalizer hh]
  exact Subgroup.le_normalizer.trans hL

end Sylow

namespace Subgroup

variable {G : Type*} [Group G]

/-- Sylow conjugacy inside a subgroup: two `p`-subgroups of `K` whose order is the maximal order
`n` of `p`-subgroups of `K` are conjugate by an element of `K`. -/
theorem exists_mem_conjugateBy_eq_of_isPGroup {p : ℕ} [Fact p.Prime] {K P L : _root_.Subgroup G}
    (hP : P ≤ K) (hL : L ≤ K) (hPp : IsPGroup p P) (hLp : IsPGroup p L) (n : ℕ)
    (hmax : ∀ Q : _root_.Subgroup G, Q ≤ K → IsPGroup p Q → Nat.card Q ≤ n)
    (hPc : n ≤ Nat.card P) (hLc : n ≤ Nat.card L) [Finite K] : ∃ x ∈ K, conjugateBy x P = L := by
  have hP' : IsPGroup p (P.subgroupOf K) := hPp.comap_subtype
  have hL' : IsPGroup p (L.subgroupOf K) := hLp.comap_subtype
  obtain ⟨Q1, hQ1⟩ := hP'.exists_le_sylow
  obtain ⟨Q2, hQ2⟩ := hL'.exists_le_sylow
  have cardle : ∀ Q : Sylow p K, Nat.card (Q : _root_.Subgroup K) ≤ n := by
    intro Q
    have h1 := hmax ((Q : _root_.Subgroup K).map K.subtype) (by rintro _ ⟨x, _, rfl⟩; exact x.2)
      (Q.isPGroup.map K.subtype)
    rwa [_root_.Subgroup.card_map_of_injective K.subtype_injective] at h1
  have cP : Nat.card (P.subgroupOf K) = Nat.card P :=
    Nat.card_congr (_root_.Subgroup.subgroupOfEquivOfLe hP).toEquiv
  have cL : Nat.card (L.subgroupOf K) = Nat.card L :=
    Nat.card_congr (_root_.Subgroup.subgroupOfEquivOfLe hL).toEquiv
  have e1 : P.subgroupOf K = Q1 :=
    _root_.Subgroup.eq_of_le_of_card_ge hQ1 (by have := cardle Q1; omega)
  have e2 : L.subgroupOf K = Q2 :=
    _root_.Subgroup.eq_of_le_of_card_ge hQ2 (by have := cardle Q2; omega)
  obtain ⟨d, hd⟩ := MulAction.exists_smul_eq K Q1 Q2
  have hd' : (Q2 : _root_.Subgroup K) = (Q1 : _root_.Subgroup K).map (MulAut.conj d).toMonoidHom := by
    rw [← hd]; rfl
  refine ⟨(d : G), d.2, ?_⟩
  have hL2 : L = (L.subgroupOf K).map K.subtype := by
    rw [_root_.Subgroup.subgroupOf_map_subtype]; exact (inf_eq_left.mpr hL).symm
  have hP2 : P = (P.subgroupOf K).map K.subtype := by
    rw [_root_.Subgroup.subgroupOf_map_subtype]; exact (inf_eq_left.mpr hP).symm
  rw [hL2, e2, hd', ← e1, _root_.Subgroup.map_map]
  have key : K.subtype.comp (MulAut.conj d).toMonoidHom =
      (MulAut.conj (d : G)).toMonoidHom.comp K.subtype := by ext; rfl
  rw [key, ← _root_.Subgroup.map_map, ← hP2]

end Subgroup
