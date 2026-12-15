/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Subfield
import CDCompact.FiniteSimpleGroups.PSL2.KleinFour
import CDCompact.Shared.GroupTheory.Subgroup.Card

/-!
# `PGL₂(q)`: the action on the projective line, the Borel subgroup and the split torus

Basic layer of the `PGL₂(q)` library. `F` is a field, `PGL(2, F)` is
Mathlib's `Matrix.ProjGenLinGroup (Fin 2) F` (`= GL₂(F)/Z`, the carrier `CDCompact.PGL2 F`), acting
faithfully on `P¹(F) = OnePoint F` by Möbius transformations (TauCeti's
`OnePoint.instMulActionPGL`).

* `PGLTwo.aff a b` (`a ∈ Fˣ`, `b ∈ F`): the class of `!![a, b; 0, 1]`, acting by `z ↦ a z + b`;
  `aff_mul`, `aff_inv`, `aff_inj`; every element of `B = G_∞` is an `aff a b` (`mem_borel_iff`);
* `PGLTwo.borel F = G_∞`, `PGLTwo.unipotent F = {aff 1 b}`, `PGLTwo.splitTorus F = G_∞ ⊓ G_0 =
  {aff a 0}`, `PGLTwo.monomial F = N(T)` and the Weyl element `PGLTwo.wl` (`z ↦ 1/z`);
* orders: `|G| = q(q²-1)`, `|B| = q(q-1)`, `|S| = q`, `|T| = q-1`, `|N| = 2(q-1)` (`q ≥ 3`);
* `PGLTwo.mem_monomial_iff`: `N` is the setwise stabilizer of `{0, ∞}`;
* generic facts: a nontrivial element fixes at most two points (`ncard_fixedBy_le_two`), the
  action is preprimitive (`isCoatom_stabilizer`), conjugates of stabilizers, and elements
  normalizing `⟨r⟩` permute the fixed points of `r` (`smul_fixed_of_mem_normalizer`).
-/

open Matrix MulAction OnePoint
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PGLTwo

/-! ### Generic lemmas -/

section Generic

variable {G : Type*} [Group G]

