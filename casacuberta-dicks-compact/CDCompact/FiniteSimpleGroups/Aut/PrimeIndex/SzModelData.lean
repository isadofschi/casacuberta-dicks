/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.SzFix
import CDCompact.FiniteSimpleGroups.Data.RankOneData

/-!
# `SzFieldAutData` for the model `Sz(q) ⋊ ⟨x ↦ x^{2^m}⟩`, `m = (2n+1)/r`

`szModelData : SzFieldAutData (Gen.GM szFa ⟨σ⟩) n`.
-/

open TauCeti TauCeti.Suzuki SemidirectProduct

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.AutPrimeIndex

open CDCompact.Suzuki RankOne Gen

variable {n : ℕ} [Fintype (GaloisField 2 (2 * n + 1))] [DecidableEq (GaloisField 2 (2 * n + 1))]

/-- The model `Sz(q) ⋊ ⟨σ⟩`. -/
abbrev SzM (n m : ℕ) [Fintype (GaloisField 2 (2 * n + 1))]
    [DecidableEq (GaloisField 2 (2 * n + 1))] : Type :=
  GM (szFa : (Fq n ≃+* Fq n) →* MulAut (G n)) (Subgroup.zpowers (sig n m))

variable {m : ℕ}

theorem SzStable.zSt {X : Subgroup (G n)} (h : SzStable X) :
    ZSt (szFa : (Fq n ≃+* Fq n) →* MulAut (G n)) (Subgroup.zpowers (sig n m)) X :=
  fun c _ g hg => h c g hg

theorem S_sup_T' : S n ⊔ T n = B n := by
  refine le_antisymm (sup_le S_le_B T_le_B) fun x hx => ?_
  obtain ⟨κ, a, b, rfl⟩ := mem_B.mp hx
  exact Subgroup.mul_mem _ (Subgroup.mem_sup_right (h_mem_T κ)) (Subgroup.mem_sup_left (u_mem_S a b))

/-- **`solv_unique`** in the model. -/
theorem szModel_solv_unique (hn : 1 ≤ n) (Y : Subgroup (SzM n m)) (hY : Group.IsSolvable Y)
    (hS : Y ⊓ (S n).map inl ≠ ⊥) (hT : Y ⊓ (T n).map inl ≠ ⊥) :
    Y ≤ (B n).map inl ⊔ (inr : Subgroup.zpowers (sig n m) →* SzM n m).range := by
  obtain ⟨s, hsS, hs1, hsY⟩ := exists_inl_of_ne_bot hS
  obtain ⟨t, htT, ht1, htY⟩ := exists_inl_of_ne_bot hT
  set H := Y.comap (inl : G n →* SzM n m)
  have hHs : Group.IsSolvable H :=
    Group.isSolvable_of_isSolvable_injective (f := (inl : G n →* SzM n m).subgroupComap Y)
      (fun a b h => Subtype.ext (inl_injective (congrArg Subtype.val h)))
  have hHB := le_B_of_solvable hn hHs (s := s) hsY hsS hs1 htY htT ht1
  rw [← xz_eq_sup _ (szStable_B.zSt (m := m))]
  intro y hy
  rw [mem_xz]
  have hconj : y * inl s * y⁻¹ =
      inl (y.left * szFa ((y.right : Subgroup.zpowers (sig n m)) : Fq n ≃+* Fq n) s * y.left⁻¹) := by
    ext
    · rw [inl_mul_conj s y]; rfl
    · simp
  have hmem : y.left * szFa ((y.right : Subgroup.zpowers (sig n m)) : Fq n ≃+* Fq n) s *
      y.left⁻¹ ∈ B n := by
    apply hHB
    show inl _ ∈ Y
    rw [← hconj]
    exact Y.mul_mem (Y.mul_mem hy hsY) (Y.inv_mem hy)
  refine mem_B_of_conj_mem hn (szStable_S _ _ hsS) ?_ hmem
  intro h1
  exact hs1 ((MulEquiv.map_eq_one_iff _).mp h1)

/-- **`frobenius`** in the model. -/
theorem szModel_frobenius (hn : 1 ≤ n) (X : Subgroup (SzM n m)) (hX : X ≤ (B n).map inl)
    (hS : X ⊓ (S n).map inl = ⊥) (hT : X ⊓ (T n).map inl ≠ ⊥) :
    X ≤ (T n).map inl := by
  obtain ⟨t, htT, ht1, htX⟩ := exists_inl_of_ne_bot hT
  have hle : X.comap (inl : G n →* SzM n m) ≤ T n := by
    refine le_T_of_frobenius hn (fun x hx => ?_) ?_ (t := t) htX htT ht1
    · exact (mem_map_inl.mp (hX hx)).1
    · rw [eq_bot_iff]
      rintro x ⟨hx, hxS⟩
      have : inl x ∈ X ⊓ (S n).map inl := ⟨hx, x, hxS, rfl⟩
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

