/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.M4Iso
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.M4Incl

/-!
# `M4_iso` and `M4_pgu` for the subfield normalizers

The model is `PSUJ K 2 k` (`≅ U₃(2^k)`, `Shared/GroupTheory/SU3`) with the explicit subgroups
`M1E` (Borel), `M2E = M2CE × M2LE` (stabilizer of the anisotropic line `⟨e₁⟩`), `M3E` (stabilizer of
an orthonormal frame), `M4E j` (`N(SU₃(2^j))`, `k/j` an odd prime) and `M5E` (the `𝔽_{q⁶}` Singer
normalizer, `Singer.lean`). This file proves `M4_iso` and `M4_pgu`; the assembly `u3EvenStdModel`,
Hartley's cover theorem `hartleyCover` and `u3EvenStdExt` are in `U3/HartleyCover/Final.lean`.
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne
open scoped MatrixGroups

noncomputable section

namespace CDCompact.U3EvenConcrete

/-! ### The model over a general field -/

section Model

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

include hk in
theorem M4E_iso (j : ℕ) (hj : 0 < j)
    (hv : (LieTypeIndex.twistedA 2 ⟨2, j, Nat.prime_two, hj⟩).Valid) (h : IsU3SubIndex k j)
    (hd : Nat.gcd (k / j) (u3d (2 ^ k)) = 1) :
    Nonempty (M4E K k hF j ≃* U3Group ⟨2, j, Nat.prime_two, hj⟩ hv) := by
  have hj2 : 2 ≤ j := by
    have := ((LieTypeIndex.valid_iff _).mp hv).1
    rw [LieTypeIndex.inStandardRange_iff] at this
    have h3 : 3 ≤ 2 ^ j := this.2 rfl
    by_contra hlt
    interval_cases j <;> simp_all
  have h3 : ¬ (k / j = 3 ∧ u3d (2 ^ k) = 3) := by
    intro h3; rw [subIdx_gcd_eq h, if_pos h3] at hd; exact absurd hd (by norm_num)
  have e0 := MulEquiv.subgroupCongr (M4E_of_not hF h h3)
  have e1 := subSUQuot hF h.1 (subIdx_odd h) (two_pow_ne_two hk) (two_pow_ne_two hj2)
  obtain ⟨e2⟩ := exists_u3Group_equiv_of_field ⟨2, j, Nat.prime_two, hj⟩ hv
    (two_pow_ne_two hj2) (fixF K (2 * j)) (card_F0 hF h.1)
  exact ⟨(e0.trans e1).trans e2.symm⟩

include hk in
theorem M4E_pgu (j : ℕ) (hj : 0 < j)
    (hv : (LieTypeIndex.twistedA 2 ⟨2, j, Nat.prime_two, hj⟩).Valid) (h : IsU3SubIndex k j)
    (hd : Nat.gcd (k / j) (u3d (2 ^ k)) = 3) :
    ∃ U : Subgroup (PSUJ K 2 k), U ≤ M4E K k hF j ∧ (U.subgroupOf (M4E K k hF j)).Normal ∧
      Nat.card (M4E K k hF j) = 3 * Nat.card U ∧
      Nonempty (U ≃* U3Group ⟨2, j, Nat.prime_two, hj⟩ hv) := by
  have hj2 : 2 ≤ j := by
    have := ((LieTypeIndex.valid_iff _).mp hv).1
    rw [LieTypeIndex.inStandardRange_iff] at this
    have h3 : 3 ≤ 2 ^ j := this.2 rfl
    by_contra hlt
    interval_cases j <;> simp_all
  have h3 : k / j = 3 ∧ u3d (2 ^ k) = 3 := by
    rw [subIdx_gcd_eq h] at hd
    by_contra hn; rw [if_neg hn] at hd; exact absurd hd (by norm_num)
  have hq := two_pow_ne_two hk
  set S := subSU K hF h.1 (subIdx_odd h)
  set δ := pguδ hF h h3
  have hZ := center_le_subSU hF h.1 (subIdx_odd h) hq
  have hN := Subgroup.sup_zpowers_le_normalizer_of_pow_three_mem (pguδ_normalizes hF h h3) (pguδ_pow_three hF h h3)
  refine ⟨S.map (proj K 2 k), subSU_map_le_M4E hF h, ?_, ?_, ?_⟩
  · rw [M4E_of_pgu hF h h3]
    constructor
    rintro ⟨n, hnM⟩ hn ⟨g, hgM⟩
    rw [Subgroup.mem_subgroupOf] at hn ⊢
    obtain ⟨s, hs, rfl⟩ := hn
    obtain ⟨t, ht, rfl⟩ := hgM
    have := (Subgroup.mem_normalizer_iff.mp (hN ht) s).1 hs
    exact ⟨_, this, by simp⟩
  · have h1 := card_map_proj' hF hk hZ
    have h2 := card_map_proj' hF hk (hZ.trans (le_sup_left : S ≤ S ⊔ Subgroup.zpowers δ))
    rw [Subgroup.card_sup_zpowers_of_pow_three_mem (pguδ_normalizes hF h h3) (pguδ_pow_three hF h h3)
      (pguδ_not_mem hF h h3), ← h1] at h2
    rw [M4E_of_pgu hF h h3]
    have hd3 : u3d (2 ^ k) = 3 := h3.2
    rw [hd3] at h2
    linarith
  · obtain ⟨e2⟩ := exists_u3Group_equiv_of_field ⟨2, j, Nat.prime_two, hj⟩ hv
      (two_pow_ne_two hj2) (fixF K (2 * j)) (card_F0 hF h.1)
    exact ⟨(subSUQuot hF h.1 (subIdx_odd h) hq (two_pow_ne_two hj2)).trans e2.symm⟩

end Model

end CDCompact.U3EvenConcrete
