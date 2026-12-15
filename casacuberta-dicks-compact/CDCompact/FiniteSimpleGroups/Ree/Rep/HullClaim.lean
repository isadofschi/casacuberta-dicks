/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Rep.HullBase
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Assembly

/-!
# The hull Claim for `²G₂(q)`

For `S : ReeStd G m` (`q = 3^(2m+1)`):

* `subfield_of_coatom`: if `HullHyp m H`, `H < K`, `K ∩ N(H) = H` and `M ⊇ K` is maximal, then
  `M` is not conjugate to `M2`, and `σ(M) = M5 j` for some `σ ∈ Aut G` (a prime of `|H|` divides
  `q² − q + 1`, so not `|M1|, |M2|, |M3|`; if `M = M±^g` then `H ≤ C±^g`, `N(H) = M ⊇ K`).
* `nrm_ne_self`: under `HullHyp m H`, `N(H) ≠ H` (an element of prime order of `H` lies in a
  conjugate torus `C^g` (Sylow), so `H ≤ C(x) ≤ M^g`, `H ≤ C^g` and `N(H) = M^g ⊋ H`).
* `claim`: **Claim(m)** — `HullHyp m H`, `H < K < G`, `K ∩ N(H) = H` ⇒ `|K| = 56` and `K`
  normalizes some `E ≤ K` of order `8`. Strong induction on `m` through the subfield subgroups,
  base `²G₂(3) ≅ PΓL₂(8)` (`base_claim`).
-/

open Subgroup (card_conjugateBy conjugateBy)
open TauCeti
open scoped MatrixGroups

namespace CDCompact.ReeRep

open CDCompact.RankOne

variable {G : Type} [Group G] {m : ℕ}

lemma ree_torP (S : ReeStd G m) : Tor S.Mp S.MpC :=
  ⟨S.MpC_le, S.MpC_normal, by rw [S.card_Mp, S.card_MpC], S.Mp_normalizer⟩

lemma ree_torM (S : ReeStd G m) : Tor S.Mm S.MmC :=
  ⟨S.MmC_le, S.MmC_normal, by rw [S.card_Mm, S.card_MmC], S.Mm_normalizer⟩

lemma ree_index_MpC (S : ReeStd G m) : S.MpC.index = (3 ^ (2 * m + 1)) ^ 3 *
    (3 ^ (2 * m + 1) + 1) * (3 ^ (2 * m + 1) - 1) * (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) := by
  have h := S.MpC.card_mul_index
  rw [S.card_G, S.card_MpC, card_G_eq_plus] at h
  exact Nat.eq_of_mul_eq_mul_left (by positivity) h

lemma ree_index_MmC (S : ReeStd G m) : S.MmC.index = (3 ^ (2 * m + 1)) ^ 3 *
    (3 ^ (2 * m + 1) + 1) * (3 ^ (2 * m + 1) - 1) * (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) := by
  have h := S.MmC.card_mul_index
  rw [S.card_G, S.card_MmC, card_G_eq_minus] at h
  have h0 : 0 < 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1 := by omega
  exact Nat.eq_of_mul_eq_mul_left h0 h

/-! ### `N(H) ≠ H` -/

/-- Elements of a commutative subgroup normalize the cyclic subgroups it contains. -/
lemma le_nrm_zpowers {H : Subgroup G} (hc : ∀ x ∈ H, ∀ y ∈ H, x * y = y * x) {x : G}
    (hx : x ∈ H) : H ≤ Subgroup.normalizer (Subgroup.zpowers x) := by
  have hZ : Subgroup.zpowers x ≤ H := (Subgroup.zpowers_le).mpr hx
  intro h hh
  rw [Subgroup.mem_normalizer_iff]
  intro n
  constructor
  · intro hn
    rwa [hc h hh n (hZ hn), mul_inv_cancel_right]
  · intro hn
    have hy := hZ hn
    have e : n = h * n * h⁻¹ := by
      have := hc h hh _ hy
      rw [show h * (h * n * h⁻¹) = h * n * h⁻¹ * h ↔ _ from Iff.rfl] at this
      have h2 : h * n * h⁻¹ * h = h * n := by group
      rw [h2] at this
      exact (mul_left_cancel this).symm
    rwa [e]

