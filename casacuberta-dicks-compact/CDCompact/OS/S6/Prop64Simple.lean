/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Transport
import CDCompact.FiniteSimpleGroups.RankOne.Prop64Group
import CDCompact.OS.S6.Lemma62
import CDCompact.OS.S6.Lemma61
import CDCompact.FiniteSimpleGroups.Data.SporadicData
import CDCompact.FiniteSimpleGroups.SmallIsos.PSL2FourFive

/-!
# [OS02, Prop. 6.4], case `G = L` (only-if direction)

For `G ≅ PSL₂(p^k)` (in the lists of Theorems B and C) or `G ≅ Sz(2^(2n+1))` and a separating
family `F` with `InUPerm G F`, every member of `F` is solvable, i.e. `F = SLV G`.
Uses `osLemma61Perm`, `osLemma62Perm`, `a5PSL24Iso` and the data `l2DataPSLExt`,
`szSubgroupDataExt`.
-/

open Subgroup (isSolvable_conjugateBy)
open Subgroup (isSolvable_of_le)
open scoped MatrixGroups
open TauCeti CDCompact.OS5

namespace CDCompact.RankOne

section L2

variable {G : Type} [Group G] [Finite G] {p k : ℕ} [Fact p.Prime]

lemma key_nonsolv (D : L2Data G p k false) {H : Subgroup G} (hns : ¬ Group.IsSolvable H) :
    Nonempty (H ≃* alternatingGroup (Fin 5)) ∨
    ∃ H' ≤ H, ∃ j, 1 ≤ j ∧ j ∣ k ∧ 4 ≤ p ^ j ∧ Nonempty (H' ≃* PSL(2, GaloisField p j)) := by
  have hcard : ∀ j, 1 ≤ j → Nat.card (GaloisField p j) = p ^ j := fun j hj =>
    GaloisField.card p j (by omega)
  rcases D.dickson H with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩ | h5 | ⟨j, hj1, hjk, hj⟩
  · exact absurd (isSolvable_of_le hg (isSolvable_conjugateBy g D.B_solvable)) hns
  · exact absurd (isSolvable_of_le hg (isSolvable_conjugateBy g D.N_solvable)) hns
  · exact absurd (isSolvable_of_le hg (isSolvable_conjugateBy g (L2Data.Np_solvable D))) hns
  · exact absurd (Group.isSolvable_of_mulEquiv e (alternatingGroup.isSolvable (by simp))) hns
  · exact absurd (Group.isSolvable_of_mulEquiv e (Equiv.Perm.isSolvable (by simp))) hns
  · exact Or.inl h5
  · right
    rcases hj with ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩
    · refine ⟨H, le_rfl, j, hj1, hjk, ?_, ⟨e⟩⟩
      have := four_le_of_PSL e hns
      rwa [hcard j hj1] at this
    · have h4 := four_le_of_PGL e hns
      rw [hcard j hj1] at h4
      obtain ⟨R, ⟨eR⟩⟩ := exists_psl_subgroup (K := GaloisField p j)
      let R1 : Subgroup H := R.map e.symm.toMonoidHom
      let e1 : R ≃* R1 := Subgroup.equivMapOfInjective R e.symm.toMonoidHom e.symm.injective
      let e2 : R1 ≃* R1.map H.subtype :=
        Subgroup.equivMapOfInjective R1 H.subtype H.subtype_injective
      exact ⟨R1.map H.subtype, Subgroup.map_subtype_le R1, j, hj1, hjk, h4,
        ⟨(e2.symm.trans e1.symm).trans eR⟩⟩

lemma five_dvd_of_A5 (D : L2Data G p k false) {H : Subgroup G}
    (e : H ≃* alternatingGroup (Fin 5)) : 60 ∣ Nat.card G := by
  have h := Subgroup.card_subgroup_dvd_card H
  rw [Nat.card_congr e.toEquiv, card_A5] at h
  exact h

lemma even_of_A5_two (D : L2Data G 2 k false) {H : Subgroup G}
    (e : H ≃* alternatingGroup (Fin 5)) : 2 ∣ k := by
  have h60 := five_dvd_of_A5 D e
  have hk := L2Data.k_ne_zero D
  have hG := D.card_G
  have hδ : l2Delta (2 ^ k) false = 1 := by
    unfold l2Delta
    simp only [Bool.false_eq_true, ↓reduceIte]
    have : ¬ 2 ∣ 2 ^ k - 1 := by
      have h1 : 2 ∣ 2 ^ k := dvd_pow_self 2 hk
      have h2 : 0 < 2 ^ k := by positivity
      omega
    exact (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).2 this
  rw [hδ, mul_one] at hG
  have h5 : 5 ∣ 2 ^ k * (2 ^ (2 * k) - 1) := by
    rw [← hG]; exact (by norm_num : 5 ∣ 60).trans h60
  have h5' : 5 ∣ 2 ^ (2 * k) - 1 := by
    rcases (Nat.Prime.dvd_mul Nat.prime_five).mp h5 with h | h
    · have := Nat.Prime.dvd_of_dvd_pow Nat.prime_five h
      omega
    · exact h
  by_contra hodd
  obtain ⟨m, rfl⟩ : ∃ m, k = 2 * m + 1 := by
    rcases Nat.even_or_odd k with ⟨r, hr⟩ | ⟨r, hr⟩
    · exact absurd ⟨r, by omega⟩ hodd
    · exact ⟨r, hr⟩
  have hmod : 2 ^ (2 * (2 * m + 1)) % 5 = 4 := by
    have : 2 ^ (2 * (2 * m + 1)) = 4 * 16 ^ m := by
      rw [show 2 * (2 * m + 1) = 2 + 4 * m by ring, pow_add, pow_mul]; norm_num
    rw [this, Nat.mul_mod, Nat.pow_mod]
    norm_num
  have hpos : 0 < 2 ^ (2 * (2 * m + 1)) := by positivity
  omega

