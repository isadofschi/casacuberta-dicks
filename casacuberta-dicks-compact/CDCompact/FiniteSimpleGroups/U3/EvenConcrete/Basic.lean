/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.SU3.Borel
import CFSG.LocalAnalysis.ComponentInitial.FieldUnitaryNorm

/-!
# `U₃(2^k)`: the Borel subgroup `M1` and the stabilizer `M2` of an anisotropic line

`K` is a finite field of characteristic `2` with `|K| = q²`, `q = 2^k`, and `SUJ K 2 k` the antidiagonal
model of `SU₃(q)` (`Shared/GroupTheory/SU3`). We build, inside `SUJ`:

* `m2c`: `diag(c, c⁻², c)`, `c^{q+1} = 1` (cyclic of order `q + 1`, `≅ μ_{q+1}`);
* `m2l`: the block matrices `!![a, 0, b; 0, 1, 0; c, 0, d]` of `SUJ` (`≅ SL₂(q)`, `M2L.lean`);
* `stabMid = m2c × m2l` (`m2c_sup_m2l`, `m2c_inf_m2l`, `m2c_comm_m2l`) — this uses that `q + 1` is odd;
* `card_stabMid`: `|stabMid| = (q+1) |m2l|` (via the character `x ↦ x₁₁`).
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3

noncomputable section

namespace CDCompact.U3EvenConcrete

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}

local notation "σ" => unitaryInvolution K 2 k

omit [Finite K] in
theorem two_eq_zero' : (2 : K) = 0 := CharTwo.two_eq_zero

theorem σ_pow (c : K) : σ c = c ^ 2 ^ k := unitaryInvolution_apply K 2 k c

/-- In characteristic `2`, `x² = 1 → x = 1`. -/
theorem eq_one_of_sq_eq_one {c : K} (h : c ^ 2 = 1) : c = 1 := by
  have : (c - 1) ^ 2 = 0 := by
    have h2 : (2 : K) = 0 := two_eq_zero'
    linear_combination h - (c - 1) * h2
  exact sub_eq_zero.mp (pow_eq_zero_iff (by norm_num) |>.mp this)

variable (hF : Nat.card K = (2 ^ k) ^ 2)

include hF in
theorem unitaryFieldData (hk : 1 ≤ k) :
    CFSG.LocalAnalysis.ComponentInitial.UnitaryFieldData 2 k K :=
  ⟨Nat.prime_two, hk, by rw [hF, ← pow_mul, mul_comm]⟩

include hF in
theorem one_le_k : 1 ≤ k := by
  rcases Nat.eq_zero_or_pos k with h | h
  · subst h
    have := Finite.one_lt_card (α := K)
    rw [hF] at this
    norm_num at this
  · exact h

include hF in
/-- `μ_{q+1}` has `q + 1` elements. -/
theorem card_rootsOfUnity : Nat.card (rootsOfUnity (2 ^ k + 1) K) = 2 ^ k + 1 := by
  have h := unitaryFieldData hF (one_le_k hF)
  rw [← CFSG.LocalAnalysis.ComponentInitial.UnitaryFieldData.ker_normUnits h]
  exact (CFSG.LocalAnalysis.ComponentInitial.UnitaryFieldData.card_ker_normUnits_and_surjective h).1

/-- `σ c = c⁻¹` for `c ∈ μ_{q+1}`. -/
theorem σ_eq_inv {c : K} (hc : c ^ (2 ^ k + 1) = 1) : σ c = c⁻¹ := by
  have hc0 : c ≠ 0 := by rintro rfl; simp at hc
  rw [σ_pow]
  exact eq_inv_of_mul_eq_one_left (by rw [← pow_succ, hc])

