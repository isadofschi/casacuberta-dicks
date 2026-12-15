/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaSlvPlus
import CDCompact.OS.S6.U3EvenRep.GammaSlvBase

/-!
# `gamma_slv`, the case `r ∣ q + 1`

`x` of odd prime order `r ∣ q + 1`.

* **non-regular** (`x ∈ M2C^g`): `C_G(x) = M2^g` (L0). Every `M1`-vertex (`M1_even_centralizer`)
  and every `M2'`-vertex (`x ∈ M2C^h`, so the vertex centralizes `x`) contains an involution of
  `M2^g`; so does the `M3`-vertex `A₀ ⊇ M2C^g × Np` of (C2). Two vertices with involutions
  `t_A, t_B ∈ M2^g` are adjacent via `y = x`: `t_A, t_B ∈ M2L^g` are conjugate by `l ∈ M2L^g`,
  which centralizes `x` (`gs_good_edge`). The other `M3`-vertices are conjugate to `A₀`; the
  `M4 1`-vertices (`r = 3`) are joined to `A₀` through `M4 1 ∩ M3^g` (`M4_M3`, §2 fact 2).
* **regular** (`x ∉ ⋃ M2C^g`): no `M1`-vertex (Sylow `r` of `M1 ⊇ M2C`, `gs_M1_C`), no
  `M2'`-vertex; the `M3`-vertices are conjugate, the `M4 1`-vertices are joined to an `M3`-vertex
  (which exists by Sylow for `r = 3`, §2 fact 1).

Split off `FiniteSimpleGroups/U3/EvenRep/GammaSlvPlus.lean`, which keeps the group-theoretic lemmas
(no reference to [OS02] notions); this file has the steps that mention the graphs `Γ_x`, the
linking relations or the conditions of [OS02, Prop. 5.11].
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mul mem_conjugateBy)
open scoped MatrixGroups
open CDCompact.RankOne CDCompact.ReeRep PSL2

set_option linter.unusedSectionVars false
set_option warn.classDefReducibility false

namespace CDCompact.U3EvenRep

attribute [local instance] gsFT gsDE

variable {G : Type} [Group G] {k : ℕ} (S : U3EvenStd G k)
include S

/-! ### Involutions in `C_G(x) = M2^g` -/

/-- **Edge rule for `x ∈ M2C^g`**: two vertices with involutions in `M2^g` are adjacent. -/
lemma gs_good_edge {g x tA tB : G} {A B : Subgroup G} (hA : gsV x A) (hB : gsV x B)
    (hxC : x ∈ conjugateBy g S.M2C) (hp : (orderOf x).Prime) (hodd : Odd (orderOf x))
    (htA : tA ∈ A ⊓ conjugateBy g S.M2) (htA2 : orderOf tA = 2)
    (htB : tB ∈ B ⊓ conjugateBy g S.M2) (htB2 : orderOf tB = 2) : gsR x A B := by
  have := std_finite S
  have ha := gs_inv_mem_L S htA.2 htA2
  have hb := gs_inv_mem_L S htB.2 htB2
  have hoc : ∀ t : G, orderOf (g⁻¹ * t * g) = orderOf t := fun t => by
    have := orderOf_conj g⁻¹ t; rwa [inv_inv] at this
  have hoa : orderOf (gsE S ⟨_, ha⟩) = 2 := by
    rw [MulEquiv.orderOf_eq, Subgroup.orderOf_mk, hoc, htA2]
  have hob : orderOf (gsE S ⟨_, hb⟩) = 2 := by
    rw [MulEquiv.orderOf_eq, Subgroup.orderOf_mk, hoc, htB2]
  obtain ⟨u, hu⟩ := involution_conj hoa hob
  set l : G := ((gsE S).symm u : G) with hl
  have hlL : l ∈ S.M2L := ((gsE S).symm u).2
  have hab : l * (g⁻¹ * tA * g) * l⁻¹ = g⁻¹ * tB * g := by
    have := congrArg (gsE S).symm hu
    rw [map_mul, map_mul, map_inv, MulEquiv.symm_apply_apply, MulEquiv.symm_apply_apply] at this
    exact congrArg Subtype.val this
  have hx₀ : g⁻¹ * x * g ∈ S.M2C := mem_conjugateBy.mp hxC
  have hlx : (g⁻¹ * x * g) * l = l * (g⁻¹ * x * g) := S.M2C_comm _ hx₀ l hlL
  set w := g * l * g⁻¹ with hw
  have hwx : w * x * w⁻¹ = x := by
    calc w * x * w⁻¹ = g * (l * (g⁻¹ * x * g)) * l⁻¹ * g⁻¹ := by rw [hw]; group
      _ = g * ((g⁻¹ * x * g) * l) * l⁻¹ * g⁻¹ := by rw [hlx]
      _ = x := by group
  have hwt : w * tA * w⁻¹ = tB := by
    calc w * tA * w⁻¹ = g * (l * (g⁻¹ * tA * g) * l⁻¹) * g⁻¹ := by rw [hw]; group
      _ = g * (g⁻¹ * tB * g) * g⁻¹ := by rw [hab]
      _ = tB := by group
  set H := Subgroup.closure ({x, tA} : Set G)
  have hxH : x ∈ H := Subgroup.subset_closure (by simp)
  have htH : tA ∈ H := Subgroup.subset_closure (by simp)
  have hHA : H ≤ A := by
    refine (Subgroup.closure_le A).mpr ?_
    intro z hz
    rcases hz with rfl | hz
    · exact hA.2.2
    · rw [Set.mem_singleton_iff] at hz; subst hz; exact htA.1
  have hHB : conjugateBy w H ≤ B := by
    rw [gs_conjS_le_iff]
    refine (Subgroup.closure_le _).mpr ?_
    intro z hz
    rcases hz with rfl | hz
    · exact gs_mem_conjS_inv.mpr (by rw [hwx]; exact hB.2.2)
    · rw [Set.mem_singleton_iff] at hz; subst hz
      exact gs_mem_conjS_inv.mpr (by rw [hwt]; exact htB.1)
  have hdvd : 2 * orderOf x ∣ Nat.card H :=
    Nat.Coprime.mul_dvd_of_dvd_of_dvd (Nat.coprime_two_left.mpr hodd)
      (htA2 ▸ Subgroup.orderOf_dvd_natCard H htH) (Subgroup.orderOf_dvd_natCard H hxH)
  exact gs_edge_conj hA hB hA.2.2 hB.2.2 hp hodd hHA hHB hdvd

