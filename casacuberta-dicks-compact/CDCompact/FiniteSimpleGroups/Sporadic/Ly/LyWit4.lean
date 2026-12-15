/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Ly.LyBase

/-!
# `Ly` in dimension `111`: no witness-free simple quotient of `K4`

Part 6 of `Ly/LyFour.lean`. `K4 = ⟨b, d, z⟩ = (2.A₇):D₈` (order `40320`).
* Witness: `c0` with `c0⁴ = 1`, inverted by the involution `t0`, and `r` (`r³ = 1`) a product of
  `K4`-conjugates of `c0²` (`EQ`). So `N = ⟨⟨r⟩⟩ ≤ ⟨⟨c0²⟩⟩` (`= `2.A₇``) is killed
  (`killsWitnessFree_of_witness`).
* Top: every generator of `K4` is a word in conjugates of `r^{±1}` times a word in `x, y`
  (`DEC`), and `x^4, y^2, y x y⁻¹ x^{-3} ∈ N` (`TOPEQ`, `TOPH`), so `K4` has no witness-free
  simple quotient (`KillTop`, `noWitnessFreeQuotient_of_killsWitnessFree₂`).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Ly111

open TauCeti TauCeti.Sporadic

namespace W4

theorem Cw_4_K : Cw_4 ∈ KU4 := by
  rw [Cw_4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X1_K4) (X3_K4)) (X1_K4)) (X3_K4)) (inv_mem X1_K4)) (X3_K4)

theorem C0_4_K : C0_4 ∈ KU4 := by
  rw [C0_4_eq]
  exact Cw_4_K

theorem Tw_4_K : Tw_4 ∈ KU4 := by
  rw [Tw_4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (X1_K4) (X1_K4)) (X3_K4)) (X2_K4)) (X3_K4)

theorem T0_4_K : T0_4 ∈ KU4 := by
  rw [T0_4_eq]
  exact mul_mem (mul_mem (Tw_4_K) (Tw_4_K)) (Tw_4_K)

theorem C0SQ_4_K : C0SQ_4 ∈ KU4 := by
  rw [C0SQ_4_eq]
  exact mul_mem (C0_4_K) (C0_4_K)

theorem R_4_K : R_4 ∈ KU4 := by
  rw [R_4_eq]
  exact mul_mem (C0SQ_4_K) (mul_mem (mul_mem (mul_mem (X1_K4) (X2_K4)) (C0SQ_4_K)) (inv_mem (mul_mem (X1_K4) (X2_K4))))

theorem Tx_4_K : Tx_4 ∈ KU4 := by
  rw [Tx_4_eq]
  exact X3_K4

theorem Ty_4_K : Ty_4 ∈ KU4 := by
  rw [Ty_4_eq]
  exact X2_K4

def c0 : ↥KU4 := ⟨C0_4, C0_4_K⟩
def t0 : ↥KU4 := ⟨T0_4, T0_4_K⟩
def r : ↥KU4 := ⟨R_4, R_4_K⟩
/-- The top elements `x, y`: `K4 = N ⊔ ⟨x, y⟩`. -/
def x : ↥KU4 := ⟨Tx_4, Tx_4_K⟩
def y : ↥KU4 := ⟨Ty_4, Ty_4_K⟩

theorem hc0 : c0 ^ 4 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact C0_4_pow4)
theorem ht0 : t0 ^ 2 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact T0_4_pow2)
theorem htc0 : t0 * c0 * t0⁻¹ = c0⁻¹ :=
  Subtype.ext (by rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_inv]; exact T0_4_conj)
theorem hr : r ^ 3 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact R_4_pow3)
theorem coe_c0sq : ((c0 ^ 2 : ↥KU4) : U) = C0SQ_4 := by
  rw [Subgroup.coe_pow, pow_two]
  exact C0SQ_4_eq.symm

/-- `N = H0 = ⟨⟨r⟩⟩`. -/
def N : Subgroup ↥KU4 := Subgroup.normalClosure {r}
instance : N.Normal := Subgroup.normalClosure_normal
abbrev NU : Subgroup U := N.map KU4.subtype
abbrev NCU : Subgroup U := (Subgroup.normalClosure {c0 ^ 2}).map KU4.subtype
theorem r_N : R_4 ∈ NU := ⟨r, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩
theorem c0sq_NC : C0SQ_4 ∈ NCU :=
  ⟨c0 ^ 2, Subgroup.subset_normalClosure (Set.mem_singleton _), coe_c0sq⟩

theorem R_4_NC : R_4 ∈ NCU := by
  rw [R_4_eq]
  exact mul_mem (c0sq_NC) (Subgroup.conj_mem_map_subtype (mul_mem (X1_K4) (X2_K4)) (c0sq_NC))

