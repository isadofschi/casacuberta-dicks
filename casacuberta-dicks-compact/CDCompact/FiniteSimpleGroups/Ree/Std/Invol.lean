/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Std.Basic
import CDCompact.FiniteSimpleGroups.PSL2.NonsplitTorus
import CDCompact.FiniteSimpleGroups.PSL2.Involutions

/-!
# The involution centralizer `C(x₀) = ⟨x₀⟩ × L`, `L ≅ L₂(q)`

From `InvData` (Axiom: Ward's structure of `C(t)`, one class of involutions) and the `L₂(q)`
library `Shared/GroupTheory/PSL2` (`q = 3^(2m+1) ≡ 3 (8)`):

* `InvData.card_C`: `|C(x₀)| = q(q² − 1)`;
* `InvData.card_L_cent`: `|C_L(l)| = q + 1` for an involution `l ∈ L` (dihedral `N(⟨l⟩)`);
* `InvData.conj_L`: involutions of `L` are `L`-conjugate;
* `InvData.card_L_nrm_four`: `|N_L(V)| = 12` for `V ≤ L` of order `4`.
-/

open TauCeti CDCompact.RankOne CDCompact.ReeRep
open scoped MatrixGroups

namespace CDCompact.ReeStdProof

/-! ### `L₂(q)`, `q = 3^(2m+1)` -/

section PSLq

variable (m : ℕ)

/-- `𝔽_q`, `q = 3^(2m+1)`. -/
abbrev Fq := GaloisField 3 (2 * m + 1)

noncomputable instance : Fintype (Fq m) := Fintype.ofFinite _

noncomputable instance : DecidableEq (Fq m) := Classical.decEq _

lemma card_Fq : Fintype.card (Fq m) = rq m := by
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  rw [Fintype.card_eq_nat_card, GaloisField.card 3 (2 * m + 1) (by omega)]

lemma Fq_mod_eight : Fintype.card (Fq m) % 8 = 3 := by rw [card_Fq]; exact rq_mod_eight m

lemma four_le_Fq {m : ℕ} (hm : 1 ≤ m) : 4 ≤ Fintype.card (Fq m) := by
  rw [card_Fq, rq]
  calc 4 ≤ 3 ^ 3 := by norm_num
    _ ≤ 3 ^ (2 * m + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)

lemma gcd_Fq : Nat.gcd 2 (Fintype.card (Fq m) - 1) = 2 := by
  have := Fq_mod_eight m
  rw [PSL2.gcd_two_eq]; split_ifs <;> omega

lemma card_PSLq : Nat.card PSL(2, Fq m) * 2 = rq m * (rq m ^ 2 - 1) := by
  have h := PSL2.card_PSL (F := Fq m)
  rw [gcd_Fq, card_Fq] at h
  exact h

lemma centralizer_eq_normalizer_of_involution {P : Type*} [Group P] {c : P} (hc : orderOf c = 2) :
    Subgroup.centralizer {c} = Subgroup.normalizer (Subgroup.zpowers c : Set P) := by
  have hcc := mul_self_eq_one_of_orderOf_eq_two hc
  have hc1 : c ≠ 1 := by rintro rfl; rw [orderOf_one] at hc; omega
  ext x
  rw [Subgroup.mem_centralizer_singleton_iff]
  constructor
  · intro h; exact Subgroup.mem_normalizer_zpowers_of_commute h
  · intro h
    have := Subgroup.conj_eq_of_mem_normalizer_zpowers_of_mul_self_eq_one hcc hc1 h
    calc x * c = x * c * x⁻¹ * x := by group
      _ = c * x := by rw [this]

lemma card_centralizer_PSLq {c : PSL(2, Fq m)} (hc : orderOf c = 2) :
    Nat.card (Subgroup.centralizer {c}) = rq m + 1 := by
  have h4 : Fintype.card (Fq m) % 4 = 3 := by have := Fq_mod_eight m; omega
  obtain ⟨g, hg⟩ := PSL2.normalizer_zpowers_involution_of_mod_four_eq_three h4 hc
  rw [centralizer_eq_normalizer_of_involution hc, hg,
    Subgroup.card_map_of_injective (MulEquiv.injective _)]
  have h := PSL2.card_nonsplitNormalizer' (F := Fq m)
  rw [gcd_Fq, card_Fq] at h
  omega

end PSLq

/-! ### `C(x₀)` -/

namespace InvData

variable {G : Type} [Group G] {m : ℕ} (D : InvData G m)

lemma x_mul_x : D.x₀ * D.x₀ = 1 := mul_self_eq_one_of_orderOf_eq_two D.ord

lemma x_inv : D.x₀⁻¹ = D.x₀ := inv_eq_of_mul_eq_one_right D.x_mul_x

lemma x_ne_one : D.x₀ ≠ 1 := by
  intro h; have := D.ord; rw [h, orderOf_one] at this; omega

lemma comm_L {l : G} (hl : l ∈ D.L) : D.x₀ * l = l * D.x₀ :=
  (Subgroup.mem_centralizer_singleton_iff.mp (D.le hl)).symm

lemma mem_zpowers {a : G} (ha : a ∈ Subgroup.zpowers D.x₀) : a = 1 ∨ a = D.x₀ :=
  Subgroup.eq_one_or_eq_of_mem_zpowers_of_mul_self_eq_one D.x_mul_x ha

lemma comm_zpowers_L : ∀ a ∈ Subgroup.zpowers D.x₀, ∀ l ∈ D.L, a * l = l * a := by
  intro a ha l hl
  rcases D.mem_zpowers ha with rfl | rfl
  · simp
  · exact D.comm_L hl

lemma inf_bot : Subgroup.zpowers D.x₀ ⊓ D.L = ⊥ := by
  rw [eq_bot_iff]
  rintro a ⟨ha, hL⟩
  rcases D.mem_zpowers ha with rfl | rfl
  · exact Subgroup.one_mem _
  · exact absurd hL D.not_mem

lemma card_zpowers : Nat.card (Subgroup.zpowers D.x₀) = 2 := by
  rw [Nat.card_zpowers, D.ord]

/-- `|C(x₀)| = 2 |L|`. -/
lemma card_C_eq : Nat.card (Subgroup.centralizer ({D.x₀} : Set G)) = 2 * Nat.card D.L := by
  rw [D.cent, Subgroup.card_sup_of_commute D.comm_zpowers_L D.inf_bot, D.card_zpowers]

lemma card_L : Nat.card D.L * 2 = rq m * (rq m ^ 2 - 1) := by
  rw [Nat.card_congr D.φ.toEquiv]; exact card_PSLq m

/-- `|C(x₀)| = q(q² − 1)`. -/
lemma card_C : Nat.card (Subgroup.centralizer ({D.x₀} : Set G)) = rq m * (rq m ^ 2 - 1) := by
  rw [D.card_C_eq, mul_comm, D.card_L]

/-- Every element of `C(x₀)` is `a l`, `a ∈ {1, x₀}`, `l ∈ L`. -/
lemma decomp {c : G} (hc : c ∈ Subgroup.centralizer ({D.x₀} : Set G)) :
    ∃ l ∈ D.L, c = l ∨ c = D.x₀ * l := by
  rw [D.cent] at hc
  obtain ⟨a, ha, l, hl, rfl⟩ := Subgroup.exists_mul_of_mem_sup_of_commute D.comm_zpowers_L hc
  rcases D.mem_zpowers ha with rfl | rfl
  · exact ⟨l, hl, Or.inl (one_mul l)⟩
  · exact ⟨l, hl, Or.inr rfl⟩

/-- `L ⊓ X` as the image of a subgroup of `L`. -/
lemma inf_eq_map (X : Subgroup G) : D.L ⊓ X = (X.subgroupOf D.L).map D.L.subtype := by
  ext y
  simp only [Subgroup.mem_inf, Subgroup.mem_map, Subgroup.mem_subgroupOf, Subgroup.coe_subtype]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨⟨y, h1⟩, h2, rfl⟩
  · rintro ⟨z, hz, rfl⟩; exact ⟨z.2, hz⟩

lemma card_L_inf (X : Subgroup G) :
    Nat.card ↥(D.L ⊓ X) = Nat.card ((X.subgroupOf D.L).map D.φ.toMonoidHom) := by
  rw [D.inf_eq_map, Subgroup.card_map_of_injective D.L.subtype_injective,
    Subgroup.card_map_of_injective D.φ.injective]

/-- `|C_L(l)| = q + 1` for an involution `l ∈ L`. -/
lemma card_L_cent {l : G} (hl : l ∈ D.L) (hl2 : orderOf l = 2) :
    Nat.card ↥(D.L ⊓ Subgroup.centralizer {l}) = rq m + 1 := by
  rw [D.card_L_inf]
  have hφ : orderOf (D.φ ⟨l, hl⟩) = 2 := by
    rw [MulEquiv.orderOf_eq, Subgroup.orderOf_mk, hl2]
  rw [← card_centralizer_PSLq m hφ]
  have e : ((Subgroup.centralizer {l}).subgroupOf D.L).map D.φ.toMonoidHom =
      Subgroup.centralizer {D.φ ⟨l, hl⟩} := by
    ext y
    rw [Subgroup.mem_map_equiv, Subgroup.mem_subgroupOf, Subgroup.mem_centralizer_singleton_iff,
      Subgroup.mem_centralizer_singleton_iff]
    constructor
    · intro h
      have h' : D.φ.symm y * ⟨l, hl⟩ = ⟨l, hl⟩ * D.φ.symm y := Subtype.ext h
      have := congrArg D.φ h'
      simpa [commute_iff_eq] using this
    · intro h
      have := congrArg (fun z => ((D.φ.symm z : D.L) : G)) h
      simpa [commute_iff_eq] using this
  rw [e]

/-- Involutions of `L` are `L`-conjugate. -/
lemma conj_L {l l' : G} (hl : l ∈ D.L) (hl' : l' ∈ D.L) (h2 : orderOf l = 2)
    (h2' : orderOf l' = 2) : ∃ h ∈ D.L, h * l * h⁻¹ = l' := by
  have e1 : orderOf (D.φ ⟨l, hl⟩) = 2 := by rw [MulEquiv.orderOf_eq, Subgroup.orderOf_mk, h2]
  have e2 : orderOf (D.φ ⟨l', hl'⟩) = 2 := by rw [MulEquiv.orderOf_eq, Subgroup.orderOf_mk, h2']
  obtain ⟨g, hg⟩ := PSL2.involution_conj e1 e2
  refine ⟨(D.φ.symm g : G), (D.φ.symm g).2, ?_⟩
  have := congrArg (fun z => ((D.φ.symm z : D.L) : G)) hg
  simpa using this

/-- `|N_L(V)| = 12` for `V ≤ L` of order `4`. -/
lemma card_L_nrm_four (hm : 1 ≤ m) {V : Subgroup G} (hVL : V ≤ D.L) (hV : Nat.card V = 4) :
    Nat.card ↥(D.L ⊓ Subgroup.normalizer V) = 12 := by
  rw [D.card_L_inf]
  set W := (V.subgroupOf D.L).map D.φ.toMonoidHom
  have hW : Nat.card W = 4 := by
    rw [Subgroup.card_map_of_injective D.φ.injective, Subgroup.card_subgroupOf_eq_card_inf, inf_of_le_right hVL, hV]
  have h12 := PSL2.card_normalizer_of_card_four (four_le_Fq hm) (Or.inl (Fq_mod_eight m)) hW
  rw [← h12, ← Subgroup.map_equiv_normalizer_eq]
  have e : (Subgroup.normalizer V).subgroupOf D.L = Subgroup.normalizer ((V.subgroupOf D.L : Subgroup D.L) : Set D.L) := by
    ext y
    simp only [Subgroup.mem_subgroupOf]
    rw [Subgroup.mem_normalizer_iff, Subgroup.mem_normalizer_iff]
    constructor
    · intro h z
      have := h z
      simp only [Subgroup.mem_subgroupOf] at this ⊢
      simpa using this
    · intro h z
      by_cases hz : z ∈ D.L
      · have := h ⟨z, hz⟩
        simp only [Subgroup.mem_subgroupOf] at this
        simpa using this
      · constructor
        · intro hzV; exact absurd (hVL hzV) hz
        · intro hzV
          exfalso; apply hz
          have : z = (y : G)⁻¹ * ((y : G) * z * (y : G)⁻¹) * y := by group
          rw [this]
          exact D.L.mul_mem (D.L.mul_mem (D.L.inv_mem y.2) (hVL hzV)) y.2
  rw [e]

end InvData

end CDCompact.ReeStdProof