/-- **The data of [OS02, Lemma 6.3]** on `Sz(q) ⋊ ⟨x ↦ x^{2^{(2n+1)/r}}⟩`. -/
def szModelData (hn : 1 ≤ n) {r : ℕ} (hr : r.Prime) (hrk : r ∣ 2 * n + 1) :
    SzFieldAutData (SzM n ((2 * n + 1) / r)) n := by
  have hk : 2 * n + 1 ≠ 0 := by omega
  have hm : (2 * n + 1) / r ∣ 2 * n + 1 := Nat.div_dvd_of_dvd hrk
  have hm0 : (2 * n + 1) / r ≠ 0 :=
    (Nat.div_pos (Nat.le_of_dvd (by omega) hrk) hr.pos).ne'
  have hK := card_Kf (n := n) hm hm0
  set m := (2 * n + 1) / r
  set Z := Subgroup.zpowers (sig n m)
  have hFix : ZSt (szFa : (Fq n ≃+* Fq n) →* MulAut (G n)) Z (Fix n m) := fixZ_zSt
  exact
  { L := (inl : G n →* SzM n m).range
    A := (inr : Z →* SzM n m).range
    r := r
    one_le := hn
    L_normal := normal_range_inl
    iso_L := ⟨(MonoidHom.ofInjective inl_injective).symm⟩
    r_prime := hr
    r_dvd := hrk
    card_A := by
      rw [card_range_inr, Nat.card_zpowers, sig, orderOf_frobPow hr hrk hk]
    L_inf_A := range_inl_inf_range_inr
    L_sup_A := range_inl_sup_range_inr
    centralizer_L := centralizer_range_inl
      (fun c _ x hc => szFa_outer hn hc) (fun x hx => eq_one_of_central hn hx)
    S := (S n).map inl
    T := (T n).map inl
    B := (B n).map inl
    N := (N n).map inl
    L0 := (Fix n m).map inl
    B_le_L := Subgroup.map_le_range _ _
    N_le_L := Subgroup.map_le_range _ _
    S_le_B := Subgroup.map_mono S_le_B
    T_le_B := Subgroup.map_mono T_le_B
    T_le_N := Subgroup.map_mono T_le_N
    card_S := by rw [Subgroup.card_map_of_injective inl_injective, card_S]
    card_T := by rw [Subgroup.card_map_of_injective inl_injective, card_T]
    card_N := by rw [Subgroup.card_map_of_injective inl_injective, card_N hn]
    S_inf_T := by rw [← Subgroup.map_inf_eq _ _ _ inl_injective, S_inf_T, Subgroup.map_bot]
    S_sup_T := by rw [← Subgroup.map_sup, S_sup_T']
    B_inf_N := by rw [← Subgroup.map_inf_eq _ _ _ inl_injective, B_inf_N hn]
    A_le_nrm_S := range_inr_le_normalizer szStable_S.zSt
    A_le_nrm_T := range_inr_le_normalizer szStable_T.zSt
    A_le_nrm_N := range_inr_le_normalizer szStable_N.zSt
    L0_eq := range_inl_inf_centralizer
    L0_iso := fun j hj hjm => by
      obtain ⟨e⟩ := Fix_equiv hn hj hjm hm
      exact ⟨((Fix n m).equivMapOfInjective _ inl_injective).symm.trans e⟩
    card_L0_T := by
      rw [← Subgroup.map_inf_eq _ _ _ inl_injective, Subgroup.card_map_of_injective inl_injective,
          card_Fix_T, hK]
    card_L0_B := by
      rw [← Subgroup.map_inf_eq _ _ _ inl_injective, Subgroup.card_map_of_injective inl_injective,
          card_Fix_B, hK, mul_comm]
    card_L0_N := by
      rw [← Subgroup.map_inf_eq _ _ _ inl_injective, Subgroup.card_map_of_injective inl_injective,
          card_Fix_N hn, hK]
    BA_coatom := by
      rw [← xz_eq_sup _ (szStable_B.zSt (m := m))]
      exact isCoatom_xz _ (B_isCoatom hn)
    normalizer_BA := by
      rw [← xz_eq_sup _ (szStable_B.zSt (m := m))]
      ext g
      rw [normalizer_xz _ ((szStable_normalizer szStable_B).zSt) (fun x hx c _ => by
          rw [normalizer_B hn] at hx
          exact (B n).mul_mem hx ((B n).inv_mem (szStable_B c x hx))),
        mem_xz, mem_xz, normalizer_B hn]
    normalizer_TA := by
      rw [← xz_eq_sup _ (szStable_T.zSt (m := m)), ← xz_eq_sup _ (szStable_N.zSt (m := m))]
      exact normalizer_xz _ _ (fun x hx c _ => N_comp hn hx c)
    normalizer_A := by
      rw [normalizer_range_inr, ← xz_eq_sup _ hFix]
    solv_unique := fun Y hY hS hT => szModel_solv_unique hn Y hY hS hT
    B_solvable := Subgroup.isSolvable_map _ B_solvable
    frobenius := fun X hX hS hT => szModel_frobenius hn X hX hS hT }

end CDCompact.AutPrimeIndex

end
