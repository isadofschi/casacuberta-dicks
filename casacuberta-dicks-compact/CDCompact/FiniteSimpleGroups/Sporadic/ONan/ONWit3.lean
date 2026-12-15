/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONBase
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONLit4

/-!
# `O'N` in dimension `154`: no witness-free simple quotient of `K3`

Part 5 of `ONan/ONFour.lean`. `K3 = ⟨a, b, c, e, f, g⟩ = (3 × 3):(A₆:4)` (order `12960`).
* Witness: `c0` with `c0⁴ = 1`, inverted by the involution `t0`, `r³ = 1`, and `c0²` is a product
  of `K3`-conjugates of `r^{±1}` (`CN30`). So `H0 = ⟨⟨c0²⟩⟩` is killed (`killsWitnessFree_of_witness`).
* Abelian layer: `V3 = ⟨V31, V32⟩ = O₃(K3)` (order `9`) is normal in `K3` (`NORMF`/`NORMB`:
  every generator and its inverse conjugate `V3` into `V3`, `Subgroup.normal_closure_of_closure_eq_top`) and abelian
  (`VCOMM`), so `N = H0 ⊔ V3` is killed (`killsWitnessFree_of_abelian_layer`).
* Top: every generator of `K3` is a word in generators of `N` times a word in `x, y`
  (`DEC`), and `x^4, y^4, y x y⁻¹ x^{-1} ∈ N` (`TOPEQ`, `TOPH`), so `K3` has no witness-free
  simple quotient (`KillTop`, `noWitnessFreeQuotient_of_killsWitnessFree₂`).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.ON154

open TauCeti TauCeti.Sporadic

namespace W3

theorem C0_3_K : C0_3 ∈ KU3 := by
  rw [C0_3_eq]
  exact mul_mem (mul_mem (X1_K3) (X2_K3)) (X5_K3)

theorem T0_3_K : T0_3 ∈ KU3 := by
  rw [T0_3_eq]
  exact mul_mem (X1_K3) (X5_K3)

theorem R_3_K : R_3 ∈ KU3 := by
  rw [R_3_eq]
  exact mul_mem (X1_K3) (X2_K3)

theorem Tx_3_K : Tx_3 ∈ KU3 := by
  rw [Tx_3_eq]
  exact X4_K3

theorem V31_K : V31 ∈ KU3 := by
  rw [V31_eq]
  exact mul_mem (X3_K3) (X7_K3)

theorem V32_K : V32 ∈ KU3 := by
  rw [V32_eq]
  exact mul_mem (mul_mem (mul_mem (X1_K3) (X4_K3)) (X7_K3)) (X4_K3)

def c0 : ↥KU3 := ⟨C0_3, C0_3_K⟩
def t0 : ↥KU3 := ⟨T0_3, T0_3_K⟩
def r : ↥KU3 := ⟨R_3, R_3_K⟩
/-- The top elements `x, y`: `K3 = N ⊔ ⟨x, y⟩`. -/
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
  exact mul_mem (r_NR) (Subgroup.conj_mem_map_subtype (X5_K3) (r_NR))

theorem Hc_3_1_H0 : Hc_3_1 ∈ H0U := by
  rw [Hc_3_1_eq]
  exact c0sq_H0

theorem Hc_3_2_H0 : Hc_3_2 ∈ H0U := by
  rw [Hc_3_2_eq]
  exact Subgroup.conj_mem_map_subtype (X1_K3) (c0sq_H0)

theorem Hc_3_3_H0 : Hc_3_3 ∈ H0U := by
  rw [Hc_3_3_eq]
  exact Subgroup.conj_mem_map_subtype (X4_K3) (c0sq_H0)

theorem Hc_3_4_H0 : Hc_3_4 ∈ H0U := by
  rw [Hc_3_4_eq]
  exact Subgroup.conj_mem_map_subtype (inv_mem X4_K3) (c0sq_H0)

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

