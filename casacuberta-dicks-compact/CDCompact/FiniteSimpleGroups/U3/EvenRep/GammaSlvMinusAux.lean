/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaSlvPlus

/-!
# `U₃(2^k)`: tools for elements of order prime to `q + 1`, group theory

* `L₂(q)`: monomial conjugation of the torus, `gs_orderOf_weyl`;
* the subgroups `M2C^h`, `gsDl`, and their orders;
* `k` even: `gs_M2'_not_le_M3` (`M2'` lies in no conjugate of `M3`: orders force `q = 4`, and
  then `M3^g = T₃^g ⊔ D` would centralize `M2C`), `gs_three_in_M2'` (Sylow `3`),
  `gs_M2'_le_nrm` (`M2'^h ≤ N(⟨x⟩)` for `x ∈ M2'^h` of order `3`).

The edge rule `gs_Ia` of `Γ_x` is in `OS/S6/U3EvenRep/GammaSlvMinusAux.lean`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mono conjugateBy_mul conjugateBy_one isCoatom_conjugateBy_iff mem_conjugateBy)
open scoped MatrixGroups
open CDCompact.RankOne CDCompact.ReeRep PSL2

set_option linter.unusedSectionVars false
set_option warn.classDefReducibility false

namespace CDCompact.U3EvenRep

attribute [local instance] gsFT gsDE

/-! ### `L₂(q)` -/

section PSL

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

lemma gs_monomial_conj_torus (hq : 4 ≤ Fintype.card F) {a t : PSL(2, F)} (ha : a ∈ monomial F)
    (ht : t ∈ splitTorus F) : a * t * a⁻¹ = t ∨ a * t * a⁻¹ = t⁻¹ := by
  by_cases haT : a ∈ splitTorus F
  · left; rw [splitTorus_comm haT ht]; group
  · right
    have h1 := mul_self_of_mem_monomial hq ha haT
    have hat : a * t ∉ splitTorus F := fun h => haT (by
      have := (splitTorus F).mul_mem h ((splitTorus F).inv_mem ht)
      rwa [mul_inv_cancel_right] at this)
    have h2 := mul_self_of_mem_monomial hq ((monomial F).mul_mem ha (splitTorus_le_monomial ht)) hat
    have hai : a⁻¹ = a := inv_eq_of_mul_eq_one_right h1
    rw [hai]
    calc a * t * a = (a * t * a * t) * t⁻¹ := by group
      _ = t⁻¹ := by rw [show a * t * a * t = a * t * (a * t) by group, h2, one_mul]

lemma gs_orderOf_weyl : orderOf (weyl F) = 2 := by
  refine orderOf_eq_prime (by rw [sq]; exact weyl_mul_self) ?_
  intro h
  exact weyl_notMem_splitTorus (h ▸ (splitTorus F).one_mem)

end PSL

variable {G : Type} [Group G] {k : ℕ} (S : U3EvenStd G k)
include S

/-! ### `M2'`-vertices meet `M1`-vertices (`gs_Ia`) -/

lemma gs_C_prime : ∃ y ∈ S.M2C, (orderOf y).Prime ∧ Odd (orderOf y) := by
  have := std_finite S
  have hC := S.card_M2C
  have hq := std_four_le S
  have hd := u3_d_le_three (2 ^ k)
  have h1 : Nat.card S.M2C ≠ 1 := by
    intro h; rw [h, one_mul] at hC; omega
  obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd h1
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨y, hy⟩ := exists_prime_orderOf_dvd_card' (G := S.M2C) p hpd
  have hy' : orderOf (y : G) = p := by rw [Subgroup.orderOf_coe]; exact hy
  exact ⟨y, y.2, hy' ▸ hp, hy' ▸ Odd.of_dvd_nat (gs_odd_card_M2C S) hpd⟩

/-! ### `k` even -/

lemma gs_card_C_even (hk : Even k) : Nat.card S.M2C = 2 ^ k + 1 := by
  have := S.card_M2C; rwa [u3_d_even hk, mul_one] at this

lemma gs_not_three_dvd_C (hk : Even k) : ¬ 3 ∣ Nat.card S.M2C := by
  rw [gs_card_C_even S hk]; have := u3_pow_mod_three_even hk; omega

/-- The `L`-part `e⁻¹(N) ≤ M2L`. -/
noncomputable def gsDl : Subgroup G :=
  ((monomial (GaloisField 2 k)).map (gsE S).symm.toMonoidHom).map S.M2L.subtype

