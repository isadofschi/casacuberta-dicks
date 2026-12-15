/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaMaxEdges

/-!
# `U₃(2^k)`, `k` even: centralizers of elements of order `3` in `M3`, group theory

* small facts: `gm_card_perm3`, `gm_nrm_ne_top`, `gm_zpowers_ne_bot`, the index of `M2`
  (`gm_index_M2`, `gm_not_three_dvd_index_M2`), odd order subgroups of `M2` (`gm_card_le_M2`,
  `gm_card_odd_M2L`);
* (`gm_core_six`) `C_G(y)` lies in no conjugate of `M3` containing `y` (`y` of order `3`);
* (Frattini, `gm_frattini`) for `y ∈ M3` of order `3` (`k` even), some `n ∈ M3` of even order
  normalizes `⟨y⟩`.

The consequence `M3 ∼ M2` in `Δ(MAX_{[6]})/G` (`gm_link_six`) is in
`OS/S6/U3EvenRep/GammaMaxSix.lean`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mono mem_conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep PSL2
open scoped MatrixGroups

set_option linter.unusedSectionVars false

namespace CDCompact.U3EvenRep

variable {G : Type} [Group G] {k : ℕ}

/-! ### Small facts -/

lemma gm_card_perm3 : Nat.card (Equiv.Perm (Fin 3)) = 6 := by
  rw [Nat.card_perm, Nat.card_eq_fintype_card, Fintype.card_fin]; rfl

/-- In a simple group, `N(P) ≠ G` for `⊥ ≠ P ≠ ⊤`. -/
lemma gm_nrm_ne_top (S : U3EvenStd G k) {P : Subgroup G} (hP : P ≠ ⊥) (hPt : P ≠ ⊤) :
    Subgroup.normalizer (P : Set G) ≠ ⊤ := by
  intro htop
  have hn : P.Normal := Subgroup.normalizer_eq_top_iff.mp htop
  have := S.simple
  have := hn
  rcases S.simple.eq_bot_or_eq_top_of_normal P with h | h
  · exact hP h
  · exact hPt h

lemma gm_zpowers_ne_bot {y : G} (hy : orderOf y ≠ 1) : Subgroup.zpowers y ≠ ⊥ := by
  intro h
  apply hy
  rw [orderOf_eq_one_iff, ← Subgroup.mem_bot, ← h]
  exact Subgroup.mem_zpowers y

/-- `[G : M2] (q + 1) = q² (q³ + 1)`. -/
lemma gm_index_M2 (S : U3EvenStd G k) :
    S.M2.index * (2 ^ k + 1) = (2 ^ k) ^ 2 * ((2 ^ k) ^ 3 + 1) := by
  have := std_finite S
  have h2 := S.M2.card_mul_index
  have hG := S.card_G
  have hM := S.card_M2
  have h1 := rb_sq_sub_pos S
  set q := 2 ^ k with hq
  have hpos : 0 < q * (q ^ 2 - 1) := Nat.mul_pos (by positivity) (by omega)
  apply Nat.eq_of_mul_eq_mul_left hpos
  calc q * (q ^ 2 - 1) * (S.M2.index * (q + 1))
      = Nat.card S.M2 * u3d q * S.M2.index := by rw [hM]; ring
    _ = Nat.card G * u3d q := by rw [← h2]; ring
    _ = _ := by rw [hG]; ring

/-- `k` even: `3 ∤ [G : M2]`. -/
lemma gm_not_three_dvd_index_M2 (S : U3EvenStd G k) (hk : Even k) : ¬ 3 ∣ S.M2.index := by
  intro h
  have h0 : (S.M2.index : ZMod 3) = 0 := (ZMod.natCast_eq_zero_iff _ 3).mpr h
  have hq : (2 : ZMod 3) ^ k = 1 := by
    have := u3_two_pow_mod_three_even hk; push_cast at this; exact this
  have e := congrArg (Nat.cast : ℕ → ZMod 3) (gm_index_M2 S)
  push_cast at e
  rw [h0, hq] at e
  revert e; decide