def v1 : ↥KU3 := ⟨V31, V31_K⟩
def v2 : ↥KU3 := ⟨V32, V32_K⟩
/-- The generators of `V3 = O₃(K3)`. -/
def VS : Set ↥KU3 := {v1, v2}
/-- The generators of `K3`, as elements of `↥KU3`. -/
def G : Set ↥KU3 := ((↑) : ↥KU3 → U) ⁻¹' {X1, X2, X3, X4, X5, X7}
theorem closure_G : Subgroup.closure G = ⊤ :=
  Subgroup.closure_closure_coe_preimage (k := ({X1, X2, X3, X4, X5, X7} : Set U))
abbrev VU : Subgroup U := (Subgroup.closure VS).map KU3.subtype
theorem V31_V : V31 ∈ VU := ⟨v1, Subgroup.subset_closure (Set.mem_insert _ _), rfl⟩
theorem V32_V : V32 ∈ VU := ⟨v2, Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _)), rfl⟩

theorem nf_X1_V31 : X1 * V31 * X1⁻¹ ∈ VU := by
  rw [normf_X1_V31]
  exact V31_V

theorem nb_X1_V31 : X1⁻¹ * V31 * X1 ∈ VU := by
  rw [normb_X1_V31]
  exact V31_V

theorem nf_X1_V32 : X1 * V32 * X1⁻¹ ∈ VU := by
  rw [normf_X1_V32]
  exact V32_V

theorem nb_X1_V32 : X1⁻¹ * V32 * X1 ∈ VU := by
  rw [normb_X1_V32]
  exact V32_V

theorem nf_X2_V31 : X2 * V31 * X2⁻¹ ∈ VU := by
  rw [normf_X2_V31]
  exact V31_V

theorem nb_X2_V31 : X2⁻¹ * V31 * X2 ∈ VU := by
  rw [normb_X2_V31]
  exact V31_V

theorem nf_X2_V32 : X2 * V32 * X2⁻¹ ∈ VU := by
  rw [normf_X2_V32]
  exact V32_V

theorem nb_X2_V32 : X2⁻¹ * V32 * X2 ∈ VU := by
  rw [normb_X2_V32]
  exact V32_V

theorem nf_X3_V31 : X3 * V31 * X3⁻¹ ∈ VU := by
  rw [normf_X3_V31]
  exact mul_mem (V31_V) (V31_V)

theorem nb_X3_V31 : X3⁻¹ * V31 * X3 ∈ VU := by
  rw [normb_X3_V31]
  exact mul_mem (V31_V) (V31_V)

theorem nf_X3_V32 : X3 * V32 * X3⁻¹ ∈ VU := by
  rw [normf_X3_V32]
  exact mul_mem (V32_V) (V32_V)

theorem nb_X3_V32 : X3⁻¹ * V32 * X3 ∈ VU := by
  rw [normb_X3_V32]
  exact mul_mem (V32_V) (V32_V)

theorem nf_X4_V31 : X4 * V31 * X4⁻¹ ∈ VU := by
  rw [normf_X4_V31]
  exact mul_mem (V32_V) (V32_V)

theorem nb_X4_V31 : X4⁻¹ * V31 * X4 ∈ VU := by
  rw [normb_X4_V31]
  exact V32_V

theorem nf_X4_V32 : X4 * V32 * X4⁻¹ ∈ VU := by
  rw [normf_X4_V32]
  exact V31_V

theorem nb_X4_V32 : X4⁻¹ * V32 * X4 ∈ VU := by
  rw [normb_X4_V32]
  exact mul_mem (V31_V) (V31_V)

theorem nf_X5_V31 : X5 * V31 * X5⁻¹ ∈ VU := by
  rw [normf_X5_V31]
  exact V31_V

theorem nb_X5_V31 : X5⁻¹ * V31 * X5 ∈ VU := by
  rw [normb_X5_V31]
  exact V31_V

theorem nf_X5_V32 : X5 * V32 * X5⁻¹ ∈ VU := by
  rw [normf_X5_V32]
  exact V32_V

theorem nb_X5_V32 : X5⁻¹ * V32 * X5 ∈ VU := by
  rw [normb_X5_V32]
  exact V32_V

