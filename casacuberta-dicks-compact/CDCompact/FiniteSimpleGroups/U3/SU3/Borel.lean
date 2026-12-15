/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.SU3.Model

/-!
# `SU₃(q)`: the Borel subgroup, its torus and unipotent radical, the stabilizer of `⟨e₁⟩`

In the antidiagonal model `SUJ K p f` (`FiniteSimpleGroups/U3/SU3/Model.lean`), characteristic-free:

* `borel`: the stabilizer of the isotropic line `⟨e₀⟩` (`x₁₀ = x₂₀ = 0`); it is upper triangular
  (`borel_entry21`);
* `torus`: the diagonal matrices, `diagElt t = diag(t, σt/t, (σt)⁻¹)`; `torusEquiv : torus ≃* Kˣ`,
  `card_torus = q² - 1`, `torus` cyclic;
* `unip`: the unitriangular matrices `!![1, a, b; 0, 1, -σa; 0, 0, 1]` (`b + σb + σa·a = 0`), equal
  to the vendored root group (`unip_eq_rootGroup`), `card_unip = q³`;
* `borel = unip ⊔ torus`, `unip ⊓ torus = ⊥`, `unip ⊴ borel`, `card_borel = q³(q²-1)`;
* `stabMid`: the stabilizer of the anisotropic line `⟨e₁⟩` (`x₀₁ = x₂₁ = 0`); its elements are
  block matrices (`stabMid_entry10`, `stabMid_entry12`);
* the centre lies in `torus`, `borel`, `stabMid`.
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits

noncomputable section

namespace CDCompact.SU3

variable {K : Type} [Field K] [Finite K] {p f : ℕ} [Fact p.Prime] [CharP K p]

local notation "σ" => unitaryInvolution K p f

@[simp] theorem rev0 : Fin.rev (0 : Fin 3) = 2 := rfl
@[simp] theorem rev1 : Fin.rev (1 : Fin 3) = 1 := rfl
@[simp] theorem rev2 : Fin.rev (2 : Fin 3) = 0 := rfl

omit [Finite K] [Fact p.Prime] [CharP K p] in
theorem det_three (A : Matrix (Fin 3) (Fin 3) K) :
    A.det = A 0 0 * A 1 1 * A 2 2 - A 0 0 * A 1 2 * A 2 1 - A 0 1 * A 1 0 * A 2 2 +
      A 0 1 * A 1 2 * A 2 0 + A 0 2 * A 1 0 * A 2 1 - A 0 2 * A 1 1 * A 2 0 :=
  Matrix.det_fin_three A

/-- The unitary equation at `(i, j)`, with `Fin.rev` evaluated. -/
theorem ue (x : SUJ K p f) (i j : Fin 3) :
    σ (mx x 0 i) * mx x 2 j + σ (mx x 1 i) * mx x 1 j + σ (mx x 2 i) * mx x 0 j =
      if j = Fin.rev i then 1 else 0 :=
  unitary_entry x i j

/-! ### The Borel subgroup -/

theorem borel_ne00 {x : SUJ K p f} (h1 : mx x 1 0 = 0) (h2 : mx x 2 0 = 0) : mx x 0 0 ≠ 0 := by
  intro h0
  have := det_mx x
  rw [det_three, h0, h1, h2] at this
  simp at this

