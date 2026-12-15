/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Base
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Lit22

/-!
# `Fi₂₃` in dimension `253`: no witness-free simple quotient of `K1`

Part 3 of `Fi23/Fi23Four.lean`. `K1 = ⟨e, f, g, h, i, j⟩ = S₅ × S₃` (order `720`).
* Witness: `c0 = t0 z` with `c0⁴ = 1`, inverted by the involution `t0`, `r³ = 1`, and `c0²` is a
  product of `K1`-conjugates of `r^{±1}` (`CN30`). So `H0 = ⟨⟨c0²⟩⟩` (`= A₅`) is killed
  (`killsWitnessFree_of_witness`).
* `N = H0` (no abelian layer).
* Top: every generator of `K1` is a word in generators of `N` times a word in `x, y`
  (`DEC`), and `x^6, y^2, y x y⁻¹ x^{-5} ∈ N` (`TOPEQ`, `TOPH`), so `K1` has no witness-free
  simple quotient (`KillTop`, `noWitnessFreeQuotient_of_killsWitnessFree₂`).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Fi23253

open TauCeti TauCeti.Sporadic

namespace W1

theorem T0_1_K : T0_1 ∈ KU1 := by
  rw [T0_1_eq]
  exact X6_K1

theorem Zw_1_K : Zw_1 ∈ KU1 := by
  rw [Zw_1_eq]
  exact mul_mem (X5_K1) (X7_K1)

theorem C0_1_K : C0_1 ∈ KU1 := by
  rw [C0_1_eq]
  exact mul_mem (T0_1_K) (Zw_1_K)

theorem R_1_K : R_1 ∈ KU1 := by
  rw [R_1_eq]
  exact mul_mem (X5_K1) (X6_K1)

theorem Tx_1_K : Tx_1 ∈ KU1 := by
  rw [Tx_1_eq]
  exact mul_mem (mul_mem (X5_K1) (X8_K1)) (X9_K1)

theorem Ty_1_K : Ty_1 ∈ KU1 := by
  rw [Ty_1_eq]
  exact X8_K1

def c0 : ↥KU1 := ⟨C0_1, C0_1_K⟩
def t0 : ↥KU1 := ⟨T0_1, T0_1_K⟩
def r : ↥KU1 := ⟨R_1, R_1_K⟩
/-- The top elements `x, y`: `K1 = H0 ⊔ ⟨x, y⟩`. -/
def x : ↥KU1 := ⟨Tx_1, Tx_1_K⟩
def y : ↥KU1 := ⟨Ty_1, Ty_1_K⟩

/-- `H0 = ⟨⟨c0²⟩⟩`. -/
def H0 : Subgroup ↥KU1 := Subgroup.normalClosure {c0 ^ 2}
instance : H0.Normal := Subgroup.normalClosure_normal
abbrev H0U : Subgroup U := H0.map KU1.subtype
abbrev NRU : Subgroup U := (Subgroup.normalClosure {r}).map KU1.subtype
theorem coe_c0sq : ((c0 ^ 2 : ↥KU1) : U) = C0SQ_1 := by
  rw [Subgroup.coe_pow, pow_two]
  exact C0SQ_1_eq.symm
theorem c0sq_H0 : C0SQ_1 ∈ H0U :=
  ⟨c0 ^ 2, Subgroup.subset_normalClosure (Set.mem_singleton _), coe_c0sq⟩
theorem r_NR : R_1 ∈ NRU := ⟨r, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩

theorem C0SQ_1_NR : C0SQ_1 ∈ NRU := by
  rw [C0SQ_1_cn30]
  exact mul_mem (r_NR) (Subgroup.conj_mem_map_subtype (mul_mem (X6_K1) (X7_K1)) (inv_mem r_NR))

theorem Hc_1_1_H0 : Hc_1_1 ∈ H0U := by
  rw [Hc_1_1_eq]
  exact c0sq_H0

theorem Hc_1_2_H0 : Hc_1_2 ∈ H0U := by
  rw [Hc_1_2_eq]
  exact Subgroup.conj_mem_map_subtype (X5_K1) (c0sq_H0)

theorem Hc_1_3_H0 : Hc_1_3 ∈ H0U := by
  rw [Hc_1_3_eq]
  exact Subgroup.conj_mem_map_subtype (X10_K1) (c0sq_H0)

theorem hc0 : c0 ^ 4 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact C0_1_pow4)
theorem ht0 : t0 ^ 2 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact T0_1_pow2)
theorem htc0 : t0 * c0 * t0⁻¹ = c0⁻¹ :=
  Subtype.ext (by rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_inv]; exact T0_1_conj)
