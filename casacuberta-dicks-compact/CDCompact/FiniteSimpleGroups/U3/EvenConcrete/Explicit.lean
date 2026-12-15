/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Frame
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.M2L
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Transport

/-!
# The explicit subgroups `M1`, `M2 = M2C × M2L`, `M3` of `U₃(2^k)` and their `U3EvenStd` clauses

In `G = PSUJ K 2 k` (`|K| = q²`, `q = 2^k ≥ 4`):
* `M1E = B Z/Z` (Borel), with `Q = unip`, `T₁ = torus` (`M1_Q`);
* `M2E = stabMid Z/Z` (stabilizer of `⟨e₁⟩`), `M2CE = m2c Z/Z`, `M2LE = m2l Z/Z ≅ PSL₂(q)`;
* `M3E = m3t Z/Z` (stabilizer of an orthonormal frame), `T₃ = d3t Z/Z`, `π = framePerm`;
* (C1) `M1_M2` and (C2) `M3_M2` with `g = 1`.
-/

open Subgroup (conjugateBy conjugateBy_one)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne
open scoped MatrixGroups

noncomputable section

namespace CDCompact.U3EvenConcrete

section General

variable {G H : Type} [Group G] [Group H]

/-- For `ker f ≤ A`, `f (A ⊓ B) = f A ⊓ f B`. -/
theorem map_inf_of_ker_le_left (f : G →* H) {A B : Subgroup G} (hA : f.ker ≤ A) :
    (A ⊓ B).map f = A.map f ⊓ B.map f := by
  refine le_antisymm (Subgroup.map_inf_le _ _ _) ?_
  rintro y ⟨⟨a, ha, rfl⟩, ⟨b, hb, hba⟩⟩
  have hk : a⁻¹ * b ∈ f.ker := by rw [MonoidHom.mem_ker, map_mul, map_inv, hba, inv_mul_cancel]
  have : b = a * (a⁻¹ * b) := by group
  refine ⟨b, ⟨?_, hb⟩, hba⟩
  rw [this]; exact A.mul_mem ha (hA hk)
end General

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

include hk in
theorem two_pow_ne_two : 2 ^ k ≠ 2 := by
  intro h
  have : 2 ^ 2 ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  omega


theorem proj_surjective : Function.Surjective (proj K 2 k) := QuotientGroup.mk'_surjective _

theorem ker_proj : (proj K 2 k).ker = Subgroup.center (SUJ K 2 k) := QuotientGroup.ker_mk' _

include hF hk in
/-- `|H Z/Z| · d = |H|` for `Z ≤ H`. -/
theorem card_map_proj' {H : Subgroup (SUJ K 2 k)} (hH : Subgroup.center (SUJ K 2 k) ≤ H) :
    Nat.card (H.map (proj K 2 k)) * u3d (2 ^ k) = Nat.card H :=
  card_map_proj hF (two_pow_ne_two hk) hH

/-! ### The explicit subgroups -/

variable (K k) in
abbrev M1E : Subgroup (PSUJ K 2 k) := (borel K 2 k).map (proj K 2 k)
variable (K k) in
abbrev M2E : Subgroup (PSUJ K 2 k) := (stabMid K 2 k).map (proj K 2 k)
variable (K k) in
abbrev M3E : Subgroup (PSUJ K 2 k) := (m3t K k hF).map (proj K 2 k)
variable (K k) in
abbrev M2CE : Subgroup (PSUJ K 2 k) := (m2c K k hF).map (proj K 2 k)
variable (K k) in
abbrev M2LE : Subgroup (PSUJ K 2 k) := (m2l K k).map (proj K 2 k)

include hF hk in
theorem center_le_m2c : Subgroup.center (SUJ K 2 k) ≤ m2c K k hF := by
  intro z hz
  have ht := center_le_torus hF (two_pow_ne_two hk) hz
  obtain ⟨c, hc⟩ := (mem_center_iff hF (two_pow_ne_two hk)).1 hz
  have hsc := (scalar_mem_SUJ_iff c).1 (hc ▸ z.2)
  rw [mem_m2c]
  refine ⟨Units.mk0 _ (torus_00_ne ht), ?_, (eq_diagElt_of_mem_torus hF ht).symm⟩
  apply Units.ext
  have : mx z 0 0 = c := by simp [mx, hc]
  simp only [Units.val_pow_eq_pow_val, Units.val_mk0, this, Units.val_one]
  rw [← Units.val_pow_eq_pow_val, hsc.2, Units.val_one]

