/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.Solv
import CDCompact.Shared.GroupTheory.SemidirectProduct
import CDCompact.Shared.GroupTheory.Solvable

/-!
# The model `PSL₂(q) ⋊ Z` for a group `Z` of field automorphisms

For `Z ≤ Aut(F)`, `Mdl Z = PSL₂(F) ⋊ Z` (action
`fa`). For a `Z`-stable `X ≤ PSL₂(F)`, `xz X = {g : g.left ∈ X} = X ⋊ Z`.

* `xz_eq_sup`: `X ⋊ Z = inl(X) ⊔ inr(Z)`;
* `normalizer_xz`: `N(X ⋊ Z) = N(X) ⋊ Z` when `x · c(x)⁻¹ ∈ X` for `x ∈ N(X)`, `c ∈ Z`;
* `normalizer_range_inr`: `N(inr Z) = Fix(Z) ⋊ Z`; `range_inl_inf_centralizer`:
  `inl(PSL₂) ∩ C(inr Z) = inl(Fix Z)`;
* `centralizer_range_inl`: `C(inl PSL₂) = 1` (faithfulness of `PΓL₂ → Aut PSL₂`, vendored);
* `isCoatom_xz_borel`: `B ⋊ Z` is maximal.
-/

open Matrix MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open CFSG.GorensteinWalter
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.AutPrimeIndex

open PSL2 SemidirectProduct

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F] (Z : Subgroup (F ≃+* F))

/-- The action of `Z` on `PSL₂(F)`. -/
abbrev act : Z →* MulAut PSL(2, F) := (psl2FieldAut F).comp Z.subtype

/-- The model `PSL₂(F) ⋊ Z`. -/
abbrev Mdl := PSL(2, F) ⋊[act Z] Z

variable {Z}

theorem act_apply (z : Z) (x : PSL(2, F)) : act Z z x = fa (z : F ≃+* F) x := rfl

/-- `Z`-stability. -/
def ZStable (Z : Subgroup (F ≃+* F)) (X : Subgroup PSL(2, F)) : Prop :=
  ∀ c ∈ Z, ∀ g ∈ X, fa c g ∈ X

theorem FAStable.zStable {X : Subgroup PSL(2, F)} (h : FAStable X) : ZStable Z X :=
  fun c _ g hg => h c g hg

theorem ZStable.iff {X : Subgroup PSL(2, F)} (h : ZStable Z X) (z : Z) (g : PSL(2, F)) :
    fa (z : F ≃+* F) g ∈ X ↔ g ∈ X := by
  refine ⟨fun hg => ?_, h _ z.2 g⟩
  have := h _ (Z.inv_mem z.2) _ hg
  rwa [fa_inv_apply] at this

/-- `X ⋊ Z`. -/
def xz (X : Subgroup PSL(2, F)) (hX : ZStable Z X) : Subgroup (Mdl Z) where
  carrier := {g | g.left ∈ X}
  mul_mem' {a b} ha hb := X.mul_mem ha (hX _ a.right.2 _ hb)
  one_mem' := X.one_mem
  inv_mem' {a} ha := hX _ (a.right⁻¹).2 _ (X.inv_mem ha)

theorem mem_xz {X : Subgroup PSL(2, F)} {hX : ZStable Z X} {g : Mdl Z} :
    g ∈ xz X hX ↔ g.left ∈ X := Iff.rfl

theorem xz_eq_sup (X : Subgroup PSL(2, F)) (hX : ZStable Z X) :
    xz X hX = X.map (inl : PSL(2, F) →* Mdl Z) ⊔ (inr : Z →* Mdl Z).range := by
  apply le_antisymm
  · intro g hg
    rw [← inl_left_mul_inr_right g]
    exact Subgroup.mul_mem _ (Subgroup.mem_sup_left ⟨g.left, hg, rfl⟩)
      (Subgroup.mem_sup_right ⟨g.right, rfl⟩)
  · apply sup_le
    · rintro _ ⟨x, hx, rfl⟩; exact hx
    · rintro _ ⟨z, rfl⟩; exact X.one_mem

