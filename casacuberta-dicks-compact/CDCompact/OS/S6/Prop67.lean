/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Prop67Torus
import CDCompact.OS.S6.Prop67Base
import CDCompact.OS.S5.Prop511
import CDCompact.OS.S5.Prop514
import CDCompact.OS.S5.Cor57Acyclic
import CDCompact.OS.S3.Lemma31
import CDCompact.OS.Chain.InUBridge
import CDCompact.OS.AppE.PropE3
import CDCompact.OS.S6.Lemma63Main
import CDCompact.FiniteSimpleGroups.Ree.Rep.Main
import CDCompact.Shared.GroupTheory.Subgroup.Maximal
import CDCompact.Shared.GroupTheory.Subgroup.Normalizer

/-!
# [OS02, Prop. 6.7]: `²G₂(q)`, `q = 3^(2m+1)`, chain level

`osProp67Perm` (the Ree data: `ReeRep.reeDataExt`; Zsigmondy:
`Nat.exists_prime_dvd_pow_sub_one_primitive`; [OS02, Lemma 6.3]: `osLemma63Perm`),
by strong induction on `m` (the "minimal counterexample" of [OS02]; `ReeIH`), and the
`HasFixedPoints2` form `osProp67`.

Let `(G, F) ∈ 𝒰` with `F` separating.

1. **Maximal members** (`maximal_struct`). Every maximal subgroup not conjugate to `M2` lies in
   `F` (`coatom_mem`: `M1, M3, M4±` are solvable, the subfield subgroups by `mem_of_M5`). Hence a
   maximal member of `F` is a maximal subgroup of `G`, or lies in a conjugate `gM2g⁻¹` of
   `M2 = C_G(z)` and then contains `gzg⁻¹` (which normalizes it; maximal members are
   self-normalizing).
2. **`Δ(F_{>1})/G` connected with `H₁ = 0`**: [OS02, Prop. 5.11] *applied to `F` itself*. Its
   primewise hypothesis is [OS02, Cor. 5.7] for `F` (`osCor57AcyclicPerm`, under `𝒰`); (1a) holds
   for every maximal member (`ReeRep.coatom_norm_even` for maximal subgroups; the central
   involution `gzg⁻¹` otherwise); all maximal members have even order, so (2) is empty.
   The reduction to `F = MAX` by [OS02, Prop. 5.12] is not used here.
3. **Disconnected link** ([OS02, Prop. 5.14] with `F₀` = maximal ∪ critical members). For a
   Zsigmondy prime `p` of `3^{6(2m+1)} - 1` dividing `|C|`, `M = M4± = C ⋊ C₆`: members of the
   link have order prime to `p` (a subgroup of order `p` of `C` lies only in the maximal
   subgroup `M`), are not inside `C` (Lemma 3.1(b) with `Ĥ = M`, using `ReeRep.MpC_hull` /
   `MmC_hull` and Lemma 3.1(a)), and `Setup.not_nerveConnectedIn` applies.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_eq_of_mem_normalizer conjugateBy_lt_conjugateBy conjugateBy_mul conjugateBy_one conjugateBy_zpowers mem_conjugateBy normalizer_conjugateBy)
open TauCeti CDCompact.OS5

namespace CDCompact.RankOne.Ree67

variable {G : Type} [Group G] [Finite G] {m : ℕ}

omit [Finite G] in
/-- `gzg⁻¹` (`z ∈ M2Z`) commutes with `gM2g⁻¹ ⊆ C_G(gzg⁻¹)`. -/
lemma comm_conj_M2 (D : ReeData G m) (g : G) {z y : G} (hz : z ∈ conjugateBy g D.M2Z)
    (hy : y ∈ conjugateBy g D.M2) : z * y = y * z := by
  rw [mem_conjugateBy] at hz hy
  have hy' : g⁻¹ * y * g ∈ Subgroup.centralizer (D.M2Z : Set G) := by
    rw [D.M2_centralizer]; exact hy
  have h := Subgroup.mem_centralizer_iff.mp hy' _ hz
  calc z * y = g * ((g⁻¹ * z * g) * (g⁻¹ * y * g)) * g⁻¹ := by group
    _ = g * ((g⁻¹ * y * g) * (g⁻¹ * z * g)) * g⁻¹ := by rw [h]
    _ = y * z := by group