/-- `r` is a product of conjugates of `c0²`, so `⟨⟨r⟩⟩ ≤ ⟨⟨c0²⟩⟩`, and `⟨⟨r⟩⟩` is killed (absolute
witness). -/
theorem killN : KillsWitnessFree N :=
  killsWitnessFree_of_witness N c0 t0 r hc0 ht0 htc0 hr
    (Subgroup.normalClosure_le_normal (by
      rintro _ rfl
      exact Subgroup.mem_of_mem_map_subtype R_4_NC))
    le_rfl

theorem Hr_4_8_N : Hr_4_8 ∈ NU := by
  rw [Hr_4_8_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (X1_K4) (X1_K4)) (inv_mem r_N)

theorem Hr_4_61_N : Hr_4_61 ∈ NU := by
  rw [Hr_4_61_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem X1_K4) (X3_K4)) (X1_K4)) (X3_K4)) (X1_K4)) (r_N)

theorem Hr_4_1_N : Hr_4_1 ∈ NU := by
  rw [Hr_4_1_eq]
  exact r_N

theorem Txm_4_N : Txm_4 ∈ NU := by
  rw [Txm_4_toph]
  exact mul_mem (mul_mem (Hr_4_8_N) (Hr_4_61_N)) (Hr_4_1_N)

theorem Tyn_4_N : Tyn_4 ∈ NU := by
  rw [Tyn_4_toph]
  exact mul_mem (mul_mem (Hr_4_8_N) (Hr_4_61_N)) (Hr_4_1_N)

theorem Hr_4_37_N : Hr_4_37 ∈ NU := by
  rw [Hr_4_37_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (X2_K4) (inv_mem X1_K4)) (X3_K4)) (inv_mem X1_K4)) (r_N)

theorem Hr_4_26_N : Hr_4_26 ∈ NU := by
  rw [Hr_4_26_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (inv_mem X1_K4) (X3_K4)) (inv_mem X1_K4)) (inv_mem r_N)

theorem Tyx_4_N : Tyx_4 ∈ NU := by
  rw [Tyx_4_toph]
  exact mul_mem (Hr_4_37_N) (Hr_4_26_N)

abbrev MU : Subgroup U := (N ⊔ Subgroup.closure {x, y}).map KU4.subtype
theorem NU_le_MU : NU ≤ MU := Subgroup.map_mono le_sup_left
theorem x_M : Tx_4 ∈ MU :=
  ⟨x, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert _ _)), rfl⟩
theorem y_M : Ty_4 ∈ MU :=
  ⟨y, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))), rfl⟩

theorem Hr_4_6_N : Hr_4_6 ∈ NU := by
  rw [Hr_4_6_eq]
  exact Subgroup.conj_mem_map_subtype (inv_mem X1_K4) (inv_mem r_N)

theorem Hr_4_39_N : Hr_4_39 ∈ NU := by
  rw [Hr_4_39_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (X3_K4) (X1_K4)) (X3_K4)) (X1_K4)) (r_N)

theorem X1_M : X1 ∈ MU := by
  rw [X1_dec_4]
  exact mul_mem (mul_mem (NU_le_MU (Hr_4_6_N)) (NU_le_MU (Hr_4_39_N))) (NU_le_MU (Hr_4_1_N))

theorem X2_M : X2 ∈ MU := by
  rw [X2_dec_4]
  exact y_M

theorem X3_M : X3 ∈ MU := by
  rw [X3_dec_4]
  exact x_M

theorem top : N ⊔ Subgroup.closure {x, y} = ⊤ := by
  have hle : KU4 ≤ MU :=
    (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [X1_M, X2_M, X3_M])
  exact eq_top_iff.2 fun z _ ↦ Subgroup.mem_of_mem_map_subtype (hle z.2)
theorem hx : x ^ 4 ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((x ^ 4 : ↥KU4) : U) = Txm_4 by rw [Subgroup.coe_pow]; exact (Txm_4_topeq).symm]
  exact Txm_4_N
theorem hy : y ^ 2 ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((y ^ 2 : ↥KU4) : U) = Tyn_4 by rw [Subgroup.coe_pow]; exact (Tyn_4_topeq).symm]
  exact Tyn_4_N
theorem hyx : y * x * y⁻¹ * (x ^ 3)⁻¹ ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((y * x * y⁻¹ * (x ^ 3)⁻¹ : ↥KU4) : U) = Tyx_4 by
    rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_inv,
      Subgroup.coe_pow]
    exact (Tyx_4_topeq).symm]
  exact Tyx_4_N
/-- **`K4` is killed up to a metacyclic top.** -/
theorem wit : KillTop ↥KU4 :=
  ⟨N, x, y, 4, 2, 3, killN, top, hx, hy, hyx, by decide, by decide, by decide⟩

end W4

end CDCompact.Ly111