/-- Core of Prop. 6.4 for `L₂`: every member of an `InUPerm` separating family is solvable. -/
theorem L2_all_solvable (D : L2Data G p k false)
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hU : OSChain.InUPerm G F) :
    ∀ H ∈ F, Group.IsSolvable H := by
  by_contra hcon
  push Not at hcon
  obtain ⟨H0, hH0, hns0⟩ := hcon
  by_cases hP : ∃ H ∈ F, ∃ j, 1 ≤ j ∧ j ∣ k ∧ 4 ≤ p ^ j ∧
      Nonempty (H ≃* PSL(2, GaloisField p j))
  · exact osLemma62Perm.1 G p k D F hF hP hU
  have hA : ∀ H ∈ F, ¬ Group.IsSolvable H → Nonempty (H ≃* alternatingGroup (Fin 5)) := by
    intro H hH hns
    rcases key_nonsolv D hns with h | ⟨H', hle, j, hj1, hjk, hj4, hiso⟩
    · exact h
    · exact absurd ⟨H', hF.le_mem H hH H' hle, j, hj1, hjk, hj4, hiso⟩ hP
  by_cases hp2 : p = 2
  · subst hp2
    obtain ⟨e5⟩ := hA H0 hH0 hns0
    obtain ⟨f⟩ := a5PSL24Iso
    have hk2 := even_of_A5_two D e5
    exact hP ⟨H0, hH0, 2, by norm_num, hk2, by norm_num, ⟨e5.trans f⟩⟩
  · have hp := (Fact.out : p.Prime)
    have hp3 : 3 ≤ p := by
      have := hp.two_le
      omega
    have hodd : Odd p := hp.odd_of_ne_two hp2
    have hne : F ≠ SLV G := fun h => hns0 (h ▸ hH0 : H0 ∈ SLV G)
    have hyp : ∀ H ∈ F, ¬ Group.IsSolvable H → ∀ j, 1 ≤ j → j < k →
        IsEmpty (H ≃* PSL(2, GaloisField p j)) ∧ IsEmpty (H ≃* PGL2 (GaloisField p j)) := by
      intro H hH hns j hj1 hjk
      obtain ⟨e5⟩ := hA H hH hns
      have hc60 : Nat.card H = 60 := by rw [Nat.card_congr e5.toEquiv, card_A5]
      have hqge : 3 ≤ p ^ j := hp3.trans (by
        calc p = p ^ 1 := (pow_one p).symm
          _ ≤ p ^ j := Nat.pow_le_pow_right (by omega) hj1)
      have hqodd : Odd (p ^ j) := hodd.pow
      refine ⟨⟨fun f => ?_⟩, ⟨fun f => ?_⟩⟩
      · have h1 := card_PSL2_GF p hp2 j (by omega)
        rw [Nat.card_congr f.symm.toEquiv, hc60, show 2 * j = j * 2 by ring, pow_mul] at h1
        generalize hq : p ^ j = q at h1 hqge hqodd
        have hq5 : q ≤ 5 := by
          by_contra h
          have h36 : 36 ≤ q ^ 2 := by nlinarith
          have : 6 * 35 ≤ q * (q ^ 2 - 1) := Nat.mul_le_mul (by omega) (by omega)
          omega
        have hq5' : q = 5 := by
          interval_cases q <;> first | omega | simp_all
        subst hq5'
        have hpd : p ∣ 5 := hq ▸ dvd_pow_self p (by omega)
        have hp5 : p = 5 := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_five).mp hpd
        subst hp5
        have h51 : 5 ^ j = 5 ^ 1 := by rw [pow_one]; exact hq
        have hj1' : j = 1 := Nat.pow_right_injective (by norm_num : 2 ≤ 5) h51
        subst hj1'
        exact hP ⟨H, hH, 1, le_rfl, one_dvd k, by norm_num, ⟨f⟩⟩
      · have h1 := card_PGL2_GF p j (by omega)
        rw [Nat.card_congr f.symm.toEquiv, hc60, show 2 * j = j * 2 by ring, pow_mul] at h1
        generalize hq : p ^ j = q at h1 hqge hqodd
        have hq5 : q ≤ 4 := by
          by_contra h
          have h36 : 25 ≤ q ^ 2 := by nlinarith
          have : 5 * 24 ≤ q * (q ^ 2 - 1) := Nat.mul_le_mul (by omega) (by omega)
          omega
        obtain ⟨t, ht⟩ := hqodd
        interval_cases q <;> first | omega | simp_all
    exact osLemma61Perm G p k false hp2 D F hF hyp
      (fun _ _ => hne) hU

end L2

end CDCompact.RankOne
