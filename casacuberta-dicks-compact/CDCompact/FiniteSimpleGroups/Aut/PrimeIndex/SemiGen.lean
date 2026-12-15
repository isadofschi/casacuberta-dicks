/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.GroupTheory.SemidirectProduct
import CDCompact.Shared.GroupTheory.Solvable

/-!
# Generic semidirect products `Lg ⋊ Z` for a subgroup `Z` of a group acting on `Lg`

The `PSL₂` model of `Model.lean` written for an
arbitrary action `α : Γ →* MulAut Lg` restricted to `Z ≤ Γ` (used for `Sz(q) ⋊ ⟨σ⟩`).
-/

open SemidirectProduct

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.AutPrimeIndex.Gen

variable {Lg Γ : Type*} [Group Lg] [Group Γ] (α : Γ →* MulAut Lg) (Z : Subgroup Γ)

/-- The model `Lg ⋊ Z`. -/
abbrev GM := Lg ⋊[α.comp Z.subtype] Z

variable {α Z}

theorem act_apply' (z : Z) (x : Lg) : (α.comp Z.subtype) z x = α (z : Γ) x := rfl

theorem α_inv_apply (c : Γ) (g : Lg) : α c⁻¹ (α c g) = g := by
  rw [map_inv, MulAut.inv_apply_self]

/-- `Z`-stability. -/
def ZSt (α : Γ →* MulAut Lg) (Z : Subgroup Γ) (X : Subgroup Lg) : Prop :=
  ∀ c ∈ Z, ∀ g ∈ X, α c g ∈ X

theorem ZSt.iff {X : Subgroup Lg} (h : ZSt α Z X) (z : Z) (g : Lg) :
    α (z : Γ) g ∈ X ↔ g ∈ X := by
  refine ⟨fun hg => ?_, h _ z.2 g⟩
  have := h _ (Z.inv_mem z.2) _ hg
  rwa [α_inv_apply] at this

/-- `X ⋊ Z`. -/
def xz (X : Subgroup Lg) (hX : ZSt α Z X) : Subgroup (GM α Z) where
  carrier := {g | g.left ∈ X}
  mul_mem' {a b} ha hb := X.mul_mem ha (hX _ a.right.2 _ hb)
  one_mem' := X.one_mem
  inv_mem' {a} ha := hX _ (a.right⁻¹).2 _ (X.inv_mem ha)

theorem mem_xz {X : Subgroup Lg} {hX : ZSt α Z X} {g : GM α Z} :
    g ∈ xz X hX ↔ g.left ∈ X := Iff.rfl

theorem xz_eq_sup (X : Subgroup Lg) (hX : ZSt α Z X) :
    xz X hX = X.map (inl : Lg →* GM α Z) ⊔ (inr : Z →* GM α Z).range := by
  apply le_antisymm
  · intro g hg
    rw [← inl_left_mul_inr_right g]
    exact Subgroup.mul_mem _ (Subgroup.mem_sup_left ⟨g.left, hg, rfl⟩)
      (Subgroup.mem_sup_right ⟨g.right, rfl⟩)
  · apply sup_le
    · rintro _ ⟨x, hx, rfl⟩; exact hx
    · rintro _ ⟨z, rfl⟩; exact X.one_mem

