/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Rep.PSL28

/-!
# `coatom_norm_even` for `²G₂(3) ≅ PΓL₂(8)` (last item)

`K` with the data `D : L2FieldAutData K 2 3` (`L = L₂(8) ⊴ K`, `A = C₃`, `L0 = C_L(A) ≅ L₂(2)`)
and `|K| = 1512 = 2³·3³·7`. For `x ∈ K` of odd prime order:
* `|x| = 7`: `⟨x⟩` is conjugate to the split torus `T`, normalized by `N` of order `14`;
* `|x| = 3`: conjugate `x` into a Sylow `3`-subgroup `P ⊇ A`; `Q = P ∩ L` is cyclic of order `9`
  (conjugate to the nonsplit torus), and `b ∈ A ∖ 1` acts on a generator `γ` by `γ ↦ γ^s`,
  `s ∈ {4, 7}` (`s³ ≡ 1 (9)`, `s ≠ 1` as `9 ∤ |L0| = 6`).
  - `x ∈ L`: `x ∈ ⟨γ³⟩` is centralized by `A`, so `x ∈ L0 ≅ S₃` and `L0 ≤ N(⟨x⟩)`;
  - `x ∉ L`: `x = γⁱ b` with `b ∈ A ∖ 1`, and `x` is `Q`-conjugate to `b`; `N(A) ⊇ L0`.
-/

open Subgroup (card_conjugateBy conjugateBy mem_conjugateBy)
open scoped MatrixGroups
open CDCompact.RankOne

namespace CDCompact.ReeRep

variable {K : Type} [Group K]

lemma conj_pow_of_conj {b g : K} {s : ℕ} (h : b * g * b⁻¹ = g ^ s) (i : ℕ) :
    b * g ^ i * b⁻¹ = g ^ (s * i) := by
  rw [← conj_pow, h, ← pow_mul]

lemma cube_mul (c b : K) :
    (c * b) ^ 3 = c * (b * c * b⁻¹) * (b * (b * c * b⁻¹) * b⁻¹) * b ^ 3 := by
  rw [pow_three, pow_three]; group

lemma isCyclic_map' {H H' : Type*} [Group H] [Group H'] (f : H →* H') (A : Subgroup H)
    [IsCyclic A] : IsCyclic (A.map f) :=
  isCyclic_of_surjective (f.subgroupMap A) (f.subgroupMap_surjective A)

lemma exists_pow_lt [Finite K] {g z : K} (hz : z ∈ Subgroup.zpowers g) :
    ∃ i < orderOf g, g ^ i = z := by
  rw [← mem_powers_iff_mem_zpowers, Submonoid.mem_powers_iff] at hz
  obtain ⟨n, rfl⟩ := hz
  exact ⟨n % orderOf g, Nat.mod_lt _ (orderOf_pos g), pow_mod_orderOf g n⟩

lemma le_nrm_of_index_two [Finite K] {H M : Subgroup K} (hle : H ≤ M)
    (hc : Nat.card M = 2 * Nat.card H) : M ≤ Subgroup.normalizer H := by
  have hidx : (H.subgroupOf M).index = 2 := by
    have h1 := Subgroup.card_mul_index (H.subgroupOf M)
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hle).toEquiv, hc] at h1
    have hpos : 0 < Nat.card H := Nat.card_pos
    nlinarith
  have := Subgroup.normal_of_index_eq_two hidx
  exact Subgroup.le_normalizer_of_normal_subgroupOf hle