private lemma two_dvd_three_pow_sub_one (n : ℕ) : 2 ∣ 3 ^ n - 1 := by
  have := three_pow_mod_two n
  have := one_le_three_pow n
  omega

/-- A subgroup of order at most `6(2q + 1)` is proper. -/
lemma ne_top_of_card_le (D : ReeData G m) {M : Subgroup G}
    (h : Nat.card M ≤ 6 * (2 * 3 ^ (2 * m + 1) + 1)) : M ≠ ⊤ := by
  intro hM
  rw [hM, Subgroup.card_top, D.card_G] at h
  have h27 : 27 ≤ 3 ^ (2 * m + 1) :=
    (Nat.pow_le_pow_right (by norm_num) (by have := D.one_le; omega) : 3 ^ 3 ≤ _)
  obtain ⟨r, hr⟩ : ∃ r, 3 ^ (2 * m + 1) = r + 27 := ⟨3 ^ (2 * m + 1) - 27, by omega⟩
  rw [hr, show r + 27 - 1 = r + 26 by omega] at h
  have h1 : (r + 27) ^ 3 ≤ (r + 27) ^ 3 * ((r + 27) ^ 3 + 1) * (r + 26) :=
    le_trans (Nat.le_mul_of_pos_right _ (by omega)) (Nat.le_mul_of_pos_right _ (by omega))
  have h2 : 6 * (2 * (r + 27) + 1) < (r + 27) ^ 3 := by
    nlinarith [Nat.zero_le (r ^ 3), Nat.zero_le (r ^ 2), Nat.zero_le r]
  omega