/-- An element normalizing `⟨r⟩` maps fixed points of `f r` to fixed points of `f r`. -/
theorem smul_fixed_of_mem_normalizer {G' X : Type*} [Group G'] [MulAction G' X] (f : G →* G')
    {r n : G} (hn : n ∈ Subgroup.normalizer (Subgroup.zpowers r : Set G)) {y : X}
    (hy : f r • y = y) : f r • (f n • y) = f n • y := by
  have hn' : n⁻¹ ∈ Subgroup.normalizer (Subgroup.zpowers r : Set G) := Subgroup.inv_mem _ hn
  obtain ⟨m, hm⟩ : n⁻¹ * r * n⁻¹⁻¹ ∈ Subgroup.zpowers r :=
    (Subgroup.mem_normalizer_iff.mp hn' r).mp (Subgroup.mem_zpowers r)
  have hfix : f (r ^ m) • y = y := by
    have : f r ∈ stabilizer G' y := hy
    have := Subgroup.zpow_mem _ this m
    rw [map_zpow]
    exact this
  have hrn : f r * f n = f n * f (r ^ m) := by
    simp only at hm
    rw [hm, inv_inv, map_mul, map_mul, map_inv]
    group
  rw [← mul_smul, hrn, mul_smul, hfix]

/-- An element normalizing `⟨r⟩` maps fixed points of `r` to fixed points of `r`. -/
theorem smul_fixed_of_mem_normalizer' {X : Type*} [MulAction G X] {r n : G}
    (hn : n ∈ Subgroup.normalizer (Subgroup.zpowers r : Set G)) {y : X} (hy : r • y = y) :
    r • (n • y) = n • y :=
  smul_fixed_of_mem_normalizer (MonoidHom.id G) hn hy

end Generic

/-! ### The action of `PGL₂(F)` on `P¹(F)` -/

section Field

variable {F : Type*} [Field F] [DecidableEq F]

/-- `GL₂(F) → PGL₂(F)`. -/
abbrev mk : GL (Fin 2) F →* PGL(2, F) := Matrix.ProjGenLinGroup.mk

@[simp] theorem mk_smul (g : GL (Fin 2) F) (c : OnePoint F) : mk g • c = g • c :=
  OnePoint.pglMk_smul g c

/-- Two elements acting in the same way are equal (the action is faithful). -/
theorem ext_of_smul {x y : PGL(2, F)} (hinf : x • (∞ : OnePoint F) = y • ∞)
    (h : ∀ z : F, x • (z : OnePoint F) = y • (z : OnePoint F)) : x = y := by
  apply FaithfulSMul.eq_of_smul_eq_smul (α := OnePoint F)
  intro c
  induction c using OnePoint.rec with
  | infty => exact hinf
  | coe z => exact h z

/-- A nontrivial element of `PGL₂(F)` fixes at most two points of `P¹(F)`. -/
theorem ncard_fixedBy_le_two {g : PGL(2, F)} (hg : g ≠ 1) :
    (MulAction.fixedBy (OnePoint F) g).ncard ≤ 2 := by
  obtain ⟨A, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective g
  have hA : A ∉ Subgroup.center (GL (Fin 2) F) := fun h =>
    hg (Matrix.ProjGenLinGroup.mk_eq_one.mpr h)
  have := Matrix.GeneralLinearGroup.ncard_fixedBy_le_two hA
  convert this using 2
  ext x
  simp [MulAction.mem_fixedBy]

theorem finite_fixedBy {g : PGL(2, F)} (hg : g ≠ 1) :
    (MulAction.fixedBy (OnePoint F) g).Finite := by
  obtain ⟨A, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective g
  have hA : A ∉ Subgroup.center (GL (Fin 2) F) := fun h =>
    hg (Matrix.ProjGenLinGroup.mk_eq_one.mpr h)
  have := Matrix.GeneralLinearGroup.finite_fixedBy_of_notMem_center hA
  convert this using 1
  ext x
  simp [MulAction.mem_fixedBy]

/-- A nontrivial element of `PGL₂(F)` does not fix three distinct points. -/
theorem eq_one_of_fix_three {g : PGL(2, F)} {x y z : OnePoint F} (hxy : x ≠ y) (hxz : x ≠ z)
    (hyz : y ≠ z) (hx : g • x = x) (hy : g • y = y) (hz : g • z = z) : g = 1 := by
  by_contra hg
  have h3 : ({x, y, z} : Set (OnePoint F)).ncard = 3 :=
    Set.ncard_eq_three.mpr ⟨x, y, z, hxy, hxz, hyz, rfl⟩
  have hsub : ({x, y, z} : Set (OnePoint F)) ⊆ MulAction.fixedBy (OnePoint F) g := by
    intro w hw
    rcases hw with rfl | rfl | rfl
    · exact hx
    · exact hy
    · exact hz
  have := (Set.ncard_le_ncard hsub (finite_fixedBy hg)).trans (ncard_fixedBy_le_two hg)
  omega

/-- If `g ≠ 1` fixes `x ≠ y`, every fixed point of `g` is `x` or `y`. -/
theorem eq_or_eq_of_fix_two {g : PGL(2, F)} (hg : g ≠ 1) {x y z : OnePoint F} (hxy : x ≠ y)
    (hx : g • x = x) (hy : g • y = y) (hz : g • z = z) : z = x ∨ z = y := by
  by_contra h
  push_neg at h
  exact hg (eq_one_of_fix_three hxy (Ne.symm h.1) (Ne.symm h.2) hx hy hz)

/-- The action of `PGL₂(F)` on `P¹(F)` is preprimitive (it is `2`-transitive). -/
instance isPreprimitive : IsPreprimitive PGL(2, F) (OnePoint F) := by
  haveI : IsPreprimitive (GL (Fin 2) F) (OnePoint F) :=
    isPreprimitive_of_is_two_pretransitive inferInstance
  exact IsPreprimitive.of_surjective
    (f := (⟨id, fun g x => (mk_smul g x).symm⟩ :
      OnePoint F →ₑ[(mk : GL (Fin 2) F → PGL(2, F))] OnePoint F))
    Function.surjective_id

/-- **Point stabilizers are maximal subgroups.** -/
theorem isCoatom_stabilizer (x : OnePoint F) : IsCoatom (stabilizer PGL(2, F) x) :=
  (isCoatom_stabilizer_iff_preprimitive PGL(2, F) x).mpr inferInstance

/-- **2-transitivity**: two distinct points are the images of `0` and `∞`. -/
theorem exists_smul_zero_infty {a b : OnePoint F} (h : a ≠ b) :
    ∃ g : PGL(2, F), g • ((0 : F) : OnePoint F) = a ∧ g • (∞ : OnePoint F) = b := by
  obtain ⟨g, -, h0, hinf⟩ := OnePoint.exists_smul_zero_infty_eq h
  exact ⟨mk g, by rw [mk_smul, h0], by rw [mk_smul, hinf]⟩

theorem exists_smul_infty (a : OnePoint F) : ∃ g : PGL(2, F), g • (∞ : OnePoint F) = a := by
  by_cases h : a = ((0 : F) : OnePoint F)
  · obtain ⟨g, -, hg⟩ := exists_smul_zero_infty (b := a) (a := ∞) (by rw [h]; exact infty_ne_coe 0)
    exact ⟨g, hg⟩
  · obtain ⟨g, -, hg⟩ := exists_smul_zero_infty (Ne.symm h)
    exact ⟨g, hg⟩

/-! ### Affine maps `z ↦ a z + b` -/

/-- The class of `!![a, b; 0, 1]`. -/
def affGL (a : Fˣ) (b : F) : GL (Fin 2) F :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![(a : F), b; 0, 1] (by simp [det_fin_two])

/-- The affine map `z ↦ a z + b` as an element of `PGL₂(F)`. -/
def aff (a : Fˣ) (b : F) : PGL(2, F) := mk (affGL a b)

@[simp] theorem aff_smul_infty (a : Fˣ) (b : F) : aff a b • (∞ : OnePoint F) = ∞ := by
  rw [aff, mk_smul, OnePoint.smul_infty_eq_self_iff]
  simp [affGL]

@[simp] theorem aff_smul_coe (a : Fˣ) (b z : F) :
    aff a b • (z : OnePoint F) = ((a * z + b : F) : OnePoint F) := by
  rw [aff, mk_smul, OnePoint.smul_some_eq_ite]
  simp [affGL]

theorem aff_mul (a a' : Fˣ) (b b' : F) :
    aff a b * aff a' b' = aff (a * a') (a * b' + b) := by
  apply ext_of_smul
  · rw [mul_smul]; simp
  · intro z
    rw [mul_smul]
    simp only [aff_smul_coe, Units.val_mul, OnePoint.coe_eq_coe]
    ring

@[simp] theorem aff_one_zero : aff (1 : Fˣ) (0 : F) = 1 := by
  apply ext_of_smul <;> simp

theorem aff_inv (a : Fˣ) (b : F) : (aff a b)⁻¹ = aff a⁻¹ (-((a⁻¹ : Fˣ) * b)) := by
  refine inv_eq_of_mul_eq_one_right ?_
  rw [aff_mul, mul_inv_cancel]
  convert aff_one_zero (F := F) using 2
  rw [mul_neg, ← mul_assoc, Units.mul_inv, one_mul, neg_add_cancel]

theorem aff_inj {a a' : Fˣ} {b b' : F} (h : aff a b = aff a' b') : a = a' ∧ b = b' := by
  have h0 := congrArg (· • ((0 : F) : OnePoint F)) h
  have h1 := congrArg (· • ((1 : F) : OnePoint F)) h
  simp only [aff_smul_coe, mul_zero, zero_add, mul_one, OnePoint.coe_eq_coe] at h0 h1
  refine ⟨Units.ext ?_, h0⟩
  rw [h0] at h1
  exact add_right_cancel h1

/-! ### The Borel subgroup -/

variable (F)

/-- The Borel subgroup `B = G_∞`. -/
def borel : Subgroup PGL(2, F) := stabilizer PGL(2, F) (∞ : OnePoint F)

/-- The split torus `T = G_∞ ⊓ G_0`. -/
def splitTorus : Subgroup PGL(2, F) :=
  borel F ⊓ stabilizer PGL(2, F) ((0 : F) : OnePoint F)

/-- `b ↦ aff 1 b`. -/
def trHom : Multiplicative F →* PGL(2, F) where
  toFun b := aff 1 b.toAdd
  map_one' := aff_one_zero
  map_mul' b b' := by
    rw [aff_mul, mul_one, Units.val_one, one_mul, toAdd_mul, add_comm]

/-- `a ↦ aff a 0`. -/
def dgHom : Fˣ →* PGL(2, F) where
  toFun a := aff a 0
  map_one' := aff_one_zero
  map_mul' a a' := by rw [aff_mul, mul_zero, zero_add]

/-- The unipotent subgroup `S` of translations. -/
def unipotent : Subgroup PGL(2, F) := (trHom F).range

/-- The monomial subgroup `N = N(T)`. -/
def monomial : Subgroup PGL(2, F) := Subgroup.normalizer (splitTorus F : Set PGL(2, F))

/-- `!![0, 1; 1, 0]`. -/
def wlGL : GL (Fin 2) F :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![0, 1; 1, 0] (by simp [det_fin_two])

/-- The Weyl element `w : z ↦ 1/z`, swapping `0` and `∞`. -/
def wl : PGL(2, F) := mk (wlGL F)

variable {F}

theorem trHom_apply (b : Multiplicative F) : trHom F b = aff 1 b.toAdd := rfl

theorem dgHom_apply (a : Fˣ) : dgHom F a = aff a 0 := rfl

@[simp] theorem wl_smul_zero : wl F • ((0 : F) : OnePoint F) = ∞ := by
  rw [wl, mk_smul, OnePoint.smul_some_eq_ite]
  simp [wlGL]

@[simp] theorem wl_smul_infty : wl F • (∞ : OnePoint F) = ((0 : F) : OnePoint F) := by
  rw [wl, mk_smul, OnePoint.smul_infty_eq_ite]
  simp [wlGL]

theorem mem_borel_iff' {g : PGL(2, F)} : g ∈ borel F ↔ g • (∞ : OnePoint F) = ∞ := Iff.rfl

theorem aff_mem_borel (a : Fˣ) (b : F) : aff a b ∈ borel F := aff_smul_infty a b

/-- **Every element of `B` is affine.** -/
theorem mem_borel_iff {g : PGL(2, F)} : g ∈ borel F ↔ ∃ a b, aff a b = g := by
  refine ⟨fun hg => ?_, fun ⟨a, b, h⟩ => h ▸ aff_mem_borel a b⟩
  obtain ⟨A, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective g
  have hg' : A • (∞ : OnePoint F) = ∞ := by rw [← mk_smul]; exact hg
  have h10 : A 1 0 = 0 := OnePoint.smul_infty_eq_self_iff.mp hg'
  have hdet := A.det_ne_zero
  rw [Matrix.det_fin_two] at hdet
  have hd : A 1 1 ≠ 0 := fun h => hdet (by simp [h, h10])
  have ha : A 0 0 ≠ 0 := fun h => hdet (by simp [h, h10])
  refine ⟨Units.mk0 (A 0 0 / A 1 1) (div_ne_zero ha hd), A 0 1 / A 1 1, ?_⟩
  apply ext_of_smul
  · rw [aff_smul_infty, mk_smul, hg']
  · intro z
    rw [aff_smul_coe, mk_smul, OnePoint.smul_some_eq_ite, h10, zero_mul, zero_add, if_neg hd,
      OnePoint.coe_eq_coe, Units.val_mk0]
    field_simp

theorem mem_unipotent_iff {g : PGL(2, F)} : g ∈ unipotent F ↔ ∃ b, aff 1 b = g := by
  constructor
  · rintro ⟨b, rfl⟩
    exact ⟨b.toAdd, rfl⟩
  · rintro ⟨b, rfl⟩
    exact ⟨Multiplicative.ofAdd b, rfl⟩

theorem aff_one_mem_unipotent (b : F) : aff 1 b ∈ unipotent F := mem_unipotent_iff.mpr ⟨b, rfl⟩

theorem mem_splitTorus_iff {g : PGL(2, F)} : g ∈ splitTorus F ↔ ∃ a, aff a 0 = g := by
  constructor
  · rintro ⟨hB, h0⟩
    obtain ⟨a, b, rfl⟩ := mem_borel_iff.mp hB
    have h0' : aff a b • ((0 : F) : OnePoint F) = (0 : F) := h0
    rw [aff_smul_coe, mul_zero, zero_add, OnePoint.coe_eq_coe] at h0'
    exact ⟨a, by rw [h0']⟩
  · rintro ⟨a, rfl⟩
    refine ⟨aff_mem_borel a 0, ?_⟩
    show aff a 0 • ((0 : F) : OnePoint F) = (0 : F)
    simp

theorem aff_zero_mem_splitTorus (a : Fˣ) : aff a 0 ∈ splitTorus F :=
  mem_splitTorus_iff.mpr ⟨a, rfl⟩

theorem splitTorus_eq_range : splitTorus F = (dgHom F).range := by
  ext g
  rw [mem_splitTorus_iff]
  rfl

theorem splitTorus_le_borel : splitTorus F ≤ borel F := inf_le_left

theorem unipotent_le_borel : unipotent F ≤ borel F := by
  rintro _ ⟨b, rfl⟩
  exact aff_mem_borel _ _

theorem splitTorus_le_monomial : splitTorus F ≤ monomial F := Subgroup.le_normalizer

theorem unipotent_inf_splitTorus : unipotent F ⊓ splitTorus F = ⊥ := by
  rw [eq_bot_iff]
  rintro g ⟨hS, hT⟩
  obtain ⟨b, rfl⟩ := mem_unipotent_iff.mp hS
  obtain ⟨a, ha⟩ := mem_splitTorus_iff.mp hT
  obtain ⟨-, hb⟩ := aff_inj ha
  rw [Subgroup.mem_bot, ← hb, aff_one_zero]

theorem unipotent_sup_splitTorus : unipotent F ⊔ splitTorus F = borel F := by
  apply le_antisymm (sup_le unipotent_le_borel splitTorus_le_borel)
  intro g hg
  obtain ⟨a, b, rfl⟩ := mem_borel_iff.mp hg
  have : aff a b = aff 1 b * aff a 0 := by rw [aff_mul, one_mul, mul_zero, zero_add]
  rw [this]
  exact Subgroup.mul_mem _ (Subgroup.mem_sup_left (aff_one_mem_unipotent b))
    (Subgroup.mem_sup_right (aff_zero_mem_splitTorus a))

/-- `wl` fixes neither `0` nor `∞`. -/
theorem wl_notMem_borel : wl F ∉ borel F := by
  intro h
  have h' : wl F • (∞ : OnePoint F) = ∞ := h
  rw [wl_smul_infty] at h'
  exact coe_ne_infty 0 h'

variable [Fintype F]

/-- **`N` is the setwise stabilizer of `{0, ∞}`** (`|F| ≥ 3`). -/
theorem mem_monomial_iff (hq : 3 ≤ Fintype.card F) {g : PGL(2, F)} :
    g ∈ monomial F ↔
      (g • ((0 : F) : OnePoint F) = (0 : F) ∧ g • (∞ : OnePoint F) = ∞) ∨
      (g • ((0 : F) : OnePoint F) = ∞ ∧ g • (∞ : OnePoint F) = (0 : F)) := by
  constructor
  · intro hg
    -- a torus element with fixed points exactly `0, ∞`
    obtain ⟨a, ha⟩ : ∃ a : Fˣ, a ≠ 1 := by
      by_contra h
      push_neg at h
      have : Fintype.card Fˣ ≤ 1 := Fintype.card_le_one_iff.mpr fun x y => (h x).trans (h y).symm
      rw [Fintype.card_units] at this
      omega
    have ht : aff a 0 ∈ splitTorus F := aff_zero_mem_splitTorus a
    have hfix : ∀ y : OnePoint F, aff a 0 • y = y → y = (0 : F) ∨ y = ∞ := by
      intro y hy
      induction y using OnePoint.rec with
      | infty => exact Or.inr rfl
      | coe z =>
        left
        rw [aff_smul_coe, add_zero, OnePoint.coe_eq_coe] at hy
        rw [OnePoint.coe_eq_coe]
        have : ((a : F) - 1) * z = 0 := by rw [sub_mul, one_mul, hy, sub_self]
        rcases mul_eq_zero.mp this with h | h
        · exact absurd (Units.ext (sub_eq_zero.mp h)) ha
        · exact h
    have hmem : ∀ y : OnePoint F, (y = (0 : F) ∨ y = ∞) → g • y = (0 : F) ∨ g • y = ∞ := by
      intro y hy
      apply hfix
      -- `g⁻¹ t g ∈ T` fixes `y`
      have hg' : g⁻¹ ∈ monomial F := Subgroup.inv_mem _ hg
      have hc : g⁻¹ * aff a 0 * g⁻¹⁻¹ ∈ splitTorus F :=
        (Subgroup.mem_normalizer_iff.mp hg' _).mp ht
      rw [inv_inv] at hc
      have hy' : (g⁻¹ * aff a 0 * g) • y = y := by
        rcases hy with rfl | rfl
        · exact hc.2
        · exact hc.1
      calc aff a 0 • g • y = g • ((g⁻¹ * aff a 0 * g) • y) := by
            simp only [mul_smul, smul_inv_smul]
        _ = g • y := by rw [hy']
    have hne : g • ((0 : F) : OnePoint F) ≠ g • ∞ := fun h =>
      coe_ne_infty 0 (smul_left_cancel g h)
    rcases hmem _ (Or.inl rfl) with h0 | h0 <;> rcases hmem _ (Or.inr rfl) with hi | hi
    · exact absurd (h0.trans hi.symm) hne
    · exact Or.inl ⟨h0, hi⟩
    · exact Or.inr ⟨h0, hi⟩
    · exact absurd (h0.trans hi.symm) hne
  · intro h
    apply Subgroup.mem_normalizer_of_map_conj_eq
    rw [splitTorus, borel, Subgroup.map_conj_inf,
      ← MulAction.stabilizer_smul_eq_stabilizer_map_conj,
      ← MulAction.stabilizer_smul_eq_stabilizer_map_conj]
    rcases h with ⟨h0, hi⟩ | ⟨h0, hi⟩
    · rw [h0, hi]
    · rw [h0, hi, inf_comm]

theorem wl_mem_monomial (hq : 3 ≤ Fintype.card F) : wl F ∈ monomial F :=
  (mem_monomial_iff hq).mpr (Or.inr ⟨wl_smul_zero, wl_smul_infty⟩)

theorem borel_inf_monomial (hq : 3 ≤ Fintype.card F) : borel F ⊓ monomial F = splitTorus F := by
  apply le_antisymm
  · rintro g ⟨hB, hN⟩
    have hB' : g • (∞ : OnePoint F) = ∞ := hB
    rcases (mem_monomial_iff hq).mp hN with ⟨h0, -⟩ | ⟨-, hi⟩
    · exact ⟨hB, h0⟩
    · exact absurd (hi.symm.trans hB') (coe_ne_infty 0)
  · exact le_inf splitTorus_le_borel splitTorus_le_monomial

/-! ### Orders -/

theorem card_PGL : Nat.card PGL(2, F) = Fintype.card F * (Fintype.card F ^ 2 - 1) := by
  rw [TauCeti.natCard_PGL_fin_two, Nat.mul_sub, mul_one, ← pow_succ']

theorem card_onePoint : Nat.card (OnePoint F) = Fintype.card F + 1 := PSL2.card_onePoint

theorem card_unipotent : Nat.card (unipotent F) = Fintype.card F := by
  rw [unipotent, MonoidHom.range_eq_map, Subgroup.card_map_of_injective, Subgroup.card_top,
    Nat.card_congr (Multiplicative.toAdd : Multiplicative F ≃ F),
    Nat.card_eq_fintype_card]
  · intro b b' h
    exact (aff_inj h).2

theorem card_splitTorus : Nat.card (splitTorus F) = Fintype.card F - 1 := by
  rw [splitTorus_eq_range, MonoidHom.range_eq_map, Subgroup.card_map_of_injective,
    Subgroup.card_top, Nat.card_eq_fintype_card, Fintype.card_units]
  intro a a' h
  exact (aff_inj h).1

theorem card_borel : Nat.card (borel F) = Fintype.card F * (Fintype.card F - 1) := by
  have e : Fˣ × F ≃ borel F := Equiv.ofBijective (fun ab => ⟨aff ab.1 ab.2, aff_mem_borel _ _⟩)
    ⟨fun ab ab' h => by
      obtain ⟨h1, h2⟩ := aff_inj (congrArg Subtype.val h)
      exact Prod.ext h1 h2,
     fun g => by
      obtain ⟨a, b, h⟩ := mem_borel_iff.mp g.2
      exact ⟨(a, b), Subtype.ext h⟩⟩
  rw [← Nat.card_congr e, Nat.card_prod, Nat.card_eq_fintype_card (α := Fˣ), Fintype.card_units,
    Nat.card_eq_fintype_card, mul_comm]

theorem isCyclic_splitTorus : IsCyclic (splitTorus F) := by
  rw [splitTorus_eq_range]
  exact isCyclic_of_surjective (dgHom F).rangeRestrict (dgHom F).rangeRestrict_surjective

theorem card_monomial (hq : 3 ≤ Fintype.card F) :
    Nat.card (monomial F) = 2 * (Fintype.card F - 1) := by
  rw [← card_splitTorus]
  refine Subgroup.card_eq_two_mul_of_xor splitTorus_le_monomial (wl_mem_monomial hq)
    fun b hb => ?_
  have hw0 := wl_smul_zero (F := F)
  have hwi := wl_smul_infty (F := F)
  rcases (mem_monomial_iff hq).mp hb with ⟨h0, hi⟩ | ⟨h0, hi⟩
  · refine Or.inr ⟨⟨hi, h0⟩, fun h => ?_⟩
    have h' : (b * wl F) • (∞ : OnePoint F) = ∞ := h.1
    rw [mul_smul, hwi, h0] at h'
    exact coe_ne_infty 0 h'
  · refine Or.inl ⟨⟨show (b * wl F) • (∞ : OnePoint F) = ∞ by rw [mul_smul, hwi, h0], ?_⟩,
      fun h => ?_⟩
    · show (b * wl F) • ((0 : F) : OnePoint F) = (0 : F)
      rw [mul_smul, hw0, hi]
    · have h' : b • ((0 : F) : OnePoint F) = (0 : F) := h.2
      rw [h0] at h'
      exact coe_ne_infty 0 h'.symm

/-- Orbit–stabilizer: `|G_x| · (q + 1) = |PGL₂(q)|`. -/
theorem card_stabilizer_mul (x : OnePoint F) :
    Nat.card (stabilizer PGL(2, F) x) * (Fintype.card F + 1) = Nat.card PGL(2, F) := by
  rw [← card_onePoint, ← MulAction.index_stabilizer_of_transitive (G := PGL(2, F)) (x := x)]
  exact Subgroup.card_mul_index _

end Field

end PGLTwo

end