theorem borel_entry21 {x : SUJ K p f} (h1 : mx x 1 0 = 0) (h2 : mx x 2 0 = 0) : mx x 2 1 = 0 := by
  have h := ue x 0 1
  rw [h1, h2] at h
  simp only [map_zero, zero_mul, add_zero, rev0] at h
  simp only [show ((1 : Fin 3) = 2) ↔ False by decide, ite_false] at h
  rcases mul_eq_zero.mp h with h' | h'
  · exact absurd ((map_eq_zero_iff _ (RingEquiv.injective _)).mp h') (borel_ne00 h1 h2)
  · exact h'

variable (K p f) in
/-- The Borel subgroup: the stabilizer of the isotropic line `⟨e₀⟩`. -/
def borel : Subgroup (SUJ K p f) where
  carrier := {x | mx x 1 0 = 0 ∧ mx x 2 0 = 0}
  mul_mem' := by
    rintro x y ⟨hx1, hx2⟩ ⟨hy1, hy2⟩
    have hx3 := borel_entry21 hx1 hx2
    refine ⟨?_, ?_⟩ <;> rw [mx_mul_apply] <;> simp [hx1, hx2, hx3, hy1, hy2]
  one_mem' := by simp [mx_one]
  inv_mem' := by
    rintro x ⟨h1, h2⟩
    refine ⟨?_, ?_⟩ <;> rw [inv_entry] <;> simp [h2, borel_entry21 h1 h2]

theorem mem_borel {x : SUJ K p f} : x ∈ borel K p f ↔ mx x 1 0 = 0 ∧ mx x 2 0 = 0 := Iff.rfl

theorem borel_σ00_mul_22 {x : SUJ K p f} (hx : x ∈ borel K p f) : σ (mx x 0 0) * mx x 2 2 = 1 := by
  have h := ue x 0 2
  rw [hx.1, hx.2] at h
  simpa using h

theorem borel_00_11_22 {x : SUJ K p f} (hx : x ∈ borel K p f) :
    mx x 0 0 * mx x 1 1 * mx x 2 2 = 1 := by
  have := det_mx x
  rw [det_three, hx.1, hx.2, borel_entry21 hx.1 hx.2] at this
  simpa using this

/-! ### The torus -/

variable (hF : Nat.card K = (p ^ f) ^ 2)

theorem σ_eq (c : K) : σ c = iterateFrobenius K p f c := rfl

theorem σσ (c : K) (hF : Nat.card K = (p ^ f) ^ 2) : σ (σ c) = c :=
  unitaryInvolution_involutive hF c

theorem σσ' (c : K) (hF : Nat.card K = (p ^ f) ^ 2) : iterateFrobenius K p f (iterateFrobenius K p f c) = c :=
  unitaryInvolution_involutive hF c

variable (p f) in
/-- `diag(t, σt/t, (σt)⁻¹)` as a `GL₃` element. -/
def diagGL (t : Kˣ) : GL (Fin 3) K :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero (Matrix.diagonal ![(t : K), σ t / t, (σ t)⁻¹]) (by
    have ht := t.ne_zero
    have hs : σ (t : K) ≠ 0 := (map_ne_zero _).mpr ht
    simp [Matrix.det_diagonal, Fin.prod_univ_three, ht, hs])

include hF in
theorem diagGL_mem (t : Kˣ) : diagGL p f t ∈ SUJ K p f := by
  have ht := t.ne_zero
  have hs : σ (t : K) ≠ 0 := (map_ne_zero _).mpr ht
  refine mem_SUJ_of _ ?_ fun i j => ?_
  · simp only [diagGL, Matrix.GeneralLinearGroup.val_mkOfDetNeZero, Matrix.det_diagonal,
      Fin.prod_univ_three]
    simp
    field_simp
  · simp only [diagGL, Matrix.GeneralLinearGroup.val_mkOfDetNeZero]
    fin_cases i <;> fin_cases j <;> simp [Matrix.diagonal_apply, σσ _ hF, σσ' _ hF, ht, hs] <;> field_simp

/-- The torus element `diag(t, σt/t, (σt)⁻¹)`. -/
def diagElt (t : Kˣ) : SUJ K p f := ⟨diagGL p f t, diagGL_mem hF t⟩

theorem mx_diagElt (t : Kˣ) :
    mx (diagElt hF t) = Matrix.diagonal ![(t : K), σ t / t, (σ t)⁻¹] := rfl

variable (K p f) in
/-- The diagonal torus of `SU₃(q)` (cyclic of order `q² - 1`). -/
def torus : Subgroup (SUJ K p f) where
  carrier := {x | ∀ i j, i ≠ j → mx x i j = 0}
  mul_mem' := by
    intro x y hx hy i j hij
    rw [mx_mul_apply]
    fin_cases i <;> fin_cases j <;> simp at hij <;>
      simp [hx 0 1 (by decide), hx 0 2 (by decide), hx 1 0 (by decide), hx 1 2 (by decide),
        hx 2 0 (by decide), hx 2 1 (by decide), hy 0 1 (by decide), hy 0 2 (by decide),
        hy 1 0 (by decide), hy 1 2 (by decide), hy 2 0 (by decide), hy 2 1 (by decide)]
  one_mem' := by
    intro i j hij
    simp [mx_one, Matrix.one_apply, hij]
  inv_mem' := by
    intro x hx i j hij
    rw [inv_entry, hx _ _ (fun h => hij (Fin.rev_injective h).symm), map_zero]

theorem mem_torus {x : SUJ K p f} : x ∈ torus K p f ↔ ∀ i j, i ≠ j → mx x i j = 0 := Iff.rfl

theorem diagElt_mem_torus (t : Kˣ) : diagElt hF t ∈ torus K p f := by
  intro i j hij
  rw [mx_diagElt, Matrix.diagonal_apply_ne _ hij]

theorem torus_le_borel : torus K p f ≤ borel K p f :=
  fun _ hx => ⟨hx 1 0 (by decide), hx 2 0 (by decide)⟩

theorem torus_00_ne {x : SUJ K p f} (hx : x ∈ torus K p f) : mx x 0 0 ≠ 0 :=
  borel_ne00 (hx 1 0 (by decide)) (hx 2 0 (by decide))

include hF in
theorem eq_diagElt_of_mem_torus {x : SUJ K p f} (hx : x ∈ torus K p f) :
    x = diagElt hF (Units.mk0 _ (torus_00_ne hx)) := by
  have hb := torus_le_borel hx
  have h22 := borel_σ00_mul_22 hb
  have h3 := borel_00_11_22 hb
  have ha := torus_00_ne hx
  have hs : σ (mx x 0 0) ≠ 0 := (map_ne_zero _).mpr ha
  have e22 : mx x 2 2 = (σ (mx x 0 0))⁻¹ := eq_inv_of_mul_eq_one_right h22
  have e11 : mx x 1 1 = σ (mx x 0 0) / mx x 0 0 := by
    rw [e22] at h3
    field_simp at h3 ⊢
    linear_combination h3
  apply mx_injective
  rw [mx_diagElt]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.diagonal_apply, e11, e22, hx 0 1 (by decide),
    hx 0 2 (by decide), hx 1 0 (by decide), hx 1 2 (by decide), hx 2 0 (by decide),
    hx 2 1 (by decide)]

/-- The character `x ↦ x₀₀` of the Borel subgroup. -/
def borelChar : borel K p f →* Kˣ where
  toFun x := Units.mk0 (mx x.1 0 0) (borel_ne00 x.2.1 x.2.2)
  map_one' := Units.ext (by simp [mx_one])
  map_mul' x y := Units.ext (by
    simp only [Subgroup.coe_mul, Units.val_mk0, Units.val_mul, mx_mul_apply, x.2.1, y.2.1, y.2.2]
    simp [y.2.1, y.2.2])

