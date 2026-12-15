/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.Basic
import CDCompact.Shared.GroupTheory.Hall

/-!
# `M1_even_centralizer`

For `S : U3EvenStd G k` (`q = 2^k`, `d = gcd(3, q+1)`) and `x ∈ M1` of order dividing `(q+1)/d`,
`|M1 ∩ C_G(x)|` is even.

Proof. (C1) `M1_M2` gives `g` with `C' := M2C^{g⁻¹} ≤ M1` and an involution `s` of
`M2L ∩ M1^g` (of order `q(q−1)`); `t := s^{g⁻¹} ∈ M1` centralizes `C'`. `M1 = Q ⋊ T₁` is solvable
and `T₁` (odd order, index `|Q| = q³`) is a Hall `2′`-subgroup, so by Hall containment + Hall
conjugacy in solvable groups (vendored `CFSG.SolvableHall.solvable_hall_containment`,
`CFSG.exists_conj_eq_of_isHallSubgroup_of_solvable`) both `⟨x⟩` and `C'` are `M1`-conjugate into
the cyclic `T₁`, where `|x| ∣ |C'|` forces `⟨x⟩^a ≤ C'^b`. Hence `x` is `M1`-conjugate to an
element of `C'`, and the corresponding conjugate of `t` is an involution of `M1 ∩ C_G(x)`.

* `isHallSubgroup_T1`: `T₁` is a Hall `{p ≠ 2}`-subgroup of `M1`;
* `RankOne.U3EvenStd.M1_even_centralizer`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_inv_conjugateBy conjugateBy_mono mem_conjugateBy)
open CDCompact.RankOne CDCompact.ReeRep

namespace CDCompact.U3EvenRep

variable {G : Type} [Group G]

variable {k : ℕ} (S : U3EvenStd G k)

/-- The odd primes. -/
def oddPrimes : Set Nat.Primes := {p | (p : ℕ) ≠ 2}

lemma isPiSubgroup_oddPrimes {M : Subgroup G} {U : Subgroup G} (hUM : U ≤ M)
    (hU : Odd (Nat.card U)) : CFSG.IsPiSubgroup oddPrimes (U.subgroupOf M) := by
  intro p hp h2
  rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hUM).toEquiv] at hp
  have h2' : (p : ℕ) = 2 := h2
  rw [h2'] at hp
  exact (Nat.not_even_iff_odd.mpr hU) (even_iff_two_dvd.mpr hp)

/-- `M1 = Q ⋊ T₁`: `|M1| = |Q| |T₁|`, in the form `|Q'| |T₁'| = |M1|` inside `M1`. -/
lemma card_Q_mul_card_T1 :
    Nat.card ((Q S).subgroupOf S.M1) * Nat.card ((T1 S).subgroupOf S.M1) = Nat.card S.M1 := by
  refine Subgroup.IsComplement'.card_mul_card ?_
  refine Subgroup.isComplement'_of_disjoint_and_mul_eq_univ ?_ ?_
  · rw [Subgroup.disjoint_def]
    intro y hyQ hyT
    have : (y : G) ∈ Q S ⊓ T1 S := ⟨hyQ, hyT⟩
    rw [Q_inf_T1, Subgroup.mem_bot] at this
    exact Subtype.ext this
  · rw [← Subgroup.normal_mul, ← Subgroup.subgroupOf_sup (Q_le S) (T1_le S), Q_sup_T1,
      Subgroup.subgroupOf_self, Subgroup.coe_top]

lemma odd_card_T1 : Odd (Nat.card (T1 S)) := by
  have h := card_Q_mul_card_T1 S
  rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe (Q_le S)).toEquiv,
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe (T1_le S)).toEquiv, card_Q] at h
  have hM := S.card_M1
  rw [← h, mul_assoc] at hM
  have hq : 0 < (2 ^ k) ^ 3 := by positivity
  have hT : Nat.card (T1 S) * u3d (2 ^ k) = (2 ^ k) ^ 2 - 1 := Nat.eq_of_mul_eq_mul_left hq hM
  refine u3_odd_of_mul_u3d hT ?_
  have h1 : 1 ≤ (2 ^ k) ^ 2 := Nat.one_le_pow _ _ (by positivity)
  exact Nat.Even.sub_odd h1 (Nat.even_pow.mpr ⟨Nat.even_pow.mpr ⟨even_two, std_k_ne_zero S⟩,
    two_ne_zero⟩) odd_one

