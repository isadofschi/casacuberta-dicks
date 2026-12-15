/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Ly.LyBase

/-!
# `Ly` in dimension `111`: no witness-free simple quotient of `K3`

Part 5 of `Ly/LyFour.lean`. `K3 = ⟨b, d, g⟩ = G₂(5)` (order `5859000000`).
* Witness: `c0` with `c0⁴ = 1`, inverted by the involution `t0`, and `r` (`r³ = 1`) a product of
  `K3`-conjugates of `c0²` (`EQ`). So `N = ⟨⟨r⟩⟩ ≤ ⟨⟨c0²⟩⟩` (`= all of `K3``) is killed
  (`killsWitnessFree_of_witness`).
* Every generator of `K3` is a product of conjugates of `r^{±1}` (`DEC`), so `K3 = N` is killed
  (`killTop_of_killsWitnessFree_top`).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Ly111

open TauCeti TauCeti.Sporadic

namespace W3

theorem Tw_3_K : Tw_3 ∈ KU3 := by
  rw [Tw_3_eq]
  exact X2_K3

theorem T0_3_K : T0_3 ∈ KU3 := by
  rw [T0_3_eq]
  exact mul_mem (Tw_3_K) (Tw_3_K)

theorem Bw_3_K : Bw_3 ∈ KU3 := by
  rw [Bw_3_eq]
  exact mul_mem (X2_K3) (X4_K3)

theorem B0_3_K : B0_3 ∈ KU3 := by
  rw [B0_3_eq]
  exact mul_mem (mul_mem (Bw_3_K) (Bw_3_K)) (Bw_3_K)

theorem C0_3_K : C0_3 ∈ KU3 := by
  rw [C0_3_eq]
  exact mul_mem (T0_3_K) (B0_3_K)

theorem C0SQ_3_K : C0SQ_3 ∈ KU3 := by
  rw [C0SQ_3_eq]
  exact mul_mem (C0_3_K) (C0_3_K)

theorem R_3_K : R_3 ∈ KU3 := by
  rw [R_3_eq]
  exact mul_mem (C0SQ_3_K) (mul_mem (mul_mem (X1_K3) (C0SQ_3_K)) (inv_mem (X1_K3)))

def c0 : ↥KU3 := ⟨C0_3, C0_3_K⟩
def t0 : ↥KU3 := ⟨T0_3, T0_3_K⟩
def r : ↥KU3 := ⟨R_3, R_3_K⟩

theorem hc0 : c0 ^ 4 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact C0_3_pow4)
theorem ht0 : t0 ^ 2 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact T0_3_pow2)
theorem htc0 : t0 * c0 * t0⁻¹ = c0⁻¹ :=
  Subtype.ext (by rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_inv]; exact T0_3_conj)
theorem hr : r ^ 3 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact R_3_pow3)
theorem coe_c0sq : ((c0 ^ 2 : ↥KU3) : U) = C0SQ_3 := by
  rw [Subgroup.coe_pow, pow_two]
  exact C0SQ_3_eq.symm

/-- `N = H0 = ⟨⟨r⟩⟩`. -/
def N : Subgroup ↥KU3 := Subgroup.normalClosure {r}
instance : N.Normal := Subgroup.normalClosure_normal
abbrev NU : Subgroup U := N.map KU3.subtype
abbrev NCU : Subgroup U := (Subgroup.normalClosure {c0 ^ 2}).map KU3.subtype
theorem r_N : R_3 ∈ NU := ⟨r, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩
theorem c0sq_NC : C0SQ_3 ∈ NCU :=
  ⟨c0 ^ 2, Subgroup.subset_normalClosure (Set.mem_singleton _), coe_c0sq⟩

theorem R_3_NC : R_3 ∈ NCU := by
  rw [R_3_eq]
  exact mul_mem (c0sq_NC) (Subgroup.conj_mem_map_subtype (X1_K3) (c0sq_NC))

/-- `r` is a product of conjugates of `c0²`, so `⟨⟨r⟩⟩ ≤ ⟨⟨c0²⟩⟩`, and `⟨⟨r⟩⟩` is killed (absolute
witness). -/
theorem killN : KillsWitnessFree N :=
  killsWitnessFree_of_witness N c0 t0 r hc0 ht0 htc0 hr
    (Subgroup.normalClosure_le_normal (by
      rintro _ rfl
      exact Subgroup.mem_of_mem_map_subtype R_3_NC))
    le_rfl

theorem Hr_3_30_N : Hr_3_30 ∈ NU := by
  rw [Hr_3_30_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (inv_mem X1_K3) (inv_mem X1_K3)) (inv_mem r_N)

theorem Hr_3_12_N : Hr_3_12 ∈ NU := by
  rw [Hr_3_12_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (X1_K3) (X1_K3)) (inv_mem r_N)

theorem Hr_3_1_N : Hr_3_1 ∈ NU := by
  rw [Hr_3_1_eq]
  exact r_N

theorem Hr_3_4_N : Hr_3_4 ∈ NU := by
  rw [Hr_3_4_eq]
  exact Subgroup.conj_mem_map_subtype (X1_K3) (inv_mem r_N)

theorem X1_N : X1 ∈ NU := by
  rw [X1_dec_3]
  exact mul_mem (mul_mem (mul_mem (Hr_3_30_N) (Hr_3_12_N)) (Hr_3_1_N)) (Hr_3_4_N)

theorem Hr_3_488_N : Hr_3_488 ∈ NU := by
  rw [Hr_3_488_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (X1_K3) (inv_mem X4_K3)) (X1_K3)) (X4_K3)) (X4_K3)) (inv_mem r_N)

theorem Hr_3_196_N : Hr_3_196 ∈ NU := by
  rw [Hr_3_196_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (X2_K3) (X4_K3)) (X2_K3)) (X4_K3)) (inv_mem r_N)

theorem Hr_3_2_N : Hr_3_2 ∈ NU := by
  rw [Hr_3_2_eq]
  exact inv_mem r_N

theorem Hr_3_114_N : Hr_3_114 ∈ NU := by
  rw [Hr_3_114_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (inv_mem X4_K3) (X2_K3)) (X4_K3)) (inv_mem r_N)

theorem X2_N : X2 ∈ NU := by
  rw [X2_dec_3]
  exact mul_mem (mul_mem (mul_mem (Hr_3_488_N) (Hr_3_196_N)) (Hr_3_2_N)) (Hr_3_114_N)

theorem Hr_3_36_N : Hr_3_36 ∈ NU := by
  rw [Hr_3_36_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (inv_mem X4_K3) (inv_mem X1_K3)) (inv_mem r_N)

theorem Hr_3_131_N : Hr_3_131 ∈ NU := by
  rw [Hr_3_131_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (X1_K3) (X1_K3)) (X4_K3)) (X1_K3)) (r_N)

theorem X4_N : X4 ∈ NU := by
  rw [X4_dec_3]
  exact mul_mem (mul_mem (mul_mem (Hr_3_36_N) (Hr_3_131_N)) (Hr_3_1_N)) (Hr_3_4_N)

/-- **`K3` is killed**: `K3 = ⟨⟨r⟩⟩`. -/
theorem wit : KillTop ↥KU3 := by
  have hle : KU3 ≤ NU :=
    (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [X1_N, X2_N, X4_N])
  exact killTop_of_killsWitnessFree_top (killN.mono fun z _ ↦ Subgroup.mem_of_mem_map_subtype (hle z.2))

end W3

end CDCompact.Ly111
