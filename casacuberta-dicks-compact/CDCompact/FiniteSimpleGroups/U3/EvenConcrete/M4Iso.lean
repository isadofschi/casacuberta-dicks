/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.M4Def

/-!
# `M4_iso` and `M4_pgu`: `subSU j Z/Z ≅ PSU₃(2^j) ≅ U₃(2^j)`
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne

noncomputable section

namespace CDCompact.U3EvenConcrete

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2)
variable {j : ℕ} (hj : j ∣ k) (hodd : Odd (k / j))

/-- The embedding maps centre onto centre. -/
theorem embSU_mem_center_iff (hq : 2 ^ k ≠ 2) (hq₀ : 2 ^ j ≠ 2) (A : SUJ (fixF K (2 * j)) 2 j) :
    embSU hF hj hodd A ∈ Subgroup.center (SUJ K 2 k) ↔
      A ∈ Subgroup.center (SUJ (fixF K (2 * j)) 2 j) := by
  have hF₀ := card_F0 hF hj
  rw [mem_center_iff hF hq, mem_center_iff hF₀ hq₀]
  constructor
  · rintro ⟨c, hc⟩
    have h00 : (c : K) = ((mx A 0 0 : fixF K (2 * j)) : K) := by
      have := congrArg (fun M : GL (Fin 3) K => (M : Matrix (Fin 3) (Fin 3) K) 0 0) hc
      simpa [mx_embSU] using this.symm
    have hne : mx A 0 0 ≠ 0 := by
      intro h0
      rw [h0] at h00
      exact c.ne_zero (by simpa using h00)
    refine ⟨Units.mk0 _ hne, ?_⟩
    apply Units.ext
    ext a b
    have := congrArg (fun M : GL (Fin 3) K => (M : Matrix (Fin 3) (Fin 3) K) a b) hc
    rw [show ((A : GL (Fin 3) (fixF K (2 * j))) : Matrix (Fin 3) (Fin 3) (fixF K (2 * j))) a b =
      mx A a b from rfl, ← mx_embSU hF hj hodd]
    rw [show mx (embSU hF hj hodd A) a b = ((embSU hF hj hodd A : GL (Fin 3) K) :
      Matrix (Fin 3) (Fin 3) K) a b from rfl, this]
    simp only [Matrix.GeneralLinearGroup.coe_scalar, Matrix.scalar_apply, Matrix.diagonal_apply,
      Units.val_mk0]
    split_ifs <;> simp [h00]
  · rintro ⟨c, hc⟩
    refine ⟨Units.map (fixF K (2 * j)).subtype.toMonoidHom c, ?_⟩
    apply Units.ext
    ext a b
    show mx (embSU hF hj hodd A) a b = _
    rw [mx_embSU]
    have := congrArg (fun M : GL (Fin 3) (fixF K (2 * j)) =>
      (M : Matrix (Fin 3) (Fin 3) (fixF K (2 * j))) a b) hc
    rw [show mx A a b = ((A : GL (Fin 3) (fixF K (2 * j))) :
      Matrix (Fin 3) (Fin 3) (fixF K (2 * j))) a b from rfl, this]
    simp only [Matrix.GeneralLinearGroup.coe_scalar, Matrix.scalar_apply, Matrix.diagonal_apply]
    split_ifs <;> simp

/-- `subSU j Z/Z ≃* PSU₃(F₀)`. -/
def subSUQuot (hq : 2 ^ k ≠ 2) (hq₀ : 2 ^ j ≠ 2) :
    ((subSU K hF hj hodd).map (proj K 2 k)) ≃* PSUJ (fixF K (2 * j)) 2 j := by
  let e1 := (QuotientGroup.quotientKerEquivOfSurjective _
    (MonoidHom.subgroupMap_surjective (proj K 2 k) (subSU K hF hj hodd))).symm
  let e2 : SUJ (fixF K (2 * j)) 2 j ≃* subSU K hF hj hodd :=
    MonoidHom.ofInjective (embSU_injective hF hj hodd)
  have hc : (Subgroup.center (SUJ (fixF K (2 * j)) 2 j)).map e2.toMonoidHom =
      ((proj K 2 k).subgroupMap (subSU K hF hj hodd)).ker := by
    rw [ker_subgroupMap_mk]
    ext y
    obtain ⟨A, rfl⟩ := e2.surjective y
    rw [Subgroup.mem_map_equiv, MulEquiv.symm_apply_apply, Subgroup.mem_subgroupOf]
    exact (embSU_mem_center_iff hF hj hodd hq hq₀ A).symm
  exact e1.trans (QuotientGroup.congr _ _ e2 hc).symm

end CDCompact.U3EvenConcrete