lemma ec_card_M2C_eq : (2 ^ k + 1) / u3d (2 ^ k) = Nat.card S.M2C :=
  Nat.div_eq_of_eq_mul_left (u3_d_pos _) S.card_M2C.symm

/-- `T₁` is a Hall `2′`-subgroup of `M1`. -/
theorem isHallSubgroup_T1 : CFSG.IsHallSubgroup oddPrimes ((T1 S).subgroupOf S.M1) := by
  have := std_finite S
  refine ⟨fun p hp => ?_, fun p hp => ?_⟩
  · exact (isPiSubgroup_oddPrimes (T1_le S) (odd_card_T1 S)) p hp
  · have hi : ((T1 S).subgroupOf S.M1).index = (2 ^ k) ^ 3 := by
      have h1 := ((T1 S).subgroupOf S.M1).index_mul_card
      rw [← card_Q_mul_card_T1 S] at h1
      have hpos : 0 < Nat.card ((T1 S).subgroupOf S.M1) := Nat.card_pos
      rw [Nat.eq_of_mul_eq_mul_right hpos h1,
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe (Q_le S)).toEquiv, card_Q]
    rw [hi, ← pow_mul] at hp
    have := (Nat.prime_dvd_prime_iff_eq p.2 Nat.prime_two).mp (p.2.dvd_of_dvd_pow hp)
    exact fun h => h this

