/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.L2ThreeLocal
import CFSG.LieType.Ree.SmallReeCoordinateProduct
import CFSG.GroupTheory.SolvableHallNodes

/-!
# The `L₂(3^k)` case, Ree side: `reeWP5ConjStd`

`K` finite of order `3^(2m+1)`, `Γ = G2.reeGamma K m`, `P = reeFixedPosUnipotent`,
`B = reeFixedBorel = P T₀`, `T₀ = reeFixedTorus`.

* `mem_smallReeU1_of_pow_three`: an element of `P` with `x³ = 1` lies in `smallReeU1`
  (`(t, b, c)³ = (0, 0, -t² σ(t))`, `smallReeCoord_pow_three`).
* `exists_conj_mem_torus`: a `3′`-element `y ∈ B` is `P`-conjugate into `T₀` (Hall containment
  in the solvable `B` + conjugacy of complements of the normal Hall subgroup `P`,
  `CFSG.SolvableHall.solvable_normal_hall_complement_conjugacy`).
* `wp5ConjStd_gen`: the generic form; `reeWP5ConjStd`. A nontrivial exponent-`3`
  subgroup `U` lies in a Sylow `3`-subgroup, conjugate to `P`; a `3′`-element `h` normalizing
  `U` then normalizes `P` (`P` is TI: `ti_of_action`), so lies in `B`; conjugate by `P` into `T₀`.
-/

open Subgroup (conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeStdProof
open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree
open CFSG.LieType.Ree.ReeTag
open scoped MatrixGroups Pointwise

namespace CDCompact.ReeKleidman

section ConjStd

variable {K : Type} [Field K] [Finite K] [CharP K G2.prime] {m : ℕ}

/-- Arithmetic of a Hall `3′`-subgroup of a group of order `3^k R`, `3 ∤ R`. -/
lemma conj_hall_card_eq {a i k R : ℕ} (h : a * i = 3 ^ k * R) (hR0 : 0 < R) (ha : ¬ 3 ∣ a)
    (hR : ¬ 3 ∣ R) (hi : ∀ p : ℕ, p.Prime → p ∣ i → p = 3) : a = R := by
  have hcop3 : Nat.Coprime 3 a := (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).2 ha
  have hca : Nat.Coprime a (3 ^ k) := (Nat.Coprime.pow_left k hcop3).symm
  have haR : a ∣ R := hca.dvd_of_dvd_mul_left ⟨i, h.symm⟩
  have hci : Nat.Coprime i R := by
    apply Nat.coprime_of_dvd
    intro p hp hpi hpR
    rw [hi p hp hpi] at hpR
    exact hR hpR
  have hiQ : i ∣ 3 ^ k := hci.dvd_of_dvd_mul_right ⟨a, by rw [← h, mul_comm]⟩
  have hQ0 : 0 < 3 ^ k := by positivity
  have hale : a ≤ R := Nat.le_of_dvd hR0 haR
  have hile : i ≤ 3 ^ k := Nat.le_of_dvd hQ0 hiQ
  have : R * 3 ^ k ≤ a * 3 ^ k := by
    calc R * 3 ^ k = a * i := by rw [h, mul_comm]
      _ ≤ a * 3 ^ k := Nat.mul_le_mul_left a hile
  exact le_antisymm hale (Nat.le_of_mul_le_mul_right this hQ0)

/-- Elements of order dividing `3` of `P` lie in `P₁ = smallReeU1`. -/
lemma mem_smallReeU1_of_pow_three (hK : Nat.card K = 3 ^ (2 * m + 1)) {x : ModGL G2.tag K}
    (hx : x ∈ G2.reeFixedPosUnipotent K m) (hx3 : x ^ 3 = 1) : x ∈ smallReeU1 m K := by
  obtain ⟨⟨t, b, c⟩, -, hp⟩ := (bijOn_smallReeCoord (a := m) hK).2.2 hx
  have hp' : smallReeCoord m K t b c = x := hp
  have h3 : smallReeCoord m K t b c ^ 3 = 1 := by rw [hp']; exact hx3
  rw [smallReeCoord_pow_three hK, ← smallReeCoord_zero (K := K) (a := m)] at h3
  have h' := (bijOn_smallReeCoord (a := m) hK).2.1 (Set.mem_univ ((0 : K), (0 : K),
    -(t ^ 2 * smallReeSigma m t))) (Set.mem_univ ((0 : K), (0 : K), (0 : K))) h3
  simp only [Prod.mk.injEq, true_and, neg_eq_zero, mul_eq_zero, smallReeSigma] at h'
  have ht : t = 0 := by
    rcases h' with h' | h'
    · exact pow_eq_zero_iff (by norm_num) |>.1 h'
    · exact pow_eq_zero_iff (by positivity) |>.1 h'
  subst ht
  exact ⟨b, c, hp'.symm⟩

