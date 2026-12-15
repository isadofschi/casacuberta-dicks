/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.L34
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyTwo.Basic

/-!
# A four-subgroup family for `M₂₂` ([AS, (6.7)])

The four point stabilizers `K i = Stab(i)`, `i = 0, 1, 2, 3`, of TauCeti's permutation model
`M22 ≤ Perm (Fin 22)` (realized as conjugates of the image of `L ≅ L₃(4)` under
`extendDomain`) form a `FourSubgroupData`:
* each `K i ≅ L` is simple of order `20160`, so it has no `IsWitnessFreeSimple` quotient (`L34`);
* `K i ≠ ⊤`, since `K i` fixes `i` and `M22.a` does not;
* the triple intersections `⋂_{j ≠ i} K j` (pointwise stabilizers of three of the points `0, 1, 2,
  3`) generate `M22`: twelve explicit elements `h1, …, h12`, each certified to lie in the three
  relevant `K j` (as `g j * φ w * (g j)⁻¹`, `w` a word in `l1, l2`), generate `M22.a` and `M22.b`.

Data: found with GAP. Every finite check is `decide +kernel` on permutations of
`Fin 22`.
-/

namespace CDCompact.Mathieu.D22

open TauCeti.Sporadic Equiv MulAction L34

/-- `Fin 21 ≃ Fin 22 ∖ {0}`, `i ↦ i + 1`. -/
def f : Fin 21 ≃ {y : Fin 22 // y ≠ 0} where
  toFun i := ⟨i.succ, Fin.succ_ne_zero i⟩
  invFun y := y.1.pred y.2
  left_inv i := Fin.pred_succ i
  right_inv y := Subtype.ext (Fin.succ_pred y.1 y.2)

/-- `L ≤ Perm (Fin 21)` acting on `Fin 22 ∖ {0}`, fixing `0`. -/
def φ : Perm (Fin 21) →* Perm (Fin 22) := Perm.extendDomainHom f

/-- The generator `M22.a`, by its table of images. -/
def aTable : Perm (Fin 22) where
  toFun := ![12, 7, 15, 11, 4, 21, 16, 1, 9, 8, 13, 3, 0, 10, 14, 2, 6, 17, 18, 19, 20, 5]
  invFun := ![12, 7, 15, 11, 4, 21, 16, 1, 9, 8, 13, 3, 0, 10, 14, 2, 6, 17, 18, 19, 20, 5]
  left_inv := by decide
  right_inv := by decide

/-- The generator `M22.b`, by its table of images. -/
def bTable : Perm (Fin 22) where
  toFun := ![21, 17, 20, 12, 11, 10, 14, 13, 8, 7, 6, 4, 1, 19, 5, 15, 18, 3, 16, 9, 0, 2]
  invFun := ![20, 12, 21, 17, 11, 14, 10, 9, 8, 19, 5, 4, 3, 7, 6, 15, 18, 1, 16, 13, 2, 0]
  left_inv := by decide
  right_inv := by decide

theorem aTable_eq : aTable = M22.a := by decide +kernel

theorem bTable_eq : bTable = M22.b := by decide +kernel

theorem aTable_mem : aTable ∈ M22 := aTable_eq ▸ M22.a_mem

theorem bTable_mem : bTable ∈ M22 := bTable_eq ▸ M22.b_mem

/-- Membership in `M22` of a word in `aTable, bTable`. -/
local macro "m22_mem" : tactic => `(tactic| simp only [mul_mem_cancel_right aTable_mem,
  mul_mem_cancel_right bTable_mem, mul_mem_cancel_right (inv_mem aTable_mem),
  mul_mem_cancel_right (inv_mem bTable_mem), aTable_mem, bTable_mem, inv_mem aTable_mem,
  inv_mem bTable_mem])

/-- Membership in `L` of a word in `l1, l2`. -/
local macro "l_mem" : tactic => `(tactic| simp only [mul_mem_cancel_right l1_mem,
  mul_mem_cancel_right l2_mem, mul_mem_cancel_right (inv_mem l1_mem),
  mul_mem_cancel_right (inv_mem l2_mem), l1_mem, l2_mem, inv_mem l1_mem, inv_mem l2_mem])

theorem φ_l1 : φ l1 = aTable * bTable * bTable * aTable * bTable * aTable * bTable * aTable * bTable * bTable * aTable * bTable⁻¹ * aTable * bTable * bTable * aTable * bTable * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable * aTable * bTable⁻¹ := by
  decide +kernel

theorem φ_l2 : φ l2 = aTable * bTable * aTable * bTable⁻¹ * aTable * bTable * bTable * aTable * bTable⁻¹ * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable * bTable * aTable * bTable⁻¹ * aTable * bTable * aTable * bTable⁻¹ := by
  decide +kernel

/-- `g i` sends `0` to `i`. -/
def g : Fin 4 → Perm (Fin 22) := ![1, bTable * aTable, bTable * bTable, bTable⁻¹ * aTable]

/-- An element of the pointwise stabilizer of `{0,1,2,3} ∖ {0}`. -/
theorem g_mem (i : Fin 4) : g i ∈ M22 := by
  fin_cases i
  · exact one_mem _
  · exact mul_mem bTable_mem aTable_mem
  · exact mul_mem bTable_mem bTable_mem
  · exact mul_mem (inv_mem bTable_mem) aTable_mem

theorem a_moves : ∀ i : Fin 4, aTable (g i 0) ≠ g i 0 := by decide +kernel

/-- The image of `L`: the stabilizer of `0`. -/
def K1 : Subgroup (Perm (Fin 22)) := L.map φ

/-- The stabilizer of `g i 0 = i`. -/
def Kp (i : Fin 4) : Subgroup (Perm (Fin 22)) := K1.map (MulAut.conj (g i)).toMonoidHom

theorem K1_le : K1 ≤ M22 := by
  rw [K1, L, MonoidHom.map_closure, Subgroup.closure_le]
  rintro _ ⟨x, (rfl | rfl), rfl⟩
  · rw [SetLike.mem_coe, φ_l1]
    m22_mem
  · rw [SetLike.mem_coe, φ_l2]
    m22_mem

theorem Kp_le (i : Fin 4) : Kp i ≤ M22 := by
  rintro _ ⟨k, hk, rfl⟩
  simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
  exact mul_mem (mul_mem (g_mem i) (K1_le hk)) (inv_mem (g_mem i))

theorem mem_Kp (j : Fin 4) {w : Perm (Fin 21)} (hw : w ∈ L) : g j * φ w * (g j)⁻¹ ∈ Kp j :=
  ⟨φ w, Subgroup.mem_map_of_mem φ hw, by simp [MulAut.conj_apply]⟩

theorem Kp_fix (i : Fin 4) : ∀ k ∈ Kp i, k (g i 0) = g i 0 := by
  rintro _ ⟨_, ⟨w, -, rfl⟩, rfl⟩
  simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, Perm.mul_apply]
  rw [show (g i)⁻¹ (g i 0) = 0 from (g i).symm_apply_apply 0]
  congr 1