lemma gsDl_le_M2' : gsDl S ≤ gsM2' S := by
  rintro z ⟨w, ⟨n, hn, rfl⟩, rfl⟩
  refine (mem_gsK_iff S).mpr ⟨1, S.M2C.one_mem, _, ((gsE S).symm n).2, by simp, ?_⟩
  simpa using hn

lemma gsDl_le_M2L : gsDl S ≤ S.M2L := Subgroup.map_subtype_le _

lemma card_gsDl : Nat.card (gsDl S) = 2 * (2 ^ k - 1) := by
  rw [gsDl, Subgroup.card_map_of_injective S.M2L.subtype_injective,
    Subgroup.card_map_of_injective (gsE S).symm.injective, gs_card_N S]

/-- **`M2'` lies in no conjugate of `M3`** (`k` even). -/
theorem gs_M2'_not_le_M3 (hk : Even k) {g h : G} (hle : conjugateBy h (gsM2' S) ≤ conjugateBy g S.M3) :
    False := by
  have := std_finite S
  rw [gs_conjS_le_iff, ← conjugateBy_mul] at hle
  set g' := h⁻¹ * g
  have hd := u3_d_even hk
  have hC := gs_card_C_even S hk
  have hq := std_four_le S
  have hM3 : Nat.card S.M3 = 6 * (2 ^ k + 1) ^ 2 := by
    have := S.card_M3; rwa [hd, mul_one] at this
  have hdvd := Subgroup.card_dvd_of_le hle
  rw [card_conjugateBy, gs_card_M2', hC, hM3] at hdvd
  have hq4 : 2 ^ k = 4 := by
    have e1 : 2 * (2 ^ k - 1) ∣ 6 * (2 ^ k + 1) := by
      refine Nat.dvd_of_mul_dvd_mul_left (Nat.succ_pos (2 ^ k)) ?_
      calc (2 ^ k + 1) * (2 * (2 ^ k - 1)) ∣ 6 * (2 ^ k + 1) ^ 2 := hdvd
        _ = (2 ^ k + 1) * (6 * (2 ^ k + 1)) := by ring
    have e2 : 2 ^ k - 1 ∣ 3 * (2 ^ k + 1) := by
      refine Nat.dvd_of_mul_dvd_mul_left (Nat.succ_pos 1) ?_
      calc 2 * (2 ^ k - 1) ∣ 6 * (2 ^ k + 1) := e1
        _ = 2 * (3 * (2 ^ k + 1)) := by ring
    have hcop : Nat.Coprime (2 ^ k - 1) (2 ^ k + 1) :=
      (PSL2.Inter.coprime_add_one_sub_one (gs_two_pow_mod_two S) (by omega)).symm
    have e3 : 2 ^ k - 1 ∣ 3 := hcop.dvd_of_dvd_mul_right e2
    have := Nat.le_of_dvd (by norm_num) e3
    omega
  -- `q = 4`
  have hT3 : Nat.card (T3 S) = 25 := by
    have := card_T3 S; rw [hd, mul_one, hq4] at this; omega
  have hC5 : Nat.card S.M2C = 5 := by rw [hC, hq4]
  have hM3' : Nat.card S.M3 = 150 := by rw [hM3, hq4]; norm_num
  obtain ⟨π, -, hπk⟩ := T3_quot S
  -- `M2C ≤ T₃^g'`
  have hCT : S.M2C ≤ conjugateBy g' (T3 S) := by
    intro c hc
    have hc3 : g'⁻¹ * c * g' ∈ S.M3 := mem_conjugateBy.mp (hle (M2C_le_gsK S _ hc))
    have h1 : orderOf (π ⟨_, hc3⟩) ∣ 5 := by
      refine (orderOf_map_dvd _ _).trans ?_
      rw [Subgroup.orderOf_mk]
      have := orderOf_conj g'⁻¹ c
      rw [inv_inv] at this
      rw [this, ← hC5]; exact Subgroup.orderOf_dvd_natCard _ hc
    have h2 : orderOf (π ⟨_, hc3⟩) ∣ 6 := by
      have := orderOf_dvd_natCard (π ⟨_, hc3⟩)
      rwa [Nat.card_perm, Nat.card_eq_fintype_card, Fintype.card_fin] at this
    have h3 := gs_eq_one_of_coprime (by norm_num : Nat.Coprime 5 6) h1 h2
    have h4 : (⟨_, hc3⟩ : S.M3) ∈ π.ker := h3
    rw [hπk, Subgroup.mem_subgroupOf] at h4
    exact mem_conjugateBy.mpr h4
  have hsup : conjugateBy g' (T3 S) ⊔ gsDl S ≤ conjugateBy g' S.M3 :=
    sup_le (conjugateBy_mono (T3_le S)) ((gsDl_le_M2' S).trans hle)
  have hcard : Nat.card (conjugateBy g' S.M3) ≤ Nat.card ↥(conjugateBy g' (T3 S) ⊔ gsDl S) := by
    rw [card_conjugateBy, hM3']
    have d1 : 25 ∣ Nat.card ↥(conjugateBy g' (T3 S) ⊔ gsDl S) := by
      have := Subgroup.card_dvd_of_le (le_sup_left : conjugateBy g' (T3 S) ≤ _ ⊔ gsDl S)
      rwa [card_conjugateBy, hT3] at this
    have d2 : 6 ∣ Nat.card ↥(conjugateBy g' (T3 S) ⊔ gsDl S) := by
      have := Subgroup.card_dvd_of_le (le_sup_right : gsDl S ≤ conjugateBy g' (T3 S) ⊔ _)
      rwa [card_gsDl, hq4] at this
    have d3 : 150 ∣ Nat.card ↥(conjugateBy g' (T3 S) ⊔ gsDl S) :=
      Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num : Nat.Coprime 25 6) d1 d2
    exact Nat.le_of_dvd Nat.card_pos d3
  have heq := Subgroup.eq_of_le_of_card_ge hsup hcard
  have hcen : conjugateBy g' (T3 S) ⊔ gsDl S ≤ Subgroup.centralizer (S.M2C : Set G) := by
    refine sup_le ?_ ?_
    · intro a ha
      rw [Subgroup.mem_centralizer_iff]
      intro c hc
      have hc' := mem_conjugateBy.mp (hCT hc)
      have ha' := mem_conjugateBy.mp ha
      have := T3_comm S _ hc' _ ha'
      calc c * a = g' * ((g'⁻¹ * c * g') * (g'⁻¹ * a * g')) * g'⁻¹ := by group
        _ = g' * ((g'⁻¹ * a * g') * (g'⁻¹ * c * g')) * g'⁻¹ := by rw [this]
        _ = a * c := by group
    · intro a ha
      rw [Subgroup.mem_centralizer_iff]
      intro c hc
      exact S.M2C_comm c hc a (gsDl_le_M2L S ha)
  have hC1 : S.M2C ≠ ⊥ := by
    intro h; rw [h, Subgroup.card_bot] at hC5; omega
  rw [heq, centralizer_eq_M2 S le_rfl hC1] at hcen
  have h23 := u3_eq_of_coatom_le (isCoatom_conjugateBy_iff.mpr S.M3_coatom) hcen S.M2_coatom.1
  have hM2 := S.card_M2
  rw [h23, card_conjugateBy, hM3', hd, mul_one, hq4] at hM2
  omega

/-- Elements of `M2` of order prime to `|M2C|` lie in `M2L`. -/
lemma gs_mem_L_of_coprime {z : G} (hz : z ∈ S.M2) (hcop : Nat.Coprime (orderOf z) (Nat.card S.M2C)) :
    z ∈ S.M2L := by
  apply mem_M2L_of_m2C_eq_one S (x := ⟨_, hz⟩)
  have h1 : orderOf (m2C S ⟨_, hz⟩) ∣ orderOf z := by
    refine (orderOf_map_dvd _ _).trans ?_
    rw [Subgroup.orderOf_mk]
  exact gs_eq_one_of_coprime hcop h1 (orderOf_dvd_natCard _)

/-- **Sylow `3`** (`k` even): `3 ∤ |G : M2'| = q³(q³ + 1)/2`. -/
lemma gs_three_in_M2' (hk : Even k) {x : G} (h3 : orderOf x = 3) :
    ∃ h, x ∈ conjugateBy h (gsM2' S) := by
  have := std_finite S
  have hidx := (gsM2' S).card_mul_index
  have hG := S.card_G
  rw [u3_d_even hk, mul_one] at hG
  rw [gs_card_M2', gs_card_C_even S hk] at hidx
  have hq := std_four_le S
  set q := 2 ^ k with hqdef
  set i := (gsM2' S).index
  have e1 : (q + 1) * (q - 1) * (2 * i) = (q + 1) * (q - 1) * (q ^ 3 * (q ^ 3 + 1)) := by
    calc (q + 1) * (q - 1) * (2 * i) = (q + 1) * (2 * (q - 1)) * i := by ring
      _ = Nat.card G := hidx
      _ = q ^ 3 * (q ^ 2 - 1) * (q ^ 3 + 1) := hG
      _ = _ := by rw [sq_sub_one_eq]; ring
  have e2 : 2 * i = q ^ 3 * (q ^ 3 + 1) :=
    Nat.eq_of_mul_eq_mul_left (Nat.mul_pos (by omega) (by omega)) e1
  have hm := u3_pow_mod_three_even hk
  have hnd : ¬ 3 ∣ i := by
    intro h
    have : 3 ∣ q ^ 3 * (q ^ 3 + 1) := e2 ▸ h.mul_left 2
    have h' : q ^ 3 * (q ^ 3 + 1) % 3 = 2 := by
      rw [Nat.mul_mod, Nat.add_mod, Nat.pow_mod, hm]
    omega
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨h, hh⟩ := u3_exists_conj_of_not_dvd_index hnd
    (IsPGroup.zpowers_of_pow_eq_one x (by rw [← h3]; exact pow_orderOf_eq_one x))
  exact ⟨h, hh (Subgroup.mem_zpowers x)⟩

/-- `M2'^h ≤ N(⟨x⟩)` for `x ∈ M2'^h` of order `3` (`k` even). -/
lemma gs_M2'_le_nrm (hk : Even k) {h x : G} (hx : x ∈ conjugateBy h (gsM2' S)) (h3 : orderOf x = 3) :
    conjugateBy h (gsM2' S) ≤ Subgroup.normalizer (Subgroup.zpowers x : Set G) := by
  have := std_finite S
  intro z hz
  apply Subgroup.mem_normalizer_zpowers_of_conj_mem
  set x₀ := h⁻¹ * x * h with hx₀def
  have hx₀ : x₀ ∈ gsM2' S := mem_conjugateBy.mp hx
  have hz₀ : h⁻¹ * z * h ∈ gsM2' S := mem_conjugateBy.mp hz
  have ho : orderOf x₀ = 3 := by
    have := orderOf_conj h⁻¹ x; rw [inv_inv] at this; rw [this, h3]
  have hx₀L : x₀ ∈ S.M2L := by
    refine gs_mem_L_of_coprime S (gsK_le_M2 S _ hx₀) ?_
    rw [ho]
    exact (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr (gs_not_three_dvd_C S hk)
  have hx₀T : gsE S ⟨x₀, hx₀L⟩ ∈ splitTorus (GaloisField 2 k) := by
    have h1 : x₀ ∈ gsK S (conjugateBy 1 (monomial (GaloisField 2 k))) := by rw [conjugateBy_one]; exact hx₀
    have h2 := gs_mem_T_of_odd S h1 (by rw [ho]; decide)
    rw [conjugateBy_one] at h2
    obtain ⟨hM, hT⟩ := (mem_gsK S).mp h2
    rwa [gs_gsPL_of_L S hx₀L] at hT
  obtain ⟨c, hc, l, hl, hzcl, hlN⟩ := (mem_gsK_iff S).mp hz₀
  have key : l * x₀ * l⁻¹ = x₀ ∨ l * x₀ * l⁻¹ = x₀⁻¹ := by
    rcases gs_monomial_conj_torus (gs_F_four S) hlN hx₀T with e | e
    · left
      rw [← map_inv, ← map_mul, ← map_mul] at e
      exact congrArg Subtype.val ((gsE S).injective e)
    · right
      rw [← map_inv, ← map_mul, ← map_mul, ← map_inv] at e
      exact congrArg Subtype.val ((gsE S).injective e)
  have hmemL : l * x₀ * l⁻¹ ∈ S.M2L :=
    S.M2L.mul_mem (S.M2L.mul_mem hl hx₀L) (S.M2L.inv_mem hl)
  have hcomm : c * (l * x₀ * l⁻¹) = (l * x₀ * l⁻¹) * c := S.M2C_comm c hc _ hmemL
  have hzx : (h⁻¹ * z * h) * x₀ * (h⁻¹ * z * h)⁻¹ = l * x₀ * l⁻¹ := by
    rw [hzcl]
    calc c * l * x₀ * (c * l)⁻¹ = (c * (l * x₀ * l⁻¹)) * c⁻¹ := by group
      _ = l * x₀ * l⁻¹ := by rw [hcomm]; group
  have hzx' : z * x * z⁻¹ = h * (l * x₀ * l⁻¹) * h⁻¹ := by
    rw [← hzx, hx₀def]; group
  rcases key with e | e
  · rw [hzx', e, hx₀def]
    exact ⟨1, by simp [mul_assoc]⟩
  · rw [hzx', e, hx₀def]
    exact ⟨-1, by group⟩

end CDCompact.U3EvenRep