/-! ### `M4 1`-vertices -/

/-- An `M4 1`-vertex is adjacent to every `M3`-vertex (`x` of order `3`). -/
lemma gs_edge_M4 {x g' : G} {V A : Subgroup G} {σ : G ≃* G} (h1 : IsU3SubIndex k 1)
    (hσ : V.map σ.toMonoidHom = S.M4 1) (hV : gsV x V) (hA : gsV x A) (hAg : A = conjugateBy g' S.M3)
    (h3 : orderOf x = 3) : gsR x V A := by
  have := std_finite S
  obtain ⟨g₄, h6⟩ := S.M4_M3 h1
  set W := (S.M4 1 ⊓ conjugateBy g₄ S.M3).map σ.symm.toMonoidHom with hW
  have hVeq : (S.M4 1).map σ.symm.toMonoidHom = V := by
    rw [← hσ]; ext z; simp
  obtain ⟨g₅, hg₅⟩ := map_aut_conj_M3 S σ.symm g₄
  have hWV : W ≤ V := hVeq ▸ Subgroup.map_mono inf_le_left
  have hWM : W ≤ conjugateBy g₅ S.M3 := hg₅ ▸ Subgroup.map_mono inf_le_right
  have hcW : 6 ∣ Nat.card W := by rw [hW, Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact h6
  have hodd : Odd (orderOf x) := by rw [h3]; decide
  have hVs : Group.IsSolvable V := hV.1.1
  have hWs : Group.IsSolvable W := Subgroup.isSolvable_of_le hWV hVs
  have h6V : 6 ∣ Nat.card V := by
    have := gs_two_mul_dvd_vertex hV hV.2.2 hodd; rwa [h3] at this
  have h6A : 6 ∣ Nat.card A := by
    have := gs_two_mul_dvd_vertex hA hA.2.2 hodd; rwa [h3] at this
  have h6M : 6 ∣ Nat.card (conjugateBy g₅ S.M3) := by
    rw [card_conjugateBy]; rw [hAg, card_conjugateBy] at h6A; exact h6A
  have hAeq : A = conjugateBy (g' * g₅⁻¹) (conjugateBy g₅ S.M3) := by
    rw [hAg, ← conjugateBy_mul, inv_mul_cancel_right]
  have hl : U3Linked gsF 6 V A := by
    refine gs_lk_trans (gs_lk_symm (gs_lk_le hWs hcW hVs h6V hWV))
      (gs_lk_trans (gs_lk_le hWs hcW (gs_isSolvable_M3 S g₅) h6M hWM) ?_)
    rw [hAeq]
    exact gs_lk_conj (gs_isSolvable_M3 S g₅) h6M _
  exact gs_edge_link hA hV.2.2 hA.2.2 (by rw [h3]; exact Nat.prime_three) (by rw [h3]; exact hl)

/-! ### The case `r ∣ q + 1` -/

theorem gs_plus (hall : ∀ j, IsU3SubIndex k j → j = 1) {x : G} (hp : (orderOf x).Prime)
    (hodd : Odd (orderOf x)) (hr : orderOf x ∣ 2 ^ k + 1) {M M' : Subgroup G}
    (hM : gsV x M) (hM' : gsV x M') : gsC x M M' := by
  have := std_finite S
  have hx1 : x ≠ 1 := by
    intro h; rw [h, orderOf_one] at hp; exact Nat.not_prime_one hp
  suffices hub : ∃ A₀, gsV x A₀ ∧ ∀ V, gsV x V → gsC x V A₀ by
    obtain ⟨A₀, -, hV⟩ := hub
    exact gsC_trans (hV M hM) (gsC_symm hM' (hV M' hM'))
  by_cases hnr : ∃ g, x ∈ conjugateBy g S.M2C
  · obtain ⟨g, hxC⟩ := hnr
    obtain ⟨g', hxA, t₀, ht₀, ht₀2⟩ := gs_A0 S hxC
    have hA₀ := gs_V_M3 S hxA
    refine ⟨conjugateBy g' S.M3, hA₀, fun V hV => ?_⟩
    rcases gs_classify S hall hV.1 hV.2.1 with ⟨h, rfl⟩ | ⟨h, rfl⟩ | ⟨h1, σ, hσ⟩ | ⟨h, rfl⟩
    · obtain ⟨t, ht, ht2⟩ := gs_good_M1 S hxC hx1 hV.2.2
      exact gsC_of_R (gs_good_edge S hV hA₀ hxC hp hodd ht ht2 ht₀ ht₀2)
    · exact gs_conn_conj hV hA₀ ⟨g' * h⁻¹, by rw [← conjugateBy_mul, inv_mul_cancel_right]⟩ hp hodd
    · exact gsC_of_R (gs_edge_M4 S h1 hσ hV hA₀ rfl (gs_three_of_M4 S h1 hσ hV.2.2 hp hodd))
    · obtain ⟨t, ht, ht2⟩ := gs_good_M2' S hxC hx1 hV.2.2 hp hodd hr
      exact gsC_of_R (gs_good_edge S hV hA₀ hxC hp hodd ht ht2 ht₀ ht₀2)
  · push Not at hnr
    have hcls : ∀ V, gsV x V → (∃ h, V = conjugateBy h S.M3) ∨
        (IsU3SubIndex k 1 ∧ ∃ σ : G ≃* G, V.map σ.toMonoidHom = S.M4 1) := by
      intro V hV
      rcases gs_classify S hall hV.1 hV.2.1 with ⟨h, rfl⟩ | h | h | ⟨h, rfl⟩
      · obtain ⟨g, hg⟩ := gs_M1_C S hV.2.2 hp hodd hr
        exact absurd hg (hnr g)
      · exact Or.inl h
      · exact Or.inr h
      · exact absurd (gs_M2'_C S hV.2.2 hp hodd hr) (hnr h)
    obtain ⟨g', hxA⟩ : ∃ g', x ∈ conjugateBy g' S.M3 := by
      rcases hcls M hM with ⟨h, rfl⟩ | ⟨h1, σ, hσ⟩
      · exact ⟨h, hM.2.2⟩
      · have h3 := gs_three_of_M4 S h1 hσ hM.2.2 hp hodd
        have hk : Odd k := u3_odd_of_three_dvd_succ (h3 ▸ hr)
        have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
        obtain ⟨g', hg'⟩ := exists_conj_M3_of_three S hk
          (IsPGroup.zpowers_of_pow_eq_one x (by rw [← h3]; exact pow_orderOf_eq_one x))
        exact ⟨g', hg' (Subgroup.mem_zpowers x)⟩
    have hA₀ := gs_V_M3 S hxA
    refine ⟨conjugateBy g' S.M3, hA₀, fun V hV => ?_⟩
    rcases hcls V hV with ⟨h, rfl⟩ | ⟨h1, σ, hσ⟩
    · exact gs_conn_conj hV hA₀ ⟨g' * h⁻¹, by rw [← conjugateBy_mul, inv_mul_cancel_right]⟩ hp hodd
    · exact gsC_of_R (gs_edge_M4 S h1 hσ hV hA₀ rfl (gs_three_of_M4 S h1 hσ hV.2.2 hp hodd))

end CDCompact.U3EvenRep