theorem nf_X7_V31 : X7 * V31 * X7⁻¹ ∈ VU := by
  rw [normf_X7_V31]
  exact mul_mem (V31_V) (V31_V)

theorem nb_X7_V31 : X7⁻¹ * V31 * X7 ∈ VU := by
  rw [normb_X7_V31]
  exact mul_mem (V31_V) (V31_V)

theorem nf_X7_V32 : X7 * V32 * X7⁻¹ ∈ VU := by
  rw [normf_X7_V32]
  exact mul_mem (V32_V) (V32_V)

theorem nb_X7_V32 : X7⁻¹ * V32 * X7 ∈ VU := by
  rw [normb_X7_V32]
  exact mul_mem (V32_V) (V32_V)

theorem V_conjf : ∀ g ∈ G, ∀ y ∈ VS, g * y * g⁻¹ ∈ Subgroup.closure VS := by
  rintro ⟨g, hg⟩ hgS
  simp only [G, Set.mem_preimage, Set.mem_insert_iff, Set.mem_singleton_iff] at hgS
  rcases hgS with rfl | rfl | rfl | rfl | rfl | rfl
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X1_V31, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X1_V32]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X2_V31, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X2_V32]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X3_V31, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X3_V32]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X4_V31, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X4_V32]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X5_V31, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X5_V32]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X7_V31, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X7_V32]

theorem V_conjb : ∀ g ∈ G, ∀ y ∈ VS, g⁻¹ * y * g ∈ Subgroup.closure VS := by
  rintro ⟨g, hg⟩ hgS
  simp only [G, Set.mem_preimage, Set.mem_insert_iff, Set.mem_singleton_iff] at hgS
  rcases hgS with rfl | rfl | rfl | rfl | rfl | rfl
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X1_V31, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X1_V32]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X2_V31, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X2_V32]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X3_V31, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X3_V32]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X4_V31, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X4_V32]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X5_V31, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X5_V32]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X7_V31, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X7_V32]

instance V_normal : (Subgroup.closure VS).Normal :=
  Subgroup.normal_closure_of_closure_eq_top closure_G V_conjf V_conjb
/-- The abelian layer `N = H0 ⊔ V3`. -/
def N : Subgroup ↥KU3 := H0 ⊔ Subgroup.closure VS
instance : N.Normal := Subgroup.sup_normal _ _
abbrev NU : Subgroup U := N.map KU3.subtype
theorem H0U_le_NU : H0U ≤ NU := Subgroup.map_mono le_sup_left
theorem VU_le_NU : VU ≤ NU := Subgroup.map_mono le_sup_right
theorem cm_v1_v2 : v1 * v2 * v1⁻¹ * v2⁻¹ ∈ H0 := by
  apply Subgroup.mem_of_mem_map_subtype
  show V31 * V32 * V31⁻¹ * V32⁻¹ ∈ H0U
  rw [vcomm_V31_V32, mul_inv_cancel_right, mul_inv_cancel]
  exact one_mem _
theorem hS : ∀ a ∈ VS, ∀ b ∈ VS, a * b * a⁻¹ * b⁻¹ ∈ H0 := by
  rintro _ (rfl | rfl) _ (rfl | rfl)
  exacts [Subgroup.commutator_self_mem _, cm_v1_v2, Subgroup.commutator_swap_mem cm_v1_v2, Subgroup.commutator_self_mem _]
/-- `N / H0` is abelian, so `N` is killed. -/
theorem killN : KillsWitnessFree N :=
  killsWitnessFree_of_abelian_layer H0 N h0 (Subgroup.commutator_mem_of_mem_sup_closure H0 VS hS)

abbrev MU : Subgroup U := (N ⊔ Subgroup.closure {x, y}).map KU3.subtype
theorem NU_le_MU : NU ≤ MU := Subgroup.map_mono le_sup_left
theorem x_M : Tx_3 ∈ MU :=
  ⟨x, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert _ _)), rfl⟩
theorem y_M : Tx_3 ∈ MU :=
  ⟨y, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))), rfl⟩

