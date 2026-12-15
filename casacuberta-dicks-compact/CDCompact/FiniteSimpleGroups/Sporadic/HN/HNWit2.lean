/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.HN.HNBase
import CDCompact.FiniteSimpleGroups.Sporadic.HN.HNLit4

/-!
# `HN` in dimension `133`: no witness-free simple quotient of `K2`

Part 4 of `HN/HNFour.lean`. `K2 = ⟨a, d, c, t⟩ = S₇` (order `5040`).
* Witness: `c0 = t0 z` with `c0⁴ = 1`, inverted by the involution `t0`, `r³ = 1`, and `c0²` is a
  product of `K2`-conjugates of `r^{±1}` (`CN30`). So `H0 = ⟨⟨c0²⟩⟩` (`= A₇`) is killed
  (`killsWitnessFree_of_witness`).
* `N = H0` (no abelian layer).
* Top: every generator of `K2` is a word in generators of `N` times a word in `x, y`
  (`DEC`), and `x^2, y^2, y x y⁻¹ x^{-1} ∈ N` (`TOPEQ`, `TOPH`), so `K2` has no witness-free
  simple quotient (`KillTop`, `noWitnessFreeQuotient_of_killsWitnessFree₂`).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.HN133

open TauCeti TauCeti.Sporadic

namespace W2

theorem T0_2_K : T0_2 ∈ KU2 := by
  rw [T0_2_eq]
  exact X2_K2

theorem Zw_2_K : Zw_2 ∈ KU2 := by
  rw [Zw_2_eq]
  exact mul_mem (X1_K2) (X2_K2)

theorem C0_2_K : C0_2 ∈ KU2 := by
  rw [C0_2_eq]
  exact mul_mem (T0_2_K) (Zw_2_K)

theorem R_2_K : R_2 ∈ KU2 := by
  rw [R_2_eq]
  exact mul_mem (X2_K2) (X5_K2)

theorem Tx_2_K : Tx_2 ∈ KU2 := by
  rw [Tx_2_eq]
  exact X1_K2

def c0 : ↥KU2 := ⟨C0_2, C0_2_K⟩
def t0 : ↥KU2 := ⟨T0_2, T0_2_K⟩
def r : ↥KU2 := ⟨R_2, R_2_K⟩
/-- The top elements `x, y`: `K2 = H0 ⊔ ⟨x, y⟩`. -/
def x : ↥KU2 := ⟨Tx_2, Tx_2_K⟩
def y : ↥KU2 := x

/-- `H0 = ⟨⟨c0²⟩⟩`. -/
def H0 : Subgroup ↥KU2 := Subgroup.normalClosure {c0 ^ 2}
instance : H0.Normal := Subgroup.normalClosure_normal
abbrev H0U : Subgroup U := H0.map KU2.subtype
abbrev NRU : Subgroup U := (Subgroup.normalClosure {r}).map KU2.subtype
theorem coe_c0sq : ((c0 ^ 2 : ↥KU2) : U) = C0SQ_2 := by
  rw [Subgroup.coe_pow, pow_two]
  exact C0SQ_2_eq.symm
theorem c0sq_H0 : C0SQ_2 ∈ H0U :=
  ⟨c0 ^ 2, Subgroup.subset_normalClosure (Set.mem_singleton _), coe_c0sq⟩
theorem r_NR : R_2 ∈ NRU := ⟨r, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩

theorem C0SQ_2_NR : C0SQ_2 ∈ NRU := by
  rw [C0SQ_2_cn30]
  exact mul_mem (Subgroup.conj_mem_map_subtype (inv_mem X5_K2) (r_NR)) (Subgroup.conj_mem_map_subtype (mul_mem (X1_K2) (inv_mem X5_K2)) (r_NR))

theorem Hc_2_1_H0 : Hc_2_1 ∈ H0U := by
  rw [Hc_2_1_eq]
  exact c0sq_H0

theorem Hc_2_2_H0 : Hc_2_2 ∈ H0U := by
  rw [Hc_2_2_eq]
  exact Subgroup.conj_mem_map_subtype (X5_K2) (c0sq_H0)

theorem Hc_2_3_H0 : Hc_2_3 ∈ H0U := by
  rw [Hc_2_3_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (X2_K2) (X5_K2)) (c0sq_H0)