/-- `|H| ≤ |M2C| · |π_L(H)|` for `H ≤ M2`. -/
lemma gm_card_le_M2 (S : U3EvenStd G k) {H : Subgroup G} (hH : H ≤ S.M2) :
    Nat.card H ≤ Nat.card S.M2C * Nat.card ((H.subgroupOf S.M2).map (m2L S)) := by
  have := std_finite S
  rw [← Nat.card_prod]
  refine Nat.card_le_card_of_injective
    (fun h => (m2C S ⟨h, hH h.2⟩, ⟨m2L S ⟨h, hH h.2⟩, ⟨⟨h, hH h.2⟩, h.2, rfl⟩⟩)) ?_
  intro a b hab
  simp only [Prod.mk.injEq] at hab
  apply Subtype.ext
  calc (a : G) = ((m2C S ⟨a, hH a.2⟩ : S.M2C) : G) * (m2L S ⟨a, hH a.2⟩ : S.M2L) :=
        (m2C_mul_m2L S ⟨a, hH a.2⟩).symm
    _ = ((m2C S ⟨b, hH b.2⟩ : S.M2C) : G) * (m2L S ⟨b, hH b.2⟩ : S.M2L) := by
        have h2 : m2L S ⟨a, hH a.2⟩ = m2L S ⟨b, hH b.2⟩ := congrArg Subtype.val hab.2
        rw [hab.1, h2]
    _ = b := m2C_mul_m2L S ⟨b, hH b.2⟩

/-- An odd order subgroup of `M2L ≅ L₂(q)` has order at most `q + 1`. -/
lemma gm_card_odd_M2L (S : U3EvenStd G k) {H : Subgroup S.M2L} (hH : Odd (Nat.card H)) :
    Nat.card H ≤ 2 ^ k + 1 := by
  have := std_finite S
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨e⟩ := S.M2L_iso
  classical
  let _ : Fintype (GaloisField 2 k) := Fintype.ofFinite _
  have hF : Fintype.card (GaloisField 2 k) = 2 ^ k := GaloisField.fintype_card 2 k (std_k_ne_zero S)
  have hq : 4 ≤ Fintype.card (GaloisField 2 k) := hF ▸ std_four_le S
  have h2 : ringChar (GaloisField 2 k) = 2 :=
    ringChar_eq_of_card (p := 2) (hp := ⟨Nat.prime_two⟩) hF (std_k_ne_zero S)
  have hc : Nat.card (H.map e.toMonoidHom) = Nat.card H :=
    Subgroup.card_map_of_injective e.injective
  have hH' : Odd (Nat.card (H.map e.toMonoidHom)) := hc ▸ hH
  rw [← hc]
  rcases u3_odd_le_torus hF hq hH' with ⟨g, hg⟩ | ⟨g, hg⟩
  · have := Subgroup.card_le_of_le hg
    rw [Subgroup.card_conjugateBy, PSL2.Inter.card_splitTorus₂ h2, hF] at this
    omega
  · have := Subgroup.card_le_of_le hg
    rw [Subgroup.card_conjugateBy, PSL2.Inter.card_nonsplitTorus₂ h2, hF] at this
    exact this

/-! ### The core: `C_G(y)` lies in no conjugate of `M3` -/

