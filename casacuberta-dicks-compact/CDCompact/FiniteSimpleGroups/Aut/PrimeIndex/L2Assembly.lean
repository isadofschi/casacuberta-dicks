/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.L2Main

/-!
# `autPrimeIndex`, `L₂` half: assembly

**`CDCompact.AutPrimeIndex.autPrimeIndexL2`** (see `L2Main.lean` for the
argument).
-/

open Matrix MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open CFSG.GorensteinWalter CFSG.ComponentClassification.CatalogueSchreierLinearTwo
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.AutPrimeIndex

open PSL2 RankOne

/-- An element `w` of an overgroup `Y ⊇ P` of index `2` with `(w s)^r ∈ P`, `s^r = 1`, `r` odd, lies
in `P` (`w` has order `≤ 2` and is central modulo `P`). -/
theorem mem_of_index_two {Γ : Type*} [Group Γ] {P Y : Subgroup Γ} [hP : P.Normal] [hY : Y.Normal]
    (hidx : (P.subgroupOf Y).index = 2) {w s : Γ} (hw : w ∈ Y) {r : ℕ} (hr : Odd r)
    (hs : s ^ r = 1) (hws : (w * s) ^ r ∈ P) : w ∈ P := by
  have hww : w * w ∈ P := by
    have := Subgroup.mul_self_mem_of_index_two hidx ⟨w, hw⟩
    exact this
  have ha : s * w * s⁻¹ ∈ Y := hY.conj_mem w hw s
  have hcomm : s * w * s⁻¹ * w⁻¹ ∈ P := by
    have h := Subgroup.mul_mem_iff_of_index_two hidx (a := ⟨_, ha⟩) (b := ⟨w⁻¹, Y.inv_mem hw⟩)
    have h' : (⟨_, ha⟩ : Y) * ⟨w⁻¹, Y.inv_mem hw⟩ ∈ P.subgroupOf Y := by
      rw [h]
      simp only [Subgroup.mem_subgroupOf]
      constructor
      · intro h1
        have := hP.conj_mem _ h1 s⁻¹
        simpa [mul_assoc] using P.inv_mem this
      · intro h1
        exact hP.conj_mem _ (P.inv_mem_iff.mp h1) s
    exact h'
  rw [← QuotientGroup.eq_one_iff (N := P)] at hww hcomm hws ⊢
  set W := (w : Γ ⧸ P)
  set S := (s : Γ ⧸ P)
  have hc : Commute W S := by
    simp only [QuotientGroup.mk_mul, QuotientGroup.mk_inv] at hcomm
    have : S * W = W * S := by
      rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at hcomm
      exact hcomm
    exact this.symm
  have hS : S ^ r = 1 := by rw [← QuotientGroup.mk_pow, hs, QuotientGroup.mk_one]
  rw [QuotientGroup.mk_pow, QuotientGroup.mk_mul, hc.mul_pow, hS, mul_one] at hws
  rw [QuotientGroup.mk_mul] at hww
  obtain ⟨m, rfl⟩ := hr
  rw [pow_succ, pow_mul, sq, hww, one_pow, one_mul] at hws
  exact hws

section Layers

variable (K : Type) [Field K] [Fintype K] [DecidableEq K]

instance finite_ringAut : Finite (K ≃+* K) :=
  Finite.of_injective (fun σ : K ≃+* K => (σ : K → K)) DFunLike.coe_injective

instance finite_pGammaL2 : Finite (PGammaL2 K) :=
  Finite.of_equiv _ SemidirectProduct.equivProd.symm

/-- The `PGL₂` layer of `PΓL₂`, as the kernel of the projection to `Aut K`. -/
abbrev Ylay : Subgroup (PGammaL2 K) :=
  (SemidirectProduct.rightHom : PGammaL2 K →* (K ≃+* K)).ker

theorem pslRange_le_Ylay : pGammaL2PSLRange K ≤ Ylay K := by
  rintro _ ⟨x, rfl⟩; exact SemidirectProduct.rightHom_inl _

theorem card_pslRange : Nat.card (pGammaL2PSLRange K) = Nat.card PSL(2, K) :=
  (Nat.card_congr (pGammaL2PSLRangeEquiv K).toEquiv).symm

theorem Ylay_eq_range :
    Ylay K = (SemidirectProduct.inl : CFSG.GorensteinWalter.PGL2 K →* PGammaL2 K).range :=
  SemidirectProduct.range_inl_eq_ker_rightHom.symm

theorem card_Ylay : Nat.card (Ylay K) = Nat.card (Matrix.ProjGenLinGroup (Fin 2) K) := by
  rw [Ylay_eq_range]
  exact (Nat.card_congr (MonoidHom.ofInjective (SemidirectProduct.inl_injective
    (N := CFSG.GorensteinWalter.PGL2 K) (G := K ≃+* K) (φ := pgl2FieldAut K))).toEquiv).symm

