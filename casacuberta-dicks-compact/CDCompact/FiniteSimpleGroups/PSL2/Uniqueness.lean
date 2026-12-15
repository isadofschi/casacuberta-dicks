/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Involutions
import CDCompact.Shared.GroupTheory.SubgroupConj

/-!
# `PSL₂(q)`: uniqueness of Borel subgroups, tori and their normalizers

Conjugation is `H ↦ H.map (MulAut.conj g).toMonoidHom` (`= g H g⁻¹`, the `conjugateBy`/`conjugateBy` of the
data structures). `p = ringChar F`. Main results ([OS02, proof of Lemma 6.1]):

* `PSL2.conj_borel`, `PSL2.conj_splitTorus`: `g B g⁻¹ = G_{g∞}`, `g T g⁻¹ = G_{g∞} ⊓ G_{g0}`;
* `PSL2.not_fix_two_of_dvd_orderOf`: an element of order divisible by `p` fixes at most one point;
* `PSL2.borel_unique`: a subgroup of order divisible by `p` lies in at most one Borel subgroup;
* `PSL2.commutator_mem_unipotent`, `PSL2.mem_unipotent_or_exists_fixed`: `[B, B] ≤ S`, and an
  element of `B ∖ S` fixes an affine point;
* `PSL2.torus_unique`: a nontrivial `p′`-subgroup of `B` lies in a unique conjugate of `T`;
* `PSL2.exists_mem_borel_conj_eq` (`hallT`): a conjugate of `T` inside `B` is `B`-conjugate to `T`;
* `PSL2.unipotent_le_conj_borel` (`B_c`): a nontrivial translation lies in a unique Borel;
* `PSL2.mem_normalizer_of_cyclic_le_conj` (generic) and `PSL2.monomial_unique`
  (`Dm_unique`): `T ≤ g N g⁻¹ → g N g⁻¹ = N` when `|T| ≥ 3`.
-/

open Subgroup (conjugateBy conjugateBy_eq_of_mem mem_conjugateBy)
open Matrix MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PSL2

section Generic

variable {G : Type*} [Group G]
/-- If `A` is cyclic of order `≥ 3`, every element of `D ∖ A` squares to `1`, and
`A ≤ g D g⁻¹`, then `g` normalizes `A`. -/
theorem mem_normalizer_of_cyclic_le_conj [Finite G] {A D : Subgroup G} [IsCyclic A]
    (hA : 3 ≤ Nat.card A) (hD : ∀ x ∈ D, x ∉ A → x * x = 1) {g : G}
    (h : A ≤ D.map (MulAut.conj g).toMonoidHom) : g ∈ Subgroup.normalizer (A : Set G) := by
  obtain ⟨a, ha⟩ := IsCyclic.exists_generator (α := A)
  have hord : orderOf (a : G) = Nat.card A := by
    rw [Subgroup.orderOf_coe]
    exact orderOf_eq_card_of_forall_mem_zpowers ha
  have h1 : g⁻¹ * a * g ∈ D := mem_conjugateBy.mp (h a.2)
  have hoconj : orderOf (g⁻¹ * a * g) = orderOf (a : G) := by
    have := MulEquiv.orderOf_eq (MulAut.conj g⁻¹) (a : G)
    rwa [MulAut.conj_apply, inv_inv] at this
  have h2 : g⁻¹ * a * g ∈ A := by
    by_contra hn
    have hsq := hD _ h1 hn
    have hdvd : orderOf (g⁻¹ * a * g) ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [sq]; exact hsq)
    rw [hoconj, hord] at hdvd
    have := Nat.le_of_dvd two_pos hdvd
    omega
  have h3 : ∀ x ∈ A, g⁻¹ * x * g ∈ A := by
    intro x hx
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp (ha ⟨x, hx⟩)
    have hxk : x = (a : G) ^ k := by
      rw [← Subgroup.coe_zpow, hk]
    have : g⁻¹ * (a : G) ^ k * g = (g⁻¹ * a * g⁻¹⁻¹) ^ k := by rw [conj_zpow, inv_inv]
    rw [hxk, this, inv_inv]
    exact A.zpow_mem h2 k
  have hmap : A.map (MulAut.conj g⁻¹).toMonoidHom = A := by
    apply Subgroup.eq_of_le_of_card_ge
    · rintro _ ⟨x, hx, rfl⟩
      have := h3 x hx
      simpa [MulAut.conj_apply] using this
    · exact le_of_eq (Subgroup.card_map_of_injective (MulEquiv.injective _)).symm
  rw [Subgroup.mem_normalizer_iff]
  intro y
  constructor
  · intro hy
    rw [← hmap] at hy
    obtain ⟨x, hx, rfl⟩ := hy
    simpa [MulAut.conj_apply, mul_assoc] using hx
  · intro hy
    have := h3 _ hy
    simpa [mul_assoc] using this

