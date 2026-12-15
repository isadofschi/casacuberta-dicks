/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.RankOne.Lemma61P5Group
import CDCompact.FiniteSimpleGroups.SmallIsos.A5PSL24
import CDCompact.OS.S6.L2Families
import CDCompact.Shared.GroupTheory.Subgroup.Cyclic

/-!
# [OS02, Lemma 6.1], Case 2 (`p ≥ 5`): the members of a separating family

Split off `FiniteSimpleGroups/RankOne/Lemma61P5Group.lean` (the pure group-theoretic
inputs stay there). For `G = L₂(q)` or `PGL₂(q)`, `q = p^k`, `p ≥ 5`, and `F` separating with no
nonsolvable `L₂(q₀)`, `PGL₂(q₀)` (`q₀ < q`):
* `classify`: every member lies in a conjugate of `B`, `N` or `Np`, or is `A₄`, `Σ₄`, or `A₅`
  with `p ≠ 5` (`A₅ ≅ L₂(5)` is used through `a5PSL25Iso`);
* `borel_of_dvd`: members of order divisible by `p` lie in a conjugate of `B`;
* `A4_not_maximal`: no maximal member is `A₄` (for `q ≡ ±3 (8)` and `G = L₂(q)` via an `A₅ ∈ F`);
* `cond1a`: condition (1a) of [OS02, Prop. 5.11] for every maximal member.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_inf conjugateBy_mono conjugateBy_zpowers mem_conjugateBy normalizer_conjugateBy)
open scoped MatrixGroups
open TauCeti Equiv Equiv.Perm

namespace CDCompact.RankOne

/-! ### The classification of members -/

variable {G : Type} [Group G] [Finite G] {p k : ℕ} [Fact p.Prime] {pgl : Bool}

section Main