theorem X1_M : X1 ∈ MU := by
  rw [X1_dec_3]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (H0U_le_NU Hc_3_1_H0)) (NU_le_MU (H0U_le_NU Hc_3_2_H0))) (NU_le_MU (H0U_le_NU Hc_3_3_H0))) (NU_le_MU (H0U_le_NU Hc_3_4_H0))) (NU_le_MU (H0U_le_NU Hc_3_1_H0))) (NU_le_MU (H0U_le_NU Hc_3_2_H0))) (NU_le_MU (H0U_le_NU Hc_3_3_H0))) (NU_le_MU (H0U_le_NU Hc_3_4_H0))

theorem X2_M : X2 ∈ MU := by
  rw [X2_dec_3]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (H0U_le_NU Hc_3_3_H0)) (NU_le_MU (H0U_le_NU Hc_3_4_H0))) (NU_le_MU (H0U_le_NU Hc_3_2_H0))) (NU_le_MU (H0U_le_NU Hc_3_3_H0))) (NU_le_MU (H0U_le_NU Hc_3_2_H0))) (NU_le_MU (H0U_le_NU Hc_3_3_H0))) (NU_le_MU (H0U_le_NU Hc_3_4_H0))

theorem X3_M : X3 ∈ MU := by
  rw [X3_dec_3]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (H0U_le_NU Hc_3_1_H0)) (NU_le_MU (H0U_le_NU Hc_3_2_H0))) (NU_le_MU (H0U_le_NU Hc_3_3_H0))) (NU_le_MU (H0U_le_NU Hc_3_4_H0))) (NU_le_MU (H0U_le_NU Hc_3_1_H0))) (NU_le_MU (H0U_le_NU Hc_3_2_H0))) (NU_le_MU (H0U_le_NU Hc_3_3_H0))) (NU_le_MU (H0U_le_NU Hc_3_4_H0))) (x_M)) (x_M)

theorem X4_M : X4 ∈ MU := by
  rw [X4_dec_3]
  exact x_M

theorem X5_M : X5 ∈ MU := by
  rw [X5_dec_3]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (H0U_le_NU Hc_3_3_H0)) (NU_le_MU (H0U_le_NU Hc_3_4_H0))) (NU_le_MU (H0U_le_NU Hc_3_1_H0))) (NU_le_MU (H0U_le_NU Hc_3_2_H0))) (NU_le_MU (H0U_le_NU Hc_3_3_H0))) (NU_le_MU (H0U_le_NU Hc_3_4_H0))

theorem X7_M : X7 ∈ MU := by
  rw [X7_dec_3]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (H0U_le_NU Hc_3_1_H0)) (NU_le_MU (H0U_le_NU Hc_3_2_H0))) (NU_le_MU (H0U_le_NU Hc_3_3_H0))) (NU_le_MU (H0U_le_NU Hc_3_4_H0))) (NU_le_MU (H0U_le_NU Hc_3_1_H0))) (NU_le_MU (H0U_le_NU Hc_3_2_H0))) (NU_le_MU (H0U_le_NU Hc_3_3_H0))) (NU_le_MU (H0U_le_NU Hc_3_4_H0))) (inv_mem (NU_le_MU (VU_le_NU V31_V)))) (x_M)) (x_M)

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
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_M, X2_M, X3_M, X4_M, X5_M, X7_M])
  exact eq_top_iff.2 fun z _ ↦ Subgroup.mem_of_mem_map_subtype (hle z.2)
theorem hx : x ^ 4 ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((x ^ 4 : ↥KU3) : U) = Txm_3 by rw [Subgroup.coe_pow]; exact (Txm_3_topeq).symm]
  exact Txm_3_N
theorem hy : y ^ 4 ∈ N := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((y ^ 4 : ↥KU3) : U) = Tyn_3 by rw [Subgroup.coe_pow]; exact (Tyn_3_topeq).symm]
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
  ⟨N, x, y, 4, 4, 1, killN, top, hx, hy, hyx, by decide, by decide, by decide⟩

end W3

end CDCompact.ON154