/-- A `3′`-element of the Borel `B = P T₀` is `P`-conjugate into `T₀`. -/
lemma exists_conj_mem_torus (hK : Nat.card K = 3 ^ (2 * m + 1)) {y : ModGL G2.tag K}
    (hy : y ∈ G2.reeFixedBorel K m) (h3 : ¬ 3 ∣ orderOf y) :
    ∃ n ∈ G2.reeFixedPosUnipotent K m, n⁻¹ * y * n ∈ G2.reeFixedTorus K m := by
  classical
  obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element G2.tag
  obtain ⟨-, -, -, -, -, -, -, -, hcardB, -⟩ :=
    small_Ree_Borel_coset_Sylow_action m K hK w₀ hw₀
  set Bo := G2.reeFixedBorel K m
  have hq3 : 3 ≤ 3 ^ (2 * m + 1) := Nat.le_self_pow (by omega) 3
  have : Finite Bo := Nat.finite_of_card_ne_zero (by
    rw [hcardB]; exact mul_ne_zero (by positivity) (by omega))
  have hBsolv : Group.IsSolvable Bo := isSolvable_reeFixedBorel (t := G2) (K := K) (a := m)
  set N : Subgroup Bo := (G2.reeFixedPosUnipotent K m).subgroupOf Bo
  have : N.Normal := reeFixedPosUnipotent_subgroupOf_normal
  set Tt : Subgroup Bo := (G2.reeFixedTorus K m).subgroupOf Bo
  have hcardN : Nat.card N = (3 ^ (2 * m + 1)) ^ 3 := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe
      (reeFixedPosUnipotent_le_reeFixedBorel (t := G2) (K := K) (a := m))).toEquiv]
    exact (small_Ree_positive_fixed_coordinates m K hK).2
  have hQ : (3 ^ (2 * m + 1)) ^ 3 = 3 ^ (3 * (2 * m + 1)) := by rw [← pow_mul, mul_comm]
  have hR3 : ¬ 3 ∣ 3 ^ (2 * m + 1) - 1 := by
    have : 3 ∣ 3 ^ (2 * m + 1) := dvd_pow_self 3 (by omega)
    omega
  have hR0 : 0 < 3 ^ (2 * m + 1) - 1 := by omega
  -- the index of `N`
  have hidxN : N.index = 3 ^ (2 * m + 1) - 1 := by
    have h := N.card_mul_index
    rw [hcardN, hcardB] at h
    exact Nat.eq_of_mul_eq_mul_left (by positivity) h
  have hcop : Nat.Coprime (Nat.card N) N.index := by
    rw [hcardN, hidxN, hQ]
    exact Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).2 hR3)
  -- a Hall `3′`-subgroup containing `y`
  set y' : Bo := ⟨y, hy⟩
  let π : Set Nat.Primes := {p | p.val ≠ 3}
  have hpi : CFSG.IsPiSubgroup π (Subgroup.zpowers y') := by
    intro p hp
    rw [Nat.card_zpowers, Subgroup.orderOf_mk] at hp
    intro hp3
    exact h3 (hp3 ▸ hp)
  obtain ⟨H, hH, hyH⟩ := CFSG.SolvableHall.solvable_hall_containment hBsolv π _ hpi
  have hH3 : ¬ 3 ∣ Nat.card H := fun hd => hH.p_in_pi_of_p_dvd_card ⟨3, Nat.prime_three⟩ hd rfl
  have hcardH : Nat.card H = 3 ^ (2 * m + 1) - 1 := by
    apply conj_hall_card_eq (i := H.index) (k := 3 * (2 * m + 1)) _ hR0 hH3 hR3
    · intro p hp hpi
      by_contra hne
      exact hH.p_in_pi_of_p_dvd_index ⟨p, hp⟩ hpi hne
    · rw [H.card_mul_index, hcardB, hQ]
  have hNH' : N ⊓ H = ⊥ := by
    apply disjoint_iff.1
    apply Subgroup.disjoint_of_coprime_natCard
    rw [hcardN, hQ]
    exact Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).2 hH3)
  have hNH : (N : Set Bo) * (H : Set Bo) = Set.univ := by
    refine (Subgroup.isComplement'_of_card_mul_and_disjoint ?_ (disjoint_iff.2 hNH')).mul_eq
    rw [hcardN, hcardH, hcardB]
  have hNT' : N ⊓ Tt = ⊥ := by
    rw [Subgroup.eq_bot_iff_forall]
    intro x hx
    obtain ⟨hx1, hx2⟩ := Subgroup.mem_inf.1 hx
    exact Subtype.ext (eq_one_of_mem_reeFixedPosUnipotent_of_mem_reeFixedTorus
      (Subgroup.mem_subgroupOf.1 hx1) (Subgroup.mem_subgroupOf.1 hx2))
  have hNT : (N : Set Bo) * (Tt : Set Bo) = Set.univ := by
    refine Set.eq_univ_of_forall fun x => ?_
    have hx : (x : ModGL G2.tag K) ∈ ((G2.reeFixedBorel K m : Subgroup _) : Set _) := x.2
    rw [reeFixedBorel_eq_mul'] at hx
    obtain ⟨u, hu, s, hs, hus⟩ := hx
    refine ⟨⟨u, reeFixedPosUnipotent_le_reeFixedBorel hu⟩, Subgroup.mem_subgroupOf.2 hu,
      ⟨s, reeFixedTorus_le_reeFixedBorel hs⟩, Subgroup.mem_subgroupOf.2 hs, ?_⟩
    exact Subtype.ext hus
  obtain ⟨n, hnN, hTt⟩ := CFSG.SolvableHall.solvable_normal_hall_complement_conjugacy N
    inferInstance hcop hNH hNT hNH' hNT'
  have hyT : (MulAut.conj n⁻¹).toMonoidHom y' ∈ Tt := by
    rw [hTt]
    exact ⟨y', hyH (Subgroup.mem_zpowers y'), rfl⟩
  refine ⟨n, Subgroup.mem_subgroupOf.1 hnN, ?_⟩
  have := Subgroup.mem_subgroupOf.1 hyT
  simpa [MulAut.conj_apply] using this

