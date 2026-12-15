/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONBase
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONLit4

/-!
# `O'N` in dimension `154`: no witness-free simple quotient of `K2`

Part 4 of `ONan/ONFour.lean`. `K2 = ⟨a, b, d, e, f, g⟩ = A₆:((3 × 3):4)` (order `12960`).
* Witness: `c0` with `c0⁴ = 1`, inverted by the involution `t0`, `r³ = 1`, and `c0²` is a product
  of `K2`-conjugates of `r^{±1}` (`CN30`). So `H0 = ⟨⟨c0²⟩⟩` is killed (`killsWitnessFree_of_witness`).
* Abelian layer: `V2 = ⟨V21, V22⟩ = O₃(K2)` (order `9`) is normal in `K2` (`NORMF`/`NORMB`:
  every generator and its inverse conjugate `V2` into `V2`, `Subgroup.normal_closure_of_closure_eq_top`) and abelian
  (`VCOMM`), so `N = H0 ⊔ V2` is killed (`killsWitnessFree_of_abelian_layer`).
* Top: every generator of `K2` is a word in generators of `N` times a word in `x, y`
  (`DEC`), and `x^4, y^4, y x y⁻¹ x^{-1} ∈ N` (`TOPEQ`, `TOPH`), so `K2` has no witness-free
  simple quotient (`KillTop`, `noWitnessFreeQuotient_of_killsWitnessFree₂`).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.ON154

open TauCeti TauCeti.Sporadic

namespace W2

theorem C0_2_K : C0_2 ∈ KU2 := by
  rw [C0_2_eq]
  exact mul_mem (mul_mem (X3_K2) (X6_K2)) (X7_K2)

theorem T0_2_K : T0_2 ∈ KU2 := by
  rw [T0_2_eq]
  exact X7_K2

theorem R_2_K : R_2 ∈ KU2 := by
  rw [R_2_eq]
  exact mul_mem (X3_K2) (X7_K2)

theorem Tx_2_K : Tx_2 ∈ KU2 := by
  rw [Tx_2_eq]
  exact X4_K2

theorem V21_K : V21 ∈ KU2 := by
  rw [V21_eq]
  exact mul_mem (X1_K2) (X2_K2)

theorem V22_K : V22 ∈ KU2 := by
  rw [V22_eq]
  exact mul_mem (mul_mem (mul_mem (X1_K2) (X4_K2)) (X2_K2)) (inv_mem X4_K2)

def c0 : ↥KU2 := ⟨C0_2, C0_2_K⟩
def t0 : ↥KU2 := ⟨T0_2, T0_2_K⟩
def r : ↥KU2 := ⟨R_2, R_2_K⟩
/-- The top elements `x, y`: `K2 = N ⊔ ⟨x, y⟩`. -/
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
  exact mul_mem (r_NR) (Subgroup.conj_mem_map_subtype (mul_mem (X7_K2) (X6_K2)) (inv_mem r_NR))

theorem Hc_2_1_H0 : Hc_2_1 ∈ H0U := by
  rw [Hc_2_1_eq]
  exact c0sq_H0

theorem Hc_2_2_H0 : Hc_2_2 ∈ H0U := by
  rw [Hc_2_2_eq]
  exact Subgroup.conj_mem_map_subtype (X3_K2) (c0sq_H0)

theorem Hc_2_3_H0 : Hc_2_3 ∈ H0U := by
  rw [Hc_2_3_eq]
  exact Subgroup.conj_mem_map_subtype (X4_K2) (c0sq_H0)

theorem Hc_2_4_H0 : Hc_2_4 ∈ H0U := by
  rw [Hc_2_4_eq]
  exact Subgroup.conj_mem_map_subtype (inv_mem X4_K2) (c0sq_H0)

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

