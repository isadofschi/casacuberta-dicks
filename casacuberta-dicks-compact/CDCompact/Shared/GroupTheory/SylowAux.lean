/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.GroupTheory.SubgroupConj
import CDCompact.Shared.GroupTheory.Subgroup.MapConj

/-!
# Maximal `p`-subgroups of a subgroup

* `IsPGroup.exists_le_conjugateBy_of_maximal`: in a finite group, let `P ≤ St` be a `p`-subgroup that
  is maximal among `p`-subgroups of `St`. Then every `p`-subgroup of `St` lies in an
  `St`-conjugate of `P`. This is Sylow's theorem in `St`.
* `IsPGroup.exists_le_conjugateBy_of_card_eq_mul`: the same for `P ≤ St` with `|St : P|` prime to `p`.
* `IsPGroup.exists_le_conjugateBy_of_not_dvd_index`: a `p`-subgroup lies in a conjugate of every
  subgroup of index prime to `p`.
* `IsPGroup.lt_inf_normalizer`: if `P < R` with `R` a finite `p`-group, then `P < R ⊓ N(P)`
  (normalizer condition in the nilpotent group `R`).
-/

namespace IsPGroup

variable {G : Type*} [Group G]

/-- **Sylow's theorem in `St`, for a maximal `p`-subgroup.** -/
theorem exists_le_conjugateBy_of_maximal [Finite G] {p : ℕ} [Fact p.Prime] {St P Q : Subgroup G}
    (hPSt : P ≤ St) (hP : IsPGroup p P)
    (hmax : ∀ R : Subgroup G, P < R → R ≤ St → ¬ IsPGroup p R)
    (hQ : IsPGroup p Q) (hQSt : Q ≤ St) : ∃ g ∈ St, Q ≤ Subgroup.conjugateBy g P := by
  classical
  -- `P` is a Sylow subgroup of `St`
  obtain ⟨S, hS⟩ := (hP.comap_subtype (K := St)).exists_le_sylow
  have hSP : (S : Subgroup St).map St.subtype = P := by
    have hle : P ≤ (S : Subgroup St).map St.subtype := by
      intro x hx
      exact ⟨⟨x, hPSt hx⟩, hS hx, rfl⟩
    by_contra hne
    exact hmax _ (lt_of_le_of_ne hle (Ne.symm hne)) (Subgroup.map_subtype_le _)
      (S.isPGroup'.map _)
  obtain ⟨T, hT⟩ := (hQ.comap_subtype (K := St)).exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq St S T
  refine ⟨g, g.2, fun x hx => ?_⟩
  have hxT : (⟨x, hQSt hx⟩ : St) ∈ (T : Subgroup St) := hT hx
  rw [← hg, Sylow.coe_subgroup_smul, Subgroup.mem_smul_pointwise_iff_exists] at hxT
  obtain ⟨y, hy, hyx⟩ := hxT
  have hyP : (y : G) ∈ P := hSP ▸ ⟨y, hy, rfl⟩
  have : x = (g : G) * y * (g : G)⁻¹ := by
    have := congrArg Subtype.val hyx
    simpa [MulAut.smul_def] using this.symm
  rw [this]
  exact Subgroup.conj_mem_conjugateBy hyP

/-- **Normalizers grow in `p`-groups.** -/
theorem lt_inf_normalizer [Finite G] {p : ℕ} [Fact p.Prime] {P R : Subgroup G}
    (hPR : P < R) (hR : IsPGroup p R) : P < R ⊓ Subgroup.normalizer (P : Set G) := by
  have : Group.IsNilpotent R := hR.isNilpotent
  have hnc := Group.normalizerCondition_of_isNilpotent (G := R)
  set P' := P.subgroupOf R
  have hP'lt : P' < ⊤ := by
    rw [lt_top_iff_ne_top]
    intro h
    apply hPR.not_ge
    intro x hx
    have : (⟨x, hx⟩ : R) ∈ P' := h ▸ Subgroup.mem_top _
    exact this
  obtain ⟨⟨x, hxR⟩, hxN, hxP⟩ := IsConcreteLE.exists_of_lt (hnc P' hP'lt)
  refine lt_of_le_of_ne (le_inf hPR.le Subgroup.le_normalizer) fun h => hxP ?_
  have hxn : x ∈ Subgroup.normalizer (P : Set G) := by
    rw [Subgroup.mem_normalizer_iff]
    intro y
    constructor
    · intro hy
      have := (Subgroup.mem_normalizer_iff.mp hxN ⟨y, hPR.le hy⟩).mp hy
      exact this
    · intro hy
      have hyR : y ∈ R := by
        have hm : x * y * x⁻¹ ∈ R := hPR.le hy
        have := R.mul_mem (R.mul_mem (R.inv_mem hxR) hm) hxR
        simpa [mul_assoc] using this
      exact (Subgroup.mem_normalizer_iff.mp hxN ⟨y, hyR⟩).mpr hy
  have : x ∈ R ⊓ Subgroup.normalizer (P : Set G) := ⟨hxR, hxn⟩
  rw [← h] at this
  exact this

/-- **Sylow's theorem in `St`**, for a `p`-subgroup `P ≤ St` with `|St| = |P| k`, `p ∤ k`: every
`p`-subgroup of `St` lies in an `St`-conjugate of `P`. -/
theorem exists_le_conjugateBy_of_card_eq_mul [Finite G] {p : ℕ} [hp : Fact p.Prime]
    {St P Q : Subgroup G} (hPSt : P ≤ St) (hP : IsPGroup p P) {k : ℕ}
    (hk : Nat.card St = Nat.card P * k) (hpk : ¬ p ∣ k) (hQ : IsPGroup p Q) (hQSt : Q ≤ St) :
    ∃ g ∈ St, Q ≤ Subgroup.conjugateBy g P := by
  refine IsPGroup.exists_le_conjugateBy_of_maximal hPSt hP ?_ hQ hQSt
  intro R hPR hRSt hR
  obtain ⟨a, ha⟩ := IsPGroup.iff_card.mp hR
  obtain ⟨b, hb⟩ := IsPGroup.iff_card.mp hP
  have hlt := Subgroup.card_lt_of_lt hPR
  rw [ha, hb] at hlt
  have hba : b < a := (Nat.pow_lt_pow_iff_right hp.out.one_lt).mp hlt
  have h1 : p ^ (b + 1) ∣ Nat.card St :=
    (pow_dvd_pow p hba).trans (ha ▸ Subgroup.card_dvd_of_le hRSt)
  rw [hk, hb, pow_succ] at h1
  exact hpk (Nat.dvd_of_mul_dvd_mul_left (pow_pos hp.out.pos b) h1)

/-- **Sylow embedding**: a `p`-subgroup `E` of a finite group lies in a conjugate of every
subgroup `X` of index prime to `p`. -/
theorem exists_le_conjugateBy_of_not_dvd_index [Finite G] {p : ℕ} [Fact p.Prime]
    {E X : Subgroup G} (hE : IsPGroup p E) (hX : ¬ p ∣ X.index) :
    ∃ g, E ≤ Subgroup.conjugateBy g X := by
  obtain ⟨S⟩ : Nonempty (Sylow p X) := inferInstance
  set S' : Subgroup G := (S : Subgroup X).map X.subtype
  have hS' : IsPGroup p S' := S.isPGroup.map _
  have hidx : ¬ p ∣ S'.index := by
    rw [Subgroup.index_map_subtype]
    intro h
    rcases (Fact.out : p.Prime).dvd_mul.mp h with h | h
    · exact S.not_dvd_index h
    · exact hX h
  obtain ⟨P, hP⟩ := hE.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G (hS'.toSylow hidx) P
  refine ⟨g, fun x hx => ?_⟩
  have hx' : x ∈ (↑(g • hS'.toSylow hidx) : Subgroup G) := by rw [hg]; exact hP hx
  rw [Sylow.coe_smul_eq_map_conj, IsPGroup.toSylow_coe] at hx'
  rw [Subgroup.mem_conjugateBy]
  exact Subgroup.map_subtype_le _ (Subgroup.mem_conjugateBy.mp hx')

end IsPGroup
