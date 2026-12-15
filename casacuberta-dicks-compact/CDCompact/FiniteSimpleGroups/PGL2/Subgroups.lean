/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PGL2.Basic
import CDCompact.Shared.GroupTheory.Subgroup.Closure
import CDCompact.Shared.GroupTheory.Subgroup.Involution

/-!
# `PGL₂(q)`: uniqueness of Borel subgroups and tori, solvability, involutions in `B`

In `G = PGL(2, F)`, `F` finite with `q` elements and characteristic `p`:

* `PGLTwo.conj_splitTorus`: `g T g⁻¹ = G_{g∞} ⊓ G_{g0}`; `PGLTwo.exists_stab_inf_stab`: the
  stabilizer of two distinct points is a conjugate of `T`;
* `PGLTwo.borel_unique`: a subgroup of order divisible by `p` lies in at most one conjugate of `B`;
* `PGLTwo.torus_unique`: a nontrivial `p′`-subgroup of `B` lies in a unique conjugate of `T`
  (two elements of such a subgroup commute, since commutators in `B` are translations, which
  have order `p`);
* `PGLTwo.borel_even_normalizer` (`q` odd): for `x ∈ B`, `B ⊓ N(⟨x⟩)` has even order (an
  involution of `B` inverts or centralizes `x`);
* `PGLTwo.isSolvable_borel`, `PGLTwo.isSolvable_monomial`, `PGLTwo.isCoatom_borel`;
* `PGLTwo.mem_unipotent_or_exists_fixed`: an element of `B` is a translation or fixes a point of
  `F`.
-/

open Matrix MulAction OnePoint
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PGLTwo

variable {F : Type*} [Field F] [DecidableEq F]

/-! ### Conjugates of `T` -/

theorem conj_splitTorus (g : PGL(2, F)) :
    (splitTorus F).map (MulAut.conj g).toMonoidHom =
      stabilizer PGL(2, F) (g • (∞ : OnePoint F)) ⊓
        stabilizer PGL(2, F) (g • ((0 : F) : OnePoint F)) := by
  rw [splitTorus, borel, Subgroup.map_conj_inf,
      ← MulAction.stabilizer_smul_eq_stabilizer_map_conj,
      ← MulAction.stabilizer_smul_eq_stabilizer_map_conj]

theorem conj_borel (g : PGL(2, F)) :
    (borel F).map (MulAut.conj g).toMonoidHom = stabilizer PGL(2, F) (g • (∞ : OnePoint F)) :=
  (MulAction.stabilizer_smul_eq_stabilizer_map_conj g _).symm

/-- The stabilizer of two distinct points is a conjugate of `T`. -/
theorem exists_stab_inf_stab {a b : OnePoint F} (hab : a ≠ b) :
    ∃ g : PGL(2, F), stabilizer PGL(2, F) a ⊓ stabilizer PGL(2, F) b =
      (splitTorus F).map (MulAut.conj g).toMonoidHom := by
  obtain ⟨g, h0, hi⟩ := exists_smul_zero_infty hab
  exact ⟨g, by rw [conj_splitTorus, h0, hi, inf_comm]⟩

/-! ### Translations have order `p` -/

theorem aff_one_pow (b : F) (n : ℕ) : aff 1 b ^ n = aff 1 ((n : F) * b) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ih, aff_mul, one_mul, Units.val_one, one_mul]
    push_cast
    ring_nf

theorem aff_one_pow_ringChar (b : F) : aff 1 b ^ ringChar F = 1 := by
  rw [aff_one_pow, ringChar.Nat.cast_ringChar, zero_mul, aff_one_zero]

/-- A translation in a subgroup of order prime to `p` is trivial. -/
theorem eq_one_of_aff_one_mem {H : Subgroup PGL(2, F)} [Finite H]
    (hcop : Nat.Coprime (Nat.card H) (ringChar F)) {b : F} (hb : aff 1 b ∈ H) : aff 1 b = 1 := by
  have h1 : orderOf (⟨aff 1 b, hb⟩ : H) ∣ Nat.card H := orderOf_dvd_natCard _
  have h2 : orderOf (⟨aff 1 b, hb⟩ : H) ∣ ringChar F := by
    apply orderOf_dvd_of_pow_eq_one
    exact Subtype.ext (by simp [aff_one_pow_ringChar])
  have := Nat.Coprime.eq_one_of_dvd (Nat.Coprime.coprime_dvd_left h1 hcop) h2
  have := orderOf_eq_one_iff.mp this
  exact congrArg Subtype.val this