def v1 : ↥KU2 := ⟨V21, V21_K⟩
def v2 : ↥KU2 := ⟨V22, V22_K⟩
/-- The generators of `V2 = O₃(K2)`. -/
def VS : Set ↥KU2 := {v1, v2}
/-- The generators of `K2`, as elements of `↥KU2`. -/
def G : Set ↥KU2 := ((↑) : ↥KU2 → U) ⁻¹' {X1, X2, X3, X4, X6, X7}
theorem closure_G : Subgroup.closure G = ⊤ :=
  Subgroup.closure_closure_coe_preimage (k := ({X1, X2, X3, X4, X6, X7} : Set U))
abbrev VU : Subgroup U := (Subgroup.closure VS).map KU2.subtype
theorem V21_V : V21 ∈ VU := ⟨v1, Subgroup.subset_closure (Set.mem_insert _ _), rfl⟩
theorem V22_V : V22 ∈ VU := ⟨v2, Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _)), rfl⟩

theorem nf_X1_V21 : X1 * V21 * X1⁻¹ ∈ VU := by
  rw [normf_X1_V21]
  exact mul_mem (V21_V) (V21_V)

theorem nb_X1_V21 : X1⁻¹ * V21 * X1 ∈ VU := by
  rw [normb_X1_V21]
  exact mul_mem (V21_V) (V21_V)

theorem nf_X1_V22 : X1 * V22 * X1⁻¹ ∈ VU := by
  rw [normf_X1_V22]
  exact mul_mem (V22_V) (V22_V)

theorem nb_X1_V22 : X1⁻¹ * V22 * X1 ∈ VU := by
  rw [normb_X1_V22]
  exact mul_mem (V22_V) (V22_V)

theorem nf_X2_V21 : X2 * V21 * X2⁻¹ ∈ VU := by
  rw [normf_X2_V21]
  exact mul_mem (V21_V) (V21_V)

theorem nb_X2_V21 : X2⁻¹ * V21 * X2 ∈ VU := by
  rw [normb_X2_V21]
  exact mul_mem (V21_V) (V21_V)

theorem nf_X2_V22 : X2 * V22 * X2⁻¹ ∈ VU := by
  rw [normf_X2_V22]
  exact mul_mem (V22_V) (V22_V)

theorem nb_X2_V22 : X2⁻¹ * V22 * X2 ∈ VU := by
  rw [normb_X2_V22]
  exact mul_mem (V22_V) (V22_V)

theorem nf_X3_V21 : X3 * V21 * X3⁻¹ ∈ VU := by
  rw [normf_X3_V21]
  exact V21_V

theorem nb_X3_V21 : X3⁻¹ * V21 * X3 ∈ VU := by
  rw [normb_X3_V21]
  exact V21_V

theorem nf_X3_V22 : X3 * V22 * X3⁻¹ ∈ VU := by
  rw [normf_X3_V22]
  exact V22_V

theorem nb_X3_V22 : X3⁻¹ * V22 * X3 ∈ VU := by
  rw [normb_X3_V22]
  exact V22_V

theorem nf_X4_V21 : X4 * V21 * X4⁻¹ ∈ VU := by
  rw [normf_X4_V21]
  exact V22_V

theorem nb_X4_V21 : X4⁻¹ * V21 * X4 ∈ VU := by
  rw [normb_X4_V21]
  exact mul_mem (V22_V) (V22_V)

theorem nf_X4_V22 : X4 * V22 * X4⁻¹ ∈ VU := by
  rw [normf_X4_V22]
  exact mul_mem (V21_V) (V21_V)

theorem nb_X4_V22 : X4⁻¹ * V22 * X4 ∈ VU := by
  rw [normb_X4_V22]
  exact V21_V

theorem nf_X6_V21 : X6 * V21 * X6⁻¹ ∈ VU := by
  rw [normf_X6_V21]
  exact V21_V

theorem nb_X6_V21 : X6⁻¹ * V21 * X6 ∈ VU := by
  rw [normb_X6_V21]
  exact V21_V

theorem nf_X6_V22 : X6 * V22 * X6⁻¹ ∈ VU := by
  rw [normf_X6_V22]
  exact V22_V

