/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.RecBasic
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Final

/-!
# The recursion lemma L3

For `G` carrying `U3EvenStd G k` (`q = 2^k`) and `1 ≠ H ≤ G` with `gcd(|H|, 6q(q²−1)) = 1`:
* (Z′) `3 ∣ |N_G(H)|`;
* (iii″) for every `K > H`, `N_K(H) > H`.

`L3 G n` is this statement for the number `n` (we allow `K = G`, which follows from (Z′)).
The local form `LR M H` (inside a subgroup `M`): `3 ∣ |M ∩ N(H)|` and `N_K(H) > H` for every
`H < K ≤ M`.

* `lr_of_coatom`: `LR M H` for every coatom `M ⊇ H` (`M` is a conjugate of `M5`, where
  `N(H) = M5`, or an automorphic image of `M4 j`, `j ≥ 2`, containing `U ≅ U₃(2^j)` with index
  `1` or `3`; there the recursion hypothesis `L3Rec k` is used in `U`);
* `l3_of_std`: `L3Rec k` ⇒ `L3 G (l3n k)`;
* `l3_all`: from `U3EvenConcrete.u3EvenStdExt`, by strong induction on `k`, `L3 G (l3n k)` for
  every `G` carrying `U3EvenStd G k`; `l3Rec_of`, `lr_coatom`: the forms consumed downstream.
-/

open TauCeti CDCompact.RankOne CDCompact.ReeRep

namespace CDCompact.U3EvenRep

/-- **L3** for the group `G` and the number `n`: for `1 ≠ H ≤ G` with `gcd(|H|, n) = 1`,
`3 ∣ |N_G(H)|` (Z′) and `N_K(H) > H` for every `K > H` (iii″). -/
def L3 (G : Type) [Group G] (n : ℕ) : Prop :=
  ∀ H : Subgroup G, H ≠ ⊥ → Nat.Coprime (Nat.card H) n →
    3 ∣ Nat.card (Subgroup.normalizer (H : Set G)) ∧ ∀ K : Subgroup G, H < K → H < K ⊓ Subgroup.normalizer (H : Set G)

/-- The recursion hypothesis at `k`: L3 for the subfield groups `U₃(2^j)`, `2 ≤ j < k`. -/
def L3Rec (k : ℕ) : Prop :=
  ∀ (j : ℕ) (hj : 0 < j) (hv : (LieTypeIndex.twistedA 2 ⟨2, j, Nat.prime_two, hj⟩).Valid),
    2 ≤ j → j < k → L3 (U3Group ⟨2, j, Nat.prime_two, hj⟩ hv) (l3n j)

variable {G : Type} [Group G] {k : ℕ}

/-- L3 locally in `M`: `3 ∣ |M ∩ N(H)|`, and `N_K(H) > H` for `H < K ≤ M`. -/
def LR (M H : Subgroup G) : Prop :=
  3 ∣ Nat.card ↥(M ⊓ Subgroup.normalizer (H : Set G)) ∧ ∀ K : Subgroup G, K ≤ M → H < K → H < K ⊓ Subgroup.normalizer (H : Set G)

lemma l3_of_equiv {G' : Type} [Group G'] {n : ℕ} (e : G ≃* G') (h : L3 G' n) : L3 G n := by
  intro H hH hc
  have hH' : mapE e H ≠ ⊥ := by rwa [Ne, ← mapE_bot (e := e), mapE_eq_mapE]
  obtain ⟨h1, h2⟩ := h (mapE e H) hH' (by rwa [card_mapE])
  refine ⟨by rwa [nrm_mapE, card_mapE] at h1, fun K hK => ?_⟩
  have := h2 (mapE e K) (rb_mapE_lt.mpr hK)
  rwa [nrm_mapE, ← mapE_inf, rb_mapE_lt] at this

