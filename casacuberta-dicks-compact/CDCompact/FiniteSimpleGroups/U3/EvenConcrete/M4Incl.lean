/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.M4Def

/-!
# The containments (C4) `M4_M2`, (C4′) `M4_M3`, (C6) `M4_M4`
-/

open Subgroup (conjugateBy conjugateBy_one)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne
open scoped MatrixGroups

noncomputable section

namespace CDCompact.U3EvenConcrete

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

local notation "σ" => unitaryInvolution K 2 k

/-- `A ≃* f A` when `A ∩ ker f = 1`. -/
def mulEquivMapOfInfKer {G H : Type} [Group G] [Group H] (f : G →* H) (A : Subgroup G)
    (hA : A ⊓ f.ker = ⊥) : A ≃* A.map f :=
  MulEquiv.ofBijective (f.subgroupMap A) ⟨fun x y hxy => by
      have h1 : f x = f y := congrArg Subtype.val hxy
      have h2 : (x : G)⁻¹ * y ∈ A ⊓ f.ker :=
        ⟨A.mul_mem (A.inv_mem x.2) y.2,
          show _ ∈ f.ker by rw [MonoidHom.mem_ker, map_mul, map_inv, h1, inv_mul_cancel]⟩
      rw [hA, Subgroup.mem_bot, inv_mul_eq_one] at h2
      exact Subtype.ext h2, MonoidHom.subgroupMap_surjective _ _⟩

/-! ### (C4) `M4_M2` -/

noncomputable local instance instFintypeGF2' (n : ℕ) : Fintype (GaloisField 2 n) := Fintype.ofFinite _
noncomputable local instance instDecEqGF2' (n : ℕ) : DecidableEq (GaloisField 2 n) :=
  Classical.decEq _

/-- `𝔽_{2^j} ⊂ K` as `GaloisField 2 j`. -/
def fixEquiv {j : ℕ} (hj : j ∣ k) (hj0 : 0 < j) : fixF K j ≃+* GaloisField 2 j := by
  classical
  have := Fintype.ofFinite (fixF K j)
  refine FiniteField.ringEquivOfCardEq ?_
  rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card,
    card_fixF hF (dvd_mul_of_dvd_right hj 2), GaloisField.card _ _ (by omega)]

/-- `GaloisField 2 j ↪ K` onto `fixF j`. -/
def phiJ {j : ℕ} (hj : j ∣ k) (hj0 : 0 < j) : GaloisField 2 j →+* K :=
  (fixF K j).subtype.comp (fixEquiv hF hj hj0).symm.toRingHom

theorem phiJ_mem {j : ℕ} (hj : j ∣ k) (hj0 : 0 < j) (x : GaloisField 2 j) : phiJ hF hj hj0 x ∈ fixF K j :=
  ((fixEquiv hF hj hj0).symm x).2

theorem phiJ_fixed {j : ℕ} (hj : j ∣ k) (hj0 : 0 < j) (x : GaloisField 2 j) :
    σ (phiJ hF hj hj0 x) = phiJ hF hj hj0 x :=
  σ_eq_self_of_mem_fixF hj (phiJ_mem hF hj hj0 x)

include hk in
/-- **(C4)**: `M4 j ⊇ L₂(2^j)` inside `M2L`. -/
theorem M4E_M2 {j : ℕ} (h : IsU3SubIndex k j) : ∃ (g : PSUJ K 2 k) (L₀ : Subgroup (PSUJ K 2 k)),
    L₀ ≤ M4E K k hF j ⊓ conjugateBy g (M2LE K k) ∧ Nonempty (L₀ ≃* PSL(2, GaloisField 2 j)) := by
  have hj0 := subIdx_pos h
  set φ := phiJ hF h.1 hj0
  have hφ := phiJ_fixed hF h.1 hj0
  set L : Subgroup (SUJ K 2 k) := (embL φ hφ).range.map (m2l K k).subtype
  have hLm : L ≤ m2l K k := Subgroup.map_subtype_le _
  have hLs : L ≤ subSU K hF h.1 (subIdx_odd h) := by
    rintro _ ⟨_, ⟨B, rfl⟩, rfl⟩
    rw [mem_subSU]
    intro a b
    have hmono := fixF_mono (K := K) (dvd_mul_left j 2)
    show mx (embL φ hφ B : SUJ K 2 k) a b ∈ _
    rw [mx_embL]
    fin_cases a <;> fin_cases b <;> simp [embMat] <;>
      first | exact hmono (phiJ_mem hF h.1 hj0 _) | exact zero_mem _ | exact one_mem _
  refine ⟨1, L.map (proj K 2 k), le_inf ((Subgroup.map_mono hLs).trans
    (subSU_map_le_M4E hF h)) (by rw [conjugateBy_one]; exact Subgroup.map_mono hLm), ?_⟩
  have hinf : L ⊓ (proj K 2 k).ker = ⊥ := by
    rw [ker_proj, eq_bot_iff]
    rintro x ⟨hx, hz⟩
    rw [← m2l_inf_center hF hk]
    exact ⟨hLm hx, hz⟩
  let e1 := mulEquivMapOfInfKer (proj K 2 k) L hinf
  let e2 : (embL φ hφ).range ≃* L :=
    (embL φ hφ).range.equivMapOfInjective (m2l K k).subtype (Subgroup.subtype_injective _)
  let e3 : SL(2, GaloisField 2 j) ≃* (embL φ hφ).range := MonoidHom.ofInjective (embL_injective φ hφ)
  exact ⟨((e3.trans e2).trans e1).symm.trans (slEquivPSL _ (ringChar.eq (GaloisField 2 j) 2))⟩

end CDCompact.U3EvenConcrete