theorem nb_X6_V22 : X6⁻¹ * V22 * X6 ∈ VU := by
  rw [normb_X6_V22]
  exact V22_V

theorem nf_X7_V21 : X7 * V21 * X7⁻¹ ∈ VU := by
  rw [normf_X7_V21]
  exact V21_V

theorem nb_X7_V21 : X7⁻¹ * V21 * X7 ∈ VU := by
  rw [normb_X7_V21]
  exact V21_V

theorem nf_X7_V22 : X7 * V22 * X7⁻¹ ∈ VU := by
  rw [normf_X7_V22]
  exact V22_V

theorem nb_X7_V22 : X7⁻¹ * V22 * X7 ∈ VU := by
  rw [normb_X7_V22]
  exact V22_V

theorem V_conjf : ∀ g ∈ G, ∀ y ∈ VS, g * y * g⁻¹ ∈ Subgroup.closure VS := by
  rintro ⟨g, hg⟩ hgS
  simp only [G, Set.mem_preimage, Set.mem_insert_iff, Set.mem_singleton_iff] at hgS
  rcases hgS with rfl | rfl | rfl | rfl | rfl | rfl
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X1_V21, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X1_V22]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X2_V21, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X2_V22]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X3_V21, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X3_V22]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X4_V21, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X4_V22]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X6_V21, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X6_V22]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X7_V21, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nf_X7_V22]

theorem V_conjb : ∀ g ∈ G, ∀ y ∈ VS, g⁻¹ * y * g ∈ Subgroup.closure VS := by
  rintro ⟨g, hg⟩ hgS
  simp only [G, Set.mem_preimage, Set.mem_insert_iff, Set.mem_singleton_iff] at hgS
  rcases hgS with rfl | rfl | rfl | rfl | rfl | rfl
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X1_V21, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X1_V22]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X2_V21, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X2_V22]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X3_V21, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X3_V22]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X4_V21, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X4_V22]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X6_V21, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X6_V22]
  · rintro _ (rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X7_V21, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure VS) nb_X7_V22]

instance V_normal : (Subgroup.closure VS).Normal :=
  Subgroup.normal_closure_of_closure_eq_top closure_G V_conjf V_conjb
/-- The abelian layer `N = H0 ⊔ V2`. -/
def N : Subgroup ↥KU2 := H0 ⊔ Subgroup.closure VS
instance : N.Normal := Subgroup.sup_normal _ _
abbrev NU : Subgroup U := N.map KU2.subtype
theorem H0U_le_NU : H0U ≤ NU := Subgroup.map_mono le_sup_left
theorem VU_le_NU : VU ≤ NU := Subgroup.map_mono le_sup_right
theorem cm_v1_v2 : v1 * v2 * v1⁻¹ * v2⁻¹ ∈ H0 := by
  apply Subgroup.mem_of_mem_map_subtype
  show V21 * V22 * V21⁻¹ * V22⁻¹ ∈ H0U
  rw [vcomm_V21_V22, mul_inv_cancel_right, mul_inv_cancel]
  exact one_mem _
theorem hS : ∀ a ∈ VS, ∀ b ∈ VS, a * b * a⁻¹ * b⁻¹ ∈ H0 := by
  rintro _ (rfl | rfl) _ (rfl | rfl)
  exacts [Subgroup.commutator_self_mem _, cm_v1_v2, Subgroup.commutator_swap_mem cm_v1_v2, Subgroup.commutator_self_mem _]
/-- `N / H0` is abelian, so `N` is killed. -/
theorem killN : KillsWitnessFree N :=
  killsWitnessFree_of_abelian_layer H0 N h0 (Subgroup.commutator_mem_of_mem_sup_closure H0 VS hS)

abbrev MU : Subgroup U := (N ⊔ Subgroup.closure {x, y}).map KU2.subtype
theorem NU_le_MU : NU ≤ MU := Subgroup.map_mono le_sup_left
theorem x_M : Tx_2 ∈ MU :=
  ⟨x, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert _ _)), rfl⟩
