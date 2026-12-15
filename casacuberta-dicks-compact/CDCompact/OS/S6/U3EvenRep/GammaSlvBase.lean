/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaSlvBase
import CDCompact.OS.S6.U3EvenRep.Defs

/-!
# `gamma_slv`, basic tools

* the graph `Γ_x` for `F = SLV`: vertices `gsV x`, edges `gsR x` (exactly the relation of
  `U3GammaConn`), symmetry on vertices, and the edge rules used below: a common involution
  (`gs_edge_inv`), even intersection (`gs_edge_even`), a `U3Linked` chain (`gs_edge_link`);
* `G` is not solvable, solvable coatoms are maximal solvable, existence of maximal solvable
  overgroups and of coatoms;
* the subgroups `gsK D = M2C × e⁻¹(D) ≤ M2` for `D ≤ L₂(q)` (`e : M2L ≃* PSL₂(q)` fixed), their
  orders, solvability, conjugation by `M2L`, and the elementwise lemmas;
* (C1) ⇒ `M2C × B^l` lies in a conjugate of `M1`; (C2) ⇒ `M2C × Np^l` lies in a conjugate of
  `M3` (orders only).

Split off `FiniteSimpleGroups/U3/EvenRep/GammaSlvBase.lean`, which keeps the group-theoretic lemmas
(no reference to [OS02] notions); this file has the steps that mention the graphs `Γ_x`, the
linking relations or the conditions of [OS02, Prop. 5.11].
-/

open Subgroup (card_conjugateBy conjugateBy isSolvable_conjugateBy_iff)
open scoped MatrixGroups
open CDCompact.RankOne CDCompact.ReeRep PSL2

set_option linter.unusedSectionVars false
set_option warn.classDefReducibility false

namespace CDCompact.U3EvenRep

attribute [local instance] gsFT gsDE

variable {G : Type} [Group G]

/-! ### The graph `Γ_x` for `F = SLV` -/

/-- A vertex of `Γ_x`: an even order maximal solvable subgroup containing `x`. -/
def gsV (x : G) (V : Subgroup G) : Prop :=
  Maximal (· ∈ (gsF : Set (Subgroup G))) V ∧ Even (Nat.card V) ∧ x ∈ V

/-- The edge relation of `U3GammaConn` for `F = SLV`. -/
def gsR (x : G) (A B : Subgroup G) : Prop :=
  Maximal (· ∈ (gsF : Set (Subgroup G))) B ∧ Even (Nat.card B) ∧ x ∈ B ∧
    ∃ y ∈ A ⊓ B, (orderOf y).Prime ∧ (orderOf y = 2 ∨ U3Linked gsF (2 * orderOf y) A B)

/-- Connectivity in `Γ_x`. -/
def gsC (x : G) (A B : Subgroup G) : Prop := Relation.ReflTransGen (gsR x) A B

lemma gsC_refl (x : G) (A : Subgroup G) : gsC x A A := Relation.ReflTransGen.refl

lemma gsC_trans {x : G} {A B C : Subgroup G} (h1 : gsC x A B) (h2 : gsC x B C) : gsC x A C :=
  Relation.ReflTransGen.trans h1 h2

lemma gsC_of_R {x : G} {A B : Subgroup G} (h : gsR x A B) : gsC x A B :=
  Relation.ReflTransGen.single h

lemma gsR_vertex {x : G} {A B : Subgroup G} (h : gsR x A B) : gsV x B := ⟨h.1, h.2.1, h.2.2.1⟩

lemma gsR_symm {x : G} {A B : Subgroup G} (hA : gsV x A) (h : gsR x A B) : gsR x B A := by
  obtain ⟨-, -, -, y, hy, hp, h2⟩ := h
  refine ⟨hA.1, hA.2.1, hA.2.2, y, ⟨hy.2, hy.1⟩, hp, ?_⟩
  rcases h2 with h2 | h2
  · exact Or.inl h2
  · exact Or.inr (Relation.EqvGen.symm _ _ h2)

lemma gsC_vertex {x : G} {A B : Subgroup G} (h : gsC x A B) (hA : gsV x A) : gsV x B := by
  induction h with
  | refl => exact hA
  | tail _ h2 _ => exact gsR_vertex h2

lemma gsC_symm {x : G} {A B : Subgroup G} (hA : gsV x A) (h : gsC x A B) : gsC x B A := by
  induction h with
  | refl => exact gsC_refl x A
  | tail h1 h2 ih =>
    exact gsC_trans (gsC_of_R (gsR_symm (gsC_vertex h1 hA) h2)) ih

/-- **Edge rule**: a common involution. -/
lemma gs_edge_inv {x t : G} {A B : Subgroup G} (hB : gsV x B) (htA : t ∈ A) (htB : t ∈ B)
    (ht : orderOf t = 2) : gsR x A B :=
  ⟨hB.1, hB.2.1, hB.2.2, t, ⟨htA, htB⟩, ht ▸ Nat.prime_two, Or.inl ht⟩

/-- **Edge rule**: `A ∩ B` of even order (Cauchy). -/
lemma gs_edge_even [Finite G] {x : G} {A B : Subgroup G} (hB : gsV x B)
    (he : Even (Nat.card ↥(A ⊓ B))) : gsR x A B := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨t, ht⟩ := exists_prime_orderOf_dvd_card' (G := ↥(A ⊓ B)) 2 (even_iff_two_dvd.mp he)
  have ht' : orderOf (t : G) = 2 := by rw [Subgroup.orderOf_coe]; exact ht
  exact gs_edge_inv hB t.2.1 t.2.2 ht'