theorem inl_mul_conj (x y : PSL(2, F)) (g : Mdl Z) :
    (g * inl y * g⁻¹).left = g.left * fa (g.right : F ≃+* F) y * (g.left)⁻¹ := by
  simp only [mul_left, left_inl, inv_left, inv_right, right_inl, mul_right, mul_one, act_apply]
  simp only [map_inv, InvMemClass.coe_inv, MulAut.apply_inv_self]

theorem conj_inr_left (c : Z) (g : Mdl Z) :
    (inr c * g * (inr c)⁻¹).left = fa (c : F ≃+* F) g.left := by
  simp only [mul_left, left_inr, one_mul, inv_left, right_inr, inv_inv, mul_right, act_apply,
    map_one, mul_one, inv_one]

theorem inr_mem_normalizer_xz {X : Subgroup PSL(2, F)} (hX : ZStable Z X) (c : Z) :
    inr c ∈ Subgroup.normalizer ((xz X hX : Subgroup (Mdl Z)) : Set (Mdl Z)) := by
  rw [Subgroup.mem_normalizer_iff]
  intro g
  rw [mem_xz, mem_xz, conj_inr_left, hX.iff]

theorem inl_conj_left (a : PSL(2, F)) (g : Mdl Z) :
    (inl a * g * (inl a)⁻¹).left = a * g.left * fa (g.right : F ≃+* F) a⁻¹ := by
  simp only [mul_left, left_inl, right_inl, inv_left, map_one, mul_right, one_mul, act_apply,
    MulAut.one_apply, inv_one, mul_one]

/-- **`N(X ⋊ Z) = N(X) ⋊ Z`**. -/
theorem normalizer_xz {X : Subgroup PSL(2, F)} (hX : ZStable Z X)
    (hN : ZStable Z (Subgroup.normalizer (X : Set PSL(2, F))))
    (hcomp : ∀ x ∈ Subgroup.normalizer (X : Set PSL(2, F)), ∀ c ∈ Z, x * (fa c x)⁻¹ ∈ X) :
    Subgroup.normalizer ((xz X hX : Subgroup (Mdl Z)) : Set (Mdl Z)) = xz _ hN := by
  ext g
  rw [mem_xz]
  have hg : g ∈ Subgroup.normalizer ((xz X hX : Subgroup (Mdl Z)) : Set (Mdl Z)) ↔
      inl g.left ∈ Subgroup.normalizer ((xz X hX : Subgroup (Mdl Z)) : Set (Mdl Z)) := by
    have hr := inr_mem_normalizer_xz hX g.right
    constructor
    · intro h
      have := Subgroup.mul_mem _ h (Subgroup.inv_mem _ hr)
      rwa [eq_mul_inv_of_mul_eq (inl_left_mul_inr_right g)]
    · intro h
      rw [← inl_left_mul_inr_right g]
      exact Subgroup.mul_mem _ h hr
  rw [hg, Subgroup.mem_normalizer_iff, Subgroup.mem_normalizer_iff]
  constructor
  · intro h y
    have := h (inl y)
    rwa [mem_xz, mem_xz, inl_conj_left, left_inl, right_inl, OneMemClass.coe_one, fa_one_apply]
      at this
  · intro h y
    rw [mem_xz, mem_xz, inl_conj_left]
    have hc := hcomp _ (Subgroup.mem_normalizer_iff.mpr h) _ y.right.2
    rw [map_inv]
    have e : g.left * y.left * (fa (y.right : F ≃+* F) g.left)⁻¹ =
        (g.left * y.left * g.left⁻¹) * (g.left * (fa (y.right : F ≃+* F) g.left)⁻¹) := by group
    rw [e, Subgroup.mul_mem_cancel_right _ hc]
    exact h _

/-- The fixed points of `Z`. -/
def fixZ (Z : Subgroup (F ≃+* F)) : Subgroup PSL(2, F) where
  carrier := {x | ∀ c ∈ Z, fa c x = x}
  mul_mem' ha hb c hc := by rw [map_mul, ha c hc, hb c hc]
  one_mem' c _ := map_one _
  inv_mem' ha c hc := by rw [map_inv, ha c hc]