theorem inl_mul_conj (y : Lg) (g : GM α Z) :
    (g * inl y * g⁻¹).left = g.left * α (g.right : Γ) y * (g.left)⁻¹ := by
  simp only [mul_left, left_inl, inv_left, right_inl, mul_right, mul_one, act_apply']
  simp only [map_inv, InvMemClass.coe_inv, MulAut.apply_inv_self]

theorem conj_inr_left (c : Z) (g : GM α Z) :
    (inr c * g * (inr c)⁻¹).left = α (c : Γ) g.left := by
  simp only [mul_left, left_inr, one_mul, inv_left, right_inr, inv_inv, mul_right, act_apply',
    map_one, mul_one, inv_one]

theorem inr_mem_normalizer_xz {X : Subgroup Lg} (hX : ZSt α Z X) (c : Z) :
    inr c ∈ Subgroup.normalizer ((xz X hX : Subgroup (GM α Z)) : Set (GM α Z)) := by
  rw [Subgroup.mem_normalizer_iff]
  intro g
  rw [mem_xz, mem_xz, conj_inr_left, hX.iff]

theorem inl_conj_left (a : Lg) (g : GM α Z) :
    (inl a * g * (inl a)⁻¹).left = a * g.left * α (g.right : Γ) a⁻¹ := by
  simp only [mul_left, left_inl, right_inl, inv_left, map_one, mul_right, one_mul, act_apply',
    MulAut.one_apply, inv_one, mul_one]

theorem mem_iff_inl_left {K : Subgroup (GM α Z)} (hr : ∀ g : GM α Z, inr g.right ∈ K)
    (g : GM α Z) : g ∈ K ↔ inl g.left ∈ K := by
  constructor
  · intro h
    have := K.mul_mem h (K.inv_mem (hr g))
    rwa [eq_mul_inv_of_mul_eq (inl_left_mul_inr_right g)]
  · intro h
    rw [← inl_left_mul_inr_right g]
    exact K.mul_mem h (hr g)

/-- **`N(X ⋊ Z) = N(X) ⋊ Z`**. -/
theorem normalizer_xz {X : Subgroup Lg} (hX : ZSt α Z X)
    (hN : ZSt α Z (Subgroup.normalizer (X : Set Lg)))
    (hcomp : ∀ x ∈ Subgroup.normalizer (X : Set Lg), ∀ c ∈ Z, x * (α c x)⁻¹ ∈ X) :
    Subgroup.normalizer ((xz X hX : Subgroup (GM α Z)) : Set (GM α Z)) = xz _ hN := by
  ext g
  rw [mem_xz, mem_iff_inl_left (fun g => inr_mem_normalizer_xz hX g.right),
    Subgroup.mem_normalizer_iff, Subgroup.mem_normalizer_iff]
  constructor
  · intro h y
    have := h (inl y)
    rwa [mem_xz, mem_xz, inl_conj_left, left_inl, right_inl, OneMemClass.coe_one, map_one,
      MulAut.one_apply] at this
  · intro h y
    rw [mem_xz, mem_xz, inl_conj_left]
    have hc := hcomp _ (Subgroup.mem_normalizer_iff.mpr h) _ y.right.2
    rw [map_inv]
    have e : g.left * y.left * (α (y.right : Γ) g.left)⁻¹ =
        (g.left * y.left * g.left⁻¹) * (g.left * (α (y.right : Γ) g.left)⁻¹) := by group
    rw [e, Subgroup.mul_mem_cancel_right _ hc]
    exact h _

/-- The fixed points of `Z`. -/
def fixZ (α : Γ →* MulAut Lg) (Z : Subgroup Γ) : Subgroup Lg where
  carrier := {x | ∀ c ∈ Z, α c x = x}
  mul_mem' ha hb c hc := by rw [map_mul, ha c hc, hb c hc]
  one_mem' c _ := map_one _
  inv_mem' ha c hc := by rw [map_inv, ha c hc]

theorem mem_fixZ {x : Lg} : x ∈ fixZ α Z ↔ ∀ c ∈ Z, α c x = x := Iff.rfl

theorem fixZ_zSt : ZSt α Z (fixZ α Z) := fun c hc _ hg => by rw [hg c hc]; exact hg

theorem normalizer_range_inr :
    Subgroup.normalizer (((inr : Z →* GM α Z).range : Subgroup (GM α Z)) : Set (GM α Z)) =
      xz (fixZ α Z) fixZ_zSt := by
  ext g
  rw [mem_xz, mem_iff_inl_left
    (K := Subgroup.normalizer (((inr : Z →* GM α Z).range : Subgroup (GM α Z)) : Set (GM α Z)))
    (fun g => Subgroup.le_normalizer (MonoidHom.mem_range.mpr ⟨g.right, rfl⟩)),
    Subgroup.mem_normalizer_iff]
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
    (inl : Lg →* GM α Z).range ⊓
        Subgroup.centralizer (((inr : Z →* GM α Z).range : Subgroup (GM α Z)) : Set (GM α Z)) =
      (fixZ α Z).map (inl : Lg →* GM α Z) := by
  ext g
  rw [Subgroup.mem_inf, mem_range_inl, mem_map_inl, Subgroup.mem_centralizer_iff]
  constructor
  · rintro ⟨h1, h⟩
    refine ⟨fun c hc => ?_, h1⟩
    have := congrArg SemidirectProduct.left (h (inr ⟨c, hc⟩) ⟨_, rfl⟩)
    simp only [mul_left, left_inr, one_mul, right_inr, act_apply', h1, map_one, mul_one] at this
    exact this
  · rintro ⟨h, h1⟩
    refine ⟨h1, ?_⟩
    rintro _ ⟨c, rfl⟩
    ext
    · simp only [mul_left, left_inr, one_mul, right_inr, act_apply', h1, map_one, mul_one]
      exact h _ c.2
    · simp [h1]

/-- If `α` restricted to `Z` acts by outer automorphisms (`α c = conj x` forces `c = 1`) and
`Lg` has trivial centre, then `C(inl Lg) = 1`. -/
theorem centralizer_range_inl
    (hout : ∀ c ∈ Z, ∀ x : Lg, α c = MulAut.conj x → c = 1)
    (hcen : ∀ x : Lg, (∀ y, x * y = y * x) → x = 1) :
    Subgroup.centralizer (((inl : Lg →* GM α Z).range : Subgroup (GM α Z)) : Set (GM α Z)) =
      ⊥ := by
  rw [eq_bot_iff]
  intro g hg
  rw [Subgroup.mem_centralizer_iff] at hg
  have key : ∀ y : Lg, α (g.right : Γ) y = g.left⁻¹ * y * g.left := by
    intro y
    have := congrArg SemidirectProduct.left (hg (inl y) ⟨y, rfl⟩)
    simp only [mul_left, left_inl, right_inl, act_apply', map_one, MulAut.one_apply] at this
    rw [mul_assoc, this, ← mul_assoc, inv_mul_cancel, one_mul]
  have hc : α (g.right : Γ) = MulAut.conj g.left⁻¹ := by
    ext y; rw [key, MulAut.conj_apply, inv_inv]
  have hr := hout _ g.right.2 _ hc
  have hr' : g.right = 1 := Subtype.ext hr
  rw [hr', OneMemClass.coe_one, map_one] at hc
  have hl : g.left⁻¹ = 1 := hcen _ fun y => by
    have := congrArg (fun f : MulAut Lg => f y) hc
    simp only [MulAut.one_apply, MulAut.conj_apply] at this
    calc g.left⁻¹ * y = g.left⁻¹ * y * g.left⁻¹⁻¹ * g.left⁻¹ := by group
      _ = y * g.left⁻¹ := by rw [← this]
  rw [Subgroup.mem_bot]
  exact SemidirectProduct.ext (inv_eq_one.mp hl) (by rw [hr']; rfl)

theorem range_inr_le_normalizer {X : Subgroup Lg} (hX : ZSt α Z X) :
    (inr : Z →* GM α Z).range ≤
      Subgroup.normalizer ((X.map (inl : Lg →* GM α Z) : Subgroup (GM α Z)) : Set (GM α Z)) := by
  rintro _ ⟨c, rfl⟩
  rw [Subgroup.mem_normalizer_iff]
  intro g
  rw [mem_map_inl, mem_map_inl, conj_inr_left, hX.iff]
  simp only [mul_right, right_inr, inv_right]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, by rw [h2, mul_one, mul_inv_cancel]⟩
  · rintro ⟨h1, h2⟩
    refine ⟨h1, ?_⟩
    have := congrArg (fun z => c⁻¹ * z * c) h2
    simpa [mul_assoc] using this

theorem isCoatom_xz {X : Subgroup Lg} (hX : ZSt α Z X) (hXc : IsCoatom X) :
    IsCoatom (xz X hX) := by
  refine ⟨fun h => ?_, fun H hH => ?_⟩
  · apply hXc.1
    rw [eq_top_iff]
    intro x _
    have : inl x ∈ xz X hX := h ▸ Subgroup.mem_top _
    exact this
  · obtain ⟨g, hgH, hgB⟩ := SetLike.exists_of_lt hH
    have hr : ∀ g : GM α Z, inr g.right ∈ H := fun g =>
      hH.le (show (inr g.right : GM α Z).left ∈ X from X.one_mem)
    have hcomap : X < H.comap (inl : Lg →* GM α Z) := by
      refine lt_of_le_of_ne (fun x hx => hH.le hx) fun h => hgB ?_
      have : g.left ∈ H.comap inl := (mem_iff_inl_left hr g).mp hgH
      rw [← h] at this
      exact this
    have htop := hXc.2 _ hcomap
    rw [eq_top_iff]
    intro g _
    rw [mem_iff_inl_left hr g]
    have : g.left ∈ H.comap inl := htop ▸ Subgroup.mem_top _
    exact this

end CDCompact.AutPrimeIndex.Gen

end