theorem borelChar_apply (x : borel K p f) : (borelChar x : K) = mx x.1 0 0 := rfl

theorem borelChar_diagElt (t : Kˣ) :
    borelChar ⟨diagElt hF t, torus_le_borel (diagElt_mem_torus hF t)⟩ = t :=
  Units.ext (by simp [borelChar_apply, mx_diagElt])

include hF in
theorem borelChar_surjective : Function.Surjective (borelChar (K := K) (p := p) (f := f)) :=
  fun t => ⟨_, borelChar_diagElt hF t⟩

/-- `torus ≃* Kˣ`. -/
def torusEquiv : torus K p f ≃* Kˣ :=
  MulEquiv.ofBijective ((borelChar).comp (Subgroup.inclusion torus_le_borel)) (by
    constructor
    · intro x y hxy
      have hx := eq_diagElt_of_mem_torus hF x.2
      have hy := eq_diagElt_of_mem_torus hF y.2
      apply Subtype.ext
      have hxy' : Units.mk0 _ (torus_00_ne x.2) = Units.mk0 _ (torus_00_ne y.2) := hxy
      calc (x : SUJ K p f) = _ := hx
        _ = _ := by rw [hxy']
        _ = y := hy.symm
    · intro t
      exact ⟨⟨diagElt hF t, diagElt_mem_torus hF t⟩, borelChar_diagElt hF t⟩)


theorem torusEquiv_apply (x : torus K p f) : (torusEquiv hF x : K) = mx x.1 0 0 := rfl

theorem torusEquiv_symm_apply (t : Kˣ) : (((torusEquiv hF).symm t : torus K p f) : SUJ K p f) =
    diagElt hF t := by
  have : (torusEquiv hF).symm t = ⟨diagElt hF t, diagElt_mem_torus hF t⟩ :=
    (MulEquiv.symm_apply_eq _).2 (borelChar_diagElt hF t).symm
  rw [this]

include hF in
theorem card_torus : Nat.card (torus K p f) = (p ^ f) ^ 2 - 1 := by
  rw [Nat.card_congr (torusEquiv hF).toEquiv]
  exact CFSG.ClassicalGroups.Unitary.card_units_of_card hF

include hF in
theorem torus_isCyclic : IsCyclic (torus K p f) :=
  isCyclic_of_surjective (torusEquiv hF).symm.toMonoidHom (torusEquiv hF).symm.surjective

/-! ### The unipotent radical -/

variable (K p f) in
/-- The unitriangular subgroup (the unipotent radical of `borel`, a Sylow `p`-subgroup). -/
def unip : Subgroup (SUJ K p f) where
  carrier := {x | mx x 1 0 = 0 ∧ mx x 2 0 = 0 ∧ mx x 0 0 = 1}
  mul_mem' := by
    rintro x y ⟨hx1, hx2, hx0⟩ ⟨hy1, hy2, hy0⟩
    refine ⟨((borel K p f).mul_mem ⟨hx1, hx2⟩ ⟨hy1, hy2⟩).1,
      ((borel K p f).mul_mem ⟨hx1, hx2⟩ ⟨hy1, hy2⟩).2, ?_⟩
    rw [mx_mul_apply]
    simp [hx0, hy0, hy1, hy2]
  one_mem' := by simp [mx_one]
  inv_mem' := by
    rintro x ⟨h1, h2, h0⟩
    refine ⟨((borel K p f).inv_mem ⟨h1, h2⟩).1, ((borel K p f).inv_mem ⟨h1, h2⟩).2, ?_⟩
    rw [inv_entry]
    have := borel_σ00_mul_22 (x := x) ⟨h1, h2⟩
    rw [h0, map_one, one_mul] at this
    simp [this]

theorem mem_unip {x : SUJ K p f} :
    x ∈ unip K p f ↔ mx x 1 0 = 0 ∧ mx x 2 0 = 0 ∧ mx x 0 0 = 1 := Iff.rfl

theorem unip_le_borel : unip K p f ≤ borel K p f := fun _ hx => ⟨hx.1, hx.2.1⟩

theorem unip_subgroupOf_eq_ker :
    (unip K p f).subgroupOf (borel K p f) = (borelChar (K := K) (p := p) (f := f)).ker := by
  ext x
  rw [Subgroup.mem_subgroupOf, MonoidHom.mem_ker, Units.ext_iff, borelChar_apply, Units.val_one]
  exact ⟨fun h => h.2.2, fun h => ⟨x.2.1, x.2.2, h⟩⟩

include hF in
/-- The unitriangular elements have the shape `!![1, a, b; 0, 1, -σa; 0, 0, 1]`. -/
theorem mx_of_mem_unip {x : SUJ K p f} (hx : x ∈ unip K p f) :
    mx x 1 1 = 1 ∧ mx x 2 2 = 1 ∧ mx x 2 1 = 0 ∧ mx x 1 2 = -σ (mx x 0 1) ∧
      mx x 0 2 + σ (mx x 0 2) + σ (mx x 0 1) * mx x 0 1 = 0 := by
  obtain ⟨h1, h2, h0⟩ := hx
  have h21 := borel_entry21 h1 h2
  have h22 : mx x 2 2 = 1 := by
    have := borel_σ00_mul_22 (x := x) ⟨h1, h2⟩
    rwa [h0, map_one, one_mul] at this
  have h11 : mx x 1 1 = 1 := by
    have := borel_00_11_22 (x := x) ⟨h1, h2⟩
    rwa [h0, h22, one_mul, mul_one] at this
  have h12 : mx x 1 2 = -σ (mx x 0 1) := by
    have h := ue x 1 2
    simp [h1, h2, h21, h22, h11] at h
    simp only [σ_eq]
    linear_combination h
  refine ⟨h11, h22, h21, h12, ?_⟩
  have h := ue x 2 2
  simp [h22, h12, h2, h0, σσ _ hF, σσ' _ hF] at h
  simp only [σ_eq]
  linear_combination h

include hF in
theorem unip_eq_rootGroup :
    unip K p f = rootGroup σ (unitaryInvolution_involutive hF) 3 (Pi.single 0 1) := by
  ext x
  rw [CFSG.LieType.Steinberg.mem_rootGroup_three]
  constructor
  · intro hx
    obtain ⟨h11, h22, h21, h12, hb⟩ := mx_of_mem_unip hF hx
    refine ⟨mx x 0 1, mx x 0 2, hb, ?_⟩
    rw [SUExtras.mat_apply]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [h11, h22, h21, h12, hx.1, hx.2.1, hx.2.2]
  · rintro ⟨a, b, -, hm⟩
    rw [SUExtras.mat_apply] at hm
    refine ⟨?_, ?_, ?_⟩ <;> simp [mx, hm]

include hF in
theorem card_unip : Nat.card (unip K p f) = (p ^ f) ^ 3 := by
  rw [unip_eq_rootGroup hF]
  exact CFSG.LieType.Steinberg.card_rootGroup_three hF

theorem unip_inf_torus : unip K p f ⊓ torus K p f = ⊥ := by
  rw [eq_bot_iff]
  rintro x ⟨hu, ht⟩
  rw [Subgroup.mem_bot]
  have h0 := hu.2.2
  have hb := unip_le_borel hu
  have h22 := borel_σ00_mul_22 hb
  rw [h0, map_one, one_mul] at h22
  have h3 := borel_00_11_22 hb
  rw [h0, h22, one_mul, mul_one] at h3
  apply mx_injective
  rw [mx_one]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [h0, h22, h3, ht 0 1 (by decide), ht 0 2 (by decide),
    ht 1 0 (by decide), ht 1 2 (by decide), ht 2 0 (by decide), ht 2 1 (by decide)]

include hF in
theorem unip_sup_torus : unip K p f ⊔ torus K p f = borel K p f := by
  refine le_antisymm (sup_le unip_le_borel torus_le_borel) fun x hx => ?_
  set t := borelChar ⟨x, hx⟩
  have hd : diagElt hF t ∈ borel K p f := torus_le_borel (diagElt_mem_torus hF t)
  have hu : x * (diagElt hF t)⁻¹ ∈ unip K p f := by
    have hm : x * (diagElt hF t)⁻¹ ∈ borel K p f := (borel K p f).mul_mem hx ((borel K p f).inv_mem hd)
    refine ⟨hm.1, hm.2, ?_⟩
    have := congrArg Units.val ((borelChar (K := K) (p := p) (f := f)).map_mul ⟨x, hx⟩
      ⟨_, (borel K p f).inv_mem hd⟩)
    have e1 : borelChar (⟨x, hx⟩ * ⟨_, (borel K p f).inv_mem hd⟩ : borel K p f) = 1 := by
      rw [map_mul, show (⟨_, (borel K p f).inv_mem hd⟩ : borel K p f) = (⟨_, hd⟩ : borel K p f)⁻¹
        from rfl, map_inv, borelChar_diagElt, mul_inv_cancel]
    exact congrArg Units.val e1
  have : x = (x * (diagElt hF t)⁻¹) * diagElt hF t := by group
  rw [this]
  exact Subgroup.mul_mem_sup hu (diagElt_mem_torus hF t)

theorem unip_normal_borel : ((unip K p f).subgroupOf (borel K p f)).Normal := by
  rw [unip_subgroupOf_eq_ker]
  exact MonoidHom.normal_ker _

include hF in
/-- `|B| = q³(q² - 1)`. -/
theorem card_borel : Nat.card (borel K p f) = (p ^ f) ^ 3 * ((p ^ f) ^ 2 - 1) := by
  have h1 := Subgroup.card_eq_card_quotient_mul_card_subgroup (borelChar (K := K) (p := p) (f := f)).ker
  rw [Nat.card_congr (QuotientGroup.quotientKerEquivOfSurjective _ (borelChar_surjective hF)).toEquiv,
    CFSG.ClassicalGroups.Unitary.card_units_of_card hF, ← unip_subgroupOf_eq_ker,
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe unip_le_borel).toEquiv, card_unip hF] at h1
  rw [h1, mul_comm]

/-! ### The stabilizer of the anisotropic line `⟨e₁⟩` -/

theorem stabMid_ne11 {x : SUJ K p f} (h1 : mx x 0 1 = 0) (h2 : mx x 2 1 = 0) : mx x 1 1 ≠ 0 := by
  intro h0
  have := det_mx x
  rw [det_three, h0, h1, h2] at this
  simp at this

theorem stabMid_entry10 {x : SUJ K p f} (h1 : mx x 0 1 = 0) (h2 : mx x 2 1 = 0) :
    mx x 1 0 = 0 := by
  have h := ue x 1 0
  rw [h1, h2] at h
  simp only [map_zero, zero_mul, zero_add, add_zero, rev1] at h
  simp only [show ((0 : Fin 3) = 1) ↔ False by decide, ite_false] at h
  rcases mul_eq_zero.mp h with h' | h'
  · exact absurd ((map_eq_zero_iff _ (RingEquiv.injective _)).mp h') (stabMid_ne11 h1 h2)
  · exact h'

theorem stabMid_entry12 {x : SUJ K p f} (h1 : mx x 0 1 = 0) (h2 : mx x 2 1 = 0) :
    mx x 1 2 = 0 := by
  have h := ue x 1 2
  rw [h1, h2] at h
  simp only [map_zero, zero_mul, zero_add, add_zero, rev1] at h
  simp only [show ((2 : Fin 3) = 1) ↔ False by decide, ite_false] at h
  rcases mul_eq_zero.mp h with h' | h'
  · exact absurd ((map_eq_zero_iff _ (RingEquiv.injective _)).mp h') (stabMid_ne11 h1 h2)
  · exact h'

variable (K p f) in
/-- The stabilizer of the anisotropic line `⟨e₁⟩` (block matrices `GU₂ × GU₁` of determinant `1`). -/
def stabMid : Subgroup (SUJ K p f) where
  carrier := {x | mx x 0 1 = 0 ∧ mx x 2 1 = 0}
  mul_mem' := by
    rintro x y ⟨hx1, hx2⟩ ⟨hy1, hy2⟩
    have hy3 := stabMid_entry10 hy1 hy2
    have hy4 := stabMid_entry12 hy1 hy2
    refine ⟨?_, ?_⟩ <;> rw [mx_mul_apply] <;> simp [hx1, hx2, hy1, hy2]
  one_mem' := by simp [mx_one]
  inv_mem' := by
    rintro x ⟨h1, h2⟩
    refine ⟨?_, ?_⟩ <;> rw [inv_entry] <;>
      simp [stabMid_entry10 h1 h2, stabMid_entry12 h1 h2]

theorem mem_stabMid {x : SUJ K p f} : x ∈ stabMid K p f ↔ mx x 0 1 = 0 ∧ mx x 2 1 = 0 := Iff.rfl

/-! ### The centre -/

include hF in
theorem center_le_torus (hq : p ^ f ≠ 2) : Subgroup.center (SUJ K p f) ≤ torus K p f := by
  intro x hx i j hij
  obtain ⟨c, hc⟩ := (mem_center_iff hF hq).1 hx
  simp only [mx, hc, Matrix.GeneralLinearGroup.coe_scalar, Matrix.scalar_apply,
    Matrix.diagonal_apply_ne _ hij]

include hF in
theorem center_le_borel (hq : p ^ f ≠ 2) : Subgroup.center (SUJ K p f) ≤ borel K p f :=
  (center_le_torus hF hq).trans torus_le_borel

include hF in
theorem center_le_stabMid (hq : p ^ f ≠ 2) : Subgroup.center (SUJ K p f) ≤ stabMid K p f :=
  fun x hx => ⟨center_le_torus hF hq hx 0 1 (by decide), center_le_torus hF hq hx 2 1 (by decide)⟩

include hF in
theorem unip_inf_center (hq : p ^ f ≠ 2) : unip K p f ⊓ Subgroup.center (SUJ K p f) = ⊥ := by
  rw [eq_bot_iff]
  rintro x ⟨hu, hz⟩
  exact unip_inf_torus.le ⟨hu, center_le_torus hF hq hz⟩

end CDCompact.SU3