theorem hr : r ^ 3 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact R_1_pow3)
/-- `H0 = ⟨⟨c0²⟩⟩` lies in `⟨⟨r⟩⟩` (`CN30`), so it is killed (absolute witness). -/
theorem h0 : KillsWitnessFree H0 :=
  killsWitnessFree_of_witness H0 c0 t0 r hc0 ht0 htc0 hr le_rfl
    (Subgroup.normalClosure_le_normal (by
      rintro _ rfl
      apply Subgroup.mem_of_mem_map_subtype
      rw [coe_c0sq]
      exact C0SQ_1_NR))
/-- `N = H0`. -/
abbrev N : Subgroup ↥KU1 := H0
abbrev NU : Subgroup U := N.map KU1.subtype
theorem killN : KillsWitnessFree N := h0

abbrev MU : Subgroup U := (N ⊔ Subgroup.closure {x, y}).map KU1.subtype
theorem NU_le_MU : NU ≤ MU := Subgroup.map_mono le_sup_left
theorem x_M : Tx_1 ∈ MU :=
  ⟨x, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert _ _)), rfl⟩
theorem y_M : Ty_1 ∈ MU :=
  ⟨y, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))), rfl⟩

theorem X5_M : X5 ∈ MU := by
  rw [X5_dec_1]
  exact mul_mem (mul_mem (x_M) (x_M)) (x_M)

theorem X6_M : X6 ∈ MU := by
  rw [X6_dec_1]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (Hc_1_3_H0)) (NU_le_MU (Hc_1_1_H0))) (NU_le_MU (Hc_1_2_H0))) (NU_le_MU (Hc_1_3_H0))) (NU_le_MU (Hc_1_2_H0))) (NU_le_MU (Hc_1_3_H0))) (x_M)) (x_M)) (x_M)

theorem X7_M : X7 ∈ MU := by
  rw [X7_dec_1]
  exact mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (Hc_1_1_H0)) (NU_le_MU (Hc_1_2_H0))) (x_M)) (x_M)) (x_M)

theorem X8_M : X8 ∈ MU := by
  rw [X8_dec_1]
  exact y_M

theorem X9_M : X9 ∈ MU := by
  rw [X9_dec_1]
  exact mul_mem (mul_mem (x_M) (x_M)) (y_M)

theorem X10_M : X10 ∈ MU := by
  rw [X10_dec_1]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (Hc_1_2_H0)) (NU_le_MU (Hc_1_3_H0))) (NU_le_MU (Hc_1_2_H0))) (NU_le_MU (Hc_1_3_H0))) (NU_le_MU (Hc_1_2_H0))) (x_M)) (x_M)) (x_M)

theorem Txm_1_N : Txm_1 ∈ NU := by
  rw [Txm_1_toph]
  exact one_mem _

theorem Tyn_1_N : Tyn_1 ∈ NU := by
  rw [Tyn_1_toph]
  exact one_mem _

theorem Tyx_1_N : Tyx_1 ∈ NU := by
  rw [Tyx_1_toph]
  exact one_mem _

theorem top : N ⊔ Subgroup.closure {x, y} = ⊤ := by
  have hle : KU1 ≤ MU :=
    (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X5_M, X6_M, X7_M, X8_M, X9_M, X10_M])
  exact eq_top_iff.2 fun z _ ↦ Subgroup.mem_of_mem_map_subtype (hle z.2)
theorem hx : x ^ 6 ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((x ^ 6 : ↥KU1) : U) = Txm_1 by rw [Subgroup.coe_pow]; exact (Txm_1_topeq).symm]
  exact Txm_1_N
theorem hy : y ^ 2 ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((y ^ 2 : ↥KU1) : U) = Tyn_1 by rw [Subgroup.coe_pow]; exact (Tyn_1_topeq).symm]
  exact Tyn_1_N
theorem hyx : y * x * y⁻¹ * (x ^ 5)⁻¹ ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((y * x * y⁻¹ * (x ^ 5)⁻¹ : ↥KU1) : U) = Tyx_1 by
    rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_inv,
      Subgroup.coe_pow]
    exact (Tyx_1_topeq).symm]
  exact Tyx_1_N
/-- **`K1` is killed up to a metacyclic top.** -/
theorem wit : KillTop ↥KU1 :=
  ⟨N, x, y, 6, 2, 5, killN, top, hx, hy, hyx, by decide, by decide, by decide⟩

end W1

end CDCompact.Fi23253
