/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Std.TorusCarrier
import CDCompact.FiniteSimpleGroups.Ree.Std.Invol
import CDCompact.FiniteSimpleGroups.PSL2.KleinFourS4
import CDCompact.Shared.GroupTheory.KleinFour
import CFSG.Walter.ReeOrder.WardLocal.Statements
import CFSG.Walter.ReeOrder.WardLocal.Class3

/-!
# `three_norm_even` from Ward's local analysis

For a group with Ward's hypothesis `ReeTypeHyp G` (Axiom), every `x` of order `3` has
`|N(⟨x⟩)|` even. With Axiom's internal Ward data (`exists_data`: a Sylow `3`-subgroup `P`,
`P₁ = PP1 S` elementary abelian of order `q²`, `Z = Z(P)`, `F = FF S`, the involution `J`):
* `x` is conjugate into `P`, and lies in `P₁` (elements of `P ∖ P₁` have order `9`,
  `orderOf_outer`);
* `P₁ = Z F` (`exists_zcen_mul_FF`), `J` inverts `Z` (`Z = CC`, `zcen_eq_CC`) and centralizes
  `F` (`FF_comm_J`);
* `x = c f` with `c ∈ Z`, `f ∈ F`: if `f = 1`, `J` normalizes `⟨x⟩`; if `c = 1`, `J`
  centralizes `x`; otherwise `C_P(f) = P₁` (an outer `y` has `C(y) = ⟨y⟩Z`, `centralizer_outer`,
  and `y³ ∈ Z`), so the `P`-class of `f` has `q` elements and lies in `f Z`
  (`[P₁, P] = Z`), hence `x ∈ fZ` is `P`-conjugate to `f`.
-/