/-- Mathlib's `PGL₂` and the statement's `CDCompact.PGL2` are the same quotient. -/
def pglEquiv : Matrix.ProjGenLinGroup (Fin 2) K ≃* CDCompact.PGL2 K :=
  { Equiv.refl _ with map_mul' := fun _ _ => rfl }

end Layers

/-- **`autPrimeIndex`, `L₂(q)` half** (the `L₂` conjunct of `autPrimeIndexL2Sz`). -/
theorem autPrimeIndexL2 :
    ∀ (G : Type) [Group G] [Finite G] (L : Subgroup G) [L.Normal],
      Subgroup.centralizer (L : Set G) = ⊥ →
      ∀ (p k : ℕ) [Fact p.Prime], 4 ≤ p ^ k → Nonempty (L ≃* PSL(2, GaloisField p k)) →
        (p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) →
        ∀ G' : Subgroup G, L ≤ G' → (L.relIndex G').Prime →
          (p ≠ 2 ∧ Nonempty (G' ≃* CDCompact.PGL2 (GaloisField p k))) ∨
          ∃ D : L2FieldAutData G' p k, D.L = L.subgroupOf G' := by
  intro G _ _ L _ hC p k _ h4 hiso hq G' hLG' hprime
  classical
  let _ := Fintype.ofFinite (GaloisField p k)
  have hk : k ≠ 0 := k_ne_zero_of_four_le h4
  have hFc : Fintype.card (GaloisField p k) = p ^ k := GaloisField.fintype_card p k hk
  obtain ⟨e⟩ := hiso
  set r := L.relIndex G' with hr_def
  set φ := phi G' e
  have hφ : Function.Injective φ := phi_injective G' e hC
  set H := φ.range
  have hPSL := card_PSL_galois p k hk
  have hPGL := card_PGL_of_card (GaloisField p k) hFc
  have hpos : 0 < Nat.card PSL(2, GaloisField p k) := Nat.card_pos
  have hcardG' : Nat.card G' = Nat.card PSL(2, GaloisField p k) * r := by
    have h := (L.subgroupOf G').card_mul_index
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hLG').toEquiv,
      Nat.card_congr e.toEquiv] at h
    exact h.symm
  have hcardH : Nat.card H = Nat.card G' :=
    (Nat.card_congr (MonoidHom.ofInjective hφ).toEquiv).symm
  have hPH : pGammaL2PSLRange (GaloisField p k) ≤ H := by
    rintro _ ⟨x, rfl⟩
    refine ⟨⟨e.symm x, hLG' (e.symm x).2⟩, ?_⟩
    rw [phi_of_mem, MulEquiv.apply_symm_apply]
    rfl
  have hr2 : 2 ≤ r := hprime.two_le
  by_cases hY : H ≤ Ylay (GaloisField p k)
  · -- the `PGL₂` case
    left
    have hle := Subgroup.card_le_of_le hY
    rw [card_Ylay, hPGL, hcardH, hcardG', ← hPSL] at hle
    have hrg : r ≤ Nat.gcd 2 (p ^ k - 1) := Nat.le_of_mul_le_mul_left hle hpos
    have hg2 := gcd_two_le (p ^ k - 1)
    have hp2 : p ≠ 2 := by
      rintro rfl
      have : Nat.gcd 2 (2 ^ k - 1) = 1 := by
        rw [gcd_two_eq, if_neg]
        have : 2 ^ k % 2 = 0 := Nat.mod_eq_zero_of_dvd (dvd_pow_self 2 hk)
        have : 1 ≤ 2 ^ k := Nat.one_le_two_pow
        omega
      omega
    refine ⟨hp2, ?_⟩
    have hHY : H = Ylay (GaloisField p k) := by
      apply Subgroup.eq_of_le_of_card_ge hY
      rw [card_Ylay, hPGL, hcardH, hcardG', ← hPSL]
      have : r = Nat.gcd 2 (p ^ k - 1) := by omega
      rw [this]
    exact ⟨(MonoidHom.ofInjective hφ).trans ((MulEquiv.subgroupCongr hHY).trans
      ((MulEquiv.subgroupCongr (Ylay_eq_range _)).trans
      ((MonoidHom.ofInjective (SemidirectProduct.inl_injective
        (N := CFSG.GorensteinWalter.PGL2 _) (G := _ ≃+* _) (φ := pgl2FieldAut _))).symm.trans
      (pglEquiv _))))⟩
  · -- field automorphisms
    right
    obtain ⟨h0, hh0H, hh0Y⟩ := Set.not_subset.mp hY
    have hh0r : h0.right ≠ 1 := by
      intro h1
      apply hh0Y
      rw [SetLike.mem_coe, MonoidHom.mem_ker]
      exact h1
    set f : H →* (GaloisField p k ≃+* GaloisField p k) := SemidirectProduct.rightHom.comp H.subtype
    have hcardf : Nat.card H = Nat.card f.range * Nat.card f.ker := by
      rw [Subgroup.card_eq_card_quotient_mul_card_subgroup f.ker,
        Nat.card_congr (QuotientGroup.quotientKerEquivRange f).toEquiv]
    have hP'ker : (pGammaL2PSLRange (GaloisField p k)).subgroupOf H ≤ f.ker := by
      intro x hx
      rw [Subgroup.mem_subgroupOf] at hx
      have := pslRange_le_Ylay _ hx
      exact this
    have hcardP' : Nat.card ((pGammaL2PSLRange (GaloisField p k)).subgroupOf H) =
        Nat.card PSL(2, GaloisField p k) := by
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hPH).toEquiv, card_pslRange]
    obtain ⟨m, hm⟩ := Subgroup.card_dvd_of_le hP'ker
    rw [hcardP'] at hm
    rw [hcardH, hcardG', hm] at hcardf
    have hrm : r = Nat.card f.range * m := by
      have : Nat.card PSL(2, GaloisField p k) * r =
          Nat.card PSL(2, GaloisField p k) * (Nat.card f.range * m) := by rw [hcardf]; ring
      exact Nat.eq_of_mul_eq_mul_left hpos this
    have hR1 : Nat.card f.range ≠ 1 := by
      intro h1
      have := (Subgroup.card_eq_one.mp h1)
      have hmem : f ⟨h0, hh0H⟩ ∈ f.range := ⟨_, rfl⟩
      rw [this, Subgroup.mem_bot] at hmem
      exact hh0r hmem
    have hRr : Nat.card f.range = r := by
      rcases hprime.eq_one_or_self_of_dvd _ ⟨m, hrm⟩ with h | h
      · exact absurd h hR1
      · exact h
    have hm1 : m = 1 := by
      have : r * 1 = r * m := by rw [mul_one]; conv_lhs => rw [hrm, hRr]
      exact (Nat.eq_of_mul_eq_mul_left hprime.pos this).symm
    have hker : f.ker = (pGammaL2PSLRange (GaloisField p k)).subgroupOf H := by
      symm
      apply Subgroup.eq_of_le_of_card_ge hP'ker
      rw [hm, hm1, mul_one, hcardP']
    have hkerP : ∀ x ∈ H, x.right = 1 → x ∈ pGammaL2PSLRange (GaloisField p k) := by
      intro x hx hx1
      have : (⟨x, hx⟩ : H) ∈ f.ker := hx1
      rw [hker, Subgroup.mem_subgroupOf] at this
      exact this
    obtain ⟨hrk, hReq⟩ := eq_zpowers_frobPow hprime hRr hk
    set σ := (frobPow (k / r) : GaloisField p k ≃+* GaloisField p k)
    have hodd : p = 2 ∨ Odd r := by
      by_cases hp2 : p = 2
      · exact Or.inl hp2
      · right
        have hko := odd_k_of_mod_eight (Fact.out) hp2 (hq.resolve_left hp2)
        exact Odd.of_dvd_nat hko hrk
    obtain ⟨hh, hhσ⟩ : σ ∈ f.range := hReq ▸ Subgroup.mem_zpowers σ
    set h := (hh : PGammaL2 (GaloisField p k))
    have hhr : h.right = σ := hhσ
    have hσr : σ ^ r = 1 := frobPow_pow_eq_one hrk hk
    -- `w = inl h.left ∈ P`
    have hwP : SemidirectProduct.inl h.left ∈ pGammaL2PSLRange (GaloisField p k) := by
      have hwY : SemidirectProduct.inl h.left ∈ Ylay (GaloisField p k) :=
        SemidirectProduct.rightHom_inl _
      have hidx := ((pGammaL2PSLRange (GaloisField p k)).subgroupOf (Ylay _)).card_mul_index
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe (pslRange_le_Ylay _)).toEquiv,
        card_pslRange, card_Ylay, hPGL, ← hPSL] at hidx
      have hidx' := Nat.eq_of_mul_eq_mul_left hpos hidx
      rcases Nat.lt_or_ge (Nat.gcd 2 (p ^ k - 1)) 2 with hg | hg
      · have h1 : ((pGammaL2PSLRange (GaloisField p k)).subgroupOf (Ylay _)).index = 1 := by
          have := gcd_two_pos (p ^ k - 1); omega
        rw [Subgroup.index_eq_one, Subgroup.subgroupOf_eq_top] at h1
        exact h1 hwY
      · have h2 : ((pGammaL2PSLRange (GaloisField p k)).subgroupOf (Ylay _)).index = 2 := by
          have := gcd_two_le (p ^ k - 1); omega
        have hro : Odd r := by
          rcases hodd with hp2 | hro
          · exfalso
            subst hp2
            have : 2 ^ k % 2 = 0 := Nat.mod_eq_zero_of_dvd (dvd_pow_self 2 hk)
            have : 1 ≤ 2 ^ k := Nat.one_le_two_pow
            have : Nat.gcd 2 (2 ^ k - 1) = 1 := by rw [gcd_two_eq, if_neg]; omega
            omega
          · exact hro
        refine mem_of_index_two h2 hwY hro (s := SemidirectProduct.inr σ)
          (by rw [← map_pow, hσr, map_one]) ?_
        rw [← hhr, SemidirectProduct.inl_left_mul_inr_right]
        apply hkerP _ (H.pow_mem hh.2 r)
        rw [← SemidirectProduct.rightHom_eq_right, map_pow, SemidirectProduct.rightHom_eq_right,
          hhr, hσr]
    have hσH : SemidirectProduct.inr σ ∈ H := by
      have : SemidirectProduct.inr σ = (SemidirectProduct.inl h.left)⁻¹ * h := by
        rw [eq_inv_mul_iff_mul_eq, ← hhr]; exact SemidirectProduct.inl_left_mul_inr_right h
      rw [this]
      exact H.mul_mem (H.inv_mem (hPH hwP)) hh.2
    set Z := Subgroup.zpowers σ
    have hle : (iota Z).range ≤ H := by
      rintro _ ⟨g, rfl⟩
      rw [iota_apply]
      refine H.mul_mem (hPH ⟨g.left, rfl⟩) ?_
      obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp g.right.2
      rw [← hn, map_zpow]
      exact H.zpow_mem hσH n
    have hιH : (iota Z).range = H := by
      refine Subgroup.eq_of_le_of_card_ge hle (le_of_eq ?_)
      rw [← Nat.card_congr (MonoidHom.ofInjective (iota_injective Z)).toEquiv, card_Mdl,
        Nat.card_zpowers, orderOf_frobPow hprime hrk hk, hcardH, hcardG']
    let Ψ : G' ≃* Mdl Z := (MonoidHom.ofInjective hφ).trans
      ((MulEquiv.subgroupCongr hιH.symm).trans (MonoidHom.ofInjective (iota_injective Z)).symm)
    have hΨ : ∀ g, iota Z (Ψ g) = φ g := by
      intro g
      rw [← MonoidHom.ofInjective_apply (iota_injective Z)]
      simp only [Ψ, MulEquiv.trans_apply, MulEquiv.apply_symm_apply]
      rfl
    have hΨL : (L.subgroupOf G').map Ψ.toMonoidHom =
        (SemidirectProduct.inl : PSL(2, GaloisField p k) →* Mdl Z).range := by
      apply Subgroup.eq_of_le_of_card_ge
      · rintro _ ⟨g, hg, rfl⟩
        have hg' : (g : G) ∈ L := Subgroup.mem_subgroupOf.mp hg
        refine ⟨e ⟨g, hg'⟩, iota_injective Z ?_⟩
        rw [MulEquiv.coe_toMonoidHom, hΨ, iota_apply]
        simp only [SemidirectProduct.left_inl, SemidirectProduct.right_inl, OneMemClass.coe_one,
          map_one, mul_one]
        exact (phi_of_mem G' e ⟨g, hg'⟩ g.2).symm
      · refine le_of_eq ?_
        rw [← Nat.card_congr (MonoidHom.ofInjective SemidirectProduct.inl_injective).toEquiv,
          Subgroup.card_map_of_injective Ψ.injective,
          Nat.card_congr (Subgroup.subgroupOfEquivOfLe hLG').toEquiv, Nat.card_congr e.toEquiv]
    refine ⟨(modelData h4 hprime hrk hodd).mapEquiv Ψ.symm, ?_⟩
    rw [L2FieldAutData.mapEquiv_L]
    show Subgroup.map Ψ.symm.toMonoidHom
      (SemidirectProduct.inl : PSL(2, GaloisField p k) →* Mdl Z).range = _
    ext x
    rw [Subgroup.mem_map_equiv, MulEquiv.symm_symm, ← hΨL, Subgroup.mem_map_equiv,
      MulEquiv.symm_apply_apply]

end CDCompact.AutPrimeIndex

end
