/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Ly.LyBase

/-!
# `Ly` in dimension `111`: no witness-free simple quotient of `K2`

Part 4 of `Ly/LyFour.lean`. `K2 = ⟨b, z, g⟩ = 5¹⁺⁴:4S₆` (order `9000000`); two layers, mirroring `Th/ThWit2`:
* Layer 0 (absolute): `c0` of order `4`, inverted by the involution `t0`, `r` of order `3`, and
  `c0²` is a product of `K2`-conjugates of `r` (`CN30`). So `H0 = ⟨⟨c0²⟩⟩` (`= Q⟨z⟩`, `Q = 5¹⁺⁴`)
  is killed (`killsWitnessFree_of_witness`).
* Layer 1 (relative over `H0`): `c, t` with `c⁴, t², t c t⁻¹ c ∈ H0` (`WREL`, `REL0`), and `r` is a
  product of conjugates of `c²`. So `N = ⟨⟨r⟩⟩` is killed (`killsWitnessFree_of_witness_rel`).
* Top: every generator of `K2` is a word in conjugates of `r^{±1}` times a word in `x` (`DEC`), and
  `x^4, y x y⁻¹ x^{-1} ∈ N` with `y = x` (`TOPEQ`, `TOPH`): a cyclic top `C4`
  (`KillTop`, `noWitnessFreeQuotient_of_killsWitnessFree₂`).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Ly111

open TauCeti TauCeti.Sporadic

namespace W2

theorem Cw0_2_K : Cw0_2 ∈ KU2 := by
  rw [Cw0_2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (X1_K2) (X1_K2)) (X3_K2)) (X1_K2)) (X3_K2)

theorem C0_2_K : C0_2 ∈ KU2 := by
  rw [C0_2_eq]
  exact mul_mem (Cw0_2_K) (Cw0_2_K)

theorem Tw_2_K : Tw_2 ∈ KU2 := by
  rw [Tw_2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X1_K2) (X1_K2)) (X3_K2)) (inv_mem X1_K2)) (X3_K2)) (inv_mem X1_K2)) (X3_K2)

theorem T0_2_K : T0_2 ∈ KU2 := by
  rw [T0_2_eq]
  exact mul_mem (Tw_2_K) (Tw_2_K)

theorem Ccw_2_K : Ccw_2 ∈ KU2 := by
  rw [Ccw_2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (X1_K2) (X1_K2)) (X3_K2)) (X1_K2)) (X3_K2)

theorem Cc_2_K : Cc_2 ∈ KU2 := by
  rw [Cc_2_eq]
  exact Ccw_2_K

theorem CSQ_2_K : CSQ_2 ∈ KU2 := by
  rw [CSQ_2_eq]
  exact mul_mem (Cc_2_K) (Cc_2_K)

theorem R_2_K : R_2 ∈ KU2 := by
  rw [R_2_eq]
  exact mul_mem (CSQ_2_K) (mul_mem (mul_mem (X1_K2) (CSQ_2_K)) (inv_mem (X1_K2)))

theorem Tx_2_K : Tx_2 ∈ KU2 := by
  rw [Tx_2_eq]
  exact X3_K2

theorem Tlw_2_K : Tlw_2 ∈ KU2 := by
  rw [Tlw_2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X1_K2) (X1_K2)) (X3_K2)) (inv_mem X1_K2)) (X3_K2)) (inv_mem X1_K2)) (X3_K2)

theorem T_2_K : T_2 ∈ KU2 := by
  rw [T_2_eq]
  exact mul_mem (Tlw_2_K) (Tlw_2_K)

def c0 : ↥KU2 := ⟨C0_2, C0_2_K⟩
def t0 : ↥KU2 := ⟨T0_2, T0_2_K⟩
def r : ↥KU2 := ⟨R_2, R_2_K⟩
def c : ↥KU2 := ⟨Cc_2, Cc_2_K⟩
def t : ↥KU2 := ⟨T_2, T_2_K⟩
/-- The top elements `x, y`: `K2 = N ⊔ ⟨x, y⟩`. -/
def x : ↥KU2 := ⟨Tx_2, Tx_2_K⟩
def y : ↥KU2 := x