variable (D : L2Data G p k pgl) (hp5 : 5 ≤ p) {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
  (hyp : ∀ H ∈ F, ¬ Group.IsSolvable H → ∀ j, 1 ≤ j → j < k →
      IsEmpty (H ≃* PSL(2, GaloisField p j)) ∧ IsEmpty (H ≃* PGL2 (GaloisField p j)))
include D hp5 hF hyp

omit [Finite G] in
lemma p_ne_two : p ≠ 2 := by omega

lemma not_solvable_GF_iso {H : Subgroup G} {j : ℕ} (hj : 1 ≤ j)
    (h : Nonempty (H ≃* PSL(2, GaloisField p j)) ∨ Nonempty (H ≃* PGL2 (GaloisField p j))) :
    ¬ Group.IsSolvable H := by
  have hc : 4 ≤ Nat.card (GaloisField p j) := by
    rw [GaloisField.card p j (by omega)]
    calc 4 ≤ p ^ 1 := by rw [pow_one]; omega
      _ ≤ p ^ j := Nat.pow_le_pow_right (by omega) hj
  rcases h with ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩
  · exact fun hs => not_isSolvable_PSL2 hc (Group.isSolvable_of_mulEquiv e.symm hs)
  · exact fun hs => not_isSolvable_PGL2 hc (Group.isSolvable_of_mulEquiv e.symm hs)

/-- **Classification of members of `F`** (`p ≥ 5`). -/
theorem classify {H : Subgroup G} (hH : H ∈ F) :
    (∃ g : G, H ≤ conjugateBy g D.B) ∨ (∃ g : G, H ≤ conjugateBy g D.N) ∨ (∃ g : G, H ≤ conjugateBy g D.Np) ∨
    Nonempty (H ≃* alternatingGroup (Fin 4)) ∨ Nonempty (H ≃* Perm (Fin 4)) ∨
    (Nonempty (H ≃* alternatingGroup (Fin 5)) ∧ p ≠ 5) := by
  have hp2 := p_ne_two D hp5 hF hyp
  rcases D.dickson H with h | h | h | h | h | h5 | ⟨j, hj1, hjk, hj⟩
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
  · refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨h5, fun hp => ?_⟩))))
    obtain ⟨e⟩ := h5
    subst hp
    obtain ⟨f⟩ := a5PSL25Iso
    have e' : H ≃* PSL(2, GaloisField 5 1) := e.trans f
    have hns : ¬ Group.IsSolvable H :=
      not_solvable_GF_iso D hp5 hF hyp le_rfl (Or.inl ⟨e'⟩)
    rcases Nat.lt_or_ge 1 k with hk | hk
    · exact (hyp H hH hns 1 le_rfl hk).1.false e'
    · have hk1 : k = 1 := le_antisymm hk (Nat.one_le_iff_ne_zero.mpr (L2Data.k_ne_zero D))
      subst hk1
      exact L2Data.not_mem_of_iso_top D hp2 hF hH (Or.inl ⟨e'⟩)
  · exfalso
    have hns := not_solvable_GF_iso D hp5 hF hyp hj1 hj
    have hjle : j ≤ k := Nat.le_of_dvd (Nat.pos_of_ne_zero (L2Data.k_ne_zero D)) hjk
    rcases lt_or_eq_of_le hjle with hlt | rfl
    · obtain ⟨h1, h2⟩ := hyp H hH hns j hj1 hlt
      rcases hj with ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩
      · exact h1.false e
      · exact h2.false e
    · exact L2Data.not_mem_of_iso_top D hp2 hF hH hj


/-- Members of order divisible by `p` lie in a conjugate of `B`. -/
theorem borel_of_dvd {H : Subgroup G} (hH : H ∈ F) (hp : p ∣ Nat.card H) :
    ∃ g : G, H ≤ conjugateBy g D.B := by
  have hq : p ∣ p ^ k := dvd_pow_self p (L2Data.k_ne_zero D)
  have hq1 : 1 ≤ p ^ k := Nat.one_le_pow _ _ (by omega)
  rcases classify D hp5 hF hyp hH with h | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩ | ⟨⟨e⟩, hp5'⟩
  · exact h
  · exfalso
    have h1 : p ∣ Nat.card D.N := by
      rw [← card_conjugateBy g D.N]; exact hp.trans (Subgroup.card_dvd_of_le hg)
    have h2 : p ∣ 2 * (p ^ k - 1) := by
      rw [← D.card_N]; exact Dvd.dvd.mul_right h1 _
    have h3 : p ∣ 2 * p ^ k := Dvd.dvd.mul_left hq 2
    have h4 : p ∣ 2 * p ^ k - 2 * (p ^ k - 1) := Nat.dvd_sub h3 h2
    rw [show 2 * p ^ k - 2 * (p ^ k - 1) = 2 by omega] at h4
    exact prime_not_dvd_small Fact.out hp5 2 (Or.inl rfl) h4
  · exfalso
    have h1 : p ∣ Nat.card D.Np := by
      rw [← card_conjugateBy g D.Np]; exact hp.trans (Subgroup.card_dvd_of_le hg)
    have h2 : p ∣ 2 * (p ^ k + 1) := by
      rw [← D.card_Np]; exact Dvd.dvd.mul_right h1 _
    have h3 : p ∣ 2 * p ^ k := Dvd.dvd.mul_left hq 2
    have h4 : p ∣ 2 * (p ^ k + 1) - 2 * p ^ k := Nat.dvd_sub h2 h3
    rw [show 2 * (p ^ k + 1) - 2 * p ^ k = 2 by omega] at h4
    exact prime_not_dvd_small Fact.out hp5 2 (Or.inl rfl) h4
  · rw [Nat.card_congr e.toEquiv, card_A4] at hp
    exact absurd hp (prime_not_dvd_small Fact.out hp5 12 (Or.inr (Or.inl rfl)))
  · rw [Nat.card_congr e.toEquiv, card_S4] at hp
    exact absurd hp (prime_not_dvd_small Fact.out hp5 24 (Or.inr (Or.inr rfl)))
  · rw [Nat.card_congr e.toEquiv, card_A5] at hp
    exact absurd (prime_dvd_sixty Fact.out hp5 hp) hp5'

omit hyp in
lemma B_maximal : Maximal (· ∈ F) D.B := by
  refine ⟨mem_of_solvable hF _ D.B_solvable, fun H hH hle => ?_⟩
  rcases eq_or_lt_of_le hle with h | h
  · exact h.symm.le
  · exact absurd (D.B_coatom.2 H h ▸ hH) hF.top_notMem

lemma maximal_dvd {M : Subgroup G} (hM : Maximal (· ∈ F) M) (hp : p ∣ Nat.card M) :
    ∃ g : G, M = conjugateBy g D.B := by
  obtain ⟨g, hg⟩ := borel_of_dvd D hp5 hF hyp hM.1 hp
  exact ⟨g, Maximal.eq_of_le hM (hF.conj_mem _ (B_maximal D hp5 hF).1 g) hg⟩

omit hyp in
lemma q_odd : Odd (p ^ k) :=
  ((Fact.out : p.Prime).odd_of_ne_two (by omega)).pow

/-- The order of `G` is even. -/
lemma card_G_even : Even (Nat.card G) := by
  obtain ⟨r, hr⟩ := q_odd D hp5 hF
  have h4 : 4 ∣ p ^ k * (p ^ (2 * k) - 1) := by
    have e : (2 * r + 1) ^ 2 - 1 = 4 * (r * r + r) := by
      have : (2 * r + 1) ^ 2 = 4 * (r * r + r) + 1 := by ring
      omega
    rw [pow_mul', hr, e]
    exact dvd_mul_of_dvd_right (dvd_mul_right 4 _) _
  rw [even_iff_two_dvd]
  rcases L2Data.card_G_cases D (by omega) with ⟨-, h⟩ | ⟨-, h⟩
  · rw [← h] at h4; omega
  · rw [← h] at h4; exact (Nat.dvd_trans (by norm_num) h4)

/-! ### `A₄` is not maximal -/

theorem A4_not_maximal (hSLV : pgl = false → (p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) → F ≠ SLV G)
    {M : Subgroup G} (hM : Maximal (· ∈ F) M) (e : M ≃* alternatingGroup (Fin 4)) : False := by
  have hcM : Nat.card M = 12 := by rw [Nat.card_congr e.toEquiv, card_A4]
  have hq8 : p ^ k % 8 = 1 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5 ∨ p ^ k % 8 = 7 := by
    obtain ⟨r, hr⟩ := q_odd D hp5 hF; omega
  by_cases hcase : pgl = true ∨ p ^ k % 8 = 1 ∨ p ^ k % 8 = 7
  · obtain ⟨K, hMK, hKs⟩ := D.A4_le_S4 (by omega) hcase M ⟨e⟩
    have hKF : K ∈ F := mem_of_solvable hF K hKs
    exact hMK.ne (Maximal.eq_of_le hM hKF hMK.le)
  · have hpgl : pgl = false := by
      cases pgl
      · rfl
      · exact absurd (Or.inl rfl) hcase
    have h35 : p ^ k % 8 = 3 ∨ p ^ k % 8 = 5 := by omega
    have hne := hSLV hpgl h35
    obtain ⟨H, hHF, hHns⟩ : ∃ H ∈ F, ¬ Group.IsSolvable H := by
      by_contra hall
      push_neg at hall
      exact hne (Set.ext fun H => ⟨fun h => hall H h, fun h => mem_of_solvable hF H h⟩)
    obtain ⟨eH⟩ := L2Data.nonsolvable_member D (by omega) hF hyp hHF hHns
    obtain ⟨K, hKH, ⟨eK⟩⟩ := exists_A4_le eH
    obtain ⟨g, hg⟩ := D.A4_one_class hpgl h35 K M ⟨eK⟩ ⟨e⟩
    have hle : M ≤ conjugateBy g H := by rw [← hg]; exact conjugateBy_mono hKH
    have := Maximal.eq_of_le hM (hF.conj_mem H hHF g) hle
    have h2 : Nat.card M = Nat.card H := by rw [this]; exact card_conjugateBy g H
    rw [hcM, Nat.card_congr eH.toEquiv, card_A5] at h2
    omega

/-! ### Condition (1a) of [OS02, Prop. 5.11] -/

theorem cond1a (hSLV : pgl = false → (p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) → F ≠ SLV G)
    {M : Subgroup G} (hM : Maximal (· ∈ F) M) (hev : Even (Nat.card M)) {x : G} (hx : x ∈ M)
    (hpr : (orderOf x).Prime) (hodd : Odd (orderOf x)) :
    Even (Nat.card ↥(M ⊓ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G))) := by
  rcases classify D hp5 hF hyp hM.1 with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩ | ⟨⟨e⟩, -⟩
  · have hMg := Maximal.eq_of_le hM (hF.conj_mem _ (B_maximal D hp5 hF).1 g) hg
    subst hMg
    set y := g⁻¹ * x * g
    have hy : y ∈ D.B := mem_conjugateBy.mp hx
    have hoy : orderOf y = orderOf x := by
      rw [show y = MulAut.conj g⁻¹ x by simp [y, MulAut.conj_apply], MulEquiv.orderOf_eq]
    have hevB : Even (Nat.card D.B) := by rwa [card_conjugateBy] at hev
    have h := D.borel_even_normalizer (by omega) hevB y hy (hoy ▸ hpr)
      (fun h2 => by rw [hoy] at h2; rw [h2] at hodd; exact absurd hodd (by decide))
    have heq : conjugateBy g (D.B ⊓ Subgroup.normalizer (Subgroup.zpowers y : Set G)) =
        conjugateBy g D.B ⊓ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G) := by
      have hxy : g * y * g⁻¹ = x := by simp [y, mul_assoc]
      rw [conjugateBy_inf, ← normalizer_conjugateBy, conjugateBy_zpowers, hxy]
    rw [← heq, card_conjugateBy]
    exact h
  · have hMg := Maximal.eq_of_le hM (hF.conj_mem _ (mem_of_solvable hF _ D.N_solvable) g) hg
    subst hMg
    haveI := D.T_cyclic
    have hle := Subgroup.le_normalizer_zpowers_of_isCyclic_of_card_eq_two_mul
      (T := conjugateBy g D.T) (N := conjugateBy g D.N) (conjugateBy_mono D.T_le_N)
      (by rw [normalizer_conjugateBy, D.normalizer_T])
      (isCyclic_of_surjective (D.T.equivMapOfInjective _ (MulAut.conj g).injective).toMonoidHom
        (MulEquiv.surjective _))
      (by rw [card_conjugateBy, card_conjugateBy, L2Data.card_N_eq D]) hx (by
        rcases hodd with ⟨r, hr⟩; exact ⟨r, hr⟩)
    rw [inf_eq_left.mpr hle]
    exact hev
  · have hMg := Maximal.eq_of_le hM
      (hF.conj_mem _ (mem_of_solvable hF _ (L2Data.Np_solvable D)) g) hg
    subst hMg
    haveI := D.Tp_cyclic
    have hle := Subgroup.le_normalizer_zpowers_of_isCyclic_of_card_eq_two_mul
      (T := conjugateBy g D.Tp) (N := conjugateBy g D.Np)
      (conjugateBy_mono D.Tp_le_Np) (by rw [normalizer_conjugateBy, D.normalizer_Tp])
      (isCyclic_of_surjective (D.Tp.equivMapOfInjective _ (MulAut.conj g).injective).toMonoidHom
        (MulEquiv.surjective _))
      (by rw [card_conjugateBy, card_conjugateBy, L2Data.card_Np_eq D]) hx (by
        rcases hodd with ⟨r, hr⟩; exact ⟨r, hr⟩)
    rw [inf_eq_left.mpr hle]
    exact hev
  · exact (A4_not_maximal D hp5 hF hyp hSLV hM e).elim
  · exact even_of_iso_witness e S4_witness hx hpr hodd
  · exact even_of_iso_witness e A5_witness hx hpr hodd

/-- Odd order maximal members are conjugates of `B`. -/
theorem odd_maximal (hSLV : pgl = false → (p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) → F ≠ SLV G)
    {M : Subgroup G} (hM : Maximal (· ∈ F) M) (hodd : Odd (Nat.card M)) :
    ∃ g : G, M = conjugateBy g D.B := by
  rcases classify D hp5 hF hyp hM.1 with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩ | ⟨⟨e⟩, -⟩
  · exact ⟨g, Maximal.eq_of_le hM (hF.conj_mem _ (B_maximal D hp5 hF).1 g) hg⟩
  · have hMg := Maximal.eq_of_le hM (hF.conj_mem _ (mem_of_solvable hF _ D.N_solvable) g) hg
    rw [hMg, card_conjugateBy, L2Data.card_N_eq D] at hodd
    exact absurd hodd (by simp)
  · have hMg := Maximal.eq_of_le hM
      (hF.conj_mem _ (mem_of_solvable hF _ (L2Data.Np_solvable D)) g) hg
    rw [hMg, card_conjugateBy, L2Data.card_Np_eq D] at hodd
    exact absurd hodd (by simp)
  · exact (A4_not_maximal D hp5 hF hyp hSLV hM e).elim
  · rw [Nat.card_congr e.toEquiv, card_S4] at hodd; exact absurd hodd (by decide)
  · rw [Nat.card_congr e.toEquiv, card_A5] at hodd; exact absurd hodd (by decide)

end Main

end CDCompact.RankOne