/-- **`PΓL₂(8)`: every element of odd prime order has a normalizer of even order.** -/
theorem normEvenGrp_pgaml [Finite K] (D : L2FieldAutData K 2 3) (hK : Nat.card K = 1512) :
    NormEvenGrp K := by
  -- basic orders
  have hr : D.r = 3 := (Nat.prime_dvd_prime_iff_eq D.r_prime Nat.prime_three).mp D.r_dvd
  have hA : Nat.card D.A = 3 := by rw [D.card_A, hr]
  obtain ⟨eL⟩ := D.iso_L
  have hL : Nat.card D.L = 504 := by rw [Nat.card_congr eL.toEquiv, card_psl28]
  have hT : Nat.card D.T = 7 := by have := D.card_T; norm_num at this; exact this
  have hN : Nat.card D.N = 14 := by have := D.card_N; norm_num at this; exact this
  have hL0 : Nat.card D.L0 = 6 := by
    obtain ⟨e0⟩ := D.L0_iso.2 (by simp)
    rw [hr] at e0
    rw [Nat.card_congr e0.toEquiv]
    exact card_psl22
  have hL0L : D.L0 ≤ D.L := D.L0_eq ▸ inf_le_left
  have hL0C : D.L0 ≤ Subgroup.centralizer (D.A : Set K) := D.L0_eq ▸ inf_le_right
  have hLn := D.L_normal
  intro x hp ho
  have hdvd : orderOf x ∣ 2 ^ 3 * 3 ^ 3 * 7 := by
    have := orderOf_dvd_natCard x; rw [hK] at this; norm_num; exact this
  have hx2 : orderOf x ≠ 2 := by
    intro h; rw [h] at ho; exact absurd ho (by decide)
  rcases (Nat.Prime.dvd_mul hp).mp hdvd with h | h7
  swap
  · -- `|x| = 7`
    have h7' : orderOf x = 7 := (Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp h7
    have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
    obtain ⟨g, -, hxg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := 7) (St := ⊤) le_top
      (IsPGroup.of_card (n := 1) (by rw [hT, pow_one])) (k := 216)
      (by rw [Subgroup.card_top, hK, hT]) (by norm_num)
      (IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, h7', pow_one])) le_top
    have hxeq : Subgroup.zpowers x = conjugateBy g D.T :=
      Subgroup.eq_of_le_of_card_ge hxg (by rw [card_conjugateBy, Nat.card_zpowers, h7', hT])
    have hNT : D.N ≤ Subgroup.normalizer D.T := le_nrm_of_index_two D.T_le_N (by rw [hN, hT])
    rw [hxeq]
    show Even (Nat.card (Subgroup.normalizer (mapE (MulAut.conj g) D.T : Set K)))
    rw [nrm_mapE, card_mapE]
    exact Subgroup.even_card_of_le hNT (by rw [hN]; decide)
  rcases (Nat.Prime.dvd_mul hp).mp h with h | h
  · exact absurd ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp (hp.dvd_of_dvd_pow h)) hx2
  have h3 : orderOf x = 3 := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp
    (hp.dvd_of_dvd_pow h)
  -- a Sylow `3`-subgroup `P ⊇ A`
  obtain ⟨P, hAP⟩ := (IsPGroup.of_card (n := 1) (by rw [hA, pow_one]) :
    IsPGroup 3 D.A).exists_le_sylow
  have hP : Nat.card P = 27 := by
    rw [P.card_eq_multiplicity, hK,
      factorization_eq_of_dvd (k := 3) Nat.prime_three (by norm_num) (by norm_num) (by norm_num)]
    norm_num
  -- the elements of `A`
  have hA3 : ∀ b ∈ D.A, b ^ 3 = 1 := fun b hb =>
    orderOf_dvd_iff_pow_eq_one.mp (hA ▸ Subgroup.orderOf_dvd_natCard D.A hb)
  have hAz : ∀ b ∈ D.A, b ≠ 1 → Subgroup.zpowers b = D.A := by
    intro b hb hb1
    refine Subgroup.eq_of_le_of_card_ge (Subgroup.zpowers_le.mpr hb) ?_
    rw [Nat.card_zpowers, orderOf_eq_prime (hA3 b hb) hb1, hA]
  have hAL : ∀ b ∈ D.A, b ∈ D.L → b = 1 := by
    intro b hb hbL
    have : b ∈ D.L ⊓ D.A := ⟨hbL, hb⟩
    rw [D.L_inf_A] at this
    exact Subgroup.mem_bot.mp this
  obtain ⟨a, ha⟩ := exists_prime_orderOf_dvd_card' (G := D.A) 3 (by rw [hA])
  have ha1 : (a : K) ≠ 1 := by
    intro h; rw [← Subgroup.orderOf_coe, h, orderOf_one] at ha; norm_num at ha
  -- `L0 ≤ N(A)`
  have hL0NA : ∀ b ∈ D.A, b ≠ 1 → Even (Nat.card (Subgroup.normalizer (Subgroup.zpowers b : Set K))) := by
    intro b hb hb1
    rw [hAz b hb hb1]
    exact Subgroup.even_card_of_le (hL0C.trans (Subgroup.centralizer_le_normalizer _)) (by rw [hL0]; decide)
  -- `K / L` has order `3`
  have hidx : D.L.index = 3 := by
    have := Subgroup.card_mul_index D.L
    rw [hL, hK] at this
    omega
  -- `Q = P ∩ L` has order `9`
  set Q : Subgroup K := (P : Subgroup K) ⊓ D.L with hQdef
  have hQ : Nat.card Q = 9 := by
    let f : P →* K ⧸ D.L := (QuotientGroup.mk' D.L).comp (P : Subgroup K).subtype
    have hker : f.ker = D.L.subgroupOf P := by
      ext y
      simp [f, Subgroup.mem_subgroupOf, QuotientGroup.eq_one_iff]
    have h1 := Subgroup.card_ker_mul_card_range f
    rw [hker, Subgroup.card_subgroupOf_eq_card_inf, hP] at h1
    have hr3 : Nat.card f.range ∣ 3 := by
      have := Subgroup.card_subgroup_dvd_card f.range
      rwa [← Subgroup.index_eq_card, hidx] at this
    have hr1 : Nat.card f.range ≠ 1 := by
      intro h1'
      rw [Subgroup.card_eq_one] at h1'
      have : f ⟨a, hAP a.2⟩ ∈ f.range := ⟨_, rfl⟩
      rw [h1', Subgroup.mem_bot] at this
      simp only [f, MonoidHom.comp_apply, Subgroup.coe_subtype, QuotientGroup.mk'_apply,
        QuotientGroup.eq_one_iff] at this
      exact ha1 (hAL a a.2 this)
    rcases (Nat.dvd_prime Nat.prime_three).mp hr3 with h | h
    · exact absurd h hr1
    · rw [h] at h1; rw [hQdef]; omega
  -- `Q` is cyclic
  obtain ⟨Q0, hQ0, hQ0c⟩ := psl28_exists_cyclic_nine
  set Q0' : Subgroup K := (Q0.map eL.symm.toMonoidHom).map D.L.subtype with hQ0'def
  have hQ0'c : Nat.card Q0' = 9 := by
    rw [hQ0'def, Subgroup.card_map_of_injective D.L.subtype_injective,
      Subgroup.card_map_of_injective eL.symm.injective, hQ0]
  have hQ0'cyc : IsCyclic Q0' := by
    have := isCyclic_map' eL.symm.toMonoidHom Q0
    exact isCyclic_map' D.L.subtype _
  have hQL : Q ≤ D.L := inf_le_right
  obtain ⟨h, -, hQh⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := 3) (St := D.L) (Subgroup.map_subtype_le _)
    (IsPGroup.of_card (n := 2) (by rw [hQ0'c]; norm_num)) (k := 56) (by rw [hL, hQ0'c])
    (by norm_num) (IsPGroup.of_card (n := 2) (by rw [hQ]; norm_num)) hQL
  have hQeq : Q = conjugateBy h Q0' :=
    Subgroup.eq_of_le_of_card_ge hQh (by rw [card_conjugateBy, hQ, hQ0'c])
  have hQcyc : IsCyclic Q := by
    rw [hQeq]; exact isCyclic_map' _ _
  obtain ⟨γ, hγ⟩ := IsCyclic.exists_generator (α := Q)
  set g : K := (γ : K) with hgdef
  have hg9 : orderOf g = 9 := by
    rw [hgdef, Subgroup.orderOf_coe, orderOf_eq_card_of_forall_mem_zpowers hγ, hQ]
  have hgQ : g ∈ Q := γ.2
  have hQg : ∀ z ∈ Q, ∃ i < 9, g ^ i = z := by
    intro z hz
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp (hγ ⟨z, hz⟩)
    have : z ∈ Subgroup.zpowers g := ⟨k, by simpa using congrArg Subtype.val hk⟩
    rw [← hg9]; exact exists_pow_lt this
  -- the action of `A` on `Q`
  have hact : ∀ b ∈ D.A, b ≠ 1 → ∃ s, (s = 4 ∨ s = 7) ∧ b * g * b⁻¹ = g ^ s := by
    intro b hb hb1
    have hbg : b * g * b⁻¹ ∈ Q :=
      ⟨(P : Subgroup K).mul_mem ((P : Subgroup K).mul_mem (hAP hb) hgQ.1)
        ((P : Subgroup K).inv_mem (hAP hb)), hLn.conj_mem g hgQ.2 b⟩
    obtain ⟨s, hs9, hs⟩ := hQg _ hbg
    refine ⟨s, ?_, hs.symm⟩
    have hb3 : b * (b * (b * g * b⁻¹) * b⁻¹) * b⁻¹ = g := by
      have : b * (b * (b * g * b⁻¹) * b⁻¹) * b⁻¹ = b ^ 3 * g * (b ^ 3)⁻¹ := by
        rw [pow_three]; group
      rw [this, hA3 b hb]; group
    rw [← hs, conj_pow_of_conj hs.symm, conj_pow_of_conj hs.symm] at hb3
    have hmod : s * (s * s) ≡ 1 [MOD 9] := by
      rw [← hg9]; exact pow_eq_pow_iff_modEq.mp (by rw [hb3, pow_one])
    have hs1 : s ≠ 1 := by
      rintro rfl
      have hcomm : ∀ z ∈ Q, z ∈ Subgroup.centralizer (D.A : Set K) := by
        intro z hz
        obtain ⟨i, -, rfl⟩ := hQg z hz
        rw [Subgroup.mem_centralizer_iff]
        intro c hc
        rw [← hAz b hb hb1] at hc
        obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hc
        have hbc : Commute b g := by
          rw [pow_one] at hs
          calc b * g = (b * g * b⁻¹) * b := by group
            _ = g * b := by rw [← hs]
        exact ((hbc.pow_right i).zpow_left k).eq
      have hQL0 : Q ≤ D.L0 := fun z hz => D.L0_eq ▸ ⟨hz.2, hcomm z hz⟩
      have := Subgroup.card_dvd_of_le hQL0
      rw [hQ, hL0] at this
      norm_num at this
    unfold Nat.ModEq at hmod
    interval_cases s <;> omega
  -- reduce to `x ∈ P`
  obtain ⟨c, -, hxc⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := 3) (St := ⊤) le_top P.isPGroup (k := 56)
    (by rw [Subgroup.card_top, hK, hP]) (by norm_num)
    (IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, h3, pow_one])) le_top
  have hyP : c⁻¹ * x * c ∈ (P : Subgroup K) := mem_conjugateBy.mp (hxc (Subgroup.mem_zpowers x))
  have hcard : Nat.card (Subgroup.normalizer (Subgroup.zpowers x : Set K)) =
      Nat.card (Subgroup.normalizer (Subgroup.zpowers (c⁻¹ * x * c) : Set K)) := by
    have := card_nrm_mapE (MulAut.conj c⁻¹) x
    rw [MulAut.conj_apply, inv_inv] at this
    exact this.symm
  rw [hcard]
  set y := c⁻¹ * x * c with hydef
  have hy3 : orderOf y = 3 := by
    have := orderOf_conj c⁻¹ x
    rw [inv_inv] at this
    rw [hydef, this, h3]
  have hy1 : y ≠ 1 := by intro h; rw [h, orderOf_one] at hy3; norm_num at hy3
  by_cases hyL : y ∈ D.L
  · -- inner: `y ∈ L0`
    obtain ⟨i, hi9, hiy⟩ := hQg y ⟨hyP, hyL⟩
    rw [← hiy] at hy3 hy1 hyL ⊢
    have h9i : 9 ∣ i * 3 := by
      rw [← hg9]; apply orderOf_dvd_of_pow_eq_one
      rw [pow_mul, ← hy3, pow_orderOf_eq_one]
    obtain ⟨s, hs, hsa⟩ := hact a a.2 ha1
    have hai : (a : K) * g ^ i * (a : K)⁻¹ = g ^ i := by
      rw [conj_pow_of_conj hsa]
      apply pow_eq_pow_iff_modEq.mpr
      rw [hg9]
      unfold Nat.ModEq
      rcases hs with rfl | rfl <;> omega
    have hyL0 : g ^ i ∈ D.L0 := by
      refine D.L0_eq ▸ ⟨hyL, Subgroup.mem_centralizer_iff.mpr ?_⟩
      intro c' hc'
      rw [← hAz a a.2 ha1] at hc'
      obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hc'
      have hcomm : Commute (a : K) (g ^ i) := by
        rw [commute_iff_eq]
        calc (a : K) * g ^ i = ((a : K) * g ^ i * (a : K)⁻¹) * a := by group
          _ = g ^ i * a := by rw [hai]
      exact (hcomm.zpow_left k).eq
    have hle : Subgroup.zpowers (g ^ i) ≤ D.L0 := Subgroup.zpowers_le.mpr hyL0
    exact Subgroup.even_card_of_le (le_nrm_of_index_two hle (by rw [hL0, Nat.card_zpowers, hy3]))
      (by rw [hL0]; decide)
  · -- outer: `y` is conjugate to a generator of `A`
    have hidxQ : Nat.card (K ⧸ D.L) = 3 := by rw [← Subgroup.index_eq_card, hidx]
    have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
    set α : K ⧸ D.L := QuotientGroup.mk (a : K)
    have hα1 : α ≠ 1 := by
      intro h'
      rw [QuotientGroup.eq_one_iff] at h'
      exact ha1 (hAL a a.2 h')
    have hαtop : Subgroup.zpowers α = ⊤ := by
      apply Subgroup.eq_top_of_card_eq
      rw [Nat.card_zpowers, hidxQ]
      exact orderOf_eq_prime (by
        have := pow_card_eq_one' (G := K ⧸ D.L) (x := α); rwa [hidxQ] at this) hα1
    have hmy : (QuotientGroup.mk y : K ⧸ D.L) ∈ Subgroup.zpowers α := by
      rw [hαtop]; trivial
    obtain ⟨k, -, hk⟩ := exists_pow_lt hmy
    set b : K := (a : K) ^ k with hbdef
    have hbA : b ∈ D.A := D.A.pow_mem a.2 k
    have hby : (QuotientGroup.mk b : K ⧸ D.L) = QuotientGroup.mk y := by
      rw [hbdef, QuotientGroup.mk_pow, hk]
    have hb1 : b ≠ 1 := by
      intro h'
      rw [h', QuotientGroup.mk_one, eq_comm, QuotientGroup.eq_one_iff] at hby
      exact hyL hby
    have hcL : y * b⁻¹ ∈ D.L := by
      rw [← QuotientGroup.eq_one_iff, QuotientGroup.mk_mul, QuotientGroup.mk_inv, ← hby,
        mul_inv_cancel]
    have hcP : y * b⁻¹ ∈ (P : Subgroup K) :=
      (P : Subgroup K).mul_mem hyP ((P : Subgroup K).inv_mem (hAP hbA))
    obtain ⟨i, hi9, hi⟩ := hQg _ ⟨hcP, hcL⟩
    have hyb : y = g ^ i * b := by rw [hi]; group
    obtain ⟨s, hs, hsb⟩ := hact b hbA hb1
    have hcube : g ^ (i + s * i + s * (s * i)) = 1 := by
      have := cube_mul (g ^ i) b
      have hy3' : y ^ 3 = 1 := by rw [← hy3]; exact pow_orderOf_eq_one y
      rw [← hyb, conj_pow_of_conj hsb, conj_pow_of_conj hsb, hA3 b hbA, mul_one, hy3',
        ← pow_add, ← pow_add] at this
      exact this.symm
    have h9 : 9 ∣ i + s * i + s * (s * i) := hg9 ▸ orderOf_dvd_of_pow_eq_one hcube
    have hj : ∃ j < 9, (j + i) % 9 = (s * j) % 9 := by
      have hi3 : i % 3 = 0 := by rcases hs with rfl | rfl <;> omega
      rcases hs with rfl | rfl
      · exact ⟨i / 3, by omega, by omega⟩
      · exact ⟨(2 * (i / 3)) % 3, by omega, by omega⟩
    obtain ⟨j, -, hj⟩ := hj
    have hconj : g ^ j * y * (g ^ j)⁻¹ = b := by
      have e1 : g ^ (j + i) = g ^ (s * j) := by
        rw [pow_eq_pow_iff_modEq, hg9]; exact hj
      have e2 : b * (g ^ j)⁻¹ * b⁻¹ = (g ^ (s * j))⁻¹ := by
        rw [← conj_pow_of_conj hsb j]; group
      calc g ^ j * y * (g ^ j)⁻¹ = g ^ (j + i) * (b * (g ^ j)⁻¹ * b⁻¹) * b := by
            rw [hyb, pow_add]; group
        _ = b := by rw [e1, e2]; group
    have := card_nrm_mapE (MulAut.conj (g ^ j)) y
    rw [MulAut.conj_apply, hconj] at this
    rw [← this]
    exact hL0NA b hbA hb1

end CDCompact.ReeRep
