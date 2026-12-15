/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.Model

/-!
# `L2FieldAutData` for the model `PSL₂(p^k) ⋊ ⟨x ↦ x^{p^{k/r}}⟩`

For a prime `r ∣ k` with `p = 2` or `r` odd,
`modelData` is the data of [OS02, Lemma 6.3] on `Mdl (zpowers (frobPow (k/r)))`, with
`L = inl PSL₂`, `A = inr Z`, `S, T, B, N, L0 = inl(...)` of `U, T, B, N, G0 (k/r)`.
-/

open Matrix MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open CFSG.GorensteinWalter
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.AutPrimeIndex

open PSL2 SemidirectProduct RankOne

/-! ### `PSL₂`-level facts -/

section PSL

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

theorem monomial_comp (hq : 4 ≤ Fintype.card F) {x : PSL(2, F)} (hx : x ∈ monomial F)
    (c : F ≃+* F) : x * (fa c x)⁻¹ ∈ splitTorus F := by
  rcases (mem_monomial_iff' hq).mp hx with h | h
  · exact (splitTorus F).mul_mem h ((splitTorus F).inv_mem (fAStable_splitTorus c x h))
  · obtain ⟨t, rfl⟩ : ∃ t, x = t * weyl F := ⟨x * weyl F, by rw [mul_assoc, weyl_mul_self, mul_one]⟩
    rw [mul_assoc, weyl_mul_self, mul_one] at h
    rw [map_mul, fa_weyl, _root_.mul_inv_rev, weyl_inv, ← mul_assoc, mul_assoc t, weyl_mul_self,
      mul_one]
    exact (splitTorus F).mul_mem h ((splitTorus F).inv_mem (fAStable_splitTorus c t h))

end PSL

/-! ### The model data -/

section Data

variable {F : Type} [Field F] [Fintype F] [DecidableEq F] {Z : Subgroup (F ≃+* F)}

theorem range_inr_le_normalizer {X : Subgroup PSL(2, F)} (hX : ZStable Z X) :
    (inr : Z →* Mdl Z).range ≤
      Subgroup.normalizer ((X.map (inl : PSL(2, F) →* Mdl Z) : Subgroup (Mdl Z)) : Set (Mdl Z)) := by
  rintro _ ⟨c, rfl⟩
  rw [Subgroup.mem_normalizer_iff]
  intro g
  rw [mem_map_inl, mem_map_inl, conj_inr_left, hX.iff]
  simp only [mul_right, right_inr, inv_right]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, by rw [h2, mul_one, mul_inv_cancel]⟩
  · rintro ⟨h1, h2⟩
    refine ⟨h1, ?_⟩
    have := congrArg (fun z => c⁻¹ * z * c) h2
    simpa [mul_assoc] using this

/-- **`solv_unique`** in the model. -/
theorem model_solv_unique {p k : ℕ} [Fact p.Prime] (hF : Fintype.card F = p ^ k)
    (h4 : 4 ≤ p ^ k) (hq : p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) (Y : Subgroup (Mdl Z))
    (hY : Group.IsSolvable Y) (hS : Y ⊓ (unipotent F).map inl ≠ ⊥)
    (hT : Y ⊓ (splitTorus F).map inl ≠ ⊥) :
    Y ≤ (borel F).map inl ⊔ (inr : Z →* Mdl Z).range := by
  obtain ⟨s, hsS, hs1, hsY⟩ := exists_inl_of_ne_bot hS
  obtain ⟨t, htT, ht1, htY⟩ := exists_inl_of_ne_bot hT
  set H := Y.comap (inl : PSL(2, F) →* Mdl Z)
  have hHs : Group.IsSolvable H :=
    Group.isSolvable_of_isSolvable_injective (f := (inl : PSL(2, F) →* Mdl Z).subgroupComap Y)
      (fun a b h => Subtype.ext (inl_injective (congrArg Subtype.val h)))
  have hHB := le_borel_of_solvable hF h4 hq hHs (s := s) hsY hsS hs1 htY htT ht1
  rw [← xz_eq_sup _ (fAStable_borel.zStable (Z := Z))]
  intro y hy
  rw [mem_xz]
  have hconj : y * inl s * y⁻¹ = inl (y.left * fa (y.right : F ≃+* F) s * y.left⁻¹) := by
    ext
    · rw [inl_mul_conj s s y]; rfl
    · simp
  have hmem : y.left * fa (y.right : F ≃+* F) s * y.left⁻¹ ∈ borel F := by
    apply hHB
    show inl _ ∈ Y
    rw [← hconj]
    exact Y.mul_mem (Y.mul_mem hy hsY) (Y.inv_mem hy)
  obtain ⟨a, rfl⟩ := mem_unipotent_iff.mp hsS
  have ha : a ≠ 0 := by rintro rfl; exact hs1 (AddChar.map_zero_eq_one _)
  rw [fa_upperRightHom] at hmem
  have hfix : upperRightHom ((y.right : F ≃+* F) a) • (y.left⁻¹ • (∞ : OnePoint F)) =
      y.left⁻¹ • (∞ : OnePoint F) := by
    have h' : (y.left * upperRightHom ((y.right : F ≃+* F) a) * y.left⁻¹) • (∞ : OnePoint F) =
      ∞ := hmem
    rw [mul_smul, mul_smul] at h'
    have h2 := congrArg (fun z => y.left⁻¹ • z) h'
    simpa using h2
  have := eq_infty_of_upperRightHom_smul ((map_ne_zero _).mpr ha) hfix
  rw [inv_smul_eq_iff] at this
  exact this.symm

/-- **`frobenius`** in the model. -/
theorem model_frobenius (X : Subgroup (Mdl Z)) (hX : X ≤ (borel F).map inl)
    (hS : X ⊓ (unipotent F).map inl = ⊥) (hT : X ⊓ (splitTorus F).map inl ≠ ⊥) :
    X ≤ (splitTorus F).map inl := by
  obtain ⟨t, htT, ht1, htX⟩ := exists_inl_of_ne_bot hT
  have hle : X.comap (inl : PSL(2, F) →* Mdl Z) ≤ splitTorus F := by
    refine le_splitTorus_of_frobenius (fun x hx => ?_) ?_ (t := t) htX htT ht1
    · exact (mem_map_inl.mp (hX hx)).1
    · rw [eq_bot_iff]
      rintro x ⟨hx, hxS⟩
      have : inl x ∈ X ⊓ (unipotent F).map inl := ⟨hx, x, hxS, rfl⟩
      rw [hS, Subgroup.mem_bot] at this
      rw [Subgroup.mem_bot]
      exact inl_injective (this.trans (map_one _).symm)
  intro g hg
  have hg' := mem_map_inl.mp (hX hg)
  have hgl : inl g.left = g := by ext <;> simp [hg'.2]
  rw [mem_map_inl]
  refine ⟨hle ?_, hg'.2⟩
  show inl g.left ∈ X
  rw [hgl]; exact hg

end Data

section Galois

variable {p k : ℕ} [hp : Fact p.Prime] [Fintype (GaloisField p k)] [DecidableEq (GaloisField p k)]

local notation "𝔽" => GaloisField p k

/-- The stabilizer of `x` in `Aut 𝔽`. -/
def stabAut (x : PSL(2, 𝔽)) : Subgroup (𝔽 ≃+* 𝔽) where
  carrier := {c | fa c x = x}
  mul_mem' {a b} ha hb := by
    simp only [Set.mem_setOf_eq] at *; rw [fa_mul_apply, hb, ha]
  one_mem' := fa_one_apply x
  inv_mem' {a} ha := by
    simp only [Set.mem_setOf_eq] at *
    conv_lhs => rw [← ha]
    exact fa_inv_apply a x

theorem fixZ_zpowers_frobPow {r : ℕ} (hrk : r ∣ k) (hk : k ≠ 0) (hodd : p = 2 ∨ Odd r) :
    fixZ (Subgroup.zpowers (frobPow (k / r) : 𝔽 ≃+* 𝔽)) =
      subfieldSubgroup (subfieldPow (F := 𝔽) (k / r)) := by
  ext x
  rw [← fa_eq_self_iff (frobPow (k / r)) (frobPow_apply' _) (frobPow_pow_eq_one hrk hk)
    (by rwa [GaloisField.ringChar_eq])]
  constructor
  · intro h; exact h _ (Subgroup.mem_zpowers _)
  · intro h c hc
    have : Subgroup.zpowers (frobPow (k / r) : 𝔽 ≃+* 𝔽) ≤ stabAut x :=
      (Subgroup.zpowers_le).mpr h
    exact this hc

/-- **The data of [OS02, Lemma 6.3]** on `PSL₂(p^k) ⋊ ⟨x ↦ x^{p^{k/r}}⟩`. -/
def modelData (h4 : 4 ≤ p ^ k) {r : ℕ} (hr : r.Prime) (hrk : r ∣ k) (hodd : p = 2 ∨ Odd r) :
    L2FieldAutData (Mdl (Subgroup.zpowers (frobPow (k / r) : 𝔽 ≃+* 𝔽))) p k := by
  have hk : k ≠ 0 := k_ne_zero_of_four_le h4
  have hq4 : 4 ≤ Fintype.card 𝔽 := (card_F h4).symm ▸ h4
  have hj1 : 1 ≤ k / r := Nat.div_pos (Nat.le_of_dvd (Nat.pos_of_ne_zero hk) hrk) hr.pos
  have hjk : k / r ∣ k := Nat.div_dvd_of_dvd hrk
  have hkj : k / (k / r) = r := Nat.div_div_self hrk hk
  have hnot : ¬ (p ≠ 2 ∧ r = 2) := by
    rintro ⟨hp2, rfl⟩
    rcases hodd with h | h
    · exact hp2 h
    · exact (Nat.not_odd_iff_even.mpr even_two) h
  have hδ : ¬ (p ≠ 2 ∧ (k / (k / r)) % 2 = 0) := by
    rw [hkj]
    rintro ⟨hp2, h2⟩
    rcases hodd with h | h
    · exact hp2 h
    · exact (Nat.not_even_iff_odd.mpr h) (Nat.even_iff.mpr h2)
  have hfix := fixZ_zpowers_frobPow (p := p) hrk hk hodd
  set Z := Subgroup.zpowers (frobPow (k / r) : 𝔽 ≃+* 𝔽)
  set K := subfieldSubgroup (subfieldPow (F := 𝔽) (k / r))
  have hKs : ZStable Z K := hfix ▸ fixZ_zStable
  have hd : ∀ {a b : ℕ}, a * Nat.gcd 2 (p ^ (k / r) - 1) = b →
      a * (if p ≠ 2 ∧ r = 2 then 1 else Nat.gcd 2 (p ^ (k / r) - 1)) = b := by
    intro a b h; rw [if_neg hnot]; exact h
  have hsub : ∀ {a b : ℕ}, a * subDelta p k (k / r) false = b →
      a * Nat.gcd 2 (p ^ (k / r) - 1) = b := by
    intro a b h; rwa [subDelta_eq, if_neg hδ] at h
  exact
  { L := (inl : PSL(2, 𝔽) →* Mdl Z).range
    A := (inr : Z →* Mdl Z).range
    r := r
    four_le := h4
    L_normal := by rw [range_inl_eq_ker_rightHom]; exact MonoidHom.normal_ker _
    iso_L := ⟨(MonoidHom.ofInjective inl_injective).symm⟩
    r_prime := hr
    r_dvd := hrk
    card_A := by
      rw [← Nat.card_congr (MonoidHom.ofInjective (inr_injective (φ := act Z))).toEquiv,
        Nat.card_zpowers, orderOf_frobPow hr hrk hk]
    L_inf_A := by
      rw [eq_bot_iff]
      intro g hg
      obtain ⟨h1, h2⟩ := Subgroup.mem_inf.mp hg
      rw [mem_range_inl] at h1
      rw [mem_range_inr] at h2
      rw [Subgroup.mem_bot]
      ext
      · exact h2
      · simp [h1]
    L_sup_A := by
      rw [eq_top_iff]
      intro g _
      rw [← inl_left_mul_inr_right g]
      exact Subgroup.mul_mem _ (Subgroup.mem_sup_left ⟨_, rfl⟩) (Subgroup.mem_sup_right ⟨_, rfl⟩)
    centralizer_L := centralizer_range_inl
    S := (unipotent 𝔽).map inl
    T := (splitTorus 𝔽).map inl
    B := (borel 𝔽).map inl
    N := (monomial 𝔽).map inl
    L0 := K.map inl
    B_le_L := Subgroup.map_le_range _ _
    N_le_L := Subgroup.map_le_range _ _
    S_le_B := Subgroup.map_mono unipotent_le_borel
    T_le_B := Subgroup.map_mono splitTorus_le_borel
    T_le_N := Subgroup.map_mono splitTorus_le_monomial
    card_S := by rw [Subgroup.card_map_of_injective inl_injective, card_unipotent, card_F h4]
    card_T := by rw [Subgroup.card_map_of_injective inl_injective,
        ← card_F h4]; exact card_splitTorus
    card_N := by rw [Subgroup.card_map_of_injective inl_injective,
        ← card_F h4]; exact card_monomial' hq4
    S_inf_T := by rw [← Subgroup.map_inf_eq _ _ _ inl_injective, unipotent_inf_splitTorus,
        Subgroup.map_bot]
    S_sup_T := by rw [← Subgroup.map_sup, unipotent_sup_splitTorus]
    B_inf_N := by rw [← Subgroup.map_inf_eq _ _ _ inl_injective, borel_inf_monomial hq4]
    A_le_nrm_S := range_inr_le_normalizer fAStable_unipotent.zStable
    A_le_nrm_T := range_inr_le_normalizer fAStable_splitTorus.zStable
    A_le_nrm_N := range_inr_le_normalizer fAStable_monomial.zStable
    L0_eq := by rw [range_inl_inf_centralizer, hfix]
    L0_iso := by
      refine ⟨fun h => (hnot h).elim, fun _ => ?_⟩
      obtain ⟨e⟩ := subfieldSubgroupEquiv h4 hj1 hjk hδ
      exact ⟨(K.equivMapOfInjective _ inl_injective).symm.trans e⟩
    card_L0_T := hd (by rw [← Subgroup.map_inf_eq _ _ _ inl_injective,
        Subgroup.card_map_of_injective inl_injective]; exact hsub (card_G0_T' h4 hj1 hjk))
    card_L0_B := hd (by rw [← Subgroup.map_inf_eq _ _ _ inl_injective,
        Subgroup.card_map_of_injective inl_injective]; exact hsub (card_G0_B' h4 hj1 hjk))
    card_L0_N := hd (by rw [← Subgroup.map_inf_eq _ _ _ inl_injective,
        Subgroup.card_map_of_injective inl_injective]; exact hsub (card_G0_N' h4 hj1 hjk))
    BA_coatom := by
      rw [← xz_eq_sup _ (fAStable_borel.zStable (Z := Z))]; exact isCoatom_xz_borel
    normalizer_BA := by
      rw [← xz_eq_sup _ (fAStable_borel.zStable (Z := Z))]
      ext g
      rw [normalizer_xz _ (fAStable_borel.normalizer.zStable) (fun x hx c _ => by
          rw [normalizer_borel] at hx
          exact (borel 𝔽).mul_mem hx ((borel 𝔽).inv_mem (fAStable_borel c x hx))),
        mem_xz, mem_xz, normalizer_borel]
    normalizer_TA := by
      rw [← xz_eq_sup _ (fAStable_splitTorus.zStable (Z := Z)),
        ← xz_eq_sup _ (fAStable_monomial.zStable (Z := Z))]
      exact normalizer_xz _ _ (fun x hx c _ => monomial_comp hq4 hx c)
    normalizer_A := by
      rw [normalizer_range_inr, ← xz_eq_sup _ hKs]
      ext g
      rw [mem_xz, mem_xz, hfix]
    solv_unique := fun hq Y hY hS hT => model_solv_unique (card_F h4) h4 hq Y hY hS hT
    B_solvable := Subgroup.isSolvable_map _ isSolvable_borel
    frobenius := fun X hX hS hT => model_frobenius X hX hS hT }

end Galois

end CDCompact.AutPrimeIndex

end