end Generic

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-! ### Conjugates of `B` and `T` -/

theorem conj_borel (g : PSL(2, F)) :
    (borel F).map (MulAut.conj g).toMonoidHom =
      MulAction.stabilizer PSL(2, F) (g • (∞ : OnePoint F)) :=
  stabilizer_smul g ∞

theorem conj_splitTorus (g : PSL(2, F)) :
    (splitTorus F).map (MulAut.conj g).toMonoidHom =
      MulAction.stabilizer PSL(2, F) (g • (∞ : OnePoint F)) ⊓
        MulAction.stabilizer PSL(2, F) (g • ((0 : F) : OnePoint F)) := by
  rw [splitTorus, Subgroup.map_inf_eq _ _ _ (MulEquiv.injective _), borel, stabilizer_smul,
    stabilizer_smul]

theorem smul_zero_ne_smul_infty (g : PSL(2, F)) :
    g • ((0 : F) : OnePoint F) ≠ g • (∞ : OnePoint F) := by
  rw [Ne, smul_left_cancel_iff]
  exact coe_ne_infty 0

/-- A nontrivial element fixing `x ≠ y` and `a ≠ b` has `{a, b} = {x, y}`. -/
theorem pair_of_fix {h : PSL(2, F)} (h1 : h ≠ 1) {x y a b : OnePoint F} (hxy : x ≠ y)
    (hab : a ≠ b) (hx : h • x = x) (hy : h • y = y) (ha : h • a = a) (hb : h • b = b) :
    (a = x ∧ b = y) ∨ (a = y ∧ b = x) := by
  have key : ∀ c, h • c = c → c = x ∨ c = y := by
    intro c hc
    by_contra hn
    push_neg at hn
    exact h1 (eq_one_of_fix_three hxy (Ne.symm hn.1) (Ne.symm hn.2) hx hy hc)
  rcases key a ha with rfl | rfl <;> rcases key b hb with rfl | rfl
  · exact absurd rfl hab
  · exact Or.inl ⟨rfl, rfl⟩
  · exact Or.inr ⟨rfl, rfl⟩
  · exact absurd rfl hab