theorem fixZ_zStable : ZStable Z (fixZ Z) := fun c hc _ hg => by rw [hg c hc]; exact hg

theorem normalizer_range_inr :
    Subgroup.normalizer (((inr : Z →* Mdl Z).range : Subgroup (Mdl Z)) : Set (Mdl Z)) =
      xz (fixZ Z) fixZ_zStable := by
  ext g
  rw [mem_xz]
  have hr : inr g.right ∈ Subgroup.normalizer
      (((inr : Z →* Mdl Z).range : Subgroup (Mdl Z)) : Set (Mdl Z)) :=
    Subgroup.le_normalizer ⟨g.right, rfl⟩
  have hg : g ∈ Subgroup.normalizer (((inr : Z →* Mdl Z).range : Subgroup (Mdl Z)) :
      Set (Mdl Z)) ↔ inl g.left ∈ Subgroup.normalizer
        (((inr : Z →* Mdl Z).range : Subgroup (Mdl Z)) : Set (Mdl Z)) := by
    constructor
    · intro h
      have := Subgroup.mul_mem _ h (Subgroup.inv_mem _ hr)
      rwa [eq_mul_inv_of_mul_eq (inl_left_mul_inr_right g)]
    · intro h
      rw [← inl_left_mul_inr_right g]
      exact Subgroup.mul_mem _ h hr
  rw [hg, Subgroup.mem_normalizer_iff]
  constructor
  · intro h c hc
    have := (h (inr ⟨c, hc⟩)).mp ⟨_, rfl⟩
    rw [mem_range_inr, inl_conj_left, left_inr, mul_one, right_inr, map_inv,
      mul_inv_eq_one] at this
    exact this.symm
  · intro h y
    rw [mem_range_inr, mem_range_inr, inl_conj_left, map_inv, h _ y.right.2]
    constructor
    · intro hy; rw [hy, mul_one, mul_inv_cancel]
    · intro hy
      have := congrArg (fun z => g.left⁻¹ * z * g.left) hy
      simpa [mul_assoc] using this

theorem range_inl_inf_centralizer :
    (inl : PSL(2, F) →* Mdl Z).range ⊓
        Subgroup.centralizer (((inr : Z →* Mdl Z).range : Subgroup (Mdl Z)) : Set (Mdl Z)) =
      (fixZ Z).map (inl : PSL(2, F) →* Mdl Z) := by
  ext g
  rw [Subgroup.mem_inf, mem_range_inl, mem_map_inl, Subgroup.mem_centralizer_iff]
  constructor
  · rintro ⟨h1, h⟩
    refine ⟨fun c hc => ?_, h1⟩
    have := congrArg SemidirectProduct.left (h (inr ⟨c, hc⟩) ⟨_, rfl⟩)
    simp only [mul_left, left_inr, one_mul, right_inr, act_apply, h1, map_one, mul_one] at this
    exact this
  · rintro ⟨h, h1⟩
    refine ⟨h1, ?_⟩
    rintro _ ⟨c, rfl⟩
    ext
    · simp only [mul_left, left_inr, one_mul, right_inr, act_apply, h1, map_one, mul_one]
      exact h _ c.2
    · simp [h1]