lemma lr_mapE {G' : Type} [Group G'] (σ : G ≃* G') {M H : Subgroup G} (h : LR M H) :
    LR (mapE σ M) (mapE σ H) := by
  refine ⟨by rw [nrm_mapE, ← mapE_inf, card_mapE]; exact h.1, fun K hKM hHK => ?_⟩
  obtain ⟨K0, rfl⟩ := mapE_surj (e := σ) K
  rw [mapE_le_mapE] at hKM
  rw [rb_mapE_lt] at hHK
  rw [nrm_mapE, ← mapE_inf, rb_mapE_lt]
  exact h.2 K0 hKM hHK

/-- L3 of the group `U` gives `LR U H` in `G` for `H ≤ U`. -/
lemma lr_of_l3_sub (U : Subgroup G) {n : ℕ} (h : L3 U n) {H : Subgroup G} (hHU : H ≤ U)
    (hH : H ≠ ⊥) (hc : Nat.Coprime (Nat.card H) n) : LR U H := by
  have hcard : Nat.card (H.subgroupOf U) = Nat.card H := by
    rw [Subgroup.card_subgroupOf_eq_card_inf, inf_eq_right.mpr hHU]
  have hN : Subgroup.normalizer (H.subgroupOf U : Set U) = (Subgroup.normalizer (H : Set G)).subgroupOf U := by
    have hle : H ≤ U.subtype.range := by rwa [Subgroup.range_subtype]
    exact (Subgroup.comap_normalizer_eq_of_le_range hle).symm
  have hmap : ∀ X : Subgroup G, (X.subgroupOf U).map U.subtype = X ⊓ U :=
    fun X => Subgroup.subgroupOf_map_subtype X U
  have hH0 : H.subgroupOf U ≠ ⊥ := by
    intro h0; apply hH
    rw [← Subgroup.card_eq_one, ← hcard, h0, Subgroup.card_bot]
  obtain ⟨h1, h2⟩ := h (H.subgroupOf U) hH0 (by rwa [hcard])
  have hinj : Function.Injective U.subtype := U.subtype_injective
  refine ⟨?_, fun K hKU hHK => ?_⟩
  · rwa [hN, Subgroup.card_subgroupOf_eq_card_inf] at h1
  · have hlt : H.subgroupOf U < K.subgroupOf U := by
      rw [← Subgroup.map_lt_map_iff_of_injective hinj, hmap, hmap, inf_eq_left.mpr hHU,
        inf_eq_left.mpr hKU]
      exact hHK
    have := h2 _ hlt
    rw [← Subgroup.map_lt_map_iff_of_injective hinj, hmap, inf_eq_left.mpr hHU] at this
    refine this.trans_le ((Subgroup.map_inf_le _ _ _).trans ?_)
    rw [hN, hmap, hmap]
    exact inf_le_inf inf_le_left inf_le_left

/-- `LR M5 H` for `1 ≠ H ≤ M5` with `3 ∤ |H|`: `H ≤ M5C`, so `N(H) = M5`. -/
lemma lr_M5 (S : U3EvenStd G k) {H : Subgroup G} (hHM : H ≤ S.M5) (hH : H ≠ ⊥)
    (h3 : ¬ 3 ∣ Nat.card H) : LR S.M5 H := by
  have := std_finite S
  have hHC : H ≤ S.M5C := rb_le_of_index_three S.M5C_le S.M5C_normal (card_M5_eq S) hHM h3
  have hN := S.M5_normalizer H hHC hH
  obtain ⟨c, hc, hc3, -⟩ := S.M5_action
  refine ⟨?_, fun K hKM hHK => ?_⟩
  · rw [hN, inf_idem, ← hc3]; exact Subgroup.orderOf_dvd_natCard _ hc
  · rwa [hN, inf_eq_left.mpr hKM]

/-- `LR (M4 j) H` for `j ≥ 2`, from L3 in `U ≅ U₃(2^j)` (`U = M4 j`, or of index `3`). -/
lemma lr_M4 (S : U3EvenStd G k) (hrec : L3Rec k) {j : ℕ} (hj : IsU3SubIndex k j) (h2 : 2 ≤ j)
    {H : Subgroup G} (hHM : H ≤ S.M4 j) (hH : H ≠ ⊥) (hc : Nat.Coprime (Nat.card H) (l3n k)) :
    LR (S.M4 j) H := by
  have := std_finite S
  have hk0 := rb_k_pos S
  have hj0 : 0 < j := u3_subIndex_pos hk0.ne' hj
  have hv := rb_valid hj0 h2
  have hjk := u3_subIndex_lt hk0.ne' hj
  have h3 : ¬ 3 ∣ Nat.card H := rb_not_three_dvd hc
  have hcj : Nat.Coprime (Nat.card H) (l3n j) := hc.coprime_dvd_right (rb_l3n_dvd hk0 hj.1)
  obtain ⟨U, hUM, hUn, hHU, he⟩ : ∃ U : Subgroup G, U ≤ S.M4 j ∧
      (U.subgroupOf (S.M4 j)).Normal ∧ H ≤ U ∧
      Nonempty (U ≃* U3Group ⟨2, j, Nat.prime_two, hj0⟩ hv) := by
    rcases (Nat.dvd_prime Nat.prime_three).mp
        ((Nat.gcd_dvd_right _ _).trans (u3_d_dvd_three (2 ^ k))) with hg | hg
    · obtain ⟨e⟩ := S.M4_iso j hj0 hv hj hg
      refine ⟨S.M4 j, le_rfl, ?_, hHM, ⟨e⟩⟩
      rw [Subgroup.subgroupOf_self]; infer_instance
    · obtain ⟨U, hUM, hUn, hcard, he⟩ := S.M4_pgu j hj0 hv hj hg
      exact ⟨U, hUM, hUn, rb_le_of_index_three hUM hUn hcard hHM h3, he⟩
  obtain ⟨e⟩ := he
  have hL : L3 U (l3n j) := l3_of_equiv e (hrec j hj0 hv h2 hjk)
  have hLR := lr_of_l3_sub U hL hHU hH hcj
  refine ⟨hLR.1.trans (Subgroup.card_dvd_of_le (inf_le_inf_right _ hUM)), fun K hKM hHK => ?_⟩
  by_cases hlt : H < K ⊓ U
  · exact (hLR.2 _ inf_le_right hlt).trans_le (inf_le_inf_right _ inf_le_left)
  · have heq : K ⊓ U = H := (eq_of_le_of_not_lt (le_inf hHK.le hHU) hlt).symm
    have hKN : K ≤ Subgroup.normalizer (H : Set G) := by
      intro x hx
      rw [Subgroup.mem_normalizer_iff]
      intro h
      rw [← heq]
      simp only [Subgroup.mem_inf]
      constructor
      · rintro ⟨hK, hU⟩
        exact ⟨K.mul_mem (K.mul_mem hx hK) (K.inv_mem hx), rb_conj_mem hUn hUM (hKM hx) hU⟩
      · rintro ⟨hK, hU⟩
        have e1 : h = x⁻¹ * (x * h * x⁻¹) * x⁻¹⁻¹ := by group
        rw [e1]
        exact ⟨K.mul_mem (K.mul_mem (K.inv_mem hx) hK) (K.inv_mem (K.inv_mem hx)),
          rb_conj_mem hUn hUM ((S.M4 j).inv_mem (hKM hx)) hU⟩
    rwa [inf_eq_left.mpr hKN]

/-- **L3, local form at a coatom**, given the recursion hypothesis. -/
theorem lr_of_coatom (S : U3EvenStd G k) (hrec : L3Rec k) {M H : Subgroup G} (hM : IsCoatom M)
    (hHM : H ≤ M) (hH : H ≠ ⊥) (hc : Nat.Coprime (Nat.card H) (l3n k)) : LR M H := by
  have := std_finite S
  rcases rb_coatom_cases S hM hHM hH hc with ⟨g, rfl⟩ | ⟨j, hj, h2, σ, hσ⟩
  · obtain ⟨H0, rfl⟩ := mapE_surj (e := MulAut.conj g) H
    have hle : H0 ≤ S.M5 := mapE_le_mapE.mp hHM
    have hH0 : H0 ≠ ⊥ := by rintro rfl; exact hH mapE_bot
    rw [card_mapE] at hc
    exact lr_mapE (MulAut.conj g) (lr_M5 S hle hH0 (rb_not_three_dvd hc))
  · have hle : mapE σ H ≤ S.M4 j := by
      have : mapE σ H ≤ mapE σ M := mapE_le_mapE.mpr hHM
      rwa [show mapE σ M = S.M4 j from hσ] at this
    have hH' : mapE σ H ≠ ⊥ := by rwa [Ne, ← mapE_bot (e := σ), mapE_eq_mapE]
    have h := lr_mapE σ.symm (lr_M4 S hrec hj h2 hle hH' (by rwa [card_mapE]))
    rwa [rb_mapE_symm_of hσ, rb_mapE_symm] at h

/-- **L3** for `G`, given the recursion hypothesis. -/
theorem l3_of_std (S : U3EvenStd G k) (hrec : L3Rec k) : L3 G (l3n k) := by
  have := std_finite S
  intro H hH hc
  have h3 := rb_not_three_dvd hc
  have hHtop : H ≠ ⊤ := by
    rintro rfl
    rw [Subgroup.card_top] at hc
    exact rb_not_two_dvd hc (rb_two_dvd_card S)
  obtain ⟨M, hM, hHM⟩ := (eq_top_or_exists_le_coatom H).resolve_left hHtop
  have hZ : 3 ∣ Nat.card (Subgroup.normalizer (H : Set G)) :=
    (lr_of_coatom S hrec hM hHM hH hc).1.trans (Subgroup.card_dvd_of_le inf_le_right)
  refine ⟨hZ, fun K hHK => ?_⟩
  by_cases hK : K = ⊤
  · subst hK
    rw [top_inf_eq]
    refine lt_of_le_of_ne Subgroup.le_normalizer ?_
    intro he
    rw [← he] at hZ
    exact h3 hZ
  · obtain ⟨M', hM', hKM'⟩ := (eq_top_or_exists_le_coatom K).resolve_left hK
    exact (lr_of_coatom S hrec hM' (hHK.le.trans hKM') hH hc).2 K hKM' hHK

/-- **L3 for every `U3EvenStd`**, by strong induction on `k` (the subfield groups `U₃(2^j)`,
`j < k`, carry `U3EvenStd` by `U3EvenConcrete.u3EvenStdExt`). -/
theorem l3_all (k : ℕ) :
    ∀ {G : Type} [Group G], U3EvenStd G k → L3 G (l3n k) := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
  intro G _ S
  refine l3_of_std S fun j hj hv _ hjk => ?_
  obtain ⟨S'⟩ := U3EvenConcrete.u3EvenStdExt ⟨2, j, Nat.prime_two, hj⟩ hv rfl
  exact ih j hjk S'

/-- The recursion hypothesis holds at every `k`. -/
theorem l3Rec_of (k : ℕ) : L3Rec k := fun j hj hv _ _ => by
  obtain ⟨S'⟩ := U3EvenConcrete.u3EvenStdExt ⟨2, j, Nat.prime_two, hj⟩ hv rfl
  exact l3_all j S'

/-- **L3, local form at a coatom** (`3 ∣ |M ∩ N(H)|`; `N_K(H) > H` for `H < K ≤ M`). -/
theorem lr_coatom (S : U3EvenStd G k) {M H : Subgroup G} (hM : IsCoatom M)
    (hHM : H ≤ M) (hH : H ≠ ⊥) (hc : Nat.Coprime (Nat.card H) (l3n k)) : LR M H :=
  lr_of_coatom S (l3Rec_of k) hM hHM hH hc

end CDCompact.U3EvenRep