lemma nrm_ne_aux [Finite G] {M C : Subgroup G} (T : Tor M C) {H : Subgroup G} (hH : HullHyp m H)
    {r : ℕ} (hr : r.Prime) {x : G} (hxH : x ∈ H) (hx : orderOf x = r)
    (hidx : ¬ r ∣ C.index) : Subgroup.normalizer H ≠ H := by
  obtain ⟨g, hg⟩ := exists_conj_of_prime hr hidx hx
  have hx1 : Subgroup.zpowers x ≠ ⊥ := by
    intro h
    rw [Subgroup.zpowers_eq_bot] at h
    rw [h, orderOf_one] at hx
    exact hr.one_lt.ne hx
  have hZ : Subgroup.normalizer (Subgroup.zpowers x) = conjugateBy g M :=
    T.nrm_conj ((Subgroup.zpowers_le).mpr hg) hx1
  have hHM : H ≤ conjugateBy g M := hZ ▸ le_nrm_zpowers hH.comm hxH
  have hHC := T.le_conjC hHM hH.coprime_six
  have hN := T.nrm_conj hHC hH.ne_bot
  intro h
  have h1 : Nat.card H ≤ Nat.card (conjugateBy g C) := Subgroup.card_le_of_le hHC
  rw [← h, hN, card_conjugateBy, card_conjugateBy, T.card_M] at h1
  have : 0 < Nat.card C := Nat.card_pos
  omega

theorem nrm_ne_self (S : ReeStd G m) {H : Subgroup G} (hH : HullHyp m H) : Subgroup.normalizer H ≠ H := by
  have := S.finite
  obtain ⟨r, hr, hrd⟩ := hH.exists_prime
  have := Fact.mk hr
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := H) r hrd
  have hx' : orderOf (x : G) = r := by rw [Subgroup.orderOf_coe, hx]
  have hq := hH.dvd r hr hrd
  rcases dvd_tor hr hq with h | h
  · exact nrm_ne_aux (ree_torP S) hH hr x.2 hx' (by rw [ree_index_MpC S]; exact not_dvd_index_plus hr hq h)
  · exact nrm_ne_aux (ree_torM S) hH hr x.2 hx' (by rw [ree_index_MmC S]; exact not_dvd_index_minus hr hq h)

/-! ### Maximal overgroups of `K` are subfield subgroups -/

theorem subfield_of_coatom (S : ReeStd G m) {H K M : Subgroup G} (hH : HullHyp m H)
    (hHK : H < K) (hKH : K ⊓ Subgroup.normalizer H = H) (hM : IsCoatom M) (hKM : K ≤ M) :
    (∀ g : G, M ≠ conjugateBy g S.M2) ∧ IsReeSubfieldType m M := by
  have := S.finite
  obtain ⟨r, hr, hrd⟩ := hH.exists_prime
  have Z := qPrime_of hr (hH.dvd r hr hrd)
  have hHM : H ≤ M := hHK.le.trans hKM
  have bad : ∀ (N : Subgroup G) (g : G), M = conjugateBy g N → ¬ r ∣ Nat.card N → False := by
    intro N g hN hnd
    apply hnd
    rw [← card_conjugateBy g N, ← hN]
    exact hrd.trans (Subgroup.card_dvd_of_le hHM)
  have tor : ∀ {Mx Cx : Subgroup G}, Tor Mx Cx → ∀ g : G, M = conjugateBy g Mx → False := by
    intro Mx Cx T g hMg
    have hHC := T.le_conjC (hMg ▸ hHM) hH.coprime_six
    have hN := T.nrm_conj hHC hH.ne_bot
    rw [← hMg] at hN
    apply hHK.ne
    rw [← hKH, hN, inf_of_le_left hKM]
  refine ⟨fun g hg => bad _ g hg (by rw [S.card_M2]; exact Z.not_dvd_M2), ?_⟩
  rcases S.max_cover M hM with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | h
  · exact (bad _ g hg (by rw [S.card_M1]; exact Z.not_dvd_M1)).elim
  · exact (bad _ g hg (by rw [S.card_M2]; exact Z.not_dvd_M2)).elim
  · exact (bad _ g hg (by rw [S.card_M3]; exact Z.not_dvd_M3)).elim
  · exact (tor (ree_torP S) g hg).elim
  · exact (tor (ree_torM S) g hg).elim
  · exact h

/-! ### The Claim -/

/-- **Claim(m)** (with the intrinsic hypothesis `HullHyp`). -/
def ClaimFor (G : Type) [Group G] (m : ℕ) : Prop :=
  ∀ H K : Subgroup G, HullHyp m H → H < K → K ≠ ⊤ → K ⊓ Subgroup.normalizer H = H →
    Nat.card K = 56 ∧ ∃ E : Subgroup G, E ≤ K ∧ Nat.card E = 8 ∧ K ≤ Subgroup.normalizer E