/-- **`C(inl PSL₂) = 1`**: `PΓL₂(F)` acts faithfully on `PSL₂(F)`. -/
theorem centralizer_range_inl [Finite F] :
    Subgroup.centralizer (((inl : PSL(2, F) →* Mdl Z).range : Subgroup (Mdl Z)) : Set (Mdl Z)) =
      ⊥ := by
  open CFSG.ComponentClassification.CatalogueSchreierLinearTwo in
  rw [eq_bot_iff]
  intro g hg
  rw [Subgroup.mem_centralizer_iff] at hg
  have key : ∀ y : PSL(2, F), fa (g.right : F ≃+* F) y = g.left⁻¹ * y * g.left := by
    intro y
    have := congrArg SemidirectProduct.left (hg (inl y) ⟨y, rfl⟩)
    simp only [mul_left, left_inl, right_inl, act_apply, map_one, MulAut.one_apply] at this
    rw [mul_assoc, this, ← mul_assoc, inv_mul_cancel, one_mul]
  have h1 : semilinearAction F
      (SemidirectProduct.inl (Matrix.ProjectiveSpecialLinearGroup.toPGL g.left) *
        SemidirectProduct.inr (g.right : F ≃+* F)) = 1 := by
    rw [map_mul, semilinearAction_inl, semilinearAction_inr, pglAction_toPGL]
    ext y
    rw [MulAut.mul_apply, MulAut.one_apply, MulAut.conj_apply]
    change g.left * fa (g.right : F ≃+* F) y * g.left⁻¹ = y
    rw [key]; group
  have h2 := semilinearAction_injective F (h1.trans (map_one _).symm)
  have hl := congrArg SemidirectProduct.left h2
  have hr := congrArg SemidirectProduct.right h2
  simp only [mul_left, left_inl, right_inl, left_inr, map_one, MulAut.one_apply, mul_one,
    one_left] at hl
  simp only [mul_right, right_inl, right_inr, one_mul, one_right] at hr
  have hl' : g.left = 1 :=
    Matrix.ProjectiveSpecialLinearGroup.toPGL_injective (hl.trans (map_one _).symm)
  rw [Subgroup.mem_bot]
  exact SemidirectProduct.ext hl' (Subtype.ext hr)

/-! ### Maximality of `B ⋊ Z` -/

theorem weyl_notMem_borel : weyl F ∉ borel F := by
  intro h
  have : weyl F • (∞ : OnePoint F) = ∞ := h
  rw [weyl_smul_infty] at this
  exact coe_ne_infty 0 this

theorem normalizer_borel : Subgroup.normalizer ((borel F : Subgroup PSL(2, F)) : Set PSL(2, F)) =
    borel F := by
  refine le_antisymm (fun x hx => ?_) Subgroup.le_normalizer
  have hu : upperRightHom (1 : F) ∈ borel F := upperRightHom_smul_infty 1
  have := (Subgroup.mem_normalizer_iff.mp hx _).mp hu
  have hfix : upperRightHom (1 : F) • (x⁻¹ • (∞ : OnePoint F)) = x⁻¹ • (∞ : OnePoint F) := by
    have h' : (x * upperRightHom (1 : F) * x⁻¹) • (∞ : OnePoint F) = ∞ := this
    rw [mul_smul, mul_smul] at h'
    have h2 := congrArg (fun z => x⁻¹ • z) h'
    simpa using h2
  have := eq_infty_of_upperRightHom_smul one_ne_zero hfix
  rw [inv_smul_eq_iff] at this
  exact this.symm

theorem isCoatom_xz_borel :
    IsCoatom (xz (borel F) (fAStable_borel.zStable (Z := Z))) := by
  refine ⟨fun h => ?_, fun H hH => ?_⟩
  · have : inl (weyl F) ∈ xz (borel F) (fAStable_borel.zStable (Z := Z)) := h ▸ Subgroup.mem_top _
    exact weyl_notMem_borel this
  · obtain ⟨g, hgH, hgB⟩ := SetLike.exists_of_lt hH
    have hcomap : borel F < H.comap (inl : PSL(2, F) →* Mdl Z) := by
      refine lt_of_le_of_ne (fun x hx => hH.le hx) fun h => hgB ?_
      have hr : inr g.right ∈ H := hH.le (show (inr g.right).left ∈ borel F from (borel F).one_mem)
      have : inl g.left ∈ H := by
        have := H.mul_mem hgH (H.inv_mem hr)
        rwa [eq_mul_inv_of_mul_eq (inl_left_mul_inr_right g)]
      have : g.left ∈ H.comap inl := this
      rw [← h] at this
      exact this
    have htop := isCoatom_borel.2 _ hcomap
    rw [eq_top_iff]
    intro g _
    rw [← inl_left_mul_inr_right g]
    refine H.mul_mem ?_ (hH.le (show (inr g.right).left ∈ borel F from (borel F).one_mem))
    have : g.left ∈ H.comap inl := htop ▸ Subgroup.mem_top _
    exact this

end CDCompact.AutPrimeIndex

end
