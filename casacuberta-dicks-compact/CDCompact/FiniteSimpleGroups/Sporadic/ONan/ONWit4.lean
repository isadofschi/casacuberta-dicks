/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONBase
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONLit4

/-!
# `O'N` in dimension `154`: no witness-free simple quotient of `K4`

Part 6 of `ONan/ONFour.lean`. `K4 = ⟨a, b, c, d, f, g⟩ = 4.L₃(4).2 = C(2A)` (order `161280`).
* Witness: `c0` with `c0⁴ = 1`, inverted by the involution `t0`, `r³ = 1`, and `c0²` is a product
  of `K4`-conjugates of `r^{±1}` (`CN30`). So `H0 = ⟨⟨c0²⟩⟩` is killed (`killsWitnessFree_of_witness`).
* `N = H0`.
* Top: every generator of `K4` is a word in generators of `N` times a word in `x, y`
  (`DEC`), and `x^2, y^2, y x y⁻¹ x^{-1} ∈ N` (`TOPEQ`, `TOPH`), so `K4` has no witness-free
  simple quotient (`KillTop`, `noWitnessFreeQuotient_of_killsWitnessFree₂`).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.ON154

open TauCeti TauCeti.Sporadic

namespace W4

theorem C0_4_K : C0_4 ∈ KU4 := by
  rw [C0_4_eq]
  exact X4_K4

theorem T0_4_K : T0_4 ∈ KU4 := by
  rw [T0_4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (X5_K4) (X6_K4)) (X4_K4)) (X5_K4)) (X6_K4)

theorem R_4_K : R_4 ∈ KU4 := by
  rw [R_4_eq]
  exact mul_mem (X1_K4) (X2_K4)

theorem Tx_4_K : Tx_4 ∈ KU4 := by
  rw [Tx_4_eq]
  exact X4_K4

def c0 : ↥KU4 := ⟨C0_4, C0_4_K⟩
def t0 : ↥KU4 := ⟨T0_4, T0_4_K⟩
def r : ↥KU4 := ⟨R_4, R_4_K⟩
/-- The top elements `x, y`: `K4 = N ⊔ ⟨x, y⟩`. -/
def x : ↥KU4 := ⟨Tx_4, Tx_4_K⟩
def y : ↥KU4 := x

/-- `H0 = ⟨⟨c0²⟩⟩`. -/
def H0 : Subgroup ↥KU4 := Subgroup.normalClosure {c0 ^ 2}
instance : H0.Normal := Subgroup.normalClosure_normal
abbrev H0U : Subgroup U := H0.map KU4.subtype
abbrev NRU : Subgroup U := (Subgroup.normalClosure {r}).map KU4.subtype
theorem coe_c0sq : ((c0 ^ 2 : ↥KU4) : U) = C0SQ_4 := by
  rw [Subgroup.coe_pow, pow_two]
  exact C0SQ_4_eq.symm
theorem c0sq_H0 : C0SQ_4 ∈ H0U :=
  ⟨c0 ^ 2, Subgroup.subset_normalClosure (Set.mem_singleton _), coe_c0sq⟩
theorem r_NR : R_4 ∈ NRU := ⟨r, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩

theorem C0SQ_4_NR : C0SQ_4 ∈ NRU := by
  rw [C0SQ_4_cn30]
  exact mul_mem (mul_mem (mul_mem (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (X1_K4) (X2_K4)) (X5_K4)) (r_NR)) (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (X2_K4) (X6_K4)) (X5_K4)) (inv_mem r_NR))) (Subgroup.conj_mem_map_subtype (X5_K4) (r_NR))) (Subgroup.conj_mem_map_subtype (mul_mem (X6_K4) (X5_K4)) (inv_mem r_NR))

theorem Hc_4_1_H0 : Hc_4_1 ∈ H0U := by
  rw [Hc_4_1_eq]
  exact c0sq_H0

theorem Hc_4_2_H0 : Hc_4_2 ∈ H0U := by
  rw [Hc_4_2_eq]
  exact Subgroup.conj_mem_map_subtype (X2_K4) (c0sq_H0)

theorem Hc_4_3_H0 : Hc_4_3 ∈ H0U := by
  rw [Hc_4_3_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (X4_K4) (X2_K4)) (c0sq_H0)

theorem Hc_4_4_H0 : Hc_4_4 ∈ H0U := by
  rw [Hc_4_4_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (X5_K4) (X2_K4)) (c0sq_H0)

theorem Hc_4_5_H0 : Hc_4_5 ∈ H0U := by
  rw [Hc_4_5_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (X6_K4) (X5_K4)) (X2_K4)) (c0sq_H0)

theorem hc0 : c0 ^ 4 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact C0_4_pow4)
theorem ht0 : t0 ^ 2 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact T0_4_pow2)
theorem htc0 : t0 * c0 * t0⁻¹ = c0⁻¹ :=
  Subtype.ext (by rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_inv]; exact T0_4_conj)
theorem hr : r ^ 3 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact R_4_pow3)
/-- `H0 = ⟨⟨c0²⟩⟩` lies in `⟨⟨r⟩⟩` (`CN30`), so it is killed (absolute witness). -/
theorem h0 : KillsWitnessFree H0 :=
  killsWitnessFree_of_witness H0 c0 t0 r hc0 ht0 htc0 hr le_rfl
    (Subgroup.normalClosure_le_normal (by
      rintro _ rfl
      apply Subgroup.mem_of_mem_map_subtype
      rw [coe_c0sq]
      exact C0SQ_4_NR))