/-- **`M1_even_centralizer`**: `x ∈ M1` of order
dividing `(q+1)/d` is `M1`-conjugate into `C' = M2C^{g⁻¹} ≤ M1` of (C1), which is centralized by
an involution of `M1` (from the Borel `M2L ∩ M1^g` of order `q(q−1)`). -/
theorem _root_.CDCompact.RankOne.U3EvenStd.M1_even_centralizer :
    ∀ x ∈ S.M1, orderOf x ∣ (2 ^ k + 1) / u3d (2 ^ k) →
      Even (Nat.card ↥(S.M1 ⊓ Subgroup.centralizer {x})) := by
  intro x hx hord
  have := std_finite S
  obtain ⟨g, hCg, hB⟩ := S.M1_M2
  -- the conjugate `C' = M2C^{g⁻¹}` lies in `M1`
  set C' := conjugateBy g⁻¹ S.M2C with hC'
  have hC'M : C' ≤ S.M1 := by
    have := conjugateBy_mono (g := g⁻¹) hCg
    rwa [conjugateBy_inv_conjugateBy] at this
  have hcardC' : Nat.card C' = Nat.card S.M2C := card_conjugateBy _ _
  have hoddC' : Odd (Nat.card C') := by
    rw [hcardC']
    refine u3_odd_of_mul_u3d S.card_M2C ?_
    exact (Nat.even_pow.mpr ⟨even_two, std_k_ne_zero S⟩).add_one
  -- an involution `s` of `M2L ∩ M1^g`
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have h2B : 2 ∣ Nat.card ↥(S.M2L ⊓ conjugateBy g S.M1) := by
    rw [hB]
    exact Dvd.dvd.mul_right (dvd_pow_self 2 (std_k_ne_zero S)) _
  obtain ⟨s, hs⟩ := exists_prime_orderOf_dvd_card' (G := ↥(S.M2L ⊓ conjugateBy g S.M1)) 2 h2B
  have hs2 : orderOf (s : G) = 2 := by rw [Subgroup.orderOf_coe]; exact hs
  have hsL : (s : G) ∈ S.M2L := s.2.1
  have hsM : g⁻¹ * s * g ∈ S.M1 := mem_conjugateBy.mp s.2.2
  -- conjugate `⟨x⟩` and `C'` into `T₁`
  obtain ⟨a, haM, ha⟩ :=
    Subgroup.exists_mem_conjugateBy_le_of_isHallSubgroup S.M1_solvable (isHallSubgroup_T1 S)
    (U := Subgroup.zpowers x) ((Subgroup.zpowers_le).mpr hx)
    (isPiSubgroup_oddPrimes ((Subgroup.zpowers_le).mpr hx) (by
      rw [Nat.card_zpowers]
      have h1 : orderOf x ∣ Nat.card C' := by rw [hcardC', ← ec_card_M2C_eq S]; exact hord
      exact Odd.of_dvd_nat hoddC' h1))
  obtain ⟨b, hbM, hb⟩ :=
    Subgroup.exists_mem_conjugateBy_le_of_isHallSubgroup S.M1_solvable (isHallSubgroup_T1 S)
    hC'M (isPiSubgroup_oddPrimes hC'M hoddC')
  -- in the cyclic `T₁`, `⟨x⟩^a ≤ C'^b`
  have hle : conjugateBy a (Subgroup.zpowers x) ≤ conjugateBy b C' := by
    have : IsCyclic (T1 S) := T1_cyclic S
    have hsub : (conjugateBy a (Subgroup.zpowers x)).subgroupOf (T1 S) ≤ (conjugateBy b C').subgroupOf (T1 S) := by
      rw [IsCyclic.subgroup_le_iff_card_dvd,
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe ha).toEquiv,
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe hb).toEquiv, card_conjugateBy, card_conjugateBy,
        Nat.card_zpowers, hcardC', ← ec_card_M2C_eq S]
      exact hord
    intro y hy
    have : (⟨y, ha hy⟩ : T1 S) ∈ (conjugateBy b C').subgroupOf (T1 S) := hsub hy
    exact this
  have hxa : a * x * a⁻¹ ∈ conjugateBy b C' := hle (by
    rw [mem_conjugateBy]; simp [mul_assoc])
  -- `z := g c g⁻¹ ∈ M2C` with `x = w z w⁻¹`, `w = a⁻¹ b g⁻¹`
  have hz : g * (b⁻¹ * (a * x * a⁻¹) * b) * g⁻¹ ∈ S.M2C := by
    have h1 := mem_conjugateBy.mp hxa
    have h2 := mem_conjugateBy.mp h1
    simpa [mul_assoc] using h2
  set z := g * (b⁻¹ * (a * x * a⁻¹) * b) * g⁻¹ with hz_def
  set w := a⁻¹ * b * g⁻¹ with hw
  have hxw : x = w * z * w⁻¹ := by rw [hz_def, hw]; group
  have hzs : z * s = s * z := S.M2C_comm z hz s hsL
  set t := w * s * w⁻¹ with ht
  have htM : t ∈ S.M1 := by
    have : t = a⁻¹ * b * (g⁻¹ * s * g) * b⁻¹ * a := by rw [ht, hw]; group
    rw [this]
    exact S.M1.mul_mem (S.M1.mul_mem (S.M1.mul_mem (S.M1.mul_mem (S.M1.inv_mem haM) hbM) hsM)
      (S.M1.inv_mem hbM)) haM
  have htC : t ∈ Subgroup.centralizer {x} := by
    rw [Subgroup.mem_centralizer_iff]
    rintro y rfl
    rw [hxw, ht]
    calc w * z * w⁻¹ * (w * s * w⁻¹) = w * (z * s) * w⁻¹ := by group
      _ = w * (s * z) * w⁻¹ := by rw [hzs]
      _ = w * s * w⁻¹ * (w * z * w⁻¹) := by group
  have ht2 : orderOf t = 2 := by rw [ht, orderOf_conj]; exact hs2
  have hdvd := Subgroup.orderOf_dvd_natCard (S.M1 ⊓ Subgroup.centralizer {x}) ⟨htM, htC⟩
  rw [ht2] at hdvd
  exact even_iff_two_dvd.mpr hdvd

end CDCompact.U3EvenRep
