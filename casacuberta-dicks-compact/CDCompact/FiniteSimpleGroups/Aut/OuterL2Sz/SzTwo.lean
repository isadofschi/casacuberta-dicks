/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.Commutator.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Generated

/-!
# `Aut(Sz(2))` is solvable

`outerSolvableL2Sz` allows `L ≅ Sz(2) = suzukiGroup 0` (the Frobenius group `C₅ ⋊ C₄`), which
Axiom's `suzukiGroup_outer_isCyclic_card_dvd` (`1 ≤ a`) does not cover. We show `Aut(L)` solvable
for any `L = ⟨x, y⟩` with `y x y⁻¹ = x³`, `y⁻¹ x y = x²`, `y⁴ = 1`, `x ≠ 1`
(`mulAut_isSolvable_of_gens`):
* `x⁵ = 1`; `P = ⟨x⟩` is normal with cyclic quotient `⟨ȳ⟩`, so `[L, L] ≤ P`; and
  `x = [y⁻¹, x]`, so every automorphism maps `x` into `P`, i.e. acts on `P` by a power map;
* hence `[Aut L, Aut L] ≤ K = Stab(x)`;
* `C_L(x) = P` (`y^k`, `k = 1, 2, 3`, conjugates `x` to `x³, x⁴, x²`), so `φ ∈ K` sends
  `y ↦ y · a_φ` with `a_φ ∈ P`, and `K` is abelian.

`Sz(2) = ⟨t, u⟩` with `t = u(0,1) w`, `u = u(1,0)` (the two matrix
identities are repeated here since `FiniteSimpleGroups/` does not import the [OS02] files).
-/

namespace CDCompact.OuterL2Sz

open scoped commutatorElement

section Abstract

variable {L : Type*} [Group L] {x y : L}

lemma pow_five_of_gens (h3 : y * x * y⁻¹ = x ^ 3) (h2 : y⁻¹ * x * y = x ^ 2) : x ^ 5 = 1 := by
  have h6 : x = x ^ 6 :=
    calc x = y * (y⁻¹ * x * y) * y⁻¹ := by group
      _ = y * x ^ 2 * y⁻¹ := by rw [h2]
      _ = (y * x * y⁻¹) ^ 2 := by rw [conj_pow]
      _ = x ^ 6 := by rw [h3, ← pow_mul]
  calc x ^ 5 = x ^ 6 * x⁻¹ := by group
    _ = 1 := by rw [← h6, mul_inv_cancel]

