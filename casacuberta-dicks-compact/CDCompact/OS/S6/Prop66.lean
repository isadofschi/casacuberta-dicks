/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Prop66Core
import CDCompact.FiniteSimpleGroups.U3.EvenRep.Basic
import CDCompact.OS.S6.Prop64Perm
import CDCompact.OS.S6.U3EvenRep.Main
import TauCeti.LinearAlgebra.Projectivization.PSL.Simple
import CDCompact.OS.S1.FamilyTransfer
import CDCompact.Shared.GroupTheory.Subgroup.Maximal
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# [OS02, Prop. 6.6]: `U₃(2^k)`, chain level

* `u3_cases`: by induction every `M₄^{q₀}` with `q₀ > 2` is in `F` (`NoU` of `U₃(q₀)`, and of
  `PGU₃(q₀) ⊵ U₃(q₀)`); by [OS02, Prop. 6.4] (`osProp64Perm`) applied to `M2L ≅ L₂(q)`, either
  `M2L ∈ F`, and then `F = MAX`, or `F ∩ 𝒮(M2L) = SLV`, and then `F = SLV` and every `M₄^{q₀}` has
  `q₀ = 2` (otherwise `M₄^{q₀} ∈ F` meets a conjugate of `M2L` in a nonsolvable `L₂(q₀)`). The
  two cases `F = MAX` and `F = SLV` are treated in parallel.
* `noU_of_data`: in both cases `u3_core` applies (with (1♮) and condition (2) for `MAX`, resp.
  `SLV`).
* `osProp66Perm` (from `osProp64Perm` and `u3EvenDataExt`), by strong induction
  on `k` (the "smallest counterexample" of [OS02]); `osProp66` is the `HasFixedPoints2` form.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_inv_conjugateBy conjugateBy_lt_conjugateBy conjugateBy_mono isSolvable_conjugateBy)
open Subgroup (isSolvable_of_le)
open scoped MatrixGroups
open TauCeti CDCompact.OS5

namespace CDCompact.RankOne

variable {G : Type} [Group G] [Finite G] {k : ℕ}

lemma IsU3SubIndex.ne_zero {j : ℕ} (D : U3EvenData G k) (hj : IsU3SubIndex k j) : j ≠ 0 := by
  rintro rfl
  have := zero_dvd_iff.mp hj.1
  have := D.two_le
  omega

lemma IsU3SubIndex.lt {j : ℕ} (D : U3EvenData G k) (hj : IsU3SubIndex k j) : j < k := by
  have hj0 := hj.ne_zero D
  have h2 := hj.2.1.two_le
  have hk : j * (k / j) = k := Nat.mul_div_cancel' hj.1
  calc j < j * 2 := by omega
    _ ≤ j * (k / j) := Nat.mul_le_mul_left _ h2
    _ = k := hk