/-- Push the conclusion of the Claim forward along an embedding. -/
lemma claim_push {X : Type} [Group X] (ι : X →* G) (hι : Function.Injective ι)
    {K : Subgroup G} (hK : K ≤ ι.range)
    (h : Nat.card (K.comap ι) = 56 ∧ ∃ E : Subgroup X, E ≤ K.comap ι ∧ Nat.card E = 8 ∧
      K.comap ι ≤ Subgroup.normalizer E) :
    Nat.card K = 56 ∧ ∃ E : Subgroup G, E ≤ K ∧ Nat.card E = 8 ∧ K ≤ Subgroup.normalizer E := by
  obtain ⟨h56, E, hEK, hE8, hKE⟩ := h
  refine ⟨by rw [← Subgroup.card_comap_of_le_range ι hι hK, h56], E.map ι,
    Subgroup.map_le_iff_le_comap.mpr hEK, by rw [Subgroup.card_map_of_injective hι, hE8], ?_⟩
  have := Subgroup.map_le_normalizer_map ι hKE
  rwa [Subgroup.map_comap_eq_self hK] at this

/-- `|H| = 7` for a subgroup of `PΓL₂(8)` satisfying `HullHyp`. -/
lemma card_eq_seven {X : Type} [Group X] {H : Subgroup X} (hH : HullHyp m H)
    (hX : Nat.card X = 1512) [Finite X] : Nat.card H = 7 := by
  have hd : Nat.card H ∣ 216 * 7 := by
    rw [show (216 * 7 : ℕ) = 1512 by norm_num, ← hX]; exact Subgroup.card_subgroup_dvd_card H
  have hc : Nat.Coprime (Nat.card H) 216 := by
    rw [show (216 : ℕ) = 6 ^ 3 by norm_num]; exact hH.coprime_six.pow_right 3
  have h7 := hc.dvd_of_dvd_mul_left hd
  rcases (Nat.dvd_prime (by norm_num : Nat.Prime 7)).mp h7 with h | h
  · exact (hH.ne_bot (Subgroup.eq_bot_of_card_eq H h)).elim
  · exact h

/-- **Claim(m)** for every group carrying `ReeStd G m`, by strong induction on `m`. -/
theorem claim : ∀ (m : ℕ) {G : Type} [Group G], ReeStd G m → ClaimFor G m := by
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
  intro G _ S H K hH hHK hKt hKH
  have := S.finite
  obtain ⟨M, hM, hKM⟩ := (IsCoatomic.eq_top_or_exists_le_coatom K).resolve_left hKt
  obtain ⟨-, j, hj, -, ⟨hv, ⟨e⟩⟩ | ⟨rfl, L, hLle, hLn, hcard, -, ⟨eL⟩⟩⟩ :=
    subfield_of_coatom S hH hHK hKH hM hKM
  · -- subfield type `²G₂(3^(2j+1))`, `j ≥ 1`
    have hHM := hHK.le.trans hKM
    obtain ⟨S'⟩ := ReeKleidman.reeStdExt j hv
    have := S'.finite
    obtain ⟨ι, hι, hrange⟩ := Subgroup.exists_injective_range_eq_of_mulEquiv e
    have hKr : K ≤ ι.range := hrange ▸ hKM
    have hHr : H ≤ ι.range := hrange ▸ hHM
    have hH' : HullHyp j (H.comap ι) := hH.comap ι hι hHr j fun r hr hq hrG =>
      dvd_qq_of_sub hj hr hq (S'.card_G ▸ hrG)
    have hinf := comap_inf_nrm ι hHr hKH
    have hKt' : K.comap ι ≠ ⊤ := by
      intro h
      rw [h, top_inf_eq] at hinf
      exact nrm_ne_self S' hH' hinf
    exact claim_push ι hι hKr
      (ih j (lt_of_reeSubIndex hj) S' _ _ hH' (Subgroup.comap_lt_comap_of_le_range ι hHK hKr) hKt' hinf)
  · -- base `²G₂(3) ≅ PΓL₂(8)`
    have hHM := hHK.le.trans hKM
    obtain ⟨ι, hι, hrange⟩ := Subgroup.exists_injective_range_eq_of_mulEquiv (MulEquiv.refl M)
    have hKr : K ≤ ι.range := by rw [hrange]; exact hKM
    have hHr : H ≤ ι.range := by rw [hrange]; exact hHM
    let L' : Subgroup M := L.subgroupOf M
    have hX : Nat.card M = 3 * Nat.card L' := by
      rw [Subgroup.card_subgroupOf_of_le hLle]; exact hcard
    let e' : L' ≃* PSL(2, GaloisField 2 3) := (Subgroup.subgroupOfEquivOfLe hLle).trans eL
    have hH' : HullHyp m (H.comap ι) := hH.comap ι hι hHr m (fun _ _ h _ => h)
    have h7 := card_eq_seven hH' (card_X L' hX e')
    exact claim_push ι hι hKr (base_claim L' hX e' h7 hH'.comm (Subgroup.comap_lt_comap_of_le_range ι hHK hKr)
      (comap_inf_nrm ι hHr hKH))

end CDCompact.ReeRep