theorem y_M : Tx_2 ∈ MU :=
  ⟨y, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))), rfl⟩

theorem X1_M : X1 ∈ MU := by
  rw [X1_dec_2]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (H0U_le_NU Hc_2_1_H0)) (NU_le_MU (H0U_le_NU Hc_2_2_H0))) (NU_le_MU (H0U_le_NU Hc_2_3_H0))) (NU_le_MU (H0U_le_NU Hc_2_4_H0))) (NU_le_MU (H0U_le_NU Hc_2_1_H0))) (NU_le_MU (H0U_le_NU Hc_2_2_H0))) (NU_le_MU (H0U_le_NU Hc_2_3_H0))) (NU_le_MU (H0U_le_NU Hc_2_4_H0))) (x_M)) (x_M)

theorem X2_M : X2 ∈ MU := by
  rw [X2_dec_2]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (H0U_le_NU Hc_2_1_H0)) (NU_le_MU (H0U_le_NU Hc_2_2_H0))) (NU_le_MU (H0U_le_NU Hc_2_3_H0))) (NU_le_MU (H0U_le_NU Hc_2_4_H0))) (NU_le_MU (H0U_le_NU Hc_2_1_H0))) (NU_le_MU (H0U_le_NU Hc_2_2_H0))) (NU_le_MU (H0U_le_NU Hc_2_3_H0))) (NU_le_MU (H0U_le_NU Hc_2_4_H0))) (inv_mem (NU_le_MU (VU_le_NU V21_V)))) (x_M)) (x_M)

theorem X3_M : X3 ∈ MU := by
  rw [X3_dec_2]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (H0U_le_NU Hc_2_1_H0)) (NU_le_MU (H0U_le_NU Hc_2_2_H0))) (NU_le_MU (H0U_le_NU Hc_2_3_H0))) (NU_le_MU (H0U_le_NU Hc_2_4_H0))) (NU_le_MU (H0U_le_NU Hc_2_1_H0))) (NU_le_MU (H0U_le_NU Hc_2_2_H0))) (NU_le_MU (H0U_le_NU Hc_2_3_H0))) (NU_le_MU (H0U_le_NU Hc_2_4_H0))

theorem X4_M : X4 ∈ MU := by
  rw [X4_dec_2]
  exact x_M

theorem X6_M : X6 ∈ MU := by
  rw [X6_dec_2]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (H0U_le_NU Hc_2_3_H0)) (NU_le_MU (H0U_le_NU Hc_2_4_H0))) (NU_le_MU (H0U_le_NU Hc_2_1_H0))) (NU_le_MU (H0U_le_NU Hc_2_2_H0))) (NU_le_MU (H0U_le_NU Hc_2_3_H0))) (NU_le_MU (H0U_le_NU Hc_2_4_H0))

theorem X7_M : X7 ∈ MU := by
  rw [X7_dec_2]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (NU_le_MU (H0U_le_NU Hc_2_3_H0)) (NU_le_MU (H0U_le_NU Hc_2_1_H0))) (NU_le_MU (H0U_le_NU Hc_2_4_H0))) (NU_le_MU (H0U_le_NU Hc_2_1_H0))) (NU_le_MU (H0U_le_NU Hc_2_4_H0))) (NU_le_MU (H0U_le_NU Hc_2_1_H0))) (NU_le_MU (H0U_le_NU Hc_2_3_H0))

theorem Txm_2_N : Txm_2 ∈ NU := by
  rw [Txm_2_toph]
  exact one_mem _

theorem Tyn_2_N : Tyn_2 ∈ NU := by
  rw [Tyn_2_toph]
  exact one_mem _

theorem Tyx_2_N : Tyx_2 ∈ NU := by
  rw [Tyx_2_toph]
  exact one_mem _

theorem top : N ⊔ Subgroup.closure {x, y} = ⊤ := by
  have hle : KU2 ≤ MU :=
    (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_M, X2_M, X3_M, X4_M, X6_M, X7_M])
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

end CDCompact.ON154