/-- `N = H0`. -/
abbrev N : Subgroup ↥KU4 := H0
abbrev NU : Subgroup U := N.map KU4.subtype
theorem killN : KillsWitnessFree N := h0

abbrev MU : Subgroup U := (N ⊔ Subgroup.closure {x, y}).map KU4.subtype
theorem NU_le_MU : NU ≤ MU := Subgroup.map_mono le_sup_left
theorem x_M : Tx_4 ∈ MU :=
  ⟨x, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert _ _)), rfl⟩
theorem y_M : Tx_4 ∈ MU :=
  ⟨y, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))), rfl⟩

theorem X1_M : X1 ∈ MU := by
  rw [X1_dec_4]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (Hc_4_3_H0)) (NU_le_MU (Hc_4_2_H0))) (NU_le_MU (Hc_4_4_H0))) (NU_le_MU (Hc_4_3_H0))) (NU_le_MU (Hc_4_5_H0))) (NU_le_MU (Hc_4_4_H0))) (NU_le_MU (Hc_4_5_H0))) (NU_le_MU (Hc_4_3_H0))) (NU_le_MU (Hc_4_4_H0))

theorem X2_M : X2 ∈ MU := by
  rw [X2_dec_4]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (Hc_4_3_H0)) (NU_le_MU (Hc_4_4_H0))) (NU_le_MU (Hc_4_1_H0))) (NU_le_MU (Hc_4_3_H0))) (NU_le_MU (Hc_4_2_H0))) (NU_le_MU (Hc_4_4_H0))) (NU_le_MU (Hc_4_3_H0))) (NU_le_MU (Hc_4_4_H0))

theorem X3_M : X3 ∈ MU := by
  rw [X3_dec_4]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (Hc_4_1_H0)) (NU_le_MU (Hc_4_3_H0))) (NU_le_MU (Hc_4_2_H0))) (NU_le_MU (Hc_4_4_H0))) (NU_le_MU (Hc_4_3_H0))) (NU_le_MU (Hc_4_5_H0))) (NU_le_MU (Hc_4_4_H0))) (NU_le_MU (Hc_4_5_H0))) (NU_le_MU (Hc_4_3_H0))) (NU_le_MU (Hc_4_4_H0))

theorem X4_M : X4 ∈ MU := by
  rw [X4_dec_4]
  exact x_M

theorem X5_M : X5 ∈ MU := by
  rw [X5_dec_4]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (Hc_4_1_H0)) (NU_le_MU (Hc_4_3_H0))) (NU_le_MU (Hc_4_1_H0))) (NU_le_MU (Hc_4_4_H0))) (NU_le_MU (Hc_4_3_H0))) (NU_le_MU (Hc_4_4_H0))) (NU_le_MU (Hc_4_1_H0))) (NU_le_MU (Hc_4_3_H0))

theorem X6_M : X6 ∈ MU := by
  rw [X6_dec_4]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (Hc_4_5_H0)) (NU_le_MU (Hc_4_2_H0))) (NU_le_MU (Hc_4_3_H0))) (NU_le_MU (Hc_4_4_H0))) (NU_le_MU (Hc_4_2_H0))) (NU_le_MU (Hc_4_5_H0))) (NU_le_MU (Hc_4_1_H0))) (NU_le_MU (Hc_4_3_H0))) (NU_le_MU (Hc_4_4_H0))) (NU_le_MU (Hc_4_3_H0))) (NU_le_MU (Hc_4_5_H0))) (x_M)

theorem Txm_4_N : Txm_4 ∈ NU := by
  rw [Txm_4_toph]
  exact Hc_4_1_H0

theorem Tyn_4_N : Tyn_4 ∈ NU := by
  rw [Tyn_4_toph]
  exact Hc_4_1_H0

theorem Tyx_4_N : Tyx_4 ∈ NU := by
  rw [Tyx_4_toph]
  exact one_mem _

theorem top : N ⊔ Subgroup.closure {x, y} = ⊤ := by
  have hle : KU4 ≤ MU :=
    (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_M, X2_M, X3_M, X4_M, X5_M, X6_M])
  exact eq_top_iff.2 fun z _ ↦ Subgroup.mem_of_mem_map_subtype (hle z.2)
theorem hx : x ^ 2 ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((x ^ 2 : ↥KU4) : U) = Txm_4 by rw [Subgroup.coe_pow]; exact (Txm_4_topeq).symm]
  exact Txm_4_N
theorem hy : y ^ 2 ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((y ^ 2 : ↥KU4) : U) = Tyn_4 by rw [Subgroup.coe_pow]; exact (Tyn_4_topeq).symm]
  exact Tyn_4_N
theorem hyx : y * x * y⁻¹ * (x ^ 1)⁻¹ ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((y * x * y⁻¹ * (x ^ 1)⁻¹ : ↥KU4) : U) = Tyx_4 by
    rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_inv,
      Subgroup.coe_pow]
    exact (Tyx_4_topeq).symm]
  exact Tyx_4_N
/-- **`K4` is killed up to a metacyclic top.** -/
theorem wit : KillTop ↥KU4 :=
  ⟨N, x, y, 2, 2, 1, killN, top, hx, hy, hyx, by decide, by decide, by decide⟩

end W4

end CDCompact.ON154