theorem Hc_2_4_H0 : Hc_2_4 ∈ H0U := by
  rw [Hc_2_4_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (X4_K2) (X2_K2)) (X5_K2)) (c0sq_H0)

theorem hc0 : c0 ^ 4 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact C0_2_pow4)
theorem ht0 : t0 ^ 2 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact T0_2_pow2)
theorem htc0 : t0 * c0 * t0⁻¹ = c0⁻¹ :=
  Subtype.ext (by rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_inv]; exact T0_2_conj)
theorem hr : r ^ 3 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact R_2_pow3)
/-- `H0 = ⟨⟨c0²⟩⟩` lies in `⟨⟨r⟩⟩` (`CN30`), so it is killed (absolute witness). -/
theorem h0 : KillsWitnessFree H0 :=
  killsWitnessFree_of_witness H0 c0 t0 r hc0 ht0 htc0 hr le_rfl
    (Subgroup.normalClosure_le_normal (by
      rintro _ rfl
      apply Subgroup.mem_of_mem_map_subtype
      rw [coe_c0sq]
      exact C0SQ_2_NR))
/-- `N = H0`. -/
abbrev N : Subgroup ↥KU2 := H0
abbrev NU : Subgroup U := N.map KU2.subtype
theorem killN : KillsWitnessFree N := h0

abbrev MU : Subgroup U := (N ⊔ Subgroup.closure {x, y}).map KU2.subtype
theorem NU_le_MU : NU ≤ MU := Subgroup.map_mono le_sup_left
theorem x_M : Tx_2 ∈ MU :=
  ⟨x, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert _ _)), rfl⟩
theorem y_M : Tx_2 ∈ MU :=
  ⟨y, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))), rfl⟩

theorem X1_M : X1 ∈ MU := by
  rw [X1_dec_2]
  exact x_M

theorem X2_M : X2 ∈ MU := by
  rw [X2_dec_2]
  exact mul_mem (mul_mem (NU_le_MU (Hc_2_2_H0)) (NU_le_MU (Hc_2_3_H0))) (NU_le_MU (Hc_2_2_H0))

theorem X4_M : X4 ∈ MU := by
  rw [X4_dec_2]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (Hc_2_3_H0)) (NU_le_MU (Hc_2_1_H0))) (NU_le_MU (Hc_2_4_H0))) (NU_le_MU (Hc_2_3_H0))) (NU_le_MU (Hc_2_1_H0))) (NU_le_MU (Hc_2_4_H0))) (NU_le_MU (Hc_2_3_H0))

theorem X5_M : X5 ∈ MU := by
  rw [X5_dec_2]
  exact mul_mem (mul_mem (mul_mem (NU_le_MU (Hc_2_1_H0)) (NU_le_MU (Hc_2_2_H0))) (NU_le_MU (Hc_2_1_H0))) (NU_le_MU (Hc_2_2_H0))

theorem Txm_2_N : Txm_2 ∈ NU := by
  rw [Txm_2_toph]
  exact Hc_2_1_H0

theorem Tyn_2_N : Tyn_2 ∈ NU := by
  rw [Tyn_2_toph]
  exact Hc_2_1_H0

theorem Tyx_2_N : Tyx_2 ∈ NU := by
  rw [Tyx_2_toph]
  exact one_mem _

theorem top : N ⊔ Subgroup.closure {x, y} = ⊤ := by
  have hle : KU2 ≤ MU :=
    (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl)
    exacts [X1_M, X2_M, X4_M, X5_M])
  exact eq_top_iff.2 fun z _ ↦ Subgroup.mem_of_mem_map_subtype (hle z.2)
theorem hx : x ^ 2 ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((x ^ 2 : ↥KU2) : U) = Txm_2 by rw [Subgroup.coe_pow]; exact (Txm_2_topeq).symm]
  exact Txm_2_N
theorem hy : y ^ 2 ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((y ^ 2 : ↥KU2) : U) = Tyn_2 by rw [Subgroup.coe_pow]; exact (Tyn_2_topeq).symm]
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
  ⟨N, x, y, 2, 2, 1, killN, top, hx, hy, hyx, by decide, by decide, by decide⟩

end W2

end CDCompact.HN133