open Subgroup (conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep
open CFSG.Walter.WardLocal CFSG.Walter.Ward

namespace CDCompact.ReeStdProof

variable {G : Type} [Group G]

/-- **`three_norm_even` for a group with Ward's hypothesis.** -/
theorem threeNormEven_of_hyp [Finite G] (h : ReeTypeHyp G) : ReeThreeNormEven G := by
  classical
  letI : Fintype G := Fintype.ofFinite G
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨⟨k, -, hq⟩, hG⟩ := ward_order h
  haveI : CharP h.F 3 := ree_charP_three h hq
  obtain ⟨S, D, B, P, hP1P, hPc, hPn, hN1c⟩ := exists_data h hq hG
  have hK := h.card_F
  have hm : h.q = 3 * (3 ^ k) ^ 2 := by rw [hq, ← pow_mul, ← pow_succ']; ring_nf
  have hcT := B.hcT hq hK hG
  have hA := B.card_AA hq hK hG
  have hZ := zcen_eq_CC hq hK hcT hG hA hP1P hPc hPn
  have hJ2 : orderOf S.J = 2 := orderOf_eq_prime (by rw [sq]; exact S.J_mul) S.J_ne
  have hJinv : S.J⁻¹ = S.J := inv_eq_of_mul_eq_one_right S.J_mul
  -- reduction to `x ∈ P`
  suffices key : ∀ x ∈ P, orderOf x = 3 → ∃ t : G, orderOf t = 2 ∧
      t ∈ Subgroup.normalizer (Subgroup.zpowers x : Set G) by
    intro x hx
    have hxp : IsPGroup 3 (Subgroup.zpowers x) :=
      IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hx, pow_one])
    obtain ⟨Q, hQ⟩ := hxp.exists_le_sylow
    obtain ⟨g, hg⟩ := exists_conj_of_sylow hq hG hPc Q
    have hx' : g⁻¹ * x * g ∈ P := (hg x).mp (hQ (Subgroup.mem_zpowers x))
    have ho : orderOf (g⁻¹ * x * g) = 3 := by simpa [hx] using _root_.orderOf_conj g⁻¹ x
    obtain ⟨t, ht, htN⟩ := key _ hx' ho
    refine Subgroup.even_card_of_orderOf_eq_two (t := g * t * g⁻¹) ?_ (by rw [_root_.orderOf_conj]; exact ht)
    have hz : Subgroup.zpowers x = conjugateBy g (Subgroup.zpowers (g⁻¹ * x * g)) := by
      rw [show conjugateBy g (Subgroup.zpowers (g⁻¹ * x * g)) =
          (Subgroup.zpowers (g⁻¹ * x * g)).map (MulAut.conj g).toMonoidHom from rfl,
        MonoidHom.map_zpowers]
      congr 1; simp [MulAut.conj_apply]; group
    rw [hz, show conjugateBy g (Subgroup.zpowers (g⁻¹ * x * g)) =
      mapE (MulAut.conj g) (Subgroup.zpowers (g⁻¹ * x * g)) from rfl, nrm_mapE]
    exact ⟨t, htN, by simp [MulAut.conj_apply]⟩
  intro x hxP hx
  -- `x ∈ P₁`
  have hxP1 : x ∈ PP1 S := by
    by_contra hn
    have := B.orderOf_outer hq hK hG hP1P hPc hPn hN1c hm hxP hn
    omega
  obtain ⟨c, hc, f, hf, rfl⟩ := B.exists_zcen_mul_FF hq hK hG hP1P hPc hPn hxP1
  have hcJ : S.J * c * S.J⁻¹ = c⁻¹ := by
    have : c ∈ CC S hq hK hcT hG := hZ ▸ hc
    exact this.2
  have hfJ : f * S.J = S.J * f := FF_comm_J hf
  have hfP1 : f ∈ PP1 S := FF_le_PP1 hq hcT hf
  have hcP1 : c ∈ PP1 S := B.zcen_le_PP1 hq hK hG hP1P hPc hPn hc
  by_cases hf1 : f = 1
  · -- `x = c ∈ Z`: `J` inverts it
    subst hf1
    refine ⟨S.J, hJ2, ?_⟩
    apply Subgroup.mem_normalizer_zpowers_of_conj_mem
    rw [mul_one, hcJ]; exact Subgroup.inv_mem _ (Subgroup.mem_zpowers c)
  by_cases hc1 : c = 1
  · -- `x = f ∈ F`: `J` centralizes it
    subst hc1
    refine ⟨S.J, hJ2, Subgroup.mem_normalizer_zpowers_of_commute ?_⟩
    rw [one_mul]; exact hfJ.symm
  -- mixed case: `x = c f` is `P`-conjugate to `f`
  have hfZ : f ∉ zcen P := by
    intro h
    have : f ∈ CC S hq hK hcT hG := hZ ▸ h
    have h2 := this.2
    have hf' : f = f⁻¹ := by rw [← h2, ← hfJ]; group
    have hff : f * f = 1 := by nth_rewrite 2 [hf']; exact mul_inv_cancel f
    have h3 : orderOf f ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [sq]; exact hff)
    have hf3 : orderOf f = 3 := orderOf_eq_prime (PP1_pow_three hq hK hcT hG hfP1) hf1
    rw [hf3] at h3; omega
  have hCPf : P ⊓ Subgroup.centralizer {f} = PP1 S := by
    apply le_antisymm
    · rintro y ⟨hyP, hyC⟩
      by_contra hyP1
      have hfC : f ∈ Subgroup.centralizer ({y} : Set G) :=
        Subgroup.mem_centralizer_singleton_iff.mpr
          (Subgroup.mem_centralizer_singleton_iff.mp hyC).symm
      rw [B.centralizer_outer hq hK hG hP1P hPc hPn hN1c hm hyP hyP1] at hfC
      have hcomm : ∀ a ∈ Subgroup.zpowers y, ∀ z ∈ zcen P, a * z = z * a := by
        intro a ha z hz
        exact ((mem_zcen.mp hz).2 a (P.zpowers_le.mpr hyP ha)).symm
      obtain ⟨a, ha, z, hz, rfl⟩ := Subgroup.exists_mul_of_mem_sup_of_commute hcomm hfC
      obtain ⟨j, rfl⟩ := Subgroup.mem_zpowers_iff.mp ha
      have hy9 := B.orderOf_outer hq hK hG hP1P hPc hPn hN1c hm hyP hyP1
      have hy3 := B.cube_mem_zcen hq hK hG hP1P hPc hPn hN1c hyP hyP1
      have hzP1 : z ∈ PP1 S := B.zcen_le_PP1 hq hK hG hP1P hPc hPn hz
      have hyj : y ^ j ∈ PP1 S := by
        have : y ^ j = y ^ j * z * z⁻¹ := by group
        rw [this]; exact (PP1 S).mul_mem hfP1 ((PP1 S).inv_mem hzP1)
      by_cases h3j : (3 : ℤ) ∣ j
      · obtain ⟨i, rfl⟩ := h3j
        apply hfZ
        rw [zpow_mul]
        exact (zcen P).mul_mem ((zcen P).zpow_mem (by exact_mod_cast hy3) i) hz
      · apply hyP1
        set r := j % 9 with hr
        have h0 : 0 ≤ r := Int.emod_nonneg _ (by norm_num)
        have h1 : r < 9 := Int.emod_lt_of_pos _ (by norm_num)
        have h3r : r % 3 ≠ 0 := by omega
        have hmod : (j * r ^ 5) % 9 = (r * r ^ 5) % 9 :=
          ((Int.mod_modEq j 9).symm.mul_right (r ^ 5))
        have hr6 : (r * r ^ 5) % 9 = 1 := by
          interval_cases r <;> first | omega | norm_num
        have hy9' : orderOf y = 9 := hy9
        have : y = (y ^ j) ^ (r ^ 5) := by
          rw [← zpow_mul, ← zpow_mod_orderOf, hy9']
          push_cast
          rw [hmod, hr6, zpow_one]
        rw [this]
        exact (PP1 S).zpow_mem hyj _
    · intro y hy
      exact ⟨hP1P hy, Subgroup.mem_centralizer_singleton_iff.mpr
        (PP1_comm hq hK hcT hG hy hfP1)⟩
  -- the `P`-class of `f` is `f Z`
  set T : Set G := (fun z => z * f) '' (zcen P : Set G)
  have hTc : T.ncard = h.q := by
    rw [Set.ncard_image_of_injective _ (mul_left_injective f), ← Nat.card_coe_set_eq,
      SetLike.coe_sort_coe, B.card_zcen hq hK hG hP1P hPc hPn]
  have hT : ∀ u ∈ P, u * f * u⁻¹ ∈ T := by
    intro u hu
    refine ⟨u * f * u⁻¹ * f⁻¹, ?_, by group⟩
    have hcomm := B.commutator_PP1_eq_zcen hq hK hG hP1P hPc hPn
    rw [← hcomm]
    have := Subgroup.commutator_mem_commutator hfP1 hu
    rw [commutatorElement_def] at this
    have e : u * f * u⁻¹ * f⁻¹ = (f * u * f⁻¹ * u⁻¹)⁻¹ := by group
    rw [e]; exact Subgroup.inv_mem _ this
  have hcard : Nat.card P = T.ncard * Nat.card ↥(P ⊓ Subgroup.centralizer {f}) := by
    rw [hTc, hCPf, card_PP1 hq hK hcT hG, hPc]; ring
  obtain ⟨u, hu, hux⟩ := Subgroup.exists_conj_eq_of_card_eq P f T hT hcard ⟨c, hc, rfl⟩
  refine ⟨u * S.J * u⁻¹, by rw [_root_.orderOf_conj]; exact hJ2, Subgroup.mem_normalizer_zpowers_of_commute ?_⟩
  have hux' : u * f * u⁻¹ = c * f := hux
  rw [← hux']
  calc u * S.J * u⁻¹ * (u * f * u⁻¹) = u * (S.J * f) * u⁻¹ := by group
    _ = u * (f * S.J) * u⁻¹ := by rw [hfJ]
    _ = u * f * u⁻¹ * (u * S.J * u⁻¹) := by group

/-- **`three_norm_even` on TauCeti's `²G₂(3^(2m+1))`** (Janko–Thompson Theorem A for Axiom's
model gives Ward's hypothesis). -/
theorem reeThreeNormEven (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid) :
    ReeThreeNormEven (ReeGroup m hv) := by
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  haveI := charP_gf m
  obtain ⟨e⟩ := ree_equiv_gamma m hv
  have hK : Nat.card (GaloisField 3 (2 * m + 1)) = 3 ^ (2 * m + 1) :=
    GaloisField.card 3 (2 * m + 1) (by omega)
  haveI := finite_gamma hK
  obtain ⟨h⟩ := CFSG.Walter.Ree.Model.small_Ree_reeTypeHyp m (one_le_of_valid hv)
    (GaloisField 3 (2 * m + 1)) hK
  have h3 := threeNormEven_of_hyp h
  intro x hx
  have := h3 (e x) (by rw [MulEquiv.orderOf_eq, hx])
  rwa [card_nrm_mapE e x] at this

end CDCompact.ReeStdProof
