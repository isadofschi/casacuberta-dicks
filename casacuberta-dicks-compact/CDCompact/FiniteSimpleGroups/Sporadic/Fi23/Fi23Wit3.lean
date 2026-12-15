/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Base
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Lit22

/-!
# `Fi₂₃` in dimension `253`: no witness-free simple quotient of `K3`

Part 5 of `Fi23/Fi23Four.lean`. `K3 = ⟨a, b, c, d, e, f, h, j⟩ = W(E₇) = 2 × Sp₆(2)` (order `2903040`).
* Witness: `c0 = t0 z` with `c0⁴ = 1`, inverted by the involution `t0`, `r³ = 1`, and `c0²` is a
  product of `K3`-conjugates of `r^{±1}` (`CN30`). So `H0 = ⟨⟨c0²⟩⟩` (`= Sp₆(2)`) is killed
  (`killsWitnessFree_of_witness`).
* `N = H0` (no abelian layer).
* Top: every generator of `K3` is a word in generators of `N` times a word in `x, y`
  (`DEC`), and `x^2, y^2, y x y⁻¹ x^{-1} ∈ N` (`TOPEQ`, `TOPH`), so `K3` has no witness-free
  simple quotient (`KillTop`, `noWitnessFreeQuotient_of_killsWitnessFree₂`).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Fi23253

open TauCeti TauCeti.Sporadic

namespace W3

theorem T0_3_K : T0_3 ∈ KU3 := by
  rw [T0_3_eq]
  exact X2_K3

theorem Zw_3_K : Zw_3 ∈ KU3 := by
  rw [Zw_3_eq]
  exact mul_mem (X1_K3) (X3_K3)

theorem C0_3_K : C0_3 ∈ KU3 := by
  rw [C0_3_eq]
  exact mul_mem (T0_3_K) (Zw_3_K)

theorem R_3_K : R_3 ∈ KU3 := by
  rw [R_3_eq]
  exact mul_mem (X1_K3) (X2_K3)

theorem Tx_3_K : Tx_3 ∈ KU3 := by
  rw [Tx_3_eq]
  exact X10_K3

def c0 : ↥KU3 := ⟨C0_3, C0_3_K⟩
def t0 : ↥KU3 := ⟨T0_3, T0_3_K⟩
def r : ↥KU3 := ⟨R_3, R_3_K⟩
/-- The top elements `x, y`: `K3 = H0 ⊔ ⟨x, y⟩`. -/
def x : ↥KU3 := ⟨Tx_3, Tx_3_K⟩
def y : ↥KU3 := x

/-- `H0 = ⟨⟨c0²⟩⟩`. -/
def H0 : Subgroup ↥KU3 := Subgroup.normalClosure {c0 ^ 2}
instance : H0.Normal := Subgroup.normalClosure_normal
abbrev H0U : Subgroup U := H0.map KU3.subtype
abbrev NRU : Subgroup U := (Subgroup.normalClosure {r}).map KU3.subtype
theorem coe_c0sq : ((c0 ^ 2 : ↥KU3) : U) = C0SQ_3 := by
  rw [Subgroup.coe_pow, pow_two]
  exact C0SQ_3_eq.symm
theorem c0sq_H0 : C0SQ_3 ∈ H0U :=
  ⟨c0 ^ 2, Subgroup.subset_normalClosure (Set.mem_singleton _), coe_c0sq⟩
theorem r_NR : R_3 ∈ NRU := ⟨r, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩

theorem C0SQ_3_NR : C0SQ_3 ∈ NRU := by
  rw [C0SQ_3_cn30]
  exact mul_mem (r_NR) (Subgroup.conj_mem_map_subtype (mul_mem (X2_K3) (X3_K3)) (inv_mem r_NR))

theorem Hc_3_1_H0 : Hc_3_1 ∈ H0U := by
  rw [Hc_3_1_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X2_K3) (X1_K3)) (X4_K3)) (X3_K3)) (X2_K3)) (X5_K3)) (X4_K3)) (X3_K3)) (X9_K3)) (X4_K3)) (c0sq_H0)

theorem Hc_3_2_H0 : Hc_3_2 ∈ H0U := by
  rw [Hc_3_2_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X6_K3) (X5_K3)) (X4_K3)) (X3_K3)) (X2_K3)) (X9_K3)) (X4_K3)) (X3_K3)) (X5_K3)) (X4_K3)) (X6_K3)) (X5_K3)) (X9_K3)) (X4_K3)) (c0sq_H0)

theorem Hc_3_3_H0 : Hc_3_3 ∈ H0U := by
  rw [Hc_3_3_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X2_K3) (X3_K3)) (X4_K3)) (X5_K3)) (X9_K3)) (X4_K3)) (c0sq_H0)