/-- Commutators of affine maps are translations. -/
theorem aff_commutator (a a' : Fˣ) (b b' : F) :
    ∃ d, aff a b * aff a' b' * (aff a b)⁻¹ * (aff a' b')⁻¹ = aff 1 d := by
  rw [aff_inv, aff_inv, aff_mul, aff_mul, aff_mul, show a * a' * a⁻¹ * a'⁻¹ = 1 by
    rw [mul_comm a a', mul_assoc a', mul_inv_cancel, mul_one, mul_inv_cancel]]
  exact ⟨_, rfl⟩

/-- The fixed points in `F` of `aff a b`, `a ≠ 1`. -/
theorem aff_smul_eq_iff {a : Fˣ} (ha : a ≠ 1) (b z : F) :
    aff a b • (z : OnePoint F) = z ↔ z = b / (1 - a) := by
  have ha' : (1 : F) - a ≠ 0 := fun h => ha (Units.ext (sub_eq_zero.mp h).symm)
  rw [aff_smul_coe, OnePoint.coe_eq_coe, eq_div_iff ha']
  constructor <;> intro h <;> linear_combination -h

theorem mem_unipotent_or_exists_fixed {g : PGL(2, F)} (hg : g ∈ borel F) :
    g ∈ unipotent F ∨ ∃ c : F, g • (c : OnePoint F) = c := by
  obtain ⟨a, b, rfl⟩ := mem_borel_iff.mp hg
  by_cases ha : a = 1
  · subst ha; exact Or.inl (aff_one_mem_unipotent b)
  · exact Or.inr ⟨b / (1 - a), (aff_smul_eq_iff ha b _).mpr rfl⟩

/-! ### Uniqueness -/

variable [Fintype F]

theorem dvd_card_sub_one_of_le_conj_splitTorus {H : Subgroup PGL(2, F)} {g : PGL(2, F)}
    (hH : H ≤ (splitTorus F).map (MulAut.conj g).toMonoidHom) :
    Nat.card H ∣ Fintype.card F - 1 := by
  have := Subgroup.card_dvd_of_le hH
  rwa [Subgroup.card_map_of_injective (MulEquiv.injective _), card_splitTorus] at this

theorem ringChar_dvd_card : ringChar F ∣ Fintype.card F := by
  obtain ⟨n, hp, hn⟩ := FiniteField.card F (ringChar F)
  rw [hn]
  exact dvd_pow_self _ n.ne_zero

/-- **`L2Data.borel_unique`**: a subgroup of order divisible by `p` lies in at most one conjugate
of `B`. -/
theorem borel_unique {H : Subgroup PGL(2, F)} (hp : ringChar F ∣ Nat.card H) {g g' : PGL(2, F)}
    (hg : H ≤ (borel F).map (MulAut.conj g).toMonoidHom)
    (hg' : H ≤ (borel F).map (MulAut.conj g').toMonoidHom) :
    (borel F).map (MulAut.conj g).toMonoidHom = (borel F).map (MulAut.conj g').toMonoidHom := by
  rw [conj_borel] at hg hg' ⊢
  rw [conj_borel]
  by_cases h : g • (∞ : OnePoint F) = g' • ∞
  · rw [h]
  · exfalso
    obtain ⟨k, hk⟩ := exists_stab_inf_stab h
    have hle : H ≤ (splitTorus F).map (MulAut.conj k).toMonoidHom := hk ▸ le_inf hg hg'
    have h1 := hp.trans (dvd_card_sub_one_of_le_conj_splitTorus hle)
    have h2 := ringChar_dvd_card (F := F)
    have hq : 1 ≤ Fintype.card F := Fintype.card_pos
    have h3 := Nat.dvd_sub h2 h1
    rw [Nat.sub_sub_self hq] at h3
    exact CharP.ringChar_ne_one (Nat.dvd_one.mp h3)

/-- **`L2Data.torus_unique`**: a nontrivial `p′`-subgroup of `B` lies in a unique conjugate of
`T`. -/
theorem torus_unique {H : Subgroup PGL(2, F)} (hH : H ≠ ⊥) (hHB : H ≤ borel F)
    (hcop : Nat.Coprime (Nat.card H) (ringChar F)) :
    ∃ g : PGL(2, F), H ≤ (splitTorus F).map (MulAut.conj g).toMonoidHom ∧
      ∀ g' : PGL(2, F), H ≤ (splitTorus F).map (MulAut.conj g').toMonoidHom →
        (splitTorus F).map (MulAut.conj g').toMonoidHom =
          (splitTorus F).map (MulAut.conj g).toMonoidHom := by
  obtain ⟨⟨h, hh⟩, hh1'⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp hH
  have hh1 : h ≠ 1 := fun e => hh1' (Subtype.ext e)
  obtain ⟨a, b, rfl⟩ := mem_borel_iff.mp (hHB hh)
  have ha : a ≠ 1 := by
    rintro rfl
    exact hh1 (eq_one_of_aff_one_mem hcop hh)
  set c : F := b / (1 - a)
  have hc : aff a b • (c : OnePoint F) = c := (aff_smul_eq_iff ha b c).mpr rfl
  -- every element of `H` fixes `c`
  have hfix : ∀ x ∈ H, x • (c : OnePoint F) = c := by
    intro x hx
    obtain ⟨a', b', rfl⟩ := mem_borel_iff.mp (hHB hx)
    obtain ⟨d, hd⟩ := aff_commutator a a' b b'
    have hk : aff 1 d ∈ H := hd ▸ H.mul_mem (H.mul_mem (H.mul_mem hh hx) (H.inv_mem hh))
      (H.inv_mem hx)
    have hk1 := eq_one_of_aff_one_mem hcop hk
    rw [← hd] at hk1
    have hcomm : aff a b * aff a' b' = aff a' b' * aff a b := by
      have := congrArg (· * (aff a' b' * aff a b)) hk1
      simpa [mul_assoc] using this
    have h1 : aff a b • (aff a' b' • (c : OnePoint F)) = aff a' b' • (c : OnePoint F) := by
      rw [← mul_smul, hcomm, mul_smul, hc]
    rw [aff_smul_coe] at h1 ⊢
    rw [OnePoint.coe_eq_coe, ← (aff_smul_eq_iff ha b _)]
    exact h1
  have hne : (∞ : OnePoint F) ≠ c := (coe_ne_infty c).symm
  obtain ⟨g, hg⟩ := exists_stab_inf_stab hne
  have hHle : H ≤ (splitTorus F).map (MulAut.conj g).toMonoidHom :=
    hg ▸ fun x hx => ⟨hHB hx, hfix x hx⟩
  refine ⟨g, hHle, fun g' hg' => ?_⟩
  rw [← hg, conj_splitTorus]
  rw [conj_splitTorus] at hg'
  have h1 := (hg' hh).1
  have h2 := (hg' hh).2
  have hfx : ∀ z : OnePoint F, aff a b • z = z → z = ∞ ∨ z = c :=
    fun z hz => eq_or_eq_of_fix_two hh1 hne (aff_smul_infty a b) hc hz
  have hne' : g' • (∞ : OnePoint F) ≠ g' • ((0 : F) : OnePoint F) := fun e =>
    coe_ne_infty 0 (smul_left_cancel g' e).symm
  rcases hfx _ h1 with e1 | e1 <;> rcases hfx _ h2 with e2 | e2
  · exact absurd (e1.trans e2.symm) hne'
  · rw [e1, e2]
  · rw [e1, e2, inf_comm]
  · exact absurd (e1.trans e2.symm) hne'

/-! ### Involutions of `B` -/

theorem aff_neg_one_ne_one (h2 : ringChar F ≠ 2) (d : F) : aff (-1 : Fˣ) d ≠ 1 := by
  intro h
  rw [← aff_one_zero] at h
  have := congrArg Units.val (aff_inj h).1
  simp only [Units.val_neg, Units.val_one] at this
  exact Ring.neg_one_ne_one_of_char_ne_two h2 this

theorem aff_neg_one_mul_self (d : F) : aff (-1 : Fˣ) d * aff (-1 : Fˣ) d = 1 := by
  rw [aff_mul, ← aff_one_zero]
  congr 1
  · simp
  · simp

/-- **`L2Data.borel_even_normalizer`** (`q` odd): `B ⊓ N(⟨x⟩)` has even order for `x ∈ B`. -/
theorem borel_even_normalizer (h2 : ringChar F ≠ 2) {x : PGL(2, F)} (hx : x ∈ borel F) :
    Even (Nat.card ↥(borel F ⊓ Subgroup.normalizer (Subgroup.zpowers x : Set PGL(2, F)))) := by
  obtain ⟨a, b, rfl⟩ := mem_borel_iff.mp hx
  by_cases ha : a = 1
  · subst ha
    -- `aff (-1) 0` inverts the translation
    have hconj : aff (-1 : Fˣ) 0 * aff 1 b * (aff (-1 : Fˣ) 0)⁻¹ = (aff 1 b)⁻¹ := by
      apply ext_of_smul
      · simp [mul_smul, aff_inv]
      · intro z
        simp only [mul_smul, aff_inv, aff_smul_coe, OnePoint.coe_eq_coe]
        push_cast
        ring
    have hinv : (aff (-1 : Fˣ) (0 : F))⁻¹ = aff (-1 : Fˣ) 0 :=
      inv_eq_of_mul_eq_one_right (aff_neg_one_mul_self 0)
    refine Subgroup.even_card_of_mul_self_eq_one (t := aff (-1 : Fˣ) 0) ⟨aff_mem_borel _ _, ?_⟩
      (aff_neg_one_mul_self 0) (aff_neg_one_ne_one h2 0)
    apply Subgroup.mem_normalizer_zpowers_of_conj_mem_of_inv_conj_mem
    · rw [hconj]; exact Subgroup.inv_mem _ (Subgroup.mem_zpowers _)
    · have e : (aff (-1 : Fˣ) (0 : F))⁻¹ * aff 1 b * aff (-1 : Fˣ) 0 =
          aff (-1 : Fˣ) 0 * aff 1 b * (aff (-1 : Fˣ) 0)⁻¹ := by rw [hinv]
      rw [e, hconj]; exact Subgroup.inv_mem _ (Subgroup.mem_zpowers _)
  · -- `aff (-1) (2c)` commutes with `x`, `c` its fixed point
    have ha' : (1 : F) - a ≠ 0 := fun h => ha (Units.ext (sub_eq_zero.mp h).symm)
    set t := aff (-1 : Fˣ) (2 * (b / (1 - a)))
    have hcomm : t * aff a b = aff a b * t := by
      simp only [t, aff_mul]
      have : -1 * a = a * -1 := mul_comm _ _
      rw [this]
      congr 1
      simp only [Units.val_neg, Units.val_one]
      field_simp
      ring
    have hconj : t * aff a b * t⁻¹ = aff a b := by rw [hcomm, mul_inv_cancel_right]
    have hconj' : t⁻¹ * aff a b * t = aff a b := by
      rw [mul_assoc, ← hcomm, ← mul_assoc, inv_mul_cancel, one_mul]
    refine Subgroup.even_card_of_mul_self_eq_one (t := t) ⟨aff_mem_borel _ _, ?_⟩
      (aff_neg_one_mul_self _) (aff_neg_one_ne_one h2 _)
    apply Subgroup.mem_normalizer_zpowers_of_conj_mem_of_inv_conj_mem
    · rw [hconj]; exact Subgroup.mem_zpowers _
    · rw [hconj']; exact Subgroup.mem_zpowers _

/-! ### Solvability and maximality -/

theorem isCoatom_borel : IsCoatom (borel F) := isCoatom_stabilizer _

theorem isSolvable_borel : Group.IsSolvable (borel F) := by
  have hSB : unipotent F ≤ borel F := unipotent_le_borel
  have hTB : splitTorus F ≤ borel F := splitTorus_le_borel
  have : ((unipotent F).subgroupOf (borel F)).Normal := by
    constructor
    rintro ⟨n, hnB⟩ hn ⟨g, hg⟩
    rw [Subgroup.mem_subgroupOf] at hn ⊢
    obtain ⟨b, rfl⟩ := mem_unipotent_iff.mp hn
    obtain ⟨a', b', rfl⟩ := mem_borel_iff.mp hg
    simp only [Subgroup.coe_mul, Subgroup.coe_inv]
    rw [aff_inv, aff_mul, aff_mul, mul_one, mul_inv_cancel]
    exact aff_one_mem_unipotent _
  refine Group.isSolvable_of_normal_comm_of_isCyclic (E := (unipotent F).subgroupOf (borel F))
    (C := (splitTorus F).subgroupOf (borel F)) ?_ ?_ ?_
  · rintro ⟨⟨x, hx⟩, hx'⟩ ⟨⟨y, hy⟩, hy'⟩
    rw [Subgroup.mem_subgroupOf] at hx' hy'
    obtain ⟨b, rfl⟩ := mem_unipotent_iff.mp hx'
    obtain ⟨b', rfl⟩ := mem_unipotent_iff.mp hy'
    apply Subtype.ext; apply Subtype.ext
    simp only [Subgroup.coe_mul]
    rw [aff_mul, aff_mul]
    congr 1
    simp only [Units.val_one, one_mul]
    ring
  · have : IsCyclic (splitTorus F) := isCyclic_splitTorus
    exact isCyclic_of_surjective (Subgroup.subgroupOfEquivOfLe hTB).symm.toMonoidHom
      (Subgroup.subgroupOfEquivOfLe hTB).symm.surjective
  · rw [← Subgroup.subgroupOf_sup hSB hTB, unipotent_sup_splitTorus, Subgroup.subgroupOf_self]

theorem isSolvable_monomial (hq : 3 ≤ Fintype.card F) : Group.IsSolvable (monomial F) := by
  have hTN : splitTorus F ≤ monomial F := splitTorus_le_monomial
  have hw : wl F ∈ monomial F := wl_mem_monomial hq
  have : ((splitTorus F).subgroupOf (monomial F)).Normal := Subgroup.normal_in_normalizer
  refine Group.isSolvable_of_normal_comm_of_isCyclic (E := (splitTorus F).subgroupOf (monomial F))
    (C := Subgroup.zpowers ⟨wl F, hw⟩) ?_ ?_ ?_
  · rintro ⟨⟨x, hx⟩, hx'⟩ ⟨⟨y, hy⟩, hy'⟩
    rw [Subgroup.mem_subgroupOf] at hx' hy'
    obtain ⟨a, rfl⟩ := mem_splitTorus_iff.mp hx'
    obtain ⟨a', rfl⟩ := mem_splitTorus_iff.mp hy'
    apply Subtype.ext; apply Subtype.ext
    simp only [Subgroup.coe_mul]
    rw [aff_mul, aff_mul, mul_comm a a']
    simp
  · exact Subgroup.isCyclic_zpowers _
  · rw [eq_top_iff]
    rintro n -
    by_cases hT : (n : PGL(2, F)) ∈ splitTorus F
    · exact Subgroup.mem_sup_left ((Subgroup.mem_subgroupOf).mpr hT)
    · have hnw : (n : PGL(2, F)) * wl F ∈ splitTorus F := by
        rcases (mem_monomial_iff hq).mp n.2 with ⟨h0, hi⟩ | ⟨h0, hi⟩
        · exact absurd ⟨hi, h0⟩ hT
        · refine ⟨?_, ?_⟩
          · show ((n : PGL(2, F)) * wl F) • (∞ : OnePoint F) = ∞
            rw [mul_smul, wl_smul_infty, h0]
          · show ((n : PGL(2, F)) * wl F) • ((0 : F) : OnePoint F) = (0 : F)
            rw [mul_smul, wl_smul_zero, hi]
      have hn : n = (n * ⟨wl F, hw⟩) * ⟨wl F, hw⟩⁻¹ := by group
      rw [hn]
      exact Subgroup.mul_mem _ (Subgroup.mem_sup_left ((Subgroup.mem_subgroupOf).mpr hnw))
        (Subgroup.mem_sup_right (Subgroup.inv_mem _ (Subgroup.mem_zpowers _)))

end PGLTwo

end