lemma conj_pow_gen (h3 : y * x * y⁻¹ = x ^ 3) (n : ℕ) : y ^ n * x * (y ^ n)⁻¹ = x ^ (3 ^ n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc y ^ (n + 1) * x * (y ^ (n + 1))⁻¹ = y ^ n * (y * x * y⁻¹) * (y ^ n)⁻¹ := by
          rw [pow_succ]; group
      _ = (y ^ n * x * (y ^ n)⁻¹) ^ 3 := by rw [h3, conj_pow]
      _ = x ^ (3 ^ (n + 1)) := by rw [ih, ← pow_mul, pow_succ]

lemma conj_zpow_gen (h3 : y * x * y⁻¹ = x ^ 3) (k : ℤ) : y * x ^ k * y⁻¹ = x ^ (3 * k) := by
  rw [← conj_zpow, h3, ← zpow_natCast, ← zpow_mul]; norm_num

lemma conj_zpow_gen' (h2 : y⁻¹ * x * y = x ^ 2) (k : ℤ) : y⁻¹ * x ^ k * y = x ^ (2 * k) := by
  have : y⁻¹ * x * y⁻¹⁻¹ = x ^ 2 := by rw [inv_inv]; exact h2
  rw [← inv_inv y, inv_inv y⁻¹, ← conj_zpow, this, ← zpow_natCast, ← zpow_mul]
  · norm_num

lemma zpowers_normal_of_gens (hcl : Subgroup.closure {x, y} = ⊤) (h3 : y * x * y⁻¹ = x ^ 3)
    (h2 : y⁻¹ * x * y = x ^ 2) : (Subgroup.zpowers x).Normal := by
  have hyN : y ∈ Subgroup.normalizer (Subgroup.zpowers x : Set L) := by
    refine Subgroup.mem_normalizer_iff.mpr fun h => ⟨?_, ?_⟩
    · rintro ⟨k, rfl⟩
      exact ⟨3 * k, (conj_zpow_gen h3 k).symm⟩
    · intro hh
      obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp hh
      refine Subgroup.mem_zpowers_iff.mpr ⟨2 * k, ?_⟩
      rw [← conj_zpow_gen' h2, hk]; group
  have hxN : x ∈ Subgroup.normalizer (Subgroup.zpowers x : Set L) :=
    Subgroup.le_normalizer (Subgroup.mem_zpowers x)
  refine Subgroup.normalizer_eq_top_iff.mp (top_unique ?_)
  rw [← hcl, Subgroup.closure_le]
  rintro _ (rfl | rfl)
  exacts [hxN, hyN]

/-- Every element of `L` lies in `⟨x⟩ y^k`. -/
lemma exists_zpow_of_gens (hcl : Subgroup.closure {x, y} = ⊤) (h3 : y * x * y⁻¹ = x ^ 3)
    (h2 : y⁻¹ * x * y = x ^ 2) (z : L) :
    ∃ k : ℤ, (y ^ k)⁻¹ * z ∈ Subgroup.zpowers x := by
  have := zpowers_normal_of_gens hcl h3 h2
  have hz : z ∈ Subgroup.closure {x, y} := hcl ▸ Subgroup.mem_top z
  have hq : (z : L ⧸ Subgroup.zpowers x) ∈ Subgroup.zpowers (y : L ⧸ Subgroup.zpowers x) := by
    induction hz using Subgroup.closure_induction with
    | mem z hz =>
      rcases hz with rfl | rfl
      · rw [(QuotientGroup.eq_one_iff z).mpr (Subgroup.mem_zpowers z)]; exact one_mem _
      · exact Subgroup.mem_zpowers _
    | one => exact one_mem _
    | mul a b _ _ ha hb => rw [QuotientGroup.mk_mul]; exact mul_mem ha hb
    | inv a _ ha => rw [QuotientGroup.mk_inv]; exact inv_mem ha
  obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp hq
  exact ⟨k, QuotientGroup.eq.mp (by rw [QuotientGroup.mk_zpow, hk])⟩

lemma commutator_mem_of_gens (hcl : Subgroup.closure {x, y} = ⊤) (h3 : y * x * y⁻¹ = x ^ 3)
    (h2 : y⁻¹ * x * y = x ^ 2) (a b : L) : ⁅a, b⁆ ∈ Subgroup.zpowers x := by
  have := zpowers_normal_of_gens hcl h3 h2
  obtain ⟨i, hi⟩ := exists_zpow_of_gens hcl h3 h2 a
  obtain ⟨j, hj⟩ := exists_zpow_of_gens hcl h3 h2 b
  have ha : (a : L ⧸ Subgroup.zpowers x) = (y : L ⧸ Subgroup.zpowers x) ^ i := by
    rw [← QuotientGroup.mk_zpow]; exact (QuotientGroup.eq.mpr hi).symm
  have hb : (b : L ⧸ Subgroup.zpowers x) = (y : L ⧸ Subgroup.zpowers x) ^ j := by
    rw [← QuotientGroup.mk_zpow]; exact (QuotientGroup.eq.mpr hj).symm
  rw [← QuotientGroup.eq_one_iff, commutatorElement_def, QuotientGroup.mk_mul,
    QuotientGroup.mk_mul, QuotientGroup.mk_mul, QuotientGroup.mk_inv, QuotientGroup.mk_inv, ha, hb,
    zpow_mul_comm]
  group

lemma centralizer_le_of_gens (hcl : Subgroup.closure {x, y} = ⊤) (h3 : y * x * y⁻¹ = x ^ 3)
    (h2 : y⁻¹ * x * y = x ^ 2) (h4 : y ^ 4 = 1) (hx : x ≠ 1) (w : L) (hw : w * x = x * w) :
    w ∈ Subgroup.zpowers x := by
  have hord : orderOf x = 5 := by
    have : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩
    exact orderOf_eq_prime (pow_five_of_gens h3 h2) hx
  obtain ⟨k, hk⟩ := exists_zpow_of_gens hcl h3 h2 w
  obtain ⟨j, hj⟩ := Subgroup.mem_zpowers_iff.mp hk
  have hw' : w = y ^ k * x ^ j := by rw [hj]; group
  -- `y^k` commutes with `x`
  have hyk : y ^ k * x = x * y ^ k := by
    have hc : x ^ j * x = x * x ^ j := (Commute.zpow_left (Commute.refl x) j).eq
    rw [hw'] at hw
    have : y ^ k * x * x ^ j = x * y ^ k * x ^ j := by
      calc y ^ k * x * x ^ j = y ^ k * (x ^ j * x) := by rw [hc]; group
        _ = y ^ k * x ^ j * x := by group
        _ = x * (y ^ k * x ^ j) := hw
        _ = x * y ^ k * x ^ j := by group
    exact mul_right_cancel this
  set n := (k % 4).toNat with hn
  have hn4 : n < 4 := by omega
  have hyn : y ^ k = y ^ n := by
    rw [zpow_eq_zpow_emod' k h4, ← zpow_natCast, hn, Int.toNat_of_nonneg (by omega)]
    norm_num
  rw [hyn] at hyk
  have hfix : x ^ (3 ^ n) = x := by
    rw [← conj_pow_gen h3 n, hyk, mul_inv_cancel_right]
  have hbad : ∀ m : ℕ, x ^ (m + 1) = x → 5 ∣ m := fun m hm => by
    rw [← hord]
    apply orderOf_dvd_of_pow_eq_one
    calc x ^ m = x ^ (m + 1) * x⁻¹ := by rw [pow_succ, mul_inv_cancel_right]
      _ = 1 := by rw [hm, mul_inv_cancel]
  interval_cases n
  · rw [hw', hyn, pow_zero, one_mul]; exact Subgroup.zpow_mem_zpowers x j
  · exact absurd (hbad 2 (by simpa using hfix)) (by norm_num)
  · exact absurd (hbad 8 (by simpa using hfix)) (by norm_num)
  · exact absurd (hbad 26 (by simpa using hfix)) (by norm_num)

/-- **`Aut(⟨x, y⟩)` is solvable** for `y x y⁻¹ = x³`, `y⁻¹ x y = x²`, `y⁴ = 1`, `x ≠ 1`
(the presentation of the Frobenius group `C₅ ⋊ C₄ = Sz(2)`). -/
theorem mulAut_isSolvable_of_gens (hcl : Subgroup.closure {x, y} = ⊤)
    (h3 : y * x * y⁻¹ = x ^ 3) (h2 : y⁻¹ * x * y = x ^ 2) (h4 : y ^ 4 = 1) (hx : x ≠ 1) :
    Group.IsSolvable (MulAut L) := by
  set P := Subgroup.zpowers x
  -- every automorphism maps `x` into `P`
  have hφx : ∀ φ : MulAut L, φ x ∈ P := fun φ => by
    have hx' : x = ⁅y⁻¹, x⁆ := by rw [commutatorElement_def, inv_inv, h2]; group
    have : φ x = ⁅φ y⁻¹, φ x⁆ :=
      (congrArg φ hx').trans (map_commutatorElement φ y⁻¹ x)
    rw [this]
    exact commutator_mem_of_gens hcl h3 h2 _ _
  have hφP : ∀ φ : MulAut L, ∀ p ∈ P, φ p ∈ P := fun φ p hp => by
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hp
    rw [map_zpow]; exact zpow_mem (hφx φ) k
  have hcommP : ∀ φ ψ : MulAut L, ∀ p ∈ P, φ (ψ p) = ψ (φ p) := fun φ ψ p hp => by
    obtain ⟨a, ha⟩ := Subgroup.mem_zpowers_iff.mp (hφx φ)
    obtain ⟨b, hb⟩ := Subgroup.mem_zpowers_iff.mp (hφx ψ)
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hp
    have hpw : ∀ (χ : MulAut L) (c : ℤ), x ^ c = χ x → ∀ m : ℤ, χ (x ^ m) = x ^ (c * m) :=
      fun χ c hc m => by rw [map_zpow, ← hc, ← zpow_mul]
    rw [hpw ψ b hb k, hpw φ a ha (b * k), hpw φ a ha k, hpw ψ b hb (a * k)]
    congr 1; ring
  -- the stabilizer of `x`
  let K : Subgroup (MulAut L) :=
    { carrier := {φ | φ x = x}
      mul_mem' := fun {φ ψ} hφ hψ => by
        show φ (ψ x) = x
        rw [show ψ x = x from hψ, show φ x = x from hφ]
      one_mem' := rfl
      inv_mem' := fun {φ} hφ => by
        show φ⁻¹ x = x
        conv_lhs => rw [← show φ x = x from hφ]
        exact MulAut.inv_apply_self L φ x }
  have hfixP : ∀ φ ∈ K, ∀ p ∈ P, φ p = p := fun φ hφ p hp => by
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hp
    rw [map_zpow, show φ x = x from hφ]
  have hD : ∀ φ ψ : MulAut L, ⁅φ, ψ⁆ ∈ K := fun φ ψ => by
    show ⁅φ, ψ⁆ x = x
    rw [commutatorElement_def, MulAut.mul_apply, MulAut.mul_apply, MulAut.mul_apply,
      hcommP φ ψ _ (hφP _ _ (hφP _ _ (Subgroup.mem_zpowers x))), MulAut.apply_inv_self,
      MulAut.apply_inv_self]
  have hKy : ∀ φ ∈ K, y⁻¹ * φ y ∈ P := fun φ hφ => by
    have e1 : φ y * x * (φ y)⁻¹ = x ^ 3 := by
      calc φ y * x * (φ y)⁻¹ = φ (y * x * y⁻¹) := by
            rw [map_mul, map_mul, map_inv, show φ x = x from hφ]
        _ = x ^ 3 := by rw [h3, map_pow, show φ x = x from hφ]
    refine centralizer_le_of_gens hcl h3 h2 h4 hx _ ?_
    calc y⁻¹ * φ y * x = y⁻¹ * (φ y * x * (φ y)⁻¹) * φ y := by group
      _ = y⁻¹ * (y * x * y⁻¹) * φ y := by rw [e1, h3]
      _ = x * (y⁻¹ * φ y) := by group
  have hKcomm : ∀ φ ∈ K, ∀ ψ ∈ K, φ * ψ = ψ * φ := fun φ hφ ψ hψ => by
    apply MulEquiv.toMonoidHom_injective
    refine MonoidHom.eq_of_eqOn_dense hcl ?_
    intro a ha
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ha
    rcases ha with ha | ha <;> rw [ha]
    · show φ (ψ x) = ψ (φ x)
      rw [show ψ x = x from hψ, show φ x = x from hφ, show ψ x = x from hψ]
    · show φ (ψ y) = ψ (φ y)
      have ha := hKy φ hφ
      have hb := hKy ψ hψ
      have hab : (y⁻¹ * φ y) * (y⁻¹ * ψ y) = (y⁻¹ * ψ y) * (y⁻¹ * φ y) := by
        obtain ⟨i, hi⟩ := Subgroup.mem_zpowers_iff.mp ha
        obtain ⟨j, hj⟩ := Subgroup.mem_zpowers_iff.mp hb
        rw [← hi, ← hj, zpow_mul_comm]
      calc φ (ψ y) = φ (y * (y⁻¹ * ψ y)) := by rw [mul_inv_cancel_left]
        _ = φ y * (y⁻¹ * ψ y) := by rw [map_mul, hfixP φ hφ _ hb]
        _ = y * ((y⁻¹ * φ y) * (y⁻¹ * ψ y)) := by group
        _ = y * ((y⁻¹ * ψ y) * (y⁻¹ * φ y)) := by rw [hab]
        _ = ψ y * (y⁻¹ * φ y) := by group
        _ = ψ (y * (y⁻¹ * φ y)) := by rw [map_mul, hfixP ψ hψ _ ha]
        _ = ψ (φ y) := by rw [mul_inv_cancel_left]
  have hD1 : Subgroup.derivedSeries (MulAut L) 1 ≤ K := by
    rw [Subgroup.derivedSeries_one, commutator_def, Subgroup.commutator_le]
    exact fun a _ b _ => hD a b
  refine ⟨⟨2, ?_⟩⟩
  rw [Subgroup.derivedSeries_succ, eq_bot_iff]
  refine (Subgroup.commutator_mono hD1 hD1).trans
    (Subgroup.commutator_eq_bot_iff_le_centralizer.mpr fun a ha => ?_).le
  exact Subgroup.mem_centralizer_iff.mpr fun b hb => hKcomm b hb a ha

end Abstract

section Sz2

open TauCeti TauCeti.Suzuki

/-- The field `𝔽₂` of `Sz(2)`. -/
abbrev F₂ := GaloisField 2 (2 * 0 + 1)

/-- `u = u(1, 0)`. -/
noncomputable abbrev szU : GL (Fin 4) F₂ := unipotent 0 1 0
/-- `t = u(0, 1) · w`, of order `5`. -/
noncomputable abbrev szT : GL (Fin 4) F₂ := unipotent 0 0 1 * weyl 0

lemma F₂_cases (x : F₂) : x = 0 ∨ x = 1 := by
  let _ : Fintype F₂ := Fintype.ofFinite F₂
  have hc : Fintype.card F₂ = 2 := by
    rw [← Nat.card_eq_fintype_card, GaloisField.card 2 _ (by omega)]; norm_num
  have h := FiniteField.pow_card x
  rw [hc, sq] at h
  have : x * (x - 1) = 0 := by rw [mul_sub, h, mul_one, sub_self]
  rcases mul_eq_zero.mp this with h0 | h1
  · exact Or.inl h0
  · exact Or.inr (sub_eq_zero.mp h1)

set_option maxHeartbeats 400000 in
lemma szU_mul_szT : szU * szT = szT ^ 3 * szU := by
  ext i j
  simp only [pow_succ, pow_zero, one_mul, Units.val_mul, coe_unipotent, coe_weyl]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_four] <;> grind

set_option maxHeartbeats 400000 in
lemma szT_mul_szU : szT * szU = szU * szT ^ 2 := by
  ext i j
  simp only [pow_succ, pow_zero, one_mul, Units.val_mul, coe_unipotent, coe_weyl]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_four] <;> grind

lemma szU_sq : szU ^ 2 = unipotent 0 0 1 := by
  rw [sq, unipotent_mul_unipotent, CharTwo.add_self_eq_zero]; simp

lemma szU_cube : szU ^ 3 = unipotent 0 1 1 := by
  rw [pow_succ, szU_sq, unipotent_mul_unipotent]; simp

lemma szU_four : szU ^ 4 = 1 := by
  rw [show szU ^ 4 = szU ^ 2 * szU ^ 2 by rw [← pow_add], szU_sq, unipotent_mul_unipotent]
  simp [CharTwo.add_self_eq_zero]

lemma szT_ne_one : szT ≠ 1 := by
  intro h
  have e := congrArg (fun g : GL (Fin 4) F₂ => (g : Matrix (Fin 4) (Fin 4) F₂) 0 3) h
  simp [Units.val_mul, coe_unipotent, coe_weyl, Matrix.mul_apply, Fin.sum_univ_four] at e

lemma unipotent_mem_zpowers_szU (a b : F₂) : unipotent 0 a b ∈ Subgroup.zpowers szU := by
  rcases F₂_cases a with rfl | rfl <;> rcases F₂_cases b with rfl | rfl
  · rw [unipotent_zero_zero]; exact one_mem _
  · rw [← szU_sq]; exact Subgroup.npow_mem_zpowers _ _
  · exact Subgroup.mem_zpowers _
  · rw [← szU_cube]; exact Subgroup.npow_mem_zpowers _ _

lemma weyl_eq_szT : weyl 0 = unipotent 0 0 1 * szT := by
  rw [szT, ← mul_assoc, unipotent_mul_unipotent, CharTwo.add_self_eq_zero]
  simp [one_add_one_eq_two, CharTwo.two_eq_zero]

lemma closure_szT_szU : Subgroup.closure {szT, szU} = suzukiGroup 0 := by
  refine le_antisymm ?_ ?_
  · rw [Subgroup.closure_le]
    rintro _ (rfl | rfl)
    · exact mul_mem (unipotent_mem_suzukiGroup _ _) weyl_mem_suzukiGroup
    · exact unipotent_mem_suzukiGroup _ _
  · have hU : Subgroup.zpowers szU ≤ Subgroup.closure {szT, szU} :=
      Subgroup.zpowers_le.mpr (Subgroup.subset_closure (by simp))
    refine suzukiGroup_le_iff.mpr ⟨fun a b => hU (unipotent_mem_zpowers_szU a b), ?_⟩
    rw [weyl_eq_szT]
    exact mul_mem (hU (unipotent_mem_zpowers_szU 0 1)) (Subgroup.subset_closure (by simp))

/-- **`Aut(Sz(2))` is solvable** (`Sz(2) = suzukiGroup 0 ≅ C₅ ⋊ C₄`). -/
theorem mulAut_suzukiGroup_zero_isSolvable : Group.IsSolvable (MulAut (suzukiGroup 0)) := by
  let T : suzukiGroup 0 := ⟨szT, mul_mem (unipotent_mem_suzukiGroup _ _) weyl_mem_suzukiGroup⟩
  let U : suzukiGroup 0 := ⟨szU, unipotent_mem_suzukiGroup _ _⟩
  have hcl : Subgroup.closure {T, U} = ⊤ := by
    apply Subgroup.map_injective (f := (suzukiGroup 0).subtype) Subtype.val_injective
    rw [MonoidHom.map_closure, Set.image_pair, ← MonoidHom.range_eq_map, Subgroup.range_subtype]
    exact closure_szT_szU
  refine mulAut_isSolvable_of_gens (x := T) (y := U) hcl ?_ ?_ ?_ ?_
  · apply Subtype.ext
    simp only [Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_pow, T, U]
    rw [szU_mul_szT, mul_inv_cancel_right]
  · apply Subtype.ext
    simp only [Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_pow, T, U]
    rw [mul_assoc, szT_mul_szU, inv_mul_cancel_left]
  · apply Subtype.ext
    simp only [Subgroup.coe_pow, Subgroup.coe_one, U]
    exact szU_four
  · intro h
    exact szT_ne_one (congrArg Subtype.val h)

end Sz2

end CDCompact.OuterL2Sz
