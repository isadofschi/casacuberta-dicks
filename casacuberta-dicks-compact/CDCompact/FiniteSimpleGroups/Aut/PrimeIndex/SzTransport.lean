/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Rep.Basic

/-!
# Transport of `SzFieldAutData` along `≃*`

The analogue of `L2FieldAutData.mapEquiv` of `ReeRep/Basic`,
whose `mapE` lemmas are reused.
-/

open CDCompact.RankOne CDCompact.ReeRep

noncomputable section

namespace CDCompact.AutPrimeIndex

variable {G G' : Type} [Group G] [Group G'] {n : ℕ}

/-- **Transport of `SzFieldAutData` along `e : G ≃* G'`.** -/
def szMapEquiv (D : SzFieldAutData G n) (e : G ≃* G') : SzFieldAutData G' n where
  L := mapE e D.L
  A := mapE e D.A
  r := D.r
  one_le := D.one_le
  L_normal := normal_mapE D.L_normal
  iso_L := D.iso_L.map fun f => (mapEIso D.L).trans f
  r_prime := D.r_prime
  r_dvd := D.r_dvd
  card_A := by rw [card_mapE, D.card_A]
  L_inf_A := by rw [← mapE_inf, D.L_inf_A, mapE_bot]
  L_sup_A := by rw [← mapE_sup, D.L_sup_A, mapE_top]
  centralizer_L := by rw [centralizer_mapE, D.centralizer_L, mapE_bot]
  S := mapE e D.S
  T := mapE e D.T
  B := mapE e D.B
  N := mapE e D.N
  L0 := mapE e D.L0
  B_le_L := mapE_le_mapE.mpr D.B_le_L
  N_le_L := mapE_le_mapE.mpr D.N_le_L
  S_le_B := mapE_le_mapE.mpr D.S_le_B
  T_le_B := mapE_le_mapE.mpr D.T_le_B
  T_le_N := mapE_le_mapE.mpr D.T_le_N
  card_S := by rw [card_mapE, D.card_S]
  card_T := by rw [card_mapE, D.card_T]
  card_N := by rw [card_mapE, D.card_N]
  S_inf_T := by rw [← mapE_inf, D.S_inf_T, mapE_bot]
  S_sup_T := by rw [← mapE_sup, D.S_sup_T]
  B_inf_N := by rw [← mapE_inf, D.B_inf_N]
  A_le_nrm_S := by rw [nrm_mapE]; exact mapE_le_mapE.mpr D.A_le_nrm_S
  A_le_nrm_T := by rw [nrm_mapE]; exact mapE_le_mapE.mpr D.A_le_nrm_T
  A_le_nrm_N := by rw [nrm_mapE]; exact mapE_le_mapE.mpr D.A_le_nrm_N
  L0_eq := by rw [centralizer_mapE, ← mapE_inf, D.L0_eq]
  L0_iso := fun j hj h => (D.L0_iso j hj h).map fun f => (mapEIso D.L0).trans f
  card_L0_T := by rw [← mapE_inf, card_mapE, D.card_L0_T]
  card_L0_B := by rw [← mapE_inf, card_mapE, D.card_L0_B]
  card_L0_N := by rw [← mapE_inf, card_mapE, D.card_L0_N]
  BA_coatom := by rw [← mapE_sup]; exact isCoatom_mapE.mpr D.BA_coatom
  normalizer_BA := by rw [← mapE_sup, nrm_mapE, D.normalizer_BA]
  normalizer_TA := by rw [← mapE_sup, nrm_mapE, D.normalizer_TA, mapE_sup]
  normalizer_A := by rw [nrm_mapE, D.normalizer_A, mapE_sup]
  solv_unique := by
    intro M hM hS hT
    obtain ⟨M0, rfl⟩ := mapE_surj (e := e) M
    rw [← mapE_inf, Ne, ← mapE_bot (e := e), mapE_eq_mapE] at hS hT
    rw [← mapE_sup, mapE_le_mapE]
    exact D.solv_unique M0 (isSolvable_mapE.mp hM) hS hT
  B_solvable := isSolvable_mapE.mpr D.B_solvable
  frobenius := by
    intro X hX hS hT
    obtain ⟨X0, rfl⟩ := mapE_surj (e := e) X
    rw [← mapE_inf, ← mapE_bot (e := e), mapE_eq_mapE] at hS
    rw [← mapE_inf, Ne, ← mapE_bot (e := e), mapE_eq_mapE] at hT
    exact mapE_le_mapE.mpr (D.frobenius X0 (mapE_le_mapE.mp hX) hS hT)

@[simp] theorem szMapEquiv_L (D : SzFieldAutData G n) (e : G ≃* G') :
    (szMapEquiv D e).L = mapE e D.L := rfl

end CDCompact.AutPrimeIndex

end
