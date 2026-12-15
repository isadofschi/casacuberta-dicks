/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Geo.Bruhat
import CDCompact.Shared.GroupTheory.Subgroup.Normalizer

/-!
# (H1) step 9: `⟨Q, J⟩ · Z = SU₃(q)`

`M = ⟨unip, wJ⟩`. Then:
* `diagElt b ∈ M` for `b ∈ F_q^×` (`σ b = b`): `diag(b, 1, b⁻¹) = t(b) · (J t(b⁻¹) J) · t(b) · J`;
* for `t ∈ T`, `t J t⁻¹ J = diag(N t, 1, (N t)⁻¹) ∈ M`, so `T` normalizes `M`;
* by Bruhat (`G̃ = B ∪ QJB`, `B = QT`) `M` is normal, and it is not central (`Q ∩ Z = 1`), so by
  simplicity of `PSU₃(q)` (`q ≠ 2`) `M · Z = SU₃(q)` (`closure_unip_wJ_sup_center`).
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2)

local notation "σ" => unitaryInvolution K 2 k

variable (K k) in
/-- `⟨Q, J⟩ ≤ SU₃(q)`. -/
def genQJ : Subgroup (SUJ K 2 k) :=
  Subgroup.closure ((unip K 2 k : Set (SUJ K 2 k)) ∪ {wJ K k})

theorem unip_le_genQJ : unip K 2 k ≤ genQJ K k :=
  fun _ hx => Subgroup.subset_closure (Or.inl hx)

theorem wJ_mem_genQJ : wJ K k ∈ genQJ K k := Subgroup.subset_closure (Or.inr rfl)

include hF in
/-- `diag(b, 1, b⁻¹) ∈ ⟨Q, J⟩` for `b ∈ F_q^×`. -/
theorem diagElt_mem_genQJ {b : K} (hb : b ≠ 0) (hσ : σ b = b) :
    diagElt hF (Units.mk0 b hb) ∈ genQJ K k := by
  have hσi : σ b⁻¹ = b⁻¹ := by rw [map_inv₀, hσ]
  have h1 : b + σ b + σ 0 * 0 = 0 := by rw [hσ, mul_zero, add_zero]; exact CharTwo.add_self_eq_zero b
  have h2 : b⁻¹ + σ b⁻¹ + σ 0 * 0 = 0 := by
    rw [hσi, mul_zero, add_zero]; exact CharTwo.add_self_eq_zero _
  have e : diagElt hF (Units.mk0 b hb) =
      uElt hF h1 * (wJ K k * uElt hF h2 * wJ K k) * uElt hF h1 * wJ K k := by
    apply mx_injective
    rw [mx_diagElt, mx_mul, mx_mul, mx_mul, mx_mul, mx_mul, mx_uElt, mx_uElt, mx_wJ]
    simp only [Units.val_mk0, hσ]
    ext i j
    simp only [Matrix.mul_apply, Fin.sum_univ_three]
    fin_cases i <;> fin_cases j <;> simp [uMat, wMat, hb, one_add_one_eq_two, CharTwo.two_eq_zero]
  rw [e]
  refine Subgroup.mul_mem _ (Subgroup.mul_mem _ (Subgroup.mul_mem _ ?_ ?_) ?_) wJ_mem_genQJ
  · exact unip_le_genQJ (uElt_mem_unip hF h1)
  · exact Subgroup.mul_mem _ (Subgroup.mul_mem _ wJ_mem_genQJ
      (unip_le_genQJ (uElt_mem_unip hF h2))) wJ_mem_genQJ
  · exact unip_le_genQJ (uElt_mem_unip hF h1)

include hF in
/-- For `t ∈ T`: `t J t⁻¹ J ∈ ⟨Q, J⟩`. -/
theorem torus_conj_wJ_mem {t : SUJ K 2 k} (ht : t ∈ torus K 2 k) :
    t * wJ K k * t⁻¹ * wJ K k ∈ genQJ K k := by
  obtain ⟨l, rfl⟩ : ∃ l : Kˣ, t = diagElt hF l :=
    ⟨torusEquiv hF ⟨t, ht⟩, by rw [← torusEquiv_symm_apply, MulEquiv.symm_apply_apply]⟩
  have hl : (l : K) ≠ 0 := l.ne_zero
  have hσl : σ (l : K) ≠ 0 := (map_ne_zero σ).2 hl
  have hN : (l : K) * σ l ≠ 0 := mul_ne_zero hl hσl
  have hNσ : σ ((l : K) * σ l) = (l : K) * σ l := by
    rw [map_mul, σσ _ hF, mul_comm]
  have e : diagElt hF l * wJ K k * (diagElt hF l)⁻¹ * wJ K k =
      diagElt hF (Units.mk0 _ hN) := by
    rw [← diagElt_inv]
    apply mx_injective
    rw [mx_mul, mx_mul, mx_mul, mx_diagElt, mx_diagElt, mx_diagElt, mx_wJ]
    simp only [Units.val_mk0, Units.val_inv_eq_inv_val, map_inv₀, hNσ]
    ext i j
    simp only [Matrix.mul_apply, Fin.sum_univ_three]
    fin_cases i <;> fin_cases j <;> simp [wMat] <;> field_simp
  rw [e]
  exact diagElt_mem_genQJ hF hN hNσ