/-- The square root `c = λ^{-(q+2)/2}` of `λ⁻¹` in `μ_{q+1}` (`q + 1` odd). -/
theorem exists_sq_eq_inv (hk : 1 ≤ k) {l : K} (hl : l ^ (2 ^ k + 1) = 1) :
    ∃ c : K, c ^ (2 ^ k + 1) = 1 ∧ c ^ 2 * l = 1 := by
  have hl0 : l ≠ 0 := by rintro rfl; simp at hl
  refine ⟨l⁻¹ ^ (2 ^ (k - 1) + 1), ?_, ?_⟩
  · rw [← pow_mul, mul_comm, pow_mul, inv_pow, hl, inv_one, one_pow]
  · have h2 : (2 ^ (k - 1) + 1) * 2 = (2 ^ k + 1) + 1 := by
      rw [add_mul, ← pow_succ, Nat.sub_add_cancel hk]
    rw [← pow_mul, h2, pow_succ, inv_pow, hl, inv_one, one_mul, inv_mul_cancel₀ hl0]

/-! ### `m2c` -/

variable (K k) in
/-- `M2C~ = {diag(c, c⁻², c) : c^{q+1} = 1}` (the centre of the stabilizer of `⟨e₁⟩`). -/
def m2c : Subgroup (SUJ K 2 k) :=
  ((rootsOfUnity (2 ^ k + 1) K).map (torusEquiv hF).symm.toMonoidHom).map (torus K 2 k).subtype

theorem mem_m2c {x : SUJ K 2 k} :
    x ∈ m2c K k hF ↔ ∃ c : Kˣ, c ^ (2 ^ k + 1) = 1 ∧ diagElt hF c = x := by
  constructor
  · rintro ⟨y, ⟨c, hc, rfl⟩, rfl⟩
    exact ⟨c, hc, (torusEquiv_symm_apply hF c).symm⟩
  · rintro ⟨c, hc, rfl⟩
    exact ⟨_, ⟨c, hc, rfl⟩, torusEquiv_symm_apply hF c⟩

theorem card_m2c : Nat.card (m2c K k hF) = 2 ^ k + 1 := by
  rw [m2c, Subgroup.card_map_of_injective (Subgroup.subtype_injective _),
    Subgroup.card_map_of_injective (torusEquiv hF).symm.injective, card_rootsOfUnity hF]

theorem m2c_isCyclic : IsCyclic (m2c K k hF) := by
  have : IsCyclic (rootsOfUnity (2 ^ k + 1) K) := inferInstance
  rw [m2c, Subgroup.map_map]
  exact isCyclic_of_surjective (MonoidHom.subgroupMap _ _) (MonoidHom.subgroupMap_surjective _ _)

theorem m2c_le_torus : m2c K k hF ≤ torus K 2 k := by
  rintro x ⟨y, -, rfl⟩
  exact y.2

