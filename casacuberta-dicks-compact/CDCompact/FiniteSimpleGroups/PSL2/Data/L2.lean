/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.SubfieldOrders
import CDCompact.FiniteSimpleGroups.PSL2.KleinFour
import CDCompact.FiniteSimpleGroups.PSL2.KleinFourS4
import CDCompact.FiniteSimpleGroups.Data.RankOneData

/-!
# `L2Data` for `PSL₂(p^k)` (the PSL half of `RankOne.l2DataExt`)

**`CDCompact.l2DataPSLExt`**. For `F = GaloisField p k`,
`q = p^k ≥ 4`, the data are the subgroups of the `PSL2` core library (`S` = translations, `T` split
torus, `B` Borel, `N = N(T)`, `Tp` nonsplit torus, `Np = N(Tp)`) and the subfield subgroups
`G0 j = PSL2.G0 j = G ∩ PGL₂(p^j)`. New here:

* `PSL2.borel_even_normalizer` (`q` odd, `|B|` even): a translation is inverted by `diag(i, i⁻¹)`,
  `i² = -1`; any other element of `B` lies in a `B`-conjugate of `T`, which is abelian of even order;
* `PSL2.isSolvable_borel`, `PSL2.isSolvable_monomial`;
* `PSL2.G0_one_overgroups` (`p = 3`, `k` even, `G0 1 ≅ PGL₂(3)` of order `24`): by Dickson, a
  solvable proper overgroup would lie in a conjugate of `B`, `N` or `Np`, which is excluded by the
  translation `[1,1;0,1]` and the Weyl element of `G0 1` (`B`) and by `3 ∤ q ∓ 1` (`N`, `Np`);
* the subfield clauses from `PSL2/SubfieldOrders.lean`, with `subDelta` matched by `subDelta_eq`.
-/

open Matrix MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PSL2

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-! ### Solvability of `B` and `N` -/

theorem isSolvable_borel : Group.IsSolvable (borel F) := by
  have hSB : unipotent F ≤ borel F := unipotent_le_borel
  have hTB : splitTorus F ≤ borel F := splitTorus_le_borel
  have : ((unipotent F).subgroupOf (borel F)).Normal := by
    rw [Subgroup.normal_subgroupOf_iff_le_normalizer hSB, normalizer_unipotent]
  refine Group.isSolvable_of_normal_comm_of_isCyclic (E := (unipotent F).subgroupOf (borel F))
    (C := (splitTorus F).subgroupOf (borel F)) ?_ ?_ ?_
  · rintro ⟨⟨a, ha⟩, ha'⟩ ⟨⟨b, hb⟩, hb'⟩
    rw [Subgroup.mem_subgroupOf] at ha' hb'
    obtain ⟨x, rfl⟩ := mem_unipotent_iff.mp ha'
    obtain ⟨y, rfl⟩ := mem_unipotent_iff.mp hb'
    apply Subtype.ext; apply Subtype.ext
    simp only [Subgroup.coe_mul]
    rw [← AddChar.map_add_eq_mul, ← AddChar.map_add_eq_mul, add_comm]
  · have : IsCyclic (splitTorus F) := isCyclic_splitTorus
    exact isCyclic_of_surjective (Subgroup.subgroupOfEquivOfLe hTB).symm.toMonoidHom
      (Subgroup.subgroupOfEquivOfLe hTB).symm.surjective
  · rw [← Subgroup.subgroupOf_sup hSB hTB, unipotent_sup_splitTorus, Subgroup.subgroupOf_self]