/-- **`reeWP5ConjStd`, generic form.** -/
theorem wp5ConjStd_gen (hK : Nat.card K = 3 ^ (2 * m + 1))
    (U : Subgroup (G2.reeGamma K m)) (h : G2.reeGamma K m)
    (hU : U ≠ ⊥) (hU3 : ∀ u ∈ U, u ^ 3 = 1) (hUn : ∀ u ∈ U, h * u * h⁻¹ ∈ U)
    (h3 : ¬ 3 ∣ orderOf h) :
    ∃ (g : G2.reeGamma K m) (s : Kˣ),
      ((g * h * g⁻¹ : G2.reeGamma K m) : ModGL G2.tag K) = tE m K s ∧
      ∀ u ∈ U, ((g * u * g⁻¹ : G2.reeGamma K m) : ModGL G2.tag K) ∈ smallReeU1 m K := by
  classical
  have := finite_gamma hK
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element G2.tag
  obtain ⟨hn, hne, -, -, hbij, -, huniq, -, -, -, ⟨P, hP⟩, hstab, -, hnrm, -⟩ :=
    small_Ree_Borel_coset_Sylow_action m K hK w₀ hw₀
  set P' := (G2.reeFixedPosUnipotent K m).subgroupOf (G2.reeGamma K m)
  set B' := (G2.reeFixedBorel K m).subgroupOf (G2.reeGamma K m)
  have hUB : P' ≤ B' := hnrm ▸ Subgroup.le_normalizer
  -- step 1: `U` into `P`
  have hp3 : IsPGroup 3 U := by
    intro u
    exact ⟨1, Subtype.ext (by rw [pow_one, Subgroup.coe_pow]; exact hU3 _ u.2)⟩
  obtain ⟨Q, hQ⟩ := hp3.exists_le_sylow
  obtain ⟨g₁, hg₁⟩ := MulAction.exists_smul_eq (G2.reeGamma K m) Q P
  have hconjP : ∀ u ∈ U, g₁ * u * g₁⁻¹ ∈ P' := by
    intro u hu
    have h1 : MulAut.conj g₁ • u ∈ MulAut.conj g₁ • (Q : Subgroup (G2.reeGamma K m)) :=
      Subgroup.smul_mem_pointwise_smul _ _ _ (hQ hu)
    rw [← Sylow.coe_subgroup_smul, hg₁, hP] at h1
    simpa [MulAut.smul_def, MulAut.conj_apply] using h1
  -- step 2: `h₁ = g₁ h g₁⁻¹ ∈ N(P) = B` (TI)
  set h₁ := g₁ * h * g₁⁻¹
  have hh₁B : h₁ ∈ B' := by
    apply ti_of_action hstab hUB huniq
    obtain hb | ⟨u₀, hu₀, hu₀1⟩ := Subgroup.bot_or_exists_ne_one U
    · exact absurd hb hU
    intro hbot
    set v := g₁ * u₀ * g₁⁻¹
    have hvP : v ∈ P' := hconjP u₀ hu₀
    have e : h₁ * v * h₁⁻¹ = g₁ * (h * u₀ * h⁻¹) * g₁⁻¹ := by simp only [h₁, v]; group
    have hx : h₁ * v * h₁⁻¹ ∈ P' ⊓ conjugateBy h₁ P' := by
      refine ⟨?_, ⟨v, hvP, by simp [MulAut.conj_apply]⟩⟩
      rw [e]
      exact hconjP _ (hUn u₀ hu₀)
    rw [hbot, Subgroup.mem_bot, e] at hx
    apply hu₀1
    have hx' : h * u₀ * h⁻¹ = 1 := by
      have := congrArg (fun z => g₁⁻¹ * z * g₁) hx
      simpa [mul_assoc] using this
    have := congrArg (fun z => h⁻¹ * z * h) hx'
    simpa [mul_assoc] using this
  -- step 3: `P`-conjugate `h₁` into `T₀`
  have hord : orderOf (h₁ : ModGL G2.tag K) = orderOf h := by
    rw [Subgroup.orderOf_coe]
    exact (MulAut.conj g₁).orderOf_eq h
  obtain ⟨n, hnP, hnT⟩ := exists_conj_mem_torus hK (Subgroup.mem_subgroupOf.1 hh₁B)
    (by rwa [hord])
  set nΓ : G2.reeGamma K m := ⟨n, reeFixedPosUnipotent_le_reeGamma hnP⟩
  have hnΓ : nΓ ∈ P' := Subgroup.mem_subgroupOf.2 hnP
  obtain ⟨s, hs⟩ := exists_smallReeTorusElt_eq hnT
  refine ⟨nΓ⁻¹ * g₁, s, ?_, ?_⟩
  · have e : nΓ⁻¹ * g₁ * h * (nΓ⁻¹ * g₁)⁻¹ = nΓ⁻¹ * h₁ * nΓ := by simp only [h₁]; group
    rw [e]
    exact hs.symm
  · intro u hu
    have e : nΓ⁻¹ * g₁ * u * (nΓ⁻¹ * g₁)⁻¹ = nΓ⁻¹ * (g₁ * u * g₁⁻¹) * nΓ := by group
    rw [e]
    have hmem : nΓ⁻¹ * (g₁ * u * g₁⁻¹) * nΓ ∈ P' :=
      P'.mul_mem (P'.mul_mem (P'.inv_mem hnΓ) (hconjP u hu)) hnΓ
    apply mem_smallReeU1_of_pow_three hK (Subgroup.mem_subgroupOf.1 hmem)
    rw [← Subgroup.coe_pow]
    have : (nΓ⁻¹ * (g₁ * u * g₁⁻¹) * nΓ) ^ 3 = 1 := by
      have e2 : nΓ⁻¹ * (g₁ * u * g₁⁻¹) * nΓ = (MulAut.conj (nΓ⁻¹ * g₁)) u := by
        simp only [MulAut.conj_apply]; group
      rw [e2, ← map_pow, hU3 u hu, map_one]
    rw [this]; rfl

/-- Conjugation into Axiom's standard coordinates. -/
theorem reeWP5ConjStd :
    ∀ m : ℕ, 1 ≤ m →
      haveI := charP_gf m
      ∀ (U : Subgroup (G2.reeGamma (GaloisField 3 (2 * m + 1)) m))
        (h : G2.reeGamma (GaloisField 3 (2 * m + 1)) m),
        U ≠ ⊥ → (∀ u ∈ U, u ^ 3 = 1) → (∀ u ∈ U, h * u * h⁻¹ ∈ U) →
          ¬ 3 ∣ orderOf h →
        ∃ (g : G2.reeGamma (GaloisField 3 (2 * m + 1)) m) (s : (GaloisField 3 (2 * m + 1))ˣ),
          ((g * h * g⁻¹ : G2.reeGamma (GaloisField 3 (2 * m + 1)) m) :
              ModGL G2.tag (GaloisField 3 (2 * m + 1))) = tE m _ s ∧
          ∀ u ∈ U, ((g * u * g⁻¹ : G2.reeGamma (GaloisField 3 (2 * m + 1)) m) :
              ModGL G2.tag (GaloisField 3 (2 * m + 1))) ∈
                smallReeU1 m (GaloisField 3 (2 * m + 1)) := by
  intro m _
  have := charP_gf m
  exact wp5ConjStd_gen (GaloisField.card 3 (2 * m + 1) (by omega))

end ConjStd

end CDCompact.ReeKleidman