theorem wJ_inv' : (wJ K k)⁻¹ = wJ K k := wJ_inv

include hF in
/-- `T` normalizes `⟨Q, J⟩`. -/
theorem conj_torus_mem {t : SUJ K 2 k} (ht : t ∈ torus K 2 k) {m : SUJ K 2 k}
    (hm : m ∈ genQJ K k) : t * m * t⁻¹ ∈ genQJ K k := by
  have hle : genQJ K k ≤ (genQJ K k).comap (MulAut.conj t).toMonoidHom := by
    refine (Subgroup.closure_le _).2 ?_
    rintro s (hs | rfl)
    · show t * s * t⁻¹ ∈ genQJ K k
      apply unip_le_genQJ
      have hn := unip_normal_borel (K := K) (p := 2) (f := k)
      have := hn.conj_mem ⟨s, unip_le_borel hs⟩ (by rwa [Subgroup.mem_subgroupOf])
        ⟨t, torus_le_borel ht⟩
      rwa [Subgroup.mem_subgroupOf] at this
    · show t * wJ K k * t⁻¹ ∈ genQJ K k
      have e : t * wJ K k * t⁻¹ = (t * wJ K k * t⁻¹ * wJ K k) * wJ K k := by
        rw [mul_assoc (t * wJ K k * t⁻¹) (wJ K k) (wJ K k), wJ_mul_self, mul_one]
      rw [e]
      exact Subgroup.mul_mem _ (torus_conj_wJ_mem hF ht) wJ_mem_genQJ
  exact hle hm

include hF in
theorem genQJ_normal : (genQJ K k).Normal := by
  have hB : borel K 2 k ≤ Subgroup.normalizer (genQJ K k : Set (SUJ K 2 k)) := by
    rw [← unip_sup_torus hF]
    exact sup_le (fun u hu => Subgroup.le_normalizer (unip_le_genQJ hu))
      (fun t ht => Subgroup.mem_normalizer_of_forall_conj_mem fun m hm => conj_torus_mem hF ht hm)
  rw [← Subgroup.normalizer_eq_top_iff, eq_top_iff]
  intro g _
  by_cases hg : g ∈ borel K 2 k
  · exact hB hg
  · obtain ⟨u, hu, b, hb, rfl⟩ := bruhat hF hg
    exact Subgroup.mul_mem _ (Subgroup.mul_mem _ (Subgroup.le_normalizer (unip_le_genQJ hu))
      (Subgroup.le_normalizer wJ_mem_genQJ)) (hB hb)

include hF in
/-- **Step 9 (generation).** `⟨Q, J⟩ · Z = SU₃(q)` for `q = 2^k ≠ 2`. -/
theorem genQJ_sup_center (hk : 2 ≤ k) : genQJ K k ⊔ Subgroup.center (SUJ K 2 k) = ⊤ := by
  have hq := two_pow_ne_two hk
  have := genQJ_normal hF
  have := isSimpleGroup_PSUJ hF hq
  have hn : ((genQJ K k).map (proj K 2 k)).Normal :=
    Subgroup.Normal.map inferInstance _ (proj_surjective (K := K) (k := k))
  rcases hn.eq_bot_or_eq_top with h | h
  · exfalso
    rw [Subgroup.map_eq_bot_iff, ker_proj] at h
    have hu : unip K 2 k = ⊥ := by
      rw [eq_bot_iff, ← unip_inf_center hF hq]
      exact le_inf le_rfl (unip_le_genQJ.trans h)
    have hc := card_unip (K := K) (p := 2) (f := k) hF
    rw [hu, Subgroup.card_bot] at hc
    have : 1 < (2 ^ k) ^ 3 := Nat.one_lt_pow (by norm_num) (Nat.one_lt_two_pow (by omega))
    omega
  · rw [eq_top_iff]
    intro x _
    have hx : proj K 2 k x ∈ (genQJ K k).map (proj K 2 k) := h ▸ Subgroup.mem_top _
    obtain ⟨m, hm, hmx⟩ := hx
    have hz : m⁻¹ * x ∈ Subgroup.center (SUJ K 2 k) := by
      rw [← ker_proj, MonoidHom.mem_ker, map_mul, map_inv, hmx, inv_mul_cancel]
    rw [show x = m * (m⁻¹ * x) by group]
    exact Subgroup.mul_mem_sup hm hz

end CDCompact.HartleyCover