/-- **Core** (`k` even): for `y ∈ M2` of order `3`, there is no conjugate `M3^h ∋ y` containing
`C_G(y)`. -/
theorem gm_core_six (S : U3EvenStd G k) (hk : Even k) {y : G} (hyM2 : y ∈ S.M2)
    (hy3 : orderOf y = 3) {h : G} (hyM3 : y ∈ conjugateBy h S.M3)
    (hC : ∀ c : G, c * y = y * c → c ∈ conjugateBy h S.M3) : False := by
  have := std_finite S
  have hd := u3_d_even hk
  have hCcard : Nat.card S.M2C = 2 ^ k + 1 := by
    have := S.card_M2C; rwa [hd, mul_one] at this
  have hTcard : Nat.card (T3 S) = (2 ^ k + 1) ^ 2 := by
    have := card_T3 S; rwa [hd, mul_one] at this
  have hM3card : Nat.card S.M3 = 6 * (2 ^ k + 1) ^ 2 := by
    have := S.card_M3; rwa [hd, mul_one] at this
  have hn3 := u3_not_three_dvd_succ hk
  have hodd : Odd (2 ^ k + 1) := by
    have : Even (2 ^ k) := Nat.even_pow.mpr ⟨even_two, std_k_ne_zero S⟩
    exact this.add_one
  have hcop6 : Nat.Coprime 6 (2 ^ k + 1) := by
    rw [show (6 : ℕ) = 2 * 3 from rfl, Nat.coprime_mul_iff_left]
    exact ⟨Nat.coprime_two_left.mpr hodd,
      (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hn3⟩
  obtain ⟨π, hπs, hπk⟩ := T3_quot S
  -- (a) `M2C` centralizes `y`
  have hCy : ∀ c ∈ S.M2C, c * y = y * c := fun c hc =>
    (Subgroup.mem_centralizer_iff.mp (M2_le_centralizer_M2C S hyM2)) c hc
  -- (b) `M2C ≤ T₃^h`
  have hCT : S.M2C ≤ conjugateBy h (T3 S) := by
    intro c hc
    have hc3 : h⁻¹ * c * h ∈ S.M3 := mem_conjugateBy.mp (hC c (hCy c hc))
    rw [mem_conjugateBy]
    have h1 : orderOf (π ⟨_, hc3⟩) ∣ 6 := gm_card_perm3 ▸ orderOf_dvd_natCard _
    have h2 : orderOf (π ⟨_, hc3⟩) ∣ 2 ^ k + 1 := by
      refine (orderOf_map_dvd π _).trans ?_
      rw [Subgroup.orderOf_mk, ← hCcard]
      have e := orderOf_conj h⁻¹ c
      rw [inv_inv] at e
      rw [e]
      exact Subgroup.orderOf_dvd_natCard _ hc
    have h3 : π ⟨_, hc3⟩ = 1 := by
      have := Nat.dvd_gcd h1 h2
      rw [hcop6] at this
      exact orderOf_eq_one_iff.mp (Nat.dvd_one.mp this)
    have hker : (⟨_, hc3⟩ : S.M3) ∈ π.ker := h3
    rw [hπk] at hker
    exact hker
  -- (c) `T₃^h ≤ C_G(M2C) = M2`
  have hCne : S.M2C ≠ ⊥ := by
    intro h0
    have := hCcard
    rw [h0, Subgroup.card_bot] at this
    have := std_four_le S
    omega
  have hTM2 : conjugateBy h (T3 S) ≤ S.M2 := by
    intro t ht
    rw [← centralizer_eq_M2 S le_rfl hCne, Subgroup.mem_centralizer_iff]
    intro c hc
    have hc' := mem_conjugateBy.mp (hCT hc)
    have ht' := mem_conjugateBy.mp ht
    have e := T3_comm S _ hc' _ ht'
    calc c * t = h * ((h⁻¹ * c * h) * (h⁻¹ * t * h)) * h⁻¹ := by group
      _ = h * ((h⁻¹ * t * h) * (h⁻¹ * c * h)) * h⁻¹ := by rw [e]
      _ = t * c := by group
  -- (d) `P = T₃^h ⊔ ⟨y⟩`
  set P := conjugateBy h (T3 S) ⊔ Subgroup.zpowers y with hP
  have hPM2 : P ≤ S.M2 := sup_le hTM2 (Subgroup.zpowers_le.mpr hyM2)
  -- `P` has odd order: it lies in the preimage of `⟨π(y)⟩`
  set y0 : S.M3 := ⟨h⁻¹ * y * h, mem_conjugateBy.mp hyM3⟩ with hy0
  set Pre := (Subgroup.zpowers (π y0)).comap π with hPre
  have hy03 : orderOf y0 = 3 := by
    rw [hy0, Subgroup.orderOf_mk]
    have e := orderOf_conj h⁻¹ y
    rw [inv_inv] at e
    rw [e, hy3]
  have hs1 : π y0 ≠ 1 := by
    intro h1
    have hker : y0 ∈ π.ker := h1
    rw [hπk] at hker
    have := Subgroup.orderOf_dvd_natCard (T3 S) (show (y0 : G) ∈ T3 S from hker)
    rw [Subgroup.orderOf_coe, hy03, hTcard] at this
    exact hn3 (Nat.prime_three.dvd_of_dvd_pow this)
  have hs3 : π y0 ^ 3 = 1 := by
    have hy0p : y0 ^ 3 = 1 := hy03 ▸ pow_orderOf_eq_one y0
    rw [← map_pow, hy0p, map_one]
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hso : orderOf (π y0) = 3 := orderOf_eq_prime hs3 hs1
  have hPreIdx : Pre.index = 2 := by
    rw [hPre, Subgroup.index_comap_of_surjective (H := Subgroup.zpowers (π y0)) hπs]
    have h := (Subgroup.zpowers (π y0)).index_mul_card
    rw [Nat.card_zpowers, hso, gm_card_perm3] at h
    omega
  have hPreCard : Nat.card Pre = 3 * (2 ^ k + 1) ^ 2 := by
    have h := Pre.card_mul_index
    rw [hPreIdx, hM3card] at h
    omega
  have hPPre : P ≤ conjugateBy h (Pre.map S.M3.subtype) := by
    apply sup_le
    · apply conjugateBy_mono
      intro t ht
      refine ⟨⟨t, T3_le S ht⟩, ?_, rfl⟩
      have hk' : (⟨t, T3_le S ht⟩ : S.M3) ∈ π.ker := by rw [hπk]; exact ht
      show π ⟨t, T3_le S ht⟩ ∈ Subgroup.zpowers (π y0)
      rw [MonoidHom.mem_ker] at hk'
      rw [hk']
      exact one_mem _
    · rw [Subgroup.zpowers_le, mem_conjugateBy]
      exact ⟨y0, Subgroup.mem_zpowers _, rfl⟩
  have hPodd : Odd (Nat.card P) := by
    have hd := Subgroup.card_dvd_of_le hPPre
    rw [card_conjugateBy, Subgroup.card_map_of_injective S.M3.subtype_injective, hPreCard] at hd
    exact Odd.of_dvd_nat ((by decide : Odd 3).mul hodd.pow) hd
  have hPdvd : 3 * (2 ^ k + 1) ^ 2 ∣ Nat.card P := by
    have h1 : (2 ^ k + 1) ^ 2 ∣ Nat.card P := by
      have := Subgroup.card_dvd_of_le (le_sup_left : conjugateBy h (T3 S) ≤ P)
      rwa [card_conjugateBy, hTcard] at this
    have h2 : 3 ∣ Nat.card P :=
      hy3 ▸ Subgroup.orderOf_dvd_natCard P (Subgroup.mem_sup_right (Subgroup.mem_zpowers y))
    exact Nat.Coprime.mul_dvd_of_dvd_of_dvd
      (Nat.Coprime.pow_right 2 ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hn3)) h2 h1
  have hle := gm_card_le_M2 S hPM2
  have himg : Nat.card ((P.subgroupOf S.M2).map (m2L S)) ≤ 2 ^ k + 1 := by
    apply gm_card_odd_M2L S
    have h1 : Nat.card (P.subgroupOf S.M2) = Nat.card P :=
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hPM2).toEquiv
    exact Odd.of_dvd_nat hPodd (h1 ▸ Subgroup.card_map_dvd _ _)
  have hPpos : 0 < Nat.card P := Nat.card_pos
  have h3le := Nat.le_of_dvd hPpos hPdvd
  rw [hCcard] at hle
  have h4 : (2 ^ k + 1) * Nat.card ((P.subgroupOf S.M2).map (m2L S)) ≤ (2 ^ k + 1) * (2 ^ k + 1) :=
    Nat.mul_le_mul_left _ himg
  have h5 : 0 < 2 ^ k + 1 := by positivity
  nlinarith

/-! ### Frattini: an element of even order of `M3` normalizing `⟨y⟩` -/

/-- **Frattini** (`k` even): for `y ∈ M3` of order `3`, some `n ∈ M3 ∩ N(⟨y⟩)` has even order
(`gs_frattini_one`: `n` inverts `y`). -/
theorem gm_frattini (S : U3EvenStd G k) (hk : Even k) {y : G} (hyM3 : y ∈ S.M3)
    (hy3 : orderOf y = 3) : ∃ n ∈ S.M3, n ∈ Subgroup.normalizer (Subgroup.zpowers y : Set G) ∧ 2 ∣ orderOf n := by
  have := std_finite S
  obtain ⟨u, hu, h2, hux⟩ := gs_frattini_one S hk hyM3 hy3
  have hinv : u * y * u⁻¹ ∈ Subgroup.zpowers y := by
    rw [hux]; exact Subgroup.inv_mem _ (Subgroup.mem_zpowers y)
  exact ⟨u, hu, Subgroup.mem_normalizer_zpowers_of_conj_mem hinv, h2⟩

end CDCompact.U3EvenRep
