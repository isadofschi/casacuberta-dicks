/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.KleinFour
import CDCompact.Shared.GroupTheory.Subgroup.Dihedral
import CDCompact.Shared.GroupTheory.Subgroup.Commute

/-!
# `PSL₂(q)`: every `A₄` lies in an `S₄` when `q ≡ ±1 (8)`

(`L2Data.A4_le_S4`). Let `H ≅ A₄` with Klein four subgroup `P`,
and conjugate so that `c ∈ P`, where `c` is the involution of the cyclic torus `A` (`T` if
`q ≡ 1 (8)`, `Tp` if `q ≡ 7 (8)`; `4 ∣ |A|`), whose centralizer is the dihedral group
`D = A ∪ A w`. Then `K = N(P)`:

* contains `H` and an element `t ∈ A` with `t² = c` (so `t ∉ H`, as `H/P` has order `3`);
* has `|K| ≤ 24` (orbit of `c` has `≤ 3` points, `K ∩ C(c) ⊆ {y ∈ A : y⁴ = 1} ∪ {..} b`), hence
  `|K| = 24`;
* has trivial centre and four Sylow `3`-subgroups,

so `K ≅ S₄` by Huppert II.8.17(c) (vendored,
`CFSG.Glauberman.Dickson.huppert_II_8_17_c_order_twenty_four_four_sylow_three`).
Main result: `PSL2.A4_le_S4`.
-/

open Subgroup (map_conj_inv_map_conj)
open MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PSL2

section Generic

variable {G : Type*} [Group G]

theorem eq_one_of_central_A4 {H : Type*} [Group H] (e : H ≃* alternatingGroup (Fin 4)) {x : H}
    (hx : ∀ y : H, y * x = x * y) : x = 1 := by
  have hc : e x ∈ Subgroup.center (alternatingGroup (Fin 4)) := by
    rw [Subgroup.mem_center_iff]
    intro y
    have := hx (e.symm y)
    apply e.symm.injective
    simpa [map_mul] using this
  rw [alternatingGroup.center_eq_bot (by simp), Subgroup.mem_bot] at hc
  exact e.injective (by rw [hc, map_one])

theorem eq_four_of_dvd_eight {n : ℕ} (h1 : n ≠ 1) (hd : n ∣ 8) (hm : n % 3 = 1) : n = 4 := by
  have := Nat.le_of_dvd (by norm_num) hd
  interval_cases n <;> simp_all