/-- `H0 = ⟨⟨c0²⟩⟩` (layer 0). -/
def H0 : Subgroup ↥KU2 := Subgroup.normalClosure {c0 ^ 2}
instance : H0.Normal := Subgroup.normalClosure_normal
/-- `N = ⟨⟨r⟩⟩` (layer 1). -/
def N : Subgroup ↥KU2 := Subgroup.normalClosure {r}
instance : N.Normal := Subgroup.normalClosure_normal
abbrev H0U : Subgroup U := H0.map KU2.subtype
abbrev NU : Subgroup U := N.map KU2.subtype
abbrev NCU : Subgroup U := (Subgroup.normalClosure {c ^ 2}).map KU2.subtype
theorem r_N : R_2 ∈ NU := ⟨r, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩
theorem hc0 : c0 ^ 4 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact C0_2_pow4)
theorem ht0 : t0 ^ 2 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact T0_2_pow2)
theorem htc0 : t0 * c0 * t0⁻¹ = c0⁻¹ :=
  Subtype.ext (by rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_inv]; exact T0_2_conj)
theorem hr : r ^ 3 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact R_2_pow3)
theorem coe_c0sq : ((c0 ^ 2 : ↥KU2) : U) = C0SQ_2 := by
  rw [Subgroup.coe_pow, pow_two]
  exact C0SQ_2_eq.symm
theorem c0sq_H0 : C0SQ_2 ∈ H0U :=
  ⟨c0 ^ 2, Subgroup.subset_normalClosure (Set.mem_singleton _), coe_c0sq⟩
theorem coe_csq : ((c ^ 2 : ↥KU2) : U) = CSQ_2 := by
  rw [Subgroup.coe_pow, pow_two]
  exact CSQ_2_eq.symm
theorem csq_NC : CSQ_2 ∈ NCU :=
  ⟨c ^ 2, Subgroup.subset_normalClosure (Set.mem_singleton _), coe_csq⟩

theorem Hr_2_5_N : Hr_2_5 ∈ NU := by
  rw [Hr_2_5_eq]
  exact Subgroup.conj_mem_map_subtype (X3_K2) (r_N)

theorem Hr_2_39_N : Hr_2_39 ∈ NU := by
  rw [Hr_2_39_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem X1_K2) (X3_K2)) (inv_mem X1_K2)) (X3_K2)) (X1_K2)) (r_N)

theorem Hr_2_1_N : Hr_2_1 ∈ NU := by
  rw [Hr_2_1_eq]
  exact r_N

theorem C0SQ_2_N : C0SQ_2 ∈ NU := by
  rw [C0SQ_2_cn30]
  exact mul_mem (mul_mem (Hr_2_5_N) (Hr_2_39_N)) (Hr_2_1_N)

/-- `H0 = ⟨⟨c0²⟩⟩` lies in `⟨⟨r⟩⟩` (`CN30`), so it is killed (absolute witness). -/
theorem h0 : KillsWitnessFree H0 :=
  killsWitnessFree_of_witness H0 c0 t0 r hc0 ht0 htc0 hr le_rfl
    (Subgroup.normalClosure_le_normal (by
      rintro _ rfl
      apply Subgroup.mem_of_mem_map_subtype
      rw [coe_c0sq]
      exact C0SQ_2_N))

theorem Cc4_2_H0 : Cc4_2 ∈ H0U := by
  rw [Cc4_2_rel0]
  exact c0sq_H0

theorem Tsq_2_H0 : Tsq_2 ∈ H0U := by
  rw [Tsq_2_rel0]
  exact one_mem _

theorem Tcc_2_H0 : Tcc_2 ∈ H0U := by
  rw [Tcc_2_rel0]
  exact c0sq_H0