include hF hk in
theorem m2l_inf_center : m2l K k ⊓ Subgroup.center (SUJ K 2 k) = ⊥ := by
  rw [eq_bot_iff]
  rintro x ⟨hl, hz⟩
  obtain ⟨c, hc⟩ := (mem_center_iff hF (two_pow_ne_two hk)).1 hz
  have h11 := hl.2.2
  have : mx x 1 1 = c := by simp [mx, hc]
  rw [this] at h11
  rw [Subgroup.mem_bot]
  apply mx_injective
  simp only [mx, hc, Matrix.GeneralLinearGroup.coe_scalar, h11, map_one]
  rfl

include hF hk in
theorem card_M1E : Nat.card (M1E K k) * u3d (2 ^ k) = (2 ^ k) ^ 3 * ((2 ^ k) ^ 2 - 1) := by
  rw [M1E, card_map_proj' hF hk (center_le_borel hF (two_pow_ne_two hk)), card_borel hF]

include hF hk in
theorem card_M2E : Nat.card (M2E K k) * u3d (2 ^ k) = 2 ^ k * ((2 ^ k) ^ 2 - 1) * (2 ^ k + 1) := by
  rw [M2E, card_map_proj' hF hk (center_le_stabMid hF (two_pow_ne_two hk)), card_stabMid hF,
    card_m2l' hF]
  ring

include hF hk in
theorem card_M3E : Nat.card (M3E K k hF) * u3d (2 ^ k) = 6 * (2 ^ k + 1) ^ 2 := by
  rw [M3E, card_map_proj' hF hk ((center_le_d3t hF (two_pow_ne_two hk)).trans (d3t_le_m3t hF)),
    card_m3t hF]

include hF hk in
theorem card_M2CE : Nat.card (M2CE K k hF) * u3d (2 ^ k) = 2 ^ k + 1 := by
  rw [M2CE, card_map_proj' hF hk (center_le_m2c hF hk), card_m2c hF]

theorem M2CE_le : M2CE K k hF ≤ M2E K k := Subgroup.map_mono (m2c_le_stabMid hF)

theorem M2LE_le : M2LE K k ≤ M2E K k := Subgroup.map_mono m2l_le_stabMid

include hF hk in
theorem M2CE_inf : M2CE K k hF ⊓ M2LE K k = ⊥ := by
  rw [M2CE, M2LE, ← map_inf_of_ker_le_left _ (by rw [ker_proj]; exact center_le_m2c hF hk),
    m2c_inf_m2l, Subgroup.map_bot]

theorem M2CE_sup : M2CE K k hF ⊔ M2LE K k = M2E K k := by
  rw [M2CE, M2LE, M2E, ← Subgroup.map_sup, m2c_sup_m2l]

theorem M2CE_comm : ∀ x ∈ M2CE K k hF, ∀ y ∈ M2LE K k, x * y = y * x := by
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  rw [← map_mul, ← map_mul, m2c_comm_m2l hF ha hb]

theorem M2CE_cyclic : IsCyclic (M2CE K k hF) := by
  have := m2c_isCyclic hF
  exact isCyclic_of_surjective ((proj K 2 k).subgroupMap (m2c K k hF)) (MonoidHom.subgroupMap_surjective _ _)

include hF hk in
theorem M2LE_iso : Nonempty (M2LE K k ≃* PSL(2, GaloisField 2 k)) := by
  have hinj : m2l K k ⊓ (proj K 2 k).ker = ⊥ := by rw [ker_proj]; exact m2l_inf_center hF hk
  let e : m2l K k ≃* M2LE K k := MulEquiv.ofBijective ((proj K 2 k).subgroupMap (m2l K k))
    ⟨fun x y hxy => by
      have h1 : proj K 2 k x = proj K 2 k y := congrArg Subtype.val hxy
      have h2 : (x : SUJ K 2 k)⁻¹ * y ∈ m2l K k ⊓ (proj K 2 k).ker :=
        ⟨(m2l K k).mul_mem ((m2l K k).inv_mem x.2) y.2,
          show _ ∈ (proj K 2 k).ker by rw [MonoidHom.mem_ker, map_mul, map_inv, h1, inv_mul_cancel]⟩
      rw [hinj, Subgroup.mem_bot, inv_mul_eq_one] at h2
      exact Subtype.ext h2, MonoidHom.subgroupMap_surjective _ _⟩
  exact ⟨e.symm.trans (m2lPSL hF)⟩

include hF hk in
theorem M1E_Q : ∃ Q T₁ : Subgroup (PSUJ K 2 k), Q ≤ M1E K k ∧ (Q.subgroupOf (M1E K k)).Normal ∧
    Nat.card Q = (2 ^ k) ^ 3 ∧ T₁ ≤ M1E K k ∧ IsCyclic T₁ ∧ Q ⊓ T₁ = ⊥ ∧ Q ⊔ T₁ = M1E K k := by
  have hq := two_pow_ne_two hk
  refine ⟨(unip K 2 k).map (proj K 2 k), (torus K 2 k).map (proj K 2 k), Subgroup.map_mono unip_le_borel, ?_, ?_,
    Subgroup.map_mono torus_le_borel, ?_, ?_, ?_⟩
  · constructor
    rintro ⟨n, hnM⟩ hn ⟨g, hgM⟩
    rw [Subgroup.mem_subgroupOf] at hn ⊢
    obtain ⟨u, hu, rfl⟩ := hn
    obtain ⟨b, hb, rfl⟩ := hgM
    have hc := (unip_normal_borel (K := K) (p := 2) (f := k)).conj_mem ⟨u, unip_le_borel hu⟩
      (by rwa [Subgroup.mem_subgroupOf]) ⟨b, hb⟩
    rw [Subgroup.mem_subgroupOf] at hc
    refine ⟨_, hc, ?_⟩
    show proj K 2 k (b * u * b⁻¹) = proj K 2 k b * proj K 2 k u * (proj K 2 k b)⁻¹
    rw [map_mul, map_mul, map_inv]
  · rw [card_map_of_inf_ker, card_unip hF]
    rw [ker_proj]; exact unip_inf_center hF hq
  · have := torus_isCyclic hF (K := K) (p := 2) (f := k)
    exact isCyclic_of_surjective ((proj K 2 k).subgroupMap (torus K 2 k)) (MonoidHom.subgroupMap_surjective _ _)
  · rw [inf_comm, ← map_inf_of_ker_le_left (proj K 2 k) (by rw [ker_proj]; exact center_le_torus hF hq),
      inf_comm, unip_inf_torus, Subgroup.map_bot]
  · rw [← Subgroup.map_sup, unip_sup_torus hF]

include hF hk in
theorem M3E_T : ∃ T₃ : Subgroup (PSUJ K 2 k), T₃ ≤ M3E K k hF ∧
    (T₃.subgroupOf (M3E K k hF)).Normal ∧ (∀ a ∈ T₃, ∀ b ∈ T₃, a * b = b * a) ∧
    Nat.card T₃ * u3d (2 ^ k) = (2 ^ k + 1) ^ 2 ∧
    ∃ ρ : M3E K k hF →* Equiv.Perm (Fin 3), Function.Surjective ρ ∧
      ρ.ker = T₃.subgroupOf (M3E K k hF) := by
  have hq := two_pow_ne_two hk
  have hZ : Subgroup.center (SUJ K 2 k) ≤ m3t K k hF := (center_le_d3t hF hq).trans (d3t_le_m3t hF)
  have hZρ : (Subgroup.center (SUJ K 2 k)).subgroupOf (m3t K k hF) ≤ (framePerm hF).ker := by
    intro x hx
    rw [Subgroup.mem_subgroupOf] at hx
    rw [framePerm_ker, Subgroup.mem_subgroupOf]
    exact center_le_d3t hF hq hx
  let ρ := descend (Subgroup.center (SUJ K 2 k)) (m3t K k hF) (framePerm hF) hZρ
  have hρ : Function.Surjective ρ := descend_surjective _ _ _ _ (framePerm_surjective hF)
  let T₃ := (d3t K k hF).map (proj K 2 k)
  have hker : ρ.ker = T₃.subgroupOf (M3E K k hF) := by
    ext y
    obtain ⟨h, rfl⟩ := exists_subgroupMap_eq (Subgroup.center (SUJ K 2 k)) (m3t K k hF) y
    rw [MonoidHom.mem_ker, descend_apply, ← MonoidHom.mem_ker, framePerm_ker,
      Subgroup.mem_subgroupOf, Subgroup.mem_subgroupOf]
    constructor
    · intro hd; exact ⟨h, hd, rfl⟩
    · rintro ⟨d, hd, hde⟩
      have : (d : SUJ K 2 k)⁻¹ * h ∈ Subgroup.center (SUJ K 2 k) := by
        rw [← ker_proj, MonoidHom.mem_ker, map_mul, map_inv, inv_mul_eq_one]
        exact hde
      have e : (h : SUJ K 2 k) = d * (d⁻¹ * h) := by group
      rw [e]
      exact (d3t K k hF).mul_mem hd (center_le_d3t hF hq this)
  refine ⟨T₃, Subgroup.map_mono (d3t_le_m3t hF), hker ▸ ρ.normal_ker, ?_, ?_, ρ, hρ, hker⟩
  · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    rw [← map_mul, ← map_mul]
    congr 1
    rw [SetLike.mem_coe, mem_d3t] at ha hb
    apply (frameΦ hF).injective
    rw [map_mul, map_mul]
    apply um_injective
    rw [um_mul, um_mul]
    ext i j
    rw [Matrix.mul_apply, Matrix.mul_apply,
      Finset.sum_eq_single i (fun m _ hm => by rw [ha i m (Ne.symm hm), zero_mul]) (by simp),
      Finset.sum_eq_single i (fun m _ hm => by rw [hb i m (Ne.symm hm), zero_mul]) (by simp)]
    by_cases hij : i = j
    · subst hij; ring
    · rw [ha i j hij, hb i j hij, mul_zero, mul_zero]
  · rw [card_map_proj' hF hk (center_le_d3t hF hq), card_d3t hF]

include hF hk in
theorem M1E_M2E : ∃ g : PSUJ K 2 k, M2CE K k hF ≤ conjugateBy g (M1E K k) ∧
    Nat.card ↥(M2LE K k ⊓ conjugateBy g (M1E K k)) = 2 ^ k * (2 ^ k - 1) := by
  refine ⟨1, ?_, ?_⟩
  · rw [conjugateBy_one]
    exact Subgroup.map_mono ((m2c_le_torus hF).trans torus_le_borel)
  · have hq := two_pow_ne_two hk
    rw [conjugateBy_one, M2LE, M1E, inf_comm,
      ← map_inf_of_ker_le_left (proj K 2 k) (by rw [ker_proj]; exact center_le_borel hF hq), inf_comm,
      card_map_of_inf_ker, card_m2l_inf_borel' hF]
    rw [ker_proj, eq_bot_iff]
    rintro x ⟨⟨hl, -⟩, hz⟩
    rw [← m2l_inf_center hF hk]
    exact ⟨hl, hz⟩

include hF hk in
theorem M3E_M2E : ∃ g : PSUJ K 2 k,
    Nat.card ↥(M3E K k hF ⊓ conjugateBy g (M2E K k)) * u3d (2 ^ k) = 2 * (2 ^ k + 1) ^ 2 := by
  have hq := two_pow_ne_two hk
  refine ⟨1, ?_⟩
  have hZ : Subgroup.center (SUJ K 2 k) ≤ m3t K k hF := (center_le_d3t hF hq).trans (d3t_le_m3t hF)
  rw [conjugateBy_one, M3E, M2E, ← map_inf_of_ker_le_left _ (by rw [ker_proj]; exact hZ),
    card_map_proj' hF hk (le_inf hZ (center_le_stabMid hF hq)), card_m3t_inf_stabMid hF]

end CDCompact.U3EvenConcrete
