/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Ly.LyBase

/-!
# `Ly` in dimension `111`: no witness-free simple quotient of `K1`

Part 3 of `Ly/LyFour.lean`. `K1 = ⟨d, z, g⟩ = 3.McL` (order `2694384000`).
* Witness: `c0` with `c0⁴ = 1`, inverted by the involution `t0`, and `r` (`r³ = 1`) a product of
  `K1`-conjugates of `c0²` (`EQ`). So `N = ⟨⟨r⟩⟩ ≤ ⟨⟨c0²⟩⟩` (`= all of `K1``) is killed
  (`killsWitnessFree_of_witness`).
* Every generator of `K1` is a product of conjugates of `r^{±1}` (`DEC`), so `K1 = N` is killed
  (`killTop_of_killsWitnessFree_top`).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Ly111

open TauCeti TauCeti.Sporadic

namespace W1

theorem Tw_1_K : Tw_1 ∈ KU1 := by
  rw [Tw_1_eq]
  exact X2_K1

theorem T0_1_K : T0_1 ∈ KU1 := by
  rw [T0_1_eq]
  exact mul_mem (Tw_1_K) (Tw_1_K)

theorem Bw_1_K : Bw_1 ∈ KU1 := by
  rw [Bw_1_eq]
  exact mul_mem (X2_K1) (X4_K1)

theorem B0_1_K : B0_1 ∈ KU1 := by
  rw [B0_1_eq]
  exact mul_mem (mul_mem (Bw_1_K) (Bw_1_K)) (Bw_1_K)

theorem C0_1_K : C0_1 ∈ KU1 := by
  rw [C0_1_eq]
  exact mul_mem (T0_1_K) (B0_1_K)

theorem C0SQ_1_K : C0SQ_1 ∈ KU1 := by
  rw [C0SQ_1_eq]
  exact mul_mem (C0_1_K) (C0_1_K)

theorem R_1_K : R_1 ∈ KU1 := by
  rw [R_1_eq]
  exact mul_mem (C0SQ_1_K) (mul_mem (mul_mem (mul_mem (mul_mem (X2_K1) (X4_K1)) (X3_K1)) (C0SQ_1_K)) (inv_mem (mul_mem (mul_mem (X2_K1) (X4_K1)) (X3_K1))))

def c0 : ↥KU1 := ⟨C0_1, C0_1_K⟩
def t0 : ↥KU1 := ⟨T0_1, T0_1_K⟩
def r : ↥KU1 := ⟨R_1, R_1_K⟩

theorem hc0 : c0 ^ 4 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact C0_1_pow4)
theorem ht0 : t0 ^ 2 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact T0_1_pow2)
theorem htc0 : t0 * c0 * t0⁻¹ = c0⁻¹ :=
  Subtype.ext (by rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_inv]; exact T0_1_conj)
theorem hr : r ^ 3 = 1 := Subtype.ext (by rw [Subgroup.coe_pow, Subgroup.coe_one]; exact R_1_pow3)
theorem coe_c0sq : ((c0 ^ 2 : ↥KU1) : U) = C0SQ_1 := by
  rw [Subgroup.coe_pow, pow_two]
  exact C0SQ_1_eq.symm

/-- `N = H0 = ⟨⟨r⟩⟩`. -/
def N : Subgroup ↥KU1 := Subgroup.normalClosure {r}
instance : N.Normal := Subgroup.normalClosure_normal
abbrev NU : Subgroup U := N.map KU1.subtype
abbrev NCU : Subgroup U := (Subgroup.normalClosure {c0 ^ 2}).map KU1.subtype
theorem r_N : R_1 ∈ NU := ⟨r, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩
theorem c0sq_NC : C0SQ_1 ∈ NCU :=
  ⟨c0 ^ 2, Subgroup.subset_normalClosure (Set.mem_singleton _), coe_c0sq⟩

theorem R_1_NC : R_1 ∈ NCU := by
  rw [R_1_eq]
  exact mul_mem (c0sq_NC) (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (X2_K1) (X4_K1)) (X3_K1)) (c0sq_NC))