theorem R_2_NC : R_2 ∈ NCU := by
  rw [R_2_eq]
  exact mul_mem (csq_NC) (Subgroup.conj_mem_map_subtype (X1_K2) (csq_NC))

theorem hc : c ^ 4 ∈ H0 := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((c ^ 4 : ↥KU2) : U) = Cc4_2 by rw [Subgroup.coe_pow]; exact (Cc4_2_wrel).symm]
  exact Cc4_2_H0
theorem ht : t ^ 2 ∈ H0 := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((t ^ 2 : ↥KU2) : U) = Tsq_2 by rw [Subgroup.coe_pow]; exact (Tsq_2_wrel).symm]
  exact Tsq_2_H0
theorem htc : t * c * t⁻¹ * c ∈ H0 := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((t * c * t⁻¹ * c : ↥KU2) : U) = Tcc_2 by
    rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv]
    exact (Tcc_2_wrel).symm]
  exact Tcc_2_H0
theorem hr' : r ^ 3 ∈ H0 := by
  rw [hr]
  exact one_mem _
theorem h1 : N ≤ Subgroup.normalClosure {c ^ 2} ⊔ H0 :=
  le_sup_of_le_left (Subgroup.normalClosure_le_normal (by
    rintro _ rfl
    exact Subgroup.mem_of_mem_map_subtype R_2_NC))
/-- **`N = ⟨⟨r⟩⟩` is killed** (relative witness `c, t, r` over `H0`). -/
theorem killN : KillsWitnessFree N :=
  killsWitnessFree_of_witness_rel H0 N h0 c t r hc ht htc hr' h1 le_sup_left

theorem Txm_2_N : Txm_2 ∈ NU := by
  rw [Txm_2_toph]
  exact mul_mem (mul_mem (Hr_2_5_N) (Hr_2_39_N)) (Hr_2_1_N)

theorem Tyn_2_N : Tyn_2 ∈ NU := by
  rw [Tyn_2_toph]
  exact mul_mem (mul_mem (Hr_2_5_N) (Hr_2_39_N)) (Hr_2_1_N)

theorem Tyx_2_N : Tyx_2 ∈ NU := by
  rw [Tyx_2_toph]
  exact one_mem _

abbrev MU : Subgroup U := (N ⊔ Subgroup.closure {x, y}).map KU2.subtype
theorem NU_le_MU : NU ≤ MU := Subgroup.map_mono le_sup_left
theorem x_M : Tx_2 ∈ MU :=
  ⟨x, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert _ _)), rfl⟩
theorem y_M : Tx_2 ∈ MU :=
  ⟨y, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))), rfl⟩

theorem Hr_2_8_N : Hr_2_8 ∈ NU := by
  rw [Hr_2_8_eq]
  exact Subgroup.conj_mem_map_subtype (inv_mem X1_K2) (inv_mem r_N)

theorem X1_M : X1 ∈ MU := by
  rw [X1_dec_2]
  exact mul_mem (mul_mem (NU_le_MU (Hr_2_5_N)) (NU_le_MU (Hr_2_8_N))) (NU_le_MU (Hr_2_1_N))

theorem X3_M : X3 ∈ MU := by
  rw [X3_dec_2]
  exact x_M

theorem Hr_2_35m_N : Hr_2_35m ∈ NU := by
  rw [Hr_2_35m_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem X4_K2) (X1_K2)) (X3_K2)) (X1_K2)) (X3_K2)) (X1_K2)) (r_N)

theorem Hr_2_23p_N : Hr_2_23p ∈ NU := by
  rw [Hr_2_23p_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (X4_K2) (X1_K2)) (X1_K2)) (X3_K2)) (X1_K2)) (r_N)

theorem Hk_2_2_N : Hk_2_2 ∈ NU := by
  rw [Hk_2_2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Hr_2_35m_N) (Hr_2_23p_N)) (Hr_2_35m_N)) (Hr_2_23p_N)) (Hr_2_35m_N)) (Hr_2_23p_N)