/-- **Edge rule**: a common element `y` of prime order with `A ∼ B` in `Δ(SLV_{[2p]})/G`. -/
lemma gs_edge_link {x y : G} {A B : Subgroup G} (hB : gsV x B) (hyA : y ∈ A) (hyB : y ∈ B)
    (hp : (orderOf y).Prime) (hl : U3Linked gsF (2 * orderOf y) A B) : gsR x A B :=
  ⟨hB.1, hB.2.1, hB.2.2, y, ⟨hyA, hyB⟩, hp, Or.inr hl⟩

lemma gs_lk_le {n : ℕ} {H K : Subgroup G} (hH : Group.IsSolvable H) (hHn : n ∣ Nat.card H)
    (hK : Group.IsSolvable K) (hKn : n ∣ Nat.card K) (hle : H ≤ K) : U3Linked gsF n H K :=
  Relation.EqvGen.rel _ _ ⟨⟨hH, hHn⟩, ⟨hK, hKn⟩, Or.inl hle⟩

lemma gs_lk_conj {n : ℕ} {H : Subgroup G} (hH : Group.IsSolvable H) (hHn : n ∣ Nat.card H)
    (g : G) : U3Linked gsF n H (conjugateBy g H) :=
  Relation.EqvGen.rel _ _ ⟨⟨hH, hHn⟩, ⟨isSolvable_conjugateBy_iff.mpr hH, by rwa [card_conjugateBy]⟩,
    Or.inr ⟨g, rfl⟩⟩

lemma gs_lk_trans {n : ℕ} {A B C : Subgroup G} (h1 : U3Linked gsF n A B)
    (h2 : U3Linked gsF n B C) : U3Linked gsF n A C := Relation.EqvGen.trans _ _ _ h1 h2

lemma gs_lk_symm {n : ℕ} {A B : Subgroup G} (h1 : U3Linked gsF n A B) : U3Linked gsF n B A :=
  Relation.EqvGen.symm _ _ h1

/-- `p ∣ |V|`, `2p ∣ |V|` for a vertex `V ∋ y`, `y` of odd prime order `p`. -/
lemma gs_two_mul_dvd_vertex [Finite G] {x y : G} {V : Subgroup G} (hV : gsV x V) (hy : y ∈ V)
    (hodd : Odd (orderOf y)) : 2 * orderOf y ∣ Nat.card V :=
  gs_two_mul_dvd hV.2.1 (Subgroup.orderOf_dvd_natCard V hy) hodd

/-- **Edge rule (conjugate subgroups)**: `H ≤ A`, `gHg⁻¹ ≤ B`, `2p ∣ |H|` for some `y ∈ A ∩ B` of
odd prime order `p`. -/
lemma gs_edge_conj [Finite G] {x y g : G} {A B H : Subgroup G} (hA : gsV x A) (hB : gsV x B)
    (hyA : y ∈ A) (hyB : y ∈ B) (hp : (orderOf y).Prime) (hodd : Odd (orderOf y))
    (hHA : H ≤ A) (hHB : conjugateBy g H ≤ B) (hH : 2 * orderOf y ∣ Nat.card H) : gsR x A B := by
  have hAs : Group.IsSolvable A := hA.1.1
  have hBs : Group.IsSolvable B := hB.1.1
  have hHs : Group.IsSolvable H := Subgroup.isSolvable_of_le hHA hAs
  refine gs_edge_link hB hyA hyB hp ?_
  refine gs_lk_trans (gs_lk_symm (gs_lk_le hHs hH hAs (gs_two_mul_dvd_vertex hA hyA hodd) hHA))
    (gs_lk_trans (gs_lk_conj hHs hH g) (gs_lk_le (isSolvable_conjugateBy_iff.mpr hHs)
      (by rwa [card_conjugateBy]) hBs (gs_two_mul_dvd_vertex hB hyB hodd) hHB))

/-- **Edge rule**: conjugate vertices (`y = x`). -/
lemma gs_edge_conjV [Finite G] {x : G} {A : Subgroup G} (hA : gsV x A) (g : G)
    (hB : gsV x (conjugateBy g A)) (hp : (orderOf x).Prime) (hodd : Odd (orderOf x)) :
    gsR x A (conjugateBy g A) :=
  gs_edge_conj hA hB hA.2.2 hB.2.2 hp hodd le_rfl le_rfl (gs_two_mul_dvd_vertex hA hA.2.2 hodd)

/-- Two vertices that are conjugate are connected. -/
lemma gs_conn_conj [Finite G] {x : G} {A B : Subgroup G} (hA : gsV x A) (hB : gsV x B)
    (hAB : ∃ g : G, B = conjugateBy g A) (hp : (orderOf x).Prime) (hodd : Odd (orderOf x)) :
    gsC x A B := by
  obtain ⟨g, rfl⟩ := hAB
  exact gsC_of_R (gs_edge_conjV hA g hB hp hodd)

/-! ### Maximal solvable subgroups and coatoms -/

section Std

variable {k : ℕ} (S : U3EvenStd G k)
include S

lemma gs_V_M1 {x g : G} (hx : x ∈ conjugateBy g S.M1) : gsV x (conjugateBy g S.M1) :=
  ⟨gs_max_M1 S g, by rw [card_conjugateBy]; exact even_card_M1 S, hx⟩

lemma gs_V_M3 {x g : G} (hx : x ∈ conjugateBy g S.M3) : gsV x (conjugateBy g S.M3) :=
  ⟨gs_max_M3 S g, by rw [card_conjugateBy]; exact even_card_M3 S, hx⟩

end Std

end CDCompact.U3EvenRep
