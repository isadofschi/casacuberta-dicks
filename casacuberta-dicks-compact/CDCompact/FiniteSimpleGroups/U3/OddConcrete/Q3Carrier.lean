/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Q3K
import CFSG.Adapters.CatalogueFieldBridges.UnitarySU
import CFSG.LieType.Universal.Unitary.Clause0
import CDCompact.Shared.GroupTheory.Subgroup.MulEquiv

/-!
# `U3Case3` on TauCeti's carrier of `U₃(3)`

The carrier of `²A₂(3)` is `SU₃(3)/Z` (AxiomMath bridge
`exists_twistedA_mulEquiv_centerQuotient_statedSU` for the computable field `F9`), and
`Z(SU₃(3)) = 1` (`d = 1`). So `U3Case3` transports from `SU₃(3)` (`Q3.u3Case3SU`).
-/

open Subgroup (conjugateBy)
open CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary CFSG.Open TauCeti

namespace CDCompact.U3OddConcrete

open CDCompact.RankOne

/-- **Transport of `U3Case3`** along an isomorphism. -/
noncomputable def _root_.CDCompact.RankOne.U3Case3.transport {G H : Type} [Group G] [Group H] (C : U3Case3 G)
    (e : G ≃* H) : U3Case3 H where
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
  conj_G := by
    obtain ⟨g, hg⟩ := C.conj_G
    exact ⟨e g, by
      change conjugateBy (e g) (C.K.map (e : G →* H)) = C.K'.map (e : G →* H)
      rw [← hg]; exact (Subgroup.map_conjugateBy _ g C.K).symm⟩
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

namespace Q3

theorem card_F9' : Fintype.card F9 = 3 ^ 2 := card_F9

theorem SUid_eq : SUid σ9 3 = StatedSU 3 3 F9 := SUid_eq_statedSU natCard_F9 3

theorem center_eq_bot : Subgroup.center (StatedSU 3 3 F9) = ⊥ := by
  have hQ := isQuasisimple_statedSU_of_card (F := F9) (p := 3) (f := 1) natCard_F9 (n := 3)
    le_rfl (by decide)
  rw [show (StatedSU 3 (3 ^ 1) F9) = StatedSU 3 3 F9 from rfl] at hQ
  rw [hQ.2, eq_bot_iff]
  intro y hy
  have hx : y.1 ∈ SUid σ9 3 := by rw [SUid_eq]; exact y.2
  have := eq_one_of_mem_scalars (x := ⟨y.1, hx⟩) hy
  rw [Subgroup.mem_bot]
  have h2 : (y : GL (Fin 3) F9) = 1 := congrArg (fun z : SUid σ9 3 => (z : GL (Fin 3) F9)) this
  exact Subtype.ext h2

/-- `SU₃(3) ≅ SU₃(3)/Z`. -/
noncomputable def suEquiv : SUid σ9 3 ≃* (StatedSU 3 3 F9 ⧸ Subgroup.center (StatedSU 3 3 F9)) :=
  (MulEquiv.subgroupCongr SUid_eq).trans
    ((QuotientGroup.quotientBot.symm).trans (QuotientGroup.quotientMulEquivOfEq center_eq_bot.symm))

/-- **`U3Case3` on the carrier of `U₃(3)`.** -/
theorem u3Case3 (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid)
    (h3 : q.p ^ q.exponent = 3) : Nonempty (U3Case3 (U3Group q hv)) := by
  obtain ⟨q', hv', hp', hc', ⟨e⟩⟩ :=
    CFSG.Adapters.CatalogueFieldBridges.exists_twistedA_mulEquiv_centerQuotient_statedSU
      (m := 3) card_F9' le_rfl (by decide)
  have hchar : ringChar F9 = 3 := ringChar.eq F9 3
  have hqp : q.p = 3 := by
    have hdvd : q.p ∣ 3 := h3 ▸ dvd_pow_self _ q.exponent_pos.ne'
    exact (Nat.prime_dvd_prime_iff_eq q.prime_p Nat.prime_three).mp hdvd
  have hq : q' = q := by
    have hp : q'.p = q.p := hp'.trans (hchar.trans hqp.symm)
    refine PrimePower.ext hp ?_
    rw [PrimePower.card_def, hp] at hc'
    rw [← h3] at hc'
    exact Nat.pow_right_injective q.prime_p.two_le hc'
  subst hq
  exact ⟨Q3.u3Case3SU.transport (suEquiv.trans e)⟩

end Q3

end CDCompact.U3OddConcrete