/-- The four subgroups of `M22`. -/
def K (i : Fin 4) : Subgroup M22 := (Kp i).subgroupOf M22

/-- `K i ≅ L`. -/
noncomputable def equivL (i : Fin 4) : K i ≃* L :=
  (Subgroup.subgroupOfEquivOfLe (Kp_le i)).trans
    ((K1.equivMapOfInjective _ fun _ _ h ↦ (MulAut.conj (g i)).injective h).symm.trans
      (L.equivMapOfInjective φ (Perm.extendDomainHom_injective f)).symm)

theorem noWitnessFreeQuotient_K (i : Fin 4) :
    ∀ (N : Subgroup (K i)) [N.Normal], ¬ IsWitnessFreeSimple (K i ⧸ N) :=
  noWitnessFreeQuotient_of_mulEquiv (equivL i).symm CDCompact.Mathieu.L34.noWitnessFreeQuotient_L

theorem K_ne_top (i : Fin 4) : K i ≠ ⊤ := by
  intro h
  have : (⟨aTable, aTable_mem⟩ : M22) ∈ K i := h ▸ Subgroup.mem_top _
  rw [K, Subgroup.mem_subgroupOf] at this
  exact a_moves i (Kp_fix i _ this)

/-- The join of the triple intersections, inside `Perm (Fin 22)`. -/
def Sp : Subgroup (Perm (Fin 22)) := (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map M22.subtype

theorem mem_Sp {h : Perm (Fin 22)} (i : Fin 4) (hK : ∀ j, j ≠ i → h ∈ Kp j) : h ∈ Sp := by
  obtain ⟨j, hj⟩ : ∃ j : Fin 4, j ≠ i := ⟨i + 1, by fin_cases i <;> decide⟩
  exact ⟨⟨h, Kp_le j (hK j hj)⟩, Subgroup.mem_iSup_of_mem i (Subgroup.mem_iInf.2 fun j ↦
    Subgroup.mem_iInf.2 fun hji ↦ Subgroup.mem_subgroupOf.2 (hK j hji)), rfl⟩

def h1 : Perm (Fin 22) where
  toFun := ![8, 1, 2, 3, 6, 10, 9, 20, 11, 4, 21, 0, 16, 19, 13, 7, 17, 12, 18, 14, 15, 5]
  invFun := ![11, 1, 2, 3, 9, 21, 4, 15, 0, 6, 5, 8, 17, 14, 19, 20, 12, 16, 18, 13, 7, 10]
  left_inv := by decide
  right_inv := by decide

theorem h1_Sp : h1 ∈ Sp := by
  refine mem_Sp 0 fun j hj ↦ ?_
  fin_cases j
  · exact absurd rfl hj
  · rw [show h1 = g 1 * φ (l2 * l1⁻¹ * l2 * l1⁻¹ * l2⁻¹ * l1 * l2 * l1 * l2⁻¹ * l1 * l2 * l1) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h1 = g 2 * φ (l2 * l1 * l2⁻¹ * l1 * l1 * l2 * l1 * l2 * l1 * l2 * l1 * l1) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h1 = g 3 * φ (l1 * l1 * l2⁻¹ * l1 * l2 * l1 * l2 * l1 * l1 * l2⁻¹ * l1 * l2⁻¹ * l1⁻¹) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)

/-- An element of the pointwise stabilizer of `{0,1,2,3} ∖ {0}`. -/
def h2 : Perm (Fin 22) where
  toFun := ![17, 1, 2, 3, 6, 21, 18, 14, 13, 9, 5, 20, 11, 15, 16, 8, 7, 19, 4, 0, 12, 10]
  invFun := ![19, 1, 2, 3, 18, 10, 4, 16, 15, 9, 21, 12, 20, 8, 7, 13, 14, 0, 6, 17, 11, 5]
  left_inv := by decide
  right_inv := by decide

theorem h2_Sp : h2 ∈ Sp := by
  refine mem_Sp 0 fun j hj ↦ ?_
  fin_cases j
  · exact absurd rfl hj
  · rw [show h2 = g 1 * φ (l1⁻¹ * l2 * l1⁻¹ * l2⁻¹ * l1 * l1 * l2 * l1⁻¹ * l2⁻¹ * l1⁻¹ * l2 * l1⁻¹) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h2 = g 2 * φ (l2 * l1 * l2 * l1 * l2⁻¹ * l1 * l1 * l2⁻¹ * l1⁻¹ * l2) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h2 = g 3 * φ (l1 * l1 * l2 * l1 * l2 * l1 * l1 * l2⁻¹ * l1 * l2 * l1 * l2⁻¹ * l1⁻¹) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)

/-- An element of the pointwise stabilizer of `{0,1,2,3} ∖ {0}`. -/
def h3 : Perm (Fin 22) where
  toFun := ![19, 1, 2, 3, 14, 5, 11, 20, 12, 17, 10, 6, 8, 16, 4, 18, 13, 9, 15, 0, 7, 21]
  invFun := ![19, 1, 2, 3, 14, 5, 11, 20, 12, 17, 10, 6, 8, 16, 4, 18, 13, 9, 15, 0, 7, 21]
  left_inv := by decide
  right_inv := by decide

theorem h3_Sp : h3 ∈ Sp := by
  refine mem_Sp 0 fun j hj ↦ ?_
  fin_cases j
  · exact absurd rfl hj
  · rw [show h3 = g 1 * φ (l1 * l2⁻¹ * l1 * l2 * l1 * l1 * l2⁻¹ * l1⁻¹ * l2 * l1⁻¹) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h3 = g 2 * φ (l1 * l2 * l1⁻¹ * l2⁻¹ * l1⁻¹ * l2 * l1 * l1 * l2⁻¹ * l1 * l2 * l1 * l2⁻¹ * l1⁻¹) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h3 = g 3 * φ (l2 * l1 * l2⁻¹ * l1⁻¹ * l2⁻¹ * l1 * l1 * l2⁻¹ * l1 * l2 * l1 * l2 * l1 * l2) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)

/-- An element of the pointwise stabilizer of `{0,1,2,3} ∖ {1}`. -/
def h4 : Perm (Fin 22) where
  toFun := ![0, 4, 2, 3, 15, 9, 17, 12, 19, 11, 18, 5, 13, 7, 10, 1, 16, 21, 14, 20, 8, 6]
  invFun := ![0, 15, 2, 3, 1, 11, 21, 13, 20, 5, 14, 9, 7, 12, 18, 4, 16, 6, 10, 8, 19, 17]
  left_inv := by decide
  right_inv := by decide

theorem h4_Sp : h4 ∈ Sp := by
  refine mem_Sp 1 fun j hj ↦ ?_
  fin_cases j
  · rw [show h4 = g 0 * φ (l1 * l2⁻¹ * l1 * l2 * l1⁻¹ * l2 * l1 * l2 * l1 * l2⁻¹ * l1⁻¹ * l2) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · exact absurd rfl hj
  · rw [show h4 = g 2 * φ (l1⁻¹ * l2 * l1⁻¹ * l2⁻¹ * l1⁻¹ * l2 * l1⁻¹ * l2⁻¹ * l1⁻¹ * l2⁻¹ * l1 * l2 * l1) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h4 = g 3 * φ (l1 * l2 * l1 * l2⁻¹ * l1 * l2⁻¹ * l1⁻¹ * l2 * l1⁻¹ * l2⁻¹ * l1) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)

/-- An element of the pointwise stabilizer of `{0,1,2,3} ∖ {1}`. -/
def h5 : Perm (Fin 22) where
  toFun := ![0, 14, 2, 3, 21, 17, 1, 13, 19, 10, 15, 4, 7, 12, 6, 9, 8, 18, 5, 16, 20, 11]
  invFun := ![0, 6, 2, 3, 11, 18, 14, 12, 16, 15, 9, 21, 13, 7, 1, 10, 19, 5, 17, 8, 20, 4]
  left_inv := by decide
  right_inv := by decide

theorem h5_Sp : h5 ∈ Sp := by
  refine mem_Sp 1 fun j hj ↦ ?_
  fin_cases j
  · rw [show h5 = g 0 * φ (l1 * l1 * l2 * l1 * l2⁻¹ * l1⁻¹ * l2 * l1 * l2 * l1⁻¹ * l2 * l1 * l1) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · exact absurd rfl hj
  · rw [show h5 = g 2 * φ (l1 * l2 * l1 * l2 * l1⁻¹ * l2 * l1⁻¹ * l2⁻¹ * l1⁻¹ * l2 * l1 * l2) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h5 = g 3 * φ (l1⁻¹ * l2 * l1⁻¹ * l2 * l1 * l2 * l1⁻¹ * l2⁻¹ * l1⁻¹ * l2⁻¹ * l1 * l1 * l2) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)

/-- An element of the pointwise stabilizer of `{0,1,2,3} ∖ {1}`. -/
def h6 : Perm (Fin 22) where
  toFun := ![0, 9, 2, 3, 21, 6, 5, 7, 15, 1, 18, 20, 12, 13, 16, 8, 14, 19, 10, 17, 11, 4]
  invFun := ![0, 9, 2, 3, 21, 6, 5, 7, 15, 1, 18, 20, 12, 13, 16, 8, 14, 19, 10, 17, 11, 4]
  left_inv := by decide
  right_inv := by decide

theorem h6_Sp : h6 ∈ Sp := by
  refine mem_Sp 1 fun j hj ↦ ?_
  fin_cases j
  · rw [show h6 = g 0 * φ (l1 * l1 * l2⁻¹ * l1⁻¹ * l2⁻¹ * l1 * l1 * l2 * l1 * l2 * l1 * l1) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · exact absurd rfl hj
  · rw [show h6 = g 2 * φ (l2 * l1 * l2 * l1⁻¹ * l2 * l1 * l1 * l2 * l1 * l2 * l1⁻¹ * l2 * l1) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h6 = g 3 * φ (l1 * l2 * l1 * l1 * l2⁻¹ * l1⁻¹ * l2⁻¹ * l1 * l2 * l1⁻¹ * l2⁻¹ * l1⁻¹ * l2⁻¹) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)

/-- An element of the pointwise stabilizer of `{0,1,2,3} ∖ {2}`. -/
def h7 : Perm (Fin 22) where
  toFun := ![0, 1, 7, 3, 9, 19, 20, 13, 5, 21, 11, 15, 12, 2, 6, 10, 18, 16, 17, 8, 14, 4]
  invFun := ![0, 1, 13, 3, 21, 8, 14, 2, 19, 4, 15, 10, 12, 7, 20, 11, 17, 18, 16, 5, 6, 9]
  left_inv := by decide
  right_inv := by decide

theorem h7_Sp : h7 ∈ Sp := by
  refine mem_Sp 2 fun j hj ↦ ?_
  fin_cases j
  · rw [show h7 = g 0 * φ (l2 * l1 * l2⁻¹ * l1 * l1 * l2⁻¹ * l1⁻¹ * l2⁻¹ * l1 * l2⁻¹ * l1⁻¹) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h7 = g 1 * φ (l2 * l1 * l1 * l2 * l1 * l2 * l1⁻¹ * l2 * l1 * l2 * l1 * l1 * l2) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · exact absurd rfl hj
  · rw [show h7 = g 3 * φ (l2 * l1⁻¹ * l2⁻¹ * l1 * l2 * l1 * l2 * l1 * l2⁻¹ * l1⁻¹) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)

/-- An element of the pointwise stabilizer of `{0,1,2,3} ∖ {2}`. -/
def h8 : Perm (Fin 22) where
  toFun := ![0, 1, 15, 3, 2, 9, 14, 21, 7, 11, 13, 5, 18, 19, 20, 4, 16, 12, 17, 10, 6, 8]
  invFun := ![0, 1, 4, 3, 15, 11, 20, 8, 21, 5, 19, 9, 17, 10, 6, 2, 16, 18, 12, 13, 14, 7]
  left_inv := by decide
  right_inv := by decide

theorem h8_Sp : h8 ∈ Sp := by
  refine mem_Sp 2 fun j hj ↦ ?_
  fin_cases j
  · rw [show h8 = g 0 * φ (l1 * l2⁻¹ * l1 * l2 * l1 * l2⁻¹ * l1 * l1 * l2 * l1 * l1 * l2⁻¹ * l1) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h8 = g 1 * φ (l2⁻¹ * l1 * l2⁻¹ * l1⁻¹ * l2⁻¹ * l1 * l2 * l1⁻¹ * l2⁻¹) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · exact absurd rfl hj
  · rw [show h8 = g 3 * φ (l1 * l2 * l1 * l2 * l1 * l2⁻¹ * l1 * l2⁻¹ * l1⁻¹ * l2⁻¹ * l1) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)

/-- An element of the pointwise stabilizer of `{0,1,2,3} ∖ {2}`. -/
def h9 : Perm (Fin 22) where
  toFun := ![0, 1, 9, 3, 18, 13, 6, 16, 21, 2, 15, 12, 11, 5, 14, 10, 7, 19, 4, 17, 20, 8]
  invFun := ![0, 1, 9, 3, 18, 13, 6, 16, 21, 2, 15, 12, 11, 5, 14, 10, 7, 19, 4, 17, 20, 8]
  left_inv := by decide
  right_inv := by decide

theorem h9_Sp : h9 ∈ Sp := by
  refine mem_Sp 2 fun j hj ↦ ?_
  fin_cases j
  · rw [show h9 = g 0 * φ (l2 * l1⁻¹ * l2⁻¹ * l1⁻¹ * l2 * l1 * l2⁻¹ * l1⁻¹ * l2⁻¹ * l1 * l2) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h9 = g 1 * φ (l2 * l1⁻¹ * l2⁻¹ * l1⁻¹ * l2⁻¹ * l1⁻¹ * l2 * l1⁻¹ * l2⁻¹ * l1 * l1 * l2⁻¹ * l1) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · exact absurd rfl hj
  · rw [show h9 = g 3 * φ (l1 * l2⁻¹ * l1 * l2⁻¹ * l1⁻¹ * l2⁻¹ * l1 * l1 * l2⁻¹ * l1 * l2 * l1 * l2) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)

/-- An element of the pointwise stabilizer of `{0,1,2,3} ∖ {3}`. -/
def h10 : Perm (Fin 22) where
  toFun := ![0, 1, 2, 4, 16, 8, 5, 20, 6, 17, 12, 10, 11, 21, 13, 15, 3, 19, 7, 9, 18, 14]
  invFun := ![0, 1, 2, 16, 3, 6, 8, 18, 5, 19, 11, 12, 10, 14, 21, 15, 4, 9, 20, 17, 7, 13]
  left_inv := by decide
  right_inv := by decide

theorem h10_Sp : h10 ∈ Sp := by
  refine mem_Sp 3 fun j hj ↦ ?_
  fin_cases j
  · rw [show h10 = g 0 * φ (l1 * l2⁻¹ * l1 * l1 * l2⁻¹ * l1 * l2⁻¹ * l1⁻¹ * l2⁻¹ * l1⁻¹ * l2⁻¹ * l1 * l1) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h10 = g 1 * φ (l1 * l2 * l1 * l2⁻¹ * l1 * l2 * l1⁻¹ * l2 * l1⁻¹ * l2⁻¹ * l1) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h10 = g 2 * φ (l1 * l2⁻¹ * l1 * l2 * l1 * l2 * l1 * l1) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · exact absurd rfl hj

/-- An element of the pointwise stabilizer of `{0,1,2,3} ∖ {3}`. -/
def h11 : Perm (Fin 22) where
  toFun := ![0, 1, 2, 11, 5, 13, 12, 20, 3, 19, 16, 8, 21, 4, 10, 7, 14, 9, 18, 17, 15, 6]
  invFun := ![0, 1, 2, 8, 13, 4, 21, 15, 11, 17, 14, 3, 6, 5, 16, 20, 10, 19, 18, 9, 7, 12]
  left_inv := by decide
  right_inv := by decide

theorem h11_Sp : h11 ∈ Sp := by
  refine mem_Sp 3 fun j hj ↦ ?_
  fin_cases j
  · rw [show h11 = g 0 * φ (l1⁻¹ * l2 * l1 * l2⁻¹ * l1⁻¹ * l2 * l1⁻¹ * l2 * l1 * l2 * l1⁻¹ * l2⁻¹) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h11 = g 1 * φ (l1 * l2⁻¹ * l1⁻¹ * l2 * l1 * l2 * l1 * l1 * l2⁻¹ * l1⁻¹ * l2⁻¹ * l1 * l2) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h11 = g 2 * φ (l2 * l1⁻¹ * l2⁻¹ * l1 * l2⁻¹ * l1 * l1 * l2 * l1⁻¹ * l2⁻¹ * l1⁻¹ * l2) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · exact absurd rfl hj

/-- An element of the pointwise stabilizer of `{0,1,2,3} ∖ {3}`. -/
def h12 : Perm (Fin 22) where
  toFun := ![0, 1, 2, 20, 13, 18, 14, 21, 16, 9, 15, 12, 11, 4, 6, 10, 8, 17, 5, 19, 3, 7]
  invFun := ![0, 1, 2, 20, 13, 18, 14, 21, 16, 9, 15, 12, 11, 4, 6, 10, 8, 17, 5, 19, 3, 7]
  left_inv := by decide
  right_inv := by decide

theorem h12_Sp : h12 ∈ Sp := by
  refine mem_Sp 3 fun j hj ↦ ?_
  fin_cases j
  · rw [show h12 = g 0 * φ (l1 * l1 * l2 * l1 * l1 * l2⁻¹ * l1 * l1 * l2 * l1 * l1 * l2) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h12 = g 1 * φ (l2 * l1 * l1 * l2 * l1 * l2 * l1 * l1 * l2⁻¹ * l1⁻¹ * l2 * l1⁻¹ * l2) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · rw [show h12 = g 2 * φ (l2 * l1 * l2⁻¹ * l1 * l1 * l2⁻¹ * l1⁻¹ * l2 * l1 * l2) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by l_mem)
  · exact absurd rfl hj

theorem a_eq_h : aTable = h11 * h4⁻¹ * h2⁻¹ * h7⁻¹ * h1 := by
  decide +kernel

theorem b_eq_h : bTable = h1 * h7 * h10 * h6 * h1 * h11⁻¹ := by
  decide +kernel

/-- **The triple intersections generate `M22`** ([AS, (6.1)(3)]). -/
theorem generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤ := by
  have ha : M22.a ∈ Sp := by
    rw [← aTable_eq, a_eq_h]
    exact mul_mem (mul_mem (mul_mem (mul_mem h11_Sp (inv_mem h4_Sp)) (inv_mem h2_Sp))
      (inv_mem h7_Sp)) h1_Sp
  have hb : M22.b ∈ Sp := by
    rw [← bTable_eq, b_eq_h]
    exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem h1_Sp h7_Sp) h10_Sp) h6_Sp) h1_Sp)
      (inv_mem h11_Sp)
  have hcl : M22 ≤ Sp := by
    rw [M22.M22_def]
    exact (Subgroup.closure_le _).2 (by rintro x (rfl | rfl); exacts [ha, hb])
  refine eq_top_iff.2 fun x _ ↦ ?_
  obtain ⟨s, hs, hsx⟩ := hcl x.2
  rwa [show s = x from Subtype.ext hsx] at hs

/-- **`M₂₂` carries a four-subgroup family** ([AS, (6.7)]): its point stabilizers at `0, 1, 2, 3`. -/
noncomputable def fourSubgroupData : FourSubgroupData M22 where
  K := K
  ne_top := K_ne_top
  noWitnessFreeQuotient := noWitnessFreeQuotient_K
  generate := generate

end CDCompact.Mathieu.D22