theorem mx_diagElt_of_root {c : Kˣ} (hc : c ^ (2 ^ k + 1) = 1) :
    mx (diagElt hF c) = Matrix.diagonal ![(c : K), (c : K)⁻¹ ^ 2, (c : K)] := by
  have hc' : (c : K) ^ (2 ^ k + 1) = 1 := by rw [← Units.val_pow_eq_pow_val, hc, Units.val_one]
  rw [mx_diagElt, σ_eq_inv hc', inv_inv]
  congr 1
  ext i
  fin_cases i <;> simp [div_eq_mul_inv, sq]

/-! ### `m2l` -/

variable (K k) in
/-- `M2L~`: the elements of `SUJ` fixing `e₁` (block matrices `!![a, 0, b; 0, 1, 0; c, 0, d]`). -/
def m2l : Subgroup (SUJ K 2 k) where
  carrier := {x | mx x 0 1 = 0 ∧ mx x 2 1 = 0 ∧ mx x 1 1 = 1}
  mul_mem' := by
    rintro x y ⟨hx1, hx2, hx3⟩ ⟨hy1, hy2, hy3⟩
    have := (stabMid K 2 k).mul_mem (x := x) (y := y) ⟨hx1, hx2⟩ ⟨hy1, hy2⟩
    refine ⟨this.1, this.2, ?_⟩
    rw [mx_mul_apply, stabMid_entry10 hx1 hx2, stabMid_entry12 hx1 hx2, hx3, hy3]
    ring
  one_mem' := by simp [mx_one]
  inv_mem' := by
    rintro x ⟨h1, h2, h3⟩
    have := (stabMid K 2 k).inv_mem (x := x) ⟨h1, h2⟩
    refine ⟨this.1, this.2, ?_⟩
    rw [inv_entry, rev1, h3, map_one]

theorem mem_m2l {x : SUJ K 2 k} :
    x ∈ m2l K k ↔ mx x 0 1 = 0 ∧ mx x 2 1 = 0 ∧ mx x 1 1 = 1 := Iff.rfl

theorem m2l_le_stabMid : m2l K k ≤ stabMid K 2 k := fun _ hx => ⟨hx.1, hx.2.1⟩

theorem m2c_le_stabMid : m2c K k hF ≤ stabMid K 2 k := fun _ hx =>
  ⟨m2c_le_torus hF hx 0 1 (by decide), m2c_le_torus hF hx 2 1 (by decide)⟩

/-- The character `x ↦ x₁₁` of `stabMid`. -/
def midChar : stabMid K 2 k →* Kˣ where
  toFun x := Units.mk0 (mx x.1 1 1) (stabMid_ne11 x.2.1 x.2.2)
  map_one' := Units.ext (by simp [mx_one])
  map_mul' x y := Units.ext (by
    simp only [Subgroup.coe_mul, Units.val_mk0, Units.val_mul, mx_mul_apply,
      stabMid_entry10 x.2.1 x.2.2, stabMid_entry12 x.2.1 x.2.2]
    ring)

theorem midChar_apply (x : stabMid K 2 k) : (midChar x : K) = mx x.1 1 1 := rfl

theorem m2l_subgroupOf_eq_ker :
    (m2l K k).subgroupOf (stabMid K 2 k) = (midChar (K := K) (k := k)).ker := by
  ext x
  rw [Subgroup.mem_subgroupOf, MonoidHom.mem_ker, Units.ext_iff, midChar_apply, Units.val_one]
  exact ⟨fun h => h.2.2, fun h => ⟨x.2.1, x.2.2, h⟩⟩

theorem exists_m2c_mid {u : Kˣ} (hu : u ∈ rootsOfUnity (2 ^ k + 1) K) :
    ∃ m ∈ m2c K k hF, mx m 1 1 = u := by
  rw [mem_rootsOfUnity] at hu
  have hu' : (u : K) ^ (2 ^ k + 1) = 1 := by rw [← Units.val_pow_eq_pow_val, hu, Units.val_one]
  obtain ⟨c, hc, hcl⟩ := exists_sq_eq_inv (one_le_k hF) hu'
  have hc0 : c ≠ 0 := by rintro rfl; simp at hc
  set cu := Units.mk0 c hc0
  have hcu : cu ^ (2 ^ k + 1) = 1 := Units.ext (by simp [cu, hc])
  refine ⟨_, (mem_m2c hF).2 ⟨cu, hcu, rfl⟩, ?_⟩
  rw [mx_diagElt_of_root hF hcu]
  simp only [Matrix.diagonal_apply_eq, Matrix.cons_val_one, Matrix.cons_val_zero, cu,
    Units.val_mk0, inv_pow]
  rw [inv_eq_iff_eq_inv]
  exact eq_inv_of_mul_eq_one_left hcl

