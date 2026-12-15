/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Q5K
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Q3Carrier

/-!
# `U3Case5` on TauCeti's carrier of `U₃(5)`

`Q = SU₃(5)/Z ≅ PSUJ 𝔽₂₅ 5 1 ≅` the carrier (`SU3.exists_u3Group_equiv_of_field`), and `U3Case5`
transports along isomorphisms (`U3Case5.transport`, with `𝒢` conjugated by the isomorphism).
-/

open Subgroup (conjugateBy)
open TauCeti

namespace CDCompact.U3OddConcrete

open CDCompact.RankOne

/-- Conjugating automorphisms along an isomorphism. -/
def autCongr {G H : Type*} [Group G] [Group H] (e : G ≃* H) : MulAut G ≃* MulAut H where
  toFun σ := (e.symm.trans σ).trans e
  invFun τ := (e.trans τ).trans e.symm
  left_inv σ := by ext x; simp
  right_inv τ := by ext x; simp
  map_mul' σ τ := by ext x; simp [MulAut.mul_apply]

theorem autCongr_apply {G H : Type*} [Group G] [Group H] (e : G ≃* H) (σ : MulAut G) (x : H) :
    autCongr e σ x = e (σ (e.symm x)) := rfl

theorem autCongr_conj {G H : Type*} [Group G] [Group H] (e : G ≃* H) (g : G) :
    autCongr e (MulAut.conj g) = MulAut.conj (e g) := by
  ext x; simp [autCongr_apply, MulAut.conj_apply]

theorem map_autCongr {G H : Type*} [Group G] [Group H] (e : G ≃* H) (σ : MulAut G)
    (L : Subgroup G) : (L.map (e : G →* H)).map (autCongr e σ).toMonoidHom =
      (L.map σ.toMonoidHom).map (e : G →* H) := by
  rw [Subgroup.map_map, Subgroup.map_map]
  congr 1
  ext x
  simp [autCongr_apply]

/-- **Transport of `U3Case5`** along an isomorphism. -/
noncomputable def _root_.CDCompact.RankOne.U3Case5.transport {G H : Type} [Group G] [Group H]
    (C : U3Case5 G) (e : G ≃* H) : U3Case5 H where
  𝒢 := C.𝒢.map (autCongr e).toMonoidHom
  inn_le := by
    rintro _ ⟨y, rfl⟩
    obtain ⟨x, rfl⟩ := e.surjective y
    exact ⟨MulAut.conj x, C.inn_le ⟨x, rfl⟩, autCongr_conj e x⟩
  M := e.mapSubgroup C.M
  K := e.mapSubgroup C.K
  K' := e.mapSubgroup C.K'
  M_coatom := (OrderIso.isCoatom_iff e.mapSubgroup C.M).mpr C.M_coatom
  M_iso := C.M_iso.map fun f => (C.M.equivMapOfInjective (e : G →* H) e.injective).symm.trans f
  K_lt := e.mapSubgroup.lt_iff_lt.mpr C.K_lt
  K'_lt := e.mapSubgroup.lt_iff_lt.mpr C.K'_lt
  K_max := by
    intro L hK hM
    rw [← e.mapSubgroup.apply_symm_apply L] at hK hM ⊢
    rw [e.mapSubgroup.lt_iff_lt] at hK
    rw [e.mapSubgroup.le_iff_le] at hM
    rw [C.K_max _ hK hM]
  K'_max := by
    intro L hK hM
    rw [← e.mapSubgroup.apply_symm_apply L] at hK hM ⊢
    rw [e.mapSubgroup.lt_iff_lt] at hK
    rw [e.mapSubgroup.le_iff_le] at hM
    rw [C.K'_max _ hK hM]
  stab := by
    rintro _ ⟨σ, hσ, rfl⟩ hM
    change (C.M.map (e : G →* H)).map (autCongr e σ).toMonoidHom = C.M.map (e : G →* H) at hM
    rw [map_autCongr] at hM
    obtain ⟨m, hm, rfl⟩ := C.stab σ hσ (e.mapSubgroup.injective hM)
    exact ⟨e m, ⟨m, hm, rfl⟩, autCongr_conj e m⟩
  orbit := by
    obtain ⟨σ, hσ, h⟩ := C.orbit
    refine ⟨autCongr e σ, ⟨σ, hσ, rfl⟩, ?_⟩
    change (C.K.map (e : G →* H)).map (autCongr e σ).toMonoidHom = C.K'.map (e : G →* H)
    rw [map_autCongr, h]
  not_conj_M := by
    rintro ⟨g', hg', h⟩
    apply C.not_conj_M
    refine ⟨e.symm g', ?_, ?_⟩
    · obtain ⟨x, hx, rfl⟩ := hg'
      simpa using hx
    · apply e.mapSubgroup.injective
      change (conjugateBy (e.symm g') C.K).map (e : G →* H) = C.K'.map (e : G →* H)
      rw [Subgroup.map_conjugateBy]
      simp only [MonoidHom.coe_coe, MulEquiv.coe_toMonoidHom, MulEquiv.apply_symm_apply]
      exact h

namespace Q5

/-- **`U3Case5` on the carrier of `U₃(5)`.** -/
theorem u3Case5 (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid)
    (h5 : q.p ^ q.exponent = 5) : Nonempty (U3Case5 (U3Group q hv)) := by
  obtain ⟨p, k, hp, hk⟩ := q
  change p ^ k = 5 at h5
  have hp5 : p = 5 := by
    have hdvd : p ∣ 5 := h5 ▸ dvd_pow_self _ (by omega)
    exact (Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp hdvd
  subst hp5
  have hk1 : k = 1 := by
    have : 5 ^ k = 5 ^ 1 := by rw [h5, pow_one]
    exact Nat.pow_right_injective (by norm_num : 2 ≤ 5) this
  subst hk1
  obtain ⟨eU⟩ := SU3.exists_u3Group_equiv_of_field ⟨5, 1, hp, hk⟩ hv (by norm_num) F25 natCard_F25
  exact ⟨u3Case5Q.transport (qEquiv.trans eU.symm)⟩

end Q5

end CDCompact.U3OddConcrete