/-- A nontrivial element lies in at most one conjugate of `T`. -/
theorem conj_splitTorus_eq_of_mem {h g g' : PSL(2, F)} (h1 : h ≠ 1)
    (hg : h ∈ (splitTorus F).map (MulAut.conj g).toMonoidHom)
    (hg' : h ∈ (splitTorus F).map (MulAut.conj g').toMonoidHom) :
    (splitTorus F).map (MulAut.conj g').toMonoidHom =
      (splitTorus F).map (MulAut.conj g).toMonoidHom := by
  rw [conj_splitTorus] at hg hg' ⊢
  rw [conj_splitTorus]
  rcases pair_of_fix h1 (smul_zero_ne_smul_infty g).symm (smul_zero_ne_smul_infty g').symm hg.1
      hg.2 hg'.1 hg'.2 with ⟨e1, e2⟩ | ⟨e1, e2⟩
  · rw [e1, e2]
  · rw [e1, e2, inf_comm]

/-! ### Elements of order divisible by `p` -/

theorem ringChar_dvd_card : ringChar F ∣ Fintype.card F := by
  obtain ⟨n, hp, hn⟩ := FiniteField.card F (ringChar F)
  rw [hn]
  exact dvd_pow_self _ n.ne_zero

/-- An element of order divisible by `p` does not fix two distinct points. -/
theorem not_fix_two_of_dvd_orderOf {h : PSL(2, F)} (hp : ringChar F ∣ orderOf h)
    {x y : OnePoint F} (hxy : x ≠ y) (hx : h • x = x) (hy : h • y = y) : False := by
  obtain ⟨k, hk0, hki⟩ := exists_smul_smul (F := F) (a := ((0 : F) : OnePoint F)) (b := ∞)
    (coe_ne_infty 0) hxy
  have hT : k⁻¹ * h * k ∈ splitTorus F := by
    refine ⟨?_, ?_⟩
    · show (k⁻¹ * h * k) • (∞ : OnePoint F) = ∞
      rw [mul_smul, mul_smul, hki, hy, inv_smul_eq_iff, hki]
    · show (k⁻¹ * h * k) • ((0 : F) : OnePoint F) = (0 : F)
      rw [mul_smul, mul_smul, hk0, hx, inv_smul_eq_iff, hk0]
  have hord : orderOf (k⁻¹ * h * k) = orderOf h := by
    have := MulEquiv.orderOf_eq (MulAut.conj k⁻¹) h
    rwa [MulAut.conj_apply, inv_inv] at this
  have hdvd : orderOf (k⁻¹ * h * k) ∣ Nat.card (splitTorus F) := by
    rw [← Subgroup.orderOf_mk _ hT]
    exact orderOf_dvd_natCard _
  rw [hord] at hdvd
  have h1 : ringChar F ∣ Fintype.card F - 1 := by
    rw [← card_splitTorus]
    exact (hp.trans hdvd).mul_right _
  have h2 := ringChar_dvd_card (F := F)
  have hq := Fintype.one_lt_card (α := F)
  have : ringChar F ∣ 1 := by
    have := Nat.dvd_sub h2 h1
    rwa [Nat.sub_sub_self hq.le] at this
  exact (CharP.char_is_prime F (ringChar F)).one_lt.ne' (Nat.dvd_one.mp this)

/-- A subgroup of order divisible by `p` fixes at most one point. -/
theorem eq_of_fix_of_dvd_card {H : Subgroup PSL(2, F)} (hp : ringChar F ∣ Nat.card H)
    {x y : OnePoint F} (hx : H ≤ MulAction.stabilizer PSL(2, F) x)
    (hy : H ≤ MulAction.stabilizer PSL(2, F) y) : x = y := by
  by_contra hxy
  have : Fact (ringChar F).Prime := ⟨CharP.char_is_prime F (ringChar F)⟩
  obtain ⟨h, hh⟩ := exists_prime_orderOf_dvd_card' (G := H) (ringChar F) hp
  exact not_fix_two_of_dvd_orderOf (h := (h : PSL(2, F)))
    (by rw [Subgroup.orderOf_coe, hh]) hxy (hx h.2) (hy h.2)

/-- **`borel_unique`**: a subgroup of order divisible by `p` lies in at most one Borel. -/
theorem borel_unique {H : Subgroup PSL(2, F)} (hp : ringChar F ∣ Nat.card H) {g g' : PSL(2, F)}
    (hg : H ≤ (borel F).map (MulAut.conj g).toMonoidHom)
    (hg' : H ≤ (borel F).map (MulAut.conj g').toMonoidHom) :
    (borel F).map (MulAut.conj g).toMonoidHom = (borel F).map (MulAut.conj g').toMonoidHom := by
  rw [conj_borel] at hg hg' ⊢
  rw [conj_borel, eq_of_fix_of_dvd_card hp hg hg']

/-! ### `p′`-subgroups of `B` -/

/-- `[B, B] ≤ S`. -/
theorem commutator_mem_unipotent {b b' : PSL(2, F)} (hb : b ∈ borel F) (hb' : b' ∈ borel F) :
    b * b' * b⁻¹ * b'⁻¹ ∈ unipotent F := by
  obtain ⟨A, rfl⟩ := QuotientGroup.mk_surjective b
  obtain ⟨A', rfl⟩ := QuotientGroup.mk_surjective b'
  have h1 := (mk_mem_borel_iff A).mp hb
  have h2 := (mk_mem_borel_iff A').mp hb'
  have hM : (QuotientGroup.mk A * QuotientGroup.mk A' * (QuotientGroup.mk A)⁻¹ *
      (QuotientGroup.mk A')⁻¹ : PSL(2, F)) = ((A * A' * A⁻¹ * A'⁻¹ : SL(2, F)) : PSL(2, F)) := by
    simp only [QuotientGroup.mk_mul, QuotientGroup.mk_inv]
  rw [hM, mk_eq_upperRightHom]
  · exact upperRightHom_mem_unipotent _
  · simp only [SL_mul_apply, SL_inv_apply]
    simp [h1, h2]
  · simp only [SL_mul_apply, SL_inv_apply]
    simp [h1, h2]
    try ring1

/-- An element of `B` is a translation or fixes an affine point. -/
theorem mem_unipotent_or_exists_fixed {b : PSL(2, F)} (hb : b ∈ borel F) :
    b ∈ unipotent F ∨ ∃ x : F, b • (x : OnePoint F) = x := by
  obtain ⟨A, rfl⟩ := QuotientGroup.mk_surjective b
  have h10 := (mk_mem_borel_iff A).mp hb
  by_cases hd : A 0 0 = A 1 1
  · left
    rw [show (QuotientGroup.mk A : PSL(2, F)) = (A : PSL(2, F)) from rfl,
      mk_eq_upperRightHom A h10 hd]
    exact upperRightHom_mem_unipotent _
  · right
    have hdet : A 0 0 * A 1 1 = 1 := by simpa [h10] using A.fin_two_mul_sub_mul_eq_one
    have h11 : A 1 1 ≠ 0 := right_ne_zero_of_mul_eq_one hdet
    have hs : A 1 1 - A 0 0 ≠ 0 := sub_ne_zero.mpr (Ne.symm hd)
    refine ⟨A 0 1 / (A 1 1 - A 0 0), ?_⟩
    rw [show (QuotientGroup.mk A : PSL(2, F)) = (A : PSL(2, F)) from rfl, smul_def',
      OnePoint.smul_some_eq_ite]
    simp only [Matrix.SpecialLinearGroup.coe_GL_coe_matrix, h10, zero_mul, zero_add, h11,
      if_false]
    rw [coe_eq_coe]
    field_simp
    ring

theorem eq_one_of_mem_unipotent_of_coprime {H : Subgroup PSL(2, F)}
    (hcop : Nat.Coprime (Nat.card H) (ringChar F)) {h : PSL(2, F)} (hH : h ∈ H)
    (hS : h ∈ unipotent F) : h = 1 := by
  have d1 : orderOf h ∣ Nat.card H := by
    rw [← Subgroup.orderOf_mk h hH]; exact orderOf_dvd_natCard _
  have d2 : orderOf h ∣ Fintype.card F := by
    rw [← card_unipotent, ← Subgroup.orderOf_mk h hS]; exact orderOf_dvd_natCard _
  obtain ⟨n, hp, hn⟩ := FiniteField.card F (ringChar F)
  rw [hn] at d2
  have hc : Nat.Coprime (orderOf h) (ringChar F ^ (n : ℕ)) :=
    Nat.Coprime.pow_right _ (Nat.Coprime.coprime_dvd_left d1 hcop)
  exact orderOf_eq_one_iff.mp (Nat.Coprime.eq_one_of_dvd hc d2)

/-- A `p′`-subgroup of `B` fixes an affine point. -/
theorem exists_fixed_of_coprime {H : Subgroup PSL(2, F)} (hHB : H ≤ borel F)
    (hcop : Nat.Coprime (Nat.card H) (ringChar F)) :
    ∃ x : F, ∀ h ∈ H, h • (x : OnePoint F) = x := by
  have hHS : ∀ h ∈ H, h ∈ unipotent F → h = 1 := fun h hH hS =>
    eq_one_of_mem_unipotent_of_coprime hcop hH hS
  have huniq : ∀ h ∈ borel F, h ≠ 1 → ∀ x y : F, h • (x : OnePoint F) = x →
      h • (y : OnePoint F) = y → x = y := by
    intro h hB h1 x y hx hy
    by_contra hxy
    exact h1 (eq_one_of_fix_three (fun e => hxy (coe_eq_coe.mp e)) (coe_ne_infty x)
      (coe_ne_infty y) hx hy hB)
  by_cases hbot : ∀ h ∈ H, h = 1
  · exact ⟨0, fun h hh => by rw [hbot h hh, one_smul]⟩
  push_neg at hbot
  obtain ⟨h0, hh0, h01⟩ := hbot
  obtain ⟨x0, hx0⟩ := (mem_unipotent_or_exists_fixed (hHB hh0)).resolve_left
    (fun hS => h01 (hHS h0 hh0 hS))
  refine ⟨x0, fun h hh => ?_⟩
  by_cases h1 : h = 1
  · rw [h1, one_smul]
  have hc : h0 * h * h0⁻¹ * h⁻¹ = 1 := hHS _
    (H.mul_mem (H.mul_mem (H.mul_mem hh0 hh) (H.inv_mem hh0)) (H.inv_mem hh))
    (commutator_mem_unipotent (hHB hh0) (hHB hh))
  have hcomm : h0 * h = h * h0 := by
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at hc
    exact hc
  have hfix : h0 • (h • (x0 : OnePoint F)) = h • (x0 : OnePoint F) := by
    rw [smul_smul, hcomm, mul_smul, hx0]
  have hne : h • (x0 : OnePoint F) ≠ ∞ := by
    intro e
    rw [← mem_borel_iff.mp (hHB hh), smul_left_cancel_iff] at e
    exact coe_ne_infty x0 e
  obtain ⟨y, hy⟩ := OnePoint.ne_infty_iff_exists.mp hne
  rw [← hy] at hfix
  have hyx := huniq h0 (hHB hh0) h01 _ _ hfix hx0
  rw [← hy, hyx]

/-- **`torus_unique`**: a nontrivial `p′`-subgroup of `B` lies in a unique conjugate of `T`. -/
theorem torus_unique {H : Subgroup PSL(2, F)} (hH : H ≠ ⊥) (hHB : H ≤ borel F)
    (hcop : Nat.Coprime (Nat.card H) (ringChar F)) :
    ∃ g : PSL(2, F), H ≤ (splitTorus F).map (MulAut.conj g).toMonoidHom ∧
      ∀ g' : PSL(2, F), H ≤ (splitTorus F).map (MulAut.conj g').toMonoidHom →
        (splitTorus F).map (MulAut.conj g').toMonoidHom =
          (splitTorus F).map (MulAut.conj g).toMonoidHom := by
  obtain ⟨x, hx⟩ := exists_fixed_of_coprime hHB hcop
  have hle : H ≤ (splitTorus F).map (MulAut.conj (upperRightHom x)).toMonoidHom := by
    rw [conj_splitTorus, upperRightHom_smul_infty, upperRightHom_smul_coe, zero_add]
    exact fun h hh => ⟨hHB hh, hx h hh⟩
  refine ⟨upperRightHom x, hle, fun g' hg' => ?_⟩
  obtain ⟨h, h1⟩ := (Subgroup.ne_bot_iff_exists_ne_one.mp hH)
  exact conj_splitTorus_eq_of_mem (h := (h : PSL(2, F))) (fun e => h1 (Subtype.ext e))
    (hle h.2) (hg' h.2)

/-- **`hallT`**: a conjugate of `T` contained in `B` is a `B`-conjugate of `T` (`q ≥ 4`). -/
theorem exists_mem_borel_conj_eq (hq : 4 ≤ Fintype.card F) {g : PSL(2, F)}
    (hL : (splitTorus F).map (MulAut.conj g).toMonoidHom ≤ borel F) :
    ∃ b ∈ borel F, (splitTorus F).map (MulAut.conj b).toMonoidHom =
      (splitTorus F).map (MulAut.conj g).toMonoidHom := by
  obtain ⟨t, ht, ht1⟩ := exists_ne_one_mem_splitTorus hq
  have hmem : g * t * g⁻¹ ∈ (splitTorus F).map (MulAut.conj g).toMonoidHom :=
    ⟨t, ht, by simp [MulAut.conj_apply]⟩
  have hne1 : g * t * g⁻¹ ≠ 1 := by
    intro e
    apply ht1
    have : t = g⁻¹ * (g * t * g⁻¹) * g := by group
    rw [this, e]
    group
  have hB := hL hmem
  have hT := hmem
  rw [conj_splitTorus] at hT
  by_cases hi : g • (∞ : OnePoint F) = ∞
  · exact ⟨g, hi, rfl⟩
  · have h0 : g • ((0 : F) : OnePoint F) = ∞ := by
      by_contra h0
      exact hne1 (eq_one_of_fix_three (Ne.symm (smul_zero_ne_smul_infty g)) hi
        h0 hT.1 hT.2 hB)
    obtain ⟨x, hx⟩ := OnePoint.ne_infty_iff_exists.mp hi
    refine ⟨upperRightHom x, upperRightHom_smul_infty x, ?_⟩
    rw [conj_splitTorus, conj_splitTorus, upperRightHom_smul_infty, upperRightHom_smul_coe,
      zero_add, h0, ← hx, inf_comm]

/-- **`B_c`**: a nontrivial element of `S` lies in a unique Borel, namely `B`. -/
theorem conj_borel_eq_of_mem_unipotent {s : PSL(2, F)} (hs : s ∈ unipotent F) (hs1 : s ≠ 1)
    {g : PSL(2, F)} (hg : s ∈ (borel F).map (MulAut.conj g).toMonoidHom) :
    (borel F).map (MulAut.conj g).toMonoidHom = borel F := by
  obtain ⟨x, rfl⟩ := mem_unipotent_iff.mp hs
  have hx : x ≠ 0 := by
    rintro rfl
    exact hs1 (AddChar.map_zero_eq_one _)
  rw [conj_borel] at hg ⊢
  rw [eq_infty_of_upperRightHom_smul hx hg]
  rfl

theorem unipotent_le_conj_borel {s : PSL(2, F)} (hs : s ∈ unipotent F) (hs1 : s ≠ 1)
    {g : PSL(2, F)} (hg : s ∈ (borel F).map (MulAut.conj g).toMonoidHom) :
    unipotent F ≤ (borel F).map (MulAut.conj g).toMonoidHom := by
  rw [conj_borel_eq_of_mem_unipotent hs hs1 hg]
  exact unipotent_le_borel

/-! ### `N` is the unique conjugate of `N` containing `T` -/

/-- **`Dm_unique`**: `T ≤ g N g⁻¹ → g N g⁻¹ = N` (`q ≥ 4`, `|T| ≥ 3`). -/
theorem monomial_unique (hq : 4 ≤ Fintype.card F) (h3 : 3 ≤ Nat.card (splitTorus F))
    {g : PSL(2, F)} (hg : splitTorus F ≤ (monomial F).map (MulAut.conj g).toMonoidHom) :
    (monomial F).map (MulAut.conj g).toMonoidHom = monomial F := by
  have : IsCyclic (splitTorus F) := isCyclic_splitTorus
  have hgN : g ∈ monomial F := mem_normalizer_of_cyclic_le_conj h3
    (fun x hx hxT => mul_self_of_mem_monomial hq hx hxT) hg
  exact conjugateBy_eq_of_mem hgN

end PSL2

end