/-- `r` is a product of conjugates of `c0²`, so `⟨⟨r⟩⟩ ≤ ⟨⟨c0²⟩⟩`, and `⟨⟨r⟩⟩` is killed (absolute
witness). -/
theorem killN : KillsWitnessFree N :=
  killsWitnessFree_of_witness N c0 t0 r hc0 ht0 htc0 hr
    (Subgroup.normalClosure_le_normal (by
      rintro _ rfl
      exact Subgroup.mem_of_mem_map_subtype R_1_NC))
    le_rfl

theorem Hr_1_8677_N : Hr_1_8677 ∈ NU := by
  rw [Hr_1_8677_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X2_K1) (inv_mem X4_K1)) (inv_mem X3_K1)) (inv_mem X4_K1)) (inv_mem X4_K1)) (inv_mem X3_K1)) (r_N)

theorem Hr_1_305_N : Hr_1_305 ∈ NU := by
  rw [Hr_1_305_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (inv_mem X4_K1) (inv_mem X4_K1)) (X2_K1)) (r_N)

theorem X2_N : X2 ∈ NU := by
  rw [X2_dec_1]
  exact mul_mem (Hr_1_8677_N) (Hr_1_305_N)

theorem Hr_1_154_N : Hr_1_154 ∈ NU := by
  rw [Hr_1_154_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (X3_K1) (inv_mem X4_K1)) (X3_K1)) (inv_mem r_N)

theorem Hr_1_395_N : Hr_1_395 ∈ NU := by
  rw [Hr_1_395_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (X2_K1) (X4_K1)) (X3_K1)) (X4_K1)) (r_N)

theorem Hr_1_4_N : Hr_1_4 ∈ NU := by
  rw [Hr_1_4_eq]
  exact Subgroup.conj_mem_map_subtype (X2_K1) (inv_mem r_N)

theorem Hr_1_280_N : Hr_1_280 ∈ NU := by
  rw [Hr_1_280_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (inv_mem X4_K1) (X3_K1)) (X3_K1)) (inv_mem r_N)

theorem Hr_1_53_N : Hr_1_53 ∈ NU := by
  rw [Hr_1_53_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (inv_mem X3_K1) (X2_K1)) (r_N)

theorem Hr_1_50_N : Hr_1_50 ∈ NU := by
  rw [Hr_1_50_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (inv_mem X2_K1) (inv_mem X3_K1)) (inv_mem r_N)

theorem Hk_1_1_N : Hk_1_1 ∈ NU := by
  rw [Hk_1_1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Hr_1_53_N) (Hr_1_50_N)) (Hr_1_53_N)) (Hr_1_50_N)) (Hr_1_53_N)) (Hr_1_50_N)) (Hr_1_53_N)) (Hr_1_50_N)

theorem X3_N : X3 ∈ NU := by
  rw [X3_dec_1]
  exact mul_mem (mul_mem (mul_mem (mul_mem (Hr_1_154_N) (Hr_1_395_N)) (Hr_1_4_N)) (Hr_1_280_N)) (Hk_1_1_N)

theorem Hr_1_1697_N : Hr_1_1697 ∈ NU := by
  rw [Hr_1_1697_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (X2_K1) (X4_K1)) (X3_K1)) (inv_mem X2_K1)) (X3_K1)) (r_N)

theorem Hr_1_516_N : Hr_1_516 ∈ NU := by
  rw [Hr_1_516_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (X3_K1) (X2_K1)) (X4_K1)) (X3_K1)) (inv_mem r_N)

theorem X4_N : X4 ∈ NU := by
  rw [X4_dec_1]
  exact mul_mem (Hr_1_1697_N) (Hr_1_516_N)

/-- **`K1` is killed**: `K1 = ⟨⟨r⟩⟩`. -/
theorem wit : KillTop ↥KU1 := by
  have hle : KU1 ≤ NU :=
    (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [X2_N, X3_N, X4_N])
  exact killTop_of_killsWitnessFree_top (killN.mono fun z _ ↦ Subgroup.mem_of_mem_map_subtype (hle z.2))

end W1

end CDCompact.Ly111