theorem Hc_3_4_H0 : Hc_3_4 ∈ H0U := by
  rw [Hc_3_4_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X4_K3) (X3_K3)) (X2_K3)) (X5_K3)) (X4_K3)) (X3_K3)) (X9_K3)) (X4_K3)) (c0sq_H0)

theorem Hc_3_5_H0 : Hc_3_5 ∈ H0U := by
  rw [Hc_3_5_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X1_K3) (X3_K3)) (X4_K3)) (X5_K3)) (X9_K3)) (X4_K3)) (c0sq_H0)

theorem Hc_3_6_H0 : Hc_3_6 ∈ H0U := by
  rw [Hc_3_6_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X2_K3) (X1_K3)) (X4_K3)) (X6_K3)) (X5_K3)) (X4_K3)) (X3_K3)) (X9_K3)) (X4_K3)) (c0sq_H0)

theorem Hc_3_7_H0 : Hc_3_7 ∈ H0U := by
  rw [Hc_3_7_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X2_K3) (X3_K3)) (X5_K3)) (X4_K3)) (X3_K3)) (X2_K3)) (X6_K3)) (X5_K3)) (X9_K3)) (X4_K3)) (X3_K3)) (X5_K3)) (X4_K3)) (X6_K3)) (X5_K3)) (X9_K3)) (X4_K3)) (c0sq_H0)

theorem Hc_3_8_H0 : Hc_3_8 ∈ H0U := by
  rw [Hc_3_8_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (X4_K3) (X3_K3)) (X9_K3)) (X4_K3)) (c0sq_H0)

theorem Hc_3_9_H0 : Hc_3_9 ∈ H0U := by
  rw [Hc_3_9_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X1_K3) (X3_K3)) (X4_K3)) (X9_K3)) (X4_K3)) (X3_K3)) (X5_K3)) (X4_K3)) (c0sq_H0)

theorem Hc_3_10_H0 : Hc_3_10 ∈ H0U := by
  rw [Hc_3_10_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X5_K3) (X4_K3)) (X6_K3)) (X5_K3)) (X4_K3)) (X3_K3)) (X2_K3)) (X9_K3)) (X4_K3)) (X3_K3)) (X5_K3)) (X4_K3)) (X6_K3)) (X5_K3)) (X9_K3)) (X4_K3)) (c0sq_H0)

theorem Hc_3_11_H0 : Hc_3_11 ∈ H0U := by
  rw [Hc_3_11_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (X5_K3) (X4_K3)) (c0sq_H0)

theorem Hc_3_12_H0 : Hc_3_12 ∈ H0U := by
  rw [Hc_3_12_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X1_K3) (X4_K3)) (X3_K3)) (X5_K3)) (X4_K3)) (X9_K3)) (X4_K3)) (X3_K3)) (X5_K3)) (X4_K3)) (c0sq_H0)

theorem Hc_3_13_H0 : Hc_3_13 ∈ H0U := by
  rw [Hc_3_13_eq]
  exact c0sq_H0

theorem Hc_3_14_H0 : Hc_3_14 ∈ H0U := by
  rw [Hc_3_14_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X1_K3) (X5_K3)) (X4_K3)) (X3_K3)) (X6_K3)) (X5_K3)) (X4_K3)) (X9_K3)) (X4_K3)) (X3_K3)) (X5_K3)) (X4_K3)) (c0sq_H0)

theorem Hc_3_15_H0 : Hc_3_15 ∈ H0U := by
  rw [Hc_3_15_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X4_K3) (X3_K3)) (X2_K3)) (X9_K3)) (X4_K3)) (X3_K3)) (X5_K3)) (X4_K3)) (X6_K3)) (X5_K3)) (X9_K3)) (X4_K3)) (c0sq_H0)

theorem Hc_3_16_H0 : Hc_3_16 ∈ H0U := by
  rw [Hc_3_16_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X4_K3) (X3_K3)) (X2_K3)) (X5_K3)) (X6_K3)) (X9_K3)) (X4_K3)) (X3_K3)) (X2_K3)) (X5_K3)) (X4_K3)) (X3_K3)) (X6_K3)) (X5_K3)) (X9_K3)) (X4_K3)) (c0sq_H0)

theorem hc0 : c0 ^ 4 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact C0_3_pow4)
theorem ht0 : t0 ^ 2 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact T0_3_pow2)
theorem htc0 : t0 * c0 * t0⁻¹ = c0⁻¹ :=
  Subtype.ext (by rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_inv]; exact T0_3_conj)