lemma Mp_ne_top (D : ReeData G m) : D.Mp ≠ ⊤ := by
  refine ne_top_of_card_le D ?_
  rw [D.card_Mp]
  have hs : 3 ^ (m + 1) ≤ 3 ^ (2 * m + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  generalize 3 ^ (m + 1) = s at *
  generalize 3 ^ (2 * m + 1) = q at *
  omega

lemma Mm_ne_top (D : ReeData G m) : D.Mm ≠ ⊤ := by
  refine ne_top_of_card_le D ?_
  rw [D.card_Mm]
  generalize 3 ^ (m + 1) = s
  generalize 3 ^ (2 * m + 1) = q
  omega

/-- Maximal subgroups of `²G₂(q)` have even order. -/
lemma coatom_even (D : ReeData G m) {Co : Subgroup G} (hCo : IsCoatom Co) :
    Even (Nat.card Co) := by
  rw [even_iff_two_dvd]
  rcases D.max_cover Co hCo with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ |
      ⟨j, hj, hcard, -⟩
  · rw [card_conjugateBy, D.card_M1]; exact Dvd.dvd.mul_left (two_dvd_three_pow_sub_one _) _
  · rw [card_conjugateBy, D.card_M2, ← pow_mul]; exact Dvd.dvd.mul_left (two_dvd_three_pow_sub_one _) _
  · rw [card_conjugateBy, D.card_M3]; exact Dvd.dvd.mul_right (by norm_num) _
  · rw [card_conjugateBy, D.card_Mp]; exact Dvd.dvd.mul_right (by norm_num) _
  · rw [card_conjugateBy, D.card_Mm]; exact Dvd.dvd.mul_right (by norm_num) _
  · rw [hcard]
    exact Dvd.dvd.mul_left (two_dvd_three_pow_sub_one _) _

section Step

variable (D : ReeData G m) (ih : ReeIH m) {F : Set (Subgroup G)}
  (hF : IsSeparatingFamily F) (hU : OSChain.InUPerm G F)
include D ih hF hU

/-- Every maximal subgroup not conjugate to `M2` lies in `F`. -/
theorem coatom_mem {Co : Subgroup G} (hCo : IsCoatom Co) (hn : ∀ g : G, Co ≠ conjugateBy g D.M2) :
    Co ∈ F := by
  rcases D.max_cover Co hCo with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ |
      h5
  · exact hF.conj_mem _ (mem_of_solvable hF _ D.M1_solvable) g
  · exact absurd rfl (hn g)
  · exact hF.conj_mem _ (mem_of_solvable hF _ D.M3_solvable) g
  · exact hF.conj_mem _ (mem_of_solvable hF _ D.Mp_solvable) g
  · exact hF.conj_mem _ (mem_of_solvable hF _ D.Mm_solvable) g
  · exact mem_of_M5 D ih hF hU h5

/-- **Maximal members of `F`** (step 1). -/
theorem maximal_struct {M' : Subgroup G} (hM' : Maximal (· ∈ F) M') :
    IsCoatom M' ∨ ∃ g : G, M' ≤ conjugateBy g D.M2 ∧ conjugateBy g D.M2Z ≤ M' := by
  obtain ⟨Co, hCo, hle⟩ := Subgroup.exists_isCoatom_le (H := M') fun h => hF.top_notMem (h ▸ hM'.1)
  by_cases hn : ∀ g : G, Co ≠ conjugateBy g D.M2
  · left
    have := Maximal.eq_of_le hM' (coatom_mem D ih hF hU hCo hn) hle
    rwa [this]
  · right
    push_neg at hn
    obtain ⟨g, rfl⟩ := hn
    refine ⟨g, hle, fun z hz => ?_⟩
    have hN := normalizer_eq_of_maximal hF hM'.1
      (fun K hK hle' => (Maximal.eq_of_le hM' hK hle').symm)
    rw [← hN]
    exact Subgroup.centralizer_le_normalizer _
      (Subgroup.mem_centralizer_iff.mpr fun h hh => (comm_conj_M2 D g hz (hle hh)).symm)

theorem maximal_even {M' : Subgroup G} (hM' : Maximal (· ∈ F) M') : Even (Nat.card M') := by
  rcases maximal_struct D ih hF hU hM' with hco | ⟨g, -, hZ⟩
  · exact coatom_even D hco
  · rw [even_iff_two_dvd]
    have := Subgroup.card_dvd_of_le hZ
    rwa [card_conjugateBy, D.card_M2Z] at this

/-- **Condition (1a) of [OS02, Prop. 5.11]** for every maximal member. -/
theorem cond1a {M' : Subgroup G} (hM' : Maximal (· ∈ F) M') {x : G} (hx : x ∈ M')
    (hp : (orderOf x).Prime) (ho : Odd (orderOf x)) :
    Even (Nat.card ↥(M' ⊓ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G))) := by
  rcases maximal_struct D ih hF hU hM' with hco | ⟨g, hle, hZ⟩
  · exact D.rep.coatom_norm_even M' hco x hx hp ho
  · rw [even_iff_two_dvd]
    have hsub : conjugateBy g D.M2Z ≤ M' ⊓ Subgroup.normalizer (Subgroup.zpowers x : Set G) := by
      refine le_inf hZ fun z hz => Subgroup.mem_normalizer_zpowers_of_commute ?_
      exact comm_conj_M2 D g hz (hle hx)
    have := Subgroup.card_dvd_of_le hsub
    rwa [card_conjugateBy, D.card_M2Z] at this

end Step

/-! ### The family `F₀` of [OS02, Prop. 5.14] -/

/-- Maximal and critical members. -/
def famF0 (F : Set (Subgroup G)) : Set (Subgroup G) :=
  {H | Maximal (· ∈ F) H ∨ H ∈ OSChain.Fc F}

lemma famF0_conj {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) : IsConjClosed (famF0 F) := by
  rintro H (hmax | ⟨hHF, hcr⟩) g
  · exact Or.inl (maximal_cj hF hmax g)
  · exact Or.inr ⟨hF.conj_mem H hHF g, (OSChain.chainCritical_conj hF H g).mpr hcr⟩

/-- A nonmaximal critical member lies in two distinct maximal members (Lemma 3.1(a)). -/
lemma two_max {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {K : Subgroup G} (hKF : K ∈ F)
    (hcrit : ChainCritical F K) (hnm : ¬ Maximal (· ∈ F) K) :
    ∃ M₁ M₂, Maximal (· ∈ F) M₁ ∧ Maximal (· ∈ F) M₂ ∧ M₁ ≠ M₂ ∧ K ≤ M₁ ∧ K ≤ M₂ := by
  by_contra hK0
  apply hcrit
  refine osLemma31aChain G F (fun H H' H'' _ hH'' _ h2 => hF.le_mem H'' hH'' H' h2) K hKF ?_
  rintro ⟨𝓜, h𝓜, rfl⟩
  by_cases hem : 𝓜 = ∅
  · rw [hem, sInf_empty] at hKF
    exact hF.top_notMem hKF
  obtain ⟨M, hM⟩ := Set.nonempty_iff_ne_empty.mpr hem
  by_cases hall : ∀ M' ∈ 𝓜, M' = M
  · have : sInf 𝓜 = M :=
      le_antisymm (sInf_le hM) (le_sInf fun M' h => (hall M' h).symm ▸ le_rfl)
    rw [this] at hnm
    exact hnm (h𝓜 M hM)
  · push_neg at hall
    obtain ⟨M', hM', hne⟩ := hall
    exact hK0 ⟨M', M, h𝓜 M' hM', h𝓜 M hM, hne, sInf_le hM', sInf_le hM⟩

/-! ### The link of `M4±` -/

/-- A fixed-point-free power action `x ↦ x^Q` on `C` (`p ∣ |C|`) has `p ∤ Q^i − 1`. -/
lemma p_nd_of_fpf {C : Subgroup G} {p Q : ℕ} (hp : p.Prime) (hpC : p ∣ Nat.card C) (hQ : 1 ≤ Q)
    (hfp : ∀ i, 1 ≤ i → i ≤ 5 → ∀ x ∈ C, x ^ (Q ^ i) = x → x = 1) :
    ∀ i, 1 ≤ i → i ≤ 5 → ¬ p ∣ Q ^ i - 1 := by
  intro i h1 h5 hd
  haveI : Fact p.Prime := ⟨hp⟩
  obtain ⟨y, hy⟩ := exists_prime_orderOf_dvd_card' (G := C) p hpC
  have hy1 : (y : G) ^ p = 1 := by rw [← Subgroup.orderOf_coe] at hy; rw [← hy]; exact pow_orderOf_eq_one _
  obtain ⟨k, hk⟩ := hd
  have hQi : 1 ≤ Q ^ i := Nat.one_le_pow _ _ hQ
  have : (y : G) ^ (Q ^ i) = y := by
    rw [show Q ^ i = p * k + 1 by omega, pow_succ, pow_mul, hy1, one_pow, one_mul]
  have := hfp i h1 h5 y y.2 this
  rw [← Subgroup.orderOf_coe, this, orderOf_one] at hy
  exact hp.one_lt.ne' hy.symm

section Torus

variable (D : ReeData G m) (ih : ReeIH m) {F : Set (Subgroup G)}
  (hF : IsSeparatingFamily F) (hU : OSChain.InUPerm G F)
include D ih hF hU

/-- **[OS02, proof of Prop. 6.7], last paragraph.** -/
theorem torus_link {M C : Subgroup G} {c : G} {p Q : ℕ}
    (S : Setup M C c Q p) (hMco : IsCoatom M) (hMF : M ∈ F)
    (hnrm : ∀ P : Subgroup G, P ≤ C → P ≠ ⊥ → Subgroup.normalizer (P : Set G) = M)
    (hhull : ∀ H K : Subgroup G, H ≠ ⊥ → H ≤ C → H < K → K ≠ ⊤ → K ⊓ M = H →
      ∃ K' : Subgroup G, K < K' ∧ ∀ M' : Subgroup G, IsCoatom M' → K ≤ M' →
        K' ≤ M' ∧ ∀ g : G, M' ≠ conjugateBy g D.M2)
    (hcop : ∀ Co : Subgroup G, IsCoatom Co → p ∣ Nat.card Co → ∃ y : G, Co = conjugateBy y M) :
    Maximal (· ∈ F) M ∧ ¬ NerveConnectedIn {H : Subgroup G | H ∈ famF0 F ∧ ⊥ < H ∧ H < M} := by
  have hconv : ∀ H H' H'' : Subgroup G, H ∈ F → H'' ∈ F → H ≤ H' → H' ≤ H'' → H' ∈ F :=
    fun H H' H'' _ hH'' _ h2 => hF.le_mem H'' hH'' H' h2
  have hne_top : ∀ {K : Subgroup G}, K ∈ F → K ≠ ⊤ := fun hK h => hF.top_notMem (h ▸ hK)
  have hMmax : Maximal (· ∈ F) M :=
    ⟨hMF, fun K hK hle => ((hMco.le_iff.mp hle).resolve_left (hne_top hK)).le⟩
  -- a subgroup of order `p` of `C` lies only in the maximal member `M`
  have honly : ∀ g ∈ C, orderOf g = p → ∀ M' : Subgroup G, Maximal (· ∈ F) M' → g ∈ M' →
      M' = M := by
    intro g hgC hord M' hM' hgM'
    obtain ⟨Co, hCo, hle⟩ := Subgroup.exists_isCoatom_le (hne_top hM'.1)
    have hpCo : p ∣ Nat.card Co := hord ▸ Co.orderOf_dvd_natCard (hle hgM')
    obtain ⟨y, rfl⟩ := hcop Co hCo hpCo
    have hg1 : g ≠ 1 := by
      rintro rfl
      rw [orderOf_one] at hord
      exact S.prime.one_lt.ne hord
    have hordc : orderOf (y⁻¹ * g * y) = p := by
      have := MulEquiv.orderOf_eq (MulAut.conj y⁻¹) g
      rwa [MulAut.conj_apply, inv_inv, hord] at this
    have hgC' : y⁻¹ * g * y ∈ C := S.mem_C_of_orderOf (mem_conjugateBy.mp (hle hgM')) hordc
    have hP1 : Subgroup.zpowers g ≤ C := Subgroup.zpowers_le.mpr hgC
    have hP1' : Subgroup.zpowers g ≠ ⊥ := Subgroup.zpowers_ne_bot.mpr hg1
    have hP2 : Subgroup.zpowers (y⁻¹ * g * y) ≤ C := Subgroup.zpowers_le.mpr hgC'
    have hP2' : Subgroup.zpowers (y⁻¹ * g * y) ≠ ⊥ :=
      Subgroup.zpowers_ne_bot.mpr fun h => hg1 (by
        have := congrArg (fun w => y * w * y⁻¹) h
        simpa [mul_assoc] using this)
    have hP2eq : conjugateBy y⁻¹ (Subgroup.zpowers g) = Subgroup.zpowers (y⁻¹ * g * y) := by
      rw [conjugateBy_zpowers, inv_inv]
    have h1 : M = conjugateBy y⁻¹ M := by
      calc M = Subgroup.normalizer (Subgroup.zpowers (y⁻¹ * g * y) : Set G) := (hnrm _ hP2 hP2').symm
        _ = conjugateBy y⁻¹ (Subgroup.normalizer (Subgroup.zpowers g : Set G)) := by rw [← hP2eq, normalizer_conjugateBy]
        _ = conjugateBy y⁻¹ M := by rw [hnrm _ hP1 hP1']
    have hyM : conjugateBy y M = M := by
      calc conjugateBy y M = conjugateBy y (conjugateBy y⁻¹ M) := by rw [← h1]
        _ = M := by rw [← conjugateBy_mul, mul_inv_cancel, conjugateBy_one]
    rw [hyM] at hle
    exact Maximal.eq_of_le hM' hMF hle
  -- nontrivial subgroups of `C` are not critical
  have hhull3 : ∀ H : Subgroup G, H ≤ C → H ≠ ⊥ → ∀ K ∈ F, H < K → ChainCritical F K →
      H < K ⊓ M := by
    intro H hHC hH0 K hKF hHK hcrit
    by_contra hlt
    have hHKM : H ≤ K ⊓ M := le_inf hHK.le (hHC.trans S.C_le)
    have heq : K ⊓ M = H := ((lt_or_eq_of_le hHKM).resolve_left hlt).symm
    obtain ⟨K', hKK', hK'⟩ := hhull H K hH0 hHC hHK (hne_top hKF) heq
    apply hcrit
    refine osLemma31aChain G F hconv K hKF ?_
    rintro ⟨𝓜, h𝓜, hK𝓜⟩
    have hle : K' ≤ sInf 𝓜 := le_sInf fun M' hM' => by
      have hM'max := h𝓜 M' hM'
      have hKM' : K ≤ M' := by rw [hK𝓜]; exact sInf_le hM'
      obtain ⟨Co, hCo, hle⟩ := Subgroup.exists_isCoatom_le (hne_top hM'max.1)
      obtain ⟨h1, h2⟩ := hK' Co hCo (hKM'.trans hle)
      have := Maximal.eq_of_le hM'max (coatom_mem D ih hF hU hCo h2) hle
      rw [this]
      exact h1
    rw [← hK𝓜] at hle
    exact lt_irrefl K (lt_of_lt_of_le hKK' hle)
  -- the link
  have hnm : ∀ {H : Subgroup G}, H < M → ¬ Maximal (· ∈ F) H := fun hlt hmax =>
    hlt.ne (Maximal.eq_of_le hmax hMF hlt.le)
  have hcrit : ∀ {H : Subgroup G}, H ∈ famF0 F → H < M → H ∈ F ∧ ChainCritical F H := by
    rintro H (hmax | ⟨hHF, hcr⟩) hlt
    · exact absurd hmax (hnm hlt)
    · exact ⟨hHF, hcr⟩
  refine ⟨hMmax, S.not_nerveConnectedIn _ (fun H hH => hH.2.2.le) ?_ ?_ ?_⟩
  · rintro H ⟨h0, h1, h2⟩ u hu
    have hcu : conjugateBy u M = M := conjugateBy_eq_of_mem_normalizer (Subgroup.le_normalizer (S.C_le hu))
    refine ⟨famF0_conj hF H h0 u,
      bot_lt_iff_ne_bot.mpr (Subgroup.conjugateBy_ne_bot (g := u) h1.ne'), ?_⟩
    rw [← hcu]
    exact conjugateBy_lt_conjugateBy h2
  · rintro H ⟨h0, h1, h2⟩ hpd
    obtain ⟨hHF, hcr⟩ := hcrit h0 h2
    obtain ⟨M₁, M₂, hM₁, hM₂, hne, hle1, hle2⟩ := two_max hF hHF hcr (hnm h2)
    haveI : Fact p.Prime := ⟨S.prime⟩
    obtain ⟨g', hg'⟩ := exists_prime_orderOf_dvd_card' (G := H) p hpd
    have hord : orderOf (g' : G) = p := by rw [Subgroup.orderOf_coe]; exact hg'
    have hgC : (g' : G) ∈ C := S.mem_C_of_orderOf (h2.le g'.2) hord
    exact hne ((honly _ hgC hord M₁ hM₁ (hle1 g'.2)).trans
      (honly _ hgC hord M₂ hM₂ (hle2 g'.2)).symm)
  · rintro H ⟨h0, h1, h2⟩ hHC
    obtain ⟨hHF, hcr⟩ := hcrit h0 h2
    exact hcr (osLemma31bChain G F hconv H hHF M hMF h2
      (fun K hK hHK hcK => hhull3 H hHC h1.ne' K hK hHK hcK))

end Torus

/-! ### The proposition -/

/-- **[OS02, Prop. 6.7], induction step.** -/
theorem step (D : ReeData G m) (ih : ReeIH m)
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) : ¬ OSChain.InUPerm G F := by
  intro hU
  have hP : IsConjClosed (famAbove F ⊥) := fun H hH g =>
    ⟨hF.conj_mem H hH.1 g,
      bot_lt_iff_ne_bot.mpr (Subgroup.conjugateBy_ne_bot (g := g) hH.2.ne')⟩
  -- step 2: [OS02, Prop. 5.11] for `F`
  have hEven : Even (Nat.card G) := by
    rw [D.card_G, even_iff_two_dvd]
    exact Dvd.dvd.mul_left (two_dvd_three_pow_sub_one _) _
  have hprime : ∀ ℓ : ℕ, ℓ.Prime → ℓ ∣ Nat.card G → ∀ hQ : IsConjClosed (famDiv F ℓ),
      NerveOrbitConnH1 (famDiv F ℓ) hQ := by
    intro ℓ hℓ hdvd hQ k _
    have := osCor57AcyclicPerm G F hF hU ℓ 1 hℓ (by rwa [pow_one])
    rw [pow_one] at this
    exact this hQ k
  have hconn : NerveOrbitConnH1 (famAbove F ⊥) hP :=
    P511.osProp511Chain G F hEven hF hprime
      (fun M hM _ x hx hp ho => Or.inl (cond1a D ih hF hU hM hx hp ho)) 0 Fin.elim0
      (fun i => i.elim0) (fun i => i.elim0)
      (fun M hM hodd => absurd (maximal_even D ih hF hU hM) (Nat.not_even_iff_odd.mpr hodd))
      hP (fun i => i.elim0)
  -- step 3: the link of `M4±`
  obtain ⟨p, Z⟩ := exists_zprime m
  have hcopGen : ∀ Co : Subgroup G, IsCoatom Co → p ∣ Nat.card Co →
      (∃ y : G, Co = conjugateBy y D.Mp) ∨ (∃ y : G, Co = conjugateBy y D.Mm) := by
    intro Co hCo hp
    rcases D.max_cover Co hCo with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ |
        ⟨j, hj, hcard, -⟩
    · rw [card_conjugateBy, D.card_M1] at hp; exact absurd hp Z.nd_M1
    · rw [card_conjugateBy, D.card_M2] at hp; exact absurd hp Z.nd_M2
    · rw [card_conjugateBy, D.card_M3] at hp; exact absurd hp Z.nd_M3
    · exact Or.inl ⟨g, rfl⟩
    · exact Or.inr ⟨g, rfl⟩
    · rw [hcard] at hp; exact absurd hp (Z.nd_M5 hj)
  -- `Mp_coatom`, `Mm_coatom`: a maximal subgroup
  -- containing the torus normalizer has order divisible by `p`, so it is a conjugate of it
  have hcoP : p ∣ 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1 → IsCoatom D.Mp := fun hp =>
    Subgroup.isCoatom_of_card (Mp_ne_top D) fun Co hCo hle => by
      have hpd : p ∣ Nat.card Co :=
        (dvd_mul_of_dvd_right hp 6).trans (by rw [← D.card_Mp]; exact Subgroup.card_dvd_of_le hle)
      rcases hcopGen Co hCo hpd with ⟨y, rfl⟩ | ⟨y, rfl⟩
      · exact (card_conjugateBy _ _).le
      · rw [card_conjugateBy, D.card_Mm] at hpd; exact absurd hpd (Z.nd_Mm hp)
  have hcoM : p ∣ 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1 → IsCoatom D.Mm := fun hp =>
    Subgroup.isCoatom_of_card (Mm_ne_top D) fun Co hCo hle => by
      have hpd : p ∣ Nat.card Co :=
        (dvd_mul_of_dvd_right hp 6).trans (by rw [← D.card_Mm]; exact Subgroup.card_dvd_of_le hle)
      rcases hcopGen Co hCo hpd with ⟨y, rfl⟩ | ⟨y, rfl⟩
      · rw [card_conjugateBy, D.card_Mp] at hpd; exact absurd hpd (Z.nd_Mp hp)
      · exact (card_conjugateBy _ _).le
  obtain ⟨M, hMmax, hlink⟩ : ∃ M : Subgroup G, Maximal (· ∈ F) M ∧
      ¬ NerveConnectedIn {H : Subgroup G | H ∈ famF0 F ∧ ⊥ < H ∧ H < M} := by
    rcases Z.tor with hp | hp
    · obtain ⟨c, hc, hco, Q, hQ, hact, hfp⟩ := D.Mp_action
      have S : Setup D.Mp D.MpC c Q p :=
        { C_le := D.MpC_le
          C_comm := D.MpC_comm
          card_M := by rw [D.card_Mp, D.card_MpC]
          cop := by rw [D.card_MpC]; exact coprime_six_plus m
          c_mem := hc
          c_ord := hco
          act := hact
          Q_pos := hQ
          prime := Z.prime
          p_dvd := by rw [D.card_MpC]; exact hp
          p_nd := p_nd_of_fpf Z.prime (by rw [D.card_MpC]; exact hp) hQ hfp }
      exact ⟨D.Mp, torus_link D ih hF hU S (hcoP hp) (mem_of_solvable hF _ D.Mp_solvable)
        D.Mp_normalizer D.rep.MpC_hull fun Co hCo hpd => (hcopGen Co hCo hpd).resolve_right
          fun ⟨y, hy⟩ => by subst hy; rw [card_conjugateBy, D.card_Mm] at hpd; exact Z.nd_Mm hp hpd⟩
    · obtain ⟨c, hc, hco, Q, hQ, hact, hfp⟩ := D.Mm_action
      have S : Setup D.Mm D.MmC c Q p :=
        { C_le := D.MmC_le
          C_comm := D.MmC_comm
          card_M := by rw [D.card_Mm, D.card_MmC]
          cop := by rw [D.card_MmC]; exact coprime_six_minus m
          c_mem := hc
          c_ord := hco
          act := hact
          Q_pos := hQ
          prime := Z.prime
          p_dvd := by rw [D.card_MmC]; exact hp
          p_nd := p_nd_of_fpf Z.prime (by rw [D.card_MmC]; exact hp) hQ hfp }
      exact ⟨D.Mm, torus_link D ih hF hU S (hcoM hp) (mem_of_solvable hF _ D.Mm_solvable)
        D.Mm_normalizer D.rep.MmC_hull fun Co hCo hpd => (hcopGen Co hCo hpd).resolve_left
          fun ⟨y, hy⟩ => by subst hy; rw [card_conjugateBy, D.card_Mp] at hpd; exact Z.nd_Mp hp hpd⟩
  -- [OS02, Prop. 5.14]
  refine osProp514Perm G F (famF0 F) hF (famF0_conj hF) (fun K hK => Or.inr hK) ?_ ?_ hP hconn
    ⟨M, hMmax, hlink⟩ hU
  · rintro H (hmax | ⟨hHF, -⟩)
    · exact hmax.1
    · exact hHF
  · rintro H (hmax | ⟨hHF, hcr⟩) hn
    · exact absurd hmax hn
    · exact two_max hF hHF hcr hn

end CDCompact.RankOne.Ree67

namespace CDCompact.RankOne

open Ree67

lemma ree_finite {m : ℕ} {hv : (TauCeti.LieTypeIndex.reeG2 m).Valid}
    (D : ReeData (ReeGroup m hv) m) : Finite (ReeGroup m hv) := by
  refine Nat.finite_of_card_ne_zero ?_
  rw [D.card_G]
  have h1 : 1 < 3 ^ (2 * m + 1) := Nat.one_lt_pow (by omega) (by norm_num)
  have h2 : 0 < 3 ^ (2 * m + 1) - 1 := by omega
  exact Nat.pos_iff_ne_zero.mp (Nat.mul_pos (Nat.mul_pos (by positivity) (by positivity)) h2)

/-- **[OS02, Prop. 6.7], chain form**: for `q = 3^(2m+1)`, `m ≥ 1`, no
separating family of `²G₂(q)` is in `𝒰`. (The case `m = 0`, `²G₂(3) ≅ Aut(L₂(8))`, is
`osLemma63Perm`.)

**[OS02, Prop. 6.7], chain form**: for `q = 3^(2m+1)`, `m ≥ 1`, no separating family of
`²G₂(q)` is in `𝒰`. Input: the Ree data (`ReeRep.reeDataExt`); Zsigmondy's theorem and
[OS02, Lemma 6.3] (for the subfield subgroups `²G₂(3) ≅ PΓL₂(8)`) are
`Nat.exists_prime_dvd_pow_sub_one_primitive`, `osLemma63Perm`. -/
theorem osProp67Perm :
    ∀ (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid),
      ∀ F : Set (Subgroup (ReeGroup m hv)), IsSeparatingFamily F → ¬ OSChain.InUPerm _ F := by
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    intro hv F hF
    obtain ⟨D⟩ := ReeRep.reeDataExt m hv
    haveI := ree_finite D
    exact step D ih hF

/-- **[OS02, Prop. 6.7]**.

**[OS02, Prop. 6.7]**: `²G₂(q)` has a fixed point on every `2`-dimensional acyclic complex
(from the Ree data `ReeRep.reeDataExt`). -/
theorem osProp67 :
    ∀ (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid), HasFixedPoints2 (ReeGroup m hv) := by
  intro m hv
  obtain ⟨D⟩ := ReeRep.reeDataExt m hv
  haveI := ree_finite D
  exact hasFixedPoints2_of_notInU fun F hF =>
    OSChain.not_inU_of_not_inUPerm hF (osProp67Perm m hv F hF)

end CDCompact.RankOne