theorem Hr_2_11_N : Hr_2_11 ∈ NU := by
  rw [Hr_2_11_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (X3_K2) (X1_K2)) (r_N)

theorem Hr_2_37p_N : Hr_2_37p ∈ NU := by
  rw [Hr_2_37p_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X4_K2) (X1_K2)) (X3_K2)) (inv_mem X1_K2)) (X3_K2)) (X1_K2)) (r_N)

theorem Hk_2_3_N : Hk_2_3 ∈ NU := by
  rw [Hk_2_3_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Hr_2_11_N) (Hr_2_37p_N)) (Hr_2_11_N)) (Hr_2_37p_N)) (Hr_2_11_N)) (Hr_2_37p_N)

theorem Hr_2_9m_N : Hr_2_9m ∈ NU := by
  rw [Hr_2_9m_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (inv_mem X4_K2) (X1_K2)) (X3_K2)) (r_N)

theorem Hr_2_20_N : Hr_2_20 ∈ NU := by
  rw [Hr_2_20_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (X3_K2) (X1_K2)) (X3_K2)) (inv_mem r_N)

theorem Hk_2_4_N : Hk_2_4 ∈ NU := by
  rw [Hk_2_4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Hr_2_9m_N) (Hr_2_20_N)) (Hr_2_9m_N)) (Hr_2_20_N)) (Hr_2_9m_N)) (Hr_2_20_N)

theorem Hr_2_13m_N : Hr_2_13m ∈ NU := by
  rw [Hr_2_13m_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (inv_mem X4_K2) (X3_K2)) (inv_mem X1_K2)) (r_N)

theorem Hr_2_7_N : Hr_2_7 ∈ NU := by
  rw [Hr_2_7_eq]
  exact Subgroup.conj_mem_map_subtype (inv_mem X1_K2) (r_N)

theorem Hk_2_5_N : Hk_2_5 ∈ NU := by
  rw [Hk_2_5_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Hr_2_13m_N) (Hr_2_7_N)) (Hr_2_13m_N)) (Hr_2_7_N)) (Hr_2_13m_N)) (Hr_2_7_N)

theorem X4_M : X4 ∈ MU := by
  rw [X4_dec_2]
  exact mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (Hk_2_2_N)) (NU_le_MU (Hk_2_3_N))) (NU_le_MU (Hk_2_4_N))) (NU_le_MU (Hk_2_3_N))) (NU_le_MU (Hk_2_5_N))

theorem top : N ⊔ Subgroup.closure {x, y} = ⊤ := by
  have hle : KU2 ≤ MU :=
    (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [X1_M, X3_M, X4_M])
  exact eq_top_iff.2 fun z _ ↦ Subgroup.mem_of_mem_map_subtype (hle z.2)
theorem hx : x ^ 4 ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((x ^ 4 : ↥KU2) : U) = Txm_2 by rw [Subgroup.coe_pow]; exact (Txm_2_topeq).symm]
  exact Txm_2_N
theorem hy : y ^ 4 ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((y ^ 4 : ↥KU2) : U) = Tyn_2 by rw [Subgroup.coe_pow]; exact (Tyn_2_topeq).symm]
  exact Tyn_2_N
theorem hyx : y * x * y⁻¹ * (x ^ 1)⁻¹ ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((y * x * y⁻¹ * (x ^ 1)⁻¹ : ↥KU2) : U) = Tyx_2 by
    rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_inv,
      Subgroup.coe_pow]
    exact (Tyx_2_topeq).symm]
  exact Tyx_2_N
/-- **`K2` is killed up to a metacyclic top.** -/
theorem wit : KillTop ↥KU2 :=
  ⟨N, x, y, 4, 4, 1, killN, top, hx, hy, hyx, by decide, by decide, by decide⟩

end W2

end CDCompact.Ly111