theorem hr : r ^ 3 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact R_3_pow3)
/-- `H0 = ⟨⟨c0²⟩⟩` lies in `⟨⟨r⟩⟩` (`CN30`), so it is killed (absolute witness). -/
theorem h0 : KillsWitnessFree H0 :=
  killsWitnessFree_of_witness H0 c0 t0 r hc0 ht0 htc0 hr le_rfl
    (Subgroup.normalClosure_le_normal (by
      rintro _ rfl
      apply Subgroup.mem_of_mem_map_subtype
      rw [coe_c0sq]
      exact C0SQ_3_NR))
/-- `N = H0`. -/
abbrev N : Subgroup ↥KU3 := H0
abbrev NU : Subgroup U := N.map KU3.subtype
theorem killN : KillsWitnessFree N := h0

abbrev MU : Subgroup U := (N ⊔ Subgroup.closure {x, y}).map KU3.subtype
theorem NU_le_MU : NU ≤ MU := Subgroup.map_mono le_sup_left
theorem x_M : Tx_3 ∈ MU :=
  ⟨x, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert _ _)), rfl⟩
theorem y_M : Tx_3 ∈ MU :=
  ⟨y, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))), rfl⟩

theorem X1_M : X1 ∈ MU := by
  rw [X1_dec_3]
  exact mul_mem (mul_mem (NU_le_MU (Hc_3_1_H0)) (NU_le_MU (Hc_3_2_H0))) (NU_le_MU (Hc_3_3_H0))

theorem X2_M : X2 ∈ MU := by
  rw [X2_dec_3]
  exact mul_mem (mul_mem (NU_le_MU (Hc_3_4_H0)) (NU_le_MU (Hc_3_2_H0))) (NU_le_MU (Hc_3_5_H0))

theorem X3_M : X3 ∈ MU := by
  rw [X3_dec_3]
  exact mul_mem (mul_mem (NU_le_MU (Hc_3_6_H0)) (NU_le_MU (Hc_3_7_H0))) (NU_le_MU (Hc_3_8_H0))

theorem X4_M : X4 ∈ MU := by
  rw [X4_dec_3]
  exact mul_mem (mul_mem (NU_le_MU (Hc_3_9_H0)) (NU_le_MU (Hc_3_10_H0))) (NU_le_MU (Hc_3_11_H0))

theorem X5_M : X5 ∈ MU := by
  rw [X5_dec_3]
  exact mul_mem (mul_mem (NU_le_MU (Hc_3_12_H0)) (NU_le_MU (Hc_3_2_H0))) (NU_le_MU (Hc_3_13_H0))

theorem X6_M : X6 ∈ MU := by
  rw [X6_dec_3]
  exact mul_mem (mul_mem (NU_le_MU (Hc_3_14_H0)) (NU_le_MU (Hc_3_15_H0))) (NU_le_MU (Hc_3_13_H0))

theorem X9_M : X9 ∈ MU := by
  rw [X9_dec_3]
  exact mul_mem (mul_mem (NU_le_MU (Hc_3_14_H0)) (NU_le_MU (Hc_3_16_H0))) (NU_le_MU (Hc_3_13_H0))

theorem X10_M : X10 ∈ MU := by
  rw [X10_dec_3]
  exact x_M

theorem Txm_3_N : Txm_3 ∈ NU := by
  rw [Txm_3_toph]
  exact one_mem _

theorem Tyn_3_N : Tyn_3 ∈ NU := by
  rw [Tyn_3_toph]
  exact one_mem _

theorem Tyx_3_N : Tyx_3 ∈ NU := by
  rw [Tyx_3_toph]
  exact one_mem _

theorem top : N ⊔ Subgroup.closure {x, y} = ⊤ := by
  have hle : KU3 ≤ MU :=
    (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_M, X2_M, X3_M, X4_M, X5_M, X6_M, X9_M, X10_M])
  exact eq_top_iff.2 fun z _ ↦ Subgroup.mem_of_mem_map_subtype (hle z.2)
theorem hx : x ^ 2 ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((x ^ 2 : ↥KU3) : U) = Txm_3 by rw [Subgroup.coe_pow]; exact (Txm_3_topeq).symm]
  exact Txm_3_N
theorem hy : y ^ 2 ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((y ^ 2 : ↥KU3) : U) = Tyn_3 by rw [Subgroup.coe_pow]; exact (Tyn_3_topeq).symm]
  exact Tyn_3_N
theorem hyx : y * x * y⁻¹ * (x ^ 1)⁻¹ ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((y * x * y⁻¹ * (x ^ 1)⁻¹ : ↥KU3) : U) = Tyx_3 by
    rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_inv,
      Subgroup.coe_pow]
    exact (Tyx_3_topeq).symm]
  exact Tyx_3_N
/-- **`K3` is killed up to a metacyclic top.** -/
theorem wit : KillTop ↥KU3 :=
  ⟨N, x, y, 2, 2, 1, killN, top, hx, hy, hyx, by decide, by decide, by decide⟩

end W3

end CDCompact.Fi23253