set_option maxHeartbeats 1000000 in
/-- **Core**: `N(P) ≅ S₄` for the Klein four subgroup `P ∋ c` of a subgroup `H ≅ A₄`, when the
centralizer of the involution `c` is a dihedral group `D = A ∪ A w` with `A` cyclic, `4 ∣ |A|`. -/
theorem normalizer_klein_iso_S4 [Finite G] {A D : Subgroup G} [IsCyclic A] {w c : G}
    (hw : ∀ x ∈ A, w * x * w⁻¹ = x⁻¹) (hw2 : w * w = 1) (hD : ∀ x ∈ D, x ∈ A ∨ x * w ∈ A)
    (h4 : 4 ∣ Nat.card A) (hcA : c ∈ A) (hc : orderOf c = 2)
    (hNc : Subgroup.normalizer (Subgroup.zpowers c : Set G) = D)
    {H P : Subgroup G} (e : H ≃* alternatingGroup (Fin 4)) (hPH : P ≤ H)
    (hP4 : Nat.card P = 4) (hPn : ∀ h ∈ H, ∀ x ∈ P, h * x * h⁻¹ ∈ P)
    (hP2 : ∀ x ∈ P, x * x = 1) (hcP : c ∈ P) :
    Nonempty (Subgroup.normalizer (P : Set G) ≃* Equiv.Perm (Fin 4)) := by
  classical
  have hcc := mul_self_eq_one_of_orderOf_eq_two hc
  have hc1 : c ≠ 1 := by rintro rfl; rw [orderOf_one] at hc; omega
  have hci : c⁻¹ = c := inv_eq_of_mul_eq_one_right hcc
  have hH12 : Nat.card H = 12 := by
    rw [Nat.card_congr e.toEquiv, nat_card_alternatingGroup]; simp [Nat.factorial]
  have hPcomm : ∀ x ∈ P, ∀ y ∈ P, x * y = y * x := fun x hx y hy =>
    Subgroup.mul_comm_of_forall_sq_eq_one (fun e he => (sq e).trans (hP2 e he)) hx hy
  -- a second involution `b ∈ P`
  obtain ⟨b, hbP, hb1, hbc⟩ : ∃ b ∈ P, b ≠ 1 ∧ b ≠ c := by
    by_contra h
    push_neg at h
    have hsub : (P : Set G) ⊆ {1, c} := by
      intro x hx
      by_cases hx1 : x = 1
      · exact Or.inl hx1
      · exact Or.inr (h x hx hx1)
    have := Set.ncard_le_ncard hsub (Set.toFinite _)
    rw [← Nat.card_coe_set_eq, SetLike.coe_sort_coe, hP4] at this
    have h2 := Set.ncard_insert_le (1 : G) ({c} : Set G)
    rw [Set.ncard_singleton] at h2
    omega
  have hbb := hP2 b hbP
  have hbi : b⁻¹ = b := inv_eq_of_mul_eq_one_right hbb
  have hbD : b ∈ D := hNc ▸ Subgroup.mem_normalizer_zpowers_of_commute (hPcomm b hbP c hcP)
  have hbA : b ∉ A := fun h => hbc (Subgroup.eq_of_mem_of_isCyclic_of_mul_self_eq_one hcA h hcc hbb hc1 hb1)
  have hbw : b * w ∈ A := (hD b hbD).resolve_left hbA
  have hbinv := Subgroup.conj_eq_inv_of_mul_mem_of_forall_conj_eq_inv hw hbw
  have hcb : c * b = b * c := hPcomm c hcP b hbP
  -- `P = {1, c, b, cb}`
  have hPk : ∀ x ∈ P, x = 1 ∨ x = c ∨ x = b ∨ x = c * b := by
    have hle : Subgroup.klein c b hcc hbb hcb ≤ P := by
      rintro x (rfl | rfl | rfl | rfl)
      · exact P.one_mem
      · exact hcP
      · exact hbP
      · exact P.mul_mem hcP hbP
    have heq := Subgroup.eq_of_le_of_card_ge hle (by rw [hP4, Subgroup.card_klein hc1 hb1 hbc.symm])
    intro x hx
    rw [← heq] at hx
    exact hx
  -- `t ∈ A` with `t² = c`
  obtain ⟨t, htA, htt⟩ : ∃ t ∈ A, t * t = c := by
    obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := A)
    have hord : orderOf (g : G) = Nat.card A := by
      rw [Subgroup.orderOf_coe]; exact orderOf_eq_card_of_forall_mem_zpowers hg
    obtain ⟨n, hn⟩ := h4
    have hn0 : 0 < n := by
      rcases Nat.eq_zero_or_pos n with h | h
      · rw [h, mul_zero] at hn; exact absurd hn Nat.card_pos.ne'
      · exact h
    refine ⟨(g : G) ^ n, A.pow_mem g.2 n, ?_⟩
    have hsq : (g : G) ^ n * (g : G) ^ n = (g : G) ^ (2 * n) := by rw [← pow_add]; ring_nf
    rw [hsq]
    apply Subgroup.eq_of_mem_of_isCyclic_of_mul_self_eq_one hcA (A.pow_mem g.2 _) hcc
    · rw [← pow_add, show 2 * n + 2 * n = Nat.card A by omega, ← hord, pow_orderOf_eq_one]
    · exact hc1
    · intro h
      have := orderOf_dvd_of_pow_eq_one h
      rw [hord, hn] at this
      have := Nat.le_of_dvd (by omega) this
      omega
  have ht1 : t * t ≠ 1 := by rw [htt]; exact hc1
  have htb : t * b * t⁻¹ = c * b := by
    have := hbinv t⁻¹ (A.inv_mem htA)
    rw [inv_inv] at this
    calc t * b * t⁻¹ = t * (b * t⁻¹ * b⁻¹) * b := by group
      _ = c * b := by rw [this, ← htt]
  have htc : t * c * t⁻¹ = c := by
    rw [Subgroup.mul_comm_of_forall_conj_eq_inv hw htA hcA, mul_inv_cancel_right]
  set K := Subgroup.normalizer (P : Set G)
  have hPK : P ≤ K := Subgroup.le_normalizer
  -- `t ∈ K`
  have htK : t ∈ K := by
    apply Subgroup.mem_normalizer_of_map_conj_eq
    have hle : P.map (MulAut.conj t).toMonoidHom ≤ P := by
      rintro _ ⟨x, hx, rfl⟩
      show t * x * t⁻¹ ∈ P
      rcases hPk x hx with rfl | rfl | rfl | rfl
      · simpa using P.one_mem
      · rw [htc]; exact hcP
      · rw [htb]; exact P.mul_mem hcP hbP
      · have : t * (c * b) * t⁻¹ = (t * c * t⁻¹) * (t * b * t⁻¹) := by group
        rw [this, htc, htb, ← mul_assoc, hcc, one_mul]; exact hbP
    exact Subgroup.eq_of_le_of_card_ge hle
      (by rw [Subgroup.card_map_of_injective (MulEquiv.injective _)])
  -- `t ∉ H`
  have htH : t ∉ H := by
    intro htH
    set P' := P.subgroupOf H
    haveI hP'n : P'.Normal := ⟨fun x hx h => by
      rw [Subgroup.mem_subgroupOf] at hx ⊢
      exact hPn h.1 h.2 x hx⟩
    have hP'4 : Nat.card P' = 4 := by
      rw [← hP4]; exact Nat.card_congr (Subgroup.subgroupOfEquivOfLe hPH).toEquiv
    have hq3 : Nat.card (H ⧸ P') = 3 := by
      have := Subgroup.card_eq_card_quotient_mul_card_subgroup P'
      rw [hH12, hP'4] at this
      omega
    set y : H := ⟨t, htH⟩
    have h3 : (QuotientGroup.mk y : H ⧸ P') ^ 3 = 1 := by rw [← hq3]; exact pow_card_eq_one'
    have h4' : (QuotientGroup.mk y : H ⧸ P') ^ 4 = 1 := by
      rw [← QuotientGroup.mk_pow]
      have : y ^ 4 = 1 := by
        apply Subtype.ext
        show t ^ 4 = 1
        rw [show (4 : ℕ) = 2 + 2 by norm_num, pow_add, sq, htt, hcc]
      rw [this, QuotientGroup.mk_one]
    have h1 : (QuotientGroup.mk y : H ⧸ P') = 1 := by
      have : (QuotientGroup.mk y : H ⧸ P') = (QuotientGroup.mk y) ^ 4 * ((QuotientGroup.mk y) ^ 3)⁻¹ := by
        group
      rw [this, h3, h4', inv_one, mul_one]
    rw [QuotientGroup.eq_one_iff, Subgroup.mem_subgroupOf] at h1
    exact ht1 (hP2 t h1)
  -- `H ≤ K`
  have hHK : H ≤ K := by
    intro h hh
    rw [Subgroup.mem_normalizer_iff]
    intro y
    refine ⟨hPn h hh y, fun hy => ?_⟩
    have := hPn h⁻¹ (H.inv_mem hh) _ hy
    simpa [mul_assoc] using this
  -- `|K| ≤ 24`: orbit–stabilizer for the conjugation action on `c`
  letI : MulAction K G := MulAction.compHom G (MulAut.conj.comp K.subtype)
  have hsmul : ∀ (k : K) (x : G), k • x = (k : G) * x * (k : G)⁻¹ := fun _ _ => rfl
  have horb : (MulAction.orbit K c).ncard ≤ 3 := by
    have hsub : MulAction.orbit K c ⊆ {c, b, c * b} := by
      rintro _ ⟨k, rfl⟩
      show k • c ∈ ({c, b, c * b} : Set G)
      rw [hsmul]
      have hm : (k : G) * c * (k : G)⁻¹ ∈ P :=
        (Subgroup.mem_normalizer_iff.mp k.2 c).mp hcP
      have hne : (k : G) * c * (k : G)⁻¹ ≠ 1 := by
        intro h; apply hc1
        have : c = (k : G)⁻¹ * ((k : G) * c * (k : G)⁻¹) * k := by group
        rw [this, h]; group
      rcases hPk _ hm with h | h | h | h
      · exact absurd h hne
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h)
    calc (MulAction.orbit K c).ncard ≤ ({c, b, c * b} : Set G).ncard :=
          Set.ncard_le_ncard hsub (Set.toFinite _)
      _ ≤ 3 := by
          refine (Set.ncard_insert_le _ _).trans ?_
          have := Set.ncard_insert_le b ({c * b} : Set G)
          rw [Set.ncard_singleton] at this
          omega
  -- key computation inside `D ∩ K`
  have hcase : ∀ y ∈ A, y ∈ K → y * y = 1 ∨ y * y = c := by
    intro y hyA hyK
    have hm : y * b * y⁻¹ ∈ P := (Subgroup.mem_normalizer_iff.mp hyK b).mp hbP
    have hyb : y * b * y⁻¹ = y * y * b := by
      have := hbinv y⁻¹ (A.inv_mem hyA)
      rw [inv_inv] at this
      calc y * b * y⁻¹ = y * (b * y⁻¹ * b⁻¹) * b := by group
        _ = y * y * b := by rw [this]
    rw [hyb] at hm
    rcases hPk _ hm with h | h | h | h
    · exfalso; apply hbA
      have : b = (y * y)⁻¹ := eq_inv_of_mul_eq_one_right h
      rw [this]; exact A.inv_mem (A.mul_mem hyA hyA)
    · exfalso; apply hbA
      have : b = (y * y)⁻¹ * c := by rw [← h]; group
      rw [this]; exact A.mul_mem (A.inv_mem (A.mul_mem hyA hyA)) hcA
    · left; simpa using congrArg (· * b⁻¹) h
    · right; simpa using congrArg (· * b⁻¹) h
  have hpow4 : ∀ y ∈ A, y ∈ K → y ^ 4 = 1 := by
    intro y hyA hyK
    rw [show (4 : ℕ) = 2 + 2 by norm_num, pow_add, sq]
    rcases hcase y hyA hyK with h | h <;> rw [h]
    · simp
    · exact hcc
  have hstab : ∀ k : K, k • c = c → (k : G) ∈ A ∨ (k : G) * b ∈ A := by
    intro k hk
    rw [hsmul] at hk
    have hkD : (k : G) ∈ D := hNc ▸ Subgroup.mem_normalizer_zpowers_of_commute (by
      calc (k : G) * c = (k : G) * c * (k : G)⁻¹ * k := by group
        _ = c * k := by rw [hk])
    rcases hD _ hkD with h | h
    · exact Or.inl h
    · right
      have : (k : G) * b = ((k : G) * w) * (b * w)⁻¹ := by
        rw [_root_.mul_inv_rev, hbi]; group
      rw [this]; exact A.mul_mem h (A.inv_mem hbw)
  -- `|K ∩ C(c)| ≤ 8`
  have hstabcard : Nat.card (MulAction.stabilizer K c) ≤ 8 := by
    haveI := Fintype.ofFinite A
    let Sa : Finset A := Finset.univ.filter (fun x : A => x ^ 4 = 1)
    have hSa : Sa.card ≤ 4 := IsCyclic.card_pow_eq_one_le (α := A) (by norm_num)
    let T : Finset G := Sa.image (fun x : A => (x : G)) ∪ Sa.image (fun x : A => (x : G) * b)
    have hT : T.card ≤ 8 := by
      calc T.card ≤ (Sa.image (fun x : A => (x : G))).card +
            (Sa.image (fun x : A => (x : G) * b)).card := Finset.card_union_le _ _
        _ ≤ Sa.card + Sa.card := Nat.add_le_add Finset.card_image_le Finset.card_image_le
        _ ≤ 8 := by omega
    have hmem : ∀ k : MulAction.stabilizer K c, ((k : K) : G) ∈ T := by
      intro k
      have hk : (k : K) • c = c := k.2
      have hkK : ((k : K) : G) ∈ K := (k : K).2
      rcases hstab k hk with h | h
      · apply Finset.mem_union_left
        exact Finset.mem_image.mpr ⟨⟨_, h⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _,
          Subtype.ext (by simpa using hpow4 _ h hkK)⟩, rfl⟩
      · apply Finset.mem_union_right
        refine Finset.mem_image.mpr ⟨⟨_, h⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _,
          Subtype.ext (by simpa using hpow4 _ h (K.mul_mem hkK (hPK hbP)))⟩, ?_⟩
        show (k : G) * b * b = k
        rw [mul_assoc, hbb, mul_one]
    calc Nat.card (MulAction.stabilizer K c) ≤ Nat.card T :=
          Nat.card_le_card_of_injective (fun k => (⟨((k : K) : G), hmem k⟩ : T))
            (fun k k' h => by
              have := congrArg Subtype.val h
              exact Subtype.ext (Subtype.ext this))
      _ = T.card := Nat.card_eq_finsetCard T
      _ ≤ 8 := hT
  have hK24 : Nat.card K ≤ 24 := by
    have := Subgroup.card_mul_index (MulAction.stabilizer K c)
    rw [MulAction.index_stabilizer] at this
    rw [← this]
    calc Nat.card (MulAction.stabilizer K c) * (MulAction.orbit K c).ncard ≤ 8 * 3 :=
          Nat.mul_le_mul hstabcard horb
      _ = 24 := by norm_num
  -- `|K| = 24`
  have hK : Nat.card K = 24 := by
    have hdvd : 12 ∣ Nat.card K := hH12 ▸ Subgroup.card_dvd_of_le hHK
    obtain ⟨m, hm⟩ := hdvd
    have hne : Nat.card K ≠ 12 := by
      intro h
      apply htH
      have := Subgroup.eq_of_le_of_card_ge hHK (by rw [h, hH12])
      rw [this]; exact htK
    have hpos : 0 < Nat.card K := Nat.card_pos
    have : m ≤ 2 := by omega
    interval_cases m <;> omega
  -- trivial centre
  have hcenter : Subgroup.center K = ⊥ := by
    rw [eq_bot_iff]
    intro z hz
    rw [Subgroup.mem_center_iff] at hz
    rw [Subgroup.mem_bot]
    have hcomm : ∀ y ∈ K, y * (z : G) = (z : G) * y := fun y hy =>
      congrArg Subtype.val (hz ⟨y, hy⟩)
    have hzc : (z : K) • c = c := by
      rw [hsmul, ← hcomm c (hPK hcP), mul_inv_cancel_right]
    rcases hstab z hzc with h | h
    · -- `z ∈ A`: `z² = 1`
      have hzb := hcomm b (hPK hbP)
      have hzz : (z : G) * z = 1 := by
        have := hbinv (z : G) h
        have e2 : b * (z : G) * b⁻¹ = (z : G) := by rw [hzb, mul_inv_cancel_right]
        rw [e2] at this
        have := congrArg (· * (z : G)) this
        simpa using this
      by_cases hz1 : (z : G) = 1
      · exact Subtype.ext hz1
      · exfalso
        have hzc' : (z : G) = c := Subgroup.eq_of_mem_of_isCyclic_of_mul_self_eq_one hcA h hcc hzz hc1 hz1
        apply hc1
        have := eq_one_of_central_A4 e (x := ⟨c, hPH hcP⟩) (fun y => by
          apply Subtype.ext
          show (y : G) * c = c * y
          rw [← hzc']
          exact hcomm _ (hHK y.2))
        exact congrArg Subtype.val this
    · -- `z ∉ A`: `z t z⁻¹ = t⁻¹`
      exfalso
      have hs := Subgroup.conj_eq_inv_of_mul_mem_of_forall_conj_eq_inv hbinv h t htA
      -- `z = (z b) b`
      have hzt : (z : G) * t * (z : G)⁻¹ = t⁻¹ := by
        have hbt : b⁻¹ * t * b = t⁻¹ :=
          Subgroup.inv_mul_mul_eq_inv_of_forall_conj_eq_inv hbinv t htA
        calc (z : G) * t * (z : G)⁻¹ = ((z : G) * b) * (b⁻¹ * t * b) * ((z : G) * b)⁻¹ := by
              group
          _ = ((z : G) * b) * t⁻¹ * ((z : G) * b)⁻¹ := by rw [hbt]
          _ = t⁻¹ := by
              have : ((z : G) * b) * t⁻¹ = t⁻¹ * ((z : G) * b) :=
                Subgroup.mul_comm_of_forall_conj_eq_inv hw h (A.inv_mem htA)
              rw [this]; group
      have hzt' : (z : G) * t * (z : G)⁻¹ = t := by
        rw [← hcomm t htK, mul_inv_cancel_right]
      apply ht1
      have : t = t⁻¹ := hzt'.symm.trans hzt
      calc t * t = t * t⁻¹ := by rw [← this]
        _ = 1 := mul_inv_cancel t
  -- four Sylow `3`-subgroups
  have hsyl : Nat.card (Sylow 3 K) = 4 := by
    have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
    obtain ⟨h3, hh3⟩ := exists_prime_orderOf_dvd_card' (G := H) 3 (by rw [hH12]; norm_num)
    set x3 : G := (h3 : G)
    have hx3H : x3 ∈ H := h3.2
    have hx3 : orderOf x3 = 3 := by rw [Subgroup.orderOf_coe]; exact hh3
    set Q : Subgroup K := Subgroup.zpowers ⟨x3, hHK hx3H⟩
    have hQ3 : Nat.card Q = 3 := by
      rw [Nat.card_zpowers, ← Subgroup.orderOf_coe]; exact hx3
    have hQp : IsPGroup 3 Q := IsPGroup.of_card (n := 1) (by rw [hQ3, pow_one])
    obtain ⟨S, hQS⟩ := hQp.exists_le_sylow
    have hS3 : Nat.card S = 3 := by
      obtain ⟨n, hn⟩ := S.isPGroup'.exists_card_eq
      have h3dvd : 3 ∣ Nat.card S := by
        have := Subgroup.card_dvd_of_le hQS; rwa [hQ3] at this
      have hSd : Nat.card S ∣ 24 := by rw [← hK]; exact Subgroup.card_subgroup_dvd_card _
      rw [hn] at h3dvd hSd ⊢
      have hn1 : n ≤ 1 := by
        by_contra h; push_neg at h
        have := (pow_dvd_pow 3 h).trans hSd
        norm_num at this
      interval_cases n
      · norm_num at h3dvd
      · rfl
    have hSQ : (S : Subgroup K) = Q :=
      (Subgroup.eq_of_le_of_card_ge hQS (by rw [hS3, hQ3])).symm
    have hidx : S.index = 8 := by
      have := Subgroup.card_mul_index (S : Subgroup K)
      rw [hS3, hK] at this
      omega
    have hdvd : Nat.card (Sylow 3 K) ∣ 8 := hidx ▸ S.card_dvd_index
    have hmod := card_sylow_modEq_one 3 K
    have hle : Nat.card (Sylow 3 K) ≤ 8 := Nat.le_of_dvd (by norm_num) hdvd
    have hne1 : Nat.card (Sylow 3 K) ≠ 1 := by
      intro h1
      haveI : Subsingleton (Sylow 3 K) := (Nat.card_eq_one_iff_unique.mp h1).1
      -- `c x₃ c⁻¹ ∈ ⟨x₃⟩`
      have hcQ : c * x3 * c⁻¹ ∈ Subgroup.zpowers x3 := by
        have hcK : c ∈ K := hPK hcP
        have hSn := (Sylow.normal_of_subsingleton S).conj_mem
        have hmem := hSn ⟨x3, hHK hx3H⟩ (hSQ ▸ Subgroup.mem_zpowers _) ⟨c, hcK⟩
        rw [hSQ] at hmem
        obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp hmem
        refine Subgroup.mem_zpowers_iff.mpr ⟨n, ?_⟩
        have := congrArg Subtype.val hn
        simpa using this
      have hxc : x3 * c * x3⁻¹ ∈ P := hPn x3 hx3H c hcP
      set r := c * x3 * c⁻¹ * x3⁻¹
      have hrQ : r ∈ Subgroup.zpowers x3 :=
        Subgroup.mul_mem _ hcQ (Subgroup.inv_mem _ (Subgroup.mem_zpowers _))
      have hrP : r ∈ P := by
        have : r = c * (x3 * c * x3⁻¹) := by simp only [r, hci]; group
        rw [this]; exact P.mul_mem hcP hxc
      have hr1 : r = 1 := by
        have h2 : orderOf r ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [sq]; exact hP2 r hrP)
        have h3' : orderOf r ∣ 3 := by
          rw [← hx3]; exact orderOf_dvd_of_mem_zpowers hrQ
        have := Nat.dvd_gcd h2 h3'
        have h1 : orderOf r ∣ 1 := by simpa using this
        exact orderOf_eq_one_iff.mp (Nat.dvd_one.mp h1)
      have hcx : c * x3 = x3 * c := by
        have h := hr1
        simp only [r] at h
        rw [mul_inv_eq_one] at h
        calc c * x3 = c * x3 * c⁻¹ * c := by group
          _ = x3 * c := by rw [h]
      -- `c` is central in `H = P ⊔ ⟨x₃⟩`
      set L := P ⊔ Subgroup.zpowers x3
      have hLH : L ≤ H := sup_le hPH ((Subgroup.zpowers_le).mpr hx3H)
      have hL : L = H := by
        apply Subgroup.eq_of_le_of_card_ge hLH
        have h4L : 4 ∣ Nat.card L := hP4 ▸ Subgroup.card_dvd_of_le le_sup_left
        have h3L : 3 ∣ Nat.card L := by
          rw [← hx3, ← Nat.card_zpowers]; exact Subgroup.card_dvd_of_le le_sup_right
        have h12 : 12 ∣ Nat.card L := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num) h4L h3L
        rw [hH12]
        exact Nat.le_of_dvd Nat.card_pos h12
      have hcent : L ≤ Subgroup.centralizer ({c} : Set G) := by
        apply sup_le
        · intro x hx
          rw [Subgroup.mem_centralizer_singleton_iff]
          exact (hPcomm c hcP x hx).symm
        · rw [Subgroup.zpowers_le, Subgroup.mem_centralizer_singleton_iff]
          exact hcx.symm
      apply hc1
      have := eq_one_of_central_A4 e (x := ⟨c, hPH hcP⟩) (fun y => by
        apply Subtype.ext
        show (y : G) * c = c * y
        have hyL : (y : G) ∈ L := by rw [hL]; exact y.2
        have := hcent hyL
        rw [Subgroup.mem_centralizer_singleton_iff] at this
        exact this.eq)
      exact congrArg Subtype.val this
    have hmod' : Nat.card (Sylow 3 K) % 3 = 1 := hmod
    exact eq_four_of_dvd_eight hne1 hdvd hmod'
  exact CFSG.Glauberman.Dickson.huppert_II_8_17_c_order_twenty_four_four_sylow_three hK hsyl
    hcenter

end Generic

/-! ### `PSL₂(q)`, `q ≡ ±1 (8)` -/

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-- The torus frame for `q ≡ ±1 (8)`: `A = T` (`q ≡ 1 (8)`) or `Tp` (`q ≡ 7 (8)`), `4 ∣ |A|`,
`D = N(A) = N(⟨c⟩)` for the involution `c ∈ A`. -/
theorem s4_frame (hq : 4 ≤ Fintype.card F)
    (h8 : Fintype.card F % 8 = 1 ∨ Fintype.card F % 8 = 7) :
    ∃ (A D : Subgroup PSL(2, F)) (w c : PSL(2, F)), IsCyclic A ∧
      (∀ x ∈ A, w * x * w⁻¹ = x⁻¹) ∧ w * w = 1 ∧
      (∀ x ∈ D, x ∈ A ∨ x * w ∈ A) ∧ 4 ∣ Nat.card A ∧ c ∈ A ∧ orderOf c = 2 ∧
      Subgroup.normalizer (Subgroup.zpowers c : Set PSL(2, F)) = D := by
  have hd : Nat.gcd 2 (Fintype.card F - 1) = 2 := by
    rw [gcd_two_eq]; split_ifs with h
    · rfl
    · omega
  rcases h8 with h1 | h7
  · have hT := card_splitTorus (F := F)
    rw [hd] at hT
    obtain ⟨c, hcT, hc⟩ := Subgroup.exists_mem_orderOf_eq_two_of_even_card (H := splitTorus F)
      (by rw [Nat.even_iff]; omega)
    exact ⟨splitTorus F, monomial F, weyl F, c, isCyclic_splitTorus,
      fun _ h => weyl_conj_of_mem_splitTorus h, weyl_mul_self,
      fun x hx => (mem_monomial_iff' hq).mp hx, ⟨Nat.card (splitTorus F) / 4, by omega⟩, hcT, hc,
      normalizer_zpowers_of_mem_splitTorus hq hcT hc⟩
  · have hT := card_nonsplitTorus (F := F)
    rw [hd] at hT
    obtain ⟨c, hcT, hc⟩ := Subgroup.exists_mem_orderOf_eq_two_of_even_card (H := nonsplitTorus F)
      (by rw [Nat.even_iff]; omega)
    exact ⟨nonsplitTorus F, nonsplitNormalizer F, nsW F, c, isCyclic_nonsplitTorus,
      fun _ h => nsW_conj_of_mem h, nsW_mul_self, fun x hx => mem_nonsplitNormalizer_iff.mp hx,
      ⟨Nat.card (nonsplitTorus F) / 4, by omega⟩, hcT, hc,
      normalizer_zpowers_of_mem_nonsplitTorus hcT hc⟩

/-- **`A4_le_S4`** (`G = PSL₂(q)`, `q ≡ ±1 (8)`): every subgroup isomorphic to `A₄` lies in a
subgroup isomorphic to `S₄` (namely the normalizer of its Klein four subgroup). -/
theorem A4_le_S4 (hq : 4 ≤ Fintype.card F)
    (h8 : Fintype.card F % 8 = 1 ∨ Fintype.card F % 8 = 7) {H : Subgroup PSL(2, F)}
    (e : H ≃* alternatingGroup (Fin 4)) :
    ∃ K : Subgroup PSL(2, F), H ≤ K ∧ Nonempty (K ≃* Equiv.Perm (Fin 4)) := by
  obtain ⟨A, D, w, c, hAc, hw, hw2, hD, h4, hcA, hc, hNc⟩ := s4_frame hq h8
  have h4F : Nat.card (Fin 4) = 4 := by simp
  set V₀ := alternatingGroup.kleinFour (Fin 4)
  haveI : IsKleinFour V₀ := alternatingGroup.kleinFour_isKleinFour h4F
  set P := (V₀.map e.symm.toMonoidHom).map H.subtype
  have hP4 : Nat.card P = 4 := by
    rw [Subgroup.card_map_of_injective H.subtype_injective,
      Subgroup.card_map_of_injective e.symm.injective]
    exact alternatingGroup.kleinFour_card_of_card_eq_four h4F
  have hV₀ : V₀.Normal := alternatingGroup.normal_kleinFour h4F
  have hPH : P ≤ H := Subgroup.map_subtype_le _
  have hPn : ∀ h ∈ H, ∀ y : PSL(2, F), y ∈ P → h * y * h⁻¹ ∈ P := by
    rintro h hh _ ⟨_, ⟨v, hv, rfl⟩, rfl⟩
    exact ⟨⟨h, hh⟩ * e.symm v * ⟨h, hh⟩⁻¹, ⟨e ⟨h, hh⟩ * v * (e ⟨h, hh⟩)⁻¹,
      hV₀.conj_mem v hv _, by simp⟩, rfl⟩
  have hP2 : ∀ y ∈ P, y * y = 1 := by
    rintro _ ⟨_, ⟨v, hv, rfl⟩, rfl⟩
    have h1 : (⟨v, hv⟩ : V₀) * ⟨v, hv⟩ = 1 := IsKleinFour.mul_self _
    have h2 : v * v = 1 := congrArg Subtype.val h1
    show ((e.symm v : H) : PSL(2, F)) * (e.symm v : H) = 1
    rw [← Subgroup.coe_mul, ← map_mul, h2, map_one, Subgroup.coe_one]
  -- an involution of `P`, conjugate to `c`
  obtain ⟨a, haP, ha1⟩ : ∃ a ∈ P, a ≠ 1 := by
    by_contra h
    push_neg at h
    have : P = ⊥ := (Subgroup.eq_bot_iff_forall _).mpr h
    rw [this, Subgroup.card_bot] at hP4
    omega
  obtain ⟨g, hg⟩ := involution_conj (orderOf_eq_two_of_mul_self_eq_one (hP2 a haP) ha1) hc
  -- conjugate everything by `g`
  set σ := (MulAut.conj g).toMonoidHom
  set H' := H.map σ
  set P' := P.map σ
  have e' : H' ≃* alternatingGroup (Fin 4) :=
    ((H.equivMapOfInjective σ (MulEquiv.injective _)).symm).trans e
  have hP'H' : P' ≤ H' := Subgroup.map_mono hPH
  have hP'4 : Nat.card P' = 4 := by rw [Subgroup.card_map_of_injective (MulEquiv.injective _), hP4]
  have hP'n : ∀ h ∈ H', ∀ y ∈ P', h * y * h⁻¹ ∈ P' := by
    rintro _ ⟨h, hh, rfl⟩ _ ⟨y, hy, rfl⟩
    refine ⟨h * y * h⁻¹, hPn h hh y hy, ?_⟩
    rw [map_mul, map_mul, map_inv]
  have hP'2 : ∀ y ∈ P', y * y = 1 := by
    rintro _ ⟨y, hy, rfl⟩
    rw [← map_mul, hP2 y hy, map_one]
  have hcP' : c ∈ P' := ⟨a, haP, by rw [← hg]; rfl⟩
  obtain ⟨φ⟩ := normalizer_klein_iso_S4 hw hw2 hD h4 hcA hc hNc e' hP'H' hP'4 hP'n hP'2 hcP'
  have hHN : H ≤ Subgroup.normalizer (P : Set PSL(2, F)) := by
    intro h hh
    rw [Subgroup.mem_normalizer_iff]
    intro y
    refine ⟨hPn h hh y, fun hy => ?_⟩
    have := hPn h⁻¹ (H.inv_mem hh) _ hy
    simpa [mul_assoc] using this
  have hKe : (Subgroup.normalizer (P' : Set PSL(2, F))).map (MulAut.conj g⁻¹).toMonoidHom =
      Subgroup.normalizer (P : Set PSL(2, F)) := by
    rw [Subgroup.normalizer_map_conj P g, map_conj_inv_map_conj]
  refine ⟨(Subgroup.normalizer (P' : Set PSL(2, F))).map (MulAut.conj g⁻¹).toMonoidHom, ?_, ?_⟩
  · rw [hKe]; exact hHN
  · exact ⟨((Subgroup.normalizer (P' : Set PSL(2, F))).equivMapOfInjective _
      (MulEquiv.injective _)).symm.trans φ⟩

end PSL2

end