lemma U3EvenData.even_M1 (D : U3EvenData G k) : Even (Nat.card D.M1) :=
  even_of_u3d D.card_M1 ((Nat.even_pow.mpr ⟨(Nat.even_pow' D.k_ne_zero).mpr even_two, by norm_num⟩).mul_right _)

lemma U3EvenData.even_M2 (D : U3EvenData G k) : Even (Nat.card D.M2) :=
  even_of_u3d D.card_M2 ((((Nat.even_pow' D.k_ne_zero).mpr even_two).mul_right _).mul_right _)

lemma U3EvenData.even_M3 (D : U3EvenData G k) : Even (Nat.card D.M3) :=
  even_of_u3d D.card_M3 ((by decide : Even 6).mul_right _)

lemma U3EvenData.even_M4 (D : U3EvenData G k) {j : ℕ} (hj : IsU3SubIndex k j) :
    Even (Nat.card (D.M4 j)) :=
  even_of_u3d (D.card_M4 j hj) ((((Nat.even_pow.mpr ⟨(Nat.even_pow' (hj.ne_zero D)).mpr even_two,
    by norm_num⟩).mul_right _).mul_right _).mul_right _)

/-- The isomorphism `M ≅ M4 j` for an automorphic image. -/
noncomputable def equivM4 (D : U3EvenData G k) {j : ℕ} {M : Subgroup G} {σ : G ≃* G}
    (hσ : M.map σ.toMonoidHom = D.M4 j) : M ≃* D.M4 j :=
  (M.equivMapOfInjective σ.toMonoidHom σ.injective).trans (MulEquiv.subgroupCongr hσ)

lemma card_eq_M4 (D : U3EvenData G k) {j : ℕ} {M : Subgroup G} {σ : G ≃* G}
    (hσ : M.map σ.toMonoidHom = D.M4 j) : Nat.card M = Nat.card (D.M4 j) :=
  Nat.card_congr (equivM4 D hσ).toEquiv
/-- The odd order maximal subgroups are the conjugates of `M₅`. -/
lemma coatom_odd (D : U3EvenData G k) {M : Subgroup G} (hM : IsCoatom M)
    (ho : Odd (Nat.card M)) : ∃ g : G, conjugateBy g D.M5 = M := by
  have ne : ∀ {X : Subgroup G}, Even (Nat.card X) → Nat.card M = Nat.card X → False :=
    fun hX h => (Nat.not_even_iff_odd.mpr ho) (h ▸ hX)
  rcases D.max_cover M hM with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨j, hj, σ, hσ⟩
  · exact (ne D.even_M1 (card_conjugateBy g _)).elim
  · exact (ne D.even_M2 (card_conjugateBy g _)).elim
  · exact (ne D.even_M3 (card_conjugateBy g _)).elim
  · exact ⟨g, rfl⟩
  · exact (ne (D.even_M4 hj) (card_eq_M4 D hσ)).elim

/-- `M₂ = ⟨c⟩ ⊔ M2L` with `c` centralizing `M2L`. -/
lemma M2_eq_sup (D : U3EvenData G k) :
    ∃ c : G, c ∈ Subgroup.normalizer (D.M2L : Set G) ∧ D.M2 = Subgroup.zpowers c ⊔ D.M2L := by
  haveI := D.M2C_cyclic
  obtain ⟨⟨c, hcC⟩, hgen⟩ := IsCyclic.exists_generator (α := D.M2C)
  have hz : Subgroup.zpowers c = D.M2C := by
    refine le_antisymm (Subgroup.zpowers_le.mpr hcC) fun x hx => ?_
    obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp (hgen ⟨x, hx⟩)
    exact Subgroup.mem_zpowers_iff.mpr ⟨n, by simpa using congrArg Subtype.val hn⟩
  refine ⟨c, Subgroup.mem_normalizer_iff.mpr fun h => ⟨fun hh => ?_, fun hh => ?_⟩, ?_⟩
  · rw [D.M2C_comm c hcC h hh, mul_inv_cancel_right]
    exact hh
  · have e : h = c⁻¹ * (c * h * c⁻¹) * c := by group
    rw [e, D.M2C_comm c⁻¹ (inv_mem hcC) _ hh, inv_mul_cancel_right]
    exact hh
  · rw [hz, D.M2C_sup]

/-- `NoU` for `M₄^{q₀}`, `q₀ = 2^j ≥ 4`, from `NoU` of `U₃(q₀)`. -/
lemma noU_M4 (D : U3EvenData G k) {j : ℕ} (hj : IsU3SubIndex k j) (h2 : 2 ≤ j)
    (hIH : ∀ (hj0 : 0 < j) (hv : (LieTypeIndex.twistedA 2 ⟨2, j, Nat.prime_two, hj0⟩).Valid),
      NoU (U3Group ⟨2, j, Nat.prime_two, hj0⟩ hv)) : NoU (D.M4 j) := by
  have hj0 : 0 < j := by omega
  have h3 : 3 ≤ 2 ^ j :=
    calc 3 ≤ 2 ^ 2 := by norm_num
      _ ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) h2
  have hv : (LieTypeIndex.twistedA 2 ⟨2, j, Nat.prime_two, hj0⟩).Valid :=
    ⟨⟨le_rfl, fun _ => h3⟩, fun h => h⟩
  rcases (Nat.dvd_prime Nat.prime_three).mp
      ((Nat.gcd_dvd_right _ _).trans (u3d_dvd_three (2 ^ k))) with h1 | h1
  · obtain ⟨e⟩ := D.M4_iso j hj0 hv hj h1
    exact noU_of_equiv e (hIH hj0 hv)
  · obtain ⟨U, hUM, hUn, hcard, ⟨e⟩⟩ := D.M4_pgu j hj0 hv hj h1
    haveI := hUn
    refine noU_of_normal (U.subgroupOf (D.M4 j)) ?_
      (noU_of_equiv ((Subgroup.subgroupOfEquivOfLe hUM).trans e) (hIH hj0 hv))
    apply Group.isSolvable_of_prime_card
    have hq := Subgroup.card_eq_card_quotient_mul_card_subgroup (U.subgroupOf (D.M4 j))
    have hU : Nat.card (U.subgroupOf (D.M4 j)) = Nat.card U :=
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hUM).toEquiv
    rw [hU, hcard] at hq
    have hpos : 0 < Nat.card U := Nat.card_pos
    have : Nat.card (↥(D.M4 j) ⧸ U.subgroupOf (D.M4 j)) = 3 :=
      (Nat.eq_of_mul_eq_mul_right hpos hq).symm
    rw [this]
    exact Nat.prime_three

/-- **The two cases** `F = MAX` and `F = SLV` (with `q₀ = 2` for every `M₄^{q₀}`). -/
theorem u3_cases (D : U3EvenData G k)
    (hInd : ∀ j, IsU3SubIndex k j → 2 ≤ j → NoU (D.M4 j))
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hU : OSChain.InUPerm G F) :
    F = {H : Subgroup G | H ≠ ⊤} ∨ (F = SLV G ∧ ∀ j, IsU3SubIndex k j → j = 1) := by
  haveI : Finite (Subgroup G) := Subgroup.instFinite
  obtain ⟨c, hcN, hM2⟩ := M2_eq_sup D
  have hM4mem : ∀ {j : ℕ} {M : Subgroup G} {σ : G ≃* G}, IsU3SubIndex k j → 2 ≤ j →
      M.map σ.toMonoidHom = D.M4 j → M ∈ F := fun hj h2 hσ =>
    mem_of_noU hF hU _ (noU_of_equiv (equivM4 D hσ) (hInd _ hj h2))
  have hM4one : ∀ {j : ℕ} {M : Subgroup G} {σ : G ≃* G}, j = 1 → IsU3SubIndex k j →
      M.map σ.toMonoidHom = D.M4 j → Group.IsSolvable M := by
    rintro j M σ rfl hj hσ
    exact Group.isSolvable_of_mulEquiv (equivM4 D hσ) (D.rep.M4_one_solvable hj)
  by_cases hL : D.M2L ∈ F
  · -- `F = MAX`
    left
    have hM2F : D.M2 ∈ F := by
      rw [hM2]
      exact hF.ext_mem D.M2L hL _ le_sup_right (Subgroup.normal_subgroupOf_zpowers_sup D.M2L hcN)
        (Subgroup.isSolvable_quotient_zpowers_sup D.M2L hcN
          (Subgroup.normal_subgroupOf_zpowers_sup D.M2L hcN))
    have hcoat : ∀ M : Subgroup G, IsCoatom M → M ∈ F := by
      intro M hM
      rcases D.max_cover M hM with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨j, hj, σ, hσ⟩
      · exact mem_of_solvable hF _ (isSolvable_conjugateBy g D.M1_solvable)
      · exact hF.conj_mem _ hM2F g
      · exact mem_of_solvable hF _ (isSolvable_conjugateBy g D.M3_solvable)
      · exact mem_of_solvable hF _ (isSolvable_conjugateBy g D.M5_solvable)
      · by_cases h1 : j = 1
        · exact mem_of_solvable hF _ (hM4one h1 hj hσ)
        · exact hM4mem hj (by have := hj.ne_zero D; omega) hσ
    ext H
    refine ⟨fun h hH => hF.top_notMem (hH ▸ h), fun hH => ?_⟩
    obtain ⟨C, hC, hHC⟩ := (eq_top_or_exists_le_coatom H).resolve_left hH
    exact hF.le_mem C (hcoat C hC) H hHC
  · -- `F ∩ 𝒮(M2L) = SLV`
    right
    have hFL := sep_famRes D.M2L hF hL
    have hUL := inUPerm_famRes D.M2L hF hU
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    obtain ⟨e⟩ := D.M2L_iso
    have h4 : 4 ≤ Nat.card (GaloisField 2 k) := by
      rw [GaloisField.card 2 k D.k_ne_zero]
      calc 4 = 2 ^ 2 := by norm_num
        _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) D.two_le
    haveI : IsSimpleGroup PSL(2, GaloisField 2 k) :=
      Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_four_le_natCard h4
    haveI : IsSimpleGroup D.M2L := e.isSimpleGroup
    have hc : Subgroup.centralizer ((⊤ : Subgroup D.M2L) : Set D.M2L) = ⊥ := by
      rw [Subgroup.coe_top, Subgroup.centralizer_univ]
      rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (Subgroup.center D.M2L)
        with h | h
      · exact h
      · exfalso
        apply hL
        refine mem_of_solvable hF _ (isSolvable_of_comm fun a b => ?_)
        exact (Subgroup.mem_center_iff.mp (h ▸ Subgroup.mem_top a) b).symm
    have hPSL : IsPSL2 (⊤ : Subgroup D.M2L) 2 k := ⟨Nat.prime_two, ⟨Subgroup.topEquiv.trans e⟩⟩
    have hFLeq : famRes D.M2L F = SLV D.M2L :=
      (((osProp64Perm D.M2L ⊤ inferInstance hc _ hFL).1 2 k (by have := D.two_le; omega) hPSL).mp
        hUL).2.1
    have hres : ∀ Y ∈ F, Y ≤ D.M2L → Group.IsSolvable Y := by
      intro Y hY hYL
      have hmap : (Y.comap D.M2L.subtype).map D.M2L.subtype = Y := by
        rw [Subgroup.map_comap_eq, Subgroup.range_subtype, inf_eq_right.mpr hYL]
      have hmem : Y.comap D.M2L.subtype ∈ famRes D.M2L F := by
        rw [mem_famRes, hmap]; exact hY
      rw [hFLeq] at hmem
      have := (Subgroup.isSolvable_map_iff_of_injective D.M2L.subtype_injective _).mpr hmem
      rwa [hmap] at this
    have hj1 : ∀ j, IsU3SubIndex k j → j = 1 := by
      intro j hj
      by_contra hne
      have h2 : 2 ≤ j := by have := hj.ne_zero D; omega
      have hσ : (D.M4 j).map (MulEquiv.refl G).toMonoidHom = D.M4 j := by
        ext x; simp
      obtain ⟨g, hns⟩ := D.rep.M4_M2L j hj h2 (D.M4 j) (MulEquiv.refl G) hσ
      have hYF : D.M4 j ⊓ conjugateBy g D.M2L ∈ F :=
        hF.le_mem _ (hM4mem hj h2 hσ) _ inf_le_left
      have hY' : conjugateBy g⁻¹ (D.M4 j ⊓ conjugateBy g D.M2L) ≤ D.M2L := by
        have := conjugateBy_mono (g := g⁻¹) (inf_le_right : D.M4 j ⊓ conjugateBy g D.M2L ≤ conjugateBy g D.M2L)
        rwa [conjugateBy_inv_conjugateBy] at this
      have hs := hres _ (hF.conj_mem _ hYF g⁻¹) hY'
      have := isSolvable_conjugateBy g hs
      rw [Subgroup.conjugateBy_conjugateBy_inv] at this
      exact hns this
    refine ⟨?_, hj1⟩
    ext H
    refine ⟨fun hH => ?_, fun hH => mem_of_solvable hF H hH⟩
    have hHt : H ≠ ⊤ := fun h => hF.top_notMem (h ▸ hH)
    obtain ⟨C, hC, hHC⟩ := (eq_top_or_exists_le_coatom H).resolve_left hHt
    show Group.IsSolvable H
    rcases D.max_cover C hC with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨j, hj, σ, hσ⟩
    · exact isSolvable_of_le hHC (isSolvable_conjugateBy g D.M1_solvable)
    · have hle : conjugateBy g⁻¹ H ≤ Subgroup.zpowers c ⊔ D.M2L := by
        have := conjugateBy_mono (g := g⁻¹) hHC
        rw [conjugateBy_inv_conjugateBy] at this
        rwa [hM2] at this
      have hs := solvable_of_le_sup_zpowers hF D.M2L hcN hres (hF.conj_mem H hH g⁻¹) hle
      have := isSolvable_conjugateBy g hs
      rwa [Subgroup.conjugateBy_conjugateBy_inv] at this
    · exact isSolvable_of_le hHC (isSolvable_conjugateBy g D.M3_solvable)
    · exact isSolvable_of_le hHC (isSolvable_conjugateBy g D.M5_solvable)
    · exact isSolvable_of_le hHC (hM4one (hj1 j hj) hj hσ)

/-- **[OS02, Prop. 6.6]** for a group carrying `U3EvenData`, given `NoU` of the subfield groups. -/
theorem noU_of_data (D : U3EvenData G k)
    (hInd : ∀ j, IsU3SubIndex k j → 2 ≤ j → NoU (D.M4 j)) : NoU G := by
  intro F hF hU
  rcases u3_cases D hInd hF hU with rfl | ⟨rfl, hj1⟩
  · refine u3_core D hF hU (Subgroup.maximal_ne_top_iff.mpr D.M5_coatom) (fun M hM ho => ?_)
      D.rep.gamma_max D.rep.cond2_max
    exact coatom_odd D (Subgroup.maximal_ne_top_iff.mp hM) ho
  · have htop : ¬ Group.IsSolvable (⊤ : Subgroup G) := hF.top_notMem
    have hM5 : Maximal (· ∈ SLV G) D.M5 := by
      refine ⟨D.M5_solvable, fun y hy hle => ?_⟩
      rcases hle.lt_or_eq with hlt | rfl
      · exact absurd (D.M5_coatom.2 y hlt ▸ hy) htop
      · exact le_rfl
    refine u3_core D hF hU hM5 (fun M hM ho => ?_) (D.rep.gamma_slv hj1) (D.rep.cond2_slv hj1)
    have hMt : M ≠ ⊤ := fun h => htop (h ▸ hM.1)
    haveI : Finite (Subgroup G) := Subgroup.instFinite
    obtain ⟨C, hC, hMC⟩ := (eq_top_or_exists_le_coatom M).resolve_left hMt
    have hsolvC : Group.IsSolvable C → C = M := fun hs => le_antisymm (hM.2 hs hMC) hMC
    have ne : ∀ {X : Subgroup G}, Even (Nat.card X) → Nat.card M = Nat.card X → False :=
      fun hX h => (Nat.not_even_iff_odd.mpr ho) (h ▸ hX)
    rcases D.max_cover C hC with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨j, hj, σ, hσ⟩
    · have e := hsolvC (isSolvable_conjugateBy g D.M1_solvable)
      exact (ne D.even_M1 (e ▸ card_conjugateBy g _)).elim
    · exfalso
      have hle : conjugateBy g⁻¹ M ≤ D.M2 := by
        have := conjugateBy_mono (g := g⁻¹) hMC
        rwa [conjugateBy_inv_conjugateBy] at this
      obtain ⟨K, hlt, -, hK⟩ := D.rep.M2_odd _ hle (by rwa [card_conjugateBy])
      have hlt' : M < conjugateBy g K := by
        have := conjugateBy_lt_conjugateBy (g := g) hlt
        rwa [Subgroup.conjugateBy_conjugateBy_inv] at this
      exact absurd (hM.2 (isSolvable_conjugateBy g hK) hlt'.le) (not_le_of_gt hlt')
    · have e := hsolvC (isSolvable_conjugateBy g D.M3_solvable)
      exact (ne D.even_M3 (e ▸ card_conjugateBy g _)).elim
    · exact ⟨g, hsolvC (isSolvable_conjugateBy g D.M5_solvable)⟩
    · obtain rfl := hj1 j hj
      have e := hsolvC (Group.isSolvable_of_mulEquiv (equivM4 D hσ) (D.rep.M4_one_solvable hj))
      exact (ne (D.even_M4 hj) (e ▸ card_eq_M4 D hσ)).elim

lemma finite_of_data {k : ℕ} {A : Type} [Group A] (D : U3EvenData A k) : Finite A := by
  apply Nat.finite_of_card_ne_zero
  intro h0
  have h := D.card_G
  rw [h0, zero_mul] at h
  have h4 : 4 ≤ 2 ^ k :=
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) D.two_le
  have hsq : 4 ≤ (2 ^ k) ^ 2 := le_trans h4 (Nat.le_self_pow two_ne_zero _)
  have h1 : 0 < (2 ^ k) ^ 2 - 1 := by omega
  have h2 : 0 < (2 ^ k) ^ 3 := by positivity
  have h3 : 0 < (2 ^ k) ^ 3 + 1 := by omega
  have := Nat.mul_pos (Nat.mul_pos h2 h1) h3
  omega

/-- **[OS02, Prop. 6.6]**, chain level, by strong induction on the exponent. -/
theorem noU_U3 :
    ∀ k : ℕ, ∀ (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid), q.p = 2 →
      q.exponent = k → NoU (U3Group q hv) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro q hv hp hk
    obtain ⟨D⟩ := u3EvenDataExt q hv hp
    subst hk
    haveI := finite_of_data D
    exact noU_of_data D fun j hj h2 => noU_M4 D hj h2 fun hj0 hv' =>
      ih j (hj.lt D) ⟨2, j, Nat.prime_two, hj0⟩ hv' rfl rfl

/-- **[OS02, Prop. 6.6], chain form**: for `q = 2^k > 2`, no separating
family of `U₃(q)` is in `𝒰`.

**[OS02, Prop. 6.6], chain form** (`osProp66Perm`), from [OS02, Prop. 6.4] (chain form) and the
`U₃(2^k)` data (`u3EvenDataExt`). -/
theorem osProp66Perm :
    ∀ (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid), q.p = 2 →
      ∀ F : Set (Subgroup (U3Group q hv)), IsSeparatingFamily F → ¬ OSChain.InUPerm _ F :=
  fun q hv hp F hF => noU_U3 q.exponent q hv hp rfl F hF

/-- **[OS02, Prop. 6.6]**.

**[OS02, Prop. 6.6]** (`osProp66`): for `q = 2^k > 2`, `U₃(q)` has a fixed point on every
2-dimensional acyclic complex (any cardinality), from the chain form `osProp66Perm` (Lemma 1.2
and `InU ⇒ InUPerm`, `hasFixedPoints2_of_notInUPerm`). -/
theorem osProp66 :
    ∀ (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid), q.p = 2 →
      HasFixedPoints2 (U3Group q hv) := fun q hv hp => by
  obtain ⟨D⟩ := u3EvenDataExt q hv hp
  have := finite_of_data D
  exact hasFixedPoints2_of_notInUPerm (osProp66Perm q hv hp)

end CDCompact.RankOne