theorem isSolvable_monomial (hq : 4 ≤ Fintype.card F) : Group.IsSolvable (monomial F) := by
  have hTN : splitTorus F ≤ monomial F := splitTorus_le_monomial
  have hw : weyl F ∈ monomial F := weyl_mem_monomial hq
  have : ((splitTorus F).subgroupOf (monomial F)).Normal := Subgroup.normal_in_normalizer
  refine Group.isSolvable_of_normal_comm_of_isCyclic (E := (splitTorus F).subgroupOf (monomial F))
    (C := Subgroup.zpowers ⟨weyl F, hw⟩) ?_ ?_ ?_
  · rintro ⟨⟨a, ha⟩, ha'⟩ ⟨⟨b, hb⟩, hb'⟩
    rw [Subgroup.mem_subgroupOf] at ha' hb'
    rw [splitTorus_eq_range] at ha' hb'
    obtain ⟨x, rfl⟩ := ha'
    obtain ⟨y, rfl⟩ := hb'
    apply Subtype.ext; apply Subtype.ext
    simp only [Subgroup.coe_mul]
    rw [← map_mul, ← map_mul, mul_comm]
  · exact Subgroup.isCyclic_zpowers _
  · rw [eq_top_iff]
    rintro n -
    rcases (mem_monomial_iff' hq).mp n.2 with h | h
    · exact Subgroup.mem_sup_left ((Subgroup.mem_subgroupOf).mpr h)
    · have hn : n = (n * ⟨weyl F, hw⟩) * ⟨weyl F, hw⟩⁻¹ := by group
      rw [hn]
      exact Subgroup.mul_mem _ (Subgroup.mem_sup_left ((Subgroup.mem_subgroupOf).mpr h))
        (Subgroup.mem_sup_right (Subgroup.inv_mem _ (Subgroup.mem_zpowers _)))

/-! ### `borel_even_normalizer` -/

theorem mem_normalizer_zpowers_of_conj_inv {t x : PSL(2, F)} (ht : t * t = 1)
    (hx : t * x * t⁻¹ = x⁻¹) : t ∈ Subgroup.normalizer (Subgroup.zpowers x : Set PSL(2, F)) := by
  have hti : t⁻¹ = t := inv_eq_of_mul_eq_one_right ht
  have fwd : ∀ h ∈ Subgroup.zpowers x, t * h * t⁻¹ ∈ Subgroup.zpowers x := by
    rintro h ⟨n, rfl⟩
    show t * x ^ n * t⁻¹ ∈ _
    rw [← conj_zpow, hx, _root_.inv_zpow']
    exact Subgroup.zpow_mem_zpowers _ _
  rw [Subgroup.mem_normalizer_iff]
  intro h
  refine ⟨fwd h, fun h' => ?_⟩
  have := fwd _ h'
  rwa [hti, ← mul_assoc, ← mul_assoc, ht, one_mul, mul_assoc, ht, mul_one] at this

/-- **`L2Data.borel_even_normalizer`** ([OS02, proof of Lemma 6.1]). -/
theorem borel_even_normalizer (h2 : ringChar F ≠ 2) (hB : Even (Nat.card (borel F)))
    {x : PSL(2, F)} (hx : x ∈ borel F) :
    Even (Nat.card ↥(borel F ⊓ Subgroup.normalizer (Subgroup.zpowers x : Set PSL(2, F)))) := by
  have hqodd : Fintype.card F % 2 = 1 := FiniteField.odd_card_of_char_ne_two h2
  have hTeven : Even (Nat.card (splitTorus F)) := by
    rw [card_borel_eq, Nat.even_mul] at hB
    rcases hB with h | h
    · exact absurd (Nat.even_iff.mp h) (by omega)
    · exact h
  rcases mem_unipotent_or_exists_fixed hx with hS | ⟨c, hc⟩
  · -- a translation: inverted by `diag(i, i⁻¹)`, `i² = -1`
    obtain ⟨y, rfl⟩ := mem_unipotent_iff.mp hS
    have hq4 : Fintype.card F % 4 ≠ 3 := by
      have hd := card_splitTorus (F := F)
      have hg : Nat.gcd 2 (Fintype.card F - 1) = 2 :=
        Nat.gcd_eq_left (Nat.dvd_of_mod_eq_zero (by omega))
      rw [hg] at hd
      obtain ⟨r, hr⟩ := hTeven
      omega
    obtain ⟨i, hi⟩ := FiniteField.isSquare_neg_one_iff.mpr hq4
    have hi0 : i ≠ 0 := by
      rintro rfl
      rw [mul_zero] at hi
      exact one_ne_zero (neg_eq_zero.mp hi)
    set a : Fˣ := Units.mk0 i hi0
    have ha2 : (a : F) ^ 2 = -1 := by rw [Units.val_mk0, sq, ← hi]
    set t := diagHom F a
    have ht1 : t ≠ 1 := by
      intro h
      have : a ∈ (diagHom F).ker := h
      rw [ker_diagHom, MonoidHom.mem_ker, powMonoidHom_apply, Units.ext_iff,
        Units.val_pow_eq_pow_val, ha2, Units.val_one] at this
      exact Ring.neg_one_ne_one_of_char_ne_two h2 this
    have htt : t * t = 1 := by
      have : a * a ∈ (diagHom F).ker := by
        rw [ker_diagHom, MonoidHom.mem_ker, powMonoidHom_apply, Units.ext_iff,
          Units.val_pow_eq_pow_val, Units.val_mul, ← sq, ha2, Units.val_one]
        ring
      rw [MonoidHom.mem_ker, map_mul] at this
      exact this
    have hconj : t * upperRightHom y * t⁻¹ = (upperRightHom y)⁻¹ := by
      rw [diagHom_conj_upperRightHom, ha2, neg_one_mul, AddChar.map_neg_eq_inv]
    have htB : t ∈ borel F := splitTorus_le_borel (by rw [splitTorus_eq_range]; exact ⟨a, rfl⟩)
    have hmem : t ∈ borel F ⊓ Subgroup.normalizer (Subgroup.zpowers (upperRightHom y) : Set _) :=
      ⟨htB, mem_normalizer_zpowers_of_conj_inv htt hconj⟩
    have hord : orderOf (⟨t, hmem⟩ : ↥(borel F ⊓ Subgroup.normalizer
        (Subgroup.zpowers (upperRightHom y) : Set _))) = 2 := by
      rw [Subgroup.orderOf_mk]
      exact orderOf_eq_prime (by rw [sq, htt]) ht1
    have hd := orderOf_dvd_natCard (⟨t, hmem⟩ : ↥(borel F ⊓ Subgroup.normalizer
      (Subgroup.zpowers (upperRightHom y) : Set PSL(2, F))))
    rw [hord] at hd
    exact even_iff_two_dvd.mpr hd
  · -- fixes `∞` and `c`: inside the abelian conjugate `u T u⁻¹ ≤ B`
    have hL : ∀ l ∈ (splitTorus F).map (MulAut.conj (upperRightHom c)).toMonoidHom,
        l • (∞ : OnePoint F) = ∞ ∧ l • ((c : F) : OnePoint F) = c := by
      intro l hl
      rw [conj_splitTorus, upperRightHom_smul_infty, upperRightHom_smul_coe, zero_add] at hl
      exact ⟨hl.1, hl.2⟩
    have hxL : x ∈ (splitTorus F).map (MulAut.conj (upperRightHom c)).toMonoidHom := by
      rw [conj_splitTorus, upperRightHom_smul_infty, upperRightHom_smul_coe, zero_add]
      exact ⟨hx, hc⟩
    have hcomm : ∀ l ∈ (splitTorus F).map (MulAut.conj (upperRightHom c)).toMonoidHom,
        ∀ l' ∈ (splitTorus F).map (MulAut.conj (upperRightHom c)).toMonoidHom, l * l' = l' * l := by
      rintro _ ⟨s, hs, rfl⟩ _ ⟨s', hs', rfl⟩
      rw [splitTorus_eq_range] at hs hs'
      obtain ⟨a, rfl⟩ := hs
      obtain ⟨b, rfl⟩ := hs'
      rw [← map_mul, ← map_mul, ← map_mul, ← map_mul, mul_comm]
    have hle : (splitTorus F).map (MulAut.conj (upperRightHom c)).toMonoidHom ≤
        borel F ⊓ Subgroup.normalizer (Subgroup.zpowers x : Set PSL(2, F)) :=
      fun l hl => ⟨(hL l hl).1, Subgroup.mem_normalizer_zpowers_of_commute (hcomm l hl x hxL)⟩
    have hcard : Nat.card ((splitTorus F).map (MulAut.conj (upperRightHom c)).toMonoidHom) =
        Nat.card (splitTorus F) :=
      Subgroup.card_map_of_injective (MulEquiv.injective _)
    obtain ⟨r, hr⟩ := hTeven
    have hdvd := Subgroup.card_dvd_of_le hle
    rw [hcard, hr] at hdvd
    exact (even_iff_two_dvd.mpr (dvd_trans ⟨r, by ring⟩ hdvd))

/-! ### `G0_one_overgroups` -/

theorem upperRightHom_one_ne_one : upperRightHom (1 : F) ≠ 1 := fun h =>
  one_ne_zero (upperRightHom_injective (h.trans (AddChar.map_zero_eq_one _).symm))

/-- **`L2Data.G0_one_overgroups`**: in `PSL₂(3^k)`, a subfield subgroup `K₁` of order `24`
(`≅ PGL₂(3) ≅ Σ₄`) has only nonsolvable proper overgroups ([OS02, Lemma 6.1, Case 1]). -/
theorem one_overgroups {k : ℕ} (hF : Fintype.card F = 3 ^ k)
    (h4 : 4 ≤ 3 ^ k) (K : Subfield F) (hG0 : Nat.card (subfieldSubgroup K) = 24)
    (H : Subgroup PSL(2, F)) (hlt : subfieldSubgroup K < H) : ¬ Group.IsSolvable H := by
  classical
  intro hsol
  have hle := hlt.le
  have hdvd : 24 ∣ Nat.card H := hG0 ▸ Subgroup.card_dvd_of_le hle
  have hlt' : 24 < Nat.card H := hG0 ▸ Subgroup.card_lt_of_lt hlt
  have hk : k ≠ 0 := k_ne_zero_of_card hF
  have hq : 4 ≤ Fintype.card F := hF ▸ h4
  have hu : upperRightHom (1 : F) ∈ subfieldSubgroup K :=
    (upperRightHom_mem_subfieldSubgroup_iff K).mpr K.one_mem
  have hw := weyl_mem_subfieldSubgroup K
  have h3H : 3 ∣ Nat.card H := (by norm_num : 3 ∣ 24).trans hdvd
  have h3Q : 3 ∣ 3 ^ k := dvd_pow_self 3 hk
  have hQodd : (3 ^ k) % 2 = 1 := Nat.odd_iff.mp (Odd.pow (by decide))
  have hd2 : Nat.gcd 2 (Fintype.card F - 1) = 2 :=
    Nat.gcd_eq_left (Nat.dvd_of_mod_eq_zero (by rw [hF]; omega))
  rcases dickson_conj hF h4 H with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩ |
      ⟨j, hj1, -, ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩⟩
  · have hB := conj_borel_eq_of_mem_unipotent (upperRightHom_mem_unipotent 1)
      upperRightHom_one_ne_one (hg (hle hu))
    rw [hB] at hg
    have h := hg (hle hw)
    have h' : weyl F • (∞ : OnePoint F) = ∞ := h
    rw [weyl_smul_infty] at h'
    exact coe_ne_infty 0 h'
  · have h3 := h3H.trans (Subgroup.card_dvd_of_le hg)
    rw [Subgroup.card_map_of_injective (MulEquiv.injective _)] at h3
    have hN := card_monomial' hq
    rw [hd2, hF] at hN
    omega
  · have h3 := h3H.trans (Subgroup.card_dvd_of_le hg)
    rw [Subgroup.card_map_of_injective (MulEquiv.injective _)] at h3
    have hN := card_nonsplitNormalizer' (F := F)
    rw [hd2, hF] at hN
    omega
  · have h12 : Nat.card H = 12 := by
      rw [Nat.card_congr e.toEquiv, nat_card_alternatingGroup]; simp [Nat.factorial]
    omega
  · have h24 : Nat.card H = 24 := by
      rw [Nat.card_congr e.toEquiv, Nat.card_perm]; simp [Nat.factorial]
    omega
  · have h60 : Nat.card H = 60 := by
      rw [Nat.card_congr e.toEquiv, nat_card_alternatingGroup]; simp [Nat.factorial]
    omega
  · let := Fintype.ofFinite (GaloisField 3 j)
    by_cases hj : j = 1
    · subst hj
      have h := card_PSL_galois 3 1 one_ne_zero
      rw [← Nat.card_congr e.toEquiv] at h
      rw [show Nat.gcd 2 (3 ^ 1 - 1) = 2 by norm_num, show 3 ^ 1 * (3 ^ (2 * 1) - 1) = 24 by norm_num] at h
      omega
    · have h9 : 4 ≤ Fintype.card (GaloisField 3 j) := by
        rw [GaloisField.fintype_card 3 j (by omega)]
        calc 4 ≤ 3 ^ 2 := by norm_num
          _ ≤ 3 ^ j := Nat.pow_le_pow_right (by norm_num) (by omega)
      exact Group.not_isSolvable_of_mulEquiv e (not_isSolvable_PSL _ h9) hsol
  · let := Fintype.ofFinite (GaloisField 3 j)
    by_cases hj : j = 1
    · subst hj
      have h := card_PGL_of_card (GaloisField 3 1) (GaloisField.fintype_card 3 1 one_ne_zero)
      rw [← Nat.card_congr e.toEquiv] at h
      rw [show 3 ^ 1 * (3 ^ (2 * 1) - 1) = 24 by norm_num] at h
      omega
    · have h9 : 4 ≤ Fintype.card (GaloisField 3 j) := by
        rw [GaloisField.fintype_card 3 j (by omega)]
        calc 4 ≤ 3 ^ 2 := by norm_num
          _ ≤ 3 ^ j := Nat.pow_le_pow_right (by norm_num) (by omega)
      exact Group.not_isSolvable_of_mulEquiv e (not_isSolvable_PGL _ h9) hsol

end PSL2

namespace CDCompact

open PSL2 RankOne

/-- `subDelta` in propositional form. -/
theorem subDelta_eq (p k j : ℕ) :
    subDelta p k j false = if p ≠ 2 ∧ (k / j) % 2 = 0 then 1 else Nat.gcd 2 (p ^ j - 1) := by
  unfold subDelta subIsPGL
  split_ifs <;> simp_all

section Galois

variable (p k : ℕ) [Fact p.Prime] [Fintype (GaloisField p k)] [DecidableEq (GaloisField p k)]

local notation "𝔽" => GaloisField p k

theorem k_ne_zero_of_four_le {p k : ℕ} (h4 : 4 ≤ p ^ k) : k ≠ 0 := by
  rintro rfl
  simp at h4

variable {p k}

theorem card_F (h4 : 4 ≤ p ^ k) : Fintype.card 𝔽 = p ^ k :=
  GaloisField.fintype_card p k (k_ne_zero_of_four_le h4)

theorem card_K (h4 : 4 ≤ p ^ k) {j : ℕ} (hj : 1 ≤ j) (hjk : j ∣ k) :
    Nat.card (subfieldPow (F := 𝔽) j) = p ^ j :=
  card_subfieldPow_galoisField p k j (k_ne_zero_of_four_le h4) (by omega) hjk

theorem card_G0_T' (h4 : 4 ≤ p ^ k) {j : ℕ} (hj : 1 ≤ j) (hjk : j ∣ k) :
    Nat.card ↥(PSL2.G0 (F := 𝔽) j ⊓ splitTorus 𝔽) * subDelta p k j false = p ^ j - 1 := by
  rw [PSL2.G0, card_inf_splitTorus, subDelta_eq]
  exact card_sqImg_mul _ (card_F h4) (card_K h4 hj hjk) hjk

theorem card_G0_B' (h4 : 4 ≤ p ^ k) {j : ℕ} (hj : 1 ≤ j) (hjk : j ∣ k) :
    Nat.card ↥(PSL2.G0 (F := 𝔽) j ⊓ borel 𝔽) * subDelta p k j false = p ^ j * (p ^ j - 1) := by
  have h := card_G0_T' h4 hj hjk
  rw [PSL2.G0] at h ⊢
  rw [card_inf_borel, card_K h4 hj hjk, mul_assoc, h]

theorem card_G0_N' (h4 : 4 ≤ p ^ k) {j : ℕ} (hj : 1 ≤ j) (hjk : j ∣ k) :
    Nat.card ↥(PSL2.G0 (F := 𝔽) j ⊓ monomial 𝔽) * subDelta p k j false = 2 * (p ^ j - 1) := by
  have h := card_G0_T' h4 hj hjk
  rw [PSL2.G0] at h ⊢
  rw [card_inf_monomial _ ((card_F h4).symm ▸ h4), mul_assoc, h]

theorem card_G0' (h4 : 4 ≤ p ^ k) {j : ℕ} (hj : 1 ≤ j) (hjk : j ∣ k) :
    Nat.card (PSL2.G0 (F := 𝔽) j) * subDelta p k j false = p ^ j * (p ^ (2 * j) - 1) := by
  have h := card_G0_B' h4 hj hjk
  rw [PSL2.G0] at h ⊢
  rw [card_subfieldSubgroup_eq, card_K h4 hj hjk, mul_assoc, h, mul_comm 2 j, pow_mul,
    sq_sub_one_eq]
  ring

theorem exists_ne_one_G0_T (h4 : 4 ≤ p ^ k) {j : ℕ} (hj : 1 ≤ j) (hjk : j ∣ k)
    (hok : SubOK p k j false) : ∃ t ∈ PSL2.G0 (F := 𝔽) j ⊓ splitTorus 𝔽, t ≠ 1 := by
  have h := card_G0_T' h4 hj hjk
  have h2 : 2 ≤ Nat.card ↥(PSL2.G0 (F := 𝔽) j ⊓ splitTorus 𝔽) := by
    by_contra hlt
    have hpos : 0 < Nat.card ↥(PSL2.G0 (F := 𝔽) j ⊓ splitTorus 𝔽) := Nat.card_pos
    have h1 : Nat.card ↥(PSL2.G0 (F := 𝔽) j ⊓ splitTorus 𝔽) = 1 := by omega
    rw [h1, one_mul] at h
    have hd : subDelta p k j false ≤ 2 := by
      rw [subDelta_eq]; split_ifs
      · norm_num
      · exact gcd_two_le _
    rcases hok with hok | ⟨hp3, hpgl⟩
    · omega
    · have hd1 : subDelta p k j false = 1 := by
        unfold subDelta; rw [ite_eq_left hpgl]
      subst hp3
      have : 3 ≤ 3 ^ j := Nat.le_self_pow (by omega) 3
      omega
  obtain ⟨⟨t, ht⟩, ht1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp
    ((Subgroup.one_lt_card_iff_ne_bot _).mp h2)
  exact ⟨t, ht, fun e => ht1 (Subtype.ext e)⟩

/-- **`L2Data` for `PSL₂(p^k)`**, `p^k ≥ 4`. -/
def l2DataPSL (h4 : 4 ≤ p ^ k) : L2Data (PSL(2, 𝔽)) p k false where
  four_le := h4
  iso_psl _ := ⟨MulEquiv.refl _⟩
  iso_pgl h := absurd h (by decide)
  card_G := by
    rw [l2Delta, ite_eq_right (by decide)]
    exact card_PSL_galois p k (k_ne_zero_of_four_le h4)
  S := unipotent 𝔽
  T := splitTorus 𝔽
  B := borel 𝔽
  N := monomial 𝔽
  Tp := nonsplitTorus 𝔽
  Np := nonsplitNormalizer 𝔽
  card_S := by rw [card_unipotent, card_F h4]
  card_T := by rw [l2Delta, ite_eq_right (by decide), ← card_F h4]; exact card_splitTorus
  card_B := by rw [l2Delta, ite_eq_right (by decide), ← card_F h4]; exact card_borel
  card_N := by
    rw [l2Delta, ite_eq_right (by decide), ← card_F h4]
    exact card_monomial' ((card_F h4).symm ▸ h4)
  card_Tp := by rw [l2Delta, ite_eq_right (by decide), ← card_F h4]; exact card_nonsplitTorus
  card_Np := by rw [l2Delta, ite_eq_right (by decide), ← card_F h4]; exact card_nonsplitNormalizer'
  S_le_B := unipotent_le_borel
  T_le_B := splitTorus_le_borel
  T_le_N := splitTorus_le_monomial
  Tp_le_Np := nonsplitTorus_le_normalizer
  S_inf_T := unipotent_inf_splitTorus
  B_inf_N := borel_inf_monomial ((card_F h4).symm ▸ h4)
  T_cyclic := isCyclic_splitTorus
  Tp_cyclic := isCyclic_nonsplitTorus
  normalizer_T := rfl
  normalizer_Tp := rfl
  B_coatom := isCoatom_borel
  borel_unique H hp g g' hg hg' :=
    PSL2.borel_unique (by rwa [GaloisField.ringChar_eq]) hg hg'
  torus_unique H hH hHB hcop := PSL2.torus_unique hH hHB (by rwa [GaloisField.ringChar_eq])
  borel_even_normalizer hp2 hB x hx _ _ :=
    PSL2.borel_even_normalizer (by rwa [GaloisField.ringChar_eq]) hB hx
  dickson H := dickson_conj (card_F h4) h4 H
  A4_one_class _ h8 H K := by
    rintro ⟨eH⟩ ⟨eK⟩
    exact PSL2.A4_one_class ((card_F h4).symm ▸ h4) (by rwa [card_F h4]) eH eK
  A4_le_S4 _ h H := by
    rintro ⟨e⟩
    obtain ⟨K, hHK, ⟨eK⟩⟩ := PSL2.A4_le_S4 ((card_F h4).symm ▸ h4)
      (by rw [card_F h4]; exact h.resolve_left (by decide)) e
    refine ⟨K, lt_of_le_of_ne hHK fun hEq => ?_, ?_⟩
    · have h1 : Nat.card H = 12 := by
        rw [Nat.card_congr e.toEquiv, nat_card_alternatingGroup]; simp [Nat.factorial]
      have h2 : Nat.card K = 24 := by
        rw [Nat.card_congr eK.toEquiv, Nat.card_perm]; simp [Nat.factorial]
      rw [hEq] at h1
      omega
    · haveI : Group.IsSolvable (Equiv.Perm (Fin 4)) := Equiv.Perm.isSolvable (by simp)
      exact Group.isSolvable_of_isSolvable_injective (f := eK.toMonoidHom) eK.injective
  G0 j := PSL2.G0 j
  card_G0_T _ hj hjk := card_G0_T' h4 hj hjk
  card_G0_B _ hj hjk := card_G0_B' h4 hj hjk
  card_G0_N _ hj hjk := card_G0_N' h4 hj hjk
  G0_B_coatom _ _ _ _ H h1 h2 := inf_borel_coatom _ H h1 h2
  G0_T_max _ _ _ _ H h1 h2 := inf_splitTorus_max _ H h1 h2
  G0_normalizers _ hj hjk hok := normalizers_inf _ (exists_ne_one_G0_T h4 hj hjk hok)
  G0_one_overgroups hp3 hpgl H hlt := by
    subst hp3
    have h := card_G0' h4 (j := 1) le_rfl (one_dvd k)
    have hd1 : subDelta 3 k 1 false = 1 := by unfold subDelta; rw [ite_eq_left hpgl]
    rw [hd1, mul_one] at h
    norm_num at h
    exact one_overgroups (card_F h4) h4 _ h H hlt
  card_G0 _ hj hjk := card_G0' h4 hj hjk
  G0_nonsolvable _ hj hjk hj4 :=
    not_isSolvable_subfieldSubgroup _ (by rw [card_K h4 hj hjk]; exact hj4)
  B_solvable := isSolvable_borel
  N_solvable := isSolvable_monomial ((card_F h4).symm ▸ h4)
  overgroup _ j hj _ hj4 H M hHM hM hH := PSL2.overgroup (card_F h4) hj hj4 H M hHM hM hH

end Galois

/-- **The PSL half of `RankOne.l2DataExt`**: `L₂(p^k)` (`p^k ≥ 4`) carries
`L2Data` (Theorems B, C). -/
theorem l2DataPSLExt :
    ∀ (p k : ℕ) [Fact p.Prime], 4 ≤ p ^ k →
      Nonempty (L2Data (PSL(2, GaloisField p k)) p k false) := by
  intro p k _ h4
  classical
  let : Fintype (GaloisField p k) := Fintype.ofFinite _
  exact ⟨l2DataPSL h4⟩

end CDCompact

end