include hF in
theorem midChar_range : (midChar (K := K) (k := k)).range = rootsOfUnity (2 ^ k + 1) K := by
  ext u
  constructor
  · rintro ⟨x, rfl⟩
    rw [mem_rootsOfUnity']
    have h := ue x.1 1 1
    rw [x.2.1, x.2.2] at h
    simp only [map_zero, zero_mul, zero_add, add_zero, rev1, ite_true] at h
    rw [midChar_apply, pow_succ, ← σ_pow]
    linear_combination h
  · intro hu
    obtain ⟨m, hm, hmu⟩ := exists_m2c_mid hF hu
    exact ⟨⟨m, m2c_le_stabMid hF hm⟩, Units.ext (by rw [midChar_apply, hmu])⟩
include hF in
/-- `|stabMid| = (q + 1) |m2l|`. -/
theorem card_stabMid : Nat.card (stabMid K 2 k) = (2 ^ k + 1) * Nat.card (m2l K k) := by
  have h1 := Subgroup.card_eq_card_quotient_mul_card_subgroup (midChar (K := K) (k := k)).ker
  rw [Nat.card_congr (QuotientGroup.quotientKerEquivRange _).toEquiv, midChar_range hF,
    card_rootsOfUnity hF, ← m2l_subgroupOf_eq_ker,
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe m2l_le_stabMid).toEquiv] at h1
  exact h1

theorem m2c_inf_m2l : m2c K k hF ⊓ m2l K k = ⊥ := by
  rw [eq_bot_iff]
  rintro x ⟨hc, hl⟩
  obtain ⟨c, hc1, rfl⟩ := (mem_m2c hF).1 hc
  have h11 := hl.2.2
  rw [mx_diagElt_of_root hF hc1] at h11
  simp only [Matrix.diagonal_apply_eq, Matrix.cons_val_one, Matrix.cons_val_zero, inv_pow,
    inv_eq_one] at h11
  have hc' : c = 1 := Units.ext (eq_one_of_sq_eq_one h11)
  subst hc'
  rw [Subgroup.mem_bot]
  apply mx_injective
  rw [mx_diagElt_of_root hF hc1, mx_one]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.one_apply]

theorem m2c_sup_m2l : m2c K k hF ⊔ m2l K k = stabMid K 2 k := by
  refine le_antisymm (sup_le (m2c_le_stabMid hF) m2l_le_stabMid) fun x hx => ?_
  have hu : midChar ⟨x, hx⟩ ∈ rootsOfUnity (2 ^ k + 1) K := by
    rw [← midChar_range hF]; exact ⟨_, rfl⟩
  obtain ⟨m, hm, hmu⟩ := exists_m2c_mid hF hu
  have hms := m2c_le_stabMid hF hm
  have hl : m⁻¹ * x ∈ m2l K k := by
    have hmem : m⁻¹ * x ∈ stabMid K 2 k := (stabMid K 2 k).mul_mem ((stabMid K 2 k).inv_mem hms) hx
    have : (⟨m⁻¹ * x, hmem⟩ : stabMid K 2 k) ∈ (midChar (K := K) (k := k)).ker := by
      rw [MonoidHom.mem_ker, show (⟨m⁻¹ * x, hmem⟩ : stabMid K 2 k) =
        (⟨m, hms⟩ : stabMid K 2 k)⁻¹ * ⟨x, hx⟩ from rfl, map_mul, map_inv, inv_mul_eq_one]
      exact Units.ext (by rw [midChar_apply ⟨m, hms⟩]; exact hmu)
    rw [← m2l_subgroupOf_eq_ker] at this
    exact this
  have : x = m * (m⁻¹ * x) := by group
  rw [this]
  exact Subgroup.mul_mem_sup hm hl
theorem m2c_comm_m2l {x y : SUJ K 2 k} (hx : x ∈ m2c K k hF) (hy : y ∈ m2l K k) :
    x * y = y * x := by
  obtain ⟨c, hc1, rfl⟩ := (mem_m2c hF).1 hx
  apply mx_injective
  rw [mx_mul, mx_mul, mx_diagElt_of_root hF hc1]
  have h10 := stabMid_entry10 hy.1 hy.2.1
  have h12 := stabMid_entry12 hy.1 hy.2.1
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_three, hy.1, hy.2.1, hy.2.2, h10, h12, mul_comm]

end CDCompact.U3EvenConcrete
